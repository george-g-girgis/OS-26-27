
obj/user/tst_invalid_access_slave4:     file format elf32-i386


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
  800031:	e8 75 00 00 00       	call   8000ab <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
/************************************************************/

#include <inc/lib.h>

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 18             	sub    $0x18,%esp
	//[4] Not in Page File, Not Stack & Not Heap
	uint32 kilo = 1024;
  80003e:	c7 45 f0 00 04 00 00 	movl   $0x400,-0x10(%ebp)
	{
		//uint32 size = 4*kilo;

		//Successful access to allowed space
		unsigned char *x = (unsigned char *)(0x00200000);
  800045:	c7 45 ec 00 00 20 00 	movl   $0x200000,-0x14(%ebp)

		int i=0;
  80004c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		for(;i< 20;i++)
  800053:	eb 0e                	jmp    800063 <_main+0x2b>
		{
			x[i]=-1;
  800055:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800058:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80005b:	01 d0                	add    %edx,%eax
  80005d:	c6 00 ff             	movb   $0xff,(%eax)

		//Successful access to allowed space
		unsigned char *x = (unsigned char *)(0x00200000);

		int i=0;
		for(;i< 20;i++)
  800060:	ff 45 f4             	incl   -0xc(%ebp)
  800063:	83 7d f4 13          	cmpl   $0x13,-0xc(%ebp)
  800067:	7e ec                	jle    800055 <_main+0x1d>
		{
			x[i]=-1;
		}

		inctst();
  800069:	e8 5b 18 00 00       	call   8018c9 <inctst>

		//Access to NOT allowed space
		x = (unsigned char *)(0x00200000 - 20);
  80006e:	c7 45 ec ec ff 1f 00 	movl   $0x1fffec,-0x14(%ebp)

		i=0;
  800075:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		for(;i< 20;i++)
  80007c:	eb 0e                	jmp    80008c <_main+0x54>
		{
			x[i]=-1;
  80007e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800081:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800084:	01 d0                	add    %edx,%eax
  800086:	c6 00 ff             	movb   $0xff,(%eax)

		//Access to NOT allowed space
		x = (unsigned char *)(0x00200000 - 20);

		i=0;
		for(;i< 20;i++)
  800089:	ff 45 f4             	incl   -0xc(%ebp)
  80008c:	83 7d f4 13          	cmpl   $0x13,-0xc(%ebp)
  800090:	7e ec                	jle    80007e <_main+0x46>
			x[i]=-1;
		}

	}

	inctst();
  800092:	e8 32 18 00 00       	call   8018c9 <inctst>
	panic("tst invalid access failed: Attempt to access page that's not exist in page file, neither stack or heap.\nThe env must be killed and shouldn't return here.");
  800097:	83 ec 04             	sub    $0x4,%esp
  80009a:	68 c0 1c 80 00       	push   $0x801cc0
  80009f:	6a 25                	push   $0x25
  8000a1:	68 5c 1d 80 00       	push   $0x801d5c
  8000a6:	e8 7c 02 00 00       	call   800327 <_panic>

008000ab <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000ab:	55                   	push   %ebp
  8000ac:	89 e5                	mov    %esp,%ebp
  8000ae:	57                   	push   %edi
  8000af:	56                   	push   %esi
  8000b0:	53                   	push   %ebx
  8000b1:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000b7:	e8 05 17 00 00       	call   8017c1 <sys_getenvindex>
  8000bc:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000bf:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000c2:	89 d0                	mov    %edx,%eax
  8000c4:	c1 e0 03             	shl    $0x3,%eax
  8000c7:	01 d0                	add    %edx,%eax
  8000c9:	c1 e0 05             	shl    $0x5,%eax
  8000cc:	01 d0                	add    %edx,%eax
  8000ce:	c1 e0 04             	shl    $0x4,%eax
  8000d1:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000d6:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8000db:	a1 20 30 80 00       	mov    0x803020,%eax
  8000e0:	8a 40 10             	mov    0x10(%eax),%al
  8000e3:	84 c0                	test   %al,%al
  8000e5:	74 0d                	je     8000f4 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8000e7:	a1 20 30 80 00       	mov    0x803020,%eax
  8000ec:	83 c0 10             	add    $0x10,%eax
  8000ef:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8000f4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8000f8:	7e 0a                	jle    800104 <libmain+0x59>
		binaryname = argv[0];
  8000fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000fd:	8b 00                	mov    (%eax),%eax
  8000ff:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800104:	83 ec 08             	sub    $0x8,%esp
  800107:	ff 75 0c             	pushl  0xc(%ebp)
  80010a:	ff 75 08             	pushl  0x8(%ebp)
  80010d:	e8 26 ff ff ff       	call   800038 <_main>
  800112:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800115:	a1 00 30 80 00       	mov    0x803000,%eax
  80011a:	85 c0                	test   %eax,%eax
  80011c:	0f 84 d3 01 00 00    	je     8002f5 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800122:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800128:	bb fb 1e 80 00       	mov    $0x801efb,%ebx
  80012d:	ba 0e 00 00 00       	mov    $0xe,%edx
  800132:	89 c7                	mov    %eax,%edi
  800134:	89 de                	mov    %ebx,%esi
  800136:	89 d1                	mov    %edx,%ecx
  800138:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80013a:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800140:	b9 56 00 00 00       	mov    $0x56,%ecx
  800145:	b0 00                	mov    $0x0,%al
  800147:	89 d7                	mov    %edx,%edi
  800149:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80014b:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800152:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800155:	83 ec 08             	sub    $0x8,%esp
  800158:	50                   	push   %eax
  800159:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80015f:	50                   	push   %eax
  800160:	e8 5c 18 00 00       	call   8019c1 <sys_utilities>
  800165:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800168:	e8 dc 13 00 00       	call   801549 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80016d:	83 ec 0c             	sub    $0xc,%esp
  800170:	68 98 1d 80 00       	push   $0x801d98
  800175:	e8 7b 04 00 00       	call   8005f5 <cprintf>
  80017a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80017d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800180:	85 c0                	test   %eax,%eax
  800182:	74 58                	je     8001dc <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800184:	e8 56 18 00 00       	call   8019df <sys_get_optimal_num_faults>
  800189:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80018c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800192:	bb 5f 1f 80 00       	mov    $0x801f5f,%ebx
  800197:	ba 11 00 00 00       	mov    $0x11,%edx
  80019c:	89 c7                	mov    %eax,%edi
  80019e:	89 de                	mov    %ebx,%esi
  8001a0:	89 d1                	mov    %edx,%ecx
  8001a2:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001a4:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001a7:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001ac:	b0 00                	mov    $0x0,%al
  8001ae:	89 d7                	mov    %edx,%edi
  8001b0:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001b2:	83 ec 08             	sub    $0x8,%esp
  8001b5:	ff 75 dc             	pushl  -0x24(%ebp)
  8001b8:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001be:	50                   	push   %eax
  8001bf:	e8 fd 17 00 00       	call   8019c1 <sys_utilities>
  8001c4:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001c7:	83 ec 08             	sub    $0x8,%esp
  8001ca:	ff 75 dc             	pushl  -0x24(%ebp)
  8001cd:	68 c0 1d 80 00       	push   $0x801dc0
  8001d2:	e8 1e 04 00 00       	call   8005f5 <cprintf>
  8001d7:	83 c4 10             	add    $0x10,%esp
  8001da:	eb 59                	jmp    800235 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8001dc:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e1:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8001e7:	a1 20 30 80 00       	mov    0x803020,%eax
  8001ec:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8001f2:	83 ec 04             	sub    $0x4,%esp
  8001f5:	52                   	push   %edx
  8001f6:	50                   	push   %eax
  8001f7:	68 e4 1d 80 00       	push   $0x801de4
  8001fc:	e8 f4 03 00 00       	call   8005f5 <cprintf>
  800201:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800204:	a1 20 30 80 00       	mov    0x803020,%eax
  800209:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80020f:	a1 20 30 80 00       	mov    0x803020,%eax
  800214:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  80021a:	a1 20 30 80 00       	mov    0x803020,%eax
  80021f:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800225:	51                   	push   %ecx
  800226:	52                   	push   %edx
  800227:	50                   	push   %eax
  800228:	68 10 1e 80 00       	push   $0x801e10
  80022d:	e8 c3 03 00 00       	call   8005f5 <cprintf>
  800232:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800235:	a1 20 30 80 00       	mov    0x803020,%eax
  80023a:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800240:	83 ec 08             	sub    $0x8,%esp
  800243:	50                   	push   %eax
  800244:	68 6d 1e 80 00       	push   $0x801e6d
  800249:	e8 a7 03 00 00       	call   8005f5 <cprintf>
  80024e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800251:	83 ec 0c             	sub    $0xc,%esp
  800254:	68 86 1e 80 00       	push   $0x801e86
  800259:	e8 97 03 00 00       	call   8005f5 <cprintf>
  80025e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800261:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800268:	eb 28                	jmp    800292 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80026a:	a1 20 30 80 00       	mov    0x803020,%eax
  80026f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800272:	81 c2 74 04 00 00    	add    $0x474,%edx
  800278:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80027b:	83 ec 04             	sub    $0x4,%esp
  80027e:	50                   	push   %eax
  80027f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800282:	68 a2 1e 80 00       	push   $0x801ea2
  800287:	e8 69 03 00 00       	call   8005f5 <cprintf>
  80028c:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80028f:	ff 45 e4             	incl   -0x1c(%ebp)
  800292:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800296:	7e d2                	jle    80026a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800298:	83 ec 0c             	sub    $0xc,%esp
  80029b:	68 b1 1e 80 00       	push   $0x801eb1
  8002a0:	e8 50 03 00 00       	call   8005f5 <cprintf>
  8002a5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002a8:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ad:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002b3:	83 ec 08             	sub    $0x8,%esp
  8002b6:	50                   	push   %eax
  8002b7:	68 b8 1e 80 00       	push   $0x801eb8
  8002bc:	e8 34 03 00 00       	call   8005f5 <cprintf>
  8002c1:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8002c4:	a1 20 30 80 00       	mov    0x803020,%eax
  8002c9:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8002cf:	83 ec 08             	sub    $0x8,%esp
  8002d2:	50                   	push   %eax
  8002d3:	68 d8 1e 80 00       	push   $0x801ed8
  8002d8:	e8 18 03 00 00       	call   8005f5 <cprintf>
  8002dd:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8002e0:	83 ec 0c             	sub    $0xc,%esp
  8002e3:	68 98 1d 80 00       	push   $0x801d98
  8002e8:	e8 08 03 00 00       	call   8005f5 <cprintf>
  8002ed:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8002f0:	e8 6e 12 00 00       	call   801563 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8002f5:	e8 1f 00 00 00       	call   800319 <exit>
}
  8002fa:	90                   	nop
  8002fb:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002fe:	5b                   	pop    %ebx
  8002ff:	5e                   	pop    %esi
  800300:	5f                   	pop    %edi
  800301:	5d                   	pop    %ebp
  800302:	c3                   	ret    

00800303 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800303:	55                   	push   %ebp
  800304:	89 e5                	mov    %esp,%ebp
  800306:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800309:	83 ec 0c             	sub    $0xc,%esp
  80030c:	6a 00                	push   $0x0
  80030e:	e8 7a 14 00 00       	call   80178d <sys_destroy_env>
  800313:	83 c4 10             	add    $0x10,%esp
}
  800316:	90                   	nop
  800317:	c9                   	leave  
  800318:	c3                   	ret    

00800319 <exit>:

void
exit(void)
{
  800319:	55                   	push   %ebp
  80031a:	89 e5                	mov    %esp,%ebp
  80031c:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80031f:	e8 cf 14 00 00       	call   8017f3 <sys_exit_env>
}
  800324:	90                   	nop
  800325:	c9                   	leave  
  800326:	c3                   	ret    

00800327 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800327:	55                   	push   %ebp
  800328:	89 e5                	mov    %esp,%ebp
  80032a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80032d:	8d 45 10             	lea    0x10(%ebp),%eax
  800330:	83 c0 04             	add    $0x4,%eax
  800333:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800336:	a1 28 31 80 00       	mov    0x803128,%eax
  80033b:	85 c0                	test   %eax,%eax
  80033d:	74 16                	je     800355 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80033f:	a1 28 31 80 00       	mov    0x803128,%eax
  800344:	83 ec 08             	sub    $0x8,%esp
  800347:	50                   	push   %eax
  800348:	68 c4 1f 80 00       	push   $0x801fc4
  80034d:	e8 a3 02 00 00       	call   8005f5 <cprintf>
  800352:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800355:	a1 04 30 80 00       	mov    0x803004,%eax
  80035a:	83 ec 0c             	sub    $0xc,%esp
  80035d:	ff 75 0c             	pushl  0xc(%ebp)
  800360:	ff 75 08             	pushl  0x8(%ebp)
  800363:	50                   	push   %eax
  800364:	68 cc 1f 80 00       	push   $0x801fcc
  800369:	6a 74                	push   $0x74
  80036b:	e8 b2 02 00 00       	call   800622 <cprintf_colored>
  800370:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800373:	8b 45 10             	mov    0x10(%ebp),%eax
  800376:	83 ec 08             	sub    $0x8,%esp
  800379:	ff 75 f4             	pushl  -0xc(%ebp)
  80037c:	50                   	push   %eax
  80037d:	e8 04 02 00 00       	call   800586 <vcprintf>
  800382:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800385:	83 ec 08             	sub    $0x8,%esp
  800388:	6a 00                	push   $0x0
  80038a:	68 f4 1f 80 00       	push   $0x801ff4
  80038f:	e8 f2 01 00 00       	call   800586 <vcprintf>
  800394:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800397:	e8 7d ff ff ff       	call   800319 <exit>

	// should not return here
	while (1) ;
  80039c:	eb fe                	jmp    80039c <_panic+0x75>

0080039e <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80039e:	55                   	push   %ebp
  80039f:	89 e5                	mov    %esp,%ebp
  8003a1:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8003a4:	a1 20 30 80 00       	mov    0x803020,%eax
  8003a9:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8003af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003b2:	39 c2                	cmp    %eax,%edx
  8003b4:	74 14                	je     8003ca <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8003b6:	83 ec 04             	sub    $0x4,%esp
  8003b9:	68 f8 1f 80 00       	push   $0x801ff8
  8003be:	6a 26                	push   $0x26
  8003c0:	68 44 20 80 00       	push   $0x802044
  8003c5:	e8 5d ff ff ff       	call   800327 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8003ca:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8003d1:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8003d8:	e9 c5 00 00 00       	jmp    8004a2 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8003dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8003e0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8003ea:	01 d0                	add    %edx,%eax
  8003ec:	8b 00                	mov    (%eax),%eax
  8003ee:	85 c0                	test   %eax,%eax
  8003f0:	75 08                	jne    8003fa <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8003f2:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8003f5:	e9 a5 00 00 00       	jmp    80049f <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8003fa:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800401:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800408:	eb 69                	jmp    800473 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80040a:	a1 20 30 80 00       	mov    0x803020,%eax
  80040f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800415:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800418:	89 d0                	mov    %edx,%eax
  80041a:	01 c0                	add    %eax,%eax
  80041c:	01 d0                	add    %edx,%eax
  80041e:	c1 e0 03             	shl    $0x3,%eax
  800421:	01 c8                	add    %ecx,%eax
  800423:	8a 40 04             	mov    0x4(%eax),%al
  800426:	84 c0                	test   %al,%al
  800428:	75 46                	jne    800470 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80042a:	a1 20 30 80 00       	mov    0x803020,%eax
  80042f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800435:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800438:	89 d0                	mov    %edx,%eax
  80043a:	01 c0                	add    %eax,%eax
  80043c:	01 d0                	add    %edx,%eax
  80043e:	c1 e0 03             	shl    $0x3,%eax
  800441:	01 c8                	add    %ecx,%eax
  800443:	8b 00                	mov    (%eax),%eax
  800445:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800448:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80044b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800450:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800452:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800455:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80045c:	8b 45 08             	mov    0x8(%ebp),%eax
  80045f:	01 c8                	add    %ecx,%eax
  800461:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800463:	39 c2                	cmp    %eax,%edx
  800465:	75 09                	jne    800470 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800467:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80046e:	eb 15                	jmp    800485 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800470:	ff 45 e8             	incl   -0x18(%ebp)
  800473:	a1 20 30 80 00       	mov    0x803020,%eax
  800478:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80047e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800481:	39 c2                	cmp    %eax,%edx
  800483:	77 85                	ja     80040a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800485:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800489:	75 14                	jne    80049f <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80048b:	83 ec 04             	sub    $0x4,%esp
  80048e:	68 50 20 80 00       	push   $0x802050
  800493:	6a 3a                	push   $0x3a
  800495:	68 44 20 80 00       	push   $0x802044
  80049a:	e8 88 fe ff ff       	call   800327 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80049f:	ff 45 f0             	incl   -0x10(%ebp)
  8004a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004a5:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004a8:	0f 8c 2f ff ff ff    	jl     8003dd <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8004ae:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004b5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8004bc:	eb 26                	jmp    8004e4 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8004be:	a1 20 30 80 00       	mov    0x803020,%eax
  8004c3:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004c9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8004cc:	89 d0                	mov    %edx,%eax
  8004ce:	01 c0                	add    %eax,%eax
  8004d0:	01 d0                	add    %edx,%eax
  8004d2:	c1 e0 03             	shl    $0x3,%eax
  8004d5:	01 c8                	add    %ecx,%eax
  8004d7:	8a 40 04             	mov    0x4(%eax),%al
  8004da:	3c 01                	cmp    $0x1,%al
  8004dc:	75 03                	jne    8004e1 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8004de:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004e1:	ff 45 e0             	incl   -0x20(%ebp)
  8004e4:	a1 20 30 80 00       	mov    0x803020,%eax
  8004e9:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8004ef:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004f2:	39 c2                	cmp    %eax,%edx
  8004f4:	77 c8                	ja     8004be <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8004f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004f9:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8004fc:	74 14                	je     800512 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8004fe:	83 ec 04             	sub    $0x4,%esp
  800501:	68 a4 20 80 00       	push   $0x8020a4
  800506:	6a 44                	push   $0x44
  800508:	68 44 20 80 00       	push   $0x802044
  80050d:	e8 15 fe ff ff       	call   800327 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800512:	90                   	nop
  800513:	c9                   	leave  
  800514:	c3                   	ret    

