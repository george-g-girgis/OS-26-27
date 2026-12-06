
obj/user/fib_small:     file format elf32-i386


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
  800031:	e8 a2 00 00 00       	call   8000d8 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:

int fibonacci(int n);

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 18             	sub    $0x18,%esp
	printStats = 0;
  80003e:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  800045:	00 00 00 

	int i1=8;
  800048:	c7 45 f4 08 00 00 00 	movl   $0x8,-0xc(%ebp)

	int res = fibonacci(i1) ;
  80004f:	83 ec 0c             	sub    $0xc,%esp
  800052:	ff 75 f4             	pushl  -0xc(%ebp)
  800055:	e8 3f 00 00 00       	call   800099 <fibonacci>
  80005a:	83 c4 10             	add    $0x10,%esp
  80005d:	89 45 f0             	mov    %eax,-0x10(%ebp)

	//	sys_lock_cons();
		{
			cprintf_colored(TEXT_light_magenta, "Finished\n");
  800060:	83 ec 08             	sub    $0x8,%esp
  800063:	68 e0 1c 80 00       	push   $0x801ce0
  800068:	6a 0d                	push   $0xd
  80006a:	e8 e0 05 00 00       	call   80064f <cprintf_colored>
  80006f:	83 c4 10             	add    $0x10,%esp
			//res = fibonacci(i1) ; //in MLFQ: repeat again inside the CS to ensure that it'llbe finished from the same expected Q
		}
	//	sys_unlock_cons();


	if (res != 34)
  800072:	83 7d f0 22          	cmpl   $0x22,-0x10(%ebp)
  800076:	74 19                	je     800091 <_main+0x59>
		panic("[envID %d] wrong result!", myEnv->env_id);
  800078:	a1 20 30 80 00       	mov    0x803020,%eax
  80007d:	8b 00                	mov    (%eax),%eax
  80007f:	50                   	push   %eax
  800080:	68 ea 1c 80 00       	push   $0x801cea
  800085:	6a 1a                	push   $0x1a
  800087:	68 03 1d 80 00       	push   $0x801d03
  80008c:	e8 c3 02 00 00       	call   800354 <_panic>

	//To indicate that it's completed successfully
	inctst();
  800091:	e8 60 18 00 00       	call   8018f6 <inctst>

	return;
  800096:	90                   	nop
}
  800097:	c9                   	leave  
  800098:	c3                   	ret    

00800099 <fibonacci>:


int fibonacci(int n)
{
  800099:	55                   	push   %ebp
  80009a:	89 e5                	mov    %esp,%ebp
  80009c:	53                   	push   %ebx
  80009d:	83 ec 04             	sub    $0x4,%esp
	if (n <= 1)
  8000a0:	83 7d 08 01          	cmpl   $0x1,0x8(%ebp)
  8000a4:	7f 07                	jg     8000ad <fibonacci+0x14>
		return 1 ;
  8000a6:	b8 01 00 00 00       	mov    $0x1,%eax
  8000ab:	eb 26                	jmp    8000d3 <fibonacci+0x3a>
	return fibonacci(n-1) + fibonacci(n-2) ;
  8000ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8000b0:	48                   	dec    %eax
  8000b1:	83 ec 0c             	sub    $0xc,%esp
  8000b4:	50                   	push   %eax
  8000b5:	e8 df ff ff ff       	call   800099 <fibonacci>
  8000ba:	83 c4 10             	add    $0x10,%esp
  8000bd:	89 c3                	mov    %eax,%ebx
  8000bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8000c2:	83 e8 02             	sub    $0x2,%eax
  8000c5:	83 ec 0c             	sub    $0xc,%esp
  8000c8:	50                   	push   %eax
  8000c9:	e8 cb ff ff ff       	call   800099 <fibonacci>
  8000ce:	83 c4 10             	add    $0x10,%esp
  8000d1:	01 d8                	add    %ebx,%eax
}
  8000d3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8000d6:	c9                   	leave  
  8000d7:	c3                   	ret    

008000d8 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000d8:	55                   	push   %ebp
  8000d9:	89 e5                	mov    %esp,%ebp
  8000db:	57                   	push   %edi
  8000dc:	56                   	push   %esi
  8000dd:	53                   	push   %ebx
  8000de:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000e4:	e8 05 17 00 00       	call   8017ee <sys_getenvindex>
  8000e9:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000ec:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000ef:	89 d0                	mov    %edx,%eax
  8000f1:	c1 e0 03             	shl    $0x3,%eax
  8000f4:	01 d0                	add    %edx,%eax
  8000f6:	c1 e0 05             	shl    $0x5,%eax
  8000f9:	01 d0                	add    %edx,%eax
  8000fb:	c1 e0 04             	shl    $0x4,%eax
  8000fe:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800103:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800108:	a1 20 30 80 00       	mov    0x803020,%eax
  80010d:	8a 40 10             	mov    0x10(%eax),%al
  800110:	84 c0                	test   %al,%al
  800112:	74 0d                	je     800121 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800114:	a1 20 30 80 00       	mov    0x803020,%eax
  800119:	83 c0 10             	add    $0x10,%eax
  80011c:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800121:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800125:	7e 0a                	jle    800131 <libmain+0x59>
		binaryname = argv[0];
  800127:	8b 45 0c             	mov    0xc(%ebp),%eax
  80012a:	8b 00                	mov    (%eax),%eax
  80012c:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800131:	83 ec 08             	sub    $0x8,%esp
  800134:	ff 75 0c             	pushl  0xc(%ebp)
  800137:	ff 75 08             	pushl  0x8(%ebp)
  80013a:	e8 f9 fe ff ff       	call   800038 <_main>
  80013f:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800142:	a1 00 30 80 00       	mov    0x803000,%eax
  800147:	85 c0                	test   %eax,%eax
  800149:	0f 84 d3 01 00 00    	je     800322 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80014f:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800155:	bb 8f 1e 80 00       	mov    $0x801e8f,%ebx
  80015a:	ba 0e 00 00 00       	mov    $0xe,%edx
  80015f:	89 c7                	mov    %eax,%edi
  800161:	89 de                	mov    %ebx,%esi
  800163:	89 d1                	mov    %edx,%ecx
  800165:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800167:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80016d:	b9 56 00 00 00       	mov    $0x56,%ecx
  800172:	b0 00                	mov    $0x0,%al
  800174:	89 d7                	mov    %edx,%edi
  800176:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800178:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80017f:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800182:	83 ec 08             	sub    $0x8,%esp
  800185:	50                   	push   %eax
  800186:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80018c:	50                   	push   %eax
  80018d:	e8 5c 18 00 00       	call   8019ee <sys_utilities>
  800192:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800195:	e8 dc 13 00 00       	call   801576 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80019a:	83 ec 0c             	sub    $0xc,%esp
  80019d:	68 2c 1d 80 00       	push   $0x801d2c
  8001a2:	e8 7b 04 00 00       	call   800622 <cprintf>
  8001a7:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001aa:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001ad:	85 c0                	test   %eax,%eax
  8001af:	74 58                	je     800209 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001b1:	e8 56 18 00 00       	call   801a0c <sys_get_optimal_num_faults>
  8001b6:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001b9:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001bf:	bb f3 1e 80 00       	mov    $0x801ef3,%ebx
  8001c4:	ba 11 00 00 00       	mov    $0x11,%edx
  8001c9:	89 c7                	mov    %eax,%edi
  8001cb:	89 de                	mov    %ebx,%esi
  8001cd:	89 d1                	mov    %edx,%ecx
  8001cf:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001d1:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001d4:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001d9:	b0 00                	mov    $0x0,%al
  8001db:	89 d7                	mov    %edx,%edi
  8001dd:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001df:	83 ec 08             	sub    $0x8,%esp
  8001e2:	ff 75 dc             	pushl  -0x24(%ebp)
  8001e5:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001eb:	50                   	push   %eax
  8001ec:	e8 fd 17 00 00       	call   8019ee <sys_utilities>
  8001f1:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001f4:	83 ec 08             	sub    $0x8,%esp
  8001f7:	ff 75 dc             	pushl  -0x24(%ebp)
  8001fa:	68 54 1d 80 00       	push   $0x801d54
  8001ff:	e8 1e 04 00 00       	call   800622 <cprintf>
  800204:	83 c4 10             	add    $0x10,%esp
  800207:	eb 59                	jmp    800262 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800209:	a1 20 30 80 00       	mov    0x803020,%eax
  80020e:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800214:	a1 20 30 80 00       	mov    0x803020,%eax
  800219:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	52                   	push   %edx
  800223:	50                   	push   %eax
  800224:	68 78 1d 80 00       	push   $0x801d78
  800229:	e8 f4 03 00 00       	call   800622 <cprintf>
  80022e:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800231:	a1 20 30 80 00       	mov    0x803020,%eax
  800236:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80023c:	a1 20 30 80 00       	mov    0x803020,%eax
  800241:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800247:	a1 20 30 80 00       	mov    0x803020,%eax
  80024c:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800252:	51                   	push   %ecx
  800253:	52                   	push   %edx
  800254:	50                   	push   %eax
  800255:	68 a4 1d 80 00       	push   $0x801da4
  80025a:	e8 c3 03 00 00       	call   800622 <cprintf>
  80025f:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800262:	a1 20 30 80 00       	mov    0x803020,%eax
  800267:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80026d:	83 ec 08             	sub    $0x8,%esp
  800270:	50                   	push   %eax
  800271:	68 01 1e 80 00       	push   $0x801e01
  800276:	e8 a7 03 00 00       	call   800622 <cprintf>
  80027b:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80027e:	83 ec 0c             	sub    $0xc,%esp
  800281:	68 1a 1e 80 00       	push   $0x801e1a
  800286:	e8 97 03 00 00       	call   800622 <cprintf>
  80028b:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80028e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800295:	eb 28                	jmp    8002bf <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800297:	a1 20 30 80 00       	mov    0x803020,%eax
  80029c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80029f:	81 c2 74 04 00 00    	add    $0x474,%edx
  8002a5:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8002a8:	83 ec 04             	sub    $0x4,%esp
  8002ab:	50                   	push   %eax
  8002ac:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002af:	68 36 1e 80 00       	push   $0x801e36
  8002b4:	e8 69 03 00 00       	call   800622 <cprintf>
  8002b9:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002bc:	ff 45 e4             	incl   -0x1c(%ebp)
  8002bf:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8002c3:	7e d2                	jle    800297 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002c5:	83 ec 0c             	sub    $0xc,%esp
  8002c8:	68 45 1e 80 00       	push   $0x801e45
  8002cd:	e8 50 03 00 00       	call   800622 <cprintf>
  8002d2:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002d5:	a1 20 30 80 00       	mov    0x803020,%eax
  8002da:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002e0:	83 ec 08             	sub    $0x8,%esp
  8002e3:	50                   	push   %eax
  8002e4:	68 4c 1e 80 00       	push   $0x801e4c
  8002e9:	e8 34 03 00 00       	call   800622 <cprintf>
  8002ee:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8002f1:	a1 20 30 80 00       	mov    0x803020,%eax
  8002f6:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8002fc:	83 ec 08             	sub    $0x8,%esp
  8002ff:	50                   	push   %eax
  800300:	68 6c 1e 80 00       	push   $0x801e6c
  800305:	e8 18 03 00 00       	call   800622 <cprintf>
  80030a:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80030d:	83 ec 0c             	sub    $0xc,%esp
  800310:	68 2c 1d 80 00       	push   $0x801d2c
  800315:	e8 08 03 00 00       	call   800622 <cprintf>
  80031a:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80031d:	e8 6e 12 00 00       	call   801590 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800322:	e8 1f 00 00 00       	call   800346 <exit>
}
  800327:	90                   	nop
  800328:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80032b:	5b                   	pop    %ebx
  80032c:	5e                   	pop    %esi
  80032d:	5f                   	pop    %edi
  80032e:	5d                   	pop    %ebp
  80032f:	c3                   	ret    

00800330 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800330:	55                   	push   %ebp
  800331:	89 e5                	mov    %esp,%ebp
  800333:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800336:	83 ec 0c             	sub    $0xc,%esp
  800339:	6a 00                	push   $0x0
  80033b:	e8 7a 14 00 00       	call   8017ba <sys_destroy_env>
  800340:	83 c4 10             	add    $0x10,%esp
}
  800343:	90                   	nop
  800344:	c9                   	leave  
  800345:	c3                   	ret    

00800346 <exit>:

void
exit(void)
{
  800346:	55                   	push   %ebp
  800347:	89 e5                	mov    %esp,%ebp
  800349:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80034c:	e8 cf 14 00 00       	call   801820 <sys_exit_env>
}
  800351:	90                   	nop
  800352:	c9                   	leave  
  800353:	c3                   	ret    

00800354 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800354:	55                   	push   %ebp
  800355:	89 e5                	mov    %esp,%ebp
  800357:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80035a:	8d 45 10             	lea    0x10(%ebp),%eax
  80035d:	83 c0 04             	add    $0x4,%eax
  800360:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800363:	a1 28 31 80 00       	mov    0x803128,%eax
  800368:	85 c0                	test   %eax,%eax
  80036a:	74 16                	je     800382 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80036c:	a1 28 31 80 00       	mov    0x803128,%eax
  800371:	83 ec 08             	sub    $0x8,%esp
  800374:	50                   	push   %eax
  800375:	68 58 1f 80 00       	push   $0x801f58
  80037a:	e8 a3 02 00 00       	call   800622 <cprintf>
  80037f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800382:	a1 04 30 80 00       	mov    0x803004,%eax
  800387:	83 ec 0c             	sub    $0xc,%esp
  80038a:	ff 75 0c             	pushl  0xc(%ebp)
  80038d:	ff 75 08             	pushl  0x8(%ebp)
  800390:	50                   	push   %eax
  800391:	68 60 1f 80 00       	push   $0x801f60
  800396:	6a 74                	push   $0x74
  800398:	e8 b2 02 00 00       	call   80064f <cprintf_colored>
  80039d:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8003a0:	8b 45 10             	mov    0x10(%ebp),%eax
  8003a3:	83 ec 08             	sub    $0x8,%esp
  8003a6:	ff 75 f4             	pushl  -0xc(%ebp)
  8003a9:	50                   	push   %eax
  8003aa:	e8 04 02 00 00       	call   8005b3 <vcprintf>
  8003af:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8003b2:	83 ec 08             	sub    $0x8,%esp
  8003b5:	6a 00                	push   $0x0
  8003b7:	68 88 1f 80 00       	push   $0x801f88
  8003bc:	e8 f2 01 00 00       	call   8005b3 <vcprintf>
  8003c1:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8003c4:	e8 7d ff ff ff       	call   800346 <exit>

	// should not return here
	while (1) ;
  8003c9:	eb fe                	jmp    8003c9 <_panic+0x75>

