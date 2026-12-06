
obj/user/fib_large:     file format elf32-i386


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
  800031:	e8 a5 00 00 00       	call   8000db <libmain>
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

	int i1=30;
  800048:	c7 45 f4 1e 00 00 00 	movl   $0x1e,-0xc(%ebp)

	int res = fibonacci(i1) ;
  80004f:	83 ec 0c             	sub    $0xc,%esp
  800052:	ff 75 f4             	pushl  -0xc(%ebp)
  800055:	e8 42 00 00 00       	call   80009c <fibonacci>
  80005a:	83 c4 10             	add    $0x10,%esp
  80005d:	89 45 f0             	mov    %eax,-0x10(%ebp)

//	sys_lock_cons();
	{
		cprintf_colored(TEXT_light_magenta, "Finished\n");
  800060:	83 ec 08             	sub    $0x8,%esp
  800063:	68 00 1d 80 00       	push   $0x801d00
  800068:	6a 0d                	push   $0xd
  80006a:	e8 e3 05 00 00       	call   800652 <cprintf_colored>
  80006f:	83 c4 10             	add    $0x10,%esp
		//cprintf_colored(TEXT_light_magenta, "\n>>>> Fibonacci #%d = %d <<<<\n",i1, res);
		//res = fibonacci(i1) ; //in MLFQ: repeat again inside the CS to ensure that it'llbe finished from the same expected Q
	}
//	sys_unlock_cons();

	if (res != 1346269)
  800072:	81 7d f0 dd 8a 14 00 	cmpl   $0x148add,-0x10(%ebp)
  800079:	74 19                	je     800094 <_main+0x5c>
		panic("[envID %d] wrong result!", myEnv->env_id);
  80007b:	a1 20 30 80 00       	mov    0x803020,%eax
  800080:	8b 00                	mov    (%eax),%eax
  800082:	50                   	push   %eax
  800083:	68 0a 1d 80 00       	push   $0x801d0a
  800088:	6a 1a                	push   $0x1a
  80008a:	68 23 1d 80 00       	push   $0x801d23
  80008f:	e8 c3 02 00 00       	call   800357 <_panic>

	//To indicate that it's completed successfully
	inctst();
  800094:	e8 60 18 00 00       	call   8018f9 <inctst>

	return;
  800099:	90                   	nop
}
  80009a:	c9                   	leave  
  80009b:	c3                   	ret    

0080009c <fibonacci>:


int fibonacci(int n)
{
  80009c:	55                   	push   %ebp
  80009d:	89 e5                	mov    %esp,%ebp
  80009f:	53                   	push   %ebx
  8000a0:	83 ec 04             	sub    $0x4,%esp
	if (n <= 1)
  8000a3:	83 7d 08 01          	cmpl   $0x1,0x8(%ebp)
  8000a7:	7f 07                	jg     8000b0 <fibonacci+0x14>
		return 1 ;
  8000a9:	b8 01 00 00 00       	mov    $0x1,%eax
  8000ae:	eb 26                	jmp    8000d6 <fibonacci+0x3a>
	return fibonacci(n-1) + fibonacci(n-2) ;
  8000b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8000b3:	48                   	dec    %eax
  8000b4:	83 ec 0c             	sub    $0xc,%esp
  8000b7:	50                   	push   %eax
  8000b8:	e8 df ff ff ff       	call   80009c <fibonacci>
  8000bd:	83 c4 10             	add    $0x10,%esp
  8000c0:	89 c3                	mov    %eax,%ebx
  8000c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8000c5:	83 e8 02             	sub    $0x2,%eax
  8000c8:	83 ec 0c             	sub    $0xc,%esp
  8000cb:	50                   	push   %eax
  8000cc:	e8 cb ff ff ff       	call   80009c <fibonacci>
  8000d1:	83 c4 10             	add    $0x10,%esp
  8000d4:	01 d8                	add    %ebx,%eax
}
  8000d6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8000d9:	c9                   	leave  
  8000da:	c3                   	ret    

008000db <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000db:	55                   	push   %ebp
  8000dc:	89 e5                	mov    %esp,%ebp
  8000de:	57                   	push   %edi
  8000df:	56                   	push   %esi
  8000e0:	53                   	push   %ebx
  8000e1:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000e7:	e8 05 17 00 00       	call   8017f1 <sys_getenvindex>
  8000ec:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000ef:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000f2:	89 d0                	mov    %edx,%eax
  8000f4:	c1 e0 03             	shl    $0x3,%eax
  8000f7:	01 d0                	add    %edx,%eax
  8000f9:	c1 e0 05             	shl    $0x5,%eax
  8000fc:	01 d0                	add    %edx,%eax
  8000fe:	c1 e0 04             	shl    $0x4,%eax
  800101:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800106:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80010b:	a1 20 30 80 00       	mov    0x803020,%eax
  800110:	8a 40 10             	mov    0x10(%eax),%al
  800113:	84 c0                	test   %al,%al
  800115:	74 0d                	je     800124 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800117:	a1 20 30 80 00       	mov    0x803020,%eax
  80011c:	83 c0 10             	add    $0x10,%eax
  80011f:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800124:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800128:	7e 0a                	jle    800134 <libmain+0x59>
		binaryname = argv[0];
  80012a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80012d:	8b 00                	mov    (%eax),%eax
  80012f:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800134:	83 ec 08             	sub    $0x8,%esp
  800137:	ff 75 0c             	pushl  0xc(%ebp)
  80013a:	ff 75 08             	pushl  0x8(%ebp)
  80013d:	e8 f6 fe ff ff       	call   800038 <_main>
  800142:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800145:	a1 00 30 80 00       	mov    0x803000,%eax
  80014a:	85 c0                	test   %eax,%eax
  80014c:	0f 84 d3 01 00 00    	je     800325 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800152:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800158:	bb af 1e 80 00       	mov    $0x801eaf,%ebx
  80015d:	ba 0e 00 00 00       	mov    $0xe,%edx
  800162:	89 c7                	mov    %eax,%edi
  800164:	89 de                	mov    %ebx,%esi
  800166:	89 d1                	mov    %edx,%ecx
  800168:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80016a:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800170:	b9 56 00 00 00       	mov    $0x56,%ecx
  800175:	b0 00                	mov    $0x0,%al
  800177:	89 d7                	mov    %edx,%edi
  800179:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80017b:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800182:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800185:	83 ec 08             	sub    $0x8,%esp
  800188:	50                   	push   %eax
  800189:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80018f:	50                   	push   %eax
  800190:	e8 5c 18 00 00       	call   8019f1 <sys_utilities>
  800195:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800198:	e8 dc 13 00 00       	call   801579 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80019d:	83 ec 0c             	sub    $0xc,%esp
  8001a0:	68 4c 1d 80 00       	push   $0x801d4c
  8001a5:	e8 7b 04 00 00       	call   800625 <cprintf>
  8001aa:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001ad:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001b0:	85 c0                	test   %eax,%eax
  8001b2:	74 58                	je     80020c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001b4:	e8 56 18 00 00       	call   801a0f <sys_get_optimal_num_faults>
  8001b9:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001bc:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001c2:	bb 13 1f 80 00       	mov    $0x801f13,%ebx
  8001c7:	ba 11 00 00 00       	mov    $0x11,%edx
  8001cc:	89 c7                	mov    %eax,%edi
  8001ce:	89 de                	mov    %ebx,%esi
  8001d0:	89 d1                	mov    %edx,%ecx
  8001d2:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001d4:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001d7:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001dc:	b0 00                	mov    $0x0,%al
  8001de:	89 d7                	mov    %edx,%edi
  8001e0:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001e2:	83 ec 08             	sub    $0x8,%esp
  8001e5:	ff 75 dc             	pushl  -0x24(%ebp)
  8001e8:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001ee:	50                   	push   %eax
  8001ef:	e8 fd 17 00 00       	call   8019f1 <sys_utilities>
  8001f4:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001f7:	83 ec 08             	sub    $0x8,%esp
  8001fa:	ff 75 dc             	pushl  -0x24(%ebp)
  8001fd:	68 74 1d 80 00       	push   $0x801d74
  800202:	e8 1e 04 00 00       	call   800625 <cprintf>
  800207:	83 c4 10             	add    $0x10,%esp
  80020a:	eb 59                	jmp    800265 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80020c:	a1 20 30 80 00       	mov    0x803020,%eax
  800211:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800217:	a1 20 30 80 00       	mov    0x803020,%eax
  80021c:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800222:	83 ec 04             	sub    $0x4,%esp
  800225:	52                   	push   %edx
  800226:	50                   	push   %eax
  800227:	68 98 1d 80 00       	push   $0x801d98
  80022c:	e8 f4 03 00 00       	call   800625 <cprintf>
  800231:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800234:	a1 20 30 80 00       	mov    0x803020,%eax
  800239:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80023f:	a1 20 30 80 00       	mov    0x803020,%eax
  800244:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  80024a:	a1 20 30 80 00       	mov    0x803020,%eax
  80024f:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800255:	51                   	push   %ecx
  800256:	52                   	push   %edx
  800257:	50                   	push   %eax
  800258:	68 c4 1d 80 00       	push   $0x801dc4
  80025d:	e8 c3 03 00 00       	call   800625 <cprintf>
  800262:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800265:	a1 20 30 80 00       	mov    0x803020,%eax
  80026a:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800270:	83 ec 08             	sub    $0x8,%esp
  800273:	50                   	push   %eax
  800274:	68 21 1e 80 00       	push   $0x801e21
  800279:	e8 a7 03 00 00       	call   800625 <cprintf>
  80027e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800281:	83 ec 0c             	sub    $0xc,%esp
  800284:	68 3a 1e 80 00       	push   $0x801e3a
  800289:	e8 97 03 00 00       	call   800625 <cprintf>
  80028e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800291:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800298:	eb 28                	jmp    8002c2 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80029a:	a1 20 30 80 00       	mov    0x803020,%eax
  80029f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002a2:	81 c2 74 04 00 00    	add    $0x474,%edx
  8002a8:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8002ab:	83 ec 04             	sub    $0x4,%esp
  8002ae:	50                   	push   %eax
  8002af:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002b2:	68 56 1e 80 00       	push   $0x801e56
  8002b7:	e8 69 03 00 00       	call   800625 <cprintf>
  8002bc:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002bf:	ff 45 e4             	incl   -0x1c(%ebp)
  8002c2:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8002c6:	7e d2                	jle    80029a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	68 65 1e 80 00       	push   $0x801e65
  8002d0:	e8 50 03 00 00       	call   800625 <cprintf>
  8002d5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002d8:	a1 20 30 80 00       	mov    0x803020,%eax
  8002dd:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002e3:	83 ec 08             	sub    $0x8,%esp
  8002e6:	50                   	push   %eax
  8002e7:	68 6c 1e 80 00       	push   $0x801e6c
  8002ec:	e8 34 03 00 00       	call   800625 <cprintf>
  8002f1:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8002f4:	a1 20 30 80 00       	mov    0x803020,%eax
  8002f9:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8002ff:	83 ec 08             	sub    $0x8,%esp
  800302:	50                   	push   %eax
  800303:	68 8c 1e 80 00       	push   $0x801e8c
  800308:	e8 18 03 00 00       	call   800625 <cprintf>
  80030d:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800310:	83 ec 0c             	sub    $0xc,%esp
  800313:	68 4c 1d 80 00       	push   $0x801d4c
  800318:	e8 08 03 00 00       	call   800625 <cprintf>
  80031d:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800320:	e8 6e 12 00 00       	call   801593 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800325:	e8 1f 00 00 00       	call   800349 <exit>
}
  80032a:	90                   	nop
  80032b:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80032e:	5b                   	pop    %ebx
  80032f:	5e                   	pop    %esi
  800330:	5f                   	pop    %edi
  800331:	5d                   	pop    %ebp
  800332:	c3                   	ret    

00800333 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800333:	55                   	push   %ebp
  800334:	89 e5                	mov    %esp,%ebp
  800336:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800339:	83 ec 0c             	sub    $0xc,%esp
  80033c:	6a 00                	push   $0x0
  80033e:	e8 7a 14 00 00       	call   8017bd <sys_destroy_env>
  800343:	83 c4 10             	add    $0x10,%esp
}
  800346:	90                   	nop
  800347:	c9                   	leave  
  800348:	c3                   	ret    

00800349 <exit>:

void
exit(void)
{
  800349:	55                   	push   %ebp
  80034a:	89 e5                	mov    %esp,%ebp
  80034c:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80034f:	e8 cf 14 00 00       	call   801823 <sys_exit_env>
}
  800354:	90                   	nop
  800355:	c9                   	leave  
  800356:	c3                   	ret    

00800357 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800357:	55                   	push   %ebp
  800358:	89 e5                	mov    %esp,%ebp
  80035a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80035d:	8d 45 10             	lea    0x10(%ebp),%eax
  800360:	83 c0 04             	add    $0x4,%eax
  800363:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800366:	a1 28 31 80 00       	mov    0x803128,%eax
  80036b:	85 c0                	test   %eax,%eax
  80036d:	74 16                	je     800385 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80036f:	a1 28 31 80 00       	mov    0x803128,%eax
  800374:	83 ec 08             	sub    $0x8,%esp
  800377:	50                   	push   %eax
  800378:	68 78 1f 80 00       	push   $0x801f78
  80037d:	e8 a3 02 00 00       	call   800625 <cprintf>
  800382:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800385:	a1 04 30 80 00       	mov    0x803004,%eax
  80038a:	83 ec 0c             	sub    $0xc,%esp
  80038d:	ff 75 0c             	pushl  0xc(%ebp)
  800390:	ff 75 08             	pushl  0x8(%ebp)
  800393:	50                   	push   %eax
  800394:	68 80 1f 80 00       	push   $0x801f80
  800399:	6a 74                	push   $0x74
  80039b:	e8 b2 02 00 00       	call   800652 <cprintf_colored>
  8003a0:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8003a3:	8b 45 10             	mov    0x10(%ebp),%eax
  8003a6:	83 ec 08             	sub    $0x8,%esp
  8003a9:	ff 75 f4             	pushl  -0xc(%ebp)
  8003ac:	50                   	push   %eax
  8003ad:	e8 04 02 00 00       	call   8005b6 <vcprintf>
  8003b2:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8003b5:	83 ec 08             	sub    $0x8,%esp
  8003b8:	6a 00                	push   $0x0
  8003ba:	68 a8 1f 80 00       	push   $0x801fa8
  8003bf:	e8 f2 01 00 00       	call   8005b6 <vcprintf>
  8003c4:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8003c7:	e8 7d ff ff ff       	call   800349 <exit>

	// should not return here
	while (1) ;
  8003cc:	eb fe                	jmp    8003cc <_panic+0x75>

