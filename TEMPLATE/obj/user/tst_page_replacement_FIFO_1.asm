
obj/user/tst_page_replacement_FIFO_1:     file format elf32-i386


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
  800031:	e8 25 01 00 00       	call   80015b <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
} ;

extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 28             	sub    $0x28,%esp
	printStats = 0;
  80003e:	c7 05 8c 30 80 00 00 	movl   $0x0,0x80308c
  800045:	00 00 00 
	//("STEP 0: checking Initial WS entries ...\n");
	bool found ;

#if USE_KHEAP
	{
		found = sys_check_WS_list(expectedInitialVAs, 11, 0x800000, 1);
  800048:	6a 01                	push   $0x1
  80004a:	68 00 00 80 00       	push   $0x800000
  80004f:	6a 0b                	push   $0xb
  800051:	68 20 30 80 00       	push   $0x803020
  800056:	e8 d9 19 00 00       	call   801a34 <sys_check_WS_list>
  80005b:	83 c4 10             	add    $0x10,%esp
  80005e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (found != 1) panic("INITIAL PAGE WS entry checking failed! Review size of the WS!!\n*****IF CORRECT, CHECK THE ISSUE WITH THE STAFF*****");
  800061:	83 7d ec 01          	cmpl   $0x1,-0x14(%ebp)
  800065:	74 14                	je     80007b <_main+0x43>
  800067:	83 ec 04             	sub    $0x4,%esp
  80006a:	68 80 1d 80 00       	push   $0x801d80
  80006f:	6a 22                	push   $0x22
  800071:	68 f4 1d 80 00       	push   $0x801df4
  800076:	e8 5c 03 00 00       	call   8003d7 <_panic>
	}
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif

	int freePages = sys_calculate_free_frames();
  80007b:	e8 29 16 00 00       	call   8016a9 <sys_calculate_free_frames>
  800080:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages();
  800083:	e8 6c 16 00 00       	call   8016f4 <sys_pf_calculate_allocated_pages>
  800088:	89 45 e4             	mov    %eax,-0x1c(%ebp)

	//Reading (Not Modified)
	char garbage1 = __arr__[PAGE_SIZE*11-1];
  80008b:	a0 df e0 80 00       	mov    0x80e0df,%al
  800090:	88 45 e3             	mov    %al,-0x1d(%ebp)
	char garbage2 = __arr__[PAGE_SIZE*12-1];
  800093:	a0 df f0 80 00       	mov    0x80f0df,%al
  800098:	88 45 e2             	mov    %al,-0x1e(%ebp)
	char garbage4,garbage5;
	//Writing (Modified)
	int i;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  80009b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8000a2:	eb 26                	jmp    8000ca <_main+0x92>
	{
		__arr__[i] = 'A' ;
  8000a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000a7:	05 e0 30 80 00       	add    $0x8030e0,%eax
  8000ac:	c6 00 41             	movb   $0x41,(%eax)
		/*2016: this BUGGY line is REMOVED el7! it overwrites the KERNEL CODE :( !!!*/
		//*__ptr__ = *__ptr__2 ;
		//__ptr__++ ; __ptr__2++ ;
		/*==========================================================================*/
		//always use pages at 0x801000 and 0x804000
		garbage4 = *__ptr__ ;
  8000af:	a1 00 30 80 00       	mov    0x803000,%eax
  8000b4:	8a 00                	mov    (%eax),%al
  8000b6:	88 45 f7             	mov    %al,-0x9(%ebp)
		garbage5 = *__ptr__2 ;
  8000b9:	a1 04 30 80 00       	mov    0x803004,%eax
  8000be:	8a 00                	mov    (%eax),%al
  8000c0:	88 45 f6             	mov    %al,-0xa(%ebp)
	char garbage1 = __arr__[PAGE_SIZE*11-1];
	char garbage2 = __arr__[PAGE_SIZE*12-1];
	char garbage4,garbage5;
	//Writing (Modified)
	int i;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  8000c3:	81 45 f0 00 08 00 00 	addl   $0x800,-0x10(%ebp)
  8000ca:	81 7d f0 ff 9f 00 00 	cmpl   $0x9fff,-0x10(%ebp)
  8000d1:	7e d1                	jle    8000a4 <_main+0x6c>
	}

	//===================
	//cprintf("Checking PAGE FIFO algorithm... \n");
	{
		found = sys_check_WS_list(expectedFinalVAs, 11, 0x807000, 1);
  8000d3:	6a 01                	push   $0x1
  8000d5:	68 00 70 80 00       	push   $0x807000
  8000da:	6a 0b                	push   $0xb
  8000dc:	68 60 30 80 00       	push   $0x803060
  8000e1:	e8 4e 19 00 00       	call   801a34 <sys_check_WS_list>
  8000e6:	83 c4 10             	add    $0x10,%esp
  8000e9:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (found != 1) panic("Page FIFO algo failed.. trace it by printing WS before and after page fault");
  8000ec:	83 7d ec 01          	cmpl   $0x1,-0x14(%ebp)
  8000f0:	74 14                	je     800106 <_main+0xce>
  8000f2:	83 ec 04             	sub    $0x4,%esp
  8000f5:	68 18 1e 80 00       	push   $0x801e18
  8000fa:	6a 41                	push   $0x41
  8000fc:	68 f4 1d 80 00       	push   $0x801df4
  800101:	e8 d1 02 00 00       	call   8003d7 <_panic>
	}
	{
		if (garbage4 != *__ptr__) panic("test failed!");
  800106:	a1 00 30 80 00       	mov    0x803000,%eax
  80010b:	8a 00                	mov    (%eax),%al
  80010d:	3a 45 f7             	cmp    -0x9(%ebp),%al
  800110:	74 14                	je     800126 <_main+0xee>
  800112:	83 ec 04             	sub    $0x4,%esp
  800115:	68 64 1e 80 00       	push   $0x801e64
  80011a:	6a 44                	push   $0x44
  80011c:	68 f4 1d 80 00       	push   $0x801df4
  800121:	e8 b1 02 00 00       	call   8003d7 <_panic>
		if (garbage5 != *__ptr__2) panic("test failed!");
  800126:	a1 04 30 80 00       	mov    0x803004,%eax
  80012b:	8a 00                	mov    (%eax),%al
  80012d:	3a 45 f6             	cmp    -0xa(%ebp),%al
  800130:	74 14                	je     800146 <_main+0x10e>
  800132:	83 ec 04             	sub    $0x4,%esp
  800135:	68 64 1e 80 00       	push   $0x801e64
  80013a:	6a 45                	push   $0x45
  80013c:	68 f4 1d 80 00       	push   $0x801df4
  800141:	e8 91 02 00 00       	call   8003d7 <_panic>
	}
	cprintf_colored(TEXT_light_green, "%~\nCongratulations!! test PAGE replacement [FIFO 1] is completed successfully\n");
  800146:	83 ec 08             	sub    $0x8,%esp
  800149:	68 74 1e 80 00       	push   $0x801e74
  80014e:	6a 0a                	push   $0xa
  800150:	e8 7d 05 00 00       	call   8006d2 <cprintf_colored>
  800155:	83 c4 10             	add    $0x10,%esp

	return;
  800158:	90                   	nop
}
  800159:	c9                   	leave  
  80015a:	c3                   	ret    

0080015b <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80015b:	55                   	push   %ebp
  80015c:	89 e5                	mov    %esp,%ebp
  80015e:	57                   	push   %edi
  80015f:	56                   	push   %esi
  800160:	53                   	push   %ebx
  800161:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800167:	e8 05 17 00 00       	call   801871 <sys_getenvindex>
  80016c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80016f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800172:	89 d0                	mov    %edx,%eax
  800174:	c1 e0 03             	shl    $0x3,%eax
  800177:	01 d0                	add    %edx,%eax
  800179:	c1 e0 05             	shl    $0x5,%eax
  80017c:	01 d0                	add    %edx,%eax
  80017e:	c1 e0 04             	shl    $0x4,%eax
  800181:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800186:	a3 a0 30 80 00       	mov    %eax,0x8030a0

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80018b:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  800190:	8a 40 10             	mov    0x10(%eax),%al
  800193:	84 c0                	test   %al,%al
  800195:	74 0d                	je     8001a4 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800197:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80019c:	83 c0 10             	add    $0x10,%eax
  80019f:	a3 90 30 80 00       	mov    %eax,0x803090

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001a4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8001a8:	7e 0a                	jle    8001b4 <libmain+0x59>
		binaryname = argv[0];
  8001aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001ad:	8b 00                	mov    (%eax),%eax
  8001af:	a3 90 30 80 00       	mov    %eax,0x803090

	// call user main routine
	_main(argc, argv);
  8001b4:	83 ec 08             	sub    $0x8,%esp
  8001b7:	ff 75 0c             	pushl  0xc(%ebp)
  8001ba:	ff 75 08             	pushl  0x8(%ebp)
  8001bd:	e8 76 fe ff ff       	call   800038 <_main>
  8001c2:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8001c5:	a1 8c 30 80 00       	mov    0x80308c,%eax
  8001ca:	85 c0                	test   %eax,%eax
  8001cc:	0f 84 d3 01 00 00    	je     8003a5 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001d2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001d8:	bb 3f 20 80 00       	mov    $0x80203f,%ebx
  8001dd:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001e2:	89 c7                	mov    %eax,%edi
  8001e4:	89 de                	mov    %ebx,%esi
  8001e6:	89 d1                	mov    %edx,%ecx
  8001e8:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001ea:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8001f0:	b9 56 00 00 00       	mov    $0x56,%ecx
  8001f5:	b0 00                	mov    $0x0,%al
  8001f7:	89 d7                	mov    %edx,%edi
  8001f9:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8001fb:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800202:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800205:	83 ec 08             	sub    $0x8,%esp
  800208:	50                   	push   %eax
  800209:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80020f:	50                   	push   %eax
  800210:	e8 5c 18 00 00       	call   801a71 <sys_utilities>
  800215:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800218:	e8 dc 13 00 00       	call   8015f9 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80021d:	83 ec 0c             	sub    $0xc,%esp
  800220:	68 dc 1e 80 00       	push   $0x801edc
  800225:	e8 7b 04 00 00       	call   8006a5 <cprintf>
  80022a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80022d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800230:	85 c0                	test   %eax,%eax
  800232:	74 58                	je     80028c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800234:	e8 56 18 00 00       	call   801a8f <sys_get_optimal_num_faults>
  800239:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80023c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800242:	bb a3 20 80 00       	mov    $0x8020a3,%ebx
  800247:	ba 11 00 00 00       	mov    $0x11,%edx
  80024c:	89 c7                	mov    %eax,%edi
  80024e:	89 de                	mov    %ebx,%esi
  800250:	89 d1                	mov    %edx,%ecx
  800252:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800254:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800257:	b9 53 00 00 00       	mov    $0x53,%ecx
  80025c:	b0 00                	mov    $0x0,%al
  80025e:	89 d7                	mov    %edx,%edi
  800260:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800262:	83 ec 08             	sub    $0x8,%esp
  800265:	ff 75 dc             	pushl  -0x24(%ebp)
  800268:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80026e:	50                   	push   %eax
  80026f:	e8 fd 17 00 00       	call   801a71 <sys_utilities>
  800274:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800277:	83 ec 08             	sub    $0x8,%esp
  80027a:	ff 75 dc             	pushl  -0x24(%ebp)
  80027d:	68 04 1f 80 00       	push   $0x801f04
  800282:	e8 1e 04 00 00       	call   8006a5 <cprintf>
  800287:	83 c4 10             	add    $0x10,%esp
  80028a:	eb 59                	jmp    8002e5 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80028c:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  800291:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800297:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80029c:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002a2:	83 ec 04             	sub    $0x4,%esp
  8002a5:	52                   	push   %edx
  8002a6:	50                   	push   %eax
  8002a7:	68 28 1f 80 00       	push   $0x801f28
  8002ac:	e8 f4 03 00 00       	call   8006a5 <cprintf>
  8002b1:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002b4:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8002b9:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8002bf:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8002c4:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8002ca:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8002cf:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002d5:	51                   	push   %ecx
  8002d6:	52                   	push   %edx
  8002d7:	50                   	push   %eax
  8002d8:	68 54 1f 80 00       	push   $0x801f54
  8002dd:	e8 c3 03 00 00       	call   8006a5 <cprintf>
  8002e2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002e5:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8002ea:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8002f0:	83 ec 08             	sub    $0x8,%esp
  8002f3:	50                   	push   %eax
  8002f4:	68 b1 1f 80 00       	push   $0x801fb1
  8002f9:	e8 a7 03 00 00       	call   8006a5 <cprintf>
  8002fe:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800301:	83 ec 0c             	sub    $0xc,%esp
  800304:	68 ca 1f 80 00       	push   $0x801fca
  800309:	e8 97 03 00 00       	call   8006a5 <cprintf>
  80030e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800311:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800318:	eb 28                	jmp    800342 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80031a:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80031f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800322:	81 c2 74 04 00 00    	add    $0x474,%edx
  800328:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80032b:	83 ec 04             	sub    $0x4,%esp
  80032e:	50                   	push   %eax
  80032f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800332:	68 e6 1f 80 00       	push   $0x801fe6
  800337:	e8 69 03 00 00       	call   8006a5 <cprintf>
  80033c:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80033f:	ff 45 e4             	incl   -0x1c(%ebp)
  800342:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800346:	7e d2                	jle    80031a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800348:	83 ec 0c             	sub    $0xc,%esp
  80034b:	68 f5 1f 80 00       	push   $0x801ff5
  800350:	e8 50 03 00 00       	call   8006a5 <cprintf>
  800355:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800358:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80035d:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800363:	83 ec 08             	sub    $0x8,%esp
  800366:	50                   	push   %eax
  800367:	68 fc 1f 80 00       	push   $0x801ffc
  80036c:	e8 34 03 00 00       	call   8006a5 <cprintf>
  800371:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800374:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  800379:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80037f:	83 ec 08             	sub    $0x8,%esp
  800382:	50                   	push   %eax
  800383:	68 1c 20 80 00       	push   $0x80201c
  800388:	e8 18 03 00 00       	call   8006a5 <cprintf>
  80038d:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800390:	83 ec 0c             	sub    $0xc,%esp
  800393:	68 dc 1e 80 00       	push   $0x801edc
  800398:	e8 08 03 00 00       	call   8006a5 <cprintf>
  80039d:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003a0:	e8 6e 12 00 00       	call   801613 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003a5:	e8 1f 00 00 00       	call   8003c9 <exit>
}
  8003aa:	90                   	nop
  8003ab:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003ae:	5b                   	pop    %ebx
  8003af:	5e                   	pop    %esi
  8003b0:	5f                   	pop    %edi
  8003b1:	5d                   	pop    %ebp
  8003b2:	c3                   	ret    

008003b3 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003b3:	55                   	push   %ebp
  8003b4:	89 e5                	mov    %esp,%ebp
  8003b6:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003b9:	83 ec 0c             	sub    $0xc,%esp
  8003bc:	6a 00                	push   $0x0
  8003be:	e8 7a 14 00 00       	call   80183d <sys_destroy_env>
  8003c3:	83 c4 10             	add    $0x10,%esp
}
  8003c6:	90                   	nop
  8003c7:	c9                   	leave  
  8003c8:	c3                   	ret    

008003c9 <exit>:

void
exit(void)
{
  8003c9:	55                   	push   %ebp
  8003ca:	89 e5                	mov    %esp,%ebp
  8003cc:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003cf:	e8 cf 14 00 00       	call   8018a3 <sys_exit_env>
}
  8003d4:	90                   	nop
  8003d5:	c9                   	leave  
  8003d6:	c3                   	ret    

008003d7 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8003d7:	55                   	push   %ebp
  8003d8:	89 e5                	mov    %esp,%ebp
  8003da:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003dd:	8d 45 10             	lea    0x10(%ebp),%eax
  8003e0:	83 c0 04             	add    $0x4,%eax
  8003e3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003e6:	a1 c8 f1 80 00       	mov    0x80f1c8,%eax
  8003eb:	85 c0                	test   %eax,%eax
  8003ed:	74 16                	je     800405 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8003ef:	a1 c8 f1 80 00       	mov    0x80f1c8,%eax
  8003f4:	83 ec 08             	sub    $0x8,%esp
  8003f7:	50                   	push   %eax
  8003f8:	68 08 21 80 00       	push   $0x802108
  8003fd:	e8 a3 02 00 00       	call   8006a5 <cprintf>
  800402:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800405:	a1 90 30 80 00       	mov    0x803090,%eax
  80040a:	83 ec 0c             	sub    $0xc,%esp
  80040d:	ff 75 0c             	pushl  0xc(%ebp)
  800410:	ff 75 08             	pushl  0x8(%ebp)
  800413:	50                   	push   %eax
  800414:	68 10 21 80 00       	push   $0x802110
  800419:	6a 74                	push   $0x74
  80041b:	e8 b2 02 00 00       	call   8006d2 <cprintf_colored>
  800420:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800423:	8b 45 10             	mov    0x10(%ebp),%eax
  800426:	83 ec 08             	sub    $0x8,%esp
  800429:	ff 75 f4             	pushl  -0xc(%ebp)
  80042c:	50                   	push   %eax
  80042d:	e8 04 02 00 00       	call   800636 <vcprintf>
  800432:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800435:	83 ec 08             	sub    $0x8,%esp
  800438:	6a 00                	push   $0x0
  80043a:	68 38 21 80 00       	push   $0x802138
  80043f:	e8 f2 01 00 00       	call   800636 <vcprintf>
  800444:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800447:	e8 7d ff ff ff       	call   8003c9 <exit>

	// should not return here
	while (1) ;
  80044c:	eb fe                	jmp    80044c <_panic+0x75>

