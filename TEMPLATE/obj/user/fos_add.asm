
obj/user/fos_add:     file format elf32-i386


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
  800031:	e8 d3 00 00 00       	call   800109 <libmain>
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
  80003b:	83 ec 28             	sub    $0x28,%esp
	int i1=0;
  80003e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	int i2=0;
  800045:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)

	i1 = strtol("100", NULL, 10);
  80004c:	83 ec 04             	sub    $0x4,%esp
  80004f:	6a 0a                	push   $0xa
  800051:	6a 00                	push   $0x0
  800053:	68 20 1d 80 00       	push   $0x801d20
  800058:	e8 f0 0e 00 00       	call   800f4d <strtol>
  80005d:	83 c4 10             	add    $0x10,%esp
  800060:	89 45 e8             	mov    %eax,-0x18(%ebp)
	i2 = strtol("200", NULL, 10);
  800063:	83 ec 04             	sub    $0x4,%esp
  800066:	6a 0a                	push   $0xa
  800068:	6a 00                	push   $0x0
  80006a:	68 24 1d 80 00       	push   $0x801d24
  80006f:	e8 d9 0e 00 00       	call   800f4d <strtol>
  800074:	83 c4 10             	add    $0x10,%esp
  800077:	89 45 e4             	mov    %eax,-0x1c(%ebp)

	cprintf("%@number 1 + number 2 = %d\n", i1+i2);
  80007a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80007d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800080:	01 d0                	add    %edx,%eax
  800082:	83 ec 08             	sub    $0x8,%esp
  800085:	50                   	push   %eax
  800086:	68 28 1d 80 00       	push   $0x801d28
  80008b:	e8 d5 03 00 00       	call   800465 <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
	//atomic_cprintf("%@number 1 + number 2 = %d\n",i1+i2);

	int N = 1000000;
  800093:	c7 45 e0 40 42 0f 00 	movl   $0xf4240,-0x20(%ebp)
	int64 sum = 0;
  80009a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8000a1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int i = 0; i < N; ++i) {
  8000a8:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  8000af:	eb 0d                	jmp    8000be <_main+0x86>
		sum+=i ;
  8000b1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000b4:	99                   	cltd   
  8000b5:	01 45 f0             	add    %eax,-0x10(%ebp)
  8000b8:	11 55 f4             	adc    %edx,-0xc(%ebp)
	cprintf("%@number 1 + number 2 = %d\n", i1+i2);
	//atomic_cprintf("%@number 1 + number 2 = %d\n",i1+i2);

	int N = 1000000;
	int64 sum = 0;
	for (int i = 0; i < N; ++i) {
  8000bb:	ff 45 ec             	incl   -0x14(%ebp)
  8000be:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000c1:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8000c4:	7c eb                	jl     8000b1 <_main+0x79>
		sum+=i ;
	}
	sys_lock_cons();
  8000c6:	e8 ee 12 00 00       	call   8013b9 <sys_lock_cons>
	{
		cprintf_colored(TEXT_green + TEXTBG_blue, "sum 1->%d = %lld\n", N, sum);
  8000cb:	83 ec 0c             	sub    $0xc,%esp
  8000ce:	ff 75 f4             	pushl  -0xc(%ebp)
  8000d1:	ff 75 f0             	pushl  -0x10(%ebp)
  8000d4:	ff 75 e0             	pushl  -0x20(%ebp)
  8000d7:	68 44 1d 80 00       	push   $0x801d44
  8000dc:	6a 12                	push   $0x12
  8000de:	e8 af 03 00 00       	call   800492 <cprintf_colored>
  8000e3:	83 c4 20             	add    $0x20,%esp
		cprintf_colored(TEXT_magenta + TEXTBG_cyan, "%~sum 1->%d = %lld\n", N, sum);
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	ff 75 f4             	pushl  -0xc(%ebp)
  8000ec:	ff 75 f0             	pushl  -0x10(%ebp)
  8000ef:	ff 75 e0             	pushl  -0x20(%ebp)
  8000f2:	68 56 1d 80 00       	push   $0x801d56
  8000f7:	6a 35                	push   $0x35
  8000f9:	e8 94 03 00 00       	call   800492 <cprintf_colored>
  8000fe:	83 c4 20             	add    $0x20,%esp
	}
	sys_unlock_cons();
  800101:	e8 cd 12 00 00       	call   8013d3 <sys_unlock_cons>
	return;
  800106:	90                   	nop
}
  800107:	c9                   	leave  
  800108:	c3                   	ret    

00800109 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800109:	55                   	push   %ebp
  80010a:	89 e5                	mov    %esp,%ebp
  80010c:	57                   	push   %edi
  80010d:	56                   	push   %esi
  80010e:	53                   	push   %ebx
  80010f:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800115:	e8 17 15 00 00       	call   801631 <sys_getenvindex>
  80011a:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80011d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800120:	89 d0                	mov    %edx,%eax
  800122:	c1 e0 03             	shl    $0x3,%eax
  800125:	01 d0                	add    %edx,%eax
  800127:	c1 e0 05             	shl    $0x5,%eax
  80012a:	01 d0                	add    %edx,%eax
  80012c:	c1 e0 04             	shl    $0x4,%eax
  80012f:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800134:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800139:	a1 20 30 80 00       	mov    0x803020,%eax
  80013e:	8a 40 10             	mov    0x10(%eax),%al
  800141:	84 c0                	test   %al,%al
  800143:	74 0d                	je     800152 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800145:	a1 20 30 80 00       	mov    0x803020,%eax
  80014a:	83 c0 10             	add    $0x10,%eax
  80014d:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800152:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800156:	7e 0a                	jle    800162 <libmain+0x59>
		binaryname = argv[0];
  800158:	8b 45 0c             	mov    0xc(%ebp),%eax
  80015b:	8b 00                	mov    (%eax),%eax
  80015d:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800162:	83 ec 08             	sub    $0x8,%esp
  800165:	ff 75 0c             	pushl  0xc(%ebp)
  800168:	ff 75 08             	pushl  0x8(%ebp)
  80016b:	e8 c8 fe ff ff       	call   800038 <_main>
  800170:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800173:	a1 00 30 80 00       	mov    0x803000,%eax
  800178:	85 c0                	test   %eax,%eax
  80017a:	0f 84 d3 01 00 00    	je     800353 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800180:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800186:	bb e7 1e 80 00       	mov    $0x801ee7,%ebx
  80018b:	ba 0e 00 00 00       	mov    $0xe,%edx
  800190:	89 c7                	mov    %eax,%edi
  800192:	89 de                	mov    %ebx,%esi
  800194:	89 d1                	mov    %edx,%ecx
  800196:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800198:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80019e:	b9 56 00 00 00       	mov    $0x56,%ecx
  8001a3:	b0 00                	mov    $0x0,%al
  8001a5:	89 d7                	mov    %edx,%edi
  8001a7:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8001a9:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8001b0:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8001b3:	83 ec 08             	sub    $0x8,%esp
  8001b6:	50                   	push   %eax
  8001b7:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001bd:	50                   	push   %eax
  8001be:	e8 6e 16 00 00       	call   801831 <sys_utilities>
  8001c3:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001c6:	e8 ee 11 00 00       	call   8013b9 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001cb:	83 ec 0c             	sub    $0xc,%esp
  8001ce:	68 84 1d 80 00       	push   $0x801d84
  8001d3:	e8 8d 02 00 00       	call   800465 <cprintf>
  8001d8:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001db:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001de:	85 c0                	test   %eax,%eax
  8001e0:	74 58                	je     80023a <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001e2:	e8 68 16 00 00       	call   80184f <sys_get_optimal_num_faults>
  8001e7:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001ea:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001f0:	bb 4b 1f 80 00       	mov    $0x801f4b,%ebx
  8001f5:	ba 11 00 00 00       	mov    $0x11,%edx
  8001fa:	89 c7                	mov    %eax,%edi
  8001fc:	89 de                	mov    %ebx,%esi
  8001fe:	89 d1                	mov    %edx,%ecx
  800200:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800202:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800205:	b9 53 00 00 00       	mov    $0x53,%ecx
  80020a:	b0 00                	mov    $0x0,%al
  80020c:	89 d7                	mov    %edx,%edi
  80020e:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800210:	83 ec 08             	sub    $0x8,%esp
  800213:	ff 75 dc             	pushl  -0x24(%ebp)
  800216:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80021c:	50                   	push   %eax
  80021d:	e8 0f 16 00 00       	call   801831 <sys_utilities>
  800222:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800225:	83 ec 08             	sub    $0x8,%esp
  800228:	ff 75 dc             	pushl  -0x24(%ebp)
  80022b:	68 ac 1d 80 00       	push   $0x801dac
  800230:	e8 30 02 00 00       	call   800465 <cprintf>
  800235:	83 c4 10             	add    $0x10,%esp
  800238:	eb 59                	jmp    800293 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80023a:	a1 20 30 80 00       	mov    0x803020,%eax
  80023f:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800245:	a1 20 30 80 00       	mov    0x803020,%eax
  80024a:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800250:	83 ec 04             	sub    $0x4,%esp
  800253:	52                   	push   %edx
  800254:	50                   	push   %eax
  800255:	68 d0 1d 80 00       	push   $0x801dd0
  80025a:	e8 06 02 00 00       	call   800465 <cprintf>
  80025f:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800262:	a1 20 30 80 00       	mov    0x803020,%eax
  800267:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80026d:	a1 20 30 80 00       	mov    0x803020,%eax
  800272:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800278:	a1 20 30 80 00       	mov    0x803020,%eax
  80027d:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800283:	51                   	push   %ecx
  800284:	52                   	push   %edx
  800285:	50                   	push   %eax
  800286:	68 fc 1d 80 00       	push   $0x801dfc
  80028b:	e8 d5 01 00 00       	call   800465 <cprintf>
  800290:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800293:	a1 20 30 80 00       	mov    0x803020,%eax
  800298:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80029e:	83 ec 08             	sub    $0x8,%esp
  8002a1:	50                   	push   %eax
  8002a2:	68 59 1e 80 00       	push   $0x801e59
  8002a7:	e8 b9 01 00 00       	call   800465 <cprintf>
  8002ac:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8002af:	83 ec 0c             	sub    $0xc,%esp
  8002b2:	68 72 1e 80 00       	push   $0x801e72
  8002b7:	e8 a9 01 00 00       	call   800465 <cprintf>
  8002bc:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002bf:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002c6:	eb 28                	jmp    8002f0 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002c8:	a1 20 30 80 00       	mov    0x803020,%eax
  8002cd:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002d0:	81 c2 74 04 00 00    	add    $0x474,%edx
  8002d6:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8002d9:	83 ec 04             	sub    $0x4,%esp
  8002dc:	50                   	push   %eax
  8002dd:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002e0:	68 8e 1e 80 00       	push   $0x801e8e
  8002e5:	e8 7b 01 00 00       	call   800465 <cprintf>
  8002ea:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002ed:	ff 45 e4             	incl   -0x1c(%ebp)
  8002f0:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8002f4:	7e d2                	jle    8002c8 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002f6:	83 ec 0c             	sub    $0xc,%esp
  8002f9:	68 9d 1e 80 00       	push   $0x801e9d
  8002fe:	e8 62 01 00 00       	call   800465 <cprintf>
  800303:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800306:	a1 20 30 80 00       	mov    0x803020,%eax
  80030b:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800311:	83 ec 08             	sub    $0x8,%esp
  800314:	50                   	push   %eax
  800315:	68 a4 1e 80 00       	push   $0x801ea4
  80031a:	e8 46 01 00 00       	call   800465 <cprintf>
  80031f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800322:	a1 20 30 80 00       	mov    0x803020,%eax
  800327:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80032d:	83 ec 08             	sub    $0x8,%esp
  800330:	50                   	push   %eax
  800331:	68 c4 1e 80 00       	push   $0x801ec4
  800336:	e8 2a 01 00 00       	call   800465 <cprintf>
  80033b:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80033e:	83 ec 0c             	sub    $0xc,%esp
  800341:	68 84 1d 80 00       	push   $0x801d84
  800346:	e8 1a 01 00 00       	call   800465 <cprintf>
  80034b:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80034e:	e8 80 10 00 00       	call   8013d3 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800353:	e8 1f 00 00 00       	call   800377 <exit>
}
  800358:	90                   	nop
  800359:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80035c:	5b                   	pop    %ebx
  80035d:	5e                   	pop    %esi
  80035e:	5f                   	pop    %edi
  80035f:	5d                   	pop    %ebp
  800360:	c3                   	ret    

00800361 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800361:	55                   	push   %ebp
  800362:	89 e5                	mov    %esp,%ebp
  800364:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800367:	83 ec 0c             	sub    $0xc,%esp
  80036a:	6a 00                	push   $0x0
  80036c:	e8 8c 12 00 00       	call   8015fd <sys_destroy_env>
  800371:	83 c4 10             	add    $0x10,%esp
}
  800374:	90                   	nop
  800375:	c9                   	leave  
  800376:	c3                   	ret    

00800377 <exit>:

void
exit(void)
{
  800377:	55                   	push   %ebp
  800378:	89 e5                	mov    %esp,%ebp
  80037a:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80037d:	e8 e1 12 00 00       	call   801663 <sys_exit_env>
}
  800382:	90                   	nop
  800383:	c9                   	leave  
  800384:	c3                   	ret    

00800385 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800385:	55                   	push   %ebp
  800386:	89 e5                	mov    %esp,%ebp
  800388:	53                   	push   %ebx
  800389:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80038c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80038f:	8b 00                	mov    (%eax),%eax
  800391:	8d 48 01             	lea    0x1(%eax),%ecx
  800394:	8b 55 0c             	mov    0xc(%ebp),%edx
  800397:	89 0a                	mov    %ecx,(%edx)
  800399:	8b 55 08             	mov    0x8(%ebp),%edx
  80039c:	88 d1                	mov    %dl,%cl
  80039e:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003a1:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8003a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003a8:	8b 00                	mov    (%eax),%eax
  8003aa:	3d ff 00 00 00       	cmp    $0xff,%eax
  8003af:	75 30                	jne    8003e1 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8003b1:	8b 15 28 31 80 00    	mov    0x803128,%edx
  8003b7:	a0 40 30 80 00       	mov    0x803040,%al
  8003bc:	0f b6 c0             	movzbl %al,%eax
  8003bf:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003c2:	8b 09                	mov    (%ecx),%ecx
  8003c4:	89 cb                	mov    %ecx,%ebx
  8003c6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003c9:	83 c1 08             	add    $0x8,%ecx
  8003cc:	52                   	push   %edx
  8003cd:	50                   	push   %eax
  8003ce:	53                   	push   %ebx
  8003cf:	51                   	push   %ecx
  8003d0:	e8 a0 0f 00 00       	call   801375 <sys_cputs>
  8003d5:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8003d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003db:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8003e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003e4:	8b 40 04             	mov    0x4(%eax),%eax
  8003e7:	8d 50 01             	lea    0x1(%eax),%edx
  8003ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003ed:	89 50 04             	mov    %edx,0x4(%eax)
}
  8003f0:	90                   	nop
  8003f1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8003f4:	c9                   	leave  
  8003f5:	c3                   	ret    

008003f6 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8003f6:	55                   	push   %ebp
  8003f7:	89 e5                	mov    %esp,%ebp
  8003f9:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8003ff:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800406:	00 00 00 
	b.cnt = 0;
  800409:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800410:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800413:	ff 75 0c             	pushl  0xc(%ebp)
  800416:	ff 75 08             	pushl  0x8(%ebp)
  800419:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80041f:	50                   	push   %eax
  800420:	68 85 03 80 00       	push   $0x800385
  800425:	e8 5a 02 00 00       	call   800684 <vprintfmt>
  80042a:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80042d:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800433:	a0 40 30 80 00       	mov    0x803040,%al
  800438:	0f b6 c0             	movzbl %al,%eax
  80043b:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800441:	52                   	push   %edx
  800442:	50                   	push   %eax
  800443:	51                   	push   %ecx
  800444:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80044a:	83 c0 08             	add    $0x8,%eax
  80044d:	50                   	push   %eax
  80044e:	e8 22 0f 00 00       	call   801375 <sys_cputs>
  800453:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800456:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  80045d:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800463:	c9                   	leave  
  800464:	c3                   	ret    

