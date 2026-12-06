
obj/user/tst_page_replacement_alloc:     file format elf32-i386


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
  800031:	e8 47 01 00 00       	call   80017d <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
		} ;

extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	53                   	push   %ebx
  80003c:	83 ec 24             	sub    $0x24,%esp
	printStats = 0;
  80003f:	c7 05 4c 30 80 00 00 	movl   $0x0,0x80304c
  800046:	00 00 00 
	//("STEP 0: checking Initial WS entries ...\n");
	bool found ;

#if USE_KHEAP
	{
		found = sys_check_WS_list(expectedInitialVAs, 11, 0x800000, 1);
  800049:	6a 01                	push   $0x1
  80004b:	68 00 00 80 00       	push   $0x800000
  800050:	6a 0b                	push   $0xb
  800052:	68 20 30 80 00       	push   $0x803020
  800057:	e8 fa 19 00 00       	call   801a56 <sys_check_WS_list>
  80005c:	83 c4 10             	add    $0x10,%esp
  80005f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (found != 1) panic("InitialWSError2: INITIAL PAGE WS entry checking failed! Review size of the WS!!\n*****IF CORRECT, CHECK THE ISSUE WITH THE STAFF*****");
  800062:	83 7d ec 01          	cmpl   $0x1,-0x14(%ebp)
  800066:	74 14                	je     80007c <_main+0x44>
  800068:	83 ec 04             	sub    $0x4,%esp
  80006b:	68 a0 1d 80 00       	push   $0x801da0
  800070:	6a 1e                	push   $0x1e
  800072:	68 28 1e 80 00       	push   $0x801e28
  800077:	e8 7d 03 00 00       	call   8003f9 <_panic>
	}
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif

	int freePages = sys_calculate_free_frames();
  80007c:	e8 4a 16 00 00       	call   8016cb <sys_calculate_free_frames>
  800081:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages();
  800084:	e8 8d 16 00 00       	call   801716 <sys_pf_calculate_allocated_pages>
  800089:	89 45 e4             	mov    %eax,-0x1c(%ebp)

	//Writing (Modified)
	__arr__[PAGE_SIZE*10-1] = 'a' ;
  80008c:	c6 05 9f d0 80 00 61 	movb   $0x61,0x80d09f

	//Reading (Not Modified)
	char garbage1 = __arr__[PAGE_SIZE*11-1] ;
  800093:	a0 9f e0 80 00       	mov    0x80e09f,%al
  800098:	88 45 e3             	mov    %al,-0x1d(%ebp)
	char garbage2 = __arr__[PAGE_SIZE*12-1] ;
  80009b:	a0 9f f0 80 00       	mov    0x80f09f,%al
  8000a0:	88 45 e2             	mov    %al,-0x1e(%ebp)
	char garbage4,garbage5;

	//Writing (Modified)
	int i ;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  8000a3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8000aa:	eb 4a                	jmp    8000f6 <_main+0xbe>
	{
		__arr__[i] = -1 ;
  8000ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000af:	05 a0 30 80 00       	add    $0x8030a0,%eax
  8000b4:	c6 00 ff             	movb   $0xff,(%eax)
		/*2016: this BUGGY line is REMOVED el7! it overwrites the KERNEL CODE :( !!!*/
		//*__ptr__ = *__ptr2__ ;
		/*==========================================================================*/
		//always use pages at 0x801000 and 0x804000
		garbage4 = *__ptr__ + garbage5;
  8000b7:	a1 00 30 80 00       	mov    0x803000,%eax
  8000bc:	8a 00                	mov    (%eax),%al
  8000be:	88 c2                	mov    %al,%dl
  8000c0:	8a 45 f7             	mov    -0x9(%ebp),%al
  8000c3:	01 d0                	add    %edx,%eax
  8000c5:	88 45 e1             	mov    %al,-0x1f(%ebp)
		garbage5 = *__ptr2__ + garbage4;
  8000c8:	a1 04 30 80 00       	mov    0x803004,%eax
  8000cd:	8a 00                	mov    (%eax),%al
  8000cf:	88 c2                	mov    %al,%dl
  8000d1:	8a 45 e1             	mov    -0x1f(%ebp),%al
  8000d4:	01 d0                	add    %edx,%eax
  8000d6:	88 45 f7             	mov    %al,-0x9(%ebp)
		__ptr__++ ; __ptr2__++ ;
  8000d9:	a1 00 30 80 00       	mov    0x803000,%eax
  8000de:	40                   	inc    %eax
  8000df:	a3 00 30 80 00       	mov    %eax,0x803000
  8000e4:	a1 04 30 80 00       	mov    0x803004,%eax
  8000e9:	40                   	inc    %eax
  8000ea:	a3 04 30 80 00       	mov    %eax,0x803004
	char garbage2 = __arr__[PAGE_SIZE*12-1] ;
	char garbage4,garbage5;

	//Writing (Modified)
	int i ;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  8000ef:	81 45 f0 00 08 00 00 	addl   $0x800,-0x10(%ebp)
  8000f6:	81 7d f0 ff 9f 00 00 	cmpl   $0x9fff,-0x10(%ebp)
  8000fd:	7e ad                	jle    8000ac <_main+0x74>
		__ptr__++ ; __ptr2__++ ;
	}

	//===================

	cprintf_colored(TEXT_cyan, "%~\nChecking Allocation in Mem & Page File... \n");
  8000ff:	83 ec 08             	sub    $0x8,%esp
  800102:	68 4c 1e 80 00       	push   $0x801e4c
  800107:	6a 03                	push   $0x3
  800109:	e8 e6 05 00 00       	call   8006f4 <cprintf_colored>
  80010e:	83 c4 10             	add    $0x10,%esp
	{
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) panic("Unexpected extra/less pages have been added to page file.. NOT Expected to add new pages to the page file");
  800111:	e8 00 16 00 00       	call   801716 <sys_pf_calculate_allocated_pages>
  800116:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800119:	74 14                	je     80012f <_main+0xf7>
  80011b:	83 ec 04             	sub    $0x4,%esp
  80011e:	68 7c 1e 80 00       	push   $0x801e7c
  800123:	6a 41                	push   $0x41
  800125:	68 28 1e 80 00       	push   $0x801e28
  80012a:	e8 ca 02 00 00       	call   8003f9 <_panic>

		int freePagesAfter = (sys_calculate_free_frames() + sys_calculate_modified_frames());
  80012f:	e8 97 15 00 00       	call   8016cb <sys_calculate_free_frames>
  800134:	89 c3                	mov    %eax,%ebx
  800136:	e8 a9 15 00 00       	call   8016e4 <sys_calculate_modified_frames>
  80013b:	01 d8                	add    %ebx,%eax
  80013d:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if( (freePages - freePagesAfter) != 0 )
  800140:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800143:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  800146:	74 1d                	je     800165 <_main+0x12d>
			panic("Extra memory are wrongly allocated... It's REplacement: expected that no extra frames are allocated. Expected = %d, Actual = %d", 0, (freePages - freePagesAfter));
  800148:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80014b:	2b 45 dc             	sub    -0x24(%ebp),%eax
  80014e:	83 ec 0c             	sub    $0xc,%esp
  800151:	50                   	push   %eax
  800152:	6a 00                	push   $0x0
  800154:	68 e8 1e 80 00       	push   $0x801ee8
  800159:	6a 45                	push   $0x45
  80015b:	68 28 1e 80 00       	push   $0x801e28
  800160:	e8 94 02 00 00       	call   8003f9 <_panic>
	}

	cprintf_colored(TEXT_light_green, "%~\nCongratulations!! test PAGE replacement [ALLOCATION] is completed successfully\n");
  800165:	83 ec 08             	sub    $0x8,%esp
  800168:	68 68 1f 80 00       	push   $0x801f68
  80016d:	6a 0a                	push   $0xa
  80016f:	e8 80 05 00 00       	call   8006f4 <cprintf_colored>
  800174:	83 c4 10             	add    $0x10,%esp
	return;
  800177:	90                   	nop
}
  800178:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80017b:	c9                   	leave  
  80017c:	c3                   	ret    

0080017d <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80017d:	55                   	push   %ebp
  80017e:	89 e5                	mov    %esp,%ebp
  800180:	57                   	push   %edi
  800181:	56                   	push   %esi
  800182:	53                   	push   %ebx
  800183:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800189:	e8 05 17 00 00       	call   801893 <sys_getenvindex>
  80018e:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800191:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800194:	89 d0                	mov    %edx,%eax
  800196:	c1 e0 03             	shl    $0x3,%eax
  800199:	01 d0                	add    %edx,%eax
  80019b:	c1 e0 05             	shl    $0x5,%eax
  80019e:	01 d0                	add    %edx,%eax
  8001a0:	c1 e0 04             	shl    $0x4,%eax
  8001a3:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8001a8:	a3 60 30 80 00       	mov    %eax,0x803060

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8001ad:	a1 60 30 80 00       	mov    0x803060,%eax
  8001b2:	8a 40 10             	mov    0x10(%eax),%al
  8001b5:	84 c0                	test   %al,%al
  8001b7:	74 0d                	je     8001c6 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001b9:	a1 60 30 80 00       	mov    0x803060,%eax
  8001be:	83 c0 10             	add    $0x10,%eax
  8001c1:	a3 50 30 80 00       	mov    %eax,0x803050

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001c6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8001ca:	7e 0a                	jle    8001d6 <libmain+0x59>
		binaryname = argv[0];
  8001cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001cf:	8b 00                	mov    (%eax),%eax
  8001d1:	a3 50 30 80 00       	mov    %eax,0x803050

	// call user main routine
	_main(argc, argv);
  8001d6:	83 ec 08             	sub    $0x8,%esp
  8001d9:	ff 75 0c             	pushl  0xc(%ebp)
  8001dc:	ff 75 08             	pushl  0x8(%ebp)
  8001df:	e8 54 fe ff ff       	call   800038 <_main>
  8001e4:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8001e7:	a1 4c 30 80 00       	mov    0x80304c,%eax
  8001ec:	85 c0                	test   %eax,%eax
  8001ee:	0f 84 d3 01 00 00    	je     8003c7 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001f4:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001fa:	bb 37 21 80 00       	mov    $0x802137,%ebx
  8001ff:	ba 0e 00 00 00       	mov    $0xe,%edx
  800204:	89 c7                	mov    %eax,%edi
  800206:	89 de                	mov    %ebx,%esi
  800208:	89 d1                	mov    %edx,%ecx
  80020a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80020c:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800212:	b9 56 00 00 00       	mov    $0x56,%ecx
  800217:	b0 00                	mov    $0x0,%al
  800219:	89 d7                	mov    %edx,%edi
  80021b:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80021d:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800224:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800227:	83 ec 08             	sub    $0x8,%esp
  80022a:	50                   	push   %eax
  80022b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800231:	50                   	push   %eax
  800232:	e8 5c 18 00 00       	call   801a93 <sys_utilities>
  800237:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80023a:	e8 dc 13 00 00       	call   80161b <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80023f:	83 ec 0c             	sub    $0xc,%esp
  800242:	68 d4 1f 80 00       	push   $0x801fd4
  800247:	e8 7b 04 00 00       	call   8006c7 <cprintf>
  80024c:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80024f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800252:	85 c0                	test   %eax,%eax
  800254:	74 58                	je     8002ae <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800256:	e8 56 18 00 00       	call   801ab1 <sys_get_optimal_num_faults>
  80025b:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80025e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800264:	bb 9b 21 80 00       	mov    $0x80219b,%ebx
  800269:	ba 11 00 00 00       	mov    $0x11,%edx
  80026e:	89 c7                	mov    %eax,%edi
  800270:	89 de                	mov    %ebx,%esi
  800272:	89 d1                	mov    %edx,%ecx
  800274:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800276:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800279:	b9 53 00 00 00       	mov    $0x53,%ecx
  80027e:	b0 00                	mov    $0x0,%al
  800280:	89 d7                	mov    %edx,%edi
  800282:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800284:	83 ec 08             	sub    $0x8,%esp
  800287:	ff 75 dc             	pushl  -0x24(%ebp)
  80028a:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800290:	50                   	push   %eax
  800291:	e8 fd 17 00 00       	call   801a93 <sys_utilities>
  800296:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800299:	83 ec 08             	sub    $0x8,%esp
  80029c:	ff 75 dc             	pushl  -0x24(%ebp)
  80029f:	68 fc 1f 80 00       	push   $0x801ffc
  8002a4:	e8 1e 04 00 00       	call   8006c7 <cprintf>
  8002a9:	83 c4 10             	add    $0x10,%esp
  8002ac:	eb 59                	jmp    800307 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8002ae:	a1 60 30 80 00       	mov    0x803060,%eax
  8002b3:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8002b9:	a1 60 30 80 00       	mov    0x803060,%eax
  8002be:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002c4:	83 ec 04             	sub    $0x4,%esp
  8002c7:	52                   	push   %edx
  8002c8:	50                   	push   %eax
  8002c9:	68 20 20 80 00       	push   $0x802020
  8002ce:	e8 f4 03 00 00       	call   8006c7 <cprintf>
  8002d3:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002d6:	a1 60 30 80 00       	mov    0x803060,%eax
  8002db:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8002e1:	a1 60 30 80 00       	mov    0x803060,%eax
  8002e6:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8002ec:	a1 60 30 80 00       	mov    0x803060,%eax
  8002f1:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002f7:	51                   	push   %ecx
  8002f8:	52                   	push   %edx
  8002f9:	50                   	push   %eax
  8002fa:	68 4c 20 80 00       	push   $0x80204c
  8002ff:	e8 c3 03 00 00       	call   8006c7 <cprintf>
  800304:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800307:	a1 60 30 80 00       	mov    0x803060,%eax
  80030c:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800312:	83 ec 08             	sub    $0x8,%esp
  800315:	50                   	push   %eax
  800316:	68 a9 20 80 00       	push   $0x8020a9
  80031b:	e8 a7 03 00 00       	call   8006c7 <cprintf>
  800320:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800323:	83 ec 0c             	sub    $0xc,%esp
  800326:	68 c2 20 80 00       	push   $0x8020c2
  80032b:	e8 97 03 00 00       	call   8006c7 <cprintf>
  800330:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800333:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80033a:	eb 28                	jmp    800364 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80033c:	a1 60 30 80 00       	mov    0x803060,%eax
  800341:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800344:	81 c2 74 04 00 00    	add    $0x474,%edx
  80034a:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80034d:	83 ec 04             	sub    $0x4,%esp
  800350:	50                   	push   %eax
  800351:	ff 75 e4             	pushl  -0x1c(%ebp)
  800354:	68 de 20 80 00       	push   $0x8020de
  800359:	e8 69 03 00 00       	call   8006c7 <cprintf>
  80035e:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800361:	ff 45 e4             	incl   -0x1c(%ebp)
  800364:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800368:	7e d2                	jle    80033c <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80036a:	83 ec 0c             	sub    $0xc,%esp
  80036d:	68 ed 20 80 00       	push   $0x8020ed
  800372:	e8 50 03 00 00       	call   8006c7 <cprintf>
  800377:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80037a:	a1 60 30 80 00       	mov    0x803060,%eax
  80037f:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800385:	83 ec 08             	sub    $0x8,%esp
  800388:	50                   	push   %eax
  800389:	68 f4 20 80 00       	push   $0x8020f4
  80038e:	e8 34 03 00 00       	call   8006c7 <cprintf>
  800393:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800396:	a1 60 30 80 00       	mov    0x803060,%eax
  80039b:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8003a1:	83 ec 08             	sub    $0x8,%esp
  8003a4:	50                   	push   %eax
  8003a5:	68 14 21 80 00       	push   $0x802114
  8003aa:	e8 18 03 00 00       	call   8006c7 <cprintf>
  8003af:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003b2:	83 ec 0c             	sub    $0xc,%esp
  8003b5:	68 d4 1f 80 00       	push   $0x801fd4
  8003ba:	e8 08 03 00 00       	call   8006c7 <cprintf>
  8003bf:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003c2:	e8 6e 12 00 00       	call   801635 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003c7:	e8 1f 00 00 00       	call   8003eb <exit>
}
  8003cc:	90                   	nop
  8003cd:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003d0:	5b                   	pop    %ebx
  8003d1:	5e                   	pop    %esi
  8003d2:	5f                   	pop    %edi
  8003d3:	5d                   	pop    %ebp
  8003d4:	c3                   	ret    

008003d5 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003d5:	55                   	push   %ebp
  8003d6:	89 e5                	mov    %esp,%ebp
  8003d8:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003db:	83 ec 0c             	sub    $0xc,%esp
  8003de:	6a 00                	push   $0x0
  8003e0:	e8 7a 14 00 00       	call   80185f <sys_destroy_env>
  8003e5:	83 c4 10             	add    $0x10,%esp
}
  8003e8:	90                   	nop
  8003e9:	c9                   	leave  
  8003ea:	c3                   	ret    

008003eb <exit>:

void
exit(void)
{
  8003eb:	55                   	push   %ebp
  8003ec:	89 e5                	mov    %esp,%ebp
  8003ee:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003f1:	e8 cf 14 00 00       	call   8018c5 <sys_exit_env>
}
  8003f6:	90                   	nop
  8003f7:	c9                   	leave  
  8003f8:	c3                   	ret    

