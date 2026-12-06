
obj/user/arrayOperations_mergesort_static:     file format elf32-i386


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
  800031:	e8 1c 00 00 00       	call   800052 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 08             	sub    $0x8,%esp
	panic("Not Implemented");
  80003e:	83 ec 04             	sub    $0x4,%esp
  800041:	68 60 1c 80 00       	push   $0x801c60
  800046:	6a 05                	push   $0x5
  800048:	68 70 1c 80 00       	push   $0x801c70
  80004d:	e8 7c 02 00 00       	call   8002ce <_panic>

00800052 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800052:	55                   	push   %ebp
  800053:	89 e5                	mov    %esp,%ebp
  800055:	57                   	push   %edi
  800056:	56                   	push   %esi
  800057:	53                   	push   %ebx
  800058:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80005e:	e8 05 17 00 00       	call   801768 <sys_getenvindex>
  800063:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800066:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800069:	89 d0                	mov    %edx,%eax
  80006b:	c1 e0 03             	shl    $0x3,%eax
  80006e:	01 d0                	add    %edx,%eax
  800070:	c1 e0 05             	shl    $0x5,%eax
  800073:	01 d0                	add    %edx,%eax
  800075:	c1 e0 04             	shl    $0x4,%eax
  800078:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80007d:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800082:	a1 20 30 80 00       	mov    0x803020,%eax
  800087:	8a 40 10             	mov    0x10(%eax),%al
  80008a:	84 c0                	test   %al,%al
  80008c:	74 0d                	je     80009b <libmain+0x49>
		binaryname = myEnv->prog_name;
  80008e:	a1 20 30 80 00       	mov    0x803020,%eax
  800093:	83 c0 10             	add    $0x10,%eax
  800096:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80009b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80009f:	7e 0a                	jle    8000ab <libmain+0x59>
		binaryname = argv[0];
  8000a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000a4:	8b 00                	mov    (%eax),%eax
  8000a6:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8000ab:	83 ec 08             	sub    $0x8,%esp
  8000ae:	ff 75 0c             	pushl  0xc(%ebp)
  8000b1:	ff 75 08             	pushl  0x8(%ebp)
  8000b4:	e8 7f ff ff ff       	call   800038 <_main>
  8000b9:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8000bc:	a1 00 30 80 00       	mov    0x803000,%eax
  8000c1:	85 c0                	test   %eax,%eax
  8000c3:	0f 84 d3 01 00 00    	je     80029c <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8000c9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8000cf:	bb 13 1e 80 00       	mov    $0x801e13,%ebx
  8000d4:	ba 0e 00 00 00       	mov    $0xe,%edx
  8000d9:	89 c7                	mov    %eax,%edi
  8000db:	89 de                	mov    %ebx,%esi
  8000dd:	89 d1                	mov    %edx,%ecx
  8000df:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000e1:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8000e7:	b9 56 00 00 00       	mov    $0x56,%ecx
  8000ec:	b0 00                	mov    $0x0,%al
  8000ee:	89 d7                	mov    %edx,%edi
  8000f0:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8000f2:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8000f9:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8000fc:	83 ec 08             	sub    $0x8,%esp
  8000ff:	50                   	push   %eax
  800100:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800106:	50                   	push   %eax
  800107:	e8 5c 18 00 00       	call   801968 <sys_utilities>
  80010c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80010f:	e8 dc 13 00 00       	call   8014f0 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800114:	83 ec 0c             	sub    $0xc,%esp
  800117:	68 b0 1c 80 00       	push   $0x801cb0
  80011c:	e8 7b 04 00 00       	call   80059c <cprintf>
  800121:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800124:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800127:	85 c0                	test   %eax,%eax
  800129:	74 58                	je     800183 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80012b:	e8 56 18 00 00       	call   801986 <sys_get_optimal_num_faults>
  800130:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800133:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800139:	bb 77 1e 80 00       	mov    $0x801e77,%ebx
  80013e:	ba 11 00 00 00       	mov    $0x11,%edx
  800143:	89 c7                	mov    %eax,%edi
  800145:	89 de                	mov    %ebx,%esi
  800147:	89 d1                	mov    %edx,%ecx
  800149:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80014b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80014e:	b9 53 00 00 00       	mov    $0x53,%ecx
  800153:	b0 00                	mov    $0x0,%al
  800155:	89 d7                	mov    %edx,%edi
  800157:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800159:	83 ec 08             	sub    $0x8,%esp
  80015c:	ff 75 dc             	pushl  -0x24(%ebp)
  80015f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800165:	50                   	push   %eax
  800166:	e8 fd 17 00 00       	call   801968 <sys_utilities>
  80016b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80016e:	83 ec 08             	sub    $0x8,%esp
  800171:	ff 75 dc             	pushl  -0x24(%ebp)
  800174:	68 d8 1c 80 00       	push   $0x801cd8
  800179:	e8 1e 04 00 00       	call   80059c <cprintf>
  80017e:	83 c4 10             	add    $0x10,%esp
  800181:	eb 59                	jmp    8001dc <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800183:	a1 20 30 80 00       	mov    0x803020,%eax
  800188:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  80018e:	a1 20 30 80 00       	mov    0x803020,%eax
  800193:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800199:	83 ec 04             	sub    $0x4,%esp
  80019c:	52                   	push   %edx
  80019d:	50                   	push   %eax
  80019e:	68 fc 1c 80 00       	push   $0x801cfc
  8001a3:	e8 f4 03 00 00       	call   80059c <cprintf>
  8001a8:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001ab:	a1 20 30 80 00       	mov    0x803020,%eax
  8001b0:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8001b6:	a1 20 30 80 00       	mov    0x803020,%eax
  8001bb:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8001c1:	a1 20 30 80 00       	mov    0x803020,%eax
  8001c6:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8001cc:	51                   	push   %ecx
  8001cd:	52                   	push   %edx
  8001ce:	50                   	push   %eax
  8001cf:	68 28 1d 80 00       	push   $0x801d28
  8001d4:	e8 c3 03 00 00       	call   80059c <cprintf>
  8001d9:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8001dc:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e1:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8001e7:	83 ec 08             	sub    $0x8,%esp
  8001ea:	50                   	push   %eax
  8001eb:	68 85 1d 80 00       	push   $0x801d85
  8001f0:	e8 a7 03 00 00       	call   80059c <cprintf>
  8001f5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8001f8:	83 ec 0c             	sub    $0xc,%esp
  8001fb:	68 9e 1d 80 00       	push   $0x801d9e
  800200:	e8 97 03 00 00       	call   80059c <cprintf>
  800205:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800208:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80020f:	eb 28                	jmp    800239 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800211:	a1 20 30 80 00       	mov    0x803020,%eax
  800216:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800219:	81 c2 74 04 00 00    	add    $0x474,%edx
  80021f:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800222:	83 ec 04             	sub    $0x4,%esp
  800225:	50                   	push   %eax
  800226:	ff 75 e4             	pushl  -0x1c(%ebp)
  800229:	68 ba 1d 80 00       	push   $0x801dba
  80022e:	e8 69 03 00 00       	call   80059c <cprintf>
  800233:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800236:	ff 45 e4             	incl   -0x1c(%ebp)
  800239:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80023d:	7e d2                	jle    800211 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80023f:	83 ec 0c             	sub    $0xc,%esp
  800242:	68 c9 1d 80 00       	push   $0x801dc9
  800247:	e8 50 03 00 00       	call   80059c <cprintf>
  80024c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80024f:	a1 20 30 80 00       	mov    0x803020,%eax
  800254:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80025a:	83 ec 08             	sub    $0x8,%esp
  80025d:	50                   	push   %eax
  80025e:	68 d0 1d 80 00       	push   $0x801dd0
  800263:	e8 34 03 00 00       	call   80059c <cprintf>
  800268:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80026b:	a1 20 30 80 00       	mov    0x803020,%eax
  800270:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800276:	83 ec 08             	sub    $0x8,%esp
  800279:	50                   	push   %eax
  80027a:	68 f0 1d 80 00       	push   $0x801df0
  80027f:	e8 18 03 00 00       	call   80059c <cprintf>
  800284:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800287:	83 ec 0c             	sub    $0xc,%esp
  80028a:	68 b0 1c 80 00       	push   $0x801cb0
  80028f:	e8 08 03 00 00       	call   80059c <cprintf>
  800294:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800297:	e8 6e 12 00 00       	call   80150a <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80029c:	e8 1f 00 00 00       	call   8002c0 <exit>
}
  8002a1:	90                   	nop
  8002a2:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002a5:	5b                   	pop    %ebx
  8002a6:	5e                   	pop    %esi
  8002a7:	5f                   	pop    %edi
  8002a8:	5d                   	pop    %ebp
  8002a9:	c3                   	ret    

008002aa <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8002aa:	55                   	push   %ebp
  8002ab:	89 e5                	mov    %esp,%ebp
  8002ad:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8002b0:	83 ec 0c             	sub    $0xc,%esp
  8002b3:	6a 00                	push   $0x0
  8002b5:	e8 7a 14 00 00       	call   801734 <sys_destroy_env>
  8002ba:	83 c4 10             	add    $0x10,%esp
}
  8002bd:	90                   	nop
  8002be:	c9                   	leave  
  8002bf:	c3                   	ret    

008002c0 <exit>:

void
exit(void)
{
  8002c0:	55                   	push   %ebp
  8002c1:	89 e5                	mov    %esp,%ebp
  8002c3:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8002c6:	e8 cf 14 00 00       	call   80179a <sys_exit_env>
}
  8002cb:	90                   	nop
  8002cc:	c9                   	leave  
  8002cd:	c3                   	ret    

008002ce <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8002ce:	55                   	push   %ebp
  8002cf:	89 e5                	mov    %esp,%ebp
  8002d1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8002d4:	8d 45 10             	lea    0x10(%ebp),%eax
  8002d7:	83 c0 04             	add    $0x4,%eax
  8002da:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8002dd:	a1 28 31 80 00       	mov    0x803128,%eax
  8002e2:	85 c0                	test   %eax,%eax
  8002e4:	74 16                	je     8002fc <_panic+0x2e>
		cprintf("%s: ", argv0);
  8002e6:	a1 28 31 80 00       	mov    0x803128,%eax
  8002eb:	83 ec 08             	sub    $0x8,%esp
  8002ee:	50                   	push   %eax
  8002ef:	68 dc 1e 80 00       	push   $0x801edc
  8002f4:	e8 a3 02 00 00       	call   80059c <cprintf>
  8002f9:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8002fc:	a1 04 30 80 00       	mov    0x803004,%eax
  800301:	83 ec 0c             	sub    $0xc,%esp
  800304:	ff 75 0c             	pushl  0xc(%ebp)
  800307:	ff 75 08             	pushl  0x8(%ebp)
  80030a:	50                   	push   %eax
  80030b:	68 e4 1e 80 00       	push   $0x801ee4
  800310:	6a 74                	push   $0x74
  800312:	e8 b2 02 00 00       	call   8005c9 <cprintf_colored>
  800317:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80031a:	8b 45 10             	mov    0x10(%ebp),%eax
  80031d:	83 ec 08             	sub    $0x8,%esp
  800320:	ff 75 f4             	pushl  -0xc(%ebp)
  800323:	50                   	push   %eax
  800324:	e8 04 02 00 00       	call   80052d <vcprintf>
  800329:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80032c:	83 ec 08             	sub    $0x8,%esp
  80032f:	6a 00                	push   $0x0
  800331:	68 0c 1f 80 00       	push   $0x801f0c
  800336:	e8 f2 01 00 00       	call   80052d <vcprintf>
  80033b:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80033e:	e8 7d ff ff ff       	call   8002c0 <exit>

	// should not return here
	while (1) ;
  800343:	eb fe                	jmp    800343 <_panic+0x75>

00800345 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800345:	55                   	push   %ebp
  800346:	89 e5                	mov    %esp,%ebp
  800348:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80034b:	a1 20 30 80 00       	mov    0x803020,%eax
  800350:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800356:	8b 45 0c             	mov    0xc(%ebp),%eax
  800359:	39 c2                	cmp    %eax,%edx
  80035b:	74 14                	je     800371 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80035d:	83 ec 04             	sub    $0x4,%esp
  800360:	68 10 1f 80 00       	push   $0x801f10
  800365:	6a 26                	push   $0x26
  800367:	68 5c 1f 80 00       	push   $0x801f5c
  80036c:	e8 5d ff ff ff       	call   8002ce <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800371:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800378:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80037f:	e9 c5 00 00 00       	jmp    800449 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800384:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800387:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80038e:	8b 45 08             	mov    0x8(%ebp),%eax
  800391:	01 d0                	add    %edx,%eax
  800393:	8b 00                	mov    (%eax),%eax
  800395:	85 c0                	test   %eax,%eax
  800397:	75 08                	jne    8003a1 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800399:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80039c:	e9 a5 00 00 00       	jmp    800446 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8003a1:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8003a8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8003af:	eb 69                	jmp    80041a <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8003b1:	a1 20 30 80 00       	mov    0x803020,%eax
  8003b6:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8003bc:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8003bf:	89 d0                	mov    %edx,%eax
  8003c1:	01 c0                	add    %eax,%eax
  8003c3:	01 d0                	add    %edx,%eax
  8003c5:	c1 e0 03             	shl    $0x3,%eax
  8003c8:	01 c8                	add    %ecx,%eax
  8003ca:	8a 40 04             	mov    0x4(%eax),%al
  8003cd:	84 c0                	test   %al,%al
  8003cf:	75 46                	jne    800417 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8003d1:	a1 20 30 80 00       	mov    0x803020,%eax
  8003d6:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8003dc:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8003df:	89 d0                	mov    %edx,%eax
  8003e1:	01 c0                	add    %eax,%eax
  8003e3:	01 d0                	add    %edx,%eax
  8003e5:	c1 e0 03             	shl    $0x3,%eax
  8003e8:	01 c8                	add    %ecx,%eax
  8003ea:	8b 00                	mov    (%eax),%eax
  8003ec:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8003ef:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8003f2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8003f7:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8003f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8003fc:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800403:	8b 45 08             	mov    0x8(%ebp),%eax
  800406:	01 c8                	add    %ecx,%eax
  800408:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80040a:	39 c2                	cmp    %eax,%edx
  80040c:	75 09                	jne    800417 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80040e:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800415:	eb 15                	jmp    80042c <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800417:	ff 45 e8             	incl   -0x18(%ebp)
  80041a:	a1 20 30 80 00       	mov    0x803020,%eax
  80041f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800425:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800428:	39 c2                	cmp    %eax,%edx
  80042a:	77 85                	ja     8003b1 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80042c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800430:	75 14                	jne    800446 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800432:	83 ec 04             	sub    $0x4,%esp
  800435:	68 68 1f 80 00       	push   $0x801f68
  80043a:	6a 3a                	push   $0x3a
  80043c:	68 5c 1f 80 00       	push   $0x801f5c
  800441:	e8 88 fe ff ff       	call   8002ce <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800446:	ff 45 f0             	incl   -0x10(%ebp)
  800449:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80044c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80044f:	0f 8c 2f ff ff ff    	jl     800384 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800455:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80045c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800463:	eb 26                	jmp    80048b <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800465:	a1 20 30 80 00       	mov    0x803020,%eax
  80046a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800470:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800473:	89 d0                	mov    %edx,%eax
  800475:	01 c0                	add    %eax,%eax
  800477:	01 d0                	add    %edx,%eax
  800479:	c1 e0 03             	shl    $0x3,%eax
  80047c:	01 c8                	add    %ecx,%eax
  80047e:	8a 40 04             	mov    0x4(%eax),%al
  800481:	3c 01                	cmp    $0x1,%al
  800483:	75 03                	jne    800488 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800485:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800488:	ff 45 e0             	incl   -0x20(%ebp)
  80048b:	a1 20 30 80 00       	mov    0x803020,%eax
  800490:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800496:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800499:	39 c2                	cmp    %eax,%edx
  80049b:	77 c8                	ja     800465 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80049d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004a0:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8004a3:	74 14                	je     8004b9 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8004a5:	83 ec 04             	sub    $0x4,%esp
  8004a8:	68 bc 1f 80 00       	push   $0x801fbc
  8004ad:	6a 44                	push   $0x44
  8004af:	68 5c 1f 80 00       	push   $0x801f5c
  8004b4:	e8 15 fe ff ff       	call   8002ce <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8004b9:	90                   	nop
  8004ba:	c9                   	leave  
  8004bb:	c3                   	ret    