00800465 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800465:	55                   	push   %ebp
  800466:	89 e5                	mov    %esp,%ebp
  800468:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80046b:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800472:	8d 45 0c             	lea    0xc(%ebp),%eax
  800475:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800478:	8b 45 08             	mov    0x8(%ebp),%eax
  80047b:	83 ec 08             	sub    $0x8,%esp
  80047e:	ff 75 f4             	pushl  -0xc(%ebp)
  800481:	50                   	push   %eax
  800482:	e8 6f ff ff ff       	call   8003f6 <vcprintf>
  800487:	83 c4 10             	add    $0x10,%esp
  80048a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80048d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800490:	c9                   	leave  
  800491:	c3                   	ret    

00800492 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800492:	55                   	push   %ebp
  800493:	89 e5                	mov    %esp,%ebp
  800495:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800498:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80049f:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a2:	c1 e0 08             	shl    $0x8,%eax
  8004a5:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  8004aa:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004ad:	83 c0 04             	add    $0x4,%eax
  8004b0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8004b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004b6:	83 ec 08             	sub    $0x8,%esp
  8004b9:	ff 75 f4             	pushl  -0xc(%ebp)
  8004bc:	50                   	push   %eax
  8004bd:	e8 34 ff ff ff       	call   8003f6 <vcprintf>
  8004c2:	83 c4 10             	add    $0x10,%esp
  8004c5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8004c8:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  8004cf:	07 00 00 

	return cnt;
  8004d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004d5:	c9                   	leave  
  8004d6:	c3                   	ret    

008004d7 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8004d7:	55                   	push   %ebp
  8004d8:	89 e5                	mov    %esp,%ebp
  8004da:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8004dd:	e8 d7 0e 00 00       	call   8013b9 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8004e2:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004e5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8004e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8004eb:	83 ec 08             	sub    $0x8,%esp
  8004ee:	ff 75 f4             	pushl  -0xc(%ebp)
  8004f1:	50                   	push   %eax
  8004f2:	e8 ff fe ff ff       	call   8003f6 <vcprintf>
  8004f7:	83 c4 10             	add    $0x10,%esp
  8004fa:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8004fd:	e8 d1 0e 00 00       	call   8013d3 <sys_unlock_cons>
	return cnt;
  800502:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800505:	c9                   	leave  
  800506:	c3                   	ret    

00800507 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800507:	55                   	push   %ebp
  800508:	89 e5                	mov    %esp,%ebp
  80050a:	53                   	push   %ebx
  80050b:	83 ec 14             	sub    $0x14,%esp
  80050e:	8b 45 10             	mov    0x10(%ebp),%eax
  800511:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800514:	8b 45 14             	mov    0x14(%ebp),%eax
  800517:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80051a:	8b 45 18             	mov    0x18(%ebp),%eax
  80051d:	ba 00 00 00 00       	mov    $0x0,%edx
  800522:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800525:	77 55                	ja     80057c <printnum+0x75>
  800527:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80052a:	72 05                	jb     800531 <printnum+0x2a>
  80052c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80052f:	77 4b                	ja     80057c <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800531:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800534:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800537:	8b 45 18             	mov    0x18(%ebp),%eax
  80053a:	ba 00 00 00 00       	mov    $0x0,%edx
  80053f:	52                   	push   %edx
  800540:	50                   	push   %eax
  800541:	ff 75 f4             	pushl  -0xc(%ebp)
  800544:	ff 75 f0             	pushl  -0x10(%ebp)
  800547:	e8 60 15 00 00       	call   801aac <__udivdi3>
  80054c:	83 c4 10             	add    $0x10,%esp
  80054f:	83 ec 04             	sub    $0x4,%esp
  800552:	ff 75 20             	pushl  0x20(%ebp)
  800555:	53                   	push   %ebx
  800556:	ff 75 18             	pushl  0x18(%ebp)
  800559:	52                   	push   %edx
  80055a:	50                   	push   %eax
  80055b:	ff 75 0c             	pushl  0xc(%ebp)
  80055e:	ff 75 08             	pushl  0x8(%ebp)
  800561:	e8 a1 ff ff ff       	call   800507 <printnum>
  800566:	83 c4 20             	add    $0x20,%esp
  800569:	eb 1a                	jmp    800585 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80056b:	83 ec 08             	sub    $0x8,%esp
  80056e:	ff 75 0c             	pushl  0xc(%ebp)
  800571:	ff 75 20             	pushl  0x20(%ebp)
  800574:	8b 45 08             	mov    0x8(%ebp),%eax
  800577:	ff d0                	call   *%eax
  800579:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80057c:	ff 4d 1c             	decl   0x1c(%ebp)
  80057f:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800583:	7f e6                	jg     80056b <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800585:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800588:	bb 00 00 00 00       	mov    $0x0,%ebx
  80058d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800590:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800593:	53                   	push   %ebx
  800594:	51                   	push   %ecx
  800595:	52                   	push   %edx
  800596:	50                   	push   %eax
  800597:	e8 20 16 00 00       	call   801bbc <__umoddi3>
  80059c:	83 c4 10             	add    $0x10,%esp
  80059f:	05 d4 21 80 00       	add    $0x8021d4,%eax
  8005a4:	8a 00                	mov    (%eax),%al
  8005a6:	0f be c0             	movsbl %al,%eax
  8005a9:	83 ec 08             	sub    $0x8,%esp
  8005ac:	ff 75 0c             	pushl  0xc(%ebp)
  8005af:	50                   	push   %eax
  8005b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b3:	ff d0                	call   *%eax
  8005b5:	83 c4 10             	add    $0x10,%esp
}
  8005b8:	90                   	nop
  8005b9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005bc:	c9                   	leave  
  8005bd:	c3                   	ret    

008005be <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8005be:	55                   	push   %ebp
  8005bf:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005c1:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005c5:	7e 1c                	jle    8005e3 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8005c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ca:	8b 00                	mov    (%eax),%eax
  8005cc:	8d 50 08             	lea    0x8(%eax),%edx
  8005cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d2:	89 10                	mov    %edx,(%eax)
  8005d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d7:	8b 00                	mov    (%eax),%eax
  8005d9:	83 e8 08             	sub    $0x8,%eax
  8005dc:	8b 50 04             	mov    0x4(%eax),%edx
  8005df:	8b 00                	mov    (%eax),%eax
  8005e1:	eb 40                	jmp    800623 <getuint+0x65>
	else if (lflag)
  8005e3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005e7:	74 1e                	je     800607 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8005e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ec:	8b 00                	mov    (%eax),%eax
  8005ee:	8d 50 04             	lea    0x4(%eax),%edx
  8005f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f4:	89 10                	mov    %edx,(%eax)
  8005f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f9:	8b 00                	mov    (%eax),%eax
  8005fb:	83 e8 04             	sub    $0x4,%eax
  8005fe:	8b 00                	mov    (%eax),%eax
  800600:	ba 00 00 00 00       	mov    $0x0,%edx
  800605:	eb 1c                	jmp    800623 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800607:	8b 45 08             	mov    0x8(%ebp),%eax
  80060a:	8b 00                	mov    (%eax),%eax
  80060c:	8d 50 04             	lea    0x4(%eax),%edx
  80060f:	8b 45 08             	mov    0x8(%ebp),%eax
  800612:	89 10                	mov    %edx,(%eax)
  800614:	8b 45 08             	mov    0x8(%ebp),%eax
  800617:	8b 00                	mov    (%eax),%eax
  800619:	83 e8 04             	sub    $0x4,%eax
  80061c:	8b 00                	mov    (%eax),%eax
  80061e:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800623:	5d                   	pop    %ebp
  800624:	c3                   	ret    

00800625 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800625:	55                   	push   %ebp
  800626:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800628:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80062c:	7e 1c                	jle    80064a <getint+0x25>
		return va_arg(*ap, long long);
  80062e:	8b 45 08             	mov    0x8(%ebp),%eax
  800631:	8b 00                	mov    (%eax),%eax
  800633:	8d 50 08             	lea    0x8(%eax),%edx
  800636:	8b 45 08             	mov    0x8(%ebp),%eax
  800639:	89 10                	mov    %edx,(%eax)
  80063b:	8b 45 08             	mov    0x8(%ebp),%eax
  80063e:	8b 00                	mov    (%eax),%eax
  800640:	83 e8 08             	sub    $0x8,%eax
  800643:	8b 50 04             	mov    0x4(%eax),%edx
  800646:	8b 00                	mov    (%eax),%eax
  800648:	eb 38                	jmp    800682 <getint+0x5d>
	else if (lflag)
  80064a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80064e:	74 1a                	je     80066a <getint+0x45>
		return va_arg(*ap, long);
  800650:	8b 45 08             	mov    0x8(%ebp),%eax
  800653:	8b 00                	mov    (%eax),%eax
  800655:	8d 50 04             	lea    0x4(%eax),%edx
  800658:	8b 45 08             	mov    0x8(%ebp),%eax
  80065b:	89 10                	mov    %edx,(%eax)
  80065d:	8b 45 08             	mov    0x8(%ebp),%eax
  800660:	8b 00                	mov    (%eax),%eax
  800662:	83 e8 04             	sub    $0x4,%eax
  800665:	8b 00                	mov    (%eax),%eax
  800667:	99                   	cltd   
  800668:	eb 18                	jmp    800682 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80066a:	8b 45 08             	mov    0x8(%ebp),%eax
  80066d:	8b 00                	mov    (%eax),%eax
  80066f:	8d 50 04             	lea    0x4(%eax),%edx
  800672:	8b 45 08             	mov    0x8(%ebp),%eax
  800675:	89 10                	mov    %edx,(%eax)
  800677:	8b 45 08             	mov    0x8(%ebp),%eax
  80067a:	8b 00                	mov    (%eax),%eax
  80067c:	83 e8 04             	sub    $0x4,%eax
  80067f:	8b 00                	mov    (%eax),%eax
  800681:	99                   	cltd   
}
  800682:	5d                   	pop    %ebp
  800683:	c3                   	ret    