008003f9 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8003f9:	55                   	push   %ebp
  8003fa:	89 e5                	mov    %esp,%ebp
  8003fc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003ff:	8d 45 10             	lea    0x10(%ebp),%eax
  800402:	83 c0 04             	add    $0x4,%eax
  800405:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800408:	a1 88 f1 80 00       	mov    0x80f188,%eax
  80040d:	85 c0                	test   %eax,%eax
  80040f:	74 16                	je     800427 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800411:	a1 88 f1 80 00       	mov    0x80f188,%eax
  800416:	83 ec 08             	sub    $0x8,%esp
  800419:	50                   	push   %eax
  80041a:	68 00 22 80 00       	push   $0x802200
  80041f:	e8 a3 02 00 00       	call   8006c7 <cprintf>
  800424:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800427:	a1 50 30 80 00       	mov    0x803050,%eax
  80042c:	83 ec 0c             	sub    $0xc,%esp
  80042f:	ff 75 0c             	pushl  0xc(%ebp)
  800432:	ff 75 08             	pushl  0x8(%ebp)
  800435:	50                   	push   %eax
  800436:	68 08 22 80 00       	push   $0x802208
  80043b:	6a 74                	push   $0x74
  80043d:	e8 b2 02 00 00       	call   8006f4 <cprintf_colored>
  800442:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800445:	8b 45 10             	mov    0x10(%ebp),%eax
  800448:	83 ec 08             	sub    $0x8,%esp
  80044b:	ff 75 f4             	pushl  -0xc(%ebp)
  80044e:	50                   	push   %eax
  80044f:	e8 04 02 00 00       	call   800658 <vcprintf>
  800454:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800457:	83 ec 08             	sub    $0x8,%esp
  80045a:	6a 00                	push   $0x0
  80045c:	68 30 22 80 00       	push   $0x802230
  800461:	e8 f2 01 00 00       	call   800658 <vcprintf>
  800466:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800469:	e8 7d ff ff ff       	call   8003eb <exit>

	// should not return here
	while (1) ;
  80046e:	eb fe                	jmp    80046e <_panic+0x75>

00800470 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800470:	55                   	push   %ebp
  800471:	89 e5                	mov    %esp,%ebp
  800473:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800476:	a1 60 30 80 00       	mov    0x803060,%eax
  80047b:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800481:	8b 45 0c             	mov    0xc(%ebp),%eax
  800484:	39 c2                	cmp    %eax,%edx
  800486:	74 14                	je     80049c <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800488:	83 ec 04             	sub    $0x4,%esp
  80048b:	68 34 22 80 00       	push   $0x802234
  800490:	6a 26                	push   $0x26
  800492:	68 80 22 80 00       	push   $0x802280
  800497:	e8 5d ff ff ff       	call   8003f9 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80049c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8004a3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8004aa:	e9 c5 00 00 00       	jmp    800574 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8004af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004b2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8004bc:	01 d0                	add    %edx,%eax
  8004be:	8b 00                	mov    (%eax),%eax
  8004c0:	85 c0                	test   %eax,%eax
  8004c2:	75 08                	jne    8004cc <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8004c4:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8004c7:	e9 a5 00 00 00       	jmp    800571 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8004cc:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004d3:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8004da:	eb 69                	jmp    800545 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8004dc:	a1 60 30 80 00       	mov    0x803060,%eax
  8004e1:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004e7:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004ea:	89 d0                	mov    %edx,%eax
  8004ec:	01 c0                	add    %eax,%eax
  8004ee:	01 d0                	add    %edx,%eax
  8004f0:	c1 e0 03             	shl    $0x3,%eax
  8004f3:	01 c8                	add    %ecx,%eax
  8004f5:	8a 40 04             	mov    0x4(%eax),%al
  8004f8:	84 c0                	test   %al,%al
  8004fa:	75 46                	jne    800542 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004fc:	a1 60 30 80 00       	mov    0x803060,%eax
  800501:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800507:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80050a:	89 d0                	mov    %edx,%eax
  80050c:	01 c0                	add    %eax,%eax
  80050e:	01 d0                	add    %edx,%eax
  800510:	c1 e0 03             	shl    $0x3,%eax
  800513:	01 c8                	add    %ecx,%eax
  800515:	8b 00                	mov    (%eax),%eax
  800517:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80051a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80051d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800522:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800524:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800527:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80052e:	8b 45 08             	mov    0x8(%ebp),%eax
  800531:	01 c8                	add    %ecx,%eax
  800533:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800535:	39 c2                	cmp    %eax,%edx
  800537:	75 09                	jne    800542 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800539:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800540:	eb 15                	jmp    800557 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800542:	ff 45 e8             	incl   -0x18(%ebp)
  800545:	a1 60 30 80 00       	mov    0x803060,%eax
  80054a:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800550:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800553:	39 c2                	cmp    %eax,%edx
  800555:	77 85                	ja     8004dc <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800557:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80055b:	75 14                	jne    800571 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80055d:	83 ec 04             	sub    $0x4,%esp
  800560:	68 8c 22 80 00       	push   $0x80228c
  800565:	6a 3a                	push   $0x3a
  800567:	68 80 22 80 00       	push   $0x802280
  80056c:	e8 88 fe ff ff       	call   8003f9 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800571:	ff 45 f0             	incl   -0x10(%ebp)
  800574:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800577:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80057a:	0f 8c 2f ff ff ff    	jl     8004af <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800580:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800587:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80058e:	eb 26                	jmp    8005b6 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800590:	a1 60 30 80 00       	mov    0x803060,%eax
  800595:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80059b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80059e:	89 d0                	mov    %edx,%eax
  8005a0:	01 c0                	add    %eax,%eax
  8005a2:	01 d0                	add    %edx,%eax
  8005a4:	c1 e0 03             	shl    $0x3,%eax
  8005a7:	01 c8                	add    %ecx,%eax
  8005a9:	8a 40 04             	mov    0x4(%eax),%al
  8005ac:	3c 01                	cmp    $0x1,%al
  8005ae:	75 03                	jne    8005b3 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8005b0:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005b3:	ff 45 e0             	incl   -0x20(%ebp)
  8005b6:	a1 60 30 80 00       	mov    0x803060,%eax
  8005bb:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005c1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005c4:	39 c2                	cmp    %eax,%edx
  8005c6:	77 c8                	ja     800590 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8005c8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005cb:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005ce:	74 14                	je     8005e4 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8005d0:	83 ec 04             	sub    $0x4,%esp
  8005d3:	68 e0 22 80 00       	push   $0x8022e0
  8005d8:	6a 44                	push   $0x44
  8005da:	68 80 22 80 00       	push   $0x802280
  8005df:	e8 15 fe ff ff       	call   8003f9 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8005e4:	90                   	nop
  8005e5:	c9                   	leave  
  8005e6:	c3                   	ret    

008005e7 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8005e7:	55                   	push   %ebp
  8005e8:	89 e5                	mov    %esp,%ebp
  8005ea:	53                   	push   %ebx
  8005eb:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8005ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005f1:	8b 00                	mov    (%eax),%eax
  8005f3:	8d 48 01             	lea    0x1(%eax),%ecx
  8005f6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005f9:	89 0a                	mov    %ecx,(%edx)
  8005fb:	8b 55 08             	mov    0x8(%ebp),%edx
  8005fe:	88 d1                	mov    %dl,%cl
  800600:	8b 55 0c             	mov    0xc(%ebp),%edx
  800603:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800607:	8b 45 0c             	mov    0xc(%ebp),%eax
  80060a:	8b 00                	mov    (%eax),%eax
  80060c:	3d ff 00 00 00       	cmp    $0xff,%eax
  800611:	75 30                	jne    800643 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800613:	8b 15 8c f1 80 00    	mov    0x80f18c,%edx
  800619:	a0 80 30 80 00       	mov    0x803080,%al
  80061e:	0f b6 c0             	movzbl %al,%eax
  800621:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800624:	8b 09                	mov    (%ecx),%ecx
  800626:	89 cb                	mov    %ecx,%ebx
  800628:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80062b:	83 c1 08             	add    $0x8,%ecx
  80062e:	52                   	push   %edx
  80062f:	50                   	push   %eax
  800630:	53                   	push   %ebx
  800631:	51                   	push   %ecx
  800632:	e8 a0 0f 00 00       	call   8015d7 <sys_cputs>
  800637:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80063a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80063d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800643:	8b 45 0c             	mov    0xc(%ebp),%eax
  800646:	8b 40 04             	mov    0x4(%eax),%eax
  800649:	8d 50 01             	lea    0x1(%eax),%edx
  80064c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80064f:	89 50 04             	mov    %edx,0x4(%eax)
}
  800652:	90                   	nop
  800653:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800656:	c9                   	leave  
  800657:	c3                   	ret    

00800658 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800658:	55                   	push   %ebp
  800659:	89 e5                	mov    %esp,%ebp
  80065b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800661:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800668:	00 00 00 
	b.cnt = 0;
  80066b:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800672:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800675:	ff 75 0c             	pushl  0xc(%ebp)
  800678:	ff 75 08             	pushl  0x8(%ebp)
  80067b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800681:	50                   	push   %eax
  800682:	68 e7 05 80 00       	push   $0x8005e7
  800687:	e8 5a 02 00 00       	call   8008e6 <vprintfmt>
  80068c:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80068f:	8b 15 8c f1 80 00    	mov    0x80f18c,%edx
  800695:	a0 80 30 80 00       	mov    0x803080,%al
  80069a:	0f b6 c0             	movzbl %al,%eax
  80069d:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8006a3:	52                   	push   %edx
  8006a4:	50                   	push   %eax
  8006a5:	51                   	push   %ecx
  8006a6:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8006ac:	83 c0 08             	add    $0x8,%eax
  8006af:	50                   	push   %eax
  8006b0:	e8 22 0f 00 00       	call   8015d7 <sys_cputs>
  8006b5:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8006b8:	c6 05 80 30 80 00 00 	movb   $0x0,0x803080
	return b.cnt;
  8006bf:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8006c5:	c9                   	leave  
  8006c6:	c3                   	ret    

008006c7 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8006c7:	55                   	push   %ebp
  8006c8:	89 e5                	mov    %esp,%ebp
  8006ca:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006cd:	c6 05 80 30 80 00 01 	movb   $0x1,0x803080
	va_start(ap, fmt);
  8006d4:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006d7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006da:	8b 45 08             	mov    0x8(%ebp),%eax
  8006dd:	83 ec 08             	sub    $0x8,%esp
  8006e0:	ff 75 f4             	pushl  -0xc(%ebp)
  8006e3:	50                   	push   %eax
  8006e4:	e8 6f ff ff ff       	call   800658 <vcprintf>
  8006e9:	83 c4 10             	add    $0x10,%esp
  8006ec:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8006ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006f2:	c9                   	leave  
  8006f3:	c3                   	ret    

008006f4 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8006f4:	55                   	push   %ebp
  8006f5:	89 e5                	mov    %esp,%ebp
  8006f7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006fa:	c6 05 80 30 80 00 01 	movb   $0x1,0x803080
	curTextClr = (textClr << 8) ; //set text color by the given value
  800701:	8b 45 08             	mov    0x8(%ebp),%eax
  800704:	c1 e0 08             	shl    $0x8,%eax
  800707:	a3 8c f1 80 00       	mov    %eax,0x80f18c
	va_start(ap, fmt);
  80070c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80070f:	83 c0 04             	add    $0x4,%eax
  800712:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800715:	8b 45 0c             	mov    0xc(%ebp),%eax
  800718:	83 ec 08             	sub    $0x8,%esp
  80071b:	ff 75 f4             	pushl  -0xc(%ebp)
  80071e:	50                   	push   %eax
  80071f:	e8 34 ff ff ff       	call   800658 <vcprintf>
  800724:	83 c4 10             	add    $0x10,%esp
  800727:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80072a:	c7 05 8c f1 80 00 00 	movl   $0x700,0x80f18c
  800731:	07 00 00 

	return cnt;
  800734:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800737:	c9                   	leave  
  800738:	c3                   	ret    

00800739 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800739:	55                   	push   %ebp
  80073a:	89 e5                	mov    %esp,%ebp
  80073c:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80073f:	e8 d7 0e 00 00       	call   80161b <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800744:	8d 45 0c             	lea    0xc(%ebp),%eax
  800747:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80074a:	8b 45 08             	mov    0x8(%ebp),%eax
  80074d:	83 ec 08             	sub    $0x8,%esp
  800750:	ff 75 f4             	pushl  -0xc(%ebp)
  800753:	50                   	push   %eax
  800754:	e8 ff fe ff ff       	call   800658 <vcprintf>
  800759:	83 c4 10             	add    $0x10,%esp
  80075c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80075f:	e8 d1 0e 00 00       	call   801635 <sys_unlock_cons>
	return cnt;
  800764:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800767:	c9                   	leave  
  800768:	c3                   	ret    

00800769 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800769:	55                   	push   %ebp
  80076a:	89 e5                	mov    %esp,%ebp
  80076c:	53                   	push   %ebx
  80076d:	83 ec 14             	sub    $0x14,%esp
  800770:	8b 45 10             	mov    0x10(%ebp),%eax
  800773:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800776:	8b 45 14             	mov    0x14(%ebp),%eax
  800779:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80077c:	8b 45 18             	mov    0x18(%ebp),%eax
  80077f:	ba 00 00 00 00       	mov    $0x0,%edx
  800784:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800787:	77 55                	ja     8007de <printnum+0x75>
  800789:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80078c:	72 05                	jb     800793 <printnum+0x2a>
  80078e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800791:	77 4b                	ja     8007de <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800793:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800796:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800799:	8b 45 18             	mov    0x18(%ebp),%eax
  80079c:	ba 00 00 00 00       	mov    $0x0,%edx
  8007a1:	52                   	push   %edx
  8007a2:	50                   	push   %eax
  8007a3:	ff 75 f4             	pushl  -0xc(%ebp)
  8007a6:	ff 75 f0             	pushl  -0x10(%ebp)
  8007a9:	e8 72 13 00 00       	call   801b20 <__udivdi3>
  8007ae:	83 c4 10             	add    $0x10,%esp
  8007b1:	83 ec 04             	sub    $0x4,%esp
  8007b4:	ff 75 20             	pushl  0x20(%ebp)
  8007b7:	53                   	push   %ebx
  8007b8:	ff 75 18             	pushl  0x18(%ebp)
  8007bb:	52                   	push   %edx
  8007bc:	50                   	push   %eax
  8007bd:	ff 75 0c             	pushl  0xc(%ebp)
  8007c0:	ff 75 08             	pushl  0x8(%ebp)
  8007c3:	e8 a1 ff ff ff       	call   800769 <printnum>
  8007c8:	83 c4 20             	add    $0x20,%esp
  8007cb:	eb 1a                	jmp    8007e7 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8007cd:	83 ec 08             	sub    $0x8,%esp
  8007d0:	ff 75 0c             	pushl  0xc(%ebp)
  8007d3:	ff 75 20             	pushl  0x20(%ebp)
  8007d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d9:	ff d0                	call   *%eax
  8007db:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8007de:	ff 4d 1c             	decl   0x1c(%ebp)
  8007e1:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8007e5:	7f e6                	jg     8007cd <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8007e7:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8007ea:	bb 00 00 00 00       	mov    $0x0,%ebx
  8007ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007f2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8007f5:	53                   	push   %ebx
  8007f6:	51                   	push   %ecx
  8007f7:	52                   	push   %edx
  8007f8:	50                   	push   %eax
  8007f9:	e8 32 14 00 00       	call   801c30 <__umoddi3>
  8007fe:	83 c4 10             	add    $0x10,%esp
  800801:	05 54 25 80 00       	add    $0x802554,%eax
  800806:	8a 00                	mov    (%eax),%al
  800808:	0f be c0             	movsbl %al,%eax
  80080b:	83 ec 08             	sub    $0x8,%esp
  80080e:	ff 75 0c             	pushl  0xc(%ebp)
  800811:	50                   	push   %eax
  800812:	8b 45 08             	mov    0x8(%ebp),%eax
  800815:	ff d0                	call   *%eax
  800817:	83 c4 10             	add    $0x10,%esp
}
  80081a:	90                   	nop
  80081b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80081e:	c9                   	leave  
  80081f:	c3                   	ret    

