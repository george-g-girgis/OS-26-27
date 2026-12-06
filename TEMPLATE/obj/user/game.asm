
obj/user/game:     file format elf32-i386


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
  800031:	e8 98 00 00 00       	call   8000ce <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 18             	sub    $0x18,%esp
	int i=28;
  80003e:	c7 45 f4 1c 00 00 00 	movl   $0x1c,-0xc(%ebp)
	int txtClr = TEXT_black;
  800045:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	for(;i<128; i++)
  80004c:	eb 77                	jmp    8000c5 <_main+0x8d>
	{
		txtClr = (txtClr + 1) % 16;
  80004e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800051:	40                   	inc    %eax
  800052:	25 0f 00 00 80       	and    $0x8000000f,%eax
  800057:	85 c0                	test   %eax,%eax
  800059:	79 05                	jns    800060 <_main+0x28>
  80005b:	48                   	dec    %eax
  80005c:	83 c8 f0             	or     $0xfffffff0,%eax
  80005f:	40                   	inc    %eax
  800060:	89 45 f0             	mov    %eax,-0x10(%ebp)
		int c=0;
  800063:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for(;c<10; c++)
  80006a:	eb 19                	jmp    800085 <_main+0x4d>
		{
			cprintf_colored(txtClr, "%~%c",i);
  80006c:	83 ec 04             	sub    $0x4,%esp
  80006f:	ff 75 f4             	pushl  -0xc(%ebp)
  800072:	68 e0 1c 80 00       	push   $0x801ce0
  800077:	ff 75 f0             	pushl  -0x10(%ebp)
  80007a:	e8 d8 03 00 00       	call   800457 <cprintf_colored>
  80007f:	83 c4 10             	add    $0x10,%esp
	int txtClr = TEXT_black;
	for(;i<128; i++)
	{
		txtClr = (txtClr + 1) % 16;
		int c=0;
		for(;c<10; c++)
  800082:	ff 45 ec             	incl   -0x14(%ebp)
  800085:	83 7d ec 09          	cmpl   $0x9,-0x14(%ebp)
  800089:	7e e1                	jle    80006c <_main+0x34>
		{
			cprintf_colored(txtClr, "%~%c",i);
		}
		int d=0;
  80008b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		for(; d< 5000000; d++);
  800092:	eb 03                	jmp    800097 <_main+0x5f>
  800094:	ff 45 e8             	incl   -0x18(%ebp)
  800097:	81 7d e8 3f 4b 4c 00 	cmpl   $0x4c4b3f,-0x18(%ebp)
  80009e:	7e f4                	jle    800094 <_main+0x5c>
		c=0;
  8000a0:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for(;c<10; c++)
  8000a7:	eb 13                	jmp    8000bc <_main+0x84>
		{
			cprintf("%~\b");
  8000a9:	83 ec 0c             	sub    $0xc,%esp
  8000ac:	68 e5 1c 80 00       	push   $0x801ce5
  8000b1:	e8 74 03 00 00       	call   80042a <cprintf>
  8000b6:	83 c4 10             	add    $0x10,%esp
			cprintf_colored(txtClr, "%~%c",i);
		}
		int d=0;
		for(; d< 5000000; d++);
		c=0;
		for(;c<10; c++)
  8000b9:	ff 45 ec             	incl   -0x14(%ebp)
  8000bc:	83 7d ec 09          	cmpl   $0x9,-0x14(%ebp)
  8000c0:	7e e7                	jle    8000a9 <_main+0x71>
void
_main(void)
{
	int i=28;
	int txtClr = TEXT_black;
	for(;i<128; i++)
  8000c2:	ff 45 f4             	incl   -0xc(%ebp)
  8000c5:	83 7d f4 7f          	cmpl   $0x7f,-0xc(%ebp)
  8000c9:	7e 83                	jle    80004e <_main+0x16>
		{
			cprintf("%~\b");
		}
	}

	return;
  8000cb:	90                   	nop
}
  8000cc:	c9                   	leave  
  8000cd:	c3                   	ret    

008000ce <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000ce:	55                   	push   %ebp
  8000cf:	89 e5                	mov    %esp,%ebp
  8000d1:	57                   	push   %edi
  8000d2:	56                   	push   %esi
  8000d3:	53                   	push   %ebx
  8000d4:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000da:	e8 17 15 00 00       	call   8015f6 <sys_getenvindex>
  8000df:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000e2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000e5:	89 d0                	mov    %edx,%eax
  8000e7:	c1 e0 03             	shl    $0x3,%eax
  8000ea:	01 d0                	add    %edx,%eax
  8000ec:	c1 e0 05             	shl    $0x5,%eax
  8000ef:	01 d0                	add    %edx,%eax
  8000f1:	c1 e0 04             	shl    $0x4,%eax
  8000f4:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000f9:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8000fe:	a1 20 30 80 00       	mov    0x803020,%eax
  800103:	8a 40 10             	mov    0x10(%eax),%al
  800106:	84 c0                	test   %al,%al
  800108:	74 0d                	je     800117 <libmain+0x49>
		binaryname = myEnv->prog_name;
  80010a:	a1 20 30 80 00       	mov    0x803020,%eax
  80010f:	83 c0 10             	add    $0x10,%eax
  800112:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800117:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80011b:	7e 0a                	jle    800127 <libmain+0x59>
		binaryname = argv[0];
  80011d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800120:	8b 00                	mov    (%eax),%eax
  800122:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800127:	83 ec 08             	sub    $0x8,%esp
  80012a:	ff 75 0c             	pushl  0xc(%ebp)
  80012d:	ff 75 08             	pushl  0x8(%ebp)
  800130:	e8 03 ff ff ff       	call   800038 <_main>
  800135:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800138:	a1 00 30 80 00       	mov    0x803000,%eax
  80013d:	85 c0                	test   %eax,%eax
  80013f:	0f 84 d3 01 00 00    	je     800318 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800145:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80014b:	bb 67 1e 80 00       	mov    $0x801e67,%ebx
  800150:	ba 0e 00 00 00       	mov    $0xe,%edx
  800155:	89 c7                	mov    %eax,%edi
  800157:	89 de                	mov    %ebx,%esi
  800159:	89 d1                	mov    %edx,%ecx
  80015b:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80015d:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800163:	b9 56 00 00 00       	mov    $0x56,%ecx
  800168:	b0 00                	mov    $0x0,%al
  80016a:	89 d7                	mov    %edx,%edi
  80016c:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80016e:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800175:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800178:	83 ec 08             	sub    $0x8,%esp
  80017b:	50                   	push   %eax
  80017c:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800182:	50                   	push   %eax
  800183:	e8 6e 16 00 00       	call   8017f6 <sys_utilities>
  800188:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80018b:	e8 ee 11 00 00       	call   80137e <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800190:	83 ec 0c             	sub    $0xc,%esp
  800193:	68 04 1d 80 00       	push   $0x801d04
  800198:	e8 8d 02 00 00       	call   80042a <cprintf>
  80019d:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001a0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001a3:	85 c0                	test   %eax,%eax
  8001a5:	74 58                	je     8001ff <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001a7:	e8 68 16 00 00       	call   801814 <sys_get_optimal_num_faults>
  8001ac:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001af:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001b5:	bb cb 1e 80 00       	mov    $0x801ecb,%ebx
  8001ba:	ba 11 00 00 00       	mov    $0x11,%edx
  8001bf:	89 c7                	mov    %eax,%edi
  8001c1:	89 de                	mov    %ebx,%esi
  8001c3:	89 d1                	mov    %edx,%ecx
  8001c5:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001c7:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001ca:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001cf:	b0 00                	mov    $0x0,%al
  8001d1:	89 d7                	mov    %edx,%edi
  8001d3:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001d5:	83 ec 08             	sub    $0x8,%esp
  8001d8:	ff 75 dc             	pushl  -0x24(%ebp)
  8001db:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001e1:	50                   	push   %eax
  8001e2:	e8 0f 16 00 00       	call   8017f6 <sys_utilities>
  8001e7:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001ea:	83 ec 08             	sub    $0x8,%esp
  8001ed:	ff 75 dc             	pushl  -0x24(%ebp)
  8001f0:	68 2c 1d 80 00       	push   $0x801d2c
  8001f5:	e8 30 02 00 00       	call   80042a <cprintf>
  8001fa:	83 c4 10             	add    $0x10,%esp
  8001fd:	eb 59                	jmp    800258 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8001ff:	a1 20 30 80 00       	mov    0x803020,%eax
  800204:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  80020a:	a1 20 30 80 00       	mov    0x803020,%eax
  80020f:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800215:	83 ec 04             	sub    $0x4,%esp
  800218:	52                   	push   %edx
  800219:	50                   	push   %eax
  80021a:	68 50 1d 80 00       	push   $0x801d50
  80021f:	e8 06 02 00 00       	call   80042a <cprintf>
  800224:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800227:	a1 20 30 80 00       	mov    0x803020,%eax
  80022c:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800232:	a1 20 30 80 00       	mov    0x803020,%eax
  800237:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  80023d:	a1 20 30 80 00       	mov    0x803020,%eax
  800242:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800248:	51                   	push   %ecx
  800249:	52                   	push   %edx
  80024a:	50                   	push   %eax
  80024b:	68 7c 1d 80 00       	push   $0x801d7c
  800250:	e8 d5 01 00 00       	call   80042a <cprintf>
  800255:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800258:	a1 20 30 80 00       	mov    0x803020,%eax
  80025d:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800263:	83 ec 08             	sub    $0x8,%esp
  800266:	50                   	push   %eax
  800267:	68 d9 1d 80 00       	push   $0x801dd9
  80026c:	e8 b9 01 00 00       	call   80042a <cprintf>
  800271:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800274:	83 ec 0c             	sub    $0xc,%esp
  800277:	68 f2 1d 80 00       	push   $0x801df2
  80027c:	e8 a9 01 00 00       	call   80042a <cprintf>
  800281:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800284:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80028b:	eb 28                	jmp    8002b5 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80028d:	a1 20 30 80 00       	mov    0x803020,%eax
  800292:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800295:	81 c2 74 04 00 00    	add    $0x474,%edx
  80029b:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80029e:	83 ec 04             	sub    $0x4,%esp
  8002a1:	50                   	push   %eax
  8002a2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002a5:	68 0e 1e 80 00       	push   $0x801e0e
  8002aa:	e8 7b 01 00 00       	call   80042a <cprintf>
  8002af:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002b2:	ff 45 e4             	incl   -0x1c(%ebp)
  8002b5:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8002b9:	7e d2                	jle    80028d <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002bb:	83 ec 0c             	sub    $0xc,%esp
  8002be:	68 1d 1e 80 00       	push   $0x801e1d
  8002c3:	e8 62 01 00 00       	call   80042a <cprintf>
  8002c8:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002cb:	a1 20 30 80 00       	mov    0x803020,%eax
  8002d0:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002d6:	83 ec 08             	sub    $0x8,%esp
  8002d9:	50                   	push   %eax
  8002da:	68 24 1e 80 00       	push   $0x801e24
  8002df:	e8 46 01 00 00       	call   80042a <cprintf>
  8002e4:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8002e7:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ec:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8002f2:	83 ec 08             	sub    $0x8,%esp
  8002f5:	50                   	push   %eax
  8002f6:	68 44 1e 80 00       	push   $0x801e44
  8002fb:	e8 2a 01 00 00       	call   80042a <cprintf>
  800300:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800303:	83 ec 0c             	sub    $0xc,%esp
  800306:	68 04 1d 80 00       	push   $0x801d04
  80030b:	e8 1a 01 00 00       	call   80042a <cprintf>
  800310:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800313:	e8 80 10 00 00       	call   801398 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800318:	e8 1f 00 00 00       	call   80033c <exit>
}
  80031d:	90                   	nop
  80031e:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800321:	5b                   	pop    %ebx
  800322:	5e                   	pop    %esi
  800323:	5f                   	pop    %edi
  800324:	5d                   	pop    %ebp
  800325:	c3                   	ret    

00800326 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800326:	55                   	push   %ebp
  800327:	89 e5                	mov    %esp,%ebp
  800329:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80032c:	83 ec 0c             	sub    $0xc,%esp
  80032f:	6a 00                	push   $0x0
  800331:	e8 8c 12 00 00       	call   8015c2 <sys_destroy_env>
  800336:	83 c4 10             	add    $0x10,%esp
}
  800339:	90                   	nop
  80033a:	c9                   	leave  
  80033b:	c3                   	ret    

0080033c <exit>:

void
exit(void)
{
  80033c:	55                   	push   %ebp
  80033d:	89 e5                	mov    %esp,%ebp
  80033f:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800342:	e8 e1 12 00 00       	call   801628 <sys_exit_env>
}
  800347:	90                   	nop
  800348:	c9                   	leave  
  800349:	c3                   	ret    

0080034a <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80034a:	55                   	push   %ebp
  80034b:	89 e5                	mov    %esp,%ebp
  80034d:	53                   	push   %ebx
  80034e:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800351:	8b 45 0c             	mov    0xc(%ebp),%eax
  800354:	8b 00                	mov    (%eax),%eax
  800356:	8d 48 01             	lea    0x1(%eax),%ecx
  800359:	8b 55 0c             	mov    0xc(%ebp),%edx
  80035c:	89 0a                	mov    %ecx,(%edx)
  80035e:	8b 55 08             	mov    0x8(%ebp),%edx
  800361:	88 d1                	mov    %dl,%cl
  800363:	8b 55 0c             	mov    0xc(%ebp),%edx
  800366:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80036a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80036d:	8b 00                	mov    (%eax),%eax
  80036f:	3d ff 00 00 00       	cmp    $0xff,%eax
  800374:	75 30                	jne    8003a6 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800376:	8b 15 28 31 80 00    	mov    0x803128,%edx
  80037c:	a0 40 30 80 00       	mov    0x803040,%al
  800381:	0f b6 c0             	movzbl %al,%eax
  800384:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800387:	8b 09                	mov    (%ecx),%ecx
  800389:	89 cb                	mov    %ecx,%ebx
  80038b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80038e:	83 c1 08             	add    $0x8,%ecx
  800391:	52                   	push   %edx
  800392:	50                   	push   %eax
  800393:	53                   	push   %ebx
  800394:	51                   	push   %ecx
  800395:	e8 a0 0f 00 00       	call   80133a <sys_cputs>
  80039a:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80039d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003a0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8003a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003a9:	8b 40 04             	mov    0x4(%eax),%eax
  8003ac:	8d 50 01             	lea    0x1(%eax),%edx
  8003af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003b2:	89 50 04             	mov    %edx,0x4(%eax)
}
  8003b5:	90                   	nop
  8003b6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8003b9:	c9                   	leave  
  8003ba:	c3                   	ret    

008003bb <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8003bb:	55                   	push   %ebp
  8003bc:	89 e5                	mov    %esp,%ebp
  8003be:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8003c4:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8003cb:	00 00 00 
	b.cnt = 0;
  8003ce:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003d5:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8003d8:	ff 75 0c             	pushl  0xc(%ebp)
  8003db:	ff 75 08             	pushl  0x8(%ebp)
  8003de:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003e4:	50                   	push   %eax
  8003e5:	68 4a 03 80 00       	push   $0x80034a
  8003ea:	e8 5a 02 00 00       	call   800649 <vprintfmt>
  8003ef:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8003f2:	8b 15 28 31 80 00    	mov    0x803128,%edx
  8003f8:	a0 40 30 80 00       	mov    0x803040,%al
  8003fd:	0f b6 c0             	movzbl %al,%eax
  800400:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800406:	52                   	push   %edx
  800407:	50                   	push   %eax
  800408:	51                   	push   %ecx
  800409:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80040f:	83 c0 08             	add    $0x8,%eax
  800412:	50                   	push   %eax
  800413:	e8 22 0f 00 00       	call   80133a <sys_cputs>
  800418:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80041b:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800422:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800428:	c9                   	leave  
  800429:	c3                   	ret    

0080042a <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80042a:	55                   	push   %ebp
  80042b:	89 e5                	mov    %esp,%ebp
  80042d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800430:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800437:	8d 45 0c             	lea    0xc(%ebp),%eax
  80043a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80043d:	8b 45 08             	mov    0x8(%ebp),%eax
  800440:	83 ec 08             	sub    $0x8,%esp
  800443:	ff 75 f4             	pushl  -0xc(%ebp)
  800446:	50                   	push   %eax
  800447:	e8 6f ff ff ff       	call   8003bb <vcprintf>
  80044c:	83 c4 10             	add    $0x10,%esp
  80044f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800452:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800455:	c9                   	leave  
  800456:	c3                   	ret    

