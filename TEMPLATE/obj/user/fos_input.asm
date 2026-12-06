
obj/user/fos_input:     file format elf32-i386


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
#include <inc/lib.h>

void
_main(void)
{	
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 18 04 00 00    	sub    $0x418,%esp
	int i1=0;
  800041:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int i2=0;
  800048:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	char buff1[512];
	char buff2[512];


	atomic_readline("Please enter first number :", buff1);
  80004f:	83 ec 08             	sub    $0x8,%esp
  800052:	8d 85 f0 fd ff ff    	lea    -0x210(%ebp),%eax
  800058:	50                   	push   %eax
  800059:	68 00 20 80 00       	push   $0x802000
  80005e:	e8 ac 0b 00 00       	call   800c0f <atomic_readline>
  800063:	83 c4 10             	add    $0x10,%esp
	i1 = strtol(buff1, NULL, 10);
  800066:	83 ec 04             	sub    $0x4,%esp
  800069:	6a 0a                	push   $0xa
  80006b:	6a 00                	push   $0x0
  80006d:	8d 85 f0 fd ff ff    	lea    -0x210(%ebp),%eax
  800073:	50                   	push   %eax
  800074:	e8 ae 10 00 00       	call   801127 <strtol>
  800079:	83 c4 10             	add    $0x10,%esp
  80007c:	89 45 f4             	mov    %eax,-0xc(%ebp)

	//sleep
	env_sleep(2800);
  80007f:	83 ec 0c             	sub    $0xc,%esp
  800082:	68 f0 0a 00 00       	push   $0xaf0
  800087:	e8 0b 1a 00 00       	call   801a97 <env_sleep>
  80008c:	83 c4 10             	add    $0x10,%esp

	atomic_readline("Please enter second number :", buff2);
  80008f:	83 ec 08             	sub    $0x8,%esp
  800092:	8d 85 f0 fb ff ff    	lea    -0x410(%ebp),%eax
  800098:	50                   	push   %eax
  800099:	68 1c 20 80 00       	push   $0x80201c
  80009e:	e8 6c 0b 00 00       	call   800c0f <atomic_readline>
  8000a3:	83 c4 10             	add    $0x10,%esp
	
	i2 = strtol(buff2, NULL, 10);
  8000a6:	83 ec 04             	sub    $0x4,%esp
  8000a9:	6a 0a                	push   $0xa
  8000ab:	6a 00                	push   $0x0
  8000ad:	8d 85 f0 fb ff ff    	lea    -0x410(%ebp),%eax
  8000b3:	50                   	push   %eax
  8000b4:	e8 6e 10 00 00       	call   801127 <strtol>
  8000b9:	83 c4 10             	add    $0x10,%esp
  8000bc:	89 45 f0             	mov    %eax,-0x10(%ebp)

	atomic_cprintf("number 1 + number 2 = %d\n",i1+i2);
  8000bf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8000c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000c5:	01 d0                	add    %edx,%eax
  8000c7:	83 ec 08             	sub    $0x8,%esp
  8000ca:	50                   	push   %eax
  8000cb:	68 39 20 80 00       	push   $0x802039
  8000d0:	e8 d4 03 00 00       	call   8004a9 <atomic_cprintf>
  8000d5:	83 c4 10             	add    $0x10,%esp
	return;	
  8000d8:	90                   	nop
}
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
  8000e7:	e8 1f 17 00 00       	call   80180b <sys_getenvindex>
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
  800158:	bb cf 21 80 00       	mov    $0x8021cf,%ebx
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
  800190:	e8 76 18 00 00       	call   801a0b <sys_utilities>
  800195:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800198:	e8 f6 13 00 00       	call   801593 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80019d:	83 ec 0c             	sub    $0xc,%esp
  8001a0:	68 6c 20 80 00       	push   $0x80206c
  8001a5:	e8 8d 02 00 00       	call   800437 <cprintf>
  8001aa:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001ad:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001b0:	85 c0                	test   %eax,%eax
  8001b2:	74 58                	je     80020c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001b4:	e8 70 18 00 00       	call   801a29 <sys_get_optimal_num_faults>
  8001b9:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001bc:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001c2:	bb 33 22 80 00       	mov    $0x802233,%ebx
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
  8001ef:	e8 17 18 00 00       	call   801a0b <sys_utilities>
  8001f4:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001f7:	83 ec 08             	sub    $0x8,%esp
  8001fa:	ff 75 dc             	pushl  -0x24(%ebp)
  8001fd:	68 94 20 80 00       	push   $0x802094
  800202:	e8 30 02 00 00       	call   800437 <cprintf>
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
  800227:	68 b8 20 80 00       	push   $0x8020b8
  80022c:	e8 06 02 00 00       	call   800437 <cprintf>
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
  800258:	68 e4 20 80 00       	push   $0x8020e4
  80025d:	e8 d5 01 00 00       	call   800437 <cprintf>
  800262:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800265:	a1 20 30 80 00       	mov    0x803020,%eax
  80026a:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800270:	83 ec 08             	sub    $0x8,%esp
  800273:	50                   	push   %eax
  800274:	68 41 21 80 00       	push   $0x802141
  800279:	e8 b9 01 00 00       	call   800437 <cprintf>
  80027e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800281:	83 ec 0c             	sub    $0xc,%esp
  800284:	68 5a 21 80 00       	push   $0x80215a
  800289:	e8 a9 01 00 00       	call   800437 <cprintf>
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
  8002b2:	68 76 21 80 00       	push   $0x802176
  8002b7:	e8 7b 01 00 00       	call   800437 <cprintf>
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
  8002cb:	68 85 21 80 00       	push   $0x802185
  8002d0:	e8 62 01 00 00       	call   800437 <cprintf>
  8002d5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002d8:	a1 20 30 80 00       	mov    0x803020,%eax
  8002dd:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002e3:	83 ec 08             	sub    $0x8,%esp
  8002e6:	50                   	push   %eax
  8002e7:	68 8c 21 80 00       	push   $0x80218c
  8002ec:	e8 46 01 00 00       	call   800437 <cprintf>
  8002f1:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8002f4:	a1 20 30 80 00       	mov    0x803020,%eax
  8002f9:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8002ff:	83 ec 08             	sub    $0x8,%esp
  800302:	50                   	push   %eax
  800303:	68 ac 21 80 00       	push   $0x8021ac
  800308:	e8 2a 01 00 00       	call   800437 <cprintf>
  80030d:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800310:	83 ec 0c             	sub    $0xc,%esp
  800313:	68 6c 20 80 00       	push   $0x80206c
  800318:	e8 1a 01 00 00       	call   800437 <cprintf>
  80031d:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800320:	e8 88 12 00 00       	call   8015ad <sys_unlock_cons>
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
  80033e:	e8 94 14 00 00       	call   8017d7 <sys_destroy_env>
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
  80034f:	e8 e9 14 00 00       	call   80183d <sys_exit_env>
}
  800354:	90                   	nop
  800355:	c9                   	leave  
  800356:	c3                   	ret    

00800357 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800357:	55                   	push   %ebp
  800358:	89 e5                	mov    %esp,%ebp
  80035a:	53                   	push   %ebx
  80035b:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80035e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800361:	8b 00                	mov    (%eax),%eax
  800363:	8d 48 01             	lea    0x1(%eax),%ecx
  800366:	8b 55 0c             	mov    0xc(%ebp),%edx
  800369:	89 0a                	mov    %ecx,(%edx)
  80036b:	8b 55 08             	mov    0x8(%ebp),%edx
  80036e:	88 d1                	mov    %dl,%cl
  800370:	8b 55 0c             	mov    0xc(%ebp),%edx
  800373:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800377:	8b 45 0c             	mov    0xc(%ebp),%eax
  80037a:	8b 00                	mov    (%eax),%eax
  80037c:	3d ff 00 00 00       	cmp    $0xff,%eax
  800381:	75 30                	jne    8003b3 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800383:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800389:	a0 40 30 80 00       	mov    0x803040,%al
  80038e:	0f b6 c0             	movzbl %al,%eax
  800391:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800394:	8b 09                	mov    (%ecx),%ecx
  800396:	89 cb                	mov    %ecx,%ebx
  800398:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80039b:	83 c1 08             	add    $0x8,%ecx
  80039e:	52                   	push   %edx
  80039f:	50                   	push   %eax
  8003a0:	53                   	push   %ebx
  8003a1:	51                   	push   %ecx
  8003a2:	e8 a8 11 00 00       	call   80154f <sys_cputs>
  8003a7:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8003aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003ad:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8003b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003b6:	8b 40 04             	mov    0x4(%eax),%eax
  8003b9:	8d 50 01             	lea    0x1(%eax),%edx
  8003bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003bf:	89 50 04             	mov    %edx,0x4(%eax)
}
  8003c2:	90                   	nop
  8003c3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8003c6:	c9                   	leave  
  8003c7:	c3                   	ret    

008003c8 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8003c8:	55                   	push   %ebp
  8003c9:	89 e5                	mov    %esp,%ebp
  8003cb:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8003d1:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8003d8:	00 00 00 
	b.cnt = 0;
  8003db:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003e2:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8003e5:	ff 75 0c             	pushl  0xc(%ebp)
  8003e8:	ff 75 08             	pushl  0x8(%ebp)
  8003eb:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003f1:	50                   	push   %eax
  8003f2:	68 57 03 80 00       	push   $0x800357
  8003f7:	e8 5a 02 00 00       	call   800656 <vprintfmt>
  8003fc:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8003ff:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800405:	a0 40 30 80 00       	mov    0x803040,%al
  80040a:	0f b6 c0             	movzbl %al,%eax
  80040d:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800413:	52                   	push   %edx
  800414:	50                   	push   %eax
  800415:	51                   	push   %ecx
  800416:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80041c:	83 c0 08             	add    $0x8,%eax
  80041f:	50                   	push   %eax
  800420:	e8 2a 11 00 00       	call   80154f <sys_cputs>
  800425:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800428:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  80042f:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800435:	c9                   	leave  
  800436:	c3                   	ret    

00800437 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800437:	55                   	push   %ebp
  800438:	89 e5                	mov    %esp,%ebp
  80043a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80043d:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800444:	8d 45 0c             	lea    0xc(%ebp),%eax
  800447:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80044a:	8b 45 08             	mov    0x8(%ebp),%eax
  80044d:	83 ec 08             	sub    $0x8,%esp
  800450:	ff 75 f4             	pushl  -0xc(%ebp)
  800453:	50                   	push   %eax
  800454:	e8 6f ff ff ff       	call   8003c8 <vcprintf>
  800459:	83 c4 10             	add    $0x10,%esp
  80045c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80045f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800462:	c9                   	leave  
  800463:	c3                   	ret    

00800464 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800464:	55                   	push   %ebp
  800465:	89 e5                	mov    %esp,%ebp
  800467:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80046a:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800471:	8b 45 08             	mov    0x8(%ebp),%eax
  800474:	c1 e0 08             	shl    $0x8,%eax
  800477:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  80047c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80047f:	83 c0 04             	add    $0x4,%eax
  800482:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800485:	8b 45 0c             	mov    0xc(%ebp),%eax
  800488:	83 ec 08             	sub    $0x8,%esp
  80048b:	ff 75 f4             	pushl  -0xc(%ebp)
  80048e:	50                   	push   %eax
  80048f:	e8 34 ff ff ff       	call   8003c8 <vcprintf>
  800494:	83 c4 10             	add    $0x10,%esp
  800497:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80049a:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  8004a1:	07 00 00 

	return cnt;
  8004a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004a7:	c9                   	leave  
  8004a8:	c3                   	ret    

008004a9 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8004a9:	55                   	push   %ebp
  8004aa:	89 e5                	mov    %esp,%ebp
  8004ac:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8004af:	e8 df 10 00 00       	call   801593 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8004b4:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004b7:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8004ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8004bd:	83 ec 08             	sub    $0x8,%esp
  8004c0:	ff 75 f4             	pushl  -0xc(%ebp)
  8004c3:	50                   	push   %eax
  8004c4:	e8 ff fe ff ff       	call   8003c8 <vcprintf>
  8004c9:	83 c4 10             	add    $0x10,%esp
  8004cc:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8004cf:	e8 d9 10 00 00       	call   8015ad <sys_unlock_cons>
	return cnt;
  8004d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004d7:	c9                   	leave  
  8004d8:	c3                   	ret    

008004d9 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8004d9:	55                   	push   %ebp
  8004da:	89 e5                	mov    %esp,%ebp
  8004dc:	53                   	push   %ebx
  8004dd:	83 ec 14             	sub    $0x14,%esp
  8004e0:	8b 45 10             	mov    0x10(%ebp),%eax
  8004e3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8004e6:	8b 45 14             	mov    0x14(%ebp),%eax
  8004e9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8004ec:	8b 45 18             	mov    0x18(%ebp),%eax
  8004ef:	ba 00 00 00 00       	mov    $0x0,%edx
  8004f4:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004f7:	77 55                	ja     80054e <printnum+0x75>
  8004f9:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004fc:	72 05                	jb     800503 <printnum+0x2a>
  8004fe:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800501:	77 4b                	ja     80054e <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800503:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800506:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800509:	8b 45 18             	mov    0x18(%ebp),%eax
  80050c:	ba 00 00 00 00       	mov    $0x0,%edx
  800511:	52                   	push   %edx
  800512:	50                   	push   %eax
  800513:	ff 75 f4             	pushl  -0xc(%ebp)
  800516:	ff 75 f0             	pushl  -0x10(%ebp)
  800519:	e8 6a 18 00 00       	call   801d88 <__udivdi3>
  80051e:	83 c4 10             	add    $0x10,%esp
  800521:	83 ec 04             	sub    $0x4,%esp
  800524:	ff 75 20             	pushl  0x20(%ebp)
  800527:	53                   	push   %ebx
  800528:	ff 75 18             	pushl  0x18(%ebp)
  80052b:	52                   	push   %edx
  80052c:	50                   	push   %eax
  80052d:	ff 75 0c             	pushl  0xc(%ebp)
  800530:	ff 75 08             	pushl  0x8(%ebp)
  800533:	e8 a1 ff ff ff       	call   8004d9 <printnum>
  800538:	83 c4 20             	add    $0x20,%esp
  80053b:	eb 1a                	jmp    800557 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80053d:	83 ec 08             	sub    $0x8,%esp
  800540:	ff 75 0c             	pushl  0xc(%ebp)
  800543:	ff 75 20             	pushl  0x20(%ebp)
  800546:	8b 45 08             	mov    0x8(%ebp),%eax
  800549:	ff d0                	call   *%eax
  80054b:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80054e:	ff 4d 1c             	decl   0x1c(%ebp)
  800551:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800555:	7f e6                	jg     80053d <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800557:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80055a:	bb 00 00 00 00       	mov    $0x0,%ebx
  80055f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800562:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800565:	53                   	push   %ebx
  800566:	51                   	push   %ecx
  800567:	52                   	push   %edx
  800568:	50                   	push   %eax
  800569:	e8 2a 19 00 00       	call   801e98 <__umoddi3>
  80056e:	83 c4 10             	add    $0x10,%esp
  800571:	05 b4 24 80 00       	add    $0x8024b4,%eax
  800576:	8a 00                	mov    (%eax),%al
  800578:	0f be c0             	movsbl %al,%eax
  80057b:	83 ec 08             	sub    $0x8,%esp
  80057e:	ff 75 0c             	pushl  0xc(%ebp)
  800581:	50                   	push   %eax
  800582:	8b 45 08             	mov    0x8(%ebp),%eax
  800585:	ff d0                	call   *%eax
  800587:	83 c4 10             	add    $0x10,%esp
}
  80058a:	90                   	nop
  80058b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80058e:	c9                   	leave  
  80058f:	c3                   	ret    

00800590 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800590:	55                   	push   %ebp
  800591:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800593:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800597:	7e 1c                	jle    8005b5 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800599:	8b 45 08             	mov    0x8(%ebp),%eax
  80059c:	8b 00                	mov    (%eax),%eax
  80059e:	8d 50 08             	lea    0x8(%eax),%edx
  8005a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a4:	89 10                	mov    %edx,(%eax)
  8005a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a9:	8b 00                	mov    (%eax),%eax
  8005ab:	83 e8 08             	sub    $0x8,%eax
  8005ae:	8b 50 04             	mov    0x4(%eax),%edx
  8005b1:	8b 00                	mov    (%eax),%eax
  8005b3:	eb 40                	jmp    8005f5 <getuint+0x65>
	else if (lflag)
  8005b5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005b9:	74 1e                	je     8005d9 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8005bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8005be:	8b 00                	mov    (%eax),%eax
  8005c0:	8d 50 04             	lea    0x4(%eax),%edx
  8005c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c6:	89 10                	mov    %edx,(%eax)
  8005c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005cb:	8b 00                	mov    (%eax),%eax
  8005cd:	83 e8 04             	sub    $0x4,%eax
  8005d0:	8b 00                	mov    (%eax),%eax
  8005d2:	ba 00 00 00 00       	mov    $0x0,%edx
  8005d7:	eb 1c                	jmp    8005f5 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8005d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005dc:	8b 00                	mov    (%eax),%eax
  8005de:	8d 50 04             	lea    0x4(%eax),%edx
  8005e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e4:	89 10                	mov    %edx,(%eax)
  8005e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e9:	8b 00                	mov    (%eax),%eax
  8005eb:	83 e8 04             	sub    $0x4,%eax
  8005ee:	8b 00                	mov    (%eax),%eax
  8005f0:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8005f5:	5d                   	pop    %ebp
  8005f6:	c3                   	ret    