0080044e <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80044e:	55                   	push   %ebp
  80044f:	89 e5                	mov    %esp,%ebp
  800451:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800454:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  800459:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80045f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800462:	39 c2                	cmp    %eax,%edx
  800464:	74 14                	je     80047a <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800466:	83 ec 04             	sub    $0x4,%esp
  800469:	68 3c 21 80 00       	push   $0x80213c
  80046e:	6a 26                	push   $0x26
  800470:	68 88 21 80 00       	push   $0x802188
  800475:	e8 5d ff ff ff       	call   8003d7 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80047a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800481:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800488:	e9 c5 00 00 00       	jmp    800552 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80048d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800490:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800497:	8b 45 08             	mov    0x8(%ebp),%eax
  80049a:	01 d0                	add    %edx,%eax
  80049c:	8b 00                	mov    (%eax),%eax
  80049e:	85 c0                	test   %eax,%eax
  8004a0:	75 08                	jne    8004aa <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8004a2:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8004a5:	e9 a5 00 00 00       	jmp    80054f <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8004aa:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004b1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8004b8:	eb 69                	jmp    800523 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8004ba:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8004bf:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004c5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004c8:	89 d0                	mov    %edx,%eax
  8004ca:	01 c0                	add    %eax,%eax
  8004cc:	01 d0                	add    %edx,%eax
  8004ce:	c1 e0 03             	shl    $0x3,%eax
  8004d1:	01 c8                	add    %ecx,%eax
  8004d3:	8a 40 04             	mov    0x4(%eax),%al
  8004d6:	84 c0                	test   %al,%al
  8004d8:	75 46                	jne    800520 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004da:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8004df:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004e5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004e8:	89 d0                	mov    %edx,%eax
  8004ea:	01 c0                	add    %eax,%eax
  8004ec:	01 d0                	add    %edx,%eax
  8004ee:	c1 e0 03             	shl    $0x3,%eax
  8004f1:	01 c8                	add    %ecx,%eax
  8004f3:	8b 00                	mov    (%eax),%eax
  8004f5:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8004f8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004fb:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800500:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800502:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800505:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80050c:	8b 45 08             	mov    0x8(%ebp),%eax
  80050f:	01 c8                	add    %ecx,%eax
  800511:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800513:	39 c2                	cmp    %eax,%edx
  800515:	75 09                	jne    800520 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800517:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80051e:	eb 15                	jmp    800535 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800520:	ff 45 e8             	incl   -0x18(%ebp)
  800523:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  800528:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80052e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800531:	39 c2                	cmp    %eax,%edx
  800533:	77 85                	ja     8004ba <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800535:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800539:	75 14                	jne    80054f <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80053b:	83 ec 04             	sub    $0x4,%esp
  80053e:	68 94 21 80 00       	push   $0x802194
  800543:	6a 3a                	push   $0x3a
  800545:	68 88 21 80 00       	push   $0x802188
  80054a:	e8 88 fe ff ff       	call   8003d7 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80054f:	ff 45 f0             	incl   -0x10(%ebp)
  800552:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800555:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800558:	0f 8c 2f ff ff ff    	jl     80048d <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80055e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800565:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80056c:	eb 26                	jmp    800594 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80056e:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  800573:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800579:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80057c:	89 d0                	mov    %edx,%eax
  80057e:	01 c0                	add    %eax,%eax
  800580:	01 d0                	add    %edx,%eax
  800582:	c1 e0 03             	shl    $0x3,%eax
  800585:	01 c8                	add    %ecx,%eax
  800587:	8a 40 04             	mov    0x4(%eax),%al
  80058a:	3c 01                	cmp    $0x1,%al
  80058c:	75 03                	jne    800591 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80058e:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800591:	ff 45 e0             	incl   -0x20(%ebp)
  800594:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  800599:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80059f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005a2:	39 c2                	cmp    %eax,%edx
  8005a4:	77 c8                	ja     80056e <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8005a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005a9:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005ac:	74 14                	je     8005c2 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8005ae:	83 ec 04             	sub    $0x4,%esp
  8005b1:	68 e8 21 80 00       	push   $0x8021e8
  8005b6:	6a 44                	push   $0x44
  8005b8:	68 88 21 80 00       	push   $0x802188
  8005bd:	e8 15 fe ff ff       	call   8003d7 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8005c2:	90                   	nop
  8005c3:	c9                   	leave  
  8005c4:	c3                   	ret    

008005c5 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8005c5:	55                   	push   %ebp
  8005c6:	89 e5                	mov    %esp,%ebp
  8005c8:	53                   	push   %ebx
  8005c9:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8005cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005cf:	8b 00                	mov    (%eax),%eax
  8005d1:	8d 48 01             	lea    0x1(%eax),%ecx
  8005d4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005d7:	89 0a                	mov    %ecx,(%edx)
  8005d9:	8b 55 08             	mov    0x8(%ebp),%edx
  8005dc:	88 d1                	mov    %dl,%cl
  8005de:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005e1:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005e8:	8b 00                	mov    (%eax),%eax
  8005ea:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005ef:	75 30                	jne    800621 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005f1:	8b 15 cc f1 80 00    	mov    0x80f1cc,%edx
  8005f7:	a0 c0 30 80 00       	mov    0x8030c0,%al
  8005fc:	0f b6 c0             	movzbl %al,%eax
  8005ff:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800602:	8b 09                	mov    (%ecx),%ecx
  800604:	89 cb                	mov    %ecx,%ebx
  800606:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800609:	83 c1 08             	add    $0x8,%ecx
  80060c:	52                   	push   %edx
  80060d:	50                   	push   %eax
  80060e:	53                   	push   %ebx
  80060f:	51                   	push   %ecx
  800610:	e8 a0 0f 00 00       	call   8015b5 <sys_cputs>
  800615:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800618:	8b 45 0c             	mov    0xc(%ebp),%eax
  80061b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800621:	8b 45 0c             	mov    0xc(%ebp),%eax
  800624:	8b 40 04             	mov    0x4(%eax),%eax
  800627:	8d 50 01             	lea    0x1(%eax),%edx
  80062a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80062d:	89 50 04             	mov    %edx,0x4(%eax)
}
  800630:	90                   	nop
  800631:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800634:	c9                   	leave  
  800635:	c3                   	ret    

00800636 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800636:	55                   	push   %ebp
  800637:	89 e5                	mov    %esp,%ebp
  800639:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80063f:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800646:	00 00 00 
	b.cnt = 0;
  800649:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800650:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800653:	ff 75 0c             	pushl  0xc(%ebp)
  800656:	ff 75 08             	pushl  0x8(%ebp)
  800659:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80065f:	50                   	push   %eax
  800660:	68 c5 05 80 00       	push   $0x8005c5
  800665:	e8 5a 02 00 00       	call   8008c4 <vprintfmt>
  80066a:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80066d:	8b 15 cc f1 80 00    	mov    0x80f1cc,%edx
  800673:	a0 c0 30 80 00       	mov    0x8030c0,%al
  800678:	0f b6 c0             	movzbl %al,%eax
  80067b:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800681:	52                   	push   %edx
  800682:	50                   	push   %eax
  800683:	51                   	push   %ecx
  800684:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80068a:	83 c0 08             	add    $0x8,%eax
  80068d:	50                   	push   %eax
  80068e:	e8 22 0f 00 00       	call   8015b5 <sys_cputs>
  800693:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800696:	c6 05 c0 30 80 00 00 	movb   $0x0,0x8030c0
	return b.cnt;
  80069d:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8006a3:	c9                   	leave  
  8006a4:	c3                   	ret    

008006a5 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8006a5:	55                   	push   %ebp
  8006a6:	89 e5                	mov    %esp,%ebp
  8006a8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006ab:	c6 05 c0 30 80 00 01 	movb   $0x1,0x8030c0
	va_start(ap, fmt);
  8006b2:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006b5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8006bb:	83 ec 08             	sub    $0x8,%esp
  8006be:	ff 75 f4             	pushl  -0xc(%ebp)
  8006c1:	50                   	push   %eax
  8006c2:	e8 6f ff ff ff       	call   800636 <vcprintf>
  8006c7:	83 c4 10             	add    $0x10,%esp
  8006ca:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8006cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006d0:	c9                   	leave  
  8006d1:	c3                   	ret    

008006d2 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8006d2:	55                   	push   %ebp
  8006d3:	89 e5                	mov    %esp,%ebp
  8006d5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006d8:	c6 05 c0 30 80 00 01 	movb   $0x1,0x8030c0
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006df:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e2:	c1 e0 08             	shl    $0x8,%eax
  8006e5:	a3 cc f1 80 00       	mov    %eax,0x80f1cc
	va_start(ap, fmt);
  8006ea:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006ed:	83 c0 04             	add    $0x4,%eax
  8006f0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006f6:	83 ec 08             	sub    $0x8,%esp
  8006f9:	ff 75 f4             	pushl  -0xc(%ebp)
  8006fc:	50                   	push   %eax
  8006fd:	e8 34 ff ff ff       	call   800636 <vcprintf>
  800702:	83 c4 10             	add    $0x10,%esp
  800705:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800708:	c7 05 cc f1 80 00 00 	movl   $0x700,0x80f1cc
  80070f:	07 00 00 

	return cnt;
  800712:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800715:	c9                   	leave  
  800716:	c3                   	ret    

00800717 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800717:	55                   	push   %ebp
  800718:	89 e5                	mov    %esp,%ebp
  80071a:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80071d:	e8 d7 0e 00 00       	call   8015f9 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800722:	8d 45 0c             	lea    0xc(%ebp),%eax
  800725:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800728:	8b 45 08             	mov    0x8(%ebp),%eax
  80072b:	83 ec 08             	sub    $0x8,%esp
  80072e:	ff 75 f4             	pushl  -0xc(%ebp)
  800731:	50                   	push   %eax
  800732:	e8 ff fe ff ff       	call   800636 <vcprintf>
  800737:	83 c4 10             	add    $0x10,%esp
  80073a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80073d:	e8 d1 0e 00 00       	call   801613 <sys_unlock_cons>
	return cnt;
  800742:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800745:	c9                   	leave  
  800746:	c3                   	ret    

00800747 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800747:	55                   	push   %ebp
  800748:	89 e5                	mov    %esp,%ebp
  80074a:	53                   	push   %ebx
  80074b:	83 ec 14             	sub    $0x14,%esp
  80074e:	8b 45 10             	mov    0x10(%ebp),%eax
  800751:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800754:	8b 45 14             	mov    0x14(%ebp),%eax
  800757:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80075a:	8b 45 18             	mov    0x18(%ebp),%eax
  80075d:	ba 00 00 00 00       	mov    $0x0,%edx
  800762:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800765:	77 55                	ja     8007bc <printnum+0x75>
  800767:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80076a:	72 05                	jb     800771 <printnum+0x2a>
  80076c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80076f:	77 4b                	ja     8007bc <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800771:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800774:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800777:	8b 45 18             	mov    0x18(%ebp),%eax
  80077a:	ba 00 00 00 00       	mov    $0x0,%edx
  80077f:	52                   	push   %edx
  800780:	50                   	push   %eax
  800781:	ff 75 f4             	pushl  -0xc(%ebp)
  800784:	ff 75 f0             	pushl  -0x10(%ebp)
  800787:	e8 74 13 00 00       	call   801b00 <__udivdi3>
  80078c:	83 c4 10             	add    $0x10,%esp
  80078f:	83 ec 04             	sub    $0x4,%esp
  800792:	ff 75 20             	pushl  0x20(%ebp)
  800795:	53                   	push   %ebx
  800796:	ff 75 18             	pushl  0x18(%ebp)
  800799:	52                   	push   %edx
  80079a:	50                   	push   %eax
  80079b:	ff 75 0c             	pushl  0xc(%ebp)
  80079e:	ff 75 08             	pushl  0x8(%ebp)
  8007a1:	e8 a1 ff ff ff       	call   800747 <printnum>
  8007a6:	83 c4 20             	add    $0x20,%esp
  8007a9:	eb 1a                	jmp    8007c5 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8007ab:	83 ec 08             	sub    $0x8,%esp
  8007ae:	ff 75 0c             	pushl  0xc(%ebp)
  8007b1:	ff 75 20             	pushl  0x20(%ebp)
  8007b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b7:	ff d0                	call   *%eax
  8007b9:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8007bc:	ff 4d 1c             	decl   0x1c(%ebp)
  8007bf:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8007c3:	7f e6                	jg     8007ab <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8007c5:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8007c8:	bb 00 00 00 00       	mov    $0x0,%ebx
  8007cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007d0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8007d3:	53                   	push   %ebx
  8007d4:	51                   	push   %ecx
  8007d5:	52                   	push   %edx
  8007d6:	50                   	push   %eax
  8007d7:	e8 34 14 00 00       	call   801c10 <__umoddi3>
  8007dc:	83 c4 10             	add    $0x10,%esp
  8007df:	05 54 24 80 00       	add    $0x802454,%eax
  8007e4:	8a 00                	mov    (%eax),%al
  8007e6:	0f be c0             	movsbl %al,%eax
  8007e9:	83 ec 08             	sub    $0x8,%esp
  8007ec:	ff 75 0c             	pushl  0xc(%ebp)
  8007ef:	50                   	push   %eax
  8007f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f3:	ff d0                	call   *%eax
  8007f5:	83 c4 10             	add    $0x10,%esp
}
  8007f8:	90                   	nop
  8007f9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007fc:	c9                   	leave  
  8007fd:	c3                   	ret    

008007fe <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8007fe:	55                   	push   %ebp
  8007ff:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800801:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800805:	7e 1c                	jle    800823 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800807:	8b 45 08             	mov    0x8(%ebp),%eax
  80080a:	8b 00                	mov    (%eax),%eax
  80080c:	8d 50 08             	lea    0x8(%eax),%edx
  80080f:	8b 45 08             	mov    0x8(%ebp),%eax
  800812:	89 10                	mov    %edx,(%eax)
  800814:	8b 45 08             	mov    0x8(%ebp),%eax
  800817:	8b 00                	mov    (%eax),%eax
  800819:	83 e8 08             	sub    $0x8,%eax
  80081c:	8b 50 04             	mov    0x4(%eax),%edx
  80081f:	8b 00                	mov    (%eax),%eax
  800821:	eb 40                	jmp    800863 <getuint+0x65>
	else if (lflag)
  800823:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800827:	74 1e                	je     800847 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800829:	8b 45 08             	mov    0x8(%ebp),%eax
  80082c:	8b 00                	mov    (%eax),%eax
  80082e:	8d 50 04             	lea    0x4(%eax),%edx
  800831:	8b 45 08             	mov    0x8(%ebp),%eax
  800834:	89 10                	mov    %edx,(%eax)
  800836:	8b 45 08             	mov    0x8(%ebp),%eax
  800839:	8b 00                	mov    (%eax),%eax
  80083b:	83 e8 04             	sub    $0x4,%eax
  80083e:	8b 00                	mov    (%eax),%eax
  800840:	ba 00 00 00 00       	mov    $0x0,%edx
  800845:	eb 1c                	jmp    800863 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800847:	8b 45 08             	mov    0x8(%ebp),%eax
  80084a:	8b 00                	mov    (%eax),%eax
  80084c:	8d 50 04             	lea    0x4(%eax),%edx
  80084f:	8b 45 08             	mov    0x8(%ebp),%eax
  800852:	89 10                	mov    %edx,(%eax)
  800854:	8b 45 08             	mov    0x8(%ebp),%eax
  800857:	8b 00                	mov    (%eax),%eax
  800859:	83 e8 04             	sub    $0x4,%eax
  80085c:	8b 00                	mov    (%eax),%eax
  80085e:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800863:	5d                   	pop    %ebp
  800864:	c3                   	ret    