00800457 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800457:	55                   	push   %ebp
  800458:	89 e5                	mov    %esp,%ebp
  80045a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80045d:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800464:	8b 45 08             	mov    0x8(%ebp),%eax
  800467:	c1 e0 08             	shl    $0x8,%eax
  80046a:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  80046f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800472:	83 c0 04             	add    $0x4,%eax
  800475:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800478:	8b 45 0c             	mov    0xc(%ebp),%eax
  80047b:	83 ec 08             	sub    $0x8,%esp
  80047e:	ff 75 f4             	pushl  -0xc(%ebp)
  800481:	50                   	push   %eax
  800482:	e8 34 ff ff ff       	call   8003bb <vcprintf>
  800487:	83 c4 10             	add    $0x10,%esp
  80048a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80048d:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  800494:	07 00 00 

	return cnt;
  800497:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80049a:	c9                   	leave  
  80049b:	c3                   	ret    

0080049c <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80049c:	55                   	push   %ebp
  80049d:	89 e5                	mov    %esp,%ebp
  80049f:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8004a2:	e8 d7 0e 00 00       	call   80137e <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8004a7:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004aa:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8004ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8004b0:	83 ec 08             	sub    $0x8,%esp
  8004b3:	ff 75 f4             	pushl  -0xc(%ebp)
  8004b6:	50                   	push   %eax
  8004b7:	e8 ff fe ff ff       	call   8003bb <vcprintf>
  8004bc:	83 c4 10             	add    $0x10,%esp
  8004bf:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8004c2:	e8 d1 0e 00 00       	call   801398 <sys_unlock_cons>
	return cnt;
  8004c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004ca:	c9                   	leave  
  8004cb:	c3                   	ret    

008004cc <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8004cc:	55                   	push   %ebp
  8004cd:	89 e5                	mov    %esp,%ebp
  8004cf:	53                   	push   %ebx
  8004d0:	83 ec 14             	sub    $0x14,%esp
  8004d3:	8b 45 10             	mov    0x10(%ebp),%eax
  8004d6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8004d9:	8b 45 14             	mov    0x14(%ebp),%eax
  8004dc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8004df:	8b 45 18             	mov    0x18(%ebp),%eax
  8004e2:	ba 00 00 00 00       	mov    $0x0,%edx
  8004e7:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004ea:	77 55                	ja     800541 <printnum+0x75>
  8004ec:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004ef:	72 05                	jb     8004f6 <printnum+0x2a>
  8004f1:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8004f4:	77 4b                	ja     800541 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8004f6:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8004f9:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8004fc:	8b 45 18             	mov    0x18(%ebp),%eax
  8004ff:	ba 00 00 00 00       	mov    $0x0,%edx
  800504:	52                   	push   %edx
  800505:	50                   	push   %eax
  800506:	ff 75 f4             	pushl  -0xc(%ebp)
  800509:	ff 75 f0             	pushl  -0x10(%ebp)
  80050c:	e8 5f 15 00 00       	call   801a70 <__udivdi3>
  800511:	83 c4 10             	add    $0x10,%esp
  800514:	83 ec 04             	sub    $0x4,%esp
  800517:	ff 75 20             	pushl  0x20(%ebp)
  80051a:	53                   	push   %ebx
  80051b:	ff 75 18             	pushl  0x18(%ebp)
  80051e:	52                   	push   %edx
  80051f:	50                   	push   %eax
  800520:	ff 75 0c             	pushl  0xc(%ebp)
  800523:	ff 75 08             	pushl  0x8(%ebp)
  800526:	e8 a1 ff ff ff       	call   8004cc <printnum>
  80052b:	83 c4 20             	add    $0x20,%esp
  80052e:	eb 1a                	jmp    80054a <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800530:	83 ec 08             	sub    $0x8,%esp
  800533:	ff 75 0c             	pushl  0xc(%ebp)
  800536:	ff 75 20             	pushl  0x20(%ebp)
  800539:	8b 45 08             	mov    0x8(%ebp),%eax
  80053c:	ff d0                	call   *%eax
  80053e:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800541:	ff 4d 1c             	decl   0x1c(%ebp)
  800544:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800548:	7f e6                	jg     800530 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80054a:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80054d:	bb 00 00 00 00       	mov    $0x0,%ebx
  800552:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800555:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800558:	53                   	push   %ebx
  800559:	51                   	push   %ecx
  80055a:	52                   	push   %edx
  80055b:	50                   	push   %eax
  80055c:	e8 1f 16 00 00       	call   801b80 <__umoddi3>
  800561:	83 c4 10             	add    $0x10,%esp
  800564:	05 54 21 80 00       	add    $0x802154,%eax
  800569:	8a 00                	mov    (%eax),%al
  80056b:	0f be c0             	movsbl %al,%eax
  80056e:	83 ec 08             	sub    $0x8,%esp
  800571:	ff 75 0c             	pushl  0xc(%ebp)
  800574:	50                   	push   %eax
  800575:	8b 45 08             	mov    0x8(%ebp),%eax
  800578:	ff d0                	call   *%eax
  80057a:	83 c4 10             	add    $0x10,%esp
}
  80057d:	90                   	nop
  80057e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800581:	c9                   	leave  
  800582:	c3                   	ret    

00800583 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800583:	55                   	push   %ebp
  800584:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800586:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80058a:	7e 1c                	jle    8005a8 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80058c:	8b 45 08             	mov    0x8(%ebp),%eax
  80058f:	8b 00                	mov    (%eax),%eax
  800591:	8d 50 08             	lea    0x8(%eax),%edx
  800594:	8b 45 08             	mov    0x8(%ebp),%eax
  800597:	89 10                	mov    %edx,(%eax)
  800599:	8b 45 08             	mov    0x8(%ebp),%eax
  80059c:	8b 00                	mov    (%eax),%eax
  80059e:	83 e8 08             	sub    $0x8,%eax
  8005a1:	8b 50 04             	mov    0x4(%eax),%edx
  8005a4:	8b 00                	mov    (%eax),%eax
  8005a6:	eb 40                	jmp    8005e8 <getuint+0x65>
	else if (lflag)
  8005a8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005ac:	74 1e                	je     8005cc <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8005ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b1:	8b 00                	mov    (%eax),%eax
  8005b3:	8d 50 04             	lea    0x4(%eax),%edx
  8005b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b9:	89 10                	mov    %edx,(%eax)
  8005bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8005be:	8b 00                	mov    (%eax),%eax
  8005c0:	83 e8 04             	sub    $0x4,%eax
  8005c3:	8b 00                	mov    (%eax),%eax
  8005c5:	ba 00 00 00 00       	mov    $0x0,%edx
  8005ca:	eb 1c                	jmp    8005e8 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8005cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8005cf:	8b 00                	mov    (%eax),%eax
  8005d1:	8d 50 04             	lea    0x4(%eax),%edx
  8005d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d7:	89 10                	mov    %edx,(%eax)
  8005d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005dc:	8b 00                	mov    (%eax),%eax
  8005de:	83 e8 04             	sub    $0x4,%eax
  8005e1:	8b 00                	mov    (%eax),%eax
  8005e3:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8005e8:	5d                   	pop    %ebp
  8005e9:	c3                   	ret    

008005ea <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8005ea:	55                   	push   %ebp
  8005eb:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005ed:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005f1:	7e 1c                	jle    80060f <getint+0x25>
		return va_arg(*ap, long long);
  8005f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f6:	8b 00                	mov    (%eax),%eax
  8005f8:	8d 50 08             	lea    0x8(%eax),%edx
  8005fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fe:	89 10                	mov    %edx,(%eax)
  800600:	8b 45 08             	mov    0x8(%ebp),%eax
  800603:	8b 00                	mov    (%eax),%eax
  800605:	83 e8 08             	sub    $0x8,%eax
  800608:	8b 50 04             	mov    0x4(%eax),%edx
  80060b:	8b 00                	mov    (%eax),%eax
  80060d:	eb 38                	jmp    800647 <getint+0x5d>
	else if (lflag)
  80060f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800613:	74 1a                	je     80062f <getint+0x45>
		return va_arg(*ap, long);
  800615:	8b 45 08             	mov    0x8(%ebp),%eax
  800618:	8b 00                	mov    (%eax),%eax
  80061a:	8d 50 04             	lea    0x4(%eax),%edx
  80061d:	8b 45 08             	mov    0x8(%ebp),%eax
  800620:	89 10                	mov    %edx,(%eax)
  800622:	8b 45 08             	mov    0x8(%ebp),%eax
  800625:	8b 00                	mov    (%eax),%eax
  800627:	83 e8 04             	sub    $0x4,%eax
  80062a:	8b 00                	mov    (%eax),%eax
  80062c:	99                   	cltd   
  80062d:	eb 18                	jmp    800647 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80062f:	8b 45 08             	mov    0x8(%ebp),%eax
  800632:	8b 00                	mov    (%eax),%eax
  800634:	8d 50 04             	lea    0x4(%eax),%edx
  800637:	8b 45 08             	mov    0x8(%ebp),%eax
  80063a:	89 10                	mov    %edx,(%eax)
  80063c:	8b 45 08             	mov    0x8(%ebp),%eax
  80063f:	8b 00                	mov    (%eax),%eax
  800641:	83 e8 04             	sub    $0x4,%eax
  800644:	8b 00                	mov    (%eax),%eax
  800646:	99                   	cltd   
}
  800647:	5d                   	pop    %ebp
  800648:	c3                   	ret    

