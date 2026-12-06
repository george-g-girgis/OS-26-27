
obj/user/dummy_process:     file format elf32-i386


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
  800031:	e8 97 00 00 00       	call   8000cd <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>

void high_complexity_function();

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 08             	sub    $0x8,%esp
	high_complexity_function() ;
  80003e:	e8 03 00 00 00       	call   800046 <high_complexity_function>
	return;
  800043:	90                   	nop
}
  800044:	c9                   	leave  
  800045:	c3                   	ret    

00800046 <high_complexity_function>:

void high_complexity_function()
{
  800046:	55                   	push   %ebp
  800047:	89 e5                	mov    %esp,%ebp
  800049:	83 ec 40             	sub    $0x40,%esp
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  80004c:	0f 31                	rdtsc  
  80004e:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  800051:	89 55 d8             	mov    %edx,-0x28(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  800054:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800057:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80005a:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80005d:	89 55 e0             	mov    %edx,-0x20(%ebp)
	uint32 end1 = RAND(0, 5000);
  800060:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800063:	b9 88 13 00 00       	mov    $0x1388,%ecx
  800068:	ba 00 00 00 00       	mov    $0x0,%edx
  80006d:	f7 f1                	div    %ecx
  80006f:	89 55 f0             	mov    %edx,-0x10(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  800072:	0f 31                	rdtsc  
  800074:	89 45 cc             	mov    %eax,-0x34(%ebp)
  800077:	89 55 d0             	mov    %edx,-0x30(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  80007a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80007d:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800080:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800083:	89 55 e8             	mov    %edx,-0x18(%ebp)
	uint32 end2 = RAND(0, 5000);
  800086:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800089:	b9 88 13 00 00       	mov    $0x1388,%ecx
  80008e:	ba 00 00 00 00       	mov    $0x0,%edx
  800093:	f7 f1                	div    %ecx
  800095:	89 55 ec             	mov    %edx,-0x14(%ebp)
	int x = 10;
  800098:	c7 45 fc 0a 00 00 00 	movl   $0xa,-0x4(%ebp)
	for(int i = 0; i <= end1; i++)
  80009f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8000a6:	eb 1a                	jmp    8000c2 <high_complexity_function+0x7c>
	{
		for(int i = 0; i <= end2; i++)
  8000a8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8000af:	eb 06                	jmp    8000b7 <high_complexity_function+0x71>
		{
			{
				 x++;
  8000b1:	ff 45 fc             	incl   -0x4(%ebp)
	uint32 end1 = RAND(0, 5000);
	uint32 end2 = RAND(0, 5000);
	int x = 10;
	for(int i = 0; i <= end1; i++)
	{
		for(int i = 0; i <= end2; i++)
  8000b4:	ff 45 f4             	incl   -0xc(%ebp)
  8000b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000ba:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8000bd:	76 f2                	jbe    8000b1 <high_complexity_function+0x6b>
void high_complexity_function()
{
	uint32 end1 = RAND(0, 5000);
	uint32 end2 = RAND(0, 5000);
	int x = 10;
	for(int i = 0; i <= end1; i++)
  8000bf:	ff 45 f8             	incl   -0x8(%ebp)
  8000c2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8000c5:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8000c8:	76 de                	jbe    8000a8 <high_complexity_function+0x62>
			{
				 x++;
			}
		}
	}
}
  8000ca:	90                   	nop
  8000cb:	c9                   	leave  
  8000cc:	c3                   	ret    

008000cd <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000cd:	55                   	push   %ebp
  8000ce:	89 e5                	mov    %esp,%ebp
  8000d0:	57                   	push   %edi
  8000d1:	56                   	push   %esi
  8000d2:	53                   	push   %ebx
  8000d3:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000d9:	e8 17 15 00 00       	call   8015f5 <sys_getenvindex>
  8000de:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000e1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000e4:	89 d0                	mov    %edx,%eax
  8000e6:	c1 e0 03             	shl    $0x3,%eax
  8000e9:	01 d0                	add    %edx,%eax
  8000eb:	c1 e0 05             	shl    $0x5,%eax
  8000ee:	01 d0                	add    %edx,%eax
  8000f0:	c1 e0 04             	shl    $0x4,%eax
  8000f3:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000f8:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8000fd:	a1 20 30 80 00       	mov    0x803020,%eax
  800102:	8a 40 10             	mov    0x10(%eax),%al
  800105:	84 c0                	test   %al,%al
  800107:	74 0d                	je     800116 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800109:	a1 20 30 80 00       	mov    0x803020,%eax
  80010e:	83 c0 10             	add    $0x10,%eax
  800111:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800116:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80011a:	7e 0a                	jle    800126 <libmain+0x59>
		binaryname = argv[0];
  80011c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80011f:	8b 00                	mov    (%eax),%eax
  800121:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800126:	83 ec 08             	sub    $0x8,%esp
  800129:	ff 75 0c             	pushl  0xc(%ebp)
  80012c:	ff 75 08             	pushl  0x8(%ebp)
  80012f:	e8 04 ff ff ff       	call   800038 <_main>
  800134:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800137:	a1 00 30 80 00       	mov    0x803000,%eax
  80013c:	85 c0                	test   %eax,%eax
  80013e:	0f 84 d3 01 00 00    	je     800317 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800144:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80014a:	bb 5b 1e 80 00       	mov    $0x801e5b,%ebx
  80014f:	ba 0e 00 00 00       	mov    $0xe,%edx
  800154:	89 c7                	mov    %eax,%edi
  800156:	89 de                	mov    %ebx,%esi
  800158:	89 d1                	mov    %edx,%ecx
  80015a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80015c:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800162:	b9 56 00 00 00       	mov    $0x56,%ecx
  800167:	b0 00                	mov    $0x0,%al
  800169:	89 d7                	mov    %edx,%edi
  80016b:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80016d:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800174:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800177:	83 ec 08             	sub    $0x8,%esp
  80017a:	50                   	push   %eax
  80017b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800181:	50                   	push   %eax
  800182:	e8 6e 16 00 00       	call   8017f5 <sys_utilities>
  800187:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80018a:	e8 ee 11 00 00       	call   80137d <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80018f:	83 ec 0c             	sub    $0xc,%esp
  800192:	68 f8 1c 80 00       	push   $0x801cf8
  800197:	e8 8d 02 00 00       	call   800429 <cprintf>
  80019c:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80019f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001a2:	85 c0                	test   %eax,%eax
  8001a4:	74 58                	je     8001fe <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001a6:	e8 68 16 00 00       	call   801813 <sys_get_optimal_num_faults>
  8001ab:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001ae:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001b4:	bb bf 1e 80 00       	mov    $0x801ebf,%ebx
  8001b9:	ba 11 00 00 00       	mov    $0x11,%edx
  8001be:	89 c7                	mov    %eax,%edi
  8001c0:	89 de                	mov    %ebx,%esi
  8001c2:	89 d1                	mov    %edx,%ecx
  8001c4:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001c6:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001c9:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001ce:	b0 00                	mov    $0x0,%al
  8001d0:	89 d7                	mov    %edx,%edi
  8001d2:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001d4:	83 ec 08             	sub    $0x8,%esp
  8001d7:	ff 75 dc             	pushl  -0x24(%ebp)
  8001da:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001e0:	50                   	push   %eax
  8001e1:	e8 0f 16 00 00       	call   8017f5 <sys_utilities>
  8001e6:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001e9:	83 ec 08             	sub    $0x8,%esp
  8001ec:	ff 75 dc             	pushl  -0x24(%ebp)
  8001ef:	68 20 1d 80 00       	push   $0x801d20
  8001f4:	e8 30 02 00 00       	call   800429 <cprintf>
  8001f9:	83 c4 10             	add    $0x10,%esp
  8001fc:	eb 59                	jmp    800257 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8001fe:	a1 20 30 80 00       	mov    0x803020,%eax
  800203:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800209:	a1 20 30 80 00       	mov    0x803020,%eax
  80020e:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800214:	83 ec 04             	sub    $0x4,%esp
  800217:	52                   	push   %edx
  800218:	50                   	push   %eax
  800219:	68 44 1d 80 00       	push   $0x801d44
  80021e:	e8 06 02 00 00       	call   800429 <cprintf>
  800223:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800226:	a1 20 30 80 00       	mov    0x803020,%eax
  80022b:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800231:	a1 20 30 80 00       	mov    0x803020,%eax
  800236:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  80023c:	a1 20 30 80 00       	mov    0x803020,%eax
  800241:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800247:	51                   	push   %ecx
  800248:	52                   	push   %edx
  800249:	50                   	push   %eax
  80024a:	68 70 1d 80 00       	push   $0x801d70
  80024f:	e8 d5 01 00 00       	call   800429 <cprintf>
  800254:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800257:	a1 20 30 80 00       	mov    0x803020,%eax
  80025c:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800262:	83 ec 08             	sub    $0x8,%esp
  800265:	50                   	push   %eax
  800266:	68 cd 1d 80 00       	push   $0x801dcd
  80026b:	e8 b9 01 00 00       	call   800429 <cprintf>
  800270:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800273:	83 ec 0c             	sub    $0xc,%esp
  800276:	68 e6 1d 80 00       	push   $0x801de6
  80027b:	e8 a9 01 00 00       	call   800429 <cprintf>
  800280:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800283:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80028a:	eb 28                	jmp    8002b4 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80028c:	a1 20 30 80 00       	mov    0x803020,%eax
  800291:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800294:	81 c2 74 04 00 00    	add    $0x474,%edx
  80029a:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80029d:	83 ec 04             	sub    $0x4,%esp
  8002a0:	50                   	push   %eax
  8002a1:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002a4:	68 02 1e 80 00       	push   $0x801e02
  8002a9:	e8 7b 01 00 00       	call   800429 <cprintf>
  8002ae:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002b1:	ff 45 e4             	incl   -0x1c(%ebp)
  8002b4:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8002b8:	7e d2                	jle    80028c <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002ba:	83 ec 0c             	sub    $0xc,%esp
  8002bd:	68 11 1e 80 00       	push   $0x801e11
  8002c2:	e8 62 01 00 00       	call   800429 <cprintf>
  8002c7:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002ca:	a1 20 30 80 00       	mov    0x803020,%eax
  8002cf:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002d5:	83 ec 08             	sub    $0x8,%esp
  8002d8:	50                   	push   %eax
  8002d9:	68 18 1e 80 00       	push   $0x801e18
  8002de:	e8 46 01 00 00       	call   800429 <cprintf>
  8002e3:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8002e6:	a1 20 30 80 00       	mov    0x803020,%eax
  8002eb:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8002f1:	83 ec 08             	sub    $0x8,%esp
  8002f4:	50                   	push   %eax
  8002f5:	68 38 1e 80 00       	push   $0x801e38
  8002fa:	e8 2a 01 00 00       	call   800429 <cprintf>
  8002ff:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800302:	83 ec 0c             	sub    $0xc,%esp
  800305:	68 f8 1c 80 00       	push   $0x801cf8
  80030a:	e8 1a 01 00 00       	call   800429 <cprintf>
  80030f:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800312:	e8 80 10 00 00       	call   801397 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800317:	e8 1f 00 00 00       	call   80033b <exit>
}
  80031c:	90                   	nop
  80031d:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800320:	5b                   	pop    %ebx
  800321:	5e                   	pop    %esi
  800322:	5f                   	pop    %edi
  800323:	5d                   	pop    %ebp
  800324:	c3                   	ret    

00800325 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800325:	55                   	push   %ebp
  800326:	89 e5                	mov    %esp,%ebp
  800328:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80032b:	83 ec 0c             	sub    $0xc,%esp
  80032e:	6a 00                	push   $0x0
  800330:	e8 8c 12 00 00       	call   8015c1 <sys_destroy_env>
  800335:	83 c4 10             	add    $0x10,%esp
}
  800338:	90                   	nop
  800339:	c9                   	leave  
  80033a:	c3                   	ret    

0080033b <exit>:

void
exit(void)
{
  80033b:	55                   	push   %ebp
  80033c:	89 e5                	mov    %esp,%ebp
  80033e:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800341:	e8 e1 12 00 00       	call   801627 <sys_exit_env>
}
  800346:	90                   	nop
  800347:	c9                   	leave  
  800348:	c3                   	ret    

00800349 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800349:	55                   	push   %ebp
  80034a:	89 e5                	mov    %esp,%ebp
  80034c:	53                   	push   %ebx
  80034d:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800350:	8b 45 0c             	mov    0xc(%ebp),%eax
  800353:	8b 00                	mov    (%eax),%eax
  800355:	8d 48 01             	lea    0x1(%eax),%ecx
  800358:	8b 55 0c             	mov    0xc(%ebp),%edx
  80035b:	89 0a                	mov    %ecx,(%edx)
  80035d:	8b 55 08             	mov    0x8(%ebp),%edx
  800360:	88 d1                	mov    %dl,%cl
  800362:	8b 55 0c             	mov    0xc(%ebp),%edx
  800365:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800369:	8b 45 0c             	mov    0xc(%ebp),%eax
  80036c:	8b 00                	mov    (%eax),%eax
  80036e:	3d ff 00 00 00       	cmp    $0xff,%eax
  800373:	75 30                	jne    8003a5 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800375:	8b 15 28 31 80 00    	mov    0x803128,%edx
  80037b:	a0 40 30 80 00       	mov    0x803040,%al
  800380:	0f b6 c0             	movzbl %al,%eax
  800383:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800386:	8b 09                	mov    (%ecx),%ecx
  800388:	89 cb                	mov    %ecx,%ebx
  80038a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80038d:	83 c1 08             	add    $0x8,%ecx
  800390:	52                   	push   %edx
  800391:	50                   	push   %eax
  800392:	53                   	push   %ebx
  800393:	51                   	push   %ecx
  800394:	e8 a0 0f 00 00       	call   801339 <sys_cputs>
  800399:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80039c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80039f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8003a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003a8:	8b 40 04             	mov    0x4(%eax),%eax
  8003ab:	8d 50 01             	lea    0x1(%eax),%edx
  8003ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003b1:	89 50 04             	mov    %edx,0x4(%eax)
}
  8003b4:	90                   	nop
  8003b5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8003b8:	c9                   	leave  
  8003b9:	c3                   	ret    

008003ba <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8003ba:	55                   	push   %ebp
  8003bb:	89 e5                	mov    %esp,%ebp
  8003bd:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8003c3:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8003ca:	00 00 00 
	b.cnt = 0;
  8003cd:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003d4:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8003d7:	ff 75 0c             	pushl  0xc(%ebp)
  8003da:	ff 75 08             	pushl  0x8(%ebp)
  8003dd:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003e3:	50                   	push   %eax
  8003e4:	68 49 03 80 00       	push   $0x800349
  8003e9:	e8 5a 02 00 00       	call   800648 <vprintfmt>
  8003ee:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8003f1:	8b 15 28 31 80 00    	mov    0x803128,%edx
  8003f7:	a0 40 30 80 00       	mov    0x803040,%al
  8003fc:	0f b6 c0             	movzbl %al,%eax
  8003ff:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800405:	52                   	push   %edx
  800406:	50                   	push   %eax
  800407:	51                   	push   %ecx
  800408:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80040e:	83 c0 08             	add    $0x8,%eax
  800411:	50                   	push   %eax
  800412:	e8 22 0f 00 00       	call   801339 <sys_cputs>
  800417:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80041a:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800421:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800427:	c9                   	leave  
  800428:	c3                   	ret    

00800429 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800429:	55                   	push   %ebp
  80042a:	89 e5                	mov    %esp,%ebp
  80042c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80042f:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800436:	8d 45 0c             	lea    0xc(%ebp),%eax
  800439:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80043c:	8b 45 08             	mov    0x8(%ebp),%eax
  80043f:	83 ec 08             	sub    $0x8,%esp
  800442:	ff 75 f4             	pushl  -0xc(%ebp)
  800445:	50                   	push   %eax
  800446:	e8 6f ff ff ff       	call   8003ba <vcprintf>
  80044b:	83 c4 10             	add    $0x10,%esp
  80044e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800451:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800454:	c9                   	leave  
  800455:	c3                   	ret    

00800456 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800456:	55                   	push   %ebp
  800457:	89 e5                	mov    %esp,%ebp
  800459:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80045c:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800463:	8b 45 08             	mov    0x8(%ebp),%eax
  800466:	c1 e0 08             	shl    $0x8,%eax
  800469:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  80046e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800471:	83 c0 04             	add    $0x4,%eax
  800474:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800477:	8b 45 0c             	mov    0xc(%ebp),%eax
  80047a:	83 ec 08             	sub    $0x8,%esp
  80047d:	ff 75 f4             	pushl  -0xc(%ebp)
  800480:	50                   	push   %eax
  800481:	e8 34 ff ff ff       	call   8003ba <vcprintf>
  800486:	83 c4 10             	add    $0x10,%esp
  800489:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80048c:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  800493:	07 00 00 

	return cnt;
  800496:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800499:	c9                   	leave  
  80049a:	c3                   	ret    

0080049b <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80049b:	55                   	push   %ebp
  80049c:	89 e5                	mov    %esp,%ebp
  80049e:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8004a1:	e8 d7 0e 00 00       	call   80137d <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8004a6:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004a9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8004ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8004af:	83 ec 08             	sub    $0x8,%esp
  8004b2:	ff 75 f4             	pushl  -0xc(%ebp)
  8004b5:	50                   	push   %eax
  8004b6:	e8 ff fe ff ff       	call   8003ba <vcprintf>
  8004bb:	83 c4 10             	add    $0x10,%esp
  8004be:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8004c1:	e8 d1 0e 00 00       	call   801397 <sys_unlock_cons>
	return cnt;
  8004c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004c9:	c9                   	leave  
  8004ca:	c3                   	ret    

008004cb <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8004cb:	55                   	push   %ebp
  8004cc:	89 e5                	mov    %esp,%ebp
  8004ce:	53                   	push   %ebx
  8004cf:	83 ec 14             	sub    $0x14,%esp
  8004d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8004d5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8004d8:	8b 45 14             	mov    0x14(%ebp),%eax
  8004db:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8004de:	8b 45 18             	mov    0x18(%ebp),%eax
  8004e1:	ba 00 00 00 00       	mov    $0x0,%edx
  8004e6:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004e9:	77 55                	ja     800540 <printnum+0x75>
  8004eb:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004ee:	72 05                	jb     8004f5 <printnum+0x2a>
  8004f0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8004f3:	77 4b                	ja     800540 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8004f5:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8004f8:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8004fb:	8b 45 18             	mov    0x18(%ebp),%eax
  8004fe:	ba 00 00 00 00       	mov    $0x0,%edx
  800503:	52                   	push   %edx
  800504:	50                   	push   %eax
  800505:	ff 75 f4             	pushl  -0xc(%ebp)
  800508:	ff 75 f0             	pushl  -0x10(%ebp)
  80050b:	e8 60 15 00 00       	call   801a70 <__udivdi3>
  800510:	83 c4 10             	add    $0x10,%esp
  800513:	83 ec 04             	sub    $0x4,%esp
  800516:	ff 75 20             	pushl  0x20(%ebp)
  800519:	53                   	push   %ebx
  80051a:	ff 75 18             	pushl  0x18(%ebp)
  80051d:	52                   	push   %edx
  80051e:	50                   	push   %eax
  80051f:	ff 75 0c             	pushl  0xc(%ebp)
  800522:	ff 75 08             	pushl  0x8(%ebp)
  800525:	e8 a1 ff ff ff       	call   8004cb <printnum>
  80052a:	83 c4 20             	add    $0x20,%esp
  80052d:	eb 1a                	jmp    800549 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80052f:	83 ec 08             	sub    $0x8,%esp
  800532:	ff 75 0c             	pushl  0xc(%ebp)
  800535:	ff 75 20             	pushl  0x20(%ebp)
  800538:	8b 45 08             	mov    0x8(%ebp),%eax
  80053b:	ff d0                	call   *%eax
  80053d:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800540:	ff 4d 1c             	decl   0x1c(%ebp)
  800543:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800547:	7f e6                	jg     80052f <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800549:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80054c:	bb 00 00 00 00       	mov    $0x0,%ebx
  800551:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800554:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800557:	53                   	push   %ebx
  800558:	51                   	push   %ecx
  800559:	52                   	push   %edx
  80055a:	50                   	push   %eax
  80055b:	e8 20 16 00 00       	call   801b80 <__umoddi3>
  800560:	83 c4 10             	add    $0x10,%esp
  800563:	05 54 21 80 00       	add    $0x802154,%eax
  800568:	8a 00                	mov    (%eax),%al
  80056a:	0f be c0             	movsbl %al,%eax
  80056d:	83 ec 08             	sub    $0x8,%esp
  800570:	ff 75 0c             	pushl  0xc(%ebp)
  800573:	50                   	push   %eax
  800574:	8b 45 08             	mov    0x8(%ebp),%eax
  800577:	ff d0                	call   *%eax
  800579:	83 c4 10             	add    $0x10,%esp
}
  80057c:	90                   	nop
  80057d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800580:	c9                   	leave  
  800581:	c3                   	ret    

00800582 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800582:	55                   	push   %ebp
  800583:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800585:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800589:	7e 1c                	jle    8005a7 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80058b:	8b 45 08             	mov    0x8(%ebp),%eax
  80058e:	8b 00                	mov    (%eax),%eax
  800590:	8d 50 08             	lea    0x8(%eax),%edx
  800593:	8b 45 08             	mov    0x8(%ebp),%eax
  800596:	89 10                	mov    %edx,(%eax)
  800598:	8b 45 08             	mov    0x8(%ebp),%eax
  80059b:	8b 00                	mov    (%eax),%eax
  80059d:	83 e8 08             	sub    $0x8,%eax
  8005a0:	8b 50 04             	mov    0x4(%eax),%edx
  8005a3:	8b 00                	mov    (%eax),%eax
  8005a5:	eb 40                	jmp    8005e7 <getuint+0x65>
	else if (lflag)
  8005a7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005ab:	74 1e                	je     8005cb <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8005ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b0:	8b 00                	mov    (%eax),%eax
  8005b2:	8d 50 04             	lea    0x4(%eax),%edx
  8005b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b8:	89 10                	mov    %edx,(%eax)
  8005ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8005bd:	8b 00                	mov    (%eax),%eax
  8005bf:	83 e8 04             	sub    $0x4,%eax
  8005c2:	8b 00                	mov    (%eax),%eax
  8005c4:	ba 00 00 00 00       	mov    $0x0,%edx
  8005c9:	eb 1c                	jmp    8005e7 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8005cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ce:	8b 00                	mov    (%eax),%eax
  8005d0:	8d 50 04             	lea    0x4(%eax),%edx
  8005d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d6:	89 10                	mov    %edx,(%eax)
  8005d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005db:	8b 00                	mov    (%eax),%eax
  8005dd:	83 e8 04             	sub    $0x4,%eax
  8005e0:	8b 00                	mov    (%eax),%eax
  8005e2:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8005e7:	5d                   	pop    %ebp
  8005e8:	c3                   	ret    

008005e9 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8005e9:	55                   	push   %ebp
  8005ea:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005ec:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005f0:	7e 1c                	jle    80060e <getint+0x25>
		return va_arg(*ap, long long);
  8005f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f5:	8b 00                	mov    (%eax),%eax
  8005f7:	8d 50 08             	lea    0x8(%eax),%edx
  8005fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fd:	89 10                	mov    %edx,(%eax)
  8005ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800602:	8b 00                	mov    (%eax),%eax
  800604:	83 e8 08             	sub    $0x8,%eax
  800607:	8b 50 04             	mov    0x4(%eax),%edx
  80060a:	8b 00                	mov    (%eax),%eax
  80060c:	eb 38                	jmp    800646 <getint+0x5d>
	else if (lflag)
  80060e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800612:	74 1a                	je     80062e <getint+0x45>
		return va_arg(*ap, long);
  800614:	8b 45 08             	mov    0x8(%ebp),%eax
  800617:	8b 00                	mov    (%eax),%eax
  800619:	8d 50 04             	lea    0x4(%eax),%edx
  80061c:	8b 45 08             	mov    0x8(%ebp),%eax
  80061f:	89 10                	mov    %edx,(%eax)
  800621:	8b 45 08             	mov    0x8(%ebp),%eax
  800624:	8b 00                	mov    (%eax),%eax
  800626:	83 e8 04             	sub    $0x4,%eax
  800629:	8b 00                	mov    (%eax),%eax
  80062b:	99                   	cltd   
  80062c:	eb 18                	jmp    800646 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80062e:	8b 45 08             	mov    0x8(%ebp),%eax
  800631:	8b 00                	mov    (%eax),%eax
  800633:	8d 50 04             	lea    0x4(%eax),%edx
  800636:	8b 45 08             	mov    0x8(%ebp),%eax
  800639:	89 10                	mov    %edx,(%eax)
  80063b:	8b 45 08             	mov    0x8(%ebp),%eax
  80063e:	8b 00                	mov    (%eax),%eax
  800640:	83 e8 04             	sub    $0x4,%eax
  800643:	8b 00                	mov    (%eax),%eax
  800645:	99                   	cltd   
}
  800646:	5d                   	pop    %ebp
  800647:	c3                   	ret    

00800648 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800648:	55                   	push   %ebp
  800649:	89 e5                	mov    %esp,%ebp
  80064b:	56                   	push   %esi
  80064c:	53                   	push   %ebx
  80064d:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800650:	eb 17                	jmp    800669 <vprintfmt+0x21>
			if (ch == '\0')
  800652:	85 db                	test   %ebx,%ebx
  800654:	0f 84 c1 03 00 00    	je     800a1b <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80065a:	83 ec 08             	sub    $0x8,%esp
  80065d:	ff 75 0c             	pushl  0xc(%ebp)
  800660:	53                   	push   %ebx
  800661:	8b 45 08             	mov    0x8(%ebp),%eax
  800664:	ff d0                	call   *%eax
  800666:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800669:	8b 45 10             	mov    0x10(%ebp),%eax
  80066c:	8d 50 01             	lea    0x1(%eax),%edx
  80066f:	89 55 10             	mov    %edx,0x10(%ebp)
  800672:	8a 00                	mov    (%eax),%al
  800674:	0f b6 d8             	movzbl %al,%ebx
  800677:	83 fb 25             	cmp    $0x25,%ebx
  80067a:	75 d6                	jne    800652 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80067c:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800680:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800687:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80068e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800695:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80069c:	8b 45 10             	mov    0x10(%ebp),%eax
  80069f:	8d 50 01             	lea    0x1(%eax),%edx
  8006a2:	89 55 10             	mov    %edx,0x10(%ebp)
  8006a5:	8a 00                	mov    (%eax),%al
  8006a7:	0f b6 d8             	movzbl %al,%ebx
  8006aa:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8006ad:	83 f8 5b             	cmp    $0x5b,%eax
  8006b0:	0f 87 3d 03 00 00    	ja     8009f3 <vprintfmt+0x3ab>
  8006b6:	8b 04 85 78 21 80 00 	mov    0x802178(,%eax,4),%eax
  8006bd:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8006bf:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8006c3:	eb d7                	jmp    80069c <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8006c5:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8006c9:	eb d1                	jmp    80069c <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006cb:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8006d2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006d5:	89 d0                	mov    %edx,%eax
  8006d7:	c1 e0 02             	shl    $0x2,%eax
  8006da:	01 d0                	add    %edx,%eax
  8006dc:	01 c0                	add    %eax,%eax
  8006de:	01 d8                	add    %ebx,%eax
  8006e0:	83 e8 30             	sub    $0x30,%eax
  8006e3:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8006e6:	8b 45 10             	mov    0x10(%ebp),%eax
  8006e9:	8a 00                	mov    (%eax),%al
  8006eb:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8006ee:	83 fb 2f             	cmp    $0x2f,%ebx
  8006f1:	7e 3e                	jle    800731 <vprintfmt+0xe9>
  8006f3:	83 fb 39             	cmp    $0x39,%ebx
  8006f6:	7f 39                	jg     800731 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006f8:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8006fb:	eb d5                	jmp    8006d2 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8006fd:	8b 45 14             	mov    0x14(%ebp),%eax
  800700:	83 c0 04             	add    $0x4,%eax
  800703:	89 45 14             	mov    %eax,0x14(%ebp)
  800706:	8b 45 14             	mov    0x14(%ebp),%eax
  800709:	83 e8 04             	sub    $0x4,%eax
  80070c:	8b 00                	mov    (%eax),%eax
  80070e:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800711:	eb 1f                	jmp    800732 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800713:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800717:	79 83                	jns    80069c <vprintfmt+0x54>
				width = 0;
  800719:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800720:	e9 77 ff ff ff       	jmp    80069c <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800725:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80072c:	e9 6b ff ff ff       	jmp    80069c <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800731:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800732:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800736:	0f 89 60 ff ff ff    	jns    80069c <vprintfmt+0x54>
				width = precision, precision = -1;
  80073c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80073f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800742:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800749:	e9 4e ff ff ff       	jmp    80069c <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80074e:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800751:	e9 46 ff ff ff       	jmp    80069c <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800756:	8b 45 14             	mov    0x14(%ebp),%eax
  800759:	83 c0 04             	add    $0x4,%eax
  80075c:	89 45 14             	mov    %eax,0x14(%ebp)
  80075f:	8b 45 14             	mov    0x14(%ebp),%eax
  800762:	83 e8 04             	sub    $0x4,%eax
  800765:	8b 00                	mov    (%eax),%eax
  800767:	83 ec 08             	sub    $0x8,%esp
  80076a:	ff 75 0c             	pushl  0xc(%ebp)
  80076d:	50                   	push   %eax
  80076e:	8b 45 08             	mov    0x8(%ebp),%eax
  800771:	ff d0                	call   *%eax
  800773:	83 c4 10             	add    $0x10,%esp
			break;
  800776:	e9 9b 02 00 00       	jmp    800a16 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80077b:	8b 45 14             	mov    0x14(%ebp),%eax
  80077e:	83 c0 04             	add    $0x4,%eax
  800781:	89 45 14             	mov    %eax,0x14(%ebp)
  800784:	8b 45 14             	mov    0x14(%ebp),%eax
  800787:	83 e8 04             	sub    $0x4,%eax
  80078a:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80078c:	85 db                	test   %ebx,%ebx
  80078e:	79 02                	jns    800792 <vprintfmt+0x14a>
				err = -err;
  800790:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800792:	83 fb 64             	cmp    $0x64,%ebx
  800795:	7f 0b                	jg     8007a2 <vprintfmt+0x15a>
  800797:	8b 34 9d c0 1f 80 00 	mov    0x801fc0(,%ebx,4),%esi
  80079e:	85 f6                	test   %esi,%esi
  8007a0:	75 19                	jne    8007bb <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8007a2:	53                   	push   %ebx
  8007a3:	68 65 21 80 00       	push   $0x802165
  8007a8:	ff 75 0c             	pushl  0xc(%ebp)
  8007ab:	ff 75 08             	pushl  0x8(%ebp)
  8007ae:	e8 70 02 00 00       	call   800a23 <printfmt>
  8007b3:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8007b6:	e9 5b 02 00 00       	jmp    800a16 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8007bb:	56                   	push   %esi
  8007bc:	68 6e 21 80 00       	push   $0x80216e
  8007c1:	ff 75 0c             	pushl  0xc(%ebp)
  8007c4:	ff 75 08             	pushl  0x8(%ebp)
  8007c7:	e8 57 02 00 00       	call   800a23 <printfmt>
  8007cc:	83 c4 10             	add    $0x10,%esp
			break;
  8007cf:	e9 42 02 00 00       	jmp    800a16 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8007d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8007d7:	83 c0 04             	add    $0x4,%eax
  8007da:	89 45 14             	mov    %eax,0x14(%ebp)
  8007dd:	8b 45 14             	mov    0x14(%ebp),%eax
  8007e0:	83 e8 04             	sub    $0x4,%eax
  8007e3:	8b 30                	mov    (%eax),%esi
  8007e5:	85 f6                	test   %esi,%esi
  8007e7:	75 05                	jne    8007ee <vprintfmt+0x1a6>
				p = "(null)";
  8007e9:	be 71 21 80 00       	mov    $0x802171,%esi
			if (width > 0 && padc != '-')
  8007ee:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007f2:	7e 6d                	jle    800861 <vprintfmt+0x219>
  8007f4:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8007f8:	74 67                	je     800861 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8007fa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007fd:	83 ec 08             	sub    $0x8,%esp
  800800:	50                   	push   %eax
  800801:	56                   	push   %esi
  800802:	e8 1e 03 00 00       	call   800b25 <strnlen>
  800807:	83 c4 10             	add    $0x10,%esp
  80080a:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80080d:	eb 16                	jmp    800825 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80080f:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800813:	83 ec 08             	sub    $0x8,%esp
  800816:	ff 75 0c             	pushl  0xc(%ebp)
  800819:	50                   	push   %eax
  80081a:	8b 45 08             	mov    0x8(%ebp),%eax
  80081d:	ff d0                	call   *%eax
  80081f:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800822:	ff 4d e4             	decl   -0x1c(%ebp)
  800825:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800829:	7f e4                	jg     80080f <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80082b:	eb 34                	jmp    800861 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80082d:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800831:	74 1c                	je     80084f <vprintfmt+0x207>
  800833:	83 fb 1f             	cmp    $0x1f,%ebx
  800836:	7e 05                	jle    80083d <vprintfmt+0x1f5>
  800838:	83 fb 7e             	cmp    $0x7e,%ebx
  80083b:	7e 12                	jle    80084f <vprintfmt+0x207>
					putch('?', putdat);
  80083d:	83 ec 08             	sub    $0x8,%esp
  800840:	ff 75 0c             	pushl  0xc(%ebp)
  800843:	6a 3f                	push   $0x3f
  800845:	8b 45 08             	mov    0x8(%ebp),%eax
  800848:	ff d0                	call   *%eax
  80084a:	83 c4 10             	add    $0x10,%esp
  80084d:	eb 0f                	jmp    80085e <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80084f:	83 ec 08             	sub    $0x8,%esp
  800852:	ff 75 0c             	pushl  0xc(%ebp)
  800855:	53                   	push   %ebx
  800856:	8b 45 08             	mov    0x8(%ebp),%eax
  800859:	ff d0                	call   *%eax
  80085b:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80085e:	ff 4d e4             	decl   -0x1c(%ebp)
  800861:	89 f0                	mov    %esi,%eax
  800863:	8d 70 01             	lea    0x1(%eax),%esi
  800866:	8a 00                	mov    (%eax),%al
  800868:	0f be d8             	movsbl %al,%ebx
  80086b:	85 db                	test   %ebx,%ebx
  80086d:	74 24                	je     800893 <vprintfmt+0x24b>
  80086f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800873:	78 b8                	js     80082d <vprintfmt+0x1e5>
  800875:	ff 4d e0             	decl   -0x20(%ebp)
  800878:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80087c:	79 af                	jns    80082d <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80087e:	eb 13                	jmp    800893 <vprintfmt+0x24b>
				putch(' ', putdat);
  800880:	83 ec 08             	sub    $0x8,%esp
  800883:	ff 75 0c             	pushl  0xc(%ebp)
  800886:	6a 20                	push   $0x20
  800888:	8b 45 08             	mov    0x8(%ebp),%eax
  80088b:	ff d0                	call   *%eax
  80088d:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800890:	ff 4d e4             	decl   -0x1c(%ebp)
  800893:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800897:	7f e7                	jg     800880 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800899:	e9 78 01 00 00       	jmp    800a16 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80089e:	83 ec 08             	sub    $0x8,%esp
  8008a1:	ff 75 e8             	pushl  -0x18(%ebp)
  8008a4:	8d 45 14             	lea    0x14(%ebp),%eax
  8008a7:	50                   	push   %eax
  8008a8:	e8 3c fd ff ff       	call   8005e9 <getint>
  8008ad:	83 c4 10             	add    $0x10,%esp
  8008b0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008b3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8008b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008b9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008bc:	85 d2                	test   %edx,%edx
  8008be:	79 23                	jns    8008e3 <vprintfmt+0x29b>
				putch('-', putdat);
  8008c0:	83 ec 08             	sub    $0x8,%esp
  8008c3:	ff 75 0c             	pushl  0xc(%ebp)
  8008c6:	6a 2d                	push   $0x2d
  8008c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cb:	ff d0                	call   *%eax
  8008cd:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8008d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008d3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008d6:	f7 d8                	neg    %eax
  8008d8:	83 d2 00             	adc    $0x0,%edx
  8008db:	f7 da                	neg    %edx
  8008dd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008e0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8008e3:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008ea:	e9 bc 00 00 00       	jmp    8009ab <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8008ef:	83 ec 08             	sub    $0x8,%esp
  8008f2:	ff 75 e8             	pushl  -0x18(%ebp)
  8008f5:	8d 45 14             	lea    0x14(%ebp),%eax
  8008f8:	50                   	push   %eax
  8008f9:	e8 84 fc ff ff       	call   800582 <getuint>
  8008fe:	83 c4 10             	add    $0x10,%esp
  800901:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800904:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800907:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80090e:	e9 98 00 00 00       	jmp    8009ab <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800913:	83 ec 08             	sub    $0x8,%esp
  800916:	ff 75 0c             	pushl  0xc(%ebp)
  800919:	6a 58                	push   $0x58
  80091b:	8b 45 08             	mov    0x8(%ebp),%eax
  80091e:	ff d0                	call   *%eax
  800920:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800923:	83 ec 08             	sub    $0x8,%esp
  800926:	ff 75 0c             	pushl  0xc(%ebp)
  800929:	6a 58                	push   $0x58
  80092b:	8b 45 08             	mov    0x8(%ebp),%eax
  80092e:	ff d0                	call   *%eax
  800930:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800933:	83 ec 08             	sub    $0x8,%esp
  800936:	ff 75 0c             	pushl  0xc(%ebp)
  800939:	6a 58                	push   $0x58
  80093b:	8b 45 08             	mov    0x8(%ebp),%eax
  80093e:	ff d0                	call   *%eax
  800940:	83 c4 10             	add    $0x10,%esp
			break;
  800943:	e9 ce 00 00 00       	jmp    800a16 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800948:	83 ec 08             	sub    $0x8,%esp
  80094b:	ff 75 0c             	pushl  0xc(%ebp)
  80094e:	6a 30                	push   $0x30
  800950:	8b 45 08             	mov    0x8(%ebp),%eax
  800953:	ff d0                	call   *%eax
  800955:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800958:	83 ec 08             	sub    $0x8,%esp
  80095b:	ff 75 0c             	pushl  0xc(%ebp)
  80095e:	6a 78                	push   $0x78
  800960:	8b 45 08             	mov    0x8(%ebp),%eax
  800963:	ff d0                	call   *%eax
  800965:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800968:	8b 45 14             	mov    0x14(%ebp),%eax
  80096b:	83 c0 04             	add    $0x4,%eax
  80096e:	89 45 14             	mov    %eax,0x14(%ebp)
  800971:	8b 45 14             	mov    0x14(%ebp),%eax
  800974:	83 e8 04             	sub    $0x4,%eax
  800977:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800979:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80097c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800983:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80098a:	eb 1f                	jmp    8009ab <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80098c:	83 ec 08             	sub    $0x8,%esp
  80098f:	ff 75 e8             	pushl  -0x18(%ebp)
  800992:	8d 45 14             	lea    0x14(%ebp),%eax
  800995:	50                   	push   %eax
  800996:	e8 e7 fb ff ff       	call   800582 <getuint>
  80099b:	83 c4 10             	add    $0x10,%esp
  80099e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009a1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8009a4:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8009ab:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8009af:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8009b2:	83 ec 04             	sub    $0x4,%esp
  8009b5:	52                   	push   %edx
  8009b6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8009b9:	50                   	push   %eax
  8009ba:	ff 75 f4             	pushl  -0xc(%ebp)
  8009bd:	ff 75 f0             	pushl  -0x10(%ebp)
  8009c0:	ff 75 0c             	pushl  0xc(%ebp)
  8009c3:	ff 75 08             	pushl  0x8(%ebp)
  8009c6:	e8 00 fb ff ff       	call   8004cb <printnum>
  8009cb:	83 c4 20             	add    $0x20,%esp
			break;
  8009ce:	eb 46                	jmp    800a16 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8009d0:	83 ec 08             	sub    $0x8,%esp
  8009d3:	ff 75 0c             	pushl  0xc(%ebp)
  8009d6:	53                   	push   %ebx
  8009d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009da:	ff d0                	call   *%eax
  8009dc:	83 c4 10             	add    $0x10,%esp
			break;
  8009df:	eb 35                	jmp    800a16 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8009e1:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  8009e8:	eb 2c                	jmp    800a16 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8009ea:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  8009f1:	eb 23                	jmp    800a16 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8009f3:	83 ec 08             	sub    $0x8,%esp
  8009f6:	ff 75 0c             	pushl  0xc(%ebp)
  8009f9:	6a 25                	push   $0x25
  8009fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fe:	ff d0                	call   *%eax
  800a00:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800a03:	ff 4d 10             	decl   0x10(%ebp)
  800a06:	eb 03                	jmp    800a0b <vprintfmt+0x3c3>
  800a08:	ff 4d 10             	decl   0x10(%ebp)
  800a0b:	8b 45 10             	mov    0x10(%ebp),%eax
  800a0e:	48                   	dec    %eax
  800a0f:	8a 00                	mov    (%eax),%al
  800a11:	3c 25                	cmp    $0x25,%al
  800a13:	75 f3                	jne    800a08 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a15:	90                   	nop
		}
	}
  800a16:	e9 35 fc ff ff       	jmp    800650 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a1b:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a1c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a1f:	5b                   	pop    %ebx
  800a20:	5e                   	pop    %esi
  800a21:	5d                   	pop    %ebp
  800a22:	c3                   	ret    