008003cb <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8003cb:	55                   	push   %ebp
  8003cc:	89 e5                	mov    %esp,%ebp
  8003ce:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8003d1:	a1 20 30 80 00       	mov    0x803020,%eax
  8003d6:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8003dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003df:	39 c2                	cmp    %eax,%edx
  8003e1:	74 14                	je     8003f7 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8003e3:	83 ec 04             	sub    $0x4,%esp
  8003e6:	68 8c 1f 80 00       	push   $0x801f8c
  8003eb:	6a 26                	push   $0x26
  8003ed:	68 d8 1f 80 00       	push   $0x801fd8
  8003f2:	e8 5d ff ff ff       	call   800354 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8003f7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8003fe:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800405:	e9 c5 00 00 00       	jmp    8004cf <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80040a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80040d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800414:	8b 45 08             	mov    0x8(%ebp),%eax
  800417:	01 d0                	add    %edx,%eax
  800419:	8b 00                	mov    (%eax),%eax
  80041b:	85 c0                	test   %eax,%eax
  80041d:	75 08                	jne    800427 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80041f:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800422:	e9 a5 00 00 00       	jmp    8004cc <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800427:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80042e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800435:	eb 69                	jmp    8004a0 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800437:	a1 20 30 80 00       	mov    0x803020,%eax
  80043c:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800442:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800445:	89 d0                	mov    %edx,%eax
  800447:	01 c0                	add    %eax,%eax
  800449:	01 d0                	add    %edx,%eax
  80044b:	c1 e0 03             	shl    $0x3,%eax
  80044e:	01 c8                	add    %ecx,%eax
  800450:	8a 40 04             	mov    0x4(%eax),%al
  800453:	84 c0                	test   %al,%al
  800455:	75 46                	jne    80049d <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800457:	a1 20 30 80 00       	mov    0x803020,%eax
  80045c:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800462:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800465:	89 d0                	mov    %edx,%eax
  800467:	01 c0                	add    %eax,%eax
  800469:	01 d0                	add    %edx,%eax
  80046b:	c1 e0 03             	shl    $0x3,%eax
  80046e:	01 c8                	add    %ecx,%eax
  800470:	8b 00                	mov    (%eax),%eax
  800472:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800475:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800478:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80047d:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80047f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800482:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800489:	8b 45 08             	mov    0x8(%ebp),%eax
  80048c:	01 c8                	add    %ecx,%eax
  80048e:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800490:	39 c2                	cmp    %eax,%edx
  800492:	75 09                	jne    80049d <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800494:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80049b:	eb 15                	jmp    8004b2 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80049d:	ff 45 e8             	incl   -0x18(%ebp)
  8004a0:	a1 20 30 80 00       	mov    0x803020,%eax
  8004a5:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8004ab:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8004ae:	39 c2                	cmp    %eax,%edx
  8004b0:	77 85                	ja     800437 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8004b2:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8004b6:	75 14                	jne    8004cc <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8004b8:	83 ec 04             	sub    $0x4,%esp
  8004bb:	68 e4 1f 80 00       	push   $0x801fe4
  8004c0:	6a 3a                	push   $0x3a
  8004c2:	68 d8 1f 80 00       	push   $0x801fd8
  8004c7:	e8 88 fe ff ff       	call   800354 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8004cc:	ff 45 f0             	incl   -0x10(%ebp)
  8004cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004d2:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004d5:	0f 8c 2f ff ff ff    	jl     80040a <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8004db:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004e2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8004e9:	eb 26                	jmp    800511 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8004eb:	a1 20 30 80 00       	mov    0x803020,%eax
  8004f0:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004f6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8004f9:	89 d0                	mov    %edx,%eax
  8004fb:	01 c0                	add    %eax,%eax
  8004fd:	01 d0                	add    %edx,%eax
  8004ff:	c1 e0 03             	shl    $0x3,%eax
  800502:	01 c8                	add    %ecx,%eax
  800504:	8a 40 04             	mov    0x4(%eax),%al
  800507:	3c 01                	cmp    $0x1,%al
  800509:	75 03                	jne    80050e <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80050b:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80050e:	ff 45 e0             	incl   -0x20(%ebp)
  800511:	a1 20 30 80 00       	mov    0x803020,%eax
  800516:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80051c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80051f:	39 c2                	cmp    %eax,%edx
  800521:	77 c8                	ja     8004eb <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800523:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800526:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800529:	74 14                	je     80053f <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80052b:	83 ec 04             	sub    $0x4,%esp
  80052e:	68 38 20 80 00       	push   $0x802038
  800533:	6a 44                	push   $0x44
  800535:	68 d8 1f 80 00       	push   $0x801fd8
  80053a:	e8 15 fe ff ff       	call   800354 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80053f:	90                   	nop
  800540:	c9                   	leave  
  800541:	c3                   	ret    

00800542 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800542:	55                   	push   %ebp
  800543:	89 e5                	mov    %esp,%ebp
  800545:	53                   	push   %ebx
  800546:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800549:	8b 45 0c             	mov    0xc(%ebp),%eax
  80054c:	8b 00                	mov    (%eax),%eax
  80054e:	8d 48 01             	lea    0x1(%eax),%ecx
  800551:	8b 55 0c             	mov    0xc(%ebp),%edx
  800554:	89 0a                	mov    %ecx,(%edx)
  800556:	8b 55 08             	mov    0x8(%ebp),%edx
  800559:	88 d1                	mov    %dl,%cl
  80055b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80055e:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800562:	8b 45 0c             	mov    0xc(%ebp),%eax
  800565:	8b 00                	mov    (%eax),%eax
  800567:	3d ff 00 00 00       	cmp    $0xff,%eax
  80056c:	75 30                	jne    80059e <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80056e:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800574:	a0 40 30 80 00       	mov    0x803040,%al
  800579:	0f b6 c0             	movzbl %al,%eax
  80057c:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80057f:	8b 09                	mov    (%ecx),%ecx
  800581:	89 cb                	mov    %ecx,%ebx
  800583:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800586:	83 c1 08             	add    $0x8,%ecx
  800589:	52                   	push   %edx
  80058a:	50                   	push   %eax
  80058b:	53                   	push   %ebx
  80058c:	51                   	push   %ecx
  80058d:	e8 a0 0f 00 00       	call   801532 <sys_cputs>
  800592:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800595:	8b 45 0c             	mov    0xc(%ebp),%eax
  800598:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80059e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005a1:	8b 40 04             	mov    0x4(%eax),%eax
  8005a4:	8d 50 01             	lea    0x1(%eax),%edx
  8005a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005aa:	89 50 04             	mov    %edx,0x4(%eax)
}
  8005ad:	90                   	nop
  8005ae:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005b1:	c9                   	leave  
  8005b2:	c3                   	ret    

008005b3 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8005b3:	55                   	push   %ebp
  8005b4:	89 e5                	mov    %esp,%ebp
  8005b6:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8005bc:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8005c3:	00 00 00 
	b.cnt = 0;
  8005c6:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8005cd:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8005d0:	ff 75 0c             	pushl  0xc(%ebp)
  8005d3:	ff 75 08             	pushl  0x8(%ebp)
  8005d6:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005dc:	50                   	push   %eax
  8005dd:	68 42 05 80 00       	push   $0x800542
  8005e2:	e8 5a 02 00 00       	call   800841 <vprintfmt>
  8005e7:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8005ea:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8005f0:	a0 40 30 80 00       	mov    0x803040,%al
  8005f5:	0f b6 c0             	movzbl %al,%eax
  8005f8:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8005fe:	52                   	push   %edx
  8005ff:	50                   	push   %eax
  800600:	51                   	push   %ecx
  800601:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800607:	83 c0 08             	add    $0x8,%eax
  80060a:	50                   	push   %eax
  80060b:	e8 22 0f 00 00       	call   801532 <sys_cputs>
  800610:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800613:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  80061a:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800620:	c9                   	leave  
  800621:	c3                   	ret    

00800622 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800622:	55                   	push   %ebp
  800623:	89 e5                	mov    %esp,%ebp
  800625:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800628:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  80062f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800632:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800635:	8b 45 08             	mov    0x8(%ebp),%eax
  800638:	83 ec 08             	sub    $0x8,%esp
  80063b:	ff 75 f4             	pushl  -0xc(%ebp)
  80063e:	50                   	push   %eax
  80063f:	e8 6f ff ff ff       	call   8005b3 <vcprintf>
  800644:	83 c4 10             	add    $0x10,%esp
  800647:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80064a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80064d:	c9                   	leave  
  80064e:	c3                   	ret    

0080064f <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80064f:	55                   	push   %ebp
  800650:	89 e5                	mov    %esp,%ebp
  800652:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800655:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80065c:	8b 45 08             	mov    0x8(%ebp),%eax
  80065f:	c1 e0 08             	shl    $0x8,%eax
  800662:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  800667:	8d 45 0c             	lea    0xc(%ebp),%eax
  80066a:	83 c0 04             	add    $0x4,%eax
  80066d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800670:	8b 45 0c             	mov    0xc(%ebp),%eax
  800673:	83 ec 08             	sub    $0x8,%esp
  800676:	ff 75 f4             	pushl  -0xc(%ebp)
  800679:	50                   	push   %eax
  80067a:	e8 34 ff ff ff       	call   8005b3 <vcprintf>
  80067f:	83 c4 10             	add    $0x10,%esp
  800682:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800685:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  80068c:	07 00 00 

	return cnt;
  80068f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800692:	c9                   	leave  
  800693:	c3                   	ret    

00800694 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800694:	55                   	push   %ebp
  800695:	89 e5                	mov    %esp,%ebp
  800697:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80069a:	e8 d7 0e 00 00       	call   801576 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80069f:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006a2:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8006a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a8:	83 ec 08             	sub    $0x8,%esp
  8006ab:	ff 75 f4             	pushl  -0xc(%ebp)
  8006ae:	50                   	push   %eax
  8006af:	e8 ff fe ff ff       	call   8005b3 <vcprintf>
  8006b4:	83 c4 10             	add    $0x10,%esp
  8006b7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8006ba:	e8 d1 0e 00 00       	call   801590 <sys_unlock_cons>
	return cnt;
  8006bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006c2:	c9                   	leave  
  8006c3:	c3                   	ret    

008006c4 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8006c4:	55                   	push   %ebp
  8006c5:	89 e5                	mov    %esp,%ebp
  8006c7:	53                   	push   %ebx
  8006c8:	83 ec 14             	sub    $0x14,%esp
  8006cb:	8b 45 10             	mov    0x10(%ebp),%eax
  8006ce:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8006d1:	8b 45 14             	mov    0x14(%ebp),%eax
  8006d4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8006d7:	8b 45 18             	mov    0x18(%ebp),%eax
  8006da:	ba 00 00 00 00       	mov    $0x0,%edx
  8006df:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006e2:	77 55                	ja     800739 <printnum+0x75>
  8006e4:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006e7:	72 05                	jb     8006ee <printnum+0x2a>
  8006e9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8006ec:	77 4b                	ja     800739 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8006ee:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8006f1:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8006f4:	8b 45 18             	mov    0x18(%ebp),%eax
  8006f7:	ba 00 00 00 00       	mov    $0x0,%edx
  8006fc:	52                   	push   %edx
  8006fd:	50                   	push   %eax
  8006fe:	ff 75 f4             	pushl  -0xc(%ebp)
  800701:	ff 75 f0             	pushl  -0x10(%ebp)
  800704:	e8 73 13 00 00       	call   801a7c <__udivdi3>
  800709:	83 c4 10             	add    $0x10,%esp
  80070c:	83 ec 04             	sub    $0x4,%esp
  80070f:	ff 75 20             	pushl  0x20(%ebp)
  800712:	53                   	push   %ebx
  800713:	ff 75 18             	pushl  0x18(%ebp)
  800716:	52                   	push   %edx
  800717:	50                   	push   %eax
  800718:	ff 75 0c             	pushl  0xc(%ebp)
  80071b:	ff 75 08             	pushl  0x8(%ebp)
  80071e:	e8 a1 ff ff ff       	call   8006c4 <printnum>
  800723:	83 c4 20             	add    $0x20,%esp
  800726:	eb 1a                	jmp    800742 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800728:	83 ec 08             	sub    $0x8,%esp
  80072b:	ff 75 0c             	pushl  0xc(%ebp)
  80072e:	ff 75 20             	pushl  0x20(%ebp)
  800731:	8b 45 08             	mov    0x8(%ebp),%eax
  800734:	ff d0                	call   *%eax
  800736:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800739:	ff 4d 1c             	decl   0x1c(%ebp)
  80073c:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800740:	7f e6                	jg     800728 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800742:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800745:	bb 00 00 00 00       	mov    $0x0,%ebx
  80074a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80074d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800750:	53                   	push   %ebx
  800751:	51                   	push   %ecx
  800752:	52                   	push   %edx
  800753:	50                   	push   %eax
  800754:	e8 33 14 00 00       	call   801b8c <__umoddi3>
  800759:	83 c4 10             	add    $0x10,%esp
  80075c:	05 b4 22 80 00       	add    $0x8022b4,%eax
  800761:	8a 00                	mov    (%eax),%al
  800763:	0f be c0             	movsbl %al,%eax
  800766:	83 ec 08             	sub    $0x8,%esp
  800769:	ff 75 0c             	pushl  0xc(%ebp)
  80076c:	50                   	push   %eax
  80076d:	8b 45 08             	mov    0x8(%ebp),%eax
  800770:	ff d0                	call   *%eax
  800772:	83 c4 10             	add    $0x10,%esp
}
  800775:	90                   	nop
  800776:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800779:	c9                   	leave  
  80077a:	c3                   	ret    

0080077b <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80077b:	55                   	push   %ebp
  80077c:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80077e:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800782:	7e 1c                	jle    8007a0 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800784:	8b 45 08             	mov    0x8(%ebp),%eax
  800787:	8b 00                	mov    (%eax),%eax
  800789:	8d 50 08             	lea    0x8(%eax),%edx
  80078c:	8b 45 08             	mov    0x8(%ebp),%eax
  80078f:	89 10                	mov    %edx,(%eax)
  800791:	8b 45 08             	mov    0x8(%ebp),%eax
  800794:	8b 00                	mov    (%eax),%eax
  800796:	83 e8 08             	sub    $0x8,%eax
  800799:	8b 50 04             	mov    0x4(%eax),%edx
  80079c:	8b 00                	mov    (%eax),%eax
  80079e:	eb 40                	jmp    8007e0 <getuint+0x65>
	else if (lflag)
  8007a0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007a4:	74 1e                	je     8007c4 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8007a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a9:	8b 00                	mov    (%eax),%eax
  8007ab:	8d 50 04             	lea    0x4(%eax),%edx
  8007ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b1:	89 10                	mov    %edx,(%eax)
  8007b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b6:	8b 00                	mov    (%eax),%eax
  8007b8:	83 e8 04             	sub    $0x4,%eax
  8007bb:	8b 00                	mov    (%eax),%eax
  8007bd:	ba 00 00 00 00       	mov    $0x0,%edx
  8007c2:	eb 1c                	jmp    8007e0 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8007c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c7:	8b 00                	mov    (%eax),%eax
  8007c9:	8d 50 04             	lea    0x4(%eax),%edx
  8007cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cf:	89 10                	mov    %edx,(%eax)
  8007d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d4:	8b 00                	mov    (%eax),%eax
  8007d6:	83 e8 04             	sub    $0x4,%eax
  8007d9:	8b 00                	mov    (%eax),%eax
  8007db:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8007e0:	5d                   	pop    %ebp
  8007e1:	c3                   	ret    

008007e2 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8007e2:	55                   	push   %ebp
  8007e3:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007e5:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007e9:	7e 1c                	jle    800807 <getint+0x25>
		return va_arg(*ap, long long);
  8007eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ee:	8b 00                	mov    (%eax),%eax
  8007f0:	8d 50 08             	lea    0x8(%eax),%edx
  8007f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f6:	89 10                	mov    %edx,(%eax)
  8007f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fb:	8b 00                	mov    (%eax),%eax
  8007fd:	83 e8 08             	sub    $0x8,%eax
  800800:	8b 50 04             	mov    0x4(%eax),%edx
  800803:	8b 00                	mov    (%eax),%eax
  800805:	eb 38                	jmp    80083f <getint+0x5d>
	else if (lflag)
  800807:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80080b:	74 1a                	je     800827 <getint+0x45>
		return va_arg(*ap, long);
  80080d:	8b 45 08             	mov    0x8(%ebp),%eax
  800810:	8b 00                	mov    (%eax),%eax
  800812:	8d 50 04             	lea    0x4(%eax),%edx
  800815:	8b 45 08             	mov    0x8(%ebp),%eax
  800818:	89 10                	mov    %edx,(%eax)
  80081a:	8b 45 08             	mov    0x8(%ebp),%eax
  80081d:	8b 00                	mov    (%eax),%eax
  80081f:	83 e8 04             	sub    $0x4,%eax
  800822:	8b 00                	mov    (%eax),%eax
  800824:	99                   	cltd   
  800825:	eb 18                	jmp    80083f <getint+0x5d>
	else
		return va_arg(*ap, int);
  800827:	8b 45 08             	mov    0x8(%ebp),%eax
  80082a:	8b 00                	mov    (%eax),%eax
  80082c:	8d 50 04             	lea    0x4(%eax),%edx
  80082f:	8b 45 08             	mov    0x8(%ebp),%eax
  800832:	89 10                	mov    %edx,(%eax)
  800834:	8b 45 08             	mov    0x8(%ebp),%eax
  800837:	8b 00                	mov    (%eax),%eax
  800839:	83 e8 04             	sub    $0x4,%eax
  80083c:	8b 00                	mov    (%eax),%eax
  80083e:	99                   	cltd   
}
  80083f:	5d                   	pop    %ebp
  800840:	c3                   	ret    