00800649 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800649:	55                   	push   %ebp
  80064a:	89 e5                	mov    %esp,%ebp
  80064c:	56                   	push   %esi
  80064d:	53                   	push   %ebx
  80064e:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800651:	eb 17                	jmp    80066a <vprintfmt+0x21>
			if (ch == '\0')
  800653:	85 db                	test   %ebx,%ebx
  800655:	0f 84 c1 03 00 00    	je     800a1c <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80065b:	83 ec 08             	sub    $0x8,%esp
  80065e:	ff 75 0c             	pushl  0xc(%ebp)
  800661:	53                   	push   %ebx
  800662:	8b 45 08             	mov    0x8(%ebp),%eax
  800665:	ff d0                	call   *%eax
  800667:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80066a:	8b 45 10             	mov    0x10(%ebp),%eax
  80066d:	8d 50 01             	lea    0x1(%eax),%edx
  800670:	89 55 10             	mov    %edx,0x10(%ebp)
  800673:	8a 00                	mov    (%eax),%al
  800675:	0f b6 d8             	movzbl %al,%ebx
  800678:	83 fb 25             	cmp    $0x25,%ebx
  80067b:	75 d6                	jne    800653 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80067d:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800681:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800688:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80068f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800696:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80069d:	8b 45 10             	mov    0x10(%ebp),%eax
  8006a0:	8d 50 01             	lea    0x1(%eax),%edx
  8006a3:	89 55 10             	mov    %edx,0x10(%ebp)
  8006a6:	8a 00                	mov    (%eax),%al
  8006a8:	0f b6 d8             	movzbl %al,%ebx
  8006ab:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8006ae:	83 f8 5b             	cmp    $0x5b,%eax
  8006b1:	0f 87 3d 03 00 00    	ja     8009f4 <vprintfmt+0x3ab>
  8006b7:	8b 04 85 78 21 80 00 	mov    0x802178(,%eax,4),%eax
  8006be:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8006c0:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8006c4:	eb d7                	jmp    80069d <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8006c6:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8006ca:	eb d1                	jmp    80069d <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006cc:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8006d3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006d6:	89 d0                	mov    %edx,%eax
  8006d8:	c1 e0 02             	shl    $0x2,%eax
  8006db:	01 d0                	add    %edx,%eax
  8006dd:	01 c0                	add    %eax,%eax
  8006df:	01 d8                	add    %ebx,%eax
  8006e1:	83 e8 30             	sub    $0x30,%eax
  8006e4:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8006e7:	8b 45 10             	mov    0x10(%ebp),%eax
  8006ea:	8a 00                	mov    (%eax),%al
  8006ec:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8006ef:	83 fb 2f             	cmp    $0x2f,%ebx
  8006f2:	7e 3e                	jle    800732 <vprintfmt+0xe9>
  8006f4:	83 fb 39             	cmp    $0x39,%ebx
  8006f7:	7f 39                	jg     800732 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006f9:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8006fc:	eb d5                	jmp    8006d3 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8006fe:	8b 45 14             	mov    0x14(%ebp),%eax
  800701:	83 c0 04             	add    $0x4,%eax
  800704:	89 45 14             	mov    %eax,0x14(%ebp)
  800707:	8b 45 14             	mov    0x14(%ebp),%eax
  80070a:	83 e8 04             	sub    $0x4,%eax
  80070d:	8b 00                	mov    (%eax),%eax
  80070f:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800712:	eb 1f                	jmp    800733 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800714:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800718:	79 83                	jns    80069d <vprintfmt+0x54>
				width = 0;
  80071a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800721:	e9 77 ff ff ff       	jmp    80069d <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800726:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80072d:	e9 6b ff ff ff       	jmp    80069d <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800732:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800733:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800737:	0f 89 60 ff ff ff    	jns    80069d <vprintfmt+0x54>
				width = precision, precision = -1;
  80073d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800740:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800743:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80074a:	e9 4e ff ff ff       	jmp    80069d <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80074f:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800752:	e9 46 ff ff ff       	jmp    80069d <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800757:	8b 45 14             	mov    0x14(%ebp),%eax
  80075a:	83 c0 04             	add    $0x4,%eax
  80075d:	89 45 14             	mov    %eax,0x14(%ebp)
  800760:	8b 45 14             	mov    0x14(%ebp),%eax
  800763:	83 e8 04             	sub    $0x4,%eax
  800766:	8b 00                	mov    (%eax),%eax
  800768:	83 ec 08             	sub    $0x8,%esp
  80076b:	ff 75 0c             	pushl  0xc(%ebp)
  80076e:	50                   	push   %eax
  80076f:	8b 45 08             	mov    0x8(%ebp),%eax
  800772:	ff d0                	call   *%eax
  800774:	83 c4 10             	add    $0x10,%esp
			break;
  800777:	e9 9b 02 00 00       	jmp    800a17 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80077c:	8b 45 14             	mov    0x14(%ebp),%eax
  80077f:	83 c0 04             	add    $0x4,%eax
  800782:	89 45 14             	mov    %eax,0x14(%ebp)
  800785:	8b 45 14             	mov    0x14(%ebp),%eax
  800788:	83 e8 04             	sub    $0x4,%eax
  80078b:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80078d:	85 db                	test   %ebx,%ebx
  80078f:	79 02                	jns    800793 <vprintfmt+0x14a>
				err = -err;
  800791:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800793:	83 fb 64             	cmp    $0x64,%ebx
  800796:	7f 0b                	jg     8007a3 <vprintfmt+0x15a>
  800798:	8b 34 9d c0 1f 80 00 	mov    0x801fc0(,%ebx,4),%esi
  80079f:	85 f6                	test   %esi,%esi
  8007a1:	75 19                	jne    8007bc <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8007a3:	53                   	push   %ebx
  8007a4:	68 65 21 80 00       	push   $0x802165
  8007a9:	ff 75 0c             	pushl  0xc(%ebp)
  8007ac:	ff 75 08             	pushl  0x8(%ebp)
  8007af:	e8 70 02 00 00       	call   800a24 <printfmt>
  8007b4:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8007b7:	e9 5b 02 00 00       	jmp    800a17 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8007bc:	56                   	push   %esi
  8007bd:	68 6e 21 80 00       	push   $0x80216e
  8007c2:	ff 75 0c             	pushl  0xc(%ebp)
  8007c5:	ff 75 08             	pushl  0x8(%ebp)
  8007c8:	e8 57 02 00 00       	call   800a24 <printfmt>
  8007cd:	83 c4 10             	add    $0x10,%esp
			break;
  8007d0:	e9 42 02 00 00       	jmp    800a17 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8007d5:	8b 45 14             	mov    0x14(%ebp),%eax
  8007d8:	83 c0 04             	add    $0x4,%eax
  8007db:	89 45 14             	mov    %eax,0x14(%ebp)
  8007de:	8b 45 14             	mov    0x14(%ebp),%eax
  8007e1:	83 e8 04             	sub    $0x4,%eax
  8007e4:	8b 30                	mov    (%eax),%esi
  8007e6:	85 f6                	test   %esi,%esi
  8007e8:	75 05                	jne    8007ef <vprintfmt+0x1a6>
				p = "(null)";
  8007ea:	be 71 21 80 00       	mov    $0x802171,%esi
			if (width > 0 && padc != '-')
  8007ef:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007f3:	7e 6d                	jle    800862 <vprintfmt+0x219>
  8007f5:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8007f9:	74 67                	je     800862 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8007fb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007fe:	83 ec 08             	sub    $0x8,%esp
  800801:	50                   	push   %eax
  800802:	56                   	push   %esi
  800803:	e8 1e 03 00 00       	call   800b26 <strnlen>
  800808:	83 c4 10             	add    $0x10,%esp
  80080b:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80080e:	eb 16                	jmp    800826 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800810:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800814:	83 ec 08             	sub    $0x8,%esp
  800817:	ff 75 0c             	pushl  0xc(%ebp)
  80081a:	50                   	push   %eax
  80081b:	8b 45 08             	mov    0x8(%ebp),%eax
  80081e:	ff d0                	call   *%eax
  800820:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800823:	ff 4d e4             	decl   -0x1c(%ebp)
  800826:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80082a:	7f e4                	jg     800810 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80082c:	eb 34                	jmp    800862 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80082e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800832:	74 1c                	je     800850 <vprintfmt+0x207>
  800834:	83 fb 1f             	cmp    $0x1f,%ebx
  800837:	7e 05                	jle    80083e <vprintfmt+0x1f5>
  800839:	83 fb 7e             	cmp    $0x7e,%ebx
  80083c:	7e 12                	jle    800850 <vprintfmt+0x207>
					putch('?', putdat);
  80083e:	83 ec 08             	sub    $0x8,%esp
  800841:	ff 75 0c             	pushl  0xc(%ebp)
  800844:	6a 3f                	push   $0x3f
  800846:	8b 45 08             	mov    0x8(%ebp),%eax
  800849:	ff d0                	call   *%eax
  80084b:	83 c4 10             	add    $0x10,%esp
  80084e:	eb 0f                	jmp    80085f <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800850:	83 ec 08             	sub    $0x8,%esp
  800853:	ff 75 0c             	pushl  0xc(%ebp)
  800856:	53                   	push   %ebx
  800857:	8b 45 08             	mov    0x8(%ebp),%eax
  80085a:	ff d0                	call   *%eax
  80085c:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80085f:	ff 4d e4             	decl   -0x1c(%ebp)
  800862:	89 f0                	mov    %esi,%eax
  800864:	8d 70 01             	lea    0x1(%eax),%esi
  800867:	8a 00                	mov    (%eax),%al
  800869:	0f be d8             	movsbl %al,%ebx
  80086c:	85 db                	test   %ebx,%ebx
  80086e:	74 24                	je     800894 <vprintfmt+0x24b>
  800870:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800874:	78 b8                	js     80082e <vprintfmt+0x1e5>
  800876:	ff 4d e0             	decl   -0x20(%ebp)
  800879:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80087d:	79 af                	jns    80082e <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80087f:	eb 13                	jmp    800894 <vprintfmt+0x24b>
				putch(' ', putdat);
  800881:	83 ec 08             	sub    $0x8,%esp
  800884:	ff 75 0c             	pushl  0xc(%ebp)
  800887:	6a 20                	push   $0x20
  800889:	8b 45 08             	mov    0x8(%ebp),%eax
  80088c:	ff d0                	call   *%eax
  80088e:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800891:	ff 4d e4             	decl   -0x1c(%ebp)
  800894:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800898:	7f e7                	jg     800881 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80089a:	e9 78 01 00 00       	jmp    800a17 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80089f:	83 ec 08             	sub    $0x8,%esp
  8008a2:	ff 75 e8             	pushl  -0x18(%ebp)
  8008a5:	8d 45 14             	lea    0x14(%ebp),%eax
  8008a8:	50                   	push   %eax
  8008a9:	e8 3c fd ff ff       	call   8005ea <getint>
  8008ae:	83 c4 10             	add    $0x10,%esp
  8008b1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008b4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8008b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008ba:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008bd:	85 d2                	test   %edx,%edx
  8008bf:	79 23                	jns    8008e4 <vprintfmt+0x29b>
				putch('-', putdat);
  8008c1:	83 ec 08             	sub    $0x8,%esp
  8008c4:	ff 75 0c             	pushl  0xc(%ebp)
  8008c7:	6a 2d                	push   $0x2d
  8008c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cc:	ff d0                	call   *%eax
  8008ce:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8008d1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008d4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008d7:	f7 d8                	neg    %eax
  8008d9:	83 d2 00             	adc    $0x0,%edx
  8008dc:	f7 da                	neg    %edx
  8008de:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008e1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8008e4:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008eb:	e9 bc 00 00 00       	jmp    8009ac <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8008f0:	83 ec 08             	sub    $0x8,%esp
  8008f3:	ff 75 e8             	pushl  -0x18(%ebp)
  8008f6:	8d 45 14             	lea    0x14(%ebp),%eax
  8008f9:	50                   	push   %eax
  8008fa:	e8 84 fc ff ff       	call   800583 <getuint>
  8008ff:	83 c4 10             	add    $0x10,%esp
  800902:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800905:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800908:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80090f:	e9 98 00 00 00       	jmp    8009ac <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800914:	83 ec 08             	sub    $0x8,%esp
  800917:	ff 75 0c             	pushl  0xc(%ebp)
  80091a:	6a 58                	push   $0x58
  80091c:	8b 45 08             	mov    0x8(%ebp),%eax
  80091f:	ff d0                	call   *%eax
  800921:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800924:	83 ec 08             	sub    $0x8,%esp
  800927:	ff 75 0c             	pushl  0xc(%ebp)
  80092a:	6a 58                	push   $0x58
  80092c:	8b 45 08             	mov    0x8(%ebp),%eax
  80092f:	ff d0                	call   *%eax
  800931:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800934:	83 ec 08             	sub    $0x8,%esp
  800937:	ff 75 0c             	pushl  0xc(%ebp)
  80093a:	6a 58                	push   $0x58
  80093c:	8b 45 08             	mov    0x8(%ebp),%eax
  80093f:	ff d0                	call   *%eax
  800941:	83 c4 10             	add    $0x10,%esp
			break;
  800944:	e9 ce 00 00 00       	jmp    800a17 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800949:	83 ec 08             	sub    $0x8,%esp
  80094c:	ff 75 0c             	pushl  0xc(%ebp)
  80094f:	6a 30                	push   $0x30
  800951:	8b 45 08             	mov    0x8(%ebp),%eax
  800954:	ff d0                	call   *%eax
  800956:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800959:	83 ec 08             	sub    $0x8,%esp
  80095c:	ff 75 0c             	pushl  0xc(%ebp)
  80095f:	6a 78                	push   $0x78
  800961:	8b 45 08             	mov    0x8(%ebp),%eax
  800964:	ff d0                	call   *%eax
  800966:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800969:	8b 45 14             	mov    0x14(%ebp),%eax
  80096c:	83 c0 04             	add    $0x4,%eax
  80096f:	89 45 14             	mov    %eax,0x14(%ebp)
  800972:	8b 45 14             	mov    0x14(%ebp),%eax
  800975:	83 e8 04             	sub    $0x4,%eax
  800978:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80097a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80097d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800984:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80098b:	eb 1f                	jmp    8009ac <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80098d:	83 ec 08             	sub    $0x8,%esp
  800990:	ff 75 e8             	pushl  -0x18(%ebp)
  800993:	8d 45 14             	lea    0x14(%ebp),%eax
  800996:	50                   	push   %eax
  800997:	e8 e7 fb ff ff       	call   800583 <getuint>
  80099c:	83 c4 10             	add    $0x10,%esp
  80099f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009a2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8009a5:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8009ac:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8009b0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8009b3:	83 ec 04             	sub    $0x4,%esp
  8009b6:	52                   	push   %edx
  8009b7:	ff 75 e4             	pushl  -0x1c(%ebp)
  8009ba:	50                   	push   %eax
  8009bb:	ff 75 f4             	pushl  -0xc(%ebp)
  8009be:	ff 75 f0             	pushl  -0x10(%ebp)
  8009c1:	ff 75 0c             	pushl  0xc(%ebp)
  8009c4:	ff 75 08             	pushl  0x8(%ebp)
  8009c7:	e8 00 fb ff ff       	call   8004cc <printnum>
  8009cc:	83 c4 20             	add    $0x20,%esp
			break;
  8009cf:	eb 46                	jmp    800a17 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8009d1:	83 ec 08             	sub    $0x8,%esp
  8009d4:	ff 75 0c             	pushl  0xc(%ebp)
  8009d7:	53                   	push   %ebx
  8009d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009db:	ff d0                	call   *%eax
  8009dd:	83 c4 10             	add    $0x10,%esp
			break;
  8009e0:	eb 35                	jmp    800a17 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8009e2:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  8009e9:	eb 2c                	jmp    800a17 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8009eb:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  8009f2:	eb 23                	jmp    800a17 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8009f4:	83 ec 08             	sub    $0x8,%esp
  8009f7:	ff 75 0c             	pushl  0xc(%ebp)
  8009fa:	6a 25                	push   $0x25
  8009fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ff:	ff d0                	call   *%eax
  800a01:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800a04:	ff 4d 10             	decl   0x10(%ebp)
  800a07:	eb 03                	jmp    800a0c <vprintfmt+0x3c3>
  800a09:	ff 4d 10             	decl   0x10(%ebp)
  800a0c:	8b 45 10             	mov    0x10(%ebp),%eax
  800a0f:	48                   	dec    %eax
  800a10:	8a 00                	mov    (%eax),%al
  800a12:	3c 25                	cmp    $0x25,%al
  800a14:	75 f3                	jne    800a09 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a16:	90                   	nop
		}
	}
  800a17:	e9 35 fc ff ff       	jmp    800651 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a1c:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a1d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a20:	5b                   	pop    %ebx
  800a21:	5e                   	pop    %esi
  800a22:	5d                   	pop    %ebp
  800a23:	c3                   	ret    

00800a24 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a24:	55                   	push   %ebp
  800a25:	89 e5                	mov    %esp,%ebp
  800a27:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a2a:	8d 45 10             	lea    0x10(%ebp),%eax
  800a2d:	83 c0 04             	add    $0x4,%eax
  800a30:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a33:	8b 45 10             	mov    0x10(%ebp),%eax
  800a36:	ff 75 f4             	pushl  -0xc(%ebp)
  800a39:	50                   	push   %eax
  800a3a:	ff 75 0c             	pushl  0xc(%ebp)
  800a3d:	ff 75 08             	pushl  0x8(%ebp)
  800a40:	e8 04 fc ff ff       	call   800649 <vprintfmt>
  800a45:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a48:	90                   	nop
  800a49:	c9                   	leave  
  800a4a:	c3                   	ret    

00800a4b <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a4b:	55                   	push   %ebp
  800a4c:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a51:	8b 40 08             	mov    0x8(%eax),%eax
  800a54:	8d 50 01             	lea    0x1(%eax),%edx
  800a57:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a5a:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a5d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a60:	8b 10                	mov    (%eax),%edx
  800a62:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a65:	8b 40 04             	mov    0x4(%eax),%eax
  800a68:	39 c2                	cmp    %eax,%edx
  800a6a:	73 12                	jae    800a7e <sprintputch+0x33>
		*b->buf++ = ch;
  800a6c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a6f:	8b 00                	mov    (%eax),%eax
  800a71:	8d 48 01             	lea    0x1(%eax),%ecx
  800a74:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a77:	89 0a                	mov    %ecx,(%edx)
  800a79:	8b 55 08             	mov    0x8(%ebp),%edx
  800a7c:	88 10                	mov    %dl,(%eax)
}
  800a7e:	90                   	nop
  800a7f:	5d                   	pop    %ebp
  800a80:	c3                   	ret    

00800a81 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a81:	55                   	push   %ebp
  800a82:	89 e5                	mov    %esp,%ebp
  800a84:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a87:	8b 45 08             	mov    0x8(%ebp),%eax
  800a8a:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a90:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a93:	8b 45 08             	mov    0x8(%ebp),%eax
  800a96:	01 d0                	add    %edx,%eax
  800a98:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a9b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800aa2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800aa6:	74 06                	je     800aae <vsnprintf+0x2d>
  800aa8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800aac:	7f 07                	jg     800ab5 <vsnprintf+0x34>
		return -E_INVAL;
  800aae:	b8 03 00 00 00       	mov    $0x3,%eax
  800ab3:	eb 20                	jmp    800ad5 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800ab5:	ff 75 14             	pushl  0x14(%ebp)
  800ab8:	ff 75 10             	pushl  0x10(%ebp)
  800abb:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800abe:	50                   	push   %eax
  800abf:	68 4b 0a 80 00       	push   $0x800a4b
  800ac4:	e8 80 fb ff ff       	call   800649 <vprintfmt>
  800ac9:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800acc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800acf:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ad2:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ad5:	c9                   	leave  
  800ad6:	c3                   	ret    

00800ad7 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ad7:	55                   	push   %ebp
  800ad8:	89 e5                	mov    %esp,%ebp
  800ada:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800add:	8d 45 10             	lea    0x10(%ebp),%eax
  800ae0:	83 c0 04             	add    $0x4,%eax
  800ae3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ae6:	8b 45 10             	mov    0x10(%ebp),%eax
  800ae9:	ff 75 f4             	pushl  -0xc(%ebp)
  800aec:	50                   	push   %eax
  800aed:	ff 75 0c             	pushl  0xc(%ebp)
  800af0:	ff 75 08             	pushl  0x8(%ebp)
  800af3:	e8 89 ff ff ff       	call   800a81 <vsnprintf>
  800af8:	83 c4 10             	add    $0x10,%esp
  800afb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800afe:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b01:	c9                   	leave  
  800b02:	c3                   	ret    

00800b03 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800b03:	55                   	push   %ebp
  800b04:	89 e5                	mov    %esp,%ebp
  800b06:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800b09:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b10:	eb 06                	jmp    800b18 <strlen+0x15>
		n++;
  800b12:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800b15:	ff 45 08             	incl   0x8(%ebp)
  800b18:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1b:	8a 00                	mov    (%eax),%al
  800b1d:	84 c0                	test   %al,%al
  800b1f:	75 f1                	jne    800b12 <strlen+0xf>
		n++;
	return n;
  800b21:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b24:	c9                   	leave  
  800b25:	c3                   	ret    

00800b26 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800b26:	55                   	push   %ebp
  800b27:	89 e5                	mov    %esp,%ebp
  800b29:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b2c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b33:	eb 09                	jmp    800b3e <strnlen+0x18>
		n++;
  800b35:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b38:	ff 45 08             	incl   0x8(%ebp)
  800b3b:	ff 4d 0c             	decl   0xc(%ebp)
  800b3e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b42:	74 09                	je     800b4d <strnlen+0x27>
  800b44:	8b 45 08             	mov    0x8(%ebp),%eax
  800b47:	8a 00                	mov    (%eax),%al
  800b49:	84 c0                	test   %al,%al
  800b4b:	75 e8                	jne    800b35 <strnlen+0xf>
		n++;
	return n;
  800b4d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b50:	c9                   	leave  
  800b51:	c3                   	ret    

00800b52 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800b52:	55                   	push   %ebp
  800b53:	89 e5                	mov    %esp,%ebp
  800b55:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800b58:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800b5e:	90                   	nop
  800b5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b62:	8d 50 01             	lea    0x1(%eax),%edx
  800b65:	89 55 08             	mov    %edx,0x8(%ebp)
  800b68:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b6b:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b6e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b71:	8a 12                	mov    (%edx),%dl
  800b73:	88 10                	mov    %dl,(%eax)
  800b75:	8a 00                	mov    (%eax),%al
  800b77:	84 c0                	test   %al,%al
  800b79:	75 e4                	jne    800b5f <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b7b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b7e:	c9                   	leave  
  800b7f:	c3                   	ret    