00800684 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800684:	55                   	push   %ebp
  800685:	89 e5                	mov    %esp,%ebp
  800687:	56                   	push   %esi
  800688:	53                   	push   %ebx
  800689:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80068c:	eb 17                	jmp    8006a5 <vprintfmt+0x21>
			if (ch == '\0')
  80068e:	85 db                	test   %ebx,%ebx
  800690:	0f 84 c1 03 00 00    	je     800a57 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800696:	83 ec 08             	sub    $0x8,%esp
  800699:	ff 75 0c             	pushl  0xc(%ebp)
  80069c:	53                   	push   %ebx
  80069d:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a0:	ff d0                	call   *%eax
  8006a2:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8006a5:	8b 45 10             	mov    0x10(%ebp),%eax
  8006a8:	8d 50 01             	lea    0x1(%eax),%edx
  8006ab:	89 55 10             	mov    %edx,0x10(%ebp)
  8006ae:	8a 00                	mov    (%eax),%al
  8006b0:	0f b6 d8             	movzbl %al,%ebx
  8006b3:	83 fb 25             	cmp    $0x25,%ebx
  8006b6:	75 d6                	jne    80068e <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8006b8:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8006bc:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8006c3:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8006ca:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8006d1:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8006d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8006db:	8d 50 01             	lea    0x1(%eax),%edx
  8006de:	89 55 10             	mov    %edx,0x10(%ebp)
  8006e1:	8a 00                	mov    (%eax),%al
  8006e3:	0f b6 d8             	movzbl %al,%ebx
  8006e6:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8006e9:	83 f8 5b             	cmp    $0x5b,%eax
  8006ec:	0f 87 3d 03 00 00    	ja     800a2f <vprintfmt+0x3ab>
  8006f2:	8b 04 85 f8 21 80 00 	mov    0x8021f8(,%eax,4),%eax
  8006f9:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8006fb:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8006ff:	eb d7                	jmp    8006d8 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800701:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800705:	eb d1                	jmp    8006d8 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800707:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80070e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800711:	89 d0                	mov    %edx,%eax
  800713:	c1 e0 02             	shl    $0x2,%eax
  800716:	01 d0                	add    %edx,%eax
  800718:	01 c0                	add    %eax,%eax
  80071a:	01 d8                	add    %ebx,%eax
  80071c:	83 e8 30             	sub    $0x30,%eax
  80071f:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800722:	8b 45 10             	mov    0x10(%ebp),%eax
  800725:	8a 00                	mov    (%eax),%al
  800727:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80072a:	83 fb 2f             	cmp    $0x2f,%ebx
  80072d:	7e 3e                	jle    80076d <vprintfmt+0xe9>
  80072f:	83 fb 39             	cmp    $0x39,%ebx
  800732:	7f 39                	jg     80076d <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800734:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800737:	eb d5                	jmp    80070e <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800739:	8b 45 14             	mov    0x14(%ebp),%eax
  80073c:	83 c0 04             	add    $0x4,%eax
  80073f:	89 45 14             	mov    %eax,0x14(%ebp)
  800742:	8b 45 14             	mov    0x14(%ebp),%eax
  800745:	83 e8 04             	sub    $0x4,%eax
  800748:	8b 00                	mov    (%eax),%eax
  80074a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80074d:	eb 1f                	jmp    80076e <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80074f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800753:	79 83                	jns    8006d8 <vprintfmt+0x54>
				width = 0;
  800755:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80075c:	e9 77 ff ff ff       	jmp    8006d8 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800761:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800768:	e9 6b ff ff ff       	jmp    8006d8 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80076d:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80076e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800772:	0f 89 60 ff ff ff    	jns    8006d8 <vprintfmt+0x54>
				width = precision, precision = -1;
  800778:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80077b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80077e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800785:	e9 4e ff ff ff       	jmp    8006d8 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80078a:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80078d:	e9 46 ff ff ff       	jmp    8006d8 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800792:	8b 45 14             	mov    0x14(%ebp),%eax
  800795:	83 c0 04             	add    $0x4,%eax
  800798:	89 45 14             	mov    %eax,0x14(%ebp)
  80079b:	8b 45 14             	mov    0x14(%ebp),%eax
  80079e:	83 e8 04             	sub    $0x4,%eax
  8007a1:	8b 00                	mov    (%eax),%eax
  8007a3:	83 ec 08             	sub    $0x8,%esp
  8007a6:	ff 75 0c             	pushl  0xc(%ebp)
  8007a9:	50                   	push   %eax
  8007aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ad:	ff d0                	call   *%eax
  8007af:	83 c4 10             	add    $0x10,%esp
			break;
  8007b2:	e9 9b 02 00 00       	jmp    800a52 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8007b7:	8b 45 14             	mov    0x14(%ebp),%eax
  8007ba:	83 c0 04             	add    $0x4,%eax
  8007bd:	89 45 14             	mov    %eax,0x14(%ebp)
  8007c0:	8b 45 14             	mov    0x14(%ebp),%eax
  8007c3:	83 e8 04             	sub    $0x4,%eax
  8007c6:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8007c8:	85 db                	test   %ebx,%ebx
  8007ca:	79 02                	jns    8007ce <vprintfmt+0x14a>
				err = -err;
  8007cc:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8007ce:	83 fb 64             	cmp    $0x64,%ebx
  8007d1:	7f 0b                	jg     8007de <vprintfmt+0x15a>
  8007d3:	8b 34 9d 40 20 80 00 	mov    0x802040(,%ebx,4),%esi
  8007da:	85 f6                	test   %esi,%esi
  8007dc:	75 19                	jne    8007f7 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8007de:	53                   	push   %ebx
  8007df:	68 e5 21 80 00       	push   $0x8021e5
  8007e4:	ff 75 0c             	pushl  0xc(%ebp)
  8007e7:	ff 75 08             	pushl  0x8(%ebp)
  8007ea:	e8 70 02 00 00       	call   800a5f <printfmt>
  8007ef:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8007f2:	e9 5b 02 00 00       	jmp    800a52 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8007f7:	56                   	push   %esi
  8007f8:	68 ee 21 80 00       	push   $0x8021ee
  8007fd:	ff 75 0c             	pushl  0xc(%ebp)
  800800:	ff 75 08             	pushl  0x8(%ebp)
  800803:	e8 57 02 00 00       	call   800a5f <printfmt>
  800808:	83 c4 10             	add    $0x10,%esp
			break;
  80080b:	e9 42 02 00 00       	jmp    800a52 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800810:	8b 45 14             	mov    0x14(%ebp),%eax
  800813:	83 c0 04             	add    $0x4,%eax
  800816:	89 45 14             	mov    %eax,0x14(%ebp)
  800819:	8b 45 14             	mov    0x14(%ebp),%eax
  80081c:	83 e8 04             	sub    $0x4,%eax
  80081f:	8b 30                	mov    (%eax),%esi
  800821:	85 f6                	test   %esi,%esi
  800823:	75 05                	jne    80082a <vprintfmt+0x1a6>
				p = "(null)";
  800825:	be f1 21 80 00       	mov    $0x8021f1,%esi
			if (width > 0 && padc != '-')
  80082a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80082e:	7e 6d                	jle    80089d <vprintfmt+0x219>
  800830:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800834:	74 67                	je     80089d <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800836:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800839:	83 ec 08             	sub    $0x8,%esp
  80083c:	50                   	push   %eax
  80083d:	56                   	push   %esi
  80083e:	e8 1e 03 00 00       	call   800b61 <strnlen>
  800843:	83 c4 10             	add    $0x10,%esp
  800846:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800849:	eb 16                	jmp    800861 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80084b:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80084f:	83 ec 08             	sub    $0x8,%esp
  800852:	ff 75 0c             	pushl  0xc(%ebp)
  800855:	50                   	push   %eax
  800856:	8b 45 08             	mov    0x8(%ebp),%eax
  800859:	ff d0                	call   *%eax
  80085b:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80085e:	ff 4d e4             	decl   -0x1c(%ebp)
  800861:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800865:	7f e4                	jg     80084b <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800867:	eb 34                	jmp    80089d <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800869:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80086d:	74 1c                	je     80088b <vprintfmt+0x207>
  80086f:	83 fb 1f             	cmp    $0x1f,%ebx
  800872:	7e 05                	jle    800879 <vprintfmt+0x1f5>
  800874:	83 fb 7e             	cmp    $0x7e,%ebx
  800877:	7e 12                	jle    80088b <vprintfmt+0x207>
					putch('?', putdat);
  800879:	83 ec 08             	sub    $0x8,%esp
  80087c:	ff 75 0c             	pushl  0xc(%ebp)
  80087f:	6a 3f                	push   $0x3f
  800881:	8b 45 08             	mov    0x8(%ebp),%eax
  800884:	ff d0                	call   *%eax
  800886:	83 c4 10             	add    $0x10,%esp
  800889:	eb 0f                	jmp    80089a <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80088b:	83 ec 08             	sub    $0x8,%esp
  80088e:	ff 75 0c             	pushl  0xc(%ebp)
  800891:	53                   	push   %ebx
  800892:	8b 45 08             	mov    0x8(%ebp),%eax
  800895:	ff d0                	call   *%eax
  800897:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80089a:	ff 4d e4             	decl   -0x1c(%ebp)
  80089d:	89 f0                	mov    %esi,%eax
  80089f:	8d 70 01             	lea    0x1(%eax),%esi
  8008a2:	8a 00                	mov    (%eax),%al
  8008a4:	0f be d8             	movsbl %al,%ebx
  8008a7:	85 db                	test   %ebx,%ebx
  8008a9:	74 24                	je     8008cf <vprintfmt+0x24b>
  8008ab:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8008af:	78 b8                	js     800869 <vprintfmt+0x1e5>
  8008b1:	ff 4d e0             	decl   -0x20(%ebp)
  8008b4:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8008b8:	79 af                	jns    800869 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8008ba:	eb 13                	jmp    8008cf <vprintfmt+0x24b>
				putch(' ', putdat);
  8008bc:	83 ec 08             	sub    $0x8,%esp
  8008bf:	ff 75 0c             	pushl  0xc(%ebp)
  8008c2:	6a 20                	push   $0x20
  8008c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c7:	ff d0                	call   *%eax
  8008c9:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8008cc:	ff 4d e4             	decl   -0x1c(%ebp)
  8008cf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008d3:	7f e7                	jg     8008bc <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8008d5:	e9 78 01 00 00       	jmp    800a52 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8008da:	83 ec 08             	sub    $0x8,%esp
  8008dd:	ff 75 e8             	pushl  -0x18(%ebp)
  8008e0:	8d 45 14             	lea    0x14(%ebp),%eax
  8008e3:	50                   	push   %eax
  8008e4:	e8 3c fd ff ff       	call   800625 <getint>
  8008e9:	83 c4 10             	add    $0x10,%esp
  8008ec:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008ef:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8008f2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008f5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008f8:	85 d2                	test   %edx,%edx
  8008fa:	79 23                	jns    80091f <vprintfmt+0x29b>
				putch('-', putdat);
  8008fc:	83 ec 08             	sub    $0x8,%esp
  8008ff:	ff 75 0c             	pushl  0xc(%ebp)
  800902:	6a 2d                	push   $0x2d
  800904:	8b 45 08             	mov    0x8(%ebp),%eax
  800907:	ff d0                	call   *%eax
  800909:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80090c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80090f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800912:	f7 d8                	neg    %eax
  800914:	83 d2 00             	adc    $0x0,%edx
  800917:	f7 da                	neg    %edx
  800919:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80091c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80091f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800926:	e9 bc 00 00 00       	jmp    8009e7 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80092b:	83 ec 08             	sub    $0x8,%esp
  80092e:	ff 75 e8             	pushl  -0x18(%ebp)
  800931:	8d 45 14             	lea    0x14(%ebp),%eax
  800934:	50                   	push   %eax
  800935:	e8 84 fc ff ff       	call   8005be <getuint>
  80093a:	83 c4 10             	add    $0x10,%esp
  80093d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800940:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800943:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80094a:	e9 98 00 00 00       	jmp    8009e7 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80094f:	83 ec 08             	sub    $0x8,%esp
  800952:	ff 75 0c             	pushl  0xc(%ebp)
  800955:	6a 58                	push   $0x58
  800957:	8b 45 08             	mov    0x8(%ebp),%eax
  80095a:	ff d0                	call   *%eax
  80095c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80095f:	83 ec 08             	sub    $0x8,%esp
  800962:	ff 75 0c             	pushl  0xc(%ebp)
  800965:	6a 58                	push   $0x58
  800967:	8b 45 08             	mov    0x8(%ebp),%eax
  80096a:	ff d0                	call   *%eax
  80096c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80096f:	83 ec 08             	sub    $0x8,%esp
  800972:	ff 75 0c             	pushl  0xc(%ebp)
  800975:	6a 58                	push   $0x58
  800977:	8b 45 08             	mov    0x8(%ebp),%eax
  80097a:	ff d0                	call   *%eax
  80097c:	83 c4 10             	add    $0x10,%esp
			break;
  80097f:	e9 ce 00 00 00       	jmp    800a52 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800984:	83 ec 08             	sub    $0x8,%esp
  800987:	ff 75 0c             	pushl  0xc(%ebp)
  80098a:	6a 30                	push   $0x30
  80098c:	8b 45 08             	mov    0x8(%ebp),%eax
  80098f:	ff d0                	call   *%eax
  800991:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800994:	83 ec 08             	sub    $0x8,%esp
  800997:	ff 75 0c             	pushl  0xc(%ebp)
  80099a:	6a 78                	push   $0x78
  80099c:	8b 45 08             	mov    0x8(%ebp),%eax
  80099f:	ff d0                	call   *%eax
  8009a1:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8009a4:	8b 45 14             	mov    0x14(%ebp),%eax
  8009a7:	83 c0 04             	add    $0x4,%eax
  8009aa:	89 45 14             	mov    %eax,0x14(%ebp)
  8009ad:	8b 45 14             	mov    0x14(%ebp),%eax
  8009b0:	83 e8 04             	sub    $0x4,%eax
  8009b3:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8009b5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009b8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8009bf:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8009c6:	eb 1f                	jmp    8009e7 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8009c8:	83 ec 08             	sub    $0x8,%esp
  8009cb:	ff 75 e8             	pushl  -0x18(%ebp)
  8009ce:	8d 45 14             	lea    0x14(%ebp),%eax
  8009d1:	50                   	push   %eax
  8009d2:	e8 e7 fb ff ff       	call   8005be <getuint>
  8009d7:	83 c4 10             	add    $0x10,%esp
  8009da:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009dd:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8009e0:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8009e7:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8009eb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8009ee:	83 ec 04             	sub    $0x4,%esp
  8009f1:	52                   	push   %edx
  8009f2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8009f5:	50                   	push   %eax
  8009f6:	ff 75 f4             	pushl  -0xc(%ebp)
  8009f9:	ff 75 f0             	pushl  -0x10(%ebp)
  8009fc:	ff 75 0c             	pushl  0xc(%ebp)
  8009ff:	ff 75 08             	pushl  0x8(%ebp)
  800a02:	e8 00 fb ff ff       	call   800507 <printnum>
  800a07:	83 c4 20             	add    $0x20,%esp
			break;
  800a0a:	eb 46                	jmp    800a52 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800a0c:	83 ec 08             	sub    $0x8,%esp
  800a0f:	ff 75 0c             	pushl  0xc(%ebp)
  800a12:	53                   	push   %ebx
  800a13:	8b 45 08             	mov    0x8(%ebp),%eax
  800a16:	ff d0                	call   *%eax
  800a18:	83 c4 10             	add    $0x10,%esp
			break;
  800a1b:	eb 35                	jmp    800a52 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800a1d:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800a24:	eb 2c                	jmp    800a52 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800a26:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800a2d:	eb 23                	jmp    800a52 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800a2f:	83 ec 08             	sub    $0x8,%esp
  800a32:	ff 75 0c             	pushl  0xc(%ebp)
  800a35:	6a 25                	push   $0x25
  800a37:	8b 45 08             	mov    0x8(%ebp),%eax
  800a3a:	ff d0                	call   *%eax
  800a3c:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800a3f:	ff 4d 10             	decl   0x10(%ebp)
  800a42:	eb 03                	jmp    800a47 <vprintfmt+0x3c3>
  800a44:	ff 4d 10             	decl   0x10(%ebp)
  800a47:	8b 45 10             	mov    0x10(%ebp),%eax
  800a4a:	48                   	dec    %eax
  800a4b:	8a 00                	mov    (%eax),%al
  800a4d:	3c 25                	cmp    $0x25,%al
  800a4f:	75 f3                	jne    800a44 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a51:	90                   	nop
		}
	}
  800a52:	e9 35 fc ff ff       	jmp    80068c <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a57:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a58:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a5b:	5b                   	pop    %ebx
  800a5c:	5e                   	pop    %esi
  800a5d:	5d                   	pop    %ebp
  800a5e:	c3                   	ret    

00800a5f <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a5f:	55                   	push   %ebp
  800a60:	89 e5                	mov    %esp,%ebp
  800a62:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a65:	8d 45 10             	lea    0x10(%ebp),%eax
  800a68:	83 c0 04             	add    $0x4,%eax
  800a6b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a6e:	8b 45 10             	mov    0x10(%ebp),%eax
  800a71:	ff 75 f4             	pushl  -0xc(%ebp)
  800a74:	50                   	push   %eax
  800a75:	ff 75 0c             	pushl  0xc(%ebp)
  800a78:	ff 75 08             	pushl  0x8(%ebp)
  800a7b:	e8 04 fc ff ff       	call   800684 <vprintfmt>
  800a80:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a83:	90                   	nop
  800a84:	c9                   	leave  
  800a85:	c3                   	ret    

00800a86 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a86:	55                   	push   %ebp
  800a87:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a89:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a8c:	8b 40 08             	mov    0x8(%eax),%eax
  800a8f:	8d 50 01             	lea    0x1(%eax),%edx
  800a92:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a95:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a98:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a9b:	8b 10                	mov    (%eax),%edx
  800a9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aa0:	8b 40 04             	mov    0x4(%eax),%eax
  800aa3:	39 c2                	cmp    %eax,%edx
  800aa5:	73 12                	jae    800ab9 <sprintputch+0x33>
		*b->buf++ = ch;
  800aa7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aaa:	8b 00                	mov    (%eax),%eax
  800aac:	8d 48 01             	lea    0x1(%eax),%ecx
  800aaf:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ab2:	89 0a                	mov    %ecx,(%edx)
  800ab4:	8b 55 08             	mov    0x8(%ebp),%edx
  800ab7:	88 10                	mov    %dl,(%eax)
}
  800ab9:	90                   	nop
  800aba:	5d                   	pop    %ebp
  800abb:	c3                   	ret    

00800abc <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800abc:	55                   	push   %ebp
  800abd:	89 e5                	mov    %esp,%ebp
  800abf:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800ac2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac5:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800ac8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800acb:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ace:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad1:	01 d0                	add    %edx,%eax
  800ad3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ad6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800add:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ae1:	74 06                	je     800ae9 <vsnprintf+0x2d>
  800ae3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ae7:	7f 07                	jg     800af0 <vsnprintf+0x34>
		return -E_INVAL;
  800ae9:	b8 03 00 00 00       	mov    $0x3,%eax
  800aee:	eb 20                	jmp    800b10 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800af0:	ff 75 14             	pushl  0x14(%ebp)
  800af3:	ff 75 10             	pushl  0x10(%ebp)
  800af6:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800af9:	50                   	push   %eax
  800afa:	68 86 0a 80 00       	push   $0x800a86
  800aff:	e8 80 fb ff ff       	call   800684 <vprintfmt>
  800b04:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800b07:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b0a:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800b0d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800b10:	c9                   	leave  
  800b11:	c3                   	ret    

00800b12 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800b12:	55                   	push   %ebp
  800b13:	89 e5                	mov    %esp,%ebp
  800b15:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800b18:	8d 45 10             	lea    0x10(%ebp),%eax
  800b1b:	83 c0 04             	add    $0x4,%eax
  800b1e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800b21:	8b 45 10             	mov    0x10(%ebp),%eax
  800b24:	ff 75 f4             	pushl  -0xc(%ebp)
  800b27:	50                   	push   %eax
  800b28:	ff 75 0c             	pushl  0xc(%ebp)
  800b2b:	ff 75 08             	pushl  0x8(%ebp)
  800b2e:	e8 89 ff ff ff       	call   800abc <vsnprintf>
  800b33:	83 c4 10             	add    $0x10,%esp
  800b36:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800b39:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b3c:	c9                   	leave  
  800b3d:	c3                   	ret    

00800b3e <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800b3e:	55                   	push   %ebp
  800b3f:	89 e5                	mov    %esp,%ebp
  800b41:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800b44:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b4b:	eb 06                	jmp    800b53 <strlen+0x15>
		n++;
  800b4d:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800b50:	ff 45 08             	incl   0x8(%ebp)
  800b53:	8b 45 08             	mov    0x8(%ebp),%eax
  800b56:	8a 00                	mov    (%eax),%al
  800b58:	84 c0                	test   %al,%al
  800b5a:	75 f1                	jne    800b4d <strlen+0xf>
		n++;
	return n;
  800b5c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b5f:	c9                   	leave  
  800b60:	c3                   	ret    

00800b61 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800b61:	55                   	push   %ebp
  800b62:	89 e5                	mov    %esp,%ebp
  800b64:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b67:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b6e:	eb 09                	jmp    800b79 <strnlen+0x18>
		n++;
  800b70:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b73:	ff 45 08             	incl   0x8(%ebp)
  800b76:	ff 4d 0c             	decl   0xc(%ebp)
  800b79:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b7d:	74 09                	je     800b88 <strnlen+0x27>
  800b7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b82:	8a 00                	mov    (%eax),%al
  800b84:	84 c0                	test   %al,%al
  800b86:	75 e8                	jne    800b70 <strnlen+0xf>
		n++;
	return n;
  800b88:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b8b:	c9                   	leave  
  800b8c:	c3                   	ret    

00800b8d <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800b8d:	55                   	push   %ebp
  800b8e:	89 e5                	mov    %esp,%ebp
  800b90:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800b93:	8b 45 08             	mov    0x8(%ebp),%eax
  800b96:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800b99:	90                   	nop
  800b9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9d:	8d 50 01             	lea    0x1(%eax),%edx
  800ba0:	89 55 08             	mov    %edx,0x8(%ebp)
  800ba3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ba6:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ba9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800bac:	8a 12                	mov    (%edx),%dl
  800bae:	88 10                	mov    %dl,(%eax)
  800bb0:	8a 00                	mov    (%eax),%al
  800bb2:	84 c0                	test   %al,%al
  800bb4:	75 e4                	jne    800b9a <strcpy+0xd>
		/* do nothing */;
	return ret;
  800bb6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800bb9:	c9                   	leave  
  800bba:	c3                   	ret    

00800bbb <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800bbb:	55                   	push   %ebp
  800bbc:	89 e5                	mov    %esp,%ebp
  800bbe:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800bc1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800bc7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800bce:	eb 1f                	jmp    800bef <strncpy+0x34>
		*dst++ = *src;
  800bd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd3:	8d 50 01             	lea    0x1(%eax),%edx
  800bd6:	89 55 08             	mov    %edx,0x8(%ebp)
  800bd9:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bdc:	8a 12                	mov    (%edx),%dl
  800bde:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800be0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800be3:	8a 00                	mov    (%eax),%al
  800be5:	84 c0                	test   %al,%al
  800be7:	74 03                	je     800bec <strncpy+0x31>
			src++;
  800be9:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800bec:	ff 45 fc             	incl   -0x4(%ebp)
  800bef:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800bf2:	3b 45 10             	cmp    0x10(%ebp),%eax
  800bf5:	72 d9                	jb     800bd0 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800bf7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800bfa:	c9                   	leave  
  800bfb:	c3                   	ret    