00800515 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800515:	55                   	push   %ebp
  800516:	89 e5                	mov    %esp,%ebp
  800518:	53                   	push   %ebx
  800519:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80051c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80051f:	8b 00                	mov    (%eax),%eax
  800521:	8d 48 01             	lea    0x1(%eax),%ecx
  800524:	8b 55 0c             	mov    0xc(%ebp),%edx
  800527:	89 0a                	mov    %ecx,(%edx)
  800529:	8b 55 08             	mov    0x8(%ebp),%edx
  80052c:	88 d1                	mov    %dl,%cl
  80052e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800531:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800535:	8b 45 0c             	mov    0xc(%ebp),%eax
  800538:	8b 00                	mov    (%eax),%eax
  80053a:	3d ff 00 00 00       	cmp    $0xff,%eax
  80053f:	75 30                	jne    800571 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800541:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800547:	a0 40 30 80 00       	mov    0x803040,%al
  80054c:	0f b6 c0             	movzbl %al,%eax
  80054f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800552:	8b 09                	mov    (%ecx),%ecx
  800554:	89 cb                	mov    %ecx,%ebx
  800556:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800559:	83 c1 08             	add    $0x8,%ecx
  80055c:	52                   	push   %edx
  80055d:	50                   	push   %eax
  80055e:	53                   	push   %ebx
  80055f:	51                   	push   %ecx
  800560:	e8 a0 0f 00 00       	call   801505 <sys_cputs>
  800565:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800568:	8b 45 0c             	mov    0xc(%ebp),%eax
  80056b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800571:	8b 45 0c             	mov    0xc(%ebp),%eax
  800574:	8b 40 04             	mov    0x4(%eax),%eax
  800577:	8d 50 01             	lea    0x1(%eax),%edx
  80057a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80057d:	89 50 04             	mov    %edx,0x4(%eax)
}
  800580:	90                   	nop
  800581:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800584:	c9                   	leave  
  800585:	c3                   	ret    

00800586 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800586:	55                   	push   %ebp
  800587:	89 e5                	mov    %esp,%ebp
  800589:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80058f:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800596:	00 00 00 
	b.cnt = 0;
  800599:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8005a0:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8005a3:	ff 75 0c             	pushl  0xc(%ebp)
  8005a6:	ff 75 08             	pushl  0x8(%ebp)
  8005a9:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005af:	50                   	push   %eax
  8005b0:	68 15 05 80 00       	push   $0x800515
  8005b5:	e8 5a 02 00 00       	call   800814 <vprintfmt>
  8005ba:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8005bd:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8005c3:	a0 40 30 80 00       	mov    0x803040,%al
  8005c8:	0f b6 c0             	movzbl %al,%eax
  8005cb:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8005d1:	52                   	push   %edx
  8005d2:	50                   	push   %eax
  8005d3:	51                   	push   %ecx
  8005d4:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005da:	83 c0 08             	add    $0x8,%eax
  8005dd:	50                   	push   %eax
  8005de:	e8 22 0f 00 00       	call   801505 <sys_cputs>
  8005e3:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8005e6:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8005ed:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8005f3:	c9                   	leave  
  8005f4:	c3                   	ret    

008005f5 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8005f5:	55                   	push   %ebp
  8005f6:	89 e5                	mov    %esp,%ebp
  8005f8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8005fb:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800602:	8d 45 0c             	lea    0xc(%ebp),%eax
  800605:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800608:	8b 45 08             	mov    0x8(%ebp),%eax
  80060b:	83 ec 08             	sub    $0x8,%esp
  80060e:	ff 75 f4             	pushl  -0xc(%ebp)
  800611:	50                   	push   %eax
  800612:	e8 6f ff ff ff       	call   800586 <vcprintf>
  800617:	83 c4 10             	add    $0x10,%esp
  80061a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80061d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800620:	c9                   	leave  
  800621:	c3                   	ret    

00800622 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800622:	55                   	push   %ebp
  800623:	89 e5                	mov    %esp,%ebp
  800625:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800628:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80062f:	8b 45 08             	mov    0x8(%ebp),%eax
  800632:	c1 e0 08             	shl    $0x8,%eax
  800635:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  80063a:	8d 45 0c             	lea    0xc(%ebp),%eax
  80063d:	83 c0 04             	add    $0x4,%eax
  800640:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800643:	8b 45 0c             	mov    0xc(%ebp),%eax
  800646:	83 ec 08             	sub    $0x8,%esp
  800649:	ff 75 f4             	pushl  -0xc(%ebp)
  80064c:	50                   	push   %eax
  80064d:	e8 34 ff ff ff       	call   800586 <vcprintf>
  800652:	83 c4 10             	add    $0x10,%esp
  800655:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800658:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  80065f:	07 00 00 

	return cnt;
  800662:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800665:	c9                   	leave  
  800666:	c3                   	ret    

00800667 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800667:	55                   	push   %ebp
  800668:	89 e5                	mov    %esp,%ebp
  80066a:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80066d:	e8 d7 0e 00 00       	call   801549 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800672:	8d 45 0c             	lea    0xc(%ebp),%eax
  800675:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800678:	8b 45 08             	mov    0x8(%ebp),%eax
  80067b:	83 ec 08             	sub    $0x8,%esp
  80067e:	ff 75 f4             	pushl  -0xc(%ebp)
  800681:	50                   	push   %eax
  800682:	e8 ff fe ff ff       	call   800586 <vcprintf>
  800687:	83 c4 10             	add    $0x10,%esp
  80068a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80068d:	e8 d1 0e 00 00       	call   801563 <sys_unlock_cons>
	return cnt;
  800692:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800695:	c9                   	leave  
  800696:	c3                   	ret    

00800697 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800697:	55                   	push   %ebp
  800698:	89 e5                	mov    %esp,%ebp
  80069a:	53                   	push   %ebx
  80069b:	83 ec 14             	sub    $0x14,%esp
  80069e:	8b 45 10             	mov    0x10(%ebp),%eax
  8006a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8006a4:	8b 45 14             	mov    0x14(%ebp),%eax
  8006a7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8006aa:	8b 45 18             	mov    0x18(%ebp),%eax
  8006ad:	ba 00 00 00 00       	mov    $0x0,%edx
  8006b2:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006b5:	77 55                	ja     80070c <printnum+0x75>
  8006b7:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006ba:	72 05                	jb     8006c1 <printnum+0x2a>
  8006bc:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8006bf:	77 4b                	ja     80070c <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8006c1:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8006c4:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8006c7:	8b 45 18             	mov    0x18(%ebp),%eax
  8006ca:	ba 00 00 00 00       	mov    $0x0,%edx
  8006cf:	52                   	push   %edx
  8006d0:	50                   	push   %eax
  8006d1:	ff 75 f4             	pushl  -0xc(%ebp)
  8006d4:	ff 75 f0             	pushl  -0x10(%ebp)
  8006d7:	e8 74 13 00 00       	call   801a50 <__udivdi3>
  8006dc:	83 c4 10             	add    $0x10,%esp
  8006df:	83 ec 04             	sub    $0x4,%esp
  8006e2:	ff 75 20             	pushl  0x20(%ebp)
  8006e5:	53                   	push   %ebx
  8006e6:	ff 75 18             	pushl  0x18(%ebp)
  8006e9:	52                   	push   %edx
  8006ea:	50                   	push   %eax
  8006eb:	ff 75 0c             	pushl  0xc(%ebp)
  8006ee:	ff 75 08             	pushl  0x8(%ebp)
  8006f1:	e8 a1 ff ff ff       	call   800697 <printnum>
  8006f6:	83 c4 20             	add    $0x20,%esp
  8006f9:	eb 1a                	jmp    800715 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8006fb:	83 ec 08             	sub    $0x8,%esp
  8006fe:	ff 75 0c             	pushl  0xc(%ebp)
  800701:	ff 75 20             	pushl  0x20(%ebp)
  800704:	8b 45 08             	mov    0x8(%ebp),%eax
  800707:	ff d0                	call   *%eax
  800709:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80070c:	ff 4d 1c             	decl   0x1c(%ebp)
  80070f:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800713:	7f e6                	jg     8006fb <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800715:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800718:	bb 00 00 00 00       	mov    $0x0,%ebx
  80071d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800720:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800723:	53                   	push   %ebx
  800724:	51                   	push   %ecx
  800725:	52                   	push   %edx
  800726:	50                   	push   %eax
  800727:	e8 34 14 00 00       	call   801b60 <__umoddi3>
  80072c:	83 c4 10             	add    $0x10,%esp
  80072f:	05 14 23 80 00       	add    $0x802314,%eax
  800734:	8a 00                	mov    (%eax),%al
  800736:	0f be c0             	movsbl %al,%eax
  800739:	83 ec 08             	sub    $0x8,%esp
  80073c:	ff 75 0c             	pushl  0xc(%ebp)
  80073f:	50                   	push   %eax
  800740:	8b 45 08             	mov    0x8(%ebp),%eax
  800743:	ff d0                	call   *%eax
  800745:	83 c4 10             	add    $0x10,%esp
}
  800748:	90                   	nop
  800749:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80074c:	c9                   	leave  
  80074d:	c3                   	ret    

0080074e <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80074e:	55                   	push   %ebp
  80074f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800751:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800755:	7e 1c                	jle    800773 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800757:	8b 45 08             	mov    0x8(%ebp),%eax
  80075a:	8b 00                	mov    (%eax),%eax
  80075c:	8d 50 08             	lea    0x8(%eax),%edx
  80075f:	8b 45 08             	mov    0x8(%ebp),%eax
  800762:	89 10                	mov    %edx,(%eax)
  800764:	8b 45 08             	mov    0x8(%ebp),%eax
  800767:	8b 00                	mov    (%eax),%eax
  800769:	83 e8 08             	sub    $0x8,%eax
  80076c:	8b 50 04             	mov    0x4(%eax),%edx
  80076f:	8b 00                	mov    (%eax),%eax
  800771:	eb 40                	jmp    8007b3 <getuint+0x65>
	else if (lflag)
  800773:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800777:	74 1e                	je     800797 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800779:	8b 45 08             	mov    0x8(%ebp),%eax
  80077c:	8b 00                	mov    (%eax),%eax
  80077e:	8d 50 04             	lea    0x4(%eax),%edx
  800781:	8b 45 08             	mov    0x8(%ebp),%eax
  800784:	89 10                	mov    %edx,(%eax)
  800786:	8b 45 08             	mov    0x8(%ebp),%eax
  800789:	8b 00                	mov    (%eax),%eax
  80078b:	83 e8 04             	sub    $0x4,%eax
  80078e:	8b 00                	mov    (%eax),%eax
  800790:	ba 00 00 00 00       	mov    $0x0,%edx
  800795:	eb 1c                	jmp    8007b3 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800797:	8b 45 08             	mov    0x8(%ebp),%eax
  80079a:	8b 00                	mov    (%eax),%eax
  80079c:	8d 50 04             	lea    0x4(%eax),%edx
  80079f:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a2:	89 10                	mov    %edx,(%eax)
  8007a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a7:	8b 00                	mov    (%eax),%eax
  8007a9:	83 e8 04             	sub    $0x4,%eax
  8007ac:	8b 00                	mov    (%eax),%eax
  8007ae:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8007b3:	5d                   	pop    %ebp
  8007b4:	c3                   	ret    

008007b5 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8007b5:	55                   	push   %ebp
  8007b6:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007b8:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007bc:	7e 1c                	jle    8007da <getint+0x25>
		return va_arg(*ap, long long);
  8007be:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c1:	8b 00                	mov    (%eax),%eax
  8007c3:	8d 50 08             	lea    0x8(%eax),%edx
  8007c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c9:	89 10                	mov    %edx,(%eax)
  8007cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ce:	8b 00                	mov    (%eax),%eax
  8007d0:	83 e8 08             	sub    $0x8,%eax
  8007d3:	8b 50 04             	mov    0x4(%eax),%edx
  8007d6:	8b 00                	mov    (%eax),%eax
  8007d8:	eb 38                	jmp    800812 <getint+0x5d>
	else if (lflag)
  8007da:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007de:	74 1a                	je     8007fa <getint+0x45>
		return va_arg(*ap, long);
  8007e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e3:	8b 00                	mov    (%eax),%eax
  8007e5:	8d 50 04             	lea    0x4(%eax),%edx
  8007e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007eb:	89 10                	mov    %edx,(%eax)
  8007ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f0:	8b 00                	mov    (%eax),%eax
  8007f2:	83 e8 04             	sub    $0x4,%eax
  8007f5:	8b 00                	mov    (%eax),%eax
  8007f7:	99                   	cltd   
  8007f8:	eb 18                	jmp    800812 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8007fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fd:	8b 00                	mov    (%eax),%eax
  8007ff:	8d 50 04             	lea    0x4(%eax),%edx
  800802:	8b 45 08             	mov    0x8(%ebp),%eax
  800805:	89 10                	mov    %edx,(%eax)
  800807:	8b 45 08             	mov    0x8(%ebp),%eax
  80080a:	8b 00                	mov    (%eax),%eax
  80080c:	83 e8 04             	sub    $0x4,%eax
  80080f:	8b 00                	mov    (%eax),%eax
  800811:	99                   	cltd   
}
  800812:	5d                   	pop    %ebp
  800813:	c3                   	ret    