00800b80 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b80:	55                   	push   %ebp
  800b81:	89 e5                	mov    %esp,%ebp
  800b83:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b86:	8b 45 08             	mov    0x8(%ebp),%eax
  800b89:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b8c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b93:	eb 1f                	jmp    800bb4 <strncpy+0x34>
		*dst++ = *src;
  800b95:	8b 45 08             	mov    0x8(%ebp),%eax
  800b98:	8d 50 01             	lea    0x1(%eax),%edx
  800b9b:	89 55 08             	mov    %edx,0x8(%ebp)
  800b9e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ba1:	8a 12                	mov    (%edx),%dl
  800ba3:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800ba5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ba8:	8a 00                	mov    (%eax),%al
  800baa:	84 c0                	test   %al,%al
  800bac:	74 03                	je     800bb1 <strncpy+0x31>
			src++;
  800bae:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800bb1:	ff 45 fc             	incl   -0x4(%ebp)
  800bb4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800bb7:	3b 45 10             	cmp    0x10(%ebp),%eax
  800bba:	72 d9                	jb     800b95 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800bbc:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800bbf:	c9                   	leave  
  800bc0:	c3                   	ret    

00800bc1 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800bc1:	55                   	push   %ebp
  800bc2:	89 e5                	mov    %esp,%ebp
  800bc4:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800bc7:	8b 45 08             	mov    0x8(%ebp),%eax
  800bca:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800bcd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bd1:	74 30                	je     800c03 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800bd3:	eb 16                	jmp    800beb <strlcpy+0x2a>
			*dst++ = *src++;
  800bd5:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd8:	8d 50 01             	lea    0x1(%eax),%edx
  800bdb:	89 55 08             	mov    %edx,0x8(%ebp)
  800bde:	8b 55 0c             	mov    0xc(%ebp),%edx
  800be1:	8d 4a 01             	lea    0x1(%edx),%ecx
  800be4:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800be7:	8a 12                	mov    (%edx),%dl
  800be9:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800beb:	ff 4d 10             	decl   0x10(%ebp)
  800bee:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bf2:	74 09                	je     800bfd <strlcpy+0x3c>
  800bf4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf7:	8a 00                	mov    (%eax),%al
  800bf9:	84 c0                	test   %al,%al
  800bfb:	75 d8                	jne    800bd5 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800bfd:	8b 45 08             	mov    0x8(%ebp),%eax
  800c00:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800c03:	8b 55 08             	mov    0x8(%ebp),%edx
  800c06:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c09:	29 c2                	sub    %eax,%edx
  800c0b:	89 d0                	mov    %edx,%eax
}
  800c0d:	c9                   	leave  
  800c0e:	c3                   	ret    

00800c0f <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800c0f:	55                   	push   %ebp
  800c10:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800c12:	eb 06                	jmp    800c1a <strcmp+0xb>
		p++, q++;
  800c14:	ff 45 08             	incl   0x8(%ebp)
  800c17:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800c1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c1d:	8a 00                	mov    (%eax),%al
  800c1f:	84 c0                	test   %al,%al
  800c21:	74 0e                	je     800c31 <strcmp+0x22>
  800c23:	8b 45 08             	mov    0x8(%ebp),%eax
  800c26:	8a 10                	mov    (%eax),%dl
  800c28:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c2b:	8a 00                	mov    (%eax),%al
  800c2d:	38 c2                	cmp    %al,%dl
  800c2f:	74 e3                	je     800c14 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800c31:	8b 45 08             	mov    0x8(%ebp),%eax
  800c34:	8a 00                	mov    (%eax),%al
  800c36:	0f b6 d0             	movzbl %al,%edx
  800c39:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3c:	8a 00                	mov    (%eax),%al
  800c3e:	0f b6 c0             	movzbl %al,%eax
  800c41:	29 c2                	sub    %eax,%edx
  800c43:	89 d0                	mov    %edx,%eax
}
  800c45:	5d                   	pop    %ebp
  800c46:	c3                   	ret    

00800c47 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800c47:	55                   	push   %ebp
  800c48:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800c4a:	eb 09                	jmp    800c55 <strncmp+0xe>
		n--, p++, q++;
  800c4c:	ff 4d 10             	decl   0x10(%ebp)
  800c4f:	ff 45 08             	incl   0x8(%ebp)
  800c52:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800c55:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c59:	74 17                	je     800c72 <strncmp+0x2b>
  800c5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5e:	8a 00                	mov    (%eax),%al
  800c60:	84 c0                	test   %al,%al
  800c62:	74 0e                	je     800c72 <strncmp+0x2b>
  800c64:	8b 45 08             	mov    0x8(%ebp),%eax
  800c67:	8a 10                	mov    (%eax),%dl
  800c69:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c6c:	8a 00                	mov    (%eax),%al
  800c6e:	38 c2                	cmp    %al,%dl
  800c70:	74 da                	je     800c4c <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800c72:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c76:	75 07                	jne    800c7f <strncmp+0x38>
		return 0;
  800c78:	b8 00 00 00 00       	mov    $0x0,%eax
  800c7d:	eb 14                	jmp    800c93 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c82:	8a 00                	mov    (%eax),%al
  800c84:	0f b6 d0             	movzbl %al,%edx
  800c87:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c8a:	8a 00                	mov    (%eax),%al
  800c8c:	0f b6 c0             	movzbl %al,%eax
  800c8f:	29 c2                	sub    %eax,%edx
  800c91:	89 d0                	mov    %edx,%eax
}
  800c93:	5d                   	pop    %ebp
  800c94:	c3                   	ret    

00800c95 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c95:	55                   	push   %ebp
  800c96:	89 e5                	mov    %esp,%ebp
  800c98:	83 ec 04             	sub    $0x4,%esp
  800c9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c9e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ca1:	eb 12                	jmp    800cb5 <strchr+0x20>
		if (*s == c)
  800ca3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca6:	8a 00                	mov    (%eax),%al
  800ca8:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800cab:	75 05                	jne    800cb2 <strchr+0x1d>
			return (char *) s;
  800cad:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb0:	eb 11                	jmp    800cc3 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800cb2:	ff 45 08             	incl   0x8(%ebp)
  800cb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb8:	8a 00                	mov    (%eax),%al
  800cba:	84 c0                	test   %al,%al
  800cbc:	75 e5                	jne    800ca3 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800cbe:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800cc3:	c9                   	leave  
  800cc4:	c3                   	ret    

00800cc5 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800cc5:	55                   	push   %ebp
  800cc6:	89 e5                	mov    %esp,%ebp
  800cc8:	83 ec 04             	sub    $0x4,%esp
  800ccb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cce:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800cd1:	eb 0d                	jmp    800ce0 <strfind+0x1b>
		if (*s == c)
  800cd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd6:	8a 00                	mov    (%eax),%al
  800cd8:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800cdb:	74 0e                	je     800ceb <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800cdd:	ff 45 08             	incl   0x8(%ebp)
  800ce0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce3:	8a 00                	mov    (%eax),%al
  800ce5:	84 c0                	test   %al,%al
  800ce7:	75 ea                	jne    800cd3 <strfind+0xe>
  800ce9:	eb 01                	jmp    800cec <strfind+0x27>
		if (*s == c)
			break;
  800ceb:	90                   	nop
	return (char *) s;
  800cec:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800cef:	c9                   	leave  
  800cf0:	c3                   	ret    

00800cf1 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800cf1:	55                   	push   %ebp
  800cf2:	89 e5                	mov    %esp,%ebp
  800cf4:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800cf7:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfa:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800cfd:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d01:	76 63                	jbe    800d66 <memset+0x75>
		uint64 data_block = c;
  800d03:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d06:	99                   	cltd   
  800d07:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d0a:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800d0d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d10:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d13:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800d17:	c1 e0 08             	shl    $0x8,%eax
  800d1a:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d1d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800d20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d23:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d26:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800d2a:	c1 e0 10             	shl    $0x10,%eax
  800d2d:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d30:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d33:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d36:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d39:	89 c2                	mov    %eax,%edx
  800d3b:	b8 00 00 00 00       	mov    $0x0,%eax
  800d40:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d43:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800d46:	eb 18                	jmp    800d60 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800d48:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800d4b:	8d 41 08             	lea    0x8(%ecx),%eax
  800d4e:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800d51:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d54:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d57:	89 01                	mov    %eax,(%ecx)
  800d59:	89 51 04             	mov    %edx,0x4(%ecx)
  800d5c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800d60:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d64:	77 e2                	ja     800d48 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800d66:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d6a:	74 23                	je     800d8f <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800d6c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d6f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800d72:	eb 0e                	jmp    800d82 <memset+0x91>
			*p8++ = (uint8)c;
  800d74:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d77:	8d 50 01             	lea    0x1(%eax),%edx
  800d7a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d7d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d80:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d82:	8b 45 10             	mov    0x10(%ebp),%eax
  800d85:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d88:	89 55 10             	mov    %edx,0x10(%ebp)
  800d8b:	85 c0                	test   %eax,%eax
  800d8d:	75 e5                	jne    800d74 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d8f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d92:	c9                   	leave  
  800d93:	c3                   	ret    

