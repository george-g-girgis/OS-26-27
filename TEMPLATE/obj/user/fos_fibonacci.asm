
obj/user/fos_fibonacci:     file format elf32-i386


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
  800031:	e8 b7 00 00 00       	call   8000ed <libmain>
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
	int i1=0;
  800041:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	char buff1[256];

	atomic_readline("Please enter Fibonacci index:", buff1);
  800048:	83 ec 08             	sub    $0x8,%esp
  80004b:	8d 85 e8 fe ff ff    	lea    -0x118(%ebp),%eax
  800051:	50                   	push   %eax
  800052:	68 40 1f 80 00       	push   $0x801f40
  800057:	e8 c5 0b 00 00       	call   800c21 <atomic_readline>
  80005c:	83 c4 10             	add    $0x10,%esp

	i1 = strtol(buff1, NULL, 10);
  80005f:	83 ec 04             	sub    $0x4,%esp
  800062:	6a 0a                	push   $0xa
  800064:	6a 00                	push   $0x0
  800066:	8d 85 e8 fe ff ff    	lea    -0x118(%ebp),%eax
  80006c:	50                   	push   %eax
  80006d:	e8 c7 10 00 00       	call   801139 <strtol>
  800072:	83 c4 10             	add    $0x10,%esp
  800075:	89 45 f4             	mov    %eax,-0xc(%ebp)

	int64 res = fibonacci(i1) ;
  800078:	83 ec 0c             	sub    $0xc,%esp
  80007b:	ff 75 f4             	pushl  -0xc(%ebp)
  80007e:	e8 22 00 00 00       	call   8000a5 <fibonacci>
  800083:	83 c4 10             	add    $0x10,%esp
  800086:	89 45 e8             	mov    %eax,-0x18(%ebp)
  800089:	89 55 ec             	mov    %edx,-0x14(%ebp)

	atomic_cprintf("%@Fibonacci #%d = %lld\n",i1, res);
  80008c:	ff 75 ec             	pushl  -0x14(%ebp)
  80008f:	ff 75 e8             	pushl  -0x18(%ebp)
  800092:	ff 75 f4             	pushl  -0xc(%ebp)
  800095:	68 5e 1f 80 00       	push   $0x801f5e
  80009a:	e8 1c 04 00 00       	call   8004bb <atomic_cprintf>
  80009f:	83 c4 10             	add    $0x10,%esp

	return;
  8000a2:	90                   	nop
}
  8000a3:	c9                   	leave  
  8000a4:	c3                   	ret    

008000a5 <fibonacci>:


int64 fibonacci(int n)
{
  8000a5:	55                   	push   %ebp
  8000a6:	89 e5                	mov    %esp,%ebp
  8000a8:	56                   	push   %esi
  8000a9:	53                   	push   %ebx
	if (n <= 1)
  8000aa:	83 7d 08 01          	cmpl   $0x1,0x8(%ebp)
  8000ae:	7f 0c                	jg     8000bc <fibonacci+0x17>
		return 1 ;
  8000b0:	b8 01 00 00 00       	mov    $0x1,%eax
  8000b5:	ba 00 00 00 00       	mov    $0x0,%edx
  8000ba:	eb 2a                	jmp    8000e6 <fibonacci+0x41>
	return fibonacci(n-1) + fibonacci(n-2) ;
  8000bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8000bf:	48                   	dec    %eax
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	50                   	push   %eax
  8000c4:	e8 dc ff ff ff       	call   8000a5 <fibonacci>
  8000c9:	83 c4 10             	add    $0x10,%esp
  8000cc:	89 c3                	mov    %eax,%ebx
  8000ce:	89 d6                	mov    %edx,%esi
  8000d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8000d3:	83 e8 02             	sub    $0x2,%eax
  8000d6:	83 ec 0c             	sub    $0xc,%esp
  8000d9:	50                   	push   %eax
  8000da:	e8 c6 ff ff ff       	call   8000a5 <fibonacci>
  8000df:	83 c4 10             	add    $0x10,%esp
  8000e2:	01 d8                	add    %ebx,%eax
  8000e4:	11 f2                	adc    %esi,%edx
}
  8000e6:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8000e9:	5b                   	pop    %ebx
  8000ea:	5e                   	pop    %esi
  8000eb:	5d                   	pop    %ebp
  8000ec:	c3                   	ret    

008000ed <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000ed:	55                   	push   %ebp
  8000ee:	89 e5                	mov    %esp,%ebp
  8000f0:	57                   	push   %edi
  8000f1:	56                   	push   %esi
  8000f2:	53                   	push   %ebx
  8000f3:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000f9:	e8 1f 17 00 00       	call   80181d <sys_getenvindex>
  8000fe:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800101:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800104:	89 d0                	mov    %edx,%eax
  800106:	c1 e0 03             	shl    $0x3,%eax
  800109:	01 d0                	add    %edx,%eax
  80010b:	c1 e0 05             	shl    $0x5,%eax
  80010e:	01 d0                	add    %edx,%eax
  800110:	c1 e0 04             	shl    $0x4,%eax
  800113:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800118:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80011d:	a1 20 30 80 00       	mov    0x803020,%eax
  800122:	8a 40 10             	mov    0x10(%eax),%al
  800125:	84 c0                	test   %al,%al
  800127:	74 0d                	je     800136 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800129:	a1 20 30 80 00       	mov    0x803020,%eax
  80012e:	83 c0 10             	add    $0x10,%eax
  800131:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800136:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80013a:	7e 0a                	jle    800146 <libmain+0x59>
		binaryname = argv[0];
  80013c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80013f:	8b 00                	mov    (%eax),%eax
  800141:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800146:	83 ec 08             	sub    $0x8,%esp
  800149:	ff 75 0c             	pushl  0xc(%ebp)
  80014c:	ff 75 08             	pushl  0x8(%ebp)
  80014f:	e8 e4 fe ff ff       	call   800038 <_main>
  800154:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800157:	a1 00 30 80 00       	mov    0x803000,%eax
  80015c:	85 c0                	test   %eax,%eax
  80015e:	0f 84 d3 01 00 00    	je     800337 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800164:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80016a:	bb f3 20 80 00       	mov    $0x8020f3,%ebx
  80016f:	ba 0e 00 00 00       	mov    $0xe,%edx
  800174:	89 c7                	mov    %eax,%edi
  800176:	89 de                	mov    %ebx,%esi
  800178:	89 d1                	mov    %edx,%ecx
  80017a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80017c:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800182:	b9 56 00 00 00       	mov    $0x56,%ecx
  800187:	b0 00                	mov    $0x0,%al
  800189:	89 d7                	mov    %edx,%edi
  80018b:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80018d:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800194:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800197:	83 ec 08             	sub    $0x8,%esp
  80019a:	50                   	push   %eax
  80019b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001a1:	50                   	push   %eax
  8001a2:	e8 76 18 00 00       	call   801a1d <sys_utilities>
  8001a7:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001aa:	e8 f6 13 00 00       	call   8015a5 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001af:	83 ec 0c             	sub    $0xc,%esp
  8001b2:	68 90 1f 80 00       	push   $0x801f90
  8001b7:	e8 8d 02 00 00       	call   800449 <cprintf>
  8001bc:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001bf:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001c2:	85 c0                	test   %eax,%eax
  8001c4:	74 58                	je     80021e <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001c6:	e8 70 18 00 00       	call   801a3b <sys_get_optimal_num_faults>
  8001cb:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001ce:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001d4:	bb 57 21 80 00       	mov    $0x802157,%ebx
  8001d9:	ba 11 00 00 00       	mov    $0x11,%edx
  8001de:	89 c7                	mov    %eax,%edi
  8001e0:	89 de                	mov    %ebx,%esi
  8001e2:	89 d1                	mov    %edx,%ecx
  8001e4:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001e6:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001e9:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001ee:	b0 00                	mov    $0x0,%al
  8001f0:	89 d7                	mov    %edx,%edi
  8001f2:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001f4:	83 ec 08             	sub    $0x8,%esp
  8001f7:	ff 75 dc             	pushl  -0x24(%ebp)
  8001fa:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800200:	50                   	push   %eax
  800201:	e8 17 18 00 00       	call   801a1d <sys_utilities>
  800206:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800209:	83 ec 08             	sub    $0x8,%esp
  80020c:	ff 75 dc             	pushl  -0x24(%ebp)
  80020f:	68 b8 1f 80 00       	push   $0x801fb8
  800214:	e8 30 02 00 00       	call   800449 <cprintf>
  800219:	83 c4 10             	add    $0x10,%esp
  80021c:	eb 59                	jmp    800277 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80021e:	a1 20 30 80 00       	mov    0x803020,%eax
  800223:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800229:	a1 20 30 80 00       	mov    0x803020,%eax
  80022e:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800234:	83 ec 04             	sub    $0x4,%esp
  800237:	52                   	push   %edx
  800238:	50                   	push   %eax
  800239:	68 dc 1f 80 00       	push   $0x801fdc
  80023e:	e8 06 02 00 00       	call   800449 <cprintf>
  800243:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800246:	a1 20 30 80 00       	mov    0x803020,%eax
  80024b:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800251:	a1 20 30 80 00       	mov    0x803020,%eax
  800256:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  80025c:	a1 20 30 80 00       	mov    0x803020,%eax
  800261:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800267:	51                   	push   %ecx
  800268:	52                   	push   %edx
  800269:	50                   	push   %eax
  80026a:	68 08 20 80 00       	push   $0x802008
  80026f:	e8 d5 01 00 00       	call   800449 <cprintf>
  800274:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800277:	a1 20 30 80 00       	mov    0x803020,%eax
  80027c:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800282:	83 ec 08             	sub    $0x8,%esp
  800285:	50                   	push   %eax
  800286:	68 65 20 80 00       	push   $0x802065
  80028b:	e8 b9 01 00 00       	call   800449 <cprintf>
  800290:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800293:	83 ec 0c             	sub    $0xc,%esp
  800296:	68 7e 20 80 00       	push   $0x80207e
  80029b:	e8 a9 01 00 00       	call   800449 <cprintf>
  8002a0:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002a3:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002aa:	eb 28                	jmp    8002d4 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002ac:	a1 20 30 80 00       	mov    0x803020,%eax
  8002b1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002b4:	81 c2 74 04 00 00    	add    $0x474,%edx
  8002ba:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8002bd:	83 ec 04             	sub    $0x4,%esp
  8002c0:	50                   	push   %eax
  8002c1:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002c4:	68 9a 20 80 00       	push   $0x80209a
  8002c9:	e8 7b 01 00 00       	call   800449 <cprintf>
  8002ce:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002d1:	ff 45 e4             	incl   -0x1c(%ebp)
  8002d4:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8002d8:	7e d2                	jle    8002ac <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002da:	83 ec 0c             	sub    $0xc,%esp
  8002dd:	68 a9 20 80 00       	push   $0x8020a9
  8002e2:	e8 62 01 00 00       	call   800449 <cprintf>
  8002e7:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002ea:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ef:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002f5:	83 ec 08             	sub    $0x8,%esp
  8002f8:	50                   	push   %eax
  8002f9:	68 b0 20 80 00       	push   $0x8020b0
  8002fe:	e8 46 01 00 00       	call   800449 <cprintf>
  800303:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800306:	a1 20 30 80 00       	mov    0x803020,%eax
  80030b:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800311:	83 ec 08             	sub    $0x8,%esp
  800314:	50                   	push   %eax
  800315:	68 d0 20 80 00       	push   $0x8020d0
  80031a:	e8 2a 01 00 00       	call   800449 <cprintf>
  80031f:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800322:	83 ec 0c             	sub    $0xc,%esp
  800325:	68 90 1f 80 00       	push   $0x801f90
  80032a:	e8 1a 01 00 00       	call   800449 <cprintf>
  80032f:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800332:	e8 88 12 00 00       	call   8015bf <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800337:	e8 1f 00 00 00       	call   80035b <exit>
}
  80033c:	90                   	nop
  80033d:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800340:	5b                   	pop    %ebx
  800341:	5e                   	pop    %esi
  800342:	5f                   	pop    %edi
  800343:	5d                   	pop    %ebp
  800344:	c3                   	ret    

00800345 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800345:	55                   	push   %ebp
  800346:	89 e5                	mov    %esp,%ebp
  800348:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80034b:	83 ec 0c             	sub    $0xc,%esp
  80034e:	6a 00                	push   $0x0
  800350:	e8 94 14 00 00       	call   8017e9 <sys_destroy_env>
  800355:	83 c4 10             	add    $0x10,%esp
}
  800358:	90                   	nop
  800359:	c9                   	leave  
  80035a:	c3                   	ret    

0080035b <exit>:

void
exit(void)
{
  80035b:	55                   	push   %ebp
  80035c:	89 e5                	mov    %esp,%ebp
  80035e:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800361:	e8 e9 14 00 00       	call   80184f <sys_exit_env>
}
  800366:	90                   	nop
  800367:	c9                   	leave  
  800368:	c3                   	ret    

00800369 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800369:	55                   	push   %ebp
  80036a:	89 e5                	mov    %esp,%ebp
  80036c:	53                   	push   %ebx
  80036d:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800370:	8b 45 0c             	mov    0xc(%ebp),%eax
  800373:	8b 00                	mov    (%eax),%eax
  800375:	8d 48 01             	lea    0x1(%eax),%ecx
  800378:	8b 55 0c             	mov    0xc(%ebp),%edx
  80037b:	89 0a                	mov    %ecx,(%edx)
  80037d:	8b 55 08             	mov    0x8(%ebp),%edx
  800380:	88 d1                	mov    %dl,%cl
  800382:	8b 55 0c             	mov    0xc(%ebp),%edx
  800385:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800389:	8b 45 0c             	mov    0xc(%ebp),%eax
  80038c:	8b 00                	mov    (%eax),%eax
  80038e:	3d ff 00 00 00       	cmp    $0xff,%eax
  800393:	75 30                	jne    8003c5 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800395:	8b 15 28 31 80 00    	mov    0x803128,%edx
  80039b:	a0 40 30 80 00       	mov    0x803040,%al
  8003a0:	0f b6 c0             	movzbl %al,%eax
  8003a3:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003a6:	8b 09                	mov    (%ecx),%ecx
  8003a8:	89 cb                	mov    %ecx,%ebx
  8003aa:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003ad:	83 c1 08             	add    $0x8,%ecx
  8003b0:	52                   	push   %edx
  8003b1:	50                   	push   %eax
  8003b2:	53                   	push   %ebx
  8003b3:	51                   	push   %ecx
  8003b4:	e8 a8 11 00 00       	call   801561 <sys_cputs>
  8003b9:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8003bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003bf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8003c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003c8:	8b 40 04             	mov    0x4(%eax),%eax
  8003cb:	8d 50 01             	lea    0x1(%eax),%edx
  8003ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003d1:	89 50 04             	mov    %edx,0x4(%eax)
}
  8003d4:	90                   	nop
  8003d5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8003d8:	c9                   	leave  
  8003d9:	c3                   	ret    

008003da <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8003da:	55                   	push   %ebp
  8003db:	89 e5                	mov    %esp,%ebp
  8003dd:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8003e3:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8003ea:	00 00 00 
	b.cnt = 0;
  8003ed:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003f4:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8003f7:	ff 75 0c             	pushl  0xc(%ebp)
  8003fa:	ff 75 08             	pushl  0x8(%ebp)
  8003fd:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800403:	50                   	push   %eax
  800404:	68 69 03 80 00       	push   $0x800369
  800409:	e8 5a 02 00 00       	call   800668 <vprintfmt>
  80040e:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800411:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800417:	a0 40 30 80 00       	mov    0x803040,%al
  80041c:	0f b6 c0             	movzbl %al,%eax
  80041f:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800425:	52                   	push   %edx
  800426:	50                   	push   %eax
  800427:	51                   	push   %ecx
  800428:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80042e:	83 c0 08             	add    $0x8,%eax
  800431:	50                   	push   %eax
  800432:	e8 2a 11 00 00       	call   801561 <sys_cputs>
  800437:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80043a:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800441:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800447:	c9                   	leave  
  800448:	c3                   	ret    

00800449 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800449:	55                   	push   %ebp
  80044a:	89 e5                	mov    %esp,%ebp
  80044c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80044f:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800456:	8d 45 0c             	lea    0xc(%ebp),%eax
  800459:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80045c:	8b 45 08             	mov    0x8(%ebp),%eax
  80045f:	83 ec 08             	sub    $0x8,%esp
  800462:	ff 75 f4             	pushl  -0xc(%ebp)
  800465:	50                   	push   %eax
  800466:	e8 6f ff ff ff       	call   8003da <vcprintf>
  80046b:	83 c4 10             	add    $0x10,%esp
  80046e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800471:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800474:	c9                   	leave  
  800475:	c3                   	ret    

00800476 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800476:	55                   	push   %ebp
  800477:	89 e5                	mov    %esp,%ebp
  800479:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80047c:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800483:	8b 45 08             	mov    0x8(%ebp),%eax
  800486:	c1 e0 08             	shl    $0x8,%eax
  800489:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  80048e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800491:	83 c0 04             	add    $0x4,%eax
  800494:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800497:	8b 45 0c             	mov    0xc(%ebp),%eax
  80049a:	83 ec 08             	sub    $0x8,%esp
  80049d:	ff 75 f4             	pushl  -0xc(%ebp)
  8004a0:	50                   	push   %eax
  8004a1:	e8 34 ff ff ff       	call   8003da <vcprintf>
  8004a6:	83 c4 10             	add    $0x10,%esp
  8004a9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8004ac:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  8004b3:	07 00 00 

	return cnt;
  8004b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004b9:	c9                   	leave  
  8004ba:	c3                   	ret    