00800bfc <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800bfc:	55                   	push   %ebp
  800bfd:	89 e5                	mov    %esp,%ebp
  800bff:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800c02:	8b 45 08             	mov    0x8(%ebp),%eax
  800c05:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800c08:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c0c:	74 30                	je     800c3e <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800c0e:	eb 16                	jmp    800c26 <strlcpy+0x2a>
			*dst++ = *src++;
  800c10:	8b 45 08             	mov    0x8(%ebp),%eax
  800c13:	8d 50 01             	lea    0x1(%eax),%edx
  800c16:	89 55 08             	mov    %edx,0x8(%ebp)
  800c19:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c1c:	8d 4a 01             	lea    0x1(%edx),%ecx
  800c1f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800c22:	8a 12                	mov    (%edx),%dl
  800c24:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800c26:	ff 4d 10             	decl   0x10(%ebp)
  800c29:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c2d:	74 09                	je     800c38 <strlcpy+0x3c>
  800c2f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c32:	8a 00                	mov    (%eax),%al
  800c34:	84 c0                	test   %al,%al
  800c36:	75 d8                	jne    800c10 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800c38:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3b:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800c3e:	8b 55 08             	mov    0x8(%ebp),%edx
  800c41:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c44:	29 c2                	sub    %eax,%edx
  800c46:	89 d0                	mov    %edx,%eax
}
  800c48:	c9                   	leave  
  800c49:	c3                   	ret    

00800c4a <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800c4a:	55                   	push   %ebp
  800c4b:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800c4d:	eb 06                	jmp    800c55 <strcmp+0xb>
		p++, q++;
  800c4f:	ff 45 08             	incl   0x8(%ebp)
  800c52:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800c55:	8b 45 08             	mov    0x8(%ebp),%eax
  800c58:	8a 00                	mov    (%eax),%al
  800c5a:	84 c0                	test   %al,%al
  800c5c:	74 0e                	je     800c6c <strcmp+0x22>
  800c5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c61:	8a 10                	mov    (%eax),%dl
  800c63:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c66:	8a 00                	mov    (%eax),%al
  800c68:	38 c2                	cmp    %al,%dl
  800c6a:	74 e3                	je     800c4f <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800c6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6f:	8a 00                	mov    (%eax),%al
  800c71:	0f b6 d0             	movzbl %al,%edx
  800c74:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c77:	8a 00                	mov    (%eax),%al
  800c79:	0f b6 c0             	movzbl %al,%eax
  800c7c:	29 c2                	sub    %eax,%edx
  800c7e:	89 d0                	mov    %edx,%eax
}
  800c80:	5d                   	pop    %ebp
  800c81:	c3                   	ret    

00800c82 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800c82:	55                   	push   %ebp
  800c83:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800c85:	eb 09                	jmp    800c90 <strncmp+0xe>
		n--, p++, q++;
  800c87:	ff 4d 10             	decl   0x10(%ebp)
  800c8a:	ff 45 08             	incl   0x8(%ebp)
  800c8d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800c90:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c94:	74 17                	je     800cad <strncmp+0x2b>
  800c96:	8b 45 08             	mov    0x8(%ebp),%eax
  800c99:	8a 00                	mov    (%eax),%al
  800c9b:	84 c0                	test   %al,%al
  800c9d:	74 0e                	je     800cad <strncmp+0x2b>
  800c9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca2:	8a 10                	mov    (%eax),%dl
  800ca4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca7:	8a 00                	mov    (%eax),%al
  800ca9:	38 c2                	cmp    %al,%dl
  800cab:	74 da                	je     800c87 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800cad:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800cb1:	75 07                	jne    800cba <strncmp+0x38>
		return 0;
  800cb3:	b8 00 00 00 00       	mov    $0x0,%eax
  800cb8:	eb 14                	jmp    800cce <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800cba:	8b 45 08             	mov    0x8(%ebp),%eax
  800cbd:	8a 00                	mov    (%eax),%al
  800cbf:	0f b6 d0             	movzbl %al,%edx
  800cc2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cc5:	8a 00                	mov    (%eax),%al
  800cc7:	0f b6 c0             	movzbl %al,%eax
  800cca:	29 c2                	sub    %eax,%edx
  800ccc:	89 d0                	mov    %edx,%eax
}
  800cce:	5d                   	pop    %ebp
  800ccf:	c3                   	ret    

00800cd0 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800cd0:	55                   	push   %ebp
  800cd1:	89 e5                	mov    %esp,%ebp
  800cd3:	83 ec 04             	sub    $0x4,%esp
  800cd6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd9:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800cdc:	eb 12                	jmp    800cf0 <strchr+0x20>
		if (*s == c)
  800cde:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce1:	8a 00                	mov    (%eax),%al
  800ce3:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ce6:	75 05                	jne    800ced <strchr+0x1d>
			return (char *) s;
  800ce8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ceb:	eb 11                	jmp    800cfe <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800ced:	ff 45 08             	incl   0x8(%ebp)
  800cf0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf3:	8a 00                	mov    (%eax),%al
  800cf5:	84 c0                	test   %al,%al
  800cf7:	75 e5                	jne    800cde <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800cf9:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800cfe:	c9                   	leave  
  800cff:	c3                   	ret    

00800d00 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800d00:	55                   	push   %ebp
  800d01:	89 e5                	mov    %esp,%ebp
  800d03:	83 ec 04             	sub    $0x4,%esp
  800d06:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d09:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800d0c:	eb 0d                	jmp    800d1b <strfind+0x1b>
		if (*s == c)
  800d0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d11:	8a 00                	mov    (%eax),%al
  800d13:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800d16:	74 0e                	je     800d26 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800d18:	ff 45 08             	incl   0x8(%ebp)
  800d1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1e:	8a 00                	mov    (%eax),%al
  800d20:	84 c0                	test   %al,%al
  800d22:	75 ea                	jne    800d0e <strfind+0xe>
  800d24:	eb 01                	jmp    800d27 <strfind+0x27>
		if (*s == c)
			break;
  800d26:	90                   	nop
	return (char *) s;
  800d27:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d2a:	c9                   	leave  
  800d2b:	c3                   	ret    

00800d2c <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800d2c:	55                   	push   %ebp
  800d2d:	89 e5                	mov    %esp,%ebp
  800d2f:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800d32:	8b 45 08             	mov    0x8(%ebp),%eax
  800d35:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800d38:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d3c:	76 63                	jbe    800da1 <memset+0x75>
		uint64 data_block = c;
  800d3e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d41:	99                   	cltd   
  800d42:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d45:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800d48:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d4b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d4e:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800d52:	c1 e0 08             	shl    $0x8,%eax
  800d55:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d58:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800d5b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d5e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d61:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800d65:	c1 e0 10             	shl    $0x10,%eax
  800d68:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d6b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d6e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d71:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d74:	89 c2                	mov    %eax,%edx
  800d76:	b8 00 00 00 00       	mov    $0x0,%eax
  800d7b:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d7e:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800d81:	eb 18                	jmp    800d9b <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800d83:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800d86:	8d 41 08             	lea    0x8(%ecx),%eax
  800d89:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800d8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d8f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d92:	89 01                	mov    %eax,(%ecx)
  800d94:	89 51 04             	mov    %edx,0x4(%ecx)
  800d97:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800d9b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d9f:	77 e2                	ja     800d83 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800da1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800da5:	74 23                	je     800dca <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800da7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800daa:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800dad:	eb 0e                	jmp    800dbd <memset+0x91>
			*p8++ = (uint8)c;
  800daf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800db2:	8d 50 01             	lea    0x1(%eax),%edx
  800db5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800db8:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dbb:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800dbd:	8b 45 10             	mov    0x10(%ebp),%eax
  800dc0:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dc3:	89 55 10             	mov    %edx,0x10(%ebp)
  800dc6:	85 c0                	test   %eax,%eax
  800dc8:	75 e5                	jne    800daf <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800dca:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800dcd:	c9                   	leave  
  800dce:	c3                   	ret    