00800865 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800865:	55                   	push   %ebp
  800866:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800868:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80086c:	7e 1c                	jle    80088a <getint+0x25>
		return va_arg(*ap, long long);
  80086e:	8b 45 08             	mov    0x8(%ebp),%eax
  800871:	8b 00                	mov    (%eax),%eax
  800873:	8d 50 08             	lea    0x8(%eax),%edx
  800876:	8b 45 08             	mov    0x8(%ebp),%eax
  800879:	89 10                	mov    %edx,(%eax)
  80087b:	8b 45 08             	mov    0x8(%ebp),%eax
  80087e:	8b 00                	mov    (%eax),%eax
  800880:	83 e8 08             	sub    $0x8,%eax
  800883:	8b 50 04             	mov    0x4(%eax),%edx
  800886:	8b 00                	mov    (%eax),%eax
  800888:	eb 38                	jmp    8008c2 <getint+0x5d>
	else if (lflag)
  80088a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80088e:	74 1a                	je     8008aa <getint+0x45>
		return va_arg(*ap, long);
  800890:	8b 45 08             	mov    0x8(%ebp),%eax
  800893:	8b 00                	mov    (%eax),%eax
  800895:	8d 50 04             	lea    0x4(%eax),%edx
  800898:	8b 45 08             	mov    0x8(%ebp),%eax
  80089b:	89 10                	mov    %edx,(%eax)
  80089d:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a0:	8b 00                	mov    (%eax),%eax
  8008a2:	83 e8 04             	sub    $0x4,%eax
  8008a5:	8b 00                	mov    (%eax),%eax
  8008a7:	99                   	cltd   
  8008a8:	eb 18                	jmp    8008c2 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8008aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ad:	8b 00                	mov    (%eax),%eax
  8008af:	8d 50 04             	lea    0x4(%eax),%edx
  8008b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b5:	89 10                	mov    %edx,(%eax)
  8008b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ba:	8b 00                	mov    (%eax),%eax
  8008bc:	83 e8 04             	sub    $0x4,%eax
  8008bf:	8b 00                	mov    (%eax),%eax
  8008c1:	99                   	cltd   
}
  8008c2:	5d                   	pop    %ebp
  8008c3:	c3                   	ret    

008008c4 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8008c4:	55                   	push   %ebp
  8008c5:	89 e5                	mov    %esp,%ebp
  8008c7:	56                   	push   %esi
  8008c8:	53                   	push   %ebx
  8008c9:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008cc:	eb 17                	jmp    8008e5 <vprintfmt+0x21>
			if (ch == '\0')
  8008ce:	85 db                	test   %ebx,%ebx
  8008d0:	0f 84 c1 03 00 00    	je     800c97 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008d6:	83 ec 08             	sub    $0x8,%esp
  8008d9:	ff 75 0c             	pushl  0xc(%ebp)
  8008dc:	53                   	push   %ebx
  8008dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e0:	ff d0                	call   *%eax
  8008e2:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008e5:	8b 45 10             	mov    0x10(%ebp),%eax
  8008e8:	8d 50 01             	lea    0x1(%eax),%edx
  8008eb:	89 55 10             	mov    %edx,0x10(%ebp)
  8008ee:	8a 00                	mov    (%eax),%al
  8008f0:	0f b6 d8             	movzbl %al,%ebx
  8008f3:	83 fb 25             	cmp    $0x25,%ebx
  8008f6:	75 d6                	jne    8008ce <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008f8:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8008fc:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800903:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80090a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800911:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800918:	8b 45 10             	mov    0x10(%ebp),%eax
  80091b:	8d 50 01             	lea    0x1(%eax),%edx
  80091e:	89 55 10             	mov    %edx,0x10(%ebp)
  800921:	8a 00                	mov    (%eax),%al
  800923:	0f b6 d8             	movzbl %al,%ebx
  800926:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800929:	83 f8 5b             	cmp    $0x5b,%eax
  80092c:	0f 87 3d 03 00 00    	ja     800c6f <vprintfmt+0x3ab>
  800932:	8b 04 85 78 24 80 00 	mov    0x802478(,%eax,4),%eax
  800939:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80093b:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80093f:	eb d7                	jmp    800918 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800941:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800945:	eb d1                	jmp    800918 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800947:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80094e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800951:	89 d0                	mov    %edx,%eax
  800953:	c1 e0 02             	shl    $0x2,%eax
  800956:	01 d0                	add    %edx,%eax
  800958:	01 c0                	add    %eax,%eax
  80095a:	01 d8                	add    %ebx,%eax
  80095c:	83 e8 30             	sub    $0x30,%eax
  80095f:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800962:	8b 45 10             	mov    0x10(%ebp),%eax
  800965:	8a 00                	mov    (%eax),%al
  800967:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80096a:	83 fb 2f             	cmp    $0x2f,%ebx
  80096d:	7e 3e                	jle    8009ad <vprintfmt+0xe9>
  80096f:	83 fb 39             	cmp    $0x39,%ebx
  800972:	7f 39                	jg     8009ad <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800974:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800977:	eb d5                	jmp    80094e <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800979:	8b 45 14             	mov    0x14(%ebp),%eax
  80097c:	83 c0 04             	add    $0x4,%eax
  80097f:	89 45 14             	mov    %eax,0x14(%ebp)
  800982:	8b 45 14             	mov    0x14(%ebp),%eax
  800985:	83 e8 04             	sub    $0x4,%eax
  800988:	8b 00                	mov    (%eax),%eax
  80098a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80098d:	eb 1f                	jmp    8009ae <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80098f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800993:	79 83                	jns    800918 <vprintfmt+0x54>
				width = 0;
  800995:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80099c:	e9 77 ff ff ff       	jmp    800918 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8009a1:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8009a8:	e9 6b ff ff ff       	jmp    800918 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8009ad:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8009ae:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009b2:	0f 89 60 ff ff ff    	jns    800918 <vprintfmt+0x54>
				width = precision, precision = -1;
  8009b8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8009be:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8009c5:	e9 4e ff ff ff       	jmp    800918 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8009ca:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8009cd:	e9 46 ff ff ff       	jmp    800918 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8009d2:	8b 45 14             	mov    0x14(%ebp),%eax
  8009d5:	83 c0 04             	add    $0x4,%eax
  8009d8:	89 45 14             	mov    %eax,0x14(%ebp)
  8009db:	8b 45 14             	mov    0x14(%ebp),%eax
  8009de:	83 e8 04             	sub    $0x4,%eax
  8009e1:	8b 00                	mov    (%eax),%eax
  8009e3:	83 ec 08             	sub    $0x8,%esp
  8009e6:	ff 75 0c             	pushl  0xc(%ebp)
  8009e9:	50                   	push   %eax
  8009ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ed:	ff d0                	call   *%eax
  8009ef:	83 c4 10             	add    $0x10,%esp
			break;
  8009f2:	e9 9b 02 00 00       	jmp    800c92 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009f7:	8b 45 14             	mov    0x14(%ebp),%eax
  8009fa:	83 c0 04             	add    $0x4,%eax
  8009fd:	89 45 14             	mov    %eax,0x14(%ebp)
  800a00:	8b 45 14             	mov    0x14(%ebp),%eax
  800a03:	83 e8 04             	sub    $0x4,%eax
  800a06:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800a08:	85 db                	test   %ebx,%ebx
  800a0a:	79 02                	jns    800a0e <vprintfmt+0x14a>
				err = -err;
  800a0c:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800a0e:	83 fb 64             	cmp    $0x64,%ebx
  800a11:	7f 0b                	jg     800a1e <vprintfmt+0x15a>
  800a13:	8b 34 9d c0 22 80 00 	mov    0x8022c0(,%ebx,4),%esi
  800a1a:	85 f6                	test   %esi,%esi
  800a1c:	75 19                	jne    800a37 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a1e:	53                   	push   %ebx
  800a1f:	68 65 24 80 00       	push   $0x802465
  800a24:	ff 75 0c             	pushl  0xc(%ebp)
  800a27:	ff 75 08             	pushl  0x8(%ebp)
  800a2a:	e8 70 02 00 00       	call   800c9f <printfmt>
  800a2f:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a32:	e9 5b 02 00 00       	jmp    800c92 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a37:	56                   	push   %esi
  800a38:	68 6e 24 80 00       	push   $0x80246e
  800a3d:	ff 75 0c             	pushl  0xc(%ebp)
  800a40:	ff 75 08             	pushl  0x8(%ebp)
  800a43:	e8 57 02 00 00       	call   800c9f <printfmt>
  800a48:	83 c4 10             	add    $0x10,%esp
			break;
  800a4b:	e9 42 02 00 00       	jmp    800c92 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a50:	8b 45 14             	mov    0x14(%ebp),%eax
  800a53:	83 c0 04             	add    $0x4,%eax
  800a56:	89 45 14             	mov    %eax,0x14(%ebp)
  800a59:	8b 45 14             	mov    0x14(%ebp),%eax
  800a5c:	83 e8 04             	sub    $0x4,%eax
  800a5f:	8b 30                	mov    (%eax),%esi
  800a61:	85 f6                	test   %esi,%esi
  800a63:	75 05                	jne    800a6a <vprintfmt+0x1a6>
				p = "(null)";
  800a65:	be 71 24 80 00       	mov    $0x802471,%esi
			if (width > 0 && padc != '-')
  800a6a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a6e:	7e 6d                	jle    800add <vprintfmt+0x219>
  800a70:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a74:	74 67                	je     800add <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a76:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a79:	83 ec 08             	sub    $0x8,%esp
  800a7c:	50                   	push   %eax
  800a7d:	56                   	push   %esi
  800a7e:	e8 1e 03 00 00       	call   800da1 <strnlen>
  800a83:	83 c4 10             	add    $0x10,%esp
  800a86:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a89:	eb 16                	jmp    800aa1 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a8b:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a8f:	83 ec 08             	sub    $0x8,%esp
  800a92:	ff 75 0c             	pushl  0xc(%ebp)
  800a95:	50                   	push   %eax
  800a96:	8b 45 08             	mov    0x8(%ebp),%eax
  800a99:	ff d0                	call   *%eax
  800a9b:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a9e:	ff 4d e4             	decl   -0x1c(%ebp)
  800aa1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aa5:	7f e4                	jg     800a8b <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800aa7:	eb 34                	jmp    800add <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800aa9:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800aad:	74 1c                	je     800acb <vprintfmt+0x207>
  800aaf:	83 fb 1f             	cmp    $0x1f,%ebx
  800ab2:	7e 05                	jle    800ab9 <vprintfmt+0x1f5>
  800ab4:	83 fb 7e             	cmp    $0x7e,%ebx
  800ab7:	7e 12                	jle    800acb <vprintfmt+0x207>
					putch('?', putdat);
  800ab9:	83 ec 08             	sub    $0x8,%esp
  800abc:	ff 75 0c             	pushl  0xc(%ebp)
  800abf:	6a 3f                	push   $0x3f
  800ac1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac4:	ff d0                	call   *%eax
  800ac6:	83 c4 10             	add    $0x10,%esp
  800ac9:	eb 0f                	jmp    800ada <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800acb:	83 ec 08             	sub    $0x8,%esp
  800ace:	ff 75 0c             	pushl  0xc(%ebp)
  800ad1:	53                   	push   %ebx
  800ad2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad5:	ff d0                	call   *%eax
  800ad7:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800ada:	ff 4d e4             	decl   -0x1c(%ebp)
  800add:	89 f0                	mov    %esi,%eax
  800adf:	8d 70 01             	lea    0x1(%eax),%esi
  800ae2:	8a 00                	mov    (%eax),%al
  800ae4:	0f be d8             	movsbl %al,%ebx
  800ae7:	85 db                	test   %ebx,%ebx
  800ae9:	74 24                	je     800b0f <vprintfmt+0x24b>
  800aeb:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800aef:	78 b8                	js     800aa9 <vprintfmt+0x1e5>
  800af1:	ff 4d e0             	decl   -0x20(%ebp)
  800af4:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800af8:	79 af                	jns    800aa9 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800afa:	eb 13                	jmp    800b0f <vprintfmt+0x24b>
				putch(' ', putdat);
  800afc:	83 ec 08             	sub    $0x8,%esp
  800aff:	ff 75 0c             	pushl  0xc(%ebp)
  800b02:	6a 20                	push   $0x20
  800b04:	8b 45 08             	mov    0x8(%ebp),%eax
  800b07:	ff d0                	call   *%eax
  800b09:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b0c:	ff 4d e4             	decl   -0x1c(%ebp)
  800b0f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b13:	7f e7                	jg     800afc <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800b15:	e9 78 01 00 00       	jmp    800c92 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800b1a:	83 ec 08             	sub    $0x8,%esp
  800b1d:	ff 75 e8             	pushl  -0x18(%ebp)
  800b20:	8d 45 14             	lea    0x14(%ebp),%eax
  800b23:	50                   	push   %eax
  800b24:	e8 3c fd ff ff       	call   800865 <getint>
  800b29:	83 c4 10             	add    $0x10,%esp
  800b2c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b2f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b35:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b38:	85 d2                	test   %edx,%edx
  800b3a:	79 23                	jns    800b5f <vprintfmt+0x29b>
				putch('-', putdat);
  800b3c:	83 ec 08             	sub    $0x8,%esp
  800b3f:	ff 75 0c             	pushl  0xc(%ebp)
  800b42:	6a 2d                	push   $0x2d
  800b44:	8b 45 08             	mov    0x8(%ebp),%eax
  800b47:	ff d0                	call   *%eax
  800b49:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b4c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b4f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b52:	f7 d8                	neg    %eax
  800b54:	83 d2 00             	adc    $0x0,%edx
  800b57:	f7 da                	neg    %edx
  800b59:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b5c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b5f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b66:	e9 bc 00 00 00       	jmp    800c27 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b6b:	83 ec 08             	sub    $0x8,%esp
  800b6e:	ff 75 e8             	pushl  -0x18(%ebp)
  800b71:	8d 45 14             	lea    0x14(%ebp),%eax
  800b74:	50                   	push   %eax
  800b75:	e8 84 fc ff ff       	call   8007fe <getuint>
  800b7a:	83 c4 10             	add    $0x10,%esp
  800b7d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b80:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b83:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b8a:	e9 98 00 00 00       	jmp    800c27 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b8f:	83 ec 08             	sub    $0x8,%esp
  800b92:	ff 75 0c             	pushl  0xc(%ebp)
  800b95:	6a 58                	push   $0x58
  800b97:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9a:	ff d0                	call   *%eax
  800b9c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b9f:	83 ec 08             	sub    $0x8,%esp
  800ba2:	ff 75 0c             	pushl  0xc(%ebp)
  800ba5:	6a 58                	push   $0x58
  800ba7:	8b 45 08             	mov    0x8(%ebp),%eax
  800baa:	ff d0                	call   *%eax
  800bac:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800baf:	83 ec 08             	sub    $0x8,%esp
  800bb2:	ff 75 0c             	pushl  0xc(%ebp)
  800bb5:	6a 58                	push   $0x58
  800bb7:	8b 45 08             	mov    0x8(%ebp),%eax
  800bba:	ff d0                	call   *%eax
  800bbc:	83 c4 10             	add    $0x10,%esp
			break;
  800bbf:	e9 ce 00 00 00       	jmp    800c92 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800bc4:	83 ec 08             	sub    $0x8,%esp
  800bc7:	ff 75 0c             	pushl  0xc(%ebp)
  800bca:	6a 30                	push   $0x30
  800bcc:	8b 45 08             	mov    0x8(%ebp),%eax
  800bcf:	ff d0                	call   *%eax
  800bd1:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800bd4:	83 ec 08             	sub    $0x8,%esp
  800bd7:	ff 75 0c             	pushl  0xc(%ebp)
  800bda:	6a 78                	push   $0x78
  800bdc:	8b 45 08             	mov    0x8(%ebp),%eax
  800bdf:	ff d0                	call   *%eax
  800be1:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800be4:	8b 45 14             	mov    0x14(%ebp),%eax
  800be7:	83 c0 04             	add    $0x4,%eax
  800bea:	89 45 14             	mov    %eax,0x14(%ebp)
  800bed:	8b 45 14             	mov    0x14(%ebp),%eax
  800bf0:	83 e8 04             	sub    $0x4,%eax
  800bf3:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800bf5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bf8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800bff:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800c06:	eb 1f                	jmp    800c27 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800c08:	83 ec 08             	sub    $0x8,%esp
  800c0b:	ff 75 e8             	pushl  -0x18(%ebp)
  800c0e:	8d 45 14             	lea    0x14(%ebp),%eax
  800c11:	50                   	push   %eax
  800c12:	e8 e7 fb ff ff       	call   8007fe <getuint>
  800c17:	83 c4 10             	add    $0x10,%esp
  800c1a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c1d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c20:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c27:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c2b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c2e:	83 ec 04             	sub    $0x4,%esp
  800c31:	52                   	push   %edx
  800c32:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c35:	50                   	push   %eax
  800c36:	ff 75 f4             	pushl  -0xc(%ebp)
  800c39:	ff 75 f0             	pushl  -0x10(%ebp)
  800c3c:	ff 75 0c             	pushl  0xc(%ebp)
  800c3f:	ff 75 08             	pushl  0x8(%ebp)
  800c42:	e8 00 fb ff ff       	call   800747 <printnum>
  800c47:	83 c4 20             	add    $0x20,%esp
			break;
  800c4a:	eb 46                	jmp    800c92 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c4c:	83 ec 08             	sub    $0x8,%esp
  800c4f:	ff 75 0c             	pushl  0xc(%ebp)
  800c52:	53                   	push   %ebx
  800c53:	8b 45 08             	mov    0x8(%ebp),%eax
  800c56:	ff d0                	call   *%eax
  800c58:	83 c4 10             	add    $0x10,%esp
			break;
  800c5b:	eb 35                	jmp    800c92 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c5d:	c6 05 c0 30 80 00 00 	movb   $0x0,0x8030c0
			break;
  800c64:	eb 2c                	jmp    800c92 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c66:	c6 05 c0 30 80 00 01 	movb   $0x1,0x8030c0
			break;
  800c6d:	eb 23                	jmp    800c92 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c6f:	83 ec 08             	sub    $0x8,%esp
  800c72:	ff 75 0c             	pushl  0xc(%ebp)
  800c75:	6a 25                	push   $0x25
  800c77:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7a:	ff d0                	call   *%eax
  800c7c:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c7f:	ff 4d 10             	decl   0x10(%ebp)
  800c82:	eb 03                	jmp    800c87 <vprintfmt+0x3c3>
  800c84:	ff 4d 10             	decl   0x10(%ebp)
  800c87:	8b 45 10             	mov    0x10(%ebp),%eax
  800c8a:	48                   	dec    %eax
  800c8b:	8a 00                	mov    (%eax),%al
  800c8d:	3c 25                	cmp    $0x25,%al
  800c8f:	75 f3                	jne    800c84 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c91:	90                   	nop
		}
	}
  800c92:	e9 35 fc ff ff       	jmp    8008cc <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c97:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c98:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c9b:	5b                   	pop    %ebx
  800c9c:	5e                   	pop    %esi
  800c9d:	5d                   	pop    %ebp
  800c9e:	c3                   	ret    