008005f7 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8005f7:	55                   	push   %ebp
  8005f8:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005fa:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005fe:	7e 1c                	jle    80061c <getint+0x25>
		return va_arg(*ap, long long);
  800600:	8b 45 08             	mov    0x8(%ebp),%eax
  800603:	8b 00                	mov    (%eax),%eax
  800605:	8d 50 08             	lea    0x8(%eax),%edx
  800608:	8b 45 08             	mov    0x8(%ebp),%eax
  80060b:	89 10                	mov    %edx,(%eax)
  80060d:	8b 45 08             	mov    0x8(%ebp),%eax
  800610:	8b 00                	mov    (%eax),%eax
  800612:	83 e8 08             	sub    $0x8,%eax
  800615:	8b 50 04             	mov    0x4(%eax),%edx
  800618:	8b 00                	mov    (%eax),%eax
  80061a:	eb 38                	jmp    800654 <getint+0x5d>
	else if (lflag)
  80061c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800620:	74 1a                	je     80063c <getint+0x45>
		return va_arg(*ap, long);
  800622:	8b 45 08             	mov    0x8(%ebp),%eax
  800625:	8b 00                	mov    (%eax),%eax
  800627:	8d 50 04             	lea    0x4(%eax),%edx
  80062a:	8b 45 08             	mov    0x8(%ebp),%eax
  80062d:	89 10                	mov    %edx,(%eax)
  80062f:	8b 45 08             	mov    0x8(%ebp),%eax
  800632:	8b 00                	mov    (%eax),%eax
  800634:	83 e8 04             	sub    $0x4,%eax
  800637:	8b 00                	mov    (%eax),%eax
  800639:	99                   	cltd   
  80063a:	eb 18                	jmp    800654 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80063c:	8b 45 08             	mov    0x8(%ebp),%eax
  80063f:	8b 00                	mov    (%eax),%eax
  800641:	8d 50 04             	lea    0x4(%eax),%edx
  800644:	8b 45 08             	mov    0x8(%ebp),%eax
  800647:	89 10                	mov    %edx,(%eax)
  800649:	8b 45 08             	mov    0x8(%ebp),%eax
  80064c:	8b 00                	mov    (%eax),%eax
  80064e:	83 e8 04             	sub    $0x4,%eax
  800651:	8b 00                	mov    (%eax),%eax
  800653:	99                   	cltd   
}
  800654:	5d                   	pop    %ebp
  800655:	c3                   	ret    

00800656 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800656:	55                   	push   %ebp
  800657:	89 e5                	mov    %esp,%ebp
  800659:	56                   	push   %esi
  80065a:	53                   	push   %ebx
  80065b:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80065e:	eb 17                	jmp    800677 <vprintfmt+0x21>
			if (ch == '\0')
  800660:	85 db                	test   %ebx,%ebx
  800662:	0f 84 c1 03 00 00    	je     800a29 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800668:	83 ec 08             	sub    $0x8,%esp
  80066b:	ff 75 0c             	pushl  0xc(%ebp)
  80066e:	53                   	push   %ebx
  80066f:	8b 45 08             	mov    0x8(%ebp),%eax
  800672:	ff d0                	call   *%eax
  800674:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800677:	8b 45 10             	mov    0x10(%ebp),%eax
  80067a:	8d 50 01             	lea    0x1(%eax),%edx
  80067d:	89 55 10             	mov    %edx,0x10(%ebp)
  800680:	8a 00                	mov    (%eax),%al
  800682:	0f b6 d8             	movzbl %al,%ebx
  800685:	83 fb 25             	cmp    $0x25,%ebx
  800688:	75 d6                	jne    800660 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80068a:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80068e:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800695:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80069c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8006a3:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8006aa:	8b 45 10             	mov    0x10(%ebp),%eax
  8006ad:	8d 50 01             	lea    0x1(%eax),%edx
  8006b0:	89 55 10             	mov    %edx,0x10(%ebp)
  8006b3:	8a 00                	mov    (%eax),%al
  8006b5:	0f b6 d8             	movzbl %al,%ebx
  8006b8:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8006bb:	83 f8 5b             	cmp    $0x5b,%eax
  8006be:	0f 87 3d 03 00 00    	ja     800a01 <vprintfmt+0x3ab>
  8006c4:	8b 04 85 d8 24 80 00 	mov    0x8024d8(,%eax,4),%eax
  8006cb:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8006cd:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8006d1:	eb d7                	jmp    8006aa <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8006d3:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8006d7:	eb d1                	jmp    8006aa <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006d9:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8006e0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006e3:	89 d0                	mov    %edx,%eax
  8006e5:	c1 e0 02             	shl    $0x2,%eax
  8006e8:	01 d0                	add    %edx,%eax
  8006ea:	01 c0                	add    %eax,%eax
  8006ec:	01 d8                	add    %ebx,%eax
  8006ee:	83 e8 30             	sub    $0x30,%eax
  8006f1:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8006f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8006f7:	8a 00                	mov    (%eax),%al
  8006f9:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8006fc:	83 fb 2f             	cmp    $0x2f,%ebx
  8006ff:	7e 3e                	jle    80073f <vprintfmt+0xe9>
  800701:	83 fb 39             	cmp    $0x39,%ebx
  800704:	7f 39                	jg     80073f <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800706:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800709:	eb d5                	jmp    8006e0 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80070b:	8b 45 14             	mov    0x14(%ebp),%eax
  80070e:	83 c0 04             	add    $0x4,%eax
  800711:	89 45 14             	mov    %eax,0x14(%ebp)
  800714:	8b 45 14             	mov    0x14(%ebp),%eax
  800717:	83 e8 04             	sub    $0x4,%eax
  80071a:	8b 00                	mov    (%eax),%eax
  80071c:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80071f:	eb 1f                	jmp    800740 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800721:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800725:	79 83                	jns    8006aa <vprintfmt+0x54>
				width = 0;
  800727:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80072e:	e9 77 ff ff ff       	jmp    8006aa <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800733:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80073a:	e9 6b ff ff ff       	jmp    8006aa <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80073f:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800740:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800744:	0f 89 60 ff ff ff    	jns    8006aa <vprintfmt+0x54>
				width = precision, precision = -1;
  80074a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80074d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800750:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800757:	e9 4e ff ff ff       	jmp    8006aa <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80075c:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80075f:	e9 46 ff ff ff       	jmp    8006aa <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800764:	8b 45 14             	mov    0x14(%ebp),%eax
  800767:	83 c0 04             	add    $0x4,%eax
  80076a:	89 45 14             	mov    %eax,0x14(%ebp)
  80076d:	8b 45 14             	mov    0x14(%ebp),%eax
  800770:	83 e8 04             	sub    $0x4,%eax
  800773:	8b 00                	mov    (%eax),%eax
  800775:	83 ec 08             	sub    $0x8,%esp
  800778:	ff 75 0c             	pushl  0xc(%ebp)
  80077b:	50                   	push   %eax
  80077c:	8b 45 08             	mov    0x8(%ebp),%eax
  80077f:	ff d0                	call   *%eax
  800781:	83 c4 10             	add    $0x10,%esp
			break;
  800784:	e9 9b 02 00 00       	jmp    800a24 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800789:	8b 45 14             	mov    0x14(%ebp),%eax
  80078c:	83 c0 04             	add    $0x4,%eax
  80078f:	89 45 14             	mov    %eax,0x14(%ebp)
  800792:	8b 45 14             	mov    0x14(%ebp),%eax
  800795:	83 e8 04             	sub    $0x4,%eax
  800798:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80079a:	85 db                	test   %ebx,%ebx
  80079c:	79 02                	jns    8007a0 <vprintfmt+0x14a>
				err = -err;
  80079e:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8007a0:	83 fb 64             	cmp    $0x64,%ebx
  8007a3:	7f 0b                	jg     8007b0 <vprintfmt+0x15a>
  8007a5:	8b 34 9d 20 23 80 00 	mov    0x802320(,%ebx,4),%esi
  8007ac:	85 f6                	test   %esi,%esi
  8007ae:	75 19                	jne    8007c9 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8007b0:	53                   	push   %ebx
  8007b1:	68 c5 24 80 00       	push   $0x8024c5
  8007b6:	ff 75 0c             	pushl  0xc(%ebp)
  8007b9:	ff 75 08             	pushl  0x8(%ebp)
  8007bc:	e8 70 02 00 00       	call   800a31 <printfmt>
  8007c1:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8007c4:	e9 5b 02 00 00       	jmp    800a24 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8007c9:	56                   	push   %esi
  8007ca:	68 ce 24 80 00       	push   $0x8024ce
  8007cf:	ff 75 0c             	pushl  0xc(%ebp)
  8007d2:	ff 75 08             	pushl  0x8(%ebp)
  8007d5:	e8 57 02 00 00       	call   800a31 <printfmt>
  8007da:	83 c4 10             	add    $0x10,%esp
			break;
  8007dd:	e9 42 02 00 00       	jmp    800a24 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8007e2:	8b 45 14             	mov    0x14(%ebp),%eax
  8007e5:	83 c0 04             	add    $0x4,%eax
  8007e8:	89 45 14             	mov    %eax,0x14(%ebp)
  8007eb:	8b 45 14             	mov    0x14(%ebp),%eax
  8007ee:	83 e8 04             	sub    $0x4,%eax
  8007f1:	8b 30                	mov    (%eax),%esi
  8007f3:	85 f6                	test   %esi,%esi
  8007f5:	75 05                	jne    8007fc <vprintfmt+0x1a6>
				p = "(null)";
  8007f7:	be d1 24 80 00       	mov    $0x8024d1,%esi
			if (width > 0 && padc != '-')
  8007fc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800800:	7e 6d                	jle    80086f <vprintfmt+0x219>
  800802:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800806:	74 67                	je     80086f <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800808:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80080b:	83 ec 08             	sub    $0x8,%esp
  80080e:	50                   	push   %eax
  80080f:	56                   	push   %esi
  800810:	e8 26 05 00 00       	call   800d3b <strnlen>
  800815:	83 c4 10             	add    $0x10,%esp
  800818:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80081b:	eb 16                	jmp    800833 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80081d:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800821:	83 ec 08             	sub    $0x8,%esp
  800824:	ff 75 0c             	pushl  0xc(%ebp)
  800827:	50                   	push   %eax
  800828:	8b 45 08             	mov    0x8(%ebp),%eax
  80082b:	ff d0                	call   *%eax
  80082d:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800830:	ff 4d e4             	decl   -0x1c(%ebp)
  800833:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800837:	7f e4                	jg     80081d <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800839:	eb 34                	jmp    80086f <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80083b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80083f:	74 1c                	je     80085d <vprintfmt+0x207>
  800841:	83 fb 1f             	cmp    $0x1f,%ebx
  800844:	7e 05                	jle    80084b <vprintfmt+0x1f5>
  800846:	83 fb 7e             	cmp    $0x7e,%ebx
  800849:	7e 12                	jle    80085d <vprintfmt+0x207>
					putch('?', putdat);
  80084b:	83 ec 08             	sub    $0x8,%esp
  80084e:	ff 75 0c             	pushl  0xc(%ebp)
  800851:	6a 3f                	push   $0x3f
  800853:	8b 45 08             	mov    0x8(%ebp),%eax
  800856:	ff d0                	call   *%eax
  800858:	83 c4 10             	add    $0x10,%esp
  80085b:	eb 0f                	jmp    80086c <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80085d:	83 ec 08             	sub    $0x8,%esp
  800860:	ff 75 0c             	pushl  0xc(%ebp)
  800863:	53                   	push   %ebx
  800864:	8b 45 08             	mov    0x8(%ebp),%eax
  800867:	ff d0                	call   *%eax
  800869:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80086c:	ff 4d e4             	decl   -0x1c(%ebp)
  80086f:	89 f0                	mov    %esi,%eax
  800871:	8d 70 01             	lea    0x1(%eax),%esi
  800874:	8a 00                	mov    (%eax),%al
  800876:	0f be d8             	movsbl %al,%ebx
  800879:	85 db                	test   %ebx,%ebx
  80087b:	74 24                	je     8008a1 <vprintfmt+0x24b>
  80087d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800881:	78 b8                	js     80083b <vprintfmt+0x1e5>
  800883:	ff 4d e0             	decl   -0x20(%ebp)
  800886:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80088a:	79 af                	jns    80083b <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80088c:	eb 13                	jmp    8008a1 <vprintfmt+0x24b>
				putch(' ', putdat);
  80088e:	83 ec 08             	sub    $0x8,%esp
  800891:	ff 75 0c             	pushl  0xc(%ebp)
  800894:	6a 20                	push   $0x20
  800896:	8b 45 08             	mov    0x8(%ebp),%eax
  800899:	ff d0                	call   *%eax
  80089b:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80089e:	ff 4d e4             	decl   -0x1c(%ebp)
  8008a1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008a5:	7f e7                	jg     80088e <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8008a7:	e9 78 01 00 00       	jmp    800a24 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8008ac:	83 ec 08             	sub    $0x8,%esp
  8008af:	ff 75 e8             	pushl  -0x18(%ebp)
  8008b2:	8d 45 14             	lea    0x14(%ebp),%eax
  8008b5:	50                   	push   %eax
  8008b6:	e8 3c fd ff ff       	call   8005f7 <getint>
  8008bb:	83 c4 10             	add    $0x10,%esp
  8008be:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008c1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8008c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008c7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008ca:	85 d2                	test   %edx,%edx
  8008cc:	79 23                	jns    8008f1 <vprintfmt+0x29b>
				putch('-', putdat);
  8008ce:	83 ec 08             	sub    $0x8,%esp
  8008d1:	ff 75 0c             	pushl  0xc(%ebp)
  8008d4:	6a 2d                	push   $0x2d
  8008d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d9:	ff d0                	call   *%eax
  8008db:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8008de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008e1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008e4:	f7 d8                	neg    %eax
  8008e6:	83 d2 00             	adc    $0x0,%edx
  8008e9:	f7 da                	neg    %edx
  8008eb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008ee:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8008f1:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008f8:	e9 bc 00 00 00       	jmp    8009b9 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8008fd:	83 ec 08             	sub    $0x8,%esp
  800900:	ff 75 e8             	pushl  -0x18(%ebp)
  800903:	8d 45 14             	lea    0x14(%ebp),%eax
  800906:	50                   	push   %eax
  800907:	e8 84 fc ff ff       	call   800590 <getuint>
  80090c:	83 c4 10             	add    $0x10,%esp
  80090f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800912:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800915:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80091c:	e9 98 00 00 00       	jmp    8009b9 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800921:	83 ec 08             	sub    $0x8,%esp
  800924:	ff 75 0c             	pushl  0xc(%ebp)
  800927:	6a 58                	push   $0x58
  800929:	8b 45 08             	mov    0x8(%ebp),%eax
  80092c:	ff d0                	call   *%eax
  80092e:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800931:	83 ec 08             	sub    $0x8,%esp
  800934:	ff 75 0c             	pushl  0xc(%ebp)
  800937:	6a 58                	push   $0x58
  800939:	8b 45 08             	mov    0x8(%ebp),%eax
  80093c:	ff d0                	call   *%eax
  80093e:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800941:	83 ec 08             	sub    $0x8,%esp
  800944:	ff 75 0c             	pushl  0xc(%ebp)
  800947:	6a 58                	push   $0x58
  800949:	8b 45 08             	mov    0x8(%ebp),%eax
  80094c:	ff d0                	call   *%eax
  80094e:	83 c4 10             	add    $0x10,%esp
			break;
  800951:	e9 ce 00 00 00       	jmp    800a24 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800956:	83 ec 08             	sub    $0x8,%esp
  800959:	ff 75 0c             	pushl  0xc(%ebp)
  80095c:	6a 30                	push   $0x30
  80095e:	8b 45 08             	mov    0x8(%ebp),%eax
  800961:	ff d0                	call   *%eax
  800963:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800966:	83 ec 08             	sub    $0x8,%esp
  800969:	ff 75 0c             	pushl  0xc(%ebp)
  80096c:	6a 78                	push   $0x78
  80096e:	8b 45 08             	mov    0x8(%ebp),%eax
  800971:	ff d0                	call   *%eax
  800973:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800976:	8b 45 14             	mov    0x14(%ebp),%eax
  800979:	83 c0 04             	add    $0x4,%eax
  80097c:	89 45 14             	mov    %eax,0x14(%ebp)
  80097f:	8b 45 14             	mov    0x14(%ebp),%eax
  800982:	83 e8 04             	sub    $0x4,%eax
  800985:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800987:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80098a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800991:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800998:	eb 1f                	jmp    8009b9 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80099a:	83 ec 08             	sub    $0x8,%esp
  80099d:	ff 75 e8             	pushl  -0x18(%ebp)
  8009a0:	8d 45 14             	lea    0x14(%ebp),%eax
  8009a3:	50                   	push   %eax
  8009a4:	e8 e7 fb ff ff       	call   800590 <getuint>
  8009a9:	83 c4 10             	add    $0x10,%esp
  8009ac:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009af:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8009b2:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8009b9:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8009bd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8009c0:	83 ec 04             	sub    $0x4,%esp
  8009c3:	52                   	push   %edx
  8009c4:	ff 75 e4             	pushl  -0x1c(%ebp)
  8009c7:	50                   	push   %eax
  8009c8:	ff 75 f4             	pushl  -0xc(%ebp)
  8009cb:	ff 75 f0             	pushl  -0x10(%ebp)
  8009ce:	ff 75 0c             	pushl  0xc(%ebp)
  8009d1:	ff 75 08             	pushl  0x8(%ebp)
  8009d4:	e8 00 fb ff ff       	call   8004d9 <printnum>
  8009d9:	83 c4 20             	add    $0x20,%esp
			break;
  8009dc:	eb 46                	jmp    800a24 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8009de:	83 ec 08             	sub    $0x8,%esp
  8009e1:	ff 75 0c             	pushl  0xc(%ebp)
  8009e4:	53                   	push   %ebx
  8009e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e8:	ff d0                	call   *%eax
  8009ea:	83 c4 10             	add    $0x10,%esp
			break;
  8009ed:	eb 35                	jmp    800a24 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8009ef:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  8009f6:	eb 2c                	jmp    800a24 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8009f8:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  8009ff:	eb 23                	jmp    800a24 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800a01:	83 ec 08             	sub    $0x8,%esp
  800a04:	ff 75 0c             	pushl  0xc(%ebp)
  800a07:	6a 25                	push   $0x25
  800a09:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0c:	ff d0                	call   *%eax
  800a0e:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800a11:	ff 4d 10             	decl   0x10(%ebp)
  800a14:	eb 03                	jmp    800a19 <vprintfmt+0x3c3>
  800a16:	ff 4d 10             	decl   0x10(%ebp)
  800a19:	8b 45 10             	mov    0x10(%ebp),%eax
  800a1c:	48                   	dec    %eax
  800a1d:	8a 00                	mov    (%eax),%al
  800a1f:	3c 25                	cmp    $0x25,%al
  800a21:	75 f3                	jne    800a16 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a23:	90                   	nop
		}
	}
  800a24:	e9 35 fc ff ff       	jmp    80065e <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a29:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a2a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a2d:	5b                   	pop    %ebx
  800a2e:	5e                   	pop    %esi
  800a2f:	5d                   	pop    %ebp
  800a30:	c3                   	ret    