008003ce <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8003ce:	55                   	push   %ebp
  8003cf:	89 e5                	mov    %esp,%ebp
  8003d1:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8003d4:	a1 20 30 80 00       	mov    0x803020,%eax
  8003d9:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8003df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003e2:	39 c2                	cmp    %eax,%edx
  8003e4:	74 14                	je     8003fa <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8003e6:	83 ec 04             	sub    $0x4,%esp
  8003e9:	68 ac 1f 80 00       	push   $0x801fac
  8003ee:	6a 26                	push   $0x26
  8003f0:	68 f8 1f 80 00       	push   $0x801ff8
  8003f5:	e8 5d ff ff ff       	call   800357 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8003fa:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800401:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800408:	e9 c5 00 00 00       	jmp    8004d2 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80040d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800410:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800417:	8b 45 08             	mov    0x8(%ebp),%eax
  80041a:	01 d0                	add    %edx,%eax
  80041c:	8b 00                	mov    (%eax),%eax
  80041e:	85 c0                	test   %eax,%eax
  800420:	75 08                	jne    80042a <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800422:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800425:	e9 a5 00 00 00       	jmp    8004cf <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80042a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800431:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800438:	eb 69                	jmp    8004a3 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80043a:	a1 20 30 80 00       	mov    0x803020,%eax
  80043f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800445:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800448:	89 d0                	mov    %edx,%eax
  80044a:	01 c0                	add    %eax,%eax
  80044c:	01 d0                	add    %edx,%eax
  80044e:	c1 e0 03             	shl    $0x3,%eax
  800451:	01 c8                	add    %ecx,%eax
  800453:	8a 40 04             	mov    0x4(%eax),%al
  800456:	84 c0                	test   %al,%al
  800458:	75 46                	jne    8004a0 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80045a:	a1 20 30 80 00       	mov    0x803020,%eax
  80045f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800465:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800468:	89 d0                	mov    %edx,%eax
  80046a:	01 c0                	add    %eax,%eax
  80046c:	01 d0                	add    %edx,%eax
  80046e:	c1 e0 03             	shl    $0x3,%eax
  800471:	01 c8                	add    %ecx,%eax
  800473:	8b 00                	mov    (%eax),%eax
  800475:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800478:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80047b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800480:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800482:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800485:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80048c:	8b 45 08             	mov    0x8(%ebp),%eax
  80048f:	01 c8                	add    %ecx,%eax
  800491:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800493:	39 c2                	cmp    %eax,%edx
  800495:	75 09                	jne    8004a0 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800497:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80049e:	eb 15                	jmp    8004b5 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004a0:	ff 45 e8             	incl   -0x18(%ebp)
  8004a3:	a1 20 30 80 00       	mov    0x803020,%eax
  8004a8:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8004ae:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8004b1:	39 c2                	cmp    %eax,%edx
  8004b3:	77 85                	ja     80043a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8004b5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8004b9:	75 14                	jne    8004cf <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8004bb:	83 ec 04             	sub    $0x4,%esp
  8004be:	68 04 20 80 00       	push   $0x802004
  8004c3:	6a 3a                	push   $0x3a
  8004c5:	68 f8 1f 80 00       	push   $0x801ff8
  8004ca:	e8 88 fe ff ff       	call   800357 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8004cf:	ff 45 f0             	incl   -0x10(%ebp)
  8004d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004d5:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004d8:	0f 8c 2f ff ff ff    	jl     80040d <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8004de:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004e5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8004ec:	eb 26                	jmp    800514 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8004ee:	a1 20 30 80 00       	mov    0x803020,%eax
  8004f3:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004f9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8004fc:	89 d0                	mov    %edx,%eax
  8004fe:	01 c0                	add    %eax,%eax
  800500:	01 d0                	add    %edx,%eax
  800502:	c1 e0 03             	shl    $0x3,%eax
  800505:	01 c8                	add    %ecx,%eax
  800507:	8a 40 04             	mov    0x4(%eax),%al
  80050a:	3c 01                	cmp    $0x1,%al
  80050c:	75 03                	jne    800511 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80050e:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800511:	ff 45 e0             	incl   -0x20(%ebp)
  800514:	a1 20 30 80 00       	mov    0x803020,%eax
  800519:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80051f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800522:	39 c2                	cmp    %eax,%edx
  800524:	77 c8                	ja     8004ee <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800526:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800529:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80052c:	74 14                	je     800542 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80052e:	83 ec 04             	sub    $0x4,%esp
  800531:	68 58 20 80 00       	push   $0x802058
  800536:	6a 44                	push   $0x44
  800538:	68 f8 1f 80 00       	push   $0x801ff8
  80053d:	e8 15 fe ff ff       	call   800357 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800542:	90                   	nop
  800543:	c9                   	leave  
  800544:	c3                   	ret    

00800545 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800545:	55                   	push   %ebp
  800546:	89 e5                	mov    %esp,%ebp
  800548:	53                   	push   %ebx
  800549:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80054c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80054f:	8b 00                	mov    (%eax),%eax
  800551:	8d 48 01             	lea    0x1(%eax),%ecx
  800554:	8b 55 0c             	mov    0xc(%ebp),%edx
  800557:	89 0a                	mov    %ecx,(%edx)
  800559:	8b 55 08             	mov    0x8(%ebp),%edx
  80055c:	88 d1                	mov    %dl,%cl
  80055e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800561:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800565:	8b 45 0c             	mov    0xc(%ebp),%eax
  800568:	8b 00                	mov    (%eax),%eax
  80056a:	3d ff 00 00 00       	cmp    $0xff,%eax
  80056f:	75 30                	jne    8005a1 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800571:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800577:	a0 40 30 80 00       	mov    0x803040,%al
  80057c:	0f b6 c0             	movzbl %al,%eax
  80057f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800582:	8b 09                	mov    (%ecx),%ecx
  800584:	89 cb                	mov    %ecx,%ebx
  800586:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800589:	83 c1 08             	add    $0x8,%ecx
  80058c:	52                   	push   %edx
  80058d:	50                   	push   %eax
  80058e:	53                   	push   %ebx
  80058f:	51                   	push   %ecx
  800590:	e8 a0 0f 00 00       	call   801535 <sys_cputs>
  800595:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800598:	8b 45 0c             	mov    0xc(%ebp),%eax
  80059b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8005a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005a4:	8b 40 04             	mov    0x4(%eax),%eax
  8005a7:	8d 50 01             	lea    0x1(%eax),%edx
  8005aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ad:	89 50 04             	mov    %edx,0x4(%eax)
}
  8005b0:	90                   	nop
  8005b1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005b4:	c9                   	leave  
  8005b5:	c3                   	ret    

008005b6 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8005b6:	55                   	push   %ebp
  8005b7:	89 e5                	mov    %esp,%ebp
  8005b9:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8005bf:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8005c6:	00 00 00 
	b.cnt = 0;
  8005c9:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8005d0:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8005d3:	ff 75 0c             	pushl  0xc(%ebp)
  8005d6:	ff 75 08             	pushl  0x8(%ebp)
  8005d9:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005df:	50                   	push   %eax
  8005e0:	68 45 05 80 00       	push   $0x800545
  8005e5:	e8 5a 02 00 00       	call   800844 <vprintfmt>
  8005ea:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8005ed:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8005f3:	a0 40 30 80 00       	mov    0x803040,%al
  8005f8:	0f b6 c0             	movzbl %al,%eax
  8005fb:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800601:	52                   	push   %edx
  800602:	50                   	push   %eax
  800603:	51                   	push   %ecx
  800604:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80060a:	83 c0 08             	add    $0x8,%eax
  80060d:	50                   	push   %eax
  80060e:	e8 22 0f 00 00       	call   801535 <sys_cputs>
  800613:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800616:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  80061d:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800623:	c9                   	leave  
  800624:	c3                   	ret    

00800625 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800625:	55                   	push   %ebp
  800626:	89 e5                	mov    %esp,%ebp
  800628:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80062b:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800632:	8d 45 0c             	lea    0xc(%ebp),%eax
  800635:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800638:	8b 45 08             	mov    0x8(%ebp),%eax
  80063b:	83 ec 08             	sub    $0x8,%esp
  80063e:	ff 75 f4             	pushl  -0xc(%ebp)
  800641:	50                   	push   %eax
  800642:	e8 6f ff ff ff       	call   8005b6 <vcprintf>
  800647:	83 c4 10             	add    $0x10,%esp
  80064a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80064d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800650:	c9                   	leave  
  800651:	c3                   	ret    

00800652 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800652:	55                   	push   %ebp
  800653:	89 e5                	mov    %esp,%ebp
  800655:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800658:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80065f:	8b 45 08             	mov    0x8(%ebp),%eax
  800662:	c1 e0 08             	shl    $0x8,%eax
  800665:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  80066a:	8d 45 0c             	lea    0xc(%ebp),%eax
  80066d:	83 c0 04             	add    $0x4,%eax
  800670:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800673:	8b 45 0c             	mov    0xc(%ebp),%eax
  800676:	83 ec 08             	sub    $0x8,%esp
  800679:	ff 75 f4             	pushl  -0xc(%ebp)
  80067c:	50                   	push   %eax
  80067d:	e8 34 ff ff ff       	call   8005b6 <vcprintf>
  800682:	83 c4 10             	add    $0x10,%esp
  800685:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800688:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  80068f:	07 00 00 

	return cnt;
  800692:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800695:	c9                   	leave  
  800696:	c3                   	ret    

00800697 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800697:	55                   	push   %ebp
  800698:	89 e5                	mov    %esp,%ebp
  80069a:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80069d:	e8 d7 0e 00 00       	call   801579 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8006a2:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8006a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ab:	83 ec 08             	sub    $0x8,%esp
  8006ae:	ff 75 f4             	pushl  -0xc(%ebp)
  8006b1:	50                   	push   %eax
  8006b2:	e8 ff fe ff ff       	call   8005b6 <vcprintf>
  8006b7:	83 c4 10             	add    $0x10,%esp
  8006ba:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8006bd:	e8 d1 0e 00 00       	call   801593 <sys_unlock_cons>
	return cnt;
  8006c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006c5:	c9                   	leave  
  8006c6:	c3                   	ret    

008006c7 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8006c7:	55                   	push   %ebp
  8006c8:	89 e5                	mov    %esp,%ebp
  8006ca:	53                   	push   %ebx
  8006cb:	83 ec 14             	sub    $0x14,%esp
  8006ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8006d1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8006d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8006d7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8006da:	8b 45 18             	mov    0x18(%ebp),%eax
  8006dd:	ba 00 00 00 00       	mov    $0x0,%edx
  8006e2:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006e5:	77 55                	ja     80073c <printnum+0x75>
  8006e7:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006ea:	72 05                	jb     8006f1 <printnum+0x2a>
  8006ec:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8006ef:	77 4b                	ja     80073c <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8006f1:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8006f4:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8006f7:	8b 45 18             	mov    0x18(%ebp),%eax
  8006fa:	ba 00 00 00 00       	mov    $0x0,%edx
  8006ff:	52                   	push   %edx
  800700:	50                   	push   %eax
  800701:	ff 75 f4             	pushl  -0xc(%ebp)
  800704:	ff 75 f0             	pushl  -0x10(%ebp)
  800707:	e8 74 13 00 00       	call   801a80 <__udivdi3>
  80070c:	83 c4 10             	add    $0x10,%esp
  80070f:	83 ec 04             	sub    $0x4,%esp
  800712:	ff 75 20             	pushl  0x20(%ebp)
  800715:	53                   	push   %ebx
  800716:	ff 75 18             	pushl  0x18(%ebp)
  800719:	52                   	push   %edx
  80071a:	50                   	push   %eax
  80071b:	ff 75 0c             	pushl  0xc(%ebp)
  80071e:	ff 75 08             	pushl  0x8(%ebp)
  800721:	e8 a1 ff ff ff       	call   8006c7 <printnum>
  800726:	83 c4 20             	add    $0x20,%esp
  800729:	eb 1a                	jmp    800745 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80072b:	83 ec 08             	sub    $0x8,%esp
  80072e:	ff 75 0c             	pushl  0xc(%ebp)
  800731:	ff 75 20             	pushl  0x20(%ebp)
  800734:	8b 45 08             	mov    0x8(%ebp),%eax
  800737:	ff d0                	call   *%eax
  800739:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80073c:	ff 4d 1c             	decl   0x1c(%ebp)
  80073f:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800743:	7f e6                	jg     80072b <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800745:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800748:	bb 00 00 00 00       	mov    $0x0,%ebx
  80074d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800750:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800753:	53                   	push   %ebx
  800754:	51                   	push   %ecx
  800755:	52                   	push   %edx
  800756:	50                   	push   %eax
  800757:	e8 34 14 00 00       	call   801b90 <__umoddi3>
  80075c:	83 c4 10             	add    $0x10,%esp
  80075f:	05 d4 22 80 00       	add    $0x8022d4,%eax
  800764:	8a 00                	mov    (%eax),%al
  800766:	0f be c0             	movsbl %al,%eax
  800769:	83 ec 08             	sub    $0x8,%esp
  80076c:	ff 75 0c             	pushl  0xc(%ebp)
  80076f:	50                   	push   %eax
  800770:	8b 45 08             	mov    0x8(%ebp),%eax
  800773:	ff d0                	call   *%eax
  800775:	83 c4 10             	add    $0x10,%esp
}
  800778:	90                   	nop
  800779:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80077c:	c9                   	leave  
  80077d:	c3                   	ret    

0080077e <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80077e:	55                   	push   %ebp
  80077f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800781:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800785:	7e 1c                	jle    8007a3 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800787:	8b 45 08             	mov    0x8(%ebp),%eax
  80078a:	8b 00                	mov    (%eax),%eax
  80078c:	8d 50 08             	lea    0x8(%eax),%edx
  80078f:	8b 45 08             	mov    0x8(%ebp),%eax
  800792:	89 10                	mov    %edx,(%eax)
  800794:	8b 45 08             	mov    0x8(%ebp),%eax
  800797:	8b 00                	mov    (%eax),%eax
  800799:	83 e8 08             	sub    $0x8,%eax
  80079c:	8b 50 04             	mov    0x4(%eax),%edx
  80079f:	8b 00                	mov    (%eax),%eax
  8007a1:	eb 40                	jmp    8007e3 <getuint+0x65>
	else if (lflag)
  8007a3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007a7:	74 1e                	je     8007c7 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8007a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ac:	8b 00                	mov    (%eax),%eax
  8007ae:	8d 50 04             	lea    0x4(%eax),%edx
  8007b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b4:	89 10                	mov    %edx,(%eax)
  8007b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b9:	8b 00                	mov    (%eax),%eax
  8007bb:	83 e8 04             	sub    $0x4,%eax
  8007be:	8b 00                	mov    (%eax),%eax
  8007c0:	ba 00 00 00 00       	mov    $0x0,%edx
  8007c5:	eb 1c                	jmp    8007e3 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8007c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ca:	8b 00                	mov    (%eax),%eax
  8007cc:	8d 50 04             	lea    0x4(%eax),%edx
  8007cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d2:	89 10                	mov    %edx,(%eax)
  8007d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d7:	8b 00                	mov    (%eax),%eax
  8007d9:	83 e8 04             	sub    $0x4,%eax
  8007dc:	8b 00                	mov    (%eax),%eax
  8007de:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8007e3:	5d                   	pop    %ebp
  8007e4:	c3                   	ret    

008007e5 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8007e5:	55                   	push   %ebp
  8007e6:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007e8:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007ec:	7e 1c                	jle    80080a <getint+0x25>
		return va_arg(*ap, long long);
  8007ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f1:	8b 00                	mov    (%eax),%eax
  8007f3:	8d 50 08             	lea    0x8(%eax),%edx
  8007f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f9:	89 10                	mov    %edx,(%eax)
  8007fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fe:	8b 00                	mov    (%eax),%eax
  800800:	83 e8 08             	sub    $0x8,%eax
  800803:	8b 50 04             	mov    0x4(%eax),%edx
  800806:	8b 00                	mov    (%eax),%eax
  800808:	eb 38                	jmp    800842 <getint+0x5d>
	else if (lflag)
  80080a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80080e:	74 1a                	je     80082a <getint+0x45>
		return va_arg(*ap, long);
  800810:	8b 45 08             	mov    0x8(%ebp),%eax
  800813:	8b 00                	mov    (%eax),%eax
  800815:	8d 50 04             	lea    0x4(%eax),%edx
  800818:	8b 45 08             	mov    0x8(%ebp),%eax
  80081b:	89 10                	mov    %edx,(%eax)
  80081d:	8b 45 08             	mov    0x8(%ebp),%eax
  800820:	8b 00                	mov    (%eax),%eax
  800822:	83 e8 04             	sub    $0x4,%eax
  800825:	8b 00                	mov    (%eax),%eax
  800827:	99                   	cltd   
  800828:	eb 18                	jmp    800842 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80082a:	8b 45 08             	mov    0x8(%ebp),%eax
  80082d:	8b 00                	mov    (%eax),%eax
  80082f:	8d 50 04             	lea    0x4(%eax),%edx
  800832:	8b 45 08             	mov    0x8(%ebp),%eax
  800835:	89 10                	mov    %edx,(%eax)
  800837:	8b 45 08             	mov    0x8(%ebp),%eax
  80083a:	8b 00                	mov    (%eax),%eax
  80083c:	83 e8 04             	sub    $0x4,%eax
  80083f:	8b 00                	mov    (%eax),%eax
  800841:	99                   	cltd   
}
  800842:	5d                   	pop    %ebp
  800843:	c3                   	ret    