008004bc <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8004bc:	55                   	push   %ebp
  8004bd:	89 e5                	mov    %esp,%ebp
  8004bf:	53                   	push   %ebx
  8004c0:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8004c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004c6:	8b 00                	mov    (%eax),%eax
  8004c8:	8d 48 01             	lea    0x1(%eax),%ecx
  8004cb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004ce:	89 0a                	mov    %ecx,(%edx)
  8004d0:	8b 55 08             	mov    0x8(%ebp),%edx
  8004d3:	88 d1                	mov    %dl,%cl
  8004d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004d8:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8004dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004df:	8b 00                	mov    (%eax),%eax
  8004e1:	3d ff 00 00 00       	cmp    $0xff,%eax
  8004e6:	75 30                	jne    800518 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8004e8:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8004ee:	a0 40 30 80 00       	mov    0x803040,%al
  8004f3:	0f b6 c0             	movzbl %al,%eax
  8004f6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8004f9:	8b 09                	mov    (%ecx),%ecx
  8004fb:	89 cb                	mov    %ecx,%ebx
  8004fd:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800500:	83 c1 08             	add    $0x8,%ecx
  800503:	52                   	push   %edx
  800504:	50                   	push   %eax
  800505:	53                   	push   %ebx
  800506:	51                   	push   %ecx
  800507:	e8 a0 0f 00 00       	call   8014ac <sys_cputs>
  80050c:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80050f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800512:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800518:	8b 45 0c             	mov    0xc(%ebp),%eax
  80051b:	8b 40 04             	mov    0x4(%eax),%eax
  80051e:	8d 50 01             	lea    0x1(%eax),%edx
  800521:	8b 45 0c             	mov    0xc(%ebp),%eax
  800524:	89 50 04             	mov    %edx,0x4(%eax)
}
  800527:	90                   	nop
  800528:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80052b:	c9                   	leave  
  80052c:	c3                   	ret    

0080052d <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80052d:	55                   	push   %ebp
  80052e:	89 e5                	mov    %esp,%ebp
  800530:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800536:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80053d:	00 00 00 
	b.cnt = 0;
  800540:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800547:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80054a:	ff 75 0c             	pushl  0xc(%ebp)
  80054d:	ff 75 08             	pushl  0x8(%ebp)
  800550:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800556:	50                   	push   %eax
  800557:	68 bc 04 80 00       	push   $0x8004bc
  80055c:	e8 5a 02 00 00       	call   8007bb <vprintfmt>
  800561:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800564:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80056a:	a0 40 30 80 00       	mov    0x803040,%al
  80056f:	0f b6 c0             	movzbl %al,%eax
  800572:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800578:	52                   	push   %edx
  800579:	50                   	push   %eax
  80057a:	51                   	push   %ecx
  80057b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800581:	83 c0 08             	add    $0x8,%eax
  800584:	50                   	push   %eax
  800585:	e8 22 0f 00 00       	call   8014ac <sys_cputs>
  80058a:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80058d:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800594:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80059a:	c9                   	leave  
  80059b:	c3                   	ret    

0080059c <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80059c:	55                   	push   %ebp
  80059d:	89 e5                	mov    %esp,%ebp
  80059f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8005a2:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8005a9:	8d 45 0c             	lea    0xc(%ebp),%eax
  8005ac:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8005af:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b2:	83 ec 08             	sub    $0x8,%esp
  8005b5:	ff 75 f4             	pushl  -0xc(%ebp)
  8005b8:	50                   	push   %eax
  8005b9:	e8 6f ff ff ff       	call   80052d <vcprintf>
  8005be:	83 c4 10             	add    $0x10,%esp
  8005c1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8005c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8005c7:	c9                   	leave  
  8005c8:	c3                   	ret    

008005c9 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8005c9:	55                   	push   %ebp
  8005ca:	89 e5                	mov    %esp,%ebp
  8005cc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8005cf:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8005d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d9:	c1 e0 08             	shl    $0x8,%eax
  8005dc:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  8005e1:	8d 45 0c             	lea    0xc(%ebp),%eax
  8005e4:	83 c0 04             	add    $0x4,%eax
  8005e7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8005ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ed:	83 ec 08             	sub    $0x8,%esp
  8005f0:	ff 75 f4             	pushl  -0xc(%ebp)
  8005f3:	50                   	push   %eax
  8005f4:	e8 34 ff ff ff       	call   80052d <vcprintf>
  8005f9:	83 c4 10             	add    $0x10,%esp
  8005fc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8005ff:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  800606:	07 00 00 

	return cnt;
  800609:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80060c:	c9                   	leave  
  80060d:	c3                   	ret    

0080060e <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80060e:	55                   	push   %ebp
  80060f:	89 e5                	mov    %esp,%ebp
  800611:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800614:	e8 d7 0e 00 00       	call   8014f0 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800619:	8d 45 0c             	lea    0xc(%ebp),%eax
  80061c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80061f:	8b 45 08             	mov    0x8(%ebp),%eax
  800622:	83 ec 08             	sub    $0x8,%esp
  800625:	ff 75 f4             	pushl  -0xc(%ebp)
  800628:	50                   	push   %eax
  800629:	e8 ff fe ff ff       	call   80052d <vcprintf>
  80062e:	83 c4 10             	add    $0x10,%esp
  800631:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800634:	e8 d1 0e 00 00       	call   80150a <sys_unlock_cons>
	return cnt;
  800639:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80063c:	c9                   	leave  
  80063d:	c3                   	ret    

0080063e <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80063e:	55                   	push   %ebp
  80063f:	89 e5                	mov    %esp,%ebp
  800641:	53                   	push   %ebx
  800642:	83 ec 14             	sub    $0x14,%esp
  800645:	8b 45 10             	mov    0x10(%ebp),%eax
  800648:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80064b:	8b 45 14             	mov    0x14(%ebp),%eax
  80064e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800651:	8b 45 18             	mov    0x18(%ebp),%eax
  800654:	ba 00 00 00 00       	mov    $0x0,%edx
  800659:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80065c:	77 55                	ja     8006b3 <printnum+0x75>
  80065e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800661:	72 05                	jb     800668 <printnum+0x2a>
  800663:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800666:	77 4b                	ja     8006b3 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800668:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80066b:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80066e:	8b 45 18             	mov    0x18(%ebp),%eax
  800671:	ba 00 00 00 00       	mov    $0x0,%edx
  800676:	52                   	push   %edx
  800677:	50                   	push   %eax
  800678:	ff 75 f4             	pushl  -0xc(%ebp)
  80067b:	ff 75 f0             	pushl  -0x10(%ebp)
  80067e:	e8 71 13 00 00       	call   8019f4 <__udivdi3>
  800683:	83 c4 10             	add    $0x10,%esp
  800686:	83 ec 04             	sub    $0x4,%esp
  800689:	ff 75 20             	pushl  0x20(%ebp)
  80068c:	53                   	push   %ebx
  80068d:	ff 75 18             	pushl  0x18(%ebp)
  800690:	52                   	push   %edx
  800691:	50                   	push   %eax
  800692:	ff 75 0c             	pushl  0xc(%ebp)
  800695:	ff 75 08             	pushl  0x8(%ebp)
  800698:	e8 a1 ff ff ff       	call   80063e <printnum>
  80069d:	83 c4 20             	add    $0x20,%esp
  8006a0:	eb 1a                	jmp    8006bc <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8006a2:	83 ec 08             	sub    $0x8,%esp
  8006a5:	ff 75 0c             	pushl  0xc(%ebp)
  8006a8:	ff 75 20             	pushl  0x20(%ebp)
  8006ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ae:	ff d0                	call   *%eax
  8006b0:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8006b3:	ff 4d 1c             	decl   0x1c(%ebp)
  8006b6:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8006ba:	7f e6                	jg     8006a2 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8006bc:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8006bf:	bb 00 00 00 00       	mov    $0x0,%ebx
  8006c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006c7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8006ca:	53                   	push   %ebx
  8006cb:	51                   	push   %ecx
  8006cc:	52                   	push   %edx
  8006cd:	50                   	push   %eax
  8006ce:	e8 31 14 00 00       	call   801b04 <__umoddi3>
  8006d3:	83 c4 10             	add    $0x10,%esp
  8006d6:	05 34 22 80 00       	add    $0x802234,%eax
  8006db:	8a 00                	mov    (%eax),%al
  8006dd:	0f be c0             	movsbl %al,%eax
  8006e0:	83 ec 08             	sub    $0x8,%esp
  8006e3:	ff 75 0c             	pushl  0xc(%ebp)
  8006e6:	50                   	push   %eax
  8006e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ea:	ff d0                	call   *%eax
  8006ec:	83 c4 10             	add    $0x10,%esp
}
  8006ef:	90                   	nop
  8006f0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8006f3:	c9                   	leave  
  8006f4:	c3                   	ret    

008006f5 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8006f5:	55                   	push   %ebp
  8006f6:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8006f8:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8006fc:	7e 1c                	jle    80071a <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8006fe:	8b 45 08             	mov    0x8(%ebp),%eax
  800701:	8b 00                	mov    (%eax),%eax
  800703:	8d 50 08             	lea    0x8(%eax),%edx
  800706:	8b 45 08             	mov    0x8(%ebp),%eax
  800709:	89 10                	mov    %edx,(%eax)
  80070b:	8b 45 08             	mov    0x8(%ebp),%eax
  80070e:	8b 00                	mov    (%eax),%eax
  800710:	83 e8 08             	sub    $0x8,%eax
  800713:	8b 50 04             	mov    0x4(%eax),%edx
  800716:	8b 00                	mov    (%eax),%eax
  800718:	eb 40                	jmp    80075a <getuint+0x65>
	else if (lflag)
  80071a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80071e:	74 1e                	je     80073e <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800720:	8b 45 08             	mov    0x8(%ebp),%eax
  800723:	8b 00                	mov    (%eax),%eax
  800725:	8d 50 04             	lea    0x4(%eax),%edx
  800728:	8b 45 08             	mov    0x8(%ebp),%eax
  80072b:	89 10                	mov    %edx,(%eax)
  80072d:	8b 45 08             	mov    0x8(%ebp),%eax
  800730:	8b 00                	mov    (%eax),%eax
  800732:	83 e8 04             	sub    $0x4,%eax
  800735:	8b 00                	mov    (%eax),%eax
  800737:	ba 00 00 00 00       	mov    $0x0,%edx
  80073c:	eb 1c                	jmp    80075a <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80073e:	8b 45 08             	mov    0x8(%ebp),%eax
  800741:	8b 00                	mov    (%eax),%eax
  800743:	8d 50 04             	lea    0x4(%eax),%edx
  800746:	8b 45 08             	mov    0x8(%ebp),%eax
  800749:	89 10                	mov    %edx,(%eax)
  80074b:	8b 45 08             	mov    0x8(%ebp),%eax
  80074e:	8b 00                	mov    (%eax),%eax
  800750:	83 e8 04             	sub    $0x4,%eax
  800753:	8b 00                	mov    (%eax),%eax
  800755:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80075a:	5d                   	pop    %ebp
  80075b:	c3                   	ret    

0080075c <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80075c:	55                   	push   %ebp
  80075d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80075f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800763:	7e 1c                	jle    800781 <getint+0x25>
		return va_arg(*ap, long long);
  800765:	8b 45 08             	mov    0x8(%ebp),%eax
  800768:	8b 00                	mov    (%eax),%eax
  80076a:	8d 50 08             	lea    0x8(%eax),%edx
  80076d:	8b 45 08             	mov    0x8(%ebp),%eax
  800770:	89 10                	mov    %edx,(%eax)
  800772:	8b 45 08             	mov    0x8(%ebp),%eax
  800775:	8b 00                	mov    (%eax),%eax
  800777:	83 e8 08             	sub    $0x8,%eax
  80077a:	8b 50 04             	mov    0x4(%eax),%edx
  80077d:	8b 00                	mov    (%eax),%eax
  80077f:	eb 38                	jmp    8007b9 <getint+0x5d>
	else if (lflag)
  800781:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800785:	74 1a                	je     8007a1 <getint+0x45>
		return va_arg(*ap, long);
  800787:	8b 45 08             	mov    0x8(%ebp),%eax
  80078a:	8b 00                	mov    (%eax),%eax
  80078c:	8d 50 04             	lea    0x4(%eax),%edx
  80078f:	8b 45 08             	mov    0x8(%ebp),%eax
  800792:	89 10                	mov    %edx,(%eax)
  800794:	8b 45 08             	mov    0x8(%ebp),%eax
  800797:	8b 00                	mov    (%eax),%eax
  800799:	83 e8 04             	sub    $0x4,%eax
  80079c:	8b 00                	mov    (%eax),%eax
  80079e:	99                   	cltd   
  80079f:	eb 18                	jmp    8007b9 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8007a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a4:	8b 00                	mov    (%eax),%eax
  8007a6:	8d 50 04             	lea    0x4(%eax),%edx
  8007a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ac:	89 10                	mov    %edx,(%eax)
  8007ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b1:	8b 00                	mov    (%eax),%eax
  8007b3:	83 e8 04             	sub    $0x4,%eax
  8007b6:	8b 00                	mov    (%eax),%eax
  8007b8:	99                   	cltd   
}
  8007b9:	5d                   	pop    %ebp
  8007ba:	c3                   	ret    