00800d94 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d94:	55                   	push   %ebp
  800d95:	89 e5                	mov    %esp,%ebp
  800d97:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d9d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800da0:	8b 45 08             	mov    0x8(%ebp),%eax
  800da3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800da6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800daa:	76 24                	jbe    800dd0 <memcpy+0x3c>
		while(n >= 8){
  800dac:	eb 1c                	jmp    800dca <memcpy+0x36>
			*d64 = *s64;
  800dae:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800db1:	8b 50 04             	mov    0x4(%eax),%edx
  800db4:	8b 00                	mov    (%eax),%eax
  800db6:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800db9:	89 01                	mov    %eax,(%ecx)
  800dbb:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800dbe:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800dc2:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800dc6:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800dca:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800dce:	77 de                	ja     800dae <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800dd0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dd4:	74 31                	je     800e07 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800dd6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dd9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800ddc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ddf:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800de2:	eb 16                	jmp    800dfa <memcpy+0x66>
			*d8++ = *s8++;
  800de4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800de7:	8d 50 01             	lea    0x1(%eax),%edx
  800dea:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800ded:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800df0:	8d 4a 01             	lea    0x1(%edx),%ecx
  800df3:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800df6:	8a 12                	mov    (%edx),%dl
  800df8:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800dfa:	8b 45 10             	mov    0x10(%ebp),%eax
  800dfd:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e00:	89 55 10             	mov    %edx,0x10(%ebp)
  800e03:	85 c0                	test   %eax,%eax
  800e05:	75 dd                	jne    800de4 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800e07:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e0a:	c9                   	leave  
  800e0b:	c3                   	ret    

00800e0c <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800e0c:	55                   	push   %ebp
  800e0d:	89 e5                	mov    %esp,%ebp
  800e0f:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800e12:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e15:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800e18:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800e1e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e21:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e24:	73 50                	jae    800e76 <memmove+0x6a>
  800e26:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e29:	8b 45 10             	mov    0x10(%ebp),%eax
  800e2c:	01 d0                	add    %edx,%eax
  800e2e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e31:	76 43                	jbe    800e76 <memmove+0x6a>
		s += n;
  800e33:	8b 45 10             	mov    0x10(%ebp),%eax
  800e36:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800e39:	8b 45 10             	mov    0x10(%ebp),%eax
  800e3c:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800e3f:	eb 10                	jmp    800e51 <memmove+0x45>
			*--d = *--s;
  800e41:	ff 4d f8             	decl   -0x8(%ebp)
  800e44:	ff 4d fc             	decl   -0x4(%ebp)
  800e47:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e4a:	8a 10                	mov    (%eax),%dl
  800e4c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e4f:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800e51:	8b 45 10             	mov    0x10(%ebp),%eax
  800e54:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e57:	89 55 10             	mov    %edx,0x10(%ebp)
  800e5a:	85 c0                	test   %eax,%eax
  800e5c:	75 e3                	jne    800e41 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800e5e:	eb 23                	jmp    800e83 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800e60:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e63:	8d 50 01             	lea    0x1(%eax),%edx
  800e66:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800e69:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e6c:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e6f:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800e72:	8a 12                	mov    (%edx),%dl
  800e74:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800e76:	8b 45 10             	mov    0x10(%ebp),%eax
  800e79:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e7c:	89 55 10             	mov    %edx,0x10(%ebp)
  800e7f:	85 c0                	test   %eax,%eax
  800e81:	75 dd                	jne    800e60 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e83:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e86:	c9                   	leave  
  800e87:	c3                   	ret    

00800e88 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e88:	55                   	push   %ebp
  800e89:	89 e5                	mov    %esp,%ebp
  800e8b:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e91:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e94:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e97:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e9a:	eb 2a                	jmp    800ec6 <memcmp+0x3e>
		if (*s1 != *s2)
  800e9c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e9f:	8a 10                	mov    (%eax),%dl
  800ea1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ea4:	8a 00                	mov    (%eax),%al
  800ea6:	38 c2                	cmp    %al,%dl
  800ea8:	74 16                	je     800ec0 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800eaa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ead:	8a 00                	mov    (%eax),%al
  800eaf:	0f b6 d0             	movzbl %al,%edx
  800eb2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800eb5:	8a 00                	mov    (%eax),%al
  800eb7:	0f b6 c0             	movzbl %al,%eax
  800eba:	29 c2                	sub    %eax,%edx
  800ebc:	89 d0                	mov    %edx,%eax
  800ebe:	eb 18                	jmp    800ed8 <memcmp+0x50>
		s1++, s2++;
  800ec0:	ff 45 fc             	incl   -0x4(%ebp)
  800ec3:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800ec6:	8b 45 10             	mov    0x10(%ebp),%eax
  800ec9:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ecc:	89 55 10             	mov    %edx,0x10(%ebp)
  800ecf:	85 c0                	test   %eax,%eax
  800ed1:	75 c9                	jne    800e9c <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800ed3:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ed8:	c9                   	leave  
  800ed9:	c3                   	ret    

00800eda <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800eda:	55                   	push   %ebp
  800edb:	89 e5                	mov    %esp,%ebp
  800edd:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800ee0:	8b 55 08             	mov    0x8(%ebp),%edx
  800ee3:	8b 45 10             	mov    0x10(%ebp),%eax
  800ee6:	01 d0                	add    %edx,%eax
  800ee8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800eeb:	eb 15                	jmp    800f02 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800eed:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef0:	8a 00                	mov    (%eax),%al
  800ef2:	0f b6 d0             	movzbl %al,%edx
  800ef5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef8:	0f b6 c0             	movzbl %al,%eax
  800efb:	39 c2                	cmp    %eax,%edx
  800efd:	74 0d                	je     800f0c <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800eff:	ff 45 08             	incl   0x8(%ebp)
  800f02:	8b 45 08             	mov    0x8(%ebp),%eax
  800f05:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800f08:	72 e3                	jb     800eed <memfind+0x13>
  800f0a:	eb 01                	jmp    800f0d <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800f0c:	90                   	nop
	return (void *) s;
  800f0d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f10:	c9                   	leave  
  800f11:	c3                   	ret    

00800f12 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800f12:	55                   	push   %ebp
  800f13:	89 e5                	mov    %esp,%ebp
  800f15:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800f18:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800f1f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f26:	eb 03                	jmp    800f2b <strtol+0x19>
		s++;
  800f28:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2e:	8a 00                	mov    (%eax),%al
  800f30:	3c 20                	cmp    $0x20,%al
  800f32:	74 f4                	je     800f28 <strtol+0x16>
  800f34:	8b 45 08             	mov    0x8(%ebp),%eax
  800f37:	8a 00                	mov    (%eax),%al
  800f39:	3c 09                	cmp    $0x9,%al
  800f3b:	74 eb                	je     800f28 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800f3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f40:	8a 00                	mov    (%eax),%al
  800f42:	3c 2b                	cmp    $0x2b,%al
  800f44:	75 05                	jne    800f4b <strtol+0x39>
		s++;
  800f46:	ff 45 08             	incl   0x8(%ebp)
  800f49:	eb 13                	jmp    800f5e <strtol+0x4c>
	else if (*s == '-')
  800f4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4e:	8a 00                	mov    (%eax),%al
  800f50:	3c 2d                	cmp    $0x2d,%al
  800f52:	75 0a                	jne    800f5e <strtol+0x4c>
		s++, neg = 1;
  800f54:	ff 45 08             	incl   0x8(%ebp)
  800f57:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800f5e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f62:	74 06                	je     800f6a <strtol+0x58>
  800f64:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800f68:	75 20                	jne    800f8a <strtol+0x78>
  800f6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6d:	8a 00                	mov    (%eax),%al
  800f6f:	3c 30                	cmp    $0x30,%al
  800f71:	75 17                	jne    800f8a <strtol+0x78>
  800f73:	8b 45 08             	mov    0x8(%ebp),%eax
  800f76:	40                   	inc    %eax
  800f77:	8a 00                	mov    (%eax),%al
  800f79:	3c 78                	cmp    $0x78,%al
  800f7b:	75 0d                	jne    800f8a <strtol+0x78>
		s += 2, base = 16;
  800f7d:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f81:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f88:	eb 28                	jmp    800fb2 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f8a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f8e:	75 15                	jne    800fa5 <strtol+0x93>
  800f90:	8b 45 08             	mov    0x8(%ebp),%eax
  800f93:	8a 00                	mov    (%eax),%al
  800f95:	3c 30                	cmp    $0x30,%al
  800f97:	75 0c                	jne    800fa5 <strtol+0x93>
		s++, base = 8;
  800f99:	ff 45 08             	incl   0x8(%ebp)
  800f9c:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800fa3:	eb 0d                	jmp    800fb2 <strtol+0xa0>
	else if (base == 0)
  800fa5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fa9:	75 07                	jne    800fb2 <strtol+0xa0>
		base = 10;
  800fab:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800fb2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb5:	8a 00                	mov    (%eax),%al
  800fb7:	3c 2f                	cmp    $0x2f,%al
  800fb9:	7e 19                	jle    800fd4 <strtol+0xc2>
  800fbb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fbe:	8a 00                	mov    (%eax),%al
  800fc0:	3c 39                	cmp    $0x39,%al
  800fc2:	7f 10                	jg     800fd4 <strtol+0xc2>
			dig = *s - '0';
  800fc4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc7:	8a 00                	mov    (%eax),%al
  800fc9:	0f be c0             	movsbl %al,%eax
  800fcc:	83 e8 30             	sub    $0x30,%eax
  800fcf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fd2:	eb 42                	jmp    801016 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800fd4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd7:	8a 00                	mov    (%eax),%al
  800fd9:	3c 60                	cmp    $0x60,%al
  800fdb:	7e 19                	jle    800ff6 <strtol+0xe4>
  800fdd:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe0:	8a 00                	mov    (%eax),%al
  800fe2:	3c 7a                	cmp    $0x7a,%al
  800fe4:	7f 10                	jg     800ff6 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800fe6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe9:	8a 00                	mov    (%eax),%al
  800feb:	0f be c0             	movsbl %al,%eax
  800fee:	83 e8 57             	sub    $0x57,%eax
  800ff1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800ff4:	eb 20                	jmp    801016 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800ff6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff9:	8a 00                	mov    (%eax),%al
  800ffb:	3c 40                	cmp    $0x40,%al
  800ffd:	7e 39                	jle    801038 <strtol+0x126>
  800fff:	8b 45 08             	mov    0x8(%ebp),%eax
  801002:	8a 00                	mov    (%eax),%al
  801004:	3c 5a                	cmp    $0x5a,%al
  801006:	7f 30                	jg     801038 <strtol+0x126>
			dig = *s - 'A' + 10;
  801008:	8b 45 08             	mov    0x8(%ebp),%eax
  80100b:	8a 00                	mov    (%eax),%al
  80100d:	0f be c0             	movsbl %al,%eax
  801010:	83 e8 37             	sub    $0x37,%eax
  801013:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801016:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801019:	3b 45 10             	cmp    0x10(%ebp),%eax
  80101c:	7d 19                	jge    801037 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80101e:	ff 45 08             	incl   0x8(%ebp)
  801021:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801024:	0f af 45 10          	imul   0x10(%ebp),%eax
  801028:	89 c2                	mov    %eax,%edx
  80102a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80102d:	01 d0                	add    %edx,%eax
  80102f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801032:	e9 7b ff ff ff       	jmp    800fb2 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801037:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801038:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80103c:	74 08                	je     801046 <strtol+0x134>
		*endptr = (char *) s;
  80103e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801041:	8b 55 08             	mov    0x8(%ebp),%edx
  801044:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801046:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80104a:	74 07                	je     801053 <strtol+0x141>
  80104c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80104f:	f7 d8                	neg    %eax
  801051:	eb 03                	jmp    801056 <strtol+0x144>
  801053:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801056:	c9                   	leave  
  801057:	c3                   	ret    

00801058 <ltostr>:

void
ltostr(long value, char *str)
{
  801058:	55                   	push   %ebp
  801059:	89 e5                	mov    %esp,%ebp
  80105b:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80105e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801065:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80106c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801070:	79 13                	jns    801085 <ltostr+0x2d>
	{
		neg = 1;
  801072:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801079:	8b 45 0c             	mov    0xc(%ebp),%eax
  80107c:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80107f:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801082:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801085:	8b 45 08             	mov    0x8(%ebp),%eax
  801088:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80108d:	99                   	cltd   
  80108e:	f7 f9                	idiv   %ecx
  801090:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801093:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801096:	8d 50 01             	lea    0x1(%eax),%edx
  801099:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80109c:	89 c2                	mov    %eax,%edx
  80109e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010a1:	01 d0                	add    %edx,%eax
  8010a3:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8010a6:	83 c2 30             	add    $0x30,%edx
  8010a9:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8010ab:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8010ae:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8010b3:	f7 e9                	imul   %ecx
  8010b5:	c1 fa 02             	sar    $0x2,%edx
  8010b8:	89 c8                	mov    %ecx,%eax
  8010ba:	c1 f8 1f             	sar    $0x1f,%eax
  8010bd:	29 c2                	sub    %eax,%edx
  8010bf:	89 d0                	mov    %edx,%eax
  8010c1:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8010c4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8010c8:	75 bb                	jne    801085 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8010ca:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8010d1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010d4:	48                   	dec    %eax
  8010d5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8010d8:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8010dc:	74 3d                	je     80111b <ltostr+0xc3>
		start = 1 ;
  8010de:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8010e5:	eb 34                	jmp    80111b <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8010e7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ed:	01 d0                	add    %edx,%eax
  8010ef:	8a 00                	mov    (%eax),%al
  8010f1:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8010f4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010fa:	01 c2                	add    %eax,%edx
  8010fc:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8010ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801102:	01 c8                	add    %ecx,%eax
  801104:	8a 00                	mov    (%eax),%al
  801106:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801108:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80110b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110e:	01 c2                	add    %eax,%edx
  801110:	8a 45 eb             	mov    -0x15(%ebp),%al
  801113:	88 02                	mov    %al,(%edx)
		start++ ;
  801115:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801118:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80111b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80111e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801121:	7c c4                	jl     8010e7 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801123:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801126:	8b 45 0c             	mov    0xc(%ebp),%eax
  801129:	01 d0                	add    %edx,%eax
  80112b:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80112e:	90                   	nop
  80112f:	c9                   	leave  
  801130:	c3                   	ret    

00801131 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801131:	55                   	push   %ebp
  801132:	89 e5                	mov    %esp,%ebp
  801134:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801137:	ff 75 08             	pushl  0x8(%ebp)
  80113a:	e8 c4 f9 ff ff       	call   800b03 <strlen>
  80113f:	83 c4 04             	add    $0x4,%esp
  801142:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801145:	ff 75 0c             	pushl  0xc(%ebp)
  801148:	e8 b6 f9 ff ff       	call   800b03 <strlen>
  80114d:	83 c4 04             	add    $0x4,%esp
  801150:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801153:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80115a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801161:	eb 17                	jmp    80117a <strcconcat+0x49>
		final[s] = str1[s] ;
  801163:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801166:	8b 45 10             	mov    0x10(%ebp),%eax
  801169:	01 c2                	add    %eax,%edx
  80116b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80116e:	8b 45 08             	mov    0x8(%ebp),%eax
  801171:	01 c8                	add    %ecx,%eax
  801173:	8a 00                	mov    (%eax),%al
  801175:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801177:	ff 45 fc             	incl   -0x4(%ebp)
  80117a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80117d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801180:	7c e1                	jl     801163 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801182:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801189:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801190:	eb 1f                	jmp    8011b1 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801192:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801195:	8d 50 01             	lea    0x1(%eax),%edx
  801198:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80119b:	89 c2                	mov    %eax,%edx
  80119d:	8b 45 10             	mov    0x10(%ebp),%eax
  8011a0:	01 c2                	add    %eax,%edx
  8011a2:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8011a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a8:	01 c8                	add    %ecx,%eax
  8011aa:	8a 00                	mov    (%eax),%al
  8011ac:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8011ae:	ff 45 f8             	incl   -0x8(%ebp)
  8011b1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011b4:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8011b7:	7c d9                	jl     801192 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8011b9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8011bf:	01 d0                	add    %edx,%eax
  8011c1:	c6 00 00             	movb   $0x0,(%eax)
}
  8011c4:	90                   	nop
  8011c5:	c9                   	leave  
  8011c6:	c3                   	ret    

008011c7 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8011c7:	55                   	push   %ebp
  8011c8:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8011ca:	8b 45 14             	mov    0x14(%ebp),%eax
  8011cd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8011d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8011d6:	8b 00                	mov    (%eax),%eax
  8011d8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011df:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e2:	01 d0                	add    %edx,%eax
  8011e4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011ea:	eb 0c                	jmp    8011f8 <strsplit+0x31>
			*string++ = 0;
  8011ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ef:	8d 50 01             	lea    0x1(%eax),%edx
  8011f2:	89 55 08             	mov    %edx,0x8(%ebp)
  8011f5:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fb:	8a 00                	mov    (%eax),%al
  8011fd:	84 c0                	test   %al,%al
  8011ff:	74 18                	je     801219 <strsplit+0x52>
  801201:	8b 45 08             	mov    0x8(%ebp),%eax
  801204:	8a 00                	mov    (%eax),%al
  801206:	0f be c0             	movsbl %al,%eax
  801209:	50                   	push   %eax
  80120a:	ff 75 0c             	pushl  0xc(%ebp)
  80120d:	e8 83 fa ff ff       	call   800c95 <strchr>
  801212:	83 c4 08             	add    $0x8,%esp
  801215:	85 c0                	test   %eax,%eax
  801217:	75 d3                	jne    8011ec <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801219:	8b 45 08             	mov    0x8(%ebp),%eax
  80121c:	8a 00                	mov    (%eax),%al
  80121e:	84 c0                	test   %al,%al
  801220:	74 5a                	je     80127c <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801222:	8b 45 14             	mov    0x14(%ebp),%eax
  801225:	8b 00                	mov    (%eax),%eax
  801227:	83 f8 0f             	cmp    $0xf,%eax
  80122a:	75 07                	jne    801233 <strsplit+0x6c>
		{
			return 0;
  80122c:	b8 00 00 00 00       	mov    $0x0,%eax
  801231:	eb 66                	jmp    801299 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801233:	8b 45 14             	mov    0x14(%ebp),%eax
  801236:	8b 00                	mov    (%eax),%eax
  801238:	8d 48 01             	lea    0x1(%eax),%ecx
  80123b:	8b 55 14             	mov    0x14(%ebp),%edx
  80123e:	89 0a                	mov    %ecx,(%edx)
  801240:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801247:	8b 45 10             	mov    0x10(%ebp),%eax
  80124a:	01 c2                	add    %eax,%edx
  80124c:	8b 45 08             	mov    0x8(%ebp),%eax
  80124f:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801251:	eb 03                	jmp    801256 <strsplit+0x8f>
			string++;
  801253:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801256:	8b 45 08             	mov    0x8(%ebp),%eax
  801259:	8a 00                	mov    (%eax),%al
  80125b:	84 c0                	test   %al,%al
  80125d:	74 8b                	je     8011ea <strsplit+0x23>
  80125f:	8b 45 08             	mov    0x8(%ebp),%eax
  801262:	8a 00                	mov    (%eax),%al
  801264:	0f be c0             	movsbl %al,%eax
  801267:	50                   	push   %eax
  801268:	ff 75 0c             	pushl  0xc(%ebp)
  80126b:	e8 25 fa ff ff       	call   800c95 <strchr>
  801270:	83 c4 08             	add    $0x8,%esp
  801273:	85 c0                	test   %eax,%eax
  801275:	74 dc                	je     801253 <strsplit+0x8c>
			string++;
	}
  801277:	e9 6e ff ff ff       	jmp    8011ea <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80127c:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80127d:	8b 45 14             	mov    0x14(%ebp),%eax
  801280:	8b 00                	mov    (%eax),%eax
  801282:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801289:	8b 45 10             	mov    0x10(%ebp),%eax
  80128c:	01 d0                	add    %edx,%eax
  80128e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801294:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801299:	c9                   	leave  
  80129a:	c3                   	ret    

0080129b <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80129b:	55                   	push   %ebp
  80129c:	89 e5                	mov    %esp,%ebp
  80129e:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8012a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8012a7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012ae:	eb 4a                	jmp    8012fa <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8012b0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b6:	01 c2                	add    %eax,%edx
  8012b8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012be:	01 c8                	add    %ecx,%eax
  8012c0:	8a 00                	mov    (%eax),%al
  8012c2:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8012c4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ca:	01 d0                	add    %edx,%eax
  8012cc:	8a 00                	mov    (%eax),%al
  8012ce:	3c 40                	cmp    $0x40,%al
  8012d0:	7e 25                	jle    8012f7 <str2lower+0x5c>
  8012d2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d8:	01 d0                	add    %edx,%eax
  8012da:	8a 00                	mov    (%eax),%al
  8012dc:	3c 5a                	cmp    $0x5a,%al
  8012de:	7f 17                	jg     8012f7 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8012e0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e6:	01 d0                	add    %edx,%eax
  8012e8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012eb:	8b 55 08             	mov    0x8(%ebp),%edx
  8012ee:	01 ca                	add    %ecx,%edx
  8012f0:	8a 12                	mov    (%edx),%dl
  8012f2:	83 c2 20             	add    $0x20,%edx
  8012f5:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8012f7:	ff 45 fc             	incl   -0x4(%ebp)
  8012fa:	ff 75 0c             	pushl  0xc(%ebp)
  8012fd:	e8 01 f8 ff ff       	call   800b03 <strlen>
  801302:	83 c4 04             	add    $0x4,%esp
  801305:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801308:	7f a6                	jg     8012b0 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80130a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80130d:	c9                   	leave  
  80130e:	c3                   	ret    

0080130f <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80130f:	55                   	push   %ebp
  801310:	89 e5                	mov    %esp,%ebp
  801312:	57                   	push   %edi
  801313:	56                   	push   %esi
  801314:	53                   	push   %ebx
  801315:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801318:	8b 45 08             	mov    0x8(%ebp),%eax
  80131b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80131e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801321:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801324:	8b 7d 18             	mov    0x18(%ebp),%edi
  801327:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80132a:	cd 30                	int    $0x30
  80132c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80132f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801332:	83 c4 10             	add    $0x10,%esp
  801335:	5b                   	pop    %ebx
  801336:	5e                   	pop    %esi
  801337:	5f                   	pop    %edi
  801338:	5d                   	pop    %ebp
  801339:	c3                   	ret    

0080133a <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80133a:	55                   	push   %ebp
  80133b:	89 e5                	mov    %esp,%ebp
  80133d:	83 ec 04             	sub    $0x4,%esp
  801340:	8b 45 10             	mov    0x10(%ebp),%eax
  801343:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801346:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801349:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80134d:	8b 45 08             	mov    0x8(%ebp),%eax
  801350:	6a 00                	push   $0x0
  801352:	51                   	push   %ecx
  801353:	52                   	push   %edx
  801354:	ff 75 0c             	pushl  0xc(%ebp)
  801357:	50                   	push   %eax
  801358:	6a 00                	push   $0x0
  80135a:	e8 b0 ff ff ff       	call   80130f <syscall>
  80135f:	83 c4 18             	add    $0x18,%esp
}
  801362:	90                   	nop
  801363:	c9                   	leave  
  801364:	c3                   	ret    

00801365 <sys_cgetc>:

int
sys_cgetc(void)
{
  801365:	55                   	push   %ebp
  801366:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801368:	6a 00                	push   $0x0
  80136a:	6a 00                	push   $0x0
  80136c:	6a 00                	push   $0x0
  80136e:	6a 00                	push   $0x0
  801370:	6a 00                	push   $0x0
  801372:	6a 02                	push   $0x2
  801374:	e8 96 ff ff ff       	call   80130f <syscall>
  801379:	83 c4 18             	add    $0x18,%esp
}
  80137c:	c9                   	leave  
  80137d:	c3                   	ret    

0080137e <sys_lock_cons>:

void sys_lock_cons(void)
{
  80137e:	55                   	push   %ebp
  80137f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801381:	6a 00                	push   $0x0
  801383:	6a 00                	push   $0x0
  801385:	6a 00                	push   $0x0
  801387:	6a 00                	push   $0x0
  801389:	6a 00                	push   $0x0
  80138b:	6a 03                	push   $0x3
  80138d:	e8 7d ff ff ff       	call   80130f <syscall>
  801392:	83 c4 18             	add    $0x18,%esp
}
  801395:	90                   	nop
  801396:	c9                   	leave  
  801397:	c3                   	ret    

00801398 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801398:	55                   	push   %ebp
  801399:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80139b:	6a 00                	push   $0x0
  80139d:	6a 00                	push   $0x0
  80139f:	6a 00                	push   $0x0
  8013a1:	6a 00                	push   $0x0
  8013a3:	6a 00                	push   $0x0
  8013a5:	6a 04                	push   $0x4
  8013a7:	e8 63 ff ff ff       	call   80130f <syscall>
  8013ac:	83 c4 18             	add    $0x18,%esp
}
  8013af:	90                   	nop
  8013b0:	c9                   	leave  
  8013b1:	c3                   	ret    