00800c9f <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c9f:	55                   	push   %ebp
  800ca0:	89 e5                	mov    %esp,%ebp
  800ca2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800ca5:	8d 45 10             	lea    0x10(%ebp),%eax
  800ca8:	83 c0 04             	add    $0x4,%eax
  800cab:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800cae:	8b 45 10             	mov    0x10(%ebp),%eax
  800cb1:	ff 75 f4             	pushl  -0xc(%ebp)
  800cb4:	50                   	push   %eax
  800cb5:	ff 75 0c             	pushl  0xc(%ebp)
  800cb8:	ff 75 08             	pushl  0x8(%ebp)
  800cbb:	e8 04 fc ff ff       	call   8008c4 <vprintfmt>
  800cc0:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800cc3:	90                   	nop
  800cc4:	c9                   	leave  
  800cc5:	c3                   	ret    

00800cc6 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800cc6:	55                   	push   %ebp
  800cc7:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800cc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ccc:	8b 40 08             	mov    0x8(%eax),%eax
  800ccf:	8d 50 01             	lea    0x1(%eax),%edx
  800cd2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd5:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800cd8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cdb:	8b 10                	mov    (%eax),%edx
  800cdd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce0:	8b 40 04             	mov    0x4(%eax),%eax
  800ce3:	39 c2                	cmp    %eax,%edx
  800ce5:	73 12                	jae    800cf9 <sprintputch+0x33>
		*b->buf++ = ch;
  800ce7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cea:	8b 00                	mov    (%eax),%eax
  800cec:	8d 48 01             	lea    0x1(%eax),%ecx
  800cef:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cf2:	89 0a                	mov    %ecx,(%edx)
  800cf4:	8b 55 08             	mov    0x8(%ebp),%edx
  800cf7:	88 10                	mov    %dl,(%eax)
}
  800cf9:	90                   	nop
  800cfa:	5d                   	pop    %ebp
  800cfb:	c3                   	ret    

00800cfc <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800cfc:	55                   	push   %ebp
  800cfd:	89 e5                	mov    %esp,%ebp
  800cff:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800d02:	8b 45 08             	mov    0x8(%ebp),%eax
  800d05:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800d08:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d0b:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d11:	01 d0                	add    %edx,%eax
  800d13:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d16:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d1d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d21:	74 06                	je     800d29 <vsnprintf+0x2d>
  800d23:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d27:	7f 07                	jg     800d30 <vsnprintf+0x34>
		return -E_INVAL;
  800d29:	b8 03 00 00 00       	mov    $0x3,%eax
  800d2e:	eb 20                	jmp    800d50 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d30:	ff 75 14             	pushl  0x14(%ebp)
  800d33:	ff 75 10             	pushl  0x10(%ebp)
  800d36:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d39:	50                   	push   %eax
  800d3a:	68 c6 0c 80 00       	push   $0x800cc6
  800d3f:	e8 80 fb ff ff       	call   8008c4 <vprintfmt>
  800d44:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d47:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d4a:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d4d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d50:	c9                   	leave  
  800d51:	c3                   	ret    

00800d52 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d52:	55                   	push   %ebp
  800d53:	89 e5                	mov    %esp,%ebp
  800d55:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d58:	8d 45 10             	lea    0x10(%ebp),%eax
  800d5b:	83 c0 04             	add    $0x4,%eax
  800d5e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d61:	8b 45 10             	mov    0x10(%ebp),%eax
  800d64:	ff 75 f4             	pushl  -0xc(%ebp)
  800d67:	50                   	push   %eax
  800d68:	ff 75 0c             	pushl  0xc(%ebp)
  800d6b:	ff 75 08             	pushl  0x8(%ebp)
  800d6e:	e8 89 ff ff ff       	call   800cfc <vsnprintf>
  800d73:	83 c4 10             	add    $0x10,%esp
  800d76:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d79:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d7c:	c9                   	leave  
  800d7d:	c3                   	ret    

00800d7e <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d7e:	55                   	push   %ebp
  800d7f:	89 e5                	mov    %esp,%ebp
  800d81:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d84:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d8b:	eb 06                	jmp    800d93 <strlen+0x15>
		n++;
  800d8d:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d90:	ff 45 08             	incl   0x8(%ebp)
  800d93:	8b 45 08             	mov    0x8(%ebp),%eax
  800d96:	8a 00                	mov    (%eax),%al
  800d98:	84 c0                	test   %al,%al
  800d9a:	75 f1                	jne    800d8d <strlen+0xf>
		n++;
	return n;
  800d9c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d9f:	c9                   	leave  
  800da0:	c3                   	ret    

00800da1 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800da1:	55                   	push   %ebp
  800da2:	89 e5                	mov    %esp,%ebp
  800da4:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800da7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dae:	eb 09                	jmp    800db9 <strnlen+0x18>
		n++;
  800db0:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800db3:	ff 45 08             	incl   0x8(%ebp)
  800db6:	ff 4d 0c             	decl   0xc(%ebp)
  800db9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800dbd:	74 09                	je     800dc8 <strnlen+0x27>
  800dbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc2:	8a 00                	mov    (%eax),%al
  800dc4:	84 c0                	test   %al,%al
  800dc6:	75 e8                	jne    800db0 <strnlen+0xf>
		n++;
	return n;
  800dc8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dcb:	c9                   	leave  
  800dcc:	c3                   	ret    

00800dcd <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800dcd:	55                   	push   %ebp
  800dce:	89 e5                	mov    %esp,%ebp
  800dd0:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800dd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800dd9:	90                   	nop
  800dda:	8b 45 08             	mov    0x8(%ebp),%eax
  800ddd:	8d 50 01             	lea    0x1(%eax),%edx
  800de0:	89 55 08             	mov    %edx,0x8(%ebp)
  800de3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800de6:	8d 4a 01             	lea    0x1(%edx),%ecx
  800de9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dec:	8a 12                	mov    (%edx),%dl
  800dee:	88 10                	mov    %dl,(%eax)
  800df0:	8a 00                	mov    (%eax),%al
  800df2:	84 c0                	test   %al,%al
  800df4:	75 e4                	jne    800dda <strcpy+0xd>
		/* do nothing */;
	return ret;
  800df6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800df9:	c9                   	leave  
  800dfa:	c3                   	ret    

00800dfb <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800dfb:	55                   	push   %ebp
  800dfc:	89 e5                	mov    %esp,%ebp
  800dfe:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e01:	8b 45 08             	mov    0x8(%ebp),%eax
  800e04:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e07:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e0e:	eb 1f                	jmp    800e2f <strncpy+0x34>
		*dst++ = *src;
  800e10:	8b 45 08             	mov    0x8(%ebp),%eax
  800e13:	8d 50 01             	lea    0x1(%eax),%edx
  800e16:	89 55 08             	mov    %edx,0x8(%ebp)
  800e19:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e1c:	8a 12                	mov    (%edx),%dl
  800e1e:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e20:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e23:	8a 00                	mov    (%eax),%al
  800e25:	84 c0                	test   %al,%al
  800e27:	74 03                	je     800e2c <strncpy+0x31>
			src++;
  800e29:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e2c:	ff 45 fc             	incl   -0x4(%ebp)
  800e2f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e32:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e35:	72 d9                	jb     800e10 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e37:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e3a:	c9                   	leave  
  800e3b:	c3                   	ret    

00800e3c <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e3c:	55                   	push   %ebp
  800e3d:	89 e5                	mov    %esp,%ebp
  800e3f:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e42:	8b 45 08             	mov    0x8(%ebp),%eax
  800e45:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e48:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e4c:	74 30                	je     800e7e <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e4e:	eb 16                	jmp    800e66 <strlcpy+0x2a>
			*dst++ = *src++;
  800e50:	8b 45 08             	mov    0x8(%ebp),%eax
  800e53:	8d 50 01             	lea    0x1(%eax),%edx
  800e56:	89 55 08             	mov    %edx,0x8(%ebp)
  800e59:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e5c:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e5f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e62:	8a 12                	mov    (%edx),%dl
  800e64:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e66:	ff 4d 10             	decl   0x10(%ebp)
  800e69:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e6d:	74 09                	je     800e78 <strlcpy+0x3c>
  800e6f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e72:	8a 00                	mov    (%eax),%al
  800e74:	84 c0                	test   %al,%al
  800e76:	75 d8                	jne    800e50 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e78:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7b:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e7e:	8b 55 08             	mov    0x8(%ebp),%edx
  800e81:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e84:	29 c2                	sub    %eax,%edx
  800e86:	89 d0                	mov    %edx,%eax
}
  800e88:	c9                   	leave  
  800e89:	c3                   	ret    

00800e8a <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e8a:	55                   	push   %ebp
  800e8b:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e8d:	eb 06                	jmp    800e95 <strcmp+0xb>
		p++, q++;
  800e8f:	ff 45 08             	incl   0x8(%ebp)
  800e92:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e95:	8b 45 08             	mov    0x8(%ebp),%eax
  800e98:	8a 00                	mov    (%eax),%al
  800e9a:	84 c0                	test   %al,%al
  800e9c:	74 0e                	je     800eac <strcmp+0x22>
  800e9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea1:	8a 10                	mov    (%eax),%dl
  800ea3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea6:	8a 00                	mov    (%eax),%al
  800ea8:	38 c2                	cmp    %al,%dl
  800eaa:	74 e3                	je     800e8f <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800eac:	8b 45 08             	mov    0x8(%ebp),%eax
  800eaf:	8a 00                	mov    (%eax),%al
  800eb1:	0f b6 d0             	movzbl %al,%edx
  800eb4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb7:	8a 00                	mov    (%eax),%al
  800eb9:	0f b6 c0             	movzbl %al,%eax
  800ebc:	29 c2                	sub    %eax,%edx
  800ebe:	89 d0                	mov    %edx,%eax
}
  800ec0:	5d                   	pop    %ebp
  800ec1:	c3                   	ret    

00800ec2 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800ec2:	55                   	push   %ebp
  800ec3:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800ec5:	eb 09                	jmp    800ed0 <strncmp+0xe>
		n--, p++, q++;
  800ec7:	ff 4d 10             	decl   0x10(%ebp)
  800eca:	ff 45 08             	incl   0x8(%ebp)
  800ecd:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800ed0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ed4:	74 17                	je     800eed <strncmp+0x2b>
  800ed6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed9:	8a 00                	mov    (%eax),%al
  800edb:	84 c0                	test   %al,%al
  800edd:	74 0e                	je     800eed <strncmp+0x2b>
  800edf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee2:	8a 10                	mov    (%eax),%dl
  800ee4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee7:	8a 00                	mov    (%eax),%al
  800ee9:	38 c2                	cmp    %al,%dl
  800eeb:	74 da                	je     800ec7 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800eed:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ef1:	75 07                	jne    800efa <strncmp+0x38>
		return 0;
  800ef3:	b8 00 00 00 00       	mov    $0x0,%eax
  800ef8:	eb 14                	jmp    800f0e <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800efa:	8b 45 08             	mov    0x8(%ebp),%eax
  800efd:	8a 00                	mov    (%eax),%al
  800eff:	0f b6 d0             	movzbl %al,%edx
  800f02:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f05:	8a 00                	mov    (%eax),%al
  800f07:	0f b6 c0             	movzbl %al,%eax
  800f0a:	29 c2                	sub    %eax,%edx
  800f0c:	89 d0                	mov    %edx,%eax
}
  800f0e:	5d                   	pop    %ebp
  800f0f:	c3                   	ret    

00800f10 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f10:	55                   	push   %ebp
  800f11:	89 e5                	mov    %esp,%ebp
  800f13:	83 ec 04             	sub    $0x4,%esp
  800f16:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f19:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f1c:	eb 12                	jmp    800f30 <strchr+0x20>
		if (*s == c)
  800f1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f21:	8a 00                	mov    (%eax),%al
  800f23:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f26:	75 05                	jne    800f2d <strchr+0x1d>
			return (char *) s;
  800f28:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2b:	eb 11                	jmp    800f3e <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f2d:	ff 45 08             	incl   0x8(%ebp)
  800f30:	8b 45 08             	mov    0x8(%ebp),%eax
  800f33:	8a 00                	mov    (%eax),%al
  800f35:	84 c0                	test   %al,%al
  800f37:	75 e5                	jne    800f1e <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f39:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f3e:	c9                   	leave  
  800f3f:	c3                   	ret    

00800f40 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f40:	55                   	push   %ebp
  800f41:	89 e5                	mov    %esp,%ebp
  800f43:	83 ec 04             	sub    $0x4,%esp
  800f46:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f49:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f4c:	eb 0d                	jmp    800f5b <strfind+0x1b>
		if (*s == c)
  800f4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f51:	8a 00                	mov    (%eax),%al
  800f53:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f56:	74 0e                	je     800f66 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f58:	ff 45 08             	incl   0x8(%ebp)
  800f5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5e:	8a 00                	mov    (%eax),%al
  800f60:	84 c0                	test   %al,%al
  800f62:	75 ea                	jne    800f4e <strfind+0xe>
  800f64:	eb 01                	jmp    800f67 <strfind+0x27>
		if (*s == c)
			break;
  800f66:	90                   	nop
	return (char *) s;
  800f67:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f6a:	c9                   	leave  
  800f6b:	c3                   	ret    

00800f6c <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f6c:	55                   	push   %ebp
  800f6d:	89 e5                	mov    %esp,%ebp
  800f6f:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f72:	8b 45 08             	mov    0x8(%ebp),%eax
  800f75:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f78:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f7c:	76 63                	jbe    800fe1 <memset+0x75>
		uint64 data_block = c;
  800f7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f81:	99                   	cltd   
  800f82:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f85:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f88:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f8b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f8e:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f92:	c1 e0 08             	shl    $0x8,%eax
  800f95:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f98:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f9b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f9e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fa1:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800fa5:	c1 e0 10             	shl    $0x10,%eax
  800fa8:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fab:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800fae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fb1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fb4:	89 c2                	mov    %eax,%edx
  800fb6:	b8 00 00 00 00       	mov    $0x0,%eax
  800fbb:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fbe:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800fc1:	eb 18                	jmp    800fdb <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800fc3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800fc6:	8d 41 08             	lea    0x8(%ecx),%eax
  800fc9:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800fcc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fcf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fd2:	89 01                	mov    %eax,(%ecx)
  800fd4:	89 51 04             	mov    %edx,0x4(%ecx)
  800fd7:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fdb:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fdf:	77 e2                	ja     800fc3 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800fe1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fe5:	74 23                	je     80100a <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800fe7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fea:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fed:	eb 0e                	jmp    800ffd <memset+0x91>
			*p8++ = (uint8)c;
  800fef:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ff2:	8d 50 01             	lea    0x1(%eax),%edx
  800ff5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800ff8:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ffb:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800ffd:	8b 45 10             	mov    0x10(%ebp),%eax
  801000:	8d 50 ff             	lea    -0x1(%eax),%edx
  801003:	89 55 10             	mov    %edx,0x10(%ebp)
  801006:	85 c0                	test   %eax,%eax
  801008:	75 e5                	jne    800fef <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80100a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80100d:	c9                   	leave  
  80100e:	c3                   	ret    