00800820 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800820:	55                   	push   %ebp
  800821:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800823:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800827:	7e 1c                	jle    800845 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800829:	8b 45 08             	mov    0x8(%ebp),%eax
  80082c:	8b 00                	mov    (%eax),%eax
  80082e:	8d 50 08             	lea    0x8(%eax),%edx
  800831:	8b 45 08             	mov    0x8(%ebp),%eax
  800834:	89 10                	mov    %edx,(%eax)
  800836:	8b 45 08             	mov    0x8(%ebp),%eax
  800839:	8b 00                	mov    (%eax),%eax
  80083b:	83 e8 08             	sub    $0x8,%eax
  80083e:	8b 50 04             	mov    0x4(%eax),%edx
  800841:	8b 00                	mov    (%eax),%eax
  800843:	eb 40                	jmp    800885 <getuint+0x65>
	else if (lflag)
  800845:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800849:	74 1e                	je     800869 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80084b:	8b 45 08             	mov    0x8(%ebp),%eax
  80084e:	8b 00                	mov    (%eax),%eax
  800850:	8d 50 04             	lea    0x4(%eax),%edx
  800853:	8b 45 08             	mov    0x8(%ebp),%eax
  800856:	89 10                	mov    %edx,(%eax)
  800858:	8b 45 08             	mov    0x8(%ebp),%eax
  80085b:	8b 00                	mov    (%eax),%eax
  80085d:	83 e8 04             	sub    $0x4,%eax
  800860:	8b 00                	mov    (%eax),%eax
  800862:	ba 00 00 00 00       	mov    $0x0,%edx
  800867:	eb 1c                	jmp    800885 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800869:	8b 45 08             	mov    0x8(%ebp),%eax
  80086c:	8b 00                	mov    (%eax),%eax
  80086e:	8d 50 04             	lea    0x4(%eax),%edx
  800871:	8b 45 08             	mov    0x8(%ebp),%eax
  800874:	89 10                	mov    %edx,(%eax)
  800876:	8b 45 08             	mov    0x8(%ebp),%eax
  800879:	8b 00                	mov    (%eax),%eax
  80087b:	83 e8 04             	sub    $0x4,%eax
  80087e:	8b 00                	mov    (%eax),%eax
  800880:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800885:	5d                   	pop    %ebp
  800886:	c3                   	ret    

00800887 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800887:	55                   	push   %ebp
  800888:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80088a:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80088e:	7e 1c                	jle    8008ac <getint+0x25>
		return va_arg(*ap, long long);
  800890:	8b 45 08             	mov    0x8(%ebp),%eax
  800893:	8b 00                	mov    (%eax),%eax
  800895:	8d 50 08             	lea    0x8(%eax),%edx
  800898:	8b 45 08             	mov    0x8(%ebp),%eax
  80089b:	89 10                	mov    %edx,(%eax)
  80089d:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a0:	8b 00                	mov    (%eax),%eax
  8008a2:	83 e8 08             	sub    $0x8,%eax
  8008a5:	8b 50 04             	mov    0x4(%eax),%edx
  8008a8:	8b 00                	mov    (%eax),%eax
  8008aa:	eb 38                	jmp    8008e4 <getint+0x5d>
	else if (lflag)
  8008ac:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8008b0:	74 1a                	je     8008cc <getint+0x45>
		return va_arg(*ap, long);
  8008b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b5:	8b 00                	mov    (%eax),%eax
  8008b7:	8d 50 04             	lea    0x4(%eax),%edx
  8008ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8008bd:	89 10                	mov    %edx,(%eax)
  8008bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c2:	8b 00                	mov    (%eax),%eax
  8008c4:	83 e8 04             	sub    $0x4,%eax
  8008c7:	8b 00                	mov    (%eax),%eax
  8008c9:	99                   	cltd   
  8008ca:	eb 18                	jmp    8008e4 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8008cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cf:	8b 00                	mov    (%eax),%eax
  8008d1:	8d 50 04             	lea    0x4(%eax),%edx
  8008d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d7:	89 10                	mov    %edx,(%eax)
  8008d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008dc:	8b 00                	mov    (%eax),%eax
  8008de:	83 e8 04             	sub    $0x4,%eax
  8008e1:	8b 00                	mov    (%eax),%eax
  8008e3:	99                   	cltd   
}
  8008e4:	5d                   	pop    %ebp
  8008e5:	c3                   	ret    

008008e6 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8008e6:	55                   	push   %ebp
  8008e7:	89 e5                	mov    %esp,%ebp
  8008e9:	56                   	push   %esi
  8008ea:	53                   	push   %ebx
  8008eb:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008ee:	eb 17                	jmp    800907 <vprintfmt+0x21>
			if (ch == '\0')
  8008f0:	85 db                	test   %ebx,%ebx
  8008f2:	0f 84 c1 03 00 00    	je     800cb9 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008f8:	83 ec 08             	sub    $0x8,%esp
  8008fb:	ff 75 0c             	pushl  0xc(%ebp)
  8008fe:	53                   	push   %ebx
  8008ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800902:	ff d0                	call   *%eax
  800904:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800907:	8b 45 10             	mov    0x10(%ebp),%eax
  80090a:	8d 50 01             	lea    0x1(%eax),%edx
  80090d:	89 55 10             	mov    %edx,0x10(%ebp)
  800910:	8a 00                	mov    (%eax),%al
  800912:	0f b6 d8             	movzbl %al,%ebx
  800915:	83 fb 25             	cmp    $0x25,%ebx
  800918:	75 d6                	jne    8008f0 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80091a:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80091e:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800925:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80092c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800933:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80093a:	8b 45 10             	mov    0x10(%ebp),%eax
  80093d:	8d 50 01             	lea    0x1(%eax),%edx
  800940:	89 55 10             	mov    %edx,0x10(%ebp)
  800943:	8a 00                	mov    (%eax),%al
  800945:	0f b6 d8             	movzbl %al,%ebx
  800948:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80094b:	83 f8 5b             	cmp    $0x5b,%eax
  80094e:	0f 87 3d 03 00 00    	ja     800c91 <vprintfmt+0x3ab>
  800954:	8b 04 85 78 25 80 00 	mov    0x802578(,%eax,4),%eax
  80095b:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80095d:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800961:	eb d7                	jmp    80093a <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800963:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800967:	eb d1                	jmp    80093a <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800969:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800970:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800973:	89 d0                	mov    %edx,%eax
  800975:	c1 e0 02             	shl    $0x2,%eax
  800978:	01 d0                	add    %edx,%eax
  80097a:	01 c0                	add    %eax,%eax
  80097c:	01 d8                	add    %ebx,%eax
  80097e:	83 e8 30             	sub    $0x30,%eax
  800981:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800984:	8b 45 10             	mov    0x10(%ebp),%eax
  800987:	8a 00                	mov    (%eax),%al
  800989:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80098c:	83 fb 2f             	cmp    $0x2f,%ebx
  80098f:	7e 3e                	jle    8009cf <vprintfmt+0xe9>
  800991:	83 fb 39             	cmp    $0x39,%ebx
  800994:	7f 39                	jg     8009cf <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800996:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800999:	eb d5                	jmp    800970 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80099b:	8b 45 14             	mov    0x14(%ebp),%eax
  80099e:	83 c0 04             	add    $0x4,%eax
  8009a1:	89 45 14             	mov    %eax,0x14(%ebp)
  8009a4:	8b 45 14             	mov    0x14(%ebp),%eax
  8009a7:	83 e8 04             	sub    $0x4,%eax
  8009aa:	8b 00                	mov    (%eax),%eax
  8009ac:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8009af:	eb 1f                	jmp    8009d0 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8009b1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009b5:	79 83                	jns    80093a <vprintfmt+0x54>
				width = 0;
  8009b7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8009be:	e9 77 ff ff ff       	jmp    80093a <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8009c3:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8009ca:	e9 6b ff ff ff       	jmp    80093a <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8009cf:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8009d0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009d4:	0f 89 60 ff ff ff    	jns    80093a <vprintfmt+0x54>
				width = precision, precision = -1;
  8009da:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009dd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8009e0:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8009e7:	e9 4e ff ff ff       	jmp    80093a <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8009ec:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8009ef:	e9 46 ff ff ff       	jmp    80093a <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8009f4:	8b 45 14             	mov    0x14(%ebp),%eax
  8009f7:	83 c0 04             	add    $0x4,%eax
  8009fa:	89 45 14             	mov    %eax,0x14(%ebp)
  8009fd:	8b 45 14             	mov    0x14(%ebp),%eax
  800a00:	83 e8 04             	sub    $0x4,%eax
  800a03:	8b 00                	mov    (%eax),%eax
  800a05:	83 ec 08             	sub    $0x8,%esp
  800a08:	ff 75 0c             	pushl  0xc(%ebp)
  800a0b:	50                   	push   %eax
  800a0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0f:	ff d0                	call   *%eax
  800a11:	83 c4 10             	add    $0x10,%esp
			break;
  800a14:	e9 9b 02 00 00       	jmp    800cb4 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800a19:	8b 45 14             	mov    0x14(%ebp),%eax
  800a1c:	83 c0 04             	add    $0x4,%eax
  800a1f:	89 45 14             	mov    %eax,0x14(%ebp)
  800a22:	8b 45 14             	mov    0x14(%ebp),%eax
  800a25:	83 e8 04             	sub    $0x4,%eax
  800a28:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800a2a:	85 db                	test   %ebx,%ebx
  800a2c:	79 02                	jns    800a30 <vprintfmt+0x14a>
				err = -err;
  800a2e:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800a30:	83 fb 64             	cmp    $0x64,%ebx
  800a33:	7f 0b                	jg     800a40 <vprintfmt+0x15a>
  800a35:	8b 34 9d c0 23 80 00 	mov    0x8023c0(,%ebx,4),%esi
  800a3c:	85 f6                	test   %esi,%esi
  800a3e:	75 19                	jne    800a59 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a40:	53                   	push   %ebx
  800a41:	68 65 25 80 00       	push   $0x802565
  800a46:	ff 75 0c             	pushl  0xc(%ebp)
  800a49:	ff 75 08             	pushl  0x8(%ebp)
  800a4c:	e8 70 02 00 00       	call   800cc1 <printfmt>
  800a51:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a54:	e9 5b 02 00 00       	jmp    800cb4 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a59:	56                   	push   %esi
  800a5a:	68 6e 25 80 00       	push   $0x80256e
  800a5f:	ff 75 0c             	pushl  0xc(%ebp)
  800a62:	ff 75 08             	pushl  0x8(%ebp)
  800a65:	e8 57 02 00 00       	call   800cc1 <printfmt>
  800a6a:	83 c4 10             	add    $0x10,%esp
			break;
  800a6d:	e9 42 02 00 00       	jmp    800cb4 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a72:	8b 45 14             	mov    0x14(%ebp),%eax
  800a75:	83 c0 04             	add    $0x4,%eax
  800a78:	89 45 14             	mov    %eax,0x14(%ebp)
  800a7b:	8b 45 14             	mov    0x14(%ebp),%eax
  800a7e:	83 e8 04             	sub    $0x4,%eax
  800a81:	8b 30                	mov    (%eax),%esi
  800a83:	85 f6                	test   %esi,%esi
  800a85:	75 05                	jne    800a8c <vprintfmt+0x1a6>
				p = "(null)";
  800a87:	be 71 25 80 00       	mov    $0x802571,%esi
			if (width > 0 && padc != '-')
  800a8c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a90:	7e 6d                	jle    800aff <vprintfmt+0x219>
  800a92:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a96:	74 67                	je     800aff <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a98:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a9b:	83 ec 08             	sub    $0x8,%esp
  800a9e:	50                   	push   %eax
  800a9f:	56                   	push   %esi
  800aa0:	e8 1e 03 00 00       	call   800dc3 <strnlen>
  800aa5:	83 c4 10             	add    $0x10,%esp
  800aa8:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800aab:	eb 16                	jmp    800ac3 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800aad:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800ab1:	83 ec 08             	sub    $0x8,%esp
  800ab4:	ff 75 0c             	pushl  0xc(%ebp)
  800ab7:	50                   	push   %eax
  800ab8:	8b 45 08             	mov    0x8(%ebp),%eax
  800abb:	ff d0                	call   *%eax
  800abd:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800ac0:	ff 4d e4             	decl   -0x1c(%ebp)
  800ac3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ac7:	7f e4                	jg     800aad <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800ac9:	eb 34                	jmp    800aff <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800acb:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800acf:	74 1c                	je     800aed <vprintfmt+0x207>
  800ad1:	83 fb 1f             	cmp    $0x1f,%ebx
  800ad4:	7e 05                	jle    800adb <vprintfmt+0x1f5>
  800ad6:	83 fb 7e             	cmp    $0x7e,%ebx
  800ad9:	7e 12                	jle    800aed <vprintfmt+0x207>
					putch('?', putdat);
  800adb:	83 ec 08             	sub    $0x8,%esp
  800ade:	ff 75 0c             	pushl  0xc(%ebp)
  800ae1:	6a 3f                	push   $0x3f
  800ae3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae6:	ff d0                	call   *%eax
  800ae8:	83 c4 10             	add    $0x10,%esp
  800aeb:	eb 0f                	jmp    800afc <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800aed:	83 ec 08             	sub    $0x8,%esp
  800af0:	ff 75 0c             	pushl  0xc(%ebp)
  800af3:	53                   	push   %ebx
  800af4:	8b 45 08             	mov    0x8(%ebp),%eax
  800af7:	ff d0                	call   *%eax
  800af9:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800afc:	ff 4d e4             	decl   -0x1c(%ebp)
  800aff:	89 f0                	mov    %esi,%eax
  800b01:	8d 70 01             	lea    0x1(%eax),%esi
  800b04:	8a 00                	mov    (%eax),%al
  800b06:	0f be d8             	movsbl %al,%ebx
  800b09:	85 db                	test   %ebx,%ebx
  800b0b:	74 24                	je     800b31 <vprintfmt+0x24b>
  800b0d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b11:	78 b8                	js     800acb <vprintfmt+0x1e5>
  800b13:	ff 4d e0             	decl   -0x20(%ebp)
  800b16:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b1a:	79 af                	jns    800acb <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b1c:	eb 13                	jmp    800b31 <vprintfmt+0x24b>
				putch(' ', putdat);
  800b1e:	83 ec 08             	sub    $0x8,%esp
  800b21:	ff 75 0c             	pushl  0xc(%ebp)
  800b24:	6a 20                	push   $0x20
  800b26:	8b 45 08             	mov    0x8(%ebp),%eax
  800b29:	ff d0                	call   *%eax
  800b2b:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b2e:	ff 4d e4             	decl   -0x1c(%ebp)
  800b31:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b35:	7f e7                	jg     800b1e <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800b37:	e9 78 01 00 00       	jmp    800cb4 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800b3c:	83 ec 08             	sub    $0x8,%esp
  800b3f:	ff 75 e8             	pushl  -0x18(%ebp)
  800b42:	8d 45 14             	lea    0x14(%ebp),%eax
  800b45:	50                   	push   %eax
  800b46:	e8 3c fd ff ff       	call   800887 <getint>
  800b4b:	83 c4 10             	add    $0x10,%esp
  800b4e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b51:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b54:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b57:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b5a:	85 d2                	test   %edx,%edx
  800b5c:	79 23                	jns    800b81 <vprintfmt+0x29b>
				putch('-', putdat);
  800b5e:	83 ec 08             	sub    $0x8,%esp
  800b61:	ff 75 0c             	pushl  0xc(%ebp)
  800b64:	6a 2d                	push   $0x2d
  800b66:	8b 45 08             	mov    0x8(%ebp),%eax
  800b69:	ff d0                	call   *%eax
  800b6b:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b6e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b71:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b74:	f7 d8                	neg    %eax
  800b76:	83 d2 00             	adc    $0x0,%edx
  800b79:	f7 da                	neg    %edx
  800b7b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b7e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b81:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b88:	e9 bc 00 00 00       	jmp    800c49 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b8d:	83 ec 08             	sub    $0x8,%esp
  800b90:	ff 75 e8             	pushl  -0x18(%ebp)
  800b93:	8d 45 14             	lea    0x14(%ebp),%eax
  800b96:	50                   	push   %eax
  800b97:	e8 84 fc ff ff       	call   800820 <getuint>
  800b9c:	83 c4 10             	add    $0x10,%esp
  800b9f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ba2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800ba5:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800bac:	e9 98 00 00 00       	jmp    800c49 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800bb1:	83 ec 08             	sub    $0x8,%esp
  800bb4:	ff 75 0c             	pushl  0xc(%ebp)
  800bb7:	6a 58                	push   $0x58
  800bb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800bbc:	ff d0                	call   *%eax
  800bbe:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800bc1:	83 ec 08             	sub    $0x8,%esp
  800bc4:	ff 75 0c             	pushl  0xc(%ebp)
  800bc7:	6a 58                	push   $0x58
  800bc9:	8b 45 08             	mov    0x8(%ebp),%eax
  800bcc:	ff d0                	call   *%eax
  800bce:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800bd1:	83 ec 08             	sub    $0x8,%esp
  800bd4:	ff 75 0c             	pushl  0xc(%ebp)
  800bd7:	6a 58                	push   $0x58
  800bd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800bdc:	ff d0                	call   *%eax
  800bde:	83 c4 10             	add    $0x10,%esp
			break;
  800be1:	e9 ce 00 00 00       	jmp    800cb4 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800be6:	83 ec 08             	sub    $0x8,%esp
  800be9:	ff 75 0c             	pushl  0xc(%ebp)
  800bec:	6a 30                	push   $0x30
  800bee:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf1:	ff d0                	call   *%eax
  800bf3:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800bf6:	83 ec 08             	sub    $0x8,%esp
  800bf9:	ff 75 0c             	pushl  0xc(%ebp)
  800bfc:	6a 78                	push   $0x78
  800bfe:	8b 45 08             	mov    0x8(%ebp),%eax
  800c01:	ff d0                	call   *%eax
  800c03:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800c06:	8b 45 14             	mov    0x14(%ebp),%eax
  800c09:	83 c0 04             	add    $0x4,%eax
  800c0c:	89 45 14             	mov    %eax,0x14(%ebp)
  800c0f:	8b 45 14             	mov    0x14(%ebp),%eax
  800c12:	83 e8 04             	sub    $0x4,%eax
  800c15:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800c17:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c1a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800c21:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800c28:	eb 1f                	jmp    800c49 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800c2a:	83 ec 08             	sub    $0x8,%esp
  800c2d:	ff 75 e8             	pushl  -0x18(%ebp)
  800c30:	8d 45 14             	lea    0x14(%ebp),%eax
  800c33:	50                   	push   %eax
  800c34:	e8 e7 fb ff ff       	call   800820 <getuint>
  800c39:	83 c4 10             	add    $0x10,%esp
  800c3c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c3f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c42:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c49:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c4d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c50:	83 ec 04             	sub    $0x4,%esp
  800c53:	52                   	push   %edx
  800c54:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c57:	50                   	push   %eax
  800c58:	ff 75 f4             	pushl  -0xc(%ebp)
  800c5b:	ff 75 f0             	pushl  -0x10(%ebp)
  800c5e:	ff 75 0c             	pushl  0xc(%ebp)
  800c61:	ff 75 08             	pushl  0x8(%ebp)
  800c64:	e8 00 fb ff ff       	call   800769 <printnum>
  800c69:	83 c4 20             	add    $0x20,%esp
			break;
  800c6c:	eb 46                	jmp    800cb4 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c6e:	83 ec 08             	sub    $0x8,%esp
  800c71:	ff 75 0c             	pushl  0xc(%ebp)
  800c74:	53                   	push   %ebx
  800c75:	8b 45 08             	mov    0x8(%ebp),%eax
  800c78:	ff d0                	call   *%eax
  800c7a:	83 c4 10             	add    $0x10,%esp
			break;
  800c7d:	eb 35                	jmp    800cb4 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c7f:	c6 05 80 30 80 00 00 	movb   $0x0,0x803080
			break;
  800c86:	eb 2c                	jmp    800cb4 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c88:	c6 05 80 30 80 00 01 	movb   $0x1,0x803080
			break;
  800c8f:	eb 23                	jmp    800cb4 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c91:	83 ec 08             	sub    $0x8,%esp
  800c94:	ff 75 0c             	pushl  0xc(%ebp)
  800c97:	6a 25                	push   $0x25
  800c99:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9c:	ff d0                	call   *%eax
  800c9e:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800ca1:	ff 4d 10             	decl   0x10(%ebp)
  800ca4:	eb 03                	jmp    800ca9 <vprintfmt+0x3c3>
  800ca6:	ff 4d 10             	decl   0x10(%ebp)
  800ca9:	8b 45 10             	mov    0x10(%ebp),%eax
  800cac:	48                   	dec    %eax
  800cad:	8a 00                	mov    (%eax),%al
  800caf:	3c 25                	cmp    $0x25,%al
  800cb1:	75 f3                	jne    800ca6 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800cb3:	90                   	nop
		}
	}
  800cb4:	e9 35 fc ff ff       	jmp    8008ee <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800cb9:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800cba:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800cbd:	5b                   	pop    %ebx
  800cbe:	5e                   	pop    %esi
  800cbf:	5d                   	pop    %ebp
  800cc0:	c3                   	ret    