00800814 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800814:	55                   	push   %ebp
  800815:	89 e5                	mov    %esp,%ebp
  800817:	56                   	push   %esi
  800818:	53                   	push   %ebx
  800819:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80081c:	eb 17                	jmp    800835 <vprintfmt+0x21>
			if (ch == '\0')
  80081e:	85 db                	test   %ebx,%ebx
  800820:	0f 84 c1 03 00 00    	je     800be7 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800826:	83 ec 08             	sub    $0x8,%esp
  800829:	ff 75 0c             	pushl  0xc(%ebp)
  80082c:	53                   	push   %ebx
  80082d:	8b 45 08             	mov    0x8(%ebp),%eax
  800830:	ff d0                	call   *%eax
  800832:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800835:	8b 45 10             	mov    0x10(%ebp),%eax
  800838:	8d 50 01             	lea    0x1(%eax),%edx
  80083b:	89 55 10             	mov    %edx,0x10(%ebp)
  80083e:	8a 00                	mov    (%eax),%al
  800840:	0f b6 d8             	movzbl %al,%ebx
  800843:	83 fb 25             	cmp    $0x25,%ebx
  800846:	75 d6                	jne    80081e <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800848:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80084c:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800853:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80085a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800861:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800868:	8b 45 10             	mov    0x10(%ebp),%eax
  80086b:	8d 50 01             	lea    0x1(%eax),%edx
  80086e:	89 55 10             	mov    %edx,0x10(%ebp)
  800871:	8a 00                	mov    (%eax),%al
  800873:	0f b6 d8             	movzbl %al,%ebx
  800876:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800879:	83 f8 5b             	cmp    $0x5b,%eax
  80087c:	0f 87 3d 03 00 00    	ja     800bbf <vprintfmt+0x3ab>
  800882:	8b 04 85 38 23 80 00 	mov    0x802338(,%eax,4),%eax
  800889:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80088b:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80088f:	eb d7                	jmp    800868 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800891:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800895:	eb d1                	jmp    800868 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800897:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80089e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8008a1:	89 d0                	mov    %edx,%eax
  8008a3:	c1 e0 02             	shl    $0x2,%eax
  8008a6:	01 d0                	add    %edx,%eax
  8008a8:	01 c0                	add    %eax,%eax
  8008aa:	01 d8                	add    %ebx,%eax
  8008ac:	83 e8 30             	sub    $0x30,%eax
  8008af:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8008b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8008b5:	8a 00                	mov    (%eax),%al
  8008b7:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8008ba:	83 fb 2f             	cmp    $0x2f,%ebx
  8008bd:	7e 3e                	jle    8008fd <vprintfmt+0xe9>
  8008bf:	83 fb 39             	cmp    $0x39,%ebx
  8008c2:	7f 39                	jg     8008fd <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008c4:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8008c7:	eb d5                	jmp    80089e <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8008c9:	8b 45 14             	mov    0x14(%ebp),%eax
  8008cc:	83 c0 04             	add    $0x4,%eax
  8008cf:	89 45 14             	mov    %eax,0x14(%ebp)
  8008d2:	8b 45 14             	mov    0x14(%ebp),%eax
  8008d5:	83 e8 04             	sub    $0x4,%eax
  8008d8:	8b 00                	mov    (%eax),%eax
  8008da:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8008dd:	eb 1f                	jmp    8008fe <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8008df:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008e3:	79 83                	jns    800868 <vprintfmt+0x54>
				width = 0;
  8008e5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8008ec:	e9 77 ff ff ff       	jmp    800868 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8008f1:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8008f8:	e9 6b ff ff ff       	jmp    800868 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8008fd:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8008fe:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800902:	0f 89 60 ff ff ff    	jns    800868 <vprintfmt+0x54>
				width = precision, precision = -1;
  800908:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80090b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80090e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800915:	e9 4e ff ff ff       	jmp    800868 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80091a:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80091d:	e9 46 ff ff ff       	jmp    800868 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800922:	8b 45 14             	mov    0x14(%ebp),%eax
  800925:	83 c0 04             	add    $0x4,%eax
  800928:	89 45 14             	mov    %eax,0x14(%ebp)
  80092b:	8b 45 14             	mov    0x14(%ebp),%eax
  80092e:	83 e8 04             	sub    $0x4,%eax
  800931:	8b 00                	mov    (%eax),%eax
  800933:	83 ec 08             	sub    $0x8,%esp
  800936:	ff 75 0c             	pushl  0xc(%ebp)
  800939:	50                   	push   %eax
  80093a:	8b 45 08             	mov    0x8(%ebp),%eax
  80093d:	ff d0                	call   *%eax
  80093f:	83 c4 10             	add    $0x10,%esp
			break;
  800942:	e9 9b 02 00 00       	jmp    800be2 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800947:	8b 45 14             	mov    0x14(%ebp),%eax
  80094a:	83 c0 04             	add    $0x4,%eax
  80094d:	89 45 14             	mov    %eax,0x14(%ebp)
  800950:	8b 45 14             	mov    0x14(%ebp),%eax
  800953:	83 e8 04             	sub    $0x4,%eax
  800956:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800958:	85 db                	test   %ebx,%ebx
  80095a:	79 02                	jns    80095e <vprintfmt+0x14a>
				err = -err;
  80095c:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80095e:	83 fb 64             	cmp    $0x64,%ebx
  800961:	7f 0b                	jg     80096e <vprintfmt+0x15a>
  800963:	8b 34 9d 80 21 80 00 	mov    0x802180(,%ebx,4),%esi
  80096a:	85 f6                	test   %esi,%esi
  80096c:	75 19                	jne    800987 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80096e:	53                   	push   %ebx
  80096f:	68 25 23 80 00       	push   $0x802325
  800974:	ff 75 0c             	pushl  0xc(%ebp)
  800977:	ff 75 08             	pushl  0x8(%ebp)
  80097a:	e8 70 02 00 00       	call   800bef <printfmt>
  80097f:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800982:	e9 5b 02 00 00       	jmp    800be2 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800987:	56                   	push   %esi
  800988:	68 2e 23 80 00       	push   $0x80232e
  80098d:	ff 75 0c             	pushl  0xc(%ebp)
  800990:	ff 75 08             	pushl  0x8(%ebp)
  800993:	e8 57 02 00 00       	call   800bef <printfmt>
  800998:	83 c4 10             	add    $0x10,%esp
			break;
  80099b:	e9 42 02 00 00       	jmp    800be2 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8009a0:	8b 45 14             	mov    0x14(%ebp),%eax
  8009a3:	83 c0 04             	add    $0x4,%eax
  8009a6:	89 45 14             	mov    %eax,0x14(%ebp)
  8009a9:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ac:	83 e8 04             	sub    $0x4,%eax
  8009af:	8b 30                	mov    (%eax),%esi
  8009b1:	85 f6                	test   %esi,%esi
  8009b3:	75 05                	jne    8009ba <vprintfmt+0x1a6>
				p = "(null)";
  8009b5:	be 31 23 80 00       	mov    $0x802331,%esi
			if (width > 0 && padc != '-')
  8009ba:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009be:	7e 6d                	jle    800a2d <vprintfmt+0x219>
  8009c0:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8009c4:	74 67                	je     800a2d <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8009c6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009c9:	83 ec 08             	sub    $0x8,%esp
  8009cc:	50                   	push   %eax
  8009cd:	56                   	push   %esi
  8009ce:	e8 1e 03 00 00       	call   800cf1 <strnlen>
  8009d3:	83 c4 10             	add    $0x10,%esp
  8009d6:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8009d9:	eb 16                	jmp    8009f1 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8009db:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8009df:	83 ec 08             	sub    $0x8,%esp
  8009e2:	ff 75 0c             	pushl  0xc(%ebp)
  8009e5:	50                   	push   %eax
  8009e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e9:	ff d0                	call   *%eax
  8009eb:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8009ee:	ff 4d e4             	decl   -0x1c(%ebp)
  8009f1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009f5:	7f e4                	jg     8009db <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8009f7:	eb 34                	jmp    800a2d <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8009f9:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8009fd:	74 1c                	je     800a1b <vprintfmt+0x207>
  8009ff:	83 fb 1f             	cmp    $0x1f,%ebx
  800a02:	7e 05                	jle    800a09 <vprintfmt+0x1f5>
  800a04:	83 fb 7e             	cmp    $0x7e,%ebx
  800a07:	7e 12                	jle    800a1b <vprintfmt+0x207>
					putch('?', putdat);
  800a09:	83 ec 08             	sub    $0x8,%esp
  800a0c:	ff 75 0c             	pushl  0xc(%ebp)
  800a0f:	6a 3f                	push   $0x3f
  800a11:	8b 45 08             	mov    0x8(%ebp),%eax
  800a14:	ff d0                	call   *%eax
  800a16:	83 c4 10             	add    $0x10,%esp
  800a19:	eb 0f                	jmp    800a2a <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a1b:	83 ec 08             	sub    $0x8,%esp
  800a1e:	ff 75 0c             	pushl  0xc(%ebp)
  800a21:	53                   	push   %ebx
  800a22:	8b 45 08             	mov    0x8(%ebp),%eax
  800a25:	ff d0                	call   *%eax
  800a27:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a2a:	ff 4d e4             	decl   -0x1c(%ebp)
  800a2d:	89 f0                	mov    %esi,%eax
  800a2f:	8d 70 01             	lea    0x1(%eax),%esi
  800a32:	8a 00                	mov    (%eax),%al
  800a34:	0f be d8             	movsbl %al,%ebx
  800a37:	85 db                	test   %ebx,%ebx
  800a39:	74 24                	je     800a5f <vprintfmt+0x24b>
  800a3b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a3f:	78 b8                	js     8009f9 <vprintfmt+0x1e5>
  800a41:	ff 4d e0             	decl   -0x20(%ebp)
  800a44:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a48:	79 af                	jns    8009f9 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a4a:	eb 13                	jmp    800a5f <vprintfmt+0x24b>
				putch(' ', putdat);
  800a4c:	83 ec 08             	sub    $0x8,%esp
  800a4f:	ff 75 0c             	pushl  0xc(%ebp)
  800a52:	6a 20                	push   $0x20
  800a54:	8b 45 08             	mov    0x8(%ebp),%eax
  800a57:	ff d0                	call   *%eax
  800a59:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a5c:	ff 4d e4             	decl   -0x1c(%ebp)
  800a5f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a63:	7f e7                	jg     800a4c <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a65:	e9 78 01 00 00       	jmp    800be2 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a6a:	83 ec 08             	sub    $0x8,%esp
  800a6d:	ff 75 e8             	pushl  -0x18(%ebp)
  800a70:	8d 45 14             	lea    0x14(%ebp),%eax
  800a73:	50                   	push   %eax
  800a74:	e8 3c fd ff ff       	call   8007b5 <getint>
  800a79:	83 c4 10             	add    $0x10,%esp
  800a7c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a7f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a82:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a85:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a88:	85 d2                	test   %edx,%edx
  800a8a:	79 23                	jns    800aaf <vprintfmt+0x29b>
				putch('-', putdat);
  800a8c:	83 ec 08             	sub    $0x8,%esp
  800a8f:	ff 75 0c             	pushl  0xc(%ebp)
  800a92:	6a 2d                	push   $0x2d
  800a94:	8b 45 08             	mov    0x8(%ebp),%eax
  800a97:	ff d0                	call   *%eax
  800a99:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800a9c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a9f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800aa2:	f7 d8                	neg    %eax
  800aa4:	83 d2 00             	adc    $0x0,%edx
  800aa7:	f7 da                	neg    %edx
  800aa9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800aac:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800aaf:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ab6:	e9 bc 00 00 00       	jmp    800b77 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800abb:	83 ec 08             	sub    $0x8,%esp
  800abe:	ff 75 e8             	pushl  -0x18(%ebp)
  800ac1:	8d 45 14             	lea    0x14(%ebp),%eax
  800ac4:	50                   	push   %eax
  800ac5:	e8 84 fc ff ff       	call   80074e <getuint>
  800aca:	83 c4 10             	add    $0x10,%esp
  800acd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ad0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800ad3:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ada:	e9 98 00 00 00       	jmp    800b77 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800adf:	83 ec 08             	sub    $0x8,%esp
  800ae2:	ff 75 0c             	pushl  0xc(%ebp)
  800ae5:	6a 58                	push   $0x58
  800ae7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aea:	ff d0                	call   *%eax
  800aec:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800aef:	83 ec 08             	sub    $0x8,%esp
  800af2:	ff 75 0c             	pushl  0xc(%ebp)
  800af5:	6a 58                	push   $0x58
  800af7:	8b 45 08             	mov    0x8(%ebp),%eax
  800afa:	ff d0                	call   *%eax
  800afc:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800aff:	83 ec 08             	sub    $0x8,%esp
  800b02:	ff 75 0c             	pushl  0xc(%ebp)
  800b05:	6a 58                	push   $0x58
  800b07:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0a:	ff d0                	call   *%eax
  800b0c:	83 c4 10             	add    $0x10,%esp
			break;
  800b0f:	e9 ce 00 00 00       	jmp    800be2 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b14:	83 ec 08             	sub    $0x8,%esp
  800b17:	ff 75 0c             	pushl  0xc(%ebp)
  800b1a:	6a 30                	push   $0x30
  800b1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1f:	ff d0                	call   *%eax
  800b21:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b24:	83 ec 08             	sub    $0x8,%esp
  800b27:	ff 75 0c             	pushl  0xc(%ebp)
  800b2a:	6a 78                	push   $0x78
  800b2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b2f:	ff d0                	call   *%eax
  800b31:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b34:	8b 45 14             	mov    0x14(%ebp),%eax
  800b37:	83 c0 04             	add    $0x4,%eax
  800b3a:	89 45 14             	mov    %eax,0x14(%ebp)
  800b3d:	8b 45 14             	mov    0x14(%ebp),%eax
  800b40:	83 e8 04             	sub    $0x4,%eax
  800b43:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b45:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b48:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b4f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b56:	eb 1f                	jmp    800b77 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b58:	83 ec 08             	sub    $0x8,%esp
  800b5b:	ff 75 e8             	pushl  -0x18(%ebp)
  800b5e:	8d 45 14             	lea    0x14(%ebp),%eax
  800b61:	50                   	push   %eax
  800b62:	e8 e7 fb ff ff       	call   80074e <getuint>
  800b67:	83 c4 10             	add    $0x10,%esp
  800b6a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b6d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b70:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b77:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b7b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b7e:	83 ec 04             	sub    $0x4,%esp
  800b81:	52                   	push   %edx
  800b82:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b85:	50                   	push   %eax
  800b86:	ff 75 f4             	pushl  -0xc(%ebp)
  800b89:	ff 75 f0             	pushl  -0x10(%ebp)
  800b8c:	ff 75 0c             	pushl  0xc(%ebp)
  800b8f:	ff 75 08             	pushl  0x8(%ebp)
  800b92:	e8 00 fb ff ff       	call   800697 <printnum>
  800b97:	83 c4 20             	add    $0x20,%esp
			break;
  800b9a:	eb 46                	jmp    800be2 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800b9c:	83 ec 08             	sub    $0x8,%esp
  800b9f:	ff 75 0c             	pushl  0xc(%ebp)
  800ba2:	53                   	push   %ebx
  800ba3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba6:	ff d0                	call   *%eax
  800ba8:	83 c4 10             	add    $0x10,%esp
			break;
  800bab:	eb 35                	jmp    800be2 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800bad:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800bb4:	eb 2c                	jmp    800be2 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800bb6:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800bbd:	eb 23                	jmp    800be2 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800bbf:	83 ec 08             	sub    $0x8,%esp
  800bc2:	ff 75 0c             	pushl  0xc(%ebp)
  800bc5:	6a 25                	push   $0x25
  800bc7:	8b 45 08             	mov    0x8(%ebp),%eax
  800bca:	ff d0                	call   *%eax
  800bcc:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800bcf:	ff 4d 10             	decl   0x10(%ebp)
  800bd2:	eb 03                	jmp    800bd7 <vprintfmt+0x3c3>
  800bd4:	ff 4d 10             	decl   0x10(%ebp)
  800bd7:	8b 45 10             	mov    0x10(%ebp),%eax
  800bda:	48                   	dec    %eax
  800bdb:	8a 00                	mov    (%eax),%al
  800bdd:	3c 25                	cmp    $0x25,%al
  800bdf:	75 f3                	jne    800bd4 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800be1:	90                   	nop
		}
	}
  800be2:	e9 35 fc ff ff       	jmp    80081c <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800be7:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800be8:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800beb:	5b                   	pop    %ebx
  800bec:	5e                   	pop    %esi
  800bed:	5d                   	pop    %ebp
  800bee:	c3                   	ret    

00800bef <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800bef:	55                   	push   %ebp
  800bf0:	89 e5                	mov    %esp,%ebp
  800bf2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800bf5:	8d 45 10             	lea    0x10(%ebp),%eax
  800bf8:	83 c0 04             	add    $0x4,%eax
  800bfb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800bfe:	8b 45 10             	mov    0x10(%ebp),%eax
  800c01:	ff 75 f4             	pushl  -0xc(%ebp)
  800c04:	50                   	push   %eax
  800c05:	ff 75 0c             	pushl  0xc(%ebp)
  800c08:	ff 75 08             	pushl  0x8(%ebp)
  800c0b:	e8 04 fc ff ff       	call   800814 <vprintfmt>
  800c10:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c13:	90                   	nop
  800c14:	c9                   	leave  
  800c15:	c3                   	ret    