00800a23 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a23:	55                   	push   %ebp
  800a24:	89 e5                	mov    %esp,%ebp
  800a26:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a29:	8d 45 10             	lea    0x10(%ebp),%eax
  800a2c:	83 c0 04             	add    $0x4,%eax
  800a2f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a32:	8b 45 10             	mov    0x10(%ebp),%eax
  800a35:	ff 75 f4             	pushl  -0xc(%ebp)
  800a38:	50                   	push   %eax
  800a39:	ff 75 0c             	pushl  0xc(%ebp)
  800a3c:	ff 75 08             	pushl  0x8(%ebp)
  800a3f:	e8 04 fc ff ff       	call   800648 <vprintfmt>
  800a44:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a47:	90                   	nop
  800a48:	c9                   	leave  
  800a49:	c3                   	ret    

00800a4a <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a4a:	55                   	push   %ebp
  800a4b:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a4d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a50:	8b 40 08             	mov    0x8(%eax),%eax
  800a53:	8d 50 01             	lea    0x1(%eax),%edx
  800a56:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a59:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a5f:	8b 10                	mov    (%eax),%edx
  800a61:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a64:	8b 40 04             	mov    0x4(%eax),%eax
  800a67:	39 c2                	cmp    %eax,%edx
  800a69:	73 12                	jae    800a7d <sprintputch+0x33>
		*b->buf++ = ch;
  800a6b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a6e:	8b 00                	mov    (%eax),%eax
  800a70:	8d 48 01             	lea    0x1(%eax),%ecx
  800a73:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a76:	89 0a                	mov    %ecx,(%edx)
  800a78:	8b 55 08             	mov    0x8(%ebp),%edx
  800a7b:	88 10                	mov    %dl,(%eax)
}
  800a7d:	90                   	nop
  800a7e:	5d                   	pop    %ebp
  800a7f:	c3                   	ret    