00800dcf <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800dcf:	55                   	push   %ebp
  800dd0:	89 e5                	mov    %esp,%ebp
  800dd2:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800dd5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dd8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800ddb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dde:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800de1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800de5:	76 24                	jbe    800e0b <memcpy+0x3c>
		while(n >= 8){
  800de7:	eb 1c                	jmp    800e05 <memcpy+0x36>
			*d64 = *s64;
  800de9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dec:	8b 50 04             	mov    0x4(%eax),%edx
  800def:	8b 00                	mov    (%eax),%eax
  800df1:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800df4:	89 01                	mov    %eax,(%ecx)
  800df6:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800df9:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800dfd:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800e01:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800e05:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800e09:	77 de                	ja     800de9 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800e0b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e0f:	74 31                	je     800e42 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800e11:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e14:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800e17:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e1a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800e1d:	eb 16                	jmp    800e35 <memcpy+0x66>
			*d8++ = *s8++;
  800e1f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e22:	8d 50 01             	lea    0x1(%eax),%edx
  800e25:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800e28:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e2b:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e2e:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800e31:	8a 12                	mov    (%edx),%dl
  800e33:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800e35:	8b 45 10             	mov    0x10(%ebp),%eax
  800e38:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e3b:	89 55 10             	mov    %edx,0x10(%ebp)
  800e3e:	85 c0                	test   %eax,%eax
  800e40:	75 dd                	jne    800e1f <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800e42:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e45:	c9                   	leave  
  800e46:	c3                   	ret    

00800e47 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800e47:	55                   	push   %ebp
  800e48:	89 e5                	mov    %esp,%ebp
  800e4a:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800e4d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e50:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800e53:	8b 45 08             	mov    0x8(%ebp),%eax
  800e56:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800e59:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e5c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e5f:	73 50                	jae    800eb1 <memmove+0x6a>
  800e61:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e64:	8b 45 10             	mov    0x10(%ebp),%eax
  800e67:	01 d0                	add    %edx,%eax
  800e69:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e6c:	76 43                	jbe    800eb1 <memmove+0x6a>
		s += n;
  800e6e:	8b 45 10             	mov    0x10(%ebp),%eax
  800e71:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800e74:	8b 45 10             	mov    0x10(%ebp),%eax
  800e77:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800e7a:	eb 10                	jmp    800e8c <memmove+0x45>
			*--d = *--s;
  800e7c:	ff 4d f8             	decl   -0x8(%ebp)
  800e7f:	ff 4d fc             	decl   -0x4(%ebp)
  800e82:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e85:	8a 10                	mov    (%eax),%dl
  800e87:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e8a:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800e8c:	8b 45 10             	mov    0x10(%ebp),%eax
  800e8f:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e92:	89 55 10             	mov    %edx,0x10(%ebp)
  800e95:	85 c0                	test   %eax,%eax
  800e97:	75 e3                	jne    800e7c <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800e99:	eb 23                	jmp    800ebe <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800e9b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e9e:	8d 50 01             	lea    0x1(%eax),%edx
  800ea1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800ea4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800ea7:	8d 4a 01             	lea    0x1(%edx),%ecx
  800eaa:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800ead:	8a 12                	mov    (%edx),%dl
  800eaf:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800eb1:	8b 45 10             	mov    0x10(%ebp),%eax
  800eb4:	8d 50 ff             	lea    -0x1(%eax),%edx
  800eb7:	89 55 10             	mov    %edx,0x10(%ebp)
  800eba:	85 c0                	test   %eax,%eax
  800ebc:	75 dd                	jne    800e9b <memmove+0x54>
			*d++ = *s++;

	return dst;
  800ebe:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ec1:	c9                   	leave  
  800ec2:	c3                   	ret    

00800ec3 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800ec3:	55                   	push   %ebp
  800ec4:	89 e5                	mov    %esp,%ebp
  800ec6:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800ec9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800ecf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ed2:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800ed5:	eb 2a                	jmp    800f01 <memcmp+0x3e>
		if (*s1 != *s2)
  800ed7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800eda:	8a 10                	mov    (%eax),%dl
  800edc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800edf:	8a 00                	mov    (%eax),%al
  800ee1:	38 c2                	cmp    %al,%dl
  800ee3:	74 16                	je     800efb <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800ee5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ee8:	8a 00                	mov    (%eax),%al
  800eea:	0f b6 d0             	movzbl %al,%edx
  800eed:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ef0:	8a 00                	mov    (%eax),%al
  800ef2:	0f b6 c0             	movzbl %al,%eax
  800ef5:	29 c2                	sub    %eax,%edx
  800ef7:	89 d0                	mov    %edx,%eax
  800ef9:	eb 18                	jmp    800f13 <memcmp+0x50>
		s1++, s2++;
  800efb:	ff 45 fc             	incl   -0x4(%ebp)
  800efe:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800f01:	8b 45 10             	mov    0x10(%ebp),%eax
  800f04:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f07:	89 55 10             	mov    %edx,0x10(%ebp)
  800f0a:	85 c0                	test   %eax,%eax
  800f0c:	75 c9                	jne    800ed7 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800f0e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f13:	c9                   	leave  
  800f14:	c3                   	ret    

00800f15 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800f15:	55                   	push   %ebp
  800f16:	89 e5                	mov    %esp,%ebp
  800f18:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800f1b:	8b 55 08             	mov    0x8(%ebp),%edx
  800f1e:	8b 45 10             	mov    0x10(%ebp),%eax
  800f21:	01 d0                	add    %edx,%eax
  800f23:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800f26:	eb 15                	jmp    800f3d <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800f28:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2b:	8a 00                	mov    (%eax),%al
  800f2d:	0f b6 d0             	movzbl %al,%edx
  800f30:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f33:	0f b6 c0             	movzbl %al,%eax
  800f36:	39 c2                	cmp    %eax,%edx
  800f38:	74 0d                	je     800f47 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800f3a:	ff 45 08             	incl   0x8(%ebp)
  800f3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f40:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800f43:	72 e3                	jb     800f28 <memfind+0x13>
  800f45:	eb 01                	jmp    800f48 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800f47:	90                   	nop
	return (void *) s;
  800f48:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f4b:	c9                   	leave  
  800f4c:	c3                   	ret    

00800f4d <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800f4d:	55                   	push   %ebp
  800f4e:	89 e5                	mov    %esp,%ebp
  800f50:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800f53:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800f5a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f61:	eb 03                	jmp    800f66 <strtol+0x19>
		s++;
  800f63:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f66:	8b 45 08             	mov    0x8(%ebp),%eax
  800f69:	8a 00                	mov    (%eax),%al
  800f6b:	3c 20                	cmp    $0x20,%al
  800f6d:	74 f4                	je     800f63 <strtol+0x16>
  800f6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f72:	8a 00                	mov    (%eax),%al
  800f74:	3c 09                	cmp    $0x9,%al
  800f76:	74 eb                	je     800f63 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800f78:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7b:	8a 00                	mov    (%eax),%al
  800f7d:	3c 2b                	cmp    $0x2b,%al
  800f7f:	75 05                	jne    800f86 <strtol+0x39>
		s++;
  800f81:	ff 45 08             	incl   0x8(%ebp)
  800f84:	eb 13                	jmp    800f99 <strtol+0x4c>
	else if (*s == '-')
  800f86:	8b 45 08             	mov    0x8(%ebp),%eax
  800f89:	8a 00                	mov    (%eax),%al
  800f8b:	3c 2d                	cmp    $0x2d,%al
  800f8d:	75 0a                	jne    800f99 <strtol+0x4c>
		s++, neg = 1;
  800f8f:	ff 45 08             	incl   0x8(%ebp)
  800f92:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800f99:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f9d:	74 06                	je     800fa5 <strtol+0x58>
  800f9f:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800fa3:	75 20                	jne    800fc5 <strtol+0x78>
  800fa5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa8:	8a 00                	mov    (%eax),%al
  800faa:	3c 30                	cmp    $0x30,%al
  800fac:	75 17                	jne    800fc5 <strtol+0x78>
  800fae:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb1:	40                   	inc    %eax
  800fb2:	8a 00                	mov    (%eax),%al
  800fb4:	3c 78                	cmp    $0x78,%al
  800fb6:	75 0d                	jne    800fc5 <strtol+0x78>
		s += 2, base = 16;
  800fb8:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800fbc:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800fc3:	eb 28                	jmp    800fed <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800fc5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fc9:	75 15                	jne    800fe0 <strtol+0x93>
  800fcb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fce:	8a 00                	mov    (%eax),%al
  800fd0:	3c 30                	cmp    $0x30,%al
  800fd2:	75 0c                	jne    800fe0 <strtol+0x93>
		s++, base = 8;
  800fd4:	ff 45 08             	incl   0x8(%ebp)
  800fd7:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800fde:	eb 0d                	jmp    800fed <strtol+0xa0>
	else if (base == 0)
  800fe0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fe4:	75 07                	jne    800fed <strtol+0xa0>
		base = 10;
  800fe6:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800fed:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff0:	8a 00                	mov    (%eax),%al
  800ff2:	3c 2f                	cmp    $0x2f,%al
  800ff4:	7e 19                	jle    80100f <strtol+0xc2>
  800ff6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff9:	8a 00                	mov    (%eax),%al
  800ffb:	3c 39                	cmp    $0x39,%al
  800ffd:	7f 10                	jg     80100f <strtol+0xc2>
			dig = *s - '0';
  800fff:	8b 45 08             	mov    0x8(%ebp),%eax
  801002:	8a 00                	mov    (%eax),%al
  801004:	0f be c0             	movsbl %al,%eax
  801007:	83 e8 30             	sub    $0x30,%eax
  80100a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80100d:	eb 42                	jmp    801051 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80100f:	8b 45 08             	mov    0x8(%ebp),%eax
  801012:	8a 00                	mov    (%eax),%al
  801014:	3c 60                	cmp    $0x60,%al
  801016:	7e 19                	jle    801031 <strtol+0xe4>
  801018:	8b 45 08             	mov    0x8(%ebp),%eax
  80101b:	8a 00                	mov    (%eax),%al
  80101d:	3c 7a                	cmp    $0x7a,%al
  80101f:	7f 10                	jg     801031 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801021:	8b 45 08             	mov    0x8(%ebp),%eax
  801024:	8a 00                	mov    (%eax),%al
  801026:	0f be c0             	movsbl %al,%eax
  801029:	83 e8 57             	sub    $0x57,%eax
  80102c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80102f:	eb 20                	jmp    801051 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801031:	8b 45 08             	mov    0x8(%ebp),%eax
  801034:	8a 00                	mov    (%eax),%al
  801036:	3c 40                	cmp    $0x40,%al
  801038:	7e 39                	jle    801073 <strtol+0x126>
  80103a:	8b 45 08             	mov    0x8(%ebp),%eax
  80103d:	8a 00                	mov    (%eax),%al
  80103f:	3c 5a                	cmp    $0x5a,%al
  801041:	7f 30                	jg     801073 <strtol+0x126>
			dig = *s - 'A' + 10;
  801043:	8b 45 08             	mov    0x8(%ebp),%eax
  801046:	8a 00                	mov    (%eax),%al
  801048:	0f be c0             	movsbl %al,%eax
  80104b:	83 e8 37             	sub    $0x37,%eax
  80104e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801051:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801054:	3b 45 10             	cmp    0x10(%ebp),%eax
  801057:	7d 19                	jge    801072 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801059:	ff 45 08             	incl   0x8(%ebp)
  80105c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80105f:	0f af 45 10          	imul   0x10(%ebp),%eax
  801063:	89 c2                	mov    %eax,%edx
  801065:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801068:	01 d0                	add    %edx,%eax
  80106a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80106d:	e9 7b ff ff ff       	jmp    800fed <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801072:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801073:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801077:	74 08                	je     801081 <strtol+0x134>
		*endptr = (char *) s;
  801079:	8b 45 0c             	mov    0xc(%ebp),%eax
  80107c:	8b 55 08             	mov    0x8(%ebp),%edx
  80107f:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801081:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801085:	74 07                	je     80108e <strtol+0x141>
  801087:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80108a:	f7 d8                	neg    %eax
  80108c:	eb 03                	jmp    801091 <strtol+0x144>
  80108e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801091:	c9                   	leave  
  801092:	c3                   	ret    

00801093 <ltostr>:

void
ltostr(long value, char *str)
{
  801093:	55                   	push   %ebp
  801094:	89 e5                	mov    %esp,%ebp
  801096:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801099:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8010a0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8010a7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8010ab:	79 13                	jns    8010c0 <ltostr+0x2d>
	{
		neg = 1;
  8010ad:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8010b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b7:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8010ba:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8010bd:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8010c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c3:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8010c8:	99                   	cltd   
  8010c9:	f7 f9                	idiv   %ecx
  8010cb:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8010ce:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010d1:	8d 50 01             	lea    0x1(%eax),%edx
  8010d4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010d7:	89 c2                	mov    %eax,%edx
  8010d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010dc:	01 d0                	add    %edx,%eax
  8010de:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8010e1:	83 c2 30             	add    $0x30,%edx
  8010e4:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8010e6:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8010e9:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8010ee:	f7 e9                	imul   %ecx
  8010f0:	c1 fa 02             	sar    $0x2,%edx
  8010f3:	89 c8                	mov    %ecx,%eax
  8010f5:	c1 f8 1f             	sar    $0x1f,%eax
  8010f8:	29 c2                	sub    %eax,%edx
  8010fa:	89 d0                	mov    %edx,%eax
  8010fc:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8010ff:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801103:	75 bb                	jne    8010c0 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801105:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80110c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80110f:	48                   	dec    %eax
  801110:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801113:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801117:	74 3d                	je     801156 <ltostr+0xc3>
		start = 1 ;
  801119:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801120:	eb 34                	jmp    801156 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801122:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801125:	8b 45 0c             	mov    0xc(%ebp),%eax
  801128:	01 d0                	add    %edx,%eax
  80112a:	8a 00                	mov    (%eax),%al
  80112c:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80112f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801132:	8b 45 0c             	mov    0xc(%ebp),%eax
  801135:	01 c2                	add    %eax,%edx
  801137:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80113a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80113d:	01 c8                	add    %ecx,%eax
  80113f:	8a 00                	mov    (%eax),%al
  801141:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801143:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801146:	8b 45 0c             	mov    0xc(%ebp),%eax
  801149:	01 c2                	add    %eax,%edx
  80114b:	8a 45 eb             	mov    -0x15(%ebp),%al
  80114e:	88 02                	mov    %al,(%edx)
		start++ ;
  801150:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801153:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801156:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801159:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80115c:	7c c4                	jl     801122 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80115e:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801161:	8b 45 0c             	mov    0xc(%ebp),%eax
  801164:	01 d0                	add    %edx,%eax
  801166:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801169:	90                   	nop
  80116a:	c9                   	leave  
  80116b:	c3                   	ret    

0080116c <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80116c:	55                   	push   %ebp
  80116d:	89 e5                	mov    %esp,%ebp
  80116f:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801172:	ff 75 08             	pushl  0x8(%ebp)
  801175:	e8 c4 f9 ff ff       	call   800b3e <strlen>
  80117a:	83 c4 04             	add    $0x4,%esp
  80117d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801180:	ff 75 0c             	pushl  0xc(%ebp)
  801183:	e8 b6 f9 ff ff       	call   800b3e <strlen>
  801188:	83 c4 04             	add    $0x4,%esp
  80118b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80118e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801195:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80119c:	eb 17                	jmp    8011b5 <strcconcat+0x49>
		final[s] = str1[s] ;
  80119e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8011a4:	01 c2                	add    %eax,%edx
  8011a6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8011a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ac:	01 c8                	add    %ecx,%eax
  8011ae:	8a 00                	mov    (%eax),%al
  8011b0:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8011b2:	ff 45 fc             	incl   -0x4(%ebp)
  8011b5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011b8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8011bb:	7c e1                	jl     80119e <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8011bd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8011c4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8011cb:	eb 1f                	jmp    8011ec <strcconcat+0x80>
		final[s++] = str2[i] ;
  8011cd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011d0:	8d 50 01             	lea    0x1(%eax),%edx
  8011d3:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8011d6:	89 c2                	mov    %eax,%edx
  8011d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8011db:	01 c2                	add    %eax,%edx
  8011dd:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8011e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011e3:	01 c8                	add    %ecx,%eax
  8011e5:	8a 00                	mov    (%eax),%al
  8011e7:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8011e9:	ff 45 f8             	incl   -0x8(%ebp)
  8011ec:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011ef:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8011f2:	7c d9                	jl     8011cd <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8011f4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011f7:	8b 45 10             	mov    0x10(%ebp),%eax
  8011fa:	01 d0                	add    %edx,%eax
  8011fc:	c6 00 00             	movb   $0x0,(%eax)
}
  8011ff:	90                   	nop
  801200:	c9                   	leave  
  801201:	c3                   	ret    

00801202 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801202:	55                   	push   %ebp
  801203:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801205:	8b 45 14             	mov    0x14(%ebp),%eax
  801208:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80120e:	8b 45 14             	mov    0x14(%ebp),%eax
  801211:	8b 00                	mov    (%eax),%eax
  801213:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80121a:	8b 45 10             	mov    0x10(%ebp),%eax
  80121d:	01 d0                	add    %edx,%eax
  80121f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801225:	eb 0c                	jmp    801233 <strsplit+0x31>
			*string++ = 0;
  801227:	8b 45 08             	mov    0x8(%ebp),%eax
  80122a:	8d 50 01             	lea    0x1(%eax),%edx
  80122d:	89 55 08             	mov    %edx,0x8(%ebp)
  801230:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801233:	8b 45 08             	mov    0x8(%ebp),%eax
  801236:	8a 00                	mov    (%eax),%al
  801238:	84 c0                	test   %al,%al
  80123a:	74 18                	je     801254 <strsplit+0x52>
  80123c:	8b 45 08             	mov    0x8(%ebp),%eax
  80123f:	8a 00                	mov    (%eax),%al
  801241:	0f be c0             	movsbl %al,%eax
  801244:	50                   	push   %eax
  801245:	ff 75 0c             	pushl  0xc(%ebp)
  801248:	e8 83 fa ff ff       	call   800cd0 <strchr>
  80124d:	83 c4 08             	add    $0x8,%esp
  801250:	85 c0                	test   %eax,%eax
  801252:	75 d3                	jne    801227 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801254:	8b 45 08             	mov    0x8(%ebp),%eax
  801257:	8a 00                	mov    (%eax),%al
  801259:	84 c0                	test   %al,%al
  80125b:	74 5a                	je     8012b7 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80125d:	8b 45 14             	mov    0x14(%ebp),%eax
  801260:	8b 00                	mov    (%eax),%eax
  801262:	83 f8 0f             	cmp    $0xf,%eax
  801265:	75 07                	jne    80126e <strsplit+0x6c>
		{
			return 0;
  801267:	b8 00 00 00 00       	mov    $0x0,%eax
  80126c:	eb 66                	jmp    8012d4 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80126e:	8b 45 14             	mov    0x14(%ebp),%eax
  801271:	8b 00                	mov    (%eax),%eax
  801273:	8d 48 01             	lea    0x1(%eax),%ecx
  801276:	8b 55 14             	mov    0x14(%ebp),%edx
  801279:	89 0a                	mov    %ecx,(%edx)
  80127b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801282:	8b 45 10             	mov    0x10(%ebp),%eax
  801285:	01 c2                	add    %eax,%edx
  801287:	8b 45 08             	mov    0x8(%ebp),%eax
  80128a:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80128c:	eb 03                	jmp    801291 <strsplit+0x8f>
			string++;
  80128e:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801291:	8b 45 08             	mov    0x8(%ebp),%eax
  801294:	8a 00                	mov    (%eax),%al
  801296:	84 c0                	test   %al,%al
  801298:	74 8b                	je     801225 <strsplit+0x23>
  80129a:	8b 45 08             	mov    0x8(%ebp),%eax
  80129d:	8a 00                	mov    (%eax),%al
  80129f:	0f be c0             	movsbl %al,%eax
  8012a2:	50                   	push   %eax
  8012a3:	ff 75 0c             	pushl  0xc(%ebp)
  8012a6:	e8 25 fa ff ff       	call   800cd0 <strchr>
  8012ab:	83 c4 08             	add    $0x8,%esp
  8012ae:	85 c0                	test   %eax,%eax
  8012b0:	74 dc                	je     80128e <strsplit+0x8c>
			string++;
	}
  8012b2:	e9 6e ff ff ff       	jmp    801225 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8012b7:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8012b8:	8b 45 14             	mov    0x14(%ebp),%eax
  8012bb:	8b 00                	mov    (%eax),%eax
  8012bd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8012c4:	8b 45 10             	mov    0x10(%ebp),%eax
  8012c7:	01 d0                	add    %edx,%eax
  8012c9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8012cf:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8012d4:	c9                   	leave  
  8012d5:	c3                   	ret    

008012d6 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8012d6:	55                   	push   %ebp
  8012d7:	89 e5                	mov    %esp,%ebp
  8012d9:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8012dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8012df:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8012e2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012e9:	eb 4a                	jmp    801335 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8012eb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f1:	01 c2                	add    %eax,%edx
  8012f3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f9:	01 c8                	add    %ecx,%eax
  8012fb:	8a 00                	mov    (%eax),%al
  8012fd:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8012ff:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801302:	8b 45 0c             	mov    0xc(%ebp),%eax
  801305:	01 d0                	add    %edx,%eax
  801307:	8a 00                	mov    (%eax),%al
  801309:	3c 40                	cmp    $0x40,%al
  80130b:	7e 25                	jle    801332 <str2lower+0x5c>
  80130d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801310:	8b 45 0c             	mov    0xc(%ebp),%eax
  801313:	01 d0                	add    %edx,%eax
  801315:	8a 00                	mov    (%eax),%al
  801317:	3c 5a                	cmp    $0x5a,%al
  801319:	7f 17                	jg     801332 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80131b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80131e:	8b 45 08             	mov    0x8(%ebp),%eax
  801321:	01 d0                	add    %edx,%eax
  801323:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801326:	8b 55 08             	mov    0x8(%ebp),%edx
  801329:	01 ca                	add    %ecx,%edx
  80132b:	8a 12                	mov    (%edx),%dl
  80132d:	83 c2 20             	add    $0x20,%edx
  801330:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801332:	ff 45 fc             	incl   -0x4(%ebp)
  801335:	ff 75 0c             	pushl  0xc(%ebp)
  801338:	e8 01 f8 ff ff       	call   800b3e <strlen>
  80133d:	83 c4 04             	add    $0x4,%esp
  801340:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801343:	7f a6                	jg     8012eb <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801345:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801348:	c9                   	leave  
  801349:	c3                   	ret    

0080134a <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80134a:	55                   	push   %ebp
  80134b:	89 e5                	mov    %esp,%ebp
  80134d:	57                   	push   %edi
  80134e:	56                   	push   %esi
  80134f:	53                   	push   %ebx
  801350:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801353:	8b 45 08             	mov    0x8(%ebp),%eax
  801356:	8b 55 0c             	mov    0xc(%ebp),%edx
  801359:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80135c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80135f:	8b 7d 18             	mov    0x18(%ebp),%edi
  801362:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801365:	cd 30                	int    $0x30
  801367:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80136a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80136d:	83 c4 10             	add    $0x10,%esp
  801370:	5b                   	pop    %ebx
  801371:	5e                   	pop    %esi
  801372:	5f                   	pop    %edi
  801373:	5d                   	pop    %ebp
  801374:	c3                   	ret    

00801375 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801375:	55                   	push   %ebp
  801376:	89 e5                	mov    %esp,%ebp
  801378:	83 ec 04             	sub    $0x4,%esp
  80137b:	8b 45 10             	mov    0x10(%ebp),%eax
  80137e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801381:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801384:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801388:	8b 45 08             	mov    0x8(%ebp),%eax
  80138b:	6a 00                	push   $0x0
  80138d:	51                   	push   %ecx
  80138e:	52                   	push   %edx
  80138f:	ff 75 0c             	pushl  0xc(%ebp)
  801392:	50                   	push   %eax
  801393:	6a 00                	push   $0x0
  801395:	e8 b0 ff ff ff       	call   80134a <syscall>
  80139a:	83 c4 18             	add    $0x18,%esp
}
  80139d:	90                   	nop
  80139e:	c9                   	leave  
  80139f:	c3                   	ret    

008013a0 <sys_cgetc>:

int
sys_cgetc(void)
{
  8013a0:	55                   	push   %ebp
  8013a1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8013a3:	6a 00                	push   $0x0
  8013a5:	6a 00                	push   $0x0
  8013a7:	6a 00                	push   $0x0
  8013a9:	6a 00                	push   $0x0
  8013ab:	6a 00                	push   $0x0
  8013ad:	6a 02                	push   $0x2
  8013af:	e8 96 ff ff ff       	call   80134a <syscall>
  8013b4:	83 c4 18             	add    $0x18,%esp
}
  8013b7:	c9                   	leave  
  8013b8:	c3                   	ret    

008013b9 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8013b9:	55                   	push   %ebp
  8013ba:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8013bc:	6a 00                	push   $0x0
  8013be:	6a 00                	push   $0x0
  8013c0:	6a 00                	push   $0x0
  8013c2:	6a 00                	push   $0x0
  8013c4:	6a 00                	push   $0x0
  8013c6:	6a 03                	push   $0x3
  8013c8:	e8 7d ff ff ff       	call   80134a <syscall>
  8013cd:	83 c4 18             	add    $0x18,%esp
}
  8013d0:	90                   	nop
  8013d1:	c9                   	leave  
  8013d2:	c3                   	ret    