00800c16 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c16:	55                   	push   %ebp
  800c17:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c19:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c1c:	8b 40 08             	mov    0x8(%eax),%eax
  800c1f:	8d 50 01             	lea    0x1(%eax),%edx
  800c22:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c25:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c28:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c2b:	8b 10                	mov    (%eax),%edx
  800c2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c30:	8b 40 04             	mov    0x4(%eax),%eax
  800c33:	39 c2                	cmp    %eax,%edx
  800c35:	73 12                	jae    800c49 <sprintputch+0x33>
		*b->buf++ = ch;
  800c37:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3a:	8b 00                	mov    (%eax),%eax
  800c3c:	8d 48 01             	lea    0x1(%eax),%ecx
  800c3f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c42:	89 0a                	mov    %ecx,(%edx)
  800c44:	8b 55 08             	mov    0x8(%ebp),%edx
  800c47:	88 10                	mov    %dl,(%eax)
}
  800c49:	90                   	nop
  800c4a:	5d                   	pop    %ebp
  800c4b:	c3                   	ret    

00800c4c <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c4c:	55                   	push   %ebp
  800c4d:	89 e5                	mov    %esp,%ebp
  800c4f:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c52:	8b 45 08             	mov    0x8(%ebp),%eax
  800c55:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c58:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c5b:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c61:	01 d0                	add    %edx,%eax
  800c63:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c66:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c6d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c71:	74 06                	je     800c79 <vsnprintf+0x2d>
  800c73:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c77:	7f 07                	jg     800c80 <vsnprintf+0x34>
		return -E_INVAL;
  800c79:	b8 03 00 00 00       	mov    $0x3,%eax
  800c7e:	eb 20                	jmp    800ca0 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c80:	ff 75 14             	pushl  0x14(%ebp)
  800c83:	ff 75 10             	pushl  0x10(%ebp)
  800c86:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c89:	50                   	push   %eax
  800c8a:	68 16 0c 80 00       	push   $0x800c16
  800c8f:	e8 80 fb ff ff       	call   800814 <vprintfmt>
  800c94:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800c97:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c9a:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800c9d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ca0:	c9                   	leave  
  800ca1:	c3                   	ret    

00800ca2 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ca2:	55                   	push   %ebp
  800ca3:	89 e5                	mov    %esp,%ebp
  800ca5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ca8:	8d 45 10             	lea    0x10(%ebp),%eax
  800cab:	83 c0 04             	add    $0x4,%eax
  800cae:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800cb1:	8b 45 10             	mov    0x10(%ebp),%eax
  800cb4:	ff 75 f4             	pushl  -0xc(%ebp)
  800cb7:	50                   	push   %eax
  800cb8:	ff 75 0c             	pushl  0xc(%ebp)
  800cbb:	ff 75 08             	pushl  0x8(%ebp)
  800cbe:	e8 89 ff ff ff       	call   800c4c <vsnprintf>
  800cc3:	83 c4 10             	add    $0x10,%esp
  800cc6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800cc9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ccc:	c9                   	leave  
  800ccd:	c3                   	ret    

00800cce <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800cce:	55                   	push   %ebp
  800ccf:	89 e5                	mov    %esp,%ebp
  800cd1:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800cd4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800cdb:	eb 06                	jmp    800ce3 <strlen+0x15>
		n++;
  800cdd:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ce0:	ff 45 08             	incl   0x8(%ebp)
  800ce3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce6:	8a 00                	mov    (%eax),%al
  800ce8:	84 c0                	test   %al,%al
  800cea:	75 f1                	jne    800cdd <strlen+0xf>
		n++;
	return n;
  800cec:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800cef:	c9                   	leave  
  800cf0:	c3                   	ret    

00800cf1 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800cf1:	55                   	push   %ebp
  800cf2:	89 e5                	mov    %esp,%ebp
  800cf4:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800cf7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800cfe:	eb 09                	jmp    800d09 <strnlen+0x18>
		n++;
  800d00:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d03:	ff 45 08             	incl   0x8(%ebp)
  800d06:	ff 4d 0c             	decl   0xc(%ebp)
  800d09:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d0d:	74 09                	je     800d18 <strnlen+0x27>
  800d0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d12:	8a 00                	mov    (%eax),%al
  800d14:	84 c0                	test   %al,%al
  800d16:	75 e8                	jne    800d00 <strnlen+0xf>
		n++;
	return n;
  800d18:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d1b:	c9                   	leave  
  800d1c:	c3                   	ret    

00800d1d <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d1d:	55                   	push   %ebp
  800d1e:	89 e5                	mov    %esp,%ebp
  800d20:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d23:	8b 45 08             	mov    0x8(%ebp),%eax
  800d26:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d29:	90                   	nop
  800d2a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2d:	8d 50 01             	lea    0x1(%eax),%edx
  800d30:	89 55 08             	mov    %edx,0x8(%ebp)
  800d33:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d36:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d39:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d3c:	8a 12                	mov    (%edx),%dl
  800d3e:	88 10                	mov    %dl,(%eax)
  800d40:	8a 00                	mov    (%eax),%al
  800d42:	84 c0                	test   %al,%al
  800d44:	75 e4                	jne    800d2a <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d46:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d49:	c9                   	leave  
  800d4a:	c3                   	ret    

00800d4b <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d4b:	55                   	push   %ebp
  800d4c:	89 e5                	mov    %esp,%ebp
  800d4e:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d51:	8b 45 08             	mov    0x8(%ebp),%eax
  800d54:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d57:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d5e:	eb 1f                	jmp    800d7f <strncpy+0x34>
		*dst++ = *src;
  800d60:	8b 45 08             	mov    0x8(%ebp),%eax
  800d63:	8d 50 01             	lea    0x1(%eax),%edx
  800d66:	89 55 08             	mov    %edx,0x8(%ebp)
  800d69:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d6c:	8a 12                	mov    (%edx),%dl
  800d6e:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d70:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d73:	8a 00                	mov    (%eax),%al
  800d75:	84 c0                	test   %al,%al
  800d77:	74 03                	je     800d7c <strncpy+0x31>
			src++;
  800d79:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800d7c:	ff 45 fc             	incl   -0x4(%ebp)
  800d7f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d82:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d85:	72 d9                	jb     800d60 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800d87:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800d8a:	c9                   	leave  
  800d8b:	c3                   	ret    

00800d8c <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800d8c:	55                   	push   %ebp
  800d8d:	89 e5                	mov    %esp,%ebp
  800d8f:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800d92:	8b 45 08             	mov    0x8(%ebp),%eax
  800d95:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800d98:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d9c:	74 30                	je     800dce <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800d9e:	eb 16                	jmp    800db6 <strlcpy+0x2a>
			*dst++ = *src++;
  800da0:	8b 45 08             	mov    0x8(%ebp),%eax
  800da3:	8d 50 01             	lea    0x1(%eax),%edx
  800da6:	89 55 08             	mov    %edx,0x8(%ebp)
  800da9:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dac:	8d 4a 01             	lea    0x1(%edx),%ecx
  800daf:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800db2:	8a 12                	mov    (%edx),%dl
  800db4:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800db6:	ff 4d 10             	decl   0x10(%ebp)
  800db9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dbd:	74 09                	je     800dc8 <strlcpy+0x3c>
  800dbf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dc2:	8a 00                	mov    (%eax),%al
  800dc4:	84 c0                	test   %al,%al
  800dc6:	75 d8                	jne    800da0 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800dc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcb:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800dce:	8b 55 08             	mov    0x8(%ebp),%edx
  800dd1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dd4:	29 c2                	sub    %eax,%edx
  800dd6:	89 d0                	mov    %edx,%eax
}
  800dd8:	c9                   	leave  
  800dd9:	c3                   	ret    

00800dda <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800dda:	55                   	push   %ebp
  800ddb:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800ddd:	eb 06                	jmp    800de5 <strcmp+0xb>
		p++, q++;
  800ddf:	ff 45 08             	incl   0x8(%ebp)
  800de2:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800de5:	8b 45 08             	mov    0x8(%ebp),%eax
  800de8:	8a 00                	mov    (%eax),%al
  800dea:	84 c0                	test   %al,%al
  800dec:	74 0e                	je     800dfc <strcmp+0x22>
  800dee:	8b 45 08             	mov    0x8(%ebp),%eax
  800df1:	8a 10                	mov    (%eax),%dl
  800df3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df6:	8a 00                	mov    (%eax),%al
  800df8:	38 c2                	cmp    %al,%dl
  800dfa:	74 e3                	je     800ddf <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800dfc:	8b 45 08             	mov    0x8(%ebp),%eax
  800dff:	8a 00                	mov    (%eax),%al
  800e01:	0f b6 d0             	movzbl %al,%edx
  800e04:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e07:	8a 00                	mov    (%eax),%al
  800e09:	0f b6 c0             	movzbl %al,%eax
  800e0c:	29 c2                	sub    %eax,%edx
  800e0e:	89 d0                	mov    %edx,%eax
}
  800e10:	5d                   	pop    %ebp
  800e11:	c3                   	ret    

00800e12 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e12:	55                   	push   %ebp
  800e13:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e15:	eb 09                	jmp    800e20 <strncmp+0xe>
		n--, p++, q++;
  800e17:	ff 4d 10             	decl   0x10(%ebp)
  800e1a:	ff 45 08             	incl   0x8(%ebp)
  800e1d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e20:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e24:	74 17                	je     800e3d <strncmp+0x2b>
  800e26:	8b 45 08             	mov    0x8(%ebp),%eax
  800e29:	8a 00                	mov    (%eax),%al
  800e2b:	84 c0                	test   %al,%al
  800e2d:	74 0e                	je     800e3d <strncmp+0x2b>
  800e2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e32:	8a 10                	mov    (%eax),%dl
  800e34:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e37:	8a 00                	mov    (%eax),%al
  800e39:	38 c2                	cmp    %al,%dl
  800e3b:	74 da                	je     800e17 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e3d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e41:	75 07                	jne    800e4a <strncmp+0x38>
		return 0;
  800e43:	b8 00 00 00 00       	mov    $0x0,%eax
  800e48:	eb 14                	jmp    800e5e <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4d:	8a 00                	mov    (%eax),%al
  800e4f:	0f b6 d0             	movzbl %al,%edx
  800e52:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e55:	8a 00                	mov    (%eax),%al
  800e57:	0f b6 c0             	movzbl %al,%eax
  800e5a:	29 c2                	sub    %eax,%edx
  800e5c:	89 d0                	mov    %edx,%eax
}
  800e5e:	5d                   	pop    %ebp
  800e5f:	c3                   	ret    

00800e60 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e60:	55                   	push   %ebp
  800e61:	89 e5                	mov    %esp,%ebp
  800e63:	83 ec 04             	sub    $0x4,%esp
  800e66:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e69:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e6c:	eb 12                	jmp    800e80 <strchr+0x20>
		if (*s == c)
  800e6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e71:	8a 00                	mov    (%eax),%al
  800e73:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e76:	75 05                	jne    800e7d <strchr+0x1d>
			return (char *) s;
  800e78:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7b:	eb 11                	jmp    800e8e <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800e7d:	ff 45 08             	incl   0x8(%ebp)
  800e80:	8b 45 08             	mov    0x8(%ebp),%eax
  800e83:	8a 00                	mov    (%eax),%al
  800e85:	84 c0                	test   %al,%al
  800e87:	75 e5                	jne    800e6e <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800e89:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e8e:	c9                   	leave  
  800e8f:	c3                   	ret    

00800e90 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800e90:	55                   	push   %ebp
  800e91:	89 e5                	mov    %esp,%ebp
  800e93:	83 ec 04             	sub    $0x4,%esp
  800e96:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e99:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e9c:	eb 0d                	jmp    800eab <strfind+0x1b>
		if (*s == c)
  800e9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea1:	8a 00                	mov    (%eax),%al
  800ea3:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ea6:	74 0e                	je     800eb6 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800ea8:	ff 45 08             	incl   0x8(%ebp)
  800eab:	8b 45 08             	mov    0x8(%ebp),%eax
  800eae:	8a 00                	mov    (%eax),%al
  800eb0:	84 c0                	test   %al,%al
  800eb2:	75 ea                	jne    800e9e <strfind+0xe>
  800eb4:	eb 01                	jmp    800eb7 <strfind+0x27>
		if (*s == c)
			break;
  800eb6:	90                   	nop
	return (char *) s;
  800eb7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800eba:	c9                   	leave  
  800ebb:	c3                   	ret    

00800ebc <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800ebc:	55                   	push   %ebp
  800ebd:	89 e5                	mov    %esp,%ebp
  800ebf:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800ec2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800ec8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ecc:	76 63                	jbe    800f31 <memset+0x75>
		uint64 data_block = c;
  800ece:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ed1:	99                   	cltd   
  800ed2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ed5:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800ed8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800edb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ede:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800ee2:	c1 e0 08             	shl    $0x8,%eax
  800ee5:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ee8:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800eeb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800eee:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ef1:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800ef5:	c1 e0 10             	shl    $0x10,%eax
  800ef8:	09 45 f0             	or     %eax,-0x10(%ebp)
  800efb:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800efe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f01:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f04:	89 c2                	mov    %eax,%edx
  800f06:	b8 00 00 00 00       	mov    $0x0,%eax
  800f0b:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f0e:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f11:	eb 18                	jmp    800f2b <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f13:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f16:	8d 41 08             	lea    0x8(%ecx),%eax
  800f19:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f1c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f1f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f22:	89 01                	mov    %eax,(%ecx)
  800f24:	89 51 04             	mov    %edx,0x4(%ecx)
  800f27:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f2b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f2f:	77 e2                	ja     800f13 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f31:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f35:	74 23                	je     800f5a <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f37:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f3a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f3d:	eb 0e                	jmp    800f4d <memset+0x91>
			*p8++ = (uint8)c;
  800f3f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f42:	8d 50 01             	lea    0x1(%eax),%edx
  800f45:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f48:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f4b:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f4d:	8b 45 10             	mov    0x10(%ebp),%eax
  800f50:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f53:	89 55 10             	mov    %edx,0x10(%ebp)
  800f56:	85 c0                	test   %eax,%eax
  800f58:	75 e5                	jne    800f3f <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f5a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f5d:	c9                   	leave  
  800f5e:	c3                   	ret    