008007bb <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8007bb:	55                   	push   %ebp
  8007bc:	89 e5                	mov    %esp,%ebp
  8007be:	56                   	push   %esi
  8007bf:	53                   	push   %ebx
  8007c0:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8007c3:	eb 17                	jmp    8007dc <vprintfmt+0x21>
			if (ch == '\0')
  8007c5:	85 db                	test   %ebx,%ebx
  8007c7:	0f 84 c1 03 00 00    	je     800b8e <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8007cd:	83 ec 08             	sub    $0x8,%esp
  8007d0:	ff 75 0c             	pushl  0xc(%ebp)
  8007d3:	53                   	push   %ebx
  8007d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d7:	ff d0                	call   *%eax
  8007d9:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8007dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8007df:	8d 50 01             	lea    0x1(%eax),%edx
  8007e2:	89 55 10             	mov    %edx,0x10(%ebp)
  8007e5:	8a 00                	mov    (%eax),%al
  8007e7:	0f b6 d8             	movzbl %al,%ebx
  8007ea:	83 fb 25             	cmp    $0x25,%ebx
  8007ed:	75 d6                	jne    8007c5 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8007ef:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8007f3:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8007fa:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800801:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800808:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80080f:	8b 45 10             	mov    0x10(%ebp),%eax
  800812:	8d 50 01             	lea    0x1(%eax),%edx
  800815:	89 55 10             	mov    %edx,0x10(%ebp)
  800818:	8a 00                	mov    (%eax),%al
  80081a:	0f b6 d8             	movzbl %al,%ebx
  80081d:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800820:	83 f8 5b             	cmp    $0x5b,%eax
  800823:	0f 87 3d 03 00 00    	ja     800b66 <vprintfmt+0x3ab>
  800829:	8b 04 85 58 22 80 00 	mov    0x802258(,%eax,4),%eax
  800830:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800832:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800836:	eb d7                	jmp    80080f <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800838:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80083c:	eb d1                	jmp    80080f <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80083e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800845:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800848:	89 d0                	mov    %edx,%eax
  80084a:	c1 e0 02             	shl    $0x2,%eax
  80084d:	01 d0                	add    %edx,%eax
  80084f:	01 c0                	add    %eax,%eax
  800851:	01 d8                	add    %ebx,%eax
  800853:	83 e8 30             	sub    $0x30,%eax
  800856:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800859:	8b 45 10             	mov    0x10(%ebp),%eax
  80085c:	8a 00                	mov    (%eax),%al
  80085e:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800861:	83 fb 2f             	cmp    $0x2f,%ebx
  800864:	7e 3e                	jle    8008a4 <vprintfmt+0xe9>
  800866:	83 fb 39             	cmp    $0x39,%ebx
  800869:	7f 39                	jg     8008a4 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80086b:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80086e:	eb d5                	jmp    800845 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800870:	8b 45 14             	mov    0x14(%ebp),%eax
  800873:	83 c0 04             	add    $0x4,%eax
  800876:	89 45 14             	mov    %eax,0x14(%ebp)
  800879:	8b 45 14             	mov    0x14(%ebp),%eax
  80087c:	83 e8 04             	sub    $0x4,%eax
  80087f:	8b 00                	mov    (%eax),%eax
  800881:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800884:	eb 1f                	jmp    8008a5 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800886:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80088a:	79 83                	jns    80080f <vprintfmt+0x54>
				width = 0;
  80088c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800893:	e9 77 ff ff ff       	jmp    80080f <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800898:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80089f:	e9 6b ff ff ff       	jmp    80080f <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8008a4:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8008a5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008a9:	0f 89 60 ff ff ff    	jns    80080f <vprintfmt+0x54>
				width = precision, precision = -1;
  8008af:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8008b2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8008b5:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8008bc:	e9 4e ff ff ff       	jmp    80080f <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8008c1:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8008c4:	e9 46 ff ff ff       	jmp    80080f <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8008c9:	8b 45 14             	mov    0x14(%ebp),%eax
  8008cc:	83 c0 04             	add    $0x4,%eax
  8008cf:	89 45 14             	mov    %eax,0x14(%ebp)
  8008d2:	8b 45 14             	mov    0x14(%ebp),%eax
  8008d5:	83 e8 04             	sub    $0x4,%eax
  8008d8:	8b 00                	mov    (%eax),%eax
  8008da:	83 ec 08             	sub    $0x8,%esp
  8008dd:	ff 75 0c             	pushl  0xc(%ebp)
  8008e0:	50                   	push   %eax
  8008e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e4:	ff d0                	call   *%eax
  8008e6:	83 c4 10             	add    $0x10,%esp
			break;
  8008e9:	e9 9b 02 00 00       	jmp    800b89 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8008ee:	8b 45 14             	mov    0x14(%ebp),%eax
  8008f1:	83 c0 04             	add    $0x4,%eax
  8008f4:	89 45 14             	mov    %eax,0x14(%ebp)
  8008f7:	8b 45 14             	mov    0x14(%ebp),%eax
  8008fa:	83 e8 04             	sub    $0x4,%eax
  8008fd:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8008ff:	85 db                	test   %ebx,%ebx
  800901:	79 02                	jns    800905 <vprintfmt+0x14a>
				err = -err;
  800903:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800905:	83 fb 64             	cmp    $0x64,%ebx
  800908:	7f 0b                	jg     800915 <vprintfmt+0x15a>
  80090a:	8b 34 9d a0 20 80 00 	mov    0x8020a0(,%ebx,4),%esi
  800911:	85 f6                	test   %esi,%esi
  800913:	75 19                	jne    80092e <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800915:	53                   	push   %ebx
  800916:	68 45 22 80 00       	push   $0x802245
  80091b:	ff 75 0c             	pushl  0xc(%ebp)
  80091e:	ff 75 08             	pushl  0x8(%ebp)
  800921:	e8 70 02 00 00       	call   800b96 <printfmt>
  800926:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800929:	e9 5b 02 00 00       	jmp    800b89 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80092e:	56                   	push   %esi
  80092f:	68 4e 22 80 00       	push   $0x80224e
  800934:	ff 75 0c             	pushl  0xc(%ebp)
  800937:	ff 75 08             	pushl  0x8(%ebp)
  80093a:	e8 57 02 00 00       	call   800b96 <printfmt>
  80093f:	83 c4 10             	add    $0x10,%esp
			break;
  800942:	e9 42 02 00 00       	jmp    800b89 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800947:	8b 45 14             	mov    0x14(%ebp),%eax
  80094a:	83 c0 04             	add    $0x4,%eax
  80094d:	89 45 14             	mov    %eax,0x14(%ebp)
  800950:	8b 45 14             	mov    0x14(%ebp),%eax
  800953:	83 e8 04             	sub    $0x4,%eax
  800956:	8b 30                	mov    (%eax),%esi
  800958:	85 f6                	test   %esi,%esi
  80095a:	75 05                	jne    800961 <vprintfmt+0x1a6>
				p = "(null)";
  80095c:	be 51 22 80 00       	mov    $0x802251,%esi
			if (width > 0 && padc != '-')
  800961:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800965:	7e 6d                	jle    8009d4 <vprintfmt+0x219>
  800967:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80096b:	74 67                	je     8009d4 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80096d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800970:	83 ec 08             	sub    $0x8,%esp
  800973:	50                   	push   %eax
  800974:	56                   	push   %esi
  800975:	e8 1e 03 00 00       	call   800c98 <strnlen>
  80097a:	83 c4 10             	add    $0x10,%esp
  80097d:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800980:	eb 16                	jmp    800998 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800982:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800986:	83 ec 08             	sub    $0x8,%esp
  800989:	ff 75 0c             	pushl  0xc(%ebp)
  80098c:	50                   	push   %eax
  80098d:	8b 45 08             	mov    0x8(%ebp),%eax
  800990:	ff d0                	call   *%eax
  800992:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800995:	ff 4d e4             	decl   -0x1c(%ebp)
  800998:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80099c:	7f e4                	jg     800982 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80099e:	eb 34                	jmp    8009d4 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8009a0:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8009a4:	74 1c                	je     8009c2 <vprintfmt+0x207>
  8009a6:	83 fb 1f             	cmp    $0x1f,%ebx
  8009a9:	7e 05                	jle    8009b0 <vprintfmt+0x1f5>
  8009ab:	83 fb 7e             	cmp    $0x7e,%ebx
  8009ae:	7e 12                	jle    8009c2 <vprintfmt+0x207>
					putch('?', putdat);
  8009b0:	83 ec 08             	sub    $0x8,%esp
  8009b3:	ff 75 0c             	pushl  0xc(%ebp)
  8009b6:	6a 3f                	push   $0x3f
  8009b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009bb:	ff d0                	call   *%eax
  8009bd:	83 c4 10             	add    $0x10,%esp
  8009c0:	eb 0f                	jmp    8009d1 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8009c2:	83 ec 08             	sub    $0x8,%esp
  8009c5:	ff 75 0c             	pushl  0xc(%ebp)
  8009c8:	53                   	push   %ebx
  8009c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009cc:	ff d0                	call   *%eax
  8009ce:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8009d1:	ff 4d e4             	decl   -0x1c(%ebp)
  8009d4:	89 f0                	mov    %esi,%eax
  8009d6:	8d 70 01             	lea    0x1(%eax),%esi
  8009d9:	8a 00                	mov    (%eax),%al
  8009db:	0f be d8             	movsbl %al,%ebx
  8009de:	85 db                	test   %ebx,%ebx
  8009e0:	74 24                	je     800a06 <vprintfmt+0x24b>
  8009e2:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8009e6:	78 b8                	js     8009a0 <vprintfmt+0x1e5>
  8009e8:	ff 4d e0             	decl   -0x20(%ebp)
  8009eb:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8009ef:	79 af                	jns    8009a0 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8009f1:	eb 13                	jmp    800a06 <vprintfmt+0x24b>
				putch(' ', putdat);
  8009f3:	83 ec 08             	sub    $0x8,%esp
  8009f6:	ff 75 0c             	pushl  0xc(%ebp)
  8009f9:	6a 20                	push   $0x20
  8009fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fe:	ff d0                	call   *%eax
  800a00:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a03:	ff 4d e4             	decl   -0x1c(%ebp)
  800a06:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a0a:	7f e7                	jg     8009f3 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a0c:	e9 78 01 00 00       	jmp    800b89 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a11:	83 ec 08             	sub    $0x8,%esp
  800a14:	ff 75 e8             	pushl  -0x18(%ebp)
  800a17:	8d 45 14             	lea    0x14(%ebp),%eax
  800a1a:	50                   	push   %eax
  800a1b:	e8 3c fd ff ff       	call   80075c <getint>
  800a20:	83 c4 10             	add    $0x10,%esp
  800a23:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a26:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a29:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a2c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a2f:	85 d2                	test   %edx,%edx
  800a31:	79 23                	jns    800a56 <vprintfmt+0x29b>
				putch('-', putdat);
  800a33:	83 ec 08             	sub    $0x8,%esp
  800a36:	ff 75 0c             	pushl  0xc(%ebp)
  800a39:	6a 2d                	push   $0x2d
  800a3b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a3e:	ff d0                	call   *%eax
  800a40:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800a43:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a46:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a49:	f7 d8                	neg    %eax
  800a4b:	83 d2 00             	adc    $0x0,%edx
  800a4e:	f7 da                	neg    %edx
  800a50:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a53:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800a56:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800a5d:	e9 bc 00 00 00       	jmp    800b1e <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800a62:	83 ec 08             	sub    $0x8,%esp
  800a65:	ff 75 e8             	pushl  -0x18(%ebp)
  800a68:	8d 45 14             	lea    0x14(%ebp),%eax
  800a6b:	50                   	push   %eax
  800a6c:	e8 84 fc ff ff       	call   8006f5 <getuint>
  800a71:	83 c4 10             	add    $0x10,%esp
  800a74:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a77:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800a7a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800a81:	e9 98 00 00 00       	jmp    800b1e <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800a86:	83 ec 08             	sub    $0x8,%esp
  800a89:	ff 75 0c             	pushl  0xc(%ebp)
  800a8c:	6a 58                	push   $0x58
  800a8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a91:	ff d0                	call   *%eax
  800a93:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800a96:	83 ec 08             	sub    $0x8,%esp
  800a99:	ff 75 0c             	pushl  0xc(%ebp)
  800a9c:	6a 58                	push   $0x58
  800a9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa1:	ff d0                	call   *%eax
  800aa3:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800aa6:	83 ec 08             	sub    $0x8,%esp
  800aa9:	ff 75 0c             	pushl  0xc(%ebp)
  800aac:	6a 58                	push   $0x58
  800aae:	8b 45 08             	mov    0x8(%ebp),%eax
  800ab1:	ff d0                	call   *%eax
  800ab3:	83 c4 10             	add    $0x10,%esp
			break;
  800ab6:	e9 ce 00 00 00       	jmp    800b89 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800abb:	83 ec 08             	sub    $0x8,%esp
  800abe:	ff 75 0c             	pushl  0xc(%ebp)
  800ac1:	6a 30                	push   $0x30
  800ac3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac6:	ff d0                	call   *%eax
  800ac8:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800acb:	83 ec 08             	sub    $0x8,%esp
  800ace:	ff 75 0c             	pushl  0xc(%ebp)
  800ad1:	6a 78                	push   $0x78
  800ad3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad6:	ff d0                	call   *%eax
  800ad8:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800adb:	8b 45 14             	mov    0x14(%ebp),%eax
  800ade:	83 c0 04             	add    $0x4,%eax
  800ae1:	89 45 14             	mov    %eax,0x14(%ebp)
  800ae4:	8b 45 14             	mov    0x14(%ebp),%eax
  800ae7:	83 e8 04             	sub    $0x4,%eax
  800aea:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800aec:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800aef:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800af6:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800afd:	eb 1f                	jmp    800b1e <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800aff:	83 ec 08             	sub    $0x8,%esp
  800b02:	ff 75 e8             	pushl  -0x18(%ebp)
  800b05:	8d 45 14             	lea    0x14(%ebp),%eax
  800b08:	50                   	push   %eax
  800b09:	e8 e7 fb ff ff       	call   8006f5 <getuint>
  800b0e:	83 c4 10             	add    $0x10,%esp
  800b11:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b14:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b17:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b1e:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b22:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b25:	83 ec 04             	sub    $0x4,%esp
  800b28:	52                   	push   %edx
  800b29:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b2c:	50                   	push   %eax
  800b2d:	ff 75 f4             	pushl  -0xc(%ebp)
  800b30:	ff 75 f0             	pushl  -0x10(%ebp)
  800b33:	ff 75 0c             	pushl  0xc(%ebp)
  800b36:	ff 75 08             	pushl  0x8(%ebp)
  800b39:	e8 00 fb ff ff       	call   80063e <printnum>
  800b3e:	83 c4 20             	add    $0x20,%esp
			break;
  800b41:	eb 46                	jmp    800b89 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800b43:	83 ec 08             	sub    $0x8,%esp
  800b46:	ff 75 0c             	pushl  0xc(%ebp)
  800b49:	53                   	push   %ebx
  800b4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b4d:	ff d0                	call   *%eax
  800b4f:	83 c4 10             	add    $0x10,%esp
			break;
  800b52:	eb 35                	jmp    800b89 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800b54:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800b5b:	eb 2c                	jmp    800b89 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800b5d:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800b64:	eb 23                	jmp    800b89 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800b66:	83 ec 08             	sub    $0x8,%esp
  800b69:	ff 75 0c             	pushl  0xc(%ebp)
  800b6c:	6a 25                	push   $0x25
  800b6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b71:	ff d0                	call   *%eax
  800b73:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800b76:	ff 4d 10             	decl   0x10(%ebp)
  800b79:	eb 03                	jmp    800b7e <vprintfmt+0x3c3>
  800b7b:	ff 4d 10             	decl   0x10(%ebp)
  800b7e:	8b 45 10             	mov    0x10(%ebp),%eax
  800b81:	48                   	dec    %eax
  800b82:	8a 00                	mov    (%eax),%al
  800b84:	3c 25                	cmp    $0x25,%al
  800b86:	75 f3                	jne    800b7b <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800b88:	90                   	nop
		}
	}
  800b89:	e9 35 fc ff ff       	jmp    8007c3 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800b8e:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800b8f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800b92:	5b                   	pop    %ebx
  800b93:	5e                   	pop    %esi
  800b94:	5d                   	pop    %ebp
  800b95:	c3                   	ret    

00800b96 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800b96:	55                   	push   %ebp
  800b97:	89 e5                	mov    %esp,%ebp
  800b99:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800b9c:	8d 45 10             	lea    0x10(%ebp),%eax
  800b9f:	83 c0 04             	add    $0x4,%eax
  800ba2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800ba5:	8b 45 10             	mov    0x10(%ebp),%eax
  800ba8:	ff 75 f4             	pushl  -0xc(%ebp)
  800bab:	50                   	push   %eax
  800bac:	ff 75 0c             	pushl  0xc(%ebp)
  800baf:	ff 75 08             	pushl  0x8(%ebp)
  800bb2:	e8 04 fc ff ff       	call   8007bb <vprintfmt>
  800bb7:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800bba:	90                   	nop
  800bbb:	c9                   	leave  
  800bbc:	c3                   	ret    

00800bbd <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800bbd:	55                   	push   %ebp
  800bbe:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800bc0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc3:	8b 40 08             	mov    0x8(%eax),%eax
  800bc6:	8d 50 01             	lea    0x1(%eax),%edx
  800bc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bcc:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800bcf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bd2:	8b 10                	mov    (%eax),%edx
  800bd4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bd7:	8b 40 04             	mov    0x4(%eax),%eax
  800bda:	39 c2                	cmp    %eax,%edx
  800bdc:	73 12                	jae    800bf0 <sprintputch+0x33>
		*b->buf++ = ch;
  800bde:	8b 45 0c             	mov    0xc(%ebp),%eax
  800be1:	8b 00                	mov    (%eax),%eax
  800be3:	8d 48 01             	lea    0x1(%eax),%ecx
  800be6:	8b 55 0c             	mov    0xc(%ebp),%edx
  800be9:	89 0a                	mov    %ecx,(%edx)
  800beb:	8b 55 08             	mov    0x8(%ebp),%edx
  800bee:	88 10                	mov    %dl,(%eax)
}
  800bf0:	90                   	nop
  800bf1:	5d                   	pop    %ebp
  800bf2:	c3                   	ret    