00800cc1 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800cc1:	55                   	push   %ebp
  800cc2:	89 e5                	mov    %esp,%ebp
  800cc4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800cc7:	8d 45 10             	lea    0x10(%ebp),%eax
  800cca:	83 c0 04             	add    $0x4,%eax
  800ccd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800cd0:	8b 45 10             	mov    0x10(%ebp),%eax
  800cd3:	ff 75 f4             	pushl  -0xc(%ebp)
  800cd6:	50                   	push   %eax
  800cd7:	ff 75 0c             	pushl  0xc(%ebp)
  800cda:	ff 75 08             	pushl  0x8(%ebp)
  800cdd:	e8 04 fc ff ff       	call   8008e6 <vprintfmt>
  800ce2:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800ce5:	90                   	nop
  800ce6:	c9                   	leave  
  800ce7:	c3                   	ret    

00800ce8 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800ce8:	55                   	push   %ebp
  800ce9:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800ceb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cee:	8b 40 08             	mov    0x8(%eax),%eax
  800cf1:	8d 50 01             	lea    0x1(%eax),%edx
  800cf4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cf7:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800cfa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cfd:	8b 10                	mov    (%eax),%edx
  800cff:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d02:	8b 40 04             	mov    0x4(%eax),%eax
  800d05:	39 c2                	cmp    %eax,%edx
  800d07:	73 12                	jae    800d1b <sprintputch+0x33>
		*b->buf++ = ch;
  800d09:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d0c:	8b 00                	mov    (%eax),%eax
  800d0e:	8d 48 01             	lea    0x1(%eax),%ecx
  800d11:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d14:	89 0a                	mov    %ecx,(%edx)
  800d16:	8b 55 08             	mov    0x8(%ebp),%edx
  800d19:	88 10                	mov    %dl,(%eax)
}
  800d1b:	90                   	nop
  800d1c:	5d                   	pop    %ebp
  800d1d:	c3                   	ret    

00800d1e <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800d1e:	55                   	push   %ebp
  800d1f:	89 e5                	mov    %esp,%ebp
  800d21:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800d24:	8b 45 08             	mov    0x8(%ebp),%eax
  800d27:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800d2a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d2d:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d30:	8b 45 08             	mov    0x8(%ebp),%eax
  800d33:	01 d0                	add    %edx,%eax
  800d35:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d38:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d3f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d43:	74 06                	je     800d4b <vsnprintf+0x2d>
  800d45:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d49:	7f 07                	jg     800d52 <vsnprintf+0x34>
		return -E_INVAL;
  800d4b:	b8 03 00 00 00       	mov    $0x3,%eax
  800d50:	eb 20                	jmp    800d72 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d52:	ff 75 14             	pushl  0x14(%ebp)
  800d55:	ff 75 10             	pushl  0x10(%ebp)
  800d58:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d5b:	50                   	push   %eax
  800d5c:	68 e8 0c 80 00       	push   $0x800ce8
  800d61:	e8 80 fb ff ff       	call   8008e6 <vprintfmt>
  800d66:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d69:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d6c:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d6f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d72:	c9                   	leave  
  800d73:	c3                   	ret    

00800d74 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d74:	55                   	push   %ebp
  800d75:	89 e5                	mov    %esp,%ebp
  800d77:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d7a:	8d 45 10             	lea    0x10(%ebp),%eax
  800d7d:	83 c0 04             	add    $0x4,%eax
  800d80:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d83:	8b 45 10             	mov    0x10(%ebp),%eax
  800d86:	ff 75 f4             	pushl  -0xc(%ebp)
  800d89:	50                   	push   %eax
  800d8a:	ff 75 0c             	pushl  0xc(%ebp)
  800d8d:	ff 75 08             	pushl  0x8(%ebp)
  800d90:	e8 89 ff ff ff       	call   800d1e <vsnprintf>
  800d95:	83 c4 10             	add    $0x10,%esp
  800d98:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d9b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d9e:	c9                   	leave  
  800d9f:	c3                   	ret    

00800da0 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800da0:	55                   	push   %ebp
  800da1:	89 e5                	mov    %esp,%ebp
  800da3:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800da6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dad:	eb 06                	jmp    800db5 <strlen+0x15>
		n++;
  800daf:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800db2:	ff 45 08             	incl   0x8(%ebp)
  800db5:	8b 45 08             	mov    0x8(%ebp),%eax
  800db8:	8a 00                	mov    (%eax),%al
  800dba:	84 c0                	test   %al,%al
  800dbc:	75 f1                	jne    800daf <strlen+0xf>
		n++;
	return n;
  800dbe:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dc1:	c9                   	leave  
  800dc2:	c3                   	ret    

00800dc3 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800dc3:	55                   	push   %ebp
  800dc4:	89 e5                	mov    %esp,%ebp
  800dc6:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800dc9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dd0:	eb 09                	jmp    800ddb <strnlen+0x18>
		n++;
  800dd2:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800dd5:	ff 45 08             	incl   0x8(%ebp)
  800dd8:	ff 4d 0c             	decl   0xc(%ebp)
  800ddb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ddf:	74 09                	je     800dea <strnlen+0x27>
  800de1:	8b 45 08             	mov    0x8(%ebp),%eax
  800de4:	8a 00                	mov    (%eax),%al
  800de6:	84 c0                	test   %al,%al
  800de8:	75 e8                	jne    800dd2 <strnlen+0xf>
		n++;
	return n;
  800dea:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ded:	c9                   	leave  
  800dee:	c3                   	ret    

00800def <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800def:	55                   	push   %ebp
  800df0:	89 e5                	mov    %esp,%ebp
  800df2:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800df5:	8b 45 08             	mov    0x8(%ebp),%eax
  800df8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800dfb:	90                   	nop
  800dfc:	8b 45 08             	mov    0x8(%ebp),%eax
  800dff:	8d 50 01             	lea    0x1(%eax),%edx
  800e02:	89 55 08             	mov    %edx,0x8(%ebp)
  800e05:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e08:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e0b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e0e:	8a 12                	mov    (%edx),%dl
  800e10:	88 10                	mov    %dl,(%eax)
  800e12:	8a 00                	mov    (%eax),%al
  800e14:	84 c0                	test   %al,%al
  800e16:	75 e4                	jne    800dfc <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e18:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e1b:	c9                   	leave  
  800e1c:	c3                   	ret    

00800e1d <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e1d:	55                   	push   %ebp
  800e1e:	89 e5                	mov    %esp,%ebp
  800e20:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e23:	8b 45 08             	mov    0x8(%ebp),%eax
  800e26:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e29:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e30:	eb 1f                	jmp    800e51 <strncpy+0x34>
		*dst++ = *src;
  800e32:	8b 45 08             	mov    0x8(%ebp),%eax
  800e35:	8d 50 01             	lea    0x1(%eax),%edx
  800e38:	89 55 08             	mov    %edx,0x8(%ebp)
  800e3b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e3e:	8a 12                	mov    (%edx),%dl
  800e40:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e42:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e45:	8a 00                	mov    (%eax),%al
  800e47:	84 c0                	test   %al,%al
  800e49:	74 03                	je     800e4e <strncpy+0x31>
			src++;
  800e4b:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e4e:	ff 45 fc             	incl   -0x4(%ebp)
  800e51:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e54:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e57:	72 d9                	jb     800e32 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e59:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e5c:	c9                   	leave  
  800e5d:	c3                   	ret    

00800e5e <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e5e:	55                   	push   %ebp
  800e5f:	89 e5                	mov    %esp,%ebp
  800e61:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e64:	8b 45 08             	mov    0x8(%ebp),%eax
  800e67:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e6a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e6e:	74 30                	je     800ea0 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e70:	eb 16                	jmp    800e88 <strlcpy+0x2a>
			*dst++ = *src++;
  800e72:	8b 45 08             	mov    0x8(%ebp),%eax
  800e75:	8d 50 01             	lea    0x1(%eax),%edx
  800e78:	89 55 08             	mov    %edx,0x8(%ebp)
  800e7b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e7e:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e81:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e84:	8a 12                	mov    (%edx),%dl
  800e86:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e88:	ff 4d 10             	decl   0x10(%ebp)
  800e8b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e8f:	74 09                	je     800e9a <strlcpy+0x3c>
  800e91:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e94:	8a 00                	mov    (%eax),%al
  800e96:	84 c0                	test   %al,%al
  800e98:	75 d8                	jne    800e72 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9d:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800ea0:	8b 55 08             	mov    0x8(%ebp),%edx
  800ea3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ea6:	29 c2                	sub    %eax,%edx
  800ea8:	89 d0                	mov    %edx,%eax
}
  800eaa:	c9                   	leave  
  800eab:	c3                   	ret    

00800eac <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800eac:	55                   	push   %ebp
  800ead:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800eaf:	eb 06                	jmp    800eb7 <strcmp+0xb>
		p++, q++;
  800eb1:	ff 45 08             	incl   0x8(%ebp)
  800eb4:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800eb7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eba:	8a 00                	mov    (%eax),%al
  800ebc:	84 c0                	test   %al,%al
  800ebe:	74 0e                	je     800ece <strcmp+0x22>
  800ec0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec3:	8a 10                	mov    (%eax),%dl
  800ec5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec8:	8a 00                	mov    (%eax),%al
  800eca:	38 c2                	cmp    %al,%dl
  800ecc:	74 e3                	je     800eb1 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ece:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed1:	8a 00                	mov    (%eax),%al
  800ed3:	0f b6 d0             	movzbl %al,%edx
  800ed6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ed9:	8a 00                	mov    (%eax),%al
  800edb:	0f b6 c0             	movzbl %al,%eax
  800ede:	29 c2                	sub    %eax,%edx
  800ee0:	89 d0                	mov    %edx,%eax
}
  800ee2:	5d                   	pop    %ebp
  800ee3:	c3                   	ret    

00800ee4 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800ee4:	55                   	push   %ebp
  800ee5:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800ee7:	eb 09                	jmp    800ef2 <strncmp+0xe>
		n--, p++, q++;
  800ee9:	ff 4d 10             	decl   0x10(%ebp)
  800eec:	ff 45 08             	incl   0x8(%ebp)
  800eef:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800ef2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ef6:	74 17                	je     800f0f <strncmp+0x2b>
  800ef8:	8b 45 08             	mov    0x8(%ebp),%eax
  800efb:	8a 00                	mov    (%eax),%al
  800efd:	84 c0                	test   %al,%al
  800eff:	74 0e                	je     800f0f <strncmp+0x2b>
  800f01:	8b 45 08             	mov    0x8(%ebp),%eax
  800f04:	8a 10                	mov    (%eax),%dl
  800f06:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f09:	8a 00                	mov    (%eax),%al
  800f0b:	38 c2                	cmp    %al,%dl
  800f0d:	74 da                	je     800ee9 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f0f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f13:	75 07                	jne    800f1c <strncmp+0x38>
		return 0;
  800f15:	b8 00 00 00 00       	mov    $0x0,%eax
  800f1a:	eb 14                	jmp    800f30 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1f:	8a 00                	mov    (%eax),%al
  800f21:	0f b6 d0             	movzbl %al,%edx
  800f24:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f27:	8a 00                	mov    (%eax),%al
  800f29:	0f b6 c0             	movzbl %al,%eax
  800f2c:	29 c2                	sub    %eax,%edx
  800f2e:	89 d0                	mov    %edx,%eax
}
  800f30:	5d                   	pop    %ebp
  800f31:	c3                   	ret    

00800f32 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f32:	55                   	push   %ebp
  800f33:	89 e5                	mov    %esp,%ebp
  800f35:	83 ec 04             	sub    $0x4,%esp
  800f38:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f3b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f3e:	eb 12                	jmp    800f52 <strchr+0x20>
		if (*s == c)
  800f40:	8b 45 08             	mov    0x8(%ebp),%eax
  800f43:	8a 00                	mov    (%eax),%al
  800f45:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f48:	75 05                	jne    800f4f <strchr+0x1d>
			return (char *) s;
  800f4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4d:	eb 11                	jmp    800f60 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f4f:	ff 45 08             	incl   0x8(%ebp)
  800f52:	8b 45 08             	mov    0x8(%ebp),%eax
  800f55:	8a 00                	mov    (%eax),%al
  800f57:	84 c0                	test   %al,%al
  800f59:	75 e5                	jne    800f40 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f5b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f60:	c9                   	leave  
  800f61:	c3                   	ret    

00800f62 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f62:	55                   	push   %ebp
  800f63:	89 e5                	mov    %esp,%ebp
  800f65:	83 ec 04             	sub    $0x4,%esp
  800f68:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f6b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f6e:	eb 0d                	jmp    800f7d <strfind+0x1b>
		if (*s == c)
  800f70:	8b 45 08             	mov    0x8(%ebp),%eax
  800f73:	8a 00                	mov    (%eax),%al
  800f75:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f78:	74 0e                	je     800f88 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f7a:	ff 45 08             	incl   0x8(%ebp)
  800f7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f80:	8a 00                	mov    (%eax),%al
  800f82:	84 c0                	test   %al,%al
  800f84:	75 ea                	jne    800f70 <strfind+0xe>
  800f86:	eb 01                	jmp    800f89 <strfind+0x27>
		if (*s == c)
			break;
  800f88:	90                   	nop
	return (char *) s;
  800f89:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f8c:	c9                   	leave  
  800f8d:	c3                   	ret    

00800f8e <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f8e:	55                   	push   %ebp
  800f8f:	89 e5                	mov    %esp,%ebp
  800f91:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f94:	8b 45 08             	mov    0x8(%ebp),%eax
  800f97:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f9a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f9e:	76 63                	jbe    801003 <memset+0x75>
		uint64 data_block = c;
  800fa0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fa3:	99                   	cltd   
  800fa4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fa7:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800faa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fad:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fb0:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800fb4:	c1 e0 08             	shl    $0x8,%eax
  800fb7:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fba:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800fbd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc3:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800fc7:	c1 e0 10             	shl    $0x10,%eax
  800fca:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fcd:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800fd0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fd3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fd6:	89 c2                	mov    %eax,%edx
  800fd8:	b8 00 00 00 00       	mov    $0x0,%eax
  800fdd:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fe0:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800fe3:	eb 18                	jmp    800ffd <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800fe5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800fe8:	8d 41 08             	lea    0x8(%ecx),%eax
  800feb:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800fee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ff1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ff4:	89 01                	mov    %eax,(%ecx)
  800ff6:	89 51 04             	mov    %edx,0x4(%ecx)
  800ff9:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800ffd:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801001:	77 e2                	ja     800fe5 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801003:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801007:	74 23                	je     80102c <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801009:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80100c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80100f:	eb 0e                	jmp    80101f <memset+0x91>
			*p8++ = (uint8)c;
  801011:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801014:	8d 50 01             	lea    0x1(%eax),%edx
  801017:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80101a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80101d:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80101f:	8b 45 10             	mov    0x10(%ebp),%eax
  801022:	8d 50 ff             	lea    -0x1(%eax),%edx
  801025:	89 55 10             	mov    %edx,0x10(%ebp)
  801028:	85 c0                	test   %eax,%eax
  80102a:	75 e5                	jne    801011 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80102c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80102f:	c9                   	leave  
  801030:	c3                   	ret    