00800841 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800841:	55                   	push   %ebp
  800842:	89 e5                	mov    %esp,%ebp
  800844:	56                   	push   %esi
  800845:	53                   	push   %ebx
  800846:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800849:	eb 17                	jmp    800862 <vprintfmt+0x21>
			if (ch == '\0')
  80084b:	85 db                	test   %ebx,%ebx
  80084d:	0f 84 c1 03 00 00    	je     800c14 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800853:	83 ec 08             	sub    $0x8,%esp
  800856:	ff 75 0c             	pushl  0xc(%ebp)
  800859:	53                   	push   %ebx
  80085a:	8b 45 08             	mov    0x8(%ebp),%eax
  80085d:	ff d0                	call   *%eax
  80085f:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800862:	8b 45 10             	mov    0x10(%ebp),%eax
  800865:	8d 50 01             	lea    0x1(%eax),%edx
  800868:	89 55 10             	mov    %edx,0x10(%ebp)
  80086b:	8a 00                	mov    (%eax),%al
  80086d:	0f b6 d8             	movzbl %al,%ebx
  800870:	83 fb 25             	cmp    $0x25,%ebx
  800873:	75 d6                	jne    80084b <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800875:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800879:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800880:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800887:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80088e:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800895:	8b 45 10             	mov    0x10(%ebp),%eax
  800898:	8d 50 01             	lea    0x1(%eax),%edx
  80089b:	89 55 10             	mov    %edx,0x10(%ebp)
  80089e:	8a 00                	mov    (%eax),%al
  8008a0:	0f b6 d8             	movzbl %al,%ebx
  8008a3:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8008a6:	83 f8 5b             	cmp    $0x5b,%eax
  8008a9:	0f 87 3d 03 00 00    	ja     800bec <vprintfmt+0x3ab>
  8008af:	8b 04 85 d8 22 80 00 	mov    0x8022d8(,%eax,4),%eax
  8008b6:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8008b8:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8008bc:	eb d7                	jmp    800895 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8008be:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8008c2:	eb d1                	jmp    800895 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008c4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8008cb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8008ce:	89 d0                	mov    %edx,%eax
  8008d0:	c1 e0 02             	shl    $0x2,%eax
  8008d3:	01 d0                	add    %edx,%eax
  8008d5:	01 c0                	add    %eax,%eax
  8008d7:	01 d8                	add    %ebx,%eax
  8008d9:	83 e8 30             	sub    $0x30,%eax
  8008dc:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8008df:	8b 45 10             	mov    0x10(%ebp),%eax
  8008e2:	8a 00                	mov    (%eax),%al
  8008e4:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8008e7:	83 fb 2f             	cmp    $0x2f,%ebx
  8008ea:	7e 3e                	jle    80092a <vprintfmt+0xe9>
  8008ec:	83 fb 39             	cmp    $0x39,%ebx
  8008ef:	7f 39                	jg     80092a <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008f1:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8008f4:	eb d5                	jmp    8008cb <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8008f6:	8b 45 14             	mov    0x14(%ebp),%eax
  8008f9:	83 c0 04             	add    $0x4,%eax
  8008fc:	89 45 14             	mov    %eax,0x14(%ebp)
  8008ff:	8b 45 14             	mov    0x14(%ebp),%eax
  800902:	83 e8 04             	sub    $0x4,%eax
  800905:	8b 00                	mov    (%eax),%eax
  800907:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80090a:	eb 1f                	jmp    80092b <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80090c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800910:	79 83                	jns    800895 <vprintfmt+0x54>
				width = 0;
  800912:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800919:	e9 77 ff ff ff       	jmp    800895 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80091e:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800925:	e9 6b ff ff ff       	jmp    800895 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80092a:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80092b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80092f:	0f 89 60 ff ff ff    	jns    800895 <vprintfmt+0x54>
				width = precision, precision = -1;
  800935:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800938:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80093b:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800942:	e9 4e ff ff ff       	jmp    800895 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800947:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80094a:	e9 46 ff ff ff       	jmp    800895 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80094f:	8b 45 14             	mov    0x14(%ebp),%eax
  800952:	83 c0 04             	add    $0x4,%eax
  800955:	89 45 14             	mov    %eax,0x14(%ebp)
  800958:	8b 45 14             	mov    0x14(%ebp),%eax
  80095b:	83 e8 04             	sub    $0x4,%eax
  80095e:	8b 00                	mov    (%eax),%eax
  800960:	83 ec 08             	sub    $0x8,%esp
  800963:	ff 75 0c             	pushl  0xc(%ebp)
  800966:	50                   	push   %eax
  800967:	8b 45 08             	mov    0x8(%ebp),%eax
  80096a:	ff d0                	call   *%eax
  80096c:	83 c4 10             	add    $0x10,%esp
			break;
  80096f:	e9 9b 02 00 00       	jmp    800c0f <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800974:	8b 45 14             	mov    0x14(%ebp),%eax
  800977:	83 c0 04             	add    $0x4,%eax
  80097a:	89 45 14             	mov    %eax,0x14(%ebp)
  80097d:	8b 45 14             	mov    0x14(%ebp),%eax
  800980:	83 e8 04             	sub    $0x4,%eax
  800983:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800985:	85 db                	test   %ebx,%ebx
  800987:	79 02                	jns    80098b <vprintfmt+0x14a>
				err = -err;
  800989:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80098b:	83 fb 64             	cmp    $0x64,%ebx
  80098e:	7f 0b                	jg     80099b <vprintfmt+0x15a>
  800990:	8b 34 9d 20 21 80 00 	mov    0x802120(,%ebx,4),%esi
  800997:	85 f6                	test   %esi,%esi
  800999:	75 19                	jne    8009b4 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80099b:	53                   	push   %ebx
  80099c:	68 c5 22 80 00       	push   $0x8022c5
  8009a1:	ff 75 0c             	pushl  0xc(%ebp)
  8009a4:	ff 75 08             	pushl  0x8(%ebp)
  8009a7:	e8 70 02 00 00       	call   800c1c <printfmt>
  8009ac:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8009af:	e9 5b 02 00 00       	jmp    800c0f <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8009b4:	56                   	push   %esi
  8009b5:	68 ce 22 80 00       	push   $0x8022ce
  8009ba:	ff 75 0c             	pushl  0xc(%ebp)
  8009bd:	ff 75 08             	pushl  0x8(%ebp)
  8009c0:	e8 57 02 00 00       	call   800c1c <printfmt>
  8009c5:	83 c4 10             	add    $0x10,%esp
			break;
  8009c8:	e9 42 02 00 00       	jmp    800c0f <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8009cd:	8b 45 14             	mov    0x14(%ebp),%eax
  8009d0:	83 c0 04             	add    $0x4,%eax
  8009d3:	89 45 14             	mov    %eax,0x14(%ebp)
  8009d6:	8b 45 14             	mov    0x14(%ebp),%eax
  8009d9:	83 e8 04             	sub    $0x4,%eax
  8009dc:	8b 30                	mov    (%eax),%esi
  8009de:	85 f6                	test   %esi,%esi
  8009e0:	75 05                	jne    8009e7 <vprintfmt+0x1a6>
				p = "(null)";
  8009e2:	be d1 22 80 00       	mov    $0x8022d1,%esi
			if (width > 0 && padc != '-')
  8009e7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009eb:	7e 6d                	jle    800a5a <vprintfmt+0x219>
  8009ed:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8009f1:	74 67                	je     800a5a <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8009f3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009f6:	83 ec 08             	sub    $0x8,%esp
  8009f9:	50                   	push   %eax
  8009fa:	56                   	push   %esi
  8009fb:	e8 1e 03 00 00       	call   800d1e <strnlen>
  800a00:	83 c4 10             	add    $0x10,%esp
  800a03:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a06:	eb 16                	jmp    800a1e <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a08:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a0c:	83 ec 08             	sub    $0x8,%esp
  800a0f:	ff 75 0c             	pushl  0xc(%ebp)
  800a12:	50                   	push   %eax
  800a13:	8b 45 08             	mov    0x8(%ebp),%eax
  800a16:	ff d0                	call   *%eax
  800a18:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a1b:	ff 4d e4             	decl   -0x1c(%ebp)
  800a1e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a22:	7f e4                	jg     800a08 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a24:	eb 34                	jmp    800a5a <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a26:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a2a:	74 1c                	je     800a48 <vprintfmt+0x207>
  800a2c:	83 fb 1f             	cmp    $0x1f,%ebx
  800a2f:	7e 05                	jle    800a36 <vprintfmt+0x1f5>
  800a31:	83 fb 7e             	cmp    $0x7e,%ebx
  800a34:	7e 12                	jle    800a48 <vprintfmt+0x207>
					putch('?', putdat);
  800a36:	83 ec 08             	sub    $0x8,%esp
  800a39:	ff 75 0c             	pushl  0xc(%ebp)
  800a3c:	6a 3f                	push   $0x3f
  800a3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a41:	ff d0                	call   *%eax
  800a43:	83 c4 10             	add    $0x10,%esp
  800a46:	eb 0f                	jmp    800a57 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a48:	83 ec 08             	sub    $0x8,%esp
  800a4b:	ff 75 0c             	pushl  0xc(%ebp)
  800a4e:	53                   	push   %ebx
  800a4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a52:	ff d0                	call   *%eax
  800a54:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a57:	ff 4d e4             	decl   -0x1c(%ebp)
  800a5a:	89 f0                	mov    %esi,%eax
  800a5c:	8d 70 01             	lea    0x1(%eax),%esi
  800a5f:	8a 00                	mov    (%eax),%al
  800a61:	0f be d8             	movsbl %al,%ebx
  800a64:	85 db                	test   %ebx,%ebx
  800a66:	74 24                	je     800a8c <vprintfmt+0x24b>
  800a68:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a6c:	78 b8                	js     800a26 <vprintfmt+0x1e5>
  800a6e:	ff 4d e0             	decl   -0x20(%ebp)
  800a71:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a75:	79 af                	jns    800a26 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a77:	eb 13                	jmp    800a8c <vprintfmt+0x24b>
				putch(' ', putdat);
  800a79:	83 ec 08             	sub    $0x8,%esp
  800a7c:	ff 75 0c             	pushl  0xc(%ebp)
  800a7f:	6a 20                	push   $0x20
  800a81:	8b 45 08             	mov    0x8(%ebp),%eax
  800a84:	ff d0                	call   *%eax
  800a86:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a89:	ff 4d e4             	decl   -0x1c(%ebp)
  800a8c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a90:	7f e7                	jg     800a79 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a92:	e9 78 01 00 00       	jmp    800c0f <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a97:	83 ec 08             	sub    $0x8,%esp
  800a9a:	ff 75 e8             	pushl  -0x18(%ebp)
  800a9d:	8d 45 14             	lea    0x14(%ebp),%eax
  800aa0:	50                   	push   %eax
  800aa1:	e8 3c fd ff ff       	call   8007e2 <getint>
  800aa6:	83 c4 10             	add    $0x10,%esp
  800aa9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800aac:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800aaf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ab2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ab5:	85 d2                	test   %edx,%edx
  800ab7:	79 23                	jns    800adc <vprintfmt+0x29b>
				putch('-', putdat);
  800ab9:	83 ec 08             	sub    $0x8,%esp
  800abc:	ff 75 0c             	pushl  0xc(%ebp)
  800abf:	6a 2d                	push   $0x2d
  800ac1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac4:	ff d0                	call   *%eax
  800ac6:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800ac9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800acc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800acf:	f7 d8                	neg    %eax
  800ad1:	83 d2 00             	adc    $0x0,%edx
  800ad4:	f7 da                	neg    %edx
  800ad6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ad9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800adc:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ae3:	e9 bc 00 00 00       	jmp    800ba4 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800ae8:	83 ec 08             	sub    $0x8,%esp
  800aeb:	ff 75 e8             	pushl  -0x18(%ebp)
  800aee:	8d 45 14             	lea    0x14(%ebp),%eax
  800af1:	50                   	push   %eax
  800af2:	e8 84 fc ff ff       	call   80077b <getuint>
  800af7:	83 c4 10             	add    $0x10,%esp
  800afa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800afd:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b00:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b07:	e9 98 00 00 00       	jmp    800ba4 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b0c:	83 ec 08             	sub    $0x8,%esp
  800b0f:	ff 75 0c             	pushl  0xc(%ebp)
  800b12:	6a 58                	push   $0x58
  800b14:	8b 45 08             	mov    0x8(%ebp),%eax
  800b17:	ff d0                	call   *%eax
  800b19:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b1c:	83 ec 08             	sub    $0x8,%esp
  800b1f:	ff 75 0c             	pushl  0xc(%ebp)
  800b22:	6a 58                	push   $0x58
  800b24:	8b 45 08             	mov    0x8(%ebp),%eax
  800b27:	ff d0                	call   *%eax
  800b29:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b2c:	83 ec 08             	sub    $0x8,%esp
  800b2f:	ff 75 0c             	pushl  0xc(%ebp)
  800b32:	6a 58                	push   $0x58
  800b34:	8b 45 08             	mov    0x8(%ebp),%eax
  800b37:	ff d0                	call   *%eax
  800b39:	83 c4 10             	add    $0x10,%esp
			break;
  800b3c:	e9 ce 00 00 00       	jmp    800c0f <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b41:	83 ec 08             	sub    $0x8,%esp
  800b44:	ff 75 0c             	pushl  0xc(%ebp)
  800b47:	6a 30                	push   $0x30
  800b49:	8b 45 08             	mov    0x8(%ebp),%eax
  800b4c:	ff d0                	call   *%eax
  800b4e:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b51:	83 ec 08             	sub    $0x8,%esp
  800b54:	ff 75 0c             	pushl  0xc(%ebp)
  800b57:	6a 78                	push   $0x78
  800b59:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5c:	ff d0                	call   *%eax
  800b5e:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b61:	8b 45 14             	mov    0x14(%ebp),%eax
  800b64:	83 c0 04             	add    $0x4,%eax
  800b67:	89 45 14             	mov    %eax,0x14(%ebp)
  800b6a:	8b 45 14             	mov    0x14(%ebp),%eax
  800b6d:	83 e8 04             	sub    $0x4,%eax
  800b70:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b72:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b75:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b7c:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b83:	eb 1f                	jmp    800ba4 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b85:	83 ec 08             	sub    $0x8,%esp
  800b88:	ff 75 e8             	pushl  -0x18(%ebp)
  800b8b:	8d 45 14             	lea    0x14(%ebp),%eax
  800b8e:	50                   	push   %eax
  800b8f:	e8 e7 fb ff ff       	call   80077b <getuint>
  800b94:	83 c4 10             	add    $0x10,%esp
  800b97:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b9a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b9d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800ba4:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800ba8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800bab:	83 ec 04             	sub    $0x4,%esp
  800bae:	52                   	push   %edx
  800baf:	ff 75 e4             	pushl  -0x1c(%ebp)
  800bb2:	50                   	push   %eax
  800bb3:	ff 75 f4             	pushl  -0xc(%ebp)
  800bb6:	ff 75 f0             	pushl  -0x10(%ebp)
  800bb9:	ff 75 0c             	pushl  0xc(%ebp)
  800bbc:	ff 75 08             	pushl  0x8(%ebp)
  800bbf:	e8 00 fb ff ff       	call   8006c4 <printnum>
  800bc4:	83 c4 20             	add    $0x20,%esp
			break;
  800bc7:	eb 46                	jmp    800c0f <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800bc9:	83 ec 08             	sub    $0x8,%esp
  800bcc:	ff 75 0c             	pushl  0xc(%ebp)
  800bcf:	53                   	push   %ebx
  800bd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd3:	ff d0                	call   *%eax
  800bd5:	83 c4 10             	add    $0x10,%esp
			break;
  800bd8:	eb 35                	jmp    800c0f <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800bda:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800be1:	eb 2c                	jmp    800c0f <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800be3:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800bea:	eb 23                	jmp    800c0f <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800bec:	83 ec 08             	sub    $0x8,%esp
  800bef:	ff 75 0c             	pushl  0xc(%ebp)
  800bf2:	6a 25                	push   $0x25
  800bf4:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf7:	ff d0                	call   *%eax
  800bf9:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800bfc:	ff 4d 10             	decl   0x10(%ebp)
  800bff:	eb 03                	jmp    800c04 <vprintfmt+0x3c3>
  800c01:	ff 4d 10             	decl   0x10(%ebp)
  800c04:	8b 45 10             	mov    0x10(%ebp),%eax
  800c07:	48                   	dec    %eax
  800c08:	8a 00                	mov    (%eax),%al
  800c0a:	3c 25                	cmp    $0x25,%al
  800c0c:	75 f3                	jne    800c01 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c0e:	90                   	nop
		}
	}
  800c0f:	e9 35 fc ff ff       	jmp    800849 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c14:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c15:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c18:	5b                   	pop    %ebx
  800c19:	5e                   	pop    %esi
  800c1a:	5d                   	pop    %ebp
  800c1b:	c3                   	ret    