008013d3 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8013d3:	55                   	push   %ebp
  8013d4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8013d6:	6a 00                	push   $0x0
  8013d8:	6a 00                	push   $0x0
  8013da:	6a 00                	push   $0x0
  8013dc:	6a 00                	push   $0x0
  8013de:	6a 00                	push   $0x0
  8013e0:	6a 04                	push   $0x4
  8013e2:	e8 63 ff ff ff       	call   80134a <syscall>
  8013e7:	83 c4 18             	add    $0x18,%esp
}
  8013ea:	90                   	nop
  8013eb:	c9                   	leave  
  8013ec:	c3                   	ret    

008013ed <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8013ed:	55                   	push   %ebp
  8013ee:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8013f0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f6:	6a 00                	push   $0x0
  8013f8:	6a 00                	push   $0x0
  8013fa:	6a 00                	push   $0x0
  8013fc:	52                   	push   %edx
  8013fd:	50                   	push   %eax
  8013fe:	6a 08                	push   $0x8
  801400:	e8 45 ff ff ff       	call   80134a <syscall>
  801405:	83 c4 18             	add    $0x18,%esp
}
  801408:	c9                   	leave  
  801409:	c3                   	ret    

0080140a <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80140a:	55                   	push   %ebp
  80140b:	89 e5                	mov    %esp,%ebp
  80140d:	56                   	push   %esi
  80140e:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80140f:	8b 75 18             	mov    0x18(%ebp),%esi
  801412:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801415:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801418:	8b 55 0c             	mov    0xc(%ebp),%edx
  80141b:	8b 45 08             	mov    0x8(%ebp),%eax
  80141e:	56                   	push   %esi
  80141f:	53                   	push   %ebx
  801420:	51                   	push   %ecx
  801421:	52                   	push   %edx
  801422:	50                   	push   %eax
  801423:	6a 09                	push   $0x9
  801425:	e8 20 ff ff ff       	call   80134a <syscall>
  80142a:	83 c4 18             	add    $0x18,%esp
}
  80142d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801430:	5b                   	pop    %ebx
  801431:	5e                   	pop    %esi
  801432:	5d                   	pop    %ebp
  801433:	c3                   	ret    

00801434 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801434:	55                   	push   %ebp
  801435:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801437:	6a 00                	push   $0x0
  801439:	6a 00                	push   $0x0
  80143b:	6a 00                	push   $0x0
  80143d:	6a 00                	push   $0x0
  80143f:	ff 75 08             	pushl  0x8(%ebp)
  801442:	6a 0a                	push   $0xa
  801444:	e8 01 ff ff ff       	call   80134a <syscall>
  801449:	83 c4 18             	add    $0x18,%esp
}
  80144c:	c9                   	leave  
  80144d:	c3                   	ret    

0080144e <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80144e:	55                   	push   %ebp
  80144f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801451:	6a 00                	push   $0x0
  801453:	6a 00                	push   $0x0
  801455:	6a 00                	push   $0x0
  801457:	ff 75 0c             	pushl  0xc(%ebp)
  80145a:	ff 75 08             	pushl  0x8(%ebp)
  80145d:	6a 0b                	push   $0xb
  80145f:	e8 e6 fe ff ff       	call   80134a <syscall>
  801464:	83 c4 18             	add    $0x18,%esp
}
  801467:	c9                   	leave  
  801468:	c3                   	ret    

00801469 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801469:	55                   	push   %ebp
  80146a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80146c:	6a 00                	push   $0x0
  80146e:	6a 00                	push   $0x0
  801470:	6a 00                	push   $0x0
  801472:	6a 00                	push   $0x0
  801474:	6a 00                	push   $0x0
  801476:	6a 0c                	push   $0xc
  801478:	e8 cd fe ff ff       	call   80134a <syscall>
  80147d:	83 c4 18             	add    $0x18,%esp
}
  801480:	c9                   	leave  
  801481:	c3                   	ret    

00801482 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801482:	55                   	push   %ebp
  801483:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801485:	6a 00                	push   $0x0
  801487:	6a 00                	push   $0x0
  801489:	6a 00                	push   $0x0
  80148b:	6a 00                	push   $0x0
  80148d:	6a 00                	push   $0x0
  80148f:	6a 0d                	push   $0xd
  801491:	e8 b4 fe ff ff       	call   80134a <syscall>
  801496:	83 c4 18             	add    $0x18,%esp
}
  801499:	c9                   	leave  
  80149a:	c3                   	ret    

0080149b <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80149b:	55                   	push   %ebp
  80149c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80149e:	6a 00                	push   $0x0
  8014a0:	6a 00                	push   $0x0
  8014a2:	6a 00                	push   $0x0
  8014a4:	6a 00                	push   $0x0
  8014a6:	6a 00                	push   $0x0
  8014a8:	6a 0e                	push   $0xe
  8014aa:	e8 9b fe ff ff       	call   80134a <syscall>
  8014af:	83 c4 18             	add    $0x18,%esp
}
  8014b2:	c9                   	leave  
  8014b3:	c3                   	ret    

008014b4 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8014b4:	55                   	push   %ebp
  8014b5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8014b7:	6a 00                	push   $0x0
  8014b9:	6a 00                	push   $0x0
  8014bb:	6a 00                	push   $0x0
  8014bd:	6a 00                	push   $0x0
  8014bf:	6a 00                	push   $0x0
  8014c1:	6a 0f                	push   $0xf
  8014c3:	e8 82 fe ff ff       	call   80134a <syscall>
  8014c8:	83 c4 18             	add    $0x18,%esp
}
  8014cb:	c9                   	leave  
  8014cc:	c3                   	ret    

008014cd <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8014cd:	55                   	push   %ebp
  8014ce:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8014d0:	6a 00                	push   $0x0
  8014d2:	6a 00                	push   $0x0
  8014d4:	6a 00                	push   $0x0
  8014d6:	6a 00                	push   $0x0
  8014d8:	ff 75 08             	pushl  0x8(%ebp)
  8014db:	6a 10                	push   $0x10
  8014dd:	e8 68 fe ff ff       	call   80134a <syscall>
  8014e2:	83 c4 18             	add    $0x18,%esp
}
  8014e5:	c9                   	leave  
  8014e6:	c3                   	ret    

008014e7 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8014e7:	55                   	push   %ebp
  8014e8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8014ea:	6a 00                	push   $0x0
  8014ec:	6a 00                	push   $0x0
  8014ee:	6a 00                	push   $0x0
  8014f0:	6a 00                	push   $0x0
  8014f2:	6a 00                	push   $0x0
  8014f4:	6a 11                	push   $0x11
  8014f6:	e8 4f fe ff ff       	call   80134a <syscall>
  8014fb:	83 c4 18             	add    $0x18,%esp
}
  8014fe:	90                   	nop
  8014ff:	c9                   	leave  
  801500:	c3                   	ret    

00801501 <sys_cputc>:

void
sys_cputc(const char c)
{
  801501:	55                   	push   %ebp
  801502:	89 e5                	mov    %esp,%ebp
  801504:	83 ec 04             	sub    $0x4,%esp
  801507:	8b 45 08             	mov    0x8(%ebp),%eax
  80150a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80150d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801511:	6a 00                	push   $0x0
  801513:	6a 00                	push   $0x0
  801515:	6a 00                	push   $0x0
  801517:	6a 00                	push   $0x0
  801519:	50                   	push   %eax
  80151a:	6a 01                	push   $0x1
  80151c:	e8 29 fe ff ff       	call   80134a <syscall>
  801521:	83 c4 18             	add    $0x18,%esp
}
  801524:	90                   	nop
  801525:	c9                   	leave  
  801526:	c3                   	ret    

00801527 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801527:	55                   	push   %ebp
  801528:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80152a:	6a 00                	push   $0x0
  80152c:	6a 00                	push   $0x0
  80152e:	6a 00                	push   $0x0
  801530:	6a 00                	push   $0x0
  801532:	6a 00                	push   $0x0
  801534:	6a 14                	push   $0x14
  801536:	e8 0f fe ff ff       	call   80134a <syscall>
  80153b:	83 c4 18             	add    $0x18,%esp
}
  80153e:	90                   	nop
  80153f:	c9                   	leave  
  801540:	c3                   	ret    

00801541 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801541:	55                   	push   %ebp
  801542:	89 e5                	mov    %esp,%ebp
  801544:	83 ec 04             	sub    $0x4,%esp
  801547:	8b 45 10             	mov    0x10(%ebp),%eax
  80154a:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80154d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801550:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801554:	8b 45 08             	mov    0x8(%ebp),%eax
  801557:	6a 00                	push   $0x0
  801559:	51                   	push   %ecx
  80155a:	52                   	push   %edx
  80155b:	ff 75 0c             	pushl  0xc(%ebp)
  80155e:	50                   	push   %eax
  80155f:	6a 15                	push   $0x15
  801561:	e8 e4 fd ff ff       	call   80134a <syscall>
  801566:	83 c4 18             	add    $0x18,%esp
}
  801569:	c9                   	leave  
  80156a:	c3                   	ret    

0080156b <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80156b:	55                   	push   %ebp
  80156c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80156e:	8b 55 10             	mov    0x10(%ebp),%edx
  801571:	8b 45 0c             	mov    0xc(%ebp),%eax
  801574:	6a 00                	push   $0x0
  801576:	6a 00                	push   $0x0
  801578:	52                   	push   %edx
  801579:	50                   	push   %eax
  80157a:	ff 75 08             	pushl  0x8(%ebp)
  80157d:	6a 16                	push   $0x16
  80157f:	e8 c6 fd ff ff       	call   80134a <syscall>
  801584:	83 c4 18             	add    $0x18,%esp
}
  801587:	c9                   	leave  
  801588:	c3                   	ret    

00801589 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801589:	55                   	push   %ebp
  80158a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80158c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80158f:	8b 45 08             	mov    0x8(%ebp),%eax
  801592:	6a 00                	push   $0x0
  801594:	6a 00                	push   $0x0
  801596:	6a 00                	push   $0x0
  801598:	52                   	push   %edx
  801599:	50                   	push   %eax
  80159a:	6a 17                	push   $0x17
  80159c:	e8 a9 fd ff ff       	call   80134a <syscall>
  8015a1:	83 c4 18             	add    $0x18,%esp
}
  8015a4:	c9                   	leave  
  8015a5:	c3                   	ret    

008015a6 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8015a6:	55                   	push   %ebp
  8015a7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8015a9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8015af:	6a 00                	push   $0x0
  8015b1:	6a 00                	push   $0x0
  8015b3:	6a 00                	push   $0x0
  8015b5:	52                   	push   %edx
  8015b6:	50                   	push   %eax
  8015b7:	6a 18                	push   $0x18
  8015b9:	e8 8c fd ff ff       	call   80134a <syscall>
  8015be:	83 c4 18             	add    $0x18,%esp
}
  8015c1:	c9                   	leave  
  8015c2:	c3                   	ret    

008015c3 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8015c3:	55                   	push   %ebp
  8015c4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8015c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c9:	6a 00                	push   $0x0
  8015cb:	ff 75 14             	pushl  0x14(%ebp)
  8015ce:	ff 75 10             	pushl  0x10(%ebp)
  8015d1:	ff 75 0c             	pushl  0xc(%ebp)
  8015d4:	50                   	push   %eax
  8015d5:	6a 19                	push   $0x19
  8015d7:	e8 6e fd ff ff       	call   80134a <syscall>
  8015dc:	83 c4 18             	add    $0x18,%esp
}
  8015df:	c9                   	leave  
  8015e0:	c3                   	ret    

008015e1 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8015e1:	55                   	push   %ebp
  8015e2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8015e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e7:	6a 00                	push   $0x0
  8015e9:	6a 00                	push   $0x0
  8015eb:	6a 00                	push   $0x0
  8015ed:	6a 00                	push   $0x0
  8015ef:	50                   	push   %eax
  8015f0:	6a 1a                	push   $0x1a
  8015f2:	e8 53 fd ff ff       	call   80134a <syscall>
  8015f7:	83 c4 18             	add    $0x18,%esp
}
  8015fa:	90                   	nop
  8015fb:	c9                   	leave  
  8015fc:	c3                   	ret    

008015fd <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8015fd:	55                   	push   %ebp
  8015fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801600:	8b 45 08             	mov    0x8(%ebp),%eax
  801603:	6a 00                	push   $0x0
  801605:	6a 00                	push   $0x0
  801607:	6a 00                	push   $0x0
  801609:	6a 00                	push   $0x0
  80160b:	50                   	push   %eax
  80160c:	6a 1b                	push   $0x1b
  80160e:	e8 37 fd ff ff       	call   80134a <syscall>
  801613:	83 c4 18             	add    $0x18,%esp
}
  801616:	c9                   	leave  
  801617:	c3                   	ret    

00801618 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801618:	55                   	push   %ebp
  801619:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80161b:	6a 00                	push   $0x0
  80161d:	6a 00                	push   $0x0
  80161f:	6a 00                	push   $0x0
  801621:	6a 00                	push   $0x0
  801623:	6a 00                	push   $0x0
  801625:	6a 05                	push   $0x5
  801627:	e8 1e fd ff ff       	call   80134a <syscall>
  80162c:	83 c4 18             	add    $0x18,%esp
}
  80162f:	c9                   	leave  
  801630:	c3                   	ret    

00801631 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801631:	55                   	push   %ebp
  801632:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801634:	6a 00                	push   $0x0
  801636:	6a 00                	push   $0x0
  801638:	6a 00                	push   $0x0
  80163a:	6a 00                	push   $0x0
  80163c:	6a 00                	push   $0x0
  80163e:	6a 06                	push   $0x6
  801640:	e8 05 fd ff ff       	call   80134a <syscall>
  801645:	83 c4 18             	add    $0x18,%esp
}
  801648:	c9                   	leave  
  801649:	c3                   	ret    

0080164a <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80164a:	55                   	push   %ebp
  80164b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80164d:	6a 00                	push   $0x0
  80164f:	6a 00                	push   $0x0
  801651:	6a 00                	push   $0x0
  801653:	6a 00                	push   $0x0
  801655:	6a 00                	push   $0x0
  801657:	6a 07                	push   $0x7
  801659:	e8 ec fc ff ff       	call   80134a <syscall>
  80165e:	83 c4 18             	add    $0x18,%esp
}
  801661:	c9                   	leave  
  801662:	c3                   	ret    

00801663 <sys_exit_env>:


void sys_exit_env(void)
{
  801663:	55                   	push   %ebp
  801664:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801666:	6a 00                	push   $0x0
  801668:	6a 00                	push   $0x0
  80166a:	6a 00                	push   $0x0
  80166c:	6a 00                	push   $0x0
  80166e:	6a 00                	push   $0x0
  801670:	6a 1c                	push   $0x1c
  801672:	e8 d3 fc ff ff       	call   80134a <syscall>
  801677:	83 c4 18             	add    $0x18,%esp
}
  80167a:	90                   	nop
  80167b:	c9                   	leave  
  80167c:	c3                   	ret    

0080167d <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80167d:	55                   	push   %ebp
  80167e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801680:	6a 00                	push   $0x0
  801682:	6a 00                	push   $0x0
  801684:	ff 75 10             	pushl  0x10(%ebp)
  801687:	ff 75 0c             	pushl  0xc(%ebp)
  80168a:	ff 75 08             	pushl  0x8(%ebp)
  80168d:	6a 13                	push   $0x13
  80168f:	e8 b6 fc ff ff       	call   80134a <syscall>
  801694:	83 c4 18             	add    $0x18,%esp
	return ;
  801697:	90                   	nop
}
  801698:	c9                   	leave  
  801699:	c3                   	ret    