00800844 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800844:	55                   	push   %ebp
  800845:	89 e5                	mov    %esp,%ebp
  800847:	56                   	push   %esi
  800848:	53                   	push   %ebx
  800849:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80084c:	eb 17                	jmp    800865 <vprintfmt+0x21>
			if (ch == '\0')
  80084e:	85 db                	test   %ebx,%ebx
  800850:	0f 84 c1 03 00 00    	je     800c17 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800856:	83 ec 08             	sub    $0x8,%esp
  800859:	ff 75 0c             	pushl  0xc(%ebp)
  80085c:	53                   	push   %ebx
  80085d:	8b 45 08             	mov    0x8(%ebp),%eax
  800860:	ff d0                	call   *%eax
  800862:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800865:	8b 45 10             	mov    0x10(%ebp),%eax
  800868:	8d 50 01             	lea    0x1(%eax),%edx
  80086b:	89 55 10             	mov    %edx,0x10(%ebp)
  80086e:	8a 00                	mov    (%eax),%al
  800870:	0f b6 d8             	movzbl %al,%ebx
  800873:	83 fb 25             	cmp    $0x25,%ebx
  800876:	75 d6                	jne    80084e <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800878:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80087c:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800883:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80088a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800891:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800898:	8b 45 10             	mov    0x10(%ebp),%eax
  80089b:	8d 50 01             	lea    0x1(%eax),%edx
  80089e:	89 55 10             	mov    %edx,0x10(%ebp)
  8008a1:	8a 00                	mov    (%eax),%al
  8008a3:	0f b6 d8             	movzbl %al,%ebx
  8008a6:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8008a9:	83 f8 5b             	cmp    $0x5b,%eax
  8008ac:	0f 87 3d 03 00 00    	ja     800bef <vprintfmt+0x3ab>
  8008b2:	8b 04 85 f8 22 80 00 	mov    0x8022f8(,%eax,4),%eax
  8008b9:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8008bb:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8008bf:	eb d7                	jmp    800898 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8008c1:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8008c5:	eb d1                	jmp    800898 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008c7:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8008ce:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8008d1:	89 d0                	mov    %edx,%eax
  8008d3:	c1 e0 02             	shl    $0x2,%eax
  8008d6:	01 d0                	add    %edx,%eax
  8008d8:	01 c0                	add    %eax,%eax
  8008da:	01 d8                	add    %ebx,%eax
  8008dc:	83 e8 30             	sub    $0x30,%eax
  8008df:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8008e2:	8b 45 10             	mov    0x10(%ebp),%eax
  8008e5:	8a 00                	mov    (%eax),%al
  8008e7:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8008ea:	83 fb 2f             	cmp    $0x2f,%ebx
  8008ed:	7e 3e                	jle    80092d <vprintfmt+0xe9>
  8008ef:	83 fb 39             	cmp    $0x39,%ebx
  8008f2:	7f 39                	jg     80092d <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008f4:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8008f7:	eb d5                	jmp    8008ce <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8008f9:	8b 45 14             	mov    0x14(%ebp),%eax
  8008fc:	83 c0 04             	add    $0x4,%eax
  8008ff:	89 45 14             	mov    %eax,0x14(%ebp)
  800902:	8b 45 14             	mov    0x14(%ebp),%eax
  800905:	83 e8 04             	sub    $0x4,%eax
  800908:	8b 00                	mov    (%eax),%eax
  80090a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80090d:	eb 1f                	jmp    80092e <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80090f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800913:	79 83                	jns    800898 <vprintfmt+0x54>
				width = 0;
  800915:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80091c:	e9 77 ff ff ff       	jmp    800898 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800921:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800928:	e9 6b ff ff ff       	jmp    800898 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80092d:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80092e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800932:	0f 89 60 ff ff ff    	jns    800898 <vprintfmt+0x54>
				width = precision, precision = -1;
  800938:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80093b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80093e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800945:	e9 4e ff ff ff       	jmp    800898 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80094a:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80094d:	e9 46 ff ff ff       	jmp    800898 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800952:	8b 45 14             	mov    0x14(%ebp),%eax
  800955:	83 c0 04             	add    $0x4,%eax
  800958:	89 45 14             	mov    %eax,0x14(%ebp)
  80095b:	8b 45 14             	mov    0x14(%ebp),%eax
  80095e:	83 e8 04             	sub    $0x4,%eax
  800961:	8b 00                	mov    (%eax),%eax
  800963:	83 ec 08             	sub    $0x8,%esp
  800966:	ff 75 0c             	pushl  0xc(%ebp)
  800969:	50                   	push   %eax
  80096a:	8b 45 08             	mov    0x8(%ebp),%eax
  80096d:	ff d0                	call   *%eax
  80096f:	83 c4 10             	add    $0x10,%esp
			break;
  800972:	e9 9b 02 00 00       	jmp    800c12 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800977:	8b 45 14             	mov    0x14(%ebp),%eax
  80097a:	83 c0 04             	add    $0x4,%eax
  80097d:	89 45 14             	mov    %eax,0x14(%ebp)
  800980:	8b 45 14             	mov    0x14(%ebp),%eax
  800983:	83 e8 04             	sub    $0x4,%eax
  800986:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800988:	85 db                	test   %ebx,%ebx
  80098a:	79 02                	jns    80098e <vprintfmt+0x14a>
				err = -err;
  80098c:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80098e:	83 fb 64             	cmp    $0x64,%ebx
  800991:	7f 0b                	jg     80099e <vprintfmt+0x15a>
  800993:	8b 34 9d 40 21 80 00 	mov    0x802140(,%ebx,4),%esi
  80099a:	85 f6                	test   %esi,%esi
  80099c:	75 19                	jne    8009b7 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80099e:	53                   	push   %ebx
  80099f:	68 e5 22 80 00       	push   $0x8022e5
  8009a4:	ff 75 0c             	pushl  0xc(%ebp)
  8009a7:	ff 75 08             	pushl  0x8(%ebp)
  8009aa:	e8 70 02 00 00       	call   800c1f <printfmt>
  8009af:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8009b2:	e9 5b 02 00 00       	jmp    800c12 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8009b7:	56                   	push   %esi
  8009b8:	68 ee 22 80 00       	push   $0x8022ee
  8009bd:	ff 75 0c             	pushl  0xc(%ebp)
  8009c0:	ff 75 08             	pushl  0x8(%ebp)
  8009c3:	e8 57 02 00 00       	call   800c1f <printfmt>
  8009c8:	83 c4 10             	add    $0x10,%esp
			break;
  8009cb:	e9 42 02 00 00       	jmp    800c12 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8009d0:	8b 45 14             	mov    0x14(%ebp),%eax
  8009d3:	83 c0 04             	add    $0x4,%eax
  8009d6:	89 45 14             	mov    %eax,0x14(%ebp)
  8009d9:	8b 45 14             	mov    0x14(%ebp),%eax
  8009dc:	83 e8 04             	sub    $0x4,%eax
  8009df:	8b 30                	mov    (%eax),%esi
  8009e1:	85 f6                	test   %esi,%esi
  8009e3:	75 05                	jne    8009ea <vprintfmt+0x1a6>
				p = "(null)";
  8009e5:	be f1 22 80 00       	mov    $0x8022f1,%esi
			if (width > 0 && padc != '-')
  8009ea:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009ee:	7e 6d                	jle    800a5d <vprintfmt+0x219>
  8009f0:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8009f4:	74 67                	je     800a5d <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8009f6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009f9:	83 ec 08             	sub    $0x8,%esp
  8009fc:	50                   	push   %eax
  8009fd:	56                   	push   %esi
  8009fe:	e8 1e 03 00 00       	call   800d21 <strnlen>
  800a03:	83 c4 10             	add    $0x10,%esp
  800a06:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a09:	eb 16                	jmp    800a21 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a0b:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a0f:	83 ec 08             	sub    $0x8,%esp
  800a12:	ff 75 0c             	pushl  0xc(%ebp)
  800a15:	50                   	push   %eax
  800a16:	8b 45 08             	mov    0x8(%ebp),%eax
  800a19:	ff d0                	call   *%eax
  800a1b:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a1e:	ff 4d e4             	decl   -0x1c(%ebp)
  800a21:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a25:	7f e4                	jg     800a0b <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a27:	eb 34                	jmp    800a5d <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a29:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a2d:	74 1c                	je     800a4b <vprintfmt+0x207>
  800a2f:	83 fb 1f             	cmp    $0x1f,%ebx
  800a32:	7e 05                	jle    800a39 <vprintfmt+0x1f5>
  800a34:	83 fb 7e             	cmp    $0x7e,%ebx
  800a37:	7e 12                	jle    800a4b <vprintfmt+0x207>
					putch('?', putdat);
  800a39:	83 ec 08             	sub    $0x8,%esp
  800a3c:	ff 75 0c             	pushl  0xc(%ebp)
  800a3f:	6a 3f                	push   $0x3f
  800a41:	8b 45 08             	mov    0x8(%ebp),%eax
  800a44:	ff d0                	call   *%eax
  800a46:	83 c4 10             	add    $0x10,%esp
  800a49:	eb 0f                	jmp    800a5a <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a4b:	83 ec 08             	sub    $0x8,%esp
  800a4e:	ff 75 0c             	pushl  0xc(%ebp)
  800a51:	53                   	push   %ebx
  800a52:	8b 45 08             	mov    0x8(%ebp),%eax
  800a55:	ff d0                	call   *%eax
  800a57:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a5a:	ff 4d e4             	decl   -0x1c(%ebp)
  800a5d:	89 f0                	mov    %esi,%eax
  800a5f:	8d 70 01             	lea    0x1(%eax),%esi
  800a62:	8a 00                	mov    (%eax),%al
  800a64:	0f be d8             	movsbl %al,%ebx
  800a67:	85 db                	test   %ebx,%ebx
  800a69:	74 24                	je     800a8f <vprintfmt+0x24b>
  800a6b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a6f:	78 b8                	js     800a29 <vprintfmt+0x1e5>
  800a71:	ff 4d e0             	decl   -0x20(%ebp)
  800a74:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a78:	79 af                	jns    800a29 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a7a:	eb 13                	jmp    800a8f <vprintfmt+0x24b>
				putch(' ', putdat);
  800a7c:	83 ec 08             	sub    $0x8,%esp
  800a7f:	ff 75 0c             	pushl  0xc(%ebp)
  800a82:	6a 20                	push   $0x20
  800a84:	8b 45 08             	mov    0x8(%ebp),%eax
  800a87:	ff d0                	call   *%eax
  800a89:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a8c:	ff 4d e4             	decl   -0x1c(%ebp)
  800a8f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a93:	7f e7                	jg     800a7c <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a95:	e9 78 01 00 00       	jmp    800c12 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a9a:	83 ec 08             	sub    $0x8,%esp
  800a9d:	ff 75 e8             	pushl  -0x18(%ebp)
  800aa0:	8d 45 14             	lea    0x14(%ebp),%eax
  800aa3:	50                   	push   %eax
  800aa4:	e8 3c fd ff ff       	call   8007e5 <getint>
  800aa9:	83 c4 10             	add    $0x10,%esp
  800aac:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800aaf:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800ab2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ab5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ab8:	85 d2                	test   %edx,%edx
  800aba:	79 23                	jns    800adf <vprintfmt+0x29b>
				putch('-', putdat);
  800abc:	83 ec 08             	sub    $0x8,%esp
  800abf:	ff 75 0c             	pushl  0xc(%ebp)
  800ac2:	6a 2d                	push   $0x2d
  800ac4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac7:	ff d0                	call   *%eax
  800ac9:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800acc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800acf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ad2:	f7 d8                	neg    %eax
  800ad4:	83 d2 00             	adc    $0x0,%edx
  800ad7:	f7 da                	neg    %edx
  800ad9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800adc:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800adf:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ae6:	e9 bc 00 00 00       	jmp    800ba7 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800aeb:	83 ec 08             	sub    $0x8,%esp
  800aee:	ff 75 e8             	pushl  -0x18(%ebp)
  800af1:	8d 45 14             	lea    0x14(%ebp),%eax
  800af4:	50                   	push   %eax
  800af5:	e8 84 fc ff ff       	call   80077e <getuint>
  800afa:	83 c4 10             	add    $0x10,%esp
  800afd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b00:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b03:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b0a:	e9 98 00 00 00       	jmp    800ba7 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b0f:	83 ec 08             	sub    $0x8,%esp
  800b12:	ff 75 0c             	pushl  0xc(%ebp)
  800b15:	6a 58                	push   $0x58
  800b17:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1a:	ff d0                	call   *%eax
  800b1c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b1f:	83 ec 08             	sub    $0x8,%esp
  800b22:	ff 75 0c             	pushl  0xc(%ebp)
  800b25:	6a 58                	push   $0x58
  800b27:	8b 45 08             	mov    0x8(%ebp),%eax
  800b2a:	ff d0                	call   *%eax
  800b2c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b2f:	83 ec 08             	sub    $0x8,%esp
  800b32:	ff 75 0c             	pushl  0xc(%ebp)
  800b35:	6a 58                	push   $0x58
  800b37:	8b 45 08             	mov    0x8(%ebp),%eax
  800b3a:	ff d0                	call   *%eax
  800b3c:	83 c4 10             	add    $0x10,%esp
			break;
  800b3f:	e9 ce 00 00 00       	jmp    800c12 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b44:	83 ec 08             	sub    $0x8,%esp
  800b47:	ff 75 0c             	pushl  0xc(%ebp)
  800b4a:	6a 30                	push   $0x30
  800b4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b4f:	ff d0                	call   *%eax
  800b51:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b54:	83 ec 08             	sub    $0x8,%esp
  800b57:	ff 75 0c             	pushl  0xc(%ebp)
  800b5a:	6a 78                	push   $0x78
  800b5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5f:	ff d0                	call   *%eax
  800b61:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b64:	8b 45 14             	mov    0x14(%ebp),%eax
  800b67:	83 c0 04             	add    $0x4,%eax
  800b6a:	89 45 14             	mov    %eax,0x14(%ebp)
  800b6d:	8b 45 14             	mov    0x14(%ebp),%eax
  800b70:	83 e8 04             	sub    $0x4,%eax
  800b73:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b75:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b78:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b7f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b86:	eb 1f                	jmp    800ba7 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b88:	83 ec 08             	sub    $0x8,%esp
  800b8b:	ff 75 e8             	pushl  -0x18(%ebp)
  800b8e:	8d 45 14             	lea    0x14(%ebp),%eax
  800b91:	50                   	push   %eax
  800b92:	e8 e7 fb ff ff       	call   80077e <getuint>
  800b97:	83 c4 10             	add    $0x10,%esp
  800b9a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b9d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800ba0:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800ba7:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800bab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800bae:	83 ec 04             	sub    $0x4,%esp
  800bb1:	52                   	push   %edx
  800bb2:	ff 75 e4             	pushl  -0x1c(%ebp)
  800bb5:	50                   	push   %eax
  800bb6:	ff 75 f4             	pushl  -0xc(%ebp)
  800bb9:	ff 75 f0             	pushl  -0x10(%ebp)
  800bbc:	ff 75 0c             	pushl  0xc(%ebp)
  800bbf:	ff 75 08             	pushl  0x8(%ebp)
  800bc2:	e8 00 fb ff ff       	call   8006c7 <printnum>
  800bc7:	83 c4 20             	add    $0x20,%esp
			break;
  800bca:	eb 46                	jmp    800c12 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800bcc:	83 ec 08             	sub    $0x8,%esp
  800bcf:	ff 75 0c             	pushl  0xc(%ebp)
  800bd2:	53                   	push   %ebx
  800bd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd6:	ff d0                	call   *%eax
  800bd8:	83 c4 10             	add    $0x10,%esp
			break;
  800bdb:	eb 35                	jmp    800c12 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800bdd:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800be4:	eb 2c                	jmp    800c12 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800be6:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800bed:	eb 23                	jmp    800c12 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800bef:	83 ec 08             	sub    $0x8,%esp
  800bf2:	ff 75 0c             	pushl  0xc(%ebp)
  800bf5:	6a 25                	push   $0x25
  800bf7:	8b 45 08             	mov    0x8(%ebp),%eax
  800bfa:	ff d0                	call   *%eax
  800bfc:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800bff:	ff 4d 10             	decl   0x10(%ebp)
  800c02:	eb 03                	jmp    800c07 <vprintfmt+0x3c3>
  800c04:	ff 4d 10             	decl   0x10(%ebp)
  800c07:	8b 45 10             	mov    0x10(%ebp),%eax
  800c0a:	48                   	dec    %eax
  800c0b:	8a 00                	mov    (%eax),%al
  800c0d:	3c 25                	cmp    $0x25,%al
  800c0f:	75 f3                	jne    800c04 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c11:	90                   	nop
		}
	}
  800c12:	e9 35 fc ff ff       	jmp    80084c <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c17:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c18:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c1b:	5b                   	pop    %ebx
  800c1c:	5e                   	pop    %esi
  800c1d:	5d                   	pop    %ebp
  800c1e:	c3                   	ret    