00800a80 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a80:	55                   	push   %ebp
  800a81:	89 e5                	mov    %esp,%ebp
  800a83:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a86:	8b 45 08             	mov    0x8(%ebp),%eax
  800a89:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a8f:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a92:	8b 45 08             	mov    0x8(%ebp),%eax
  800a95:	01 d0                	add    %edx,%eax
  800a97:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a9a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800aa1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800aa5:	74 06                	je     800aad <vsnprintf+0x2d>
  800aa7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800aab:	7f 07                	jg     800ab4 <vsnprintf+0x34>
		return -E_INVAL;
  800aad:	b8 03 00 00 00       	mov    $0x3,%eax
  800ab2:	eb 20                	jmp    800ad4 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800ab4:	ff 75 14             	pushl  0x14(%ebp)
  800ab7:	ff 75 10             	pushl  0x10(%ebp)
  800aba:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800abd:	50                   	push   %eax
  800abe:	68 4a 0a 80 00       	push   $0x800a4a
  800ac3:	e8 80 fb ff ff       	call   800648 <vprintfmt>
  800ac8:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800acb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ace:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ad1:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ad4:	c9                   	leave  
  800ad5:	c3                   	ret    

00800ad6 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ad6:	55                   	push   %ebp
  800ad7:	89 e5                	mov    %esp,%ebp
  800ad9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800adc:	8d 45 10             	lea    0x10(%ebp),%eax
  800adf:	83 c0 04             	add    $0x4,%eax
  800ae2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ae5:	8b 45 10             	mov    0x10(%ebp),%eax
  800ae8:	ff 75 f4             	pushl  -0xc(%ebp)
  800aeb:	50                   	push   %eax
  800aec:	ff 75 0c             	pushl  0xc(%ebp)
  800aef:	ff 75 08             	pushl  0x8(%ebp)
  800af2:	e8 89 ff ff ff       	call   800a80 <vsnprintf>
  800af7:	83 c4 10             	add    $0x10,%esp
  800afa:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800afd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b00:	c9                   	leave  
  800b01:	c3                   	ret    