008004bb <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8004bb:	55                   	push   %ebp
  8004bc:	89 e5                	mov    %esp,%ebp
  8004be:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8004c1:	e8 df 10 00 00       	call   8015a5 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8004c6:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004c9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8004cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8004cf:	83 ec 08             	sub    $0x8,%esp
  8004d2:	ff 75 f4             	pushl  -0xc(%ebp)
  8004d5:	50                   	push   %eax
  8004d6:	e8 ff fe ff ff       	call   8003da <vcprintf>
  8004db:	83 c4 10             	add    $0x10,%esp
  8004de:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8004e1:	e8 d9 10 00 00       	call   8015bf <sys_unlock_cons>
	return cnt;
  8004e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004e9:	c9                   	leave  
  8004ea:	c3                   	ret    

008004eb <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8004eb:	55                   	push   %ebp
  8004ec:	89 e5                	mov    %esp,%ebp
  8004ee:	53                   	push   %ebx
  8004ef:	83 ec 14             	sub    $0x14,%esp
  8004f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8004f5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8004f8:	8b 45 14             	mov    0x14(%ebp),%eax
  8004fb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8004fe:	8b 45 18             	mov    0x18(%ebp),%eax
  800501:	ba 00 00 00 00       	mov    $0x0,%edx
  800506:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800509:	77 55                	ja     800560 <printnum+0x75>
  80050b:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80050e:	72 05                	jb     800515 <printnum+0x2a>
  800510:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800513:	77 4b                	ja     800560 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800515:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800518:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80051b:	8b 45 18             	mov    0x18(%ebp),%eax
  80051e:	ba 00 00 00 00       	mov    $0x0,%edx
  800523:	52                   	push   %edx
  800524:	50                   	push   %eax
  800525:	ff 75 f4             	pushl  -0xc(%ebp)
  800528:	ff 75 f0             	pushl  -0x10(%ebp)
  80052b:	e8 ac 17 00 00       	call   801cdc <__udivdi3>
  800530:	83 c4 10             	add    $0x10,%esp
  800533:	83 ec 04             	sub    $0x4,%esp
  800536:	ff 75 20             	pushl  0x20(%ebp)
  800539:	53                   	push   %ebx
  80053a:	ff 75 18             	pushl  0x18(%ebp)
  80053d:	52                   	push   %edx
  80053e:	50                   	push   %eax
  80053f:	ff 75 0c             	pushl  0xc(%ebp)
  800542:	ff 75 08             	pushl  0x8(%ebp)
  800545:	e8 a1 ff ff ff       	call   8004eb <printnum>
  80054a:	83 c4 20             	add    $0x20,%esp
  80054d:	eb 1a                	jmp    800569 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80054f:	83 ec 08             	sub    $0x8,%esp
  800552:	ff 75 0c             	pushl  0xc(%ebp)
  800555:	ff 75 20             	pushl  0x20(%ebp)
  800558:	8b 45 08             	mov    0x8(%ebp),%eax
  80055b:	ff d0                	call   *%eax
  80055d:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800560:	ff 4d 1c             	decl   0x1c(%ebp)
  800563:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800567:	7f e6                	jg     80054f <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800569:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80056c:	bb 00 00 00 00       	mov    $0x0,%ebx
  800571:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800574:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800577:	53                   	push   %ebx
  800578:	51                   	push   %ecx
  800579:	52                   	push   %edx
  80057a:	50                   	push   %eax
  80057b:	e8 6c 18 00 00       	call   801dec <__umoddi3>
  800580:	83 c4 10             	add    $0x10,%esp
  800583:	05 d4 23 80 00       	add    $0x8023d4,%eax
  800588:	8a 00                	mov    (%eax),%al
  80058a:	0f be c0             	movsbl %al,%eax
  80058d:	83 ec 08             	sub    $0x8,%esp
  800590:	ff 75 0c             	pushl  0xc(%ebp)
  800593:	50                   	push   %eax
  800594:	8b 45 08             	mov    0x8(%ebp),%eax
  800597:	ff d0                	call   *%eax
  800599:	83 c4 10             	add    $0x10,%esp
}
  80059c:	90                   	nop
  80059d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005a0:	c9                   	leave  
  8005a1:	c3                   	ret    

008005a2 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8005a2:	55                   	push   %ebp
  8005a3:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005a5:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005a9:	7e 1c                	jle    8005c7 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8005ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ae:	8b 00                	mov    (%eax),%eax
  8005b0:	8d 50 08             	lea    0x8(%eax),%edx
  8005b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b6:	89 10                	mov    %edx,(%eax)
  8005b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005bb:	8b 00                	mov    (%eax),%eax
  8005bd:	83 e8 08             	sub    $0x8,%eax
  8005c0:	8b 50 04             	mov    0x4(%eax),%edx
  8005c3:	8b 00                	mov    (%eax),%eax
  8005c5:	eb 40                	jmp    800607 <getuint+0x65>
	else if (lflag)
  8005c7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005cb:	74 1e                	je     8005eb <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8005cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d0:	8b 00                	mov    (%eax),%eax
  8005d2:	8d 50 04             	lea    0x4(%eax),%edx
  8005d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d8:	89 10                	mov    %edx,(%eax)
  8005da:	8b 45 08             	mov    0x8(%ebp),%eax
  8005dd:	8b 00                	mov    (%eax),%eax
  8005df:	83 e8 04             	sub    $0x4,%eax
  8005e2:	8b 00                	mov    (%eax),%eax
  8005e4:	ba 00 00 00 00       	mov    $0x0,%edx
  8005e9:	eb 1c                	jmp    800607 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8005eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ee:	8b 00                	mov    (%eax),%eax
  8005f0:	8d 50 04             	lea    0x4(%eax),%edx
  8005f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f6:	89 10                	mov    %edx,(%eax)
  8005f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fb:	8b 00                	mov    (%eax),%eax
  8005fd:	83 e8 04             	sub    $0x4,%eax
  800600:	8b 00                	mov    (%eax),%eax
  800602:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800607:	5d                   	pop    %ebp
  800608:	c3                   	ret    

00800609 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800609:	55                   	push   %ebp
  80060a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80060c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800610:	7e 1c                	jle    80062e <getint+0x25>
		return va_arg(*ap, long long);
  800612:	8b 45 08             	mov    0x8(%ebp),%eax
  800615:	8b 00                	mov    (%eax),%eax
  800617:	8d 50 08             	lea    0x8(%eax),%edx
  80061a:	8b 45 08             	mov    0x8(%ebp),%eax
  80061d:	89 10                	mov    %edx,(%eax)
  80061f:	8b 45 08             	mov    0x8(%ebp),%eax
  800622:	8b 00                	mov    (%eax),%eax
  800624:	83 e8 08             	sub    $0x8,%eax
  800627:	8b 50 04             	mov    0x4(%eax),%edx
  80062a:	8b 00                	mov    (%eax),%eax
  80062c:	eb 38                	jmp    800666 <getint+0x5d>
	else if (lflag)
  80062e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800632:	74 1a                	je     80064e <getint+0x45>
		return va_arg(*ap, long);
  800634:	8b 45 08             	mov    0x8(%ebp),%eax
  800637:	8b 00                	mov    (%eax),%eax
  800639:	8d 50 04             	lea    0x4(%eax),%edx
  80063c:	8b 45 08             	mov    0x8(%ebp),%eax
  80063f:	89 10                	mov    %edx,(%eax)
  800641:	8b 45 08             	mov    0x8(%ebp),%eax
  800644:	8b 00                	mov    (%eax),%eax
  800646:	83 e8 04             	sub    $0x4,%eax
  800649:	8b 00                	mov    (%eax),%eax
  80064b:	99                   	cltd   
  80064c:	eb 18                	jmp    800666 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80064e:	8b 45 08             	mov    0x8(%ebp),%eax
  800651:	8b 00                	mov    (%eax),%eax
  800653:	8d 50 04             	lea    0x4(%eax),%edx
  800656:	8b 45 08             	mov    0x8(%ebp),%eax
  800659:	89 10                	mov    %edx,(%eax)
  80065b:	8b 45 08             	mov    0x8(%ebp),%eax
  80065e:	8b 00                	mov    (%eax),%eax
  800660:	83 e8 04             	sub    $0x4,%eax
  800663:	8b 00                	mov    (%eax),%eax
  800665:	99                   	cltd   
}
  800666:	5d                   	pop    %ebp
  800667:	c3                   	ret    

00800668 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800668:	55                   	push   %ebp
  800669:	89 e5                	mov    %esp,%ebp
  80066b:	56                   	push   %esi
  80066c:	53                   	push   %ebx
  80066d:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800670:	eb 17                	jmp    800689 <vprintfmt+0x21>
			if (ch == '\0')
  800672:	85 db                	test   %ebx,%ebx
  800674:	0f 84 c1 03 00 00    	je     800a3b <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80067a:	83 ec 08             	sub    $0x8,%esp
  80067d:	ff 75 0c             	pushl  0xc(%ebp)
  800680:	53                   	push   %ebx
  800681:	8b 45 08             	mov    0x8(%ebp),%eax
  800684:	ff d0                	call   *%eax
  800686:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800689:	8b 45 10             	mov    0x10(%ebp),%eax
  80068c:	8d 50 01             	lea    0x1(%eax),%edx
  80068f:	89 55 10             	mov    %edx,0x10(%ebp)
  800692:	8a 00                	mov    (%eax),%al
  800694:	0f b6 d8             	movzbl %al,%ebx
  800697:	83 fb 25             	cmp    $0x25,%ebx
  80069a:	75 d6                	jne    800672 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80069c:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8006a0:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8006a7:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8006ae:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8006b5:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8006bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8006bf:	8d 50 01             	lea    0x1(%eax),%edx
  8006c2:	89 55 10             	mov    %edx,0x10(%ebp)
  8006c5:	8a 00                	mov    (%eax),%al
  8006c7:	0f b6 d8             	movzbl %al,%ebx
  8006ca:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8006cd:	83 f8 5b             	cmp    $0x5b,%eax
  8006d0:	0f 87 3d 03 00 00    	ja     800a13 <vprintfmt+0x3ab>
  8006d6:	8b 04 85 f8 23 80 00 	mov    0x8023f8(,%eax,4),%eax
  8006dd:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8006df:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8006e3:	eb d7                	jmp    8006bc <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8006e5:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8006e9:	eb d1                	jmp    8006bc <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006eb:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8006f2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006f5:	89 d0                	mov    %edx,%eax
  8006f7:	c1 e0 02             	shl    $0x2,%eax
  8006fa:	01 d0                	add    %edx,%eax
  8006fc:	01 c0                	add    %eax,%eax
  8006fe:	01 d8                	add    %ebx,%eax
  800700:	83 e8 30             	sub    $0x30,%eax
  800703:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800706:	8b 45 10             	mov    0x10(%ebp),%eax
  800709:	8a 00                	mov    (%eax),%al
  80070b:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80070e:	83 fb 2f             	cmp    $0x2f,%ebx
  800711:	7e 3e                	jle    800751 <vprintfmt+0xe9>
  800713:	83 fb 39             	cmp    $0x39,%ebx
  800716:	7f 39                	jg     800751 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800718:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80071b:	eb d5                	jmp    8006f2 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80071d:	8b 45 14             	mov    0x14(%ebp),%eax
  800720:	83 c0 04             	add    $0x4,%eax
  800723:	89 45 14             	mov    %eax,0x14(%ebp)
  800726:	8b 45 14             	mov    0x14(%ebp),%eax
  800729:	83 e8 04             	sub    $0x4,%eax
  80072c:	8b 00                	mov    (%eax),%eax
  80072e:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800731:	eb 1f                	jmp    800752 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800733:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800737:	79 83                	jns    8006bc <vprintfmt+0x54>
				width = 0;
  800739:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800740:	e9 77 ff ff ff       	jmp    8006bc <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800745:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80074c:	e9 6b ff ff ff       	jmp    8006bc <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800751:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800752:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800756:	0f 89 60 ff ff ff    	jns    8006bc <vprintfmt+0x54>
				width = precision, precision = -1;
  80075c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80075f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800762:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800769:	e9 4e ff ff ff       	jmp    8006bc <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80076e:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800771:	e9 46 ff ff ff       	jmp    8006bc <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800776:	8b 45 14             	mov    0x14(%ebp),%eax
  800779:	83 c0 04             	add    $0x4,%eax
  80077c:	89 45 14             	mov    %eax,0x14(%ebp)
  80077f:	8b 45 14             	mov    0x14(%ebp),%eax
  800782:	83 e8 04             	sub    $0x4,%eax
  800785:	8b 00                	mov    (%eax),%eax
  800787:	83 ec 08             	sub    $0x8,%esp
  80078a:	ff 75 0c             	pushl  0xc(%ebp)
  80078d:	50                   	push   %eax
  80078e:	8b 45 08             	mov    0x8(%ebp),%eax
  800791:	ff d0                	call   *%eax
  800793:	83 c4 10             	add    $0x10,%esp
			break;
  800796:	e9 9b 02 00 00       	jmp    800a36 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80079b:	8b 45 14             	mov    0x14(%ebp),%eax
  80079e:	83 c0 04             	add    $0x4,%eax
  8007a1:	89 45 14             	mov    %eax,0x14(%ebp)
  8007a4:	8b 45 14             	mov    0x14(%ebp),%eax
  8007a7:	83 e8 04             	sub    $0x4,%eax
  8007aa:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8007ac:	85 db                	test   %ebx,%ebx
  8007ae:	79 02                	jns    8007b2 <vprintfmt+0x14a>
				err = -err;
  8007b0:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8007b2:	83 fb 64             	cmp    $0x64,%ebx
  8007b5:	7f 0b                	jg     8007c2 <vprintfmt+0x15a>
  8007b7:	8b 34 9d 40 22 80 00 	mov    0x802240(,%ebx,4),%esi
  8007be:	85 f6                	test   %esi,%esi
  8007c0:	75 19                	jne    8007db <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8007c2:	53                   	push   %ebx
  8007c3:	68 e5 23 80 00       	push   $0x8023e5
  8007c8:	ff 75 0c             	pushl  0xc(%ebp)
  8007cb:	ff 75 08             	pushl  0x8(%ebp)
  8007ce:	e8 70 02 00 00       	call   800a43 <printfmt>
  8007d3:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8007d6:	e9 5b 02 00 00       	jmp    800a36 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8007db:	56                   	push   %esi
  8007dc:	68 ee 23 80 00       	push   $0x8023ee
  8007e1:	ff 75 0c             	pushl  0xc(%ebp)
  8007e4:	ff 75 08             	pushl  0x8(%ebp)
  8007e7:	e8 57 02 00 00       	call   800a43 <printfmt>
  8007ec:	83 c4 10             	add    $0x10,%esp
			break;
  8007ef:	e9 42 02 00 00       	jmp    800a36 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8007f4:	8b 45 14             	mov    0x14(%ebp),%eax
  8007f7:	83 c0 04             	add    $0x4,%eax
  8007fa:	89 45 14             	mov    %eax,0x14(%ebp)
  8007fd:	8b 45 14             	mov    0x14(%ebp),%eax
  800800:	83 e8 04             	sub    $0x4,%eax
  800803:	8b 30                	mov    (%eax),%esi
  800805:	85 f6                	test   %esi,%esi
  800807:	75 05                	jne    80080e <vprintfmt+0x1a6>
				p = "(null)";
  800809:	be f1 23 80 00       	mov    $0x8023f1,%esi
			if (width > 0 && padc != '-')
  80080e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800812:	7e 6d                	jle    800881 <vprintfmt+0x219>
  800814:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800818:	74 67                	je     800881 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80081a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80081d:	83 ec 08             	sub    $0x8,%esp
  800820:	50                   	push   %eax
  800821:	56                   	push   %esi
  800822:	e8 26 05 00 00       	call   800d4d <strnlen>
  800827:	83 c4 10             	add    $0x10,%esp
  80082a:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80082d:	eb 16                	jmp    800845 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80082f:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800833:	83 ec 08             	sub    $0x8,%esp
  800836:	ff 75 0c             	pushl  0xc(%ebp)
  800839:	50                   	push   %eax
  80083a:	8b 45 08             	mov    0x8(%ebp),%eax
  80083d:	ff d0                	call   *%eax
  80083f:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800842:	ff 4d e4             	decl   -0x1c(%ebp)
  800845:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800849:	7f e4                	jg     80082f <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80084b:	eb 34                	jmp    800881 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80084d:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800851:	74 1c                	je     80086f <vprintfmt+0x207>
  800853:	83 fb 1f             	cmp    $0x1f,%ebx
  800856:	7e 05                	jle    80085d <vprintfmt+0x1f5>
  800858:	83 fb 7e             	cmp    $0x7e,%ebx
  80085b:	7e 12                	jle    80086f <vprintfmt+0x207>
					putch('?', putdat);
  80085d:	83 ec 08             	sub    $0x8,%esp
  800860:	ff 75 0c             	pushl  0xc(%ebp)
  800863:	6a 3f                	push   $0x3f
  800865:	8b 45 08             	mov    0x8(%ebp),%eax
  800868:	ff d0                	call   *%eax
  80086a:	83 c4 10             	add    $0x10,%esp
  80086d:	eb 0f                	jmp    80087e <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80086f:	83 ec 08             	sub    $0x8,%esp
  800872:	ff 75 0c             	pushl  0xc(%ebp)
  800875:	53                   	push   %ebx
  800876:	8b 45 08             	mov    0x8(%ebp),%eax
  800879:	ff d0                	call   *%eax
  80087b:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80087e:	ff 4d e4             	decl   -0x1c(%ebp)
  800881:	89 f0                	mov    %esi,%eax
  800883:	8d 70 01             	lea    0x1(%eax),%esi
  800886:	8a 00                	mov    (%eax),%al
  800888:	0f be d8             	movsbl %al,%ebx
  80088b:	85 db                	test   %ebx,%ebx
  80088d:	74 24                	je     8008b3 <vprintfmt+0x24b>
  80088f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800893:	78 b8                	js     80084d <vprintfmt+0x1e5>
  800895:	ff 4d e0             	decl   -0x20(%ebp)
  800898:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80089c:	79 af                	jns    80084d <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80089e:	eb 13                	jmp    8008b3 <vprintfmt+0x24b>
				putch(' ', putdat);
  8008a0:	83 ec 08             	sub    $0x8,%esp
  8008a3:	ff 75 0c             	pushl  0xc(%ebp)
  8008a6:	6a 20                	push   $0x20
  8008a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ab:	ff d0                	call   *%eax
  8008ad:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8008b0:	ff 4d e4             	decl   -0x1c(%ebp)
  8008b3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008b7:	7f e7                	jg     8008a0 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8008b9:	e9 78 01 00 00       	jmp    800a36 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8008be:	83 ec 08             	sub    $0x8,%esp
  8008c1:	ff 75 e8             	pushl  -0x18(%ebp)
  8008c4:	8d 45 14             	lea    0x14(%ebp),%eax
  8008c7:	50                   	push   %eax
  8008c8:	e8 3c fd ff ff       	call   800609 <getint>
  8008cd:	83 c4 10             	add    $0x10,%esp
  8008d0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008d3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8008d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008d9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008dc:	85 d2                	test   %edx,%edx
  8008de:	79 23                	jns    800903 <vprintfmt+0x29b>
				putch('-', putdat);
  8008e0:	83 ec 08             	sub    $0x8,%esp
  8008e3:	ff 75 0c             	pushl  0xc(%ebp)
  8008e6:	6a 2d                	push   $0x2d
  8008e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008eb:	ff d0                	call   *%eax
  8008ed:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8008f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008f3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008f6:	f7 d8                	neg    %eax
  8008f8:	83 d2 00             	adc    $0x0,%edx
  8008fb:	f7 da                	neg    %edx
  8008fd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800900:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800903:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80090a:	e9 bc 00 00 00       	jmp    8009cb <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80090f:	83 ec 08             	sub    $0x8,%esp
  800912:	ff 75 e8             	pushl  -0x18(%ebp)
  800915:	8d 45 14             	lea    0x14(%ebp),%eax
  800918:	50                   	push   %eax
  800919:	e8 84 fc ff ff       	call   8005a2 <getuint>
  80091e:	83 c4 10             	add    $0x10,%esp
  800921:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800924:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800927:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80092e:	e9 98 00 00 00       	jmp    8009cb <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800933:	83 ec 08             	sub    $0x8,%esp
  800936:	ff 75 0c             	pushl  0xc(%ebp)
  800939:	6a 58                	push   $0x58
  80093b:	8b 45 08             	mov    0x8(%ebp),%eax
  80093e:	ff d0                	call   *%eax
  800940:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800943:	83 ec 08             	sub    $0x8,%esp
  800946:	ff 75 0c             	pushl  0xc(%ebp)
  800949:	6a 58                	push   $0x58
  80094b:	8b 45 08             	mov    0x8(%ebp),%eax
  80094e:	ff d0                	call   *%eax
  800950:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800953:	83 ec 08             	sub    $0x8,%esp
  800956:	ff 75 0c             	pushl  0xc(%ebp)
  800959:	6a 58                	push   $0x58
  80095b:	8b 45 08             	mov    0x8(%ebp),%eax
  80095e:	ff d0                	call   *%eax
  800960:	83 c4 10             	add    $0x10,%esp
			break;
  800963:	e9 ce 00 00 00       	jmp    800a36 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800968:	83 ec 08             	sub    $0x8,%esp
  80096b:	ff 75 0c             	pushl  0xc(%ebp)
  80096e:	6a 30                	push   $0x30
  800970:	8b 45 08             	mov    0x8(%ebp),%eax
  800973:	ff d0                	call   *%eax
  800975:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800978:	83 ec 08             	sub    $0x8,%esp
  80097b:	ff 75 0c             	pushl  0xc(%ebp)
  80097e:	6a 78                	push   $0x78
  800980:	8b 45 08             	mov    0x8(%ebp),%eax
  800983:	ff d0                	call   *%eax
  800985:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800988:	8b 45 14             	mov    0x14(%ebp),%eax
  80098b:	83 c0 04             	add    $0x4,%eax
  80098e:	89 45 14             	mov    %eax,0x14(%ebp)
  800991:	8b 45 14             	mov    0x14(%ebp),%eax
  800994:	83 e8 04             	sub    $0x4,%eax
  800997:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800999:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80099c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8009a3:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8009aa:	eb 1f                	jmp    8009cb <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8009ac:	83 ec 08             	sub    $0x8,%esp
  8009af:	ff 75 e8             	pushl  -0x18(%ebp)
  8009b2:	8d 45 14             	lea    0x14(%ebp),%eax
  8009b5:	50                   	push   %eax
  8009b6:	e8 e7 fb ff ff       	call   8005a2 <getuint>
  8009bb:	83 c4 10             	add    $0x10,%esp
  8009be:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009c1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8009c4:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8009cb:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8009cf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8009d2:	83 ec 04             	sub    $0x4,%esp
  8009d5:	52                   	push   %edx
  8009d6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8009d9:	50                   	push   %eax
  8009da:	ff 75 f4             	pushl  -0xc(%ebp)
  8009dd:	ff 75 f0             	pushl  -0x10(%ebp)
  8009e0:	ff 75 0c             	pushl  0xc(%ebp)
  8009e3:	ff 75 08             	pushl  0x8(%ebp)
  8009e6:	e8 00 fb ff ff       	call   8004eb <printnum>
  8009eb:	83 c4 20             	add    $0x20,%esp
			break;
  8009ee:	eb 46                	jmp    800a36 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8009f0:	83 ec 08             	sub    $0x8,%esp
  8009f3:	ff 75 0c             	pushl  0xc(%ebp)
  8009f6:	53                   	push   %ebx
  8009f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fa:	ff d0                	call   *%eax
  8009fc:	83 c4 10             	add    $0x10,%esp
			break;
  8009ff:	eb 35                	jmp    800a36 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800a01:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800a08:	eb 2c                	jmp    800a36 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800a0a:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800a11:	eb 23                	jmp    800a36 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800a13:	83 ec 08             	sub    $0x8,%esp
  800a16:	ff 75 0c             	pushl  0xc(%ebp)
  800a19:	6a 25                	push   $0x25
  800a1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1e:	ff d0                	call   *%eax
  800a20:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800a23:	ff 4d 10             	decl   0x10(%ebp)
  800a26:	eb 03                	jmp    800a2b <vprintfmt+0x3c3>
  800a28:	ff 4d 10             	decl   0x10(%ebp)
  800a2b:	8b 45 10             	mov    0x10(%ebp),%eax
  800a2e:	48                   	dec    %eax
  800a2f:	8a 00                	mov    (%eax),%al
  800a31:	3c 25                	cmp    $0x25,%al
  800a33:	75 f3                	jne    800a28 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a35:	90                   	nop
		}
	}
  800a36:	e9 35 fc ff ff       	jmp    800670 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a3b:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a3c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a3f:	5b                   	pop    %ebx
  800a40:	5e                   	pop    %esi
  800a41:	5d                   	pop    %ebp
  800a42:	c3                   	ret    