0080100f <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80100f:	55                   	push   %ebp
  801010:	89 e5                	mov    %esp,%ebp
  801012:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801015:	8b 45 0c             	mov    0xc(%ebp),%eax
  801018:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80101b:	8b 45 08             	mov    0x8(%ebp),%eax
  80101e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801021:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801025:	76 24                	jbe    80104b <memcpy+0x3c>
		while(n >= 8){
  801027:	eb 1c                	jmp    801045 <memcpy+0x36>
			*d64 = *s64;
  801029:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80102c:	8b 50 04             	mov    0x4(%eax),%edx
  80102f:	8b 00                	mov    (%eax),%eax
  801031:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801034:	89 01                	mov    %eax,(%ecx)
  801036:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801039:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80103d:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801041:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801045:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801049:	77 de                	ja     801029 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80104b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80104f:	74 31                	je     801082 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801051:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801054:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801057:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80105a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80105d:	eb 16                	jmp    801075 <memcpy+0x66>
			*d8++ = *s8++;
  80105f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801062:	8d 50 01             	lea    0x1(%eax),%edx
  801065:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801068:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80106b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80106e:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801071:	8a 12                	mov    (%edx),%dl
  801073:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801075:	8b 45 10             	mov    0x10(%ebp),%eax
  801078:	8d 50 ff             	lea    -0x1(%eax),%edx
  80107b:	89 55 10             	mov    %edx,0x10(%ebp)
  80107e:	85 c0                	test   %eax,%eax
  801080:	75 dd                	jne    80105f <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801082:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801085:	c9                   	leave  
  801086:	c3                   	ret    

00801087 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801087:	55                   	push   %ebp
  801088:	89 e5                	mov    %esp,%ebp
  80108a:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80108d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801090:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801093:	8b 45 08             	mov    0x8(%ebp),%eax
  801096:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801099:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80109c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80109f:	73 50                	jae    8010f1 <memmove+0x6a>
  8010a1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010a4:	8b 45 10             	mov    0x10(%ebp),%eax
  8010a7:	01 d0                	add    %edx,%eax
  8010a9:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010ac:	76 43                	jbe    8010f1 <memmove+0x6a>
		s += n;
  8010ae:	8b 45 10             	mov    0x10(%ebp),%eax
  8010b1:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8010b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8010b7:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010ba:	eb 10                	jmp    8010cc <memmove+0x45>
			*--d = *--s;
  8010bc:	ff 4d f8             	decl   -0x8(%ebp)
  8010bf:	ff 4d fc             	decl   -0x4(%ebp)
  8010c2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010c5:	8a 10                	mov    (%eax),%dl
  8010c7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ca:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8010cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8010cf:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010d2:	89 55 10             	mov    %edx,0x10(%ebp)
  8010d5:	85 c0                	test   %eax,%eax
  8010d7:	75 e3                	jne    8010bc <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010d9:	eb 23                	jmp    8010fe <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010db:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010de:	8d 50 01             	lea    0x1(%eax),%edx
  8010e1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010e4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010e7:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010ea:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010ed:	8a 12                	mov    (%edx),%dl
  8010ef:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010f7:	89 55 10             	mov    %edx,0x10(%ebp)
  8010fa:	85 c0                	test   %eax,%eax
  8010fc:	75 dd                	jne    8010db <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010fe:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801101:	c9                   	leave  
  801102:	c3                   	ret    

00801103 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801103:	55                   	push   %ebp
  801104:	89 e5                	mov    %esp,%ebp
  801106:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801109:	8b 45 08             	mov    0x8(%ebp),%eax
  80110c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80110f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801112:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801115:	eb 2a                	jmp    801141 <memcmp+0x3e>
		if (*s1 != *s2)
  801117:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80111a:	8a 10                	mov    (%eax),%dl
  80111c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80111f:	8a 00                	mov    (%eax),%al
  801121:	38 c2                	cmp    %al,%dl
  801123:	74 16                	je     80113b <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801125:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801128:	8a 00                	mov    (%eax),%al
  80112a:	0f b6 d0             	movzbl %al,%edx
  80112d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801130:	8a 00                	mov    (%eax),%al
  801132:	0f b6 c0             	movzbl %al,%eax
  801135:	29 c2                	sub    %eax,%edx
  801137:	89 d0                	mov    %edx,%eax
  801139:	eb 18                	jmp    801153 <memcmp+0x50>
		s1++, s2++;
  80113b:	ff 45 fc             	incl   -0x4(%ebp)
  80113e:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801141:	8b 45 10             	mov    0x10(%ebp),%eax
  801144:	8d 50 ff             	lea    -0x1(%eax),%edx
  801147:	89 55 10             	mov    %edx,0x10(%ebp)
  80114a:	85 c0                	test   %eax,%eax
  80114c:	75 c9                	jne    801117 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80114e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801153:	c9                   	leave  
  801154:	c3                   	ret    

00801155 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801155:	55                   	push   %ebp
  801156:	89 e5                	mov    %esp,%ebp
  801158:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80115b:	8b 55 08             	mov    0x8(%ebp),%edx
  80115e:	8b 45 10             	mov    0x10(%ebp),%eax
  801161:	01 d0                	add    %edx,%eax
  801163:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801166:	eb 15                	jmp    80117d <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801168:	8b 45 08             	mov    0x8(%ebp),%eax
  80116b:	8a 00                	mov    (%eax),%al
  80116d:	0f b6 d0             	movzbl %al,%edx
  801170:	8b 45 0c             	mov    0xc(%ebp),%eax
  801173:	0f b6 c0             	movzbl %al,%eax
  801176:	39 c2                	cmp    %eax,%edx
  801178:	74 0d                	je     801187 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80117a:	ff 45 08             	incl   0x8(%ebp)
  80117d:	8b 45 08             	mov    0x8(%ebp),%eax
  801180:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801183:	72 e3                	jb     801168 <memfind+0x13>
  801185:	eb 01                	jmp    801188 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801187:	90                   	nop
	return (void *) s;
  801188:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80118b:	c9                   	leave  
  80118c:	c3                   	ret    

0080118d <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80118d:	55                   	push   %ebp
  80118e:	89 e5                	mov    %esp,%ebp
  801190:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801193:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80119a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011a1:	eb 03                	jmp    8011a6 <strtol+0x19>
		s++;
  8011a3:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a9:	8a 00                	mov    (%eax),%al
  8011ab:	3c 20                	cmp    $0x20,%al
  8011ad:	74 f4                	je     8011a3 <strtol+0x16>
  8011af:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b2:	8a 00                	mov    (%eax),%al
  8011b4:	3c 09                	cmp    $0x9,%al
  8011b6:	74 eb                	je     8011a3 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8011b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bb:	8a 00                	mov    (%eax),%al
  8011bd:	3c 2b                	cmp    $0x2b,%al
  8011bf:	75 05                	jne    8011c6 <strtol+0x39>
		s++;
  8011c1:	ff 45 08             	incl   0x8(%ebp)
  8011c4:	eb 13                	jmp    8011d9 <strtol+0x4c>
	else if (*s == '-')
  8011c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c9:	8a 00                	mov    (%eax),%al
  8011cb:	3c 2d                	cmp    $0x2d,%al
  8011cd:	75 0a                	jne    8011d9 <strtol+0x4c>
		s++, neg = 1;
  8011cf:	ff 45 08             	incl   0x8(%ebp)
  8011d2:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011d9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011dd:	74 06                	je     8011e5 <strtol+0x58>
  8011df:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011e3:	75 20                	jne    801205 <strtol+0x78>
  8011e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e8:	8a 00                	mov    (%eax),%al
  8011ea:	3c 30                	cmp    $0x30,%al
  8011ec:	75 17                	jne    801205 <strtol+0x78>
  8011ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f1:	40                   	inc    %eax
  8011f2:	8a 00                	mov    (%eax),%al
  8011f4:	3c 78                	cmp    $0x78,%al
  8011f6:	75 0d                	jne    801205 <strtol+0x78>
		s += 2, base = 16;
  8011f8:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011fc:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801203:	eb 28                	jmp    80122d <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801205:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801209:	75 15                	jne    801220 <strtol+0x93>
  80120b:	8b 45 08             	mov    0x8(%ebp),%eax
  80120e:	8a 00                	mov    (%eax),%al
  801210:	3c 30                	cmp    $0x30,%al
  801212:	75 0c                	jne    801220 <strtol+0x93>
		s++, base = 8;
  801214:	ff 45 08             	incl   0x8(%ebp)
  801217:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80121e:	eb 0d                	jmp    80122d <strtol+0xa0>
	else if (base == 0)
  801220:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801224:	75 07                	jne    80122d <strtol+0xa0>
		base = 10;
  801226:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80122d:	8b 45 08             	mov    0x8(%ebp),%eax
  801230:	8a 00                	mov    (%eax),%al
  801232:	3c 2f                	cmp    $0x2f,%al
  801234:	7e 19                	jle    80124f <strtol+0xc2>
  801236:	8b 45 08             	mov    0x8(%ebp),%eax
  801239:	8a 00                	mov    (%eax),%al
  80123b:	3c 39                	cmp    $0x39,%al
  80123d:	7f 10                	jg     80124f <strtol+0xc2>
			dig = *s - '0';
  80123f:	8b 45 08             	mov    0x8(%ebp),%eax
  801242:	8a 00                	mov    (%eax),%al
  801244:	0f be c0             	movsbl %al,%eax
  801247:	83 e8 30             	sub    $0x30,%eax
  80124a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80124d:	eb 42                	jmp    801291 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80124f:	8b 45 08             	mov    0x8(%ebp),%eax
  801252:	8a 00                	mov    (%eax),%al
  801254:	3c 60                	cmp    $0x60,%al
  801256:	7e 19                	jle    801271 <strtol+0xe4>
  801258:	8b 45 08             	mov    0x8(%ebp),%eax
  80125b:	8a 00                	mov    (%eax),%al
  80125d:	3c 7a                	cmp    $0x7a,%al
  80125f:	7f 10                	jg     801271 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801261:	8b 45 08             	mov    0x8(%ebp),%eax
  801264:	8a 00                	mov    (%eax),%al
  801266:	0f be c0             	movsbl %al,%eax
  801269:	83 e8 57             	sub    $0x57,%eax
  80126c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80126f:	eb 20                	jmp    801291 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801271:	8b 45 08             	mov    0x8(%ebp),%eax
  801274:	8a 00                	mov    (%eax),%al
  801276:	3c 40                	cmp    $0x40,%al
  801278:	7e 39                	jle    8012b3 <strtol+0x126>
  80127a:	8b 45 08             	mov    0x8(%ebp),%eax
  80127d:	8a 00                	mov    (%eax),%al
  80127f:	3c 5a                	cmp    $0x5a,%al
  801281:	7f 30                	jg     8012b3 <strtol+0x126>
			dig = *s - 'A' + 10;
  801283:	8b 45 08             	mov    0x8(%ebp),%eax
  801286:	8a 00                	mov    (%eax),%al
  801288:	0f be c0             	movsbl %al,%eax
  80128b:	83 e8 37             	sub    $0x37,%eax
  80128e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801291:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801294:	3b 45 10             	cmp    0x10(%ebp),%eax
  801297:	7d 19                	jge    8012b2 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801299:	ff 45 08             	incl   0x8(%ebp)
  80129c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80129f:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012a3:	89 c2                	mov    %eax,%edx
  8012a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012a8:	01 d0                	add    %edx,%eax
  8012aa:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012ad:	e9 7b ff ff ff       	jmp    80122d <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8012b2:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8012b3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012b7:	74 08                	je     8012c1 <strtol+0x134>
		*endptr = (char *) s;
  8012b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012bc:	8b 55 08             	mov    0x8(%ebp),%edx
  8012bf:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012c1:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012c5:	74 07                	je     8012ce <strtol+0x141>
  8012c7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ca:	f7 d8                	neg    %eax
  8012cc:	eb 03                	jmp    8012d1 <strtol+0x144>
  8012ce:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012d1:	c9                   	leave  
  8012d2:	c3                   	ret    

008012d3 <ltostr>:

void
ltostr(long value, char *str)
{
  8012d3:	55                   	push   %ebp
  8012d4:	89 e5                	mov    %esp,%ebp
  8012d6:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012d9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012e0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012e7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012eb:	79 13                	jns    801300 <ltostr+0x2d>
	{
		neg = 1;
  8012ed:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f7:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012fa:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012fd:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801300:	8b 45 08             	mov    0x8(%ebp),%eax
  801303:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801308:	99                   	cltd   
  801309:	f7 f9                	idiv   %ecx
  80130b:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80130e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801311:	8d 50 01             	lea    0x1(%eax),%edx
  801314:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801317:	89 c2                	mov    %eax,%edx
  801319:	8b 45 0c             	mov    0xc(%ebp),%eax
  80131c:	01 d0                	add    %edx,%eax
  80131e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801321:	83 c2 30             	add    $0x30,%edx
  801324:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801326:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801329:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80132e:	f7 e9                	imul   %ecx
  801330:	c1 fa 02             	sar    $0x2,%edx
  801333:	89 c8                	mov    %ecx,%eax
  801335:	c1 f8 1f             	sar    $0x1f,%eax
  801338:	29 c2                	sub    %eax,%edx
  80133a:	89 d0                	mov    %edx,%eax
  80133c:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80133f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801343:	75 bb                	jne    801300 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801345:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80134c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80134f:	48                   	dec    %eax
  801350:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801353:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801357:	74 3d                	je     801396 <ltostr+0xc3>
		start = 1 ;
  801359:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801360:	eb 34                	jmp    801396 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801362:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801365:	8b 45 0c             	mov    0xc(%ebp),%eax
  801368:	01 d0                	add    %edx,%eax
  80136a:	8a 00                	mov    (%eax),%al
  80136c:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80136f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801372:	8b 45 0c             	mov    0xc(%ebp),%eax
  801375:	01 c2                	add    %eax,%edx
  801377:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80137a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80137d:	01 c8                	add    %ecx,%eax
  80137f:	8a 00                	mov    (%eax),%al
  801381:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801383:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801386:	8b 45 0c             	mov    0xc(%ebp),%eax
  801389:	01 c2                	add    %eax,%edx
  80138b:	8a 45 eb             	mov    -0x15(%ebp),%al
  80138e:	88 02                	mov    %al,(%edx)
		start++ ;
  801390:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801393:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801396:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801399:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80139c:	7c c4                	jl     801362 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80139e:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a4:	01 d0                	add    %edx,%eax
  8013a6:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013a9:	90                   	nop
  8013aa:	c9                   	leave  
  8013ab:	c3                   	ret    

008013ac <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013ac:	55                   	push   %ebp
  8013ad:	89 e5                	mov    %esp,%ebp
  8013af:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8013b2:	ff 75 08             	pushl  0x8(%ebp)
  8013b5:	e8 c4 f9 ff ff       	call   800d7e <strlen>
  8013ba:	83 c4 04             	add    $0x4,%esp
  8013bd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013c0:	ff 75 0c             	pushl  0xc(%ebp)
  8013c3:	e8 b6 f9 ff ff       	call   800d7e <strlen>
  8013c8:	83 c4 04             	add    $0x4,%esp
  8013cb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8013ce:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013d5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013dc:	eb 17                	jmp    8013f5 <strcconcat+0x49>
		final[s] = str1[s] ;
  8013de:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013e1:	8b 45 10             	mov    0x10(%ebp),%eax
  8013e4:	01 c2                	add    %eax,%edx
  8013e6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ec:	01 c8                	add    %ecx,%eax
  8013ee:	8a 00                	mov    (%eax),%al
  8013f0:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013f2:	ff 45 fc             	incl   -0x4(%ebp)
  8013f5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013f8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013fb:	7c e1                	jl     8013de <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013fd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801404:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80140b:	eb 1f                	jmp    80142c <strcconcat+0x80>
		final[s++] = str2[i] ;
  80140d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801410:	8d 50 01             	lea    0x1(%eax),%edx
  801413:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801416:	89 c2                	mov    %eax,%edx
  801418:	8b 45 10             	mov    0x10(%ebp),%eax
  80141b:	01 c2                	add    %eax,%edx
  80141d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801420:	8b 45 0c             	mov    0xc(%ebp),%eax
  801423:	01 c8                	add    %ecx,%eax
  801425:	8a 00                	mov    (%eax),%al
  801427:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801429:	ff 45 f8             	incl   -0x8(%ebp)
  80142c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80142f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801432:	7c d9                	jl     80140d <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801434:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801437:	8b 45 10             	mov    0x10(%ebp),%eax
  80143a:	01 d0                	add    %edx,%eax
  80143c:	c6 00 00             	movb   $0x0,(%eax)
}
  80143f:	90                   	nop
  801440:	c9                   	leave  
  801441:	c3                   	ret    

00801442 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801442:	55                   	push   %ebp
  801443:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801445:	8b 45 14             	mov    0x14(%ebp),%eax
  801448:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80144e:	8b 45 14             	mov    0x14(%ebp),%eax
  801451:	8b 00                	mov    (%eax),%eax
  801453:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80145a:	8b 45 10             	mov    0x10(%ebp),%eax
  80145d:	01 d0                	add    %edx,%eax
  80145f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801465:	eb 0c                	jmp    801473 <strsplit+0x31>
			*string++ = 0;
  801467:	8b 45 08             	mov    0x8(%ebp),%eax
  80146a:	8d 50 01             	lea    0x1(%eax),%edx
  80146d:	89 55 08             	mov    %edx,0x8(%ebp)
  801470:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801473:	8b 45 08             	mov    0x8(%ebp),%eax
  801476:	8a 00                	mov    (%eax),%al
  801478:	84 c0                	test   %al,%al
  80147a:	74 18                	je     801494 <strsplit+0x52>
  80147c:	8b 45 08             	mov    0x8(%ebp),%eax
  80147f:	8a 00                	mov    (%eax),%al
  801481:	0f be c0             	movsbl %al,%eax
  801484:	50                   	push   %eax
  801485:	ff 75 0c             	pushl  0xc(%ebp)
  801488:	e8 83 fa ff ff       	call   800f10 <strchr>
  80148d:	83 c4 08             	add    $0x8,%esp
  801490:	85 c0                	test   %eax,%eax
  801492:	75 d3                	jne    801467 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801494:	8b 45 08             	mov    0x8(%ebp),%eax
  801497:	8a 00                	mov    (%eax),%al
  801499:	84 c0                	test   %al,%al
  80149b:	74 5a                	je     8014f7 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80149d:	8b 45 14             	mov    0x14(%ebp),%eax
  8014a0:	8b 00                	mov    (%eax),%eax
  8014a2:	83 f8 0f             	cmp    $0xf,%eax
  8014a5:	75 07                	jne    8014ae <strsplit+0x6c>
		{
			return 0;
  8014a7:	b8 00 00 00 00       	mov    $0x0,%eax
  8014ac:	eb 66                	jmp    801514 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014ae:	8b 45 14             	mov    0x14(%ebp),%eax
  8014b1:	8b 00                	mov    (%eax),%eax
  8014b3:	8d 48 01             	lea    0x1(%eax),%ecx
  8014b6:	8b 55 14             	mov    0x14(%ebp),%edx
  8014b9:	89 0a                	mov    %ecx,(%edx)
  8014bb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014c2:	8b 45 10             	mov    0x10(%ebp),%eax
  8014c5:	01 c2                	add    %eax,%edx
  8014c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ca:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014cc:	eb 03                	jmp    8014d1 <strsplit+0x8f>
			string++;
  8014ce:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d4:	8a 00                	mov    (%eax),%al
  8014d6:	84 c0                	test   %al,%al
  8014d8:	74 8b                	je     801465 <strsplit+0x23>
  8014da:	8b 45 08             	mov    0x8(%ebp),%eax
  8014dd:	8a 00                	mov    (%eax),%al
  8014df:	0f be c0             	movsbl %al,%eax
  8014e2:	50                   	push   %eax
  8014e3:	ff 75 0c             	pushl  0xc(%ebp)
  8014e6:	e8 25 fa ff ff       	call   800f10 <strchr>
  8014eb:	83 c4 08             	add    $0x8,%esp
  8014ee:	85 c0                	test   %eax,%eax
  8014f0:	74 dc                	je     8014ce <strsplit+0x8c>
			string++;
	}
  8014f2:	e9 6e ff ff ff       	jmp    801465 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014f7:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014f8:	8b 45 14             	mov    0x14(%ebp),%eax
  8014fb:	8b 00                	mov    (%eax),%eax
  8014fd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801504:	8b 45 10             	mov    0x10(%ebp),%eax
  801507:	01 d0                	add    %edx,%eax
  801509:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80150f:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801514:	c9                   	leave  
  801515:	c3                   	ret    

00801516 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801516:	55                   	push   %ebp
  801517:	89 e5                	mov    %esp,%ebp
  801519:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80151c:	8b 45 08             	mov    0x8(%ebp),%eax
  80151f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801522:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801529:	eb 4a                	jmp    801575 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80152b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80152e:	8b 45 08             	mov    0x8(%ebp),%eax
  801531:	01 c2                	add    %eax,%edx
  801533:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801536:	8b 45 0c             	mov    0xc(%ebp),%eax
  801539:	01 c8                	add    %ecx,%eax
  80153b:	8a 00                	mov    (%eax),%al
  80153d:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80153f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801542:	8b 45 0c             	mov    0xc(%ebp),%eax
  801545:	01 d0                	add    %edx,%eax
  801547:	8a 00                	mov    (%eax),%al
  801549:	3c 40                	cmp    $0x40,%al
  80154b:	7e 25                	jle    801572 <str2lower+0x5c>
  80154d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801550:	8b 45 0c             	mov    0xc(%ebp),%eax
  801553:	01 d0                	add    %edx,%eax
  801555:	8a 00                	mov    (%eax),%al
  801557:	3c 5a                	cmp    $0x5a,%al
  801559:	7f 17                	jg     801572 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80155b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80155e:	8b 45 08             	mov    0x8(%ebp),%eax
  801561:	01 d0                	add    %edx,%eax
  801563:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801566:	8b 55 08             	mov    0x8(%ebp),%edx
  801569:	01 ca                	add    %ecx,%edx
  80156b:	8a 12                	mov    (%edx),%dl
  80156d:	83 c2 20             	add    $0x20,%edx
  801570:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801572:	ff 45 fc             	incl   -0x4(%ebp)
  801575:	ff 75 0c             	pushl  0xc(%ebp)
  801578:	e8 01 f8 ff ff       	call   800d7e <strlen>
  80157d:	83 c4 04             	add    $0x4,%esp
  801580:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801583:	7f a6                	jg     80152b <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801585:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801588:	c9                   	leave  
  801589:	c3                   	ret    

0080158a <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80158a:	55                   	push   %ebp
  80158b:	89 e5                	mov    %esp,%ebp
  80158d:	57                   	push   %edi
  80158e:	56                   	push   %esi
  80158f:	53                   	push   %ebx
  801590:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801593:	8b 45 08             	mov    0x8(%ebp),%eax
  801596:	8b 55 0c             	mov    0xc(%ebp),%edx
  801599:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80159c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80159f:	8b 7d 18             	mov    0x18(%ebp),%edi
  8015a2:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8015a5:	cd 30                	int    $0x30
  8015a7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8015aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8015ad:	83 c4 10             	add    $0x10,%esp
  8015b0:	5b                   	pop    %ebx
  8015b1:	5e                   	pop    %esi
  8015b2:	5f                   	pop    %edi
  8015b3:	5d                   	pop    %ebp
  8015b4:	c3                   	ret    

008015b5 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8015b5:	55                   	push   %ebp
  8015b6:	89 e5                	mov    %esp,%ebp
  8015b8:	83 ec 04             	sub    $0x4,%esp
  8015bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8015be:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8015c1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8015c4:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8015c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8015cb:	6a 00                	push   $0x0
  8015cd:	51                   	push   %ecx
  8015ce:	52                   	push   %edx
  8015cf:	ff 75 0c             	pushl  0xc(%ebp)
  8015d2:	50                   	push   %eax
  8015d3:	6a 00                	push   $0x0
  8015d5:	e8 b0 ff ff ff       	call   80158a <syscall>
  8015da:	83 c4 18             	add    $0x18,%esp
}
  8015dd:	90                   	nop
  8015de:	c9                   	leave  
  8015df:	c3                   	ret    

008015e0 <sys_cgetc>:

int
sys_cgetc(void)
{
  8015e0:	55                   	push   %ebp
  8015e1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8015e3:	6a 00                	push   $0x0
  8015e5:	6a 00                	push   $0x0
  8015e7:	6a 00                	push   $0x0
  8015e9:	6a 00                	push   $0x0
  8015eb:	6a 00                	push   $0x0
  8015ed:	6a 02                	push   $0x2
  8015ef:	e8 96 ff ff ff       	call   80158a <syscall>
  8015f4:	83 c4 18             	add    $0x18,%esp
}
  8015f7:	c9                   	leave  
  8015f8:	c3                   	ret    

008015f9 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8015f9:	55                   	push   %ebp
  8015fa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8015fc:	6a 00                	push   $0x0
  8015fe:	6a 00                	push   $0x0
  801600:	6a 00                	push   $0x0
  801602:	6a 00                	push   $0x0
  801604:	6a 00                	push   $0x0
  801606:	6a 03                	push   $0x3
  801608:	e8 7d ff ff ff       	call   80158a <syscall>
  80160d:	83 c4 18             	add    $0x18,%esp
}
  801610:	90                   	nop
  801611:	c9                   	leave  
  801612:	c3                   	ret    