00800b02 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800b02:	55                   	push   %ebp
  800b03:	89 e5                	mov    %esp,%ebp
  800b05:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800b08:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b0f:	eb 06                	jmp    800b17 <strlen+0x15>
		n++;
  800b11:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800b14:	ff 45 08             	incl   0x8(%ebp)
  800b17:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1a:	8a 00                	mov    (%eax),%al
  800b1c:	84 c0                	test   %al,%al
  800b1e:	75 f1                	jne    800b11 <strlen+0xf>
		n++;
	return n;
  800b20:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b23:	c9                   	leave  
  800b24:	c3                   	ret    

00800b25 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800b25:	55                   	push   %ebp
  800b26:	89 e5                	mov    %esp,%ebp
  800b28:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b2b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b32:	eb 09                	jmp    800b3d <strnlen+0x18>
		n++;
  800b34:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b37:	ff 45 08             	incl   0x8(%ebp)
  800b3a:	ff 4d 0c             	decl   0xc(%ebp)
  800b3d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b41:	74 09                	je     800b4c <strnlen+0x27>
  800b43:	8b 45 08             	mov    0x8(%ebp),%eax
  800b46:	8a 00                	mov    (%eax),%al
  800b48:	84 c0                	test   %al,%al
  800b4a:	75 e8                	jne    800b34 <strnlen+0xf>
		n++;
	return n;
  800b4c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b4f:	c9                   	leave  
  800b50:	c3                   	ret    

00800b51 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800b51:	55                   	push   %ebp
  800b52:	89 e5                	mov    %esp,%ebp
  800b54:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800b57:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800b5d:	90                   	nop
  800b5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b61:	8d 50 01             	lea    0x1(%eax),%edx
  800b64:	89 55 08             	mov    %edx,0x8(%ebp)
  800b67:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b6a:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b6d:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b70:	8a 12                	mov    (%edx),%dl
  800b72:	88 10                	mov    %dl,(%eax)
  800b74:	8a 00                	mov    (%eax),%al
  800b76:	84 c0                	test   %al,%al
  800b78:	75 e4                	jne    800b5e <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b7a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b7d:	c9                   	leave  
  800b7e:	c3                   	ret    

00800b7f <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b7f:	55                   	push   %ebp
  800b80:	89 e5                	mov    %esp,%ebp
  800b82:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b85:	8b 45 08             	mov    0x8(%ebp),%eax
  800b88:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b8b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b92:	eb 1f                	jmp    800bb3 <strncpy+0x34>
		*dst++ = *src;
  800b94:	8b 45 08             	mov    0x8(%ebp),%eax
  800b97:	8d 50 01             	lea    0x1(%eax),%edx
  800b9a:	89 55 08             	mov    %edx,0x8(%ebp)
  800b9d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ba0:	8a 12                	mov    (%edx),%dl
  800ba2:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800ba4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ba7:	8a 00                	mov    (%eax),%al
  800ba9:	84 c0                	test   %al,%al
  800bab:	74 03                	je     800bb0 <strncpy+0x31>
			src++;
  800bad:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800bb0:	ff 45 fc             	incl   -0x4(%ebp)
  800bb3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800bb6:	3b 45 10             	cmp    0x10(%ebp),%eax
  800bb9:	72 d9                	jb     800b94 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800bbb:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800bbe:	c9                   	leave  
  800bbf:	c3                   	ret    

00800bc0 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800bc0:	55                   	push   %ebp
  800bc1:	89 e5                	mov    %esp,%ebp
  800bc3:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800bc6:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800bcc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bd0:	74 30                	je     800c02 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800bd2:	eb 16                	jmp    800bea <strlcpy+0x2a>
			*dst++ = *src++;
  800bd4:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd7:	8d 50 01             	lea    0x1(%eax),%edx
  800bda:	89 55 08             	mov    %edx,0x8(%ebp)
  800bdd:	8b 55 0c             	mov    0xc(%ebp),%edx
  800be0:	8d 4a 01             	lea    0x1(%edx),%ecx
  800be3:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800be6:	8a 12                	mov    (%edx),%dl
  800be8:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800bea:	ff 4d 10             	decl   0x10(%ebp)
  800bed:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bf1:	74 09                	je     800bfc <strlcpy+0x3c>
  800bf3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf6:	8a 00                	mov    (%eax),%al
  800bf8:	84 c0                	test   %al,%al
  800bfa:	75 d8                	jne    800bd4 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800bfc:	8b 45 08             	mov    0x8(%ebp),%eax
  800bff:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800c02:	8b 55 08             	mov    0x8(%ebp),%edx
  800c05:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c08:	29 c2                	sub    %eax,%edx
  800c0a:	89 d0                	mov    %edx,%eax
}
  800c0c:	c9                   	leave  
  800c0d:	c3                   	ret    

00800c0e <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800c0e:	55                   	push   %ebp
  800c0f:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800c11:	eb 06                	jmp    800c19 <strcmp+0xb>
		p++, q++;
  800c13:	ff 45 08             	incl   0x8(%ebp)
  800c16:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800c19:	8b 45 08             	mov    0x8(%ebp),%eax
  800c1c:	8a 00                	mov    (%eax),%al
  800c1e:	84 c0                	test   %al,%al
  800c20:	74 0e                	je     800c30 <strcmp+0x22>
  800c22:	8b 45 08             	mov    0x8(%ebp),%eax
  800c25:	8a 10                	mov    (%eax),%dl
  800c27:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c2a:	8a 00                	mov    (%eax),%al
  800c2c:	38 c2                	cmp    %al,%dl
  800c2e:	74 e3                	je     800c13 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800c30:	8b 45 08             	mov    0x8(%ebp),%eax
  800c33:	8a 00                	mov    (%eax),%al
  800c35:	0f b6 d0             	movzbl %al,%edx
  800c38:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3b:	8a 00                	mov    (%eax),%al
  800c3d:	0f b6 c0             	movzbl %al,%eax
  800c40:	29 c2                	sub    %eax,%edx
  800c42:	89 d0                	mov    %edx,%eax
}
  800c44:	5d                   	pop    %ebp
  800c45:	c3                   	ret    

00800c46 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800c46:	55                   	push   %ebp
  800c47:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800c49:	eb 09                	jmp    800c54 <strncmp+0xe>
		n--, p++, q++;
  800c4b:	ff 4d 10             	decl   0x10(%ebp)
  800c4e:	ff 45 08             	incl   0x8(%ebp)
  800c51:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800c54:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c58:	74 17                	je     800c71 <strncmp+0x2b>
  800c5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5d:	8a 00                	mov    (%eax),%al
  800c5f:	84 c0                	test   %al,%al
  800c61:	74 0e                	je     800c71 <strncmp+0x2b>
  800c63:	8b 45 08             	mov    0x8(%ebp),%eax
  800c66:	8a 10                	mov    (%eax),%dl
  800c68:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c6b:	8a 00                	mov    (%eax),%al
  800c6d:	38 c2                	cmp    %al,%dl
  800c6f:	74 da                	je     800c4b <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800c71:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c75:	75 07                	jne    800c7e <strncmp+0x38>
		return 0;
  800c77:	b8 00 00 00 00       	mov    $0x0,%eax
  800c7c:	eb 14                	jmp    800c92 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c81:	8a 00                	mov    (%eax),%al
  800c83:	0f b6 d0             	movzbl %al,%edx
  800c86:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c89:	8a 00                	mov    (%eax),%al
  800c8b:	0f b6 c0             	movzbl %al,%eax
  800c8e:	29 c2                	sub    %eax,%edx
  800c90:	89 d0                	mov    %edx,%eax
}
  800c92:	5d                   	pop    %ebp
  800c93:	c3                   	ret    

00800c94 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c94:	55                   	push   %ebp
  800c95:	89 e5                	mov    %esp,%ebp
  800c97:	83 ec 04             	sub    $0x4,%esp
  800c9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c9d:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ca0:	eb 12                	jmp    800cb4 <strchr+0x20>
		if (*s == c)
  800ca2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca5:	8a 00                	mov    (%eax),%al
  800ca7:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800caa:	75 05                	jne    800cb1 <strchr+0x1d>
			return (char *) s;
  800cac:	8b 45 08             	mov    0x8(%ebp),%eax
  800caf:	eb 11                	jmp    800cc2 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800cb1:	ff 45 08             	incl   0x8(%ebp)
  800cb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb7:	8a 00                	mov    (%eax),%al
  800cb9:	84 c0                	test   %al,%al
  800cbb:	75 e5                	jne    800ca2 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800cbd:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800cc2:	c9                   	leave  
  800cc3:	c3                   	ret    

00800cc4 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800cc4:	55                   	push   %ebp
  800cc5:	89 e5                	mov    %esp,%ebp
  800cc7:	83 ec 04             	sub    $0x4,%esp
  800cca:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ccd:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800cd0:	eb 0d                	jmp    800cdf <strfind+0x1b>
		if (*s == c)
  800cd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd5:	8a 00                	mov    (%eax),%al
  800cd7:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800cda:	74 0e                	je     800cea <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800cdc:	ff 45 08             	incl   0x8(%ebp)
  800cdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce2:	8a 00                	mov    (%eax),%al
  800ce4:	84 c0                	test   %al,%al
  800ce6:	75 ea                	jne    800cd2 <strfind+0xe>
  800ce8:	eb 01                	jmp    800ceb <strfind+0x27>
		if (*s == c)
			break;
  800cea:	90                   	nop
	return (char *) s;
  800ceb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800cee:	c9                   	leave  
  800cef:	c3                   	ret    

00800cf0 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800cf0:	55                   	push   %ebp
  800cf1:	89 e5                	mov    %esp,%ebp
  800cf3:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800cf6:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800cfc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d00:	76 63                	jbe    800d65 <memset+0x75>
		uint64 data_block = c;
  800d02:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d05:	99                   	cltd   
  800d06:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d09:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800d0c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d0f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d12:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800d16:	c1 e0 08             	shl    $0x8,%eax
  800d19:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d1c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800d1f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d22:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d25:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800d29:	c1 e0 10             	shl    $0x10,%eax
  800d2c:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d2f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d35:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d38:	89 c2                	mov    %eax,%edx
  800d3a:	b8 00 00 00 00       	mov    $0x0,%eax
  800d3f:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d42:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800d45:	eb 18                	jmp    800d5f <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800d47:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800d4a:	8d 41 08             	lea    0x8(%ecx),%eax
  800d4d:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800d50:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d53:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d56:	89 01                	mov    %eax,(%ecx)
  800d58:	89 51 04             	mov    %edx,0x4(%ecx)
  800d5b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800d5f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d63:	77 e2                	ja     800d47 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800d65:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d69:	74 23                	je     800d8e <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800d6b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d6e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800d71:	eb 0e                	jmp    800d81 <memset+0x91>
			*p8++ = (uint8)c;
  800d73:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d76:	8d 50 01             	lea    0x1(%eax),%edx
  800d79:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d7c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d7f:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d81:	8b 45 10             	mov    0x10(%ebp),%eax
  800d84:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d87:	89 55 10             	mov    %edx,0x10(%ebp)
  800d8a:	85 c0                	test   %eax,%eax
  800d8c:	75 e5                	jne    800d73 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d8e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d91:	c9                   	leave  
  800d92:	c3                   	ret    