00800f5f <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f5f:	55                   	push   %ebp
  800f60:	89 e5                	mov    %esp,%ebp
  800f62:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f65:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f68:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f71:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f75:	76 24                	jbe    800f9b <memcpy+0x3c>
		while(n >= 8){
  800f77:	eb 1c                	jmp    800f95 <memcpy+0x36>
			*d64 = *s64;
  800f79:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f7c:	8b 50 04             	mov    0x4(%eax),%edx
  800f7f:	8b 00                	mov    (%eax),%eax
  800f81:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f84:	89 01                	mov    %eax,(%ecx)
  800f86:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800f89:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800f8d:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800f91:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800f95:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f99:	77 de                	ja     800f79 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800f9b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f9f:	74 31                	je     800fd2 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800fa1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fa4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800fa7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800faa:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800fad:	eb 16                	jmp    800fc5 <memcpy+0x66>
			*d8++ = *s8++;
  800faf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fb2:	8d 50 01             	lea    0x1(%eax),%edx
  800fb5:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800fb8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fbb:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fbe:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800fc1:	8a 12                	mov    (%edx),%dl
  800fc3:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800fc5:	8b 45 10             	mov    0x10(%ebp),%eax
  800fc8:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fcb:	89 55 10             	mov    %edx,0x10(%ebp)
  800fce:	85 c0                	test   %eax,%eax
  800fd0:	75 dd                	jne    800faf <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800fd2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fd5:	c9                   	leave  
  800fd6:	c3                   	ret    

00800fd7 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800fd7:	55                   	push   %ebp
  800fd8:	89 e5                	mov    %esp,%ebp
  800fda:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800fdd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fe0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800fe3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800fe9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fec:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800fef:	73 50                	jae    801041 <memmove+0x6a>
  800ff1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800ff4:	8b 45 10             	mov    0x10(%ebp),%eax
  800ff7:	01 d0                	add    %edx,%eax
  800ff9:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800ffc:	76 43                	jbe    801041 <memmove+0x6a>
		s += n;
  800ffe:	8b 45 10             	mov    0x10(%ebp),%eax
  801001:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801004:	8b 45 10             	mov    0x10(%ebp),%eax
  801007:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80100a:	eb 10                	jmp    80101c <memmove+0x45>
			*--d = *--s;
  80100c:	ff 4d f8             	decl   -0x8(%ebp)
  80100f:	ff 4d fc             	decl   -0x4(%ebp)
  801012:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801015:	8a 10                	mov    (%eax),%dl
  801017:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80101a:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80101c:	8b 45 10             	mov    0x10(%ebp),%eax
  80101f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801022:	89 55 10             	mov    %edx,0x10(%ebp)
  801025:	85 c0                	test   %eax,%eax
  801027:	75 e3                	jne    80100c <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801029:	eb 23                	jmp    80104e <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80102b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80102e:	8d 50 01             	lea    0x1(%eax),%edx
  801031:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801034:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801037:	8d 4a 01             	lea    0x1(%edx),%ecx
  80103a:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80103d:	8a 12                	mov    (%edx),%dl
  80103f:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801041:	8b 45 10             	mov    0x10(%ebp),%eax
  801044:	8d 50 ff             	lea    -0x1(%eax),%edx
  801047:	89 55 10             	mov    %edx,0x10(%ebp)
  80104a:	85 c0                	test   %eax,%eax
  80104c:	75 dd                	jne    80102b <memmove+0x54>
			*d++ = *s++;

	return dst;
  80104e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801051:	c9                   	leave  
  801052:	c3                   	ret    

00801053 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801053:	55                   	push   %ebp
  801054:	89 e5                	mov    %esp,%ebp
  801056:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801059:	8b 45 08             	mov    0x8(%ebp),%eax
  80105c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80105f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801062:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801065:	eb 2a                	jmp    801091 <memcmp+0x3e>
		if (*s1 != *s2)
  801067:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80106a:	8a 10                	mov    (%eax),%dl
  80106c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80106f:	8a 00                	mov    (%eax),%al
  801071:	38 c2                	cmp    %al,%dl
  801073:	74 16                	je     80108b <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801075:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801078:	8a 00                	mov    (%eax),%al
  80107a:	0f b6 d0             	movzbl %al,%edx
  80107d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801080:	8a 00                	mov    (%eax),%al
  801082:	0f b6 c0             	movzbl %al,%eax
  801085:	29 c2                	sub    %eax,%edx
  801087:	89 d0                	mov    %edx,%eax
  801089:	eb 18                	jmp    8010a3 <memcmp+0x50>
		s1++, s2++;
  80108b:	ff 45 fc             	incl   -0x4(%ebp)
  80108e:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801091:	8b 45 10             	mov    0x10(%ebp),%eax
  801094:	8d 50 ff             	lea    -0x1(%eax),%edx
  801097:	89 55 10             	mov    %edx,0x10(%ebp)
  80109a:	85 c0                	test   %eax,%eax
  80109c:	75 c9                	jne    801067 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80109e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010a3:	c9                   	leave  
  8010a4:	c3                   	ret    

008010a5 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8010a5:	55                   	push   %ebp
  8010a6:	89 e5                	mov    %esp,%ebp
  8010a8:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010ab:	8b 55 08             	mov    0x8(%ebp),%edx
  8010ae:	8b 45 10             	mov    0x10(%ebp),%eax
  8010b1:	01 d0                	add    %edx,%eax
  8010b3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010b6:	eb 15                	jmp    8010cd <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010bb:	8a 00                	mov    (%eax),%al
  8010bd:	0f b6 d0             	movzbl %al,%edx
  8010c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c3:	0f b6 c0             	movzbl %al,%eax
  8010c6:	39 c2                	cmp    %eax,%edx
  8010c8:	74 0d                	je     8010d7 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8010ca:	ff 45 08             	incl   0x8(%ebp)
  8010cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d0:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8010d3:	72 e3                	jb     8010b8 <memfind+0x13>
  8010d5:	eb 01                	jmp    8010d8 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8010d7:	90                   	nop
	return (void *) s;
  8010d8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010db:	c9                   	leave  
  8010dc:	c3                   	ret    

008010dd <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8010dd:	55                   	push   %ebp
  8010de:	89 e5                	mov    %esp,%ebp
  8010e0:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8010e3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8010ea:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010f1:	eb 03                	jmp    8010f6 <strtol+0x19>
		s++;
  8010f3:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f9:	8a 00                	mov    (%eax),%al
  8010fb:	3c 20                	cmp    $0x20,%al
  8010fd:	74 f4                	je     8010f3 <strtol+0x16>
  8010ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801102:	8a 00                	mov    (%eax),%al
  801104:	3c 09                	cmp    $0x9,%al
  801106:	74 eb                	je     8010f3 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801108:	8b 45 08             	mov    0x8(%ebp),%eax
  80110b:	8a 00                	mov    (%eax),%al
  80110d:	3c 2b                	cmp    $0x2b,%al
  80110f:	75 05                	jne    801116 <strtol+0x39>
		s++;
  801111:	ff 45 08             	incl   0x8(%ebp)
  801114:	eb 13                	jmp    801129 <strtol+0x4c>
	else if (*s == '-')
  801116:	8b 45 08             	mov    0x8(%ebp),%eax
  801119:	8a 00                	mov    (%eax),%al
  80111b:	3c 2d                	cmp    $0x2d,%al
  80111d:	75 0a                	jne    801129 <strtol+0x4c>
		s++, neg = 1;
  80111f:	ff 45 08             	incl   0x8(%ebp)
  801122:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801129:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80112d:	74 06                	je     801135 <strtol+0x58>
  80112f:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801133:	75 20                	jne    801155 <strtol+0x78>
  801135:	8b 45 08             	mov    0x8(%ebp),%eax
  801138:	8a 00                	mov    (%eax),%al
  80113a:	3c 30                	cmp    $0x30,%al
  80113c:	75 17                	jne    801155 <strtol+0x78>
  80113e:	8b 45 08             	mov    0x8(%ebp),%eax
  801141:	40                   	inc    %eax
  801142:	8a 00                	mov    (%eax),%al
  801144:	3c 78                	cmp    $0x78,%al
  801146:	75 0d                	jne    801155 <strtol+0x78>
		s += 2, base = 16;
  801148:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80114c:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801153:	eb 28                	jmp    80117d <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801155:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801159:	75 15                	jne    801170 <strtol+0x93>
  80115b:	8b 45 08             	mov    0x8(%ebp),%eax
  80115e:	8a 00                	mov    (%eax),%al
  801160:	3c 30                	cmp    $0x30,%al
  801162:	75 0c                	jne    801170 <strtol+0x93>
		s++, base = 8;
  801164:	ff 45 08             	incl   0x8(%ebp)
  801167:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80116e:	eb 0d                	jmp    80117d <strtol+0xa0>
	else if (base == 0)
  801170:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801174:	75 07                	jne    80117d <strtol+0xa0>
		base = 10;
  801176:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80117d:	8b 45 08             	mov    0x8(%ebp),%eax
  801180:	8a 00                	mov    (%eax),%al
  801182:	3c 2f                	cmp    $0x2f,%al
  801184:	7e 19                	jle    80119f <strtol+0xc2>
  801186:	8b 45 08             	mov    0x8(%ebp),%eax
  801189:	8a 00                	mov    (%eax),%al
  80118b:	3c 39                	cmp    $0x39,%al
  80118d:	7f 10                	jg     80119f <strtol+0xc2>
			dig = *s - '0';
  80118f:	8b 45 08             	mov    0x8(%ebp),%eax
  801192:	8a 00                	mov    (%eax),%al
  801194:	0f be c0             	movsbl %al,%eax
  801197:	83 e8 30             	sub    $0x30,%eax
  80119a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80119d:	eb 42                	jmp    8011e1 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80119f:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a2:	8a 00                	mov    (%eax),%al
  8011a4:	3c 60                	cmp    $0x60,%al
  8011a6:	7e 19                	jle    8011c1 <strtol+0xe4>
  8011a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ab:	8a 00                	mov    (%eax),%al
  8011ad:	3c 7a                	cmp    $0x7a,%al
  8011af:	7f 10                	jg     8011c1 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b4:	8a 00                	mov    (%eax),%al
  8011b6:	0f be c0             	movsbl %al,%eax
  8011b9:	83 e8 57             	sub    $0x57,%eax
  8011bc:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011bf:	eb 20                	jmp    8011e1 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8011c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c4:	8a 00                	mov    (%eax),%al
  8011c6:	3c 40                	cmp    $0x40,%al
  8011c8:	7e 39                	jle    801203 <strtol+0x126>
  8011ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cd:	8a 00                	mov    (%eax),%al
  8011cf:	3c 5a                	cmp    $0x5a,%al
  8011d1:	7f 30                	jg     801203 <strtol+0x126>
			dig = *s - 'A' + 10;
  8011d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d6:	8a 00                	mov    (%eax),%al
  8011d8:	0f be c0             	movsbl %al,%eax
  8011db:	83 e8 37             	sub    $0x37,%eax
  8011de:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8011e1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011e4:	3b 45 10             	cmp    0x10(%ebp),%eax
  8011e7:	7d 19                	jge    801202 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8011e9:	ff 45 08             	incl   0x8(%ebp)
  8011ec:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011ef:	0f af 45 10          	imul   0x10(%ebp),%eax
  8011f3:	89 c2                	mov    %eax,%edx
  8011f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011f8:	01 d0                	add    %edx,%eax
  8011fa:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8011fd:	e9 7b ff ff ff       	jmp    80117d <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801202:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801203:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801207:	74 08                	je     801211 <strtol+0x134>
		*endptr = (char *) s;
  801209:	8b 45 0c             	mov    0xc(%ebp),%eax
  80120c:	8b 55 08             	mov    0x8(%ebp),%edx
  80120f:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801211:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801215:	74 07                	je     80121e <strtol+0x141>
  801217:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80121a:	f7 d8                	neg    %eax
  80121c:	eb 03                	jmp    801221 <strtol+0x144>
  80121e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801221:	c9                   	leave  
  801222:	c3                   	ret    

00801223 <ltostr>:

void
ltostr(long value, char *str)
{
  801223:	55                   	push   %ebp
  801224:	89 e5                	mov    %esp,%ebp
  801226:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801229:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801230:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801237:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80123b:	79 13                	jns    801250 <ltostr+0x2d>
	{
		neg = 1;
  80123d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801244:	8b 45 0c             	mov    0xc(%ebp),%eax
  801247:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80124a:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80124d:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801250:	8b 45 08             	mov    0x8(%ebp),%eax
  801253:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801258:	99                   	cltd   
  801259:	f7 f9                	idiv   %ecx
  80125b:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80125e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801261:	8d 50 01             	lea    0x1(%eax),%edx
  801264:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801267:	89 c2                	mov    %eax,%edx
  801269:	8b 45 0c             	mov    0xc(%ebp),%eax
  80126c:	01 d0                	add    %edx,%eax
  80126e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801271:	83 c2 30             	add    $0x30,%edx
  801274:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801276:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801279:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80127e:	f7 e9                	imul   %ecx
  801280:	c1 fa 02             	sar    $0x2,%edx
  801283:	89 c8                	mov    %ecx,%eax
  801285:	c1 f8 1f             	sar    $0x1f,%eax
  801288:	29 c2                	sub    %eax,%edx
  80128a:	89 d0                	mov    %edx,%eax
  80128c:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80128f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801293:	75 bb                	jne    801250 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801295:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80129c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80129f:	48                   	dec    %eax
  8012a0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8012a3:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012a7:	74 3d                	je     8012e6 <ltostr+0xc3>
		start = 1 ;
  8012a9:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012b0:	eb 34                	jmp    8012e6 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012b2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b8:	01 d0                	add    %edx,%eax
  8012ba:	8a 00                	mov    (%eax),%al
  8012bc:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8012bf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c5:	01 c2                	add    %eax,%edx
  8012c7:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8012ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cd:	01 c8                	add    %ecx,%eax
  8012cf:	8a 00                	mov    (%eax),%al
  8012d1:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8012d3:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8012d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d9:	01 c2                	add    %eax,%edx
  8012db:	8a 45 eb             	mov    -0x15(%ebp),%al
  8012de:	88 02                	mov    %al,(%edx)
		start++ ;
  8012e0:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8012e3:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8012e6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012e9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8012ec:	7c c4                	jl     8012b2 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8012ee:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8012f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f4:	01 d0                	add    %edx,%eax
  8012f6:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8012f9:	90                   	nop
  8012fa:	c9                   	leave  
  8012fb:	c3                   	ret    

008012fc <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8012fc:	55                   	push   %ebp
  8012fd:	89 e5                	mov    %esp,%ebp
  8012ff:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801302:	ff 75 08             	pushl  0x8(%ebp)
  801305:	e8 c4 f9 ff ff       	call   800cce <strlen>
  80130a:	83 c4 04             	add    $0x4,%esp
  80130d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801310:	ff 75 0c             	pushl  0xc(%ebp)
  801313:	e8 b6 f9 ff ff       	call   800cce <strlen>
  801318:	83 c4 04             	add    $0x4,%esp
  80131b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80131e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801325:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80132c:	eb 17                	jmp    801345 <strcconcat+0x49>
		final[s] = str1[s] ;
  80132e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801331:	8b 45 10             	mov    0x10(%ebp),%eax
  801334:	01 c2                	add    %eax,%edx
  801336:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801339:	8b 45 08             	mov    0x8(%ebp),%eax
  80133c:	01 c8                	add    %ecx,%eax
  80133e:	8a 00                	mov    (%eax),%al
  801340:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801342:	ff 45 fc             	incl   -0x4(%ebp)
  801345:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801348:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80134b:	7c e1                	jl     80132e <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80134d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801354:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80135b:	eb 1f                	jmp    80137c <strcconcat+0x80>
		final[s++] = str2[i] ;
  80135d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801360:	8d 50 01             	lea    0x1(%eax),%edx
  801363:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801366:	89 c2                	mov    %eax,%edx
  801368:	8b 45 10             	mov    0x10(%ebp),%eax
  80136b:	01 c2                	add    %eax,%edx
  80136d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801370:	8b 45 0c             	mov    0xc(%ebp),%eax
  801373:	01 c8                	add    %ecx,%eax
  801375:	8a 00                	mov    (%eax),%al
  801377:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801379:	ff 45 f8             	incl   -0x8(%ebp)
  80137c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80137f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801382:	7c d9                	jl     80135d <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801384:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801387:	8b 45 10             	mov    0x10(%ebp),%eax
  80138a:	01 d0                	add    %edx,%eax
  80138c:	c6 00 00             	movb   $0x0,(%eax)
}
  80138f:	90                   	nop
  801390:	c9                   	leave  
  801391:	c3                   	ret    

00801392 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801392:	55                   	push   %ebp
  801393:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801395:	8b 45 14             	mov    0x14(%ebp),%eax
  801398:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80139e:	8b 45 14             	mov    0x14(%ebp),%eax
  8013a1:	8b 00                	mov    (%eax),%eax
  8013a3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013aa:	8b 45 10             	mov    0x10(%ebp),%eax
  8013ad:	01 d0                	add    %edx,%eax
  8013af:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013b5:	eb 0c                	jmp    8013c3 <strsplit+0x31>
			*string++ = 0;
  8013b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ba:	8d 50 01             	lea    0x1(%eax),%edx
  8013bd:	89 55 08             	mov    %edx,0x8(%ebp)
  8013c0:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c6:	8a 00                	mov    (%eax),%al
  8013c8:	84 c0                	test   %al,%al
  8013ca:	74 18                	je     8013e4 <strsplit+0x52>
  8013cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cf:	8a 00                	mov    (%eax),%al
  8013d1:	0f be c0             	movsbl %al,%eax
  8013d4:	50                   	push   %eax
  8013d5:	ff 75 0c             	pushl  0xc(%ebp)
  8013d8:	e8 83 fa ff ff       	call   800e60 <strchr>
  8013dd:	83 c4 08             	add    $0x8,%esp
  8013e0:	85 c0                	test   %eax,%eax
  8013e2:	75 d3                	jne    8013b7 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8013e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e7:	8a 00                	mov    (%eax),%al
  8013e9:	84 c0                	test   %al,%al
  8013eb:	74 5a                	je     801447 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8013ed:	8b 45 14             	mov    0x14(%ebp),%eax
  8013f0:	8b 00                	mov    (%eax),%eax
  8013f2:	83 f8 0f             	cmp    $0xf,%eax
  8013f5:	75 07                	jne    8013fe <strsplit+0x6c>
		{
			return 0;
  8013f7:	b8 00 00 00 00       	mov    $0x0,%eax
  8013fc:	eb 66                	jmp    801464 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8013fe:	8b 45 14             	mov    0x14(%ebp),%eax
  801401:	8b 00                	mov    (%eax),%eax
  801403:	8d 48 01             	lea    0x1(%eax),%ecx
  801406:	8b 55 14             	mov    0x14(%ebp),%edx
  801409:	89 0a                	mov    %ecx,(%edx)
  80140b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801412:	8b 45 10             	mov    0x10(%ebp),%eax
  801415:	01 c2                	add    %eax,%edx
  801417:	8b 45 08             	mov    0x8(%ebp),%eax
  80141a:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80141c:	eb 03                	jmp    801421 <strsplit+0x8f>
			string++;
  80141e:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801421:	8b 45 08             	mov    0x8(%ebp),%eax
  801424:	8a 00                	mov    (%eax),%al
  801426:	84 c0                	test   %al,%al
  801428:	74 8b                	je     8013b5 <strsplit+0x23>
  80142a:	8b 45 08             	mov    0x8(%ebp),%eax
  80142d:	8a 00                	mov    (%eax),%al
  80142f:	0f be c0             	movsbl %al,%eax
  801432:	50                   	push   %eax
  801433:	ff 75 0c             	pushl  0xc(%ebp)
  801436:	e8 25 fa ff ff       	call   800e60 <strchr>
  80143b:	83 c4 08             	add    $0x8,%esp
  80143e:	85 c0                	test   %eax,%eax
  801440:	74 dc                	je     80141e <strsplit+0x8c>
			string++;
	}
  801442:	e9 6e ff ff ff       	jmp    8013b5 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801447:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801448:	8b 45 14             	mov    0x14(%ebp),%eax
  80144b:	8b 00                	mov    (%eax),%eax
  80144d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801454:	8b 45 10             	mov    0x10(%ebp),%eax
  801457:	01 d0                	add    %edx,%eax
  801459:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80145f:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801464:	c9                   	leave  
  801465:	c3                   	ret    

00801466 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801466:	55                   	push   %ebp
  801467:	89 e5                	mov    %esp,%ebp
  801469:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80146c:	8b 45 08             	mov    0x8(%ebp),%eax
  80146f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801472:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801479:	eb 4a                	jmp    8014c5 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80147b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80147e:	8b 45 08             	mov    0x8(%ebp),%eax
  801481:	01 c2                	add    %eax,%edx
  801483:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801486:	8b 45 0c             	mov    0xc(%ebp),%eax
  801489:	01 c8                	add    %ecx,%eax
  80148b:	8a 00                	mov    (%eax),%al
  80148d:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80148f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801492:	8b 45 0c             	mov    0xc(%ebp),%eax
  801495:	01 d0                	add    %edx,%eax
  801497:	8a 00                	mov    (%eax),%al
  801499:	3c 40                	cmp    $0x40,%al
  80149b:	7e 25                	jle    8014c2 <str2lower+0x5c>
  80149d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a3:	01 d0                	add    %edx,%eax
  8014a5:	8a 00                	mov    (%eax),%al
  8014a7:	3c 5a                	cmp    $0x5a,%al
  8014a9:	7f 17                	jg     8014c2 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014ab:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b1:	01 d0                	add    %edx,%eax
  8014b3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014b6:	8b 55 08             	mov    0x8(%ebp),%edx
  8014b9:	01 ca                	add    %ecx,%edx
  8014bb:	8a 12                	mov    (%edx),%dl
  8014bd:	83 c2 20             	add    $0x20,%edx
  8014c0:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8014c2:	ff 45 fc             	incl   -0x4(%ebp)
  8014c5:	ff 75 0c             	pushl  0xc(%ebp)
  8014c8:	e8 01 f8 ff ff       	call   800cce <strlen>
  8014cd:	83 c4 04             	add    $0x4,%esp
  8014d0:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8014d3:	7f a6                	jg     80147b <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8014d5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014d8:	c9                   	leave  
  8014d9:	c3                   	ret    

008014da <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8014da:	55                   	push   %ebp
  8014db:	89 e5                	mov    %esp,%ebp
  8014dd:	57                   	push   %edi
  8014de:	56                   	push   %esi
  8014df:	53                   	push   %ebx
  8014e0:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8014e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014e9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8014ec:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8014ef:	8b 7d 18             	mov    0x18(%ebp),%edi
  8014f2:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8014f5:	cd 30                	int    $0x30
  8014f7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8014fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8014fd:	83 c4 10             	add    $0x10,%esp
  801500:	5b                   	pop    %ebx
  801501:	5e                   	pop    %esi
  801502:	5f                   	pop    %edi
  801503:	5d                   	pop    %ebp
  801504:	c3                   	ret    

00801505 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801505:	55                   	push   %ebp
  801506:	89 e5                	mov    %esp,%ebp
  801508:	83 ec 04             	sub    $0x4,%esp
  80150b:	8b 45 10             	mov    0x10(%ebp),%eax
  80150e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801511:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801514:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801518:	8b 45 08             	mov    0x8(%ebp),%eax
  80151b:	6a 00                	push   $0x0
  80151d:	51                   	push   %ecx
  80151e:	52                   	push   %edx
  80151f:	ff 75 0c             	pushl  0xc(%ebp)
  801522:	50                   	push   %eax
  801523:	6a 00                	push   $0x0
  801525:	e8 b0 ff ff ff       	call   8014da <syscall>
  80152a:	83 c4 18             	add    $0x18,%esp
}
  80152d:	90                   	nop
  80152e:	c9                   	leave  
  80152f:	c3                   	ret    

00801530 <sys_cgetc>:

int
sys_cgetc(void)
{
  801530:	55                   	push   %ebp
  801531:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801533:	6a 00                	push   $0x0
  801535:	6a 00                	push   $0x0
  801537:	6a 00                	push   $0x0
  801539:	6a 00                	push   $0x0
  80153b:	6a 00                	push   $0x0
  80153d:	6a 02                	push   $0x2
  80153f:	e8 96 ff ff ff       	call   8014da <syscall>
  801544:	83 c4 18             	add    $0x18,%esp
}
  801547:	c9                   	leave  
  801548:	c3                   	ret    

00801549 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801549:	55                   	push   %ebp
  80154a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80154c:	6a 00                	push   $0x0
  80154e:	6a 00                	push   $0x0
  801550:	6a 00                	push   $0x0
  801552:	6a 00                	push   $0x0
  801554:	6a 00                	push   $0x0
  801556:	6a 03                	push   $0x3
  801558:	e8 7d ff ff ff       	call   8014da <syscall>
  80155d:	83 c4 18             	add    $0x18,%esp
}
  801560:	90                   	nop
  801561:	c9                   	leave  
  801562:	c3                   	ret    