008013b2 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8013b2:	55                   	push   %ebp
  8013b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8013b5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bb:	6a 00                	push   $0x0
  8013bd:	6a 00                	push   $0x0
  8013bf:	6a 00                	push   $0x0
  8013c1:	52                   	push   %edx
  8013c2:	50                   	push   %eax
  8013c3:	6a 08                	push   $0x8
  8013c5:	e8 45 ff ff ff       	call   80130f <syscall>
  8013ca:	83 c4 18             	add    $0x18,%esp
}
  8013cd:	c9                   	leave  
  8013ce:	c3                   	ret    

008013cf <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8013cf:	55                   	push   %ebp
  8013d0:	89 e5                	mov    %esp,%ebp
  8013d2:	56                   	push   %esi
  8013d3:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8013d4:	8b 75 18             	mov    0x18(%ebp),%esi
  8013d7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8013da:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8013dd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e3:	56                   	push   %esi
  8013e4:	53                   	push   %ebx
  8013e5:	51                   	push   %ecx
  8013e6:	52                   	push   %edx
  8013e7:	50                   	push   %eax
  8013e8:	6a 09                	push   $0x9
  8013ea:	e8 20 ff ff ff       	call   80130f <syscall>
  8013ef:	83 c4 18             	add    $0x18,%esp
}
  8013f2:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8013f5:	5b                   	pop    %ebx
  8013f6:	5e                   	pop    %esi
  8013f7:	5d                   	pop    %ebp
  8013f8:	c3                   	ret    

008013f9 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8013f9:	55                   	push   %ebp
  8013fa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8013fc:	6a 00                	push   $0x0
  8013fe:	6a 00                	push   $0x0
  801400:	6a 00                	push   $0x0
  801402:	6a 00                	push   $0x0
  801404:	ff 75 08             	pushl  0x8(%ebp)
  801407:	6a 0a                	push   $0xa
  801409:	e8 01 ff ff ff       	call   80130f <syscall>
  80140e:	83 c4 18             	add    $0x18,%esp
}
  801411:	c9                   	leave  
  801412:	c3                   	ret    

00801413 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801413:	55                   	push   %ebp
  801414:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801416:	6a 00                	push   $0x0
  801418:	6a 00                	push   $0x0
  80141a:	6a 00                	push   $0x0
  80141c:	ff 75 0c             	pushl  0xc(%ebp)
  80141f:	ff 75 08             	pushl  0x8(%ebp)
  801422:	6a 0b                	push   $0xb
  801424:	e8 e6 fe ff ff       	call   80130f <syscall>
  801429:	83 c4 18             	add    $0x18,%esp
}
  80142c:	c9                   	leave  
  80142d:	c3                   	ret    

0080142e <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80142e:	55                   	push   %ebp
  80142f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801431:	6a 00                	push   $0x0
  801433:	6a 00                	push   $0x0
  801435:	6a 00                	push   $0x0
  801437:	6a 00                	push   $0x0
  801439:	6a 00                	push   $0x0
  80143b:	6a 0c                	push   $0xc
  80143d:	e8 cd fe ff ff       	call   80130f <syscall>
  801442:	83 c4 18             	add    $0x18,%esp
}
  801445:	c9                   	leave  
  801446:	c3                   	ret    

00801447 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801447:	55                   	push   %ebp
  801448:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80144a:	6a 00                	push   $0x0
  80144c:	6a 00                	push   $0x0
  80144e:	6a 00                	push   $0x0
  801450:	6a 00                	push   $0x0
  801452:	6a 00                	push   $0x0
  801454:	6a 0d                	push   $0xd
  801456:	e8 b4 fe ff ff       	call   80130f <syscall>
  80145b:	83 c4 18             	add    $0x18,%esp
}
  80145e:	c9                   	leave  
  80145f:	c3                   	ret    

00801460 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801460:	55                   	push   %ebp
  801461:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801463:	6a 00                	push   $0x0
  801465:	6a 00                	push   $0x0
  801467:	6a 00                	push   $0x0
  801469:	6a 00                	push   $0x0
  80146b:	6a 00                	push   $0x0
  80146d:	6a 0e                	push   $0xe
  80146f:	e8 9b fe ff ff       	call   80130f <syscall>
  801474:	83 c4 18             	add    $0x18,%esp
}
  801477:	c9                   	leave  
  801478:	c3                   	ret    

00801479 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801479:	55                   	push   %ebp
  80147a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80147c:	6a 00                	push   $0x0
  80147e:	6a 00                	push   $0x0
  801480:	6a 00                	push   $0x0
  801482:	6a 00                	push   $0x0
  801484:	6a 00                	push   $0x0
  801486:	6a 0f                	push   $0xf
  801488:	e8 82 fe ff ff       	call   80130f <syscall>
  80148d:	83 c4 18             	add    $0x18,%esp
}
  801490:	c9                   	leave  
  801491:	c3                   	ret    

00801492 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801492:	55                   	push   %ebp
  801493:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801495:	6a 00                	push   $0x0
  801497:	6a 00                	push   $0x0
  801499:	6a 00                	push   $0x0
  80149b:	6a 00                	push   $0x0
  80149d:	ff 75 08             	pushl  0x8(%ebp)
  8014a0:	6a 10                	push   $0x10
  8014a2:	e8 68 fe ff ff       	call   80130f <syscall>
  8014a7:	83 c4 18             	add    $0x18,%esp
}
  8014aa:	c9                   	leave  
  8014ab:	c3                   	ret    

008014ac <sys_scarce_memory>:

void sys_scarce_memory()
{
  8014ac:	55                   	push   %ebp
  8014ad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8014af:	6a 00                	push   $0x0
  8014b1:	6a 00                	push   $0x0
  8014b3:	6a 00                	push   $0x0
  8014b5:	6a 00                	push   $0x0
  8014b7:	6a 00                	push   $0x0
  8014b9:	6a 11                	push   $0x11
  8014bb:	e8 4f fe ff ff       	call   80130f <syscall>
  8014c0:	83 c4 18             	add    $0x18,%esp
}
  8014c3:	90                   	nop
  8014c4:	c9                   	leave  
  8014c5:	c3                   	ret    

008014c6 <sys_cputc>:

void
sys_cputc(const char c)
{
  8014c6:	55                   	push   %ebp
  8014c7:	89 e5                	mov    %esp,%ebp
  8014c9:	83 ec 04             	sub    $0x4,%esp
  8014cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8014cf:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8014d2:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8014d6:	6a 00                	push   $0x0
  8014d8:	6a 00                	push   $0x0
  8014da:	6a 00                	push   $0x0
  8014dc:	6a 00                	push   $0x0
  8014de:	50                   	push   %eax
  8014df:	6a 01                	push   $0x1
  8014e1:	e8 29 fe ff ff       	call   80130f <syscall>
  8014e6:	83 c4 18             	add    $0x18,%esp
}
  8014e9:	90                   	nop
  8014ea:	c9                   	leave  
  8014eb:	c3                   	ret    

008014ec <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8014ec:	55                   	push   %ebp
  8014ed:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8014ef:	6a 00                	push   $0x0
  8014f1:	6a 00                	push   $0x0
  8014f3:	6a 00                	push   $0x0
  8014f5:	6a 00                	push   $0x0
  8014f7:	6a 00                	push   $0x0
  8014f9:	6a 14                	push   $0x14
  8014fb:	e8 0f fe ff ff       	call   80130f <syscall>
  801500:	83 c4 18             	add    $0x18,%esp
}
  801503:	90                   	nop
  801504:	c9                   	leave  
  801505:	c3                   	ret    

00801506 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801506:	55                   	push   %ebp
  801507:	89 e5                	mov    %esp,%ebp
  801509:	83 ec 04             	sub    $0x4,%esp
  80150c:	8b 45 10             	mov    0x10(%ebp),%eax
  80150f:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801512:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801515:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801519:	8b 45 08             	mov    0x8(%ebp),%eax
  80151c:	6a 00                	push   $0x0
  80151e:	51                   	push   %ecx
  80151f:	52                   	push   %edx
  801520:	ff 75 0c             	pushl  0xc(%ebp)
  801523:	50                   	push   %eax
  801524:	6a 15                	push   $0x15
  801526:	e8 e4 fd ff ff       	call   80130f <syscall>
  80152b:	83 c4 18             	add    $0x18,%esp
}
  80152e:	c9                   	leave  
  80152f:	c3                   	ret    

00801530 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801530:	55                   	push   %ebp
  801531:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801533:	8b 55 10             	mov    0x10(%ebp),%edx
  801536:	8b 45 0c             	mov    0xc(%ebp),%eax
  801539:	6a 00                	push   $0x0
  80153b:	6a 00                	push   $0x0
  80153d:	52                   	push   %edx
  80153e:	50                   	push   %eax
  80153f:	ff 75 08             	pushl  0x8(%ebp)
  801542:	6a 16                	push   $0x16
  801544:	e8 c6 fd ff ff       	call   80130f <syscall>
  801549:	83 c4 18             	add    $0x18,%esp
}
  80154c:	c9                   	leave  
  80154d:	c3                   	ret    

0080154e <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80154e:	55                   	push   %ebp
  80154f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801551:	8b 55 0c             	mov    0xc(%ebp),%edx
  801554:	8b 45 08             	mov    0x8(%ebp),%eax
  801557:	6a 00                	push   $0x0
  801559:	6a 00                	push   $0x0
  80155b:	6a 00                	push   $0x0
  80155d:	52                   	push   %edx
  80155e:	50                   	push   %eax
  80155f:	6a 17                	push   $0x17
  801561:	e8 a9 fd ff ff       	call   80130f <syscall>
  801566:	83 c4 18             	add    $0x18,%esp
}
  801569:	c9                   	leave  
  80156a:	c3                   	ret    

0080156b <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80156b:	55                   	push   %ebp
  80156c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80156e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801571:	8b 45 08             	mov    0x8(%ebp),%eax
  801574:	6a 00                	push   $0x0
  801576:	6a 00                	push   $0x0
  801578:	6a 00                	push   $0x0
  80157a:	52                   	push   %edx
  80157b:	50                   	push   %eax
  80157c:	6a 18                	push   $0x18
  80157e:	e8 8c fd ff ff       	call   80130f <syscall>
  801583:	83 c4 18             	add    $0x18,%esp
}
  801586:	c9                   	leave  
  801587:	c3                   	ret    

00801588 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801588:	55                   	push   %ebp
  801589:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80158b:	8b 45 08             	mov    0x8(%ebp),%eax
  80158e:	6a 00                	push   $0x0
  801590:	ff 75 14             	pushl  0x14(%ebp)
  801593:	ff 75 10             	pushl  0x10(%ebp)
  801596:	ff 75 0c             	pushl  0xc(%ebp)
  801599:	50                   	push   %eax
  80159a:	6a 19                	push   $0x19
  80159c:	e8 6e fd ff ff       	call   80130f <syscall>
  8015a1:	83 c4 18             	add    $0x18,%esp
}
  8015a4:	c9                   	leave  
  8015a5:	c3                   	ret    

008015a6 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8015a6:	55                   	push   %ebp
  8015a7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8015a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ac:	6a 00                	push   $0x0
  8015ae:	6a 00                	push   $0x0
  8015b0:	6a 00                	push   $0x0
  8015b2:	6a 00                	push   $0x0
  8015b4:	50                   	push   %eax
  8015b5:	6a 1a                	push   $0x1a
  8015b7:	e8 53 fd ff ff       	call   80130f <syscall>
  8015bc:	83 c4 18             	add    $0x18,%esp
}
  8015bf:	90                   	nop
  8015c0:	c9                   	leave  
  8015c1:	c3                   	ret    

008015c2 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8015c2:	55                   	push   %ebp
  8015c3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8015c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c8:	6a 00                	push   $0x0
  8015ca:	6a 00                	push   $0x0
  8015cc:	6a 00                	push   $0x0
  8015ce:	6a 00                	push   $0x0
  8015d0:	50                   	push   %eax
  8015d1:	6a 1b                	push   $0x1b
  8015d3:	e8 37 fd ff ff       	call   80130f <syscall>
  8015d8:	83 c4 18             	add    $0x18,%esp
}
  8015db:	c9                   	leave  
  8015dc:	c3                   	ret    

008015dd <sys_getenvid>:

int32 sys_getenvid(void)
{
  8015dd:	55                   	push   %ebp
  8015de:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8015e0:	6a 00                	push   $0x0
  8015e2:	6a 00                	push   $0x0
  8015e4:	6a 00                	push   $0x0
  8015e6:	6a 00                	push   $0x0
  8015e8:	6a 00                	push   $0x0
  8015ea:	6a 05                	push   $0x5
  8015ec:	e8 1e fd ff ff       	call   80130f <syscall>
  8015f1:	83 c4 18             	add    $0x18,%esp
}
  8015f4:	c9                   	leave  
  8015f5:	c3                   	ret    

008015f6 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8015f6:	55                   	push   %ebp
  8015f7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8015f9:	6a 00                	push   $0x0
  8015fb:	6a 00                	push   $0x0
  8015fd:	6a 00                	push   $0x0
  8015ff:	6a 00                	push   $0x0
  801601:	6a 00                	push   $0x0
  801603:	6a 06                	push   $0x6
  801605:	e8 05 fd ff ff       	call   80130f <syscall>
  80160a:	83 c4 18             	add    $0x18,%esp
}
  80160d:	c9                   	leave  
  80160e:	c3                   	ret    

0080160f <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80160f:	55                   	push   %ebp
  801610:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801612:	6a 00                	push   $0x0
  801614:	6a 00                	push   $0x0
  801616:	6a 00                	push   $0x0
  801618:	6a 00                	push   $0x0
  80161a:	6a 00                	push   $0x0
  80161c:	6a 07                	push   $0x7
  80161e:	e8 ec fc ff ff       	call   80130f <syscall>
  801623:	83 c4 18             	add    $0x18,%esp
}
  801626:	c9                   	leave  
  801627:	c3                   	ret    

00801628 <sys_exit_env>:


void sys_exit_env(void)
{
  801628:	55                   	push   %ebp
  801629:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80162b:	6a 00                	push   $0x0
  80162d:	6a 00                	push   $0x0
  80162f:	6a 00                	push   $0x0
  801631:	6a 00                	push   $0x0
  801633:	6a 00                	push   $0x0
  801635:	6a 1c                	push   $0x1c
  801637:	e8 d3 fc ff ff       	call   80130f <syscall>
  80163c:	83 c4 18             	add    $0x18,%esp
}
  80163f:	90                   	nop
  801640:	c9                   	leave  
  801641:	c3                   	ret    

00801642 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801642:	55                   	push   %ebp
  801643:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801645:	6a 00                	push   $0x0
  801647:	6a 00                	push   $0x0
  801649:	ff 75 10             	pushl  0x10(%ebp)
  80164c:	ff 75 0c             	pushl  0xc(%ebp)
  80164f:	ff 75 08             	pushl  0x8(%ebp)
  801652:	6a 13                	push   $0x13
  801654:	e8 b6 fc ff ff       	call   80130f <syscall>
  801659:	83 c4 18             	add    $0x18,%esp
	return ;
  80165c:	90                   	nop
}
  80165d:	c9                   	leave  
  80165e:	c3                   	ret    