00800a43 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a43:	55                   	push   %ebp
  800a44:	89 e5                	mov    %esp,%ebp
  800a46:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a49:	8d 45 10             	lea    0x10(%ebp),%eax
  800a4c:	83 c0 04             	add    $0x4,%eax
  800a4f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a52:	8b 45 10             	mov    0x10(%ebp),%eax
  800a55:	ff 75 f4             	pushl  -0xc(%ebp)
  800a58:	50                   	push   %eax
  800a59:	ff 75 0c             	pushl  0xc(%ebp)
  800a5c:	ff 75 08             	pushl  0x8(%ebp)
  800a5f:	e8 04 fc ff ff       	call   800668 <vprintfmt>
  800a64:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a67:	90                   	nop
  800a68:	c9                   	leave  
  800a69:	c3                   	ret    

00800a6a <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a6a:	55                   	push   %ebp
  800a6b:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a6d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a70:	8b 40 08             	mov    0x8(%eax),%eax
  800a73:	8d 50 01             	lea    0x1(%eax),%edx
  800a76:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a79:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a7f:	8b 10                	mov    (%eax),%edx
  800a81:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a84:	8b 40 04             	mov    0x4(%eax),%eax
  800a87:	39 c2                	cmp    %eax,%edx
  800a89:	73 12                	jae    800a9d <sprintputch+0x33>
		*b->buf++ = ch;
  800a8b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a8e:	8b 00                	mov    (%eax),%eax
  800a90:	8d 48 01             	lea    0x1(%eax),%ecx
  800a93:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a96:	89 0a                	mov    %ecx,(%edx)
  800a98:	8b 55 08             	mov    0x8(%ebp),%edx
  800a9b:	88 10                	mov    %dl,(%eax)
}
  800a9d:	90                   	nop
  800a9e:	5d                   	pop    %ebp
  800a9f:	c3                   	ret    

00800aa0 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800aa0:	55                   	push   %ebp
  800aa1:	89 e5                	mov    %esp,%ebp
  800aa3:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800aa6:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa9:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800aac:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aaf:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ab2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ab5:	01 d0                	add    %edx,%eax
  800ab7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800aba:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800ac1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ac5:	74 06                	je     800acd <vsnprintf+0x2d>
  800ac7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800acb:	7f 07                	jg     800ad4 <vsnprintf+0x34>
		return -E_INVAL;
  800acd:	b8 03 00 00 00       	mov    $0x3,%eax
  800ad2:	eb 20                	jmp    800af4 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800ad4:	ff 75 14             	pushl  0x14(%ebp)
  800ad7:	ff 75 10             	pushl  0x10(%ebp)
  800ada:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800add:	50                   	push   %eax
  800ade:	68 6a 0a 80 00       	push   $0x800a6a
  800ae3:	e8 80 fb ff ff       	call   800668 <vprintfmt>
  800ae8:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800aeb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800aee:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800af1:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800af4:	c9                   	leave  
  800af5:	c3                   	ret    

00800af6 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800af6:	55                   	push   %ebp
  800af7:	89 e5                	mov    %esp,%ebp
  800af9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800afc:	8d 45 10             	lea    0x10(%ebp),%eax
  800aff:	83 c0 04             	add    $0x4,%eax
  800b02:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800b05:	8b 45 10             	mov    0x10(%ebp),%eax
  800b08:	ff 75 f4             	pushl  -0xc(%ebp)
  800b0b:	50                   	push   %eax
  800b0c:	ff 75 0c             	pushl  0xc(%ebp)
  800b0f:	ff 75 08             	pushl  0x8(%ebp)
  800b12:	e8 89 ff ff ff       	call   800aa0 <vsnprintf>
  800b17:	83 c4 10             	add    $0x10,%esp
  800b1a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800b1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b20:	c9                   	leave  
  800b21:	c3                   	ret    

00800b22 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  800b22:	55                   	push   %ebp
  800b23:	89 e5                	mov    %esp,%ebp
  800b25:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  800b28:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b2c:	74 13                	je     800b41 <readline+0x1f>
		cprintf("%s", prompt);
  800b2e:	83 ec 08             	sub    $0x8,%esp
  800b31:	ff 75 08             	pushl  0x8(%ebp)
  800b34:	68 68 25 80 00       	push   $0x802568
  800b39:	e8 0b f9 ff ff       	call   800449 <cprintf>
  800b3e:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800b41:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800b48:	83 ec 0c             	sub    $0xc,%esp
  800b4b:	6a 00                	push   $0x0
  800b4d:	e8 8f 0f 00 00       	call   801ae1 <iscons>
  800b52:	83 c4 10             	add    $0x10,%esp
  800b55:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800b58:	e8 6b 0f 00 00       	call   801ac8 <getchar>
  800b5d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  800b60:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b64:	79 22                	jns    800b88 <readline+0x66>
			if (c != -E_EOF)
  800b66:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800b6a:	0f 84 ad 00 00 00    	je     800c1d <readline+0xfb>
				cprintf("read error: %e\n", c);
  800b70:	83 ec 08             	sub    $0x8,%esp
  800b73:	ff 75 ec             	pushl  -0x14(%ebp)
  800b76:	68 6b 25 80 00       	push   $0x80256b
  800b7b:	e8 c9 f8 ff ff       	call   800449 <cprintf>
  800b80:	83 c4 10             	add    $0x10,%esp
			break;
  800b83:	e9 95 00 00 00       	jmp    800c1d <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  800b88:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800b8c:	7e 34                	jle    800bc2 <readline+0xa0>
  800b8e:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800b95:	7f 2b                	jg     800bc2 <readline+0xa0>
			if (echoing)
  800b97:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800b9b:	74 0e                	je     800bab <readline+0x89>
				cputchar(c);
  800b9d:	83 ec 0c             	sub    $0xc,%esp
  800ba0:	ff 75 ec             	pushl  -0x14(%ebp)
  800ba3:	e8 01 0f 00 00       	call   801aa9 <cputchar>
  800ba8:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  800bab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800bae:	8d 50 01             	lea    0x1(%eax),%edx
  800bb1:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800bb4:	89 c2                	mov    %eax,%edx
  800bb6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bb9:	01 d0                	add    %edx,%eax
  800bbb:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800bbe:	88 10                	mov    %dl,(%eax)
  800bc0:	eb 56                	jmp    800c18 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  800bc2:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800bc6:	75 1f                	jne    800be7 <readline+0xc5>
  800bc8:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800bcc:	7e 19                	jle    800be7 <readline+0xc5>
			if (echoing)
  800bce:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800bd2:	74 0e                	je     800be2 <readline+0xc0>
				cputchar(c);
  800bd4:	83 ec 0c             	sub    $0xc,%esp
  800bd7:	ff 75 ec             	pushl  -0x14(%ebp)
  800bda:	e8 ca 0e 00 00       	call   801aa9 <cputchar>
  800bdf:	83 c4 10             	add    $0x10,%esp

			i--;
  800be2:	ff 4d f4             	decl   -0xc(%ebp)
  800be5:	eb 31                	jmp    800c18 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  800be7:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800beb:	74 0a                	je     800bf7 <readline+0xd5>
  800bed:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800bf1:	0f 85 61 ff ff ff    	jne    800b58 <readline+0x36>
			if (echoing)
  800bf7:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800bfb:	74 0e                	je     800c0b <readline+0xe9>
				cputchar(c);
  800bfd:	83 ec 0c             	sub    $0xc,%esp
  800c00:	ff 75 ec             	pushl  -0x14(%ebp)
  800c03:	e8 a1 0e 00 00       	call   801aa9 <cputchar>
  800c08:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  800c0b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c0e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c11:	01 d0                	add    %edx,%eax
  800c13:	c6 00 00             	movb   $0x0,(%eax)
			break;
  800c16:	eb 06                	jmp    800c1e <readline+0xfc>
		}
	}
  800c18:	e9 3b ff ff ff       	jmp    800b58 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  800c1d:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  800c1e:	90                   	nop
  800c1f:	c9                   	leave  
  800c20:	c3                   	ret    

00800c21 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  800c21:	55                   	push   %ebp
  800c22:	89 e5                	mov    %esp,%ebp
  800c24:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  800c27:	e8 79 09 00 00       	call   8015a5 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800c2c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c30:	74 13                	je     800c45 <atomic_readline+0x24>
			cprintf("%s", prompt);
  800c32:	83 ec 08             	sub    $0x8,%esp
  800c35:	ff 75 08             	pushl  0x8(%ebp)
  800c38:	68 68 25 80 00       	push   $0x802568
  800c3d:	e8 07 f8 ff ff       	call   800449 <cprintf>
  800c42:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800c45:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800c4c:	83 ec 0c             	sub    $0xc,%esp
  800c4f:	6a 00                	push   $0x0
  800c51:	e8 8b 0e 00 00       	call   801ae1 <iscons>
  800c56:	83 c4 10             	add    $0x10,%esp
  800c59:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800c5c:	e8 67 0e 00 00       	call   801ac8 <getchar>
  800c61:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  800c64:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800c68:	79 22                	jns    800c8c <atomic_readline+0x6b>
				if (c != -E_EOF)
  800c6a:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800c6e:	0f 84 ad 00 00 00    	je     800d21 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  800c74:	83 ec 08             	sub    $0x8,%esp
  800c77:	ff 75 ec             	pushl  -0x14(%ebp)
  800c7a:	68 6b 25 80 00       	push   $0x80256b
  800c7f:	e8 c5 f7 ff ff       	call   800449 <cprintf>
  800c84:	83 c4 10             	add    $0x10,%esp
				break;
  800c87:	e9 95 00 00 00       	jmp    800d21 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  800c8c:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800c90:	7e 34                	jle    800cc6 <atomic_readline+0xa5>
  800c92:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800c99:	7f 2b                	jg     800cc6 <atomic_readline+0xa5>
				if (echoing)
  800c9b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c9f:	74 0e                	je     800caf <atomic_readline+0x8e>
					cputchar(c);
  800ca1:	83 ec 0c             	sub    $0xc,%esp
  800ca4:	ff 75 ec             	pushl  -0x14(%ebp)
  800ca7:	e8 fd 0d 00 00       	call   801aa9 <cputchar>
  800cac:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  800caf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800cb2:	8d 50 01             	lea    0x1(%eax),%edx
  800cb5:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800cb8:	89 c2                	mov    %eax,%edx
  800cba:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cbd:	01 d0                	add    %edx,%eax
  800cbf:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800cc2:	88 10                	mov    %dl,(%eax)
  800cc4:	eb 56                	jmp    800d1c <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  800cc6:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800cca:	75 1f                	jne    800ceb <atomic_readline+0xca>
  800ccc:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800cd0:	7e 19                	jle    800ceb <atomic_readline+0xca>
				if (echoing)
  800cd2:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800cd6:	74 0e                	je     800ce6 <atomic_readline+0xc5>
					cputchar(c);
  800cd8:	83 ec 0c             	sub    $0xc,%esp
  800cdb:	ff 75 ec             	pushl  -0x14(%ebp)
  800cde:	e8 c6 0d 00 00       	call   801aa9 <cputchar>
  800ce3:	83 c4 10             	add    $0x10,%esp
				i--;
  800ce6:	ff 4d f4             	decl   -0xc(%ebp)
  800ce9:	eb 31                	jmp    800d1c <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  800ceb:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800cef:	74 0a                	je     800cfb <atomic_readline+0xda>
  800cf1:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800cf5:	0f 85 61 ff ff ff    	jne    800c5c <atomic_readline+0x3b>
				if (echoing)
  800cfb:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800cff:	74 0e                	je     800d0f <atomic_readline+0xee>
					cputchar(c);
  800d01:	83 ec 0c             	sub    $0xc,%esp
  800d04:	ff 75 ec             	pushl  -0x14(%ebp)
  800d07:	e8 9d 0d 00 00       	call   801aa9 <cputchar>
  800d0c:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  800d0f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d12:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d15:	01 d0                	add    %edx,%eax
  800d17:	c6 00 00             	movb   $0x0,(%eax)
				break;
  800d1a:	eb 06                	jmp    800d22 <atomic_readline+0x101>
			}
		}
  800d1c:	e9 3b ff ff ff       	jmp    800c5c <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  800d21:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  800d22:	e8 98 08 00 00       	call   8015bf <sys_unlock_cons>
}
  800d27:	90                   	nop
  800d28:	c9                   	leave  
  800d29:	c3                   	ret    