00801031 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801031:	55                   	push   %ebp
  801032:	89 e5                	mov    %esp,%ebp
  801034:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801037:	8b 45 0c             	mov    0xc(%ebp),%eax
  80103a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80103d:	8b 45 08             	mov    0x8(%ebp),%eax
  801040:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801043:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801047:	76 24                	jbe    80106d <memcpy+0x3c>
		while(n >= 8){
  801049:	eb 1c                	jmp    801067 <memcpy+0x36>
			*d64 = *s64;
  80104b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80104e:	8b 50 04             	mov    0x4(%eax),%edx
  801051:	8b 00                	mov    (%eax),%eax
  801053:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801056:	89 01                	mov    %eax,(%ecx)
  801058:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80105b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80105f:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801063:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801067:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80106b:	77 de                	ja     80104b <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80106d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801071:	74 31                	je     8010a4 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801073:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801076:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801079:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80107c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80107f:	eb 16                	jmp    801097 <memcpy+0x66>
			*d8++ = *s8++;
  801081:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801084:	8d 50 01             	lea    0x1(%eax),%edx
  801087:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80108a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80108d:	8d 4a 01             	lea    0x1(%edx),%ecx
  801090:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801093:	8a 12                	mov    (%edx),%dl
  801095:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801097:	8b 45 10             	mov    0x10(%ebp),%eax
  80109a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80109d:	89 55 10             	mov    %edx,0x10(%ebp)
  8010a0:	85 c0                	test   %eax,%eax
  8010a2:	75 dd                	jne    801081 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8010a4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010a7:	c9                   	leave  
  8010a8:	c3                   	ret    

008010a9 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8010a9:	55                   	push   %ebp
  8010aa:	89 e5                	mov    %esp,%ebp
  8010ac:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8010af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8010b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8010bb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010be:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010c1:	73 50                	jae    801113 <memmove+0x6a>
  8010c3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010c6:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c9:	01 d0                	add    %edx,%eax
  8010cb:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010ce:	76 43                	jbe    801113 <memmove+0x6a>
		s += n;
  8010d0:	8b 45 10             	mov    0x10(%ebp),%eax
  8010d3:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8010d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8010d9:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010dc:	eb 10                	jmp    8010ee <memmove+0x45>
			*--d = *--s;
  8010de:	ff 4d f8             	decl   -0x8(%ebp)
  8010e1:	ff 4d fc             	decl   -0x4(%ebp)
  8010e4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010e7:	8a 10                	mov    (%eax),%dl
  8010e9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ec:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8010ee:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010f4:	89 55 10             	mov    %edx,0x10(%ebp)
  8010f7:	85 c0                	test   %eax,%eax
  8010f9:	75 e3                	jne    8010de <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010fb:	eb 23                	jmp    801120 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010fd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801100:	8d 50 01             	lea    0x1(%eax),%edx
  801103:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801106:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801109:	8d 4a 01             	lea    0x1(%edx),%ecx
  80110c:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80110f:	8a 12                	mov    (%edx),%dl
  801111:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801113:	8b 45 10             	mov    0x10(%ebp),%eax
  801116:	8d 50 ff             	lea    -0x1(%eax),%edx
  801119:	89 55 10             	mov    %edx,0x10(%ebp)
  80111c:	85 c0                	test   %eax,%eax
  80111e:	75 dd                	jne    8010fd <memmove+0x54>
			*d++ = *s++;

	return dst;
  801120:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801123:	c9                   	leave  
  801124:	c3                   	ret    

00801125 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801125:	55                   	push   %ebp
  801126:	89 e5                	mov    %esp,%ebp
  801128:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80112b:	8b 45 08             	mov    0x8(%ebp),%eax
  80112e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801131:	8b 45 0c             	mov    0xc(%ebp),%eax
  801134:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801137:	eb 2a                	jmp    801163 <memcmp+0x3e>
		if (*s1 != *s2)
  801139:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80113c:	8a 10                	mov    (%eax),%dl
  80113e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801141:	8a 00                	mov    (%eax),%al
  801143:	38 c2                	cmp    %al,%dl
  801145:	74 16                	je     80115d <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801147:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80114a:	8a 00                	mov    (%eax),%al
  80114c:	0f b6 d0             	movzbl %al,%edx
  80114f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801152:	8a 00                	mov    (%eax),%al
  801154:	0f b6 c0             	movzbl %al,%eax
  801157:	29 c2                	sub    %eax,%edx
  801159:	89 d0                	mov    %edx,%eax
  80115b:	eb 18                	jmp    801175 <memcmp+0x50>
		s1++, s2++;
  80115d:	ff 45 fc             	incl   -0x4(%ebp)
  801160:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801163:	8b 45 10             	mov    0x10(%ebp),%eax
  801166:	8d 50 ff             	lea    -0x1(%eax),%edx
  801169:	89 55 10             	mov    %edx,0x10(%ebp)
  80116c:	85 c0                	test   %eax,%eax
  80116e:	75 c9                	jne    801139 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801170:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801175:	c9                   	leave  
  801176:	c3                   	ret    

00801177 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801177:	55                   	push   %ebp
  801178:	89 e5                	mov    %esp,%ebp
  80117a:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80117d:	8b 55 08             	mov    0x8(%ebp),%edx
  801180:	8b 45 10             	mov    0x10(%ebp),%eax
  801183:	01 d0                	add    %edx,%eax
  801185:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801188:	eb 15                	jmp    80119f <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80118a:	8b 45 08             	mov    0x8(%ebp),%eax
  80118d:	8a 00                	mov    (%eax),%al
  80118f:	0f b6 d0             	movzbl %al,%edx
  801192:	8b 45 0c             	mov    0xc(%ebp),%eax
  801195:	0f b6 c0             	movzbl %al,%eax
  801198:	39 c2                	cmp    %eax,%edx
  80119a:	74 0d                	je     8011a9 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80119c:	ff 45 08             	incl   0x8(%ebp)
  80119f:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8011a5:	72 e3                	jb     80118a <memfind+0x13>
  8011a7:	eb 01                	jmp    8011aa <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8011a9:	90                   	nop
	return (void *) s;
  8011aa:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011ad:	c9                   	leave  
  8011ae:	c3                   	ret    

008011af <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8011af:	55                   	push   %ebp
  8011b0:	89 e5                	mov    %esp,%ebp
  8011b2:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8011b5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8011bc:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011c3:	eb 03                	jmp    8011c8 <strtol+0x19>
		s++;
  8011c5:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cb:	8a 00                	mov    (%eax),%al
  8011cd:	3c 20                	cmp    $0x20,%al
  8011cf:	74 f4                	je     8011c5 <strtol+0x16>
  8011d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d4:	8a 00                	mov    (%eax),%al
  8011d6:	3c 09                	cmp    $0x9,%al
  8011d8:	74 eb                	je     8011c5 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8011da:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dd:	8a 00                	mov    (%eax),%al
  8011df:	3c 2b                	cmp    $0x2b,%al
  8011e1:	75 05                	jne    8011e8 <strtol+0x39>
		s++;
  8011e3:	ff 45 08             	incl   0x8(%ebp)
  8011e6:	eb 13                	jmp    8011fb <strtol+0x4c>
	else if (*s == '-')
  8011e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011eb:	8a 00                	mov    (%eax),%al
  8011ed:	3c 2d                	cmp    $0x2d,%al
  8011ef:	75 0a                	jne    8011fb <strtol+0x4c>
		s++, neg = 1;
  8011f1:	ff 45 08             	incl   0x8(%ebp)
  8011f4:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011fb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011ff:	74 06                	je     801207 <strtol+0x58>
  801201:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801205:	75 20                	jne    801227 <strtol+0x78>
  801207:	8b 45 08             	mov    0x8(%ebp),%eax
  80120a:	8a 00                	mov    (%eax),%al
  80120c:	3c 30                	cmp    $0x30,%al
  80120e:	75 17                	jne    801227 <strtol+0x78>
  801210:	8b 45 08             	mov    0x8(%ebp),%eax
  801213:	40                   	inc    %eax
  801214:	8a 00                	mov    (%eax),%al
  801216:	3c 78                	cmp    $0x78,%al
  801218:	75 0d                	jne    801227 <strtol+0x78>
		s += 2, base = 16;
  80121a:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80121e:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801225:	eb 28                	jmp    80124f <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801227:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80122b:	75 15                	jne    801242 <strtol+0x93>
  80122d:	8b 45 08             	mov    0x8(%ebp),%eax
  801230:	8a 00                	mov    (%eax),%al
  801232:	3c 30                	cmp    $0x30,%al
  801234:	75 0c                	jne    801242 <strtol+0x93>
		s++, base = 8;
  801236:	ff 45 08             	incl   0x8(%ebp)
  801239:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801240:	eb 0d                	jmp    80124f <strtol+0xa0>
	else if (base == 0)
  801242:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801246:	75 07                	jne    80124f <strtol+0xa0>
		base = 10;
  801248:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80124f:	8b 45 08             	mov    0x8(%ebp),%eax
  801252:	8a 00                	mov    (%eax),%al
  801254:	3c 2f                	cmp    $0x2f,%al
  801256:	7e 19                	jle    801271 <strtol+0xc2>
  801258:	8b 45 08             	mov    0x8(%ebp),%eax
  80125b:	8a 00                	mov    (%eax),%al
  80125d:	3c 39                	cmp    $0x39,%al
  80125f:	7f 10                	jg     801271 <strtol+0xc2>
			dig = *s - '0';
  801261:	8b 45 08             	mov    0x8(%ebp),%eax
  801264:	8a 00                	mov    (%eax),%al
  801266:	0f be c0             	movsbl %al,%eax
  801269:	83 e8 30             	sub    $0x30,%eax
  80126c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80126f:	eb 42                	jmp    8012b3 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801271:	8b 45 08             	mov    0x8(%ebp),%eax
  801274:	8a 00                	mov    (%eax),%al
  801276:	3c 60                	cmp    $0x60,%al
  801278:	7e 19                	jle    801293 <strtol+0xe4>
  80127a:	8b 45 08             	mov    0x8(%ebp),%eax
  80127d:	8a 00                	mov    (%eax),%al
  80127f:	3c 7a                	cmp    $0x7a,%al
  801281:	7f 10                	jg     801293 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801283:	8b 45 08             	mov    0x8(%ebp),%eax
  801286:	8a 00                	mov    (%eax),%al
  801288:	0f be c0             	movsbl %al,%eax
  80128b:	83 e8 57             	sub    $0x57,%eax
  80128e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801291:	eb 20                	jmp    8012b3 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801293:	8b 45 08             	mov    0x8(%ebp),%eax
  801296:	8a 00                	mov    (%eax),%al
  801298:	3c 40                	cmp    $0x40,%al
  80129a:	7e 39                	jle    8012d5 <strtol+0x126>
  80129c:	8b 45 08             	mov    0x8(%ebp),%eax
  80129f:	8a 00                	mov    (%eax),%al
  8012a1:	3c 5a                	cmp    $0x5a,%al
  8012a3:	7f 30                	jg     8012d5 <strtol+0x126>
			dig = *s - 'A' + 10;
  8012a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a8:	8a 00                	mov    (%eax),%al
  8012aa:	0f be c0             	movsbl %al,%eax
  8012ad:	83 e8 37             	sub    $0x37,%eax
  8012b0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8012b3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012b6:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012b9:	7d 19                	jge    8012d4 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8012bb:	ff 45 08             	incl   0x8(%ebp)
  8012be:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012c1:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012c5:	89 c2                	mov    %eax,%edx
  8012c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012ca:	01 d0                	add    %edx,%eax
  8012cc:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012cf:	e9 7b ff ff ff       	jmp    80124f <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8012d4:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8012d5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012d9:	74 08                	je     8012e3 <strtol+0x134>
		*endptr = (char *) s;
  8012db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012de:	8b 55 08             	mov    0x8(%ebp),%edx
  8012e1:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012e3:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012e7:	74 07                	je     8012f0 <strtol+0x141>
  8012e9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ec:	f7 d8                	neg    %eax
  8012ee:	eb 03                	jmp    8012f3 <strtol+0x144>
  8012f0:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012f3:	c9                   	leave  
  8012f4:	c3                   	ret    

008012f5 <ltostr>:

void
ltostr(long value, char *str)
{
  8012f5:	55                   	push   %ebp
  8012f6:	89 e5                	mov    %esp,%ebp
  8012f8:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012fb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801302:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801309:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80130d:	79 13                	jns    801322 <ltostr+0x2d>
	{
		neg = 1;
  80130f:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801316:	8b 45 0c             	mov    0xc(%ebp),%eax
  801319:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80131c:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80131f:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801322:	8b 45 08             	mov    0x8(%ebp),%eax
  801325:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80132a:	99                   	cltd   
  80132b:	f7 f9                	idiv   %ecx
  80132d:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801330:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801333:	8d 50 01             	lea    0x1(%eax),%edx
  801336:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801339:	89 c2                	mov    %eax,%edx
  80133b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80133e:	01 d0                	add    %edx,%eax
  801340:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801343:	83 c2 30             	add    $0x30,%edx
  801346:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801348:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80134b:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801350:	f7 e9                	imul   %ecx
  801352:	c1 fa 02             	sar    $0x2,%edx
  801355:	89 c8                	mov    %ecx,%eax
  801357:	c1 f8 1f             	sar    $0x1f,%eax
  80135a:	29 c2                	sub    %eax,%edx
  80135c:	89 d0                	mov    %edx,%eax
  80135e:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801361:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801365:	75 bb                	jne    801322 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801367:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80136e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801371:	48                   	dec    %eax
  801372:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801375:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801379:	74 3d                	je     8013b8 <ltostr+0xc3>
		start = 1 ;
  80137b:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801382:	eb 34                	jmp    8013b8 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801384:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801387:	8b 45 0c             	mov    0xc(%ebp),%eax
  80138a:	01 d0                	add    %edx,%eax
  80138c:	8a 00                	mov    (%eax),%al
  80138e:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801391:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801394:	8b 45 0c             	mov    0xc(%ebp),%eax
  801397:	01 c2                	add    %eax,%edx
  801399:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80139c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80139f:	01 c8                	add    %ecx,%eax
  8013a1:	8a 00                	mov    (%eax),%al
  8013a3:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8013a5:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8013a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ab:	01 c2                	add    %eax,%edx
  8013ad:	8a 45 eb             	mov    -0x15(%ebp),%al
  8013b0:	88 02                	mov    %al,(%edx)
		start++ ;
  8013b2:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8013b5:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8013b8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013bb:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013be:	7c c4                	jl     801384 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8013c0:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c6:	01 d0                	add    %edx,%eax
  8013c8:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013cb:	90                   	nop
  8013cc:	c9                   	leave  
  8013cd:	c3                   	ret    

008013ce <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013ce:	55                   	push   %ebp
  8013cf:	89 e5                	mov    %esp,%ebp
  8013d1:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8013d4:	ff 75 08             	pushl  0x8(%ebp)
  8013d7:	e8 c4 f9 ff ff       	call   800da0 <strlen>
  8013dc:	83 c4 04             	add    $0x4,%esp
  8013df:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013e2:	ff 75 0c             	pushl  0xc(%ebp)
  8013e5:	e8 b6 f9 ff ff       	call   800da0 <strlen>
  8013ea:	83 c4 04             	add    $0x4,%esp
  8013ed:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8013f0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013f7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013fe:	eb 17                	jmp    801417 <strcconcat+0x49>
		final[s] = str1[s] ;
  801400:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801403:	8b 45 10             	mov    0x10(%ebp),%eax
  801406:	01 c2                	add    %eax,%edx
  801408:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80140b:	8b 45 08             	mov    0x8(%ebp),%eax
  80140e:	01 c8                	add    %ecx,%eax
  801410:	8a 00                	mov    (%eax),%al
  801412:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801414:	ff 45 fc             	incl   -0x4(%ebp)
  801417:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80141a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80141d:	7c e1                	jl     801400 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80141f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801426:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80142d:	eb 1f                	jmp    80144e <strcconcat+0x80>
		final[s++] = str2[i] ;
  80142f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801432:	8d 50 01             	lea    0x1(%eax),%edx
  801435:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801438:	89 c2                	mov    %eax,%edx
  80143a:	8b 45 10             	mov    0x10(%ebp),%eax
  80143d:	01 c2                	add    %eax,%edx
  80143f:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801442:	8b 45 0c             	mov    0xc(%ebp),%eax
  801445:	01 c8                	add    %ecx,%eax
  801447:	8a 00                	mov    (%eax),%al
  801449:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80144b:	ff 45 f8             	incl   -0x8(%ebp)
  80144e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801451:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801454:	7c d9                	jl     80142f <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801456:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801459:	8b 45 10             	mov    0x10(%ebp),%eax
  80145c:	01 d0                	add    %edx,%eax
  80145e:	c6 00 00             	movb   $0x0,(%eax)
}
  801461:	90                   	nop
  801462:	c9                   	leave  
  801463:	c3                   	ret    

00801464 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801464:	55                   	push   %ebp
  801465:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801467:	8b 45 14             	mov    0x14(%ebp),%eax
  80146a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801470:	8b 45 14             	mov    0x14(%ebp),%eax
  801473:	8b 00                	mov    (%eax),%eax
  801475:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80147c:	8b 45 10             	mov    0x10(%ebp),%eax
  80147f:	01 d0                	add    %edx,%eax
  801481:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801487:	eb 0c                	jmp    801495 <strsplit+0x31>
			*string++ = 0;
  801489:	8b 45 08             	mov    0x8(%ebp),%eax
  80148c:	8d 50 01             	lea    0x1(%eax),%edx
  80148f:	89 55 08             	mov    %edx,0x8(%ebp)
  801492:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801495:	8b 45 08             	mov    0x8(%ebp),%eax
  801498:	8a 00                	mov    (%eax),%al
  80149a:	84 c0                	test   %al,%al
  80149c:	74 18                	je     8014b6 <strsplit+0x52>
  80149e:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a1:	8a 00                	mov    (%eax),%al
  8014a3:	0f be c0             	movsbl %al,%eax
  8014a6:	50                   	push   %eax
  8014a7:	ff 75 0c             	pushl  0xc(%ebp)
  8014aa:	e8 83 fa ff ff       	call   800f32 <strchr>
  8014af:	83 c4 08             	add    $0x8,%esp
  8014b2:	85 c0                	test   %eax,%eax
  8014b4:	75 d3                	jne    801489 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8014b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b9:	8a 00                	mov    (%eax),%al
  8014bb:	84 c0                	test   %al,%al
  8014bd:	74 5a                	je     801519 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8014bf:	8b 45 14             	mov    0x14(%ebp),%eax
  8014c2:	8b 00                	mov    (%eax),%eax
  8014c4:	83 f8 0f             	cmp    $0xf,%eax
  8014c7:	75 07                	jne    8014d0 <strsplit+0x6c>
		{
			return 0;
  8014c9:	b8 00 00 00 00       	mov    $0x0,%eax
  8014ce:	eb 66                	jmp    801536 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014d0:	8b 45 14             	mov    0x14(%ebp),%eax
  8014d3:	8b 00                	mov    (%eax),%eax
  8014d5:	8d 48 01             	lea    0x1(%eax),%ecx
  8014d8:	8b 55 14             	mov    0x14(%ebp),%edx
  8014db:	89 0a                	mov    %ecx,(%edx)
  8014dd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014e4:	8b 45 10             	mov    0x10(%ebp),%eax
  8014e7:	01 c2                	add    %eax,%edx
  8014e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ec:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014ee:	eb 03                	jmp    8014f3 <strsplit+0x8f>
			string++;
  8014f0:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f6:	8a 00                	mov    (%eax),%al
  8014f8:	84 c0                	test   %al,%al
  8014fa:	74 8b                	je     801487 <strsplit+0x23>
  8014fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ff:	8a 00                	mov    (%eax),%al
  801501:	0f be c0             	movsbl %al,%eax
  801504:	50                   	push   %eax
  801505:	ff 75 0c             	pushl  0xc(%ebp)
  801508:	e8 25 fa ff ff       	call   800f32 <strchr>
  80150d:	83 c4 08             	add    $0x8,%esp
  801510:	85 c0                	test   %eax,%eax
  801512:	74 dc                	je     8014f0 <strsplit+0x8c>
			string++;
	}
  801514:	e9 6e ff ff ff       	jmp    801487 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801519:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80151a:	8b 45 14             	mov    0x14(%ebp),%eax
  80151d:	8b 00                	mov    (%eax),%eax
  80151f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801526:	8b 45 10             	mov    0x10(%ebp),%eax
  801529:	01 d0                	add    %edx,%eax
  80152b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801531:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801536:	c9                   	leave  
  801537:	c3                   	ret    

00801538 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801538:	55                   	push   %ebp
  801539:	89 e5                	mov    %esp,%ebp
  80153b:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80153e:	8b 45 08             	mov    0x8(%ebp),%eax
  801541:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801544:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80154b:	eb 4a                	jmp    801597 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80154d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801550:	8b 45 08             	mov    0x8(%ebp),%eax
  801553:	01 c2                	add    %eax,%edx
  801555:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801558:	8b 45 0c             	mov    0xc(%ebp),%eax
  80155b:	01 c8                	add    %ecx,%eax
  80155d:	8a 00                	mov    (%eax),%al
  80155f:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801561:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801564:	8b 45 0c             	mov    0xc(%ebp),%eax
  801567:	01 d0                	add    %edx,%eax
  801569:	8a 00                	mov    (%eax),%al
  80156b:	3c 40                	cmp    $0x40,%al
  80156d:	7e 25                	jle    801594 <str2lower+0x5c>
  80156f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801572:	8b 45 0c             	mov    0xc(%ebp),%eax
  801575:	01 d0                	add    %edx,%eax
  801577:	8a 00                	mov    (%eax),%al
  801579:	3c 5a                	cmp    $0x5a,%al
  80157b:	7f 17                	jg     801594 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80157d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801580:	8b 45 08             	mov    0x8(%ebp),%eax
  801583:	01 d0                	add    %edx,%eax
  801585:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801588:	8b 55 08             	mov    0x8(%ebp),%edx
  80158b:	01 ca                	add    %ecx,%edx
  80158d:	8a 12                	mov    (%edx),%dl
  80158f:	83 c2 20             	add    $0x20,%edx
  801592:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801594:	ff 45 fc             	incl   -0x4(%ebp)
  801597:	ff 75 0c             	pushl  0xc(%ebp)
  80159a:	e8 01 f8 ff ff       	call   800da0 <strlen>
  80159f:	83 c4 04             	add    $0x4,%esp
  8015a2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015a5:	7f a6                	jg     80154d <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8015a7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015aa:	c9                   	leave  
  8015ab:	c3                   	ret    

008015ac <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8015ac:	55                   	push   %ebp
  8015ad:	89 e5                	mov    %esp,%ebp
  8015af:	57                   	push   %edi
  8015b0:	56                   	push   %esi
  8015b1:	53                   	push   %ebx
  8015b2:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8015b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015bb:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8015be:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8015c1:	8b 7d 18             	mov    0x18(%ebp),%edi
  8015c4:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8015c7:	cd 30                	int    $0x30
  8015c9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8015cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8015cf:	83 c4 10             	add    $0x10,%esp
  8015d2:	5b                   	pop    %ebx
  8015d3:	5e                   	pop    %esi
  8015d4:	5f                   	pop    %edi
  8015d5:	5d                   	pop    %ebp
  8015d6:	c3                   	ret    

008015d7 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8015d7:	55                   	push   %ebp
  8015d8:	89 e5                	mov    %esp,%ebp
  8015da:	83 ec 04             	sub    $0x4,%esp
  8015dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8015e0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8015e3:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8015e6:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8015ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ed:	6a 00                	push   $0x0
  8015ef:	51                   	push   %ecx
  8015f0:	52                   	push   %edx
  8015f1:	ff 75 0c             	pushl  0xc(%ebp)
  8015f4:	50                   	push   %eax
  8015f5:	6a 00                	push   $0x0
  8015f7:	e8 b0 ff ff ff       	call   8015ac <syscall>
  8015fc:	83 c4 18             	add    $0x18,%esp
}
  8015ff:	90                   	nop
  801600:	c9                   	leave  
  801601:	c3                   	ret    

00801602 <sys_cgetc>:

int
sys_cgetc(void)
{
  801602:	55                   	push   %ebp
  801603:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801605:	6a 00                	push   $0x0
  801607:	6a 00                	push   $0x0
  801609:	6a 00                	push   $0x0
  80160b:	6a 00                	push   $0x0
  80160d:	6a 00                	push   $0x0
  80160f:	6a 02                	push   $0x2
  801611:	e8 96 ff ff ff       	call   8015ac <syscall>
  801616:	83 c4 18             	add    $0x18,%esp
}
  801619:	c9                   	leave  
  80161a:	c3                   	ret    

0080161b <sys_lock_cons>:

void sys_lock_cons(void)
{
  80161b:	55                   	push   %ebp
  80161c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80161e:	6a 00                	push   $0x0
  801620:	6a 00                	push   $0x0
  801622:	6a 00                	push   $0x0
  801624:	6a 00                	push   $0x0
  801626:	6a 00                	push   $0x0
  801628:	6a 03                	push   $0x3
  80162a:	e8 7d ff ff ff       	call   8015ac <syscall>
  80162f:	83 c4 18             	add    $0x18,%esp
}
  801632:	90                   	nop
  801633:	c9                   	leave  
  801634:	c3                   	ret    

00801635 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801635:	55                   	push   %ebp
  801636:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801638:	6a 00                	push   $0x0
  80163a:	6a 00                	push   $0x0
  80163c:	6a 00                	push   $0x0
  80163e:	6a 00                	push   $0x0
  801640:	6a 00                	push   $0x0
  801642:	6a 04                	push   $0x4
  801644:	e8 63 ff ff ff       	call   8015ac <syscall>
  801649:	83 c4 18             	add    $0x18,%esp
}
  80164c:	90                   	nop
  80164d:	c9                   	leave  
  80164e:	c3                   	ret    