00800a31 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a31:	55                   	push   %ebp
  800a32:	89 e5                	mov    %esp,%ebp
  800a34:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a37:	8d 45 10             	lea    0x10(%ebp),%eax
  800a3a:	83 c0 04             	add    $0x4,%eax
  800a3d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a40:	8b 45 10             	mov    0x10(%ebp),%eax
  800a43:	ff 75 f4             	pushl  -0xc(%ebp)
  800a46:	50                   	push   %eax
  800a47:	ff 75 0c             	pushl  0xc(%ebp)
  800a4a:	ff 75 08             	pushl  0x8(%ebp)
  800a4d:	e8 04 fc ff ff       	call   800656 <vprintfmt>
  800a52:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a55:	90                   	nop
  800a56:	c9                   	leave  
  800a57:	c3                   	ret    

00800a58 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a58:	55                   	push   %ebp
  800a59:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a5b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a5e:	8b 40 08             	mov    0x8(%eax),%eax
  800a61:	8d 50 01             	lea    0x1(%eax),%edx
  800a64:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a67:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a6d:	8b 10                	mov    (%eax),%edx
  800a6f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a72:	8b 40 04             	mov    0x4(%eax),%eax
  800a75:	39 c2                	cmp    %eax,%edx
  800a77:	73 12                	jae    800a8b <sprintputch+0x33>
		*b->buf++ = ch;
  800a79:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a7c:	8b 00                	mov    (%eax),%eax
  800a7e:	8d 48 01             	lea    0x1(%eax),%ecx
  800a81:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a84:	89 0a                	mov    %ecx,(%edx)
  800a86:	8b 55 08             	mov    0x8(%ebp),%edx
  800a89:	88 10                	mov    %dl,(%eax)
}
  800a8b:	90                   	nop
  800a8c:	5d                   	pop    %ebp
  800a8d:	c3                   	ret    

00800a8e <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a8e:	55                   	push   %ebp
  800a8f:	89 e5                	mov    %esp,%ebp
  800a91:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a94:	8b 45 08             	mov    0x8(%ebp),%eax
  800a97:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a9d:	8d 50 ff             	lea    -0x1(%eax),%edx
  800aa0:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa3:	01 d0                	add    %edx,%eax
  800aa5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800aa8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800aaf:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ab3:	74 06                	je     800abb <vsnprintf+0x2d>
  800ab5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ab9:	7f 07                	jg     800ac2 <vsnprintf+0x34>
		return -E_INVAL;
  800abb:	b8 03 00 00 00       	mov    $0x3,%eax
  800ac0:	eb 20                	jmp    800ae2 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800ac2:	ff 75 14             	pushl  0x14(%ebp)
  800ac5:	ff 75 10             	pushl  0x10(%ebp)
  800ac8:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800acb:	50                   	push   %eax
  800acc:	68 58 0a 80 00       	push   $0x800a58
  800ad1:	e8 80 fb ff ff       	call   800656 <vprintfmt>
  800ad6:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ad9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800adc:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800adf:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ae2:	c9                   	leave  
  800ae3:	c3                   	ret    

00800ae4 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ae4:	55                   	push   %ebp
  800ae5:	89 e5                	mov    %esp,%ebp
  800ae7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800aea:	8d 45 10             	lea    0x10(%ebp),%eax
  800aed:	83 c0 04             	add    $0x4,%eax
  800af0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800af3:	8b 45 10             	mov    0x10(%ebp),%eax
  800af6:	ff 75 f4             	pushl  -0xc(%ebp)
  800af9:	50                   	push   %eax
  800afa:	ff 75 0c             	pushl  0xc(%ebp)
  800afd:	ff 75 08             	pushl  0x8(%ebp)
  800b00:	e8 89 ff ff ff       	call   800a8e <vsnprintf>
  800b05:	83 c4 10             	add    $0x10,%esp
  800b08:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800b0b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b0e:	c9                   	leave  
  800b0f:	c3                   	ret    

00800b10 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  800b10:	55                   	push   %ebp
  800b11:	89 e5                	mov    %esp,%ebp
  800b13:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  800b16:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b1a:	74 13                	je     800b2f <readline+0x1f>
		cprintf("%s", prompt);
  800b1c:	83 ec 08             	sub    $0x8,%esp
  800b1f:	ff 75 08             	pushl  0x8(%ebp)
  800b22:	68 48 26 80 00       	push   $0x802648
  800b27:	e8 0b f9 ff ff       	call   800437 <cprintf>
  800b2c:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800b2f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800b36:	83 ec 0c             	sub    $0xc,%esp
  800b39:	6a 00                	push   $0x0
  800b3b:	e8 4d 10 00 00       	call   801b8d <iscons>
  800b40:	83 c4 10             	add    $0x10,%esp
  800b43:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800b46:	e8 29 10 00 00       	call   801b74 <getchar>
  800b4b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  800b4e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b52:	79 22                	jns    800b76 <readline+0x66>
			if (c != -E_EOF)
  800b54:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800b58:	0f 84 ad 00 00 00    	je     800c0b <readline+0xfb>
				cprintf("read error: %e\n", c);
  800b5e:	83 ec 08             	sub    $0x8,%esp
  800b61:	ff 75 ec             	pushl  -0x14(%ebp)
  800b64:	68 4b 26 80 00       	push   $0x80264b
  800b69:	e8 c9 f8 ff ff       	call   800437 <cprintf>
  800b6e:	83 c4 10             	add    $0x10,%esp
			break;
  800b71:	e9 95 00 00 00       	jmp    800c0b <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  800b76:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800b7a:	7e 34                	jle    800bb0 <readline+0xa0>
  800b7c:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800b83:	7f 2b                	jg     800bb0 <readline+0xa0>
			if (echoing)
  800b85:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800b89:	74 0e                	je     800b99 <readline+0x89>
				cputchar(c);
  800b8b:	83 ec 0c             	sub    $0xc,%esp
  800b8e:	ff 75 ec             	pushl  -0x14(%ebp)
  800b91:	e8 bf 0f 00 00       	call   801b55 <cputchar>
  800b96:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  800b99:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b9c:	8d 50 01             	lea    0x1(%eax),%edx
  800b9f:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800ba2:	89 c2                	mov    %eax,%edx
  800ba4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ba7:	01 d0                	add    %edx,%eax
  800ba9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800bac:	88 10                	mov    %dl,(%eax)
  800bae:	eb 56                	jmp    800c06 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  800bb0:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800bb4:	75 1f                	jne    800bd5 <readline+0xc5>
  800bb6:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800bba:	7e 19                	jle    800bd5 <readline+0xc5>
			if (echoing)
  800bbc:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800bc0:	74 0e                	je     800bd0 <readline+0xc0>
				cputchar(c);
  800bc2:	83 ec 0c             	sub    $0xc,%esp
  800bc5:	ff 75 ec             	pushl  -0x14(%ebp)
  800bc8:	e8 88 0f 00 00       	call   801b55 <cputchar>
  800bcd:	83 c4 10             	add    $0x10,%esp

			i--;
  800bd0:	ff 4d f4             	decl   -0xc(%ebp)
  800bd3:	eb 31                	jmp    800c06 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  800bd5:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800bd9:	74 0a                	je     800be5 <readline+0xd5>
  800bdb:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800bdf:	0f 85 61 ff ff ff    	jne    800b46 <readline+0x36>
			if (echoing)
  800be5:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800be9:	74 0e                	je     800bf9 <readline+0xe9>
				cputchar(c);
  800beb:	83 ec 0c             	sub    $0xc,%esp
  800bee:	ff 75 ec             	pushl  -0x14(%ebp)
  800bf1:	e8 5f 0f 00 00       	call   801b55 <cputchar>
  800bf6:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  800bf9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800bfc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bff:	01 d0                	add    %edx,%eax
  800c01:	c6 00 00             	movb   $0x0,(%eax)
			break;
  800c04:	eb 06                	jmp    800c0c <readline+0xfc>
		}
	}
  800c06:	e9 3b ff ff ff       	jmp    800b46 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  800c0b:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  800c0c:	90                   	nop
  800c0d:	c9                   	leave  
  800c0e:	c3                   	ret    

00800c0f <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  800c0f:	55                   	push   %ebp
  800c10:	89 e5                	mov    %esp,%ebp
  800c12:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  800c15:	e8 79 09 00 00       	call   801593 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800c1a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c1e:	74 13                	je     800c33 <atomic_readline+0x24>
			cprintf("%s", prompt);
  800c20:	83 ec 08             	sub    $0x8,%esp
  800c23:	ff 75 08             	pushl  0x8(%ebp)
  800c26:	68 48 26 80 00       	push   $0x802648
  800c2b:	e8 07 f8 ff ff       	call   800437 <cprintf>
  800c30:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800c33:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800c3a:	83 ec 0c             	sub    $0xc,%esp
  800c3d:	6a 00                	push   $0x0
  800c3f:	e8 49 0f 00 00       	call   801b8d <iscons>
  800c44:	83 c4 10             	add    $0x10,%esp
  800c47:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800c4a:	e8 25 0f 00 00       	call   801b74 <getchar>
  800c4f:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  800c52:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800c56:	79 22                	jns    800c7a <atomic_readline+0x6b>
				if (c != -E_EOF)
  800c58:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800c5c:	0f 84 ad 00 00 00    	je     800d0f <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  800c62:	83 ec 08             	sub    $0x8,%esp
  800c65:	ff 75 ec             	pushl  -0x14(%ebp)
  800c68:	68 4b 26 80 00       	push   $0x80264b
  800c6d:	e8 c5 f7 ff ff       	call   800437 <cprintf>
  800c72:	83 c4 10             	add    $0x10,%esp
				break;
  800c75:	e9 95 00 00 00       	jmp    800d0f <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  800c7a:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800c7e:	7e 34                	jle    800cb4 <atomic_readline+0xa5>
  800c80:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800c87:	7f 2b                	jg     800cb4 <atomic_readline+0xa5>
				if (echoing)
  800c89:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c8d:	74 0e                	je     800c9d <atomic_readline+0x8e>
					cputchar(c);
  800c8f:	83 ec 0c             	sub    $0xc,%esp
  800c92:	ff 75 ec             	pushl  -0x14(%ebp)
  800c95:	e8 bb 0e 00 00       	call   801b55 <cputchar>
  800c9a:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  800c9d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800ca0:	8d 50 01             	lea    0x1(%eax),%edx
  800ca3:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800ca6:	89 c2                	mov    %eax,%edx
  800ca8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cab:	01 d0                	add    %edx,%eax
  800cad:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800cb0:	88 10                	mov    %dl,(%eax)
  800cb2:	eb 56                	jmp    800d0a <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  800cb4:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800cb8:	75 1f                	jne    800cd9 <atomic_readline+0xca>
  800cba:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800cbe:	7e 19                	jle    800cd9 <atomic_readline+0xca>
				if (echoing)
  800cc0:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800cc4:	74 0e                	je     800cd4 <atomic_readline+0xc5>
					cputchar(c);
  800cc6:	83 ec 0c             	sub    $0xc,%esp
  800cc9:	ff 75 ec             	pushl  -0x14(%ebp)
  800ccc:	e8 84 0e 00 00       	call   801b55 <cputchar>
  800cd1:	83 c4 10             	add    $0x10,%esp
				i--;
  800cd4:	ff 4d f4             	decl   -0xc(%ebp)
  800cd7:	eb 31                	jmp    800d0a <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  800cd9:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800cdd:	74 0a                	je     800ce9 <atomic_readline+0xda>
  800cdf:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800ce3:	0f 85 61 ff ff ff    	jne    800c4a <atomic_readline+0x3b>
				if (echoing)
  800ce9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800ced:	74 0e                	je     800cfd <atomic_readline+0xee>
					cputchar(c);
  800cef:	83 ec 0c             	sub    $0xc,%esp
  800cf2:	ff 75 ec             	pushl  -0x14(%ebp)
  800cf5:	e8 5b 0e 00 00       	call   801b55 <cputchar>
  800cfa:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  800cfd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d00:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d03:	01 d0                	add    %edx,%eax
  800d05:	c6 00 00             	movb   $0x0,(%eax)
				break;
  800d08:	eb 06                	jmp    800d10 <atomic_readline+0x101>
			}
		}
  800d0a:	e9 3b ff ff ff       	jmp    800c4a <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  800d0f:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  800d10:	e8 98 08 00 00       	call   8015ad <sys_unlock_cons>
}
  800d15:	90                   	nop
  800d16:	c9                   	leave  
  800d17:	c3                   	ret    

00800d18 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d18:	55                   	push   %ebp
  800d19:	89 e5                	mov    %esp,%ebp
  800d1b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d1e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d25:	eb 06                	jmp    800d2d <strlen+0x15>
		n++;
  800d27:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d2a:	ff 45 08             	incl   0x8(%ebp)
  800d2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d30:	8a 00                	mov    (%eax),%al
  800d32:	84 c0                	test   %al,%al
  800d34:	75 f1                	jne    800d27 <strlen+0xf>
		n++;
	return n;
  800d36:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d39:	c9                   	leave  
  800d3a:	c3                   	ret    

00800d3b <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d3b:	55                   	push   %ebp
  800d3c:	89 e5                	mov    %esp,%ebp
  800d3e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d41:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d48:	eb 09                	jmp    800d53 <strnlen+0x18>
		n++;
  800d4a:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d4d:	ff 45 08             	incl   0x8(%ebp)
  800d50:	ff 4d 0c             	decl   0xc(%ebp)
  800d53:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d57:	74 09                	je     800d62 <strnlen+0x27>
  800d59:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5c:	8a 00                	mov    (%eax),%al
  800d5e:	84 c0                	test   %al,%al
  800d60:	75 e8                	jne    800d4a <strnlen+0xf>
		n++;
	return n;
  800d62:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d65:	c9                   	leave  
  800d66:	c3                   	ret    

00800d67 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d67:	55                   	push   %ebp
  800d68:	89 e5                	mov    %esp,%ebp
  800d6a:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d70:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d73:	90                   	nop
  800d74:	8b 45 08             	mov    0x8(%ebp),%eax
  800d77:	8d 50 01             	lea    0x1(%eax),%edx
  800d7a:	89 55 08             	mov    %edx,0x8(%ebp)
  800d7d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d80:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d83:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d86:	8a 12                	mov    (%edx),%dl
  800d88:	88 10                	mov    %dl,(%eax)
  800d8a:	8a 00                	mov    (%eax),%al
  800d8c:	84 c0                	test   %al,%al
  800d8e:	75 e4                	jne    800d74 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d90:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d93:	c9                   	leave  
  800d94:	c3                   	ret    