00800d2a <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d2a:	55                   	push   %ebp
  800d2b:	89 e5                	mov    %esp,%ebp
  800d2d:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d30:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d37:	eb 06                	jmp    800d3f <strlen+0x15>
		n++;
  800d39:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d3c:	ff 45 08             	incl   0x8(%ebp)
  800d3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d42:	8a 00                	mov    (%eax),%al
  800d44:	84 c0                	test   %al,%al
  800d46:	75 f1                	jne    800d39 <strlen+0xf>
		n++;
	return n;
  800d48:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d4b:	c9                   	leave  
  800d4c:	c3                   	ret    

00800d4d <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d4d:	55                   	push   %ebp
  800d4e:	89 e5                	mov    %esp,%ebp
  800d50:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d53:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d5a:	eb 09                	jmp    800d65 <strnlen+0x18>
		n++;
  800d5c:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d5f:	ff 45 08             	incl   0x8(%ebp)
  800d62:	ff 4d 0c             	decl   0xc(%ebp)
  800d65:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d69:	74 09                	je     800d74 <strnlen+0x27>
  800d6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6e:	8a 00                	mov    (%eax),%al
  800d70:	84 c0                	test   %al,%al
  800d72:	75 e8                	jne    800d5c <strnlen+0xf>
		n++;
	return n;
  800d74:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d77:	c9                   	leave  
  800d78:	c3                   	ret    

00800d79 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d79:	55                   	push   %ebp
  800d7a:	89 e5                	mov    %esp,%ebp
  800d7c:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d82:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d85:	90                   	nop
  800d86:	8b 45 08             	mov    0x8(%ebp),%eax
  800d89:	8d 50 01             	lea    0x1(%eax),%edx
  800d8c:	89 55 08             	mov    %edx,0x8(%ebp)
  800d8f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d92:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d95:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d98:	8a 12                	mov    (%edx),%dl
  800d9a:	88 10                	mov    %dl,(%eax)
  800d9c:	8a 00                	mov    (%eax),%al
  800d9e:	84 c0                	test   %al,%al
  800da0:	75 e4                	jne    800d86 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800da2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800da5:	c9                   	leave  
  800da6:	c3                   	ret    

00800da7 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800da7:	55                   	push   %ebp
  800da8:	89 e5                	mov    %esp,%ebp
  800daa:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800dad:	8b 45 08             	mov    0x8(%ebp),%eax
  800db0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800db3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dba:	eb 1f                	jmp    800ddb <strncpy+0x34>
		*dst++ = *src;
  800dbc:	8b 45 08             	mov    0x8(%ebp),%eax
  800dbf:	8d 50 01             	lea    0x1(%eax),%edx
  800dc2:	89 55 08             	mov    %edx,0x8(%ebp)
  800dc5:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dc8:	8a 12                	mov    (%edx),%dl
  800dca:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800dcc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dcf:	8a 00                	mov    (%eax),%al
  800dd1:	84 c0                	test   %al,%al
  800dd3:	74 03                	je     800dd8 <strncpy+0x31>
			src++;
  800dd5:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800dd8:	ff 45 fc             	incl   -0x4(%ebp)
  800ddb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dde:	3b 45 10             	cmp    0x10(%ebp),%eax
  800de1:	72 d9                	jb     800dbc <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800de3:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800de6:	c9                   	leave  
  800de7:	c3                   	ret    

00800de8 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800de8:	55                   	push   %ebp
  800de9:	89 e5                	mov    %esp,%ebp
  800deb:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800dee:	8b 45 08             	mov    0x8(%ebp),%eax
  800df1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800df4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800df8:	74 30                	je     800e2a <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800dfa:	eb 16                	jmp    800e12 <strlcpy+0x2a>
			*dst++ = *src++;
  800dfc:	8b 45 08             	mov    0x8(%ebp),%eax
  800dff:	8d 50 01             	lea    0x1(%eax),%edx
  800e02:	89 55 08             	mov    %edx,0x8(%ebp)
  800e05:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e08:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e0b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e0e:	8a 12                	mov    (%edx),%dl
  800e10:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e12:	ff 4d 10             	decl   0x10(%ebp)
  800e15:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e19:	74 09                	je     800e24 <strlcpy+0x3c>
  800e1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e1e:	8a 00                	mov    (%eax),%al
  800e20:	84 c0                	test   %al,%al
  800e22:	75 d8                	jne    800dfc <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e24:	8b 45 08             	mov    0x8(%ebp),%eax
  800e27:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e2a:	8b 55 08             	mov    0x8(%ebp),%edx
  800e2d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e30:	29 c2                	sub    %eax,%edx
  800e32:	89 d0                	mov    %edx,%eax
}
  800e34:	c9                   	leave  
  800e35:	c3                   	ret    

00800e36 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e36:	55                   	push   %ebp
  800e37:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e39:	eb 06                	jmp    800e41 <strcmp+0xb>
		p++, q++;
  800e3b:	ff 45 08             	incl   0x8(%ebp)
  800e3e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e41:	8b 45 08             	mov    0x8(%ebp),%eax
  800e44:	8a 00                	mov    (%eax),%al
  800e46:	84 c0                	test   %al,%al
  800e48:	74 0e                	je     800e58 <strcmp+0x22>
  800e4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4d:	8a 10                	mov    (%eax),%dl
  800e4f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e52:	8a 00                	mov    (%eax),%al
  800e54:	38 c2                	cmp    %al,%dl
  800e56:	74 e3                	je     800e3b <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e58:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5b:	8a 00                	mov    (%eax),%al
  800e5d:	0f b6 d0             	movzbl %al,%edx
  800e60:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e63:	8a 00                	mov    (%eax),%al
  800e65:	0f b6 c0             	movzbl %al,%eax
  800e68:	29 c2                	sub    %eax,%edx
  800e6a:	89 d0                	mov    %edx,%eax
}
  800e6c:	5d                   	pop    %ebp
  800e6d:	c3                   	ret    

00800e6e <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e6e:	55                   	push   %ebp
  800e6f:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e71:	eb 09                	jmp    800e7c <strncmp+0xe>
		n--, p++, q++;
  800e73:	ff 4d 10             	decl   0x10(%ebp)
  800e76:	ff 45 08             	incl   0x8(%ebp)
  800e79:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e7c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e80:	74 17                	je     800e99 <strncmp+0x2b>
  800e82:	8b 45 08             	mov    0x8(%ebp),%eax
  800e85:	8a 00                	mov    (%eax),%al
  800e87:	84 c0                	test   %al,%al
  800e89:	74 0e                	je     800e99 <strncmp+0x2b>
  800e8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8e:	8a 10                	mov    (%eax),%dl
  800e90:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e93:	8a 00                	mov    (%eax),%al
  800e95:	38 c2                	cmp    %al,%dl
  800e97:	74 da                	je     800e73 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e99:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e9d:	75 07                	jne    800ea6 <strncmp+0x38>
		return 0;
  800e9f:	b8 00 00 00 00       	mov    $0x0,%eax
  800ea4:	eb 14                	jmp    800eba <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ea6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea9:	8a 00                	mov    (%eax),%al
  800eab:	0f b6 d0             	movzbl %al,%edx
  800eae:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb1:	8a 00                	mov    (%eax),%al
  800eb3:	0f b6 c0             	movzbl %al,%eax
  800eb6:	29 c2                	sub    %eax,%edx
  800eb8:	89 d0                	mov    %edx,%eax
}
  800eba:	5d                   	pop    %ebp
  800ebb:	c3                   	ret    

00800ebc <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ebc:	55                   	push   %ebp
  800ebd:	89 e5                	mov    %esp,%ebp
  800ebf:	83 ec 04             	sub    $0x4,%esp
  800ec2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec5:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ec8:	eb 12                	jmp    800edc <strchr+0x20>
		if (*s == c)
  800eca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecd:	8a 00                	mov    (%eax),%al
  800ecf:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ed2:	75 05                	jne    800ed9 <strchr+0x1d>
			return (char *) s;
  800ed4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed7:	eb 11                	jmp    800eea <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800ed9:	ff 45 08             	incl   0x8(%ebp)
  800edc:	8b 45 08             	mov    0x8(%ebp),%eax
  800edf:	8a 00                	mov    (%eax),%al
  800ee1:	84 c0                	test   %al,%al
  800ee3:	75 e5                	jne    800eca <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800ee5:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800eea:	c9                   	leave  
  800eeb:	c3                   	ret    

00800eec <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800eec:	55                   	push   %ebp
  800eed:	89 e5                	mov    %esp,%ebp
  800eef:	83 ec 04             	sub    $0x4,%esp
  800ef2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef5:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ef8:	eb 0d                	jmp    800f07 <strfind+0x1b>
		if (*s == c)
  800efa:	8b 45 08             	mov    0x8(%ebp),%eax
  800efd:	8a 00                	mov    (%eax),%al
  800eff:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f02:	74 0e                	je     800f12 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f04:	ff 45 08             	incl   0x8(%ebp)
  800f07:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0a:	8a 00                	mov    (%eax),%al
  800f0c:	84 c0                	test   %al,%al
  800f0e:	75 ea                	jne    800efa <strfind+0xe>
  800f10:	eb 01                	jmp    800f13 <strfind+0x27>
		if (*s == c)
			break;
  800f12:	90                   	nop
	return (char *) s;
  800f13:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f16:	c9                   	leave  
  800f17:	c3                   	ret    

00800f18 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f18:	55                   	push   %ebp
  800f19:	89 e5                	mov    %esp,%ebp
  800f1b:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f21:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f24:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f28:	76 63                	jbe    800f8d <memset+0x75>
		uint64 data_block = c;
  800f2a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f2d:	99                   	cltd   
  800f2e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f31:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f34:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f37:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f3a:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f3e:	c1 e0 08             	shl    $0x8,%eax
  800f41:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f44:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f47:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f4a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f4d:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f51:	c1 e0 10             	shl    $0x10,%eax
  800f54:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f57:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f5a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f5d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f60:	89 c2                	mov    %eax,%edx
  800f62:	b8 00 00 00 00       	mov    $0x0,%eax
  800f67:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f6a:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f6d:	eb 18                	jmp    800f87 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f6f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f72:	8d 41 08             	lea    0x8(%ecx),%eax
  800f75:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f78:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f7b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f7e:	89 01                	mov    %eax,(%ecx)
  800f80:	89 51 04             	mov    %edx,0x4(%ecx)
  800f83:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f87:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f8b:	77 e2                	ja     800f6f <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f8d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f91:	74 23                	je     800fb6 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f93:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f96:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f99:	eb 0e                	jmp    800fa9 <memset+0x91>
			*p8++ = (uint8)c;
  800f9b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f9e:	8d 50 01             	lea    0x1(%eax),%edx
  800fa1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fa4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fa7:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800fa9:	8b 45 10             	mov    0x10(%ebp),%eax
  800fac:	8d 50 ff             	lea    -0x1(%eax),%edx
  800faf:	89 55 10             	mov    %edx,0x10(%ebp)
  800fb2:	85 c0                	test   %eax,%eax
  800fb4:	75 e5                	jne    800f9b <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fb6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fb9:	c9                   	leave  
  800fba:	c3                   	ret    