00800c1c <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c1c:	55                   	push   %ebp
  800c1d:	89 e5                	mov    %esp,%ebp
  800c1f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c22:	8d 45 10             	lea    0x10(%ebp),%eax
  800c25:	83 c0 04             	add    $0x4,%eax
  800c28:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c2b:	8b 45 10             	mov    0x10(%ebp),%eax
  800c2e:	ff 75 f4             	pushl  -0xc(%ebp)
  800c31:	50                   	push   %eax
  800c32:	ff 75 0c             	pushl  0xc(%ebp)
  800c35:	ff 75 08             	pushl  0x8(%ebp)
  800c38:	e8 04 fc ff ff       	call   800841 <vprintfmt>
  800c3d:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c40:	90                   	nop
  800c41:	c9                   	leave  
  800c42:	c3                   	ret    

00800c43 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c43:	55                   	push   %ebp
  800c44:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c46:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c49:	8b 40 08             	mov    0x8(%eax),%eax
  800c4c:	8d 50 01             	lea    0x1(%eax),%edx
  800c4f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c52:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c55:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c58:	8b 10                	mov    (%eax),%edx
  800c5a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c5d:	8b 40 04             	mov    0x4(%eax),%eax
  800c60:	39 c2                	cmp    %eax,%edx
  800c62:	73 12                	jae    800c76 <sprintputch+0x33>
		*b->buf++ = ch;
  800c64:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c67:	8b 00                	mov    (%eax),%eax
  800c69:	8d 48 01             	lea    0x1(%eax),%ecx
  800c6c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c6f:	89 0a                	mov    %ecx,(%edx)
  800c71:	8b 55 08             	mov    0x8(%ebp),%edx
  800c74:	88 10                	mov    %dl,(%eax)
}
  800c76:	90                   	nop
  800c77:	5d                   	pop    %ebp
  800c78:	c3                   	ret    

00800c79 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c79:	55                   	push   %ebp
  800c7a:	89 e5                	mov    %esp,%ebp
  800c7c:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c82:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c85:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c88:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8e:	01 d0                	add    %edx,%eax
  800c90:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c93:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c9a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c9e:	74 06                	je     800ca6 <vsnprintf+0x2d>
  800ca0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ca4:	7f 07                	jg     800cad <vsnprintf+0x34>
		return -E_INVAL;
  800ca6:	b8 03 00 00 00       	mov    $0x3,%eax
  800cab:	eb 20                	jmp    800ccd <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800cad:	ff 75 14             	pushl  0x14(%ebp)
  800cb0:	ff 75 10             	pushl  0x10(%ebp)
  800cb3:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800cb6:	50                   	push   %eax
  800cb7:	68 43 0c 80 00       	push   $0x800c43
  800cbc:	e8 80 fb ff ff       	call   800841 <vprintfmt>
  800cc1:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800cc4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800cc7:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800cca:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ccd:	c9                   	leave  
  800cce:	c3                   	ret    

00800ccf <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ccf:	55                   	push   %ebp
  800cd0:	89 e5                	mov    %esp,%ebp
  800cd2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800cd5:	8d 45 10             	lea    0x10(%ebp),%eax
  800cd8:	83 c0 04             	add    $0x4,%eax
  800cdb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800cde:	8b 45 10             	mov    0x10(%ebp),%eax
  800ce1:	ff 75 f4             	pushl  -0xc(%ebp)
  800ce4:	50                   	push   %eax
  800ce5:	ff 75 0c             	pushl  0xc(%ebp)
  800ce8:	ff 75 08             	pushl  0x8(%ebp)
  800ceb:	e8 89 ff ff ff       	call   800c79 <vsnprintf>
  800cf0:	83 c4 10             	add    $0x10,%esp
  800cf3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800cf6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cf9:	c9                   	leave  
  800cfa:	c3                   	ret    

00800cfb <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800cfb:	55                   	push   %ebp
  800cfc:	89 e5                	mov    %esp,%ebp
  800cfe:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d01:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d08:	eb 06                	jmp    800d10 <strlen+0x15>
		n++;
  800d0a:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d0d:	ff 45 08             	incl   0x8(%ebp)
  800d10:	8b 45 08             	mov    0x8(%ebp),%eax
  800d13:	8a 00                	mov    (%eax),%al
  800d15:	84 c0                	test   %al,%al
  800d17:	75 f1                	jne    800d0a <strlen+0xf>
		n++;
	return n;
  800d19:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d1c:	c9                   	leave  
  800d1d:	c3                   	ret    

00800d1e <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d1e:	55                   	push   %ebp
  800d1f:	89 e5                	mov    %esp,%ebp
  800d21:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d24:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d2b:	eb 09                	jmp    800d36 <strnlen+0x18>
		n++;
  800d2d:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d30:	ff 45 08             	incl   0x8(%ebp)
  800d33:	ff 4d 0c             	decl   0xc(%ebp)
  800d36:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d3a:	74 09                	je     800d45 <strnlen+0x27>
  800d3c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3f:	8a 00                	mov    (%eax),%al
  800d41:	84 c0                	test   %al,%al
  800d43:	75 e8                	jne    800d2d <strnlen+0xf>
		n++;
	return n;
  800d45:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d48:	c9                   	leave  
  800d49:	c3                   	ret    

00800d4a <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d4a:	55                   	push   %ebp
  800d4b:	89 e5                	mov    %esp,%ebp
  800d4d:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d50:	8b 45 08             	mov    0x8(%ebp),%eax
  800d53:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d56:	90                   	nop
  800d57:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5a:	8d 50 01             	lea    0x1(%eax),%edx
  800d5d:	89 55 08             	mov    %edx,0x8(%ebp)
  800d60:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d63:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d66:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d69:	8a 12                	mov    (%edx),%dl
  800d6b:	88 10                	mov    %dl,(%eax)
  800d6d:	8a 00                	mov    (%eax),%al
  800d6f:	84 c0                	test   %al,%al
  800d71:	75 e4                	jne    800d57 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d73:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d76:	c9                   	leave  
  800d77:	c3                   	ret    

00800d78 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d78:	55                   	push   %ebp
  800d79:	89 e5                	mov    %esp,%ebp
  800d7b:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d81:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d84:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d8b:	eb 1f                	jmp    800dac <strncpy+0x34>
		*dst++ = *src;
  800d8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d90:	8d 50 01             	lea    0x1(%eax),%edx
  800d93:	89 55 08             	mov    %edx,0x8(%ebp)
  800d96:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d99:	8a 12                	mov    (%edx),%dl
  800d9b:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800da0:	8a 00                	mov    (%eax),%al
  800da2:	84 c0                	test   %al,%al
  800da4:	74 03                	je     800da9 <strncpy+0x31>
			src++;
  800da6:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800da9:	ff 45 fc             	incl   -0x4(%ebp)
  800dac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800daf:	3b 45 10             	cmp    0x10(%ebp),%eax
  800db2:	72 d9                	jb     800d8d <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800db4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800db7:	c9                   	leave  
  800db8:	c3                   	ret    

00800db9 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800db9:	55                   	push   %ebp
  800dba:	89 e5                	mov    %esp,%ebp
  800dbc:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800dbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800dc5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dc9:	74 30                	je     800dfb <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800dcb:	eb 16                	jmp    800de3 <strlcpy+0x2a>
			*dst++ = *src++;
  800dcd:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd0:	8d 50 01             	lea    0x1(%eax),%edx
  800dd3:	89 55 08             	mov    %edx,0x8(%ebp)
  800dd6:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dd9:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ddc:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ddf:	8a 12                	mov    (%edx),%dl
  800de1:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800de3:	ff 4d 10             	decl   0x10(%ebp)
  800de6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dea:	74 09                	je     800df5 <strlcpy+0x3c>
  800dec:	8b 45 0c             	mov    0xc(%ebp),%eax
  800def:	8a 00                	mov    (%eax),%al
  800df1:	84 c0                	test   %al,%al
  800df3:	75 d8                	jne    800dcd <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800df5:	8b 45 08             	mov    0x8(%ebp),%eax
  800df8:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800dfb:	8b 55 08             	mov    0x8(%ebp),%edx
  800dfe:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e01:	29 c2                	sub    %eax,%edx
  800e03:	89 d0                	mov    %edx,%eax
}
  800e05:	c9                   	leave  
  800e06:	c3                   	ret    

00800e07 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e07:	55                   	push   %ebp
  800e08:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e0a:	eb 06                	jmp    800e12 <strcmp+0xb>
		p++, q++;
  800e0c:	ff 45 08             	incl   0x8(%ebp)
  800e0f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e12:	8b 45 08             	mov    0x8(%ebp),%eax
  800e15:	8a 00                	mov    (%eax),%al
  800e17:	84 c0                	test   %al,%al
  800e19:	74 0e                	je     800e29 <strcmp+0x22>
  800e1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1e:	8a 10                	mov    (%eax),%dl
  800e20:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e23:	8a 00                	mov    (%eax),%al
  800e25:	38 c2                	cmp    %al,%dl
  800e27:	74 e3                	je     800e0c <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e29:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2c:	8a 00                	mov    (%eax),%al
  800e2e:	0f b6 d0             	movzbl %al,%edx
  800e31:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e34:	8a 00                	mov    (%eax),%al
  800e36:	0f b6 c0             	movzbl %al,%eax
  800e39:	29 c2                	sub    %eax,%edx
  800e3b:	89 d0                	mov    %edx,%eax
}
  800e3d:	5d                   	pop    %ebp
  800e3e:	c3                   	ret    

00800e3f <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e3f:	55                   	push   %ebp
  800e40:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e42:	eb 09                	jmp    800e4d <strncmp+0xe>
		n--, p++, q++;
  800e44:	ff 4d 10             	decl   0x10(%ebp)
  800e47:	ff 45 08             	incl   0x8(%ebp)
  800e4a:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e4d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e51:	74 17                	je     800e6a <strncmp+0x2b>
  800e53:	8b 45 08             	mov    0x8(%ebp),%eax
  800e56:	8a 00                	mov    (%eax),%al
  800e58:	84 c0                	test   %al,%al
  800e5a:	74 0e                	je     800e6a <strncmp+0x2b>
  800e5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5f:	8a 10                	mov    (%eax),%dl
  800e61:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e64:	8a 00                	mov    (%eax),%al
  800e66:	38 c2                	cmp    %al,%dl
  800e68:	74 da                	je     800e44 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e6a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e6e:	75 07                	jne    800e77 <strncmp+0x38>
		return 0;
  800e70:	b8 00 00 00 00       	mov    $0x0,%eax
  800e75:	eb 14                	jmp    800e8b <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e77:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7a:	8a 00                	mov    (%eax),%al
  800e7c:	0f b6 d0             	movzbl %al,%edx
  800e7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e82:	8a 00                	mov    (%eax),%al
  800e84:	0f b6 c0             	movzbl %al,%eax
  800e87:	29 c2                	sub    %eax,%edx
  800e89:	89 d0                	mov    %edx,%eax
}
  800e8b:	5d                   	pop    %ebp
  800e8c:	c3                   	ret    

00800e8d <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e8d:	55                   	push   %ebp
  800e8e:	89 e5                	mov    %esp,%ebp
  800e90:	83 ec 04             	sub    $0x4,%esp
  800e93:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e96:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e99:	eb 12                	jmp    800ead <strchr+0x20>
		if (*s == c)
  800e9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9e:	8a 00                	mov    (%eax),%al
  800ea0:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ea3:	75 05                	jne    800eaa <strchr+0x1d>
			return (char *) s;
  800ea5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea8:	eb 11                	jmp    800ebb <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800eaa:	ff 45 08             	incl   0x8(%ebp)
  800ead:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb0:	8a 00                	mov    (%eax),%al
  800eb2:	84 c0                	test   %al,%al
  800eb4:	75 e5                	jne    800e9b <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800eb6:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ebb:	c9                   	leave  
  800ebc:	c3                   	ret    

00800ebd <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800ebd:	55                   	push   %ebp
  800ebe:	89 e5                	mov    %esp,%ebp
  800ec0:	83 ec 04             	sub    $0x4,%esp
  800ec3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec6:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ec9:	eb 0d                	jmp    800ed8 <strfind+0x1b>
		if (*s == c)
  800ecb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ece:	8a 00                	mov    (%eax),%al
  800ed0:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ed3:	74 0e                	je     800ee3 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800ed5:	ff 45 08             	incl   0x8(%ebp)
  800ed8:	8b 45 08             	mov    0x8(%ebp),%eax
  800edb:	8a 00                	mov    (%eax),%al
  800edd:	84 c0                	test   %al,%al
  800edf:	75 ea                	jne    800ecb <strfind+0xe>
  800ee1:	eb 01                	jmp    800ee4 <strfind+0x27>
		if (*s == c)
			break;
  800ee3:	90                   	nop
	return (char *) s;
  800ee4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ee7:	c9                   	leave  
  800ee8:	c3                   	ret    

00800ee9 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800ee9:	55                   	push   %ebp
  800eea:	89 e5                	mov    %esp,%ebp
  800eec:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800eef:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800ef5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ef9:	76 63                	jbe    800f5e <memset+0x75>
		uint64 data_block = c;
  800efb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800efe:	99                   	cltd   
  800eff:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f02:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f05:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f08:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f0b:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f0f:	c1 e0 08             	shl    $0x8,%eax
  800f12:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f15:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f18:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f1b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f1e:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f22:	c1 e0 10             	shl    $0x10,%eax
  800f25:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f28:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f2b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f2e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f31:	89 c2                	mov    %eax,%edx
  800f33:	b8 00 00 00 00       	mov    $0x0,%eax
  800f38:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f3b:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f3e:	eb 18                	jmp    800f58 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f40:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f43:	8d 41 08             	lea    0x8(%ecx),%eax
  800f46:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f4c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f4f:	89 01                	mov    %eax,(%ecx)
  800f51:	89 51 04             	mov    %edx,0x4(%ecx)
  800f54:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f58:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f5c:	77 e2                	ja     800f40 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f5e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f62:	74 23                	je     800f87 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f64:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f67:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f6a:	eb 0e                	jmp    800f7a <memset+0x91>
			*p8++ = (uint8)c;
  800f6c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f6f:	8d 50 01             	lea    0x1(%eax),%edx
  800f72:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f75:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f78:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f7a:	8b 45 10             	mov    0x10(%ebp),%eax
  800f7d:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f80:	89 55 10             	mov    %edx,0x10(%ebp)
  800f83:	85 c0                	test   %eax,%eax
  800f85:	75 e5                	jne    800f6c <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f87:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f8a:	c9                   	leave  
  800f8b:	c3                   	ret    