00800d93 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d93:	55                   	push   %ebp
  800d94:	89 e5                	mov    %esp,%ebp
  800d96:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d99:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d9c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800da2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800da5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800da9:	76 24                	jbe    800dcf <memcpy+0x3c>
		while(n >= 8){
  800dab:	eb 1c                	jmp    800dc9 <memcpy+0x36>
			*d64 = *s64;
  800dad:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800db0:	8b 50 04             	mov    0x4(%eax),%edx
  800db3:	8b 00                	mov    (%eax),%eax
  800db5:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800db8:	89 01                	mov    %eax,(%ecx)
  800dba:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800dbd:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800dc1:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800dc5:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800dc9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800dcd:	77 de                	ja     800dad <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800dcf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dd3:	74 31                	je     800e06 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800dd5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dd8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800ddb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dde:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800de1:	eb 16                	jmp    800df9 <memcpy+0x66>
			*d8++ = *s8++;
  800de3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800de6:	8d 50 01             	lea    0x1(%eax),%edx
  800de9:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800dec:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800def:	8d 4a 01             	lea    0x1(%edx),%ecx
  800df2:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800df5:	8a 12                	mov    (%edx),%dl
  800df7:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800df9:	8b 45 10             	mov    0x10(%ebp),%eax
  800dfc:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dff:	89 55 10             	mov    %edx,0x10(%ebp)
  800e02:	85 c0                	test   %eax,%eax
  800e04:	75 dd                	jne    800de3 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800e06:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e09:	c9                   	leave  
  800e0a:	c3                   	ret    

00800e0b <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800e0b:	55                   	push   %ebp
  800e0c:	89 e5                	mov    %esp,%ebp
  800e0e:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800e11:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e14:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800e17:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800e1d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e20:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e23:	73 50                	jae    800e75 <memmove+0x6a>
  800e25:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e28:	8b 45 10             	mov    0x10(%ebp),%eax
  800e2b:	01 d0                	add    %edx,%eax
  800e2d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e30:	76 43                	jbe    800e75 <memmove+0x6a>
		s += n;
  800e32:	8b 45 10             	mov    0x10(%ebp),%eax
  800e35:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800e38:	8b 45 10             	mov    0x10(%ebp),%eax
  800e3b:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800e3e:	eb 10                	jmp    800e50 <memmove+0x45>
			*--d = *--s;
  800e40:	ff 4d f8             	decl   -0x8(%ebp)
  800e43:	ff 4d fc             	decl   -0x4(%ebp)
  800e46:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e49:	8a 10                	mov    (%eax),%dl
  800e4b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e4e:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800e50:	8b 45 10             	mov    0x10(%ebp),%eax
  800e53:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e56:	89 55 10             	mov    %edx,0x10(%ebp)
  800e59:	85 c0                	test   %eax,%eax
  800e5b:	75 e3                	jne    800e40 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800e5d:	eb 23                	jmp    800e82 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800e5f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e62:	8d 50 01             	lea    0x1(%eax),%edx
  800e65:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800e68:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e6b:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e6e:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800e71:	8a 12                	mov    (%edx),%dl
  800e73:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800e75:	8b 45 10             	mov    0x10(%ebp),%eax
  800e78:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e7b:	89 55 10             	mov    %edx,0x10(%ebp)
  800e7e:	85 c0                	test   %eax,%eax
  800e80:	75 dd                	jne    800e5f <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e82:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e85:	c9                   	leave  
  800e86:	c3                   	ret    

00800e87 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e87:	55                   	push   %ebp
  800e88:	89 e5                	mov    %esp,%ebp
  800e8a:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e90:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e93:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e96:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e99:	eb 2a                	jmp    800ec5 <memcmp+0x3e>
		if (*s1 != *s2)
  800e9b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e9e:	8a 10                	mov    (%eax),%dl
  800ea0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ea3:	8a 00                	mov    (%eax),%al
  800ea5:	38 c2                	cmp    %al,%dl
  800ea7:	74 16                	je     800ebf <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800ea9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800eac:	8a 00                	mov    (%eax),%al
  800eae:	0f b6 d0             	movzbl %al,%edx
  800eb1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800eb4:	8a 00                	mov    (%eax),%al
  800eb6:	0f b6 c0             	movzbl %al,%eax
  800eb9:	29 c2                	sub    %eax,%edx
  800ebb:	89 d0                	mov    %edx,%eax
  800ebd:	eb 18                	jmp    800ed7 <memcmp+0x50>
		s1++, s2++;
  800ebf:	ff 45 fc             	incl   -0x4(%ebp)
  800ec2:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800ec5:	8b 45 10             	mov    0x10(%ebp),%eax
  800ec8:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ecb:	89 55 10             	mov    %edx,0x10(%ebp)
  800ece:	85 c0                	test   %eax,%eax
  800ed0:	75 c9                	jne    800e9b <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800ed2:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ed7:	c9                   	leave  
  800ed8:	c3                   	ret    

00800ed9 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800ed9:	55                   	push   %ebp
  800eda:	89 e5                	mov    %esp,%ebp
  800edc:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800edf:	8b 55 08             	mov    0x8(%ebp),%edx
  800ee2:	8b 45 10             	mov    0x10(%ebp),%eax
  800ee5:	01 d0                	add    %edx,%eax
  800ee7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800eea:	eb 15                	jmp    800f01 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800eec:	8b 45 08             	mov    0x8(%ebp),%eax
  800eef:	8a 00                	mov    (%eax),%al
  800ef1:	0f b6 d0             	movzbl %al,%edx
  800ef4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef7:	0f b6 c0             	movzbl %al,%eax
  800efa:	39 c2                	cmp    %eax,%edx
  800efc:	74 0d                	je     800f0b <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800efe:	ff 45 08             	incl   0x8(%ebp)
  800f01:	8b 45 08             	mov    0x8(%ebp),%eax
  800f04:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800f07:	72 e3                	jb     800eec <memfind+0x13>
  800f09:	eb 01                	jmp    800f0c <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800f0b:	90                   	nop
	return (void *) s;
  800f0c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f0f:	c9                   	leave  
  800f10:	c3                   	ret    

00800f11 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800f11:	55                   	push   %ebp
  800f12:	89 e5                	mov    %esp,%ebp
  800f14:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800f17:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800f1e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f25:	eb 03                	jmp    800f2a <strtol+0x19>
		s++;
  800f27:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f2a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2d:	8a 00                	mov    (%eax),%al
  800f2f:	3c 20                	cmp    $0x20,%al
  800f31:	74 f4                	je     800f27 <strtol+0x16>
  800f33:	8b 45 08             	mov    0x8(%ebp),%eax
  800f36:	8a 00                	mov    (%eax),%al
  800f38:	3c 09                	cmp    $0x9,%al
  800f3a:	74 eb                	je     800f27 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800f3c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3f:	8a 00                	mov    (%eax),%al
  800f41:	3c 2b                	cmp    $0x2b,%al
  800f43:	75 05                	jne    800f4a <strtol+0x39>
		s++;
  800f45:	ff 45 08             	incl   0x8(%ebp)
  800f48:	eb 13                	jmp    800f5d <strtol+0x4c>
	else if (*s == '-')
  800f4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4d:	8a 00                	mov    (%eax),%al
  800f4f:	3c 2d                	cmp    $0x2d,%al
  800f51:	75 0a                	jne    800f5d <strtol+0x4c>
		s++, neg = 1;
  800f53:	ff 45 08             	incl   0x8(%ebp)
  800f56:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800f5d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f61:	74 06                	je     800f69 <strtol+0x58>
  800f63:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800f67:	75 20                	jne    800f89 <strtol+0x78>
  800f69:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6c:	8a 00                	mov    (%eax),%al
  800f6e:	3c 30                	cmp    $0x30,%al
  800f70:	75 17                	jne    800f89 <strtol+0x78>
  800f72:	8b 45 08             	mov    0x8(%ebp),%eax
  800f75:	40                   	inc    %eax
  800f76:	8a 00                	mov    (%eax),%al
  800f78:	3c 78                	cmp    $0x78,%al
  800f7a:	75 0d                	jne    800f89 <strtol+0x78>
		s += 2, base = 16;
  800f7c:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f80:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f87:	eb 28                	jmp    800fb1 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f89:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f8d:	75 15                	jne    800fa4 <strtol+0x93>
  800f8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f92:	8a 00                	mov    (%eax),%al
  800f94:	3c 30                	cmp    $0x30,%al
  800f96:	75 0c                	jne    800fa4 <strtol+0x93>
		s++, base = 8;
  800f98:	ff 45 08             	incl   0x8(%ebp)
  800f9b:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800fa2:	eb 0d                	jmp    800fb1 <strtol+0xa0>
	else if (base == 0)
  800fa4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fa8:	75 07                	jne    800fb1 <strtol+0xa0>
		base = 10;
  800faa:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800fb1:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb4:	8a 00                	mov    (%eax),%al
  800fb6:	3c 2f                	cmp    $0x2f,%al
  800fb8:	7e 19                	jle    800fd3 <strtol+0xc2>
  800fba:	8b 45 08             	mov    0x8(%ebp),%eax
  800fbd:	8a 00                	mov    (%eax),%al
  800fbf:	3c 39                	cmp    $0x39,%al
  800fc1:	7f 10                	jg     800fd3 <strtol+0xc2>
			dig = *s - '0';
  800fc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc6:	8a 00                	mov    (%eax),%al
  800fc8:	0f be c0             	movsbl %al,%eax
  800fcb:	83 e8 30             	sub    $0x30,%eax
  800fce:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fd1:	eb 42                	jmp    801015 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800fd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd6:	8a 00                	mov    (%eax),%al
  800fd8:	3c 60                	cmp    $0x60,%al
  800fda:	7e 19                	jle    800ff5 <strtol+0xe4>
  800fdc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fdf:	8a 00                	mov    (%eax),%al
  800fe1:	3c 7a                	cmp    $0x7a,%al
  800fe3:	7f 10                	jg     800ff5 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800fe5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe8:	8a 00                	mov    (%eax),%al
  800fea:	0f be c0             	movsbl %al,%eax
  800fed:	83 e8 57             	sub    $0x57,%eax
  800ff0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800ff3:	eb 20                	jmp    801015 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800ff5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff8:	8a 00                	mov    (%eax),%al
  800ffa:	3c 40                	cmp    $0x40,%al
  800ffc:	7e 39                	jle    801037 <strtol+0x126>
  800ffe:	8b 45 08             	mov    0x8(%ebp),%eax
  801001:	8a 00                	mov    (%eax),%al
  801003:	3c 5a                	cmp    $0x5a,%al
  801005:	7f 30                	jg     801037 <strtol+0x126>
			dig = *s - 'A' + 10;
  801007:	8b 45 08             	mov    0x8(%ebp),%eax
  80100a:	8a 00                	mov    (%eax),%al
  80100c:	0f be c0             	movsbl %al,%eax
  80100f:	83 e8 37             	sub    $0x37,%eax
  801012:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801015:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801018:	3b 45 10             	cmp    0x10(%ebp),%eax
  80101b:	7d 19                	jge    801036 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80101d:	ff 45 08             	incl   0x8(%ebp)
  801020:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801023:	0f af 45 10          	imul   0x10(%ebp),%eax
  801027:	89 c2                	mov    %eax,%edx
  801029:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80102c:	01 d0                	add    %edx,%eax
  80102e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801031:	e9 7b ff ff ff       	jmp    800fb1 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801036:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801037:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80103b:	74 08                	je     801045 <strtol+0x134>
		*endptr = (char *) s;
  80103d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801040:	8b 55 08             	mov    0x8(%ebp),%edx
  801043:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801045:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801049:	74 07                	je     801052 <strtol+0x141>
  80104b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80104e:	f7 d8                	neg    %eax
  801050:	eb 03                	jmp    801055 <strtol+0x144>
  801052:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801055:	c9                   	leave  
  801056:	c3                   	ret    

00801057 <ltostr>:

void
ltostr(long value, char *str)
{
  801057:	55                   	push   %ebp
  801058:	89 e5                	mov    %esp,%ebp
  80105a:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80105d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801064:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80106b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80106f:	79 13                	jns    801084 <ltostr+0x2d>
	{
		neg = 1;
  801071:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801078:	8b 45 0c             	mov    0xc(%ebp),%eax
  80107b:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80107e:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801081:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801084:	8b 45 08             	mov    0x8(%ebp),%eax
  801087:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80108c:	99                   	cltd   
  80108d:	f7 f9                	idiv   %ecx
  80108f:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801092:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801095:	8d 50 01             	lea    0x1(%eax),%edx
  801098:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80109b:	89 c2                	mov    %eax,%edx
  80109d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010a0:	01 d0                	add    %edx,%eax
  8010a2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8010a5:	83 c2 30             	add    $0x30,%edx
  8010a8:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8010aa:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8010ad:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8010b2:	f7 e9                	imul   %ecx
  8010b4:	c1 fa 02             	sar    $0x2,%edx
  8010b7:	89 c8                	mov    %ecx,%eax
  8010b9:	c1 f8 1f             	sar    $0x1f,%eax
  8010bc:	29 c2                	sub    %eax,%edx
  8010be:	89 d0                	mov    %edx,%eax
  8010c0:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8010c3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8010c7:	75 bb                	jne    801084 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8010c9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8010d0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010d3:	48                   	dec    %eax
  8010d4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8010d7:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8010db:	74 3d                	je     80111a <ltostr+0xc3>
		start = 1 ;
  8010dd:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8010e4:	eb 34                	jmp    80111a <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8010e6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ec:	01 d0                	add    %edx,%eax
  8010ee:	8a 00                	mov    (%eax),%al
  8010f0:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8010f3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010f9:	01 c2                	add    %eax,%edx
  8010fb:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8010fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  801101:	01 c8                	add    %ecx,%eax
  801103:	8a 00                	mov    (%eax),%al
  801105:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801107:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80110a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110d:	01 c2                	add    %eax,%edx
  80110f:	8a 45 eb             	mov    -0x15(%ebp),%al
  801112:	88 02                	mov    %al,(%edx)
		start++ ;
  801114:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801117:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80111a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80111d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801120:	7c c4                	jl     8010e6 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801122:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801125:	8b 45 0c             	mov    0xc(%ebp),%eax
  801128:	01 d0                	add    %edx,%eax
  80112a:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80112d:	90                   	nop
  80112e:	c9                   	leave  
  80112f:	c3                   	ret    

00801130 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801130:	55                   	push   %ebp
  801131:	89 e5                	mov    %esp,%ebp
  801133:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801136:	ff 75 08             	pushl  0x8(%ebp)
  801139:	e8 c4 f9 ff ff       	call   800b02 <strlen>
  80113e:	83 c4 04             	add    $0x4,%esp
  801141:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801144:	ff 75 0c             	pushl  0xc(%ebp)
  801147:	e8 b6 f9 ff ff       	call   800b02 <strlen>
  80114c:	83 c4 04             	add    $0x4,%esp
  80114f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801152:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801159:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801160:	eb 17                	jmp    801179 <strcconcat+0x49>
		final[s] = str1[s] ;
  801162:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801165:	8b 45 10             	mov    0x10(%ebp),%eax
  801168:	01 c2                	add    %eax,%edx
  80116a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80116d:	8b 45 08             	mov    0x8(%ebp),%eax
  801170:	01 c8                	add    %ecx,%eax
  801172:	8a 00                	mov    (%eax),%al
  801174:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801176:	ff 45 fc             	incl   -0x4(%ebp)
  801179:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80117c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80117f:	7c e1                	jl     801162 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801181:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801188:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80118f:	eb 1f                	jmp    8011b0 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801191:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801194:	8d 50 01             	lea    0x1(%eax),%edx
  801197:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80119a:	89 c2                	mov    %eax,%edx
  80119c:	8b 45 10             	mov    0x10(%ebp),%eax
  80119f:	01 c2                	add    %eax,%edx
  8011a1:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8011a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a7:	01 c8                	add    %ecx,%eax
  8011a9:	8a 00                	mov    (%eax),%al
  8011ab:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8011ad:	ff 45 f8             	incl   -0x8(%ebp)
  8011b0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011b3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8011b6:	7c d9                	jl     801191 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8011b8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8011be:	01 d0                	add    %edx,%eax
  8011c0:	c6 00 00             	movb   $0x0,(%eax)
}
  8011c3:	90                   	nop
  8011c4:	c9                   	leave  
  8011c5:	c3                   	ret    

008011c6 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8011c6:	55                   	push   %ebp
  8011c7:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8011c9:	8b 45 14             	mov    0x14(%ebp),%eax
  8011cc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8011d2:	8b 45 14             	mov    0x14(%ebp),%eax
  8011d5:	8b 00                	mov    (%eax),%eax
  8011d7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011de:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e1:	01 d0                	add    %edx,%eax
  8011e3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011e9:	eb 0c                	jmp    8011f7 <strsplit+0x31>
			*string++ = 0;
  8011eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ee:	8d 50 01             	lea    0x1(%eax),%edx
  8011f1:	89 55 08             	mov    %edx,0x8(%ebp)
  8011f4:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fa:	8a 00                	mov    (%eax),%al
  8011fc:	84 c0                	test   %al,%al
  8011fe:	74 18                	je     801218 <strsplit+0x52>
  801200:	8b 45 08             	mov    0x8(%ebp),%eax
  801203:	8a 00                	mov    (%eax),%al
  801205:	0f be c0             	movsbl %al,%eax
  801208:	50                   	push   %eax
  801209:	ff 75 0c             	pushl  0xc(%ebp)
  80120c:	e8 83 fa ff ff       	call   800c94 <strchr>
  801211:	83 c4 08             	add    $0x8,%esp
  801214:	85 c0                	test   %eax,%eax
  801216:	75 d3                	jne    8011eb <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801218:	8b 45 08             	mov    0x8(%ebp),%eax
  80121b:	8a 00                	mov    (%eax),%al
  80121d:	84 c0                	test   %al,%al
  80121f:	74 5a                	je     80127b <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801221:	8b 45 14             	mov    0x14(%ebp),%eax
  801224:	8b 00                	mov    (%eax),%eax
  801226:	83 f8 0f             	cmp    $0xf,%eax
  801229:	75 07                	jne    801232 <strsplit+0x6c>
		{
			return 0;
  80122b:	b8 00 00 00 00       	mov    $0x0,%eax
  801230:	eb 66                	jmp    801298 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801232:	8b 45 14             	mov    0x14(%ebp),%eax
  801235:	8b 00                	mov    (%eax),%eax
  801237:	8d 48 01             	lea    0x1(%eax),%ecx
  80123a:	8b 55 14             	mov    0x14(%ebp),%edx
  80123d:	89 0a                	mov    %ecx,(%edx)
  80123f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801246:	8b 45 10             	mov    0x10(%ebp),%eax
  801249:	01 c2                	add    %eax,%edx
  80124b:	8b 45 08             	mov    0x8(%ebp),%eax
  80124e:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801250:	eb 03                	jmp    801255 <strsplit+0x8f>
			string++;
  801252:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801255:	8b 45 08             	mov    0x8(%ebp),%eax
  801258:	8a 00                	mov    (%eax),%al
  80125a:	84 c0                	test   %al,%al
  80125c:	74 8b                	je     8011e9 <strsplit+0x23>
  80125e:	8b 45 08             	mov    0x8(%ebp),%eax
  801261:	8a 00                	mov    (%eax),%al
  801263:	0f be c0             	movsbl %al,%eax
  801266:	50                   	push   %eax
  801267:	ff 75 0c             	pushl  0xc(%ebp)
  80126a:	e8 25 fa ff ff       	call   800c94 <strchr>
  80126f:	83 c4 08             	add    $0x8,%esp
  801272:	85 c0                	test   %eax,%eax
  801274:	74 dc                	je     801252 <strsplit+0x8c>
			string++;
	}
  801276:	e9 6e ff ff ff       	jmp    8011e9 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80127b:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80127c:	8b 45 14             	mov    0x14(%ebp),%eax
  80127f:	8b 00                	mov    (%eax),%eax
  801281:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801288:	8b 45 10             	mov    0x10(%ebp),%eax
  80128b:	01 d0                	add    %edx,%eax
  80128d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801293:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801298:	c9                   	leave  
  801299:	c3                   	ret    

0080129a <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80129a:	55                   	push   %ebp
  80129b:	89 e5                	mov    %esp,%ebp
  80129d:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8012a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8012a6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012ad:	eb 4a                	jmp    8012f9 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8012af:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b5:	01 c2                	add    %eax,%edx
  8012b7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012bd:	01 c8                	add    %ecx,%eax
  8012bf:	8a 00                	mov    (%eax),%al
  8012c1:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8012c3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c9:	01 d0                	add    %edx,%eax
  8012cb:	8a 00                	mov    (%eax),%al
  8012cd:	3c 40                	cmp    $0x40,%al
  8012cf:	7e 25                	jle    8012f6 <str2lower+0x5c>
  8012d1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d7:	01 d0                	add    %edx,%eax
  8012d9:	8a 00                	mov    (%eax),%al
  8012db:	3c 5a                	cmp    $0x5a,%al
  8012dd:	7f 17                	jg     8012f6 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8012df:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e5:	01 d0                	add    %edx,%eax
  8012e7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012ea:	8b 55 08             	mov    0x8(%ebp),%edx
  8012ed:	01 ca                	add    %ecx,%edx
  8012ef:	8a 12                	mov    (%edx),%dl
  8012f1:	83 c2 20             	add    $0x20,%edx
  8012f4:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8012f6:	ff 45 fc             	incl   -0x4(%ebp)
  8012f9:	ff 75 0c             	pushl  0xc(%ebp)
  8012fc:	e8 01 f8 ff ff       	call   800b02 <strlen>
  801301:	83 c4 04             	add    $0x4,%esp
  801304:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801307:	7f a6                	jg     8012af <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801309:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80130c:	c9                   	leave  
  80130d:	c3                   	ret    

0080130e <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80130e:	55                   	push   %ebp
  80130f:	89 e5                	mov    %esp,%ebp
  801311:	57                   	push   %edi
  801312:	56                   	push   %esi
  801313:	53                   	push   %ebx
  801314:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801317:	8b 45 08             	mov    0x8(%ebp),%eax
  80131a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80131d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801320:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801323:	8b 7d 18             	mov    0x18(%ebp),%edi
  801326:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801329:	cd 30                	int    $0x30
  80132b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80132e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801331:	83 c4 10             	add    $0x10,%esp
  801334:	5b                   	pop    %ebx
  801335:	5e                   	pop    %esi
  801336:	5f                   	pop    %edi
  801337:	5d                   	pop    %ebp
  801338:	c3                   	ret    

00801339 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801339:	55                   	push   %ebp
  80133a:	89 e5                	mov    %esp,%ebp
  80133c:	83 ec 04             	sub    $0x4,%esp
  80133f:	8b 45 10             	mov    0x10(%ebp),%eax
  801342:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801345:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801348:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80134c:	8b 45 08             	mov    0x8(%ebp),%eax
  80134f:	6a 00                	push   $0x0
  801351:	51                   	push   %ecx
  801352:	52                   	push   %edx
  801353:	ff 75 0c             	pushl  0xc(%ebp)
  801356:	50                   	push   %eax
  801357:	6a 00                	push   $0x0
  801359:	e8 b0 ff ff ff       	call   80130e <syscall>
  80135e:	83 c4 18             	add    $0x18,%esp
}
  801361:	90                   	nop
  801362:	c9                   	leave  
  801363:	c3                   	ret    

00801364 <sys_cgetc>:

int
sys_cgetc(void)
{
  801364:	55                   	push   %ebp
  801365:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801367:	6a 00                	push   $0x0
  801369:	6a 00                	push   $0x0
  80136b:	6a 00                	push   $0x0
  80136d:	6a 00                	push   $0x0
  80136f:	6a 00                	push   $0x0
  801371:	6a 02                	push   $0x2
  801373:	e8 96 ff ff ff       	call   80130e <syscall>
  801378:	83 c4 18             	add    $0x18,%esp
}
  80137b:	c9                   	leave  
  80137c:	c3                   	ret    

0080137d <sys_lock_cons>:

void sys_lock_cons(void)
{
  80137d:	55                   	push   %ebp
  80137e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801380:	6a 00                	push   $0x0
  801382:	6a 00                	push   $0x0
  801384:	6a 00                	push   $0x0
  801386:	6a 00                	push   $0x0
  801388:	6a 00                	push   $0x0
  80138a:	6a 03                	push   $0x3
  80138c:	e8 7d ff ff ff       	call   80130e <syscall>
  801391:	83 c4 18             	add    $0x18,%esp
}
  801394:	90                   	nop
  801395:	c9                   	leave  
  801396:	c3                   	ret    

00801397 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801397:	55                   	push   %ebp
  801398:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80139a:	6a 00                	push   $0x0
  80139c:	6a 00                	push   $0x0
  80139e:	6a 00                	push   $0x0
  8013a0:	6a 00                	push   $0x0
  8013a2:	6a 00                	push   $0x0
  8013a4:	6a 04                	push   $0x4
  8013a6:	e8 63 ff ff ff       	call   80130e <syscall>
  8013ab:	83 c4 18             	add    $0x18,%esp
}
  8013ae:	90                   	nop
  8013af:	c9                   	leave  
  8013b0:	c3                   	ret    