00800fbb <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800fbb:	55                   	push   %ebp
  800fbc:	89 e5                	mov    %esp,%ebp
  800fbe:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800fc1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fc4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800fc7:	8b 45 08             	mov    0x8(%ebp),%eax
  800fca:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800fcd:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fd1:	76 24                	jbe    800ff7 <memcpy+0x3c>
		while(n >= 8){
  800fd3:	eb 1c                	jmp    800ff1 <memcpy+0x36>
			*d64 = *s64;
  800fd5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fd8:	8b 50 04             	mov    0x4(%eax),%edx
  800fdb:	8b 00                	mov    (%eax),%eax
  800fdd:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800fe0:	89 01                	mov    %eax,(%ecx)
  800fe2:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800fe5:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800fe9:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800fed:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800ff1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ff5:	77 de                	ja     800fd5 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800ff7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ffb:	74 31                	je     80102e <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800ffd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801000:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801003:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801006:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801009:	eb 16                	jmp    801021 <memcpy+0x66>
			*d8++ = *s8++;
  80100b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80100e:	8d 50 01             	lea    0x1(%eax),%edx
  801011:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801014:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801017:	8d 4a 01             	lea    0x1(%edx),%ecx
  80101a:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80101d:	8a 12                	mov    (%edx),%dl
  80101f:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801021:	8b 45 10             	mov    0x10(%ebp),%eax
  801024:	8d 50 ff             	lea    -0x1(%eax),%edx
  801027:	89 55 10             	mov    %edx,0x10(%ebp)
  80102a:	85 c0                	test   %eax,%eax
  80102c:	75 dd                	jne    80100b <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80102e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801031:	c9                   	leave  
  801032:	c3                   	ret    

00801033 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801033:	55                   	push   %ebp
  801034:	89 e5                	mov    %esp,%ebp
  801036:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801039:	8b 45 0c             	mov    0xc(%ebp),%eax
  80103c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80103f:	8b 45 08             	mov    0x8(%ebp),%eax
  801042:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801045:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801048:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80104b:	73 50                	jae    80109d <memmove+0x6a>
  80104d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801050:	8b 45 10             	mov    0x10(%ebp),%eax
  801053:	01 d0                	add    %edx,%eax
  801055:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801058:	76 43                	jbe    80109d <memmove+0x6a>
		s += n;
  80105a:	8b 45 10             	mov    0x10(%ebp),%eax
  80105d:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801060:	8b 45 10             	mov    0x10(%ebp),%eax
  801063:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801066:	eb 10                	jmp    801078 <memmove+0x45>
			*--d = *--s;
  801068:	ff 4d f8             	decl   -0x8(%ebp)
  80106b:	ff 4d fc             	decl   -0x4(%ebp)
  80106e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801071:	8a 10                	mov    (%eax),%dl
  801073:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801076:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801078:	8b 45 10             	mov    0x10(%ebp),%eax
  80107b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80107e:	89 55 10             	mov    %edx,0x10(%ebp)
  801081:	85 c0                	test   %eax,%eax
  801083:	75 e3                	jne    801068 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801085:	eb 23                	jmp    8010aa <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801087:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80108a:	8d 50 01             	lea    0x1(%eax),%edx
  80108d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801090:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801093:	8d 4a 01             	lea    0x1(%edx),%ecx
  801096:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801099:	8a 12                	mov    (%edx),%dl
  80109b:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80109d:	8b 45 10             	mov    0x10(%ebp),%eax
  8010a0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010a3:	89 55 10             	mov    %edx,0x10(%ebp)
  8010a6:	85 c0                	test   %eax,%eax
  8010a8:	75 dd                	jne    801087 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010aa:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010ad:	c9                   	leave  
  8010ae:	c3                   	ret    

008010af <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010af:	55                   	push   %ebp
  8010b0:	89 e5                	mov    %esp,%ebp
  8010b2:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010be:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010c1:	eb 2a                	jmp    8010ed <memcmp+0x3e>
		if (*s1 != *s2)
  8010c3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010c6:	8a 10                	mov    (%eax),%dl
  8010c8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010cb:	8a 00                	mov    (%eax),%al
  8010cd:	38 c2                	cmp    %al,%dl
  8010cf:	74 16                	je     8010e7 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010d1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d4:	8a 00                	mov    (%eax),%al
  8010d6:	0f b6 d0             	movzbl %al,%edx
  8010d9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010dc:	8a 00                	mov    (%eax),%al
  8010de:	0f b6 c0             	movzbl %al,%eax
  8010e1:	29 c2                	sub    %eax,%edx
  8010e3:	89 d0                	mov    %edx,%eax
  8010e5:	eb 18                	jmp    8010ff <memcmp+0x50>
		s1++, s2++;
  8010e7:	ff 45 fc             	incl   -0x4(%ebp)
  8010ea:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8010ed:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010f3:	89 55 10             	mov    %edx,0x10(%ebp)
  8010f6:	85 c0                	test   %eax,%eax
  8010f8:	75 c9                	jne    8010c3 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010fa:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010ff:	c9                   	leave  
  801100:	c3                   	ret    

00801101 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801101:	55                   	push   %ebp
  801102:	89 e5                	mov    %esp,%ebp
  801104:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801107:	8b 55 08             	mov    0x8(%ebp),%edx
  80110a:	8b 45 10             	mov    0x10(%ebp),%eax
  80110d:	01 d0                	add    %edx,%eax
  80110f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801112:	eb 15                	jmp    801129 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801114:	8b 45 08             	mov    0x8(%ebp),%eax
  801117:	8a 00                	mov    (%eax),%al
  801119:	0f b6 d0             	movzbl %al,%edx
  80111c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80111f:	0f b6 c0             	movzbl %al,%eax
  801122:	39 c2                	cmp    %eax,%edx
  801124:	74 0d                	je     801133 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801126:	ff 45 08             	incl   0x8(%ebp)
  801129:	8b 45 08             	mov    0x8(%ebp),%eax
  80112c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80112f:	72 e3                	jb     801114 <memfind+0x13>
  801131:	eb 01                	jmp    801134 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801133:	90                   	nop
	return (void *) s;
  801134:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801137:	c9                   	leave  
  801138:	c3                   	ret    

00801139 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801139:	55                   	push   %ebp
  80113a:	89 e5                	mov    %esp,%ebp
  80113c:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80113f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801146:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80114d:	eb 03                	jmp    801152 <strtol+0x19>
		s++;
  80114f:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801152:	8b 45 08             	mov    0x8(%ebp),%eax
  801155:	8a 00                	mov    (%eax),%al
  801157:	3c 20                	cmp    $0x20,%al
  801159:	74 f4                	je     80114f <strtol+0x16>
  80115b:	8b 45 08             	mov    0x8(%ebp),%eax
  80115e:	8a 00                	mov    (%eax),%al
  801160:	3c 09                	cmp    $0x9,%al
  801162:	74 eb                	je     80114f <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801164:	8b 45 08             	mov    0x8(%ebp),%eax
  801167:	8a 00                	mov    (%eax),%al
  801169:	3c 2b                	cmp    $0x2b,%al
  80116b:	75 05                	jne    801172 <strtol+0x39>
		s++;
  80116d:	ff 45 08             	incl   0x8(%ebp)
  801170:	eb 13                	jmp    801185 <strtol+0x4c>
	else if (*s == '-')
  801172:	8b 45 08             	mov    0x8(%ebp),%eax
  801175:	8a 00                	mov    (%eax),%al
  801177:	3c 2d                	cmp    $0x2d,%al
  801179:	75 0a                	jne    801185 <strtol+0x4c>
		s++, neg = 1;
  80117b:	ff 45 08             	incl   0x8(%ebp)
  80117e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801185:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801189:	74 06                	je     801191 <strtol+0x58>
  80118b:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80118f:	75 20                	jne    8011b1 <strtol+0x78>
  801191:	8b 45 08             	mov    0x8(%ebp),%eax
  801194:	8a 00                	mov    (%eax),%al
  801196:	3c 30                	cmp    $0x30,%al
  801198:	75 17                	jne    8011b1 <strtol+0x78>
  80119a:	8b 45 08             	mov    0x8(%ebp),%eax
  80119d:	40                   	inc    %eax
  80119e:	8a 00                	mov    (%eax),%al
  8011a0:	3c 78                	cmp    $0x78,%al
  8011a2:	75 0d                	jne    8011b1 <strtol+0x78>
		s += 2, base = 16;
  8011a4:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011a8:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011af:	eb 28                	jmp    8011d9 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011b1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011b5:	75 15                	jne    8011cc <strtol+0x93>
  8011b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ba:	8a 00                	mov    (%eax),%al
  8011bc:	3c 30                	cmp    $0x30,%al
  8011be:	75 0c                	jne    8011cc <strtol+0x93>
		s++, base = 8;
  8011c0:	ff 45 08             	incl   0x8(%ebp)
  8011c3:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011ca:	eb 0d                	jmp    8011d9 <strtol+0xa0>
	else if (base == 0)
  8011cc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011d0:	75 07                	jne    8011d9 <strtol+0xa0>
		base = 10;
  8011d2:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dc:	8a 00                	mov    (%eax),%al
  8011de:	3c 2f                	cmp    $0x2f,%al
  8011e0:	7e 19                	jle    8011fb <strtol+0xc2>
  8011e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e5:	8a 00                	mov    (%eax),%al
  8011e7:	3c 39                	cmp    $0x39,%al
  8011e9:	7f 10                	jg     8011fb <strtol+0xc2>
			dig = *s - '0';
  8011eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ee:	8a 00                	mov    (%eax),%al
  8011f0:	0f be c0             	movsbl %al,%eax
  8011f3:	83 e8 30             	sub    $0x30,%eax
  8011f6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011f9:	eb 42                	jmp    80123d <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fe:	8a 00                	mov    (%eax),%al
  801200:	3c 60                	cmp    $0x60,%al
  801202:	7e 19                	jle    80121d <strtol+0xe4>
  801204:	8b 45 08             	mov    0x8(%ebp),%eax
  801207:	8a 00                	mov    (%eax),%al
  801209:	3c 7a                	cmp    $0x7a,%al
  80120b:	7f 10                	jg     80121d <strtol+0xe4>
			dig = *s - 'a' + 10;
  80120d:	8b 45 08             	mov    0x8(%ebp),%eax
  801210:	8a 00                	mov    (%eax),%al
  801212:	0f be c0             	movsbl %al,%eax
  801215:	83 e8 57             	sub    $0x57,%eax
  801218:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80121b:	eb 20                	jmp    80123d <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80121d:	8b 45 08             	mov    0x8(%ebp),%eax
  801220:	8a 00                	mov    (%eax),%al
  801222:	3c 40                	cmp    $0x40,%al
  801224:	7e 39                	jle    80125f <strtol+0x126>
  801226:	8b 45 08             	mov    0x8(%ebp),%eax
  801229:	8a 00                	mov    (%eax),%al
  80122b:	3c 5a                	cmp    $0x5a,%al
  80122d:	7f 30                	jg     80125f <strtol+0x126>
			dig = *s - 'A' + 10;
  80122f:	8b 45 08             	mov    0x8(%ebp),%eax
  801232:	8a 00                	mov    (%eax),%al
  801234:	0f be c0             	movsbl %al,%eax
  801237:	83 e8 37             	sub    $0x37,%eax
  80123a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80123d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801240:	3b 45 10             	cmp    0x10(%ebp),%eax
  801243:	7d 19                	jge    80125e <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801245:	ff 45 08             	incl   0x8(%ebp)
  801248:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80124b:	0f af 45 10          	imul   0x10(%ebp),%eax
  80124f:	89 c2                	mov    %eax,%edx
  801251:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801254:	01 d0                	add    %edx,%eax
  801256:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801259:	e9 7b ff ff ff       	jmp    8011d9 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80125e:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80125f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801263:	74 08                	je     80126d <strtol+0x134>
		*endptr = (char *) s;
  801265:	8b 45 0c             	mov    0xc(%ebp),%eax
  801268:	8b 55 08             	mov    0x8(%ebp),%edx
  80126b:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80126d:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801271:	74 07                	je     80127a <strtol+0x141>
  801273:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801276:	f7 d8                	neg    %eax
  801278:	eb 03                	jmp    80127d <strtol+0x144>
  80127a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80127d:	c9                   	leave  
  80127e:	c3                   	ret    

0080127f <ltostr>:

void
ltostr(long value, char *str)
{
  80127f:	55                   	push   %ebp
  801280:	89 e5                	mov    %esp,%ebp
  801282:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801285:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80128c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801293:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801297:	79 13                	jns    8012ac <ltostr+0x2d>
	{
		neg = 1;
  801299:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a3:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012a6:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012a9:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8012af:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012b4:	99                   	cltd   
  8012b5:	f7 f9                	idiv   %ecx
  8012b7:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012ba:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012bd:	8d 50 01             	lea    0x1(%eax),%edx
  8012c0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012c3:	89 c2                	mov    %eax,%edx
  8012c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c8:	01 d0                	add    %edx,%eax
  8012ca:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012cd:	83 c2 30             	add    $0x30,%edx
  8012d0:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012d2:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012d5:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012da:	f7 e9                	imul   %ecx
  8012dc:	c1 fa 02             	sar    $0x2,%edx
  8012df:	89 c8                	mov    %ecx,%eax
  8012e1:	c1 f8 1f             	sar    $0x1f,%eax
  8012e4:	29 c2                	sub    %eax,%edx
  8012e6:	89 d0                	mov    %edx,%eax
  8012e8:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8012eb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012ef:	75 bb                	jne    8012ac <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8012f1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012f8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012fb:	48                   	dec    %eax
  8012fc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8012ff:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801303:	74 3d                	je     801342 <ltostr+0xc3>
		start = 1 ;
  801305:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80130c:	eb 34                	jmp    801342 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80130e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801311:	8b 45 0c             	mov    0xc(%ebp),%eax
  801314:	01 d0                	add    %edx,%eax
  801316:	8a 00                	mov    (%eax),%al
  801318:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80131b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80131e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801321:	01 c2                	add    %eax,%edx
  801323:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801326:	8b 45 0c             	mov    0xc(%ebp),%eax
  801329:	01 c8                	add    %ecx,%eax
  80132b:	8a 00                	mov    (%eax),%al
  80132d:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80132f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801332:	8b 45 0c             	mov    0xc(%ebp),%eax
  801335:	01 c2                	add    %eax,%edx
  801337:	8a 45 eb             	mov    -0x15(%ebp),%al
  80133a:	88 02                	mov    %al,(%edx)
		start++ ;
  80133c:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80133f:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801342:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801345:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801348:	7c c4                	jl     80130e <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80134a:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80134d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801350:	01 d0                	add    %edx,%eax
  801352:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801355:	90                   	nop
  801356:	c9                   	leave  
  801357:	c3                   	ret    

00801358 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801358:	55                   	push   %ebp
  801359:	89 e5                	mov    %esp,%ebp
  80135b:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80135e:	ff 75 08             	pushl  0x8(%ebp)
  801361:	e8 c4 f9 ff ff       	call   800d2a <strlen>
  801366:	83 c4 04             	add    $0x4,%esp
  801369:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80136c:	ff 75 0c             	pushl  0xc(%ebp)
  80136f:	e8 b6 f9 ff ff       	call   800d2a <strlen>
  801374:	83 c4 04             	add    $0x4,%esp
  801377:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80137a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801381:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801388:	eb 17                	jmp    8013a1 <strcconcat+0x49>
		final[s] = str1[s] ;
  80138a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80138d:	8b 45 10             	mov    0x10(%ebp),%eax
  801390:	01 c2                	add    %eax,%edx
  801392:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801395:	8b 45 08             	mov    0x8(%ebp),%eax
  801398:	01 c8                	add    %ecx,%eax
  80139a:	8a 00                	mov    (%eax),%al
  80139c:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80139e:	ff 45 fc             	incl   -0x4(%ebp)
  8013a1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013a4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013a7:	7c e1                	jl     80138a <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013a9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013b0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013b7:	eb 1f                	jmp    8013d8 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013b9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013bc:	8d 50 01             	lea    0x1(%eax),%edx
  8013bf:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013c2:	89 c2                	mov    %eax,%edx
  8013c4:	8b 45 10             	mov    0x10(%ebp),%eax
  8013c7:	01 c2                	add    %eax,%edx
  8013c9:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013cf:	01 c8                	add    %ecx,%eax
  8013d1:	8a 00                	mov    (%eax),%al
  8013d3:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013d5:	ff 45 f8             	incl   -0x8(%ebp)
  8013d8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013db:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013de:	7c d9                	jl     8013b9 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8013e0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8013e6:	01 d0                	add    %edx,%eax
  8013e8:	c6 00 00             	movb   $0x0,(%eax)
}
  8013eb:	90                   	nop
  8013ec:	c9                   	leave  
  8013ed:	c3                   	ret    

008013ee <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8013ee:	55                   	push   %ebp
  8013ef:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8013f1:	8b 45 14             	mov    0x14(%ebp),%eax
  8013f4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013fa:	8b 45 14             	mov    0x14(%ebp),%eax
  8013fd:	8b 00                	mov    (%eax),%eax
  8013ff:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801406:	8b 45 10             	mov    0x10(%ebp),%eax
  801409:	01 d0                	add    %edx,%eax
  80140b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801411:	eb 0c                	jmp    80141f <strsplit+0x31>
			*string++ = 0;
  801413:	8b 45 08             	mov    0x8(%ebp),%eax
  801416:	8d 50 01             	lea    0x1(%eax),%edx
  801419:	89 55 08             	mov    %edx,0x8(%ebp)
  80141c:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80141f:	8b 45 08             	mov    0x8(%ebp),%eax
  801422:	8a 00                	mov    (%eax),%al
  801424:	84 c0                	test   %al,%al
  801426:	74 18                	je     801440 <strsplit+0x52>
  801428:	8b 45 08             	mov    0x8(%ebp),%eax
  80142b:	8a 00                	mov    (%eax),%al
  80142d:	0f be c0             	movsbl %al,%eax
  801430:	50                   	push   %eax
  801431:	ff 75 0c             	pushl  0xc(%ebp)
  801434:	e8 83 fa ff ff       	call   800ebc <strchr>
  801439:	83 c4 08             	add    $0x8,%esp
  80143c:	85 c0                	test   %eax,%eax
  80143e:	75 d3                	jne    801413 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801440:	8b 45 08             	mov    0x8(%ebp),%eax
  801443:	8a 00                	mov    (%eax),%al
  801445:	84 c0                	test   %al,%al
  801447:	74 5a                	je     8014a3 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801449:	8b 45 14             	mov    0x14(%ebp),%eax
  80144c:	8b 00                	mov    (%eax),%eax
  80144e:	83 f8 0f             	cmp    $0xf,%eax
  801451:	75 07                	jne    80145a <strsplit+0x6c>
		{
			return 0;
  801453:	b8 00 00 00 00       	mov    $0x0,%eax
  801458:	eb 66                	jmp    8014c0 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80145a:	8b 45 14             	mov    0x14(%ebp),%eax
  80145d:	8b 00                	mov    (%eax),%eax
  80145f:	8d 48 01             	lea    0x1(%eax),%ecx
  801462:	8b 55 14             	mov    0x14(%ebp),%edx
  801465:	89 0a                	mov    %ecx,(%edx)
  801467:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80146e:	8b 45 10             	mov    0x10(%ebp),%eax
  801471:	01 c2                	add    %eax,%edx
  801473:	8b 45 08             	mov    0x8(%ebp),%eax
  801476:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801478:	eb 03                	jmp    80147d <strsplit+0x8f>
			string++;
  80147a:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80147d:	8b 45 08             	mov    0x8(%ebp),%eax
  801480:	8a 00                	mov    (%eax),%al
  801482:	84 c0                	test   %al,%al
  801484:	74 8b                	je     801411 <strsplit+0x23>
  801486:	8b 45 08             	mov    0x8(%ebp),%eax
  801489:	8a 00                	mov    (%eax),%al
  80148b:	0f be c0             	movsbl %al,%eax
  80148e:	50                   	push   %eax
  80148f:	ff 75 0c             	pushl  0xc(%ebp)
  801492:	e8 25 fa ff ff       	call   800ebc <strchr>
  801497:	83 c4 08             	add    $0x8,%esp
  80149a:	85 c0                	test   %eax,%eax
  80149c:	74 dc                	je     80147a <strsplit+0x8c>
			string++;
	}
  80149e:	e9 6e ff ff ff       	jmp    801411 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014a3:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014a4:	8b 45 14             	mov    0x14(%ebp),%eax
  8014a7:	8b 00                	mov    (%eax),%eax
  8014a9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8014b3:	01 d0                	add    %edx,%eax
  8014b5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014bb:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014c0:	c9                   	leave  
  8014c1:	c3                   	ret    

008014c2 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014c2:	55                   	push   %ebp
  8014c3:	89 e5                	mov    %esp,%ebp
  8014c5:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014cb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014ce:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014d5:	eb 4a                	jmp    801521 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014d7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014da:	8b 45 08             	mov    0x8(%ebp),%eax
  8014dd:	01 c2                	add    %eax,%edx
  8014df:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e5:	01 c8                	add    %ecx,%eax
  8014e7:	8a 00                	mov    (%eax),%al
  8014e9:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8014eb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f1:	01 d0                	add    %edx,%eax
  8014f3:	8a 00                	mov    (%eax),%al
  8014f5:	3c 40                	cmp    $0x40,%al
  8014f7:	7e 25                	jle    80151e <str2lower+0x5c>
  8014f9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ff:	01 d0                	add    %edx,%eax
  801501:	8a 00                	mov    (%eax),%al
  801503:	3c 5a                	cmp    $0x5a,%al
  801505:	7f 17                	jg     80151e <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801507:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80150a:	8b 45 08             	mov    0x8(%ebp),%eax
  80150d:	01 d0                	add    %edx,%eax
  80150f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801512:	8b 55 08             	mov    0x8(%ebp),%edx
  801515:	01 ca                	add    %ecx,%edx
  801517:	8a 12                	mov    (%edx),%dl
  801519:	83 c2 20             	add    $0x20,%edx
  80151c:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80151e:	ff 45 fc             	incl   -0x4(%ebp)
  801521:	ff 75 0c             	pushl  0xc(%ebp)
  801524:	e8 01 f8 ff ff       	call   800d2a <strlen>
  801529:	83 c4 04             	add    $0x4,%esp
  80152c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80152f:	7f a6                	jg     8014d7 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801531:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801534:	c9                   	leave  
  801535:	c3                   	ret    

00801536 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801536:	55                   	push   %ebp
  801537:	89 e5                	mov    %esp,%ebp
  801539:	57                   	push   %edi
  80153a:	56                   	push   %esi
  80153b:	53                   	push   %ebx
  80153c:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80153f:	8b 45 08             	mov    0x8(%ebp),%eax
  801542:	8b 55 0c             	mov    0xc(%ebp),%edx
  801545:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801548:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80154b:	8b 7d 18             	mov    0x18(%ebp),%edi
  80154e:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801551:	cd 30                	int    $0x30
  801553:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801556:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801559:	83 c4 10             	add    $0x10,%esp
  80155c:	5b                   	pop    %ebx
  80155d:	5e                   	pop    %esi
  80155e:	5f                   	pop    %edi
  80155f:	5d                   	pop    %ebp
  801560:	c3                   	ret    

00801561 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801561:	55                   	push   %ebp
  801562:	89 e5                	mov    %esp,%ebp
  801564:	83 ec 04             	sub    $0x4,%esp
  801567:	8b 45 10             	mov    0x10(%ebp),%eax
  80156a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80156d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801570:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801574:	8b 45 08             	mov    0x8(%ebp),%eax
  801577:	6a 00                	push   $0x0
  801579:	51                   	push   %ecx
  80157a:	52                   	push   %edx
  80157b:	ff 75 0c             	pushl  0xc(%ebp)
  80157e:	50                   	push   %eax
  80157f:	6a 00                	push   $0x0
  801581:	e8 b0 ff ff ff       	call   801536 <syscall>
  801586:	83 c4 18             	add    $0x18,%esp
}
  801589:	90                   	nop
  80158a:	c9                   	leave  
  80158b:	c3                   	ret    

0080158c <sys_cgetc>:

int
sys_cgetc(void)
{
  80158c:	55                   	push   %ebp
  80158d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80158f:	6a 00                	push   $0x0
  801591:	6a 00                	push   $0x0
  801593:	6a 00                	push   $0x0
  801595:	6a 00                	push   $0x0
  801597:	6a 00                	push   $0x0
  801599:	6a 02                	push   $0x2
  80159b:	e8 96 ff ff ff       	call   801536 <syscall>
  8015a0:	83 c4 18             	add    $0x18,%esp
}
  8015a3:	c9                   	leave  
  8015a4:	c3                   	ret    

008015a5 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8015a5:	55                   	push   %ebp
  8015a6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8015a8:	6a 00                	push   $0x0
  8015aa:	6a 00                	push   $0x0
  8015ac:	6a 00                	push   $0x0
  8015ae:	6a 00                	push   $0x0
  8015b0:	6a 00                	push   $0x0
  8015b2:	6a 03                	push   $0x3
  8015b4:	e8 7d ff ff ff       	call   801536 <syscall>
  8015b9:	83 c4 18             	add    $0x18,%esp
}
  8015bc:	90                   	nop
  8015bd:	c9                   	leave  
  8015be:	c3                   	ret    