00801563 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801563:	55                   	push   %ebp
  801564:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801566:	6a 00                	push   $0x0
  801568:	6a 00                	push   $0x0
  80156a:	6a 00                	push   $0x0
  80156c:	6a 00                	push   $0x0
  80156e:	6a 00                	push   $0x0
  801570:	6a 04                	push   $0x4
  801572:	e8 63 ff ff ff       	call   8014da <syscall>
  801577:	83 c4 18             	add    $0x18,%esp
}
  80157a:	90                   	nop
  80157b:	c9                   	leave  
  80157c:	c3                   	ret    

0080157d <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80157d:	55                   	push   %ebp
  80157e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801580:	8b 55 0c             	mov    0xc(%ebp),%edx
  801583:	8b 45 08             	mov    0x8(%ebp),%eax
  801586:	6a 00                	push   $0x0
  801588:	6a 00                	push   $0x0
  80158a:	6a 00                	push   $0x0
  80158c:	52                   	push   %edx
  80158d:	50                   	push   %eax
  80158e:	6a 08                	push   $0x8
  801590:	e8 45 ff ff ff       	call   8014da <syscall>
  801595:	83 c4 18             	add    $0x18,%esp
}
  801598:	c9                   	leave  
  801599:	c3                   	ret    

0080159a <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80159a:	55                   	push   %ebp
  80159b:	89 e5                	mov    %esp,%ebp
  80159d:	56                   	push   %esi
  80159e:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80159f:	8b 75 18             	mov    0x18(%ebp),%esi
  8015a2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8015a5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8015a8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ae:	56                   	push   %esi
  8015af:	53                   	push   %ebx
  8015b0:	51                   	push   %ecx
  8015b1:	52                   	push   %edx
  8015b2:	50                   	push   %eax
  8015b3:	6a 09                	push   $0x9
  8015b5:	e8 20 ff ff ff       	call   8014da <syscall>
  8015ba:	83 c4 18             	add    $0x18,%esp
}
  8015bd:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8015c0:	5b                   	pop    %ebx
  8015c1:	5e                   	pop    %esi
  8015c2:	5d                   	pop    %ebp
  8015c3:	c3                   	ret    

008015c4 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8015c4:	55                   	push   %ebp
  8015c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8015c7:	6a 00                	push   $0x0
  8015c9:	6a 00                	push   $0x0
  8015cb:	6a 00                	push   $0x0
  8015cd:	6a 00                	push   $0x0
  8015cf:	ff 75 08             	pushl  0x8(%ebp)
  8015d2:	6a 0a                	push   $0xa
  8015d4:	e8 01 ff ff ff       	call   8014da <syscall>
  8015d9:	83 c4 18             	add    $0x18,%esp
}
  8015dc:	c9                   	leave  
  8015dd:	c3                   	ret    

008015de <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8015de:	55                   	push   %ebp
  8015df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8015e1:	6a 00                	push   $0x0
  8015e3:	6a 00                	push   $0x0
  8015e5:	6a 00                	push   $0x0
  8015e7:	ff 75 0c             	pushl  0xc(%ebp)
  8015ea:	ff 75 08             	pushl  0x8(%ebp)
  8015ed:	6a 0b                	push   $0xb
  8015ef:	e8 e6 fe ff ff       	call   8014da <syscall>
  8015f4:	83 c4 18             	add    $0x18,%esp
}
  8015f7:	c9                   	leave  
  8015f8:	c3                   	ret    

008015f9 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8015f9:	55                   	push   %ebp
  8015fa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8015fc:	6a 00                	push   $0x0
  8015fe:	6a 00                	push   $0x0
  801600:	6a 00                	push   $0x0
  801602:	6a 00                	push   $0x0
  801604:	6a 00                	push   $0x0
  801606:	6a 0c                	push   $0xc
  801608:	e8 cd fe ff ff       	call   8014da <syscall>
  80160d:	83 c4 18             	add    $0x18,%esp
}
  801610:	c9                   	leave  
  801611:	c3                   	ret    

00801612 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801612:	55                   	push   %ebp
  801613:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801615:	6a 00                	push   $0x0
  801617:	6a 00                	push   $0x0
  801619:	6a 00                	push   $0x0
  80161b:	6a 00                	push   $0x0
  80161d:	6a 00                	push   $0x0
  80161f:	6a 0d                	push   $0xd
  801621:	e8 b4 fe ff ff       	call   8014da <syscall>
  801626:	83 c4 18             	add    $0x18,%esp
}
  801629:	c9                   	leave  
  80162a:	c3                   	ret    

0080162b <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80162b:	55                   	push   %ebp
  80162c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80162e:	6a 00                	push   $0x0
  801630:	6a 00                	push   $0x0
  801632:	6a 00                	push   $0x0
  801634:	6a 00                	push   $0x0
  801636:	6a 00                	push   $0x0
  801638:	6a 0e                	push   $0xe
  80163a:	e8 9b fe ff ff       	call   8014da <syscall>
  80163f:	83 c4 18             	add    $0x18,%esp
}
  801642:	c9                   	leave  
  801643:	c3                   	ret    

00801644 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801644:	55                   	push   %ebp
  801645:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801647:	6a 00                	push   $0x0
  801649:	6a 00                	push   $0x0
  80164b:	6a 00                	push   $0x0
  80164d:	6a 00                	push   $0x0
  80164f:	6a 00                	push   $0x0
  801651:	6a 0f                	push   $0xf
  801653:	e8 82 fe ff ff       	call   8014da <syscall>
  801658:	83 c4 18             	add    $0x18,%esp
}
  80165b:	c9                   	leave  
  80165c:	c3                   	ret    

0080165d <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80165d:	55                   	push   %ebp
  80165e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801660:	6a 00                	push   $0x0
  801662:	6a 00                	push   $0x0
  801664:	6a 00                	push   $0x0
  801666:	6a 00                	push   $0x0
  801668:	ff 75 08             	pushl  0x8(%ebp)
  80166b:	6a 10                	push   $0x10
  80166d:	e8 68 fe ff ff       	call   8014da <syscall>
  801672:	83 c4 18             	add    $0x18,%esp
}
  801675:	c9                   	leave  
  801676:	c3                   	ret    

00801677 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801677:	55                   	push   %ebp
  801678:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80167a:	6a 00                	push   $0x0
  80167c:	6a 00                	push   $0x0
  80167e:	6a 00                	push   $0x0
  801680:	6a 00                	push   $0x0
  801682:	6a 00                	push   $0x0
  801684:	6a 11                	push   $0x11
  801686:	e8 4f fe ff ff       	call   8014da <syscall>
  80168b:	83 c4 18             	add    $0x18,%esp
}
  80168e:	90                   	nop
  80168f:	c9                   	leave  
  801690:	c3                   	ret    

00801691 <sys_cputc>:

void
sys_cputc(const char c)
{
  801691:	55                   	push   %ebp
  801692:	89 e5                	mov    %esp,%ebp
  801694:	83 ec 04             	sub    $0x4,%esp
  801697:	8b 45 08             	mov    0x8(%ebp),%eax
  80169a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80169d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016a1:	6a 00                	push   $0x0
  8016a3:	6a 00                	push   $0x0
  8016a5:	6a 00                	push   $0x0
  8016a7:	6a 00                	push   $0x0
  8016a9:	50                   	push   %eax
  8016aa:	6a 01                	push   $0x1
  8016ac:	e8 29 fe ff ff       	call   8014da <syscall>
  8016b1:	83 c4 18             	add    $0x18,%esp
}
  8016b4:	90                   	nop
  8016b5:	c9                   	leave  
  8016b6:	c3                   	ret    

008016b7 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8016b7:	55                   	push   %ebp
  8016b8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8016ba:	6a 00                	push   $0x0
  8016bc:	6a 00                	push   $0x0
  8016be:	6a 00                	push   $0x0
  8016c0:	6a 00                	push   $0x0
  8016c2:	6a 00                	push   $0x0
  8016c4:	6a 14                	push   $0x14
  8016c6:	e8 0f fe ff ff       	call   8014da <syscall>
  8016cb:	83 c4 18             	add    $0x18,%esp
}
  8016ce:	90                   	nop
  8016cf:	c9                   	leave  
  8016d0:	c3                   	ret    

008016d1 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8016d1:	55                   	push   %ebp
  8016d2:	89 e5                	mov    %esp,%ebp
  8016d4:	83 ec 04             	sub    $0x4,%esp
  8016d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8016da:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8016dd:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016e0:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e7:	6a 00                	push   $0x0
  8016e9:	51                   	push   %ecx
  8016ea:	52                   	push   %edx
  8016eb:	ff 75 0c             	pushl  0xc(%ebp)
  8016ee:	50                   	push   %eax
  8016ef:	6a 15                	push   $0x15
  8016f1:	e8 e4 fd ff ff       	call   8014da <syscall>
  8016f6:	83 c4 18             	add    $0x18,%esp
}
  8016f9:	c9                   	leave  
  8016fa:	c3                   	ret    

008016fb <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8016fb:	55                   	push   %ebp
  8016fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8016fe:	8b 55 10             	mov    0x10(%ebp),%edx
  801701:	8b 45 0c             	mov    0xc(%ebp),%eax
  801704:	6a 00                	push   $0x0
  801706:	6a 00                	push   $0x0
  801708:	52                   	push   %edx
  801709:	50                   	push   %eax
  80170a:	ff 75 08             	pushl  0x8(%ebp)
  80170d:	6a 16                	push   $0x16
  80170f:	e8 c6 fd ff ff       	call   8014da <syscall>
  801714:	83 c4 18             	add    $0x18,%esp
}
  801717:	c9                   	leave  
  801718:	c3                   	ret    