00800f8c <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f8c:	55                   	push   %ebp
  800f8d:	89 e5                	mov    %esp,%ebp
  800f8f:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f92:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f95:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f98:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f9e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fa2:	76 24                	jbe    800fc8 <memcpy+0x3c>
		while(n >= 8){
  800fa4:	eb 1c                	jmp    800fc2 <memcpy+0x36>
			*d64 = *s64;
  800fa6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fa9:	8b 50 04             	mov    0x4(%eax),%edx
  800fac:	8b 00                	mov    (%eax),%eax
  800fae:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800fb1:	89 01                	mov    %eax,(%ecx)
  800fb3:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800fb6:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800fba:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800fbe:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800fc2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fc6:	77 de                	ja     800fa6 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800fc8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fcc:	74 31                	je     800fff <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800fce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fd1:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800fd4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fd7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800fda:	eb 16                	jmp    800ff2 <memcpy+0x66>
			*d8++ = *s8++;
  800fdc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fdf:	8d 50 01             	lea    0x1(%eax),%edx
  800fe2:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800fe5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fe8:	8d 4a 01             	lea    0x1(%edx),%ecx
  800feb:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800fee:	8a 12                	mov    (%edx),%dl
  800ff0:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800ff2:	8b 45 10             	mov    0x10(%ebp),%eax
  800ff5:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ff8:	89 55 10             	mov    %edx,0x10(%ebp)
  800ffb:	85 c0                	test   %eax,%eax
  800ffd:	75 dd                	jne    800fdc <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800fff:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801002:	c9                   	leave  
  801003:	c3                   	ret    

00801004 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801004:	55                   	push   %ebp
  801005:	89 e5                	mov    %esp,%ebp
  801007:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80100a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80100d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801010:	8b 45 08             	mov    0x8(%ebp),%eax
  801013:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801016:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801019:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80101c:	73 50                	jae    80106e <memmove+0x6a>
  80101e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801021:	8b 45 10             	mov    0x10(%ebp),%eax
  801024:	01 d0                	add    %edx,%eax
  801026:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801029:	76 43                	jbe    80106e <memmove+0x6a>
		s += n;
  80102b:	8b 45 10             	mov    0x10(%ebp),%eax
  80102e:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801031:	8b 45 10             	mov    0x10(%ebp),%eax
  801034:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801037:	eb 10                	jmp    801049 <memmove+0x45>
			*--d = *--s;
  801039:	ff 4d f8             	decl   -0x8(%ebp)
  80103c:	ff 4d fc             	decl   -0x4(%ebp)
  80103f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801042:	8a 10                	mov    (%eax),%dl
  801044:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801047:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801049:	8b 45 10             	mov    0x10(%ebp),%eax
  80104c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80104f:	89 55 10             	mov    %edx,0x10(%ebp)
  801052:	85 c0                	test   %eax,%eax
  801054:	75 e3                	jne    801039 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801056:	eb 23                	jmp    80107b <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801058:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80105b:	8d 50 01             	lea    0x1(%eax),%edx
  80105e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801061:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801064:	8d 4a 01             	lea    0x1(%edx),%ecx
  801067:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80106a:	8a 12                	mov    (%edx),%dl
  80106c:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80106e:	8b 45 10             	mov    0x10(%ebp),%eax
  801071:	8d 50 ff             	lea    -0x1(%eax),%edx
  801074:	89 55 10             	mov    %edx,0x10(%ebp)
  801077:	85 c0                	test   %eax,%eax
  801079:	75 dd                	jne    801058 <memmove+0x54>
			*d++ = *s++;

	return dst;
  80107b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80107e:	c9                   	leave  
  80107f:	c3                   	ret    

00801080 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801080:	55                   	push   %ebp
  801081:	89 e5                	mov    %esp,%ebp
  801083:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801086:	8b 45 08             	mov    0x8(%ebp),%eax
  801089:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80108c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80108f:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801092:	eb 2a                	jmp    8010be <memcmp+0x3e>
		if (*s1 != *s2)
  801094:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801097:	8a 10                	mov    (%eax),%dl
  801099:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80109c:	8a 00                	mov    (%eax),%al
  80109e:	38 c2                	cmp    %al,%dl
  8010a0:	74 16                	je     8010b8 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010a2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010a5:	8a 00                	mov    (%eax),%al
  8010a7:	0f b6 d0             	movzbl %al,%edx
  8010aa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ad:	8a 00                	mov    (%eax),%al
  8010af:	0f b6 c0             	movzbl %al,%eax
  8010b2:	29 c2                	sub    %eax,%edx
  8010b4:	89 d0                	mov    %edx,%eax
  8010b6:	eb 18                	jmp    8010d0 <memcmp+0x50>
		s1++, s2++;
  8010b8:	ff 45 fc             	incl   -0x4(%ebp)
  8010bb:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8010be:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010c4:	89 55 10             	mov    %edx,0x10(%ebp)
  8010c7:	85 c0                	test   %eax,%eax
  8010c9:	75 c9                	jne    801094 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010cb:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010d0:	c9                   	leave  
  8010d1:	c3                   	ret    

008010d2 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8010d2:	55                   	push   %ebp
  8010d3:	89 e5                	mov    %esp,%ebp
  8010d5:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010d8:	8b 55 08             	mov    0x8(%ebp),%edx
  8010db:	8b 45 10             	mov    0x10(%ebp),%eax
  8010de:	01 d0                	add    %edx,%eax
  8010e0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010e3:	eb 15                	jmp    8010fa <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e8:	8a 00                	mov    (%eax),%al
  8010ea:	0f b6 d0             	movzbl %al,%edx
  8010ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010f0:	0f b6 c0             	movzbl %al,%eax
  8010f3:	39 c2                	cmp    %eax,%edx
  8010f5:	74 0d                	je     801104 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8010f7:	ff 45 08             	incl   0x8(%ebp)
  8010fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8010fd:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801100:	72 e3                	jb     8010e5 <memfind+0x13>
  801102:	eb 01                	jmp    801105 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801104:	90                   	nop
	return (void *) s;
  801105:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801108:	c9                   	leave  
  801109:	c3                   	ret    

0080110a <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80110a:	55                   	push   %ebp
  80110b:	89 e5                	mov    %esp,%ebp
  80110d:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801110:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801117:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80111e:	eb 03                	jmp    801123 <strtol+0x19>
		s++;
  801120:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801123:	8b 45 08             	mov    0x8(%ebp),%eax
  801126:	8a 00                	mov    (%eax),%al
  801128:	3c 20                	cmp    $0x20,%al
  80112a:	74 f4                	je     801120 <strtol+0x16>
  80112c:	8b 45 08             	mov    0x8(%ebp),%eax
  80112f:	8a 00                	mov    (%eax),%al
  801131:	3c 09                	cmp    $0x9,%al
  801133:	74 eb                	je     801120 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801135:	8b 45 08             	mov    0x8(%ebp),%eax
  801138:	8a 00                	mov    (%eax),%al
  80113a:	3c 2b                	cmp    $0x2b,%al
  80113c:	75 05                	jne    801143 <strtol+0x39>
		s++;
  80113e:	ff 45 08             	incl   0x8(%ebp)
  801141:	eb 13                	jmp    801156 <strtol+0x4c>
	else if (*s == '-')
  801143:	8b 45 08             	mov    0x8(%ebp),%eax
  801146:	8a 00                	mov    (%eax),%al
  801148:	3c 2d                	cmp    $0x2d,%al
  80114a:	75 0a                	jne    801156 <strtol+0x4c>
		s++, neg = 1;
  80114c:	ff 45 08             	incl   0x8(%ebp)
  80114f:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801156:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80115a:	74 06                	je     801162 <strtol+0x58>
  80115c:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801160:	75 20                	jne    801182 <strtol+0x78>
  801162:	8b 45 08             	mov    0x8(%ebp),%eax
  801165:	8a 00                	mov    (%eax),%al
  801167:	3c 30                	cmp    $0x30,%al
  801169:	75 17                	jne    801182 <strtol+0x78>
  80116b:	8b 45 08             	mov    0x8(%ebp),%eax
  80116e:	40                   	inc    %eax
  80116f:	8a 00                	mov    (%eax),%al
  801171:	3c 78                	cmp    $0x78,%al
  801173:	75 0d                	jne    801182 <strtol+0x78>
		s += 2, base = 16;
  801175:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801179:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801180:	eb 28                	jmp    8011aa <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801182:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801186:	75 15                	jne    80119d <strtol+0x93>
  801188:	8b 45 08             	mov    0x8(%ebp),%eax
  80118b:	8a 00                	mov    (%eax),%al
  80118d:	3c 30                	cmp    $0x30,%al
  80118f:	75 0c                	jne    80119d <strtol+0x93>
		s++, base = 8;
  801191:	ff 45 08             	incl   0x8(%ebp)
  801194:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80119b:	eb 0d                	jmp    8011aa <strtol+0xa0>
	else if (base == 0)
  80119d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011a1:	75 07                	jne    8011aa <strtol+0xa0>
		base = 10;
  8011a3:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ad:	8a 00                	mov    (%eax),%al
  8011af:	3c 2f                	cmp    $0x2f,%al
  8011b1:	7e 19                	jle    8011cc <strtol+0xc2>
  8011b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b6:	8a 00                	mov    (%eax),%al
  8011b8:	3c 39                	cmp    $0x39,%al
  8011ba:	7f 10                	jg     8011cc <strtol+0xc2>
			dig = *s - '0';
  8011bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bf:	8a 00                	mov    (%eax),%al
  8011c1:	0f be c0             	movsbl %al,%eax
  8011c4:	83 e8 30             	sub    $0x30,%eax
  8011c7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011ca:	eb 42                	jmp    80120e <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cf:	8a 00                	mov    (%eax),%al
  8011d1:	3c 60                	cmp    $0x60,%al
  8011d3:	7e 19                	jle    8011ee <strtol+0xe4>
  8011d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d8:	8a 00                	mov    (%eax),%al
  8011da:	3c 7a                	cmp    $0x7a,%al
  8011dc:	7f 10                	jg     8011ee <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011de:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e1:	8a 00                	mov    (%eax),%al
  8011e3:	0f be c0             	movsbl %al,%eax
  8011e6:	83 e8 57             	sub    $0x57,%eax
  8011e9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011ec:	eb 20                	jmp    80120e <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8011ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f1:	8a 00                	mov    (%eax),%al
  8011f3:	3c 40                	cmp    $0x40,%al
  8011f5:	7e 39                	jle    801230 <strtol+0x126>
  8011f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fa:	8a 00                	mov    (%eax),%al
  8011fc:	3c 5a                	cmp    $0x5a,%al
  8011fe:	7f 30                	jg     801230 <strtol+0x126>
			dig = *s - 'A' + 10;
  801200:	8b 45 08             	mov    0x8(%ebp),%eax
  801203:	8a 00                	mov    (%eax),%al
  801205:	0f be c0             	movsbl %al,%eax
  801208:	83 e8 37             	sub    $0x37,%eax
  80120b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80120e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801211:	3b 45 10             	cmp    0x10(%ebp),%eax
  801214:	7d 19                	jge    80122f <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801216:	ff 45 08             	incl   0x8(%ebp)
  801219:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80121c:	0f af 45 10          	imul   0x10(%ebp),%eax
  801220:	89 c2                	mov    %eax,%edx
  801222:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801225:	01 d0                	add    %edx,%eax
  801227:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80122a:	e9 7b ff ff ff       	jmp    8011aa <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80122f:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801230:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801234:	74 08                	je     80123e <strtol+0x134>
		*endptr = (char *) s;
  801236:	8b 45 0c             	mov    0xc(%ebp),%eax
  801239:	8b 55 08             	mov    0x8(%ebp),%edx
  80123c:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80123e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801242:	74 07                	je     80124b <strtol+0x141>
  801244:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801247:	f7 d8                	neg    %eax
  801249:	eb 03                	jmp    80124e <strtol+0x144>
  80124b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80124e:	c9                   	leave  
  80124f:	c3                   	ret    

00801250 <ltostr>:

void
ltostr(long value, char *str)
{
  801250:	55                   	push   %ebp
  801251:	89 e5                	mov    %esp,%ebp
  801253:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801256:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80125d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801264:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801268:	79 13                	jns    80127d <ltostr+0x2d>
	{
		neg = 1;
  80126a:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801271:	8b 45 0c             	mov    0xc(%ebp),%eax
  801274:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801277:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80127a:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80127d:	8b 45 08             	mov    0x8(%ebp),%eax
  801280:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801285:	99                   	cltd   
  801286:	f7 f9                	idiv   %ecx
  801288:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80128b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80128e:	8d 50 01             	lea    0x1(%eax),%edx
  801291:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801294:	89 c2                	mov    %eax,%edx
  801296:	8b 45 0c             	mov    0xc(%ebp),%eax
  801299:	01 d0                	add    %edx,%eax
  80129b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80129e:	83 c2 30             	add    $0x30,%edx
  8012a1:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012a3:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012a6:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012ab:	f7 e9                	imul   %ecx
  8012ad:	c1 fa 02             	sar    $0x2,%edx
  8012b0:	89 c8                	mov    %ecx,%eax
  8012b2:	c1 f8 1f             	sar    $0x1f,%eax
  8012b5:	29 c2                	sub    %eax,%edx
  8012b7:	89 d0                	mov    %edx,%eax
  8012b9:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8012bc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012c0:	75 bb                	jne    80127d <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8012c2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012c9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012cc:	48                   	dec    %eax
  8012cd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8012d0:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012d4:	74 3d                	je     801313 <ltostr+0xc3>
		start = 1 ;
  8012d6:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012dd:	eb 34                	jmp    801313 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012df:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e5:	01 d0                	add    %edx,%eax
  8012e7:	8a 00                	mov    (%eax),%al
  8012e9:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8012ec:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f2:	01 c2                	add    %eax,%edx
  8012f4:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8012f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012fa:	01 c8                	add    %ecx,%eax
  8012fc:	8a 00                	mov    (%eax),%al
  8012fe:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801300:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801303:	8b 45 0c             	mov    0xc(%ebp),%eax
  801306:	01 c2                	add    %eax,%edx
  801308:	8a 45 eb             	mov    -0x15(%ebp),%al
  80130b:	88 02                	mov    %al,(%edx)
		start++ ;
  80130d:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801310:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801313:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801316:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801319:	7c c4                	jl     8012df <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80131b:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80131e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801321:	01 d0                	add    %edx,%eax
  801323:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801326:	90                   	nop
  801327:	c9                   	leave  
  801328:	c3                   	ret    

00801329 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801329:	55                   	push   %ebp
  80132a:	89 e5                	mov    %esp,%ebp
  80132c:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80132f:	ff 75 08             	pushl  0x8(%ebp)
  801332:	e8 c4 f9 ff ff       	call   800cfb <strlen>
  801337:	83 c4 04             	add    $0x4,%esp
  80133a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80133d:	ff 75 0c             	pushl  0xc(%ebp)
  801340:	e8 b6 f9 ff ff       	call   800cfb <strlen>
  801345:	83 c4 04             	add    $0x4,%esp
  801348:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80134b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801352:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801359:	eb 17                	jmp    801372 <strcconcat+0x49>
		final[s] = str1[s] ;
  80135b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80135e:	8b 45 10             	mov    0x10(%ebp),%eax
  801361:	01 c2                	add    %eax,%edx
  801363:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801366:	8b 45 08             	mov    0x8(%ebp),%eax
  801369:	01 c8                	add    %ecx,%eax
  80136b:	8a 00                	mov    (%eax),%al
  80136d:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80136f:	ff 45 fc             	incl   -0x4(%ebp)
  801372:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801375:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801378:	7c e1                	jl     80135b <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80137a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801381:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801388:	eb 1f                	jmp    8013a9 <strcconcat+0x80>
		final[s++] = str2[i] ;
  80138a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80138d:	8d 50 01             	lea    0x1(%eax),%edx
  801390:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801393:	89 c2                	mov    %eax,%edx
  801395:	8b 45 10             	mov    0x10(%ebp),%eax
  801398:	01 c2                	add    %eax,%edx
  80139a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80139d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a0:	01 c8                	add    %ecx,%eax
  8013a2:	8a 00                	mov    (%eax),%al
  8013a4:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013a6:	ff 45 f8             	incl   -0x8(%ebp)
  8013a9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013ac:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013af:	7c d9                	jl     80138a <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8013b1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b7:	01 d0                	add    %edx,%eax
  8013b9:	c6 00 00             	movb   $0x0,(%eax)
}
  8013bc:	90                   	nop
  8013bd:	c9                   	leave  
  8013be:	c3                   	ret    

008013bf <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8013bf:	55                   	push   %ebp
  8013c0:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8013c2:	8b 45 14             	mov    0x14(%ebp),%eax
  8013c5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013cb:	8b 45 14             	mov    0x14(%ebp),%eax
  8013ce:	8b 00                	mov    (%eax),%eax
  8013d0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8013da:	01 d0                	add    %edx,%eax
  8013dc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013e2:	eb 0c                	jmp    8013f0 <strsplit+0x31>
			*string++ = 0;
  8013e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e7:	8d 50 01             	lea    0x1(%eax),%edx
  8013ea:	89 55 08             	mov    %edx,0x8(%ebp)
  8013ed:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f3:	8a 00                	mov    (%eax),%al
  8013f5:	84 c0                	test   %al,%al
  8013f7:	74 18                	je     801411 <strsplit+0x52>
  8013f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013fc:	8a 00                	mov    (%eax),%al
  8013fe:	0f be c0             	movsbl %al,%eax
  801401:	50                   	push   %eax
  801402:	ff 75 0c             	pushl  0xc(%ebp)
  801405:	e8 83 fa ff ff       	call   800e8d <strchr>
  80140a:	83 c4 08             	add    $0x8,%esp
  80140d:	85 c0                	test   %eax,%eax
  80140f:	75 d3                	jne    8013e4 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801411:	8b 45 08             	mov    0x8(%ebp),%eax
  801414:	8a 00                	mov    (%eax),%al
  801416:	84 c0                	test   %al,%al
  801418:	74 5a                	je     801474 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80141a:	8b 45 14             	mov    0x14(%ebp),%eax
  80141d:	8b 00                	mov    (%eax),%eax
  80141f:	83 f8 0f             	cmp    $0xf,%eax
  801422:	75 07                	jne    80142b <strsplit+0x6c>
		{
			return 0;
  801424:	b8 00 00 00 00       	mov    $0x0,%eax
  801429:	eb 66                	jmp    801491 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80142b:	8b 45 14             	mov    0x14(%ebp),%eax
  80142e:	8b 00                	mov    (%eax),%eax
  801430:	8d 48 01             	lea    0x1(%eax),%ecx
  801433:	8b 55 14             	mov    0x14(%ebp),%edx
  801436:	89 0a                	mov    %ecx,(%edx)
  801438:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80143f:	8b 45 10             	mov    0x10(%ebp),%eax
  801442:	01 c2                	add    %eax,%edx
  801444:	8b 45 08             	mov    0x8(%ebp),%eax
  801447:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801449:	eb 03                	jmp    80144e <strsplit+0x8f>
			string++;
  80144b:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80144e:	8b 45 08             	mov    0x8(%ebp),%eax
  801451:	8a 00                	mov    (%eax),%al
  801453:	84 c0                	test   %al,%al
  801455:	74 8b                	je     8013e2 <strsplit+0x23>
  801457:	8b 45 08             	mov    0x8(%ebp),%eax
  80145a:	8a 00                	mov    (%eax),%al
  80145c:	0f be c0             	movsbl %al,%eax
  80145f:	50                   	push   %eax
  801460:	ff 75 0c             	pushl  0xc(%ebp)
  801463:	e8 25 fa ff ff       	call   800e8d <strchr>
  801468:	83 c4 08             	add    $0x8,%esp
  80146b:	85 c0                	test   %eax,%eax
  80146d:	74 dc                	je     80144b <strsplit+0x8c>
			string++;
	}
  80146f:	e9 6e ff ff ff       	jmp    8013e2 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801474:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801475:	8b 45 14             	mov    0x14(%ebp),%eax
  801478:	8b 00                	mov    (%eax),%eax
  80147a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801481:	8b 45 10             	mov    0x10(%ebp),%eax
  801484:	01 d0                	add    %edx,%eax
  801486:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80148c:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801491:	c9                   	leave  
  801492:	c3                   	ret    

00801493 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801493:	55                   	push   %ebp
  801494:	89 e5                	mov    %esp,%ebp
  801496:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801499:	8b 45 08             	mov    0x8(%ebp),%eax
  80149c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80149f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014a6:	eb 4a                	jmp    8014f2 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014a8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ae:	01 c2                	add    %eax,%edx
  8014b0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b6:	01 c8                	add    %ecx,%eax
  8014b8:	8a 00                	mov    (%eax),%al
  8014ba:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8014bc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c2:	01 d0                	add    %edx,%eax
  8014c4:	8a 00                	mov    (%eax),%al
  8014c6:	3c 40                	cmp    $0x40,%al
  8014c8:	7e 25                	jle    8014ef <str2lower+0x5c>
  8014ca:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d0:	01 d0                	add    %edx,%eax
  8014d2:	8a 00                	mov    (%eax),%al
  8014d4:	3c 5a                	cmp    $0x5a,%al
  8014d6:	7f 17                	jg     8014ef <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014d8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014db:	8b 45 08             	mov    0x8(%ebp),%eax
  8014de:	01 d0                	add    %edx,%eax
  8014e0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014e3:	8b 55 08             	mov    0x8(%ebp),%edx
  8014e6:	01 ca                	add    %ecx,%edx
  8014e8:	8a 12                	mov    (%edx),%dl
  8014ea:	83 c2 20             	add    $0x20,%edx
  8014ed:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8014ef:	ff 45 fc             	incl   -0x4(%ebp)
  8014f2:	ff 75 0c             	pushl  0xc(%ebp)
  8014f5:	e8 01 f8 ff ff       	call   800cfb <strlen>
  8014fa:	83 c4 04             	add    $0x4,%esp
  8014fd:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801500:	7f a6                	jg     8014a8 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801502:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801505:	c9                   	leave  
  801506:	c3                   	ret    

00801507 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801507:	55                   	push   %ebp
  801508:	89 e5                	mov    %esp,%ebp
  80150a:	57                   	push   %edi
  80150b:	56                   	push   %esi
  80150c:	53                   	push   %ebx
  80150d:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801510:	8b 45 08             	mov    0x8(%ebp),%eax
  801513:	8b 55 0c             	mov    0xc(%ebp),%edx
  801516:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801519:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80151c:	8b 7d 18             	mov    0x18(%ebp),%edi
  80151f:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801522:	cd 30                	int    $0x30
  801524:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801527:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80152a:	83 c4 10             	add    $0x10,%esp
  80152d:	5b                   	pop    %ebx
  80152e:	5e                   	pop    %esi
  80152f:	5f                   	pop    %edi
  801530:	5d                   	pop    %ebp
  801531:	c3                   	ret    

00801532 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801532:	55                   	push   %ebp
  801533:	89 e5                	mov    %esp,%ebp
  801535:	83 ec 04             	sub    $0x4,%esp
  801538:	8b 45 10             	mov    0x10(%ebp),%eax
  80153b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80153e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801541:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801545:	8b 45 08             	mov    0x8(%ebp),%eax
  801548:	6a 00                	push   $0x0
  80154a:	51                   	push   %ecx
  80154b:	52                   	push   %edx
  80154c:	ff 75 0c             	pushl  0xc(%ebp)
  80154f:	50                   	push   %eax
  801550:	6a 00                	push   $0x0
  801552:	e8 b0 ff ff ff       	call   801507 <syscall>
  801557:	83 c4 18             	add    $0x18,%esp
}
  80155a:	90                   	nop
  80155b:	c9                   	leave  
  80155c:	c3                   	ret    

0080155d <sys_cgetc>:

int
sys_cgetc(void)
{
  80155d:	55                   	push   %ebp
  80155e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801560:	6a 00                	push   $0x0
  801562:	6a 00                	push   $0x0
  801564:	6a 00                	push   $0x0
  801566:	6a 00                	push   $0x0
  801568:	6a 00                	push   $0x0
  80156a:	6a 02                	push   $0x2
  80156c:	e8 96 ff ff ff       	call   801507 <syscall>
  801571:	83 c4 18             	add    $0x18,%esp
}
  801574:	c9                   	leave  
  801575:	c3                   	ret    

00801576 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801576:	55                   	push   %ebp
  801577:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801579:	6a 00                	push   $0x0
  80157b:	6a 00                	push   $0x0
  80157d:	6a 00                	push   $0x0
  80157f:	6a 00                	push   $0x0
  801581:	6a 00                	push   $0x0
  801583:	6a 03                	push   $0x3
  801585:	e8 7d ff ff ff       	call   801507 <syscall>
  80158a:	83 c4 18             	add    $0x18,%esp
}
  80158d:	90                   	nop
  80158e:	c9                   	leave  
  80158f:	c3                   	ret    