00800c1f <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c1f:	55                   	push   %ebp
  800c20:	89 e5                	mov    %esp,%ebp
  800c22:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c25:	8d 45 10             	lea    0x10(%ebp),%eax
  800c28:	83 c0 04             	add    $0x4,%eax
  800c2b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c2e:	8b 45 10             	mov    0x10(%ebp),%eax
  800c31:	ff 75 f4             	pushl  -0xc(%ebp)
  800c34:	50                   	push   %eax
  800c35:	ff 75 0c             	pushl  0xc(%ebp)
  800c38:	ff 75 08             	pushl  0x8(%ebp)
  800c3b:	e8 04 fc ff ff       	call   800844 <vprintfmt>
  800c40:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c43:	90                   	nop
  800c44:	c9                   	leave  
  800c45:	c3                   	ret    

00800c46 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c46:	55                   	push   %ebp
  800c47:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c49:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c4c:	8b 40 08             	mov    0x8(%eax),%eax
  800c4f:	8d 50 01             	lea    0x1(%eax),%edx
  800c52:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c55:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c58:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c5b:	8b 10                	mov    (%eax),%edx
  800c5d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c60:	8b 40 04             	mov    0x4(%eax),%eax
  800c63:	39 c2                	cmp    %eax,%edx
  800c65:	73 12                	jae    800c79 <sprintputch+0x33>
		*b->buf++ = ch;
  800c67:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c6a:	8b 00                	mov    (%eax),%eax
  800c6c:	8d 48 01             	lea    0x1(%eax),%ecx
  800c6f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c72:	89 0a                	mov    %ecx,(%edx)
  800c74:	8b 55 08             	mov    0x8(%ebp),%edx
  800c77:	88 10                	mov    %dl,(%eax)
}
  800c79:	90                   	nop
  800c7a:	5d                   	pop    %ebp
  800c7b:	c3                   	ret    

00800c7c <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c7c:	55                   	push   %ebp
  800c7d:	89 e5                	mov    %esp,%ebp
  800c7f:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c82:	8b 45 08             	mov    0x8(%ebp),%eax
  800c85:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c88:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c8b:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c91:	01 d0                	add    %edx,%eax
  800c93:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c96:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c9d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ca1:	74 06                	je     800ca9 <vsnprintf+0x2d>
  800ca3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ca7:	7f 07                	jg     800cb0 <vsnprintf+0x34>
		return -E_INVAL;
  800ca9:	b8 03 00 00 00       	mov    $0x3,%eax
  800cae:	eb 20                	jmp    800cd0 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800cb0:	ff 75 14             	pushl  0x14(%ebp)
  800cb3:	ff 75 10             	pushl  0x10(%ebp)
  800cb6:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800cb9:	50                   	push   %eax
  800cba:	68 46 0c 80 00       	push   $0x800c46
  800cbf:	e8 80 fb ff ff       	call   800844 <vprintfmt>
  800cc4:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800cc7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800cca:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ccd:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800cd0:	c9                   	leave  
  800cd1:	c3                   	ret    

00800cd2 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800cd2:	55                   	push   %ebp
  800cd3:	89 e5                	mov    %esp,%ebp
  800cd5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800cd8:	8d 45 10             	lea    0x10(%ebp),%eax
  800cdb:	83 c0 04             	add    $0x4,%eax
  800cde:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ce1:	8b 45 10             	mov    0x10(%ebp),%eax
  800ce4:	ff 75 f4             	pushl  -0xc(%ebp)
  800ce7:	50                   	push   %eax
  800ce8:	ff 75 0c             	pushl  0xc(%ebp)
  800ceb:	ff 75 08             	pushl  0x8(%ebp)
  800cee:	e8 89 ff ff ff       	call   800c7c <vsnprintf>
  800cf3:	83 c4 10             	add    $0x10,%esp
  800cf6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800cf9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cfc:	c9                   	leave  
  800cfd:	c3                   	ret    

00800cfe <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800cfe:	55                   	push   %ebp
  800cff:	89 e5                	mov    %esp,%ebp
  800d01:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d04:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d0b:	eb 06                	jmp    800d13 <strlen+0x15>
		n++;
  800d0d:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d10:	ff 45 08             	incl   0x8(%ebp)
  800d13:	8b 45 08             	mov    0x8(%ebp),%eax
  800d16:	8a 00                	mov    (%eax),%al
  800d18:	84 c0                	test   %al,%al
  800d1a:	75 f1                	jne    800d0d <strlen+0xf>
		n++;
	return n;
  800d1c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d1f:	c9                   	leave  
  800d20:	c3                   	ret    

00800d21 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d21:	55                   	push   %ebp
  800d22:	89 e5                	mov    %esp,%ebp
  800d24:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d27:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d2e:	eb 09                	jmp    800d39 <strnlen+0x18>
		n++;
  800d30:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d33:	ff 45 08             	incl   0x8(%ebp)
  800d36:	ff 4d 0c             	decl   0xc(%ebp)
  800d39:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d3d:	74 09                	je     800d48 <strnlen+0x27>
  800d3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d42:	8a 00                	mov    (%eax),%al
  800d44:	84 c0                	test   %al,%al
  800d46:	75 e8                	jne    800d30 <strnlen+0xf>
		n++;
	return n;
  800d48:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d4b:	c9                   	leave  
  800d4c:	c3                   	ret    

00800d4d <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d4d:	55                   	push   %ebp
  800d4e:	89 e5                	mov    %esp,%ebp
  800d50:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d53:	8b 45 08             	mov    0x8(%ebp),%eax
  800d56:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d59:	90                   	nop
  800d5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5d:	8d 50 01             	lea    0x1(%eax),%edx
  800d60:	89 55 08             	mov    %edx,0x8(%ebp)
  800d63:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d66:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d69:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d6c:	8a 12                	mov    (%edx),%dl
  800d6e:	88 10                	mov    %dl,(%eax)
  800d70:	8a 00                	mov    (%eax),%al
  800d72:	84 c0                	test   %al,%al
  800d74:	75 e4                	jne    800d5a <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d76:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d79:	c9                   	leave  
  800d7a:	c3                   	ret    

00800d7b <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d7b:	55                   	push   %ebp
  800d7c:	89 e5                	mov    %esp,%ebp
  800d7e:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d81:	8b 45 08             	mov    0x8(%ebp),%eax
  800d84:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d87:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d8e:	eb 1f                	jmp    800daf <strncpy+0x34>
		*dst++ = *src;
  800d90:	8b 45 08             	mov    0x8(%ebp),%eax
  800d93:	8d 50 01             	lea    0x1(%eax),%edx
  800d96:	89 55 08             	mov    %edx,0x8(%ebp)
  800d99:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d9c:	8a 12                	mov    (%edx),%dl
  800d9e:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800da0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800da3:	8a 00                	mov    (%eax),%al
  800da5:	84 c0                	test   %al,%al
  800da7:	74 03                	je     800dac <strncpy+0x31>
			src++;
  800da9:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800dac:	ff 45 fc             	incl   -0x4(%ebp)
  800daf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800db2:	3b 45 10             	cmp    0x10(%ebp),%eax
  800db5:	72 d9                	jb     800d90 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800db7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800dba:	c9                   	leave  
  800dbb:	c3                   	ret    

00800dbc <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800dbc:	55                   	push   %ebp
  800dbd:	89 e5                	mov    %esp,%ebp
  800dbf:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800dc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800dc8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dcc:	74 30                	je     800dfe <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800dce:	eb 16                	jmp    800de6 <strlcpy+0x2a>
			*dst++ = *src++;
  800dd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd3:	8d 50 01             	lea    0x1(%eax),%edx
  800dd6:	89 55 08             	mov    %edx,0x8(%ebp)
  800dd9:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ddc:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ddf:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800de2:	8a 12                	mov    (%edx),%dl
  800de4:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800de6:	ff 4d 10             	decl   0x10(%ebp)
  800de9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ded:	74 09                	je     800df8 <strlcpy+0x3c>
  800def:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df2:	8a 00                	mov    (%eax),%al
  800df4:	84 c0                	test   %al,%al
  800df6:	75 d8                	jne    800dd0 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800df8:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfb:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800dfe:	8b 55 08             	mov    0x8(%ebp),%edx
  800e01:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e04:	29 c2                	sub    %eax,%edx
  800e06:	89 d0                	mov    %edx,%eax
}
  800e08:	c9                   	leave  
  800e09:	c3                   	ret    

00800e0a <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e0a:	55                   	push   %ebp
  800e0b:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e0d:	eb 06                	jmp    800e15 <strcmp+0xb>
		p++, q++;
  800e0f:	ff 45 08             	incl   0x8(%ebp)
  800e12:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e15:	8b 45 08             	mov    0x8(%ebp),%eax
  800e18:	8a 00                	mov    (%eax),%al
  800e1a:	84 c0                	test   %al,%al
  800e1c:	74 0e                	je     800e2c <strcmp+0x22>
  800e1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e21:	8a 10                	mov    (%eax),%dl
  800e23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e26:	8a 00                	mov    (%eax),%al
  800e28:	38 c2                	cmp    %al,%dl
  800e2a:	74 e3                	je     800e0f <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2f:	8a 00                	mov    (%eax),%al
  800e31:	0f b6 d0             	movzbl %al,%edx
  800e34:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e37:	8a 00                	mov    (%eax),%al
  800e39:	0f b6 c0             	movzbl %al,%eax
  800e3c:	29 c2                	sub    %eax,%edx
  800e3e:	89 d0                	mov    %edx,%eax
}
  800e40:	5d                   	pop    %ebp
  800e41:	c3                   	ret    

00800e42 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e42:	55                   	push   %ebp
  800e43:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e45:	eb 09                	jmp    800e50 <strncmp+0xe>
		n--, p++, q++;
  800e47:	ff 4d 10             	decl   0x10(%ebp)
  800e4a:	ff 45 08             	incl   0x8(%ebp)
  800e4d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e50:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e54:	74 17                	je     800e6d <strncmp+0x2b>
  800e56:	8b 45 08             	mov    0x8(%ebp),%eax
  800e59:	8a 00                	mov    (%eax),%al
  800e5b:	84 c0                	test   %al,%al
  800e5d:	74 0e                	je     800e6d <strncmp+0x2b>
  800e5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e62:	8a 10                	mov    (%eax),%dl
  800e64:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e67:	8a 00                	mov    (%eax),%al
  800e69:	38 c2                	cmp    %al,%dl
  800e6b:	74 da                	je     800e47 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e6d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e71:	75 07                	jne    800e7a <strncmp+0x38>
		return 0;
  800e73:	b8 00 00 00 00       	mov    $0x0,%eax
  800e78:	eb 14                	jmp    800e8e <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7d:	8a 00                	mov    (%eax),%al
  800e7f:	0f b6 d0             	movzbl %al,%edx
  800e82:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e85:	8a 00                	mov    (%eax),%al
  800e87:	0f b6 c0             	movzbl %al,%eax
  800e8a:	29 c2                	sub    %eax,%edx
  800e8c:	89 d0                	mov    %edx,%eax
}
  800e8e:	5d                   	pop    %ebp
  800e8f:	c3                   	ret    

00800e90 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e90:	55                   	push   %ebp
  800e91:	89 e5                	mov    %esp,%ebp
  800e93:	83 ec 04             	sub    $0x4,%esp
  800e96:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e99:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e9c:	eb 12                	jmp    800eb0 <strchr+0x20>
		if (*s == c)
  800e9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea1:	8a 00                	mov    (%eax),%al
  800ea3:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ea6:	75 05                	jne    800ead <strchr+0x1d>
			return (char *) s;
  800ea8:	8b 45 08             	mov    0x8(%ebp),%eax
  800eab:	eb 11                	jmp    800ebe <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800ead:	ff 45 08             	incl   0x8(%ebp)
  800eb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb3:	8a 00                	mov    (%eax),%al
  800eb5:	84 c0                	test   %al,%al
  800eb7:	75 e5                	jne    800e9e <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800eb9:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ebe:	c9                   	leave  
  800ebf:	c3                   	ret    

00800ec0 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800ec0:	55                   	push   %ebp
  800ec1:	89 e5                	mov    %esp,%ebp
  800ec3:	83 ec 04             	sub    $0x4,%esp
  800ec6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec9:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ecc:	eb 0d                	jmp    800edb <strfind+0x1b>
		if (*s == c)
  800ece:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed1:	8a 00                	mov    (%eax),%al
  800ed3:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ed6:	74 0e                	je     800ee6 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800ed8:	ff 45 08             	incl   0x8(%ebp)
  800edb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ede:	8a 00                	mov    (%eax),%al
  800ee0:	84 c0                	test   %al,%al
  800ee2:	75 ea                	jne    800ece <strfind+0xe>
  800ee4:	eb 01                	jmp    800ee7 <strfind+0x27>
		if (*s == c)
			break;
  800ee6:	90                   	nop
	return (char *) s;
  800ee7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800eea:	c9                   	leave  
  800eeb:	c3                   	ret    

00800eec <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800eec:	55                   	push   %ebp
  800eed:	89 e5                	mov    %esp,%ebp
  800eef:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800ef2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800ef8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800efc:	76 63                	jbe    800f61 <memset+0x75>
		uint64 data_block = c;
  800efe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f01:	99                   	cltd   
  800f02:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f05:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f08:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f0b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f0e:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f12:	c1 e0 08             	shl    $0x8,%eax
  800f15:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f18:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f1b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f1e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f21:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f25:	c1 e0 10             	shl    $0x10,%eax
  800f28:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f2b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f31:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f34:	89 c2                	mov    %eax,%edx
  800f36:	b8 00 00 00 00       	mov    $0x0,%eax
  800f3b:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f3e:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f41:	eb 18                	jmp    800f5b <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f43:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f46:	8d 41 08             	lea    0x8(%ecx),%eax
  800f49:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f4c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f4f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f52:	89 01                	mov    %eax,(%ecx)
  800f54:	89 51 04             	mov    %edx,0x4(%ecx)
  800f57:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f5b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f5f:	77 e2                	ja     800f43 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f61:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f65:	74 23                	je     800f8a <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f67:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f6a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f6d:	eb 0e                	jmp    800f7d <memset+0x91>
			*p8++ = (uint8)c;
  800f6f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f72:	8d 50 01             	lea    0x1(%eax),%edx
  800f75:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f78:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f7b:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f7d:	8b 45 10             	mov    0x10(%ebp),%eax
  800f80:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f83:	89 55 10             	mov    %edx,0x10(%ebp)
  800f86:	85 c0                	test   %eax,%eax
  800f88:	75 e5                	jne    800f6f <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f8a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f8d:	c9                   	leave  
  800f8e:	c3                   	ret    