00800d95 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d95:	55                   	push   %ebp
  800d96:	89 e5                	mov    %esp,%ebp
  800d98:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800da1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800da8:	eb 1f                	jmp    800dc9 <strncpy+0x34>
		*dst++ = *src;
  800daa:	8b 45 08             	mov    0x8(%ebp),%eax
  800dad:	8d 50 01             	lea    0x1(%eax),%edx
  800db0:	89 55 08             	mov    %edx,0x8(%ebp)
  800db3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800db6:	8a 12                	mov    (%edx),%dl
  800db8:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800dba:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dbd:	8a 00                	mov    (%eax),%al
  800dbf:	84 c0                	test   %al,%al
  800dc1:	74 03                	je     800dc6 <strncpy+0x31>
			src++;
  800dc3:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800dc6:	ff 45 fc             	incl   -0x4(%ebp)
  800dc9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dcc:	3b 45 10             	cmp    0x10(%ebp),%eax
  800dcf:	72 d9                	jb     800daa <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800dd1:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800dd4:	c9                   	leave  
  800dd5:	c3                   	ret    

00800dd6 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800dd6:	55                   	push   %ebp
  800dd7:	89 e5                	mov    %esp,%ebp
  800dd9:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800ddc:	8b 45 08             	mov    0x8(%ebp),%eax
  800ddf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800de2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800de6:	74 30                	je     800e18 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800de8:	eb 16                	jmp    800e00 <strlcpy+0x2a>
			*dst++ = *src++;
  800dea:	8b 45 08             	mov    0x8(%ebp),%eax
  800ded:	8d 50 01             	lea    0x1(%eax),%edx
  800df0:	89 55 08             	mov    %edx,0x8(%ebp)
  800df3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800df6:	8d 4a 01             	lea    0x1(%edx),%ecx
  800df9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dfc:	8a 12                	mov    (%edx),%dl
  800dfe:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e00:	ff 4d 10             	decl   0x10(%ebp)
  800e03:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e07:	74 09                	je     800e12 <strlcpy+0x3c>
  800e09:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e0c:	8a 00                	mov    (%eax),%al
  800e0e:	84 c0                	test   %al,%al
  800e10:	75 d8                	jne    800dea <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e12:	8b 45 08             	mov    0x8(%ebp),%eax
  800e15:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e18:	8b 55 08             	mov    0x8(%ebp),%edx
  800e1b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e1e:	29 c2                	sub    %eax,%edx
  800e20:	89 d0                	mov    %edx,%eax
}
  800e22:	c9                   	leave  
  800e23:	c3                   	ret    

00800e24 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e24:	55                   	push   %ebp
  800e25:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e27:	eb 06                	jmp    800e2f <strcmp+0xb>
		p++, q++;
  800e29:	ff 45 08             	incl   0x8(%ebp)
  800e2c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e32:	8a 00                	mov    (%eax),%al
  800e34:	84 c0                	test   %al,%al
  800e36:	74 0e                	je     800e46 <strcmp+0x22>
  800e38:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3b:	8a 10                	mov    (%eax),%dl
  800e3d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e40:	8a 00                	mov    (%eax),%al
  800e42:	38 c2                	cmp    %al,%dl
  800e44:	74 e3                	je     800e29 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e46:	8b 45 08             	mov    0x8(%ebp),%eax
  800e49:	8a 00                	mov    (%eax),%al
  800e4b:	0f b6 d0             	movzbl %al,%edx
  800e4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e51:	8a 00                	mov    (%eax),%al
  800e53:	0f b6 c0             	movzbl %al,%eax
  800e56:	29 c2                	sub    %eax,%edx
  800e58:	89 d0                	mov    %edx,%eax
}
  800e5a:	5d                   	pop    %ebp
  800e5b:	c3                   	ret    

00800e5c <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e5c:	55                   	push   %ebp
  800e5d:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e5f:	eb 09                	jmp    800e6a <strncmp+0xe>
		n--, p++, q++;
  800e61:	ff 4d 10             	decl   0x10(%ebp)
  800e64:	ff 45 08             	incl   0x8(%ebp)
  800e67:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e6a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e6e:	74 17                	je     800e87 <strncmp+0x2b>
  800e70:	8b 45 08             	mov    0x8(%ebp),%eax
  800e73:	8a 00                	mov    (%eax),%al
  800e75:	84 c0                	test   %al,%al
  800e77:	74 0e                	je     800e87 <strncmp+0x2b>
  800e79:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7c:	8a 10                	mov    (%eax),%dl
  800e7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e81:	8a 00                	mov    (%eax),%al
  800e83:	38 c2                	cmp    %al,%dl
  800e85:	74 da                	je     800e61 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e87:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e8b:	75 07                	jne    800e94 <strncmp+0x38>
		return 0;
  800e8d:	b8 00 00 00 00       	mov    $0x0,%eax
  800e92:	eb 14                	jmp    800ea8 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e94:	8b 45 08             	mov    0x8(%ebp),%eax
  800e97:	8a 00                	mov    (%eax),%al
  800e99:	0f b6 d0             	movzbl %al,%edx
  800e9c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e9f:	8a 00                	mov    (%eax),%al
  800ea1:	0f b6 c0             	movzbl %al,%eax
  800ea4:	29 c2                	sub    %eax,%edx
  800ea6:	89 d0                	mov    %edx,%eax
}
  800ea8:	5d                   	pop    %ebp
  800ea9:	c3                   	ret    

00800eaa <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800eaa:	55                   	push   %ebp
  800eab:	89 e5                	mov    %esp,%ebp
  800ead:	83 ec 04             	sub    $0x4,%esp
  800eb0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb3:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800eb6:	eb 12                	jmp    800eca <strchr+0x20>
		if (*s == c)
  800eb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebb:	8a 00                	mov    (%eax),%al
  800ebd:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ec0:	75 05                	jne    800ec7 <strchr+0x1d>
			return (char *) s;
  800ec2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec5:	eb 11                	jmp    800ed8 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800ec7:	ff 45 08             	incl   0x8(%ebp)
  800eca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecd:	8a 00                	mov    (%eax),%al
  800ecf:	84 c0                	test   %al,%al
  800ed1:	75 e5                	jne    800eb8 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800ed3:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ed8:	c9                   	leave  
  800ed9:	c3                   	ret    

00800eda <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800eda:	55                   	push   %ebp
  800edb:	89 e5                	mov    %esp,%ebp
  800edd:	83 ec 04             	sub    $0x4,%esp
  800ee0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee3:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ee6:	eb 0d                	jmp    800ef5 <strfind+0x1b>
		if (*s == c)
  800ee8:	8b 45 08             	mov    0x8(%ebp),%eax
  800eeb:	8a 00                	mov    (%eax),%al
  800eed:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ef0:	74 0e                	je     800f00 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800ef2:	ff 45 08             	incl   0x8(%ebp)
  800ef5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef8:	8a 00                	mov    (%eax),%al
  800efa:	84 c0                	test   %al,%al
  800efc:	75 ea                	jne    800ee8 <strfind+0xe>
  800efe:	eb 01                	jmp    800f01 <strfind+0x27>
		if (*s == c)
			break;
  800f00:	90                   	nop
	return (char *) s;
  800f01:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f04:	c9                   	leave  
  800f05:	c3                   	ret    

00800f06 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f06:	55                   	push   %ebp
  800f07:	89 e5                	mov    %esp,%ebp
  800f09:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f12:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f16:	76 63                	jbe    800f7b <memset+0x75>
		uint64 data_block = c;
  800f18:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f1b:	99                   	cltd   
  800f1c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f1f:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f22:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f25:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f28:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f2c:	c1 e0 08             	shl    $0x8,%eax
  800f2f:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f32:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f35:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f38:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f3b:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f3f:	c1 e0 10             	shl    $0x10,%eax
  800f42:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f45:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f48:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f4b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f4e:	89 c2                	mov    %eax,%edx
  800f50:	b8 00 00 00 00       	mov    $0x0,%eax
  800f55:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f58:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f5b:	eb 18                	jmp    800f75 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f5d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f60:	8d 41 08             	lea    0x8(%ecx),%eax
  800f63:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f66:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f69:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f6c:	89 01                	mov    %eax,(%ecx)
  800f6e:	89 51 04             	mov    %edx,0x4(%ecx)
  800f71:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f75:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f79:	77 e2                	ja     800f5d <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f7b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f7f:	74 23                	je     800fa4 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f81:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f84:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f87:	eb 0e                	jmp    800f97 <memset+0x91>
			*p8++ = (uint8)c;
  800f89:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f8c:	8d 50 01             	lea    0x1(%eax),%edx
  800f8f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f92:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f95:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f97:	8b 45 10             	mov    0x10(%ebp),%eax
  800f9a:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f9d:	89 55 10             	mov    %edx,0x10(%ebp)
  800fa0:	85 c0                	test   %eax,%eax
  800fa2:	75 e5                	jne    800f89 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fa4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fa7:	c9                   	leave  
  800fa8:	c3                   	ret    