00801590 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801590:	55                   	push   %ebp
  801591:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801593:	6a 00                	push   $0x0
  801595:	6a 00                	push   $0x0
  801597:	6a 00                	push   $0x0
  801599:	6a 00                	push   $0x0
  80159b:	6a 00                	push   $0x0
  80159d:	6a 04                	push   $0x4
  80159f:	e8 63 ff ff ff       	call   801507 <syscall>
  8015a4:	83 c4 18             	add    $0x18,%esp
}
  8015a7:	90                   	nop
  8015a8:	c9                   	leave  
  8015a9:	c3                   	ret    

008015aa <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8015aa:	55                   	push   %ebp
  8015ab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8015ad:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b3:	6a 00                	push   $0x0
  8015b5:	6a 00                	push   $0x0
  8015b7:	6a 00                	push   $0x0
  8015b9:	52                   	push   %edx
  8015ba:	50                   	push   %eax
  8015bb:	6a 08                	push   $0x8
  8015bd:	e8 45 ff ff ff       	call   801507 <syscall>
  8015c2:	83 c4 18             	add    $0x18,%esp
}
  8015c5:	c9                   	leave  
  8015c6:	c3                   	ret    

008015c7 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8015c7:	55                   	push   %ebp
  8015c8:	89 e5                	mov    %esp,%ebp
  8015ca:	56                   	push   %esi
  8015cb:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8015cc:	8b 75 18             	mov    0x18(%ebp),%esi
  8015cf:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8015d2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8015d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8015db:	56                   	push   %esi
  8015dc:	53                   	push   %ebx
  8015dd:	51                   	push   %ecx
  8015de:	52                   	push   %edx
  8015df:	50                   	push   %eax
  8015e0:	6a 09                	push   $0x9
  8015e2:	e8 20 ff ff ff       	call   801507 <syscall>
  8015e7:	83 c4 18             	add    $0x18,%esp
}
  8015ea:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8015ed:	5b                   	pop    %ebx
  8015ee:	5e                   	pop    %esi
  8015ef:	5d                   	pop    %ebp
  8015f0:	c3                   	ret    

008015f1 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8015f1:	55                   	push   %ebp
  8015f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8015f4:	6a 00                	push   $0x0
  8015f6:	6a 00                	push   $0x0
  8015f8:	6a 00                	push   $0x0
  8015fa:	6a 00                	push   $0x0
  8015fc:	ff 75 08             	pushl  0x8(%ebp)
  8015ff:	6a 0a                	push   $0xa
  801601:	e8 01 ff ff ff       	call   801507 <syscall>
  801606:	83 c4 18             	add    $0x18,%esp
}
  801609:	c9                   	leave  
  80160a:	c3                   	ret    

0080160b <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80160b:	55                   	push   %ebp
  80160c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80160e:	6a 00                	push   $0x0
  801610:	6a 00                	push   $0x0
  801612:	6a 00                	push   $0x0
  801614:	ff 75 0c             	pushl  0xc(%ebp)
  801617:	ff 75 08             	pushl  0x8(%ebp)
  80161a:	6a 0b                	push   $0xb
  80161c:	e8 e6 fe ff ff       	call   801507 <syscall>
  801621:	83 c4 18             	add    $0x18,%esp
}
  801624:	c9                   	leave  
  801625:	c3                   	ret    

00801626 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801626:	55                   	push   %ebp
  801627:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801629:	6a 00                	push   $0x0
  80162b:	6a 00                	push   $0x0
  80162d:	6a 00                	push   $0x0
  80162f:	6a 00                	push   $0x0
  801631:	6a 00                	push   $0x0
  801633:	6a 0c                	push   $0xc
  801635:	e8 cd fe ff ff       	call   801507 <syscall>
  80163a:	83 c4 18             	add    $0x18,%esp
}
  80163d:	c9                   	leave  
  80163e:	c3                   	ret    

0080163f <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80163f:	55                   	push   %ebp
  801640:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801642:	6a 00                	push   $0x0
  801644:	6a 00                	push   $0x0
  801646:	6a 00                	push   $0x0
  801648:	6a 00                	push   $0x0
  80164a:	6a 00                	push   $0x0
  80164c:	6a 0d                	push   $0xd
  80164e:	e8 b4 fe ff ff       	call   801507 <syscall>
  801653:	83 c4 18             	add    $0x18,%esp
}
  801656:	c9                   	leave  
  801657:	c3                   	ret    

00801658 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801658:	55                   	push   %ebp
  801659:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80165b:	6a 00                	push   $0x0
  80165d:	6a 00                	push   $0x0
  80165f:	6a 00                	push   $0x0
  801661:	6a 00                	push   $0x0
  801663:	6a 00                	push   $0x0
  801665:	6a 0e                	push   $0xe
  801667:	e8 9b fe ff ff       	call   801507 <syscall>
  80166c:	83 c4 18             	add    $0x18,%esp
}
  80166f:	c9                   	leave  
  801670:	c3                   	ret    

00801671 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801671:	55                   	push   %ebp
  801672:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801674:	6a 00                	push   $0x0
  801676:	6a 00                	push   $0x0
  801678:	6a 00                	push   $0x0
  80167a:	6a 00                	push   $0x0
  80167c:	6a 00                	push   $0x0
  80167e:	6a 0f                	push   $0xf
  801680:	e8 82 fe ff ff       	call   801507 <syscall>
  801685:	83 c4 18             	add    $0x18,%esp
}
  801688:	c9                   	leave  
  801689:	c3                   	ret    

0080168a <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80168a:	55                   	push   %ebp
  80168b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80168d:	6a 00                	push   $0x0
  80168f:	6a 00                	push   $0x0
  801691:	6a 00                	push   $0x0
  801693:	6a 00                	push   $0x0
  801695:	ff 75 08             	pushl  0x8(%ebp)
  801698:	6a 10                	push   $0x10
  80169a:	e8 68 fe ff ff       	call   801507 <syscall>
  80169f:	83 c4 18             	add    $0x18,%esp
}
  8016a2:	c9                   	leave  
  8016a3:	c3                   	ret    

008016a4 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8016a4:	55                   	push   %ebp
  8016a5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8016a7:	6a 00                	push   $0x0
  8016a9:	6a 00                	push   $0x0
  8016ab:	6a 00                	push   $0x0
  8016ad:	6a 00                	push   $0x0
  8016af:	6a 00                	push   $0x0
  8016b1:	6a 11                	push   $0x11
  8016b3:	e8 4f fe ff ff       	call   801507 <syscall>
  8016b8:	83 c4 18             	add    $0x18,%esp
}
  8016bb:	90                   	nop
  8016bc:	c9                   	leave  
  8016bd:	c3                   	ret    

008016be <sys_cputc>:

void
sys_cputc(const char c)
{
  8016be:	55                   	push   %ebp
  8016bf:	89 e5                	mov    %esp,%ebp
  8016c1:	83 ec 04             	sub    $0x4,%esp
  8016c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8016ca:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016ce:	6a 00                	push   $0x0
  8016d0:	6a 00                	push   $0x0
  8016d2:	6a 00                	push   $0x0
  8016d4:	6a 00                	push   $0x0
  8016d6:	50                   	push   %eax
  8016d7:	6a 01                	push   $0x1
  8016d9:	e8 29 fe ff ff       	call   801507 <syscall>
  8016de:	83 c4 18             	add    $0x18,%esp
}
  8016e1:	90                   	nop
  8016e2:	c9                   	leave  
  8016e3:	c3                   	ret    

008016e4 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8016e4:	55                   	push   %ebp
  8016e5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8016e7:	6a 00                	push   $0x0
  8016e9:	6a 00                	push   $0x0
  8016eb:	6a 00                	push   $0x0
  8016ed:	6a 00                	push   $0x0
  8016ef:	6a 00                	push   $0x0
  8016f1:	6a 14                	push   $0x14
  8016f3:	e8 0f fe ff ff       	call   801507 <syscall>
  8016f8:	83 c4 18             	add    $0x18,%esp
}
  8016fb:	90                   	nop
  8016fc:	c9                   	leave  
  8016fd:	c3                   	ret    

008016fe <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8016fe:	55                   	push   %ebp
  8016ff:	89 e5                	mov    %esp,%ebp
  801701:	83 ec 04             	sub    $0x4,%esp
  801704:	8b 45 10             	mov    0x10(%ebp),%eax
  801707:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80170a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80170d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801711:	8b 45 08             	mov    0x8(%ebp),%eax
  801714:	6a 00                	push   $0x0
  801716:	51                   	push   %ecx
  801717:	52                   	push   %edx
  801718:	ff 75 0c             	pushl  0xc(%ebp)
  80171b:	50                   	push   %eax
  80171c:	6a 15                	push   $0x15
  80171e:	e8 e4 fd ff ff       	call   801507 <syscall>
  801723:	83 c4 18             	add    $0x18,%esp
}
  801726:	c9                   	leave  
  801727:	c3                   	ret    

00801728 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801728:	55                   	push   %ebp
  801729:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80172b:	8b 55 10             	mov    0x10(%ebp),%edx
  80172e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801731:	6a 00                	push   $0x0
  801733:	6a 00                	push   $0x0
  801735:	52                   	push   %edx
  801736:	50                   	push   %eax
  801737:	ff 75 08             	pushl  0x8(%ebp)
  80173a:	6a 16                	push   $0x16
  80173c:	e8 c6 fd ff ff       	call   801507 <syscall>
  801741:	83 c4 18             	add    $0x18,%esp
}
  801744:	c9                   	leave  
  801745:	c3                   	ret    