00800bf3 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800bf3:	55                   	push   %ebp
  800bf4:	89 e5                	mov    %esp,%ebp
  800bf6:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800bf9:	8b 45 08             	mov    0x8(%ebp),%eax
  800bfc:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800bff:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c02:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c05:	8b 45 08             	mov    0x8(%ebp),%eax
  800c08:	01 d0                	add    %edx,%eax
  800c0a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c0d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c14:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c18:	74 06                	je     800c20 <vsnprintf+0x2d>
  800c1a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c1e:	7f 07                	jg     800c27 <vsnprintf+0x34>
		return -E_INVAL;
  800c20:	b8 03 00 00 00       	mov    $0x3,%eax
  800c25:	eb 20                	jmp    800c47 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c27:	ff 75 14             	pushl  0x14(%ebp)
  800c2a:	ff 75 10             	pushl  0x10(%ebp)
  800c2d:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c30:	50                   	push   %eax
  800c31:	68 bd 0b 80 00       	push   $0x800bbd
  800c36:	e8 80 fb ff ff       	call   8007bb <vprintfmt>
  800c3b:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800c3e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c41:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800c44:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800c47:	c9                   	leave  
  800c48:	c3                   	ret    

00800c49 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800c49:	55                   	push   %ebp
  800c4a:	89 e5                	mov    %esp,%ebp
  800c4c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800c4f:	8d 45 10             	lea    0x10(%ebp),%eax
  800c52:	83 c0 04             	add    $0x4,%eax
  800c55:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800c58:	8b 45 10             	mov    0x10(%ebp),%eax
  800c5b:	ff 75 f4             	pushl  -0xc(%ebp)
  800c5e:	50                   	push   %eax
  800c5f:	ff 75 0c             	pushl  0xc(%ebp)
  800c62:	ff 75 08             	pushl  0x8(%ebp)
  800c65:	e8 89 ff ff ff       	call   800bf3 <vsnprintf>
  800c6a:	83 c4 10             	add    $0x10,%esp
  800c6d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800c70:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800c73:	c9                   	leave  
  800c74:	c3                   	ret    

00800c75 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800c75:	55                   	push   %ebp
  800c76:	89 e5                	mov    %esp,%ebp
  800c78:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800c7b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800c82:	eb 06                	jmp    800c8a <strlen+0x15>
		n++;
  800c84:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800c87:	ff 45 08             	incl   0x8(%ebp)
  800c8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8d:	8a 00                	mov    (%eax),%al
  800c8f:	84 c0                	test   %al,%al
  800c91:	75 f1                	jne    800c84 <strlen+0xf>
		n++;
	return n;
  800c93:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800c96:	c9                   	leave  
  800c97:	c3                   	ret    

00800c98 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800c98:	55                   	push   %ebp
  800c99:	89 e5                	mov    %esp,%ebp
  800c9b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800c9e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ca5:	eb 09                	jmp    800cb0 <strnlen+0x18>
		n++;
  800ca7:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800caa:	ff 45 08             	incl   0x8(%ebp)
  800cad:	ff 4d 0c             	decl   0xc(%ebp)
  800cb0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cb4:	74 09                	je     800cbf <strnlen+0x27>
  800cb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb9:	8a 00                	mov    (%eax),%al
  800cbb:	84 c0                	test   %al,%al
  800cbd:	75 e8                	jne    800ca7 <strnlen+0xf>
		n++;
	return n;
  800cbf:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800cc2:	c9                   	leave  
  800cc3:	c3                   	ret    

00800cc4 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800cc4:	55                   	push   %ebp
  800cc5:	89 e5                	mov    %esp,%ebp
  800cc7:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800cca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800cd0:	90                   	nop
  800cd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd4:	8d 50 01             	lea    0x1(%eax),%edx
  800cd7:	89 55 08             	mov    %edx,0x8(%ebp)
  800cda:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cdd:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ce0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ce3:	8a 12                	mov    (%edx),%dl
  800ce5:	88 10                	mov    %dl,(%eax)
  800ce7:	8a 00                	mov    (%eax),%al
  800ce9:	84 c0                	test   %al,%al
  800ceb:	75 e4                	jne    800cd1 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800ced:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800cf0:	c9                   	leave  
  800cf1:	c3                   	ret    

00800cf2 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800cf2:	55                   	push   %ebp
  800cf3:	89 e5                	mov    %esp,%ebp
  800cf5:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800cf8:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800cfe:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d05:	eb 1f                	jmp    800d26 <strncpy+0x34>
		*dst++ = *src;
  800d07:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0a:	8d 50 01             	lea    0x1(%eax),%edx
  800d0d:	89 55 08             	mov    %edx,0x8(%ebp)
  800d10:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d13:	8a 12                	mov    (%edx),%dl
  800d15:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d17:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d1a:	8a 00                	mov    (%eax),%al
  800d1c:	84 c0                	test   %al,%al
  800d1e:	74 03                	je     800d23 <strncpy+0x31>
			src++;
  800d20:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800d23:	ff 45 fc             	incl   -0x4(%ebp)
  800d26:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d29:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d2c:	72 d9                	jb     800d07 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800d2e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800d31:	c9                   	leave  
  800d32:	c3                   	ret    

00800d33 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800d33:	55                   	push   %ebp
  800d34:	89 e5                	mov    %esp,%ebp
  800d36:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800d39:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800d3f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d43:	74 30                	je     800d75 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800d45:	eb 16                	jmp    800d5d <strlcpy+0x2a>
			*dst++ = *src++;
  800d47:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4a:	8d 50 01             	lea    0x1(%eax),%edx
  800d4d:	89 55 08             	mov    %edx,0x8(%ebp)
  800d50:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d53:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d56:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d59:	8a 12                	mov    (%edx),%dl
  800d5b:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800d5d:	ff 4d 10             	decl   0x10(%ebp)
  800d60:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d64:	74 09                	je     800d6f <strlcpy+0x3c>
  800d66:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d69:	8a 00                	mov    (%eax),%al
  800d6b:	84 c0                	test   %al,%al
  800d6d:	75 d8                	jne    800d47 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800d6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d72:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800d75:	8b 55 08             	mov    0x8(%ebp),%edx
  800d78:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d7b:	29 c2                	sub    %eax,%edx
  800d7d:	89 d0                	mov    %edx,%eax
}
  800d7f:	c9                   	leave  
  800d80:	c3                   	ret    

00800d81 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800d81:	55                   	push   %ebp
  800d82:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800d84:	eb 06                	jmp    800d8c <strcmp+0xb>
		p++, q++;
  800d86:	ff 45 08             	incl   0x8(%ebp)
  800d89:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800d8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8f:	8a 00                	mov    (%eax),%al
  800d91:	84 c0                	test   %al,%al
  800d93:	74 0e                	je     800da3 <strcmp+0x22>
  800d95:	8b 45 08             	mov    0x8(%ebp),%eax
  800d98:	8a 10                	mov    (%eax),%dl
  800d9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d9d:	8a 00                	mov    (%eax),%al
  800d9f:	38 c2                	cmp    %al,%dl
  800da1:	74 e3                	je     800d86 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800da3:	8b 45 08             	mov    0x8(%ebp),%eax
  800da6:	8a 00                	mov    (%eax),%al
  800da8:	0f b6 d0             	movzbl %al,%edx
  800dab:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dae:	8a 00                	mov    (%eax),%al
  800db0:	0f b6 c0             	movzbl %al,%eax
  800db3:	29 c2                	sub    %eax,%edx
  800db5:	89 d0                	mov    %edx,%eax
}
  800db7:	5d                   	pop    %ebp
  800db8:	c3                   	ret    

00800db9 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800db9:	55                   	push   %ebp
  800dba:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800dbc:	eb 09                	jmp    800dc7 <strncmp+0xe>
		n--, p++, q++;
  800dbe:	ff 4d 10             	decl   0x10(%ebp)
  800dc1:	ff 45 08             	incl   0x8(%ebp)
  800dc4:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800dc7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dcb:	74 17                	je     800de4 <strncmp+0x2b>
  800dcd:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd0:	8a 00                	mov    (%eax),%al
  800dd2:	84 c0                	test   %al,%al
  800dd4:	74 0e                	je     800de4 <strncmp+0x2b>
  800dd6:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd9:	8a 10                	mov    (%eax),%dl
  800ddb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dde:	8a 00                	mov    (%eax),%al
  800de0:	38 c2                	cmp    %al,%dl
  800de2:	74 da                	je     800dbe <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800de4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800de8:	75 07                	jne    800df1 <strncmp+0x38>
		return 0;
  800dea:	b8 00 00 00 00       	mov    $0x0,%eax
  800def:	eb 14                	jmp    800e05 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800df1:	8b 45 08             	mov    0x8(%ebp),%eax
  800df4:	8a 00                	mov    (%eax),%al
  800df6:	0f b6 d0             	movzbl %al,%edx
  800df9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dfc:	8a 00                	mov    (%eax),%al
  800dfe:	0f b6 c0             	movzbl %al,%eax
  800e01:	29 c2                	sub    %eax,%edx
  800e03:	89 d0                	mov    %edx,%eax
}
  800e05:	5d                   	pop    %ebp
  800e06:	c3                   	ret    

00800e07 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e07:	55                   	push   %ebp
  800e08:	89 e5                	mov    %esp,%ebp
  800e0a:	83 ec 04             	sub    $0x4,%esp
  800e0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e10:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e13:	eb 12                	jmp    800e27 <strchr+0x20>
		if (*s == c)
  800e15:	8b 45 08             	mov    0x8(%ebp),%eax
  800e18:	8a 00                	mov    (%eax),%al
  800e1a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e1d:	75 05                	jne    800e24 <strchr+0x1d>
			return (char *) s;
  800e1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e22:	eb 11                	jmp    800e35 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800e24:	ff 45 08             	incl   0x8(%ebp)
  800e27:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2a:	8a 00                	mov    (%eax),%al
  800e2c:	84 c0                	test   %al,%al
  800e2e:	75 e5                	jne    800e15 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800e30:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e35:	c9                   	leave  
  800e36:	c3                   	ret    

00800e37 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800e37:	55                   	push   %ebp
  800e38:	89 e5                	mov    %esp,%ebp
  800e3a:	83 ec 04             	sub    $0x4,%esp
  800e3d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e40:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e43:	eb 0d                	jmp    800e52 <strfind+0x1b>
		if (*s == c)
  800e45:	8b 45 08             	mov    0x8(%ebp),%eax
  800e48:	8a 00                	mov    (%eax),%al
  800e4a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e4d:	74 0e                	je     800e5d <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800e4f:	ff 45 08             	incl   0x8(%ebp)
  800e52:	8b 45 08             	mov    0x8(%ebp),%eax
  800e55:	8a 00                	mov    (%eax),%al
  800e57:	84 c0                	test   %al,%al
  800e59:	75 ea                	jne    800e45 <strfind+0xe>
  800e5b:	eb 01                	jmp    800e5e <strfind+0x27>
		if (*s == c)
			break;
  800e5d:	90                   	nop
	return (char *) s;
  800e5e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e61:	c9                   	leave  
  800e62:	c3                   	ret    

00800e63 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800e63:	55                   	push   %ebp
  800e64:	89 e5                	mov    %esp,%ebp
  800e66:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800e69:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800e6f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800e73:	76 63                	jbe    800ed8 <memset+0x75>
		uint64 data_block = c;
  800e75:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e78:	99                   	cltd   
  800e79:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e7c:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800e7f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e82:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e85:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800e89:	c1 e0 08             	shl    $0x8,%eax
  800e8c:	09 45 f0             	or     %eax,-0x10(%ebp)
  800e8f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800e92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e95:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e98:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800e9c:	c1 e0 10             	shl    $0x10,%eax
  800e9f:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ea2:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800ea5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ea8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800eab:	89 c2                	mov    %eax,%edx
  800ead:	b8 00 00 00 00       	mov    $0x0,%eax
  800eb2:	09 45 f0             	or     %eax,-0x10(%ebp)
  800eb5:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800eb8:	eb 18                	jmp    800ed2 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800eba:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800ebd:	8d 41 08             	lea    0x8(%ecx),%eax
  800ec0:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800ec3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ec6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ec9:	89 01                	mov    %eax,(%ecx)
  800ecb:	89 51 04             	mov    %edx,0x4(%ecx)
  800ece:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800ed2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ed6:	77 e2                	ja     800eba <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800ed8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800edc:	74 23                	je     800f01 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800ede:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ee1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800ee4:	eb 0e                	jmp    800ef4 <memset+0x91>
			*p8++ = (uint8)c;
  800ee6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ee9:	8d 50 01             	lea    0x1(%eax),%edx
  800eec:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800eef:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ef2:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800ef4:	8b 45 10             	mov    0x10(%ebp),%eax
  800ef7:	8d 50 ff             	lea    -0x1(%eax),%edx
  800efa:	89 55 10             	mov    %edx,0x10(%ebp)
  800efd:	85 c0                	test   %eax,%eax
  800eff:	75 e5                	jne    800ee6 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f01:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f04:	c9                   	leave  
  800f05:	c3                   	ret    