0080164f <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80164f:	55                   	push   %ebp
  801650:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801652:	8b 55 0c             	mov    0xc(%ebp),%edx
  801655:	8b 45 08             	mov    0x8(%ebp),%eax
  801658:	6a 00                	push   $0x0
  80165a:	6a 00                	push   $0x0
  80165c:	6a 00                	push   $0x0
  80165e:	52                   	push   %edx
  80165f:	50                   	push   %eax
  801660:	6a 08                	push   $0x8
  801662:	e8 45 ff ff ff       	call   8015ac <syscall>
  801667:	83 c4 18             	add    $0x18,%esp
}
  80166a:	c9                   	leave  
  80166b:	c3                   	ret    

0080166c <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80166c:	55                   	push   %ebp
  80166d:	89 e5                	mov    %esp,%ebp
  80166f:	56                   	push   %esi
  801670:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801671:	8b 75 18             	mov    0x18(%ebp),%esi
  801674:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801677:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80167a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80167d:	8b 45 08             	mov    0x8(%ebp),%eax
  801680:	56                   	push   %esi
  801681:	53                   	push   %ebx
  801682:	51                   	push   %ecx
  801683:	52                   	push   %edx
  801684:	50                   	push   %eax
  801685:	6a 09                	push   $0x9
  801687:	e8 20 ff ff ff       	call   8015ac <syscall>
  80168c:	83 c4 18             	add    $0x18,%esp
}
  80168f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801692:	5b                   	pop    %ebx
  801693:	5e                   	pop    %esi
  801694:	5d                   	pop    %ebp
  801695:	c3                   	ret    

00801696 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801696:	55                   	push   %ebp
  801697:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801699:	6a 00                	push   $0x0
  80169b:	6a 00                	push   $0x0
  80169d:	6a 00                	push   $0x0
  80169f:	6a 00                	push   $0x0
  8016a1:	ff 75 08             	pushl  0x8(%ebp)
  8016a4:	6a 0a                	push   $0xa
  8016a6:	e8 01 ff ff ff       	call   8015ac <syscall>
  8016ab:	83 c4 18             	add    $0x18,%esp
}
  8016ae:	c9                   	leave  
  8016af:	c3                   	ret    

008016b0 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8016b0:	55                   	push   %ebp
  8016b1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8016b3:	6a 00                	push   $0x0
  8016b5:	6a 00                	push   $0x0
  8016b7:	6a 00                	push   $0x0
  8016b9:	ff 75 0c             	pushl  0xc(%ebp)
  8016bc:	ff 75 08             	pushl  0x8(%ebp)
  8016bf:	6a 0b                	push   $0xb
  8016c1:	e8 e6 fe ff ff       	call   8015ac <syscall>
  8016c6:	83 c4 18             	add    $0x18,%esp
}
  8016c9:	c9                   	leave  
  8016ca:	c3                   	ret    

008016cb <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8016cb:	55                   	push   %ebp
  8016cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8016ce:	6a 00                	push   $0x0
  8016d0:	6a 00                	push   $0x0
  8016d2:	6a 00                	push   $0x0
  8016d4:	6a 00                	push   $0x0
  8016d6:	6a 00                	push   $0x0
  8016d8:	6a 0c                	push   $0xc
  8016da:	e8 cd fe ff ff       	call   8015ac <syscall>
  8016df:	83 c4 18             	add    $0x18,%esp
}
  8016e2:	c9                   	leave  
  8016e3:	c3                   	ret    

008016e4 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8016e4:	55                   	push   %ebp
  8016e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8016e7:	6a 00                	push   $0x0
  8016e9:	6a 00                	push   $0x0
  8016eb:	6a 00                	push   $0x0
  8016ed:	6a 00                	push   $0x0
  8016ef:	6a 00                	push   $0x0
  8016f1:	6a 0d                	push   $0xd
  8016f3:	e8 b4 fe ff ff       	call   8015ac <syscall>
  8016f8:	83 c4 18             	add    $0x18,%esp
}
  8016fb:	c9                   	leave  
  8016fc:	c3                   	ret    

008016fd <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8016fd:	55                   	push   %ebp
  8016fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801700:	6a 00                	push   $0x0
  801702:	6a 00                	push   $0x0
  801704:	6a 00                	push   $0x0
  801706:	6a 00                	push   $0x0
  801708:	6a 00                	push   $0x0
  80170a:	6a 0e                	push   $0xe
  80170c:	e8 9b fe ff ff       	call   8015ac <syscall>
  801711:	83 c4 18             	add    $0x18,%esp
}
  801714:	c9                   	leave  
  801715:	c3                   	ret    

00801716 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801716:	55                   	push   %ebp
  801717:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801719:	6a 00                	push   $0x0
  80171b:	6a 00                	push   $0x0
  80171d:	6a 00                	push   $0x0
  80171f:	6a 00                	push   $0x0
  801721:	6a 00                	push   $0x0
  801723:	6a 0f                	push   $0xf
  801725:	e8 82 fe ff ff       	call   8015ac <syscall>
  80172a:	83 c4 18             	add    $0x18,%esp
}
  80172d:	c9                   	leave  
  80172e:	c3                   	ret    

0080172f <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80172f:	55                   	push   %ebp
  801730:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801732:	6a 00                	push   $0x0
  801734:	6a 00                	push   $0x0
  801736:	6a 00                	push   $0x0
  801738:	6a 00                	push   $0x0
  80173a:	ff 75 08             	pushl  0x8(%ebp)
  80173d:	6a 10                	push   $0x10
  80173f:	e8 68 fe ff ff       	call   8015ac <syscall>
  801744:	83 c4 18             	add    $0x18,%esp
}
  801747:	c9                   	leave  
  801748:	c3                   	ret    

00801749 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801749:	55                   	push   %ebp
  80174a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80174c:	6a 00                	push   $0x0
  80174e:	6a 00                	push   $0x0
  801750:	6a 00                	push   $0x0
  801752:	6a 00                	push   $0x0
  801754:	6a 00                	push   $0x0
  801756:	6a 11                	push   $0x11
  801758:	e8 4f fe ff ff       	call   8015ac <syscall>
  80175d:	83 c4 18             	add    $0x18,%esp
}
  801760:	90                   	nop
  801761:	c9                   	leave  
  801762:	c3                   	ret    

00801763 <sys_cputc>:

void
sys_cputc(const char c)
{
  801763:	55                   	push   %ebp
  801764:	89 e5                	mov    %esp,%ebp
  801766:	83 ec 04             	sub    $0x4,%esp
  801769:	8b 45 08             	mov    0x8(%ebp),%eax
  80176c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80176f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801773:	6a 00                	push   $0x0
  801775:	6a 00                	push   $0x0
  801777:	6a 00                	push   $0x0
  801779:	6a 00                	push   $0x0
  80177b:	50                   	push   %eax
  80177c:	6a 01                	push   $0x1
  80177e:	e8 29 fe ff ff       	call   8015ac <syscall>
  801783:	83 c4 18             	add    $0x18,%esp
}
  801786:	90                   	nop
  801787:	c9                   	leave  
  801788:	c3                   	ret    

00801789 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801789:	55                   	push   %ebp
  80178a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80178c:	6a 00                	push   $0x0
  80178e:	6a 00                	push   $0x0
  801790:	6a 00                	push   $0x0
  801792:	6a 00                	push   $0x0
  801794:	6a 00                	push   $0x0
  801796:	6a 14                	push   $0x14
  801798:	e8 0f fe ff ff       	call   8015ac <syscall>
  80179d:	83 c4 18             	add    $0x18,%esp
}
  8017a0:	90                   	nop
  8017a1:	c9                   	leave  
  8017a2:	c3                   	ret    