0080165f <sys_rcr2>:
uint32 sys_rcr2()
{
  80165f:	55                   	push   %ebp
  801660:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801662:	6a 00                	push   $0x0
  801664:	6a 00                	push   $0x0
  801666:	6a 00                	push   $0x0
  801668:	6a 00                	push   $0x0
  80166a:	6a 00                	push   $0x0
  80166c:	6a 1e                	push   $0x1e
  80166e:	e8 9c fc ff ff       	call   80130f <syscall>
  801673:	83 c4 18             	add    $0x18,%esp
}
  801676:	c9                   	leave  
  801677:	c3                   	ret    

00801678 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801678:	55                   	push   %ebp
  801679:	89 e5                	mov    %esp,%ebp
  80167b:	83 ec 04             	sub    $0x4,%esp
  80167e:	8b 45 08             	mov    0x8(%ebp),%eax
  801681:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801684:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801688:	6a 00                	push   $0x0
  80168a:	6a 00                	push   $0x0
  80168c:	6a 00                	push   $0x0
  80168e:	6a 00                	push   $0x0
  801690:	50                   	push   %eax
  801691:	6a 1f                	push   $0x1f
  801693:	e8 77 fc ff ff       	call   80130f <syscall>
  801698:	83 c4 18             	add    $0x18,%esp
	return ;
  80169b:	90                   	nop
}
  80169c:	c9                   	leave  
  80169d:	c3                   	ret    

0080169e <rsttst>:
void rsttst()
{
  80169e:	55                   	push   %ebp
  80169f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8016a1:	6a 00                	push   $0x0
  8016a3:	6a 00                	push   $0x0
  8016a5:	6a 00                	push   $0x0
  8016a7:	6a 00                	push   $0x0
  8016a9:	6a 00                	push   $0x0
  8016ab:	6a 21                	push   $0x21
  8016ad:	e8 5d fc ff ff       	call   80130f <syscall>
  8016b2:	83 c4 18             	add    $0x18,%esp
	return ;
  8016b5:	90                   	nop
}
  8016b6:	c9                   	leave  
  8016b7:	c3                   	ret    

008016b8 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8016b8:	55                   	push   %ebp
  8016b9:	89 e5                	mov    %esp,%ebp
  8016bb:	83 ec 04             	sub    $0x4,%esp
  8016be:	8b 45 14             	mov    0x14(%ebp),%eax
  8016c1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8016c4:	8b 55 18             	mov    0x18(%ebp),%edx
  8016c7:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016cb:	52                   	push   %edx
  8016cc:	50                   	push   %eax
  8016cd:	ff 75 10             	pushl  0x10(%ebp)
  8016d0:	ff 75 0c             	pushl  0xc(%ebp)
  8016d3:	ff 75 08             	pushl  0x8(%ebp)
  8016d6:	6a 20                	push   $0x20
  8016d8:	e8 32 fc ff ff       	call   80130f <syscall>
  8016dd:	83 c4 18             	add    $0x18,%esp
	return ;
  8016e0:	90                   	nop
}
  8016e1:	c9                   	leave  
  8016e2:	c3                   	ret    

008016e3 <chktst>:
void chktst(uint32 n)
{
  8016e3:	55                   	push   %ebp
  8016e4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8016e6:	6a 00                	push   $0x0
  8016e8:	6a 00                	push   $0x0
  8016ea:	6a 00                	push   $0x0
  8016ec:	6a 00                	push   $0x0
  8016ee:	ff 75 08             	pushl  0x8(%ebp)
  8016f1:	6a 22                	push   $0x22
  8016f3:	e8 17 fc ff ff       	call   80130f <syscall>
  8016f8:	83 c4 18             	add    $0x18,%esp
	return ;
  8016fb:	90                   	nop
}
  8016fc:	c9                   	leave  
  8016fd:	c3                   	ret    

008016fe <inctst>:

void inctst()
{
  8016fe:	55                   	push   %ebp
  8016ff:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801701:	6a 00                	push   $0x0
  801703:	6a 00                	push   $0x0
  801705:	6a 00                	push   $0x0
  801707:	6a 00                	push   $0x0
  801709:	6a 00                	push   $0x0
  80170b:	6a 23                	push   $0x23
  80170d:	e8 fd fb ff ff       	call   80130f <syscall>
  801712:	83 c4 18             	add    $0x18,%esp
	return ;
  801715:	90                   	nop
}
  801716:	c9                   	leave  
  801717:	c3                   	ret    

00801718 <gettst>:
uint32 gettst()
{
  801718:	55                   	push   %ebp
  801719:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80171b:	6a 00                	push   $0x0
  80171d:	6a 00                	push   $0x0
  80171f:	6a 00                	push   $0x0
  801721:	6a 00                	push   $0x0
  801723:	6a 00                	push   $0x0
  801725:	6a 24                	push   $0x24
  801727:	e8 e3 fb ff ff       	call   80130f <syscall>
  80172c:	83 c4 18             	add    $0x18,%esp
}
  80172f:	c9                   	leave  
  801730:	c3                   	ret    

00801731 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801731:	55                   	push   %ebp
  801732:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801734:	6a 00                	push   $0x0
  801736:	6a 00                	push   $0x0
  801738:	6a 00                	push   $0x0
  80173a:	6a 00                	push   $0x0
  80173c:	6a 00                	push   $0x0
  80173e:	6a 25                	push   $0x25
  801740:	e8 ca fb ff ff       	call   80130f <syscall>
  801745:	83 c4 18             	add    $0x18,%esp
  801748:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  80174d:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801752:	c9                   	leave  
  801753:	c3                   	ret    

00801754 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801754:	55                   	push   %ebp
  801755:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801757:	8b 45 08             	mov    0x8(%ebp),%eax
  80175a:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80175f:	6a 00                	push   $0x0
  801761:	6a 00                	push   $0x0
  801763:	6a 00                	push   $0x0
  801765:	6a 00                	push   $0x0
  801767:	ff 75 08             	pushl  0x8(%ebp)
  80176a:	6a 26                	push   $0x26
  80176c:	e8 9e fb ff ff       	call   80130f <syscall>
  801771:	83 c4 18             	add    $0x18,%esp
	return ;
  801774:	90                   	nop
}
  801775:	c9                   	leave  
  801776:	c3                   	ret    

00801777 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801777:	55                   	push   %ebp
  801778:	89 e5                	mov    %esp,%ebp
  80177a:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80177b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80177e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801781:	8b 55 0c             	mov    0xc(%ebp),%edx
  801784:	8b 45 08             	mov    0x8(%ebp),%eax
  801787:	6a 00                	push   $0x0
  801789:	53                   	push   %ebx
  80178a:	51                   	push   %ecx
  80178b:	52                   	push   %edx
  80178c:	50                   	push   %eax
  80178d:	6a 27                	push   $0x27
  80178f:	e8 7b fb ff ff       	call   80130f <syscall>
  801794:	83 c4 18             	add    $0x18,%esp
}
  801797:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80179a:	c9                   	leave  
  80179b:	c3                   	ret    

0080179c <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80179c:	55                   	push   %ebp
  80179d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80179f:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a5:	6a 00                	push   $0x0
  8017a7:	6a 00                	push   $0x0
  8017a9:	6a 00                	push   $0x0
  8017ab:	52                   	push   %edx
  8017ac:	50                   	push   %eax
  8017ad:	6a 28                	push   $0x28
  8017af:	e8 5b fb ff ff       	call   80130f <syscall>
  8017b4:	83 c4 18             	add    $0x18,%esp
}
  8017b7:	c9                   	leave  
  8017b8:	c3                   	ret    

008017b9 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8017b9:	55                   	push   %ebp
  8017ba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8017bc:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8017bf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c5:	6a 00                	push   $0x0
  8017c7:	51                   	push   %ecx
  8017c8:	ff 75 10             	pushl  0x10(%ebp)
  8017cb:	52                   	push   %edx
  8017cc:	50                   	push   %eax
  8017cd:	6a 29                	push   $0x29
  8017cf:	e8 3b fb ff ff       	call   80130f <syscall>
  8017d4:	83 c4 18             	add    $0x18,%esp
}
  8017d7:	c9                   	leave  
  8017d8:	c3                   	ret    

008017d9 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8017d9:	55                   	push   %ebp
  8017da:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8017dc:	6a 00                	push   $0x0
  8017de:	6a 00                	push   $0x0
  8017e0:	ff 75 10             	pushl  0x10(%ebp)
  8017e3:	ff 75 0c             	pushl  0xc(%ebp)
  8017e6:	ff 75 08             	pushl  0x8(%ebp)
  8017e9:	6a 12                	push   $0x12
  8017eb:	e8 1f fb ff ff       	call   80130f <syscall>
  8017f0:	83 c4 18             	add    $0x18,%esp
	return ;
  8017f3:	90                   	nop
}
  8017f4:	c9                   	leave  
  8017f5:	c3                   	ret    

008017f6 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8017f6:	55                   	push   %ebp
  8017f7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8017f9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ff:	6a 00                	push   $0x0
  801801:	6a 00                	push   $0x0
  801803:	6a 00                	push   $0x0
  801805:	52                   	push   %edx
  801806:	50                   	push   %eax
  801807:	6a 2a                	push   $0x2a
  801809:	e8 01 fb ff ff       	call   80130f <syscall>
  80180e:	83 c4 18             	add    $0x18,%esp
	return;
  801811:	90                   	nop
}
  801812:	c9                   	leave  
  801813:	c3                   	ret    

00801814 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801814:	55                   	push   %ebp
  801815:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801817:	6a 00                	push   $0x0
  801819:	6a 00                	push   $0x0
  80181b:	6a 00                	push   $0x0
  80181d:	6a 00                	push   $0x0
  80181f:	6a 00                	push   $0x0
  801821:	6a 2b                	push   $0x2b
  801823:	e8 e7 fa ff ff       	call   80130f <syscall>
  801828:	83 c4 18             	add    $0x18,%esp
}
  80182b:	c9                   	leave  
  80182c:	c3                   	ret    

0080182d <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80182d:	55                   	push   %ebp
  80182e:	89 e5                	mov    %esp,%ebp
  801830:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801833:	83 ec 04             	sub    $0x4,%esp
  801836:	68 e8 22 80 00       	push   $0x8022e8
  80183b:	68 0a 01 00 00       	push   $0x10a
  801840:	68 f8 22 80 00       	push   $0x8022f8
  801845:	e8 38 00 00 00       	call   801882 <_panic>

0080184a <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80184a:	55                   	push   %ebp
  80184b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80184d:	6a 00                	push   $0x0
  80184f:	6a 00                	push   $0x0
  801851:	6a 00                	push   $0x0
  801853:	ff 75 0c             	pushl  0xc(%ebp)
  801856:	ff 75 08             	pushl  0x8(%ebp)
  801859:	6a 33                	push   $0x33
  80185b:	e8 af fa ff ff       	call   80130f <syscall>
  801860:	83 c4 18             	add    $0x18,%esp
	return;
  801863:	90                   	nop
}
  801864:	c9                   	leave  
  801865:	c3                   	ret    

00801866 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801866:	55                   	push   %ebp
  801867:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801869:	6a 00                	push   $0x0
  80186b:	6a 00                	push   $0x0
  80186d:	6a 00                	push   $0x0
  80186f:	ff 75 0c             	pushl  0xc(%ebp)
  801872:	ff 75 08             	pushl  0x8(%ebp)
  801875:	6a 34                	push   $0x34
  801877:	e8 93 fa ff ff       	call   80130f <syscall>
  80187c:	83 c4 18             	add    $0x18,%esp
	return ;
  80187f:	90                   	nop
}
  801880:	c9                   	leave  
  801881:	c3                   	ret    

00801882 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801882:	55                   	push   %ebp
  801883:	89 e5                	mov    %esp,%ebp
  801885:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801888:	8d 45 10             	lea    0x10(%ebp),%eax
  80188b:	83 c0 04             	add    $0x4,%eax
  80188e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801891:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801896:	85 c0                	test   %eax,%eax
  801898:	74 16                	je     8018b0 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80189a:	a1 2c 31 80 00       	mov    0x80312c,%eax
  80189f:	83 ec 08             	sub    $0x8,%esp
  8018a2:	50                   	push   %eax
  8018a3:	68 08 23 80 00       	push   $0x802308
  8018a8:	e8 7d eb ff ff       	call   80042a <cprintf>
  8018ad:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8018b0:	a1 04 30 80 00       	mov    0x803004,%eax
  8018b5:	83 ec 0c             	sub    $0xc,%esp
  8018b8:	ff 75 0c             	pushl  0xc(%ebp)
  8018bb:	ff 75 08             	pushl  0x8(%ebp)
  8018be:	50                   	push   %eax
  8018bf:	68 10 23 80 00       	push   $0x802310
  8018c4:	6a 74                	push   $0x74
  8018c6:	e8 8c eb ff ff       	call   800457 <cprintf_colored>
  8018cb:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8018ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8018d1:	83 ec 08             	sub    $0x8,%esp
  8018d4:	ff 75 f4             	pushl  -0xc(%ebp)
  8018d7:	50                   	push   %eax
  8018d8:	e8 de ea ff ff       	call   8003bb <vcprintf>
  8018dd:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8018e0:	83 ec 08             	sub    $0x8,%esp
  8018e3:	6a 00                	push   $0x0
  8018e5:	68 38 23 80 00       	push   $0x802338
  8018ea:	e8 cc ea ff ff       	call   8003bb <vcprintf>
  8018ef:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8018f2:	e8 45 ea ff ff       	call   80033c <exit>

	// should not return here
	while (1) ;
  8018f7:	eb fe                	jmp    8018f7 <_panic+0x75>

008018f9 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8018f9:	55                   	push   %ebp
  8018fa:	89 e5                	mov    %esp,%ebp
  8018fc:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8018ff:	a1 20 30 80 00       	mov    0x803020,%eax
  801904:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80190a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80190d:	39 c2                	cmp    %eax,%edx
  80190f:	74 14                	je     801925 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801911:	83 ec 04             	sub    $0x4,%esp
  801914:	68 3c 23 80 00       	push   $0x80233c
  801919:	6a 26                	push   $0x26
  80191b:	68 88 23 80 00       	push   $0x802388
  801920:	e8 5d ff ff ff       	call   801882 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801925:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80192c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801933:	e9 c5 00 00 00       	jmp    8019fd <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801938:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80193b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801942:	8b 45 08             	mov    0x8(%ebp),%eax
  801945:	01 d0                	add    %edx,%eax
  801947:	8b 00                	mov    (%eax),%eax
  801949:	85 c0                	test   %eax,%eax
  80194b:	75 08                	jne    801955 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80194d:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801950:	e9 a5 00 00 00       	jmp    8019fa <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801955:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80195c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801963:	eb 69                	jmp    8019ce <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801965:	a1 20 30 80 00       	mov    0x803020,%eax
  80196a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801970:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801973:	89 d0                	mov    %edx,%eax
  801975:	01 c0                	add    %eax,%eax
  801977:	01 d0                	add    %edx,%eax
  801979:	c1 e0 03             	shl    $0x3,%eax
  80197c:	01 c8                	add    %ecx,%eax
  80197e:	8a 40 04             	mov    0x4(%eax),%al
  801981:	84 c0                	test   %al,%al
  801983:	75 46                	jne    8019cb <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801985:	a1 20 30 80 00       	mov    0x803020,%eax
  80198a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801990:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801993:	89 d0                	mov    %edx,%eax
  801995:	01 c0                	add    %eax,%eax
  801997:	01 d0                	add    %edx,%eax
  801999:	c1 e0 03             	shl    $0x3,%eax
  80199c:	01 c8                	add    %ecx,%eax
  80199e:	8b 00                	mov    (%eax),%eax
  8019a0:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8019a3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8019a6:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8019ab:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8019ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019b0:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8019b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ba:	01 c8                	add    %ecx,%eax
  8019bc:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8019be:	39 c2                	cmp    %eax,%edx
  8019c0:	75 09                	jne    8019cb <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8019c2:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8019c9:	eb 15                	jmp    8019e0 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019cb:	ff 45 e8             	incl   -0x18(%ebp)
  8019ce:	a1 20 30 80 00       	mov    0x803020,%eax
  8019d3:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8019d9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019dc:	39 c2                	cmp    %eax,%edx
  8019de:	77 85                	ja     801965 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8019e0:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8019e4:	75 14                	jne    8019fa <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8019e6:	83 ec 04             	sub    $0x4,%esp
  8019e9:	68 94 23 80 00       	push   $0x802394
  8019ee:	6a 3a                	push   $0x3a
  8019f0:	68 88 23 80 00       	push   $0x802388
  8019f5:	e8 88 fe ff ff       	call   801882 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8019fa:	ff 45 f0             	incl   -0x10(%ebp)
  8019fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a00:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801a03:	0f 8c 2f ff ff ff    	jl     801938 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801a09:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a10:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801a17:	eb 26                	jmp    801a3f <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801a19:	a1 20 30 80 00       	mov    0x803020,%eax
  801a1e:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801a24:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a27:	89 d0                	mov    %edx,%eax
  801a29:	01 c0                	add    %eax,%eax
  801a2b:	01 d0                	add    %edx,%eax
  801a2d:	c1 e0 03             	shl    $0x3,%eax
  801a30:	01 c8                	add    %ecx,%eax
  801a32:	8a 40 04             	mov    0x4(%eax),%al
  801a35:	3c 01                	cmp    $0x1,%al
  801a37:	75 03                	jne    801a3c <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801a39:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a3c:	ff 45 e0             	incl   -0x20(%ebp)
  801a3f:	a1 20 30 80 00       	mov    0x803020,%eax
  801a44:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801a4a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a4d:	39 c2                	cmp    %eax,%edx
  801a4f:	77 c8                	ja     801a19 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801a51:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a54:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a57:	74 14                	je     801a6d <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801a59:	83 ec 04             	sub    $0x4,%esp
  801a5c:	68 e8 23 80 00       	push   $0x8023e8
  801a61:	6a 44                	push   $0x44
  801a63:	68 88 23 80 00       	push   $0x802388
  801a68:	e8 15 fe ff ff       	call   801882 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801a6d:	90                   	nop
  801a6e:	c9                   	leave  
  801a6f:	c3                   	ret    