0080169a <sys_rcr2>:
uint32 sys_rcr2()
{
  80169a:	55                   	push   %ebp
  80169b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80169d:	6a 00                	push   $0x0
  80169f:	6a 00                	push   $0x0
  8016a1:	6a 00                	push   $0x0
  8016a3:	6a 00                	push   $0x0
  8016a5:	6a 00                	push   $0x0
  8016a7:	6a 1e                	push   $0x1e
  8016a9:	e8 9c fc ff ff       	call   80134a <syscall>
  8016ae:	83 c4 18             	add    $0x18,%esp
}
  8016b1:	c9                   	leave  
  8016b2:	c3                   	ret    

008016b3 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8016b3:	55                   	push   %ebp
  8016b4:	89 e5                	mov    %esp,%ebp
  8016b6:	83 ec 04             	sub    $0x4,%esp
  8016b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016bc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8016bf:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8016c3:	6a 00                	push   $0x0
  8016c5:	6a 00                	push   $0x0
  8016c7:	6a 00                	push   $0x0
  8016c9:	6a 00                	push   $0x0
  8016cb:	50                   	push   %eax
  8016cc:	6a 1f                	push   $0x1f
  8016ce:	e8 77 fc ff ff       	call   80134a <syscall>
  8016d3:	83 c4 18             	add    $0x18,%esp
	return ;
  8016d6:	90                   	nop
}
  8016d7:	c9                   	leave  
  8016d8:	c3                   	ret    

008016d9 <rsttst>:
void rsttst()
{
  8016d9:	55                   	push   %ebp
  8016da:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8016dc:	6a 00                	push   $0x0
  8016de:	6a 00                	push   $0x0
  8016e0:	6a 00                	push   $0x0
  8016e2:	6a 00                	push   $0x0
  8016e4:	6a 00                	push   $0x0
  8016e6:	6a 21                	push   $0x21
  8016e8:	e8 5d fc ff ff       	call   80134a <syscall>
  8016ed:	83 c4 18             	add    $0x18,%esp
	return ;
  8016f0:	90                   	nop
}
  8016f1:	c9                   	leave  
  8016f2:	c3                   	ret    

008016f3 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8016f3:	55                   	push   %ebp
  8016f4:	89 e5                	mov    %esp,%ebp
  8016f6:	83 ec 04             	sub    $0x4,%esp
  8016f9:	8b 45 14             	mov    0x14(%ebp),%eax
  8016fc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8016ff:	8b 55 18             	mov    0x18(%ebp),%edx
  801702:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801706:	52                   	push   %edx
  801707:	50                   	push   %eax
  801708:	ff 75 10             	pushl  0x10(%ebp)
  80170b:	ff 75 0c             	pushl  0xc(%ebp)
  80170e:	ff 75 08             	pushl  0x8(%ebp)
  801711:	6a 20                	push   $0x20
  801713:	e8 32 fc ff ff       	call   80134a <syscall>
  801718:	83 c4 18             	add    $0x18,%esp
	return ;
  80171b:	90                   	nop
}
  80171c:	c9                   	leave  
  80171d:	c3                   	ret    

0080171e <chktst>:
void chktst(uint32 n)
{
  80171e:	55                   	push   %ebp
  80171f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801721:	6a 00                	push   $0x0
  801723:	6a 00                	push   $0x0
  801725:	6a 00                	push   $0x0
  801727:	6a 00                	push   $0x0
  801729:	ff 75 08             	pushl  0x8(%ebp)
  80172c:	6a 22                	push   $0x22
  80172e:	e8 17 fc ff ff       	call   80134a <syscall>
  801733:	83 c4 18             	add    $0x18,%esp
	return ;
  801736:	90                   	nop
}
  801737:	c9                   	leave  
  801738:	c3                   	ret    

00801739 <inctst>:

void inctst()
{
  801739:	55                   	push   %ebp
  80173a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80173c:	6a 00                	push   $0x0
  80173e:	6a 00                	push   $0x0
  801740:	6a 00                	push   $0x0
  801742:	6a 00                	push   $0x0
  801744:	6a 00                	push   $0x0
  801746:	6a 23                	push   $0x23
  801748:	e8 fd fb ff ff       	call   80134a <syscall>
  80174d:	83 c4 18             	add    $0x18,%esp
	return ;
  801750:	90                   	nop
}
  801751:	c9                   	leave  
  801752:	c3                   	ret    

00801753 <gettst>:
uint32 gettst()
{
  801753:	55                   	push   %ebp
  801754:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801756:	6a 00                	push   $0x0
  801758:	6a 00                	push   $0x0
  80175a:	6a 00                	push   $0x0
  80175c:	6a 00                	push   $0x0
  80175e:	6a 00                	push   $0x0
  801760:	6a 24                	push   $0x24
  801762:	e8 e3 fb ff ff       	call   80134a <syscall>
  801767:	83 c4 18             	add    $0x18,%esp
}
  80176a:	c9                   	leave  
  80176b:	c3                   	ret    

0080176c <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80176c:	55                   	push   %ebp
  80176d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80176f:	6a 00                	push   $0x0
  801771:	6a 00                	push   $0x0
  801773:	6a 00                	push   $0x0
  801775:	6a 00                	push   $0x0
  801777:	6a 00                	push   $0x0
  801779:	6a 25                	push   $0x25
  80177b:	e8 ca fb ff ff       	call   80134a <syscall>
  801780:	83 c4 18             	add    $0x18,%esp
  801783:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801788:	a1 48 30 80 00       	mov    0x803048,%eax
}
  80178d:	c9                   	leave  
  80178e:	c3                   	ret    

0080178f <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80178f:	55                   	push   %ebp
  801790:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801792:	8b 45 08             	mov    0x8(%ebp),%eax
  801795:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80179a:	6a 00                	push   $0x0
  80179c:	6a 00                	push   $0x0
  80179e:	6a 00                	push   $0x0
  8017a0:	6a 00                	push   $0x0
  8017a2:	ff 75 08             	pushl  0x8(%ebp)
  8017a5:	6a 26                	push   $0x26
  8017a7:	e8 9e fb ff ff       	call   80134a <syscall>
  8017ac:	83 c4 18             	add    $0x18,%esp
	return ;
  8017af:	90                   	nop
}
  8017b0:	c9                   	leave  
  8017b1:	c3                   	ret    

008017b2 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8017b2:	55                   	push   %ebp
  8017b3:	89 e5                	mov    %esp,%ebp
  8017b5:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8017b6:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8017b9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8017bc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c2:	6a 00                	push   $0x0
  8017c4:	53                   	push   %ebx
  8017c5:	51                   	push   %ecx
  8017c6:	52                   	push   %edx
  8017c7:	50                   	push   %eax
  8017c8:	6a 27                	push   $0x27
  8017ca:	e8 7b fb ff ff       	call   80134a <syscall>
  8017cf:	83 c4 18             	add    $0x18,%esp
}
  8017d2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8017d5:	c9                   	leave  
  8017d6:	c3                   	ret    

008017d7 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8017d7:	55                   	push   %ebp
  8017d8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8017da:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e0:	6a 00                	push   $0x0
  8017e2:	6a 00                	push   $0x0
  8017e4:	6a 00                	push   $0x0
  8017e6:	52                   	push   %edx
  8017e7:	50                   	push   %eax
  8017e8:	6a 28                	push   $0x28
  8017ea:	e8 5b fb ff ff       	call   80134a <syscall>
  8017ef:	83 c4 18             	add    $0x18,%esp
}
  8017f2:	c9                   	leave  
  8017f3:	c3                   	ret    

008017f4 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8017f4:	55                   	push   %ebp
  8017f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8017f7:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8017fa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801800:	6a 00                	push   $0x0
  801802:	51                   	push   %ecx
  801803:	ff 75 10             	pushl  0x10(%ebp)
  801806:	52                   	push   %edx
  801807:	50                   	push   %eax
  801808:	6a 29                	push   $0x29
  80180a:	e8 3b fb ff ff       	call   80134a <syscall>
  80180f:	83 c4 18             	add    $0x18,%esp
}
  801812:	c9                   	leave  
  801813:	c3                   	ret    

00801814 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801814:	55                   	push   %ebp
  801815:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801817:	6a 00                	push   $0x0
  801819:	6a 00                	push   $0x0
  80181b:	ff 75 10             	pushl  0x10(%ebp)
  80181e:	ff 75 0c             	pushl  0xc(%ebp)
  801821:	ff 75 08             	pushl  0x8(%ebp)
  801824:	6a 12                	push   $0x12
  801826:	e8 1f fb ff ff       	call   80134a <syscall>
  80182b:	83 c4 18             	add    $0x18,%esp
	return ;
  80182e:	90                   	nop
}
  80182f:	c9                   	leave  
  801830:	c3                   	ret    

00801831 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801831:	55                   	push   %ebp
  801832:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801834:	8b 55 0c             	mov    0xc(%ebp),%edx
  801837:	8b 45 08             	mov    0x8(%ebp),%eax
  80183a:	6a 00                	push   $0x0
  80183c:	6a 00                	push   $0x0
  80183e:	6a 00                	push   $0x0
  801840:	52                   	push   %edx
  801841:	50                   	push   %eax
  801842:	6a 2a                	push   $0x2a
  801844:	e8 01 fb ff ff       	call   80134a <syscall>
  801849:	83 c4 18             	add    $0x18,%esp
	return;
  80184c:	90                   	nop
}
  80184d:	c9                   	leave  
  80184e:	c3                   	ret    

0080184f <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80184f:	55                   	push   %ebp
  801850:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801852:	6a 00                	push   $0x0
  801854:	6a 00                	push   $0x0
  801856:	6a 00                	push   $0x0
  801858:	6a 00                	push   $0x0
  80185a:	6a 00                	push   $0x0
  80185c:	6a 2b                	push   $0x2b
  80185e:	e8 e7 fa ff ff       	call   80134a <syscall>
  801863:	83 c4 18             	add    $0x18,%esp
}
  801866:	c9                   	leave  
  801867:	c3                   	ret    

00801868 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801868:	55                   	push   %ebp
  801869:	89 e5                	mov    %esp,%ebp
  80186b:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80186e:	83 ec 04             	sub    $0x4,%esp
  801871:	68 68 23 80 00       	push   $0x802368
  801876:	68 0a 01 00 00       	push   $0x10a
  80187b:	68 78 23 80 00       	push   $0x802378
  801880:	e8 38 00 00 00       	call   8018bd <_panic>

00801885 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801885:	55                   	push   %ebp
  801886:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801888:	6a 00                	push   $0x0
  80188a:	6a 00                	push   $0x0
  80188c:	6a 00                	push   $0x0
  80188e:	ff 75 0c             	pushl  0xc(%ebp)
  801891:	ff 75 08             	pushl  0x8(%ebp)
  801894:	6a 33                	push   $0x33
  801896:	e8 af fa ff ff       	call   80134a <syscall>
  80189b:	83 c4 18             	add    $0x18,%esp
	return;
  80189e:	90                   	nop
}
  80189f:	c9                   	leave  
  8018a0:	c3                   	ret    

008018a1 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8018a1:	55                   	push   %ebp
  8018a2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8018a4:	6a 00                	push   $0x0
  8018a6:	6a 00                	push   $0x0
  8018a8:	6a 00                	push   $0x0
  8018aa:	ff 75 0c             	pushl  0xc(%ebp)
  8018ad:	ff 75 08             	pushl  0x8(%ebp)
  8018b0:	6a 34                	push   $0x34
  8018b2:	e8 93 fa ff ff       	call   80134a <syscall>
  8018b7:	83 c4 18             	add    $0x18,%esp
	return ;
  8018ba:	90                   	nop
}
  8018bb:	c9                   	leave  
  8018bc:	c3                   	ret    

008018bd <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8018bd:	55                   	push   %ebp
  8018be:	89 e5                	mov    %esp,%ebp
  8018c0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8018c3:	8d 45 10             	lea    0x10(%ebp),%eax
  8018c6:	83 c0 04             	add    $0x4,%eax
  8018c9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8018cc:	a1 2c 31 80 00       	mov    0x80312c,%eax
  8018d1:	85 c0                	test   %eax,%eax
  8018d3:	74 16                	je     8018eb <_panic+0x2e>
		cprintf("%s: ", argv0);
  8018d5:	a1 2c 31 80 00       	mov    0x80312c,%eax
  8018da:	83 ec 08             	sub    $0x8,%esp
  8018dd:	50                   	push   %eax
  8018de:	68 88 23 80 00       	push   $0x802388
  8018e3:	e8 7d eb ff ff       	call   800465 <cprintf>
  8018e8:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8018eb:	a1 04 30 80 00       	mov    0x803004,%eax
  8018f0:	83 ec 0c             	sub    $0xc,%esp
  8018f3:	ff 75 0c             	pushl  0xc(%ebp)
  8018f6:	ff 75 08             	pushl  0x8(%ebp)
  8018f9:	50                   	push   %eax
  8018fa:	68 90 23 80 00       	push   $0x802390
  8018ff:	6a 74                	push   $0x74
  801901:	e8 8c eb ff ff       	call   800492 <cprintf_colored>
  801906:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801909:	8b 45 10             	mov    0x10(%ebp),%eax
  80190c:	83 ec 08             	sub    $0x8,%esp
  80190f:	ff 75 f4             	pushl  -0xc(%ebp)
  801912:	50                   	push   %eax
  801913:	e8 de ea ff ff       	call   8003f6 <vcprintf>
  801918:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80191b:	83 ec 08             	sub    $0x8,%esp
  80191e:	6a 00                	push   $0x0
  801920:	68 b8 23 80 00       	push   $0x8023b8
  801925:	e8 cc ea ff ff       	call   8003f6 <vcprintf>
  80192a:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80192d:	e8 45 ea ff ff       	call   800377 <exit>

	// should not return here
	while (1) ;
  801932:	eb fe                	jmp    801932 <_panic+0x75>

00801934 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801934:	55                   	push   %ebp
  801935:	89 e5                	mov    %esp,%ebp
  801937:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80193a:	a1 20 30 80 00       	mov    0x803020,%eax
  80193f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801945:	8b 45 0c             	mov    0xc(%ebp),%eax
  801948:	39 c2                	cmp    %eax,%edx
  80194a:	74 14                	je     801960 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80194c:	83 ec 04             	sub    $0x4,%esp
  80194f:	68 bc 23 80 00       	push   $0x8023bc
  801954:	6a 26                	push   $0x26
  801956:	68 08 24 80 00       	push   $0x802408
  80195b:	e8 5d ff ff ff       	call   8018bd <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801960:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801967:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80196e:	e9 c5 00 00 00       	jmp    801a38 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801973:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801976:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80197d:	8b 45 08             	mov    0x8(%ebp),%eax
  801980:	01 d0                	add    %edx,%eax
  801982:	8b 00                	mov    (%eax),%eax
  801984:	85 c0                	test   %eax,%eax
  801986:	75 08                	jne    801990 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801988:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80198b:	e9 a5 00 00 00       	jmp    801a35 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801990:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801997:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80199e:	eb 69                	jmp    801a09 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8019a0:	a1 20 30 80 00       	mov    0x803020,%eax
  8019a5:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8019ab:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8019ae:	89 d0                	mov    %edx,%eax
  8019b0:	01 c0                	add    %eax,%eax
  8019b2:	01 d0                	add    %edx,%eax
  8019b4:	c1 e0 03             	shl    $0x3,%eax
  8019b7:	01 c8                	add    %ecx,%eax
  8019b9:	8a 40 04             	mov    0x4(%eax),%al
  8019bc:	84 c0                	test   %al,%al
  8019be:	75 46                	jne    801a06 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8019c0:	a1 20 30 80 00       	mov    0x803020,%eax
  8019c5:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8019cb:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8019ce:	89 d0                	mov    %edx,%eax
  8019d0:	01 c0                	add    %eax,%eax
  8019d2:	01 d0                	add    %edx,%eax
  8019d4:	c1 e0 03             	shl    $0x3,%eax
  8019d7:	01 c8                	add    %ecx,%eax
  8019d9:	8b 00                	mov    (%eax),%eax
  8019db:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8019de:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8019e1:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8019e6:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8019e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019eb:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8019f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f5:	01 c8                	add    %ecx,%eax
  8019f7:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8019f9:	39 c2                	cmp    %eax,%edx
  8019fb:	75 09                	jne    801a06 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8019fd:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801a04:	eb 15                	jmp    801a1b <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a06:	ff 45 e8             	incl   -0x18(%ebp)
  801a09:	a1 20 30 80 00       	mov    0x803020,%eax
  801a0e:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801a14:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a17:	39 c2                	cmp    %eax,%edx
  801a19:	77 85                	ja     8019a0 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801a1b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a1f:	75 14                	jne    801a35 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801a21:	83 ec 04             	sub    $0x4,%esp
  801a24:	68 14 24 80 00       	push   $0x802414
  801a29:	6a 3a                	push   $0x3a
  801a2b:	68 08 24 80 00       	push   $0x802408
  801a30:	e8 88 fe ff ff       	call   8018bd <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801a35:	ff 45 f0             	incl   -0x10(%ebp)
  801a38:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a3b:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801a3e:	0f 8c 2f ff ff ff    	jl     801973 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801a44:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a4b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801a52:	eb 26                	jmp    801a7a <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801a54:	a1 20 30 80 00       	mov    0x803020,%eax
  801a59:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801a5f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a62:	89 d0                	mov    %edx,%eax
  801a64:	01 c0                	add    %eax,%eax
  801a66:	01 d0                	add    %edx,%eax
  801a68:	c1 e0 03             	shl    $0x3,%eax
  801a6b:	01 c8                	add    %ecx,%eax
  801a6d:	8a 40 04             	mov    0x4(%eax),%al
  801a70:	3c 01                	cmp    $0x1,%al
  801a72:	75 03                	jne    801a77 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801a74:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a77:	ff 45 e0             	incl   -0x20(%ebp)
  801a7a:	a1 20 30 80 00       	mov    0x803020,%eax
  801a7f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801a85:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a88:	39 c2                	cmp    %eax,%edx
  801a8a:	77 c8                	ja     801a54 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801a8c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a8f:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a92:	74 14                	je     801aa8 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801a94:	83 ec 04             	sub    $0x4,%esp
  801a97:	68 68 24 80 00       	push   $0x802468
  801a9c:	6a 44                	push   $0x44
  801a9e:	68 08 24 80 00       	push   $0x802408
  801aa3:	e8 15 fe ff ff       	call   8018bd <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801aa8:	90                   	nop
  801aa9:	c9                   	leave  
  801aaa:	c3                   	ret    
  801aab:	90                   	nop