00800f8f <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f8f:	55                   	push   %ebp
  800f90:	89 e5                	mov    %esp,%ebp
  800f92:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f95:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f98:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800fa1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fa5:	76 24                	jbe    800fcb <memcpy+0x3c>
		while(n >= 8){
  800fa7:	eb 1c                	jmp    800fc5 <memcpy+0x36>
			*d64 = *s64;
  800fa9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fac:	8b 50 04             	mov    0x4(%eax),%edx
  800faf:	8b 00                	mov    (%eax),%eax
  800fb1:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800fb4:	89 01                	mov    %eax,(%ecx)
  800fb6:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800fb9:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800fbd:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800fc1:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800fc5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fc9:	77 de                	ja     800fa9 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800fcb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fcf:	74 31                	je     801002 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800fd1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fd4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800fd7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fda:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800fdd:	eb 16                	jmp    800ff5 <memcpy+0x66>
			*d8++ = *s8++;
  800fdf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fe2:	8d 50 01             	lea    0x1(%eax),%edx
  800fe5:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800fe8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800feb:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fee:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800ff1:	8a 12                	mov    (%edx),%dl
  800ff3:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800ff5:	8b 45 10             	mov    0x10(%ebp),%eax
  800ff8:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ffb:	89 55 10             	mov    %edx,0x10(%ebp)
  800ffe:	85 c0                	test   %eax,%eax
  801000:	75 dd                	jne    800fdf <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801002:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801005:	c9                   	leave  
  801006:	c3                   	ret    

00801007 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801007:	55                   	push   %ebp
  801008:	89 e5                	mov    %esp,%ebp
  80100a:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80100d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801010:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801013:	8b 45 08             	mov    0x8(%ebp),%eax
  801016:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801019:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80101c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80101f:	73 50                	jae    801071 <memmove+0x6a>
  801021:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801024:	8b 45 10             	mov    0x10(%ebp),%eax
  801027:	01 d0                	add    %edx,%eax
  801029:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80102c:	76 43                	jbe    801071 <memmove+0x6a>
		s += n;
  80102e:	8b 45 10             	mov    0x10(%ebp),%eax
  801031:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801034:	8b 45 10             	mov    0x10(%ebp),%eax
  801037:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80103a:	eb 10                	jmp    80104c <memmove+0x45>
			*--d = *--s;
  80103c:	ff 4d f8             	decl   -0x8(%ebp)
  80103f:	ff 4d fc             	decl   -0x4(%ebp)
  801042:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801045:	8a 10                	mov    (%eax),%dl
  801047:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80104a:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80104c:	8b 45 10             	mov    0x10(%ebp),%eax
  80104f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801052:	89 55 10             	mov    %edx,0x10(%ebp)
  801055:	85 c0                	test   %eax,%eax
  801057:	75 e3                	jne    80103c <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801059:	eb 23                	jmp    80107e <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80105b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80105e:	8d 50 01             	lea    0x1(%eax),%edx
  801061:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801064:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801067:	8d 4a 01             	lea    0x1(%edx),%ecx
  80106a:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80106d:	8a 12                	mov    (%edx),%dl
  80106f:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801071:	8b 45 10             	mov    0x10(%ebp),%eax
  801074:	8d 50 ff             	lea    -0x1(%eax),%edx
  801077:	89 55 10             	mov    %edx,0x10(%ebp)
  80107a:	85 c0                	test   %eax,%eax
  80107c:	75 dd                	jne    80105b <memmove+0x54>
			*d++ = *s++;

	return dst;
  80107e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801081:	c9                   	leave  
  801082:	c3                   	ret    

00801083 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801083:	55                   	push   %ebp
  801084:	89 e5                	mov    %esp,%ebp
  801086:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801089:	8b 45 08             	mov    0x8(%ebp),%eax
  80108c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80108f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801092:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801095:	eb 2a                	jmp    8010c1 <memcmp+0x3e>
		if (*s1 != *s2)
  801097:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80109a:	8a 10                	mov    (%eax),%dl
  80109c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80109f:	8a 00                	mov    (%eax),%al
  8010a1:	38 c2                	cmp    %al,%dl
  8010a3:	74 16                	je     8010bb <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010a5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010a8:	8a 00                	mov    (%eax),%al
  8010aa:	0f b6 d0             	movzbl %al,%edx
  8010ad:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010b0:	8a 00                	mov    (%eax),%al
  8010b2:	0f b6 c0             	movzbl %al,%eax
  8010b5:	29 c2                	sub    %eax,%edx
  8010b7:	89 d0                	mov    %edx,%eax
  8010b9:	eb 18                	jmp    8010d3 <memcmp+0x50>
		s1++, s2++;
  8010bb:	ff 45 fc             	incl   -0x4(%ebp)
  8010be:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8010c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010c7:	89 55 10             	mov    %edx,0x10(%ebp)
  8010ca:	85 c0                	test   %eax,%eax
  8010cc:	75 c9                	jne    801097 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010ce:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010d3:	c9                   	leave  
  8010d4:	c3                   	ret    

008010d5 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8010d5:	55                   	push   %ebp
  8010d6:	89 e5                	mov    %esp,%ebp
  8010d8:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010db:	8b 55 08             	mov    0x8(%ebp),%edx
  8010de:	8b 45 10             	mov    0x10(%ebp),%eax
  8010e1:	01 d0                	add    %edx,%eax
  8010e3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010e6:	eb 15                	jmp    8010fd <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010eb:	8a 00                	mov    (%eax),%al
  8010ed:	0f b6 d0             	movzbl %al,%edx
  8010f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010f3:	0f b6 c0             	movzbl %al,%eax
  8010f6:	39 c2                	cmp    %eax,%edx
  8010f8:	74 0d                	je     801107 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8010fa:	ff 45 08             	incl   0x8(%ebp)
  8010fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801100:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801103:	72 e3                	jb     8010e8 <memfind+0x13>
  801105:	eb 01                	jmp    801108 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801107:	90                   	nop
	return (void *) s;
  801108:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80110b:	c9                   	leave  
  80110c:	c3                   	ret    

0080110d <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80110d:	55                   	push   %ebp
  80110e:	89 e5                	mov    %esp,%ebp
  801110:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801113:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80111a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801121:	eb 03                	jmp    801126 <strtol+0x19>
		s++;
  801123:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801126:	8b 45 08             	mov    0x8(%ebp),%eax
  801129:	8a 00                	mov    (%eax),%al
  80112b:	3c 20                	cmp    $0x20,%al
  80112d:	74 f4                	je     801123 <strtol+0x16>
  80112f:	8b 45 08             	mov    0x8(%ebp),%eax
  801132:	8a 00                	mov    (%eax),%al
  801134:	3c 09                	cmp    $0x9,%al
  801136:	74 eb                	je     801123 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801138:	8b 45 08             	mov    0x8(%ebp),%eax
  80113b:	8a 00                	mov    (%eax),%al
  80113d:	3c 2b                	cmp    $0x2b,%al
  80113f:	75 05                	jne    801146 <strtol+0x39>
		s++;
  801141:	ff 45 08             	incl   0x8(%ebp)
  801144:	eb 13                	jmp    801159 <strtol+0x4c>
	else if (*s == '-')
  801146:	8b 45 08             	mov    0x8(%ebp),%eax
  801149:	8a 00                	mov    (%eax),%al
  80114b:	3c 2d                	cmp    $0x2d,%al
  80114d:	75 0a                	jne    801159 <strtol+0x4c>
		s++, neg = 1;
  80114f:	ff 45 08             	incl   0x8(%ebp)
  801152:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801159:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80115d:	74 06                	je     801165 <strtol+0x58>
  80115f:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801163:	75 20                	jne    801185 <strtol+0x78>
  801165:	8b 45 08             	mov    0x8(%ebp),%eax
  801168:	8a 00                	mov    (%eax),%al
  80116a:	3c 30                	cmp    $0x30,%al
  80116c:	75 17                	jne    801185 <strtol+0x78>
  80116e:	8b 45 08             	mov    0x8(%ebp),%eax
  801171:	40                   	inc    %eax
  801172:	8a 00                	mov    (%eax),%al
  801174:	3c 78                	cmp    $0x78,%al
  801176:	75 0d                	jne    801185 <strtol+0x78>
		s += 2, base = 16;
  801178:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80117c:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801183:	eb 28                	jmp    8011ad <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801185:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801189:	75 15                	jne    8011a0 <strtol+0x93>
  80118b:	8b 45 08             	mov    0x8(%ebp),%eax
  80118e:	8a 00                	mov    (%eax),%al
  801190:	3c 30                	cmp    $0x30,%al
  801192:	75 0c                	jne    8011a0 <strtol+0x93>
		s++, base = 8;
  801194:	ff 45 08             	incl   0x8(%ebp)
  801197:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80119e:	eb 0d                	jmp    8011ad <strtol+0xa0>
	else if (base == 0)
  8011a0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011a4:	75 07                	jne    8011ad <strtol+0xa0>
		base = 10;
  8011a6:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b0:	8a 00                	mov    (%eax),%al
  8011b2:	3c 2f                	cmp    $0x2f,%al
  8011b4:	7e 19                	jle    8011cf <strtol+0xc2>
  8011b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b9:	8a 00                	mov    (%eax),%al
  8011bb:	3c 39                	cmp    $0x39,%al
  8011bd:	7f 10                	jg     8011cf <strtol+0xc2>
			dig = *s - '0';
  8011bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c2:	8a 00                	mov    (%eax),%al
  8011c4:	0f be c0             	movsbl %al,%eax
  8011c7:	83 e8 30             	sub    $0x30,%eax
  8011ca:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011cd:	eb 42                	jmp    801211 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d2:	8a 00                	mov    (%eax),%al
  8011d4:	3c 60                	cmp    $0x60,%al
  8011d6:	7e 19                	jle    8011f1 <strtol+0xe4>
  8011d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011db:	8a 00                	mov    (%eax),%al
  8011dd:	3c 7a                	cmp    $0x7a,%al
  8011df:	7f 10                	jg     8011f1 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e4:	8a 00                	mov    (%eax),%al
  8011e6:	0f be c0             	movsbl %al,%eax
  8011e9:	83 e8 57             	sub    $0x57,%eax
  8011ec:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011ef:	eb 20                	jmp    801211 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8011f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f4:	8a 00                	mov    (%eax),%al
  8011f6:	3c 40                	cmp    $0x40,%al
  8011f8:	7e 39                	jle    801233 <strtol+0x126>
  8011fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fd:	8a 00                	mov    (%eax),%al
  8011ff:	3c 5a                	cmp    $0x5a,%al
  801201:	7f 30                	jg     801233 <strtol+0x126>
			dig = *s - 'A' + 10;
  801203:	8b 45 08             	mov    0x8(%ebp),%eax
  801206:	8a 00                	mov    (%eax),%al
  801208:	0f be c0             	movsbl %al,%eax
  80120b:	83 e8 37             	sub    $0x37,%eax
  80120e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801211:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801214:	3b 45 10             	cmp    0x10(%ebp),%eax
  801217:	7d 19                	jge    801232 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801219:	ff 45 08             	incl   0x8(%ebp)
  80121c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80121f:	0f af 45 10          	imul   0x10(%ebp),%eax
  801223:	89 c2                	mov    %eax,%edx
  801225:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801228:	01 d0                	add    %edx,%eax
  80122a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80122d:	e9 7b ff ff ff       	jmp    8011ad <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801232:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801233:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801237:	74 08                	je     801241 <strtol+0x134>
		*endptr = (char *) s;
  801239:	8b 45 0c             	mov    0xc(%ebp),%eax
  80123c:	8b 55 08             	mov    0x8(%ebp),%edx
  80123f:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801241:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801245:	74 07                	je     80124e <strtol+0x141>
  801247:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80124a:	f7 d8                	neg    %eax
  80124c:	eb 03                	jmp    801251 <strtol+0x144>
  80124e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801251:	c9                   	leave  
  801252:	c3                   	ret    

00801253 <ltostr>:

void
ltostr(long value, char *str)
{
  801253:	55                   	push   %ebp
  801254:	89 e5                	mov    %esp,%ebp
  801256:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801259:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801260:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801267:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80126b:	79 13                	jns    801280 <ltostr+0x2d>
	{
		neg = 1;
  80126d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801274:	8b 45 0c             	mov    0xc(%ebp),%eax
  801277:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80127a:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80127d:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801280:	8b 45 08             	mov    0x8(%ebp),%eax
  801283:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801288:	99                   	cltd   
  801289:	f7 f9                	idiv   %ecx
  80128b:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80128e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801291:	8d 50 01             	lea    0x1(%eax),%edx
  801294:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801297:	89 c2                	mov    %eax,%edx
  801299:	8b 45 0c             	mov    0xc(%ebp),%eax
  80129c:	01 d0                	add    %edx,%eax
  80129e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012a1:	83 c2 30             	add    $0x30,%edx
  8012a4:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012a6:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012a9:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012ae:	f7 e9                	imul   %ecx
  8012b0:	c1 fa 02             	sar    $0x2,%edx
  8012b3:	89 c8                	mov    %ecx,%eax
  8012b5:	c1 f8 1f             	sar    $0x1f,%eax
  8012b8:	29 c2                	sub    %eax,%edx
  8012ba:	89 d0                	mov    %edx,%eax
  8012bc:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8012bf:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012c3:	75 bb                	jne    801280 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8012c5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012cc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012cf:	48                   	dec    %eax
  8012d0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8012d3:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012d7:	74 3d                	je     801316 <ltostr+0xc3>
		start = 1 ;
  8012d9:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012e0:	eb 34                	jmp    801316 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012e2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e8:	01 d0                	add    %edx,%eax
  8012ea:	8a 00                	mov    (%eax),%al
  8012ec:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8012ef:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f5:	01 c2                	add    %eax,%edx
  8012f7:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8012fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012fd:	01 c8                	add    %ecx,%eax
  8012ff:	8a 00                	mov    (%eax),%al
  801301:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801303:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801306:	8b 45 0c             	mov    0xc(%ebp),%eax
  801309:	01 c2                	add    %eax,%edx
  80130b:	8a 45 eb             	mov    -0x15(%ebp),%al
  80130e:	88 02                	mov    %al,(%edx)
		start++ ;
  801310:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801313:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801316:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801319:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80131c:	7c c4                	jl     8012e2 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80131e:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801321:	8b 45 0c             	mov    0xc(%ebp),%eax
  801324:	01 d0                	add    %edx,%eax
  801326:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801329:	90                   	nop
  80132a:	c9                   	leave  
  80132b:	c3                   	ret    

0080132c <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80132c:	55                   	push   %ebp
  80132d:	89 e5                	mov    %esp,%ebp
  80132f:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801332:	ff 75 08             	pushl  0x8(%ebp)
  801335:	e8 c4 f9 ff ff       	call   800cfe <strlen>
  80133a:	83 c4 04             	add    $0x4,%esp
  80133d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801340:	ff 75 0c             	pushl  0xc(%ebp)
  801343:	e8 b6 f9 ff ff       	call   800cfe <strlen>
  801348:	83 c4 04             	add    $0x4,%esp
  80134b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80134e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801355:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80135c:	eb 17                	jmp    801375 <strcconcat+0x49>
		final[s] = str1[s] ;
  80135e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801361:	8b 45 10             	mov    0x10(%ebp),%eax
  801364:	01 c2                	add    %eax,%edx
  801366:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801369:	8b 45 08             	mov    0x8(%ebp),%eax
  80136c:	01 c8                	add    %ecx,%eax
  80136e:	8a 00                	mov    (%eax),%al
  801370:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801372:	ff 45 fc             	incl   -0x4(%ebp)
  801375:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801378:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80137b:	7c e1                	jl     80135e <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80137d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801384:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80138b:	eb 1f                	jmp    8013ac <strcconcat+0x80>
		final[s++] = str2[i] ;
  80138d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801390:	8d 50 01             	lea    0x1(%eax),%edx
  801393:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801396:	89 c2                	mov    %eax,%edx
  801398:	8b 45 10             	mov    0x10(%ebp),%eax
  80139b:	01 c2                	add    %eax,%edx
  80139d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a3:	01 c8                	add    %ecx,%eax
  8013a5:	8a 00                	mov    (%eax),%al
  8013a7:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013a9:	ff 45 f8             	incl   -0x8(%ebp)
  8013ac:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013af:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013b2:	7c d9                	jl     80138d <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8013b4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8013ba:	01 d0                	add    %edx,%eax
  8013bc:	c6 00 00             	movb   $0x0,(%eax)
}
  8013bf:	90                   	nop
  8013c0:	c9                   	leave  
  8013c1:	c3                   	ret    

008013c2 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8013c2:	55                   	push   %ebp
  8013c3:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8013c5:	8b 45 14             	mov    0x14(%ebp),%eax
  8013c8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013ce:	8b 45 14             	mov    0x14(%ebp),%eax
  8013d1:	8b 00                	mov    (%eax),%eax
  8013d3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013da:	8b 45 10             	mov    0x10(%ebp),%eax
  8013dd:	01 d0                	add    %edx,%eax
  8013df:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013e5:	eb 0c                	jmp    8013f3 <strsplit+0x31>
			*string++ = 0;
  8013e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ea:	8d 50 01             	lea    0x1(%eax),%edx
  8013ed:	89 55 08             	mov    %edx,0x8(%ebp)
  8013f0:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f6:	8a 00                	mov    (%eax),%al
  8013f8:	84 c0                	test   %al,%al
  8013fa:	74 18                	je     801414 <strsplit+0x52>
  8013fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ff:	8a 00                	mov    (%eax),%al
  801401:	0f be c0             	movsbl %al,%eax
  801404:	50                   	push   %eax
  801405:	ff 75 0c             	pushl  0xc(%ebp)
  801408:	e8 83 fa ff ff       	call   800e90 <strchr>
  80140d:	83 c4 08             	add    $0x8,%esp
  801410:	85 c0                	test   %eax,%eax
  801412:	75 d3                	jne    8013e7 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801414:	8b 45 08             	mov    0x8(%ebp),%eax
  801417:	8a 00                	mov    (%eax),%al
  801419:	84 c0                	test   %al,%al
  80141b:	74 5a                	je     801477 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80141d:	8b 45 14             	mov    0x14(%ebp),%eax
  801420:	8b 00                	mov    (%eax),%eax
  801422:	83 f8 0f             	cmp    $0xf,%eax
  801425:	75 07                	jne    80142e <strsplit+0x6c>
		{
			return 0;
  801427:	b8 00 00 00 00       	mov    $0x0,%eax
  80142c:	eb 66                	jmp    801494 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80142e:	8b 45 14             	mov    0x14(%ebp),%eax
  801431:	8b 00                	mov    (%eax),%eax
  801433:	8d 48 01             	lea    0x1(%eax),%ecx
  801436:	8b 55 14             	mov    0x14(%ebp),%edx
  801439:	89 0a                	mov    %ecx,(%edx)
  80143b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801442:	8b 45 10             	mov    0x10(%ebp),%eax
  801445:	01 c2                	add    %eax,%edx
  801447:	8b 45 08             	mov    0x8(%ebp),%eax
  80144a:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80144c:	eb 03                	jmp    801451 <strsplit+0x8f>
			string++;
  80144e:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801451:	8b 45 08             	mov    0x8(%ebp),%eax
  801454:	8a 00                	mov    (%eax),%al
  801456:	84 c0                	test   %al,%al
  801458:	74 8b                	je     8013e5 <strsplit+0x23>
  80145a:	8b 45 08             	mov    0x8(%ebp),%eax
  80145d:	8a 00                	mov    (%eax),%al
  80145f:	0f be c0             	movsbl %al,%eax
  801462:	50                   	push   %eax
  801463:	ff 75 0c             	pushl  0xc(%ebp)
  801466:	e8 25 fa ff ff       	call   800e90 <strchr>
  80146b:	83 c4 08             	add    $0x8,%esp
  80146e:	85 c0                	test   %eax,%eax
  801470:	74 dc                	je     80144e <strsplit+0x8c>
			string++;
	}
  801472:	e9 6e ff ff ff       	jmp    8013e5 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801477:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801478:	8b 45 14             	mov    0x14(%ebp),%eax
  80147b:	8b 00                	mov    (%eax),%eax
  80147d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801484:	8b 45 10             	mov    0x10(%ebp),%eax
  801487:	01 d0                	add    %edx,%eax
  801489:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80148f:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801494:	c9                   	leave  
  801495:	c3                   	ret    

00801496 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801496:	55                   	push   %ebp
  801497:	89 e5                	mov    %esp,%ebp
  801499:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80149c:	8b 45 08             	mov    0x8(%ebp),%eax
  80149f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014a2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014a9:	eb 4a                	jmp    8014f5 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014ab:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b1:	01 c2                	add    %eax,%edx
  8014b3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b9:	01 c8                	add    %ecx,%eax
  8014bb:	8a 00                	mov    (%eax),%al
  8014bd:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8014bf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c5:	01 d0                	add    %edx,%eax
  8014c7:	8a 00                	mov    (%eax),%al
  8014c9:	3c 40                	cmp    $0x40,%al
  8014cb:	7e 25                	jle    8014f2 <str2lower+0x5c>
  8014cd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d3:	01 d0                	add    %edx,%eax
  8014d5:	8a 00                	mov    (%eax),%al
  8014d7:	3c 5a                	cmp    $0x5a,%al
  8014d9:	7f 17                	jg     8014f2 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014db:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014de:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e1:	01 d0                	add    %edx,%eax
  8014e3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014e6:	8b 55 08             	mov    0x8(%ebp),%edx
  8014e9:	01 ca                	add    %ecx,%edx
  8014eb:	8a 12                	mov    (%edx),%dl
  8014ed:	83 c2 20             	add    $0x20,%edx
  8014f0:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8014f2:	ff 45 fc             	incl   -0x4(%ebp)
  8014f5:	ff 75 0c             	pushl  0xc(%ebp)
  8014f8:	e8 01 f8 ff ff       	call   800cfe <strlen>
  8014fd:	83 c4 04             	add    $0x4,%esp
  801500:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801503:	7f a6                	jg     8014ab <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801505:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801508:	c9                   	leave  
  801509:	c3                   	ret    

0080150a <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80150a:	55                   	push   %ebp
  80150b:	89 e5                	mov    %esp,%ebp
  80150d:	57                   	push   %edi
  80150e:	56                   	push   %esi
  80150f:	53                   	push   %ebx
  801510:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801513:	8b 45 08             	mov    0x8(%ebp),%eax
  801516:	8b 55 0c             	mov    0xc(%ebp),%edx
  801519:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80151c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80151f:	8b 7d 18             	mov    0x18(%ebp),%edi
  801522:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801525:	cd 30                	int    $0x30
  801527:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80152a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80152d:	83 c4 10             	add    $0x10,%esp
  801530:	5b                   	pop    %ebx
  801531:	5e                   	pop    %esi
  801532:	5f                   	pop    %edi
  801533:	5d                   	pop    %ebp
  801534:	c3                   	ret    

00801535 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801535:	55                   	push   %ebp
  801536:	89 e5                	mov    %esp,%ebp
  801538:	83 ec 04             	sub    $0x4,%esp
  80153b:	8b 45 10             	mov    0x10(%ebp),%eax
  80153e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801541:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801544:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801548:	8b 45 08             	mov    0x8(%ebp),%eax
  80154b:	6a 00                	push   $0x0
  80154d:	51                   	push   %ecx
  80154e:	52                   	push   %edx
  80154f:	ff 75 0c             	pushl  0xc(%ebp)
  801552:	50                   	push   %eax
  801553:	6a 00                	push   $0x0
  801555:	e8 b0 ff ff ff       	call   80150a <syscall>
  80155a:	83 c4 18             	add    $0x18,%esp
}
  80155d:	90                   	nop
  80155e:	c9                   	leave  
  80155f:	c3                   	ret    

00801560 <sys_cgetc>:

int
sys_cgetc(void)
{
  801560:	55                   	push   %ebp
  801561:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801563:	6a 00                	push   $0x0
  801565:	6a 00                	push   $0x0
  801567:	6a 00                	push   $0x0
  801569:	6a 00                	push   $0x0
  80156b:	6a 00                	push   $0x0
  80156d:	6a 02                	push   $0x2
  80156f:	e8 96 ff ff ff       	call   80150a <syscall>
  801574:	83 c4 18             	add    $0x18,%esp
}
  801577:	c9                   	leave  
  801578:	c3                   	ret    

00801579 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801579:	55                   	push   %ebp
  80157a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80157c:	6a 00                	push   $0x0
  80157e:	6a 00                	push   $0x0
  801580:	6a 00                	push   $0x0
  801582:	6a 00                	push   $0x0
  801584:	6a 00                	push   $0x0
  801586:	6a 03                	push   $0x3
  801588:	e8 7d ff ff ff       	call   80150a <syscall>
  80158d:	83 c4 18             	add    $0x18,%esp
}
  801590:	90                   	nop
  801591:	c9                   	leave  
  801592:	c3                   	ret    