00801613 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801613:	55                   	push   %ebp
  801614:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801616:	6a 00                	push   $0x0
  801618:	6a 00                	push   $0x0
  80161a:	6a 00                	push   $0x0
  80161c:	6a 00                	push   $0x0
  80161e:	6a 00                	push   $0x0
  801620:	6a 04                	push   $0x4
  801622:	e8 63 ff ff ff       	call   80158a <syscall>
  801627:	83 c4 18             	add    $0x18,%esp
}
  80162a:	90                   	nop
  80162b:	c9                   	leave  
  80162c:	c3                   	ret    

0080162d <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80162d:	55                   	push   %ebp
  80162e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801630:	8b 55 0c             	mov    0xc(%ebp),%edx
  801633:	8b 45 08             	mov    0x8(%ebp),%eax
  801636:	6a 00                	push   $0x0
  801638:	6a 00                	push   $0x0
  80163a:	6a 00                	push   $0x0
  80163c:	52                   	push   %edx
  80163d:	50                   	push   %eax
  80163e:	6a 08                	push   $0x8
  801640:	e8 45 ff ff ff       	call   80158a <syscall>
  801645:	83 c4 18             	add    $0x18,%esp
}
  801648:	c9                   	leave  
  801649:	c3                   	ret    

0080164a <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80164a:	55                   	push   %ebp
  80164b:	89 e5                	mov    %esp,%ebp
  80164d:	56                   	push   %esi
  80164e:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80164f:	8b 75 18             	mov    0x18(%ebp),%esi
  801652:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801655:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801658:	8b 55 0c             	mov    0xc(%ebp),%edx
  80165b:	8b 45 08             	mov    0x8(%ebp),%eax
  80165e:	56                   	push   %esi
  80165f:	53                   	push   %ebx
  801660:	51                   	push   %ecx
  801661:	52                   	push   %edx
  801662:	50                   	push   %eax
  801663:	6a 09                	push   $0x9
  801665:	e8 20 ff ff ff       	call   80158a <syscall>
  80166a:	83 c4 18             	add    $0x18,%esp
}
  80166d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801670:	5b                   	pop    %ebx
  801671:	5e                   	pop    %esi
  801672:	5d                   	pop    %ebp
  801673:	c3                   	ret    

00801674 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801674:	55                   	push   %ebp
  801675:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801677:	6a 00                	push   $0x0
  801679:	6a 00                	push   $0x0
  80167b:	6a 00                	push   $0x0
  80167d:	6a 00                	push   $0x0
  80167f:	ff 75 08             	pushl  0x8(%ebp)
  801682:	6a 0a                	push   $0xa
  801684:	e8 01 ff ff ff       	call   80158a <syscall>
  801689:	83 c4 18             	add    $0x18,%esp
}
  80168c:	c9                   	leave  
  80168d:	c3                   	ret    

0080168e <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80168e:	55                   	push   %ebp
  80168f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801691:	6a 00                	push   $0x0
  801693:	6a 00                	push   $0x0
  801695:	6a 00                	push   $0x0
  801697:	ff 75 0c             	pushl  0xc(%ebp)
  80169a:	ff 75 08             	pushl  0x8(%ebp)
  80169d:	6a 0b                	push   $0xb
  80169f:	e8 e6 fe ff ff       	call   80158a <syscall>
  8016a4:	83 c4 18             	add    $0x18,%esp
}
  8016a7:	c9                   	leave  
  8016a8:	c3                   	ret    

008016a9 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8016a9:	55                   	push   %ebp
  8016aa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8016ac:	6a 00                	push   $0x0
  8016ae:	6a 00                	push   $0x0
  8016b0:	6a 00                	push   $0x0
  8016b2:	6a 00                	push   $0x0
  8016b4:	6a 00                	push   $0x0
  8016b6:	6a 0c                	push   $0xc
  8016b8:	e8 cd fe ff ff       	call   80158a <syscall>
  8016bd:	83 c4 18             	add    $0x18,%esp
}
  8016c0:	c9                   	leave  
  8016c1:	c3                   	ret    

008016c2 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8016c2:	55                   	push   %ebp
  8016c3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8016c5:	6a 00                	push   $0x0
  8016c7:	6a 00                	push   $0x0
  8016c9:	6a 00                	push   $0x0
  8016cb:	6a 00                	push   $0x0
  8016cd:	6a 00                	push   $0x0
  8016cf:	6a 0d                	push   $0xd
  8016d1:	e8 b4 fe ff ff       	call   80158a <syscall>
  8016d6:	83 c4 18             	add    $0x18,%esp
}
  8016d9:	c9                   	leave  
  8016da:	c3                   	ret    

008016db <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8016db:	55                   	push   %ebp
  8016dc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8016de:	6a 00                	push   $0x0
  8016e0:	6a 00                	push   $0x0
  8016e2:	6a 00                	push   $0x0
  8016e4:	6a 00                	push   $0x0
  8016e6:	6a 00                	push   $0x0
  8016e8:	6a 0e                	push   $0xe
  8016ea:	e8 9b fe ff ff       	call   80158a <syscall>
  8016ef:	83 c4 18             	add    $0x18,%esp
}
  8016f2:	c9                   	leave  
  8016f3:	c3                   	ret    

008016f4 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8016f4:	55                   	push   %ebp
  8016f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8016f7:	6a 00                	push   $0x0
  8016f9:	6a 00                	push   $0x0
  8016fb:	6a 00                	push   $0x0
  8016fd:	6a 00                	push   $0x0
  8016ff:	6a 00                	push   $0x0
  801701:	6a 0f                	push   $0xf
  801703:	e8 82 fe ff ff       	call   80158a <syscall>
  801708:	83 c4 18             	add    $0x18,%esp
}
  80170b:	c9                   	leave  
  80170c:	c3                   	ret    

0080170d <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80170d:	55                   	push   %ebp
  80170e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801710:	6a 00                	push   $0x0
  801712:	6a 00                	push   $0x0
  801714:	6a 00                	push   $0x0
  801716:	6a 00                	push   $0x0
  801718:	ff 75 08             	pushl  0x8(%ebp)
  80171b:	6a 10                	push   $0x10
  80171d:	e8 68 fe ff ff       	call   80158a <syscall>
  801722:	83 c4 18             	add    $0x18,%esp
}
  801725:	c9                   	leave  
  801726:	c3                   	ret    

00801727 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801727:	55                   	push   %ebp
  801728:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80172a:	6a 00                	push   $0x0
  80172c:	6a 00                	push   $0x0
  80172e:	6a 00                	push   $0x0
  801730:	6a 00                	push   $0x0
  801732:	6a 00                	push   $0x0
  801734:	6a 11                	push   $0x11
  801736:	e8 4f fe ff ff       	call   80158a <syscall>
  80173b:	83 c4 18             	add    $0x18,%esp
}
  80173e:	90                   	nop
  80173f:	c9                   	leave  
  801740:	c3                   	ret    

00801741 <sys_cputc>:

void
sys_cputc(const char c)
{
  801741:	55                   	push   %ebp
  801742:	89 e5                	mov    %esp,%ebp
  801744:	83 ec 04             	sub    $0x4,%esp
  801747:	8b 45 08             	mov    0x8(%ebp),%eax
  80174a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80174d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801751:	6a 00                	push   $0x0
  801753:	6a 00                	push   $0x0
  801755:	6a 00                	push   $0x0
  801757:	6a 00                	push   $0x0
  801759:	50                   	push   %eax
  80175a:	6a 01                	push   $0x1
  80175c:	e8 29 fe ff ff       	call   80158a <syscall>
  801761:	83 c4 18             	add    $0x18,%esp
}
  801764:	90                   	nop
  801765:	c9                   	leave  
  801766:	c3                   	ret    

00801767 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801767:	55                   	push   %ebp
  801768:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80176a:	6a 00                	push   $0x0
  80176c:	6a 00                	push   $0x0
  80176e:	6a 00                	push   $0x0
  801770:	6a 00                	push   $0x0
  801772:	6a 00                	push   $0x0
  801774:	6a 14                	push   $0x14
  801776:	e8 0f fe ff ff       	call   80158a <syscall>
  80177b:	83 c4 18             	add    $0x18,%esp
}
  80177e:	90                   	nop
  80177f:	c9                   	leave  
  801780:	c3                   	ret    