00800fa9 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800fa9:	55                   	push   %ebp
  800faa:	89 e5                	mov    %esp,%ebp
  800fac:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800faf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fb2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800fb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800fbb:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fbf:	76 24                	jbe    800fe5 <memcpy+0x3c>
		while(n >= 8){
  800fc1:	eb 1c                	jmp    800fdf <memcpy+0x36>
			*d64 = *s64;
  800fc3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fc6:	8b 50 04             	mov    0x4(%eax),%edx
  800fc9:	8b 00                	mov    (%eax),%eax
  800fcb:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800fce:	89 01                	mov    %eax,(%ecx)
  800fd0:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800fd3:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800fd7:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800fdb:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800fdf:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fe3:	77 de                	ja     800fc3 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800fe5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fe9:	74 31                	je     80101c <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800feb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fee:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800ff1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ff4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800ff7:	eb 16                	jmp    80100f <memcpy+0x66>
			*d8++ = *s8++;
  800ff9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ffc:	8d 50 01             	lea    0x1(%eax),%edx
  800fff:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801002:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801005:	8d 4a 01             	lea    0x1(%edx),%ecx
  801008:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80100b:	8a 12                	mov    (%edx),%dl
  80100d:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80100f:	8b 45 10             	mov    0x10(%ebp),%eax
  801012:	8d 50 ff             	lea    -0x1(%eax),%edx
  801015:	89 55 10             	mov    %edx,0x10(%ebp)
  801018:	85 c0                	test   %eax,%eax
  80101a:	75 dd                	jne    800ff9 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80101c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80101f:	c9                   	leave  
  801020:	c3                   	ret    

00801021 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801021:	55                   	push   %ebp
  801022:	89 e5                	mov    %esp,%ebp
  801024:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801027:	8b 45 0c             	mov    0xc(%ebp),%eax
  80102a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80102d:	8b 45 08             	mov    0x8(%ebp),%eax
  801030:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801033:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801036:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801039:	73 50                	jae    80108b <memmove+0x6a>
  80103b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80103e:	8b 45 10             	mov    0x10(%ebp),%eax
  801041:	01 d0                	add    %edx,%eax
  801043:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801046:	76 43                	jbe    80108b <memmove+0x6a>
		s += n;
  801048:	8b 45 10             	mov    0x10(%ebp),%eax
  80104b:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80104e:	8b 45 10             	mov    0x10(%ebp),%eax
  801051:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801054:	eb 10                	jmp    801066 <memmove+0x45>
			*--d = *--s;
  801056:	ff 4d f8             	decl   -0x8(%ebp)
  801059:	ff 4d fc             	decl   -0x4(%ebp)
  80105c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80105f:	8a 10                	mov    (%eax),%dl
  801061:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801064:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801066:	8b 45 10             	mov    0x10(%ebp),%eax
  801069:	8d 50 ff             	lea    -0x1(%eax),%edx
  80106c:	89 55 10             	mov    %edx,0x10(%ebp)
  80106f:	85 c0                	test   %eax,%eax
  801071:	75 e3                	jne    801056 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801073:	eb 23                	jmp    801098 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801075:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801078:	8d 50 01             	lea    0x1(%eax),%edx
  80107b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80107e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801081:	8d 4a 01             	lea    0x1(%edx),%ecx
  801084:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801087:	8a 12                	mov    (%edx),%dl
  801089:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80108b:	8b 45 10             	mov    0x10(%ebp),%eax
  80108e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801091:	89 55 10             	mov    %edx,0x10(%ebp)
  801094:	85 c0                	test   %eax,%eax
  801096:	75 dd                	jne    801075 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801098:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80109b:	c9                   	leave  
  80109c:	c3                   	ret    

0080109d <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80109d:	55                   	push   %ebp
  80109e:	89 e5                	mov    %esp,%ebp
  8010a0:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ac:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010af:	eb 2a                	jmp    8010db <memcmp+0x3e>
		if (*s1 != *s2)
  8010b1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010b4:	8a 10                	mov    (%eax),%dl
  8010b6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010b9:	8a 00                	mov    (%eax),%al
  8010bb:	38 c2                	cmp    %al,%dl
  8010bd:	74 16                	je     8010d5 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010bf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010c2:	8a 00                	mov    (%eax),%al
  8010c4:	0f b6 d0             	movzbl %al,%edx
  8010c7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ca:	8a 00                	mov    (%eax),%al
  8010cc:	0f b6 c0             	movzbl %al,%eax
  8010cf:	29 c2                	sub    %eax,%edx
  8010d1:	89 d0                	mov    %edx,%eax
  8010d3:	eb 18                	jmp    8010ed <memcmp+0x50>
		s1++, s2++;
  8010d5:	ff 45 fc             	incl   -0x4(%ebp)
  8010d8:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8010db:	8b 45 10             	mov    0x10(%ebp),%eax
  8010de:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010e1:	89 55 10             	mov    %edx,0x10(%ebp)
  8010e4:	85 c0                	test   %eax,%eax
  8010e6:	75 c9                	jne    8010b1 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010e8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010ed:	c9                   	leave  
  8010ee:	c3                   	ret    

008010ef <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8010ef:	55                   	push   %ebp
  8010f0:	89 e5                	mov    %esp,%ebp
  8010f2:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010f5:	8b 55 08             	mov    0x8(%ebp),%edx
  8010f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8010fb:	01 d0                	add    %edx,%eax
  8010fd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801100:	eb 15                	jmp    801117 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801102:	8b 45 08             	mov    0x8(%ebp),%eax
  801105:	8a 00                	mov    (%eax),%al
  801107:	0f b6 d0             	movzbl %al,%edx
  80110a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110d:	0f b6 c0             	movzbl %al,%eax
  801110:	39 c2                	cmp    %eax,%edx
  801112:	74 0d                	je     801121 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801114:	ff 45 08             	incl   0x8(%ebp)
  801117:	8b 45 08             	mov    0x8(%ebp),%eax
  80111a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80111d:	72 e3                	jb     801102 <memfind+0x13>
  80111f:	eb 01                	jmp    801122 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801121:	90                   	nop
	return (void *) s;
  801122:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801125:	c9                   	leave  
  801126:	c3                   	ret    

00801127 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801127:	55                   	push   %ebp
  801128:	89 e5                	mov    %esp,%ebp
  80112a:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80112d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801134:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80113b:	eb 03                	jmp    801140 <strtol+0x19>
		s++;
  80113d:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801140:	8b 45 08             	mov    0x8(%ebp),%eax
  801143:	8a 00                	mov    (%eax),%al
  801145:	3c 20                	cmp    $0x20,%al
  801147:	74 f4                	je     80113d <strtol+0x16>
  801149:	8b 45 08             	mov    0x8(%ebp),%eax
  80114c:	8a 00                	mov    (%eax),%al
  80114e:	3c 09                	cmp    $0x9,%al
  801150:	74 eb                	je     80113d <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801152:	8b 45 08             	mov    0x8(%ebp),%eax
  801155:	8a 00                	mov    (%eax),%al
  801157:	3c 2b                	cmp    $0x2b,%al
  801159:	75 05                	jne    801160 <strtol+0x39>
		s++;
  80115b:	ff 45 08             	incl   0x8(%ebp)
  80115e:	eb 13                	jmp    801173 <strtol+0x4c>
	else if (*s == '-')
  801160:	8b 45 08             	mov    0x8(%ebp),%eax
  801163:	8a 00                	mov    (%eax),%al
  801165:	3c 2d                	cmp    $0x2d,%al
  801167:	75 0a                	jne    801173 <strtol+0x4c>
		s++, neg = 1;
  801169:	ff 45 08             	incl   0x8(%ebp)
  80116c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801173:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801177:	74 06                	je     80117f <strtol+0x58>
  801179:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80117d:	75 20                	jne    80119f <strtol+0x78>
  80117f:	8b 45 08             	mov    0x8(%ebp),%eax
  801182:	8a 00                	mov    (%eax),%al
  801184:	3c 30                	cmp    $0x30,%al
  801186:	75 17                	jne    80119f <strtol+0x78>
  801188:	8b 45 08             	mov    0x8(%ebp),%eax
  80118b:	40                   	inc    %eax
  80118c:	8a 00                	mov    (%eax),%al
  80118e:	3c 78                	cmp    $0x78,%al
  801190:	75 0d                	jne    80119f <strtol+0x78>
		s += 2, base = 16;
  801192:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801196:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80119d:	eb 28                	jmp    8011c7 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80119f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011a3:	75 15                	jne    8011ba <strtol+0x93>
  8011a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a8:	8a 00                	mov    (%eax),%al
  8011aa:	3c 30                	cmp    $0x30,%al
  8011ac:	75 0c                	jne    8011ba <strtol+0x93>
		s++, base = 8;
  8011ae:	ff 45 08             	incl   0x8(%ebp)
  8011b1:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011b8:	eb 0d                	jmp    8011c7 <strtol+0xa0>
	else if (base == 0)
  8011ba:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011be:	75 07                	jne    8011c7 <strtol+0xa0>
		base = 10;
  8011c0:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ca:	8a 00                	mov    (%eax),%al
  8011cc:	3c 2f                	cmp    $0x2f,%al
  8011ce:	7e 19                	jle    8011e9 <strtol+0xc2>
  8011d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d3:	8a 00                	mov    (%eax),%al
  8011d5:	3c 39                	cmp    $0x39,%al
  8011d7:	7f 10                	jg     8011e9 <strtol+0xc2>
			dig = *s - '0';
  8011d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dc:	8a 00                	mov    (%eax),%al
  8011de:	0f be c0             	movsbl %al,%eax
  8011e1:	83 e8 30             	sub    $0x30,%eax
  8011e4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011e7:	eb 42                	jmp    80122b <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ec:	8a 00                	mov    (%eax),%al
  8011ee:	3c 60                	cmp    $0x60,%al
  8011f0:	7e 19                	jle    80120b <strtol+0xe4>
  8011f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f5:	8a 00                	mov    (%eax),%al
  8011f7:	3c 7a                	cmp    $0x7a,%al
  8011f9:	7f 10                	jg     80120b <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fe:	8a 00                	mov    (%eax),%al
  801200:	0f be c0             	movsbl %al,%eax
  801203:	83 e8 57             	sub    $0x57,%eax
  801206:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801209:	eb 20                	jmp    80122b <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80120b:	8b 45 08             	mov    0x8(%ebp),%eax
  80120e:	8a 00                	mov    (%eax),%al
  801210:	3c 40                	cmp    $0x40,%al
  801212:	7e 39                	jle    80124d <strtol+0x126>
  801214:	8b 45 08             	mov    0x8(%ebp),%eax
  801217:	8a 00                	mov    (%eax),%al
  801219:	3c 5a                	cmp    $0x5a,%al
  80121b:	7f 30                	jg     80124d <strtol+0x126>
			dig = *s - 'A' + 10;
  80121d:	8b 45 08             	mov    0x8(%ebp),%eax
  801220:	8a 00                	mov    (%eax),%al
  801222:	0f be c0             	movsbl %al,%eax
  801225:	83 e8 37             	sub    $0x37,%eax
  801228:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80122b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80122e:	3b 45 10             	cmp    0x10(%ebp),%eax
  801231:	7d 19                	jge    80124c <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801233:	ff 45 08             	incl   0x8(%ebp)
  801236:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801239:	0f af 45 10          	imul   0x10(%ebp),%eax
  80123d:	89 c2                	mov    %eax,%edx
  80123f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801242:	01 d0                	add    %edx,%eax
  801244:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801247:	e9 7b ff ff ff       	jmp    8011c7 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80124c:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80124d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801251:	74 08                	je     80125b <strtol+0x134>
		*endptr = (char *) s;
  801253:	8b 45 0c             	mov    0xc(%ebp),%eax
  801256:	8b 55 08             	mov    0x8(%ebp),%edx
  801259:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80125b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80125f:	74 07                	je     801268 <strtol+0x141>
  801261:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801264:	f7 d8                	neg    %eax
  801266:	eb 03                	jmp    80126b <strtol+0x144>
  801268:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80126b:	c9                   	leave  
  80126c:	c3                   	ret    

0080126d <ltostr>:

void
ltostr(long value, char *str)
{
  80126d:	55                   	push   %ebp
  80126e:	89 e5                	mov    %esp,%ebp
  801270:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801273:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80127a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801281:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801285:	79 13                	jns    80129a <ltostr+0x2d>
	{
		neg = 1;
  801287:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80128e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801291:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801294:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801297:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80129a:	8b 45 08             	mov    0x8(%ebp),%eax
  80129d:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012a2:	99                   	cltd   
  8012a3:	f7 f9                	idiv   %ecx
  8012a5:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012a8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ab:	8d 50 01             	lea    0x1(%eax),%edx
  8012ae:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012b1:	89 c2                	mov    %eax,%edx
  8012b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b6:	01 d0                	add    %edx,%eax
  8012b8:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012bb:	83 c2 30             	add    $0x30,%edx
  8012be:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012c0:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012c3:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012c8:	f7 e9                	imul   %ecx
  8012ca:	c1 fa 02             	sar    $0x2,%edx
  8012cd:	89 c8                	mov    %ecx,%eax
  8012cf:	c1 f8 1f             	sar    $0x1f,%eax
  8012d2:	29 c2                	sub    %eax,%edx
  8012d4:	89 d0                	mov    %edx,%eax
  8012d6:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8012d9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012dd:	75 bb                	jne    80129a <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8012df:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012e6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012e9:	48                   	dec    %eax
  8012ea:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8012ed:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012f1:	74 3d                	je     801330 <ltostr+0xc3>
		start = 1 ;
  8012f3:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012fa:	eb 34                	jmp    801330 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012fc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801302:	01 d0                	add    %edx,%eax
  801304:	8a 00                	mov    (%eax),%al
  801306:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801309:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80130c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80130f:	01 c2                	add    %eax,%edx
  801311:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801314:	8b 45 0c             	mov    0xc(%ebp),%eax
  801317:	01 c8                	add    %ecx,%eax
  801319:	8a 00                	mov    (%eax),%al
  80131b:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80131d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801320:	8b 45 0c             	mov    0xc(%ebp),%eax
  801323:	01 c2                	add    %eax,%edx
  801325:	8a 45 eb             	mov    -0x15(%ebp),%al
  801328:	88 02                	mov    %al,(%edx)
		start++ ;
  80132a:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80132d:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801330:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801333:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801336:	7c c4                	jl     8012fc <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801338:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80133b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80133e:	01 d0                	add    %edx,%eax
  801340:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801343:	90                   	nop
  801344:	c9                   	leave  
  801345:	c3                   	ret    

00801346 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801346:	55                   	push   %ebp
  801347:	89 e5                	mov    %esp,%ebp
  801349:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80134c:	ff 75 08             	pushl  0x8(%ebp)
  80134f:	e8 c4 f9 ff ff       	call   800d18 <strlen>
  801354:	83 c4 04             	add    $0x4,%esp
  801357:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80135a:	ff 75 0c             	pushl  0xc(%ebp)
  80135d:	e8 b6 f9 ff ff       	call   800d18 <strlen>
  801362:	83 c4 04             	add    $0x4,%esp
  801365:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801368:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80136f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801376:	eb 17                	jmp    80138f <strcconcat+0x49>
		final[s] = str1[s] ;
  801378:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80137b:	8b 45 10             	mov    0x10(%ebp),%eax
  80137e:	01 c2                	add    %eax,%edx
  801380:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801383:	8b 45 08             	mov    0x8(%ebp),%eax
  801386:	01 c8                	add    %ecx,%eax
  801388:	8a 00                	mov    (%eax),%al
  80138a:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80138c:	ff 45 fc             	incl   -0x4(%ebp)
  80138f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801392:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801395:	7c e1                	jl     801378 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801397:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80139e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013a5:	eb 1f                	jmp    8013c6 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013a7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013aa:	8d 50 01             	lea    0x1(%eax),%edx
  8013ad:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013b0:	89 c2                	mov    %eax,%edx
  8013b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b5:	01 c2                	add    %eax,%edx
  8013b7:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013bd:	01 c8                	add    %ecx,%eax
  8013bf:	8a 00                	mov    (%eax),%al
  8013c1:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013c3:	ff 45 f8             	incl   -0x8(%ebp)
  8013c6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013c9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013cc:	7c d9                	jl     8013a7 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8013ce:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8013d4:	01 d0                	add    %edx,%eax
  8013d6:	c6 00 00             	movb   $0x0,(%eax)
}
  8013d9:	90                   	nop
  8013da:	c9                   	leave  
  8013db:	c3                   	ret    

008013dc <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8013dc:	55                   	push   %ebp
  8013dd:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8013df:	8b 45 14             	mov    0x14(%ebp),%eax
  8013e2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013e8:	8b 45 14             	mov    0x14(%ebp),%eax
  8013eb:	8b 00                	mov    (%eax),%eax
  8013ed:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8013f7:	01 d0                	add    %edx,%eax
  8013f9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013ff:	eb 0c                	jmp    80140d <strsplit+0x31>
			*string++ = 0;
  801401:	8b 45 08             	mov    0x8(%ebp),%eax
  801404:	8d 50 01             	lea    0x1(%eax),%edx
  801407:	89 55 08             	mov    %edx,0x8(%ebp)
  80140a:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80140d:	8b 45 08             	mov    0x8(%ebp),%eax
  801410:	8a 00                	mov    (%eax),%al
  801412:	84 c0                	test   %al,%al
  801414:	74 18                	je     80142e <strsplit+0x52>
  801416:	8b 45 08             	mov    0x8(%ebp),%eax
  801419:	8a 00                	mov    (%eax),%al
  80141b:	0f be c0             	movsbl %al,%eax
  80141e:	50                   	push   %eax
  80141f:	ff 75 0c             	pushl  0xc(%ebp)
  801422:	e8 83 fa ff ff       	call   800eaa <strchr>
  801427:	83 c4 08             	add    $0x8,%esp
  80142a:	85 c0                	test   %eax,%eax
  80142c:	75 d3                	jne    801401 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80142e:	8b 45 08             	mov    0x8(%ebp),%eax
  801431:	8a 00                	mov    (%eax),%al
  801433:	84 c0                	test   %al,%al
  801435:	74 5a                	je     801491 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801437:	8b 45 14             	mov    0x14(%ebp),%eax
  80143a:	8b 00                	mov    (%eax),%eax
  80143c:	83 f8 0f             	cmp    $0xf,%eax
  80143f:	75 07                	jne    801448 <strsplit+0x6c>
		{
			return 0;
  801441:	b8 00 00 00 00       	mov    $0x0,%eax
  801446:	eb 66                	jmp    8014ae <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801448:	8b 45 14             	mov    0x14(%ebp),%eax
  80144b:	8b 00                	mov    (%eax),%eax
  80144d:	8d 48 01             	lea    0x1(%eax),%ecx
  801450:	8b 55 14             	mov    0x14(%ebp),%edx
  801453:	89 0a                	mov    %ecx,(%edx)
  801455:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80145c:	8b 45 10             	mov    0x10(%ebp),%eax
  80145f:	01 c2                	add    %eax,%edx
  801461:	8b 45 08             	mov    0x8(%ebp),%eax
  801464:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801466:	eb 03                	jmp    80146b <strsplit+0x8f>
			string++;
  801468:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80146b:	8b 45 08             	mov    0x8(%ebp),%eax
  80146e:	8a 00                	mov    (%eax),%al
  801470:	84 c0                	test   %al,%al
  801472:	74 8b                	je     8013ff <strsplit+0x23>
  801474:	8b 45 08             	mov    0x8(%ebp),%eax
  801477:	8a 00                	mov    (%eax),%al
  801479:	0f be c0             	movsbl %al,%eax
  80147c:	50                   	push   %eax
  80147d:	ff 75 0c             	pushl  0xc(%ebp)
  801480:	e8 25 fa ff ff       	call   800eaa <strchr>
  801485:	83 c4 08             	add    $0x8,%esp
  801488:	85 c0                	test   %eax,%eax
  80148a:	74 dc                	je     801468 <strsplit+0x8c>
			string++;
	}
  80148c:	e9 6e ff ff ff       	jmp    8013ff <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801491:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801492:	8b 45 14             	mov    0x14(%ebp),%eax
  801495:	8b 00                	mov    (%eax),%eax
  801497:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80149e:	8b 45 10             	mov    0x10(%ebp),%eax
  8014a1:	01 d0                	add    %edx,%eax
  8014a3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014a9:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014ae:	c9                   	leave  
  8014af:	c3                   	ret    

008014b0 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014b0:	55                   	push   %ebp
  8014b1:	89 e5                	mov    %esp,%ebp
  8014b3:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014bc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014c3:	eb 4a                	jmp    80150f <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014c5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014cb:	01 c2                	add    %eax,%edx
  8014cd:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d3:	01 c8                	add    %ecx,%eax
  8014d5:	8a 00                	mov    (%eax),%al
  8014d7:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8014d9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014df:	01 d0                	add    %edx,%eax
  8014e1:	8a 00                	mov    (%eax),%al
  8014e3:	3c 40                	cmp    $0x40,%al
  8014e5:	7e 25                	jle    80150c <str2lower+0x5c>
  8014e7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ed:	01 d0                	add    %edx,%eax
  8014ef:	8a 00                	mov    (%eax),%al
  8014f1:	3c 5a                	cmp    $0x5a,%al
  8014f3:	7f 17                	jg     80150c <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014f5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014fb:	01 d0                	add    %edx,%eax
  8014fd:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801500:	8b 55 08             	mov    0x8(%ebp),%edx
  801503:	01 ca                	add    %ecx,%edx
  801505:	8a 12                	mov    (%edx),%dl
  801507:	83 c2 20             	add    $0x20,%edx
  80150a:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80150c:	ff 45 fc             	incl   -0x4(%ebp)
  80150f:	ff 75 0c             	pushl  0xc(%ebp)
  801512:	e8 01 f8 ff ff       	call   800d18 <strlen>
  801517:	83 c4 04             	add    $0x4,%esp
  80151a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80151d:	7f a6                	jg     8014c5 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80151f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801522:	c9                   	leave  
  801523:	c3                   	ret    

00801524 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801524:	55                   	push   %ebp
  801525:	89 e5                	mov    %esp,%ebp
  801527:	57                   	push   %edi
  801528:	56                   	push   %esi
  801529:	53                   	push   %ebx
  80152a:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80152d:	8b 45 08             	mov    0x8(%ebp),%eax
  801530:	8b 55 0c             	mov    0xc(%ebp),%edx
  801533:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801536:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801539:	8b 7d 18             	mov    0x18(%ebp),%edi
  80153c:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80153f:	cd 30                	int    $0x30
  801541:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801544:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801547:	83 c4 10             	add    $0x10,%esp
  80154a:	5b                   	pop    %ebx
  80154b:	5e                   	pop    %esi
  80154c:	5f                   	pop    %edi
  80154d:	5d                   	pop    %ebp
  80154e:	c3                   	ret    

0080154f <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80154f:	55                   	push   %ebp
  801550:	89 e5                	mov    %esp,%ebp
  801552:	83 ec 04             	sub    $0x4,%esp
  801555:	8b 45 10             	mov    0x10(%ebp),%eax
  801558:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80155b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80155e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801562:	8b 45 08             	mov    0x8(%ebp),%eax
  801565:	6a 00                	push   $0x0
  801567:	51                   	push   %ecx
  801568:	52                   	push   %edx
  801569:	ff 75 0c             	pushl  0xc(%ebp)
  80156c:	50                   	push   %eax
  80156d:	6a 00                	push   $0x0
  80156f:	e8 b0 ff ff ff       	call   801524 <syscall>
  801574:	83 c4 18             	add    $0x18,%esp
}
  801577:	90                   	nop
  801578:	c9                   	leave  
  801579:	c3                   	ret    

0080157a <sys_cgetc>:

int
sys_cgetc(void)
{
  80157a:	55                   	push   %ebp
  80157b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80157d:	6a 00                	push   $0x0
  80157f:	6a 00                	push   $0x0
  801581:	6a 00                	push   $0x0
  801583:	6a 00                	push   $0x0
  801585:	6a 00                	push   $0x0
  801587:	6a 02                	push   $0x2
  801589:	e8 96 ff ff ff       	call   801524 <syscall>
  80158e:	83 c4 18             	add    $0x18,%esp
}
  801591:	c9                   	leave  
  801592:	c3                   	ret    

00801593 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801593:	55                   	push   %ebp
  801594:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801596:	6a 00                	push   $0x0
  801598:	6a 00                	push   $0x0
  80159a:	6a 00                	push   $0x0
  80159c:	6a 00                	push   $0x0
  80159e:	6a 00                	push   $0x0
  8015a0:	6a 03                	push   $0x3
  8015a2:	e8 7d ff ff ff       	call   801524 <syscall>
  8015a7:	83 c4 18             	add    $0x18,%esp
}
  8015aa:	90                   	nop
  8015ab:	c9                   	leave  
  8015ac:	c3                   	ret    

008015ad <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8015ad:	55                   	push   %ebp
  8015ae:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8015b0:	6a 00                	push   $0x0
  8015b2:	6a 00                	push   $0x0
  8015b4:	6a 00                	push   $0x0
  8015b6:	6a 00                	push   $0x0
  8015b8:	6a 00                	push   $0x0
  8015ba:	6a 04                	push   $0x4
  8015bc:	e8 63 ff ff ff       	call   801524 <syscall>
  8015c1:	83 c4 18             	add    $0x18,%esp
}
  8015c4:	90                   	nop
  8015c5:	c9                   	leave  
  8015c6:	c3                   	ret    

008015c7 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8015c7:	55                   	push   %ebp
  8015c8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8015ca:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d0:	6a 00                	push   $0x0
  8015d2:	6a 00                	push   $0x0
  8015d4:	6a 00                	push   $0x0
  8015d6:	52                   	push   %edx
  8015d7:	50                   	push   %eax
  8015d8:	6a 08                	push   $0x8
  8015da:	e8 45 ff ff ff       	call   801524 <syscall>
  8015df:	83 c4 18             	add    $0x18,%esp
}
  8015e2:	c9                   	leave  
  8015e3:	c3                   	ret    