00801746 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801746:	55                   	push   %ebp
  801747:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801749:	8b 55 0c             	mov    0xc(%ebp),%edx
  80174c:	8b 45 08             	mov    0x8(%ebp),%eax
  80174f:	6a 00                	push   $0x0
  801751:	6a 00                	push   $0x0
  801753:	6a 00                	push   $0x0
  801755:	52                   	push   %edx
  801756:	50                   	push   %eax
  801757:	6a 17                	push   $0x17
  801759:	e8 a9 fd ff ff       	call   801507 <syscall>
  80175e:	83 c4 18             	add    $0x18,%esp
}
  801761:	c9                   	leave  
  801762:	c3                   	ret    

00801763 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801763:	55                   	push   %ebp
  801764:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801766:	8b 55 0c             	mov    0xc(%ebp),%edx
  801769:	8b 45 08             	mov    0x8(%ebp),%eax
  80176c:	6a 00                	push   $0x0
  80176e:	6a 00                	push   $0x0
  801770:	6a 00                	push   $0x0
  801772:	52                   	push   %edx
  801773:	50                   	push   %eax
  801774:	6a 18                	push   $0x18
  801776:	e8 8c fd ff ff       	call   801507 <syscall>
  80177b:	83 c4 18             	add    $0x18,%esp
}
  80177e:	c9                   	leave  
  80177f:	c3                   	ret    

00801780 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801780:	55                   	push   %ebp
  801781:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801783:	8b 45 08             	mov    0x8(%ebp),%eax
  801786:	6a 00                	push   $0x0
  801788:	ff 75 14             	pushl  0x14(%ebp)
  80178b:	ff 75 10             	pushl  0x10(%ebp)
  80178e:	ff 75 0c             	pushl  0xc(%ebp)
  801791:	50                   	push   %eax
  801792:	6a 19                	push   $0x19
  801794:	e8 6e fd ff ff       	call   801507 <syscall>
  801799:	83 c4 18             	add    $0x18,%esp
}
  80179c:	c9                   	leave  
  80179d:	c3                   	ret    

0080179e <sys_run_env>:

void sys_run_env(int32 envId)
{
  80179e:	55                   	push   %ebp
  80179f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8017a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a4:	6a 00                	push   $0x0
  8017a6:	6a 00                	push   $0x0
  8017a8:	6a 00                	push   $0x0
  8017aa:	6a 00                	push   $0x0
  8017ac:	50                   	push   %eax
  8017ad:	6a 1a                	push   $0x1a
  8017af:	e8 53 fd ff ff       	call   801507 <syscall>
  8017b4:	83 c4 18             	add    $0x18,%esp
}
  8017b7:	90                   	nop
  8017b8:	c9                   	leave  
  8017b9:	c3                   	ret    

008017ba <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8017ba:	55                   	push   %ebp
  8017bb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8017bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c0:	6a 00                	push   $0x0
  8017c2:	6a 00                	push   $0x0
  8017c4:	6a 00                	push   $0x0
  8017c6:	6a 00                	push   $0x0
  8017c8:	50                   	push   %eax
  8017c9:	6a 1b                	push   $0x1b
  8017cb:	e8 37 fd ff ff       	call   801507 <syscall>
  8017d0:	83 c4 18             	add    $0x18,%esp
}
  8017d3:	c9                   	leave  
  8017d4:	c3                   	ret    

008017d5 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8017d5:	55                   	push   %ebp
  8017d6:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8017d8:	6a 00                	push   $0x0
  8017da:	6a 00                	push   $0x0
  8017dc:	6a 00                	push   $0x0
  8017de:	6a 00                	push   $0x0
  8017e0:	6a 00                	push   $0x0
  8017e2:	6a 05                	push   $0x5
  8017e4:	e8 1e fd ff ff       	call   801507 <syscall>
  8017e9:	83 c4 18             	add    $0x18,%esp
}
  8017ec:	c9                   	leave  
  8017ed:	c3                   	ret    

008017ee <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8017ee:	55                   	push   %ebp
  8017ef:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8017f1:	6a 00                	push   $0x0
  8017f3:	6a 00                	push   $0x0
  8017f5:	6a 00                	push   $0x0
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 00                	push   $0x0
  8017fb:	6a 06                	push   $0x6
  8017fd:	e8 05 fd ff ff       	call   801507 <syscall>
  801802:	83 c4 18             	add    $0x18,%esp
}
  801805:	c9                   	leave  
  801806:	c3                   	ret    

00801807 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801807:	55                   	push   %ebp
  801808:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80180a:	6a 00                	push   $0x0
  80180c:	6a 00                	push   $0x0
  80180e:	6a 00                	push   $0x0
  801810:	6a 00                	push   $0x0
  801812:	6a 00                	push   $0x0
  801814:	6a 07                	push   $0x7
  801816:	e8 ec fc ff ff       	call   801507 <syscall>
  80181b:	83 c4 18             	add    $0x18,%esp
}
  80181e:	c9                   	leave  
  80181f:	c3                   	ret    

00801820 <sys_exit_env>:


void sys_exit_env(void)
{
  801820:	55                   	push   %ebp
  801821:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801823:	6a 00                	push   $0x0
  801825:	6a 00                	push   $0x0
  801827:	6a 00                	push   $0x0
  801829:	6a 00                	push   $0x0
  80182b:	6a 00                	push   $0x0
  80182d:	6a 1c                	push   $0x1c
  80182f:	e8 d3 fc ff ff       	call   801507 <syscall>
  801834:	83 c4 18             	add    $0x18,%esp
}
  801837:	90                   	nop
  801838:	c9                   	leave  
  801839:	c3                   	ret    

0080183a <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80183a:	55                   	push   %ebp
  80183b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80183d:	6a 00                	push   $0x0
  80183f:	6a 00                	push   $0x0
  801841:	ff 75 10             	pushl  0x10(%ebp)
  801844:	ff 75 0c             	pushl  0xc(%ebp)
  801847:	ff 75 08             	pushl  0x8(%ebp)
  80184a:	6a 13                	push   $0x13
  80184c:	e8 b6 fc ff ff       	call   801507 <syscall>
  801851:	83 c4 18             	add    $0x18,%esp
	return ;
  801854:	90                   	nop
}
  801855:	c9                   	leave  
  801856:	c3                   	ret    

00801857 <sys_rcr2>:
uint32 sys_rcr2()
{
  801857:	55                   	push   %ebp
  801858:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80185a:	6a 00                	push   $0x0
  80185c:	6a 00                	push   $0x0
  80185e:	6a 00                	push   $0x0
  801860:	6a 00                	push   $0x0
  801862:	6a 00                	push   $0x0
  801864:	6a 1e                	push   $0x1e
  801866:	e8 9c fc ff ff       	call   801507 <syscall>
  80186b:	83 c4 18             	add    $0x18,%esp
}
  80186e:	c9                   	leave  
  80186f:	c3                   	ret    

00801870 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801870:	55                   	push   %ebp
  801871:	89 e5                	mov    %esp,%ebp
  801873:	83 ec 04             	sub    $0x4,%esp
  801876:	8b 45 08             	mov    0x8(%ebp),%eax
  801879:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80187c:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801880:	6a 00                	push   $0x0
  801882:	6a 00                	push   $0x0
  801884:	6a 00                	push   $0x0
  801886:	6a 00                	push   $0x0
  801888:	50                   	push   %eax
  801889:	6a 1f                	push   $0x1f
  80188b:	e8 77 fc ff ff       	call   801507 <syscall>
  801890:	83 c4 18             	add    $0x18,%esp
	return ;
  801893:	90                   	nop
}
  801894:	c9                   	leave  
  801895:	c3                   	ret    

00801896 <rsttst>:
void rsttst()
{
  801896:	55                   	push   %ebp
  801897:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801899:	6a 00                	push   $0x0
  80189b:	6a 00                	push   $0x0
  80189d:	6a 00                	push   $0x0
  80189f:	6a 00                	push   $0x0
  8018a1:	6a 00                	push   $0x0
  8018a3:	6a 21                	push   $0x21
  8018a5:	e8 5d fc ff ff       	call   801507 <syscall>
  8018aa:	83 c4 18             	add    $0x18,%esp
	return ;
  8018ad:	90                   	nop
}
  8018ae:	c9                   	leave  
  8018af:	c3                   	ret    

008018b0 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8018b0:	55                   	push   %ebp
  8018b1:	89 e5                	mov    %esp,%ebp
  8018b3:	83 ec 04             	sub    $0x4,%esp
  8018b6:	8b 45 14             	mov    0x14(%ebp),%eax
  8018b9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8018bc:	8b 55 18             	mov    0x18(%ebp),%edx
  8018bf:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018c3:	52                   	push   %edx
  8018c4:	50                   	push   %eax
  8018c5:	ff 75 10             	pushl  0x10(%ebp)
  8018c8:	ff 75 0c             	pushl  0xc(%ebp)
  8018cb:	ff 75 08             	pushl  0x8(%ebp)
  8018ce:	6a 20                	push   $0x20
  8018d0:	e8 32 fc ff ff       	call   801507 <syscall>
  8018d5:	83 c4 18             	add    $0x18,%esp
	return ;
  8018d8:	90                   	nop
}
  8018d9:	c9                   	leave  
  8018da:	c3                   	ret    

008018db <chktst>:
void chktst(uint32 n)
{
  8018db:	55                   	push   %ebp
  8018dc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8018de:	6a 00                	push   $0x0
  8018e0:	6a 00                	push   $0x0
  8018e2:	6a 00                	push   $0x0
  8018e4:	6a 00                	push   $0x0
  8018e6:	ff 75 08             	pushl  0x8(%ebp)
  8018e9:	6a 22                	push   $0x22
  8018eb:	e8 17 fc ff ff       	call   801507 <syscall>
  8018f0:	83 c4 18             	add    $0x18,%esp
	return ;
  8018f3:	90                   	nop
}
  8018f4:	c9                   	leave  
  8018f5:	c3                   	ret    

008018f6 <inctst>:

void inctst()
{
  8018f6:	55                   	push   %ebp
  8018f7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8018f9:	6a 00                	push   $0x0
  8018fb:	6a 00                	push   $0x0
  8018fd:	6a 00                	push   $0x0
  8018ff:	6a 00                	push   $0x0
  801901:	6a 00                	push   $0x0
  801903:	6a 23                	push   $0x23
  801905:	e8 fd fb ff ff       	call   801507 <syscall>
  80190a:	83 c4 18             	add    $0x18,%esp
	return ;
  80190d:	90                   	nop
}
  80190e:	c9                   	leave  
  80190f:	c3                   	ret    

00801910 <gettst>:
uint32 gettst()
{
  801910:	55                   	push   %ebp
  801911:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801913:	6a 00                	push   $0x0
  801915:	6a 00                	push   $0x0
  801917:	6a 00                	push   $0x0
  801919:	6a 00                	push   $0x0
  80191b:	6a 00                	push   $0x0
  80191d:	6a 24                	push   $0x24
  80191f:	e8 e3 fb ff ff       	call   801507 <syscall>
  801924:	83 c4 18             	add    $0x18,%esp
}
  801927:	c9                   	leave  
  801928:	c3                   	ret    

00801929 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801929:	55                   	push   %ebp
  80192a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80192c:	6a 00                	push   $0x0
  80192e:	6a 00                	push   $0x0
  801930:	6a 00                	push   $0x0
  801932:	6a 00                	push   $0x0
  801934:	6a 00                	push   $0x0
  801936:	6a 25                	push   $0x25
  801938:	e8 ca fb ff ff       	call   801507 <syscall>
  80193d:	83 c4 18             	add    $0x18,%esp
  801940:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801945:	a1 48 30 80 00       	mov    0x803048,%eax
}
  80194a:	c9                   	leave  
  80194b:	c3                   	ret    

0080194c <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80194c:	55                   	push   %ebp
  80194d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80194f:	8b 45 08             	mov    0x8(%ebp),%eax
  801952:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801957:	6a 00                	push   $0x0
  801959:	6a 00                	push   $0x0
  80195b:	6a 00                	push   $0x0
  80195d:	6a 00                	push   $0x0
  80195f:	ff 75 08             	pushl  0x8(%ebp)
  801962:	6a 26                	push   $0x26
  801964:	e8 9e fb ff ff       	call   801507 <syscall>
  801969:	83 c4 18             	add    $0x18,%esp
	return ;
  80196c:	90                   	nop
}
  80196d:	c9                   	leave  
  80196e:	c3                   	ret    

0080196f <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80196f:	55                   	push   %ebp
  801970:	89 e5                	mov    %esp,%ebp
  801972:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801973:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801976:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801979:	8b 55 0c             	mov    0xc(%ebp),%edx
  80197c:	8b 45 08             	mov    0x8(%ebp),%eax
  80197f:	6a 00                	push   $0x0
  801981:	53                   	push   %ebx
  801982:	51                   	push   %ecx
  801983:	52                   	push   %edx
  801984:	50                   	push   %eax
  801985:	6a 27                	push   $0x27
  801987:	e8 7b fb ff ff       	call   801507 <syscall>
  80198c:	83 c4 18             	add    $0x18,%esp
}
  80198f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801992:	c9                   	leave  
  801993:	c3                   	ret    

00801994 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801994:	55                   	push   %ebp
  801995:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801997:	8b 55 0c             	mov    0xc(%ebp),%edx
  80199a:	8b 45 08             	mov    0x8(%ebp),%eax
  80199d:	6a 00                	push   $0x0
  80199f:	6a 00                	push   $0x0
  8019a1:	6a 00                	push   $0x0
  8019a3:	52                   	push   %edx
  8019a4:	50                   	push   %eax
  8019a5:	6a 28                	push   $0x28
  8019a7:	e8 5b fb ff ff       	call   801507 <syscall>
  8019ac:	83 c4 18             	add    $0x18,%esp
}
  8019af:	c9                   	leave  
  8019b0:	c3                   	ret    

008019b1 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8019b1:	55                   	push   %ebp
  8019b2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8019b4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8019b7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8019bd:	6a 00                	push   $0x0
  8019bf:	51                   	push   %ecx
  8019c0:	ff 75 10             	pushl  0x10(%ebp)
  8019c3:	52                   	push   %edx
  8019c4:	50                   	push   %eax
  8019c5:	6a 29                	push   $0x29
  8019c7:	e8 3b fb ff ff       	call   801507 <syscall>
  8019cc:	83 c4 18             	add    $0x18,%esp
}
  8019cf:	c9                   	leave  
  8019d0:	c3                   	ret    

008019d1 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8019d1:	55                   	push   %ebp
  8019d2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8019d4:	6a 00                	push   $0x0
  8019d6:	6a 00                	push   $0x0
  8019d8:	ff 75 10             	pushl  0x10(%ebp)
  8019db:	ff 75 0c             	pushl  0xc(%ebp)
  8019de:	ff 75 08             	pushl  0x8(%ebp)
  8019e1:	6a 12                	push   $0x12
  8019e3:	e8 1f fb ff ff       	call   801507 <syscall>
  8019e8:	83 c4 18             	add    $0x18,%esp
	return ;
  8019eb:	90                   	nop
}
  8019ec:	c9                   	leave  
  8019ed:	c3                   	ret    

008019ee <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8019ee:	55                   	push   %ebp
  8019ef:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8019f1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f7:	6a 00                	push   $0x0
  8019f9:	6a 00                	push   $0x0
  8019fb:	6a 00                	push   $0x0
  8019fd:	52                   	push   %edx
  8019fe:	50                   	push   %eax
  8019ff:	6a 2a                	push   $0x2a
  801a01:	e8 01 fb ff ff       	call   801507 <syscall>
  801a06:	83 c4 18             	add    $0x18,%esp
	return;
  801a09:	90                   	nop
}
  801a0a:	c9                   	leave  
  801a0b:	c3                   	ret    

00801a0c <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a0c:	55                   	push   %ebp
  801a0d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a0f:	6a 00                	push   $0x0
  801a11:	6a 00                	push   $0x0
  801a13:	6a 00                	push   $0x0
  801a15:	6a 00                	push   $0x0
  801a17:	6a 00                	push   $0x0
  801a19:	6a 2b                	push   $0x2b
  801a1b:	e8 e7 fa ff ff       	call   801507 <syscall>
  801a20:	83 c4 18             	add    $0x18,%esp
}
  801a23:	c9                   	leave  
  801a24:	c3                   	ret    