008015bf <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8015bf:	55                   	push   %ebp
  8015c0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8015c2:	6a 00                	push   $0x0
  8015c4:	6a 00                	push   $0x0
  8015c6:	6a 00                	push   $0x0
  8015c8:	6a 00                	push   $0x0
  8015ca:	6a 00                	push   $0x0
  8015cc:	6a 04                	push   $0x4
  8015ce:	e8 63 ff ff ff       	call   801536 <syscall>
  8015d3:	83 c4 18             	add    $0x18,%esp
}
  8015d6:	90                   	nop
  8015d7:	c9                   	leave  
  8015d8:	c3                   	ret    

008015d9 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8015d9:	55                   	push   %ebp
  8015da:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8015dc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015df:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e2:	6a 00                	push   $0x0
  8015e4:	6a 00                	push   $0x0
  8015e6:	6a 00                	push   $0x0
  8015e8:	52                   	push   %edx
  8015e9:	50                   	push   %eax
  8015ea:	6a 08                	push   $0x8
  8015ec:	e8 45 ff ff ff       	call   801536 <syscall>
  8015f1:	83 c4 18             	add    $0x18,%esp
}
  8015f4:	c9                   	leave  
  8015f5:	c3                   	ret    

008015f6 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8015f6:	55                   	push   %ebp
  8015f7:	89 e5                	mov    %esp,%ebp
  8015f9:	56                   	push   %esi
  8015fa:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8015fb:	8b 75 18             	mov    0x18(%ebp),%esi
  8015fe:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801601:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801604:	8b 55 0c             	mov    0xc(%ebp),%edx
  801607:	8b 45 08             	mov    0x8(%ebp),%eax
  80160a:	56                   	push   %esi
  80160b:	53                   	push   %ebx
  80160c:	51                   	push   %ecx
  80160d:	52                   	push   %edx
  80160e:	50                   	push   %eax
  80160f:	6a 09                	push   $0x9
  801611:	e8 20 ff ff ff       	call   801536 <syscall>
  801616:	83 c4 18             	add    $0x18,%esp
}
  801619:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80161c:	5b                   	pop    %ebx
  80161d:	5e                   	pop    %esi
  80161e:	5d                   	pop    %ebp
  80161f:	c3                   	ret    

00801620 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801620:	55                   	push   %ebp
  801621:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801623:	6a 00                	push   $0x0
  801625:	6a 00                	push   $0x0
  801627:	6a 00                	push   $0x0
  801629:	6a 00                	push   $0x0
  80162b:	ff 75 08             	pushl  0x8(%ebp)
  80162e:	6a 0a                	push   $0xa
  801630:	e8 01 ff ff ff       	call   801536 <syscall>
  801635:	83 c4 18             	add    $0x18,%esp
}
  801638:	c9                   	leave  
  801639:	c3                   	ret    

0080163a <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80163a:	55                   	push   %ebp
  80163b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80163d:	6a 00                	push   $0x0
  80163f:	6a 00                	push   $0x0
  801641:	6a 00                	push   $0x0
  801643:	ff 75 0c             	pushl  0xc(%ebp)
  801646:	ff 75 08             	pushl  0x8(%ebp)
  801649:	6a 0b                	push   $0xb
  80164b:	e8 e6 fe ff ff       	call   801536 <syscall>
  801650:	83 c4 18             	add    $0x18,%esp
}
  801653:	c9                   	leave  
  801654:	c3                   	ret    

00801655 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801655:	55                   	push   %ebp
  801656:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801658:	6a 00                	push   $0x0
  80165a:	6a 00                	push   $0x0
  80165c:	6a 00                	push   $0x0
  80165e:	6a 00                	push   $0x0
  801660:	6a 00                	push   $0x0
  801662:	6a 0c                	push   $0xc
  801664:	e8 cd fe ff ff       	call   801536 <syscall>
  801669:	83 c4 18             	add    $0x18,%esp
}
  80166c:	c9                   	leave  
  80166d:	c3                   	ret    

0080166e <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80166e:	55                   	push   %ebp
  80166f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801671:	6a 00                	push   $0x0
  801673:	6a 00                	push   $0x0
  801675:	6a 00                	push   $0x0
  801677:	6a 00                	push   $0x0
  801679:	6a 00                	push   $0x0
  80167b:	6a 0d                	push   $0xd
  80167d:	e8 b4 fe ff ff       	call   801536 <syscall>
  801682:	83 c4 18             	add    $0x18,%esp
}
  801685:	c9                   	leave  
  801686:	c3                   	ret    

00801687 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801687:	55                   	push   %ebp
  801688:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80168a:	6a 00                	push   $0x0
  80168c:	6a 00                	push   $0x0
  80168e:	6a 00                	push   $0x0
  801690:	6a 00                	push   $0x0
  801692:	6a 00                	push   $0x0
  801694:	6a 0e                	push   $0xe
  801696:	e8 9b fe ff ff       	call   801536 <syscall>
  80169b:	83 c4 18             	add    $0x18,%esp
}
  80169e:	c9                   	leave  
  80169f:	c3                   	ret    

008016a0 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8016a0:	55                   	push   %ebp
  8016a1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8016a3:	6a 00                	push   $0x0
  8016a5:	6a 00                	push   $0x0
  8016a7:	6a 00                	push   $0x0
  8016a9:	6a 00                	push   $0x0
  8016ab:	6a 00                	push   $0x0
  8016ad:	6a 0f                	push   $0xf
  8016af:	e8 82 fe ff ff       	call   801536 <syscall>
  8016b4:	83 c4 18             	add    $0x18,%esp
}
  8016b7:	c9                   	leave  
  8016b8:	c3                   	ret    

008016b9 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8016b9:	55                   	push   %ebp
  8016ba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8016bc:	6a 00                	push   $0x0
  8016be:	6a 00                	push   $0x0
  8016c0:	6a 00                	push   $0x0
  8016c2:	6a 00                	push   $0x0
  8016c4:	ff 75 08             	pushl  0x8(%ebp)
  8016c7:	6a 10                	push   $0x10
  8016c9:	e8 68 fe ff ff       	call   801536 <syscall>
  8016ce:	83 c4 18             	add    $0x18,%esp
}
  8016d1:	c9                   	leave  
  8016d2:	c3                   	ret    

008016d3 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8016d3:	55                   	push   %ebp
  8016d4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8016d6:	6a 00                	push   $0x0
  8016d8:	6a 00                	push   $0x0
  8016da:	6a 00                	push   $0x0
  8016dc:	6a 00                	push   $0x0
  8016de:	6a 00                	push   $0x0
  8016e0:	6a 11                	push   $0x11
  8016e2:	e8 4f fe ff ff       	call   801536 <syscall>
  8016e7:	83 c4 18             	add    $0x18,%esp
}
  8016ea:	90                   	nop
  8016eb:	c9                   	leave  
  8016ec:	c3                   	ret    

008016ed <sys_cputc>:

void
sys_cputc(const char c)
{
  8016ed:	55                   	push   %ebp
  8016ee:	89 e5                	mov    %esp,%ebp
  8016f0:	83 ec 04             	sub    $0x4,%esp
  8016f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8016f9:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016fd:	6a 00                	push   $0x0
  8016ff:	6a 00                	push   $0x0
  801701:	6a 00                	push   $0x0
  801703:	6a 00                	push   $0x0
  801705:	50                   	push   %eax
  801706:	6a 01                	push   $0x1
  801708:	e8 29 fe ff ff       	call   801536 <syscall>
  80170d:	83 c4 18             	add    $0x18,%esp
}
  801710:	90                   	nop
  801711:	c9                   	leave  
  801712:	c3                   	ret    

00801713 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801713:	55                   	push   %ebp
  801714:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801716:	6a 00                	push   $0x0
  801718:	6a 00                	push   $0x0
  80171a:	6a 00                	push   $0x0
  80171c:	6a 00                	push   $0x0
  80171e:	6a 00                	push   $0x0
  801720:	6a 14                	push   $0x14
  801722:	e8 0f fe ff ff       	call   801536 <syscall>
  801727:	83 c4 18             	add    $0x18,%esp
}
  80172a:	90                   	nop
  80172b:	c9                   	leave  
  80172c:	c3                   	ret    

0080172d <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80172d:	55                   	push   %ebp
  80172e:	89 e5                	mov    %esp,%ebp
  801730:	83 ec 04             	sub    $0x4,%esp
  801733:	8b 45 10             	mov    0x10(%ebp),%eax
  801736:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801739:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80173c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801740:	8b 45 08             	mov    0x8(%ebp),%eax
  801743:	6a 00                	push   $0x0
  801745:	51                   	push   %ecx
  801746:	52                   	push   %edx
  801747:	ff 75 0c             	pushl  0xc(%ebp)
  80174a:	50                   	push   %eax
  80174b:	6a 15                	push   $0x15
  80174d:	e8 e4 fd ff ff       	call   801536 <syscall>
  801752:	83 c4 18             	add    $0x18,%esp
}
  801755:	c9                   	leave  
  801756:	c3                   	ret    

00801757 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801757:	55                   	push   %ebp
  801758:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80175a:	8b 55 10             	mov    0x10(%ebp),%edx
  80175d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801760:	6a 00                	push   $0x0
  801762:	6a 00                	push   $0x0
  801764:	52                   	push   %edx
  801765:	50                   	push   %eax
  801766:	ff 75 08             	pushl  0x8(%ebp)
  801769:	6a 16                	push   $0x16
  80176b:	e8 c6 fd ff ff       	call   801536 <syscall>
  801770:	83 c4 18             	add    $0x18,%esp
}
  801773:	c9                   	leave  
  801774:	c3                   	ret    

00801775 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801775:	55                   	push   %ebp
  801776:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801778:	8b 55 0c             	mov    0xc(%ebp),%edx
  80177b:	8b 45 08             	mov    0x8(%ebp),%eax
  80177e:	6a 00                	push   $0x0
  801780:	6a 00                	push   $0x0
  801782:	6a 00                	push   $0x0
  801784:	52                   	push   %edx
  801785:	50                   	push   %eax
  801786:	6a 17                	push   $0x17
  801788:	e8 a9 fd ff ff       	call   801536 <syscall>
  80178d:	83 c4 18             	add    $0x18,%esp
}
  801790:	c9                   	leave  
  801791:	c3                   	ret    

00801792 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801792:	55                   	push   %ebp
  801793:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801795:	8b 55 0c             	mov    0xc(%ebp),%edx
  801798:	8b 45 08             	mov    0x8(%ebp),%eax
  80179b:	6a 00                	push   $0x0
  80179d:	6a 00                	push   $0x0
  80179f:	6a 00                	push   $0x0
  8017a1:	52                   	push   %edx
  8017a2:	50                   	push   %eax
  8017a3:	6a 18                	push   $0x18
  8017a5:	e8 8c fd ff ff       	call   801536 <syscall>
  8017aa:	83 c4 18             	add    $0x18,%esp
}
  8017ad:	c9                   	leave  
  8017ae:	c3                   	ret    

008017af <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8017af:	55                   	push   %ebp
  8017b0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8017b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b5:	6a 00                	push   $0x0
  8017b7:	ff 75 14             	pushl  0x14(%ebp)
  8017ba:	ff 75 10             	pushl  0x10(%ebp)
  8017bd:	ff 75 0c             	pushl  0xc(%ebp)
  8017c0:	50                   	push   %eax
  8017c1:	6a 19                	push   $0x19
  8017c3:	e8 6e fd ff ff       	call   801536 <syscall>
  8017c8:	83 c4 18             	add    $0x18,%esp
}
  8017cb:	c9                   	leave  
  8017cc:	c3                   	ret    

008017cd <sys_run_env>:

void sys_run_env(int32 envId)
{
  8017cd:	55                   	push   %ebp
  8017ce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8017d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d3:	6a 00                	push   $0x0
  8017d5:	6a 00                	push   $0x0
  8017d7:	6a 00                	push   $0x0
  8017d9:	6a 00                	push   $0x0
  8017db:	50                   	push   %eax
  8017dc:	6a 1a                	push   $0x1a
  8017de:	e8 53 fd ff ff       	call   801536 <syscall>
  8017e3:	83 c4 18             	add    $0x18,%esp
}
  8017e6:	90                   	nop
  8017e7:	c9                   	leave  
  8017e8:	c3                   	ret    

008017e9 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8017e9:	55                   	push   %ebp
  8017ea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8017ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ef:	6a 00                	push   $0x0
  8017f1:	6a 00                	push   $0x0
  8017f3:	6a 00                	push   $0x0
  8017f5:	6a 00                	push   $0x0
  8017f7:	50                   	push   %eax
  8017f8:	6a 1b                	push   $0x1b
  8017fa:	e8 37 fd ff ff       	call   801536 <syscall>
  8017ff:	83 c4 18             	add    $0x18,%esp
}
  801802:	c9                   	leave  
  801803:	c3                   	ret    

00801804 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801804:	55                   	push   %ebp
  801805:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801807:	6a 00                	push   $0x0
  801809:	6a 00                	push   $0x0
  80180b:	6a 00                	push   $0x0
  80180d:	6a 00                	push   $0x0
  80180f:	6a 00                	push   $0x0
  801811:	6a 05                	push   $0x5
  801813:	e8 1e fd ff ff       	call   801536 <syscall>
  801818:	83 c4 18             	add    $0x18,%esp
}
  80181b:	c9                   	leave  
  80181c:	c3                   	ret    

0080181d <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80181d:	55                   	push   %ebp
  80181e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801820:	6a 00                	push   $0x0
  801822:	6a 00                	push   $0x0
  801824:	6a 00                	push   $0x0
  801826:	6a 00                	push   $0x0
  801828:	6a 00                	push   $0x0
  80182a:	6a 06                	push   $0x6
  80182c:	e8 05 fd ff ff       	call   801536 <syscall>
  801831:	83 c4 18             	add    $0x18,%esp
}
  801834:	c9                   	leave  
  801835:	c3                   	ret    

00801836 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801836:	55                   	push   %ebp
  801837:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801839:	6a 00                	push   $0x0
  80183b:	6a 00                	push   $0x0
  80183d:	6a 00                	push   $0x0
  80183f:	6a 00                	push   $0x0
  801841:	6a 00                	push   $0x0
  801843:	6a 07                	push   $0x7
  801845:	e8 ec fc ff ff       	call   801536 <syscall>
  80184a:	83 c4 18             	add    $0x18,%esp
}
  80184d:	c9                   	leave  
  80184e:	c3                   	ret    

0080184f <sys_exit_env>:


void sys_exit_env(void)
{
  80184f:	55                   	push   %ebp
  801850:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801852:	6a 00                	push   $0x0
  801854:	6a 00                	push   $0x0
  801856:	6a 00                	push   $0x0
  801858:	6a 00                	push   $0x0
  80185a:	6a 00                	push   $0x0
  80185c:	6a 1c                	push   $0x1c
  80185e:	e8 d3 fc ff ff       	call   801536 <syscall>
  801863:	83 c4 18             	add    $0x18,%esp
}
  801866:	90                   	nop
  801867:	c9                   	leave  
  801868:	c3                   	ret    