00801593 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801593:	55                   	push   %ebp
  801594:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801596:	6a 00                	push   $0x0
  801598:	6a 00                	push   $0x0
  80159a:	6a 00                	push   $0x0
  80159c:	6a 00                	push   $0x0
  80159e:	6a 00                	push   $0x0
  8015a0:	6a 04                	push   $0x4
  8015a2:	e8 63 ff ff ff       	call   80150a <syscall>
  8015a7:	83 c4 18             	add    $0x18,%esp
}
  8015aa:	90                   	nop
  8015ab:	c9                   	leave  
  8015ac:	c3                   	ret    

008015ad <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8015ad:	55                   	push   %ebp
  8015ae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8015b0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b6:	6a 00                	push   $0x0
  8015b8:	6a 00                	push   $0x0
  8015ba:	6a 00                	push   $0x0
  8015bc:	52                   	push   %edx
  8015bd:	50                   	push   %eax
  8015be:	6a 08                	push   $0x8
  8015c0:	e8 45 ff ff ff       	call   80150a <syscall>
  8015c5:	83 c4 18             	add    $0x18,%esp
}
  8015c8:	c9                   	leave  
  8015c9:	c3                   	ret    

008015ca <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8015ca:	55                   	push   %ebp
  8015cb:	89 e5                	mov    %esp,%ebp
  8015cd:	56                   	push   %esi
  8015ce:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8015cf:	8b 75 18             	mov    0x18(%ebp),%esi
  8015d2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8015d5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8015d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015db:	8b 45 08             	mov    0x8(%ebp),%eax
  8015de:	56                   	push   %esi
  8015df:	53                   	push   %ebx
  8015e0:	51                   	push   %ecx
  8015e1:	52                   	push   %edx
  8015e2:	50                   	push   %eax
  8015e3:	6a 09                	push   $0x9
  8015e5:	e8 20 ff ff ff       	call   80150a <syscall>
  8015ea:	83 c4 18             	add    $0x18,%esp
}
  8015ed:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8015f0:	5b                   	pop    %ebx
  8015f1:	5e                   	pop    %esi
  8015f2:	5d                   	pop    %ebp
  8015f3:	c3                   	ret    

008015f4 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8015f4:	55                   	push   %ebp
  8015f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8015f7:	6a 00                	push   $0x0
  8015f9:	6a 00                	push   $0x0
  8015fb:	6a 00                	push   $0x0
  8015fd:	6a 00                	push   $0x0
  8015ff:	ff 75 08             	pushl  0x8(%ebp)
  801602:	6a 0a                	push   $0xa
  801604:	e8 01 ff ff ff       	call   80150a <syscall>
  801609:	83 c4 18             	add    $0x18,%esp
}
  80160c:	c9                   	leave  
  80160d:	c3                   	ret    

0080160e <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80160e:	55                   	push   %ebp
  80160f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801611:	6a 00                	push   $0x0
  801613:	6a 00                	push   $0x0
  801615:	6a 00                	push   $0x0
  801617:	ff 75 0c             	pushl  0xc(%ebp)
  80161a:	ff 75 08             	pushl  0x8(%ebp)
  80161d:	6a 0b                	push   $0xb
  80161f:	e8 e6 fe ff ff       	call   80150a <syscall>
  801624:	83 c4 18             	add    $0x18,%esp
}
  801627:	c9                   	leave  
  801628:	c3                   	ret    

00801629 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801629:	55                   	push   %ebp
  80162a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80162c:	6a 00                	push   $0x0
  80162e:	6a 00                	push   $0x0
  801630:	6a 00                	push   $0x0
  801632:	6a 00                	push   $0x0
  801634:	6a 00                	push   $0x0
  801636:	6a 0c                	push   $0xc
  801638:	e8 cd fe ff ff       	call   80150a <syscall>
  80163d:	83 c4 18             	add    $0x18,%esp
}
  801640:	c9                   	leave  
  801641:	c3                   	ret    

00801642 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801642:	55                   	push   %ebp
  801643:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801645:	6a 00                	push   $0x0
  801647:	6a 00                	push   $0x0
  801649:	6a 00                	push   $0x0
  80164b:	6a 00                	push   $0x0
  80164d:	6a 00                	push   $0x0
  80164f:	6a 0d                	push   $0xd
  801651:	e8 b4 fe ff ff       	call   80150a <syscall>
  801656:	83 c4 18             	add    $0x18,%esp
}
  801659:	c9                   	leave  
  80165a:	c3                   	ret    

0080165b <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80165b:	55                   	push   %ebp
  80165c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80165e:	6a 00                	push   $0x0
  801660:	6a 00                	push   $0x0
  801662:	6a 00                	push   $0x0
  801664:	6a 00                	push   $0x0
  801666:	6a 00                	push   $0x0
  801668:	6a 0e                	push   $0xe
  80166a:	e8 9b fe ff ff       	call   80150a <syscall>
  80166f:	83 c4 18             	add    $0x18,%esp
}
  801672:	c9                   	leave  
  801673:	c3                   	ret    

00801674 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801674:	55                   	push   %ebp
  801675:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801677:	6a 00                	push   $0x0
  801679:	6a 00                	push   $0x0
  80167b:	6a 00                	push   $0x0
  80167d:	6a 00                	push   $0x0
  80167f:	6a 00                	push   $0x0
  801681:	6a 0f                	push   $0xf
  801683:	e8 82 fe ff ff       	call   80150a <syscall>
  801688:	83 c4 18             	add    $0x18,%esp
}
  80168b:	c9                   	leave  
  80168c:	c3                   	ret    

0080168d <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80168d:	55                   	push   %ebp
  80168e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801690:	6a 00                	push   $0x0
  801692:	6a 00                	push   $0x0
  801694:	6a 00                	push   $0x0
  801696:	6a 00                	push   $0x0
  801698:	ff 75 08             	pushl  0x8(%ebp)
  80169b:	6a 10                	push   $0x10
  80169d:	e8 68 fe ff ff       	call   80150a <syscall>
  8016a2:	83 c4 18             	add    $0x18,%esp
}
  8016a5:	c9                   	leave  
  8016a6:	c3                   	ret    

008016a7 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8016a7:	55                   	push   %ebp
  8016a8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8016aa:	6a 00                	push   $0x0
  8016ac:	6a 00                	push   $0x0
  8016ae:	6a 00                	push   $0x0
  8016b0:	6a 00                	push   $0x0
  8016b2:	6a 00                	push   $0x0
  8016b4:	6a 11                	push   $0x11
  8016b6:	e8 4f fe ff ff       	call   80150a <syscall>
  8016bb:	83 c4 18             	add    $0x18,%esp
}
  8016be:	90                   	nop
  8016bf:	c9                   	leave  
  8016c0:	c3                   	ret    

008016c1 <sys_cputc>:

void
sys_cputc(const char c)
{
  8016c1:	55                   	push   %ebp
  8016c2:	89 e5                	mov    %esp,%ebp
  8016c4:	83 ec 04             	sub    $0x4,%esp
  8016c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ca:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8016cd:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016d1:	6a 00                	push   $0x0
  8016d3:	6a 00                	push   $0x0
  8016d5:	6a 00                	push   $0x0
  8016d7:	6a 00                	push   $0x0
  8016d9:	50                   	push   %eax
  8016da:	6a 01                	push   $0x1
  8016dc:	e8 29 fe ff ff       	call   80150a <syscall>
  8016e1:	83 c4 18             	add    $0x18,%esp
}
  8016e4:	90                   	nop
  8016e5:	c9                   	leave  
  8016e6:	c3                   	ret    

008016e7 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8016e7:	55                   	push   %ebp
  8016e8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8016ea:	6a 00                	push   $0x0
  8016ec:	6a 00                	push   $0x0
  8016ee:	6a 00                	push   $0x0
  8016f0:	6a 00                	push   $0x0
  8016f2:	6a 00                	push   $0x0
  8016f4:	6a 14                	push   $0x14
  8016f6:	e8 0f fe ff ff       	call   80150a <syscall>
  8016fb:	83 c4 18             	add    $0x18,%esp
}
  8016fe:	90                   	nop
  8016ff:	c9                   	leave  
  801700:	c3                   	ret    

00801701 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801701:	55                   	push   %ebp
  801702:	89 e5                	mov    %esp,%ebp
  801704:	83 ec 04             	sub    $0x4,%esp
  801707:	8b 45 10             	mov    0x10(%ebp),%eax
  80170a:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80170d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801710:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801714:	8b 45 08             	mov    0x8(%ebp),%eax
  801717:	6a 00                	push   $0x0
  801719:	51                   	push   %ecx
  80171a:	52                   	push   %edx
  80171b:	ff 75 0c             	pushl  0xc(%ebp)
  80171e:	50                   	push   %eax
  80171f:	6a 15                	push   $0x15
  801721:	e8 e4 fd ff ff       	call   80150a <syscall>
  801726:	83 c4 18             	add    $0x18,%esp
}
  801729:	c9                   	leave  
  80172a:	c3                   	ret    