008017a3 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8017a3:	55                   	push   %ebp
  8017a4:	89 e5                	mov    %esp,%ebp
  8017a6:	83 ec 04             	sub    $0x4,%esp
  8017a9:	8b 45 10             	mov    0x10(%ebp),%eax
  8017ac:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8017af:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8017b2:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8017b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b9:	6a 00                	push   $0x0
  8017bb:	51                   	push   %ecx
  8017bc:	52                   	push   %edx
  8017bd:	ff 75 0c             	pushl  0xc(%ebp)
  8017c0:	50                   	push   %eax
  8017c1:	6a 15                	push   $0x15
  8017c3:	e8 e4 fd ff ff       	call   8015ac <syscall>
  8017c8:	83 c4 18             	add    $0x18,%esp
}
  8017cb:	c9                   	leave  
  8017cc:	c3                   	ret    

008017cd <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8017cd:	55                   	push   %ebp
  8017ce:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8017d0:	8b 55 10             	mov    0x10(%ebp),%edx
  8017d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017d6:	6a 00                	push   $0x0
  8017d8:	6a 00                	push   $0x0
  8017da:	52                   	push   %edx
  8017db:	50                   	push   %eax
  8017dc:	ff 75 08             	pushl  0x8(%ebp)
  8017df:	6a 16                	push   $0x16
  8017e1:	e8 c6 fd ff ff       	call   8015ac <syscall>
  8017e6:	83 c4 18             	add    $0x18,%esp
}
  8017e9:	c9                   	leave  
  8017ea:	c3                   	ret    

008017eb <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8017eb:	55                   	push   %ebp
  8017ec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017ee:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f4:	6a 00                	push   $0x0
  8017f6:	6a 00                	push   $0x0
  8017f8:	6a 00                	push   $0x0
  8017fa:	52                   	push   %edx
  8017fb:	50                   	push   %eax
  8017fc:	6a 17                	push   $0x17
  8017fe:	e8 a9 fd ff ff       	call   8015ac <syscall>
  801803:	83 c4 18             	add    $0x18,%esp
}
  801806:	c9                   	leave  
  801807:	c3                   	ret    

00801808 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801808:	55                   	push   %ebp
  801809:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80180b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80180e:	8b 45 08             	mov    0x8(%ebp),%eax
  801811:	6a 00                	push   $0x0
  801813:	6a 00                	push   $0x0
  801815:	6a 00                	push   $0x0
  801817:	52                   	push   %edx
  801818:	50                   	push   %eax
  801819:	6a 18                	push   $0x18
  80181b:	e8 8c fd ff ff       	call   8015ac <syscall>
  801820:	83 c4 18             	add    $0x18,%esp
}
  801823:	c9                   	leave  
  801824:	c3                   	ret    

00801825 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801825:	55                   	push   %ebp
  801826:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801828:	8b 45 08             	mov    0x8(%ebp),%eax
  80182b:	6a 00                	push   $0x0
  80182d:	ff 75 14             	pushl  0x14(%ebp)
  801830:	ff 75 10             	pushl  0x10(%ebp)
  801833:	ff 75 0c             	pushl  0xc(%ebp)
  801836:	50                   	push   %eax
  801837:	6a 19                	push   $0x19
  801839:	e8 6e fd ff ff       	call   8015ac <syscall>
  80183e:	83 c4 18             	add    $0x18,%esp
}
  801841:	c9                   	leave  
  801842:	c3                   	ret    

00801843 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801843:	55                   	push   %ebp
  801844:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801846:	8b 45 08             	mov    0x8(%ebp),%eax
  801849:	6a 00                	push   $0x0
  80184b:	6a 00                	push   $0x0
  80184d:	6a 00                	push   $0x0
  80184f:	6a 00                	push   $0x0
  801851:	50                   	push   %eax
  801852:	6a 1a                	push   $0x1a
  801854:	e8 53 fd ff ff       	call   8015ac <syscall>
  801859:	83 c4 18             	add    $0x18,%esp
}
  80185c:	90                   	nop
  80185d:	c9                   	leave  
  80185e:	c3                   	ret    

0080185f <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80185f:	55                   	push   %ebp
  801860:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801862:	8b 45 08             	mov    0x8(%ebp),%eax
  801865:	6a 00                	push   $0x0
  801867:	6a 00                	push   $0x0
  801869:	6a 00                	push   $0x0
  80186b:	6a 00                	push   $0x0
  80186d:	50                   	push   %eax
  80186e:	6a 1b                	push   $0x1b
  801870:	e8 37 fd ff ff       	call   8015ac <syscall>
  801875:	83 c4 18             	add    $0x18,%esp
}
  801878:	c9                   	leave  
  801879:	c3                   	ret    

0080187a <sys_getenvid>:

int32 sys_getenvid(void)
{
  80187a:	55                   	push   %ebp
  80187b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80187d:	6a 00                	push   $0x0
  80187f:	6a 00                	push   $0x0
  801881:	6a 00                	push   $0x0
  801883:	6a 00                	push   $0x0
  801885:	6a 00                	push   $0x0
  801887:	6a 05                	push   $0x5
  801889:	e8 1e fd ff ff       	call   8015ac <syscall>
  80188e:	83 c4 18             	add    $0x18,%esp
}
  801891:	c9                   	leave  
  801892:	c3                   	ret    

00801893 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801893:	55                   	push   %ebp
  801894:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801896:	6a 00                	push   $0x0
  801898:	6a 00                	push   $0x0
  80189a:	6a 00                	push   $0x0
  80189c:	6a 00                	push   $0x0
  80189e:	6a 00                	push   $0x0
  8018a0:	6a 06                	push   $0x6
  8018a2:	e8 05 fd ff ff       	call   8015ac <syscall>
  8018a7:	83 c4 18             	add    $0x18,%esp
}
  8018aa:	c9                   	leave  
  8018ab:	c3                   	ret    

008018ac <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8018ac:	55                   	push   %ebp
  8018ad:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8018af:	6a 00                	push   $0x0
  8018b1:	6a 00                	push   $0x0
  8018b3:	6a 00                	push   $0x0
  8018b5:	6a 00                	push   $0x0
  8018b7:	6a 00                	push   $0x0
  8018b9:	6a 07                	push   $0x7
  8018bb:	e8 ec fc ff ff       	call   8015ac <syscall>
  8018c0:	83 c4 18             	add    $0x18,%esp
}
  8018c3:	c9                   	leave  
  8018c4:	c3                   	ret    

008018c5 <sys_exit_env>:


void sys_exit_env(void)
{
  8018c5:	55                   	push   %ebp
  8018c6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8018c8:	6a 00                	push   $0x0
  8018ca:	6a 00                	push   $0x0
  8018cc:	6a 00                	push   $0x0
  8018ce:	6a 00                	push   $0x0
  8018d0:	6a 00                	push   $0x0
  8018d2:	6a 1c                	push   $0x1c
  8018d4:	e8 d3 fc ff ff       	call   8015ac <syscall>
  8018d9:	83 c4 18             	add    $0x18,%esp
}
  8018dc:	90                   	nop
  8018dd:	c9                   	leave  
  8018de:	c3                   	ret    

008018df <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8018df:	55                   	push   %ebp
  8018e0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8018e2:	6a 00                	push   $0x0
  8018e4:	6a 00                	push   $0x0
  8018e6:	ff 75 10             	pushl  0x10(%ebp)
  8018e9:	ff 75 0c             	pushl  0xc(%ebp)
  8018ec:	ff 75 08             	pushl  0x8(%ebp)
  8018ef:	6a 13                	push   $0x13
  8018f1:	e8 b6 fc ff ff       	call   8015ac <syscall>
  8018f6:	83 c4 18             	add    $0x18,%esp
	return ;
  8018f9:	90                   	nop
}
  8018fa:	c9                   	leave  
  8018fb:	c3                   	ret    

008018fc <sys_rcr2>:
uint32 sys_rcr2()
{
  8018fc:	55                   	push   %ebp
  8018fd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8018ff:	6a 00                	push   $0x0
  801901:	6a 00                	push   $0x0
  801903:	6a 00                	push   $0x0
  801905:	6a 00                	push   $0x0
  801907:	6a 00                	push   $0x0
  801909:	6a 1e                	push   $0x1e
  80190b:	e8 9c fc ff ff       	call   8015ac <syscall>
  801910:	83 c4 18             	add    $0x18,%esp
}
  801913:	c9                   	leave  
  801914:	c3                   	ret    

00801915 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801915:	55                   	push   %ebp
  801916:	89 e5                	mov    %esp,%ebp
  801918:	83 ec 04             	sub    $0x4,%esp
  80191b:	8b 45 08             	mov    0x8(%ebp),%eax
  80191e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801921:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801925:	6a 00                	push   $0x0
  801927:	6a 00                	push   $0x0
  801929:	6a 00                	push   $0x0
  80192b:	6a 00                	push   $0x0
  80192d:	50                   	push   %eax
  80192e:	6a 1f                	push   $0x1f
  801930:	e8 77 fc ff ff       	call   8015ac <syscall>
  801935:	83 c4 18             	add    $0x18,%esp
	return ;
  801938:	90                   	nop
}
  801939:	c9                   	leave  
  80193a:	c3                   	ret    

0080193b <rsttst>:
void rsttst()
{
  80193b:	55                   	push   %ebp
  80193c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80193e:	6a 00                	push   $0x0
  801940:	6a 00                	push   $0x0
  801942:	6a 00                	push   $0x0
  801944:	6a 00                	push   $0x0
  801946:	6a 00                	push   $0x0
  801948:	6a 21                	push   $0x21
  80194a:	e8 5d fc ff ff       	call   8015ac <syscall>
  80194f:	83 c4 18             	add    $0x18,%esp
	return ;
  801952:	90                   	nop
}
  801953:	c9                   	leave  
  801954:	c3                   	ret    

00801955 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801955:	55                   	push   %ebp
  801956:	89 e5                	mov    %esp,%ebp
  801958:	83 ec 04             	sub    $0x4,%esp
  80195b:	8b 45 14             	mov    0x14(%ebp),%eax
  80195e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801961:	8b 55 18             	mov    0x18(%ebp),%edx
  801964:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801968:	52                   	push   %edx
  801969:	50                   	push   %eax
  80196a:	ff 75 10             	pushl  0x10(%ebp)
  80196d:	ff 75 0c             	pushl  0xc(%ebp)
  801970:	ff 75 08             	pushl  0x8(%ebp)
  801973:	6a 20                	push   $0x20
  801975:	e8 32 fc ff ff       	call   8015ac <syscall>
  80197a:	83 c4 18             	add    $0x18,%esp
	return ;
  80197d:	90                   	nop
}
  80197e:	c9                   	leave  
  80197f:	c3                   	ret    

00801980 <chktst>:
void chktst(uint32 n)
{
  801980:	55                   	push   %ebp
  801981:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801983:	6a 00                	push   $0x0
  801985:	6a 00                	push   $0x0
  801987:	6a 00                	push   $0x0
  801989:	6a 00                	push   $0x0
  80198b:	ff 75 08             	pushl  0x8(%ebp)
  80198e:	6a 22                	push   $0x22
  801990:	e8 17 fc ff ff       	call   8015ac <syscall>
  801995:	83 c4 18             	add    $0x18,%esp
	return ;
  801998:	90                   	nop
}
  801999:	c9                   	leave  
  80199a:	c3                   	ret    

0080199b <inctst>:

void inctst()
{
  80199b:	55                   	push   %ebp
  80199c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80199e:	6a 00                	push   $0x0
  8019a0:	6a 00                	push   $0x0
  8019a2:	6a 00                	push   $0x0
  8019a4:	6a 00                	push   $0x0
  8019a6:	6a 00                	push   $0x0
  8019a8:	6a 23                	push   $0x23
  8019aa:	e8 fd fb ff ff       	call   8015ac <syscall>
  8019af:	83 c4 18             	add    $0x18,%esp
	return ;
  8019b2:	90                   	nop
}
  8019b3:	c9                   	leave  
  8019b4:	c3                   	ret    

008019b5 <gettst>:
uint32 gettst()
{
  8019b5:	55                   	push   %ebp
  8019b6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8019b8:	6a 00                	push   $0x0
  8019ba:	6a 00                	push   $0x0
  8019bc:	6a 00                	push   $0x0
  8019be:	6a 00                	push   $0x0
  8019c0:	6a 00                	push   $0x0
  8019c2:	6a 24                	push   $0x24
  8019c4:	e8 e3 fb ff ff       	call   8015ac <syscall>
  8019c9:	83 c4 18             	add    $0x18,%esp
}
  8019cc:	c9                   	leave  
  8019cd:	c3                   	ret    

008019ce <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8019ce:	55                   	push   %ebp
  8019cf:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8019d1:	6a 00                	push   $0x0
  8019d3:	6a 00                	push   $0x0
  8019d5:	6a 00                	push   $0x0
  8019d7:	6a 00                	push   $0x0
  8019d9:	6a 00                	push   $0x0
  8019db:	6a 25                	push   $0x25
  8019dd:	e8 ca fb ff ff       	call   8015ac <syscall>
  8019e2:	83 c4 18             	add    $0x18,%esp
  8019e5:	a3 a4 f0 80 00       	mov    %eax,0x80f0a4
	return uheapPlaceStrategy ;
  8019ea:	a1 a4 f0 80 00       	mov    0x80f0a4,%eax
}
  8019ef:	c9                   	leave  
  8019f0:	c3                   	ret    

008019f1 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8019f1:	55                   	push   %ebp
  8019f2:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8019f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f7:	a3 a4 f0 80 00       	mov    %eax,0x80f0a4
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8019fc:	6a 00                	push   $0x0
  8019fe:	6a 00                	push   $0x0
  801a00:	6a 00                	push   $0x0
  801a02:	6a 00                	push   $0x0
  801a04:	ff 75 08             	pushl  0x8(%ebp)
  801a07:	6a 26                	push   $0x26
  801a09:	e8 9e fb ff ff       	call   8015ac <syscall>
  801a0e:	83 c4 18             	add    $0x18,%esp
	return ;
  801a11:	90                   	nop
}
  801a12:	c9                   	leave  
  801a13:	c3                   	ret    

00801a14 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801a14:	55                   	push   %ebp
  801a15:	89 e5                	mov    %esp,%ebp
  801a17:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801a18:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801a1b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801a1e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a21:	8b 45 08             	mov    0x8(%ebp),%eax
  801a24:	6a 00                	push   $0x0
  801a26:	53                   	push   %ebx
  801a27:	51                   	push   %ecx
  801a28:	52                   	push   %edx
  801a29:	50                   	push   %eax
  801a2a:	6a 27                	push   $0x27
  801a2c:	e8 7b fb ff ff       	call   8015ac <syscall>
  801a31:	83 c4 18             	add    $0x18,%esp
}
  801a34:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801a37:	c9                   	leave  
  801a38:	c3                   	ret    

00801a39 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801a39:	55                   	push   %ebp
  801a3a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801a3c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a3f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a42:	6a 00                	push   $0x0
  801a44:	6a 00                	push   $0x0
  801a46:	6a 00                	push   $0x0
  801a48:	52                   	push   %edx
  801a49:	50                   	push   %eax
  801a4a:	6a 28                	push   $0x28
  801a4c:	e8 5b fb ff ff       	call   8015ac <syscall>
  801a51:	83 c4 18             	add    $0x18,%esp
}
  801a54:	c9                   	leave  
  801a55:	c3                   	ret    

00801a56 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801a56:	55                   	push   %ebp
  801a57:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801a59:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801a5c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a5f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a62:	6a 00                	push   $0x0
  801a64:	51                   	push   %ecx
  801a65:	ff 75 10             	pushl  0x10(%ebp)
  801a68:	52                   	push   %edx
  801a69:	50                   	push   %eax
  801a6a:	6a 29                	push   $0x29
  801a6c:	e8 3b fb ff ff       	call   8015ac <syscall>
  801a71:	83 c4 18             	add    $0x18,%esp
}
  801a74:	c9                   	leave  
  801a75:	c3                   	ret    

00801a76 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801a76:	55                   	push   %ebp
  801a77:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801a79:	6a 00                	push   $0x0
  801a7b:	6a 00                	push   $0x0
  801a7d:	ff 75 10             	pushl  0x10(%ebp)
  801a80:	ff 75 0c             	pushl  0xc(%ebp)
  801a83:	ff 75 08             	pushl  0x8(%ebp)
  801a86:	6a 12                	push   $0x12
  801a88:	e8 1f fb ff ff       	call   8015ac <syscall>
  801a8d:	83 c4 18             	add    $0x18,%esp
	return ;
  801a90:	90                   	nop
}
  801a91:	c9                   	leave  
  801a92:	c3                   	ret    

00801a93 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a93:	55                   	push   %ebp
  801a94:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a96:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a99:	8b 45 08             	mov    0x8(%ebp),%eax
  801a9c:	6a 00                	push   $0x0
  801a9e:	6a 00                	push   $0x0
  801aa0:	6a 00                	push   $0x0
  801aa2:	52                   	push   %edx
  801aa3:	50                   	push   %eax
  801aa4:	6a 2a                	push   $0x2a
  801aa6:	e8 01 fb ff ff       	call   8015ac <syscall>
  801aab:	83 c4 18             	add    $0x18,%esp
	return;
  801aae:	90                   	nop
}
  801aaf:	c9                   	leave  
  801ab0:	c3                   	ret    