00801781 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801781:	55                   	push   %ebp
  801782:	89 e5                	mov    %esp,%ebp
  801784:	83 ec 04             	sub    $0x4,%esp
  801787:	8b 45 10             	mov    0x10(%ebp),%eax
  80178a:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80178d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801790:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801794:	8b 45 08             	mov    0x8(%ebp),%eax
  801797:	6a 00                	push   $0x0
  801799:	51                   	push   %ecx
  80179a:	52                   	push   %edx
  80179b:	ff 75 0c             	pushl  0xc(%ebp)
  80179e:	50                   	push   %eax
  80179f:	6a 15                	push   $0x15
  8017a1:	e8 e4 fd ff ff       	call   80158a <syscall>
  8017a6:	83 c4 18             	add    $0x18,%esp
}
  8017a9:	c9                   	leave  
  8017aa:	c3                   	ret    

008017ab <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8017ab:	55                   	push   %ebp
  8017ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8017ae:	8b 55 10             	mov    0x10(%ebp),%edx
  8017b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017b4:	6a 00                	push   $0x0
  8017b6:	6a 00                	push   $0x0
  8017b8:	52                   	push   %edx
  8017b9:	50                   	push   %eax
  8017ba:	ff 75 08             	pushl  0x8(%ebp)
  8017bd:	6a 16                	push   $0x16
  8017bf:	e8 c6 fd ff ff       	call   80158a <syscall>
  8017c4:	83 c4 18             	add    $0x18,%esp
}
  8017c7:	c9                   	leave  
  8017c8:	c3                   	ret    

008017c9 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8017c9:	55                   	push   %ebp
  8017ca:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017cc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d2:	6a 00                	push   $0x0
  8017d4:	6a 00                	push   $0x0
  8017d6:	6a 00                	push   $0x0
  8017d8:	52                   	push   %edx
  8017d9:	50                   	push   %eax
  8017da:	6a 17                	push   $0x17
  8017dc:	e8 a9 fd ff ff       	call   80158a <syscall>
  8017e1:	83 c4 18             	add    $0x18,%esp
}
  8017e4:	c9                   	leave  
  8017e5:	c3                   	ret    

008017e6 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8017e6:	55                   	push   %ebp
  8017e7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017e9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ef:	6a 00                	push   $0x0
  8017f1:	6a 00                	push   $0x0
  8017f3:	6a 00                	push   $0x0
  8017f5:	52                   	push   %edx
  8017f6:	50                   	push   %eax
  8017f7:	6a 18                	push   $0x18
  8017f9:	e8 8c fd ff ff       	call   80158a <syscall>
  8017fe:	83 c4 18             	add    $0x18,%esp
}
  801801:	c9                   	leave  
  801802:	c3                   	ret    

00801803 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801803:	55                   	push   %ebp
  801804:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801806:	8b 45 08             	mov    0x8(%ebp),%eax
  801809:	6a 00                	push   $0x0
  80180b:	ff 75 14             	pushl  0x14(%ebp)
  80180e:	ff 75 10             	pushl  0x10(%ebp)
  801811:	ff 75 0c             	pushl  0xc(%ebp)
  801814:	50                   	push   %eax
  801815:	6a 19                	push   $0x19
  801817:	e8 6e fd ff ff       	call   80158a <syscall>
  80181c:	83 c4 18             	add    $0x18,%esp
}
  80181f:	c9                   	leave  
  801820:	c3                   	ret    

00801821 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801821:	55                   	push   %ebp
  801822:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801824:	8b 45 08             	mov    0x8(%ebp),%eax
  801827:	6a 00                	push   $0x0
  801829:	6a 00                	push   $0x0
  80182b:	6a 00                	push   $0x0
  80182d:	6a 00                	push   $0x0
  80182f:	50                   	push   %eax
  801830:	6a 1a                	push   $0x1a
  801832:	e8 53 fd ff ff       	call   80158a <syscall>
  801837:	83 c4 18             	add    $0x18,%esp
}
  80183a:	90                   	nop
  80183b:	c9                   	leave  
  80183c:	c3                   	ret    

0080183d <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80183d:	55                   	push   %ebp
  80183e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801840:	8b 45 08             	mov    0x8(%ebp),%eax
  801843:	6a 00                	push   $0x0
  801845:	6a 00                	push   $0x0
  801847:	6a 00                	push   $0x0
  801849:	6a 00                	push   $0x0
  80184b:	50                   	push   %eax
  80184c:	6a 1b                	push   $0x1b
  80184e:	e8 37 fd ff ff       	call   80158a <syscall>
  801853:	83 c4 18             	add    $0x18,%esp
}
  801856:	c9                   	leave  
  801857:	c3                   	ret    

00801858 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801858:	55                   	push   %ebp
  801859:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80185b:	6a 00                	push   $0x0
  80185d:	6a 00                	push   $0x0
  80185f:	6a 00                	push   $0x0
  801861:	6a 00                	push   $0x0
  801863:	6a 00                	push   $0x0
  801865:	6a 05                	push   $0x5
  801867:	e8 1e fd ff ff       	call   80158a <syscall>
  80186c:	83 c4 18             	add    $0x18,%esp
}
  80186f:	c9                   	leave  
  801870:	c3                   	ret    

00801871 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801871:	55                   	push   %ebp
  801872:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801874:	6a 00                	push   $0x0
  801876:	6a 00                	push   $0x0
  801878:	6a 00                	push   $0x0
  80187a:	6a 00                	push   $0x0
  80187c:	6a 00                	push   $0x0
  80187e:	6a 06                	push   $0x6
  801880:	e8 05 fd ff ff       	call   80158a <syscall>
  801885:	83 c4 18             	add    $0x18,%esp
}
  801888:	c9                   	leave  
  801889:	c3                   	ret    

0080188a <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80188a:	55                   	push   %ebp
  80188b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80188d:	6a 00                	push   $0x0
  80188f:	6a 00                	push   $0x0
  801891:	6a 00                	push   $0x0
  801893:	6a 00                	push   $0x0
  801895:	6a 00                	push   $0x0
  801897:	6a 07                	push   $0x7
  801899:	e8 ec fc ff ff       	call   80158a <syscall>
  80189e:	83 c4 18             	add    $0x18,%esp
}
  8018a1:	c9                   	leave  
  8018a2:	c3                   	ret    

008018a3 <sys_exit_env>:


void sys_exit_env(void)
{
  8018a3:	55                   	push   %ebp
  8018a4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8018a6:	6a 00                	push   $0x0
  8018a8:	6a 00                	push   $0x0
  8018aa:	6a 00                	push   $0x0
  8018ac:	6a 00                	push   $0x0
  8018ae:	6a 00                	push   $0x0
  8018b0:	6a 1c                	push   $0x1c
  8018b2:	e8 d3 fc ff ff       	call   80158a <syscall>
  8018b7:	83 c4 18             	add    $0x18,%esp
}
  8018ba:	90                   	nop
  8018bb:	c9                   	leave  
  8018bc:	c3                   	ret    

008018bd <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8018bd:	55                   	push   %ebp
  8018be:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8018c0:	6a 00                	push   $0x0
  8018c2:	6a 00                	push   $0x0
  8018c4:	ff 75 10             	pushl  0x10(%ebp)
  8018c7:	ff 75 0c             	pushl  0xc(%ebp)
  8018ca:	ff 75 08             	pushl  0x8(%ebp)
  8018cd:	6a 13                	push   $0x13
  8018cf:	e8 b6 fc ff ff       	call   80158a <syscall>
  8018d4:	83 c4 18             	add    $0x18,%esp
	return ;
  8018d7:	90                   	nop
}
  8018d8:	c9                   	leave  
  8018d9:	c3                   	ret    

008018da <sys_rcr2>:
uint32 sys_rcr2()
{
  8018da:	55                   	push   %ebp
  8018db:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8018dd:	6a 00                	push   $0x0
  8018df:	6a 00                	push   $0x0
  8018e1:	6a 00                	push   $0x0
  8018e3:	6a 00                	push   $0x0
  8018e5:	6a 00                	push   $0x0
  8018e7:	6a 1e                	push   $0x1e
  8018e9:	e8 9c fc ff ff       	call   80158a <syscall>
  8018ee:	83 c4 18             	add    $0x18,%esp
}
  8018f1:	c9                   	leave  
  8018f2:	c3                   	ret    

008018f3 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8018f3:	55                   	push   %ebp
  8018f4:	89 e5                	mov    %esp,%ebp
  8018f6:	83 ec 04             	sub    $0x4,%esp
  8018f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8018fc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8018ff:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801903:	6a 00                	push   $0x0
  801905:	6a 00                	push   $0x0
  801907:	6a 00                	push   $0x0
  801909:	6a 00                	push   $0x0
  80190b:	50                   	push   %eax
  80190c:	6a 1f                	push   $0x1f
  80190e:	e8 77 fc ff ff       	call   80158a <syscall>
  801913:	83 c4 18             	add    $0x18,%esp
	return ;
  801916:	90                   	nop
}
  801917:	c9                   	leave  
  801918:	c3                   	ret    

00801919 <rsttst>:
void rsttst()
{
  801919:	55                   	push   %ebp
  80191a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80191c:	6a 00                	push   $0x0
  80191e:	6a 00                	push   $0x0
  801920:	6a 00                	push   $0x0
  801922:	6a 00                	push   $0x0
  801924:	6a 00                	push   $0x0
  801926:	6a 21                	push   $0x21
  801928:	e8 5d fc ff ff       	call   80158a <syscall>
  80192d:	83 c4 18             	add    $0x18,%esp
	return ;
  801930:	90                   	nop
}
  801931:	c9                   	leave  
  801932:	c3                   	ret    

00801933 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801933:	55                   	push   %ebp
  801934:	89 e5                	mov    %esp,%ebp
  801936:	83 ec 04             	sub    $0x4,%esp
  801939:	8b 45 14             	mov    0x14(%ebp),%eax
  80193c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80193f:	8b 55 18             	mov    0x18(%ebp),%edx
  801942:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801946:	52                   	push   %edx
  801947:	50                   	push   %eax
  801948:	ff 75 10             	pushl  0x10(%ebp)
  80194b:	ff 75 0c             	pushl  0xc(%ebp)
  80194e:	ff 75 08             	pushl  0x8(%ebp)
  801951:	6a 20                	push   $0x20
  801953:	e8 32 fc ff ff       	call   80158a <syscall>
  801958:	83 c4 18             	add    $0x18,%esp
	return ;
  80195b:	90                   	nop
}
  80195c:	c9                   	leave  
  80195d:	c3                   	ret    

0080195e <chktst>:
void chktst(uint32 n)
{
  80195e:	55                   	push   %ebp
  80195f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801961:	6a 00                	push   $0x0
  801963:	6a 00                	push   $0x0
  801965:	6a 00                	push   $0x0
  801967:	6a 00                	push   $0x0
  801969:	ff 75 08             	pushl  0x8(%ebp)
  80196c:	6a 22                	push   $0x22
  80196e:	e8 17 fc ff ff       	call   80158a <syscall>
  801973:	83 c4 18             	add    $0x18,%esp
	return ;
  801976:	90                   	nop
}
  801977:	c9                   	leave  
  801978:	c3                   	ret    

00801979 <inctst>:

void inctst()
{
  801979:	55                   	push   %ebp
  80197a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80197c:	6a 00                	push   $0x0
  80197e:	6a 00                	push   $0x0
  801980:	6a 00                	push   $0x0
  801982:	6a 00                	push   $0x0
  801984:	6a 00                	push   $0x0
  801986:	6a 23                	push   $0x23
  801988:	e8 fd fb ff ff       	call   80158a <syscall>
  80198d:	83 c4 18             	add    $0x18,%esp
	return ;
  801990:	90                   	nop
}
  801991:	c9                   	leave  
  801992:	c3                   	ret    

00801993 <gettst>:
uint32 gettst()
{
  801993:	55                   	push   %ebp
  801994:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801996:	6a 00                	push   $0x0
  801998:	6a 00                	push   $0x0
  80199a:	6a 00                	push   $0x0
  80199c:	6a 00                	push   $0x0
  80199e:	6a 00                	push   $0x0
  8019a0:	6a 24                	push   $0x24
  8019a2:	e8 e3 fb ff ff       	call   80158a <syscall>
  8019a7:	83 c4 18             	add    $0x18,%esp
}
  8019aa:	c9                   	leave  
  8019ab:	c3                   	ret    

008019ac <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8019ac:	55                   	push   %ebp
  8019ad:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8019af:	6a 00                	push   $0x0
  8019b1:	6a 00                	push   $0x0
  8019b3:	6a 00                	push   $0x0
  8019b5:	6a 00                	push   $0x0
  8019b7:	6a 00                	push   $0x0
  8019b9:	6a 25                	push   $0x25
  8019bb:	e8 ca fb ff ff       	call   80158a <syscall>
  8019c0:	83 c4 18             	add    $0x18,%esp
  8019c3:	a3 e4 f0 80 00       	mov    %eax,0x80f0e4
	return uheapPlaceStrategy ;
  8019c8:	a1 e4 f0 80 00       	mov    0x80f0e4,%eax
}
  8019cd:	c9                   	leave  
  8019ce:	c3                   	ret    

008019cf <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8019cf:	55                   	push   %ebp
  8019d0:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8019d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d5:	a3 e4 f0 80 00       	mov    %eax,0x80f0e4
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8019da:	6a 00                	push   $0x0
  8019dc:	6a 00                	push   $0x0
  8019de:	6a 00                	push   $0x0
  8019e0:	6a 00                	push   $0x0
  8019e2:	ff 75 08             	pushl  0x8(%ebp)
  8019e5:	6a 26                	push   $0x26
  8019e7:	e8 9e fb ff ff       	call   80158a <syscall>
  8019ec:	83 c4 18             	add    $0x18,%esp
	return ;
  8019ef:	90                   	nop
}
  8019f0:	c9                   	leave  
  8019f1:	c3                   	ret    

008019f2 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8019f2:	55                   	push   %ebp
  8019f3:	89 e5                	mov    %esp,%ebp
  8019f5:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8019f6:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8019f9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8019fc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801a02:	6a 00                	push   $0x0
  801a04:	53                   	push   %ebx
  801a05:	51                   	push   %ecx
  801a06:	52                   	push   %edx
  801a07:	50                   	push   %eax
  801a08:	6a 27                	push   $0x27
  801a0a:	e8 7b fb ff ff       	call   80158a <syscall>
  801a0f:	83 c4 18             	add    $0x18,%esp
}
  801a12:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801a15:	c9                   	leave  
  801a16:	c3                   	ret    

00801a17 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801a17:	55                   	push   %ebp
  801a18:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801a1a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a1d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a20:	6a 00                	push   $0x0
  801a22:	6a 00                	push   $0x0
  801a24:	6a 00                	push   $0x0
  801a26:	52                   	push   %edx
  801a27:	50                   	push   %eax
  801a28:	6a 28                	push   $0x28
  801a2a:	e8 5b fb ff ff       	call   80158a <syscall>
  801a2f:	83 c4 18             	add    $0x18,%esp
}
  801a32:	c9                   	leave  
  801a33:	c3                   	ret    

00801a34 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801a34:	55                   	push   %ebp
  801a35:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801a37:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801a3a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a3d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a40:	6a 00                	push   $0x0
  801a42:	51                   	push   %ecx
  801a43:	ff 75 10             	pushl  0x10(%ebp)
  801a46:	52                   	push   %edx
  801a47:	50                   	push   %eax
  801a48:	6a 29                	push   $0x29
  801a4a:	e8 3b fb ff ff       	call   80158a <syscall>
  801a4f:	83 c4 18             	add    $0x18,%esp
}
  801a52:	c9                   	leave  
  801a53:	c3                   	ret    

00801a54 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801a54:	55                   	push   %ebp
  801a55:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801a57:	6a 00                	push   $0x0
  801a59:	6a 00                	push   $0x0
  801a5b:	ff 75 10             	pushl  0x10(%ebp)
  801a5e:	ff 75 0c             	pushl  0xc(%ebp)
  801a61:	ff 75 08             	pushl  0x8(%ebp)
  801a64:	6a 12                	push   $0x12
  801a66:	e8 1f fb ff ff       	call   80158a <syscall>
  801a6b:	83 c4 18             	add    $0x18,%esp
	return ;
  801a6e:	90                   	nop
}
  801a6f:	c9                   	leave  
  801a70:	c3                   	ret    

00801a71 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a71:	55                   	push   %ebp
  801a72:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a74:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a77:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7a:	6a 00                	push   $0x0
  801a7c:	6a 00                	push   $0x0
  801a7e:	6a 00                	push   $0x0
  801a80:	52                   	push   %edx
  801a81:	50                   	push   %eax
  801a82:	6a 2a                	push   $0x2a
  801a84:	e8 01 fb ff ff       	call   80158a <syscall>
  801a89:	83 c4 18             	add    $0x18,%esp
	return;
  801a8c:	90                   	nop
}
  801a8d:	c9                   	leave  
  801a8e:	c3                   	ret    