00801aac <__udivdi3>:
  801aac:	55                   	push   %ebp
  801aad:	57                   	push   %edi
  801aae:	56                   	push   %esi
  801aaf:	53                   	push   %ebx
  801ab0:	83 ec 1c             	sub    $0x1c,%esp
  801ab3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801ab7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801abb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801abf:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801ac3:	89 ca                	mov    %ecx,%edx
  801ac5:	89 f8                	mov    %edi,%eax
  801ac7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801acb:	85 f6                	test   %esi,%esi
  801acd:	75 2d                	jne    801afc <__udivdi3+0x50>
  801acf:	39 cf                	cmp    %ecx,%edi
  801ad1:	77 65                	ja     801b38 <__udivdi3+0x8c>
  801ad3:	89 fd                	mov    %edi,%ebp
  801ad5:	85 ff                	test   %edi,%edi
  801ad7:	75 0b                	jne    801ae4 <__udivdi3+0x38>
  801ad9:	b8 01 00 00 00       	mov    $0x1,%eax
  801ade:	31 d2                	xor    %edx,%edx
  801ae0:	f7 f7                	div    %edi
  801ae2:	89 c5                	mov    %eax,%ebp
  801ae4:	31 d2                	xor    %edx,%edx
  801ae6:	89 c8                	mov    %ecx,%eax
  801ae8:	f7 f5                	div    %ebp
  801aea:	89 c1                	mov    %eax,%ecx
  801aec:	89 d8                	mov    %ebx,%eax
  801aee:	f7 f5                	div    %ebp
  801af0:	89 cf                	mov    %ecx,%edi
  801af2:	89 fa                	mov    %edi,%edx
  801af4:	83 c4 1c             	add    $0x1c,%esp
  801af7:	5b                   	pop    %ebx
  801af8:	5e                   	pop    %esi
  801af9:	5f                   	pop    %edi
  801afa:	5d                   	pop    %ebp
  801afb:	c3                   	ret    
  801afc:	39 ce                	cmp    %ecx,%esi
  801afe:	77 28                	ja     801b28 <__udivdi3+0x7c>
  801b00:	0f bd fe             	bsr    %esi,%edi
  801b03:	83 f7 1f             	xor    $0x1f,%edi
  801b06:	75 40                	jne    801b48 <__udivdi3+0x9c>
  801b08:	39 ce                	cmp    %ecx,%esi
  801b0a:	72 0a                	jb     801b16 <__udivdi3+0x6a>
  801b0c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801b10:	0f 87 9e 00 00 00    	ja     801bb4 <__udivdi3+0x108>
  801b16:	b8 01 00 00 00       	mov    $0x1,%eax
  801b1b:	89 fa                	mov    %edi,%edx
  801b1d:	83 c4 1c             	add    $0x1c,%esp
  801b20:	5b                   	pop    %ebx
  801b21:	5e                   	pop    %esi
  801b22:	5f                   	pop    %edi
  801b23:	5d                   	pop    %ebp
  801b24:	c3                   	ret    
  801b25:	8d 76 00             	lea    0x0(%esi),%esi
  801b28:	31 ff                	xor    %edi,%edi
  801b2a:	31 c0                	xor    %eax,%eax
  801b2c:	89 fa                	mov    %edi,%edx
  801b2e:	83 c4 1c             	add    $0x1c,%esp
  801b31:	5b                   	pop    %ebx
  801b32:	5e                   	pop    %esi
  801b33:	5f                   	pop    %edi
  801b34:	5d                   	pop    %ebp
  801b35:	c3                   	ret    
  801b36:	66 90                	xchg   %ax,%ax
  801b38:	89 d8                	mov    %ebx,%eax
  801b3a:	f7 f7                	div    %edi
  801b3c:	31 ff                	xor    %edi,%edi
  801b3e:	89 fa                	mov    %edi,%edx
  801b40:	83 c4 1c             	add    $0x1c,%esp
  801b43:	5b                   	pop    %ebx
  801b44:	5e                   	pop    %esi
  801b45:	5f                   	pop    %edi
  801b46:	5d                   	pop    %ebp
  801b47:	c3                   	ret    
  801b48:	bd 20 00 00 00       	mov    $0x20,%ebp
  801b4d:	89 eb                	mov    %ebp,%ebx
  801b4f:	29 fb                	sub    %edi,%ebx
  801b51:	89 f9                	mov    %edi,%ecx
  801b53:	d3 e6                	shl    %cl,%esi
  801b55:	89 c5                	mov    %eax,%ebp
  801b57:	88 d9                	mov    %bl,%cl
  801b59:	d3 ed                	shr    %cl,%ebp
  801b5b:	89 e9                	mov    %ebp,%ecx
  801b5d:	09 f1                	or     %esi,%ecx
  801b5f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b63:	89 f9                	mov    %edi,%ecx
  801b65:	d3 e0                	shl    %cl,%eax
  801b67:	89 c5                	mov    %eax,%ebp
  801b69:	89 d6                	mov    %edx,%esi
  801b6b:	88 d9                	mov    %bl,%cl
  801b6d:	d3 ee                	shr    %cl,%esi
  801b6f:	89 f9                	mov    %edi,%ecx
  801b71:	d3 e2                	shl    %cl,%edx
  801b73:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b77:	88 d9                	mov    %bl,%cl
  801b79:	d3 e8                	shr    %cl,%eax
  801b7b:	09 c2                	or     %eax,%edx
  801b7d:	89 d0                	mov    %edx,%eax
  801b7f:	89 f2                	mov    %esi,%edx
  801b81:	f7 74 24 0c          	divl   0xc(%esp)
  801b85:	89 d6                	mov    %edx,%esi
  801b87:	89 c3                	mov    %eax,%ebx
  801b89:	f7 e5                	mul    %ebp
  801b8b:	39 d6                	cmp    %edx,%esi
  801b8d:	72 19                	jb     801ba8 <__udivdi3+0xfc>
  801b8f:	74 0b                	je     801b9c <__udivdi3+0xf0>
  801b91:	89 d8                	mov    %ebx,%eax
  801b93:	31 ff                	xor    %edi,%edi
  801b95:	e9 58 ff ff ff       	jmp    801af2 <__udivdi3+0x46>
  801b9a:	66 90                	xchg   %ax,%ax
  801b9c:	8b 54 24 08          	mov    0x8(%esp),%edx
  801ba0:	89 f9                	mov    %edi,%ecx
  801ba2:	d3 e2                	shl    %cl,%edx
  801ba4:	39 c2                	cmp    %eax,%edx
  801ba6:	73 e9                	jae    801b91 <__udivdi3+0xe5>
  801ba8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801bab:	31 ff                	xor    %edi,%edi
  801bad:	e9 40 ff ff ff       	jmp    801af2 <__udivdi3+0x46>
  801bb2:	66 90                	xchg   %ax,%ax
  801bb4:	31 c0                	xor    %eax,%eax
  801bb6:	e9 37 ff ff ff       	jmp    801af2 <__udivdi3+0x46>
  801bbb:	90                   	nop

00801bbc <__umoddi3>:
  801bbc:	55                   	push   %ebp
  801bbd:	57                   	push   %edi
  801bbe:	56                   	push   %esi
  801bbf:	53                   	push   %ebx
  801bc0:	83 ec 1c             	sub    $0x1c,%esp
  801bc3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801bc7:	8b 74 24 34          	mov    0x34(%esp),%esi
  801bcb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801bcf:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801bd3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801bd7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801bdb:	89 f3                	mov    %esi,%ebx
  801bdd:	89 fa                	mov    %edi,%edx
  801bdf:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801be3:	89 34 24             	mov    %esi,(%esp)
  801be6:	85 c0                	test   %eax,%eax
  801be8:	75 1a                	jne    801c04 <__umoddi3+0x48>
  801bea:	39 f7                	cmp    %esi,%edi
  801bec:	0f 86 a2 00 00 00    	jbe    801c94 <__umoddi3+0xd8>
  801bf2:	89 c8                	mov    %ecx,%eax
  801bf4:	89 f2                	mov    %esi,%edx
  801bf6:	f7 f7                	div    %edi
  801bf8:	89 d0                	mov    %edx,%eax
  801bfa:	31 d2                	xor    %edx,%edx
  801bfc:	83 c4 1c             	add    $0x1c,%esp
  801bff:	5b                   	pop    %ebx
  801c00:	5e                   	pop    %esi
  801c01:	5f                   	pop    %edi
  801c02:	5d                   	pop    %ebp
  801c03:	c3                   	ret    
  801c04:	39 f0                	cmp    %esi,%eax
  801c06:	0f 87 ac 00 00 00    	ja     801cb8 <__umoddi3+0xfc>
  801c0c:	0f bd e8             	bsr    %eax,%ebp
  801c0f:	83 f5 1f             	xor    $0x1f,%ebp
  801c12:	0f 84 ac 00 00 00    	je     801cc4 <__umoddi3+0x108>
  801c18:	bf 20 00 00 00       	mov    $0x20,%edi
  801c1d:	29 ef                	sub    %ebp,%edi
  801c1f:	89 fe                	mov    %edi,%esi
  801c21:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801c25:	89 e9                	mov    %ebp,%ecx
  801c27:	d3 e0                	shl    %cl,%eax
  801c29:	89 d7                	mov    %edx,%edi
  801c2b:	89 f1                	mov    %esi,%ecx
  801c2d:	d3 ef                	shr    %cl,%edi
  801c2f:	09 c7                	or     %eax,%edi
  801c31:	89 e9                	mov    %ebp,%ecx
  801c33:	d3 e2                	shl    %cl,%edx
  801c35:	89 14 24             	mov    %edx,(%esp)
  801c38:	89 d8                	mov    %ebx,%eax
  801c3a:	d3 e0                	shl    %cl,%eax
  801c3c:	89 c2                	mov    %eax,%edx
  801c3e:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c42:	d3 e0                	shl    %cl,%eax
  801c44:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c48:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c4c:	89 f1                	mov    %esi,%ecx
  801c4e:	d3 e8                	shr    %cl,%eax
  801c50:	09 d0                	or     %edx,%eax
  801c52:	d3 eb                	shr    %cl,%ebx
  801c54:	89 da                	mov    %ebx,%edx
  801c56:	f7 f7                	div    %edi
  801c58:	89 d3                	mov    %edx,%ebx
  801c5a:	f7 24 24             	mull   (%esp)
  801c5d:	89 c6                	mov    %eax,%esi
  801c5f:	89 d1                	mov    %edx,%ecx
  801c61:	39 d3                	cmp    %edx,%ebx
  801c63:	0f 82 87 00 00 00    	jb     801cf0 <__umoddi3+0x134>
  801c69:	0f 84 91 00 00 00    	je     801d00 <__umoddi3+0x144>
  801c6f:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c73:	29 f2                	sub    %esi,%edx
  801c75:	19 cb                	sbb    %ecx,%ebx
  801c77:	89 d8                	mov    %ebx,%eax
  801c79:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c7d:	d3 e0                	shl    %cl,%eax
  801c7f:	89 e9                	mov    %ebp,%ecx
  801c81:	d3 ea                	shr    %cl,%edx
  801c83:	09 d0                	or     %edx,%eax
  801c85:	89 e9                	mov    %ebp,%ecx
  801c87:	d3 eb                	shr    %cl,%ebx
  801c89:	89 da                	mov    %ebx,%edx
  801c8b:	83 c4 1c             	add    $0x1c,%esp
  801c8e:	5b                   	pop    %ebx
  801c8f:	5e                   	pop    %esi
  801c90:	5f                   	pop    %edi
  801c91:	5d                   	pop    %ebp
  801c92:	c3                   	ret    
  801c93:	90                   	nop
  801c94:	89 fd                	mov    %edi,%ebp
  801c96:	85 ff                	test   %edi,%edi
  801c98:	75 0b                	jne    801ca5 <__umoddi3+0xe9>
  801c9a:	b8 01 00 00 00       	mov    $0x1,%eax
  801c9f:	31 d2                	xor    %edx,%edx
  801ca1:	f7 f7                	div    %edi
  801ca3:	89 c5                	mov    %eax,%ebp
  801ca5:	89 f0                	mov    %esi,%eax
  801ca7:	31 d2                	xor    %edx,%edx
  801ca9:	f7 f5                	div    %ebp
  801cab:	89 c8                	mov    %ecx,%eax
  801cad:	f7 f5                	div    %ebp
  801caf:	89 d0                	mov    %edx,%eax
  801cb1:	e9 44 ff ff ff       	jmp    801bfa <__umoddi3+0x3e>
  801cb6:	66 90                	xchg   %ax,%ax
  801cb8:	89 c8                	mov    %ecx,%eax
  801cba:	89 f2                	mov    %esi,%edx
  801cbc:	83 c4 1c             	add    $0x1c,%esp
  801cbf:	5b                   	pop    %ebx
  801cc0:	5e                   	pop    %esi
  801cc1:	5f                   	pop    %edi
  801cc2:	5d                   	pop    %ebp
  801cc3:	c3                   	ret    
  801cc4:	3b 04 24             	cmp    (%esp),%eax
  801cc7:	72 06                	jb     801ccf <__umoddi3+0x113>
  801cc9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801ccd:	77 0f                	ja     801cde <__umoddi3+0x122>
  801ccf:	89 f2                	mov    %esi,%edx
  801cd1:	29 f9                	sub    %edi,%ecx
  801cd3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801cd7:	89 14 24             	mov    %edx,(%esp)
  801cda:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801cde:	8b 44 24 04          	mov    0x4(%esp),%eax
  801ce2:	8b 14 24             	mov    (%esp),%edx
  801ce5:	83 c4 1c             	add    $0x1c,%esp
  801ce8:	5b                   	pop    %ebx
  801ce9:	5e                   	pop    %esi
  801cea:	5f                   	pop    %edi
  801ceb:	5d                   	pop    %ebp
  801cec:	c3                   	ret    
  801ced:	8d 76 00             	lea    0x0(%esi),%esi
  801cf0:	2b 04 24             	sub    (%esp),%eax
  801cf3:	19 fa                	sbb    %edi,%edx
  801cf5:	89 d1                	mov    %edx,%ecx
  801cf7:	89 c6                	mov    %eax,%esi
  801cf9:	e9 71 ff ff ff       	jmp    801c6f <__umoddi3+0xb3>
  801cfe:	66 90                	xchg   %ax,%ax
  801d00:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801d04:	72 ea                	jb     801cf0 <__umoddi3+0x134>
  801d06:	89 d9                	mov    %ebx,%ecx
  801d08:	e9 62 ff ff ff       	jmp    801c6f <__umoddi3+0xb3>