00801719 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801719:	55                   	push   %ebp
  80171a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80171c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80171f:	8b 45 08             	mov    0x8(%ebp),%eax
  801722:	6a 00                	push   $0x0
  801724:	6a 00                	push   $0x0
  801726:	6a 00                	push   $0x0
  801728:	52                   	push   %edx
  801729:	50                   	push   %eax
  80172a:	6a 17                	push   $0x17
  80172c:	e8 a9 fd ff ff       	call   8014da <syscall>
  801731:	83 c4 18             	add    $0x18,%esp
}
  801734:	c9                   	leave  
  801735:	c3                   	ret    

00801736 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801736:	55                   	push   %ebp
  801737:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801739:	8b 55 0c             	mov    0xc(%ebp),%edx
  80173c:	8b 45 08             	mov    0x8(%ebp),%eax
  80173f:	6a 00                	push   $0x0
  801741:	6a 00                	push   $0x0
  801743:	6a 00                	push   $0x0
  801745:	52                   	push   %edx
  801746:	50                   	push   %eax
  801747:	6a 18                	push   $0x18
  801749:	e8 8c fd ff ff       	call   8014da <syscall>
  80174e:	83 c4 18             	add    $0x18,%esp
}
  801751:	c9                   	leave  
  801752:	c3                   	ret    

00801753 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801753:	55                   	push   %ebp
  801754:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801756:	8b 45 08             	mov    0x8(%ebp),%eax
  801759:	6a 00                	push   $0x0
  80175b:	ff 75 14             	pushl  0x14(%ebp)
  80175e:	ff 75 10             	pushl  0x10(%ebp)
  801761:	ff 75 0c             	pushl  0xc(%ebp)
  801764:	50                   	push   %eax
  801765:	6a 19                	push   $0x19
  801767:	e8 6e fd ff ff       	call   8014da <syscall>
  80176c:	83 c4 18             	add    $0x18,%esp
}
  80176f:	c9                   	leave  
  801770:	c3                   	ret    

00801771 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801771:	55                   	push   %ebp
  801772:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801774:	8b 45 08             	mov    0x8(%ebp),%eax
  801777:	6a 00                	push   $0x0
  801779:	6a 00                	push   $0x0
  80177b:	6a 00                	push   $0x0
  80177d:	6a 00                	push   $0x0
  80177f:	50                   	push   %eax
  801780:	6a 1a                	push   $0x1a
  801782:	e8 53 fd ff ff       	call   8014da <syscall>
  801787:	83 c4 18             	add    $0x18,%esp
}
  80178a:	90                   	nop
  80178b:	c9                   	leave  
  80178c:	c3                   	ret    

0080178d <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80178d:	55                   	push   %ebp
  80178e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801790:	8b 45 08             	mov    0x8(%ebp),%eax
  801793:	6a 00                	push   $0x0
  801795:	6a 00                	push   $0x0
  801797:	6a 00                	push   $0x0
  801799:	6a 00                	push   $0x0
  80179b:	50                   	push   %eax
  80179c:	6a 1b                	push   $0x1b
  80179e:	e8 37 fd ff ff       	call   8014da <syscall>
  8017a3:	83 c4 18             	add    $0x18,%esp
}
  8017a6:	c9                   	leave  
  8017a7:	c3                   	ret    

008017a8 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8017a8:	55                   	push   %ebp
  8017a9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8017ab:	6a 00                	push   $0x0
  8017ad:	6a 00                	push   $0x0
  8017af:	6a 00                	push   $0x0
  8017b1:	6a 00                	push   $0x0
  8017b3:	6a 00                	push   $0x0
  8017b5:	6a 05                	push   $0x5
  8017b7:	e8 1e fd ff ff       	call   8014da <syscall>
  8017bc:	83 c4 18             	add    $0x18,%esp
}
  8017bf:	c9                   	leave  
  8017c0:	c3                   	ret    

008017c1 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8017c1:	55                   	push   %ebp
  8017c2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8017c4:	6a 00                	push   $0x0
  8017c6:	6a 00                	push   $0x0
  8017c8:	6a 00                	push   $0x0
  8017ca:	6a 00                	push   $0x0
  8017cc:	6a 00                	push   $0x0
  8017ce:	6a 06                	push   $0x6
  8017d0:	e8 05 fd ff ff       	call   8014da <syscall>
  8017d5:	83 c4 18             	add    $0x18,%esp
}
  8017d8:	c9                   	leave  
  8017d9:	c3                   	ret    

008017da <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8017da:	55                   	push   %ebp
  8017db:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8017dd:	6a 00                	push   $0x0
  8017df:	6a 00                	push   $0x0
  8017e1:	6a 00                	push   $0x0
  8017e3:	6a 00                	push   $0x0
  8017e5:	6a 00                	push   $0x0
  8017e7:	6a 07                	push   $0x7
  8017e9:	e8 ec fc ff ff       	call   8014da <syscall>
  8017ee:	83 c4 18             	add    $0x18,%esp
}
  8017f1:	c9                   	leave  
  8017f2:	c3                   	ret    

008017f3 <sys_exit_env>:


void sys_exit_env(void)
{
  8017f3:	55                   	push   %ebp
  8017f4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8017f6:	6a 00                	push   $0x0
  8017f8:	6a 00                	push   $0x0
  8017fa:	6a 00                	push   $0x0
  8017fc:	6a 00                	push   $0x0
  8017fe:	6a 00                	push   $0x0
  801800:	6a 1c                	push   $0x1c
  801802:	e8 d3 fc ff ff       	call   8014da <syscall>
  801807:	83 c4 18             	add    $0x18,%esp
}
  80180a:	90                   	nop
  80180b:	c9                   	leave  
  80180c:	c3                   	ret    

0080180d <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80180d:	55                   	push   %ebp
  80180e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801810:	6a 00                	push   $0x0
  801812:	6a 00                	push   $0x0
  801814:	ff 75 10             	pushl  0x10(%ebp)
  801817:	ff 75 0c             	pushl  0xc(%ebp)
  80181a:	ff 75 08             	pushl  0x8(%ebp)
  80181d:	6a 13                	push   $0x13
  80181f:	e8 b6 fc ff ff       	call   8014da <syscall>
  801824:	83 c4 18             	add    $0x18,%esp
	return ;
  801827:	90                   	nop
}
  801828:	c9                   	leave  
  801829:	c3                   	ret    

0080182a <sys_rcr2>:
uint32 sys_rcr2()
{
  80182a:	55                   	push   %ebp
  80182b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80182d:	6a 00                	push   $0x0
  80182f:	6a 00                	push   $0x0
  801831:	6a 00                	push   $0x0
  801833:	6a 00                	push   $0x0
  801835:	6a 00                	push   $0x0
  801837:	6a 1e                	push   $0x1e
  801839:	e8 9c fc ff ff       	call   8014da <syscall>
  80183e:	83 c4 18             	add    $0x18,%esp
}
  801841:	c9                   	leave  
  801842:	c3                   	ret    

00801843 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801843:	55                   	push   %ebp
  801844:	89 e5                	mov    %esp,%ebp
  801846:	83 ec 04             	sub    $0x4,%esp
  801849:	8b 45 08             	mov    0x8(%ebp),%eax
  80184c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80184f:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801853:	6a 00                	push   $0x0
  801855:	6a 00                	push   $0x0
  801857:	6a 00                	push   $0x0
  801859:	6a 00                	push   $0x0
  80185b:	50                   	push   %eax
  80185c:	6a 1f                	push   $0x1f
  80185e:	e8 77 fc ff ff       	call   8014da <syscall>
  801863:	83 c4 18             	add    $0x18,%esp
	return ;
  801866:	90                   	nop
}
  801867:	c9                   	leave  
  801868:	c3                   	ret    

00801869 <rsttst>:
void rsttst()
{
  801869:	55                   	push   %ebp
  80186a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80186c:	6a 00                	push   $0x0
  80186e:	6a 00                	push   $0x0
  801870:	6a 00                	push   $0x0
  801872:	6a 00                	push   $0x0
  801874:	6a 00                	push   $0x0
  801876:	6a 21                	push   $0x21
  801878:	e8 5d fc ff ff       	call   8014da <syscall>
  80187d:	83 c4 18             	add    $0x18,%esp
	return ;
  801880:	90                   	nop
}
  801881:	c9                   	leave  
  801882:	c3                   	ret    

00801883 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801883:	55                   	push   %ebp
  801884:	89 e5                	mov    %esp,%ebp
  801886:	83 ec 04             	sub    $0x4,%esp
  801889:	8b 45 14             	mov    0x14(%ebp),%eax
  80188c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80188f:	8b 55 18             	mov    0x18(%ebp),%edx
  801892:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801896:	52                   	push   %edx
  801897:	50                   	push   %eax
  801898:	ff 75 10             	pushl  0x10(%ebp)
  80189b:	ff 75 0c             	pushl  0xc(%ebp)
  80189e:	ff 75 08             	pushl  0x8(%ebp)
  8018a1:	6a 20                	push   $0x20
  8018a3:	e8 32 fc ff ff       	call   8014da <syscall>
  8018a8:	83 c4 18             	add    $0x18,%esp
	return ;
  8018ab:	90                   	nop
}
  8018ac:	c9                   	leave  
  8018ad:	c3                   	ret    

008018ae <chktst>:
void chktst(uint32 n)
{
  8018ae:	55                   	push   %ebp
  8018af:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8018b1:	6a 00                	push   $0x0
  8018b3:	6a 00                	push   $0x0
  8018b5:	6a 00                	push   $0x0
  8018b7:	6a 00                	push   $0x0
  8018b9:	ff 75 08             	pushl  0x8(%ebp)
  8018bc:	6a 22                	push   $0x22
  8018be:	e8 17 fc ff ff       	call   8014da <syscall>
  8018c3:	83 c4 18             	add    $0x18,%esp
	return ;
  8018c6:	90                   	nop
}
  8018c7:	c9                   	leave  
  8018c8:	c3                   	ret    

008018c9 <inctst>:

void inctst()
{
  8018c9:	55                   	push   %ebp
  8018ca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8018cc:	6a 00                	push   $0x0
  8018ce:	6a 00                	push   $0x0
  8018d0:	6a 00                	push   $0x0
  8018d2:	6a 00                	push   $0x0
  8018d4:	6a 00                	push   $0x0
  8018d6:	6a 23                	push   $0x23
  8018d8:	e8 fd fb ff ff       	call   8014da <syscall>
  8018dd:	83 c4 18             	add    $0x18,%esp
	return ;
  8018e0:	90                   	nop
}
  8018e1:	c9                   	leave  
  8018e2:	c3                   	ret    

008018e3 <gettst>:
uint32 gettst()
{
  8018e3:	55                   	push   %ebp
  8018e4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8018e6:	6a 00                	push   $0x0
  8018e8:	6a 00                	push   $0x0
  8018ea:	6a 00                	push   $0x0
  8018ec:	6a 00                	push   $0x0
  8018ee:	6a 00                	push   $0x0
  8018f0:	6a 24                	push   $0x24
  8018f2:	e8 e3 fb ff ff       	call   8014da <syscall>
  8018f7:	83 c4 18             	add    $0x18,%esp
}
  8018fa:	c9                   	leave  
  8018fb:	c3                   	ret    

008018fc <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8018fc:	55                   	push   %ebp
  8018fd:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8018ff:	6a 00                	push   $0x0
  801901:	6a 00                	push   $0x0
  801903:	6a 00                	push   $0x0
  801905:	6a 00                	push   $0x0
  801907:	6a 00                	push   $0x0
  801909:	6a 25                	push   $0x25
  80190b:	e8 ca fb ff ff       	call   8014da <syscall>
  801910:	83 c4 18             	add    $0x18,%esp
  801913:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801918:	a1 48 30 80 00       	mov    0x803048,%eax
}
  80191d:	c9                   	leave  
  80191e:	c3                   	ret    

0080191f <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80191f:	55                   	push   %ebp
  801920:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801922:	8b 45 08             	mov    0x8(%ebp),%eax
  801925:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80192a:	6a 00                	push   $0x0
  80192c:	6a 00                	push   $0x0
  80192e:	6a 00                	push   $0x0
  801930:	6a 00                	push   $0x0
  801932:	ff 75 08             	pushl  0x8(%ebp)
  801935:	6a 26                	push   $0x26
  801937:	e8 9e fb ff ff       	call   8014da <syscall>
  80193c:	83 c4 18             	add    $0x18,%esp
	return ;
  80193f:	90                   	nop
}
  801940:	c9                   	leave  
  801941:	c3                   	ret    

00801942 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801942:	55                   	push   %ebp
  801943:	89 e5                	mov    %esp,%ebp
  801945:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801946:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801949:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80194c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80194f:	8b 45 08             	mov    0x8(%ebp),%eax
  801952:	6a 00                	push   $0x0
  801954:	53                   	push   %ebx
  801955:	51                   	push   %ecx
  801956:	52                   	push   %edx
  801957:	50                   	push   %eax
  801958:	6a 27                	push   $0x27
  80195a:	e8 7b fb ff ff       	call   8014da <syscall>
  80195f:	83 c4 18             	add    $0x18,%esp
}
  801962:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801965:	c9                   	leave  
  801966:	c3                   	ret    

00801967 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801967:	55                   	push   %ebp
  801968:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80196a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80196d:	8b 45 08             	mov    0x8(%ebp),%eax
  801970:	6a 00                	push   $0x0
  801972:	6a 00                	push   $0x0
  801974:	6a 00                	push   $0x0
  801976:	52                   	push   %edx
  801977:	50                   	push   %eax
  801978:	6a 28                	push   $0x28
  80197a:	e8 5b fb ff ff       	call   8014da <syscall>
  80197f:	83 c4 18             	add    $0x18,%esp
}
  801982:	c9                   	leave  
  801983:	c3                   	ret    

00801984 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801984:	55                   	push   %ebp
  801985:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801987:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80198a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80198d:	8b 45 08             	mov    0x8(%ebp),%eax
  801990:	6a 00                	push   $0x0
  801992:	51                   	push   %ecx
  801993:	ff 75 10             	pushl  0x10(%ebp)
  801996:	52                   	push   %edx
  801997:	50                   	push   %eax
  801998:	6a 29                	push   $0x29
  80199a:	e8 3b fb ff ff       	call   8014da <syscall>
  80199f:	83 c4 18             	add    $0x18,%esp
}
  8019a2:	c9                   	leave  
  8019a3:	c3                   	ret    

008019a4 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8019a4:	55                   	push   %ebp
  8019a5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8019a7:	6a 00                	push   $0x0
  8019a9:	6a 00                	push   $0x0
  8019ab:	ff 75 10             	pushl  0x10(%ebp)
  8019ae:	ff 75 0c             	pushl  0xc(%ebp)
  8019b1:	ff 75 08             	pushl  0x8(%ebp)
  8019b4:	6a 12                	push   $0x12
  8019b6:	e8 1f fb ff ff       	call   8014da <syscall>
  8019bb:	83 c4 18             	add    $0x18,%esp
	return ;
  8019be:	90                   	nop
}
  8019bf:	c9                   	leave  
  8019c0:	c3                   	ret    

008019c1 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8019c1:	55                   	push   %ebp
  8019c2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8019c4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ca:	6a 00                	push   $0x0
  8019cc:	6a 00                	push   $0x0
  8019ce:	6a 00                	push   $0x0
  8019d0:	52                   	push   %edx
  8019d1:	50                   	push   %eax
  8019d2:	6a 2a                	push   $0x2a
  8019d4:	e8 01 fb ff ff       	call   8014da <syscall>
  8019d9:	83 c4 18             	add    $0x18,%esp
	return;
  8019dc:	90                   	nop
}
  8019dd:	c9                   	leave  
  8019de:	c3                   	ret    

008019df <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8019df:	55                   	push   %ebp
  8019e0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8019e2:	6a 00                	push   $0x0
  8019e4:	6a 00                	push   $0x0
  8019e6:	6a 00                	push   $0x0
  8019e8:	6a 00                	push   $0x0
  8019ea:	6a 00                	push   $0x0
  8019ec:	6a 2b                	push   $0x2b
  8019ee:	e8 e7 fa ff ff       	call   8014da <syscall>
  8019f3:	83 c4 18             	add    $0x18,%esp
}
  8019f6:	c9                   	leave  
  8019f7:	c3                   	ret    