00800f06 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f06:	55                   	push   %ebp
  800f07:	89 e5                	mov    %esp,%ebp
  800f09:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f0c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f0f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f12:	8b 45 08             	mov    0x8(%ebp),%eax
  800f15:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f18:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f1c:	76 24                	jbe    800f42 <memcpy+0x3c>
		while(n >= 8){
  800f1e:	eb 1c                	jmp    800f3c <memcpy+0x36>
			*d64 = *s64;
  800f20:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f23:	8b 50 04             	mov    0x4(%eax),%edx
  800f26:	8b 00                	mov    (%eax),%eax
  800f28:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f2b:	89 01                	mov    %eax,(%ecx)
  800f2d:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800f30:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800f34:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800f38:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800f3c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f40:	77 de                	ja     800f20 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800f42:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f46:	74 31                	je     800f79 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800f48:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f4b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800f4e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f51:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800f54:	eb 16                	jmp    800f6c <memcpy+0x66>
			*d8++ = *s8++;
  800f56:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f59:	8d 50 01             	lea    0x1(%eax),%edx
  800f5c:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800f5f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f62:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f65:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800f68:	8a 12                	mov    (%edx),%dl
  800f6a:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800f6c:	8b 45 10             	mov    0x10(%ebp),%eax
  800f6f:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f72:	89 55 10             	mov    %edx,0x10(%ebp)
  800f75:	85 c0                	test   %eax,%eax
  800f77:	75 dd                	jne    800f56 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800f79:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f7c:	c9                   	leave  
  800f7d:	c3                   	ret    

00800f7e <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800f7e:	55                   	push   %ebp
  800f7f:	89 e5                	mov    %esp,%ebp
  800f81:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800f84:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f87:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800f8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800f90:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f93:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800f96:	73 50                	jae    800fe8 <memmove+0x6a>
  800f98:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800f9b:	8b 45 10             	mov    0x10(%ebp),%eax
  800f9e:	01 d0                	add    %edx,%eax
  800fa0:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800fa3:	76 43                	jbe    800fe8 <memmove+0x6a>
		s += n;
  800fa5:	8b 45 10             	mov    0x10(%ebp),%eax
  800fa8:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800fab:	8b 45 10             	mov    0x10(%ebp),%eax
  800fae:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fb1:	eb 10                	jmp    800fc3 <memmove+0x45>
			*--d = *--s;
  800fb3:	ff 4d f8             	decl   -0x8(%ebp)
  800fb6:	ff 4d fc             	decl   -0x4(%ebp)
  800fb9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fbc:	8a 10                	mov    (%eax),%dl
  800fbe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fc1:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800fc3:	8b 45 10             	mov    0x10(%ebp),%eax
  800fc6:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fc9:	89 55 10             	mov    %edx,0x10(%ebp)
  800fcc:	85 c0                	test   %eax,%eax
  800fce:	75 e3                	jne    800fb3 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800fd0:	eb 23                	jmp    800ff5 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800fd2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fd5:	8d 50 01             	lea    0x1(%eax),%edx
  800fd8:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fdb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800fde:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fe1:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800fe4:	8a 12                	mov    (%edx),%dl
  800fe6:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800fe8:	8b 45 10             	mov    0x10(%ebp),%eax
  800feb:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fee:	89 55 10             	mov    %edx,0x10(%ebp)
  800ff1:	85 c0                	test   %eax,%eax
  800ff3:	75 dd                	jne    800fd2 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800ff5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ff8:	c9                   	leave  
  800ff9:	c3                   	ret    

00800ffa <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800ffa:	55                   	push   %ebp
  800ffb:	89 e5                	mov    %esp,%ebp
  800ffd:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801000:	8b 45 08             	mov    0x8(%ebp),%eax
  801003:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801006:	8b 45 0c             	mov    0xc(%ebp),%eax
  801009:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80100c:	eb 2a                	jmp    801038 <memcmp+0x3e>
		if (*s1 != *s2)
  80100e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801011:	8a 10                	mov    (%eax),%dl
  801013:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801016:	8a 00                	mov    (%eax),%al
  801018:	38 c2                	cmp    %al,%dl
  80101a:	74 16                	je     801032 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80101c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80101f:	8a 00                	mov    (%eax),%al
  801021:	0f b6 d0             	movzbl %al,%edx
  801024:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801027:	8a 00                	mov    (%eax),%al
  801029:	0f b6 c0             	movzbl %al,%eax
  80102c:	29 c2                	sub    %eax,%edx
  80102e:	89 d0                	mov    %edx,%eax
  801030:	eb 18                	jmp    80104a <memcmp+0x50>
		s1++, s2++;
  801032:	ff 45 fc             	incl   -0x4(%ebp)
  801035:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801038:	8b 45 10             	mov    0x10(%ebp),%eax
  80103b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80103e:	89 55 10             	mov    %edx,0x10(%ebp)
  801041:	85 c0                	test   %eax,%eax
  801043:	75 c9                	jne    80100e <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801045:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80104a:	c9                   	leave  
  80104b:	c3                   	ret    

0080104c <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80104c:	55                   	push   %ebp
  80104d:	89 e5                	mov    %esp,%ebp
  80104f:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801052:	8b 55 08             	mov    0x8(%ebp),%edx
  801055:	8b 45 10             	mov    0x10(%ebp),%eax
  801058:	01 d0                	add    %edx,%eax
  80105a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80105d:	eb 15                	jmp    801074 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80105f:	8b 45 08             	mov    0x8(%ebp),%eax
  801062:	8a 00                	mov    (%eax),%al
  801064:	0f b6 d0             	movzbl %al,%edx
  801067:	8b 45 0c             	mov    0xc(%ebp),%eax
  80106a:	0f b6 c0             	movzbl %al,%eax
  80106d:	39 c2                	cmp    %eax,%edx
  80106f:	74 0d                	je     80107e <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801071:	ff 45 08             	incl   0x8(%ebp)
  801074:	8b 45 08             	mov    0x8(%ebp),%eax
  801077:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80107a:	72 e3                	jb     80105f <memfind+0x13>
  80107c:	eb 01                	jmp    80107f <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80107e:	90                   	nop
	return (void *) s;
  80107f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801082:	c9                   	leave  
  801083:	c3                   	ret    

00801084 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801084:	55                   	push   %ebp
  801085:	89 e5                	mov    %esp,%ebp
  801087:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80108a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801091:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801098:	eb 03                	jmp    80109d <strtol+0x19>
		s++;
  80109a:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80109d:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a0:	8a 00                	mov    (%eax),%al
  8010a2:	3c 20                	cmp    $0x20,%al
  8010a4:	74 f4                	je     80109a <strtol+0x16>
  8010a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a9:	8a 00                	mov    (%eax),%al
  8010ab:	3c 09                	cmp    $0x9,%al
  8010ad:	74 eb                	je     80109a <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8010af:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b2:	8a 00                	mov    (%eax),%al
  8010b4:	3c 2b                	cmp    $0x2b,%al
  8010b6:	75 05                	jne    8010bd <strtol+0x39>
		s++;
  8010b8:	ff 45 08             	incl   0x8(%ebp)
  8010bb:	eb 13                	jmp    8010d0 <strtol+0x4c>
	else if (*s == '-')
  8010bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c0:	8a 00                	mov    (%eax),%al
  8010c2:	3c 2d                	cmp    $0x2d,%al
  8010c4:	75 0a                	jne    8010d0 <strtol+0x4c>
		s++, neg = 1;
  8010c6:	ff 45 08             	incl   0x8(%ebp)
  8010c9:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8010d0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010d4:	74 06                	je     8010dc <strtol+0x58>
  8010d6:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8010da:	75 20                	jne    8010fc <strtol+0x78>
  8010dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8010df:	8a 00                	mov    (%eax),%al
  8010e1:	3c 30                	cmp    $0x30,%al
  8010e3:	75 17                	jne    8010fc <strtol+0x78>
  8010e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e8:	40                   	inc    %eax
  8010e9:	8a 00                	mov    (%eax),%al
  8010eb:	3c 78                	cmp    $0x78,%al
  8010ed:	75 0d                	jne    8010fc <strtol+0x78>
		s += 2, base = 16;
  8010ef:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8010f3:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8010fa:	eb 28                	jmp    801124 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8010fc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801100:	75 15                	jne    801117 <strtol+0x93>
  801102:	8b 45 08             	mov    0x8(%ebp),%eax
  801105:	8a 00                	mov    (%eax),%al
  801107:	3c 30                	cmp    $0x30,%al
  801109:	75 0c                	jne    801117 <strtol+0x93>
		s++, base = 8;
  80110b:	ff 45 08             	incl   0x8(%ebp)
  80110e:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801115:	eb 0d                	jmp    801124 <strtol+0xa0>
	else if (base == 0)
  801117:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80111b:	75 07                	jne    801124 <strtol+0xa0>
		base = 10;
  80111d:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801124:	8b 45 08             	mov    0x8(%ebp),%eax
  801127:	8a 00                	mov    (%eax),%al
  801129:	3c 2f                	cmp    $0x2f,%al
  80112b:	7e 19                	jle    801146 <strtol+0xc2>
  80112d:	8b 45 08             	mov    0x8(%ebp),%eax
  801130:	8a 00                	mov    (%eax),%al
  801132:	3c 39                	cmp    $0x39,%al
  801134:	7f 10                	jg     801146 <strtol+0xc2>
			dig = *s - '0';
  801136:	8b 45 08             	mov    0x8(%ebp),%eax
  801139:	8a 00                	mov    (%eax),%al
  80113b:	0f be c0             	movsbl %al,%eax
  80113e:	83 e8 30             	sub    $0x30,%eax
  801141:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801144:	eb 42                	jmp    801188 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801146:	8b 45 08             	mov    0x8(%ebp),%eax
  801149:	8a 00                	mov    (%eax),%al
  80114b:	3c 60                	cmp    $0x60,%al
  80114d:	7e 19                	jle    801168 <strtol+0xe4>
  80114f:	8b 45 08             	mov    0x8(%ebp),%eax
  801152:	8a 00                	mov    (%eax),%al
  801154:	3c 7a                	cmp    $0x7a,%al
  801156:	7f 10                	jg     801168 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801158:	8b 45 08             	mov    0x8(%ebp),%eax
  80115b:	8a 00                	mov    (%eax),%al
  80115d:	0f be c0             	movsbl %al,%eax
  801160:	83 e8 57             	sub    $0x57,%eax
  801163:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801166:	eb 20                	jmp    801188 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801168:	8b 45 08             	mov    0x8(%ebp),%eax
  80116b:	8a 00                	mov    (%eax),%al
  80116d:	3c 40                	cmp    $0x40,%al
  80116f:	7e 39                	jle    8011aa <strtol+0x126>
  801171:	8b 45 08             	mov    0x8(%ebp),%eax
  801174:	8a 00                	mov    (%eax),%al
  801176:	3c 5a                	cmp    $0x5a,%al
  801178:	7f 30                	jg     8011aa <strtol+0x126>
			dig = *s - 'A' + 10;
  80117a:	8b 45 08             	mov    0x8(%ebp),%eax
  80117d:	8a 00                	mov    (%eax),%al
  80117f:	0f be c0             	movsbl %al,%eax
  801182:	83 e8 37             	sub    $0x37,%eax
  801185:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801188:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80118b:	3b 45 10             	cmp    0x10(%ebp),%eax
  80118e:	7d 19                	jge    8011a9 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801190:	ff 45 08             	incl   0x8(%ebp)
  801193:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801196:	0f af 45 10          	imul   0x10(%ebp),%eax
  80119a:	89 c2                	mov    %eax,%edx
  80119c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80119f:	01 d0                	add    %edx,%eax
  8011a1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8011a4:	e9 7b ff ff ff       	jmp    801124 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8011a9:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8011aa:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011ae:	74 08                	je     8011b8 <strtol+0x134>
		*endptr = (char *) s;
  8011b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011b3:	8b 55 08             	mov    0x8(%ebp),%edx
  8011b6:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8011b8:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8011bc:	74 07                	je     8011c5 <strtol+0x141>
  8011be:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011c1:	f7 d8                	neg    %eax
  8011c3:	eb 03                	jmp    8011c8 <strtol+0x144>
  8011c5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8011c8:	c9                   	leave  
  8011c9:	c3                   	ret    

008011ca <ltostr>:

void
ltostr(long value, char *str)
{
  8011ca:	55                   	push   %ebp
  8011cb:	89 e5                	mov    %esp,%ebp
  8011cd:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8011d0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8011d7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8011de:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8011e2:	79 13                	jns    8011f7 <ltostr+0x2d>
	{
		neg = 1;
  8011e4:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8011eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011ee:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8011f1:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8011f4:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8011f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fa:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8011ff:	99                   	cltd   
  801200:	f7 f9                	idiv   %ecx
  801202:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801205:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801208:	8d 50 01             	lea    0x1(%eax),%edx
  80120b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80120e:	89 c2                	mov    %eax,%edx
  801210:	8b 45 0c             	mov    0xc(%ebp),%eax
  801213:	01 d0                	add    %edx,%eax
  801215:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801218:	83 c2 30             	add    $0x30,%edx
  80121b:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80121d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801220:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801225:	f7 e9                	imul   %ecx
  801227:	c1 fa 02             	sar    $0x2,%edx
  80122a:	89 c8                	mov    %ecx,%eax
  80122c:	c1 f8 1f             	sar    $0x1f,%eax
  80122f:	29 c2                	sub    %eax,%edx
  801231:	89 d0                	mov    %edx,%eax
  801233:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801236:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80123a:	75 bb                	jne    8011f7 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80123c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801243:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801246:	48                   	dec    %eax
  801247:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80124a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80124e:	74 3d                	je     80128d <ltostr+0xc3>
		start = 1 ;
  801250:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801257:	eb 34                	jmp    80128d <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801259:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80125c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80125f:	01 d0                	add    %edx,%eax
  801261:	8a 00                	mov    (%eax),%al
  801263:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801266:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801269:	8b 45 0c             	mov    0xc(%ebp),%eax
  80126c:	01 c2                	add    %eax,%edx
  80126e:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801271:	8b 45 0c             	mov    0xc(%ebp),%eax
  801274:	01 c8                	add    %ecx,%eax
  801276:	8a 00                	mov    (%eax),%al
  801278:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80127a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80127d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801280:	01 c2                	add    %eax,%edx
  801282:	8a 45 eb             	mov    -0x15(%ebp),%al
  801285:	88 02                	mov    %al,(%edx)
		start++ ;
  801287:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80128a:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80128d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801290:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801293:	7c c4                	jl     801259 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801295:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801298:	8b 45 0c             	mov    0xc(%ebp),%eax
  80129b:	01 d0                	add    %edx,%eax
  80129d:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8012a0:	90                   	nop
  8012a1:	c9                   	leave  
  8012a2:	c3                   	ret    

008012a3 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8012a3:	55                   	push   %ebp
  8012a4:	89 e5                	mov    %esp,%ebp
  8012a6:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8012a9:	ff 75 08             	pushl  0x8(%ebp)
  8012ac:	e8 c4 f9 ff ff       	call   800c75 <strlen>
  8012b1:	83 c4 04             	add    $0x4,%esp
  8012b4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8012b7:	ff 75 0c             	pushl  0xc(%ebp)
  8012ba:	e8 b6 f9 ff ff       	call   800c75 <strlen>
  8012bf:	83 c4 04             	add    $0x4,%esp
  8012c2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8012c5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8012cc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012d3:	eb 17                	jmp    8012ec <strcconcat+0x49>
		final[s] = str1[s] ;
  8012d5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8012db:	01 c2                	add    %eax,%edx
  8012dd:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e3:	01 c8                	add    %ecx,%eax
  8012e5:	8a 00                	mov    (%eax),%al
  8012e7:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8012e9:	ff 45 fc             	incl   -0x4(%ebp)
  8012ec:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012ef:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8012f2:	7c e1                	jl     8012d5 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8012f4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8012fb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801302:	eb 1f                	jmp    801323 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801304:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801307:	8d 50 01             	lea    0x1(%eax),%edx
  80130a:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80130d:	89 c2                	mov    %eax,%edx
  80130f:	8b 45 10             	mov    0x10(%ebp),%eax
  801312:	01 c2                	add    %eax,%edx
  801314:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801317:	8b 45 0c             	mov    0xc(%ebp),%eax
  80131a:	01 c8                	add    %ecx,%eax
  80131c:	8a 00                	mov    (%eax),%al
  80131e:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801320:	ff 45 f8             	incl   -0x8(%ebp)
  801323:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801326:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801329:	7c d9                	jl     801304 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80132b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80132e:	8b 45 10             	mov    0x10(%ebp),%eax
  801331:	01 d0                	add    %edx,%eax
  801333:	c6 00 00             	movb   $0x0,(%eax)
}
  801336:	90                   	nop
  801337:	c9                   	leave  
  801338:	c3                   	ret    

00801339 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801339:	55                   	push   %ebp
  80133a:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80133c:	8b 45 14             	mov    0x14(%ebp),%eax
  80133f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801345:	8b 45 14             	mov    0x14(%ebp),%eax
  801348:	8b 00                	mov    (%eax),%eax
  80134a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801351:	8b 45 10             	mov    0x10(%ebp),%eax
  801354:	01 d0                	add    %edx,%eax
  801356:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80135c:	eb 0c                	jmp    80136a <strsplit+0x31>
			*string++ = 0;
  80135e:	8b 45 08             	mov    0x8(%ebp),%eax
  801361:	8d 50 01             	lea    0x1(%eax),%edx
  801364:	89 55 08             	mov    %edx,0x8(%ebp)
  801367:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80136a:	8b 45 08             	mov    0x8(%ebp),%eax
  80136d:	8a 00                	mov    (%eax),%al
  80136f:	84 c0                	test   %al,%al
  801371:	74 18                	je     80138b <strsplit+0x52>
  801373:	8b 45 08             	mov    0x8(%ebp),%eax
  801376:	8a 00                	mov    (%eax),%al
  801378:	0f be c0             	movsbl %al,%eax
  80137b:	50                   	push   %eax
  80137c:	ff 75 0c             	pushl  0xc(%ebp)
  80137f:	e8 83 fa ff ff       	call   800e07 <strchr>
  801384:	83 c4 08             	add    $0x8,%esp
  801387:	85 c0                	test   %eax,%eax
  801389:	75 d3                	jne    80135e <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80138b:	8b 45 08             	mov    0x8(%ebp),%eax
  80138e:	8a 00                	mov    (%eax),%al
  801390:	84 c0                	test   %al,%al
  801392:	74 5a                	je     8013ee <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801394:	8b 45 14             	mov    0x14(%ebp),%eax
  801397:	8b 00                	mov    (%eax),%eax
  801399:	83 f8 0f             	cmp    $0xf,%eax
  80139c:	75 07                	jne    8013a5 <strsplit+0x6c>
		{
			return 0;
  80139e:	b8 00 00 00 00       	mov    $0x0,%eax
  8013a3:	eb 66                	jmp    80140b <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8013a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8013a8:	8b 00                	mov    (%eax),%eax
  8013aa:	8d 48 01             	lea    0x1(%eax),%ecx
  8013ad:	8b 55 14             	mov    0x14(%ebp),%edx
  8013b0:	89 0a                	mov    %ecx,(%edx)
  8013b2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013b9:	8b 45 10             	mov    0x10(%ebp),%eax
  8013bc:	01 c2                	add    %eax,%edx
  8013be:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c1:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8013c3:	eb 03                	jmp    8013c8 <strsplit+0x8f>
			string++;
  8013c5:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8013c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cb:	8a 00                	mov    (%eax),%al
  8013cd:	84 c0                	test   %al,%al
  8013cf:	74 8b                	je     80135c <strsplit+0x23>
  8013d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d4:	8a 00                	mov    (%eax),%al
  8013d6:	0f be c0             	movsbl %al,%eax
  8013d9:	50                   	push   %eax
  8013da:	ff 75 0c             	pushl  0xc(%ebp)
  8013dd:	e8 25 fa ff ff       	call   800e07 <strchr>
  8013e2:	83 c4 08             	add    $0x8,%esp
  8013e5:	85 c0                	test   %eax,%eax
  8013e7:	74 dc                	je     8013c5 <strsplit+0x8c>
			string++;
	}
  8013e9:	e9 6e ff ff ff       	jmp    80135c <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8013ee:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8013ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8013f2:	8b 00                	mov    (%eax),%eax
  8013f4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013fb:	8b 45 10             	mov    0x10(%ebp),%eax
  8013fe:	01 d0                	add    %edx,%eax
  801400:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801406:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80140b:	c9                   	leave  
  80140c:	c3                   	ret    

0080140d <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80140d:	55                   	push   %ebp
  80140e:	89 e5                	mov    %esp,%ebp
  801410:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801413:	8b 45 08             	mov    0x8(%ebp),%eax
  801416:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801419:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801420:	eb 4a                	jmp    80146c <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801422:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801425:	8b 45 08             	mov    0x8(%ebp),%eax
  801428:	01 c2                	add    %eax,%edx
  80142a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80142d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801430:	01 c8                	add    %ecx,%eax
  801432:	8a 00                	mov    (%eax),%al
  801434:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801436:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801439:	8b 45 0c             	mov    0xc(%ebp),%eax
  80143c:	01 d0                	add    %edx,%eax
  80143e:	8a 00                	mov    (%eax),%al
  801440:	3c 40                	cmp    $0x40,%al
  801442:	7e 25                	jle    801469 <str2lower+0x5c>
  801444:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801447:	8b 45 0c             	mov    0xc(%ebp),%eax
  80144a:	01 d0                	add    %edx,%eax
  80144c:	8a 00                	mov    (%eax),%al
  80144e:	3c 5a                	cmp    $0x5a,%al
  801450:	7f 17                	jg     801469 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801452:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801455:	8b 45 08             	mov    0x8(%ebp),%eax
  801458:	01 d0                	add    %edx,%eax
  80145a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80145d:	8b 55 08             	mov    0x8(%ebp),%edx
  801460:	01 ca                	add    %ecx,%edx
  801462:	8a 12                	mov    (%edx),%dl
  801464:	83 c2 20             	add    $0x20,%edx
  801467:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801469:	ff 45 fc             	incl   -0x4(%ebp)
  80146c:	ff 75 0c             	pushl  0xc(%ebp)
  80146f:	e8 01 f8 ff ff       	call   800c75 <strlen>
  801474:	83 c4 04             	add    $0x4,%esp
  801477:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80147a:	7f a6                	jg     801422 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80147c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80147f:	c9                   	leave  
  801480:	c3                   	ret    

00801481 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801481:	55                   	push   %ebp
  801482:	89 e5                	mov    %esp,%ebp
  801484:	57                   	push   %edi
  801485:	56                   	push   %esi
  801486:	53                   	push   %ebx
  801487:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80148a:	8b 45 08             	mov    0x8(%ebp),%eax
  80148d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801490:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801493:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801496:	8b 7d 18             	mov    0x18(%ebp),%edi
  801499:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80149c:	cd 30                	int    $0x30
  80149e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8014a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8014a4:	83 c4 10             	add    $0x10,%esp
  8014a7:	5b                   	pop    %ebx
  8014a8:	5e                   	pop    %esi
  8014a9:	5f                   	pop    %edi
  8014aa:	5d                   	pop    %ebp
  8014ab:	c3                   	ret    

008014ac <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8014ac:	55                   	push   %ebp
  8014ad:	89 e5                	mov    %esp,%ebp
  8014af:	83 ec 04             	sub    $0x4,%esp
  8014b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8014b5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8014b8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8014bb:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c2:	6a 00                	push   $0x0
  8014c4:	51                   	push   %ecx
  8014c5:	52                   	push   %edx
  8014c6:	ff 75 0c             	pushl  0xc(%ebp)
  8014c9:	50                   	push   %eax
  8014ca:	6a 00                	push   $0x0
  8014cc:	e8 b0 ff ff ff       	call   801481 <syscall>
  8014d1:	83 c4 18             	add    $0x18,%esp
}
  8014d4:	90                   	nop
  8014d5:	c9                   	leave  
  8014d6:	c3                   	ret    

008014d7 <sys_cgetc>:

int
sys_cgetc(void)
{
  8014d7:	55                   	push   %ebp
  8014d8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8014da:	6a 00                	push   $0x0
  8014dc:	6a 00                	push   $0x0
  8014de:	6a 00                	push   $0x0
  8014e0:	6a 00                	push   $0x0
  8014e2:	6a 00                	push   $0x0
  8014e4:	6a 02                	push   $0x2
  8014e6:	e8 96 ff ff ff       	call   801481 <syscall>
  8014eb:	83 c4 18             	add    $0x18,%esp
}
  8014ee:	c9                   	leave  
  8014ef:	c3                   	ret    

008014f0 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8014f0:	55                   	push   %ebp
  8014f1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8014f3:	6a 00                	push   $0x0
  8014f5:	6a 00                	push   $0x0
  8014f7:	6a 00                	push   $0x0
  8014f9:	6a 00                	push   $0x0
  8014fb:	6a 00                	push   $0x0
  8014fd:	6a 03                	push   $0x3
  8014ff:	e8 7d ff ff ff       	call   801481 <syscall>
  801504:	83 c4 18             	add    $0x18,%esp
}
  801507:	90                   	nop
  801508:	c9                   	leave  
  801509:	c3                   	ret    