00801a70 <__udivdi3>:
  801a70:	55                   	push   %ebp
  801a71:	57                   	push   %edi
  801a72:	56                   	push   %esi
  801a73:	53                   	push   %ebx
  801a74:	83 ec 1c             	sub    $0x1c,%esp
  801a77:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a7b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a7f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a83:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a87:	89 ca                	mov    %ecx,%edx
  801a89:	89 f8                	mov    %edi,%eax
  801a8b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a8f:	85 f6                	test   %esi,%esi
  801a91:	75 2d                	jne    801ac0 <__udivdi3+0x50>
  801a93:	39 cf                	cmp    %ecx,%edi
  801a95:	77 65                	ja     801afc <__udivdi3+0x8c>
  801a97:	89 fd                	mov    %edi,%ebp
  801a99:	85 ff                	test   %edi,%edi
  801a9b:	75 0b                	jne    801aa8 <__udivdi3+0x38>
  801a9d:	b8 01 00 00 00       	mov    $0x1,%eax
  801aa2:	31 d2                	xor    %edx,%edx
  801aa4:	f7 f7                	div    %edi
  801aa6:	89 c5                	mov    %eax,%ebp
  801aa8:	31 d2                	xor    %edx,%edx
  801aaa:	89 c8                	mov    %ecx,%eax
  801aac:	f7 f5                	div    %ebp
  801aae:	89 c1                	mov    %eax,%ecx
  801ab0:	89 d8                	mov    %ebx,%eax
  801ab2:	f7 f5                	div    %ebp
  801ab4:	89 cf                	mov    %ecx,%edi
  801ab6:	89 fa                	mov    %edi,%edx
  801ab8:	83 c4 1c             	add    $0x1c,%esp
  801abb:	5b                   	pop    %ebx
  801abc:	5e                   	pop    %esi
  801abd:	5f                   	pop    %edi
  801abe:	5d                   	pop    %ebp
  801abf:	c3                   	ret    
  801ac0:	39 ce                	cmp    %ecx,%esi
  801ac2:	77 28                	ja     801aec <__udivdi3+0x7c>
  801ac4:	0f bd fe             	bsr    %esi,%edi
  801ac7:	83 f7 1f             	xor    $0x1f,%edi
  801aca:	75 40                	jne    801b0c <__udivdi3+0x9c>
  801acc:	39 ce                	cmp    %ecx,%esi
  801ace:	72 0a                	jb     801ada <__udivdi3+0x6a>
  801ad0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801ad4:	0f 87 9e 00 00 00    	ja     801b78 <__udivdi3+0x108>
  801ada:	b8 01 00 00 00       	mov    $0x1,%eax
  801adf:	89 fa                	mov    %edi,%edx
  801ae1:	83 c4 1c             	add    $0x1c,%esp
  801ae4:	5b                   	pop    %ebx
  801ae5:	5e                   	pop    %esi
  801ae6:	5f                   	pop    %edi
  801ae7:	5d                   	pop    %ebp
  801ae8:	c3                   	ret    
  801ae9:	8d 76 00             	lea    0x0(%esi),%esi
  801aec:	31 ff                	xor    %edi,%edi
  801aee:	31 c0                	xor    %eax,%eax
  801af0:	89 fa                	mov    %edi,%edx
  801af2:	83 c4 1c             	add    $0x1c,%esp
  801af5:	5b                   	pop    %ebx
  801af6:	5e                   	pop    %esi
  801af7:	5f                   	pop    %edi
  801af8:	5d                   	pop    %ebp
  801af9:	c3                   	ret    
  801afa:	66 90                	xchg   %ax,%ax
  801afc:	89 d8                	mov    %ebx,%eax
  801afe:	f7 f7                	div    %edi
  801b00:	31 ff                	xor    %edi,%edi
  801b02:	89 fa                	mov    %edi,%edx
  801b04:	83 c4 1c             	add    $0x1c,%esp
  801b07:	5b                   	pop    %ebx
  801b08:	5e                   	pop    %esi
  801b09:	5f                   	pop    %edi
  801b0a:	5d                   	pop    %ebp
  801b0b:	c3                   	ret    
  801b0c:	bd 20 00 00 00       	mov    $0x20,%ebp
  801b11:	89 eb                	mov    %ebp,%ebx
  801b13:	29 fb                	sub    %edi,%ebx
  801b15:	89 f9                	mov    %edi,%ecx
  801b17:	d3 e6                	shl    %cl,%esi
  801b19:	89 c5                	mov    %eax,%ebp
  801b1b:	88 d9                	mov    %bl,%cl
  801b1d:	d3 ed                	shr    %cl,%ebp
  801b1f:	89 e9                	mov    %ebp,%ecx
  801b21:	09 f1                	or     %esi,%ecx
  801b23:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b27:	89 f9                	mov    %edi,%ecx
  801b29:	d3 e0                	shl    %cl,%eax
  801b2b:	89 c5                	mov    %eax,%ebp
  801b2d:	89 d6                	mov    %edx,%esi
  801b2f:	88 d9                	mov    %bl,%cl
  801b31:	d3 ee                	shr    %cl,%esi
  801b33:	89 f9                	mov    %edi,%ecx
  801b35:	d3 e2                	shl    %cl,%edx
  801b37:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b3b:	88 d9                	mov    %bl,%cl
  801b3d:	d3 e8                	shr    %cl,%eax
  801b3f:	09 c2                	or     %eax,%edx
  801b41:	89 d0                	mov    %edx,%eax
  801b43:	89 f2                	mov    %esi,%edx
  801b45:	f7 74 24 0c          	divl   0xc(%esp)
  801b49:	89 d6                	mov    %edx,%esi
  801b4b:	89 c3                	mov    %eax,%ebx
  801b4d:	f7 e5                	mul    %ebp
  801b4f:	39 d6                	cmp    %edx,%esi
  801b51:	72 19                	jb     801b6c <__udivdi3+0xfc>
  801b53:	74 0b                	je     801b60 <__udivdi3+0xf0>
  801b55:	89 d8                	mov    %ebx,%eax
  801b57:	31 ff                	xor    %edi,%edi
  801b59:	e9 58 ff ff ff       	jmp    801ab6 <__udivdi3+0x46>
  801b5e:	66 90                	xchg   %ax,%ax
  801b60:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b64:	89 f9                	mov    %edi,%ecx
  801b66:	d3 e2                	shl    %cl,%edx
  801b68:	39 c2                	cmp    %eax,%edx
  801b6a:	73 e9                	jae    801b55 <__udivdi3+0xe5>
  801b6c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b6f:	31 ff                	xor    %edi,%edi
  801b71:	e9 40 ff ff ff       	jmp    801ab6 <__udivdi3+0x46>
  801b76:	66 90                	xchg   %ax,%ax
  801b78:	31 c0                	xor    %eax,%eax
  801b7a:	e9 37 ff ff ff       	jmp    801ab6 <__udivdi3+0x46>
  801b7f:	90                   	nop

00801b80 <__umoddi3>:
  801b80:	55                   	push   %ebp
  801b81:	57                   	push   %edi
  801b82:	56                   	push   %esi
  801b83:	53                   	push   %ebx
  801b84:	83 ec 1c             	sub    $0x1c,%esp
  801b87:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b8b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b8f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b93:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b97:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b9b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b9f:	89 f3                	mov    %esi,%ebx
  801ba1:	89 fa                	mov    %edi,%edx
  801ba3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801ba7:	89 34 24             	mov    %esi,(%esp)
  801baa:	85 c0                	test   %eax,%eax
  801bac:	75 1a                	jne    801bc8 <__umoddi3+0x48>
  801bae:	39 f7                	cmp    %esi,%edi
  801bb0:	0f 86 a2 00 00 00    	jbe    801c58 <__umoddi3+0xd8>
  801bb6:	89 c8                	mov    %ecx,%eax
  801bb8:	89 f2                	mov    %esi,%edx
  801bba:	f7 f7                	div    %edi
  801bbc:	89 d0                	mov    %edx,%eax
  801bbe:	31 d2                	xor    %edx,%edx
  801bc0:	83 c4 1c             	add    $0x1c,%esp
  801bc3:	5b                   	pop    %ebx
  801bc4:	5e                   	pop    %esi
  801bc5:	5f                   	pop    %edi
  801bc6:	5d                   	pop    %ebp
  801bc7:	c3                   	ret    
  801bc8:	39 f0                	cmp    %esi,%eax
  801bca:	0f 87 ac 00 00 00    	ja     801c7c <__umoddi3+0xfc>
  801bd0:	0f bd e8             	bsr    %eax,%ebp
  801bd3:	83 f5 1f             	xor    $0x1f,%ebp
  801bd6:	0f 84 ac 00 00 00    	je     801c88 <__umoddi3+0x108>
  801bdc:	bf 20 00 00 00       	mov    $0x20,%edi
  801be1:	29 ef                	sub    %ebp,%edi
  801be3:	89 fe                	mov    %edi,%esi
  801be5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801be9:	89 e9                	mov    %ebp,%ecx
  801beb:	d3 e0                	shl    %cl,%eax
  801bed:	89 d7                	mov    %edx,%edi
  801bef:	89 f1                	mov    %esi,%ecx
  801bf1:	d3 ef                	shr    %cl,%edi
  801bf3:	09 c7                	or     %eax,%edi
  801bf5:	89 e9                	mov    %ebp,%ecx
  801bf7:	d3 e2                	shl    %cl,%edx
  801bf9:	89 14 24             	mov    %edx,(%esp)
  801bfc:	89 d8                	mov    %ebx,%eax
  801bfe:	d3 e0                	shl    %cl,%eax
  801c00:	89 c2                	mov    %eax,%edx
  801c02:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c06:	d3 e0                	shl    %cl,%eax
  801c08:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c0c:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c10:	89 f1                	mov    %esi,%ecx
  801c12:	d3 e8                	shr    %cl,%eax
  801c14:	09 d0                	or     %edx,%eax
  801c16:	d3 eb                	shr    %cl,%ebx
  801c18:	89 da                	mov    %ebx,%edx
  801c1a:	f7 f7                	div    %edi
  801c1c:	89 d3                	mov    %edx,%ebx
  801c1e:	f7 24 24             	mull   (%esp)
  801c21:	89 c6                	mov    %eax,%esi
  801c23:	89 d1                	mov    %edx,%ecx
  801c25:	39 d3                	cmp    %edx,%ebx
  801c27:	0f 82 87 00 00 00    	jb     801cb4 <__umoddi3+0x134>
  801c2d:	0f 84 91 00 00 00    	je     801cc4 <__umoddi3+0x144>
  801c33:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c37:	29 f2                	sub    %esi,%edx
  801c39:	19 cb                	sbb    %ecx,%ebx
  801c3b:	89 d8                	mov    %ebx,%eax
  801c3d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c41:	d3 e0                	shl    %cl,%eax
  801c43:	89 e9                	mov    %ebp,%ecx
  801c45:	d3 ea                	shr    %cl,%edx
  801c47:	09 d0                	or     %edx,%eax
  801c49:	89 e9                	mov    %ebp,%ecx
  801c4b:	d3 eb                	shr    %cl,%ebx
  801c4d:	89 da                	mov    %ebx,%edx
  801c4f:	83 c4 1c             	add    $0x1c,%esp
  801c52:	5b                   	pop    %ebx
  801c53:	5e                   	pop    %esi
  801c54:	5f                   	pop    %edi
  801c55:	5d                   	pop    %ebp
  801c56:	c3                   	ret    
  801c57:	90                   	nop
  801c58:	89 fd                	mov    %edi,%ebp
  801c5a:	85 ff                	test   %edi,%edi
  801c5c:	75 0b                	jne    801c69 <__umoddi3+0xe9>
  801c5e:	b8 01 00 00 00       	mov    $0x1,%eax
  801c63:	31 d2                	xor    %edx,%edx
  801c65:	f7 f7                	div    %edi
  801c67:	89 c5                	mov    %eax,%ebp
  801c69:	89 f0                	mov    %esi,%eax
  801c6b:	31 d2                	xor    %edx,%edx
  801c6d:	f7 f5                	div    %ebp
  801c6f:	89 c8                	mov    %ecx,%eax
  801c71:	f7 f5                	div    %ebp
  801c73:	89 d0                	mov    %edx,%eax
  801c75:	e9 44 ff ff ff       	jmp    801bbe <__umoddi3+0x3e>
  801c7a:	66 90                	xchg   %ax,%ax
  801c7c:	89 c8                	mov    %ecx,%eax
  801c7e:	89 f2                	mov    %esi,%edx
  801c80:	83 c4 1c             	add    $0x1c,%esp
  801c83:	5b                   	pop    %ebx
  801c84:	5e                   	pop    %esi
  801c85:	5f                   	pop    %edi
  801c86:	5d                   	pop    %ebp
  801c87:	c3                   	ret    
  801c88:	3b 04 24             	cmp    (%esp),%eax
  801c8b:	72 06                	jb     801c93 <__umoddi3+0x113>
  801c8d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c91:	77 0f                	ja     801ca2 <__umoddi3+0x122>
  801c93:	89 f2                	mov    %esi,%edx
  801c95:	29 f9                	sub    %edi,%ecx
  801c97:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c9b:	89 14 24             	mov    %edx,(%esp)
  801c9e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801ca2:	8b 44 24 04          	mov    0x4(%esp),%eax
  801ca6:	8b 14 24             	mov    (%esp),%edx
  801ca9:	83 c4 1c             	add    $0x1c,%esp
  801cac:	5b                   	pop    %ebx
  801cad:	5e                   	pop    %esi
  801cae:	5f                   	pop    %edi
  801caf:	5d                   	pop    %ebp
  801cb0:	c3                   	ret    
  801cb1:	8d 76 00             	lea    0x0(%esi),%esi
  801cb4:	2b 04 24             	sub    (%esp),%eax
  801cb7:	19 fa                	sbb    %edi,%edx
  801cb9:	89 d1                	mov    %edx,%ecx
  801cbb:	89 c6                	mov    %eax,%esi
  801cbd:	e9 71 ff ff ff       	jmp    801c33 <__umoddi3+0xb3>
  801cc2:	66 90                	xchg   %ax,%ax
  801cc4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801cc8:	72 ea                	jb     801cb4 <__umoddi3+0x134>
  801cca:	89 d9                	mov    %ebx,%ecx
  801ccc:	e9 62 ff ff ff       	jmp    801c33 <__umoddi3+0xb3>