00801a25 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a25:	55                   	push   %ebp
  801a26:	89 e5                	mov    %esp,%ebp
  801a28:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a2b:	83 ec 04             	sub    $0x4,%esp
  801a2e:	68 48 24 80 00       	push   $0x802448
  801a33:	68 0a 01 00 00       	push   $0x10a
  801a38:	68 58 24 80 00       	push   $0x802458
  801a3d:	e8 12 e9 ff ff       	call   800354 <_panic>

00801a42 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a42:	55                   	push   %ebp
  801a43:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a45:	6a 00                	push   $0x0
  801a47:	6a 00                	push   $0x0
  801a49:	6a 00                	push   $0x0
  801a4b:	ff 75 0c             	pushl  0xc(%ebp)
  801a4e:	ff 75 08             	pushl  0x8(%ebp)
  801a51:	6a 33                	push   $0x33
  801a53:	e8 af fa ff ff       	call   801507 <syscall>
  801a58:	83 c4 18             	add    $0x18,%esp
	return;
  801a5b:	90                   	nop
}
  801a5c:	c9                   	leave  
  801a5d:	c3                   	ret    

00801a5e <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a5e:	55                   	push   %ebp
  801a5f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801a61:	6a 00                	push   $0x0
  801a63:	6a 00                	push   $0x0
  801a65:	6a 00                	push   $0x0
  801a67:	ff 75 0c             	pushl  0xc(%ebp)
  801a6a:	ff 75 08             	pushl  0x8(%ebp)
  801a6d:	6a 34                	push   $0x34
  801a6f:	e8 93 fa ff ff       	call   801507 <syscall>
  801a74:	83 c4 18             	add    $0x18,%esp
	return ;
  801a77:	90                   	nop
}
  801a78:	c9                   	leave  
  801a79:	c3                   	ret    
  801a7a:	66 90                	xchg   %ax,%ax

00801a7c <__udivdi3>:
  801a7c:	55                   	push   %ebp
  801a7d:	57                   	push   %edi
  801a7e:	56                   	push   %esi
  801a7f:	53                   	push   %ebx
  801a80:	83 ec 1c             	sub    $0x1c,%esp
  801a83:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a87:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a8b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a8f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a93:	89 ca                	mov    %ecx,%edx
  801a95:	89 f8                	mov    %edi,%eax
  801a97:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a9b:	85 f6                	test   %esi,%esi
  801a9d:	75 2d                	jne    801acc <__udivdi3+0x50>
  801a9f:	39 cf                	cmp    %ecx,%edi
  801aa1:	77 65                	ja     801b08 <__udivdi3+0x8c>
  801aa3:	89 fd                	mov    %edi,%ebp
  801aa5:	85 ff                	test   %edi,%edi
  801aa7:	75 0b                	jne    801ab4 <__udivdi3+0x38>
  801aa9:	b8 01 00 00 00       	mov    $0x1,%eax
  801aae:	31 d2                	xor    %edx,%edx
  801ab0:	f7 f7                	div    %edi
  801ab2:	89 c5                	mov    %eax,%ebp
  801ab4:	31 d2                	xor    %edx,%edx
  801ab6:	89 c8                	mov    %ecx,%eax
  801ab8:	f7 f5                	div    %ebp
  801aba:	89 c1                	mov    %eax,%ecx
  801abc:	89 d8                	mov    %ebx,%eax
  801abe:	f7 f5                	div    %ebp
  801ac0:	89 cf                	mov    %ecx,%edi
  801ac2:	89 fa                	mov    %edi,%edx
  801ac4:	83 c4 1c             	add    $0x1c,%esp
  801ac7:	5b                   	pop    %ebx
  801ac8:	5e                   	pop    %esi
  801ac9:	5f                   	pop    %edi
  801aca:	5d                   	pop    %ebp
  801acb:	c3                   	ret    
  801acc:	39 ce                	cmp    %ecx,%esi
  801ace:	77 28                	ja     801af8 <__udivdi3+0x7c>
  801ad0:	0f bd fe             	bsr    %esi,%edi
  801ad3:	83 f7 1f             	xor    $0x1f,%edi
  801ad6:	75 40                	jne    801b18 <__udivdi3+0x9c>
  801ad8:	39 ce                	cmp    %ecx,%esi
  801ada:	72 0a                	jb     801ae6 <__udivdi3+0x6a>
  801adc:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801ae0:	0f 87 9e 00 00 00    	ja     801b84 <__udivdi3+0x108>
  801ae6:	b8 01 00 00 00       	mov    $0x1,%eax
  801aeb:	89 fa                	mov    %edi,%edx
  801aed:	83 c4 1c             	add    $0x1c,%esp
  801af0:	5b                   	pop    %ebx
  801af1:	5e                   	pop    %esi
  801af2:	5f                   	pop    %edi
  801af3:	5d                   	pop    %ebp
  801af4:	c3                   	ret    
  801af5:	8d 76 00             	lea    0x0(%esi),%esi
  801af8:	31 ff                	xor    %edi,%edi
  801afa:	31 c0                	xor    %eax,%eax
  801afc:	89 fa                	mov    %edi,%edx
  801afe:	83 c4 1c             	add    $0x1c,%esp
  801b01:	5b                   	pop    %ebx
  801b02:	5e                   	pop    %esi
  801b03:	5f                   	pop    %edi
  801b04:	5d                   	pop    %ebp
  801b05:	c3                   	ret    
  801b06:	66 90                	xchg   %ax,%ax
  801b08:	89 d8                	mov    %ebx,%eax
  801b0a:	f7 f7                	div    %edi
  801b0c:	31 ff                	xor    %edi,%edi
  801b0e:	89 fa                	mov    %edi,%edx
  801b10:	83 c4 1c             	add    $0x1c,%esp
  801b13:	5b                   	pop    %ebx
  801b14:	5e                   	pop    %esi
  801b15:	5f                   	pop    %edi
  801b16:	5d                   	pop    %ebp
  801b17:	c3                   	ret    
  801b18:	bd 20 00 00 00       	mov    $0x20,%ebp
  801b1d:	89 eb                	mov    %ebp,%ebx
  801b1f:	29 fb                	sub    %edi,%ebx
  801b21:	89 f9                	mov    %edi,%ecx
  801b23:	d3 e6                	shl    %cl,%esi
  801b25:	89 c5                	mov    %eax,%ebp
  801b27:	88 d9                	mov    %bl,%cl
  801b29:	d3 ed                	shr    %cl,%ebp
  801b2b:	89 e9                	mov    %ebp,%ecx
  801b2d:	09 f1                	or     %esi,%ecx
  801b2f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b33:	89 f9                	mov    %edi,%ecx
  801b35:	d3 e0                	shl    %cl,%eax
  801b37:	89 c5                	mov    %eax,%ebp
  801b39:	89 d6                	mov    %edx,%esi
  801b3b:	88 d9                	mov    %bl,%cl
  801b3d:	d3 ee                	shr    %cl,%esi
  801b3f:	89 f9                	mov    %edi,%ecx
  801b41:	d3 e2                	shl    %cl,%edx
  801b43:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b47:	88 d9                	mov    %bl,%cl
  801b49:	d3 e8                	shr    %cl,%eax
  801b4b:	09 c2                	or     %eax,%edx
  801b4d:	89 d0                	mov    %edx,%eax
  801b4f:	89 f2                	mov    %esi,%edx
  801b51:	f7 74 24 0c          	divl   0xc(%esp)
  801b55:	89 d6                	mov    %edx,%esi
  801b57:	89 c3                	mov    %eax,%ebx
  801b59:	f7 e5                	mul    %ebp
  801b5b:	39 d6                	cmp    %edx,%esi
  801b5d:	72 19                	jb     801b78 <__udivdi3+0xfc>
  801b5f:	74 0b                	je     801b6c <__udivdi3+0xf0>
  801b61:	89 d8                	mov    %ebx,%eax
  801b63:	31 ff                	xor    %edi,%edi
  801b65:	e9 58 ff ff ff       	jmp    801ac2 <__udivdi3+0x46>
  801b6a:	66 90                	xchg   %ax,%ax
  801b6c:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b70:	89 f9                	mov    %edi,%ecx
  801b72:	d3 e2                	shl    %cl,%edx
  801b74:	39 c2                	cmp    %eax,%edx
  801b76:	73 e9                	jae    801b61 <__udivdi3+0xe5>
  801b78:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b7b:	31 ff                	xor    %edi,%edi
  801b7d:	e9 40 ff ff ff       	jmp    801ac2 <__udivdi3+0x46>
  801b82:	66 90                	xchg   %ax,%ax
  801b84:	31 c0                	xor    %eax,%eax
  801b86:	e9 37 ff ff ff       	jmp    801ac2 <__udivdi3+0x46>
  801b8b:	90                   	nop

00801b8c <__umoddi3>:
  801b8c:	55                   	push   %ebp
  801b8d:	57                   	push   %edi
  801b8e:	56                   	push   %esi
  801b8f:	53                   	push   %ebx
  801b90:	83 ec 1c             	sub    $0x1c,%esp
  801b93:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b97:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b9b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b9f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801ba3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801ba7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801bab:	89 f3                	mov    %esi,%ebx
  801bad:	89 fa                	mov    %edi,%edx
  801baf:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801bb3:	89 34 24             	mov    %esi,(%esp)
  801bb6:	85 c0                	test   %eax,%eax
  801bb8:	75 1a                	jne    801bd4 <__umoddi3+0x48>
  801bba:	39 f7                	cmp    %esi,%edi
  801bbc:	0f 86 a2 00 00 00    	jbe    801c64 <__umoddi3+0xd8>
  801bc2:	89 c8                	mov    %ecx,%eax
  801bc4:	89 f2                	mov    %esi,%edx
  801bc6:	f7 f7                	div    %edi
  801bc8:	89 d0                	mov    %edx,%eax
  801bca:	31 d2                	xor    %edx,%edx
  801bcc:	83 c4 1c             	add    $0x1c,%esp
  801bcf:	5b                   	pop    %ebx
  801bd0:	5e                   	pop    %esi
  801bd1:	5f                   	pop    %edi
  801bd2:	5d                   	pop    %ebp
  801bd3:	c3                   	ret    
  801bd4:	39 f0                	cmp    %esi,%eax
  801bd6:	0f 87 ac 00 00 00    	ja     801c88 <__umoddi3+0xfc>
  801bdc:	0f bd e8             	bsr    %eax,%ebp
  801bdf:	83 f5 1f             	xor    $0x1f,%ebp
  801be2:	0f 84 ac 00 00 00    	je     801c94 <__umoddi3+0x108>
  801be8:	bf 20 00 00 00       	mov    $0x20,%edi
  801bed:	29 ef                	sub    %ebp,%edi
  801bef:	89 fe                	mov    %edi,%esi
  801bf1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801bf5:	89 e9                	mov    %ebp,%ecx
  801bf7:	d3 e0                	shl    %cl,%eax
  801bf9:	89 d7                	mov    %edx,%edi
  801bfb:	89 f1                	mov    %esi,%ecx
  801bfd:	d3 ef                	shr    %cl,%edi
  801bff:	09 c7                	or     %eax,%edi
  801c01:	89 e9                	mov    %ebp,%ecx
  801c03:	d3 e2                	shl    %cl,%edx
  801c05:	89 14 24             	mov    %edx,(%esp)
  801c08:	89 d8                	mov    %ebx,%eax
  801c0a:	d3 e0                	shl    %cl,%eax
  801c0c:	89 c2                	mov    %eax,%edx
  801c0e:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c12:	d3 e0                	shl    %cl,%eax
  801c14:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c18:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c1c:	89 f1                	mov    %esi,%ecx
  801c1e:	d3 e8                	shr    %cl,%eax
  801c20:	09 d0                	or     %edx,%eax
  801c22:	d3 eb                	shr    %cl,%ebx
  801c24:	89 da                	mov    %ebx,%edx
  801c26:	f7 f7                	div    %edi
  801c28:	89 d3                	mov    %edx,%ebx
  801c2a:	f7 24 24             	mull   (%esp)
  801c2d:	89 c6                	mov    %eax,%esi
  801c2f:	89 d1                	mov    %edx,%ecx
  801c31:	39 d3                	cmp    %edx,%ebx
  801c33:	0f 82 87 00 00 00    	jb     801cc0 <__umoddi3+0x134>
  801c39:	0f 84 91 00 00 00    	je     801cd0 <__umoddi3+0x144>
  801c3f:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c43:	29 f2                	sub    %esi,%edx
  801c45:	19 cb                	sbb    %ecx,%ebx
  801c47:	89 d8                	mov    %ebx,%eax
  801c49:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c4d:	d3 e0                	shl    %cl,%eax
  801c4f:	89 e9                	mov    %ebp,%ecx
  801c51:	d3 ea                	shr    %cl,%edx
  801c53:	09 d0                	or     %edx,%eax
  801c55:	89 e9                	mov    %ebp,%ecx
  801c57:	d3 eb                	shr    %cl,%ebx
  801c59:	89 da                	mov    %ebx,%edx
  801c5b:	83 c4 1c             	add    $0x1c,%esp
  801c5e:	5b                   	pop    %ebx
  801c5f:	5e                   	pop    %esi
  801c60:	5f                   	pop    %edi
  801c61:	5d                   	pop    %ebp
  801c62:	c3                   	ret    
  801c63:	90                   	nop
  801c64:	89 fd                	mov    %edi,%ebp
  801c66:	85 ff                	test   %edi,%edi
  801c68:	75 0b                	jne    801c75 <__umoddi3+0xe9>
  801c6a:	b8 01 00 00 00       	mov    $0x1,%eax
  801c6f:	31 d2                	xor    %edx,%edx
  801c71:	f7 f7                	div    %edi
  801c73:	89 c5                	mov    %eax,%ebp
  801c75:	89 f0                	mov    %esi,%eax
  801c77:	31 d2                	xor    %edx,%edx
  801c79:	f7 f5                	div    %ebp
  801c7b:	89 c8                	mov    %ecx,%eax
  801c7d:	f7 f5                	div    %ebp
  801c7f:	89 d0                	mov    %edx,%eax
  801c81:	e9 44 ff ff ff       	jmp    801bca <__umoddi3+0x3e>
  801c86:	66 90                	xchg   %ax,%ax
  801c88:	89 c8                	mov    %ecx,%eax
  801c8a:	89 f2                	mov    %esi,%edx
  801c8c:	83 c4 1c             	add    $0x1c,%esp
  801c8f:	5b                   	pop    %ebx
  801c90:	5e                   	pop    %esi
  801c91:	5f                   	pop    %edi
  801c92:	5d                   	pop    %ebp
  801c93:	c3                   	ret    
  801c94:	3b 04 24             	cmp    (%esp),%eax
  801c97:	72 06                	jb     801c9f <__umoddi3+0x113>
  801c99:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c9d:	77 0f                	ja     801cae <__umoddi3+0x122>
  801c9f:	89 f2                	mov    %esi,%edx
  801ca1:	29 f9                	sub    %edi,%ecx
  801ca3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801ca7:	89 14 24             	mov    %edx,(%esp)
  801caa:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801cae:	8b 44 24 04          	mov    0x4(%esp),%eax
  801cb2:	8b 14 24             	mov    (%esp),%edx
  801cb5:	83 c4 1c             	add    $0x1c,%esp
  801cb8:	5b                   	pop    %ebx
  801cb9:	5e                   	pop    %esi
  801cba:	5f                   	pop    %edi
  801cbb:	5d                   	pop    %ebp
  801cbc:	c3                   	ret    
  801cbd:	8d 76 00             	lea    0x0(%esi),%esi
  801cc0:	2b 04 24             	sub    (%esp),%eax
  801cc3:	19 fa                	sbb    %edi,%edx
  801cc5:	89 d1                	mov    %edx,%ecx
  801cc7:	89 c6                	mov    %eax,%esi
  801cc9:	e9 71 ff ff ff       	jmp    801c3f <__umoddi3+0xb3>
  801cce:	66 90                	xchg   %ax,%ax
  801cd0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801cd4:	72 ea                	jb     801cc0 <__umoddi3+0x134>
  801cd6:	89 d9                	mov    %ebx,%ecx
  801cd8:	e9 62 ff ff ff       	jmp    801c3f <__umoddi3+0xb3>