008015e4 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8015e4:	55                   	push   %ebp
  8015e5:	89 e5                	mov    %esp,%ebp
  8015e7:	56                   	push   %esi
  8015e8:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8015e9:	8b 75 18             	mov    0x18(%ebp),%esi
  8015ec:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8015ef:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8015f2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f8:	56                   	push   %esi
  8015f9:	53                   	push   %ebx
  8015fa:	51                   	push   %ecx
  8015fb:	52                   	push   %edx
  8015fc:	50                   	push   %eax
  8015fd:	6a 09                	push   $0x9
  8015ff:	e8 20 ff ff ff       	call   801524 <syscall>
  801604:	83 c4 18             	add    $0x18,%esp
}
  801607:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80160a:	5b                   	pop    %ebx
  80160b:	5e                   	pop    %esi
  80160c:	5d                   	pop    %ebp
  80160d:	c3                   	ret    

0080160e <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80160e:	55                   	push   %ebp
  80160f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801611:	6a 00                	push   $0x0
  801613:	6a 00                	push   $0x0
  801615:	6a 00                	push   $0x0
  801617:	6a 00                	push   $0x0
  801619:	ff 75 08             	pushl  0x8(%ebp)
  80161c:	6a 0a                	push   $0xa
  80161e:	e8 01 ff ff ff       	call   801524 <syscall>
  801623:	83 c4 18             	add    $0x18,%esp
}
  801626:	c9                   	leave  
  801627:	c3                   	ret    

00801628 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801628:	55                   	push   %ebp
  801629:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80162b:	6a 00                	push   $0x0
  80162d:	6a 00                	push   $0x0
  80162f:	6a 00                	push   $0x0
  801631:	ff 75 0c             	pushl  0xc(%ebp)
  801634:	ff 75 08             	pushl  0x8(%ebp)
  801637:	6a 0b                	push   $0xb
  801639:	e8 e6 fe ff ff       	call   801524 <syscall>
  80163e:	83 c4 18             	add    $0x18,%esp
}
  801641:	c9                   	leave  
  801642:	c3                   	ret    

00801643 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801643:	55                   	push   %ebp
  801644:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801646:	6a 00                	push   $0x0
  801648:	6a 00                	push   $0x0
  80164a:	6a 00                	push   $0x0
  80164c:	6a 00                	push   $0x0
  80164e:	6a 00                	push   $0x0
  801650:	6a 0c                	push   $0xc
  801652:	e8 cd fe ff ff       	call   801524 <syscall>
  801657:	83 c4 18             	add    $0x18,%esp
}
  80165a:	c9                   	leave  
  80165b:	c3                   	ret    

0080165c <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80165c:	55                   	push   %ebp
  80165d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80165f:	6a 00                	push   $0x0
  801661:	6a 00                	push   $0x0
  801663:	6a 00                	push   $0x0
  801665:	6a 00                	push   $0x0
  801667:	6a 00                	push   $0x0
  801669:	6a 0d                	push   $0xd
  80166b:	e8 b4 fe ff ff       	call   801524 <syscall>
  801670:	83 c4 18             	add    $0x18,%esp
}
  801673:	c9                   	leave  
  801674:	c3                   	ret    

00801675 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801675:	55                   	push   %ebp
  801676:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801678:	6a 00                	push   $0x0
  80167a:	6a 00                	push   $0x0
  80167c:	6a 00                	push   $0x0
  80167e:	6a 00                	push   $0x0
  801680:	6a 00                	push   $0x0
  801682:	6a 0e                	push   $0xe
  801684:	e8 9b fe ff ff       	call   801524 <syscall>
  801689:	83 c4 18             	add    $0x18,%esp
}
  80168c:	c9                   	leave  
  80168d:	c3                   	ret    

0080168e <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80168e:	55                   	push   %ebp
  80168f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801691:	6a 00                	push   $0x0
  801693:	6a 00                	push   $0x0
  801695:	6a 00                	push   $0x0
  801697:	6a 00                	push   $0x0
  801699:	6a 00                	push   $0x0
  80169b:	6a 0f                	push   $0xf
  80169d:	e8 82 fe ff ff       	call   801524 <syscall>
  8016a2:	83 c4 18             	add    $0x18,%esp
}
  8016a5:	c9                   	leave  
  8016a6:	c3                   	ret    

008016a7 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8016a7:	55                   	push   %ebp
  8016a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8016aa:	6a 00                	push   $0x0
  8016ac:	6a 00                	push   $0x0
  8016ae:	6a 00                	push   $0x0
  8016b0:	6a 00                	push   $0x0
  8016b2:	ff 75 08             	pushl  0x8(%ebp)
  8016b5:	6a 10                	push   $0x10
  8016b7:	e8 68 fe ff ff       	call   801524 <syscall>
  8016bc:	83 c4 18             	add    $0x18,%esp
}
  8016bf:	c9                   	leave  
  8016c0:	c3                   	ret    

008016c1 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8016c1:	55                   	push   %ebp
  8016c2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8016c4:	6a 00                	push   $0x0
  8016c6:	6a 00                	push   $0x0
  8016c8:	6a 00                	push   $0x0
  8016ca:	6a 00                	push   $0x0
  8016cc:	6a 00                	push   $0x0
  8016ce:	6a 11                	push   $0x11
  8016d0:	e8 4f fe ff ff       	call   801524 <syscall>
  8016d5:	83 c4 18             	add    $0x18,%esp
}
  8016d8:	90                   	nop
  8016d9:	c9                   	leave  
  8016da:	c3                   	ret    

008016db <sys_cputc>:

void
sys_cputc(const char c)
{
  8016db:	55                   	push   %ebp
  8016dc:	89 e5                	mov    %esp,%ebp
  8016de:	83 ec 04             	sub    $0x4,%esp
  8016e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8016e7:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016eb:	6a 00                	push   $0x0
  8016ed:	6a 00                	push   $0x0
  8016ef:	6a 00                	push   $0x0
  8016f1:	6a 00                	push   $0x0
  8016f3:	50                   	push   %eax
  8016f4:	6a 01                	push   $0x1
  8016f6:	e8 29 fe ff ff       	call   801524 <syscall>
  8016fb:	83 c4 18             	add    $0x18,%esp
}
  8016fe:	90                   	nop
  8016ff:	c9                   	leave  
  801700:	c3                   	ret    

00801701 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801701:	55                   	push   %ebp
  801702:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801704:	6a 00                	push   $0x0
  801706:	6a 00                	push   $0x0
  801708:	6a 00                	push   $0x0
  80170a:	6a 00                	push   $0x0
  80170c:	6a 00                	push   $0x0
  80170e:	6a 14                	push   $0x14
  801710:	e8 0f fe ff ff       	call   801524 <syscall>
  801715:	83 c4 18             	add    $0x18,%esp
}
  801718:	90                   	nop
  801719:	c9                   	leave  
  80171a:	c3                   	ret    

0080171b <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80171b:	55                   	push   %ebp
  80171c:	89 e5                	mov    %esp,%ebp
  80171e:	83 ec 04             	sub    $0x4,%esp
  801721:	8b 45 10             	mov    0x10(%ebp),%eax
  801724:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801727:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80172a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80172e:	8b 45 08             	mov    0x8(%ebp),%eax
  801731:	6a 00                	push   $0x0
  801733:	51                   	push   %ecx
  801734:	52                   	push   %edx
  801735:	ff 75 0c             	pushl  0xc(%ebp)
  801738:	50                   	push   %eax
  801739:	6a 15                	push   $0x15
  80173b:	e8 e4 fd ff ff       	call   801524 <syscall>
  801740:	83 c4 18             	add    $0x18,%esp
}
  801743:	c9                   	leave  
  801744:	c3                   	ret    

00801745 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801745:	55                   	push   %ebp
  801746:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801748:	8b 55 10             	mov    0x10(%ebp),%edx
  80174b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80174e:	6a 00                	push   $0x0
  801750:	6a 00                	push   $0x0
  801752:	52                   	push   %edx
  801753:	50                   	push   %eax
  801754:	ff 75 08             	pushl  0x8(%ebp)
  801757:	6a 16                	push   $0x16
  801759:	e8 c6 fd ff ff       	call   801524 <syscall>
  80175e:	83 c4 18             	add    $0x18,%esp
}
  801761:	c9                   	leave  
  801762:	c3                   	ret    

00801763 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801763:	55                   	push   %ebp
  801764:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801766:	8b 55 0c             	mov    0xc(%ebp),%edx
  801769:	8b 45 08             	mov    0x8(%ebp),%eax
  80176c:	6a 00                	push   $0x0
  80176e:	6a 00                	push   $0x0
  801770:	6a 00                	push   $0x0
  801772:	52                   	push   %edx
  801773:	50                   	push   %eax
  801774:	6a 17                	push   $0x17
  801776:	e8 a9 fd ff ff       	call   801524 <syscall>
  80177b:	83 c4 18             	add    $0x18,%esp
}
  80177e:	c9                   	leave  
  80177f:	c3                   	ret    

00801780 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801780:	55                   	push   %ebp
  801781:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801783:	8b 55 0c             	mov    0xc(%ebp),%edx
  801786:	8b 45 08             	mov    0x8(%ebp),%eax
  801789:	6a 00                	push   $0x0
  80178b:	6a 00                	push   $0x0
  80178d:	6a 00                	push   $0x0
  80178f:	52                   	push   %edx
  801790:	50                   	push   %eax
  801791:	6a 18                	push   $0x18
  801793:	e8 8c fd ff ff       	call   801524 <syscall>
  801798:	83 c4 18             	add    $0x18,%esp
}
  80179b:	c9                   	leave  
  80179c:	c3                   	ret    

0080179d <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80179d:	55                   	push   %ebp
  80179e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8017a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a3:	6a 00                	push   $0x0
  8017a5:	ff 75 14             	pushl  0x14(%ebp)
  8017a8:	ff 75 10             	pushl  0x10(%ebp)
  8017ab:	ff 75 0c             	pushl  0xc(%ebp)
  8017ae:	50                   	push   %eax
  8017af:	6a 19                	push   $0x19
  8017b1:	e8 6e fd ff ff       	call   801524 <syscall>
  8017b6:	83 c4 18             	add    $0x18,%esp
}
  8017b9:	c9                   	leave  
  8017ba:	c3                   	ret    

008017bb <sys_run_env>:

void sys_run_env(int32 envId)
{
  8017bb:	55                   	push   %ebp
  8017bc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8017be:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c1:	6a 00                	push   $0x0
  8017c3:	6a 00                	push   $0x0
  8017c5:	6a 00                	push   $0x0
  8017c7:	6a 00                	push   $0x0
  8017c9:	50                   	push   %eax
  8017ca:	6a 1a                	push   $0x1a
  8017cc:	e8 53 fd ff ff       	call   801524 <syscall>
  8017d1:	83 c4 18             	add    $0x18,%esp
}
  8017d4:	90                   	nop
  8017d5:	c9                   	leave  
  8017d6:	c3                   	ret    

008017d7 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8017d7:	55                   	push   %ebp
  8017d8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8017da:	8b 45 08             	mov    0x8(%ebp),%eax
  8017dd:	6a 00                	push   $0x0
  8017df:	6a 00                	push   $0x0
  8017e1:	6a 00                	push   $0x0
  8017e3:	6a 00                	push   $0x0
  8017e5:	50                   	push   %eax
  8017e6:	6a 1b                	push   $0x1b
  8017e8:	e8 37 fd ff ff       	call   801524 <syscall>
  8017ed:	83 c4 18             	add    $0x18,%esp
}
  8017f0:	c9                   	leave  
  8017f1:	c3                   	ret    

008017f2 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8017f2:	55                   	push   %ebp
  8017f3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8017f5:	6a 00                	push   $0x0
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 00                	push   $0x0
  8017fb:	6a 00                	push   $0x0
  8017fd:	6a 00                	push   $0x0
  8017ff:	6a 05                	push   $0x5
  801801:	e8 1e fd ff ff       	call   801524 <syscall>
  801806:	83 c4 18             	add    $0x18,%esp
}
  801809:	c9                   	leave  
  80180a:	c3                   	ret    

0080180b <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80180b:	55                   	push   %ebp
  80180c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80180e:	6a 00                	push   $0x0
  801810:	6a 00                	push   $0x0
  801812:	6a 00                	push   $0x0
  801814:	6a 00                	push   $0x0
  801816:	6a 00                	push   $0x0
  801818:	6a 06                	push   $0x6
  80181a:	e8 05 fd ff ff       	call   801524 <syscall>
  80181f:	83 c4 18             	add    $0x18,%esp
}
  801822:	c9                   	leave  
  801823:	c3                   	ret    

00801824 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801824:	55                   	push   %ebp
  801825:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801827:	6a 00                	push   $0x0
  801829:	6a 00                	push   $0x0
  80182b:	6a 00                	push   $0x0
  80182d:	6a 00                	push   $0x0
  80182f:	6a 00                	push   $0x0
  801831:	6a 07                	push   $0x7
  801833:	e8 ec fc ff ff       	call   801524 <syscall>
  801838:	83 c4 18             	add    $0x18,%esp
}
  80183b:	c9                   	leave  
  80183c:	c3                   	ret    

0080183d <sys_exit_env>:


void sys_exit_env(void)
{
  80183d:	55                   	push   %ebp
  80183e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801840:	6a 00                	push   $0x0
  801842:	6a 00                	push   $0x0
  801844:	6a 00                	push   $0x0
  801846:	6a 00                	push   $0x0
  801848:	6a 00                	push   $0x0
  80184a:	6a 1c                	push   $0x1c
  80184c:	e8 d3 fc ff ff       	call   801524 <syscall>
  801851:	83 c4 18             	add    $0x18,%esp
}
  801854:	90                   	nop
  801855:	c9                   	leave  
  801856:	c3                   	ret    

00801857 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801857:	55                   	push   %ebp
  801858:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80185a:	6a 00                	push   $0x0
  80185c:	6a 00                	push   $0x0
  80185e:	ff 75 10             	pushl  0x10(%ebp)
  801861:	ff 75 0c             	pushl  0xc(%ebp)
  801864:	ff 75 08             	pushl  0x8(%ebp)
  801867:	6a 13                	push   $0x13
  801869:	e8 b6 fc ff ff       	call   801524 <syscall>
  80186e:	83 c4 18             	add    $0x18,%esp
	return ;
  801871:	90                   	nop
}
  801872:	c9                   	leave  
  801873:	c3                   	ret    

00801874 <sys_rcr2>:
uint32 sys_rcr2()
{
  801874:	55                   	push   %ebp
  801875:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801877:	6a 00                	push   $0x0
  801879:	6a 00                	push   $0x0
  80187b:	6a 00                	push   $0x0
  80187d:	6a 00                	push   $0x0
  80187f:	6a 00                	push   $0x0
  801881:	6a 1e                	push   $0x1e
  801883:	e8 9c fc ff ff       	call   801524 <syscall>
  801888:	83 c4 18             	add    $0x18,%esp
}
  80188b:	c9                   	leave  
  80188c:	c3                   	ret    

0080188d <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80188d:	55                   	push   %ebp
  80188e:	89 e5                	mov    %esp,%ebp
  801890:	83 ec 04             	sub    $0x4,%esp
  801893:	8b 45 08             	mov    0x8(%ebp),%eax
  801896:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801899:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80189d:	6a 00                	push   $0x0
  80189f:	6a 00                	push   $0x0
  8018a1:	6a 00                	push   $0x0
  8018a3:	6a 00                	push   $0x0
  8018a5:	50                   	push   %eax
  8018a6:	6a 1f                	push   $0x1f
  8018a8:	e8 77 fc ff ff       	call   801524 <syscall>
  8018ad:	83 c4 18             	add    $0x18,%esp
	return ;
  8018b0:	90                   	nop
}
  8018b1:	c9                   	leave  
  8018b2:	c3                   	ret    

008018b3 <rsttst>:
void rsttst()
{
  8018b3:	55                   	push   %ebp
  8018b4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8018b6:	6a 00                	push   $0x0
  8018b8:	6a 00                	push   $0x0
  8018ba:	6a 00                	push   $0x0
  8018bc:	6a 00                	push   $0x0
  8018be:	6a 00                	push   $0x0
  8018c0:	6a 21                	push   $0x21
  8018c2:	e8 5d fc ff ff       	call   801524 <syscall>
  8018c7:	83 c4 18             	add    $0x18,%esp
	return ;
  8018ca:	90                   	nop
}
  8018cb:	c9                   	leave  
  8018cc:	c3                   	ret    

008018cd <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8018cd:	55                   	push   %ebp
  8018ce:	89 e5                	mov    %esp,%ebp
  8018d0:	83 ec 04             	sub    $0x4,%esp
  8018d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8018d6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8018d9:	8b 55 18             	mov    0x18(%ebp),%edx
  8018dc:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018e0:	52                   	push   %edx
  8018e1:	50                   	push   %eax
  8018e2:	ff 75 10             	pushl  0x10(%ebp)
  8018e5:	ff 75 0c             	pushl  0xc(%ebp)
  8018e8:	ff 75 08             	pushl  0x8(%ebp)
  8018eb:	6a 20                	push   $0x20
  8018ed:	e8 32 fc ff ff       	call   801524 <syscall>
  8018f2:	83 c4 18             	add    $0x18,%esp
	return ;
  8018f5:	90                   	nop
}
  8018f6:	c9                   	leave  
  8018f7:	c3                   	ret    