008019f8 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8019f8:	55                   	push   %ebp
  8019f9:	89 e5                	mov    %esp,%ebp
  8019fb:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8019fe:	83 ec 04             	sub    $0x4,%esp
  801a01:	68 a8 24 80 00       	push   $0x8024a8
  801a06:	68 0a 01 00 00       	push   $0x10a
  801a0b:	68 b8 24 80 00       	push   $0x8024b8
  801a10:	e8 12 e9 ff ff       	call   800327 <_panic>

00801a15 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a15:	55                   	push   %ebp
  801a16:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a18:	6a 00                	push   $0x0
  801a1a:	6a 00                	push   $0x0
  801a1c:	6a 00                	push   $0x0
  801a1e:	ff 75 0c             	pushl  0xc(%ebp)
  801a21:	ff 75 08             	pushl  0x8(%ebp)
  801a24:	6a 33                	push   $0x33
  801a26:	e8 af fa ff ff       	call   8014da <syscall>
  801a2b:	83 c4 18             	add    $0x18,%esp
	return;
  801a2e:	90                   	nop
}
  801a2f:	c9                   	leave  
  801a30:	c3                   	ret    

00801a31 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a31:	55                   	push   %ebp
  801a32:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801a34:	6a 00                	push   $0x0
  801a36:	6a 00                	push   $0x0
  801a38:	6a 00                	push   $0x0
  801a3a:	ff 75 0c             	pushl  0xc(%ebp)
  801a3d:	ff 75 08             	pushl  0x8(%ebp)
  801a40:	6a 34                	push   $0x34
  801a42:	e8 93 fa ff ff       	call   8014da <syscall>
  801a47:	83 c4 18             	add    $0x18,%esp
	return ;
  801a4a:	90                   	nop
}
  801a4b:	c9                   	leave  
  801a4c:	c3                   	ret    
  801a4d:	66 90                	xchg   %ax,%ax
  801a4f:	90                   	nop

00801a50 <__udivdi3>:
  801a50:	55                   	push   %ebp
  801a51:	57                   	push   %edi
  801a52:	56                   	push   %esi
  801a53:	53                   	push   %ebx
  801a54:	83 ec 1c             	sub    $0x1c,%esp
  801a57:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a5b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a5f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a63:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a67:	89 ca                	mov    %ecx,%edx
  801a69:	89 f8                	mov    %edi,%eax
  801a6b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a6f:	85 f6                	test   %esi,%esi
  801a71:	75 2d                	jne    801aa0 <__udivdi3+0x50>
  801a73:	39 cf                	cmp    %ecx,%edi
  801a75:	77 65                	ja     801adc <__udivdi3+0x8c>
  801a77:	89 fd                	mov    %edi,%ebp
  801a79:	85 ff                	test   %edi,%edi
  801a7b:	75 0b                	jne    801a88 <__udivdi3+0x38>
  801a7d:	b8 01 00 00 00       	mov    $0x1,%eax
  801a82:	31 d2                	xor    %edx,%edx
  801a84:	f7 f7                	div    %edi
  801a86:	89 c5                	mov    %eax,%ebp
  801a88:	31 d2                	xor    %edx,%edx
  801a8a:	89 c8                	mov    %ecx,%eax
  801a8c:	f7 f5                	div    %ebp
  801a8e:	89 c1                	mov    %eax,%ecx
  801a90:	89 d8                	mov    %ebx,%eax
  801a92:	f7 f5                	div    %ebp
  801a94:	89 cf                	mov    %ecx,%edi
  801a96:	89 fa                	mov    %edi,%edx
  801a98:	83 c4 1c             	add    $0x1c,%esp
  801a9b:	5b                   	pop    %ebx
  801a9c:	5e                   	pop    %esi
  801a9d:	5f                   	pop    %edi
  801a9e:	5d                   	pop    %ebp
  801a9f:	c3                   	ret    
  801aa0:	39 ce                	cmp    %ecx,%esi
  801aa2:	77 28                	ja     801acc <__udivdi3+0x7c>
  801aa4:	0f bd fe             	bsr    %esi,%edi
  801aa7:	83 f7 1f             	xor    $0x1f,%edi
  801aaa:	75 40                	jne    801aec <__udivdi3+0x9c>
  801aac:	39 ce                	cmp    %ecx,%esi
  801aae:	72 0a                	jb     801aba <__udivdi3+0x6a>
  801ab0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801ab4:	0f 87 9e 00 00 00    	ja     801b58 <__udivdi3+0x108>
  801aba:	b8 01 00 00 00       	mov    $0x1,%eax
  801abf:	89 fa                	mov    %edi,%edx
  801ac1:	83 c4 1c             	add    $0x1c,%esp
  801ac4:	5b                   	pop    %ebx
  801ac5:	5e                   	pop    %esi
  801ac6:	5f                   	pop    %edi
  801ac7:	5d                   	pop    %ebp
  801ac8:	c3                   	ret    
  801ac9:	8d 76 00             	lea    0x0(%esi),%esi
  801acc:	31 ff                	xor    %edi,%edi
  801ace:	31 c0                	xor    %eax,%eax
  801ad0:	89 fa                	mov    %edi,%edx
  801ad2:	83 c4 1c             	add    $0x1c,%esp
  801ad5:	5b                   	pop    %ebx
  801ad6:	5e                   	pop    %esi
  801ad7:	5f                   	pop    %edi
  801ad8:	5d                   	pop    %ebp
  801ad9:	c3                   	ret    
  801ada:	66 90                	xchg   %ax,%ax
  801adc:	89 d8                	mov    %ebx,%eax
  801ade:	f7 f7                	div    %edi
  801ae0:	31 ff                	xor    %edi,%edi
  801ae2:	89 fa                	mov    %edi,%edx
  801ae4:	83 c4 1c             	add    $0x1c,%esp
  801ae7:	5b                   	pop    %ebx
  801ae8:	5e                   	pop    %esi
  801ae9:	5f                   	pop    %edi
  801aea:	5d                   	pop    %ebp
  801aeb:	c3                   	ret    
  801aec:	bd 20 00 00 00       	mov    $0x20,%ebp
  801af1:	89 eb                	mov    %ebp,%ebx
  801af3:	29 fb                	sub    %edi,%ebx
  801af5:	89 f9                	mov    %edi,%ecx
  801af7:	d3 e6                	shl    %cl,%esi
  801af9:	89 c5                	mov    %eax,%ebp
  801afb:	88 d9                	mov    %bl,%cl
  801afd:	d3 ed                	shr    %cl,%ebp
  801aff:	89 e9                	mov    %ebp,%ecx
  801b01:	09 f1                	or     %esi,%ecx
  801b03:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b07:	89 f9                	mov    %edi,%ecx
  801b09:	d3 e0                	shl    %cl,%eax
  801b0b:	89 c5                	mov    %eax,%ebp
  801b0d:	89 d6                	mov    %edx,%esi
  801b0f:	88 d9                	mov    %bl,%cl
  801b11:	d3 ee                	shr    %cl,%esi
  801b13:	89 f9                	mov    %edi,%ecx
  801b15:	d3 e2                	shl    %cl,%edx
  801b17:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b1b:	88 d9                	mov    %bl,%cl
  801b1d:	d3 e8                	shr    %cl,%eax
  801b1f:	09 c2                	or     %eax,%edx
  801b21:	89 d0                	mov    %edx,%eax
  801b23:	89 f2                	mov    %esi,%edx
  801b25:	f7 74 24 0c          	divl   0xc(%esp)
  801b29:	89 d6                	mov    %edx,%esi
  801b2b:	89 c3                	mov    %eax,%ebx
  801b2d:	f7 e5                	mul    %ebp
  801b2f:	39 d6                	cmp    %edx,%esi
  801b31:	72 19                	jb     801b4c <__udivdi3+0xfc>
  801b33:	74 0b                	je     801b40 <__udivdi3+0xf0>
  801b35:	89 d8                	mov    %ebx,%eax
  801b37:	31 ff                	xor    %edi,%edi
  801b39:	e9 58 ff ff ff       	jmp    801a96 <__udivdi3+0x46>
  801b3e:	66 90                	xchg   %ax,%ax
  801b40:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b44:	89 f9                	mov    %edi,%ecx
  801b46:	d3 e2                	shl    %cl,%edx
  801b48:	39 c2                	cmp    %eax,%edx
  801b4a:	73 e9                	jae    801b35 <__udivdi3+0xe5>
  801b4c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b4f:	31 ff                	xor    %edi,%edi
  801b51:	e9 40 ff ff ff       	jmp    801a96 <__udivdi3+0x46>
  801b56:	66 90                	xchg   %ax,%ax
  801b58:	31 c0                	xor    %eax,%eax
  801b5a:	e9 37 ff ff ff       	jmp    801a96 <__udivdi3+0x46>
  801b5f:	90                   	nop

00801b60 <__umoddi3>:
  801b60:	55                   	push   %ebp
  801b61:	57                   	push   %edi
  801b62:	56                   	push   %esi
  801b63:	53                   	push   %ebx
  801b64:	83 ec 1c             	sub    $0x1c,%esp
  801b67:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b6b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b6f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b73:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b77:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b7b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b7f:	89 f3                	mov    %esi,%ebx
  801b81:	89 fa                	mov    %edi,%edx
  801b83:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b87:	89 34 24             	mov    %esi,(%esp)
  801b8a:	85 c0                	test   %eax,%eax
  801b8c:	75 1a                	jne    801ba8 <__umoddi3+0x48>
  801b8e:	39 f7                	cmp    %esi,%edi
  801b90:	0f 86 a2 00 00 00    	jbe    801c38 <__umoddi3+0xd8>
  801b96:	89 c8                	mov    %ecx,%eax
  801b98:	89 f2                	mov    %esi,%edx
  801b9a:	f7 f7                	div    %edi
  801b9c:	89 d0                	mov    %edx,%eax
  801b9e:	31 d2                	xor    %edx,%edx
  801ba0:	83 c4 1c             	add    $0x1c,%esp
  801ba3:	5b                   	pop    %ebx
  801ba4:	5e                   	pop    %esi
  801ba5:	5f                   	pop    %edi
  801ba6:	5d                   	pop    %ebp
  801ba7:	c3                   	ret    
  801ba8:	39 f0                	cmp    %esi,%eax
  801baa:	0f 87 ac 00 00 00    	ja     801c5c <__umoddi3+0xfc>
  801bb0:	0f bd e8             	bsr    %eax,%ebp
  801bb3:	83 f5 1f             	xor    $0x1f,%ebp
  801bb6:	0f 84 ac 00 00 00    	je     801c68 <__umoddi3+0x108>
  801bbc:	bf 20 00 00 00       	mov    $0x20,%edi
  801bc1:	29 ef                	sub    %ebp,%edi
  801bc3:	89 fe                	mov    %edi,%esi
  801bc5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801bc9:	89 e9                	mov    %ebp,%ecx
  801bcb:	d3 e0                	shl    %cl,%eax
  801bcd:	89 d7                	mov    %edx,%edi
  801bcf:	89 f1                	mov    %esi,%ecx
  801bd1:	d3 ef                	shr    %cl,%edi
  801bd3:	09 c7                	or     %eax,%edi
  801bd5:	89 e9                	mov    %ebp,%ecx
  801bd7:	d3 e2                	shl    %cl,%edx
  801bd9:	89 14 24             	mov    %edx,(%esp)
  801bdc:	89 d8                	mov    %ebx,%eax
  801bde:	d3 e0                	shl    %cl,%eax
  801be0:	89 c2                	mov    %eax,%edx
  801be2:	8b 44 24 08          	mov    0x8(%esp),%eax
  801be6:	d3 e0                	shl    %cl,%eax
  801be8:	89 44 24 04          	mov    %eax,0x4(%esp)
  801bec:	8b 44 24 08          	mov    0x8(%esp),%eax
  801bf0:	89 f1                	mov    %esi,%ecx
  801bf2:	d3 e8                	shr    %cl,%eax
  801bf4:	09 d0                	or     %edx,%eax
  801bf6:	d3 eb                	shr    %cl,%ebx
  801bf8:	89 da                	mov    %ebx,%edx
  801bfa:	f7 f7                	div    %edi
  801bfc:	89 d3                	mov    %edx,%ebx
  801bfe:	f7 24 24             	mull   (%esp)
  801c01:	89 c6                	mov    %eax,%esi
  801c03:	89 d1                	mov    %edx,%ecx
  801c05:	39 d3                	cmp    %edx,%ebx
  801c07:	0f 82 87 00 00 00    	jb     801c94 <__umoddi3+0x134>
  801c0d:	0f 84 91 00 00 00    	je     801ca4 <__umoddi3+0x144>
  801c13:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c17:	29 f2                	sub    %esi,%edx
  801c19:	19 cb                	sbb    %ecx,%ebx
  801c1b:	89 d8                	mov    %ebx,%eax
  801c1d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c21:	d3 e0                	shl    %cl,%eax
  801c23:	89 e9                	mov    %ebp,%ecx
  801c25:	d3 ea                	shr    %cl,%edx
  801c27:	09 d0                	or     %edx,%eax
  801c29:	89 e9                	mov    %ebp,%ecx
  801c2b:	d3 eb                	shr    %cl,%ebx
  801c2d:	89 da                	mov    %ebx,%edx
  801c2f:	83 c4 1c             	add    $0x1c,%esp
  801c32:	5b                   	pop    %ebx
  801c33:	5e                   	pop    %esi
  801c34:	5f                   	pop    %edi
  801c35:	5d                   	pop    %ebp
  801c36:	c3                   	ret    
  801c37:	90                   	nop
  801c38:	89 fd                	mov    %edi,%ebp
  801c3a:	85 ff                	test   %edi,%edi
  801c3c:	75 0b                	jne    801c49 <__umoddi3+0xe9>
  801c3e:	b8 01 00 00 00       	mov    $0x1,%eax
  801c43:	31 d2                	xor    %edx,%edx
  801c45:	f7 f7                	div    %edi
  801c47:	89 c5                	mov    %eax,%ebp
  801c49:	89 f0                	mov    %esi,%eax
  801c4b:	31 d2                	xor    %edx,%edx
  801c4d:	f7 f5                	div    %ebp
  801c4f:	89 c8                	mov    %ecx,%eax
  801c51:	f7 f5                	div    %ebp
  801c53:	89 d0                	mov    %edx,%eax
  801c55:	e9 44 ff ff ff       	jmp    801b9e <__umoddi3+0x3e>
  801c5a:	66 90                	xchg   %ax,%ax
  801c5c:	89 c8                	mov    %ecx,%eax
  801c5e:	89 f2                	mov    %esi,%edx
  801c60:	83 c4 1c             	add    $0x1c,%esp
  801c63:	5b                   	pop    %ebx
  801c64:	5e                   	pop    %esi
  801c65:	5f                   	pop    %edi
  801c66:	5d                   	pop    %ebp
  801c67:	c3                   	ret    
  801c68:	3b 04 24             	cmp    (%esp),%eax
  801c6b:	72 06                	jb     801c73 <__umoddi3+0x113>
  801c6d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c71:	77 0f                	ja     801c82 <__umoddi3+0x122>
  801c73:	89 f2                	mov    %esi,%edx
  801c75:	29 f9                	sub    %edi,%ecx
  801c77:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c7b:	89 14 24             	mov    %edx,(%esp)
  801c7e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c82:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c86:	8b 14 24             	mov    (%esp),%edx
  801c89:	83 c4 1c             	add    $0x1c,%esp
  801c8c:	5b                   	pop    %ebx
  801c8d:	5e                   	pop    %esi
  801c8e:	5f                   	pop    %edi
  801c8f:	5d                   	pop    %ebp
  801c90:	c3                   	ret    
  801c91:	8d 76 00             	lea    0x0(%esi),%esi
  801c94:	2b 04 24             	sub    (%esp),%eax
  801c97:	19 fa                	sbb    %edi,%edx
  801c99:	89 d1                	mov    %edx,%ecx
  801c9b:	89 c6                	mov    %eax,%esi
  801c9d:	e9 71 ff ff ff       	jmp    801c13 <__umoddi3+0xb3>
  801ca2:	66 90                	xchg   %ax,%ax
  801ca4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801ca8:	72 ea                	jb     801c94 <__umoddi3+0x134>
  801caa:	89 d9                	mov    %ebx,%ecx
  801cac:	e9 62 ff ff ff       	jmp    801c13 <__umoddi3+0xb3>