0080150a <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80150a:	55                   	push   %ebp
  80150b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80150d:	6a 00                	push   $0x0
  80150f:	6a 00                	push   $0x0
  801511:	6a 00                	push   $0x0
  801513:	6a 00                	push   $0x0
  801515:	6a 00                	push   $0x0
  801517:	6a 04                	push   $0x4
  801519:	e8 63 ff ff ff       	call   801481 <syscall>
  80151e:	83 c4 18             	add    $0x18,%esp
}
  801521:	90                   	nop
  801522:	c9                   	leave  
  801523:	c3                   	ret    

00801524 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801524:	55                   	push   %ebp
  801525:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801527:	8b 55 0c             	mov    0xc(%ebp),%edx
  80152a:	8b 45 08             	mov    0x8(%ebp),%eax
  80152d:	6a 00                	push   $0x0
  80152f:	6a 00                	push   $0x0
  801531:	6a 00                	push   $0x0
  801533:	52                   	push   %edx
  801534:	50                   	push   %eax
  801535:	6a 08                	push   $0x8
  801537:	e8 45 ff ff ff       	call   801481 <syscall>
  80153c:	83 c4 18             	add    $0x18,%esp
}
  80153f:	c9                   	leave  
  801540:	c3                   	ret    

00801541 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801541:	55                   	push   %ebp
  801542:	89 e5                	mov    %esp,%ebp
  801544:	56                   	push   %esi
  801545:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801546:	8b 75 18             	mov    0x18(%ebp),%esi
  801549:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80154c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80154f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801552:	8b 45 08             	mov    0x8(%ebp),%eax
  801555:	56                   	push   %esi
  801556:	53                   	push   %ebx
  801557:	51                   	push   %ecx
  801558:	52                   	push   %edx
  801559:	50                   	push   %eax
  80155a:	6a 09                	push   $0x9
  80155c:	e8 20 ff ff ff       	call   801481 <syscall>
  801561:	83 c4 18             	add    $0x18,%esp
}
  801564:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801567:	5b                   	pop    %ebx
  801568:	5e                   	pop    %esi
  801569:	5d                   	pop    %ebp
  80156a:	c3                   	ret    

0080156b <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80156b:	55                   	push   %ebp
  80156c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80156e:	6a 00                	push   $0x0
  801570:	6a 00                	push   $0x0
  801572:	6a 00                	push   $0x0
  801574:	6a 00                	push   $0x0
  801576:	ff 75 08             	pushl  0x8(%ebp)
  801579:	6a 0a                	push   $0xa
  80157b:	e8 01 ff ff ff       	call   801481 <syscall>
  801580:	83 c4 18             	add    $0x18,%esp
}
  801583:	c9                   	leave  
  801584:	c3                   	ret    

00801585 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801585:	55                   	push   %ebp
  801586:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801588:	6a 00                	push   $0x0
  80158a:	6a 00                	push   $0x0
  80158c:	6a 00                	push   $0x0
  80158e:	ff 75 0c             	pushl  0xc(%ebp)
  801591:	ff 75 08             	pushl  0x8(%ebp)
  801594:	6a 0b                	push   $0xb
  801596:	e8 e6 fe ff ff       	call   801481 <syscall>
  80159b:	83 c4 18             	add    $0x18,%esp
}
  80159e:	c9                   	leave  
  80159f:	c3                   	ret    

008015a0 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8015a0:	55                   	push   %ebp
  8015a1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8015a3:	6a 00                	push   $0x0
  8015a5:	6a 00                	push   $0x0
  8015a7:	6a 00                	push   $0x0
  8015a9:	6a 00                	push   $0x0
  8015ab:	6a 00                	push   $0x0
  8015ad:	6a 0c                	push   $0xc
  8015af:	e8 cd fe ff ff       	call   801481 <syscall>
  8015b4:	83 c4 18             	add    $0x18,%esp
}
  8015b7:	c9                   	leave  
  8015b8:	c3                   	ret    

008015b9 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8015b9:	55                   	push   %ebp
  8015ba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8015bc:	6a 00                	push   $0x0
  8015be:	6a 00                	push   $0x0
  8015c0:	6a 00                	push   $0x0
  8015c2:	6a 00                	push   $0x0
  8015c4:	6a 00                	push   $0x0
  8015c6:	6a 0d                	push   $0xd
  8015c8:	e8 b4 fe ff ff       	call   801481 <syscall>
  8015cd:	83 c4 18             	add    $0x18,%esp
}
  8015d0:	c9                   	leave  
  8015d1:	c3                   	ret    

008015d2 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8015d2:	55                   	push   %ebp
  8015d3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8015d5:	6a 00                	push   $0x0
  8015d7:	6a 00                	push   $0x0
  8015d9:	6a 00                	push   $0x0
  8015db:	6a 00                	push   $0x0
  8015dd:	6a 00                	push   $0x0
  8015df:	6a 0e                	push   $0xe
  8015e1:	e8 9b fe ff ff       	call   801481 <syscall>
  8015e6:	83 c4 18             	add    $0x18,%esp
}
  8015e9:	c9                   	leave  
  8015ea:	c3                   	ret    

008015eb <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8015eb:	55                   	push   %ebp
  8015ec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8015ee:	6a 00                	push   $0x0
  8015f0:	6a 00                	push   $0x0
  8015f2:	6a 00                	push   $0x0
  8015f4:	6a 00                	push   $0x0
  8015f6:	6a 00                	push   $0x0
  8015f8:	6a 0f                	push   $0xf
  8015fa:	e8 82 fe ff ff       	call   801481 <syscall>
  8015ff:	83 c4 18             	add    $0x18,%esp
}
  801602:	c9                   	leave  
  801603:	c3                   	ret    

00801604 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801604:	55                   	push   %ebp
  801605:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801607:	6a 00                	push   $0x0
  801609:	6a 00                	push   $0x0
  80160b:	6a 00                	push   $0x0
  80160d:	6a 00                	push   $0x0
  80160f:	ff 75 08             	pushl  0x8(%ebp)
  801612:	6a 10                	push   $0x10
  801614:	e8 68 fe ff ff       	call   801481 <syscall>
  801619:	83 c4 18             	add    $0x18,%esp
}
  80161c:	c9                   	leave  
  80161d:	c3                   	ret    

0080161e <sys_scarce_memory>:

void sys_scarce_memory()
{
  80161e:	55                   	push   %ebp
  80161f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801621:	6a 00                	push   $0x0
  801623:	6a 00                	push   $0x0
  801625:	6a 00                	push   $0x0
  801627:	6a 00                	push   $0x0
  801629:	6a 00                	push   $0x0
  80162b:	6a 11                	push   $0x11
  80162d:	e8 4f fe ff ff       	call   801481 <syscall>
  801632:	83 c4 18             	add    $0x18,%esp
}
  801635:	90                   	nop
  801636:	c9                   	leave  
  801637:	c3                   	ret    

00801638 <sys_cputc>:

void
sys_cputc(const char c)
{
  801638:	55                   	push   %ebp
  801639:	89 e5                	mov    %esp,%ebp
  80163b:	83 ec 04             	sub    $0x4,%esp
  80163e:	8b 45 08             	mov    0x8(%ebp),%eax
  801641:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801644:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801648:	6a 00                	push   $0x0
  80164a:	6a 00                	push   $0x0
  80164c:	6a 00                	push   $0x0
  80164e:	6a 00                	push   $0x0
  801650:	50                   	push   %eax
  801651:	6a 01                	push   $0x1
  801653:	e8 29 fe ff ff       	call   801481 <syscall>
  801658:	83 c4 18             	add    $0x18,%esp
}
  80165b:	90                   	nop
  80165c:	c9                   	leave  
  80165d:	c3                   	ret    

0080165e <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80165e:	55                   	push   %ebp
  80165f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801661:	6a 00                	push   $0x0
  801663:	6a 00                	push   $0x0
  801665:	6a 00                	push   $0x0
  801667:	6a 00                	push   $0x0
  801669:	6a 00                	push   $0x0
  80166b:	6a 14                	push   $0x14
  80166d:	e8 0f fe ff ff       	call   801481 <syscall>
  801672:	83 c4 18             	add    $0x18,%esp
}
  801675:	90                   	nop
  801676:	c9                   	leave  
  801677:	c3                   	ret    

00801678 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801678:	55                   	push   %ebp
  801679:	89 e5                	mov    %esp,%ebp
  80167b:	83 ec 04             	sub    $0x4,%esp
  80167e:	8b 45 10             	mov    0x10(%ebp),%eax
  801681:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801684:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801687:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80168b:	8b 45 08             	mov    0x8(%ebp),%eax
  80168e:	6a 00                	push   $0x0
  801690:	51                   	push   %ecx
  801691:	52                   	push   %edx
  801692:	ff 75 0c             	pushl  0xc(%ebp)
  801695:	50                   	push   %eax
  801696:	6a 15                	push   $0x15
  801698:	e8 e4 fd ff ff       	call   801481 <syscall>
  80169d:	83 c4 18             	add    $0x18,%esp
}
  8016a0:	c9                   	leave  
  8016a1:	c3                   	ret    

008016a2 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8016a2:	55                   	push   %ebp
  8016a3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8016a5:	8b 55 10             	mov    0x10(%ebp),%edx
  8016a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ab:	6a 00                	push   $0x0
  8016ad:	6a 00                	push   $0x0
  8016af:	52                   	push   %edx
  8016b0:	50                   	push   %eax
  8016b1:	ff 75 08             	pushl  0x8(%ebp)
  8016b4:	6a 16                	push   $0x16
  8016b6:	e8 c6 fd ff ff       	call   801481 <syscall>
  8016bb:	83 c4 18             	add    $0x18,%esp
}
  8016be:	c9                   	leave  
  8016bf:	c3                   	ret    

008016c0 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8016c0:	55                   	push   %ebp
  8016c1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8016c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c9:	6a 00                	push   $0x0
  8016cb:	6a 00                	push   $0x0
  8016cd:	6a 00                	push   $0x0
  8016cf:	52                   	push   %edx
  8016d0:	50                   	push   %eax
  8016d1:	6a 17                	push   $0x17
  8016d3:	e8 a9 fd ff ff       	call   801481 <syscall>
  8016d8:	83 c4 18             	add    $0x18,%esp
}
  8016db:	c9                   	leave  
  8016dc:	c3                   	ret    