008013b1 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8013b1:	55                   	push   %ebp
  8013b2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8013b4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ba:	6a 00                	push   $0x0
  8013bc:	6a 00                	push   $0x0
  8013be:	6a 00                	push   $0x0
  8013c0:	52                   	push   %edx
  8013c1:	50                   	push   %eax
  8013c2:	6a 08                	push   $0x8
  8013c4:	e8 45 ff ff ff       	call   80130e <syscall>
  8013c9:	83 c4 18             	add    $0x18,%esp
}
  8013cc:	c9                   	leave  
  8013cd:	c3                   	ret    

008013ce <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8013ce:	55                   	push   %ebp
  8013cf:	89 e5                	mov    %esp,%ebp
  8013d1:	56                   	push   %esi
  8013d2:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8013d3:	8b 75 18             	mov    0x18(%ebp),%esi
  8013d6:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8013d9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8013dc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013df:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e2:	56                   	push   %esi
  8013e3:	53                   	push   %ebx
  8013e4:	51                   	push   %ecx
  8013e5:	52                   	push   %edx
  8013e6:	50                   	push   %eax
  8013e7:	6a 09                	push   $0x9
  8013e9:	e8 20 ff ff ff       	call   80130e <syscall>
  8013ee:	83 c4 18             	add    $0x18,%esp
}
  8013f1:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8013f4:	5b                   	pop    %ebx
  8013f5:	5e                   	pop    %esi
  8013f6:	5d                   	pop    %ebp
  8013f7:	c3                   	ret    

008013f8 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8013f8:	55                   	push   %ebp
  8013f9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8013fb:	6a 00                	push   $0x0
  8013fd:	6a 00                	push   $0x0
  8013ff:	6a 00                	push   $0x0
  801401:	6a 00                	push   $0x0
  801403:	ff 75 08             	pushl  0x8(%ebp)
  801406:	6a 0a                	push   $0xa
  801408:	e8 01 ff ff ff       	call   80130e <syscall>
  80140d:	83 c4 18             	add    $0x18,%esp
}
  801410:	c9                   	leave  
  801411:	c3                   	ret    

00801412 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801412:	55                   	push   %ebp
  801413:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801415:	6a 00                	push   $0x0
  801417:	6a 00                	push   $0x0
  801419:	6a 00                	push   $0x0
  80141b:	ff 75 0c             	pushl  0xc(%ebp)
  80141e:	ff 75 08             	pushl  0x8(%ebp)
  801421:	6a 0b                	push   $0xb
  801423:	e8 e6 fe ff ff       	call   80130e <syscall>
  801428:	83 c4 18             	add    $0x18,%esp
}
  80142b:	c9                   	leave  
  80142c:	c3                   	ret    

0080142d <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80142d:	55                   	push   %ebp
  80142e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801430:	6a 00                	push   $0x0
  801432:	6a 00                	push   $0x0
  801434:	6a 00                	push   $0x0
  801436:	6a 00                	push   $0x0
  801438:	6a 00                	push   $0x0
  80143a:	6a 0c                	push   $0xc
  80143c:	e8 cd fe ff ff       	call   80130e <syscall>
  801441:	83 c4 18             	add    $0x18,%esp
}
  801444:	c9                   	leave  
  801445:	c3                   	ret    

00801446 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801446:	55                   	push   %ebp
  801447:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801449:	6a 00                	push   $0x0
  80144b:	6a 00                	push   $0x0
  80144d:	6a 00                	push   $0x0
  80144f:	6a 00                	push   $0x0
  801451:	6a 00                	push   $0x0
  801453:	6a 0d                	push   $0xd
  801455:	e8 b4 fe ff ff       	call   80130e <syscall>
  80145a:	83 c4 18             	add    $0x18,%esp
}
  80145d:	c9                   	leave  
  80145e:	c3                   	ret    

0080145f <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80145f:	55                   	push   %ebp
  801460:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801462:	6a 00                	push   $0x0
  801464:	6a 00                	push   $0x0
  801466:	6a 00                	push   $0x0
  801468:	6a 00                	push   $0x0
  80146a:	6a 00                	push   $0x0
  80146c:	6a 0e                	push   $0xe
  80146e:	e8 9b fe ff ff       	call   80130e <syscall>
  801473:	83 c4 18             	add    $0x18,%esp
}
  801476:	c9                   	leave  
  801477:	c3                   	ret    

00801478 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801478:	55                   	push   %ebp
  801479:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80147b:	6a 00                	push   $0x0
  80147d:	6a 00                	push   $0x0
  80147f:	6a 00                	push   $0x0
  801481:	6a 00                	push   $0x0
  801483:	6a 00                	push   $0x0
  801485:	6a 0f                	push   $0xf
  801487:	e8 82 fe ff ff       	call   80130e <syscall>
  80148c:	83 c4 18             	add    $0x18,%esp
}
  80148f:	c9                   	leave  
  801490:	c3                   	ret    