0080172b <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80172b:	55                   	push   %ebp
  80172c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80172e:	8b 55 10             	mov    0x10(%ebp),%edx
  801731:	8b 45 0c             	mov    0xc(%ebp),%eax
  801734:	6a 00                	push   $0x0
  801736:	6a 00                	push   $0x0
  801738:	52                   	push   %edx
  801739:	50                   	push   %eax
  80173a:	ff 75 08             	pushl  0x8(%ebp)
  80173d:	6a 16                	push   $0x16
  80173f:	e8 c6 fd ff ff       	call   80150a <syscall>
  801744:	83 c4 18             	add    $0x18,%esp
}
  801747:	c9                   	leave  
  801748:	c3                   	ret    

00801749 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801749:	55                   	push   %ebp
  80174a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80174c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80174f:	8b 45 08             	mov    0x8(%ebp),%eax
  801752:	6a 00                	push   $0x0
  801754:	6a 00                	push   $0x0
  801756:	6a 00                	push   $0x0
  801758:	52                   	push   %edx
  801759:	50                   	push   %eax
  80175a:	6a 17                	push   $0x17
  80175c:	e8 a9 fd ff ff       	call   80150a <syscall>
  801761:	83 c4 18             	add    $0x18,%esp
}
  801764:	c9                   	leave  
  801765:	c3                   	ret    

00801766 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801766:	55                   	push   %ebp
  801767:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801769:	8b 55 0c             	mov    0xc(%ebp),%edx
  80176c:	8b 45 08             	mov    0x8(%ebp),%eax
  80176f:	6a 00                	push   $0x0
  801771:	6a 00                	push   $0x0
  801773:	6a 00                	push   $0x0
  801775:	52                   	push   %edx
  801776:	50                   	push   %eax
  801777:	6a 18                	push   $0x18
  801779:	e8 8c fd ff ff       	call   80150a <syscall>
  80177e:	83 c4 18             	add    $0x18,%esp
}
  801781:	c9                   	leave  
  801782:	c3                   	ret    

00801783 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801783:	55                   	push   %ebp
  801784:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801786:	8b 45 08             	mov    0x8(%ebp),%eax
  801789:	6a 00                	push   $0x0
  80178b:	ff 75 14             	pushl  0x14(%ebp)
  80178e:	ff 75 10             	pushl  0x10(%ebp)
  801791:	ff 75 0c             	pushl  0xc(%ebp)
  801794:	50                   	push   %eax
  801795:	6a 19                	push   $0x19
  801797:	e8 6e fd ff ff       	call   80150a <syscall>
  80179c:	83 c4 18             	add    $0x18,%esp
}
  80179f:	c9                   	leave  
  8017a0:	c3                   	ret    

008017a1 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8017a1:	55                   	push   %ebp
  8017a2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8017a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a7:	6a 00                	push   $0x0
  8017a9:	6a 00                	push   $0x0
  8017ab:	6a 00                	push   $0x0
  8017ad:	6a 00                	push   $0x0
  8017af:	50                   	push   %eax
  8017b0:	6a 1a                	push   $0x1a
  8017b2:	e8 53 fd ff ff       	call   80150a <syscall>
  8017b7:	83 c4 18             	add    $0x18,%esp
}
  8017ba:	90                   	nop
  8017bb:	c9                   	leave  
  8017bc:	c3                   	ret    

008017bd <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8017bd:	55                   	push   %ebp
  8017be:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8017c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c3:	6a 00                	push   $0x0
  8017c5:	6a 00                	push   $0x0
  8017c7:	6a 00                	push   $0x0
  8017c9:	6a 00                	push   $0x0
  8017cb:	50                   	push   %eax
  8017cc:	6a 1b                	push   $0x1b
  8017ce:	e8 37 fd ff ff       	call   80150a <syscall>
  8017d3:	83 c4 18             	add    $0x18,%esp
}
  8017d6:	c9                   	leave  
  8017d7:	c3                   	ret    

008017d8 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8017d8:	55                   	push   %ebp
  8017d9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8017db:	6a 00                	push   $0x0
  8017dd:	6a 00                	push   $0x0
  8017df:	6a 00                	push   $0x0
  8017e1:	6a 00                	push   $0x0
  8017e3:	6a 00                	push   $0x0
  8017e5:	6a 05                	push   $0x5
  8017e7:	e8 1e fd ff ff       	call   80150a <syscall>
  8017ec:	83 c4 18             	add    $0x18,%esp
}
  8017ef:	c9                   	leave  
  8017f0:	c3                   	ret    

008017f1 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8017f1:	55                   	push   %ebp
  8017f2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8017f4:	6a 00                	push   $0x0
  8017f6:	6a 00                	push   $0x0
  8017f8:	6a 00                	push   $0x0
  8017fa:	6a 00                	push   $0x0
  8017fc:	6a 00                	push   $0x0
  8017fe:	6a 06                	push   $0x6
  801800:	e8 05 fd ff ff       	call   80150a <syscall>
  801805:	83 c4 18             	add    $0x18,%esp
}
  801808:	c9                   	leave  
  801809:	c3                   	ret    

0080180a <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80180a:	55                   	push   %ebp
  80180b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80180d:	6a 00                	push   $0x0
  80180f:	6a 00                	push   $0x0
  801811:	6a 00                	push   $0x0
  801813:	6a 00                	push   $0x0
  801815:	6a 00                	push   $0x0
  801817:	6a 07                	push   $0x7
  801819:	e8 ec fc ff ff       	call   80150a <syscall>
  80181e:	83 c4 18             	add    $0x18,%esp
}
  801821:	c9                   	leave  
  801822:	c3                   	ret    

00801823 <sys_exit_env>:


void sys_exit_env(void)
{
  801823:	55                   	push   %ebp
  801824:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801826:	6a 00                	push   $0x0
  801828:	6a 00                	push   $0x0
  80182a:	6a 00                	push   $0x0
  80182c:	6a 00                	push   $0x0
  80182e:	6a 00                	push   $0x0
  801830:	6a 1c                	push   $0x1c
  801832:	e8 d3 fc ff ff       	call   80150a <syscall>
  801837:	83 c4 18             	add    $0x18,%esp
}
  80183a:	90                   	nop
  80183b:	c9                   	leave  
  80183c:	c3                   	ret    

0080183d <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80183d:	55                   	push   %ebp
  80183e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801840:	6a 00                	push   $0x0
  801842:	6a 00                	push   $0x0
  801844:	ff 75 10             	pushl  0x10(%ebp)
  801847:	ff 75 0c             	pushl  0xc(%ebp)
  80184a:	ff 75 08             	pushl  0x8(%ebp)
  80184d:	6a 13                	push   $0x13
  80184f:	e8 b6 fc ff ff       	call   80150a <syscall>
  801854:	83 c4 18             	add    $0x18,%esp
	return ;
  801857:	90                   	nop
}
  801858:	c9                   	leave  
  801859:	c3                   	ret    

0080185a <sys_rcr2>:
uint32 sys_rcr2()
{
  80185a:	55                   	push   %ebp
  80185b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80185d:	6a 00                	push   $0x0
  80185f:	6a 00                	push   $0x0
  801861:	6a 00                	push   $0x0
  801863:	6a 00                	push   $0x0
  801865:	6a 00                	push   $0x0
  801867:	6a 1e                	push   $0x1e
  801869:	e8 9c fc ff ff       	call   80150a <syscall>
  80186e:	83 c4 18             	add    $0x18,%esp
}
  801871:	c9                   	leave  
  801872:	c3                   	ret    

00801873 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801873:	55                   	push   %ebp
  801874:	89 e5                	mov    %esp,%ebp
  801876:	83 ec 04             	sub    $0x4,%esp
  801879:	8b 45 08             	mov    0x8(%ebp),%eax
  80187c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80187f:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801883:	6a 00                	push   $0x0
  801885:	6a 00                	push   $0x0
  801887:	6a 00                	push   $0x0
  801889:	6a 00                	push   $0x0
  80188b:	50                   	push   %eax
  80188c:	6a 1f                	push   $0x1f
  80188e:	e8 77 fc ff ff       	call   80150a <syscall>
  801893:	83 c4 18             	add    $0x18,%esp
	return ;
  801896:	90                   	nop
}
  801897:	c9                   	leave  
  801898:	c3                   	ret    

00801899 <rsttst>:
void rsttst()
{
  801899:	55                   	push   %ebp
  80189a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80189c:	6a 00                	push   $0x0
  80189e:	6a 00                	push   $0x0
  8018a0:	6a 00                	push   $0x0
  8018a2:	6a 00                	push   $0x0
  8018a4:	6a 00                	push   $0x0
  8018a6:	6a 21                	push   $0x21
  8018a8:	e8 5d fc ff ff       	call   80150a <syscall>
  8018ad:	83 c4 18             	add    $0x18,%esp
	return ;
  8018b0:	90                   	nop
}
  8018b1:	c9                   	leave  
  8018b2:	c3                   	ret    

008018b3 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8018b3:	55                   	push   %ebp
  8018b4:	89 e5                	mov    %esp,%ebp
  8018b6:	83 ec 04             	sub    $0x4,%esp
  8018b9:	8b 45 14             	mov    0x14(%ebp),%eax
  8018bc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8018bf:	8b 55 18             	mov    0x18(%ebp),%edx
  8018c2:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018c6:	52                   	push   %edx
  8018c7:	50                   	push   %eax
  8018c8:	ff 75 10             	pushl  0x10(%ebp)
  8018cb:	ff 75 0c             	pushl  0xc(%ebp)
  8018ce:	ff 75 08             	pushl  0x8(%ebp)
  8018d1:	6a 20                	push   $0x20
  8018d3:	e8 32 fc ff ff       	call   80150a <syscall>
  8018d8:	83 c4 18             	add    $0x18,%esp
	return ;
  8018db:	90                   	nop
}
  8018dc:	c9                   	leave  
  8018dd:	c3                   	ret    

008018de <chktst>:
void chktst(uint32 n)
{
  8018de:	55                   	push   %ebp
  8018df:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8018e1:	6a 00                	push   $0x0
  8018e3:	6a 00                	push   $0x0
  8018e5:	6a 00                	push   $0x0
  8018e7:	6a 00                	push   $0x0
  8018e9:	ff 75 08             	pushl  0x8(%ebp)
  8018ec:	6a 22                	push   $0x22
  8018ee:	e8 17 fc ff ff       	call   80150a <syscall>
  8018f3:	83 c4 18             	add    $0x18,%esp
	return ;
  8018f6:	90                   	nop
}
  8018f7:	c9                   	leave  
  8018f8:	c3                   	ret    

008018f9 <inctst>:

void inctst()
{
  8018f9:	55                   	push   %ebp
  8018fa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8018fc:	6a 00                	push   $0x0
  8018fe:	6a 00                	push   $0x0
  801900:	6a 00                	push   $0x0
  801902:	6a 00                	push   $0x0
  801904:	6a 00                	push   $0x0
  801906:	6a 23                	push   $0x23
  801908:	e8 fd fb ff ff       	call   80150a <syscall>
  80190d:	83 c4 18             	add    $0x18,%esp
	return ;
  801910:	90                   	nop
}
  801911:	c9                   	leave  
  801912:	c3                   	ret    

00801913 <gettst>:
uint32 gettst()
{
  801913:	55                   	push   %ebp
  801914:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801916:	6a 00                	push   $0x0
  801918:	6a 00                	push   $0x0
  80191a:	6a 00                	push   $0x0
  80191c:	6a 00                	push   $0x0
  80191e:	6a 00                	push   $0x0
  801920:	6a 24                	push   $0x24
  801922:	e8 e3 fb ff ff       	call   80150a <syscall>
  801927:	83 c4 18             	add    $0x18,%esp
}
  80192a:	c9                   	leave  
  80192b:	c3                   	ret    

0080192c <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80192c:	55                   	push   %ebp
  80192d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80192f:	6a 00                	push   $0x0
  801931:	6a 00                	push   $0x0
  801933:	6a 00                	push   $0x0
  801935:	6a 00                	push   $0x0
  801937:	6a 00                	push   $0x0
  801939:	6a 25                	push   $0x25
  80193b:	e8 ca fb ff ff       	call   80150a <syscall>
  801940:	83 c4 18             	add    $0x18,%esp
  801943:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801948:	a1 48 30 80 00       	mov    0x803048,%eax
}
  80194d:	c9                   	leave  
  80194e:	c3                   	ret    

0080194f <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80194f:	55                   	push   %ebp
  801950:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801952:	8b 45 08             	mov    0x8(%ebp),%eax
  801955:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80195a:	6a 00                	push   $0x0
  80195c:	6a 00                	push   $0x0
  80195e:	6a 00                	push   $0x0
  801960:	6a 00                	push   $0x0
  801962:	ff 75 08             	pushl  0x8(%ebp)
  801965:	6a 26                	push   $0x26
  801967:	e8 9e fb ff ff       	call   80150a <syscall>
  80196c:	83 c4 18             	add    $0x18,%esp
	return ;
  80196f:	90                   	nop
}
  801970:	c9                   	leave  
  801971:	c3                   	ret    

00801972 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801972:	55                   	push   %ebp
  801973:	89 e5                	mov    %esp,%ebp
  801975:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801976:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801979:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80197c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80197f:	8b 45 08             	mov    0x8(%ebp),%eax
  801982:	6a 00                	push   $0x0
  801984:	53                   	push   %ebx
  801985:	51                   	push   %ecx
  801986:	52                   	push   %edx
  801987:	50                   	push   %eax
  801988:	6a 27                	push   $0x27
  80198a:	e8 7b fb ff ff       	call   80150a <syscall>
  80198f:	83 c4 18             	add    $0x18,%esp
}
  801992:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801995:	c9                   	leave  
  801996:	c3                   	ret    

00801997 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801997:	55                   	push   %ebp
  801998:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80199a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80199d:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a0:	6a 00                	push   $0x0
  8019a2:	6a 00                	push   $0x0
  8019a4:	6a 00                	push   $0x0
  8019a6:	52                   	push   %edx
  8019a7:	50                   	push   %eax
  8019a8:	6a 28                	push   $0x28
  8019aa:	e8 5b fb ff ff       	call   80150a <syscall>
  8019af:	83 c4 18             	add    $0x18,%esp
}
  8019b2:	c9                   	leave  
  8019b3:	c3                   	ret    

008019b4 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8019b4:	55                   	push   %ebp
  8019b5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8019b7:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8019ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c0:	6a 00                	push   $0x0
  8019c2:	51                   	push   %ecx
  8019c3:	ff 75 10             	pushl  0x10(%ebp)
  8019c6:	52                   	push   %edx
  8019c7:	50                   	push   %eax
  8019c8:	6a 29                	push   $0x29
  8019ca:	e8 3b fb ff ff       	call   80150a <syscall>
  8019cf:	83 c4 18             	add    $0x18,%esp
}
  8019d2:	c9                   	leave  
  8019d3:	c3                   	ret    

008019d4 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8019d4:	55                   	push   %ebp
  8019d5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8019d7:	6a 00                	push   $0x0
  8019d9:	6a 00                	push   $0x0
  8019db:	ff 75 10             	pushl  0x10(%ebp)
  8019de:	ff 75 0c             	pushl  0xc(%ebp)
  8019e1:	ff 75 08             	pushl  0x8(%ebp)
  8019e4:	6a 12                	push   $0x12
  8019e6:	e8 1f fb ff ff       	call   80150a <syscall>
  8019eb:	83 c4 18             	add    $0x18,%esp
	return ;
  8019ee:	90                   	nop
}
  8019ef:	c9                   	leave  
  8019f0:	c3                   	ret    

008019f1 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8019f1:	55                   	push   %ebp
  8019f2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8019f4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8019fa:	6a 00                	push   $0x0
  8019fc:	6a 00                	push   $0x0
  8019fe:	6a 00                	push   $0x0
  801a00:	52                   	push   %edx
  801a01:	50                   	push   %eax
  801a02:	6a 2a                	push   $0x2a
  801a04:	e8 01 fb ff ff       	call   80150a <syscall>
  801a09:	83 c4 18             	add    $0x18,%esp
	return;
  801a0c:	90                   	nop
}
  801a0d:	c9                   	leave  
  801a0e:	c3                   	ret    

00801a0f <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a0f:	55                   	push   %ebp
  801a10:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a12:	6a 00                	push   $0x0
  801a14:	6a 00                	push   $0x0
  801a16:	6a 00                	push   $0x0
  801a18:	6a 00                	push   $0x0
  801a1a:	6a 00                	push   $0x0
  801a1c:	6a 2b                	push   $0x2b
  801a1e:	e8 e7 fa ff ff       	call   80150a <syscall>
  801a23:	83 c4 18             	add    $0x18,%esp
}
  801a26:	c9                   	leave  
  801a27:	c3                   	ret    