008016dd <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8016dd:	55                   	push   %ebp
  8016de:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8016e0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e6:	6a 00                	push   $0x0
  8016e8:	6a 00                	push   $0x0
  8016ea:	6a 00                	push   $0x0
  8016ec:	52                   	push   %edx
  8016ed:	50                   	push   %eax
  8016ee:	6a 18                	push   $0x18
  8016f0:	e8 8c fd ff ff       	call   801481 <syscall>
  8016f5:	83 c4 18             	add    $0x18,%esp
}
  8016f8:	c9                   	leave  
  8016f9:	c3                   	ret    

008016fa <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8016fa:	55                   	push   %ebp
  8016fb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8016fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801700:	6a 00                	push   $0x0
  801702:	ff 75 14             	pushl  0x14(%ebp)
  801705:	ff 75 10             	pushl  0x10(%ebp)
  801708:	ff 75 0c             	pushl  0xc(%ebp)
  80170b:	50                   	push   %eax
  80170c:	6a 19                	push   $0x19
  80170e:	e8 6e fd ff ff       	call   801481 <syscall>
  801713:	83 c4 18             	add    $0x18,%esp
}
  801716:	c9                   	leave  
  801717:	c3                   	ret    

00801718 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801718:	55                   	push   %ebp
  801719:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80171b:	8b 45 08             	mov    0x8(%ebp),%eax
  80171e:	6a 00                	push   $0x0
  801720:	6a 00                	push   $0x0
  801722:	6a 00                	push   $0x0
  801724:	6a 00                	push   $0x0
  801726:	50                   	push   %eax
  801727:	6a 1a                	push   $0x1a
  801729:	e8 53 fd ff ff       	call   801481 <syscall>
  80172e:	83 c4 18             	add    $0x18,%esp
}
  801731:	90                   	nop
  801732:	c9                   	leave  
  801733:	c3                   	ret    

00801734 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801734:	55                   	push   %ebp
  801735:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801737:	8b 45 08             	mov    0x8(%ebp),%eax
  80173a:	6a 00                	push   $0x0
  80173c:	6a 00                	push   $0x0
  80173e:	6a 00                	push   $0x0
  801740:	6a 00                	push   $0x0
  801742:	50                   	push   %eax
  801743:	6a 1b                	push   $0x1b
  801745:	e8 37 fd ff ff       	call   801481 <syscall>
  80174a:	83 c4 18             	add    $0x18,%esp
}
  80174d:	c9                   	leave  
  80174e:	c3                   	ret    

0080174f <sys_getenvid>:

int32 sys_getenvid(void)
{
  80174f:	55                   	push   %ebp
  801750:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801752:	6a 00                	push   $0x0
  801754:	6a 00                	push   $0x0
  801756:	6a 00                	push   $0x0
  801758:	6a 00                	push   $0x0
  80175a:	6a 00                	push   $0x0
  80175c:	6a 05                	push   $0x5
  80175e:	e8 1e fd ff ff       	call   801481 <syscall>
  801763:	83 c4 18             	add    $0x18,%esp
}
  801766:	c9                   	leave  
  801767:	c3                   	ret    

00801768 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801768:	55                   	push   %ebp
  801769:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80176b:	6a 00                	push   $0x0
  80176d:	6a 00                	push   $0x0
  80176f:	6a 00                	push   $0x0
  801771:	6a 00                	push   $0x0
  801773:	6a 00                	push   $0x0
  801775:	6a 06                	push   $0x6
  801777:	e8 05 fd ff ff       	call   801481 <syscall>
  80177c:	83 c4 18             	add    $0x18,%esp
}
  80177f:	c9                   	leave  
  801780:	c3                   	ret    

00801781 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801781:	55                   	push   %ebp
  801782:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801784:	6a 00                	push   $0x0
  801786:	6a 00                	push   $0x0
  801788:	6a 00                	push   $0x0
  80178a:	6a 00                	push   $0x0
  80178c:	6a 00                	push   $0x0
  80178e:	6a 07                	push   $0x7
  801790:	e8 ec fc ff ff       	call   801481 <syscall>
  801795:	83 c4 18             	add    $0x18,%esp
}
  801798:	c9                   	leave  
  801799:	c3                   	ret    

0080179a <sys_exit_env>:


void sys_exit_env(void)
{
  80179a:	55                   	push   %ebp
  80179b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80179d:	6a 00                	push   $0x0
  80179f:	6a 00                	push   $0x0
  8017a1:	6a 00                	push   $0x0
  8017a3:	6a 00                	push   $0x0
  8017a5:	6a 00                	push   $0x0
  8017a7:	6a 1c                	push   $0x1c
  8017a9:	e8 d3 fc ff ff       	call   801481 <syscall>
  8017ae:	83 c4 18             	add    $0x18,%esp
}
  8017b1:	90                   	nop
  8017b2:	c9                   	leave  
  8017b3:	c3                   	ret    

008017b4 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8017b4:	55                   	push   %ebp
  8017b5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8017b7:	6a 00                	push   $0x0
  8017b9:	6a 00                	push   $0x0
  8017bb:	ff 75 10             	pushl  0x10(%ebp)
  8017be:	ff 75 0c             	pushl  0xc(%ebp)
  8017c1:	ff 75 08             	pushl  0x8(%ebp)
  8017c4:	6a 13                	push   $0x13
  8017c6:	e8 b6 fc ff ff       	call   801481 <syscall>
  8017cb:	83 c4 18             	add    $0x18,%esp
	return ;
  8017ce:	90                   	nop
}
  8017cf:	c9                   	leave  
  8017d0:	c3                   	ret    

008017d1 <sys_rcr2>:
uint32 sys_rcr2()
{
  8017d1:	55                   	push   %ebp
  8017d2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8017d4:	6a 00                	push   $0x0
  8017d6:	6a 00                	push   $0x0
  8017d8:	6a 00                	push   $0x0
  8017da:	6a 00                	push   $0x0
  8017dc:	6a 00                	push   $0x0
  8017de:	6a 1e                	push   $0x1e
  8017e0:	e8 9c fc ff ff       	call   801481 <syscall>
  8017e5:	83 c4 18             	add    $0x18,%esp
}
  8017e8:	c9                   	leave  
  8017e9:	c3                   	ret    

008017ea <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8017ea:	55                   	push   %ebp
  8017eb:	89 e5                	mov    %esp,%ebp
  8017ed:	83 ec 04             	sub    $0x4,%esp
  8017f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8017f6:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8017fa:	6a 00                	push   $0x0
  8017fc:	6a 00                	push   $0x0
  8017fe:	6a 00                	push   $0x0
  801800:	6a 00                	push   $0x0
  801802:	50                   	push   %eax
  801803:	6a 1f                	push   $0x1f
  801805:	e8 77 fc ff ff       	call   801481 <syscall>
  80180a:	83 c4 18             	add    $0x18,%esp
	return ;
  80180d:	90                   	nop
}
  80180e:	c9                   	leave  
  80180f:	c3                   	ret    

00801810 <rsttst>:
void rsttst()
{
  801810:	55                   	push   %ebp
  801811:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801813:	6a 00                	push   $0x0
  801815:	6a 00                	push   $0x0
  801817:	6a 00                	push   $0x0
  801819:	6a 00                	push   $0x0
  80181b:	6a 00                	push   $0x0
  80181d:	6a 21                	push   $0x21
  80181f:	e8 5d fc ff ff       	call   801481 <syscall>
  801824:	83 c4 18             	add    $0x18,%esp
	return ;
  801827:	90                   	nop
}
  801828:	c9                   	leave  
  801829:	c3                   	ret    

0080182a <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80182a:	55                   	push   %ebp
  80182b:	89 e5                	mov    %esp,%ebp
  80182d:	83 ec 04             	sub    $0x4,%esp
  801830:	8b 45 14             	mov    0x14(%ebp),%eax
  801833:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801836:	8b 55 18             	mov    0x18(%ebp),%edx
  801839:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80183d:	52                   	push   %edx
  80183e:	50                   	push   %eax
  80183f:	ff 75 10             	pushl  0x10(%ebp)
  801842:	ff 75 0c             	pushl  0xc(%ebp)
  801845:	ff 75 08             	pushl  0x8(%ebp)
  801848:	6a 20                	push   $0x20
  80184a:	e8 32 fc ff ff       	call   801481 <syscall>
  80184f:	83 c4 18             	add    $0x18,%esp
	return ;
  801852:	90                   	nop
}
  801853:	c9                   	leave  
  801854:	c3                   	ret    

00801855 <chktst>:
void chktst(uint32 n)
{
  801855:	55                   	push   %ebp
  801856:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801858:	6a 00                	push   $0x0
  80185a:	6a 00                	push   $0x0
  80185c:	6a 00                	push   $0x0
  80185e:	6a 00                	push   $0x0
  801860:	ff 75 08             	pushl  0x8(%ebp)
  801863:	6a 22                	push   $0x22
  801865:	e8 17 fc ff ff       	call   801481 <syscall>
  80186a:	83 c4 18             	add    $0x18,%esp
	return ;
  80186d:	90                   	nop
}
  80186e:	c9                   	leave  
  80186f:	c3                   	ret    

00801870 <inctst>:

void inctst()
{
  801870:	55                   	push   %ebp
  801871:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801873:	6a 00                	push   $0x0
  801875:	6a 00                	push   $0x0
  801877:	6a 00                	push   $0x0
  801879:	6a 00                	push   $0x0
  80187b:	6a 00                	push   $0x0
  80187d:	6a 23                	push   $0x23
  80187f:	e8 fd fb ff ff       	call   801481 <syscall>
  801884:	83 c4 18             	add    $0x18,%esp
	return ;
  801887:	90                   	nop
}
  801888:	c9                   	leave  
  801889:	c3                   	ret    

0080188a <gettst>:
uint32 gettst()
{
  80188a:	55                   	push   %ebp
  80188b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80188d:	6a 00                	push   $0x0
  80188f:	6a 00                	push   $0x0
  801891:	6a 00                	push   $0x0
  801893:	6a 00                	push   $0x0
  801895:	6a 00                	push   $0x0
  801897:	6a 24                	push   $0x24
  801899:	e8 e3 fb ff ff       	call   801481 <syscall>
  80189e:	83 c4 18             	add    $0x18,%esp
}
  8018a1:	c9                   	leave  
  8018a2:	c3                   	ret    

008018a3 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8018a3:	55                   	push   %ebp
  8018a4:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8018a6:	6a 00                	push   $0x0
  8018a8:	6a 00                	push   $0x0
  8018aa:	6a 00                	push   $0x0
  8018ac:	6a 00                	push   $0x0
  8018ae:	6a 00                	push   $0x0
  8018b0:	6a 25                	push   $0x25
  8018b2:	e8 ca fb ff ff       	call   801481 <syscall>
  8018b7:	83 c4 18             	add    $0x18,%esp
  8018ba:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  8018bf:	a1 48 30 80 00       	mov    0x803048,%eax
}
  8018c4:	c9                   	leave  
  8018c5:	c3                   	ret    

008018c6 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8018c6:	55                   	push   %ebp
  8018c7:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8018c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8018cc:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8018d1:	6a 00                	push   $0x0
  8018d3:	6a 00                	push   $0x0
  8018d5:	6a 00                	push   $0x0
  8018d7:	6a 00                	push   $0x0
  8018d9:	ff 75 08             	pushl  0x8(%ebp)
  8018dc:	6a 26                	push   $0x26
  8018de:	e8 9e fb ff ff       	call   801481 <syscall>
  8018e3:	83 c4 18             	add    $0x18,%esp
	return ;
  8018e6:	90                   	nop
}
  8018e7:	c9                   	leave  
  8018e8:	c3                   	ret    

008018e9 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8018e9:	55                   	push   %ebp
  8018ea:	89 e5                	mov    %esp,%ebp
  8018ec:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8018ed:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8018f0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8018f3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f9:	6a 00                	push   $0x0
  8018fb:	53                   	push   %ebx
  8018fc:	51                   	push   %ecx
  8018fd:	52                   	push   %edx
  8018fe:	50                   	push   %eax
  8018ff:	6a 27                	push   $0x27
  801901:	e8 7b fb ff ff       	call   801481 <syscall>
  801906:	83 c4 18             	add    $0x18,%esp
}
  801909:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80190c:	c9                   	leave  
  80190d:	c3                   	ret    

0080190e <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80190e:	55                   	push   %ebp
  80190f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801911:	8b 55 0c             	mov    0xc(%ebp),%edx
  801914:	8b 45 08             	mov    0x8(%ebp),%eax
  801917:	6a 00                	push   $0x0
  801919:	6a 00                	push   $0x0
  80191b:	6a 00                	push   $0x0
  80191d:	52                   	push   %edx
  80191e:	50                   	push   %eax
  80191f:	6a 28                	push   $0x28
  801921:	e8 5b fb ff ff       	call   801481 <syscall>
  801926:	83 c4 18             	add    $0x18,%esp
}
  801929:	c9                   	leave  
  80192a:	c3                   	ret    

0080192b <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80192b:	55                   	push   %ebp
  80192c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80192e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801931:	8b 55 0c             	mov    0xc(%ebp),%edx
  801934:	8b 45 08             	mov    0x8(%ebp),%eax
  801937:	6a 00                	push   $0x0
  801939:	51                   	push   %ecx
  80193a:	ff 75 10             	pushl  0x10(%ebp)
  80193d:	52                   	push   %edx
  80193e:	50                   	push   %eax
  80193f:	6a 29                	push   $0x29
  801941:	e8 3b fb ff ff       	call   801481 <syscall>
  801946:	83 c4 18             	add    $0x18,%esp
}
  801949:	c9                   	leave  
  80194a:	c3                   	ret    

0080194b <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80194b:	55                   	push   %ebp
  80194c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80194e:	6a 00                	push   $0x0
  801950:	6a 00                	push   $0x0
  801952:	ff 75 10             	pushl  0x10(%ebp)
  801955:	ff 75 0c             	pushl  0xc(%ebp)
  801958:	ff 75 08             	pushl  0x8(%ebp)
  80195b:	6a 12                	push   $0x12
  80195d:	e8 1f fb ff ff       	call   801481 <syscall>
  801962:	83 c4 18             	add    $0x18,%esp
	return ;
  801965:	90                   	nop
}
  801966:	c9                   	leave  
  801967:	c3                   	ret    

00801968 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801968:	55                   	push   %ebp
  801969:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80196b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80196e:	8b 45 08             	mov    0x8(%ebp),%eax
  801971:	6a 00                	push   $0x0
  801973:	6a 00                	push   $0x0
  801975:	6a 00                	push   $0x0
  801977:	52                   	push   %edx
  801978:	50                   	push   %eax
  801979:	6a 2a                	push   $0x2a
  80197b:	e8 01 fb ff ff       	call   801481 <syscall>
  801980:	83 c4 18             	add    $0x18,%esp
	return;
  801983:	90                   	nop
}
  801984:	c9                   	leave  
  801985:	c3                   	ret    

00801986 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801986:	55                   	push   %ebp
  801987:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801989:	6a 00                	push   $0x0
  80198b:	6a 00                	push   $0x0
  80198d:	6a 00                	push   $0x0
  80198f:	6a 00                	push   $0x0
  801991:	6a 00                	push   $0x0
  801993:	6a 2b                	push   $0x2b
  801995:	e8 e7 fa ff ff       	call   801481 <syscall>
  80199a:	83 c4 18             	add    $0x18,%esp
}
  80199d:	c9                   	leave  
  80199e:	c3                   	ret    

0080199f <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80199f:	55                   	push   %ebp
  8019a0:	89 e5                	mov    %esp,%ebp
  8019a2:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8019a5:	83 ec 04             	sub    $0x4,%esp
  8019a8:	68 c8 23 80 00       	push   $0x8023c8
  8019ad:	68 0a 01 00 00       	push   $0x10a
  8019b2:	68 d8 23 80 00       	push   $0x8023d8
  8019b7:	e8 12 e9 ff ff       	call   8002ce <_panic>