00801ab1 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801ab1:	55                   	push   %ebp
  801ab2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801ab4:	6a 00                	push   $0x0
  801ab6:	6a 00                	push   $0x0
  801ab8:	6a 00                	push   $0x0
  801aba:	6a 00                	push   $0x0
  801abc:	6a 00                	push   $0x0
  801abe:	6a 2b                	push   $0x2b
  801ac0:	e8 e7 fa ff ff       	call   8015ac <syscall>
  801ac5:	83 c4 18             	add    $0x18,%esp
}
  801ac8:	c9                   	leave  
  801ac9:	c3                   	ret    

00801aca <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801aca:	55                   	push   %ebp
  801acb:	89 e5                	mov    %esp,%ebp
  801acd:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801ad0:	83 ec 04             	sub    $0x4,%esp
  801ad3:	68 e8 26 80 00       	push   $0x8026e8
  801ad8:	68 0a 01 00 00       	push   $0x10a
  801add:	68 f8 26 80 00       	push   $0x8026f8
  801ae2:	e8 12 e9 ff ff       	call   8003f9 <_panic>

00801ae7 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801ae7:	55                   	push   %ebp
  801ae8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801aea:	6a 00                	push   $0x0
  801aec:	6a 00                	push   $0x0
  801aee:	6a 00                	push   $0x0
  801af0:	ff 75 0c             	pushl  0xc(%ebp)
  801af3:	ff 75 08             	pushl  0x8(%ebp)
  801af6:	6a 33                	push   $0x33
  801af8:	e8 af fa ff ff       	call   8015ac <syscall>
  801afd:	83 c4 18             	add    $0x18,%esp
	return;
  801b00:	90                   	nop
}
  801b01:	c9                   	leave  
  801b02:	c3                   	ret    

00801b03 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801b03:	55                   	push   %ebp
  801b04:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801b06:	6a 00                	push   $0x0
  801b08:	6a 00                	push   $0x0
  801b0a:	6a 00                	push   $0x0
  801b0c:	ff 75 0c             	pushl  0xc(%ebp)
  801b0f:	ff 75 08             	pushl  0x8(%ebp)
  801b12:	6a 34                	push   $0x34
  801b14:	e8 93 fa ff ff       	call   8015ac <syscall>
  801b19:	83 c4 18             	add    $0x18,%esp
	return ;
  801b1c:	90                   	nop
}
  801b1d:	c9                   	leave  
  801b1e:	c3                   	ret    
  801b1f:	90                   	nop

00801b20 <__udivdi3>:
  801b20:	55                   	push   %ebp
  801b21:	57                   	push   %edi
  801b22:	56                   	push   %esi
  801b23:	53                   	push   %ebx
  801b24:	83 ec 1c             	sub    $0x1c,%esp
  801b27:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801b2b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801b2f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b33:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801b37:	89 ca                	mov    %ecx,%edx
  801b39:	89 f8                	mov    %edi,%eax
  801b3b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801b3f:	85 f6                	test   %esi,%esi
  801b41:	75 2d                	jne    801b70 <__udivdi3+0x50>
  801b43:	39 cf                	cmp    %ecx,%edi
  801b45:	77 65                	ja     801bac <__udivdi3+0x8c>
  801b47:	89 fd                	mov    %edi,%ebp
  801b49:	85 ff                	test   %edi,%edi
  801b4b:	75 0b                	jne    801b58 <__udivdi3+0x38>
  801b4d:	b8 01 00 00 00       	mov    $0x1,%eax
  801b52:	31 d2                	xor    %edx,%edx
  801b54:	f7 f7                	div    %edi
  801b56:	89 c5                	mov    %eax,%ebp
  801b58:	31 d2                	xor    %edx,%edx
  801b5a:	89 c8                	mov    %ecx,%eax
  801b5c:	f7 f5                	div    %ebp
  801b5e:	89 c1                	mov    %eax,%ecx
  801b60:	89 d8                	mov    %ebx,%eax
  801b62:	f7 f5                	div    %ebp
  801b64:	89 cf                	mov    %ecx,%edi
  801b66:	89 fa                	mov    %edi,%edx
  801b68:	83 c4 1c             	add    $0x1c,%esp
  801b6b:	5b                   	pop    %ebx
  801b6c:	5e                   	pop    %esi
  801b6d:	5f                   	pop    %edi
  801b6e:	5d                   	pop    %ebp
  801b6f:	c3                   	ret    
  801b70:	39 ce                	cmp    %ecx,%esi
  801b72:	77 28                	ja     801b9c <__udivdi3+0x7c>
  801b74:	0f bd fe             	bsr    %esi,%edi
  801b77:	83 f7 1f             	xor    $0x1f,%edi
  801b7a:	75 40                	jne    801bbc <__udivdi3+0x9c>
  801b7c:	39 ce                	cmp    %ecx,%esi
  801b7e:	72 0a                	jb     801b8a <__udivdi3+0x6a>
  801b80:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801b84:	0f 87 9e 00 00 00    	ja     801c28 <__udivdi3+0x108>
  801b8a:	b8 01 00 00 00       	mov    $0x1,%eax
  801b8f:	89 fa                	mov    %edi,%edx
  801b91:	83 c4 1c             	add    $0x1c,%esp
  801b94:	5b                   	pop    %ebx
  801b95:	5e                   	pop    %esi
  801b96:	5f                   	pop    %edi
  801b97:	5d                   	pop    %ebp
  801b98:	c3                   	ret    
  801b99:	8d 76 00             	lea    0x0(%esi),%esi
  801b9c:	31 ff                	xor    %edi,%edi
  801b9e:	31 c0                	xor    %eax,%eax
  801ba0:	89 fa                	mov    %edi,%edx
  801ba2:	83 c4 1c             	add    $0x1c,%esp
  801ba5:	5b                   	pop    %ebx
  801ba6:	5e                   	pop    %esi
  801ba7:	5f                   	pop    %edi
  801ba8:	5d                   	pop    %ebp
  801ba9:	c3                   	ret    
  801baa:	66 90                	xchg   %ax,%ax
  801bac:	89 d8                	mov    %ebx,%eax
  801bae:	f7 f7                	div    %edi
  801bb0:	31 ff                	xor    %edi,%edi
  801bb2:	89 fa                	mov    %edi,%edx
  801bb4:	83 c4 1c             	add    $0x1c,%esp
  801bb7:	5b                   	pop    %ebx
  801bb8:	5e                   	pop    %esi
  801bb9:	5f                   	pop    %edi
  801bba:	5d                   	pop    %ebp
  801bbb:	c3                   	ret    
  801bbc:	bd 20 00 00 00       	mov    $0x20,%ebp
  801bc1:	89 eb                	mov    %ebp,%ebx
  801bc3:	29 fb                	sub    %edi,%ebx
  801bc5:	89 f9                	mov    %edi,%ecx
  801bc7:	d3 e6                	shl    %cl,%esi
  801bc9:	89 c5                	mov    %eax,%ebp
  801bcb:	88 d9                	mov    %bl,%cl
  801bcd:	d3 ed                	shr    %cl,%ebp
  801bcf:	89 e9                	mov    %ebp,%ecx
  801bd1:	09 f1                	or     %esi,%ecx
  801bd3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801bd7:	89 f9                	mov    %edi,%ecx
  801bd9:	d3 e0                	shl    %cl,%eax
  801bdb:	89 c5                	mov    %eax,%ebp
  801bdd:	89 d6                	mov    %edx,%esi
  801bdf:	88 d9                	mov    %bl,%cl
  801be1:	d3 ee                	shr    %cl,%esi
  801be3:	89 f9                	mov    %edi,%ecx
  801be5:	d3 e2                	shl    %cl,%edx
  801be7:	8b 44 24 08          	mov    0x8(%esp),%eax
  801beb:	88 d9                	mov    %bl,%cl
  801bed:	d3 e8                	shr    %cl,%eax
  801bef:	09 c2                	or     %eax,%edx
  801bf1:	89 d0                	mov    %edx,%eax
  801bf3:	89 f2                	mov    %esi,%edx
  801bf5:	f7 74 24 0c          	divl   0xc(%esp)
  801bf9:	89 d6                	mov    %edx,%esi
  801bfb:	89 c3                	mov    %eax,%ebx
  801bfd:	f7 e5                	mul    %ebp
  801bff:	39 d6                	cmp    %edx,%esi
  801c01:	72 19                	jb     801c1c <__udivdi3+0xfc>
  801c03:	74 0b                	je     801c10 <__udivdi3+0xf0>
  801c05:	89 d8                	mov    %ebx,%eax
  801c07:	31 ff                	xor    %edi,%edi
  801c09:	e9 58 ff ff ff       	jmp    801b66 <__udivdi3+0x46>
  801c0e:	66 90                	xchg   %ax,%ax
  801c10:	8b 54 24 08          	mov    0x8(%esp),%edx
  801c14:	89 f9                	mov    %edi,%ecx
  801c16:	d3 e2                	shl    %cl,%edx
  801c18:	39 c2                	cmp    %eax,%edx
  801c1a:	73 e9                	jae    801c05 <__udivdi3+0xe5>
  801c1c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801c1f:	31 ff                	xor    %edi,%edi
  801c21:	e9 40 ff ff ff       	jmp    801b66 <__udivdi3+0x46>
  801c26:	66 90                	xchg   %ax,%ax
  801c28:	31 c0                	xor    %eax,%eax
  801c2a:	e9 37 ff ff ff       	jmp    801b66 <__udivdi3+0x46>
  801c2f:	90                   	nop

00801c30 <__umoddi3>:
  801c30:	55                   	push   %ebp
  801c31:	57                   	push   %edi
  801c32:	56                   	push   %esi
  801c33:	53                   	push   %ebx
  801c34:	83 ec 1c             	sub    $0x1c,%esp
  801c37:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801c3b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801c3f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801c43:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801c47:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801c4b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801c4f:	89 f3                	mov    %esi,%ebx
  801c51:	89 fa                	mov    %edi,%edx
  801c53:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c57:	89 34 24             	mov    %esi,(%esp)
  801c5a:	85 c0                	test   %eax,%eax
  801c5c:	75 1a                	jne    801c78 <__umoddi3+0x48>
  801c5e:	39 f7                	cmp    %esi,%edi
  801c60:	0f 86 a2 00 00 00    	jbe    801d08 <__umoddi3+0xd8>
  801c66:	89 c8                	mov    %ecx,%eax
  801c68:	89 f2                	mov    %esi,%edx
  801c6a:	f7 f7                	div    %edi
  801c6c:	89 d0                	mov    %edx,%eax
  801c6e:	31 d2                	xor    %edx,%edx
  801c70:	83 c4 1c             	add    $0x1c,%esp
  801c73:	5b                   	pop    %ebx
  801c74:	5e                   	pop    %esi
  801c75:	5f                   	pop    %edi
  801c76:	5d                   	pop    %ebp
  801c77:	c3                   	ret    
  801c78:	39 f0                	cmp    %esi,%eax
  801c7a:	0f 87 ac 00 00 00    	ja     801d2c <__umoddi3+0xfc>
  801c80:	0f bd e8             	bsr    %eax,%ebp
  801c83:	83 f5 1f             	xor    $0x1f,%ebp
  801c86:	0f 84 ac 00 00 00    	je     801d38 <__umoddi3+0x108>
  801c8c:	bf 20 00 00 00       	mov    $0x20,%edi
  801c91:	29 ef                	sub    %ebp,%edi
  801c93:	89 fe                	mov    %edi,%esi
  801c95:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801c99:	89 e9                	mov    %ebp,%ecx
  801c9b:	d3 e0                	shl    %cl,%eax
  801c9d:	89 d7                	mov    %edx,%edi
  801c9f:	89 f1                	mov    %esi,%ecx
  801ca1:	d3 ef                	shr    %cl,%edi
  801ca3:	09 c7                	or     %eax,%edi
  801ca5:	89 e9                	mov    %ebp,%ecx
  801ca7:	d3 e2                	shl    %cl,%edx
  801ca9:	89 14 24             	mov    %edx,(%esp)
  801cac:	89 d8                	mov    %ebx,%eax
  801cae:	d3 e0                	shl    %cl,%eax
  801cb0:	89 c2                	mov    %eax,%edx
  801cb2:	8b 44 24 08          	mov    0x8(%esp),%eax
  801cb6:	d3 e0                	shl    %cl,%eax
  801cb8:	89 44 24 04          	mov    %eax,0x4(%esp)
  801cbc:	8b 44 24 08          	mov    0x8(%esp),%eax
  801cc0:	89 f1                	mov    %esi,%ecx
  801cc2:	d3 e8                	shr    %cl,%eax
  801cc4:	09 d0                	or     %edx,%eax
  801cc6:	d3 eb                	shr    %cl,%ebx
  801cc8:	89 da                	mov    %ebx,%edx
  801cca:	f7 f7                	div    %edi
  801ccc:	89 d3                	mov    %edx,%ebx
  801cce:	f7 24 24             	mull   (%esp)
  801cd1:	89 c6                	mov    %eax,%esi
  801cd3:	89 d1                	mov    %edx,%ecx
  801cd5:	39 d3                	cmp    %edx,%ebx
  801cd7:	0f 82 87 00 00 00    	jb     801d64 <__umoddi3+0x134>
  801cdd:	0f 84 91 00 00 00    	je     801d74 <__umoddi3+0x144>
  801ce3:	8b 54 24 04          	mov    0x4(%esp),%edx
  801ce7:	29 f2                	sub    %esi,%edx
  801ce9:	19 cb                	sbb    %ecx,%ebx
  801ceb:	89 d8                	mov    %ebx,%eax
  801ced:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801cf1:	d3 e0                	shl    %cl,%eax
  801cf3:	89 e9                	mov    %ebp,%ecx
  801cf5:	d3 ea                	shr    %cl,%edx
  801cf7:	09 d0                	or     %edx,%eax
  801cf9:	89 e9                	mov    %ebp,%ecx
  801cfb:	d3 eb                	shr    %cl,%ebx
  801cfd:	89 da                	mov    %ebx,%edx
  801cff:	83 c4 1c             	add    $0x1c,%esp
  801d02:	5b                   	pop    %ebx
  801d03:	5e                   	pop    %esi
  801d04:	5f                   	pop    %edi
  801d05:	5d                   	pop    %ebp
  801d06:	c3                   	ret    
  801d07:	90                   	nop
  801d08:	89 fd                	mov    %edi,%ebp
  801d0a:	85 ff                	test   %edi,%edi
  801d0c:	75 0b                	jne    801d19 <__umoddi3+0xe9>
  801d0e:	b8 01 00 00 00       	mov    $0x1,%eax
  801d13:	31 d2                	xor    %edx,%edx
  801d15:	f7 f7                	div    %edi
  801d17:	89 c5                	mov    %eax,%ebp
  801d19:	89 f0                	mov    %esi,%eax
  801d1b:	31 d2                	xor    %edx,%edx
  801d1d:	f7 f5                	div    %ebp
  801d1f:	89 c8                	mov    %ecx,%eax
  801d21:	f7 f5                	div    %ebp
  801d23:	89 d0                	mov    %edx,%eax
  801d25:	e9 44 ff ff ff       	jmp    801c6e <__umoddi3+0x3e>
  801d2a:	66 90                	xchg   %ax,%ax
  801d2c:	89 c8                	mov    %ecx,%eax
  801d2e:	89 f2                	mov    %esi,%edx
  801d30:	83 c4 1c             	add    $0x1c,%esp
  801d33:	5b                   	pop    %ebx
  801d34:	5e                   	pop    %esi
  801d35:	5f                   	pop    %edi
  801d36:	5d                   	pop    %ebp
  801d37:	c3                   	ret    
  801d38:	3b 04 24             	cmp    (%esp),%eax
  801d3b:	72 06                	jb     801d43 <__umoddi3+0x113>
  801d3d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801d41:	77 0f                	ja     801d52 <__umoddi3+0x122>
  801d43:	89 f2                	mov    %esi,%edx
  801d45:	29 f9                	sub    %edi,%ecx
  801d47:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801d4b:	89 14 24             	mov    %edx,(%esp)
  801d4e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801d52:	8b 44 24 04          	mov    0x4(%esp),%eax
  801d56:	8b 14 24             	mov    (%esp),%edx
  801d59:	83 c4 1c             	add    $0x1c,%esp
  801d5c:	5b                   	pop    %ebx
  801d5d:	5e                   	pop    %esi
  801d5e:	5f                   	pop    %edi
  801d5f:	5d                   	pop    %ebp
  801d60:	c3                   	ret    
  801d61:	8d 76 00             	lea    0x0(%esi),%esi
  801d64:	2b 04 24             	sub    (%esp),%eax
  801d67:	19 fa                	sbb    %edi,%edx
  801d69:	89 d1                	mov    %edx,%ecx
  801d6b:	89 c6                	mov    %eax,%esi
  801d6d:	e9 71 ff ff ff       	jmp    801ce3 <__umoddi3+0xb3>
  801d72:	66 90                	xchg   %ax,%ax
  801d74:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801d78:	72 ea                	jb     801d64 <__umoddi3+0x134>
  801d7a:	89 d9                	mov    %ebx,%ecx
  801d7c:	e9 62 ff ff ff       	jmp    801ce3 <__umoddi3+0xb3>