00801a8f <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a8f:	55                   	push   %ebp
  801a90:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a92:	6a 00                	push   $0x0
  801a94:	6a 00                	push   $0x0
  801a96:	6a 00                	push   $0x0
  801a98:	6a 00                	push   $0x0
  801a9a:	6a 00                	push   $0x0
  801a9c:	6a 2b                	push   $0x2b
  801a9e:	e8 e7 fa ff ff       	call   80158a <syscall>
  801aa3:	83 c4 18             	add    $0x18,%esp
}
  801aa6:	c9                   	leave  
  801aa7:	c3                   	ret    

00801aa8 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801aa8:	55                   	push   %ebp
  801aa9:	89 e5                	mov    %esp,%ebp
  801aab:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801aae:	83 ec 04             	sub    $0x4,%esp
  801ab1:	68 e8 25 80 00       	push   $0x8025e8
  801ab6:	68 0a 01 00 00       	push   $0x10a
  801abb:	68 f8 25 80 00       	push   $0x8025f8
  801ac0:	e8 12 e9 ff ff       	call   8003d7 <_panic>

00801ac5 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801ac5:	55                   	push   %ebp
  801ac6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801ac8:	6a 00                	push   $0x0
  801aca:	6a 00                	push   $0x0
  801acc:	6a 00                	push   $0x0
  801ace:	ff 75 0c             	pushl  0xc(%ebp)
  801ad1:	ff 75 08             	pushl  0x8(%ebp)
  801ad4:	6a 33                	push   $0x33
  801ad6:	e8 af fa ff ff       	call   80158a <syscall>
  801adb:	83 c4 18             	add    $0x18,%esp
	return;
  801ade:	90                   	nop
}
  801adf:	c9                   	leave  
  801ae0:	c3                   	ret    

00801ae1 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801ae1:	55                   	push   %ebp
  801ae2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801ae4:	6a 00                	push   $0x0
  801ae6:	6a 00                	push   $0x0
  801ae8:	6a 00                	push   $0x0
  801aea:	ff 75 0c             	pushl  0xc(%ebp)
  801aed:	ff 75 08             	pushl  0x8(%ebp)
  801af0:	6a 34                	push   $0x34
  801af2:	e8 93 fa ff ff       	call   80158a <syscall>
  801af7:	83 c4 18             	add    $0x18,%esp
	return ;
  801afa:	90                   	nop
}
  801afb:	c9                   	leave  
  801afc:	c3                   	ret    
  801afd:	66 90                	xchg   %ax,%ax
  801aff:	90                   	nop

00801b00 <__udivdi3>:
  801b00:	55                   	push   %ebp
  801b01:	57                   	push   %edi
  801b02:	56                   	push   %esi
  801b03:	53                   	push   %ebx
  801b04:	83 ec 1c             	sub    $0x1c,%esp
  801b07:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801b0b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801b0f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b13:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801b17:	89 ca                	mov    %ecx,%edx
  801b19:	89 f8                	mov    %edi,%eax
  801b1b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801b1f:	85 f6                	test   %esi,%esi
  801b21:	75 2d                	jne    801b50 <__udivdi3+0x50>
  801b23:	39 cf                	cmp    %ecx,%edi
  801b25:	77 65                	ja     801b8c <__udivdi3+0x8c>
  801b27:	89 fd                	mov    %edi,%ebp
  801b29:	85 ff                	test   %edi,%edi
  801b2b:	75 0b                	jne    801b38 <__udivdi3+0x38>
  801b2d:	b8 01 00 00 00       	mov    $0x1,%eax
  801b32:	31 d2                	xor    %edx,%edx
  801b34:	f7 f7                	div    %edi
  801b36:	89 c5                	mov    %eax,%ebp
  801b38:	31 d2                	xor    %edx,%edx
  801b3a:	89 c8                	mov    %ecx,%eax
  801b3c:	f7 f5                	div    %ebp
  801b3e:	89 c1                	mov    %eax,%ecx
  801b40:	89 d8                	mov    %ebx,%eax
  801b42:	f7 f5                	div    %ebp
  801b44:	89 cf                	mov    %ecx,%edi
  801b46:	89 fa                	mov    %edi,%edx
  801b48:	83 c4 1c             	add    $0x1c,%esp
  801b4b:	5b                   	pop    %ebx
  801b4c:	5e                   	pop    %esi
  801b4d:	5f                   	pop    %edi
  801b4e:	5d                   	pop    %ebp
  801b4f:	c3                   	ret    
  801b50:	39 ce                	cmp    %ecx,%esi
  801b52:	77 28                	ja     801b7c <__udivdi3+0x7c>
  801b54:	0f bd fe             	bsr    %esi,%edi
  801b57:	83 f7 1f             	xor    $0x1f,%edi
  801b5a:	75 40                	jne    801b9c <__udivdi3+0x9c>
  801b5c:	39 ce                	cmp    %ecx,%esi
  801b5e:	72 0a                	jb     801b6a <__udivdi3+0x6a>
  801b60:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801b64:	0f 87 9e 00 00 00    	ja     801c08 <__udivdi3+0x108>
  801b6a:	b8 01 00 00 00       	mov    $0x1,%eax
  801b6f:	89 fa                	mov    %edi,%edx
  801b71:	83 c4 1c             	add    $0x1c,%esp
  801b74:	5b                   	pop    %ebx
  801b75:	5e                   	pop    %esi
  801b76:	5f                   	pop    %edi
  801b77:	5d                   	pop    %ebp
  801b78:	c3                   	ret    
  801b79:	8d 76 00             	lea    0x0(%esi),%esi
  801b7c:	31 ff                	xor    %edi,%edi
  801b7e:	31 c0                	xor    %eax,%eax
  801b80:	89 fa                	mov    %edi,%edx
  801b82:	83 c4 1c             	add    $0x1c,%esp
  801b85:	5b                   	pop    %ebx
  801b86:	5e                   	pop    %esi
  801b87:	5f                   	pop    %edi
  801b88:	5d                   	pop    %ebp
  801b89:	c3                   	ret    
  801b8a:	66 90                	xchg   %ax,%ax
  801b8c:	89 d8                	mov    %ebx,%eax
  801b8e:	f7 f7                	div    %edi
  801b90:	31 ff                	xor    %edi,%edi
  801b92:	89 fa                	mov    %edi,%edx
  801b94:	83 c4 1c             	add    $0x1c,%esp
  801b97:	5b                   	pop    %ebx
  801b98:	5e                   	pop    %esi
  801b99:	5f                   	pop    %edi
  801b9a:	5d                   	pop    %ebp
  801b9b:	c3                   	ret    
  801b9c:	bd 20 00 00 00       	mov    $0x20,%ebp
  801ba1:	89 eb                	mov    %ebp,%ebx
  801ba3:	29 fb                	sub    %edi,%ebx
  801ba5:	89 f9                	mov    %edi,%ecx
  801ba7:	d3 e6                	shl    %cl,%esi
  801ba9:	89 c5                	mov    %eax,%ebp
  801bab:	88 d9                	mov    %bl,%cl
  801bad:	d3 ed                	shr    %cl,%ebp
  801baf:	89 e9                	mov    %ebp,%ecx
  801bb1:	09 f1                	or     %esi,%ecx
  801bb3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801bb7:	89 f9                	mov    %edi,%ecx
  801bb9:	d3 e0                	shl    %cl,%eax
  801bbb:	89 c5                	mov    %eax,%ebp
  801bbd:	89 d6                	mov    %edx,%esi
  801bbf:	88 d9                	mov    %bl,%cl
  801bc1:	d3 ee                	shr    %cl,%esi
  801bc3:	89 f9                	mov    %edi,%ecx
  801bc5:	d3 e2                	shl    %cl,%edx
  801bc7:	8b 44 24 08          	mov    0x8(%esp),%eax
  801bcb:	88 d9                	mov    %bl,%cl
  801bcd:	d3 e8                	shr    %cl,%eax
  801bcf:	09 c2                	or     %eax,%edx
  801bd1:	89 d0                	mov    %edx,%eax
  801bd3:	89 f2                	mov    %esi,%edx
  801bd5:	f7 74 24 0c          	divl   0xc(%esp)
  801bd9:	89 d6                	mov    %edx,%esi
  801bdb:	89 c3                	mov    %eax,%ebx
  801bdd:	f7 e5                	mul    %ebp
  801bdf:	39 d6                	cmp    %edx,%esi
  801be1:	72 19                	jb     801bfc <__udivdi3+0xfc>
  801be3:	74 0b                	je     801bf0 <__udivdi3+0xf0>
  801be5:	89 d8                	mov    %ebx,%eax
  801be7:	31 ff                	xor    %edi,%edi
  801be9:	e9 58 ff ff ff       	jmp    801b46 <__udivdi3+0x46>
  801bee:	66 90                	xchg   %ax,%ax
  801bf0:	8b 54 24 08          	mov    0x8(%esp),%edx
  801bf4:	89 f9                	mov    %edi,%ecx
  801bf6:	d3 e2                	shl    %cl,%edx
  801bf8:	39 c2                	cmp    %eax,%edx
  801bfa:	73 e9                	jae    801be5 <__udivdi3+0xe5>
  801bfc:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801bff:	31 ff                	xor    %edi,%edi
  801c01:	e9 40 ff ff ff       	jmp    801b46 <__udivdi3+0x46>
  801c06:	66 90                	xchg   %ax,%ax
  801c08:	31 c0                	xor    %eax,%eax
  801c0a:	e9 37 ff ff ff       	jmp    801b46 <__udivdi3+0x46>
  801c0f:	90                   	nop

00801c10 <__umoddi3>:
  801c10:	55                   	push   %ebp
  801c11:	57                   	push   %edi
  801c12:	56                   	push   %esi
  801c13:	53                   	push   %ebx
  801c14:	83 ec 1c             	sub    $0x1c,%esp
  801c17:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801c1b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801c1f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801c23:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801c27:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801c2b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801c2f:	89 f3                	mov    %esi,%ebx
  801c31:	89 fa                	mov    %edi,%edx
  801c33:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c37:	89 34 24             	mov    %esi,(%esp)
  801c3a:	85 c0                	test   %eax,%eax
  801c3c:	75 1a                	jne    801c58 <__umoddi3+0x48>
  801c3e:	39 f7                	cmp    %esi,%edi
  801c40:	0f 86 a2 00 00 00    	jbe    801ce8 <__umoddi3+0xd8>
  801c46:	89 c8                	mov    %ecx,%eax
  801c48:	89 f2                	mov    %esi,%edx
  801c4a:	f7 f7                	div    %edi
  801c4c:	89 d0                	mov    %edx,%eax
  801c4e:	31 d2                	xor    %edx,%edx
  801c50:	83 c4 1c             	add    $0x1c,%esp
  801c53:	5b                   	pop    %ebx
  801c54:	5e                   	pop    %esi
  801c55:	5f                   	pop    %edi
  801c56:	5d                   	pop    %ebp
  801c57:	c3                   	ret    
  801c58:	39 f0                	cmp    %esi,%eax
  801c5a:	0f 87 ac 00 00 00    	ja     801d0c <__umoddi3+0xfc>
  801c60:	0f bd e8             	bsr    %eax,%ebp
  801c63:	83 f5 1f             	xor    $0x1f,%ebp
  801c66:	0f 84 ac 00 00 00    	je     801d18 <__umoddi3+0x108>
  801c6c:	bf 20 00 00 00       	mov    $0x20,%edi
  801c71:	29 ef                	sub    %ebp,%edi
  801c73:	89 fe                	mov    %edi,%esi
  801c75:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801c79:	89 e9                	mov    %ebp,%ecx
  801c7b:	d3 e0                	shl    %cl,%eax
  801c7d:	89 d7                	mov    %edx,%edi
  801c7f:	89 f1                	mov    %esi,%ecx
  801c81:	d3 ef                	shr    %cl,%edi
  801c83:	09 c7                	or     %eax,%edi
  801c85:	89 e9                	mov    %ebp,%ecx
  801c87:	d3 e2                	shl    %cl,%edx
  801c89:	89 14 24             	mov    %edx,(%esp)
  801c8c:	89 d8                	mov    %ebx,%eax
  801c8e:	d3 e0                	shl    %cl,%eax
  801c90:	89 c2                	mov    %eax,%edx
  801c92:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c96:	d3 e0                	shl    %cl,%eax
  801c98:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c9c:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ca0:	89 f1                	mov    %esi,%ecx
  801ca2:	d3 e8                	shr    %cl,%eax
  801ca4:	09 d0                	or     %edx,%eax
  801ca6:	d3 eb                	shr    %cl,%ebx
  801ca8:	89 da                	mov    %ebx,%edx
  801caa:	f7 f7                	div    %edi
  801cac:	89 d3                	mov    %edx,%ebx
  801cae:	f7 24 24             	mull   (%esp)
  801cb1:	89 c6                	mov    %eax,%esi
  801cb3:	89 d1                	mov    %edx,%ecx
  801cb5:	39 d3                	cmp    %edx,%ebx
  801cb7:	0f 82 87 00 00 00    	jb     801d44 <__umoddi3+0x134>
  801cbd:	0f 84 91 00 00 00    	je     801d54 <__umoddi3+0x144>
  801cc3:	8b 54 24 04          	mov    0x4(%esp),%edx
  801cc7:	29 f2                	sub    %esi,%edx
  801cc9:	19 cb                	sbb    %ecx,%ebx
  801ccb:	89 d8                	mov    %ebx,%eax
  801ccd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801cd1:	d3 e0                	shl    %cl,%eax
  801cd3:	89 e9                	mov    %ebp,%ecx
  801cd5:	d3 ea                	shr    %cl,%edx
  801cd7:	09 d0                	or     %edx,%eax
  801cd9:	89 e9                	mov    %ebp,%ecx
  801cdb:	d3 eb                	shr    %cl,%ebx
  801cdd:	89 da                	mov    %ebx,%edx
  801cdf:	83 c4 1c             	add    $0x1c,%esp
  801ce2:	5b                   	pop    %ebx
  801ce3:	5e                   	pop    %esi
  801ce4:	5f                   	pop    %edi
  801ce5:	5d                   	pop    %ebp
  801ce6:	c3                   	ret    
  801ce7:	90                   	nop
  801ce8:	89 fd                	mov    %edi,%ebp
  801cea:	85 ff                	test   %edi,%edi
  801cec:	75 0b                	jne    801cf9 <__umoddi3+0xe9>
  801cee:	b8 01 00 00 00       	mov    $0x1,%eax
  801cf3:	31 d2                	xor    %edx,%edx
  801cf5:	f7 f7                	div    %edi
  801cf7:	89 c5                	mov    %eax,%ebp
  801cf9:	89 f0                	mov    %esi,%eax
  801cfb:	31 d2                	xor    %edx,%edx
  801cfd:	f7 f5                	div    %ebp
  801cff:	89 c8                	mov    %ecx,%eax
  801d01:	f7 f5                	div    %ebp
  801d03:	89 d0                	mov    %edx,%eax
  801d05:	e9 44 ff ff ff       	jmp    801c4e <__umoddi3+0x3e>
  801d0a:	66 90                	xchg   %ax,%ax
  801d0c:	89 c8                	mov    %ecx,%eax
  801d0e:	89 f2                	mov    %esi,%edx
  801d10:	83 c4 1c             	add    $0x1c,%esp
  801d13:	5b                   	pop    %ebx
  801d14:	5e                   	pop    %esi
  801d15:	5f                   	pop    %edi
  801d16:	5d                   	pop    %ebp
  801d17:	c3                   	ret    
  801d18:	3b 04 24             	cmp    (%esp),%eax
  801d1b:	72 06                	jb     801d23 <__umoddi3+0x113>
  801d1d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801d21:	77 0f                	ja     801d32 <__umoddi3+0x122>
  801d23:	89 f2                	mov    %esi,%edx
  801d25:	29 f9                	sub    %edi,%ecx
  801d27:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801d2b:	89 14 24             	mov    %edx,(%esp)
  801d2e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801d32:	8b 44 24 04          	mov    0x4(%esp),%eax
  801d36:	8b 14 24             	mov    (%esp),%edx
  801d39:	83 c4 1c             	add    $0x1c,%esp
  801d3c:	5b                   	pop    %ebx
  801d3d:	5e                   	pop    %esi
  801d3e:	5f                   	pop    %edi
  801d3f:	5d                   	pop    %ebp
  801d40:	c3                   	ret    
  801d41:	8d 76 00             	lea    0x0(%esi),%esi
  801d44:	2b 04 24             	sub    (%esp),%eax
  801d47:	19 fa                	sbb    %edi,%edx
  801d49:	89 d1                	mov    %edx,%ecx
  801d4b:	89 c6                	mov    %eax,%esi
  801d4d:	e9 71 ff ff ff       	jmp    801cc3 <__umoddi3+0xb3>
  801d52:	66 90                	xchg   %ax,%ax
  801d54:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801d58:	72 ea                	jb     801d44 <__umoddi3+0x134>
  801d5a:	89 d9                	mov    %ebx,%ecx
  801d5c:	e9 62 ff ff ff       	jmp    801cc3 <__umoddi3+0xb3>