00801491 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801491:	55                   	push   %ebp
  801492:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801494:	6a 00                	push   $0x0
  801496:	6a 00                	push   $0x0
  801498:	6a 00                	push   $0x0
  80149a:	6a 00                	push   $0x0
  80149c:	ff 75 08             	pushl  0x8(%ebp)
  80149f:	6a 10                	push   $0x10
  8014a1:	e8 68 fe ff ff       	call   80130e <syscall>
  8014a6:	83 c4 18             	add    $0x18,%esp
}
  8014a9:	c9                   	leave  
  8014aa:	c3                   	ret    

008014ab <sys_scarce_memory>:

void sys_scarce_memory()
{
  8014ab:	55                   	push   %ebp
  8014ac:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8014ae:	6a 00                	push   $0x0
  8014b0:	6a 00                	push   $0x0
  8014b2:	6a 00                	push   $0x0
  8014b4:	6a 00                	push   $0x0
  8014b6:	6a 00                	push   $0x0
  8014b8:	6a 11                	push   $0x11
  8014ba:	e8 4f fe ff ff       	call   80130e <syscall>
  8014bf:	83 c4 18             	add    $0x18,%esp
}
  8014c2:	90                   	nop
  8014c3:	c9                   	leave  
  8014c4:	c3                   	ret    

008014c5 <sys_cputc>:

void
sys_cputc(const char c)
{
  8014c5:	55                   	push   %ebp
  8014c6:	89 e5                	mov    %esp,%ebp
  8014c8:	83 ec 04             	sub    $0x4,%esp
  8014cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ce:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8014d1:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8014d5:	6a 00                	push   $0x0
  8014d7:	6a 00                	push   $0x0
  8014d9:	6a 00                	push   $0x0
  8014db:	6a 00                	push   $0x0
  8014dd:	50                   	push   %eax
  8014de:	6a 01                	push   $0x1
  8014e0:	e8 29 fe ff ff       	call   80130e <syscall>
  8014e5:	83 c4 18             	add    $0x18,%esp
}
  8014e8:	90                   	nop
  8014e9:	c9                   	leave  
  8014ea:	c3                   	ret    

008014eb <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8014eb:	55                   	push   %ebp
  8014ec:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8014ee:	6a 00                	push   $0x0
  8014f0:	6a 00                	push   $0x0
  8014f2:	6a 00                	push   $0x0
  8014f4:	6a 00                	push   $0x0
  8014f6:	6a 00                	push   $0x0
  8014f8:	6a 14                	push   $0x14
  8014fa:	e8 0f fe ff ff       	call   80130e <syscall>
  8014ff:	83 c4 18             	add    $0x18,%esp
}
  801502:	90                   	nop
  801503:	c9                   	leave  
  801504:	c3                   	ret    

00801505 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801505:	55                   	push   %ebp
  801506:	89 e5                	mov    %esp,%ebp
  801508:	83 ec 04             	sub    $0x4,%esp
  80150b:	8b 45 10             	mov    0x10(%ebp),%eax
  80150e:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801511:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801514:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801518:	8b 45 08             	mov    0x8(%ebp),%eax
  80151b:	6a 00                	push   $0x0
  80151d:	51                   	push   %ecx
  80151e:	52                   	push   %edx
  80151f:	ff 75 0c             	pushl  0xc(%ebp)
  801522:	50                   	push   %eax
  801523:	6a 15                	push   $0x15
  801525:	e8 e4 fd ff ff       	call   80130e <syscall>
  80152a:	83 c4 18             	add    $0x18,%esp
}
  80152d:	c9                   	leave  
  80152e:	c3                   	ret    

0080152f <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80152f:	55                   	push   %ebp
  801530:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801532:	8b 55 10             	mov    0x10(%ebp),%edx
  801535:	8b 45 0c             	mov    0xc(%ebp),%eax
  801538:	6a 00                	push   $0x0
  80153a:	6a 00                	push   $0x0
  80153c:	52                   	push   %edx
  80153d:	50                   	push   %eax
  80153e:	ff 75 08             	pushl  0x8(%ebp)
  801541:	6a 16                	push   $0x16
  801543:	e8 c6 fd ff ff       	call   80130e <syscall>
  801548:	83 c4 18             	add    $0x18,%esp
}
  80154b:	c9                   	leave  
  80154c:	c3                   	ret    

0080154d <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80154d:	55                   	push   %ebp
  80154e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801550:	8b 55 0c             	mov    0xc(%ebp),%edx
  801553:	8b 45 08             	mov    0x8(%ebp),%eax
  801556:	6a 00                	push   $0x0
  801558:	6a 00                	push   $0x0
  80155a:	6a 00                	push   $0x0
  80155c:	52                   	push   %edx
  80155d:	50                   	push   %eax
  80155e:	6a 17                	push   $0x17
  801560:	e8 a9 fd ff ff       	call   80130e <syscall>
  801565:	83 c4 18             	add    $0x18,%esp
}
  801568:	c9                   	leave  
  801569:	c3                   	ret    

0080156a <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80156a:	55                   	push   %ebp
  80156b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80156d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801570:	8b 45 08             	mov    0x8(%ebp),%eax
  801573:	6a 00                	push   $0x0
  801575:	6a 00                	push   $0x0
  801577:	6a 00                	push   $0x0
  801579:	52                   	push   %edx
  80157a:	50                   	push   %eax
  80157b:	6a 18                	push   $0x18
  80157d:	e8 8c fd ff ff       	call   80130e <syscall>
  801582:	83 c4 18             	add    $0x18,%esp
}
  801585:	c9                   	leave  
  801586:	c3                   	ret    

00801587 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801587:	55                   	push   %ebp
  801588:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80158a:	8b 45 08             	mov    0x8(%ebp),%eax
  80158d:	6a 00                	push   $0x0
  80158f:	ff 75 14             	pushl  0x14(%ebp)
  801592:	ff 75 10             	pushl  0x10(%ebp)
  801595:	ff 75 0c             	pushl  0xc(%ebp)
  801598:	50                   	push   %eax
  801599:	6a 19                	push   $0x19
  80159b:	e8 6e fd ff ff       	call   80130e <syscall>
  8015a0:	83 c4 18             	add    $0x18,%esp
}
  8015a3:	c9                   	leave  
  8015a4:	c3                   	ret    

008015a5 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8015a5:	55                   	push   %ebp
  8015a6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8015a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ab:	6a 00                	push   $0x0
  8015ad:	6a 00                	push   $0x0
  8015af:	6a 00                	push   $0x0
  8015b1:	6a 00                	push   $0x0
  8015b3:	50                   	push   %eax
  8015b4:	6a 1a                	push   $0x1a
  8015b6:	e8 53 fd ff ff       	call   80130e <syscall>
  8015bb:	83 c4 18             	add    $0x18,%esp
}
  8015be:	90                   	nop
  8015bf:	c9                   	leave  
  8015c0:	c3                   	ret    

008015c1 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8015c1:	55                   	push   %ebp
  8015c2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8015c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c7:	6a 00                	push   $0x0
  8015c9:	6a 00                	push   $0x0
  8015cb:	6a 00                	push   $0x0
  8015cd:	6a 00                	push   $0x0
  8015cf:	50                   	push   %eax
  8015d0:	6a 1b                	push   $0x1b
  8015d2:	e8 37 fd ff ff       	call   80130e <syscall>
  8015d7:	83 c4 18             	add    $0x18,%esp
}
  8015da:	c9                   	leave  
  8015db:	c3                   	ret    

008015dc <sys_getenvid>:

int32 sys_getenvid(void)
{
  8015dc:	55                   	push   %ebp
  8015dd:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8015df:	6a 00                	push   $0x0
  8015e1:	6a 00                	push   $0x0
  8015e3:	6a 00                	push   $0x0
  8015e5:	6a 00                	push   $0x0
  8015e7:	6a 00                	push   $0x0
  8015e9:	6a 05                	push   $0x5
  8015eb:	e8 1e fd ff ff       	call   80130e <syscall>
  8015f0:	83 c4 18             	add    $0x18,%esp
}
  8015f3:	c9                   	leave  
  8015f4:	c3                   	ret    

008015f5 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8015f5:	55                   	push   %ebp
  8015f6:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8015f8:	6a 00                	push   $0x0
  8015fa:	6a 00                	push   $0x0
  8015fc:	6a 00                	push   $0x0
  8015fe:	6a 00                	push   $0x0
  801600:	6a 00                	push   $0x0
  801602:	6a 06                	push   $0x6
  801604:	e8 05 fd ff ff       	call   80130e <syscall>
  801609:	83 c4 18             	add    $0x18,%esp
}
  80160c:	c9                   	leave  
  80160d:	c3                   	ret    

0080160e <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80160e:	55                   	push   %ebp
  80160f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801611:	6a 00                	push   $0x0
  801613:	6a 00                	push   $0x0
  801615:	6a 00                	push   $0x0
  801617:	6a 00                	push   $0x0
  801619:	6a 00                	push   $0x0
  80161b:	6a 07                	push   $0x7
  80161d:	e8 ec fc ff ff       	call   80130e <syscall>
  801622:	83 c4 18             	add    $0x18,%esp
}
  801625:	c9                   	leave  
  801626:	c3                   	ret    

00801627 <sys_exit_env>:


void sys_exit_env(void)
{
  801627:	55                   	push   %ebp
  801628:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80162a:	6a 00                	push   $0x0
  80162c:	6a 00                	push   $0x0
  80162e:	6a 00                	push   $0x0
  801630:	6a 00                	push   $0x0
  801632:	6a 00                	push   $0x0
  801634:	6a 1c                	push   $0x1c
  801636:	e8 d3 fc ff ff       	call   80130e <syscall>
  80163b:	83 c4 18             	add    $0x18,%esp
}
  80163e:	90                   	nop
  80163f:	c9                   	leave  
  801640:	c3                   	ret    

00801641 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801641:	55                   	push   %ebp
  801642:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801644:	6a 00                	push   $0x0
  801646:	6a 00                	push   $0x0
  801648:	ff 75 10             	pushl  0x10(%ebp)
  80164b:	ff 75 0c             	pushl  0xc(%ebp)
  80164e:	ff 75 08             	pushl  0x8(%ebp)
  801651:	6a 13                	push   $0x13
  801653:	e8 b6 fc ff ff       	call   80130e <syscall>
  801658:	83 c4 18             	add    $0x18,%esp
	return ;
  80165b:	90                   	nop
}
  80165c:	c9                   	leave  
  80165d:	c3                   	ret    

0080165e <sys_rcr2>:
uint32 sys_rcr2()
{
  80165e:	55                   	push   %ebp
  80165f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801661:	6a 00                	push   $0x0
  801663:	6a 00                	push   $0x0
  801665:	6a 00                	push   $0x0
  801667:	6a 00                	push   $0x0
  801669:	6a 00                	push   $0x0
  80166b:	6a 1e                	push   $0x1e
  80166d:	e8 9c fc ff ff       	call   80130e <syscall>
  801672:	83 c4 18             	add    $0x18,%esp
}
  801675:	c9                   	leave  
  801676:	c3                   	ret    

00801677 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801677:	55                   	push   %ebp
  801678:	89 e5                	mov    %esp,%ebp
  80167a:	83 ec 04             	sub    $0x4,%esp
  80167d:	8b 45 08             	mov    0x8(%ebp),%eax
  801680:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801683:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801687:	6a 00                	push   $0x0
  801689:	6a 00                	push   $0x0
  80168b:	6a 00                	push   $0x0
  80168d:	6a 00                	push   $0x0
  80168f:	50                   	push   %eax
  801690:	6a 1f                	push   $0x1f
  801692:	e8 77 fc ff ff       	call   80130e <syscall>
  801697:	83 c4 18             	add    $0x18,%esp
	return ;
  80169a:	90                   	nop
}
  80169b:	c9                   	leave  
  80169c:	c3                   	ret    

0080169d <rsttst>:
void rsttst()
{
  80169d:	55                   	push   %ebp
  80169e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8016a0:	6a 00                	push   $0x0
  8016a2:	6a 00                	push   $0x0
  8016a4:	6a 00                	push   $0x0
  8016a6:	6a 00                	push   $0x0
  8016a8:	6a 00                	push   $0x0
  8016aa:	6a 21                	push   $0x21
  8016ac:	e8 5d fc ff ff       	call   80130e <syscall>
  8016b1:	83 c4 18             	add    $0x18,%esp
	return ;
  8016b4:	90                   	nop
}
  8016b5:	c9                   	leave  
  8016b6:	c3                   	ret    

008016b7 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8016b7:	55                   	push   %ebp
  8016b8:	89 e5                	mov    %esp,%ebp
  8016ba:	83 ec 04             	sub    $0x4,%esp
  8016bd:	8b 45 14             	mov    0x14(%ebp),%eax
  8016c0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8016c3:	8b 55 18             	mov    0x18(%ebp),%edx
  8016c6:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016ca:	52                   	push   %edx
  8016cb:	50                   	push   %eax
  8016cc:	ff 75 10             	pushl  0x10(%ebp)
  8016cf:	ff 75 0c             	pushl  0xc(%ebp)
  8016d2:	ff 75 08             	pushl  0x8(%ebp)
  8016d5:	6a 20                	push   $0x20
  8016d7:	e8 32 fc ff ff       	call   80130e <syscall>
  8016dc:	83 c4 18             	add    $0x18,%esp
	return ;
  8016df:	90                   	nop
}
  8016e0:	c9                   	leave  
  8016e1:	c3                   	ret    

008016e2 <chktst>:
void chktst(uint32 n)
{
  8016e2:	55                   	push   %ebp
  8016e3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8016e5:	6a 00                	push   $0x0
  8016e7:	6a 00                	push   $0x0
  8016e9:	6a 00                	push   $0x0
  8016eb:	6a 00                	push   $0x0
  8016ed:	ff 75 08             	pushl  0x8(%ebp)
  8016f0:	6a 22                	push   $0x22
  8016f2:	e8 17 fc ff ff       	call   80130e <syscall>
  8016f7:	83 c4 18             	add    $0x18,%esp
	return ;
  8016fa:	90                   	nop
}
  8016fb:	c9                   	leave  
  8016fc:	c3                   	ret    

008016fd <inctst>:

void inctst()
{
  8016fd:	55                   	push   %ebp
  8016fe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801700:	6a 00                	push   $0x0
  801702:	6a 00                	push   $0x0
  801704:	6a 00                	push   $0x0
  801706:	6a 00                	push   $0x0
  801708:	6a 00                	push   $0x0
  80170a:	6a 23                	push   $0x23
  80170c:	e8 fd fb ff ff       	call   80130e <syscall>
  801711:	83 c4 18             	add    $0x18,%esp
	return ;
  801714:	90                   	nop
}
  801715:	c9                   	leave  
  801716:	c3                   	ret    

00801717 <gettst>:
uint32 gettst()
{
  801717:	55                   	push   %ebp
  801718:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80171a:	6a 00                	push   $0x0
  80171c:	6a 00                	push   $0x0
  80171e:	6a 00                	push   $0x0
  801720:	6a 00                	push   $0x0
  801722:	6a 00                	push   $0x0
  801724:	6a 24                	push   $0x24
  801726:	e8 e3 fb ff ff       	call   80130e <syscall>
  80172b:	83 c4 18             	add    $0x18,%esp
}
  80172e:	c9                   	leave  
  80172f:	c3                   	ret    

00801730 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801730:	55                   	push   %ebp
  801731:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801733:	6a 00                	push   $0x0
  801735:	6a 00                	push   $0x0
  801737:	6a 00                	push   $0x0
  801739:	6a 00                	push   $0x0
  80173b:	6a 00                	push   $0x0
  80173d:	6a 25                	push   $0x25
  80173f:	e8 ca fb ff ff       	call   80130e <syscall>
  801744:	83 c4 18             	add    $0x18,%esp
  801747:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  80174c:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801751:	c9                   	leave  
  801752:	c3                   	ret    

00801753 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801753:	55                   	push   %ebp
  801754:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801756:	8b 45 08             	mov    0x8(%ebp),%eax
  801759:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80175e:	6a 00                	push   $0x0
  801760:	6a 00                	push   $0x0
  801762:	6a 00                	push   $0x0
  801764:	6a 00                	push   $0x0
  801766:	ff 75 08             	pushl  0x8(%ebp)
  801769:	6a 26                	push   $0x26
  80176b:	e8 9e fb ff ff       	call   80130e <syscall>
  801770:	83 c4 18             	add    $0x18,%esp
	return ;
  801773:	90                   	nop
}
  801774:	c9                   	leave  
  801775:	c3                   	ret    

00801776 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801776:	55                   	push   %ebp
  801777:	89 e5                	mov    %esp,%ebp
  801779:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80177a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80177d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801780:	8b 55 0c             	mov    0xc(%ebp),%edx
  801783:	8b 45 08             	mov    0x8(%ebp),%eax
  801786:	6a 00                	push   $0x0
  801788:	53                   	push   %ebx
  801789:	51                   	push   %ecx
  80178a:	52                   	push   %edx
  80178b:	50                   	push   %eax
  80178c:	6a 27                	push   $0x27
  80178e:	e8 7b fb ff ff       	call   80130e <syscall>
  801793:	83 c4 18             	add    $0x18,%esp
}
  801796:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801799:	c9                   	leave  
  80179a:	c3                   	ret    

0080179b <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80179b:	55                   	push   %ebp
  80179c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80179e:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a4:	6a 00                	push   $0x0
  8017a6:	6a 00                	push   $0x0
  8017a8:	6a 00                	push   $0x0
  8017aa:	52                   	push   %edx
  8017ab:	50                   	push   %eax
  8017ac:	6a 28                	push   $0x28
  8017ae:	e8 5b fb ff ff       	call   80130e <syscall>
  8017b3:	83 c4 18             	add    $0x18,%esp
}
  8017b6:	c9                   	leave  
  8017b7:	c3                   	ret    

008017b8 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8017b8:	55                   	push   %ebp
  8017b9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8017bb:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8017be:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c4:	6a 00                	push   $0x0
  8017c6:	51                   	push   %ecx
  8017c7:	ff 75 10             	pushl  0x10(%ebp)
  8017ca:	52                   	push   %edx
  8017cb:	50                   	push   %eax
  8017cc:	6a 29                	push   $0x29
  8017ce:	e8 3b fb ff ff       	call   80130e <syscall>
  8017d3:	83 c4 18             	add    $0x18,%esp
}
  8017d6:	c9                   	leave  
  8017d7:	c3                   	ret    

008017d8 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8017d8:	55                   	push   %ebp
  8017d9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8017db:	6a 00                	push   $0x0
  8017dd:	6a 00                	push   $0x0
  8017df:	ff 75 10             	pushl  0x10(%ebp)
  8017e2:	ff 75 0c             	pushl  0xc(%ebp)
  8017e5:	ff 75 08             	pushl  0x8(%ebp)
  8017e8:	6a 12                	push   $0x12
  8017ea:	e8 1f fb ff ff       	call   80130e <syscall>
  8017ef:	83 c4 18             	add    $0x18,%esp
	return ;
  8017f2:	90                   	nop
}
  8017f3:	c9                   	leave  
  8017f4:	c3                   	ret    

008017f5 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8017f5:	55                   	push   %ebp
  8017f6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8017f8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8017fe:	6a 00                	push   $0x0
  801800:	6a 00                	push   $0x0
  801802:	6a 00                	push   $0x0
  801804:	52                   	push   %edx
  801805:	50                   	push   %eax
  801806:	6a 2a                	push   $0x2a
  801808:	e8 01 fb ff ff       	call   80130e <syscall>
  80180d:	83 c4 18             	add    $0x18,%esp
	return;
  801810:	90                   	nop
}
  801811:	c9                   	leave  
  801812:	c3                   	ret    

00801813 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801813:	55                   	push   %ebp
  801814:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801816:	6a 00                	push   $0x0
  801818:	6a 00                	push   $0x0
  80181a:	6a 00                	push   $0x0
  80181c:	6a 00                	push   $0x0
  80181e:	6a 00                	push   $0x0
  801820:	6a 2b                	push   $0x2b
  801822:	e8 e7 fa ff ff       	call   80130e <syscall>
  801827:	83 c4 18             	add    $0x18,%esp
}
  80182a:	c9                   	leave  
  80182b:	c3                   	ret    

0080182c <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80182c:	55                   	push   %ebp
  80182d:	89 e5                	mov    %esp,%ebp
  80182f:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801832:	83 ec 04             	sub    $0x4,%esp
  801835:	68 e8 22 80 00       	push   $0x8022e8
  80183a:	68 0a 01 00 00       	push   $0x10a
  80183f:	68 f8 22 80 00       	push   $0x8022f8
  801844:	e8 38 00 00 00       	call   801881 <_panic>

00801849 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801849:	55                   	push   %ebp
  80184a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80184c:	6a 00                	push   $0x0
  80184e:	6a 00                	push   $0x0
  801850:	6a 00                	push   $0x0
  801852:	ff 75 0c             	pushl  0xc(%ebp)
  801855:	ff 75 08             	pushl  0x8(%ebp)
  801858:	6a 33                	push   $0x33
  80185a:	e8 af fa ff ff       	call   80130e <syscall>
  80185f:	83 c4 18             	add    $0x18,%esp
	return;
  801862:	90                   	nop
}
  801863:	c9                   	leave  
  801864:	c3                   	ret    

00801865 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801865:	55                   	push   %ebp
  801866:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801868:	6a 00                	push   $0x0
  80186a:	6a 00                	push   $0x0
  80186c:	6a 00                	push   $0x0
  80186e:	ff 75 0c             	pushl  0xc(%ebp)
  801871:	ff 75 08             	pushl  0x8(%ebp)
  801874:	6a 34                	push   $0x34
  801876:	e8 93 fa ff ff       	call   80130e <syscall>
  80187b:	83 c4 18             	add    $0x18,%esp
	return ;
  80187e:	90                   	nop
}
  80187f:	c9                   	leave  
  801880:	c3                   	ret    

00801881 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801881:	55                   	push   %ebp
  801882:	89 e5                	mov    %esp,%ebp
  801884:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801887:	8d 45 10             	lea    0x10(%ebp),%eax
  80188a:	83 c0 04             	add    $0x4,%eax
  80188d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801890:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801895:	85 c0                	test   %eax,%eax
  801897:	74 16                	je     8018af <_panic+0x2e>
		cprintf("%s: ", argv0);
  801899:	a1 2c 31 80 00       	mov    0x80312c,%eax
  80189e:	83 ec 08             	sub    $0x8,%esp
  8018a1:	50                   	push   %eax
  8018a2:	68 08 23 80 00       	push   $0x802308
  8018a7:	e8 7d eb ff ff       	call   800429 <cprintf>
  8018ac:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8018af:	a1 04 30 80 00       	mov    0x803004,%eax
  8018b4:	83 ec 0c             	sub    $0xc,%esp
  8018b7:	ff 75 0c             	pushl  0xc(%ebp)
  8018ba:	ff 75 08             	pushl  0x8(%ebp)
  8018bd:	50                   	push   %eax
  8018be:	68 10 23 80 00       	push   $0x802310
  8018c3:	6a 74                	push   $0x74
  8018c5:	e8 8c eb ff ff       	call   800456 <cprintf_colored>
  8018ca:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8018cd:	8b 45 10             	mov    0x10(%ebp),%eax
  8018d0:	83 ec 08             	sub    $0x8,%esp
  8018d3:	ff 75 f4             	pushl  -0xc(%ebp)
  8018d6:	50                   	push   %eax
  8018d7:	e8 de ea ff ff       	call   8003ba <vcprintf>
  8018dc:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8018df:	83 ec 08             	sub    $0x8,%esp
  8018e2:	6a 00                	push   $0x0
  8018e4:	68 38 23 80 00       	push   $0x802338
  8018e9:	e8 cc ea ff ff       	call   8003ba <vcprintf>
  8018ee:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8018f1:	e8 45 ea ff ff       	call   80033b <exit>

	// should not return here
	while (1) ;
  8018f6:	eb fe                	jmp    8018f6 <_panic+0x75>

008018f8 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8018f8:	55                   	push   %ebp
  8018f9:	89 e5                	mov    %esp,%ebp
  8018fb:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8018fe:	a1 20 30 80 00       	mov    0x803020,%eax
  801903:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801909:	8b 45 0c             	mov    0xc(%ebp),%eax
  80190c:	39 c2                	cmp    %eax,%edx
  80190e:	74 14                	je     801924 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801910:	83 ec 04             	sub    $0x4,%esp
  801913:	68 3c 23 80 00       	push   $0x80233c
  801918:	6a 26                	push   $0x26
  80191a:	68 88 23 80 00       	push   $0x802388
  80191f:	e8 5d ff ff ff       	call   801881 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801924:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80192b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801932:	e9 c5 00 00 00       	jmp    8019fc <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801937:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80193a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801941:	8b 45 08             	mov    0x8(%ebp),%eax
  801944:	01 d0                	add    %edx,%eax
  801946:	8b 00                	mov    (%eax),%eax
  801948:	85 c0                	test   %eax,%eax
  80194a:	75 08                	jne    801954 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80194c:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80194f:	e9 a5 00 00 00       	jmp    8019f9 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801954:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80195b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801962:	eb 69                	jmp    8019cd <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801964:	a1 20 30 80 00       	mov    0x803020,%eax
  801969:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80196f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801972:	89 d0                	mov    %edx,%eax
  801974:	01 c0                	add    %eax,%eax
  801976:	01 d0                	add    %edx,%eax
  801978:	c1 e0 03             	shl    $0x3,%eax
  80197b:	01 c8                	add    %ecx,%eax
  80197d:	8a 40 04             	mov    0x4(%eax),%al
  801980:	84 c0                	test   %al,%al
  801982:	75 46                	jne    8019ca <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801984:	a1 20 30 80 00       	mov    0x803020,%eax
  801989:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80198f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801992:	89 d0                	mov    %edx,%eax
  801994:	01 c0                	add    %eax,%eax
  801996:	01 d0                	add    %edx,%eax
  801998:	c1 e0 03             	shl    $0x3,%eax
  80199b:	01 c8                	add    %ecx,%eax
  80199d:	8b 00                	mov    (%eax),%eax
  80199f:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8019a2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8019a5:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8019aa:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8019ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019af:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8019b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b9:	01 c8                	add    %ecx,%eax
  8019bb:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8019bd:	39 c2                	cmp    %eax,%edx
  8019bf:	75 09                	jne    8019ca <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8019c1:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8019c8:	eb 15                	jmp    8019df <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019ca:	ff 45 e8             	incl   -0x18(%ebp)
  8019cd:	a1 20 30 80 00       	mov    0x803020,%eax
  8019d2:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8019d8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019db:	39 c2                	cmp    %eax,%edx
  8019dd:	77 85                	ja     801964 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8019df:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8019e3:	75 14                	jne    8019f9 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8019e5:	83 ec 04             	sub    $0x4,%esp
  8019e8:	68 94 23 80 00       	push   $0x802394
  8019ed:	6a 3a                	push   $0x3a
  8019ef:	68 88 23 80 00       	push   $0x802388
  8019f4:	e8 88 fe ff ff       	call   801881 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8019f9:	ff 45 f0             	incl   -0x10(%ebp)
  8019fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019ff:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801a02:	0f 8c 2f ff ff ff    	jl     801937 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801a08:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a0f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801a16:	eb 26                	jmp    801a3e <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801a18:	a1 20 30 80 00       	mov    0x803020,%eax
  801a1d:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801a23:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a26:	89 d0                	mov    %edx,%eax
  801a28:	01 c0                	add    %eax,%eax
  801a2a:	01 d0                	add    %edx,%eax
  801a2c:	c1 e0 03             	shl    $0x3,%eax
  801a2f:	01 c8                	add    %ecx,%eax
  801a31:	8a 40 04             	mov    0x4(%eax),%al
  801a34:	3c 01                	cmp    $0x1,%al
  801a36:	75 03                	jne    801a3b <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801a38:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a3b:	ff 45 e0             	incl   -0x20(%ebp)
  801a3e:	a1 20 30 80 00       	mov    0x803020,%eax
  801a43:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801a49:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a4c:	39 c2                	cmp    %eax,%edx
  801a4e:	77 c8                	ja     801a18 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801a50:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a53:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a56:	74 14                	je     801a6c <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801a58:	83 ec 04             	sub    $0x4,%esp
  801a5b:	68 e8 23 80 00       	push   $0x8023e8
  801a60:	6a 44                	push   $0x44
  801a62:	68 88 23 80 00       	push   $0x802388
  801a67:	e8 15 fe ff ff       	call   801881 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801a6c:	90                   	nop
  801a6d:	c9                   	leave  
  801a6e:	c3                   	ret    
  801a6f:	90                   	nop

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