00801a28 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a28:	55                   	push   %ebp
  801a29:	89 e5                	mov    %esp,%ebp
  801a2b:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a2e:	83 ec 04             	sub    $0x4,%esp
  801a31:	68 68 24 80 00       	push   $0x802468
  801a36:	68 0a 01 00 00       	push   $0x10a
  801a3b:	68 78 24 80 00       	push   $0x802478
  801a40:	e8 12 e9 ff ff       	call   800357 <_panic>

00801a45 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a45:	55                   	push   %ebp
  801a46:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a48:	6a 00                	push   $0x0
  801a4a:	6a 00                	push   $0x0
  801a4c:	6a 00                	push   $0x0
  801a4e:	ff 75 0c             	pushl  0xc(%ebp)
  801a51:	ff 75 08             	pushl  0x8(%ebp)
  801a54:	6a 33                	push   $0x33
  801a56:	e8 af fa ff ff       	call   80150a <syscall>
  801a5b:	83 c4 18             	add    $0x18,%esp
	return;
  801a5e:	90                   	nop
}
  801a5f:	c9                   	leave  
  801a60:	c3                   	ret    

00801a61 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a61:	55                   	push   %ebp
  801a62:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801a64:	6a 00                	push   $0x0
  801a66:	6a 00                	push   $0x0
  801a68:	6a 00                	push   $0x0
  801a6a:	ff 75 0c             	pushl  0xc(%ebp)
  801a6d:	ff 75 08             	pushl  0x8(%ebp)
  801a70:	6a 34                	push   $0x34
  801a72:	e8 93 fa ff ff       	call   80150a <syscall>
  801a77:	83 c4 18             	add    $0x18,%esp
	return ;
  801a7a:	90                   	nop
}
  801a7b:	c9                   	leave  
  801a7c:	c3                   	ret    
  801a7d:	66 90                	xchg   %ax,%ax
  801a7f:	90                   	nop

00801a80 <__udivdi3>:
  801a80:	55                   	push   %ebp
  801a81:	57                   	push   %edi
  801a82:	56                   	push   %esi
  801a83:	53                   	push   %ebx
  801a84:	83 ec 1c             	sub    $0x1c,%esp
  801a87:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a8b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a8f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a93:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a97:	89 ca                	mov    %ecx,%edx
  801a99:	89 f8                	mov    %edi,%eax
  801a9b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a9f:	85 f6                	test   %esi,%esi
  801aa1:	75 2d                	jne    801ad0 <__udivdi3+0x50>
  801aa3:	39 cf                	cmp    %ecx,%edi
  801aa5:	77 65                	ja     801b0c <__udivdi3+0x8c>
  801aa7:	89 fd                	mov    %edi,%ebp
  801aa9:	85 ff                	test   %edi,%edi
  801aab:	75 0b                	jne    801ab8 <__udivdi3+0x38>
  801aad:	b8 01 00 00 00       	mov    $0x1,%eax
  801ab2:	31 d2                	xor    %edx,%edx
  801ab4:	f7 f7                	div    %edi
  801ab6:	89 c5                	mov    %eax,%ebp
  801ab8:	31 d2                	xor    %edx,%edx
  801aba:	89 c8                	mov    %ecx,%eax
  801abc:	f7 f5                	div    %ebp
  801abe:	89 c1                	mov    %eax,%ecx
  801ac0:	89 d8                	mov    %ebx,%eax
  801ac2:	f7 f5                	div    %ebp
  801ac4:	89 cf                	mov    %ecx,%edi
  801ac6:	89 fa                	mov    %edi,%edx
  801ac8:	83 c4 1c             	add    $0x1c,%esp
  801acb:	5b                   	pop    %ebx
  801acc:	5e                   	pop    %esi
  801acd:	5f                   	pop    %edi
  801ace:	5d                   	pop    %ebp
  801acf:	c3                   	ret    
  801ad0:	39 ce                	cmp    %ecx,%esi
  801ad2:	77 28                	ja     801afc <__udivdi3+0x7c>
  801ad4:	0f bd fe             	bsr    %esi,%edi
  801ad7:	83 f7 1f             	xor    $0x1f,%edi
  801ada:	75 40                	jne    801b1c <__udivdi3+0x9c>
  801adc:	39 ce                	cmp    %ecx,%esi
  801ade:	72 0a                	jb     801aea <__udivdi3+0x6a>
  801ae0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801ae4:	0f 87 9e 00 00 00    	ja     801b88 <__udivdi3+0x108>
  801aea:	b8 01 00 00 00       	mov    $0x1,%eax
  801aef:	89 fa                	mov    %edi,%edx
  801af1:	83 c4 1c             	add    $0x1c,%esp
  801af4:	5b                   	pop    %ebx
  801af5:	5e                   	pop    %esi
  801af6:	5f                   	pop    %edi
  801af7:	5d                   	pop    %ebp
  801af8:	c3                   	ret    
  801af9:	8d 76 00             	lea    0x0(%esi),%esi
  801afc:	31 ff                	xor    %edi,%edi
  801afe:	31 c0                	xor    %eax,%eax
  801b00:	89 fa                	mov    %edi,%edx
  801b02:	83 c4 1c             	add    $0x1c,%esp
  801b05:	5b                   	pop    %ebx
  801b06:	5e                   	pop    %esi
  801b07:	5f                   	pop    %edi
  801b08:	5d                   	pop    %ebp
  801b09:	c3                   	ret    
  801b0a:	66 90                	xchg   %ax,%ax
  801b0c:	89 d8                	mov    %ebx,%eax
  801b0e:	f7 f7                	div    %edi
  801b10:	31 ff                	xor    %edi,%edi
  801b12:	89 fa                	mov    %edi,%edx
  801b14:	83 c4 1c             	add    $0x1c,%esp
  801b17:	5b                   	pop    %ebx
  801b18:	5e                   	pop    %esi
  801b19:	5f                   	pop    %edi
  801b1a:	5d                   	pop    %ebp
  801b1b:	c3                   	ret    
  801b1c:	bd 20 00 00 00       	mov    $0x20,%ebp
  801b21:	89 eb                	mov    %ebp,%ebx
  801b23:	29 fb                	sub    %edi,%ebx
  801b25:	89 f9                	mov    %edi,%ecx
  801b27:	d3 e6                	shl    %cl,%esi
  801b29:	89 c5                	mov    %eax,%ebp
  801b2b:	88 d9                	mov    %bl,%cl
  801b2d:	d3 ed                	shr    %cl,%ebp
  801b2f:	89 e9                	mov    %ebp,%ecx
  801b31:	09 f1                	or     %esi,%ecx
  801b33:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b37:	89 f9                	mov    %edi,%ecx
  801b39:	d3 e0                	shl    %cl,%eax
  801b3b:	89 c5                	mov    %eax,%ebp
  801b3d:	89 d6                	mov    %edx,%esi
  801b3f:	88 d9                	mov    %bl,%cl
  801b41:	d3 ee                	shr    %cl,%esi
  801b43:	89 f9                	mov    %edi,%ecx
  801b45:	d3 e2                	shl    %cl,%edx
  801b47:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b4b:	88 d9                	mov    %bl,%cl
  801b4d:	d3 e8                	shr    %cl,%eax
  801b4f:	09 c2                	or     %eax,%edx
  801b51:	89 d0                	mov    %edx,%eax
  801b53:	89 f2                	mov    %esi,%edx
  801b55:	f7 74 24 0c          	divl   0xc(%esp)
  801b59:	89 d6                	mov    %edx,%esi
  801b5b:	89 c3                	mov    %eax,%ebx
  801b5d:	f7 e5                	mul    %ebp
  801b5f:	39 d6                	cmp    %edx,%esi
  801b61:	72 19                	jb     801b7c <__udivdi3+0xfc>
  801b63:	74 0b                	je     801b70 <__udivdi3+0xf0>
  801b65:	89 d8                	mov    %ebx,%eax
  801b67:	31 ff                	xor    %edi,%edi
  801b69:	e9 58 ff ff ff       	jmp    801ac6 <__udivdi3+0x46>
  801b6e:	66 90                	xchg   %ax,%ax
  801b70:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b74:	89 f9                	mov    %edi,%ecx
  801b76:	d3 e2                	shl    %cl,%edx
  801b78:	39 c2                	cmp    %eax,%edx
  801b7a:	73 e9                	jae    801b65 <__udivdi3+0xe5>
  801b7c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b7f:	31 ff                	xor    %edi,%edi
  801b81:	e9 40 ff ff ff       	jmp    801ac6 <__udivdi3+0x46>
  801b86:	66 90                	xchg   %ax,%ax
  801b88:	31 c0                	xor    %eax,%eax
  801b8a:	e9 37 ff ff ff       	jmp    801ac6 <__udivdi3+0x46>
  801b8f:	90                   	nop

00801b90 <__umoddi3>:
  801b90:	55                   	push   %ebp
  801b91:	57                   	push   %edi
  801b92:	56                   	push   %esi
  801b93:	53                   	push   %ebx
  801b94:	83 ec 1c             	sub    $0x1c,%esp
  801b97:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b9b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b9f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801ba3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801ba7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801bab:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801baf:	89 f3                	mov    %esi,%ebx
  801bb1:	89 fa                	mov    %edi,%edx
  801bb3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801bb7:	89 34 24             	mov    %esi,(%esp)
  801bba:	85 c0                	test   %eax,%eax
  801bbc:	75 1a                	jne    801bd8 <__umoddi3+0x48>
  801bbe:	39 f7                	cmp    %esi,%edi
  801bc0:	0f 86 a2 00 00 00    	jbe    801c68 <__umoddi3+0xd8>
  801bc6:	89 c8                	mov    %ecx,%eax
  801bc8:	89 f2                	mov    %esi,%edx
  801bca:	f7 f7                	div    %edi
  801bcc:	89 d0                	mov    %edx,%eax
  801bce:	31 d2                	xor    %edx,%edx
  801bd0:	83 c4 1c             	add    $0x1c,%esp
  801bd3:	5b                   	pop    %ebx
  801bd4:	5e                   	pop    %esi
  801bd5:	5f                   	pop    %edi
  801bd6:	5d                   	pop    %ebp
  801bd7:	c3                   	ret    
  801bd8:	39 f0                	cmp    %esi,%eax
  801bda:	0f 87 ac 00 00 00    	ja     801c8c <__umoddi3+0xfc>
  801be0:	0f bd e8             	bsr    %eax,%ebp
  801be3:	83 f5 1f             	xor    $0x1f,%ebp
  801be6:	0f 84 ac 00 00 00    	je     801c98 <__umoddi3+0x108>
  801bec:	bf 20 00 00 00       	mov    $0x20,%edi
  801bf1:	29 ef                	sub    %ebp,%edi
  801bf3:	89 fe                	mov    %edi,%esi
  801bf5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801bf9:	89 e9                	mov    %ebp,%ecx
  801bfb:	d3 e0                	shl    %cl,%eax
  801bfd:	89 d7                	mov    %edx,%edi
  801bff:	89 f1                	mov    %esi,%ecx
  801c01:	d3 ef                	shr    %cl,%edi
  801c03:	09 c7                	or     %eax,%edi
  801c05:	89 e9                	mov    %ebp,%ecx
  801c07:	d3 e2                	shl    %cl,%edx
  801c09:	89 14 24             	mov    %edx,(%esp)
  801c0c:	89 d8                	mov    %ebx,%eax
  801c0e:	d3 e0                	shl    %cl,%eax
  801c10:	89 c2                	mov    %eax,%edx
  801c12:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c16:	d3 e0                	shl    %cl,%eax
  801c18:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c1c:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c20:	89 f1                	mov    %esi,%ecx
  801c22:	d3 e8                	shr    %cl,%eax
  801c24:	09 d0                	or     %edx,%eax
  801c26:	d3 eb                	shr    %cl,%ebx
  801c28:	89 da                	mov    %ebx,%edx
  801c2a:	f7 f7                	div    %edi
  801c2c:	89 d3                	mov    %edx,%ebx
  801c2e:	f7 24 24             	mull   (%esp)
  801c31:	89 c6                	mov    %eax,%esi
  801c33:	89 d1                	mov    %edx,%ecx
  801c35:	39 d3                	cmp    %edx,%ebx
  801c37:	0f 82 87 00 00 00    	jb     801cc4 <__umoddi3+0x134>
  801c3d:	0f 84 91 00 00 00    	je     801cd4 <__umoddi3+0x144>
  801c43:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c47:	29 f2                	sub    %esi,%edx
  801c49:	19 cb                	sbb    %ecx,%ebx
  801c4b:	89 d8                	mov    %ebx,%eax
  801c4d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c51:	d3 e0                	shl    %cl,%eax
  801c53:	89 e9                	mov    %ebp,%ecx
  801c55:	d3 ea                	shr    %cl,%edx
  801c57:	09 d0                	or     %edx,%eax
  801c59:	89 e9                	mov    %ebp,%ecx
  801c5b:	d3 eb                	shr    %cl,%ebx
  801c5d:	89 da                	mov    %ebx,%edx
  801c5f:	83 c4 1c             	add    $0x1c,%esp
  801c62:	5b                   	pop    %ebx
  801c63:	5e                   	pop    %esi
  801c64:	5f                   	pop    %edi
  801c65:	5d                   	pop    %ebp
  801c66:	c3                   	ret    
  801c67:	90                   	nop
  801c68:	89 fd                	mov    %edi,%ebp
  801c6a:	85 ff                	test   %edi,%edi
  801c6c:	75 0b                	jne    801c79 <__umoddi3+0xe9>
  801c6e:	b8 01 00 00 00       	mov    $0x1,%eax
  801c73:	31 d2                	xor    %edx,%edx
  801c75:	f7 f7                	div    %edi
  801c77:	89 c5                	mov    %eax,%ebp
  801c79:	89 f0                	mov    %esi,%eax
  801c7b:	31 d2                	xor    %edx,%edx
  801c7d:	f7 f5                	div    %ebp
  801c7f:	89 c8                	mov    %ecx,%eax
  801c81:	f7 f5                	div    %ebp
  801c83:	89 d0                	mov    %edx,%eax
  801c85:	e9 44 ff ff ff       	jmp    801bce <__umoddi3+0x3e>
  801c8a:	66 90                	xchg   %ax,%ax
  801c8c:	89 c8                	mov    %ecx,%eax
  801c8e:	89 f2                	mov    %esi,%edx
  801c90:	83 c4 1c             	add    $0x1c,%esp
  801c93:	5b                   	pop    %ebx
  801c94:	5e                   	pop    %esi
  801c95:	5f                   	pop    %edi
  801c96:	5d                   	pop    %ebp
  801c97:	c3                   	ret    
  801c98:	3b 04 24             	cmp    (%esp),%eax
  801c9b:	72 06                	jb     801ca3 <__umoddi3+0x113>
  801c9d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801ca1:	77 0f                	ja     801cb2 <__umoddi3+0x122>
  801ca3:	89 f2                	mov    %esi,%edx
  801ca5:	29 f9                	sub    %edi,%ecx
  801ca7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801cab:	89 14 24             	mov    %edx,(%esp)
  801cae:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801cb2:	8b 44 24 04          	mov    0x4(%esp),%eax
  801cb6:	8b 14 24             	mov    (%esp),%edx
  801cb9:	83 c4 1c             	add    $0x1c,%esp
  801cbc:	5b                   	pop    %ebx
  801cbd:	5e                   	pop    %esi
  801cbe:	5f                   	pop    %edi
  801cbf:	5d                   	pop    %ebp
  801cc0:	c3                   	ret    
  801cc1:	8d 76 00             	lea    0x0(%esi),%esi
  801cc4:	2b 04 24             	sub    (%esp),%eax
  801cc7:	19 fa                	sbb    %edi,%edx
  801cc9:	89 d1                	mov    %edx,%ecx
  801ccb:	89 c6                	mov    %eax,%esi
  801ccd:	e9 71 ff ff ff       	jmp    801c43 <__umoddi3+0xb3>
  801cd2:	66 90                	xchg   %ax,%ax
  801cd4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801cd8:	72 ea                	jb     801cc4 <__umoddi3+0x134>
  801cda:	89 d9                	mov    %ebx,%ecx
  801cdc:	e9 62 ff ff ff       	jmp    801c43 <__umoddi3+0xb3>