008018f8 <chktst>:
void chktst(uint32 n)
{
  8018f8:	55                   	push   %ebp
  8018f9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8018fb:	6a 00                	push   $0x0
  8018fd:	6a 00                	push   $0x0
  8018ff:	6a 00                	push   $0x0
  801901:	6a 00                	push   $0x0
  801903:	ff 75 08             	pushl  0x8(%ebp)
  801906:	6a 22                	push   $0x22
  801908:	e8 17 fc ff ff       	call   801524 <syscall>
  80190d:	83 c4 18             	add    $0x18,%esp
	return ;
  801910:	90                   	nop
}
  801911:	c9                   	leave  
  801912:	c3                   	ret    

00801913 <inctst>:

void inctst()
{
  801913:	55                   	push   %ebp
  801914:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801916:	6a 00                	push   $0x0
  801918:	6a 00                	push   $0x0
  80191a:	6a 00                	push   $0x0
  80191c:	6a 00                	push   $0x0
  80191e:	6a 00                	push   $0x0
  801920:	6a 23                	push   $0x23
  801922:	e8 fd fb ff ff       	call   801524 <syscall>
  801927:	83 c4 18             	add    $0x18,%esp
	return ;
  80192a:	90                   	nop
}
  80192b:	c9                   	leave  
  80192c:	c3                   	ret    

0080192d <gettst>:
uint32 gettst()
{
  80192d:	55                   	push   %ebp
  80192e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801930:	6a 00                	push   $0x0
  801932:	6a 00                	push   $0x0
  801934:	6a 00                	push   $0x0
  801936:	6a 00                	push   $0x0
  801938:	6a 00                	push   $0x0
  80193a:	6a 24                	push   $0x24
  80193c:	e8 e3 fb ff ff       	call   801524 <syscall>
  801941:	83 c4 18             	add    $0x18,%esp
}
  801944:	c9                   	leave  
  801945:	c3                   	ret    

00801946 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801946:	55                   	push   %ebp
  801947:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801949:	6a 00                	push   $0x0
  80194b:	6a 00                	push   $0x0
  80194d:	6a 00                	push   $0x0
  80194f:	6a 00                	push   $0x0
  801951:	6a 00                	push   $0x0
  801953:	6a 25                	push   $0x25
  801955:	e8 ca fb ff ff       	call   801524 <syscall>
  80195a:	83 c4 18             	add    $0x18,%esp
  80195d:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801962:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801967:	c9                   	leave  
  801968:	c3                   	ret    

00801969 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801969:	55                   	push   %ebp
  80196a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80196c:	8b 45 08             	mov    0x8(%ebp),%eax
  80196f:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801974:	6a 00                	push   $0x0
  801976:	6a 00                	push   $0x0
  801978:	6a 00                	push   $0x0
  80197a:	6a 00                	push   $0x0
  80197c:	ff 75 08             	pushl  0x8(%ebp)
  80197f:	6a 26                	push   $0x26
  801981:	e8 9e fb ff ff       	call   801524 <syscall>
  801986:	83 c4 18             	add    $0x18,%esp
	return ;
  801989:	90                   	nop
}
  80198a:	c9                   	leave  
  80198b:	c3                   	ret    

0080198c <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80198c:	55                   	push   %ebp
  80198d:	89 e5                	mov    %esp,%ebp
  80198f:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801990:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801993:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801996:	8b 55 0c             	mov    0xc(%ebp),%edx
  801999:	8b 45 08             	mov    0x8(%ebp),%eax
  80199c:	6a 00                	push   $0x0
  80199e:	53                   	push   %ebx
  80199f:	51                   	push   %ecx
  8019a0:	52                   	push   %edx
  8019a1:	50                   	push   %eax
  8019a2:	6a 27                	push   $0x27
  8019a4:	e8 7b fb ff ff       	call   801524 <syscall>
  8019a9:	83 c4 18             	add    $0x18,%esp
}
  8019ac:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8019af:	c9                   	leave  
  8019b0:	c3                   	ret    

008019b1 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8019b1:	55                   	push   %ebp
  8019b2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8019b4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ba:	6a 00                	push   $0x0
  8019bc:	6a 00                	push   $0x0
  8019be:	6a 00                	push   $0x0
  8019c0:	52                   	push   %edx
  8019c1:	50                   	push   %eax
  8019c2:	6a 28                	push   $0x28
  8019c4:	e8 5b fb ff ff       	call   801524 <syscall>
  8019c9:	83 c4 18             	add    $0x18,%esp
}
  8019cc:	c9                   	leave  
  8019cd:	c3                   	ret    

008019ce <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8019ce:	55                   	push   %ebp
  8019cf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8019d1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8019d4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8019da:	6a 00                	push   $0x0
  8019dc:	51                   	push   %ecx
  8019dd:	ff 75 10             	pushl  0x10(%ebp)
  8019e0:	52                   	push   %edx
  8019e1:	50                   	push   %eax
  8019e2:	6a 29                	push   $0x29
  8019e4:	e8 3b fb ff ff       	call   801524 <syscall>
  8019e9:	83 c4 18             	add    $0x18,%esp
}
  8019ec:	c9                   	leave  
  8019ed:	c3                   	ret    

008019ee <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8019ee:	55                   	push   %ebp
  8019ef:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8019f1:	6a 00                	push   $0x0
  8019f3:	6a 00                	push   $0x0
  8019f5:	ff 75 10             	pushl  0x10(%ebp)
  8019f8:	ff 75 0c             	pushl  0xc(%ebp)
  8019fb:	ff 75 08             	pushl  0x8(%ebp)
  8019fe:	6a 12                	push   $0x12
  801a00:	e8 1f fb ff ff       	call   801524 <syscall>
  801a05:	83 c4 18             	add    $0x18,%esp
	return ;
  801a08:	90                   	nop
}
  801a09:	c9                   	leave  
  801a0a:	c3                   	ret    

00801a0b <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a0b:	55                   	push   %ebp
  801a0c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a0e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a11:	8b 45 08             	mov    0x8(%ebp),%eax
  801a14:	6a 00                	push   $0x0
  801a16:	6a 00                	push   $0x0
  801a18:	6a 00                	push   $0x0
  801a1a:	52                   	push   %edx
  801a1b:	50                   	push   %eax
  801a1c:	6a 2a                	push   $0x2a
  801a1e:	e8 01 fb ff ff       	call   801524 <syscall>
  801a23:	83 c4 18             	add    $0x18,%esp
	return;
  801a26:	90                   	nop
}
  801a27:	c9                   	leave  
  801a28:	c3                   	ret    

00801a29 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a29:	55                   	push   %ebp
  801a2a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a2c:	6a 00                	push   $0x0
  801a2e:	6a 00                	push   $0x0
  801a30:	6a 00                	push   $0x0
  801a32:	6a 00                	push   $0x0
  801a34:	6a 00                	push   $0x0
  801a36:	6a 2b                	push   $0x2b
  801a38:	e8 e7 fa ff ff       	call   801524 <syscall>
  801a3d:	83 c4 18             	add    $0x18,%esp
}
  801a40:	c9                   	leave  
  801a41:	c3                   	ret    

00801a42 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a42:	55                   	push   %ebp
  801a43:	89 e5                	mov    %esp,%ebp
  801a45:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a48:	83 ec 04             	sub    $0x4,%esp
  801a4b:	68 5b 26 80 00       	push   $0x80265b
  801a50:	68 0a 01 00 00       	push   $0x10a
  801a55:	68 6b 26 80 00       	push   $0x80266b
  801a5a:	e8 38 01 00 00       	call   801b97 <_panic>

00801a5f <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a5f:	55                   	push   %ebp
  801a60:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a62:	6a 00                	push   $0x0
  801a64:	6a 00                	push   $0x0
  801a66:	6a 00                	push   $0x0
  801a68:	ff 75 0c             	pushl  0xc(%ebp)
  801a6b:	ff 75 08             	pushl  0x8(%ebp)
  801a6e:	6a 33                	push   $0x33
  801a70:	e8 af fa ff ff       	call   801524 <syscall>
  801a75:	83 c4 18             	add    $0x18,%esp
	return;
  801a78:	90                   	nop
}
  801a79:	c9                   	leave  
  801a7a:	c3                   	ret    

00801a7b <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a7b:	55                   	push   %ebp
  801a7c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801a7e:	6a 00                	push   $0x0
  801a80:	6a 00                	push   $0x0
  801a82:	6a 00                	push   $0x0
  801a84:	ff 75 0c             	pushl  0xc(%ebp)
  801a87:	ff 75 08             	pushl  0x8(%ebp)
  801a8a:	6a 34                	push   $0x34
  801a8c:	e8 93 fa ff ff       	call   801524 <syscall>
  801a91:	83 c4 18             	add    $0x18,%esp
	return ;
  801a94:	90                   	nop
}
  801a95:	c9                   	leave  
  801a96:	c3                   	ret    

00801a97 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801a97:	55                   	push   %ebp
  801a98:	89 e5                	mov    %esp,%ebp
  801a9a:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801a9d:	8b 55 08             	mov    0x8(%ebp),%edx
  801aa0:	89 d0                	mov    %edx,%eax
  801aa2:	c1 e0 02             	shl    $0x2,%eax
  801aa5:	01 d0                	add    %edx,%eax
  801aa7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801aae:	01 d0                	add    %edx,%eax
  801ab0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ab7:	01 d0                	add    %edx,%eax
  801ab9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ac0:	01 d0                	add    %edx,%eax
  801ac2:	c1 e0 04             	shl    $0x4,%eax
  801ac5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801ac8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801acf:	0f 31                	rdtsc  
  801ad1:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801ad4:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801ad7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ada:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801add:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801ae0:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801ae3:	eb 46                	jmp    801b2b <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801ae5:	0f 31                	rdtsc  
  801ae7:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801aea:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801aed:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801af0:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801af3:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801af6:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801af9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801afc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801aff:	29 c2                	sub    %eax,%edx
  801b01:	89 d0                	mov    %edx,%eax
  801b03:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801b06:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b09:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b0c:	89 d1                	mov    %edx,%ecx
  801b0e:	29 c1                	sub    %eax,%ecx
  801b10:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801b13:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b16:	39 c2                	cmp    %eax,%edx
  801b18:	0f 97 c0             	seta   %al
  801b1b:	0f b6 c0             	movzbl %al,%eax
  801b1e:	29 c1                	sub    %eax,%ecx
  801b20:	89 c8                	mov    %ecx,%eax
  801b22:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801b25:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b28:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801b2b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b2e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801b31:	72 b2                	jb     801ae5 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801b33:	90                   	nop
  801b34:	c9                   	leave  
  801b35:	c3                   	ret    

00801b36 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801b36:	55                   	push   %ebp
  801b37:	89 e5                	mov    %esp,%ebp
  801b39:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801b3c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801b43:	eb 03                	jmp    801b48 <busy_wait+0x12>
  801b45:	ff 45 fc             	incl   -0x4(%ebp)
  801b48:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b4b:	3b 45 08             	cmp    0x8(%ebp),%eax
  801b4e:	72 f5                	jb     801b45 <busy_wait+0xf>
	return i;
  801b50:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801b53:	c9                   	leave  
  801b54:	c3                   	ret    

00801b55 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  801b55:	55                   	push   %ebp
  801b56:	89 e5                	mov    %esp,%ebp
  801b58:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  801b5b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b5e:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  801b61:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  801b65:	83 ec 0c             	sub    $0xc,%esp
  801b68:	50                   	push   %eax
  801b69:	e8 6d fb ff ff       	call   8016db <sys_cputc>
  801b6e:	83 c4 10             	add    $0x10,%esp
}
  801b71:	90                   	nop
  801b72:	c9                   	leave  
  801b73:	c3                   	ret    

00801b74 <getchar>:


int
getchar(void)
{
  801b74:	55                   	push   %ebp
  801b75:	89 e5                	mov    %esp,%ebp
  801b77:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  801b7a:	e8 fb f9 ff ff       	call   80157a <sys_cgetc>
  801b7f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b82:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801b86:	74 f2                	je     801b7a <getchar+0x6>
	return c;
  801b88:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801b8b:	c9                   	leave  
  801b8c:	c3                   	ret    

00801b8d <iscons>:

int iscons(int fdnum)
{
  801b8d:	55                   	push   %ebp
  801b8e:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  801b90:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801b95:	5d                   	pop    %ebp
  801b96:	c3                   	ret    

00801b97 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801b97:	55                   	push   %ebp
  801b98:	89 e5                	mov    %esp,%ebp
  801b9a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801b9d:	8d 45 10             	lea    0x10(%ebp),%eax
  801ba0:	83 c0 04             	add    $0x4,%eax
  801ba3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801ba6:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801bab:	85 c0                	test   %eax,%eax
  801bad:	74 16                	je     801bc5 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801baf:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801bb4:	83 ec 08             	sub    $0x8,%esp
  801bb7:	50                   	push   %eax
  801bb8:	68 7c 26 80 00       	push   $0x80267c
  801bbd:	e8 75 e8 ff ff       	call   800437 <cprintf>
  801bc2:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801bc5:	a1 04 30 80 00       	mov    0x803004,%eax
  801bca:	83 ec 0c             	sub    $0xc,%esp
  801bcd:	ff 75 0c             	pushl  0xc(%ebp)
  801bd0:	ff 75 08             	pushl  0x8(%ebp)
  801bd3:	50                   	push   %eax
  801bd4:	68 84 26 80 00       	push   $0x802684
  801bd9:	6a 74                	push   $0x74
  801bdb:	e8 84 e8 ff ff       	call   800464 <cprintf_colored>
  801be0:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801be3:	8b 45 10             	mov    0x10(%ebp),%eax
  801be6:	83 ec 08             	sub    $0x8,%esp
  801be9:	ff 75 f4             	pushl  -0xc(%ebp)
  801bec:	50                   	push   %eax
  801bed:	e8 d6 e7 ff ff       	call   8003c8 <vcprintf>
  801bf2:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801bf5:	83 ec 08             	sub    $0x8,%esp
  801bf8:	6a 00                	push   $0x0
  801bfa:	68 ac 26 80 00       	push   $0x8026ac
  801bff:	e8 c4 e7 ff ff       	call   8003c8 <vcprintf>
  801c04:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801c07:	e8 3d e7 ff ff       	call   800349 <exit>

	// should not return here
	while (1) ;
  801c0c:	eb fe                	jmp    801c0c <_panic+0x75>

00801c0e <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801c0e:	55                   	push   %ebp
  801c0f:	89 e5                	mov    %esp,%ebp
  801c11:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801c14:	a1 20 30 80 00       	mov    0x803020,%eax
  801c19:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801c1f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c22:	39 c2                	cmp    %eax,%edx
  801c24:	74 14                	je     801c3a <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801c26:	83 ec 04             	sub    $0x4,%esp
  801c29:	68 b0 26 80 00       	push   $0x8026b0
  801c2e:	6a 26                	push   $0x26
  801c30:	68 fc 26 80 00       	push   $0x8026fc
  801c35:	e8 5d ff ff ff       	call   801b97 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801c3a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801c41:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c48:	e9 c5 00 00 00       	jmp    801d12 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801c4d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c50:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c57:	8b 45 08             	mov    0x8(%ebp),%eax
  801c5a:	01 d0                	add    %edx,%eax
  801c5c:	8b 00                	mov    (%eax),%eax
  801c5e:	85 c0                	test   %eax,%eax
  801c60:	75 08                	jne    801c6a <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801c62:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801c65:	e9 a5 00 00 00       	jmp    801d0f <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801c6a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c71:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801c78:	eb 69                	jmp    801ce3 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801c7a:	a1 20 30 80 00       	mov    0x803020,%eax
  801c7f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801c85:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801c88:	89 d0                	mov    %edx,%eax
  801c8a:	01 c0                	add    %eax,%eax
  801c8c:	01 d0                	add    %edx,%eax
  801c8e:	c1 e0 03             	shl    $0x3,%eax
  801c91:	01 c8                	add    %ecx,%eax
  801c93:	8a 40 04             	mov    0x4(%eax),%al
  801c96:	84 c0                	test   %al,%al
  801c98:	75 46                	jne    801ce0 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c9a:	a1 20 30 80 00       	mov    0x803020,%eax
  801c9f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801ca5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801ca8:	89 d0                	mov    %edx,%eax
  801caa:	01 c0                	add    %eax,%eax
  801cac:	01 d0                	add    %edx,%eax
  801cae:	c1 e0 03             	shl    $0x3,%eax
  801cb1:	01 c8                	add    %ecx,%eax
  801cb3:	8b 00                	mov    (%eax),%eax
  801cb5:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801cb8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801cbb:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801cc0:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801cc2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cc5:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801ccc:	8b 45 08             	mov    0x8(%ebp),%eax
  801ccf:	01 c8                	add    %ecx,%eax
  801cd1:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801cd3:	39 c2                	cmp    %eax,%edx
  801cd5:	75 09                	jne    801ce0 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801cd7:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801cde:	eb 15                	jmp    801cf5 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801ce0:	ff 45 e8             	incl   -0x18(%ebp)
  801ce3:	a1 20 30 80 00       	mov    0x803020,%eax
  801ce8:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801cee:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cf1:	39 c2                	cmp    %eax,%edx
  801cf3:	77 85                	ja     801c7a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801cf5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801cf9:	75 14                	jne    801d0f <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801cfb:	83 ec 04             	sub    $0x4,%esp
  801cfe:	68 08 27 80 00       	push   $0x802708
  801d03:	6a 3a                	push   $0x3a
  801d05:	68 fc 26 80 00       	push   $0x8026fc
  801d0a:	e8 88 fe ff ff       	call   801b97 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801d0f:	ff 45 f0             	incl   -0x10(%ebp)
  801d12:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d15:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801d18:	0f 8c 2f ff ff ff    	jl     801c4d <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801d1e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801d25:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801d2c:	eb 26                	jmp    801d54 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801d2e:	a1 20 30 80 00       	mov    0x803020,%eax
  801d33:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801d39:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d3c:	89 d0                	mov    %edx,%eax
  801d3e:	01 c0                	add    %eax,%eax
  801d40:	01 d0                	add    %edx,%eax
  801d42:	c1 e0 03             	shl    $0x3,%eax
  801d45:	01 c8                	add    %ecx,%eax
  801d47:	8a 40 04             	mov    0x4(%eax),%al
  801d4a:	3c 01                	cmp    $0x1,%al
  801d4c:	75 03                	jne    801d51 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801d4e:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801d51:	ff 45 e0             	incl   -0x20(%ebp)
  801d54:	a1 20 30 80 00       	mov    0x803020,%eax
  801d59:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801d5f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d62:	39 c2                	cmp    %eax,%edx
  801d64:	77 c8                	ja     801d2e <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801d66:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d69:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801d6c:	74 14                	je     801d82 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801d6e:	83 ec 04             	sub    $0x4,%esp
  801d71:	68 5c 27 80 00       	push   $0x80275c
  801d76:	6a 44                	push   $0x44
  801d78:	68 fc 26 80 00       	push   $0x8026fc
  801d7d:	e8 15 fe ff ff       	call   801b97 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801d82:	90                   	nop
  801d83:	c9                   	leave  
  801d84:	c3                   	ret    
  801d85:	66 90                	xchg   %ax,%ax
  801d87:	90                   	nop

00801d88 <__udivdi3>:
  801d88:	55                   	push   %ebp
  801d89:	57                   	push   %edi
  801d8a:	56                   	push   %esi
  801d8b:	53                   	push   %ebx
  801d8c:	83 ec 1c             	sub    $0x1c,%esp
  801d8f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801d93:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801d97:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d9b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801d9f:	89 ca                	mov    %ecx,%edx
  801da1:	89 f8                	mov    %edi,%eax
  801da3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801da7:	85 f6                	test   %esi,%esi
  801da9:	75 2d                	jne    801dd8 <__udivdi3+0x50>
  801dab:	39 cf                	cmp    %ecx,%edi
  801dad:	77 65                	ja     801e14 <__udivdi3+0x8c>
  801daf:	89 fd                	mov    %edi,%ebp
  801db1:	85 ff                	test   %edi,%edi
  801db3:	75 0b                	jne    801dc0 <__udivdi3+0x38>
  801db5:	b8 01 00 00 00       	mov    $0x1,%eax
  801dba:	31 d2                	xor    %edx,%edx
  801dbc:	f7 f7                	div    %edi
  801dbe:	89 c5                	mov    %eax,%ebp
  801dc0:	31 d2                	xor    %edx,%edx
  801dc2:	89 c8                	mov    %ecx,%eax
  801dc4:	f7 f5                	div    %ebp
  801dc6:	89 c1                	mov    %eax,%ecx
  801dc8:	89 d8                	mov    %ebx,%eax
  801dca:	f7 f5                	div    %ebp
  801dcc:	89 cf                	mov    %ecx,%edi
  801dce:	89 fa                	mov    %edi,%edx
  801dd0:	83 c4 1c             	add    $0x1c,%esp
  801dd3:	5b                   	pop    %ebx
  801dd4:	5e                   	pop    %esi
  801dd5:	5f                   	pop    %edi
  801dd6:	5d                   	pop    %ebp
  801dd7:	c3                   	ret    
  801dd8:	39 ce                	cmp    %ecx,%esi
  801dda:	77 28                	ja     801e04 <__udivdi3+0x7c>
  801ddc:	0f bd fe             	bsr    %esi,%edi
  801ddf:	83 f7 1f             	xor    $0x1f,%edi
  801de2:	75 40                	jne    801e24 <__udivdi3+0x9c>
  801de4:	39 ce                	cmp    %ecx,%esi
  801de6:	72 0a                	jb     801df2 <__udivdi3+0x6a>
  801de8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801dec:	0f 87 9e 00 00 00    	ja     801e90 <__udivdi3+0x108>
  801df2:	b8 01 00 00 00       	mov    $0x1,%eax
  801df7:	89 fa                	mov    %edi,%edx
  801df9:	83 c4 1c             	add    $0x1c,%esp
  801dfc:	5b                   	pop    %ebx
  801dfd:	5e                   	pop    %esi
  801dfe:	5f                   	pop    %edi
  801dff:	5d                   	pop    %ebp
  801e00:	c3                   	ret    
  801e01:	8d 76 00             	lea    0x0(%esi),%esi
  801e04:	31 ff                	xor    %edi,%edi
  801e06:	31 c0                	xor    %eax,%eax
  801e08:	89 fa                	mov    %edi,%edx
  801e0a:	83 c4 1c             	add    $0x1c,%esp
  801e0d:	5b                   	pop    %ebx
  801e0e:	5e                   	pop    %esi
  801e0f:	5f                   	pop    %edi
  801e10:	5d                   	pop    %ebp
  801e11:	c3                   	ret    
  801e12:	66 90                	xchg   %ax,%ax
  801e14:	89 d8                	mov    %ebx,%eax
  801e16:	f7 f7                	div    %edi
  801e18:	31 ff                	xor    %edi,%edi
  801e1a:	89 fa                	mov    %edi,%edx
  801e1c:	83 c4 1c             	add    $0x1c,%esp
  801e1f:	5b                   	pop    %ebx
  801e20:	5e                   	pop    %esi
  801e21:	5f                   	pop    %edi
  801e22:	5d                   	pop    %ebp
  801e23:	c3                   	ret    
  801e24:	bd 20 00 00 00       	mov    $0x20,%ebp
  801e29:	89 eb                	mov    %ebp,%ebx
  801e2b:	29 fb                	sub    %edi,%ebx
  801e2d:	89 f9                	mov    %edi,%ecx
  801e2f:	d3 e6                	shl    %cl,%esi
  801e31:	89 c5                	mov    %eax,%ebp
  801e33:	88 d9                	mov    %bl,%cl
  801e35:	d3 ed                	shr    %cl,%ebp
  801e37:	89 e9                	mov    %ebp,%ecx
  801e39:	09 f1                	or     %esi,%ecx
  801e3b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801e3f:	89 f9                	mov    %edi,%ecx
  801e41:	d3 e0                	shl    %cl,%eax
  801e43:	89 c5                	mov    %eax,%ebp
  801e45:	89 d6                	mov    %edx,%esi
  801e47:	88 d9                	mov    %bl,%cl
  801e49:	d3 ee                	shr    %cl,%esi
  801e4b:	89 f9                	mov    %edi,%ecx
  801e4d:	d3 e2                	shl    %cl,%edx
  801e4f:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e53:	88 d9                	mov    %bl,%cl
  801e55:	d3 e8                	shr    %cl,%eax
  801e57:	09 c2                	or     %eax,%edx
  801e59:	89 d0                	mov    %edx,%eax
  801e5b:	89 f2                	mov    %esi,%edx
  801e5d:	f7 74 24 0c          	divl   0xc(%esp)
  801e61:	89 d6                	mov    %edx,%esi
  801e63:	89 c3                	mov    %eax,%ebx
  801e65:	f7 e5                	mul    %ebp
  801e67:	39 d6                	cmp    %edx,%esi
  801e69:	72 19                	jb     801e84 <__udivdi3+0xfc>
  801e6b:	74 0b                	je     801e78 <__udivdi3+0xf0>
  801e6d:	89 d8                	mov    %ebx,%eax
  801e6f:	31 ff                	xor    %edi,%edi
  801e71:	e9 58 ff ff ff       	jmp    801dce <__udivdi3+0x46>
  801e76:	66 90                	xchg   %ax,%ax
  801e78:	8b 54 24 08          	mov    0x8(%esp),%edx
  801e7c:	89 f9                	mov    %edi,%ecx
  801e7e:	d3 e2                	shl    %cl,%edx
  801e80:	39 c2                	cmp    %eax,%edx
  801e82:	73 e9                	jae    801e6d <__udivdi3+0xe5>
  801e84:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801e87:	31 ff                	xor    %edi,%edi
  801e89:	e9 40 ff ff ff       	jmp    801dce <__udivdi3+0x46>
  801e8e:	66 90                	xchg   %ax,%ax
  801e90:	31 c0                	xor    %eax,%eax
  801e92:	e9 37 ff ff ff       	jmp    801dce <__udivdi3+0x46>
  801e97:	90                   	nop

00801e98 <__umoddi3>:
  801e98:	55                   	push   %ebp
  801e99:	57                   	push   %edi
  801e9a:	56                   	push   %esi
  801e9b:	53                   	push   %ebx
  801e9c:	83 ec 1c             	sub    $0x1c,%esp
  801e9f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801ea3:	8b 74 24 34          	mov    0x34(%esp),%esi
  801ea7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801eab:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801eaf:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801eb3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801eb7:	89 f3                	mov    %esi,%ebx
  801eb9:	89 fa                	mov    %edi,%edx
  801ebb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801ebf:	89 34 24             	mov    %esi,(%esp)
  801ec2:	85 c0                	test   %eax,%eax
  801ec4:	75 1a                	jne    801ee0 <__umoddi3+0x48>
  801ec6:	39 f7                	cmp    %esi,%edi
  801ec8:	0f 86 a2 00 00 00    	jbe    801f70 <__umoddi3+0xd8>
  801ece:	89 c8                	mov    %ecx,%eax
  801ed0:	89 f2                	mov    %esi,%edx
  801ed2:	f7 f7                	div    %edi
  801ed4:	89 d0                	mov    %edx,%eax
  801ed6:	31 d2                	xor    %edx,%edx
  801ed8:	83 c4 1c             	add    $0x1c,%esp
  801edb:	5b                   	pop    %ebx
  801edc:	5e                   	pop    %esi
  801edd:	5f                   	pop    %edi
  801ede:	5d                   	pop    %ebp
  801edf:	c3                   	ret    
  801ee0:	39 f0                	cmp    %esi,%eax
  801ee2:	0f 87 ac 00 00 00    	ja     801f94 <__umoddi3+0xfc>
  801ee8:	0f bd e8             	bsr    %eax,%ebp
  801eeb:	83 f5 1f             	xor    $0x1f,%ebp
  801eee:	0f 84 ac 00 00 00    	je     801fa0 <__umoddi3+0x108>
  801ef4:	bf 20 00 00 00       	mov    $0x20,%edi
  801ef9:	29 ef                	sub    %ebp,%edi
  801efb:	89 fe                	mov    %edi,%esi
  801efd:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801f01:	89 e9                	mov    %ebp,%ecx
  801f03:	d3 e0                	shl    %cl,%eax
  801f05:	89 d7                	mov    %edx,%edi
  801f07:	89 f1                	mov    %esi,%ecx
  801f09:	d3 ef                	shr    %cl,%edi
  801f0b:	09 c7                	or     %eax,%edi
  801f0d:	89 e9                	mov    %ebp,%ecx
  801f0f:	d3 e2                	shl    %cl,%edx
  801f11:	89 14 24             	mov    %edx,(%esp)
  801f14:	89 d8                	mov    %ebx,%eax
  801f16:	d3 e0                	shl    %cl,%eax
  801f18:	89 c2                	mov    %eax,%edx
  801f1a:	8b 44 24 08          	mov    0x8(%esp),%eax
  801f1e:	d3 e0                	shl    %cl,%eax
  801f20:	89 44 24 04          	mov    %eax,0x4(%esp)
  801f24:	8b 44 24 08          	mov    0x8(%esp),%eax
  801f28:	89 f1                	mov    %esi,%ecx
  801f2a:	d3 e8                	shr    %cl,%eax
  801f2c:	09 d0                	or     %edx,%eax
  801f2e:	d3 eb                	shr    %cl,%ebx
  801f30:	89 da                	mov    %ebx,%edx
  801f32:	f7 f7                	div    %edi
  801f34:	89 d3                	mov    %edx,%ebx
  801f36:	f7 24 24             	mull   (%esp)
  801f39:	89 c6                	mov    %eax,%esi
  801f3b:	89 d1                	mov    %edx,%ecx
  801f3d:	39 d3                	cmp    %edx,%ebx
  801f3f:	0f 82 87 00 00 00    	jb     801fcc <__umoddi3+0x134>
  801f45:	0f 84 91 00 00 00    	je     801fdc <__umoddi3+0x144>
  801f4b:	8b 54 24 04          	mov    0x4(%esp),%edx
  801f4f:	29 f2                	sub    %esi,%edx
  801f51:	19 cb                	sbb    %ecx,%ebx
  801f53:	89 d8                	mov    %ebx,%eax
  801f55:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801f59:	d3 e0                	shl    %cl,%eax
  801f5b:	89 e9                	mov    %ebp,%ecx
  801f5d:	d3 ea                	shr    %cl,%edx
  801f5f:	09 d0                	or     %edx,%eax
  801f61:	89 e9                	mov    %ebp,%ecx
  801f63:	d3 eb                	shr    %cl,%ebx
  801f65:	89 da                	mov    %ebx,%edx
  801f67:	83 c4 1c             	add    $0x1c,%esp
  801f6a:	5b                   	pop    %ebx
  801f6b:	5e                   	pop    %esi
  801f6c:	5f                   	pop    %edi
  801f6d:	5d                   	pop    %ebp
  801f6e:	c3                   	ret    
  801f6f:	90                   	nop
  801f70:	89 fd                	mov    %edi,%ebp
  801f72:	85 ff                	test   %edi,%edi
  801f74:	75 0b                	jne    801f81 <__umoddi3+0xe9>
  801f76:	b8 01 00 00 00       	mov    $0x1,%eax
  801f7b:	31 d2                	xor    %edx,%edx
  801f7d:	f7 f7                	div    %edi
  801f7f:	89 c5                	mov    %eax,%ebp
  801f81:	89 f0                	mov    %esi,%eax
  801f83:	31 d2                	xor    %edx,%edx
  801f85:	f7 f5                	div    %ebp
  801f87:	89 c8                	mov    %ecx,%eax
  801f89:	f7 f5                	div    %ebp
  801f8b:	89 d0                	mov    %edx,%eax
  801f8d:	e9 44 ff ff ff       	jmp    801ed6 <__umoddi3+0x3e>
  801f92:	66 90                	xchg   %ax,%ax
  801f94:	89 c8                	mov    %ecx,%eax
  801f96:	89 f2                	mov    %esi,%edx
  801f98:	83 c4 1c             	add    $0x1c,%esp
  801f9b:	5b                   	pop    %ebx
  801f9c:	5e                   	pop    %esi
  801f9d:	5f                   	pop    %edi
  801f9e:	5d                   	pop    %ebp
  801f9f:	c3                   	ret    
  801fa0:	3b 04 24             	cmp    (%esp),%eax
  801fa3:	72 06                	jb     801fab <__umoddi3+0x113>
  801fa5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801fa9:	77 0f                	ja     801fba <__umoddi3+0x122>
  801fab:	89 f2                	mov    %esi,%edx
  801fad:	29 f9                	sub    %edi,%ecx
  801faf:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801fb3:	89 14 24             	mov    %edx,(%esp)
  801fb6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801fba:	8b 44 24 04          	mov    0x4(%esp),%eax
  801fbe:	8b 14 24             	mov    (%esp),%edx
  801fc1:	83 c4 1c             	add    $0x1c,%esp
  801fc4:	5b                   	pop    %ebx
  801fc5:	5e                   	pop    %esi
  801fc6:	5f                   	pop    %edi
  801fc7:	5d                   	pop    %ebp
  801fc8:	c3                   	ret    
  801fc9:	8d 76 00             	lea    0x0(%esi),%esi
  801fcc:	2b 04 24             	sub    (%esp),%eax
  801fcf:	19 fa                	sbb    %edi,%edx
  801fd1:	89 d1                	mov    %edx,%ecx
  801fd3:	89 c6                	mov    %eax,%esi
  801fd5:	e9 71 ff ff ff       	jmp    801f4b <__umoddi3+0xb3>
  801fda:	66 90                	xchg   %ax,%ax
  801fdc:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801fe0:	72 ea                	jb     801fcc <__umoddi3+0x134>
  801fe2:	89 d9                	mov    %ebx,%ecx
  801fe4:	e9 62 ff ff ff       	jmp    801f4b <__umoddi3+0xb3>