008019bc <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8019bc:	55                   	push   %ebp
  8019bd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8019bf:	6a 00                	push   $0x0
  8019c1:	6a 00                	push   $0x0
  8019c3:	6a 00                	push   $0x0
  8019c5:	ff 75 0c             	pushl  0xc(%ebp)
  8019c8:	ff 75 08             	pushl  0x8(%ebp)
  8019cb:	6a 33                	push   $0x33
  8019cd:	e8 af fa ff ff       	call   801481 <syscall>
  8019d2:	83 c4 18             	add    $0x18,%esp
	return;
  8019d5:	90                   	nop
}
  8019d6:	c9                   	leave  
  8019d7:	c3                   	ret    

008019d8 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8019d8:	55                   	push   %ebp
  8019d9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8019db:	6a 00                	push   $0x0
  8019dd:	6a 00                	push   $0x0
  8019df:	6a 00                	push   $0x0
  8019e1:	ff 75 0c             	pushl  0xc(%ebp)
  8019e4:	ff 75 08             	pushl  0x8(%ebp)
  8019e7:	6a 34                	push   $0x34
  8019e9:	e8 93 fa ff ff       	call   801481 <syscall>
  8019ee:	83 c4 18             	add    $0x18,%esp
	return ;
  8019f1:	90                   	nop
}
  8019f2:	c9                   	leave  
  8019f3:	c3                   	ret    

008019f4 <__udivdi3>:
  8019f4:	55                   	push   %ebp
  8019f5:	57                   	push   %edi
  8019f6:	56                   	push   %esi
  8019f7:	53                   	push   %ebx
  8019f8:	83 ec 1c             	sub    $0x1c,%esp
  8019fb:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8019ff:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a03:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a07:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a0b:	89 ca                	mov    %ecx,%edx
  801a0d:	89 f8                	mov    %edi,%eax
  801a0f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a13:	85 f6                	test   %esi,%esi
  801a15:	75 2d                	jne    801a44 <__udivdi3+0x50>
  801a17:	39 cf                	cmp    %ecx,%edi
  801a19:	77 65                	ja     801a80 <__udivdi3+0x8c>
  801a1b:	89 fd                	mov    %edi,%ebp
  801a1d:	85 ff                	test   %edi,%edi
  801a1f:	75 0b                	jne    801a2c <__udivdi3+0x38>
  801a21:	b8 01 00 00 00       	mov    $0x1,%eax
  801a26:	31 d2                	xor    %edx,%edx
  801a28:	f7 f7                	div    %edi
  801a2a:	89 c5                	mov    %eax,%ebp
  801a2c:	31 d2                	xor    %edx,%edx
  801a2e:	89 c8                	mov    %ecx,%eax
  801a30:	f7 f5                	div    %ebp
  801a32:	89 c1                	mov    %eax,%ecx
  801a34:	89 d8                	mov    %ebx,%eax
  801a36:	f7 f5                	div    %ebp
  801a38:	89 cf                	mov    %ecx,%edi
  801a3a:	89 fa                	mov    %edi,%edx
  801a3c:	83 c4 1c             	add    $0x1c,%esp
  801a3f:	5b                   	pop    %ebx
  801a40:	5e                   	pop    %esi
  801a41:	5f                   	pop    %edi
  801a42:	5d                   	pop    %ebp
  801a43:	c3                   	ret    
  801a44:	39 ce                	cmp    %ecx,%esi
  801a46:	77 28                	ja     801a70 <__udivdi3+0x7c>
  801a48:	0f bd fe             	bsr    %esi,%edi
  801a4b:	83 f7 1f             	xor    $0x1f,%edi
  801a4e:	75 40                	jne    801a90 <__udivdi3+0x9c>
  801a50:	39 ce                	cmp    %ecx,%esi
  801a52:	72 0a                	jb     801a5e <__udivdi3+0x6a>
  801a54:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801a58:	0f 87 9e 00 00 00    	ja     801afc <__udivdi3+0x108>
  801a5e:	b8 01 00 00 00       	mov    $0x1,%eax
  801a63:	89 fa                	mov    %edi,%edx
  801a65:	83 c4 1c             	add    $0x1c,%esp
  801a68:	5b                   	pop    %ebx
  801a69:	5e                   	pop    %esi
  801a6a:	5f                   	pop    %edi
  801a6b:	5d                   	pop    %ebp
  801a6c:	c3                   	ret    
  801a6d:	8d 76 00             	lea    0x0(%esi),%esi
  801a70:	31 ff                	xor    %edi,%edi
  801a72:	31 c0                	xor    %eax,%eax
  801a74:	89 fa                	mov    %edi,%edx
  801a76:	83 c4 1c             	add    $0x1c,%esp
  801a79:	5b                   	pop    %ebx
  801a7a:	5e                   	pop    %esi
  801a7b:	5f                   	pop    %edi
  801a7c:	5d                   	pop    %ebp
  801a7d:	c3                   	ret    
  801a7e:	66 90                	xchg   %ax,%ax
  801a80:	89 d8                	mov    %ebx,%eax
  801a82:	f7 f7                	div    %edi
  801a84:	31 ff                	xor    %edi,%edi
  801a86:	89 fa                	mov    %edi,%edx
  801a88:	83 c4 1c             	add    $0x1c,%esp
  801a8b:	5b                   	pop    %ebx
  801a8c:	5e                   	pop    %esi
  801a8d:	5f                   	pop    %edi
  801a8e:	5d                   	pop    %ebp
  801a8f:	c3                   	ret    
  801a90:	bd 20 00 00 00       	mov    $0x20,%ebp
  801a95:	89 eb                	mov    %ebp,%ebx
  801a97:	29 fb                	sub    %edi,%ebx
  801a99:	89 f9                	mov    %edi,%ecx
  801a9b:	d3 e6                	shl    %cl,%esi
  801a9d:	89 c5                	mov    %eax,%ebp
  801a9f:	88 d9                	mov    %bl,%cl
  801aa1:	d3 ed                	shr    %cl,%ebp
  801aa3:	89 e9                	mov    %ebp,%ecx
  801aa5:	09 f1                	or     %esi,%ecx
  801aa7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801aab:	89 f9                	mov    %edi,%ecx
  801aad:	d3 e0                	shl    %cl,%eax
  801aaf:	89 c5                	mov    %eax,%ebp
  801ab1:	89 d6                	mov    %edx,%esi
  801ab3:	88 d9                	mov    %bl,%cl
  801ab5:	d3 ee                	shr    %cl,%esi
  801ab7:	89 f9                	mov    %edi,%ecx
  801ab9:	d3 e2                	shl    %cl,%edx
  801abb:	8b 44 24 08          	mov    0x8(%esp),%eax
  801abf:	88 d9                	mov    %bl,%cl
  801ac1:	d3 e8                	shr    %cl,%eax
  801ac3:	09 c2                	or     %eax,%edx
  801ac5:	89 d0                	mov    %edx,%eax
  801ac7:	89 f2                	mov    %esi,%edx
  801ac9:	f7 74 24 0c          	divl   0xc(%esp)
  801acd:	89 d6                	mov    %edx,%esi
  801acf:	89 c3                	mov    %eax,%ebx
  801ad1:	f7 e5                	mul    %ebp
  801ad3:	39 d6                	cmp    %edx,%esi
  801ad5:	72 19                	jb     801af0 <__udivdi3+0xfc>
  801ad7:	74 0b                	je     801ae4 <__udivdi3+0xf0>
  801ad9:	89 d8                	mov    %ebx,%eax
  801adb:	31 ff                	xor    %edi,%edi
  801add:	e9 58 ff ff ff       	jmp    801a3a <__udivdi3+0x46>
  801ae2:	66 90                	xchg   %ax,%ax
  801ae4:	8b 54 24 08          	mov    0x8(%esp),%edx
  801ae8:	89 f9                	mov    %edi,%ecx
  801aea:	d3 e2                	shl    %cl,%edx
  801aec:	39 c2                	cmp    %eax,%edx
  801aee:	73 e9                	jae    801ad9 <__udivdi3+0xe5>
  801af0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801af3:	31 ff                	xor    %edi,%edi
  801af5:	e9 40 ff ff ff       	jmp    801a3a <__udivdi3+0x46>
  801afa:	66 90                	xchg   %ax,%ax
  801afc:	31 c0                	xor    %eax,%eax
  801afe:	e9 37 ff ff ff       	jmp    801a3a <__udivdi3+0x46>
  801b03:	90                   	nop

00801b04 <__umoddi3>:
  801b04:	55                   	push   %ebp
  801b05:	57                   	push   %edi
  801b06:	56                   	push   %esi
  801b07:	53                   	push   %ebx
  801b08:	83 ec 1c             	sub    $0x1c,%esp
  801b0b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b0f:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b13:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b17:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b1b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b1f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b23:	89 f3                	mov    %esi,%ebx
  801b25:	89 fa                	mov    %edi,%edx
  801b27:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b2b:	89 34 24             	mov    %esi,(%esp)
  801b2e:	85 c0                	test   %eax,%eax
  801b30:	75 1a                	jne    801b4c <__umoddi3+0x48>
  801b32:	39 f7                	cmp    %esi,%edi
  801b34:	0f 86 a2 00 00 00    	jbe    801bdc <__umoddi3+0xd8>
  801b3a:	89 c8                	mov    %ecx,%eax
  801b3c:	89 f2                	mov    %esi,%edx
  801b3e:	f7 f7                	div    %edi
  801b40:	89 d0                	mov    %edx,%eax
  801b42:	31 d2                	xor    %edx,%edx
  801b44:	83 c4 1c             	add    $0x1c,%esp
  801b47:	5b                   	pop    %ebx
  801b48:	5e                   	pop    %esi
  801b49:	5f                   	pop    %edi
  801b4a:	5d                   	pop    %ebp
  801b4b:	c3                   	ret    
  801b4c:	39 f0                	cmp    %esi,%eax
  801b4e:	0f 87 ac 00 00 00    	ja     801c00 <__umoddi3+0xfc>
  801b54:	0f bd e8             	bsr    %eax,%ebp
  801b57:	83 f5 1f             	xor    $0x1f,%ebp
  801b5a:	0f 84 ac 00 00 00    	je     801c0c <__umoddi3+0x108>
  801b60:	bf 20 00 00 00       	mov    $0x20,%edi
  801b65:	29 ef                	sub    %ebp,%edi
  801b67:	89 fe                	mov    %edi,%esi
  801b69:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801b6d:	89 e9                	mov    %ebp,%ecx
  801b6f:	d3 e0                	shl    %cl,%eax
  801b71:	89 d7                	mov    %edx,%edi
  801b73:	89 f1                	mov    %esi,%ecx
  801b75:	d3 ef                	shr    %cl,%edi
  801b77:	09 c7                	or     %eax,%edi
  801b79:	89 e9                	mov    %ebp,%ecx
  801b7b:	d3 e2                	shl    %cl,%edx
  801b7d:	89 14 24             	mov    %edx,(%esp)
  801b80:	89 d8                	mov    %ebx,%eax
  801b82:	d3 e0                	shl    %cl,%eax
  801b84:	89 c2                	mov    %eax,%edx
  801b86:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b8a:	d3 e0                	shl    %cl,%eax
  801b8c:	89 44 24 04          	mov    %eax,0x4(%esp)
  801b90:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b94:	89 f1                	mov    %esi,%ecx
  801b96:	d3 e8                	shr    %cl,%eax
  801b98:	09 d0                	or     %edx,%eax
  801b9a:	d3 eb                	shr    %cl,%ebx
  801b9c:	89 da                	mov    %ebx,%edx
  801b9e:	f7 f7                	div    %edi
  801ba0:	89 d3                	mov    %edx,%ebx
  801ba2:	f7 24 24             	mull   (%esp)
  801ba5:	89 c6                	mov    %eax,%esi
  801ba7:	89 d1                	mov    %edx,%ecx
  801ba9:	39 d3                	cmp    %edx,%ebx
  801bab:	0f 82 87 00 00 00    	jb     801c38 <__umoddi3+0x134>
  801bb1:	0f 84 91 00 00 00    	je     801c48 <__umoddi3+0x144>
  801bb7:	8b 54 24 04          	mov    0x4(%esp),%edx
  801bbb:	29 f2                	sub    %esi,%edx
  801bbd:	19 cb                	sbb    %ecx,%ebx
  801bbf:	89 d8                	mov    %ebx,%eax
  801bc1:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801bc5:	d3 e0                	shl    %cl,%eax
  801bc7:	89 e9                	mov    %ebp,%ecx
  801bc9:	d3 ea                	shr    %cl,%edx
  801bcb:	09 d0                	or     %edx,%eax
  801bcd:	89 e9                	mov    %ebp,%ecx
  801bcf:	d3 eb                	shr    %cl,%ebx
  801bd1:	89 da                	mov    %ebx,%edx
  801bd3:	83 c4 1c             	add    $0x1c,%esp
  801bd6:	5b                   	pop    %ebx
  801bd7:	5e                   	pop    %esi
  801bd8:	5f                   	pop    %edi
  801bd9:	5d                   	pop    %ebp
  801bda:	c3                   	ret    
  801bdb:	90                   	nop
  801bdc:	89 fd                	mov    %edi,%ebp
  801bde:	85 ff                	test   %edi,%edi
  801be0:	75 0b                	jne    801bed <__umoddi3+0xe9>
  801be2:	b8 01 00 00 00       	mov    $0x1,%eax
  801be7:	31 d2                	xor    %edx,%edx
  801be9:	f7 f7                	div    %edi
  801beb:	89 c5                	mov    %eax,%ebp
  801bed:	89 f0                	mov    %esi,%eax
  801bef:	31 d2                	xor    %edx,%edx
  801bf1:	f7 f5                	div    %ebp
  801bf3:	89 c8                	mov    %ecx,%eax
  801bf5:	f7 f5                	div    %ebp
  801bf7:	89 d0                	mov    %edx,%eax
  801bf9:	e9 44 ff ff ff       	jmp    801b42 <__umoddi3+0x3e>
  801bfe:	66 90                	xchg   %ax,%ax
  801c00:	89 c8                	mov    %ecx,%eax
  801c02:	89 f2                	mov    %esi,%edx
  801c04:	83 c4 1c             	add    $0x1c,%esp
  801c07:	5b                   	pop    %ebx
  801c08:	5e                   	pop    %esi
  801c09:	5f                   	pop    %edi
  801c0a:	5d                   	pop    %ebp
  801c0b:	c3                   	ret    
  801c0c:	3b 04 24             	cmp    (%esp),%eax
  801c0f:	72 06                	jb     801c17 <__umoddi3+0x113>
  801c11:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c15:	77 0f                	ja     801c26 <__umoddi3+0x122>
  801c17:	89 f2                	mov    %esi,%edx
  801c19:	29 f9                	sub    %edi,%ecx
  801c1b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c1f:	89 14 24             	mov    %edx,(%esp)
  801c22:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c26:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c2a:	8b 14 24             	mov    (%esp),%edx
  801c2d:	83 c4 1c             	add    $0x1c,%esp
  801c30:	5b                   	pop    %ebx
  801c31:	5e                   	pop    %esi
  801c32:	5f                   	pop    %edi
  801c33:	5d                   	pop    %ebp
  801c34:	c3                   	ret    
  801c35:	8d 76 00             	lea    0x0(%esi),%esi
  801c38:	2b 04 24             	sub    (%esp),%eax
  801c3b:	19 fa                	sbb    %edi,%edx
  801c3d:	89 d1                	mov    %edx,%ecx
  801c3f:	89 c6                	mov    %eax,%esi
  801c41:	e9 71 ff ff ff       	jmp    801bb7 <__umoddi3+0xb3>
  801c46:	66 90                	xchg   %ax,%ax
  801c48:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801c4c:	72 ea                	jb     801c38 <__umoddi3+0x134>
  801c4e:	89 d9                	mov    %ebx,%ecx
  801c50:	e9 62 ff ff ff       	jmp    801bb7 <__umoddi3+0xb3>