00801869 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801869:	55                   	push   %ebp
  80186a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80186c:	6a 00                	push   $0x0
  80186e:	6a 00                	push   $0x0
  801870:	ff 75 10             	pushl  0x10(%ebp)
  801873:	ff 75 0c             	pushl  0xc(%ebp)
  801876:	ff 75 08             	pushl  0x8(%ebp)
  801879:	6a 13                	push   $0x13
  80187b:	e8 b6 fc ff ff       	call   801536 <syscall>
  801880:	83 c4 18             	add    $0x18,%esp
	return ;
  801883:	90                   	nop
}
  801884:	c9                   	leave  
  801885:	c3                   	ret    

00801886 <sys_rcr2>:
uint32 sys_rcr2()
{
  801886:	55                   	push   %ebp
  801887:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801889:	6a 00                	push   $0x0
  80188b:	6a 00                	push   $0x0
  80188d:	6a 00                	push   $0x0
  80188f:	6a 00                	push   $0x0
  801891:	6a 00                	push   $0x0
  801893:	6a 1e                	push   $0x1e
  801895:	e8 9c fc ff ff       	call   801536 <syscall>
  80189a:	83 c4 18             	add    $0x18,%esp
}
  80189d:	c9                   	leave  
  80189e:	c3                   	ret    

0080189f <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80189f:	55                   	push   %ebp
  8018a0:	89 e5                	mov    %esp,%ebp
  8018a2:	83 ec 04             	sub    $0x4,%esp
  8018a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8018ab:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8018af:	6a 00                	push   $0x0
  8018b1:	6a 00                	push   $0x0
  8018b3:	6a 00                	push   $0x0
  8018b5:	6a 00                	push   $0x0
  8018b7:	50                   	push   %eax
  8018b8:	6a 1f                	push   $0x1f
  8018ba:	e8 77 fc ff ff       	call   801536 <syscall>
  8018bf:	83 c4 18             	add    $0x18,%esp
	return ;
  8018c2:	90                   	nop
}
  8018c3:	c9                   	leave  
  8018c4:	c3                   	ret    

008018c5 <rsttst>:
void rsttst()
{
  8018c5:	55                   	push   %ebp
  8018c6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8018c8:	6a 00                	push   $0x0
  8018ca:	6a 00                	push   $0x0
  8018cc:	6a 00                	push   $0x0
  8018ce:	6a 00                	push   $0x0
  8018d0:	6a 00                	push   $0x0
  8018d2:	6a 21                	push   $0x21
  8018d4:	e8 5d fc ff ff       	call   801536 <syscall>
  8018d9:	83 c4 18             	add    $0x18,%esp
	return ;
  8018dc:	90                   	nop
}
  8018dd:	c9                   	leave  
  8018de:	c3                   	ret    

008018df <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8018df:	55                   	push   %ebp
  8018e0:	89 e5                	mov    %esp,%ebp
  8018e2:	83 ec 04             	sub    $0x4,%esp
  8018e5:	8b 45 14             	mov    0x14(%ebp),%eax
  8018e8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8018eb:	8b 55 18             	mov    0x18(%ebp),%edx
  8018ee:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018f2:	52                   	push   %edx
  8018f3:	50                   	push   %eax
  8018f4:	ff 75 10             	pushl  0x10(%ebp)
  8018f7:	ff 75 0c             	pushl  0xc(%ebp)
  8018fa:	ff 75 08             	pushl  0x8(%ebp)
  8018fd:	6a 20                	push   $0x20
  8018ff:	e8 32 fc ff ff       	call   801536 <syscall>
  801904:	83 c4 18             	add    $0x18,%esp
	return ;
  801907:	90                   	nop
}
  801908:	c9                   	leave  
  801909:	c3                   	ret    

0080190a <chktst>:
void chktst(uint32 n)
{
  80190a:	55                   	push   %ebp
  80190b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80190d:	6a 00                	push   $0x0
  80190f:	6a 00                	push   $0x0
  801911:	6a 00                	push   $0x0
  801913:	6a 00                	push   $0x0
  801915:	ff 75 08             	pushl  0x8(%ebp)
  801918:	6a 22                	push   $0x22
  80191a:	e8 17 fc ff ff       	call   801536 <syscall>
  80191f:	83 c4 18             	add    $0x18,%esp
	return ;
  801922:	90                   	nop
}
  801923:	c9                   	leave  
  801924:	c3                   	ret    

00801925 <inctst>:

void inctst()
{
  801925:	55                   	push   %ebp
  801926:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801928:	6a 00                	push   $0x0
  80192a:	6a 00                	push   $0x0
  80192c:	6a 00                	push   $0x0
  80192e:	6a 00                	push   $0x0
  801930:	6a 00                	push   $0x0
  801932:	6a 23                	push   $0x23
  801934:	e8 fd fb ff ff       	call   801536 <syscall>
  801939:	83 c4 18             	add    $0x18,%esp
	return ;
  80193c:	90                   	nop
}
  80193d:	c9                   	leave  
  80193e:	c3                   	ret    

0080193f <gettst>:
uint32 gettst()
{
  80193f:	55                   	push   %ebp
  801940:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801942:	6a 00                	push   $0x0
  801944:	6a 00                	push   $0x0
  801946:	6a 00                	push   $0x0
  801948:	6a 00                	push   $0x0
  80194a:	6a 00                	push   $0x0
  80194c:	6a 24                	push   $0x24
  80194e:	e8 e3 fb ff ff       	call   801536 <syscall>
  801953:	83 c4 18             	add    $0x18,%esp
}
  801956:	c9                   	leave  
  801957:	c3                   	ret    

00801958 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801958:	55                   	push   %ebp
  801959:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80195b:	6a 00                	push   $0x0
  80195d:	6a 00                	push   $0x0
  80195f:	6a 00                	push   $0x0
  801961:	6a 00                	push   $0x0
  801963:	6a 00                	push   $0x0
  801965:	6a 25                	push   $0x25
  801967:	e8 ca fb ff ff       	call   801536 <syscall>
  80196c:	83 c4 18             	add    $0x18,%esp
  80196f:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801974:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801979:	c9                   	leave  
  80197a:	c3                   	ret    

0080197b <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80197b:	55                   	push   %ebp
  80197c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80197e:	8b 45 08             	mov    0x8(%ebp),%eax
  801981:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801986:	6a 00                	push   $0x0
  801988:	6a 00                	push   $0x0
  80198a:	6a 00                	push   $0x0
  80198c:	6a 00                	push   $0x0
  80198e:	ff 75 08             	pushl  0x8(%ebp)
  801991:	6a 26                	push   $0x26
  801993:	e8 9e fb ff ff       	call   801536 <syscall>
  801998:	83 c4 18             	add    $0x18,%esp
	return ;
  80199b:	90                   	nop
}
  80199c:	c9                   	leave  
  80199d:	c3                   	ret    

0080199e <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80199e:	55                   	push   %ebp
  80199f:	89 e5                	mov    %esp,%ebp
  8019a1:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8019a2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8019a5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8019a8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ae:	6a 00                	push   $0x0
  8019b0:	53                   	push   %ebx
  8019b1:	51                   	push   %ecx
  8019b2:	52                   	push   %edx
  8019b3:	50                   	push   %eax
  8019b4:	6a 27                	push   $0x27
  8019b6:	e8 7b fb ff ff       	call   801536 <syscall>
  8019bb:	83 c4 18             	add    $0x18,%esp
}
  8019be:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8019c1:	c9                   	leave  
  8019c2:	c3                   	ret    

008019c3 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8019c3:	55                   	push   %ebp
  8019c4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8019c6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8019cc:	6a 00                	push   $0x0
  8019ce:	6a 00                	push   $0x0
  8019d0:	6a 00                	push   $0x0
  8019d2:	52                   	push   %edx
  8019d3:	50                   	push   %eax
  8019d4:	6a 28                	push   $0x28
  8019d6:	e8 5b fb ff ff       	call   801536 <syscall>
  8019db:	83 c4 18             	add    $0x18,%esp
}
  8019de:	c9                   	leave  
  8019df:	c3                   	ret    

008019e0 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8019e0:	55                   	push   %ebp
  8019e1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8019e3:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8019e6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ec:	6a 00                	push   $0x0
  8019ee:	51                   	push   %ecx
  8019ef:	ff 75 10             	pushl  0x10(%ebp)
  8019f2:	52                   	push   %edx
  8019f3:	50                   	push   %eax
  8019f4:	6a 29                	push   $0x29
  8019f6:	e8 3b fb ff ff       	call   801536 <syscall>
  8019fb:	83 c4 18             	add    $0x18,%esp
}
  8019fe:	c9                   	leave  
  8019ff:	c3                   	ret    

00801a00 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801a00:	55                   	push   %ebp
  801a01:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801a03:	6a 00                	push   $0x0
  801a05:	6a 00                	push   $0x0
  801a07:	ff 75 10             	pushl  0x10(%ebp)
  801a0a:	ff 75 0c             	pushl  0xc(%ebp)
  801a0d:	ff 75 08             	pushl  0x8(%ebp)
  801a10:	6a 12                	push   $0x12
  801a12:	e8 1f fb ff ff       	call   801536 <syscall>
  801a17:	83 c4 18             	add    $0x18,%esp
	return ;
  801a1a:	90                   	nop
}
  801a1b:	c9                   	leave  
  801a1c:	c3                   	ret    

00801a1d <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a1d:	55                   	push   %ebp
  801a1e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a20:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a23:	8b 45 08             	mov    0x8(%ebp),%eax
  801a26:	6a 00                	push   $0x0
  801a28:	6a 00                	push   $0x0
  801a2a:	6a 00                	push   $0x0
  801a2c:	52                   	push   %edx
  801a2d:	50                   	push   %eax
  801a2e:	6a 2a                	push   $0x2a
  801a30:	e8 01 fb ff ff       	call   801536 <syscall>
  801a35:	83 c4 18             	add    $0x18,%esp
	return;
  801a38:	90                   	nop
}
  801a39:	c9                   	leave  
  801a3a:	c3                   	ret    

00801a3b <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a3b:	55                   	push   %ebp
  801a3c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a3e:	6a 00                	push   $0x0
  801a40:	6a 00                	push   $0x0
  801a42:	6a 00                	push   $0x0
  801a44:	6a 00                	push   $0x0
  801a46:	6a 00                	push   $0x0
  801a48:	6a 2b                	push   $0x2b
  801a4a:	e8 e7 fa ff ff       	call   801536 <syscall>
  801a4f:	83 c4 18             	add    $0x18,%esp
}
  801a52:	c9                   	leave  
  801a53:	c3                   	ret    

00801a54 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a54:	55                   	push   %ebp
  801a55:	89 e5                	mov    %esp,%ebp
  801a57:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a5a:	83 ec 04             	sub    $0x4,%esp
  801a5d:	68 7b 25 80 00       	push   $0x80257b
  801a62:	68 0a 01 00 00       	push   $0x10a
  801a67:	68 8b 25 80 00       	push   $0x80258b
  801a6c:	e8 7a 00 00 00       	call   801aeb <_panic>

00801a71 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a71:	55                   	push   %ebp
  801a72:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a74:	6a 00                	push   $0x0
  801a76:	6a 00                	push   $0x0
  801a78:	6a 00                	push   $0x0
  801a7a:	ff 75 0c             	pushl  0xc(%ebp)
  801a7d:	ff 75 08             	pushl  0x8(%ebp)
  801a80:	6a 33                	push   $0x33
  801a82:	e8 af fa ff ff       	call   801536 <syscall>
  801a87:	83 c4 18             	add    $0x18,%esp
	return;
  801a8a:	90                   	nop
}
  801a8b:	c9                   	leave  
  801a8c:	c3                   	ret    

00801a8d <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a8d:	55                   	push   %ebp
  801a8e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801a90:	6a 00                	push   $0x0
  801a92:	6a 00                	push   $0x0
  801a94:	6a 00                	push   $0x0
  801a96:	ff 75 0c             	pushl  0xc(%ebp)
  801a99:	ff 75 08             	pushl  0x8(%ebp)
  801a9c:	6a 34                	push   $0x34
  801a9e:	e8 93 fa ff ff       	call   801536 <syscall>
  801aa3:	83 c4 18             	add    $0x18,%esp
	return ;
  801aa6:	90                   	nop
}
  801aa7:	c9                   	leave  
  801aa8:	c3                   	ret    

00801aa9 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  801aa9:	55                   	push   %ebp
  801aaa:	89 e5                	mov    %esp,%ebp
  801aac:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  801aaf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab2:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  801ab5:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  801ab9:	83 ec 0c             	sub    $0xc,%esp
  801abc:	50                   	push   %eax
  801abd:	e8 2b fc ff ff       	call   8016ed <sys_cputc>
  801ac2:	83 c4 10             	add    $0x10,%esp
}
  801ac5:	90                   	nop
  801ac6:	c9                   	leave  
  801ac7:	c3                   	ret    

00801ac8 <getchar>:


int
getchar(void)
{
  801ac8:	55                   	push   %ebp
  801ac9:	89 e5                	mov    %esp,%ebp
  801acb:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  801ace:	e8 b9 fa ff ff       	call   80158c <sys_cgetc>
  801ad3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ad6:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ada:	74 f2                	je     801ace <getchar+0x6>
	return c;
  801adc:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801adf:	c9                   	leave  
  801ae0:	c3                   	ret    

00801ae1 <iscons>:

int iscons(int fdnum)
{
  801ae1:	55                   	push   %ebp
  801ae2:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  801ae4:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801ae9:	5d                   	pop    %ebp
  801aea:	c3                   	ret    

00801aeb <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801aeb:	55                   	push   %ebp
  801aec:	89 e5                	mov    %esp,%ebp
  801aee:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801af1:	8d 45 10             	lea    0x10(%ebp),%eax
  801af4:	83 c0 04             	add    $0x4,%eax
  801af7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801afa:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801aff:	85 c0                	test   %eax,%eax
  801b01:	74 16                	je     801b19 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801b03:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801b08:	83 ec 08             	sub    $0x8,%esp
  801b0b:	50                   	push   %eax
  801b0c:	68 9c 25 80 00       	push   $0x80259c
  801b11:	e8 33 e9 ff ff       	call   800449 <cprintf>
  801b16:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801b19:	a1 04 30 80 00       	mov    0x803004,%eax
  801b1e:	83 ec 0c             	sub    $0xc,%esp
  801b21:	ff 75 0c             	pushl  0xc(%ebp)
  801b24:	ff 75 08             	pushl  0x8(%ebp)
  801b27:	50                   	push   %eax
  801b28:	68 a4 25 80 00       	push   $0x8025a4
  801b2d:	6a 74                	push   $0x74
  801b2f:	e8 42 e9 ff ff       	call   800476 <cprintf_colored>
  801b34:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801b37:	8b 45 10             	mov    0x10(%ebp),%eax
  801b3a:	83 ec 08             	sub    $0x8,%esp
  801b3d:	ff 75 f4             	pushl  -0xc(%ebp)
  801b40:	50                   	push   %eax
  801b41:	e8 94 e8 ff ff       	call   8003da <vcprintf>
  801b46:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801b49:	83 ec 08             	sub    $0x8,%esp
  801b4c:	6a 00                	push   $0x0
  801b4e:	68 cc 25 80 00       	push   $0x8025cc
  801b53:	e8 82 e8 ff ff       	call   8003da <vcprintf>
  801b58:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801b5b:	e8 fb e7 ff ff       	call   80035b <exit>

	// should not return here
	while (1) ;
  801b60:	eb fe                	jmp    801b60 <_panic+0x75>

00801b62 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801b62:	55                   	push   %ebp
  801b63:	89 e5                	mov    %esp,%ebp
  801b65:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801b68:	a1 20 30 80 00       	mov    0x803020,%eax
  801b6d:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801b73:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b76:	39 c2                	cmp    %eax,%edx
  801b78:	74 14                	je     801b8e <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801b7a:	83 ec 04             	sub    $0x4,%esp
  801b7d:	68 d0 25 80 00       	push   $0x8025d0
  801b82:	6a 26                	push   $0x26
  801b84:	68 1c 26 80 00       	push   $0x80261c
  801b89:	e8 5d ff ff ff       	call   801aeb <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801b8e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801b95:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b9c:	e9 c5 00 00 00       	jmp    801c66 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801ba1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ba4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bab:	8b 45 08             	mov    0x8(%ebp),%eax
  801bae:	01 d0                	add    %edx,%eax
  801bb0:	8b 00                	mov    (%eax),%eax
  801bb2:	85 c0                	test   %eax,%eax
  801bb4:	75 08                	jne    801bbe <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801bb6:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801bb9:	e9 a5 00 00 00       	jmp    801c63 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801bbe:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801bc5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801bcc:	eb 69                	jmp    801c37 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801bce:	a1 20 30 80 00       	mov    0x803020,%eax
  801bd3:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801bd9:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801bdc:	89 d0                	mov    %edx,%eax
  801bde:	01 c0                	add    %eax,%eax
  801be0:	01 d0                	add    %edx,%eax
  801be2:	c1 e0 03             	shl    $0x3,%eax
  801be5:	01 c8                	add    %ecx,%eax
  801be7:	8a 40 04             	mov    0x4(%eax),%al
  801bea:	84 c0                	test   %al,%al
  801bec:	75 46                	jne    801c34 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801bee:	a1 20 30 80 00       	mov    0x803020,%eax
  801bf3:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801bf9:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801bfc:	89 d0                	mov    %edx,%eax
  801bfe:	01 c0                	add    %eax,%eax
  801c00:	01 d0                	add    %edx,%eax
  801c02:	c1 e0 03             	shl    $0x3,%eax
  801c05:	01 c8                	add    %ecx,%eax
  801c07:	8b 00                	mov    (%eax),%eax
  801c09:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801c0c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c0f:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801c14:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801c16:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c19:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801c20:	8b 45 08             	mov    0x8(%ebp),%eax
  801c23:	01 c8                	add    %ecx,%eax
  801c25:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c27:	39 c2                	cmp    %eax,%edx
  801c29:	75 09                	jne    801c34 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801c2b:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801c32:	eb 15                	jmp    801c49 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c34:	ff 45 e8             	incl   -0x18(%ebp)
  801c37:	a1 20 30 80 00       	mov    0x803020,%eax
  801c3c:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801c42:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c45:	39 c2                	cmp    %eax,%edx
  801c47:	77 85                	ja     801bce <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801c49:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801c4d:	75 14                	jne    801c63 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801c4f:	83 ec 04             	sub    $0x4,%esp
  801c52:	68 28 26 80 00       	push   $0x802628
  801c57:	6a 3a                	push   $0x3a
  801c59:	68 1c 26 80 00       	push   $0x80261c
  801c5e:	e8 88 fe ff ff       	call   801aeb <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801c63:	ff 45 f0             	incl   -0x10(%ebp)
  801c66:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c69:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801c6c:	0f 8c 2f ff ff ff    	jl     801ba1 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801c72:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c79:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801c80:	eb 26                	jmp    801ca8 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801c82:	a1 20 30 80 00       	mov    0x803020,%eax
  801c87:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801c8d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801c90:	89 d0                	mov    %edx,%eax
  801c92:	01 c0                	add    %eax,%eax
  801c94:	01 d0                	add    %edx,%eax
  801c96:	c1 e0 03             	shl    $0x3,%eax
  801c99:	01 c8                	add    %ecx,%eax
  801c9b:	8a 40 04             	mov    0x4(%eax),%al
  801c9e:	3c 01                	cmp    $0x1,%al
  801ca0:	75 03                	jne    801ca5 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801ca2:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801ca5:	ff 45 e0             	incl   -0x20(%ebp)
  801ca8:	a1 20 30 80 00       	mov    0x803020,%eax
  801cad:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801cb3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cb6:	39 c2                	cmp    %eax,%edx
  801cb8:	77 c8                	ja     801c82 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801cba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cbd:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801cc0:	74 14                	je     801cd6 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801cc2:	83 ec 04             	sub    $0x4,%esp
  801cc5:	68 7c 26 80 00       	push   $0x80267c
  801cca:	6a 44                	push   $0x44
  801ccc:	68 1c 26 80 00       	push   $0x80261c
  801cd1:	e8 15 fe ff ff       	call   801aeb <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801cd6:	90                   	nop
  801cd7:	c9                   	leave  
  801cd8:	c3                   	ret    
  801cd9:	66 90                	xchg   %ax,%ax
  801cdb:	90                   	nop

00801cdc <__udivdi3>:
  801cdc:	55                   	push   %ebp
  801cdd:	57                   	push   %edi
  801cde:	56                   	push   %esi
  801cdf:	53                   	push   %ebx
  801ce0:	83 ec 1c             	sub    $0x1c,%esp
  801ce3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801ce7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801ceb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801cef:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801cf3:	89 ca                	mov    %ecx,%edx
  801cf5:	89 f8                	mov    %edi,%eax
  801cf7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801cfb:	85 f6                	test   %esi,%esi
  801cfd:	75 2d                	jne    801d2c <__udivdi3+0x50>
  801cff:	39 cf                	cmp    %ecx,%edi
  801d01:	77 65                	ja     801d68 <__udivdi3+0x8c>
  801d03:	89 fd                	mov    %edi,%ebp
  801d05:	85 ff                	test   %edi,%edi
  801d07:	75 0b                	jne    801d14 <__udivdi3+0x38>
  801d09:	b8 01 00 00 00       	mov    $0x1,%eax
  801d0e:	31 d2                	xor    %edx,%edx
  801d10:	f7 f7                	div    %edi
  801d12:	89 c5                	mov    %eax,%ebp
  801d14:	31 d2                	xor    %edx,%edx
  801d16:	89 c8                	mov    %ecx,%eax
  801d18:	f7 f5                	div    %ebp
  801d1a:	89 c1                	mov    %eax,%ecx
  801d1c:	89 d8                	mov    %ebx,%eax
  801d1e:	f7 f5                	div    %ebp
  801d20:	89 cf                	mov    %ecx,%edi
  801d22:	89 fa                	mov    %edi,%edx
  801d24:	83 c4 1c             	add    $0x1c,%esp
  801d27:	5b                   	pop    %ebx
  801d28:	5e                   	pop    %esi
  801d29:	5f                   	pop    %edi
  801d2a:	5d                   	pop    %ebp
  801d2b:	c3                   	ret    
  801d2c:	39 ce                	cmp    %ecx,%esi
  801d2e:	77 28                	ja     801d58 <__udivdi3+0x7c>
  801d30:	0f bd fe             	bsr    %esi,%edi
  801d33:	83 f7 1f             	xor    $0x1f,%edi
  801d36:	75 40                	jne    801d78 <__udivdi3+0x9c>
  801d38:	39 ce                	cmp    %ecx,%esi
  801d3a:	72 0a                	jb     801d46 <__udivdi3+0x6a>
  801d3c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801d40:	0f 87 9e 00 00 00    	ja     801de4 <__udivdi3+0x108>
  801d46:	b8 01 00 00 00       	mov    $0x1,%eax
  801d4b:	89 fa                	mov    %edi,%edx
  801d4d:	83 c4 1c             	add    $0x1c,%esp
  801d50:	5b                   	pop    %ebx
  801d51:	5e                   	pop    %esi
  801d52:	5f                   	pop    %edi
  801d53:	5d                   	pop    %ebp
  801d54:	c3                   	ret    
  801d55:	8d 76 00             	lea    0x0(%esi),%esi
  801d58:	31 ff                	xor    %edi,%edi
  801d5a:	31 c0                	xor    %eax,%eax
  801d5c:	89 fa                	mov    %edi,%edx
  801d5e:	83 c4 1c             	add    $0x1c,%esp
  801d61:	5b                   	pop    %ebx
  801d62:	5e                   	pop    %esi
  801d63:	5f                   	pop    %edi
  801d64:	5d                   	pop    %ebp
  801d65:	c3                   	ret    
  801d66:	66 90                	xchg   %ax,%ax
  801d68:	89 d8                	mov    %ebx,%eax
  801d6a:	f7 f7                	div    %edi
  801d6c:	31 ff                	xor    %edi,%edi
  801d6e:	89 fa                	mov    %edi,%edx
  801d70:	83 c4 1c             	add    $0x1c,%esp
  801d73:	5b                   	pop    %ebx
  801d74:	5e                   	pop    %esi
  801d75:	5f                   	pop    %edi
  801d76:	5d                   	pop    %ebp
  801d77:	c3                   	ret    
  801d78:	bd 20 00 00 00       	mov    $0x20,%ebp
  801d7d:	89 eb                	mov    %ebp,%ebx
  801d7f:	29 fb                	sub    %edi,%ebx
  801d81:	89 f9                	mov    %edi,%ecx
  801d83:	d3 e6                	shl    %cl,%esi
  801d85:	89 c5                	mov    %eax,%ebp
  801d87:	88 d9                	mov    %bl,%cl
  801d89:	d3 ed                	shr    %cl,%ebp
  801d8b:	89 e9                	mov    %ebp,%ecx
  801d8d:	09 f1                	or     %esi,%ecx
  801d8f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801d93:	89 f9                	mov    %edi,%ecx
  801d95:	d3 e0                	shl    %cl,%eax
  801d97:	89 c5                	mov    %eax,%ebp
  801d99:	89 d6                	mov    %edx,%esi
  801d9b:	88 d9                	mov    %bl,%cl
  801d9d:	d3 ee                	shr    %cl,%esi
  801d9f:	89 f9                	mov    %edi,%ecx
  801da1:	d3 e2                	shl    %cl,%edx
  801da3:	8b 44 24 08          	mov    0x8(%esp),%eax
  801da7:	88 d9                	mov    %bl,%cl
  801da9:	d3 e8                	shr    %cl,%eax
  801dab:	09 c2                	or     %eax,%edx
  801dad:	89 d0                	mov    %edx,%eax
  801daf:	89 f2                	mov    %esi,%edx
  801db1:	f7 74 24 0c          	divl   0xc(%esp)
  801db5:	89 d6                	mov    %edx,%esi
  801db7:	89 c3                	mov    %eax,%ebx
  801db9:	f7 e5                	mul    %ebp
  801dbb:	39 d6                	cmp    %edx,%esi
  801dbd:	72 19                	jb     801dd8 <__udivdi3+0xfc>
  801dbf:	74 0b                	je     801dcc <__udivdi3+0xf0>
  801dc1:	89 d8                	mov    %ebx,%eax
  801dc3:	31 ff                	xor    %edi,%edi
  801dc5:	e9 58 ff ff ff       	jmp    801d22 <__udivdi3+0x46>
  801dca:	66 90                	xchg   %ax,%ax
  801dcc:	8b 54 24 08          	mov    0x8(%esp),%edx
  801dd0:	89 f9                	mov    %edi,%ecx
  801dd2:	d3 e2                	shl    %cl,%edx
  801dd4:	39 c2                	cmp    %eax,%edx
  801dd6:	73 e9                	jae    801dc1 <__udivdi3+0xe5>
  801dd8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801ddb:	31 ff                	xor    %edi,%edi
  801ddd:	e9 40 ff ff ff       	jmp    801d22 <__udivdi3+0x46>
  801de2:	66 90                	xchg   %ax,%ax
  801de4:	31 c0                	xor    %eax,%eax
  801de6:	e9 37 ff ff ff       	jmp    801d22 <__udivdi3+0x46>
  801deb:	90                   	nop

00801dec <__umoddi3>:
  801dec:	55                   	push   %ebp
  801ded:	57                   	push   %edi
  801dee:	56                   	push   %esi
  801def:	53                   	push   %ebx
  801df0:	83 ec 1c             	sub    $0x1c,%esp
  801df3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801df7:	8b 74 24 34          	mov    0x34(%esp),%esi
  801dfb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801dff:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801e03:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801e07:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801e0b:	89 f3                	mov    %esi,%ebx
  801e0d:	89 fa                	mov    %edi,%edx
  801e0f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e13:	89 34 24             	mov    %esi,(%esp)
  801e16:	85 c0                	test   %eax,%eax
  801e18:	75 1a                	jne    801e34 <__umoddi3+0x48>
  801e1a:	39 f7                	cmp    %esi,%edi
  801e1c:	0f 86 a2 00 00 00    	jbe    801ec4 <__umoddi3+0xd8>
  801e22:	89 c8                	mov    %ecx,%eax
  801e24:	89 f2                	mov    %esi,%edx
  801e26:	f7 f7                	div    %edi
  801e28:	89 d0                	mov    %edx,%eax
  801e2a:	31 d2                	xor    %edx,%edx
  801e2c:	83 c4 1c             	add    $0x1c,%esp
  801e2f:	5b                   	pop    %ebx
  801e30:	5e                   	pop    %esi
  801e31:	5f                   	pop    %edi
  801e32:	5d                   	pop    %ebp
  801e33:	c3                   	ret    
  801e34:	39 f0                	cmp    %esi,%eax
  801e36:	0f 87 ac 00 00 00    	ja     801ee8 <__umoddi3+0xfc>
  801e3c:	0f bd e8             	bsr    %eax,%ebp
  801e3f:	83 f5 1f             	xor    $0x1f,%ebp
  801e42:	0f 84 ac 00 00 00    	je     801ef4 <__umoddi3+0x108>
  801e48:	bf 20 00 00 00       	mov    $0x20,%edi
  801e4d:	29 ef                	sub    %ebp,%edi
  801e4f:	89 fe                	mov    %edi,%esi
  801e51:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801e55:	89 e9                	mov    %ebp,%ecx
  801e57:	d3 e0                	shl    %cl,%eax
  801e59:	89 d7                	mov    %edx,%edi
  801e5b:	89 f1                	mov    %esi,%ecx
  801e5d:	d3 ef                	shr    %cl,%edi
  801e5f:	09 c7                	or     %eax,%edi
  801e61:	89 e9                	mov    %ebp,%ecx
  801e63:	d3 e2                	shl    %cl,%edx
  801e65:	89 14 24             	mov    %edx,(%esp)
  801e68:	89 d8                	mov    %ebx,%eax
  801e6a:	d3 e0                	shl    %cl,%eax
  801e6c:	89 c2                	mov    %eax,%edx
  801e6e:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e72:	d3 e0                	shl    %cl,%eax
  801e74:	89 44 24 04          	mov    %eax,0x4(%esp)
  801e78:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e7c:	89 f1                	mov    %esi,%ecx
  801e7e:	d3 e8                	shr    %cl,%eax
  801e80:	09 d0                	or     %edx,%eax
  801e82:	d3 eb                	shr    %cl,%ebx
  801e84:	89 da                	mov    %ebx,%edx
  801e86:	f7 f7                	div    %edi
  801e88:	89 d3                	mov    %edx,%ebx
  801e8a:	f7 24 24             	mull   (%esp)
  801e8d:	89 c6                	mov    %eax,%esi
  801e8f:	89 d1                	mov    %edx,%ecx
  801e91:	39 d3                	cmp    %edx,%ebx
  801e93:	0f 82 87 00 00 00    	jb     801f20 <__umoddi3+0x134>
  801e99:	0f 84 91 00 00 00    	je     801f30 <__umoddi3+0x144>
  801e9f:	8b 54 24 04          	mov    0x4(%esp),%edx
  801ea3:	29 f2                	sub    %esi,%edx
  801ea5:	19 cb                	sbb    %ecx,%ebx
  801ea7:	89 d8                	mov    %ebx,%eax
  801ea9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801ead:	d3 e0                	shl    %cl,%eax
  801eaf:	89 e9                	mov    %ebp,%ecx
  801eb1:	d3 ea                	shr    %cl,%edx
  801eb3:	09 d0                	or     %edx,%eax
  801eb5:	89 e9                	mov    %ebp,%ecx
  801eb7:	d3 eb                	shr    %cl,%ebx
  801eb9:	89 da                	mov    %ebx,%edx
  801ebb:	83 c4 1c             	add    $0x1c,%esp
  801ebe:	5b                   	pop    %ebx
  801ebf:	5e                   	pop    %esi
  801ec0:	5f                   	pop    %edi
  801ec1:	5d                   	pop    %ebp
  801ec2:	c3                   	ret    
  801ec3:	90                   	nop
  801ec4:	89 fd                	mov    %edi,%ebp
  801ec6:	85 ff                	test   %edi,%edi
  801ec8:	75 0b                	jne    801ed5 <__umoddi3+0xe9>
  801eca:	b8 01 00 00 00       	mov    $0x1,%eax
  801ecf:	31 d2                	xor    %edx,%edx
  801ed1:	f7 f7                	div    %edi
  801ed3:	89 c5                	mov    %eax,%ebp
  801ed5:	89 f0                	mov    %esi,%eax
  801ed7:	31 d2                	xor    %edx,%edx
  801ed9:	f7 f5                	div    %ebp
  801edb:	89 c8                	mov    %ecx,%eax
  801edd:	f7 f5                	div    %ebp
  801edf:	89 d0                	mov    %edx,%eax
  801ee1:	e9 44 ff ff ff       	jmp    801e2a <__umoddi3+0x3e>
  801ee6:	66 90                	xchg   %ax,%ax
  801ee8:	89 c8                	mov    %ecx,%eax
  801eea:	89 f2                	mov    %esi,%edx
  801eec:	83 c4 1c             	add    $0x1c,%esp
  801eef:	5b                   	pop    %ebx
  801ef0:	5e                   	pop    %esi
  801ef1:	5f                   	pop    %edi
  801ef2:	5d                   	pop    %ebp
  801ef3:	c3                   	ret    
  801ef4:	3b 04 24             	cmp    (%esp),%eax
  801ef7:	72 06                	jb     801eff <__umoddi3+0x113>
  801ef9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801efd:	77 0f                	ja     801f0e <__umoddi3+0x122>
  801eff:	89 f2                	mov    %esi,%edx
  801f01:	29 f9                	sub    %edi,%ecx
  801f03:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801f07:	89 14 24             	mov    %edx,(%esp)
  801f0a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801f0e:	8b 44 24 04          	mov    0x4(%esp),%eax
  801f12:	8b 14 24             	mov    (%esp),%edx
  801f15:	83 c4 1c             	add    $0x1c,%esp
  801f18:	5b                   	pop    %ebx
  801f19:	5e                   	pop    %esi
  801f1a:	5f                   	pop    %edi
  801f1b:	5d                   	pop    %ebp
  801f1c:	c3                   	ret    
  801f1d:	8d 76 00             	lea    0x0(%esi),%esi
  801f20:	2b 04 24             	sub    (%esp),%eax
  801f23:	19 fa                	sbb    %edi,%edx
  801f25:	89 d1                	mov    %edx,%ecx
  801f27:	89 c6                	mov    %eax,%esi
  801f29:	e9 71 ff ff ff       	jmp    801e9f <__umoddi3+0xb3>
  801f2e:	66 90                	xchg   %ax,%ax
  801f30:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801f34:	72 ea                	jb     801f20 <__umoddi3+0x134>
  801f36:	89 d9                	mov    %ebx,%ecx
  801f38:	e9 62 ff ff ff       	jmp    801e9f <__umoddi3+0xb3>
