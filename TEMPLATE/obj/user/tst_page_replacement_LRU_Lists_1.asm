
obj/user/tst_page_replacement_LRU_Lists_1:     file format elf32-i386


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
  800031:	e8 3d 02 00 00       	call   800273 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
char* __ptr__ = (char* )0x0801000 ;
char* __ptr2__ = (char* )0x0804000 ;
extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	53                   	push   %ebx
  80003c:	83 ec 54             	sub    $0x54,%esp
	printStats = 0;
  80003f:	c7 05 08 30 80 00 00 	movl   $0x0,0x803008
  800046:	00 00 00 

	//("STEP 0: checking Initial WS entries ...\n");
	{
		uint32 actual_active_list[5] ;
		{
			actual_active_list[0] = 0xeebfd000;
  800049:	c7 45 c0 00 d0 bf ee 	movl   $0xeebfd000,-0x40(%ebp)
			actual_active_list[1] = 0x803000;
  800050:	c7 45 c4 00 30 80 00 	movl   $0x803000,-0x3c(%ebp)
			actual_active_list[2] = 0x802000;
  800057:	c7 45 c8 00 20 80 00 	movl   $0x802000,-0x38(%ebp)
			actual_active_list[3] = 0x801000;
  80005e:	c7 45 cc 00 10 80 00 	movl   $0x801000,-0x34(%ebp)
			actual_active_list[4] = 0x800000;
  800065:	c7 45 d0 00 00 80 00 	movl   $0x800000,-0x30(%ebp)
		}
		uint32 actual_second_list[5] ;
		{
			actual_second_list[0] = 0x808000 ;
  80006c:	c7 45 ac 00 80 80 00 	movl   $0x808000,-0x54(%ebp)
			actual_second_list[1] = 0x807000 ;
  800073:	c7 45 b0 00 70 80 00 	movl   $0x807000,-0x50(%ebp)
			actual_second_list[2] = 0x806000 ;
  80007a:	c7 45 b4 00 60 80 00 	movl   $0x806000,-0x4c(%ebp)
			actual_second_list[3] = 0x805000 ;
  800081:	c7 45 b8 00 50 80 00 	movl   $0x805000,-0x48(%ebp)
			actual_second_list[4] = 0x804000 ;
  800088:	c7 45 bc 00 40 80 00 	movl   $0x804000,-0x44(%ebp)
		}
		int check = sys_check_LRU_lists(actual_active_list, actual_second_list, 5, 5);
  80008f:	6a 05                	push   $0x5
  800091:	6a 05                	push   $0x5
  800093:	8d 45 ac             	lea    -0x54(%ebp),%eax
  800096:	50                   	push   %eax
  800097:	8d 45 c0             	lea    -0x40(%ebp),%eax
  80009a:	50                   	push   %eax
  80009b:	e8 6a 1a 00 00       	call   801b0a <sys_check_LRU_lists>
  8000a0:	83 c4 10             	add    $0x10,%esp
  8000a3:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(check == 0)
  8000a6:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8000aa:	75 14                	jne    8000c0 <_main+0x88>
			panic("INITIAL PAGE LRU LISTs entry checking failed! Review size of the LRU lists!!\n*****IF CORRECT, CHECK THE ISSUE WITH THE STAFF*****");
  8000ac:	83 ec 04             	sub    $0x4,%esp
  8000af:	68 80 1e 80 00       	push   $0x801e80
  8000b4:	6a 28                	push   $0x28
  8000b6:	68 04 1f 80 00       	push   $0x801f04
  8000bb:	e8 2f 04 00 00       	call   8004ef <_panic>
	}

	int freePages = sys_calculate_free_frames();
  8000c0:	e8 fc 16 00 00       	call   8017c1 <sys_calculate_free_frames>
  8000c5:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages();
  8000c8:	e8 3f 17 00 00       	call   80180c <sys_pf_calculate_allocated_pages>
  8000cd:	89 45 e4             	mov    %eax,-0x1c(%ebp)

	//Reading (Not Modified)
	char garbage1 = __arr__[PAGE_SIZE*11-1] ;
  8000d0:	a0 5f e0 80 00       	mov    0x80e05f,%al
  8000d5:	88 45 e3             	mov    %al,-0x1d(%ebp)
	char garbage2 = __arr__[PAGE_SIZE*12-1] ;
  8000d8:	a0 5f f0 80 00       	mov    0x80f05f,%al
  8000dd:	88 45 e2             	mov    %al,-0x1e(%ebp)
	char garbage4,garbage5;

	//Writing (Modified)
	int i ;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  8000e0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8000e7:	eb 4a                	jmp    800133 <_main+0xfb>
	{
		__arr__[i] = 'A' ;
  8000e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000ec:	05 60 30 80 00       	add    $0x803060,%eax
  8000f1:	c6 00 41             	movb   $0x41,(%eax)
		/*2016: this BUGGY line is REMOVED el7! it overwrites the KERNEL CODE :( !!!*/
		//*__ptr__ = *__ptr2__ ;
		/*==========================================================================*/
		//always use pages at 0x801000 and 0x804000
		garbage4 = *__ptr__ + garbage5;
  8000f4:	a1 00 30 80 00       	mov    0x803000,%eax
  8000f9:	8a 00                	mov    (%eax),%al
  8000fb:	88 c2                	mov    %al,%dl
  8000fd:	8a 45 f7             	mov    -0x9(%ebp),%al
  800100:	01 d0                	add    %edx,%eax
  800102:	88 45 e1             	mov    %al,-0x1f(%ebp)
		garbage5 = *__ptr2__ + garbage4;
  800105:	a1 04 30 80 00       	mov    0x803004,%eax
  80010a:	8a 00                	mov    (%eax),%al
  80010c:	88 c2                	mov    %al,%dl
  80010e:	8a 45 e1             	mov    -0x1f(%ebp),%al
  800111:	01 d0                	add    %edx,%eax
  800113:	88 45 f7             	mov    %al,-0x9(%ebp)
		__ptr__++ ; __ptr2__++ ;
  800116:	a1 00 30 80 00       	mov    0x803000,%eax
  80011b:	40                   	inc    %eax
  80011c:	a3 00 30 80 00       	mov    %eax,0x803000
  800121:	a1 04 30 80 00       	mov    0x803004,%eax
  800126:	40                   	inc    %eax
  800127:	a3 04 30 80 00       	mov    %eax,0x803004
	char garbage2 = __arr__[PAGE_SIZE*12-1] ;
	char garbage4,garbage5;

	//Writing (Modified)
	int i ;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  80012c:	81 45 f0 00 08 00 00 	addl   $0x800,-0x10(%ebp)
  800133:	81 7d f0 ff 9f 00 00 	cmpl   $0x9fff,-0x10(%ebp)
  80013a:	7e ad                	jle    8000e9 <_main+0xb1>
		garbage5 = *__ptr2__ + garbage4;
		__ptr__++ ; __ptr2__++ ;
	}

	//===================
	bool is_correct = 1;
  80013c:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)

	cprintf_colored(TEXT_light_cyan, "%~Checking Allocation in Mem & Page File... \n");
  800143:	83 ec 08             	sub    $0x8,%esp
  800146:	68 2c 1f 80 00       	push   $0x801f2c
  80014b:	6a 0b                	push   $0xb
  80014d:	e8 98 06 00 00       	call   8007ea <cprintf_colored>
  800152:	83 c4 10             	add    $0x10,%esp
	{
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) { is_correct = 0; panic("Unexpected extra/less pages have been added to page file.. NOT Expected to add new pages to the page file\n"); }
  800155:	e8 b2 16 00 00       	call   80180c <sys_pf_calculate_allocated_pages>
  80015a:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80015d:	74 1b                	je     80017a <_main+0x142>
  80015f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  800166:	83 ec 04             	sub    $0x4,%esp
  800169:	68 5c 1f 80 00       	push   $0x801f5c
  80016e:	6a 46                	push   $0x46
  800170:	68 04 1f 80 00       	push   $0x801f04
  800175:	e8 75 03 00 00       	call   8004ef <_panic>

		uint32 freePagesAfter = (sys_calculate_free_frames() + sys_calculate_modified_frames());
  80017a:	e8 42 16 00 00       	call   8017c1 <sys_calculate_free_frames>
  80017f:	89 c3                	mov    %eax,%ebx
  800181:	e8 54 16 00 00       	call   8017da <sys_calculate_modified_frames>
  800186:	01 d8                	add    %ebx,%eax
  800188:	89 45 d8             	mov    %eax,-0x28(%ebp)
		if( (freePages - freePagesAfter) != 0 )
  80018b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80018e:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  800191:	74 1b                	je     8001ae <_main+0x176>
			{ is_correct = 0; panic("Extra memory are wrongly allocated... It's REplacement: expected that no extra frames are allocated\n"); }
  800193:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  80019a:	83 ec 04             	sub    $0x4,%esp
  80019d:	68 c8 1f 80 00       	push   $0x801fc8
  8001a2:	6a 4a                	push   $0x4a
  8001a4:	68 04 1f 80 00       	push   $0x801f04
  8001a9:	e8 41 03 00 00       	call   8004ef <_panic>
	}

	cprintf_colored(TEXT_light_cyan, "%~\nChecking CONTENT in Mem ... \n");
  8001ae:	83 ec 08             	sub    $0x8,%esp
  8001b1:	68 30 20 80 00       	push   $0x802030
  8001b6:	6a 0b                	push   $0xb
  8001b8:	e8 2d 06 00 00       	call   8007ea <cprintf_colored>
  8001bd:	83 c4 10             	add    $0x10,%esp
	{
		for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  8001c0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8001c7:	eb 30                	jmp    8001f9 <_main+0x1c1>
			if( __arr__[i] != 'A') { is_correct = 0; panic("Modified page(s) not restored correctly\n"); }
  8001c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8001cc:	05 60 30 80 00       	add    $0x803060,%eax
  8001d1:	8a 00                	mov    (%eax),%al
  8001d3:	3c 41                	cmp    $0x41,%al
  8001d5:	74 1b                	je     8001f2 <_main+0x1ba>
  8001d7:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  8001de:	83 ec 04             	sub    $0x4,%esp
  8001e1:	68 54 20 80 00       	push   $0x802054
  8001e6:	6a 50                	push   $0x50
  8001e8:	68 04 1f 80 00       	push   $0x801f04
  8001ed:	e8 fd 02 00 00       	call   8004ef <_panic>
			{ is_correct = 0; panic("Extra memory are wrongly allocated... It's REplacement: expected that no extra frames are allocated\n"); }
	}

	cprintf_colored(TEXT_light_cyan, "%~\nChecking CONTENT in Mem ... \n");
	{
		for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  8001f2:	81 45 f0 00 08 00 00 	addl   $0x800,-0x10(%ebp)
  8001f9:	81 7d f0 ff 9f 00 00 	cmpl   $0x9fff,-0x10(%ebp)
  800200:	7e c7                	jle    8001c9 <_main+0x191>
			if( __arr__[i] != 'A') { is_correct = 0; panic("Modified page(s) not restored correctly\n"); }
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) { is_correct = 0; panic("Unexpected extra/less pages have been added to page file.. NOT Expected to add new pages to the page file\n"); }
  800202:	e8 05 16 00 00       	call   80180c <sys_pf_calculate_allocated_pages>
  800207:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80020a:	74 1b                	je     800227 <_main+0x1ef>
  80020c:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  800213:	83 ec 04             	sub    $0x4,%esp
  800216:	68 5c 1f 80 00       	push   $0x801f5c
  80021b:	6a 51                	push   $0x51
  80021d:	68 04 1f 80 00       	push   $0x801f04
  800222:	e8 c8 02 00 00       	call   8004ef <_panic>

		uint32 freePagesAfter = (sys_calculate_free_frames() + sys_calculate_modified_frames());
  800227:	e8 95 15 00 00       	call   8017c1 <sys_calculate_free_frames>
  80022c:	89 c3                	mov    %eax,%ebx
  80022e:	e8 a7 15 00 00       	call   8017da <sys_calculate_modified_frames>
  800233:	01 d8                	add    %ebx,%eax
  800235:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if( (freePages - freePagesAfter) != 0 )
  800238:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80023b:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  80023e:	74 1b                	je     80025b <_main+0x223>
			{ is_correct = 0; panic("Extra memory are wrongly allocated... It's REplacement: expected that no extra frames are allocated\n"); }
  800240:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  800247:	83 ec 04             	sub    $0x4,%esp
  80024a:	68 c8 1f 80 00       	push   $0x801fc8
  80024f:	6a 55                	push   $0x55
  800251:	68 04 1f 80 00       	push   $0x801f04
  800256:	e8 94 02 00 00       	call   8004ef <_panic>

	}

	cprintf_colored(TEXT_light_green, "%~\nCongratulations!! test PAGE replacement [ALLOCATION] using APRROXIMATED LRU is completed successfully\n");
  80025b:	83 ec 08             	sub    $0x8,%esp
  80025e:	68 80 20 80 00       	push   $0x802080
  800263:	6a 0a                	push   $0xa
  800265:	e8 80 05 00 00       	call   8007ea <cprintf_colored>
  80026a:	83 c4 10             	add    $0x10,%esp

	return;
  80026d:	90                   	nop
}
  80026e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800271:	c9                   	leave  
  800272:	c3                   	ret    

00800273 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800273:	55                   	push   %ebp
  800274:	89 e5                	mov    %esp,%ebp
  800276:	57                   	push   %edi
  800277:	56                   	push   %esi
  800278:	53                   	push   %ebx
  800279:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80027f:	e8 05 17 00 00       	call   801989 <sys_getenvindex>
  800284:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800287:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80028a:	89 d0                	mov    %edx,%eax
  80028c:	c1 e0 03             	shl    $0x3,%eax
  80028f:	01 d0                	add    %edx,%eax
  800291:	c1 e0 05             	shl    $0x5,%eax
  800294:	01 d0                	add    %edx,%eax
  800296:	c1 e0 04             	shl    $0x4,%eax
  800299:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80029e:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002a3:	a1 20 30 80 00       	mov    0x803020,%eax
  8002a8:	8a 40 10             	mov    0x10(%eax),%al
  8002ab:	84 c0                	test   %al,%al
  8002ad:	74 0d                	je     8002bc <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002af:	a1 20 30 80 00       	mov    0x803020,%eax
  8002b4:	83 c0 10             	add    $0x10,%eax
  8002b7:	a3 0c 30 80 00       	mov    %eax,0x80300c

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8002bc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8002c0:	7e 0a                	jle    8002cc <libmain+0x59>
		binaryname = argv[0];
  8002c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002c5:	8b 00                	mov    (%eax),%eax
  8002c7:	a3 0c 30 80 00       	mov    %eax,0x80300c

	// call user main routine
	_main(argc, argv);
  8002cc:	83 ec 08             	sub    $0x8,%esp
  8002cf:	ff 75 0c             	pushl  0xc(%ebp)
  8002d2:	ff 75 08             	pushl  0x8(%ebp)
  8002d5:	e8 5e fd ff ff       	call   800038 <_main>
  8002da:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8002dd:	a1 08 30 80 00       	mov    0x803008,%eax
  8002e2:	85 c0                	test   %eax,%eax
  8002e4:	0f 84 d3 01 00 00    	je     8004bd <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8002ea:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8002f0:	bb 67 22 80 00       	mov    $0x802267,%ebx
  8002f5:	ba 0e 00 00 00       	mov    $0xe,%edx
  8002fa:	89 c7                	mov    %eax,%edi
  8002fc:	89 de                	mov    %ebx,%esi
  8002fe:	89 d1                	mov    %edx,%ecx
  800300:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800302:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800308:	b9 56 00 00 00       	mov    $0x56,%ecx
  80030d:	b0 00                	mov    $0x0,%al
  80030f:	89 d7                	mov    %edx,%edi
  800311:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800313:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80031a:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80031d:	83 ec 08             	sub    $0x8,%esp
  800320:	50                   	push   %eax
  800321:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800327:	50                   	push   %eax
  800328:	e8 5c 18 00 00       	call   801b89 <sys_utilities>
  80032d:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800330:	e8 dc 13 00 00       	call   801711 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800335:	83 ec 0c             	sub    $0xc,%esp
  800338:	68 04 21 80 00       	push   $0x802104
  80033d:	e8 7b 04 00 00       	call   8007bd <cprintf>
  800342:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800345:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800348:	85 c0                	test   %eax,%eax
  80034a:	74 58                	je     8003a4 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80034c:	e8 56 18 00 00       	call   801ba7 <sys_get_optimal_num_faults>
  800351:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800354:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80035a:	bb cb 22 80 00       	mov    $0x8022cb,%ebx
  80035f:	ba 11 00 00 00       	mov    $0x11,%edx
  800364:	89 c7                	mov    %eax,%edi
  800366:	89 de                	mov    %ebx,%esi
  800368:	89 d1                	mov    %edx,%ecx
  80036a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80036c:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80036f:	b9 53 00 00 00       	mov    $0x53,%ecx
  800374:	b0 00                	mov    $0x0,%al
  800376:	89 d7                	mov    %edx,%edi
  800378:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80037a:	83 ec 08             	sub    $0x8,%esp
  80037d:	ff 75 dc             	pushl  -0x24(%ebp)
  800380:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800386:	50                   	push   %eax
  800387:	e8 fd 17 00 00       	call   801b89 <sys_utilities>
  80038c:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80038f:	83 ec 08             	sub    $0x8,%esp
  800392:	ff 75 dc             	pushl  -0x24(%ebp)
  800395:	68 2c 21 80 00       	push   $0x80212c
  80039a:	e8 1e 04 00 00       	call   8007bd <cprintf>
  80039f:	83 c4 10             	add    $0x10,%esp
  8003a2:	eb 59                	jmp    8003fd <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003a4:	a1 20 30 80 00       	mov    0x803020,%eax
  8003a9:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8003af:	a1 20 30 80 00       	mov    0x803020,%eax
  8003b4:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8003ba:	83 ec 04             	sub    $0x4,%esp
  8003bd:	52                   	push   %edx
  8003be:	50                   	push   %eax
  8003bf:	68 50 21 80 00       	push   $0x802150
  8003c4:	e8 f4 03 00 00       	call   8007bd <cprintf>
  8003c9:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003cc:	a1 20 30 80 00       	mov    0x803020,%eax
  8003d1:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8003d7:	a1 20 30 80 00       	mov    0x803020,%eax
  8003dc:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8003e2:	a1 20 30 80 00       	mov    0x803020,%eax
  8003e7:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8003ed:	51                   	push   %ecx
  8003ee:	52                   	push   %edx
  8003ef:	50                   	push   %eax
  8003f0:	68 7c 21 80 00       	push   $0x80217c
  8003f5:	e8 c3 03 00 00       	call   8007bd <cprintf>
  8003fa:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8003fd:	a1 20 30 80 00       	mov    0x803020,%eax
  800402:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800408:	83 ec 08             	sub    $0x8,%esp
  80040b:	50                   	push   %eax
  80040c:	68 d9 21 80 00       	push   $0x8021d9
  800411:	e8 a7 03 00 00       	call   8007bd <cprintf>
  800416:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800419:	83 ec 0c             	sub    $0xc,%esp
  80041c:	68 f2 21 80 00       	push   $0x8021f2
  800421:	e8 97 03 00 00       	call   8007bd <cprintf>
  800426:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800429:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800430:	eb 28                	jmp    80045a <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800432:	a1 20 30 80 00       	mov    0x803020,%eax
  800437:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80043a:	81 c2 74 04 00 00    	add    $0x474,%edx
  800440:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800443:	83 ec 04             	sub    $0x4,%esp
  800446:	50                   	push   %eax
  800447:	ff 75 e4             	pushl  -0x1c(%ebp)
  80044a:	68 0e 22 80 00       	push   $0x80220e
  80044f:	e8 69 03 00 00       	call   8007bd <cprintf>
  800454:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800457:	ff 45 e4             	incl   -0x1c(%ebp)
  80045a:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80045e:	7e d2                	jle    800432 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800460:	83 ec 0c             	sub    $0xc,%esp
  800463:	68 1d 22 80 00       	push   $0x80221d
  800468:	e8 50 03 00 00       	call   8007bd <cprintf>
  80046d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800470:	a1 20 30 80 00       	mov    0x803020,%eax
  800475:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80047b:	83 ec 08             	sub    $0x8,%esp
  80047e:	50                   	push   %eax
  80047f:	68 24 22 80 00       	push   $0x802224
  800484:	e8 34 03 00 00       	call   8007bd <cprintf>
  800489:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80048c:	a1 20 30 80 00       	mov    0x803020,%eax
  800491:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800497:	83 ec 08             	sub    $0x8,%esp
  80049a:	50                   	push   %eax
  80049b:	68 44 22 80 00       	push   $0x802244
  8004a0:	e8 18 03 00 00       	call   8007bd <cprintf>
  8004a5:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004a8:	83 ec 0c             	sub    $0xc,%esp
  8004ab:	68 04 21 80 00       	push   $0x802104
  8004b0:	e8 08 03 00 00       	call   8007bd <cprintf>
  8004b5:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004b8:	e8 6e 12 00 00       	call   80172b <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004bd:	e8 1f 00 00 00       	call   8004e1 <exit>
}
  8004c2:	90                   	nop
  8004c3:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004c6:	5b                   	pop    %ebx
  8004c7:	5e                   	pop    %esi
  8004c8:	5f                   	pop    %edi
  8004c9:	5d                   	pop    %ebp
  8004ca:	c3                   	ret    

008004cb <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004cb:	55                   	push   %ebp
  8004cc:	89 e5                	mov    %esp,%ebp
  8004ce:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8004d1:	83 ec 0c             	sub    $0xc,%esp
  8004d4:	6a 00                	push   $0x0
  8004d6:	e8 7a 14 00 00       	call   801955 <sys_destroy_env>
  8004db:	83 c4 10             	add    $0x10,%esp
}
  8004de:	90                   	nop
  8004df:	c9                   	leave  
  8004e0:	c3                   	ret    

008004e1 <exit>:

void
exit(void)
{
  8004e1:	55                   	push   %ebp
  8004e2:	89 e5                	mov    %esp,%ebp
  8004e4:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8004e7:	e8 cf 14 00 00       	call   8019bb <sys_exit_env>
}
  8004ec:	90                   	nop
  8004ed:	c9                   	leave  
  8004ee:	c3                   	ret    

008004ef <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8004ef:	55                   	push   %ebp
  8004f0:	89 e5                	mov    %esp,%ebp
  8004f2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8004f5:	8d 45 10             	lea    0x10(%ebp),%eax
  8004f8:	83 c0 04             	add    $0x4,%eax
  8004fb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8004fe:	a1 48 f1 80 00       	mov    0x80f148,%eax
  800503:	85 c0                	test   %eax,%eax
  800505:	74 16                	je     80051d <_panic+0x2e>
		cprintf("%s: ", argv0);
  800507:	a1 48 f1 80 00       	mov    0x80f148,%eax
  80050c:	83 ec 08             	sub    $0x8,%esp
  80050f:	50                   	push   %eax
  800510:	68 30 23 80 00       	push   $0x802330
  800515:	e8 a3 02 00 00       	call   8007bd <cprintf>
  80051a:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80051d:	a1 0c 30 80 00       	mov    0x80300c,%eax
  800522:	83 ec 0c             	sub    $0xc,%esp
  800525:	ff 75 0c             	pushl  0xc(%ebp)
  800528:	ff 75 08             	pushl  0x8(%ebp)
  80052b:	50                   	push   %eax
  80052c:	68 38 23 80 00       	push   $0x802338
  800531:	6a 74                	push   $0x74
  800533:	e8 b2 02 00 00       	call   8007ea <cprintf_colored>
  800538:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80053b:	8b 45 10             	mov    0x10(%ebp),%eax
  80053e:	83 ec 08             	sub    $0x8,%esp
  800541:	ff 75 f4             	pushl  -0xc(%ebp)
  800544:	50                   	push   %eax
  800545:	e8 04 02 00 00       	call   80074e <vcprintf>
  80054a:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80054d:	83 ec 08             	sub    $0x8,%esp
  800550:	6a 00                	push   $0x0
  800552:	68 60 23 80 00       	push   $0x802360
  800557:	e8 f2 01 00 00       	call   80074e <vcprintf>
  80055c:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80055f:	e8 7d ff ff ff       	call   8004e1 <exit>

	// should not return here
	while (1) ;
  800564:	eb fe                	jmp    800564 <_panic+0x75>

00800566 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800566:	55                   	push   %ebp
  800567:	89 e5                	mov    %esp,%ebp
  800569:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80056c:	a1 20 30 80 00       	mov    0x803020,%eax
  800571:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800577:	8b 45 0c             	mov    0xc(%ebp),%eax
  80057a:	39 c2                	cmp    %eax,%edx
  80057c:	74 14                	je     800592 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80057e:	83 ec 04             	sub    $0x4,%esp
  800581:	68 64 23 80 00       	push   $0x802364
  800586:	6a 26                	push   $0x26
  800588:	68 b0 23 80 00       	push   $0x8023b0
  80058d:	e8 5d ff ff ff       	call   8004ef <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800592:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800599:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8005a0:	e9 c5 00 00 00       	jmp    80066a <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8005a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005a8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005af:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b2:	01 d0                	add    %edx,%eax
  8005b4:	8b 00                	mov    (%eax),%eax
  8005b6:	85 c0                	test   %eax,%eax
  8005b8:	75 08                	jne    8005c2 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8005ba:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8005bd:	e9 a5 00 00 00       	jmp    800667 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8005c2:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005c9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005d0:	eb 69                	jmp    80063b <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8005d2:	a1 20 30 80 00       	mov    0x803020,%eax
  8005d7:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8005dd:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005e0:	89 d0                	mov    %edx,%eax
  8005e2:	01 c0                	add    %eax,%eax
  8005e4:	01 d0                	add    %edx,%eax
  8005e6:	c1 e0 03             	shl    $0x3,%eax
  8005e9:	01 c8                	add    %ecx,%eax
  8005eb:	8a 40 04             	mov    0x4(%eax),%al
  8005ee:	84 c0                	test   %al,%al
  8005f0:	75 46                	jne    800638 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8005f2:	a1 20 30 80 00       	mov    0x803020,%eax
  8005f7:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8005fd:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800600:	89 d0                	mov    %edx,%eax
  800602:	01 c0                	add    %eax,%eax
  800604:	01 d0                	add    %edx,%eax
  800606:	c1 e0 03             	shl    $0x3,%eax
  800609:	01 c8                	add    %ecx,%eax
  80060b:	8b 00                	mov    (%eax),%eax
  80060d:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800610:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800613:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800618:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80061a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80061d:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800624:	8b 45 08             	mov    0x8(%ebp),%eax
  800627:	01 c8                	add    %ecx,%eax
  800629:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80062b:	39 c2                	cmp    %eax,%edx
  80062d:	75 09                	jne    800638 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80062f:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800636:	eb 15                	jmp    80064d <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800638:	ff 45 e8             	incl   -0x18(%ebp)
  80063b:	a1 20 30 80 00       	mov    0x803020,%eax
  800640:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800646:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800649:	39 c2                	cmp    %eax,%edx
  80064b:	77 85                	ja     8005d2 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80064d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800651:	75 14                	jne    800667 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800653:	83 ec 04             	sub    $0x4,%esp
  800656:	68 bc 23 80 00       	push   $0x8023bc
  80065b:	6a 3a                	push   $0x3a
  80065d:	68 b0 23 80 00       	push   $0x8023b0
  800662:	e8 88 fe ff ff       	call   8004ef <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800667:	ff 45 f0             	incl   -0x10(%ebp)
  80066a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80066d:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800670:	0f 8c 2f ff ff ff    	jl     8005a5 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800676:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80067d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800684:	eb 26                	jmp    8006ac <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800686:	a1 20 30 80 00       	mov    0x803020,%eax
  80068b:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800691:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800694:	89 d0                	mov    %edx,%eax
  800696:	01 c0                	add    %eax,%eax
  800698:	01 d0                	add    %edx,%eax
  80069a:	c1 e0 03             	shl    $0x3,%eax
  80069d:	01 c8                	add    %ecx,%eax
  80069f:	8a 40 04             	mov    0x4(%eax),%al
  8006a2:	3c 01                	cmp    $0x1,%al
  8006a4:	75 03                	jne    8006a9 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8006a6:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006a9:	ff 45 e0             	incl   -0x20(%ebp)
  8006ac:	a1 20 30 80 00       	mov    0x803020,%eax
  8006b1:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8006b7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006ba:	39 c2                	cmp    %eax,%edx
  8006bc:	77 c8                	ja     800686 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8006be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006c1:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8006c4:	74 14                	je     8006da <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8006c6:	83 ec 04             	sub    $0x4,%esp
  8006c9:	68 10 24 80 00       	push   $0x802410
  8006ce:	6a 44                	push   $0x44
  8006d0:	68 b0 23 80 00       	push   $0x8023b0
  8006d5:	e8 15 fe ff ff       	call   8004ef <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8006da:	90                   	nop
  8006db:	c9                   	leave  
  8006dc:	c3                   	ret    

008006dd <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8006dd:	55                   	push   %ebp
  8006de:	89 e5                	mov    %esp,%ebp
  8006e0:	53                   	push   %ebx
  8006e1:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8006e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006e7:	8b 00                	mov    (%eax),%eax
  8006e9:	8d 48 01             	lea    0x1(%eax),%ecx
  8006ec:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006ef:	89 0a                	mov    %ecx,(%edx)
  8006f1:	8b 55 08             	mov    0x8(%ebp),%edx
  8006f4:	88 d1                	mov    %dl,%cl
  8006f6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006f9:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8006fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800700:	8b 00                	mov    (%eax),%eax
  800702:	3d ff 00 00 00       	cmp    $0xff,%eax
  800707:	75 30                	jne    800739 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800709:	8b 15 4c f1 80 00    	mov    0x80f14c,%edx
  80070f:	a0 40 30 80 00       	mov    0x803040,%al
  800714:	0f b6 c0             	movzbl %al,%eax
  800717:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80071a:	8b 09                	mov    (%ecx),%ecx
  80071c:	89 cb                	mov    %ecx,%ebx
  80071e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800721:	83 c1 08             	add    $0x8,%ecx
  800724:	52                   	push   %edx
  800725:	50                   	push   %eax
  800726:	53                   	push   %ebx
  800727:	51                   	push   %ecx
  800728:	e8 a0 0f 00 00       	call   8016cd <sys_cputs>
  80072d:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800730:	8b 45 0c             	mov    0xc(%ebp),%eax
  800733:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800739:	8b 45 0c             	mov    0xc(%ebp),%eax
  80073c:	8b 40 04             	mov    0x4(%eax),%eax
  80073f:	8d 50 01             	lea    0x1(%eax),%edx
  800742:	8b 45 0c             	mov    0xc(%ebp),%eax
  800745:	89 50 04             	mov    %edx,0x4(%eax)
}
  800748:	90                   	nop
  800749:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80074c:	c9                   	leave  
  80074d:	c3                   	ret    

0080074e <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80074e:	55                   	push   %ebp
  80074f:	89 e5                	mov    %esp,%ebp
  800751:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800757:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80075e:	00 00 00 
	b.cnt = 0;
  800761:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800768:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80076b:	ff 75 0c             	pushl  0xc(%ebp)
  80076e:	ff 75 08             	pushl  0x8(%ebp)
  800771:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800777:	50                   	push   %eax
  800778:	68 dd 06 80 00       	push   $0x8006dd
  80077d:	e8 5a 02 00 00       	call   8009dc <vprintfmt>
  800782:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800785:	8b 15 4c f1 80 00    	mov    0x80f14c,%edx
  80078b:	a0 40 30 80 00       	mov    0x803040,%al
  800790:	0f b6 c0             	movzbl %al,%eax
  800793:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800799:	52                   	push   %edx
  80079a:	50                   	push   %eax
  80079b:	51                   	push   %ecx
  80079c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007a2:	83 c0 08             	add    $0x8,%eax
  8007a5:	50                   	push   %eax
  8007a6:	e8 22 0f 00 00       	call   8016cd <sys_cputs>
  8007ab:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8007ae:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8007b5:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8007bb:	c9                   	leave  
  8007bc:	c3                   	ret    

008007bd <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8007bd:	55                   	push   %ebp
  8007be:	89 e5                	mov    %esp,%ebp
  8007c0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007c3:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8007ca:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007cd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d3:	83 ec 08             	sub    $0x8,%esp
  8007d6:	ff 75 f4             	pushl  -0xc(%ebp)
  8007d9:	50                   	push   %eax
  8007da:	e8 6f ff ff ff       	call   80074e <vcprintf>
  8007df:	83 c4 10             	add    $0x10,%esp
  8007e2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8007e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007e8:	c9                   	leave  
  8007e9:	c3                   	ret    

008007ea <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8007ea:	55                   	push   %ebp
  8007eb:	89 e5                	mov    %esp,%ebp
  8007ed:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007f0:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8007f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fa:	c1 e0 08             	shl    $0x8,%eax
  8007fd:	a3 4c f1 80 00       	mov    %eax,0x80f14c
	va_start(ap, fmt);
  800802:	8d 45 0c             	lea    0xc(%ebp),%eax
  800805:	83 c0 04             	add    $0x4,%eax
  800808:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80080b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80080e:	83 ec 08             	sub    $0x8,%esp
  800811:	ff 75 f4             	pushl  -0xc(%ebp)
  800814:	50                   	push   %eax
  800815:	e8 34 ff ff ff       	call   80074e <vcprintf>
  80081a:	83 c4 10             	add    $0x10,%esp
  80081d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800820:	c7 05 4c f1 80 00 00 	movl   $0x700,0x80f14c
  800827:	07 00 00 

	return cnt;
  80082a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80082d:	c9                   	leave  
  80082e:	c3                   	ret    

0080082f <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80082f:	55                   	push   %ebp
  800830:	89 e5                	mov    %esp,%ebp
  800832:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800835:	e8 d7 0e 00 00       	call   801711 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80083a:	8d 45 0c             	lea    0xc(%ebp),%eax
  80083d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800840:	8b 45 08             	mov    0x8(%ebp),%eax
  800843:	83 ec 08             	sub    $0x8,%esp
  800846:	ff 75 f4             	pushl  -0xc(%ebp)
  800849:	50                   	push   %eax
  80084a:	e8 ff fe ff ff       	call   80074e <vcprintf>
  80084f:	83 c4 10             	add    $0x10,%esp
  800852:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800855:	e8 d1 0e 00 00       	call   80172b <sys_unlock_cons>
	return cnt;
  80085a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80085d:	c9                   	leave  
  80085e:	c3                   	ret    

0080085f <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80085f:	55                   	push   %ebp
  800860:	89 e5                	mov    %esp,%ebp
  800862:	53                   	push   %ebx
  800863:	83 ec 14             	sub    $0x14,%esp
  800866:	8b 45 10             	mov    0x10(%ebp),%eax
  800869:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80086c:	8b 45 14             	mov    0x14(%ebp),%eax
  80086f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800872:	8b 45 18             	mov    0x18(%ebp),%eax
  800875:	ba 00 00 00 00       	mov    $0x0,%edx
  80087a:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80087d:	77 55                	ja     8008d4 <printnum+0x75>
  80087f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800882:	72 05                	jb     800889 <printnum+0x2a>
  800884:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800887:	77 4b                	ja     8008d4 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800889:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80088c:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80088f:	8b 45 18             	mov    0x18(%ebp),%eax
  800892:	ba 00 00 00 00       	mov    $0x0,%edx
  800897:	52                   	push   %edx
  800898:	50                   	push   %eax
  800899:	ff 75 f4             	pushl  -0xc(%ebp)
  80089c:	ff 75 f0             	pushl  -0x10(%ebp)
  80089f:	e8 74 13 00 00       	call   801c18 <__udivdi3>
  8008a4:	83 c4 10             	add    $0x10,%esp
  8008a7:	83 ec 04             	sub    $0x4,%esp
  8008aa:	ff 75 20             	pushl  0x20(%ebp)
  8008ad:	53                   	push   %ebx
  8008ae:	ff 75 18             	pushl  0x18(%ebp)
  8008b1:	52                   	push   %edx
  8008b2:	50                   	push   %eax
  8008b3:	ff 75 0c             	pushl  0xc(%ebp)
  8008b6:	ff 75 08             	pushl  0x8(%ebp)
  8008b9:	e8 a1 ff ff ff       	call   80085f <printnum>
  8008be:	83 c4 20             	add    $0x20,%esp
  8008c1:	eb 1a                	jmp    8008dd <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8008c3:	83 ec 08             	sub    $0x8,%esp
  8008c6:	ff 75 0c             	pushl  0xc(%ebp)
  8008c9:	ff 75 20             	pushl  0x20(%ebp)
  8008cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cf:	ff d0                	call   *%eax
  8008d1:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8008d4:	ff 4d 1c             	decl   0x1c(%ebp)
  8008d7:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8008db:	7f e6                	jg     8008c3 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8008dd:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8008e0:	bb 00 00 00 00       	mov    $0x0,%ebx
  8008e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008e8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008eb:	53                   	push   %ebx
  8008ec:	51                   	push   %ecx
  8008ed:	52                   	push   %edx
  8008ee:	50                   	push   %eax
  8008ef:	e8 34 14 00 00       	call   801d28 <__umoddi3>
  8008f4:	83 c4 10             	add    $0x10,%esp
  8008f7:	05 74 26 80 00       	add    $0x802674,%eax
  8008fc:	8a 00                	mov    (%eax),%al
  8008fe:	0f be c0             	movsbl %al,%eax
  800901:	83 ec 08             	sub    $0x8,%esp
  800904:	ff 75 0c             	pushl  0xc(%ebp)
  800907:	50                   	push   %eax
  800908:	8b 45 08             	mov    0x8(%ebp),%eax
  80090b:	ff d0                	call   *%eax
  80090d:	83 c4 10             	add    $0x10,%esp
}
  800910:	90                   	nop
  800911:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800914:	c9                   	leave  
  800915:	c3                   	ret    

00800916 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800916:	55                   	push   %ebp
  800917:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800919:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80091d:	7e 1c                	jle    80093b <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80091f:	8b 45 08             	mov    0x8(%ebp),%eax
  800922:	8b 00                	mov    (%eax),%eax
  800924:	8d 50 08             	lea    0x8(%eax),%edx
  800927:	8b 45 08             	mov    0x8(%ebp),%eax
  80092a:	89 10                	mov    %edx,(%eax)
  80092c:	8b 45 08             	mov    0x8(%ebp),%eax
  80092f:	8b 00                	mov    (%eax),%eax
  800931:	83 e8 08             	sub    $0x8,%eax
  800934:	8b 50 04             	mov    0x4(%eax),%edx
  800937:	8b 00                	mov    (%eax),%eax
  800939:	eb 40                	jmp    80097b <getuint+0x65>
	else if (lflag)
  80093b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80093f:	74 1e                	je     80095f <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800941:	8b 45 08             	mov    0x8(%ebp),%eax
  800944:	8b 00                	mov    (%eax),%eax
  800946:	8d 50 04             	lea    0x4(%eax),%edx
  800949:	8b 45 08             	mov    0x8(%ebp),%eax
  80094c:	89 10                	mov    %edx,(%eax)
  80094e:	8b 45 08             	mov    0x8(%ebp),%eax
  800951:	8b 00                	mov    (%eax),%eax
  800953:	83 e8 04             	sub    $0x4,%eax
  800956:	8b 00                	mov    (%eax),%eax
  800958:	ba 00 00 00 00       	mov    $0x0,%edx
  80095d:	eb 1c                	jmp    80097b <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80095f:	8b 45 08             	mov    0x8(%ebp),%eax
  800962:	8b 00                	mov    (%eax),%eax
  800964:	8d 50 04             	lea    0x4(%eax),%edx
  800967:	8b 45 08             	mov    0x8(%ebp),%eax
  80096a:	89 10                	mov    %edx,(%eax)
  80096c:	8b 45 08             	mov    0x8(%ebp),%eax
  80096f:	8b 00                	mov    (%eax),%eax
  800971:	83 e8 04             	sub    $0x4,%eax
  800974:	8b 00                	mov    (%eax),%eax
  800976:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80097b:	5d                   	pop    %ebp
  80097c:	c3                   	ret    

0080097d <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80097d:	55                   	push   %ebp
  80097e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800980:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800984:	7e 1c                	jle    8009a2 <getint+0x25>
		return va_arg(*ap, long long);
  800986:	8b 45 08             	mov    0x8(%ebp),%eax
  800989:	8b 00                	mov    (%eax),%eax
  80098b:	8d 50 08             	lea    0x8(%eax),%edx
  80098e:	8b 45 08             	mov    0x8(%ebp),%eax
  800991:	89 10                	mov    %edx,(%eax)
  800993:	8b 45 08             	mov    0x8(%ebp),%eax
  800996:	8b 00                	mov    (%eax),%eax
  800998:	83 e8 08             	sub    $0x8,%eax
  80099b:	8b 50 04             	mov    0x4(%eax),%edx
  80099e:	8b 00                	mov    (%eax),%eax
  8009a0:	eb 38                	jmp    8009da <getint+0x5d>
	else if (lflag)
  8009a2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009a6:	74 1a                	je     8009c2 <getint+0x45>
		return va_arg(*ap, long);
  8009a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ab:	8b 00                	mov    (%eax),%eax
  8009ad:	8d 50 04             	lea    0x4(%eax),%edx
  8009b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b3:	89 10                	mov    %edx,(%eax)
  8009b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b8:	8b 00                	mov    (%eax),%eax
  8009ba:	83 e8 04             	sub    $0x4,%eax
  8009bd:	8b 00                	mov    (%eax),%eax
  8009bf:	99                   	cltd   
  8009c0:	eb 18                	jmp    8009da <getint+0x5d>
	else
		return va_arg(*ap, int);
  8009c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c5:	8b 00                	mov    (%eax),%eax
  8009c7:	8d 50 04             	lea    0x4(%eax),%edx
  8009ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8009cd:	89 10                	mov    %edx,(%eax)
  8009cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d2:	8b 00                	mov    (%eax),%eax
  8009d4:	83 e8 04             	sub    $0x4,%eax
  8009d7:	8b 00                	mov    (%eax),%eax
  8009d9:	99                   	cltd   
}
  8009da:	5d                   	pop    %ebp
  8009db:	c3                   	ret    

008009dc <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8009dc:	55                   	push   %ebp
  8009dd:	89 e5                	mov    %esp,%ebp
  8009df:	56                   	push   %esi
  8009e0:	53                   	push   %ebx
  8009e1:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009e4:	eb 17                	jmp    8009fd <vprintfmt+0x21>
			if (ch == '\0')
  8009e6:	85 db                	test   %ebx,%ebx
  8009e8:	0f 84 c1 03 00 00    	je     800daf <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8009ee:	83 ec 08             	sub    $0x8,%esp
  8009f1:	ff 75 0c             	pushl  0xc(%ebp)
  8009f4:	53                   	push   %ebx
  8009f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f8:	ff d0                	call   *%eax
  8009fa:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009fd:	8b 45 10             	mov    0x10(%ebp),%eax
  800a00:	8d 50 01             	lea    0x1(%eax),%edx
  800a03:	89 55 10             	mov    %edx,0x10(%ebp)
  800a06:	8a 00                	mov    (%eax),%al
  800a08:	0f b6 d8             	movzbl %al,%ebx
  800a0b:	83 fb 25             	cmp    $0x25,%ebx
  800a0e:	75 d6                	jne    8009e6 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a10:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a14:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a1b:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a22:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a29:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a30:	8b 45 10             	mov    0x10(%ebp),%eax
  800a33:	8d 50 01             	lea    0x1(%eax),%edx
  800a36:	89 55 10             	mov    %edx,0x10(%ebp)
  800a39:	8a 00                	mov    (%eax),%al
  800a3b:	0f b6 d8             	movzbl %al,%ebx
  800a3e:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a41:	83 f8 5b             	cmp    $0x5b,%eax
  800a44:	0f 87 3d 03 00 00    	ja     800d87 <vprintfmt+0x3ab>
  800a4a:	8b 04 85 98 26 80 00 	mov    0x802698(,%eax,4),%eax
  800a51:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a53:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a57:	eb d7                	jmp    800a30 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a59:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a5d:	eb d1                	jmp    800a30 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a5f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a66:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a69:	89 d0                	mov    %edx,%eax
  800a6b:	c1 e0 02             	shl    $0x2,%eax
  800a6e:	01 d0                	add    %edx,%eax
  800a70:	01 c0                	add    %eax,%eax
  800a72:	01 d8                	add    %ebx,%eax
  800a74:	83 e8 30             	sub    $0x30,%eax
  800a77:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800a7a:	8b 45 10             	mov    0x10(%ebp),%eax
  800a7d:	8a 00                	mov    (%eax),%al
  800a7f:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800a82:	83 fb 2f             	cmp    $0x2f,%ebx
  800a85:	7e 3e                	jle    800ac5 <vprintfmt+0xe9>
  800a87:	83 fb 39             	cmp    $0x39,%ebx
  800a8a:	7f 39                	jg     800ac5 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a8c:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800a8f:	eb d5                	jmp    800a66 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800a91:	8b 45 14             	mov    0x14(%ebp),%eax
  800a94:	83 c0 04             	add    $0x4,%eax
  800a97:	89 45 14             	mov    %eax,0x14(%ebp)
  800a9a:	8b 45 14             	mov    0x14(%ebp),%eax
  800a9d:	83 e8 04             	sub    $0x4,%eax
  800aa0:	8b 00                	mov    (%eax),%eax
  800aa2:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800aa5:	eb 1f                	jmp    800ac6 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800aa7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aab:	79 83                	jns    800a30 <vprintfmt+0x54>
				width = 0;
  800aad:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800ab4:	e9 77 ff ff ff       	jmp    800a30 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800ab9:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800ac0:	e9 6b ff ff ff       	jmp    800a30 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800ac5:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800ac6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aca:	0f 89 60 ff ff ff    	jns    800a30 <vprintfmt+0x54>
				width = precision, precision = -1;
  800ad0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ad3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800ad6:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800add:	e9 4e ff ff ff       	jmp    800a30 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800ae2:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800ae5:	e9 46 ff ff ff       	jmp    800a30 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800aea:	8b 45 14             	mov    0x14(%ebp),%eax
  800aed:	83 c0 04             	add    $0x4,%eax
  800af0:	89 45 14             	mov    %eax,0x14(%ebp)
  800af3:	8b 45 14             	mov    0x14(%ebp),%eax
  800af6:	83 e8 04             	sub    $0x4,%eax
  800af9:	8b 00                	mov    (%eax),%eax
  800afb:	83 ec 08             	sub    $0x8,%esp
  800afe:	ff 75 0c             	pushl  0xc(%ebp)
  800b01:	50                   	push   %eax
  800b02:	8b 45 08             	mov    0x8(%ebp),%eax
  800b05:	ff d0                	call   *%eax
  800b07:	83 c4 10             	add    $0x10,%esp
			break;
  800b0a:	e9 9b 02 00 00       	jmp    800daa <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b0f:	8b 45 14             	mov    0x14(%ebp),%eax
  800b12:	83 c0 04             	add    $0x4,%eax
  800b15:	89 45 14             	mov    %eax,0x14(%ebp)
  800b18:	8b 45 14             	mov    0x14(%ebp),%eax
  800b1b:	83 e8 04             	sub    $0x4,%eax
  800b1e:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b20:	85 db                	test   %ebx,%ebx
  800b22:	79 02                	jns    800b26 <vprintfmt+0x14a>
				err = -err;
  800b24:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b26:	83 fb 64             	cmp    $0x64,%ebx
  800b29:	7f 0b                	jg     800b36 <vprintfmt+0x15a>
  800b2b:	8b 34 9d e0 24 80 00 	mov    0x8024e0(,%ebx,4),%esi
  800b32:	85 f6                	test   %esi,%esi
  800b34:	75 19                	jne    800b4f <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b36:	53                   	push   %ebx
  800b37:	68 85 26 80 00       	push   $0x802685
  800b3c:	ff 75 0c             	pushl  0xc(%ebp)
  800b3f:	ff 75 08             	pushl  0x8(%ebp)
  800b42:	e8 70 02 00 00       	call   800db7 <printfmt>
  800b47:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b4a:	e9 5b 02 00 00       	jmp    800daa <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b4f:	56                   	push   %esi
  800b50:	68 8e 26 80 00       	push   $0x80268e
  800b55:	ff 75 0c             	pushl  0xc(%ebp)
  800b58:	ff 75 08             	pushl  0x8(%ebp)
  800b5b:	e8 57 02 00 00       	call   800db7 <printfmt>
  800b60:	83 c4 10             	add    $0x10,%esp
			break;
  800b63:	e9 42 02 00 00       	jmp    800daa <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800b68:	8b 45 14             	mov    0x14(%ebp),%eax
  800b6b:	83 c0 04             	add    $0x4,%eax
  800b6e:	89 45 14             	mov    %eax,0x14(%ebp)
  800b71:	8b 45 14             	mov    0x14(%ebp),%eax
  800b74:	83 e8 04             	sub    $0x4,%eax
  800b77:	8b 30                	mov    (%eax),%esi
  800b79:	85 f6                	test   %esi,%esi
  800b7b:	75 05                	jne    800b82 <vprintfmt+0x1a6>
				p = "(null)";
  800b7d:	be 91 26 80 00       	mov    $0x802691,%esi
			if (width > 0 && padc != '-')
  800b82:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b86:	7e 6d                	jle    800bf5 <vprintfmt+0x219>
  800b88:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800b8c:	74 67                	je     800bf5 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800b8e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b91:	83 ec 08             	sub    $0x8,%esp
  800b94:	50                   	push   %eax
  800b95:	56                   	push   %esi
  800b96:	e8 1e 03 00 00       	call   800eb9 <strnlen>
  800b9b:	83 c4 10             	add    $0x10,%esp
  800b9e:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800ba1:	eb 16                	jmp    800bb9 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800ba3:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800ba7:	83 ec 08             	sub    $0x8,%esp
  800baa:	ff 75 0c             	pushl  0xc(%ebp)
  800bad:	50                   	push   %eax
  800bae:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb1:	ff d0                	call   *%eax
  800bb3:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800bb6:	ff 4d e4             	decl   -0x1c(%ebp)
  800bb9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bbd:	7f e4                	jg     800ba3 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bbf:	eb 34                	jmp    800bf5 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800bc1:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800bc5:	74 1c                	je     800be3 <vprintfmt+0x207>
  800bc7:	83 fb 1f             	cmp    $0x1f,%ebx
  800bca:	7e 05                	jle    800bd1 <vprintfmt+0x1f5>
  800bcc:	83 fb 7e             	cmp    $0x7e,%ebx
  800bcf:	7e 12                	jle    800be3 <vprintfmt+0x207>
					putch('?', putdat);
  800bd1:	83 ec 08             	sub    $0x8,%esp
  800bd4:	ff 75 0c             	pushl  0xc(%ebp)
  800bd7:	6a 3f                	push   $0x3f
  800bd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800bdc:	ff d0                	call   *%eax
  800bde:	83 c4 10             	add    $0x10,%esp
  800be1:	eb 0f                	jmp    800bf2 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800be3:	83 ec 08             	sub    $0x8,%esp
  800be6:	ff 75 0c             	pushl  0xc(%ebp)
  800be9:	53                   	push   %ebx
  800bea:	8b 45 08             	mov    0x8(%ebp),%eax
  800bed:	ff d0                	call   *%eax
  800bef:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bf2:	ff 4d e4             	decl   -0x1c(%ebp)
  800bf5:	89 f0                	mov    %esi,%eax
  800bf7:	8d 70 01             	lea    0x1(%eax),%esi
  800bfa:	8a 00                	mov    (%eax),%al
  800bfc:	0f be d8             	movsbl %al,%ebx
  800bff:	85 db                	test   %ebx,%ebx
  800c01:	74 24                	je     800c27 <vprintfmt+0x24b>
  800c03:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c07:	78 b8                	js     800bc1 <vprintfmt+0x1e5>
  800c09:	ff 4d e0             	decl   -0x20(%ebp)
  800c0c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c10:	79 af                	jns    800bc1 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c12:	eb 13                	jmp    800c27 <vprintfmt+0x24b>
				putch(' ', putdat);
  800c14:	83 ec 08             	sub    $0x8,%esp
  800c17:	ff 75 0c             	pushl  0xc(%ebp)
  800c1a:	6a 20                	push   $0x20
  800c1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c1f:	ff d0                	call   *%eax
  800c21:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c24:	ff 4d e4             	decl   -0x1c(%ebp)
  800c27:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c2b:	7f e7                	jg     800c14 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c2d:	e9 78 01 00 00       	jmp    800daa <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c32:	83 ec 08             	sub    $0x8,%esp
  800c35:	ff 75 e8             	pushl  -0x18(%ebp)
  800c38:	8d 45 14             	lea    0x14(%ebp),%eax
  800c3b:	50                   	push   %eax
  800c3c:	e8 3c fd ff ff       	call   80097d <getint>
  800c41:	83 c4 10             	add    $0x10,%esp
  800c44:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c47:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c4a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c4d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c50:	85 d2                	test   %edx,%edx
  800c52:	79 23                	jns    800c77 <vprintfmt+0x29b>
				putch('-', putdat);
  800c54:	83 ec 08             	sub    $0x8,%esp
  800c57:	ff 75 0c             	pushl  0xc(%ebp)
  800c5a:	6a 2d                	push   $0x2d
  800c5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5f:	ff d0                	call   *%eax
  800c61:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c64:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c67:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c6a:	f7 d8                	neg    %eax
  800c6c:	83 d2 00             	adc    $0x0,%edx
  800c6f:	f7 da                	neg    %edx
  800c71:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c74:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800c77:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c7e:	e9 bc 00 00 00       	jmp    800d3f <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800c83:	83 ec 08             	sub    $0x8,%esp
  800c86:	ff 75 e8             	pushl  -0x18(%ebp)
  800c89:	8d 45 14             	lea    0x14(%ebp),%eax
  800c8c:	50                   	push   %eax
  800c8d:	e8 84 fc ff ff       	call   800916 <getuint>
  800c92:	83 c4 10             	add    $0x10,%esp
  800c95:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c98:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800c9b:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ca2:	e9 98 00 00 00       	jmp    800d3f <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800ca7:	83 ec 08             	sub    $0x8,%esp
  800caa:	ff 75 0c             	pushl  0xc(%ebp)
  800cad:	6a 58                	push   $0x58
  800caf:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb2:	ff d0                	call   *%eax
  800cb4:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cb7:	83 ec 08             	sub    $0x8,%esp
  800cba:	ff 75 0c             	pushl  0xc(%ebp)
  800cbd:	6a 58                	push   $0x58
  800cbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc2:	ff d0                	call   *%eax
  800cc4:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cc7:	83 ec 08             	sub    $0x8,%esp
  800cca:	ff 75 0c             	pushl  0xc(%ebp)
  800ccd:	6a 58                	push   $0x58
  800ccf:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd2:	ff d0                	call   *%eax
  800cd4:	83 c4 10             	add    $0x10,%esp
			break;
  800cd7:	e9 ce 00 00 00       	jmp    800daa <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800cdc:	83 ec 08             	sub    $0x8,%esp
  800cdf:	ff 75 0c             	pushl  0xc(%ebp)
  800ce2:	6a 30                	push   $0x30
  800ce4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce7:	ff d0                	call   *%eax
  800ce9:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800cec:	83 ec 08             	sub    $0x8,%esp
  800cef:	ff 75 0c             	pushl  0xc(%ebp)
  800cf2:	6a 78                	push   $0x78
  800cf4:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf7:	ff d0                	call   *%eax
  800cf9:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800cfc:	8b 45 14             	mov    0x14(%ebp),%eax
  800cff:	83 c0 04             	add    $0x4,%eax
  800d02:	89 45 14             	mov    %eax,0x14(%ebp)
  800d05:	8b 45 14             	mov    0x14(%ebp),%eax
  800d08:	83 e8 04             	sub    $0x4,%eax
  800d0b:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d0d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d10:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d17:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d1e:	eb 1f                	jmp    800d3f <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d20:	83 ec 08             	sub    $0x8,%esp
  800d23:	ff 75 e8             	pushl  -0x18(%ebp)
  800d26:	8d 45 14             	lea    0x14(%ebp),%eax
  800d29:	50                   	push   %eax
  800d2a:	e8 e7 fb ff ff       	call   800916 <getuint>
  800d2f:	83 c4 10             	add    $0x10,%esp
  800d32:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d35:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d38:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d3f:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d43:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d46:	83 ec 04             	sub    $0x4,%esp
  800d49:	52                   	push   %edx
  800d4a:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d4d:	50                   	push   %eax
  800d4e:	ff 75 f4             	pushl  -0xc(%ebp)
  800d51:	ff 75 f0             	pushl  -0x10(%ebp)
  800d54:	ff 75 0c             	pushl  0xc(%ebp)
  800d57:	ff 75 08             	pushl  0x8(%ebp)
  800d5a:	e8 00 fb ff ff       	call   80085f <printnum>
  800d5f:	83 c4 20             	add    $0x20,%esp
			break;
  800d62:	eb 46                	jmp    800daa <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d64:	83 ec 08             	sub    $0x8,%esp
  800d67:	ff 75 0c             	pushl  0xc(%ebp)
  800d6a:	53                   	push   %ebx
  800d6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6e:	ff d0                	call   *%eax
  800d70:	83 c4 10             	add    $0x10,%esp
			break;
  800d73:	eb 35                	jmp    800daa <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800d75:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800d7c:	eb 2c                	jmp    800daa <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800d7e:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800d85:	eb 23                	jmp    800daa <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800d87:	83 ec 08             	sub    $0x8,%esp
  800d8a:	ff 75 0c             	pushl  0xc(%ebp)
  800d8d:	6a 25                	push   $0x25
  800d8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d92:	ff d0                	call   *%eax
  800d94:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800d97:	ff 4d 10             	decl   0x10(%ebp)
  800d9a:	eb 03                	jmp    800d9f <vprintfmt+0x3c3>
  800d9c:	ff 4d 10             	decl   0x10(%ebp)
  800d9f:	8b 45 10             	mov    0x10(%ebp),%eax
  800da2:	48                   	dec    %eax
  800da3:	8a 00                	mov    (%eax),%al
  800da5:	3c 25                	cmp    $0x25,%al
  800da7:	75 f3                	jne    800d9c <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800da9:	90                   	nop
		}
	}
  800daa:	e9 35 fc ff ff       	jmp    8009e4 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800daf:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800db0:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800db3:	5b                   	pop    %ebx
  800db4:	5e                   	pop    %esi
  800db5:	5d                   	pop    %ebp
  800db6:	c3                   	ret    

00800db7 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800db7:	55                   	push   %ebp
  800db8:	89 e5                	mov    %esp,%ebp
  800dba:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800dbd:	8d 45 10             	lea    0x10(%ebp),%eax
  800dc0:	83 c0 04             	add    $0x4,%eax
  800dc3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800dc6:	8b 45 10             	mov    0x10(%ebp),%eax
  800dc9:	ff 75 f4             	pushl  -0xc(%ebp)
  800dcc:	50                   	push   %eax
  800dcd:	ff 75 0c             	pushl  0xc(%ebp)
  800dd0:	ff 75 08             	pushl  0x8(%ebp)
  800dd3:	e8 04 fc ff ff       	call   8009dc <vprintfmt>
  800dd8:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800ddb:	90                   	nop
  800ddc:	c9                   	leave  
  800ddd:	c3                   	ret    

00800dde <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800dde:	55                   	push   %ebp
  800ddf:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800de1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800de4:	8b 40 08             	mov    0x8(%eax),%eax
  800de7:	8d 50 01             	lea    0x1(%eax),%edx
  800dea:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ded:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800df0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df3:	8b 10                	mov    (%eax),%edx
  800df5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df8:	8b 40 04             	mov    0x4(%eax),%eax
  800dfb:	39 c2                	cmp    %eax,%edx
  800dfd:	73 12                	jae    800e11 <sprintputch+0x33>
		*b->buf++ = ch;
  800dff:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e02:	8b 00                	mov    (%eax),%eax
  800e04:	8d 48 01             	lea    0x1(%eax),%ecx
  800e07:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e0a:	89 0a                	mov    %ecx,(%edx)
  800e0c:	8b 55 08             	mov    0x8(%ebp),%edx
  800e0f:	88 10                	mov    %dl,(%eax)
}
  800e11:	90                   	nop
  800e12:	5d                   	pop    %ebp
  800e13:	c3                   	ret    

00800e14 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e14:	55                   	push   %ebp
  800e15:	89 e5                	mov    %esp,%ebp
  800e17:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1d:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e20:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e23:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e26:	8b 45 08             	mov    0x8(%ebp),%eax
  800e29:	01 d0                	add    %edx,%eax
  800e2b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e2e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e35:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e39:	74 06                	je     800e41 <vsnprintf+0x2d>
  800e3b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e3f:	7f 07                	jg     800e48 <vsnprintf+0x34>
		return -E_INVAL;
  800e41:	b8 03 00 00 00       	mov    $0x3,%eax
  800e46:	eb 20                	jmp    800e68 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e48:	ff 75 14             	pushl  0x14(%ebp)
  800e4b:	ff 75 10             	pushl  0x10(%ebp)
  800e4e:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e51:	50                   	push   %eax
  800e52:	68 de 0d 80 00       	push   $0x800dde
  800e57:	e8 80 fb ff ff       	call   8009dc <vprintfmt>
  800e5c:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e5f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e62:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e65:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800e68:	c9                   	leave  
  800e69:	c3                   	ret    

00800e6a <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800e6a:	55                   	push   %ebp
  800e6b:	89 e5                	mov    %esp,%ebp
  800e6d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800e70:	8d 45 10             	lea    0x10(%ebp),%eax
  800e73:	83 c0 04             	add    $0x4,%eax
  800e76:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800e79:	8b 45 10             	mov    0x10(%ebp),%eax
  800e7c:	ff 75 f4             	pushl  -0xc(%ebp)
  800e7f:	50                   	push   %eax
  800e80:	ff 75 0c             	pushl  0xc(%ebp)
  800e83:	ff 75 08             	pushl  0x8(%ebp)
  800e86:	e8 89 ff ff ff       	call   800e14 <vsnprintf>
  800e8b:	83 c4 10             	add    $0x10,%esp
  800e8e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800e91:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e94:	c9                   	leave  
  800e95:	c3                   	ret    

00800e96 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800e96:	55                   	push   %ebp
  800e97:	89 e5                	mov    %esp,%ebp
  800e99:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800e9c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ea3:	eb 06                	jmp    800eab <strlen+0x15>
		n++;
  800ea5:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ea8:	ff 45 08             	incl   0x8(%ebp)
  800eab:	8b 45 08             	mov    0x8(%ebp),%eax
  800eae:	8a 00                	mov    (%eax),%al
  800eb0:	84 c0                	test   %al,%al
  800eb2:	75 f1                	jne    800ea5 <strlen+0xf>
		n++;
	return n;
  800eb4:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800eb7:	c9                   	leave  
  800eb8:	c3                   	ret    

00800eb9 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800eb9:	55                   	push   %ebp
  800eba:	89 e5                	mov    %esp,%ebp
  800ebc:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ebf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ec6:	eb 09                	jmp    800ed1 <strnlen+0x18>
		n++;
  800ec8:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ecb:	ff 45 08             	incl   0x8(%ebp)
  800ece:	ff 4d 0c             	decl   0xc(%ebp)
  800ed1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ed5:	74 09                	je     800ee0 <strnlen+0x27>
  800ed7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eda:	8a 00                	mov    (%eax),%al
  800edc:	84 c0                	test   %al,%al
  800ede:	75 e8                	jne    800ec8 <strnlen+0xf>
		n++;
	return n;
  800ee0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ee3:	c9                   	leave  
  800ee4:	c3                   	ret    

00800ee5 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ee5:	55                   	push   %ebp
  800ee6:	89 e5                	mov    %esp,%ebp
  800ee8:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800eeb:	8b 45 08             	mov    0x8(%ebp),%eax
  800eee:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ef1:	90                   	nop
  800ef2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef5:	8d 50 01             	lea    0x1(%eax),%edx
  800ef8:	89 55 08             	mov    %edx,0x8(%ebp)
  800efb:	8b 55 0c             	mov    0xc(%ebp),%edx
  800efe:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f01:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f04:	8a 12                	mov    (%edx),%dl
  800f06:	88 10                	mov    %dl,(%eax)
  800f08:	8a 00                	mov    (%eax),%al
  800f0a:	84 c0                	test   %al,%al
  800f0c:	75 e4                	jne    800ef2 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f0e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f11:	c9                   	leave  
  800f12:	c3                   	ret    

00800f13 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f13:	55                   	push   %ebp
  800f14:	89 e5                	mov    %esp,%ebp
  800f16:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f19:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f1f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f26:	eb 1f                	jmp    800f47 <strncpy+0x34>
		*dst++ = *src;
  800f28:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2b:	8d 50 01             	lea    0x1(%eax),%edx
  800f2e:	89 55 08             	mov    %edx,0x8(%ebp)
  800f31:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f34:	8a 12                	mov    (%edx),%dl
  800f36:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f38:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f3b:	8a 00                	mov    (%eax),%al
  800f3d:	84 c0                	test   %al,%al
  800f3f:	74 03                	je     800f44 <strncpy+0x31>
			src++;
  800f41:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f44:	ff 45 fc             	incl   -0x4(%ebp)
  800f47:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f4a:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f4d:	72 d9                	jb     800f28 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f4f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f52:	c9                   	leave  
  800f53:	c3                   	ret    

00800f54 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f54:	55                   	push   %ebp
  800f55:	89 e5                	mov    %esp,%ebp
  800f57:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f60:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f64:	74 30                	je     800f96 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f66:	eb 16                	jmp    800f7e <strlcpy+0x2a>
			*dst++ = *src++;
  800f68:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6b:	8d 50 01             	lea    0x1(%eax),%edx
  800f6e:	89 55 08             	mov    %edx,0x8(%ebp)
  800f71:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f74:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f77:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f7a:	8a 12                	mov    (%edx),%dl
  800f7c:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800f7e:	ff 4d 10             	decl   0x10(%ebp)
  800f81:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f85:	74 09                	je     800f90 <strlcpy+0x3c>
  800f87:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f8a:	8a 00                	mov    (%eax),%al
  800f8c:	84 c0                	test   %al,%al
  800f8e:	75 d8                	jne    800f68 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800f90:	8b 45 08             	mov    0x8(%ebp),%eax
  800f93:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800f96:	8b 55 08             	mov    0x8(%ebp),%edx
  800f99:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f9c:	29 c2                	sub    %eax,%edx
  800f9e:	89 d0                	mov    %edx,%eax
}
  800fa0:	c9                   	leave  
  800fa1:	c3                   	ret    

00800fa2 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800fa2:	55                   	push   %ebp
  800fa3:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800fa5:	eb 06                	jmp    800fad <strcmp+0xb>
		p++, q++;
  800fa7:	ff 45 08             	incl   0x8(%ebp)
  800faa:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800fad:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb0:	8a 00                	mov    (%eax),%al
  800fb2:	84 c0                	test   %al,%al
  800fb4:	74 0e                	je     800fc4 <strcmp+0x22>
  800fb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb9:	8a 10                	mov    (%eax),%dl
  800fbb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fbe:	8a 00                	mov    (%eax),%al
  800fc0:	38 c2                	cmp    %al,%dl
  800fc2:	74 e3                	je     800fa7 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800fc4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc7:	8a 00                	mov    (%eax),%al
  800fc9:	0f b6 d0             	movzbl %al,%edx
  800fcc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fcf:	8a 00                	mov    (%eax),%al
  800fd1:	0f b6 c0             	movzbl %al,%eax
  800fd4:	29 c2                	sub    %eax,%edx
  800fd6:	89 d0                	mov    %edx,%eax
}
  800fd8:	5d                   	pop    %ebp
  800fd9:	c3                   	ret    

00800fda <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800fda:	55                   	push   %ebp
  800fdb:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800fdd:	eb 09                	jmp    800fe8 <strncmp+0xe>
		n--, p++, q++;
  800fdf:	ff 4d 10             	decl   0x10(%ebp)
  800fe2:	ff 45 08             	incl   0x8(%ebp)
  800fe5:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800fe8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fec:	74 17                	je     801005 <strncmp+0x2b>
  800fee:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff1:	8a 00                	mov    (%eax),%al
  800ff3:	84 c0                	test   %al,%al
  800ff5:	74 0e                	je     801005 <strncmp+0x2b>
  800ff7:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffa:	8a 10                	mov    (%eax),%dl
  800ffc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fff:	8a 00                	mov    (%eax),%al
  801001:	38 c2                	cmp    %al,%dl
  801003:	74 da                	je     800fdf <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801005:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801009:	75 07                	jne    801012 <strncmp+0x38>
		return 0;
  80100b:	b8 00 00 00 00       	mov    $0x0,%eax
  801010:	eb 14                	jmp    801026 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801012:	8b 45 08             	mov    0x8(%ebp),%eax
  801015:	8a 00                	mov    (%eax),%al
  801017:	0f b6 d0             	movzbl %al,%edx
  80101a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80101d:	8a 00                	mov    (%eax),%al
  80101f:	0f b6 c0             	movzbl %al,%eax
  801022:	29 c2                	sub    %eax,%edx
  801024:	89 d0                	mov    %edx,%eax
}
  801026:	5d                   	pop    %ebp
  801027:	c3                   	ret    

00801028 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801028:	55                   	push   %ebp
  801029:	89 e5                	mov    %esp,%ebp
  80102b:	83 ec 04             	sub    $0x4,%esp
  80102e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801031:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801034:	eb 12                	jmp    801048 <strchr+0x20>
		if (*s == c)
  801036:	8b 45 08             	mov    0x8(%ebp),%eax
  801039:	8a 00                	mov    (%eax),%al
  80103b:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80103e:	75 05                	jne    801045 <strchr+0x1d>
			return (char *) s;
  801040:	8b 45 08             	mov    0x8(%ebp),%eax
  801043:	eb 11                	jmp    801056 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801045:	ff 45 08             	incl   0x8(%ebp)
  801048:	8b 45 08             	mov    0x8(%ebp),%eax
  80104b:	8a 00                	mov    (%eax),%al
  80104d:	84 c0                	test   %al,%al
  80104f:	75 e5                	jne    801036 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801051:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801056:	c9                   	leave  
  801057:	c3                   	ret    

00801058 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801058:	55                   	push   %ebp
  801059:	89 e5                	mov    %esp,%ebp
  80105b:	83 ec 04             	sub    $0x4,%esp
  80105e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801061:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801064:	eb 0d                	jmp    801073 <strfind+0x1b>
		if (*s == c)
  801066:	8b 45 08             	mov    0x8(%ebp),%eax
  801069:	8a 00                	mov    (%eax),%al
  80106b:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80106e:	74 0e                	je     80107e <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801070:	ff 45 08             	incl   0x8(%ebp)
  801073:	8b 45 08             	mov    0x8(%ebp),%eax
  801076:	8a 00                	mov    (%eax),%al
  801078:	84 c0                	test   %al,%al
  80107a:	75 ea                	jne    801066 <strfind+0xe>
  80107c:	eb 01                	jmp    80107f <strfind+0x27>
		if (*s == c)
			break;
  80107e:	90                   	nop
	return (char *) s;
  80107f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801082:	c9                   	leave  
  801083:	c3                   	ret    

00801084 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801084:	55                   	push   %ebp
  801085:	89 e5                	mov    %esp,%ebp
  801087:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80108a:	8b 45 08             	mov    0x8(%ebp),%eax
  80108d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801090:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801094:	76 63                	jbe    8010f9 <memset+0x75>
		uint64 data_block = c;
  801096:	8b 45 0c             	mov    0xc(%ebp),%eax
  801099:	99                   	cltd   
  80109a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80109d:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8010a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010a3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010a6:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8010aa:	c1 e0 08             	shl    $0x8,%eax
  8010ad:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010b0:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8010b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010b6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010b9:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8010bd:	c1 e0 10             	shl    $0x10,%eax
  8010c0:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010c3:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8010c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010c9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010cc:	89 c2                	mov    %eax,%edx
  8010ce:	b8 00 00 00 00       	mov    $0x0,%eax
  8010d3:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010d6:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8010d9:	eb 18                	jmp    8010f3 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8010db:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010de:	8d 41 08             	lea    0x8(%ecx),%eax
  8010e1:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8010e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010e7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010ea:	89 01                	mov    %eax,(%ecx)
  8010ec:	89 51 04             	mov    %edx,0x4(%ecx)
  8010ef:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8010f3:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010f7:	77 e2                	ja     8010db <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8010f9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010fd:	74 23                	je     801122 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8010ff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801102:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801105:	eb 0e                	jmp    801115 <memset+0x91>
			*p8++ = (uint8)c;
  801107:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80110a:	8d 50 01             	lea    0x1(%eax),%edx
  80110d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801110:	8b 55 0c             	mov    0xc(%ebp),%edx
  801113:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801115:	8b 45 10             	mov    0x10(%ebp),%eax
  801118:	8d 50 ff             	lea    -0x1(%eax),%edx
  80111b:	89 55 10             	mov    %edx,0x10(%ebp)
  80111e:	85 c0                	test   %eax,%eax
  801120:	75 e5                	jne    801107 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801122:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801125:	c9                   	leave  
  801126:	c3                   	ret    

00801127 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801127:	55                   	push   %ebp
  801128:	89 e5                	mov    %esp,%ebp
  80112a:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80112d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801130:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801133:	8b 45 08             	mov    0x8(%ebp),%eax
  801136:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801139:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80113d:	76 24                	jbe    801163 <memcpy+0x3c>
		while(n >= 8){
  80113f:	eb 1c                	jmp    80115d <memcpy+0x36>
			*d64 = *s64;
  801141:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801144:	8b 50 04             	mov    0x4(%eax),%edx
  801147:	8b 00                	mov    (%eax),%eax
  801149:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80114c:	89 01                	mov    %eax,(%ecx)
  80114e:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801151:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801155:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801159:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80115d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801161:	77 de                	ja     801141 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801163:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801167:	74 31                	je     80119a <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801169:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80116c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80116f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801172:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801175:	eb 16                	jmp    80118d <memcpy+0x66>
			*d8++ = *s8++;
  801177:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80117a:	8d 50 01             	lea    0x1(%eax),%edx
  80117d:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801180:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801183:	8d 4a 01             	lea    0x1(%edx),%ecx
  801186:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801189:	8a 12                	mov    (%edx),%dl
  80118b:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80118d:	8b 45 10             	mov    0x10(%ebp),%eax
  801190:	8d 50 ff             	lea    -0x1(%eax),%edx
  801193:	89 55 10             	mov    %edx,0x10(%ebp)
  801196:	85 c0                	test   %eax,%eax
  801198:	75 dd                	jne    801177 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80119a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80119d:	c9                   	leave  
  80119e:	c3                   	ret    

0080119f <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80119f:	55                   	push   %ebp
  8011a0:	89 e5                	mov    %esp,%ebp
  8011a2:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8011a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8011ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ae:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8011b1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011b4:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011b7:	73 50                	jae    801209 <memmove+0x6a>
  8011b9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8011bf:	01 d0                	add    %edx,%eax
  8011c1:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011c4:	76 43                	jbe    801209 <memmove+0x6a>
		s += n;
  8011c6:	8b 45 10             	mov    0x10(%ebp),%eax
  8011c9:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8011cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8011cf:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8011d2:	eb 10                	jmp    8011e4 <memmove+0x45>
			*--d = *--s;
  8011d4:	ff 4d f8             	decl   -0x8(%ebp)
  8011d7:	ff 4d fc             	decl   -0x4(%ebp)
  8011da:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011dd:	8a 10                	mov    (%eax),%dl
  8011df:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011e2:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8011e4:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011ea:	89 55 10             	mov    %edx,0x10(%ebp)
  8011ed:	85 c0                	test   %eax,%eax
  8011ef:	75 e3                	jne    8011d4 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8011f1:	eb 23                	jmp    801216 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8011f3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011f6:	8d 50 01             	lea    0x1(%eax),%edx
  8011f9:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8011fc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011ff:	8d 4a 01             	lea    0x1(%edx),%ecx
  801202:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801205:	8a 12                	mov    (%edx),%dl
  801207:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801209:	8b 45 10             	mov    0x10(%ebp),%eax
  80120c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80120f:	89 55 10             	mov    %edx,0x10(%ebp)
  801212:	85 c0                	test   %eax,%eax
  801214:	75 dd                	jne    8011f3 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801216:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801219:	c9                   	leave  
  80121a:	c3                   	ret    

0080121b <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80121b:	55                   	push   %ebp
  80121c:	89 e5                	mov    %esp,%ebp
  80121e:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801221:	8b 45 08             	mov    0x8(%ebp),%eax
  801224:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801227:	8b 45 0c             	mov    0xc(%ebp),%eax
  80122a:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80122d:	eb 2a                	jmp    801259 <memcmp+0x3e>
		if (*s1 != *s2)
  80122f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801232:	8a 10                	mov    (%eax),%dl
  801234:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801237:	8a 00                	mov    (%eax),%al
  801239:	38 c2                	cmp    %al,%dl
  80123b:	74 16                	je     801253 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80123d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801240:	8a 00                	mov    (%eax),%al
  801242:	0f b6 d0             	movzbl %al,%edx
  801245:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801248:	8a 00                	mov    (%eax),%al
  80124a:	0f b6 c0             	movzbl %al,%eax
  80124d:	29 c2                	sub    %eax,%edx
  80124f:	89 d0                	mov    %edx,%eax
  801251:	eb 18                	jmp    80126b <memcmp+0x50>
		s1++, s2++;
  801253:	ff 45 fc             	incl   -0x4(%ebp)
  801256:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801259:	8b 45 10             	mov    0x10(%ebp),%eax
  80125c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80125f:	89 55 10             	mov    %edx,0x10(%ebp)
  801262:	85 c0                	test   %eax,%eax
  801264:	75 c9                	jne    80122f <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801266:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80126b:	c9                   	leave  
  80126c:	c3                   	ret    

0080126d <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80126d:	55                   	push   %ebp
  80126e:	89 e5                	mov    %esp,%ebp
  801270:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801273:	8b 55 08             	mov    0x8(%ebp),%edx
  801276:	8b 45 10             	mov    0x10(%ebp),%eax
  801279:	01 d0                	add    %edx,%eax
  80127b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80127e:	eb 15                	jmp    801295 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801280:	8b 45 08             	mov    0x8(%ebp),%eax
  801283:	8a 00                	mov    (%eax),%al
  801285:	0f b6 d0             	movzbl %al,%edx
  801288:	8b 45 0c             	mov    0xc(%ebp),%eax
  80128b:	0f b6 c0             	movzbl %al,%eax
  80128e:	39 c2                	cmp    %eax,%edx
  801290:	74 0d                	je     80129f <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801292:	ff 45 08             	incl   0x8(%ebp)
  801295:	8b 45 08             	mov    0x8(%ebp),%eax
  801298:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80129b:	72 e3                	jb     801280 <memfind+0x13>
  80129d:	eb 01                	jmp    8012a0 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80129f:	90                   	nop
	return (void *) s;
  8012a0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012a3:	c9                   	leave  
  8012a4:	c3                   	ret    

008012a5 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8012a5:	55                   	push   %ebp
  8012a6:	89 e5                	mov    %esp,%ebp
  8012a8:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8012ab:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8012b2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012b9:	eb 03                	jmp    8012be <strtol+0x19>
		s++;
  8012bb:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012be:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c1:	8a 00                	mov    (%eax),%al
  8012c3:	3c 20                	cmp    $0x20,%al
  8012c5:	74 f4                	je     8012bb <strtol+0x16>
  8012c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ca:	8a 00                	mov    (%eax),%al
  8012cc:	3c 09                	cmp    $0x9,%al
  8012ce:	74 eb                	je     8012bb <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8012d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d3:	8a 00                	mov    (%eax),%al
  8012d5:	3c 2b                	cmp    $0x2b,%al
  8012d7:	75 05                	jne    8012de <strtol+0x39>
		s++;
  8012d9:	ff 45 08             	incl   0x8(%ebp)
  8012dc:	eb 13                	jmp    8012f1 <strtol+0x4c>
	else if (*s == '-')
  8012de:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e1:	8a 00                	mov    (%eax),%al
  8012e3:	3c 2d                	cmp    $0x2d,%al
  8012e5:	75 0a                	jne    8012f1 <strtol+0x4c>
		s++, neg = 1;
  8012e7:	ff 45 08             	incl   0x8(%ebp)
  8012ea:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8012f1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012f5:	74 06                	je     8012fd <strtol+0x58>
  8012f7:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8012fb:	75 20                	jne    80131d <strtol+0x78>
  8012fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801300:	8a 00                	mov    (%eax),%al
  801302:	3c 30                	cmp    $0x30,%al
  801304:	75 17                	jne    80131d <strtol+0x78>
  801306:	8b 45 08             	mov    0x8(%ebp),%eax
  801309:	40                   	inc    %eax
  80130a:	8a 00                	mov    (%eax),%al
  80130c:	3c 78                	cmp    $0x78,%al
  80130e:	75 0d                	jne    80131d <strtol+0x78>
		s += 2, base = 16;
  801310:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801314:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80131b:	eb 28                	jmp    801345 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80131d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801321:	75 15                	jne    801338 <strtol+0x93>
  801323:	8b 45 08             	mov    0x8(%ebp),%eax
  801326:	8a 00                	mov    (%eax),%al
  801328:	3c 30                	cmp    $0x30,%al
  80132a:	75 0c                	jne    801338 <strtol+0x93>
		s++, base = 8;
  80132c:	ff 45 08             	incl   0x8(%ebp)
  80132f:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801336:	eb 0d                	jmp    801345 <strtol+0xa0>
	else if (base == 0)
  801338:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80133c:	75 07                	jne    801345 <strtol+0xa0>
		base = 10;
  80133e:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801345:	8b 45 08             	mov    0x8(%ebp),%eax
  801348:	8a 00                	mov    (%eax),%al
  80134a:	3c 2f                	cmp    $0x2f,%al
  80134c:	7e 19                	jle    801367 <strtol+0xc2>
  80134e:	8b 45 08             	mov    0x8(%ebp),%eax
  801351:	8a 00                	mov    (%eax),%al
  801353:	3c 39                	cmp    $0x39,%al
  801355:	7f 10                	jg     801367 <strtol+0xc2>
			dig = *s - '0';
  801357:	8b 45 08             	mov    0x8(%ebp),%eax
  80135a:	8a 00                	mov    (%eax),%al
  80135c:	0f be c0             	movsbl %al,%eax
  80135f:	83 e8 30             	sub    $0x30,%eax
  801362:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801365:	eb 42                	jmp    8013a9 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801367:	8b 45 08             	mov    0x8(%ebp),%eax
  80136a:	8a 00                	mov    (%eax),%al
  80136c:	3c 60                	cmp    $0x60,%al
  80136e:	7e 19                	jle    801389 <strtol+0xe4>
  801370:	8b 45 08             	mov    0x8(%ebp),%eax
  801373:	8a 00                	mov    (%eax),%al
  801375:	3c 7a                	cmp    $0x7a,%al
  801377:	7f 10                	jg     801389 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801379:	8b 45 08             	mov    0x8(%ebp),%eax
  80137c:	8a 00                	mov    (%eax),%al
  80137e:	0f be c0             	movsbl %al,%eax
  801381:	83 e8 57             	sub    $0x57,%eax
  801384:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801387:	eb 20                	jmp    8013a9 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801389:	8b 45 08             	mov    0x8(%ebp),%eax
  80138c:	8a 00                	mov    (%eax),%al
  80138e:	3c 40                	cmp    $0x40,%al
  801390:	7e 39                	jle    8013cb <strtol+0x126>
  801392:	8b 45 08             	mov    0x8(%ebp),%eax
  801395:	8a 00                	mov    (%eax),%al
  801397:	3c 5a                	cmp    $0x5a,%al
  801399:	7f 30                	jg     8013cb <strtol+0x126>
			dig = *s - 'A' + 10;
  80139b:	8b 45 08             	mov    0x8(%ebp),%eax
  80139e:	8a 00                	mov    (%eax),%al
  8013a0:	0f be c0             	movsbl %al,%eax
  8013a3:	83 e8 37             	sub    $0x37,%eax
  8013a6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8013a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013ac:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013af:	7d 19                	jge    8013ca <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8013b1:	ff 45 08             	incl   0x8(%ebp)
  8013b4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013b7:	0f af 45 10          	imul   0x10(%ebp),%eax
  8013bb:	89 c2                	mov    %eax,%edx
  8013bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013c0:	01 d0                	add    %edx,%eax
  8013c2:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8013c5:	e9 7b ff ff ff       	jmp    801345 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8013ca:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8013cb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013cf:	74 08                	je     8013d9 <strtol+0x134>
		*endptr = (char *) s;
  8013d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d4:	8b 55 08             	mov    0x8(%ebp),%edx
  8013d7:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8013d9:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013dd:	74 07                	je     8013e6 <strtol+0x141>
  8013df:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013e2:	f7 d8                	neg    %eax
  8013e4:	eb 03                	jmp    8013e9 <strtol+0x144>
  8013e6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013e9:	c9                   	leave  
  8013ea:	c3                   	ret    

008013eb <ltostr>:

void
ltostr(long value, char *str)
{
  8013eb:	55                   	push   %ebp
  8013ec:	89 e5                	mov    %esp,%ebp
  8013ee:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8013f1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8013f8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8013ff:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801403:	79 13                	jns    801418 <ltostr+0x2d>
	{
		neg = 1;
  801405:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80140c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80140f:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801412:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801415:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801418:	8b 45 08             	mov    0x8(%ebp),%eax
  80141b:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801420:	99                   	cltd   
  801421:	f7 f9                	idiv   %ecx
  801423:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801426:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801429:	8d 50 01             	lea    0x1(%eax),%edx
  80142c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80142f:	89 c2                	mov    %eax,%edx
  801431:	8b 45 0c             	mov    0xc(%ebp),%eax
  801434:	01 d0                	add    %edx,%eax
  801436:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801439:	83 c2 30             	add    $0x30,%edx
  80143c:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80143e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801441:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801446:	f7 e9                	imul   %ecx
  801448:	c1 fa 02             	sar    $0x2,%edx
  80144b:	89 c8                	mov    %ecx,%eax
  80144d:	c1 f8 1f             	sar    $0x1f,%eax
  801450:	29 c2                	sub    %eax,%edx
  801452:	89 d0                	mov    %edx,%eax
  801454:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801457:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80145b:	75 bb                	jne    801418 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80145d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801464:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801467:	48                   	dec    %eax
  801468:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80146b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80146f:	74 3d                	je     8014ae <ltostr+0xc3>
		start = 1 ;
  801471:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801478:	eb 34                	jmp    8014ae <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80147a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80147d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801480:	01 d0                	add    %edx,%eax
  801482:	8a 00                	mov    (%eax),%al
  801484:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801487:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80148a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80148d:	01 c2                	add    %eax,%edx
  80148f:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801492:	8b 45 0c             	mov    0xc(%ebp),%eax
  801495:	01 c8                	add    %ecx,%eax
  801497:	8a 00                	mov    (%eax),%al
  801499:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80149b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80149e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a1:	01 c2                	add    %eax,%edx
  8014a3:	8a 45 eb             	mov    -0x15(%ebp),%al
  8014a6:	88 02                	mov    %al,(%edx)
		start++ ;
  8014a8:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8014ab:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8014ae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014b1:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014b4:	7c c4                	jl     80147a <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8014b6:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8014b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014bc:	01 d0                	add    %edx,%eax
  8014be:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8014c1:	90                   	nop
  8014c2:	c9                   	leave  
  8014c3:	c3                   	ret    

008014c4 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8014c4:	55                   	push   %ebp
  8014c5:	89 e5                	mov    %esp,%ebp
  8014c7:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8014ca:	ff 75 08             	pushl  0x8(%ebp)
  8014cd:	e8 c4 f9 ff ff       	call   800e96 <strlen>
  8014d2:	83 c4 04             	add    $0x4,%esp
  8014d5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8014d8:	ff 75 0c             	pushl  0xc(%ebp)
  8014db:	e8 b6 f9 ff ff       	call   800e96 <strlen>
  8014e0:	83 c4 04             	add    $0x4,%esp
  8014e3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8014e6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8014ed:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014f4:	eb 17                	jmp    80150d <strcconcat+0x49>
		final[s] = str1[s] ;
  8014f6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014f9:	8b 45 10             	mov    0x10(%ebp),%eax
  8014fc:	01 c2                	add    %eax,%edx
  8014fe:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801501:	8b 45 08             	mov    0x8(%ebp),%eax
  801504:	01 c8                	add    %ecx,%eax
  801506:	8a 00                	mov    (%eax),%al
  801508:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80150a:	ff 45 fc             	incl   -0x4(%ebp)
  80150d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801510:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801513:	7c e1                	jl     8014f6 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801515:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80151c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801523:	eb 1f                	jmp    801544 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801525:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801528:	8d 50 01             	lea    0x1(%eax),%edx
  80152b:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80152e:	89 c2                	mov    %eax,%edx
  801530:	8b 45 10             	mov    0x10(%ebp),%eax
  801533:	01 c2                	add    %eax,%edx
  801535:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801538:	8b 45 0c             	mov    0xc(%ebp),%eax
  80153b:	01 c8                	add    %ecx,%eax
  80153d:	8a 00                	mov    (%eax),%al
  80153f:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801541:	ff 45 f8             	incl   -0x8(%ebp)
  801544:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801547:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80154a:	7c d9                	jl     801525 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80154c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80154f:	8b 45 10             	mov    0x10(%ebp),%eax
  801552:	01 d0                	add    %edx,%eax
  801554:	c6 00 00             	movb   $0x0,(%eax)
}
  801557:	90                   	nop
  801558:	c9                   	leave  
  801559:	c3                   	ret    

0080155a <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80155a:	55                   	push   %ebp
  80155b:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80155d:	8b 45 14             	mov    0x14(%ebp),%eax
  801560:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801566:	8b 45 14             	mov    0x14(%ebp),%eax
  801569:	8b 00                	mov    (%eax),%eax
  80156b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801572:	8b 45 10             	mov    0x10(%ebp),%eax
  801575:	01 d0                	add    %edx,%eax
  801577:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80157d:	eb 0c                	jmp    80158b <strsplit+0x31>
			*string++ = 0;
  80157f:	8b 45 08             	mov    0x8(%ebp),%eax
  801582:	8d 50 01             	lea    0x1(%eax),%edx
  801585:	89 55 08             	mov    %edx,0x8(%ebp)
  801588:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80158b:	8b 45 08             	mov    0x8(%ebp),%eax
  80158e:	8a 00                	mov    (%eax),%al
  801590:	84 c0                	test   %al,%al
  801592:	74 18                	je     8015ac <strsplit+0x52>
  801594:	8b 45 08             	mov    0x8(%ebp),%eax
  801597:	8a 00                	mov    (%eax),%al
  801599:	0f be c0             	movsbl %al,%eax
  80159c:	50                   	push   %eax
  80159d:	ff 75 0c             	pushl  0xc(%ebp)
  8015a0:	e8 83 fa ff ff       	call   801028 <strchr>
  8015a5:	83 c4 08             	add    $0x8,%esp
  8015a8:	85 c0                	test   %eax,%eax
  8015aa:	75 d3                	jne    80157f <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8015ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8015af:	8a 00                	mov    (%eax),%al
  8015b1:	84 c0                	test   %al,%al
  8015b3:	74 5a                	je     80160f <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8015b5:	8b 45 14             	mov    0x14(%ebp),%eax
  8015b8:	8b 00                	mov    (%eax),%eax
  8015ba:	83 f8 0f             	cmp    $0xf,%eax
  8015bd:	75 07                	jne    8015c6 <strsplit+0x6c>
		{
			return 0;
  8015bf:	b8 00 00 00 00       	mov    $0x0,%eax
  8015c4:	eb 66                	jmp    80162c <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8015c6:	8b 45 14             	mov    0x14(%ebp),%eax
  8015c9:	8b 00                	mov    (%eax),%eax
  8015cb:	8d 48 01             	lea    0x1(%eax),%ecx
  8015ce:	8b 55 14             	mov    0x14(%ebp),%edx
  8015d1:	89 0a                	mov    %ecx,(%edx)
  8015d3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015da:	8b 45 10             	mov    0x10(%ebp),%eax
  8015dd:	01 c2                	add    %eax,%edx
  8015df:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e2:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015e4:	eb 03                	jmp    8015e9 <strsplit+0x8f>
			string++;
  8015e6:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ec:	8a 00                	mov    (%eax),%al
  8015ee:	84 c0                	test   %al,%al
  8015f0:	74 8b                	je     80157d <strsplit+0x23>
  8015f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f5:	8a 00                	mov    (%eax),%al
  8015f7:	0f be c0             	movsbl %al,%eax
  8015fa:	50                   	push   %eax
  8015fb:	ff 75 0c             	pushl  0xc(%ebp)
  8015fe:	e8 25 fa ff ff       	call   801028 <strchr>
  801603:	83 c4 08             	add    $0x8,%esp
  801606:	85 c0                	test   %eax,%eax
  801608:	74 dc                	je     8015e6 <strsplit+0x8c>
			string++;
	}
  80160a:	e9 6e ff ff ff       	jmp    80157d <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80160f:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801610:	8b 45 14             	mov    0x14(%ebp),%eax
  801613:	8b 00                	mov    (%eax),%eax
  801615:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80161c:	8b 45 10             	mov    0x10(%ebp),%eax
  80161f:	01 d0                	add    %edx,%eax
  801621:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801627:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80162c:	c9                   	leave  
  80162d:	c3                   	ret    

0080162e <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80162e:	55                   	push   %ebp
  80162f:	89 e5                	mov    %esp,%ebp
  801631:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801634:	8b 45 08             	mov    0x8(%ebp),%eax
  801637:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80163a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801641:	eb 4a                	jmp    80168d <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801643:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801646:	8b 45 08             	mov    0x8(%ebp),%eax
  801649:	01 c2                	add    %eax,%edx
  80164b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80164e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801651:	01 c8                	add    %ecx,%eax
  801653:	8a 00                	mov    (%eax),%al
  801655:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801657:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80165a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80165d:	01 d0                	add    %edx,%eax
  80165f:	8a 00                	mov    (%eax),%al
  801661:	3c 40                	cmp    $0x40,%al
  801663:	7e 25                	jle    80168a <str2lower+0x5c>
  801665:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801668:	8b 45 0c             	mov    0xc(%ebp),%eax
  80166b:	01 d0                	add    %edx,%eax
  80166d:	8a 00                	mov    (%eax),%al
  80166f:	3c 5a                	cmp    $0x5a,%al
  801671:	7f 17                	jg     80168a <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801673:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801676:	8b 45 08             	mov    0x8(%ebp),%eax
  801679:	01 d0                	add    %edx,%eax
  80167b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80167e:	8b 55 08             	mov    0x8(%ebp),%edx
  801681:	01 ca                	add    %ecx,%edx
  801683:	8a 12                	mov    (%edx),%dl
  801685:	83 c2 20             	add    $0x20,%edx
  801688:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80168a:	ff 45 fc             	incl   -0x4(%ebp)
  80168d:	ff 75 0c             	pushl  0xc(%ebp)
  801690:	e8 01 f8 ff ff       	call   800e96 <strlen>
  801695:	83 c4 04             	add    $0x4,%esp
  801698:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80169b:	7f a6                	jg     801643 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80169d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016a0:	c9                   	leave  
  8016a1:	c3                   	ret    

008016a2 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8016a2:	55                   	push   %ebp
  8016a3:	89 e5                	mov    %esp,%ebp
  8016a5:	57                   	push   %edi
  8016a6:	56                   	push   %esi
  8016a7:	53                   	push   %ebx
  8016a8:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8016ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ae:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016b1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016b4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016b7:	8b 7d 18             	mov    0x18(%ebp),%edi
  8016ba:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8016bd:	cd 30                	int    $0x30
  8016bf:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8016c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8016c5:	83 c4 10             	add    $0x10,%esp
  8016c8:	5b                   	pop    %ebx
  8016c9:	5e                   	pop    %esi
  8016ca:	5f                   	pop    %edi
  8016cb:	5d                   	pop    %ebp
  8016cc:	c3                   	ret    

008016cd <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8016cd:	55                   	push   %ebp
  8016ce:	89 e5                	mov    %esp,%ebp
  8016d0:	83 ec 04             	sub    $0x4,%esp
  8016d3:	8b 45 10             	mov    0x10(%ebp),%eax
  8016d6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8016d9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016dc:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e3:	6a 00                	push   $0x0
  8016e5:	51                   	push   %ecx
  8016e6:	52                   	push   %edx
  8016e7:	ff 75 0c             	pushl  0xc(%ebp)
  8016ea:	50                   	push   %eax
  8016eb:	6a 00                	push   $0x0
  8016ed:	e8 b0 ff ff ff       	call   8016a2 <syscall>
  8016f2:	83 c4 18             	add    $0x18,%esp
}
  8016f5:	90                   	nop
  8016f6:	c9                   	leave  
  8016f7:	c3                   	ret    

008016f8 <sys_cgetc>:

int
sys_cgetc(void)
{
  8016f8:	55                   	push   %ebp
  8016f9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8016fb:	6a 00                	push   $0x0
  8016fd:	6a 00                	push   $0x0
  8016ff:	6a 00                	push   $0x0
  801701:	6a 00                	push   $0x0
  801703:	6a 00                	push   $0x0
  801705:	6a 02                	push   $0x2
  801707:	e8 96 ff ff ff       	call   8016a2 <syscall>
  80170c:	83 c4 18             	add    $0x18,%esp
}
  80170f:	c9                   	leave  
  801710:	c3                   	ret    

00801711 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801711:	55                   	push   %ebp
  801712:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801714:	6a 00                	push   $0x0
  801716:	6a 00                	push   $0x0
  801718:	6a 00                	push   $0x0
  80171a:	6a 00                	push   $0x0
  80171c:	6a 00                	push   $0x0
  80171e:	6a 03                	push   $0x3
  801720:	e8 7d ff ff ff       	call   8016a2 <syscall>
  801725:	83 c4 18             	add    $0x18,%esp
}
  801728:	90                   	nop
  801729:	c9                   	leave  
  80172a:	c3                   	ret    

0080172b <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80172b:	55                   	push   %ebp
  80172c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80172e:	6a 00                	push   $0x0
  801730:	6a 00                	push   $0x0
  801732:	6a 00                	push   $0x0
  801734:	6a 00                	push   $0x0
  801736:	6a 00                	push   $0x0
  801738:	6a 04                	push   $0x4
  80173a:	e8 63 ff ff ff       	call   8016a2 <syscall>
  80173f:	83 c4 18             	add    $0x18,%esp
}
  801742:	90                   	nop
  801743:	c9                   	leave  
  801744:	c3                   	ret    

00801745 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801745:	55                   	push   %ebp
  801746:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801748:	8b 55 0c             	mov    0xc(%ebp),%edx
  80174b:	8b 45 08             	mov    0x8(%ebp),%eax
  80174e:	6a 00                	push   $0x0
  801750:	6a 00                	push   $0x0
  801752:	6a 00                	push   $0x0
  801754:	52                   	push   %edx
  801755:	50                   	push   %eax
  801756:	6a 08                	push   $0x8
  801758:	e8 45 ff ff ff       	call   8016a2 <syscall>
  80175d:	83 c4 18             	add    $0x18,%esp
}
  801760:	c9                   	leave  
  801761:	c3                   	ret    

00801762 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801762:	55                   	push   %ebp
  801763:	89 e5                	mov    %esp,%ebp
  801765:	56                   	push   %esi
  801766:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801767:	8b 75 18             	mov    0x18(%ebp),%esi
  80176a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80176d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801770:	8b 55 0c             	mov    0xc(%ebp),%edx
  801773:	8b 45 08             	mov    0x8(%ebp),%eax
  801776:	56                   	push   %esi
  801777:	53                   	push   %ebx
  801778:	51                   	push   %ecx
  801779:	52                   	push   %edx
  80177a:	50                   	push   %eax
  80177b:	6a 09                	push   $0x9
  80177d:	e8 20 ff ff ff       	call   8016a2 <syscall>
  801782:	83 c4 18             	add    $0x18,%esp
}
  801785:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801788:	5b                   	pop    %ebx
  801789:	5e                   	pop    %esi
  80178a:	5d                   	pop    %ebp
  80178b:	c3                   	ret    

0080178c <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80178c:	55                   	push   %ebp
  80178d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80178f:	6a 00                	push   $0x0
  801791:	6a 00                	push   $0x0
  801793:	6a 00                	push   $0x0
  801795:	6a 00                	push   $0x0
  801797:	ff 75 08             	pushl  0x8(%ebp)
  80179a:	6a 0a                	push   $0xa
  80179c:	e8 01 ff ff ff       	call   8016a2 <syscall>
  8017a1:	83 c4 18             	add    $0x18,%esp
}
  8017a4:	c9                   	leave  
  8017a5:	c3                   	ret    

008017a6 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8017a6:	55                   	push   %ebp
  8017a7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8017a9:	6a 00                	push   $0x0
  8017ab:	6a 00                	push   $0x0
  8017ad:	6a 00                	push   $0x0
  8017af:	ff 75 0c             	pushl  0xc(%ebp)
  8017b2:	ff 75 08             	pushl  0x8(%ebp)
  8017b5:	6a 0b                	push   $0xb
  8017b7:	e8 e6 fe ff ff       	call   8016a2 <syscall>
  8017bc:	83 c4 18             	add    $0x18,%esp
}
  8017bf:	c9                   	leave  
  8017c0:	c3                   	ret    

008017c1 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8017c1:	55                   	push   %ebp
  8017c2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8017c4:	6a 00                	push   $0x0
  8017c6:	6a 00                	push   $0x0
  8017c8:	6a 00                	push   $0x0
  8017ca:	6a 00                	push   $0x0
  8017cc:	6a 00                	push   $0x0
  8017ce:	6a 0c                	push   $0xc
  8017d0:	e8 cd fe ff ff       	call   8016a2 <syscall>
  8017d5:	83 c4 18             	add    $0x18,%esp
}
  8017d8:	c9                   	leave  
  8017d9:	c3                   	ret    

008017da <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8017da:	55                   	push   %ebp
  8017db:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8017dd:	6a 00                	push   $0x0
  8017df:	6a 00                	push   $0x0
  8017e1:	6a 00                	push   $0x0
  8017e3:	6a 00                	push   $0x0
  8017e5:	6a 00                	push   $0x0
  8017e7:	6a 0d                	push   $0xd
  8017e9:	e8 b4 fe ff ff       	call   8016a2 <syscall>
  8017ee:	83 c4 18             	add    $0x18,%esp
}
  8017f1:	c9                   	leave  
  8017f2:	c3                   	ret    

008017f3 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8017f3:	55                   	push   %ebp
  8017f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8017f6:	6a 00                	push   $0x0
  8017f8:	6a 00                	push   $0x0
  8017fa:	6a 00                	push   $0x0
  8017fc:	6a 00                	push   $0x0
  8017fe:	6a 00                	push   $0x0
  801800:	6a 0e                	push   $0xe
  801802:	e8 9b fe ff ff       	call   8016a2 <syscall>
  801807:	83 c4 18             	add    $0x18,%esp
}
  80180a:	c9                   	leave  
  80180b:	c3                   	ret    

0080180c <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80180c:	55                   	push   %ebp
  80180d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80180f:	6a 00                	push   $0x0
  801811:	6a 00                	push   $0x0
  801813:	6a 00                	push   $0x0
  801815:	6a 00                	push   $0x0
  801817:	6a 00                	push   $0x0
  801819:	6a 0f                	push   $0xf
  80181b:	e8 82 fe ff ff       	call   8016a2 <syscall>
  801820:	83 c4 18             	add    $0x18,%esp
}
  801823:	c9                   	leave  
  801824:	c3                   	ret    

00801825 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801825:	55                   	push   %ebp
  801826:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801828:	6a 00                	push   $0x0
  80182a:	6a 00                	push   $0x0
  80182c:	6a 00                	push   $0x0
  80182e:	6a 00                	push   $0x0
  801830:	ff 75 08             	pushl  0x8(%ebp)
  801833:	6a 10                	push   $0x10
  801835:	e8 68 fe ff ff       	call   8016a2 <syscall>
  80183a:	83 c4 18             	add    $0x18,%esp
}
  80183d:	c9                   	leave  
  80183e:	c3                   	ret    

0080183f <sys_scarce_memory>:

void sys_scarce_memory()
{
  80183f:	55                   	push   %ebp
  801840:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801842:	6a 00                	push   $0x0
  801844:	6a 00                	push   $0x0
  801846:	6a 00                	push   $0x0
  801848:	6a 00                	push   $0x0
  80184a:	6a 00                	push   $0x0
  80184c:	6a 11                	push   $0x11
  80184e:	e8 4f fe ff ff       	call   8016a2 <syscall>
  801853:	83 c4 18             	add    $0x18,%esp
}
  801856:	90                   	nop
  801857:	c9                   	leave  
  801858:	c3                   	ret    

00801859 <sys_cputc>:

void
sys_cputc(const char c)
{
  801859:	55                   	push   %ebp
  80185a:	89 e5                	mov    %esp,%ebp
  80185c:	83 ec 04             	sub    $0x4,%esp
  80185f:	8b 45 08             	mov    0x8(%ebp),%eax
  801862:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801865:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801869:	6a 00                	push   $0x0
  80186b:	6a 00                	push   $0x0
  80186d:	6a 00                	push   $0x0
  80186f:	6a 00                	push   $0x0
  801871:	50                   	push   %eax
  801872:	6a 01                	push   $0x1
  801874:	e8 29 fe ff ff       	call   8016a2 <syscall>
  801879:	83 c4 18             	add    $0x18,%esp
}
  80187c:	90                   	nop
  80187d:	c9                   	leave  
  80187e:	c3                   	ret    

0080187f <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80187f:	55                   	push   %ebp
  801880:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801882:	6a 00                	push   $0x0
  801884:	6a 00                	push   $0x0
  801886:	6a 00                	push   $0x0
  801888:	6a 00                	push   $0x0
  80188a:	6a 00                	push   $0x0
  80188c:	6a 14                	push   $0x14
  80188e:	e8 0f fe ff ff       	call   8016a2 <syscall>
  801893:	83 c4 18             	add    $0x18,%esp
}
  801896:	90                   	nop
  801897:	c9                   	leave  
  801898:	c3                   	ret    

00801899 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801899:	55                   	push   %ebp
  80189a:	89 e5                	mov    %esp,%ebp
  80189c:	83 ec 04             	sub    $0x4,%esp
  80189f:	8b 45 10             	mov    0x10(%ebp),%eax
  8018a2:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8018a5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8018a8:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8018ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8018af:	6a 00                	push   $0x0
  8018b1:	51                   	push   %ecx
  8018b2:	52                   	push   %edx
  8018b3:	ff 75 0c             	pushl  0xc(%ebp)
  8018b6:	50                   	push   %eax
  8018b7:	6a 15                	push   $0x15
  8018b9:	e8 e4 fd ff ff       	call   8016a2 <syscall>
  8018be:	83 c4 18             	add    $0x18,%esp
}
  8018c1:	c9                   	leave  
  8018c2:	c3                   	ret    

008018c3 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8018c3:	55                   	push   %ebp
  8018c4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8018c6:	8b 55 10             	mov    0x10(%ebp),%edx
  8018c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018cc:	6a 00                	push   $0x0
  8018ce:	6a 00                	push   $0x0
  8018d0:	52                   	push   %edx
  8018d1:	50                   	push   %eax
  8018d2:	ff 75 08             	pushl  0x8(%ebp)
  8018d5:	6a 16                	push   $0x16
  8018d7:	e8 c6 fd ff ff       	call   8016a2 <syscall>
  8018dc:	83 c4 18             	add    $0x18,%esp
}
  8018df:	c9                   	leave  
  8018e0:	c3                   	ret    

008018e1 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8018e1:	55                   	push   %ebp
  8018e2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8018e4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ea:	6a 00                	push   $0x0
  8018ec:	6a 00                	push   $0x0
  8018ee:	6a 00                	push   $0x0
  8018f0:	52                   	push   %edx
  8018f1:	50                   	push   %eax
  8018f2:	6a 17                	push   $0x17
  8018f4:	e8 a9 fd ff ff       	call   8016a2 <syscall>
  8018f9:	83 c4 18             	add    $0x18,%esp
}
  8018fc:	c9                   	leave  
  8018fd:	c3                   	ret    

008018fe <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8018fe:	55                   	push   %ebp
  8018ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801901:	8b 55 0c             	mov    0xc(%ebp),%edx
  801904:	8b 45 08             	mov    0x8(%ebp),%eax
  801907:	6a 00                	push   $0x0
  801909:	6a 00                	push   $0x0
  80190b:	6a 00                	push   $0x0
  80190d:	52                   	push   %edx
  80190e:	50                   	push   %eax
  80190f:	6a 18                	push   $0x18
  801911:	e8 8c fd ff ff       	call   8016a2 <syscall>
  801916:	83 c4 18             	add    $0x18,%esp
}
  801919:	c9                   	leave  
  80191a:	c3                   	ret    

0080191b <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80191b:	55                   	push   %ebp
  80191c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80191e:	8b 45 08             	mov    0x8(%ebp),%eax
  801921:	6a 00                	push   $0x0
  801923:	ff 75 14             	pushl  0x14(%ebp)
  801926:	ff 75 10             	pushl  0x10(%ebp)
  801929:	ff 75 0c             	pushl  0xc(%ebp)
  80192c:	50                   	push   %eax
  80192d:	6a 19                	push   $0x19
  80192f:	e8 6e fd ff ff       	call   8016a2 <syscall>
  801934:	83 c4 18             	add    $0x18,%esp
}
  801937:	c9                   	leave  
  801938:	c3                   	ret    

00801939 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801939:	55                   	push   %ebp
  80193a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80193c:	8b 45 08             	mov    0x8(%ebp),%eax
  80193f:	6a 00                	push   $0x0
  801941:	6a 00                	push   $0x0
  801943:	6a 00                	push   $0x0
  801945:	6a 00                	push   $0x0
  801947:	50                   	push   %eax
  801948:	6a 1a                	push   $0x1a
  80194a:	e8 53 fd ff ff       	call   8016a2 <syscall>
  80194f:	83 c4 18             	add    $0x18,%esp
}
  801952:	90                   	nop
  801953:	c9                   	leave  
  801954:	c3                   	ret    

00801955 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801955:	55                   	push   %ebp
  801956:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801958:	8b 45 08             	mov    0x8(%ebp),%eax
  80195b:	6a 00                	push   $0x0
  80195d:	6a 00                	push   $0x0
  80195f:	6a 00                	push   $0x0
  801961:	6a 00                	push   $0x0
  801963:	50                   	push   %eax
  801964:	6a 1b                	push   $0x1b
  801966:	e8 37 fd ff ff       	call   8016a2 <syscall>
  80196b:	83 c4 18             	add    $0x18,%esp
}
  80196e:	c9                   	leave  
  80196f:	c3                   	ret    

00801970 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801970:	55                   	push   %ebp
  801971:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801973:	6a 00                	push   $0x0
  801975:	6a 00                	push   $0x0
  801977:	6a 00                	push   $0x0
  801979:	6a 00                	push   $0x0
  80197b:	6a 00                	push   $0x0
  80197d:	6a 05                	push   $0x5
  80197f:	e8 1e fd ff ff       	call   8016a2 <syscall>
  801984:	83 c4 18             	add    $0x18,%esp
}
  801987:	c9                   	leave  
  801988:	c3                   	ret    

00801989 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801989:	55                   	push   %ebp
  80198a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80198c:	6a 00                	push   $0x0
  80198e:	6a 00                	push   $0x0
  801990:	6a 00                	push   $0x0
  801992:	6a 00                	push   $0x0
  801994:	6a 00                	push   $0x0
  801996:	6a 06                	push   $0x6
  801998:	e8 05 fd ff ff       	call   8016a2 <syscall>
  80199d:	83 c4 18             	add    $0x18,%esp
}
  8019a0:	c9                   	leave  
  8019a1:	c3                   	ret    

008019a2 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8019a2:	55                   	push   %ebp
  8019a3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8019a5:	6a 00                	push   $0x0
  8019a7:	6a 00                	push   $0x0
  8019a9:	6a 00                	push   $0x0
  8019ab:	6a 00                	push   $0x0
  8019ad:	6a 00                	push   $0x0
  8019af:	6a 07                	push   $0x7
  8019b1:	e8 ec fc ff ff       	call   8016a2 <syscall>
  8019b6:	83 c4 18             	add    $0x18,%esp
}
  8019b9:	c9                   	leave  
  8019ba:	c3                   	ret    

008019bb <sys_exit_env>:


void sys_exit_env(void)
{
  8019bb:	55                   	push   %ebp
  8019bc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8019be:	6a 00                	push   $0x0
  8019c0:	6a 00                	push   $0x0
  8019c2:	6a 00                	push   $0x0
  8019c4:	6a 00                	push   $0x0
  8019c6:	6a 00                	push   $0x0
  8019c8:	6a 1c                	push   $0x1c
  8019ca:	e8 d3 fc ff ff       	call   8016a2 <syscall>
  8019cf:	83 c4 18             	add    $0x18,%esp
}
  8019d2:	90                   	nop
  8019d3:	c9                   	leave  
  8019d4:	c3                   	ret    

008019d5 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8019d5:	55                   	push   %ebp
  8019d6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8019d8:	6a 00                	push   $0x0
  8019da:	6a 00                	push   $0x0
  8019dc:	ff 75 10             	pushl  0x10(%ebp)
  8019df:	ff 75 0c             	pushl  0xc(%ebp)
  8019e2:	ff 75 08             	pushl  0x8(%ebp)
  8019e5:	6a 13                	push   $0x13
  8019e7:	e8 b6 fc ff ff       	call   8016a2 <syscall>
  8019ec:	83 c4 18             	add    $0x18,%esp
	return ;
  8019ef:	90                   	nop
}
  8019f0:	c9                   	leave  
  8019f1:	c3                   	ret    

008019f2 <sys_rcr2>:
uint32 sys_rcr2()
{
  8019f2:	55                   	push   %ebp
  8019f3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8019f5:	6a 00                	push   $0x0
  8019f7:	6a 00                	push   $0x0
  8019f9:	6a 00                	push   $0x0
  8019fb:	6a 00                	push   $0x0
  8019fd:	6a 00                	push   $0x0
  8019ff:	6a 1e                	push   $0x1e
  801a01:	e8 9c fc ff ff       	call   8016a2 <syscall>
  801a06:	83 c4 18             	add    $0x18,%esp
}
  801a09:	c9                   	leave  
  801a0a:	c3                   	ret    

00801a0b <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a0b:	55                   	push   %ebp
  801a0c:	89 e5                	mov    %esp,%ebp
  801a0e:	83 ec 04             	sub    $0x4,%esp
  801a11:	8b 45 08             	mov    0x8(%ebp),%eax
  801a14:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a17:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a1b:	6a 00                	push   $0x0
  801a1d:	6a 00                	push   $0x0
  801a1f:	6a 00                	push   $0x0
  801a21:	6a 00                	push   $0x0
  801a23:	50                   	push   %eax
  801a24:	6a 1f                	push   $0x1f
  801a26:	e8 77 fc ff ff       	call   8016a2 <syscall>
  801a2b:	83 c4 18             	add    $0x18,%esp
	return ;
  801a2e:	90                   	nop
}
  801a2f:	c9                   	leave  
  801a30:	c3                   	ret    

00801a31 <rsttst>:
void rsttst()
{
  801a31:	55                   	push   %ebp
  801a32:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a34:	6a 00                	push   $0x0
  801a36:	6a 00                	push   $0x0
  801a38:	6a 00                	push   $0x0
  801a3a:	6a 00                	push   $0x0
  801a3c:	6a 00                	push   $0x0
  801a3e:	6a 21                	push   $0x21
  801a40:	e8 5d fc ff ff       	call   8016a2 <syscall>
  801a45:	83 c4 18             	add    $0x18,%esp
	return ;
  801a48:	90                   	nop
}
  801a49:	c9                   	leave  
  801a4a:	c3                   	ret    

00801a4b <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801a4b:	55                   	push   %ebp
  801a4c:	89 e5                	mov    %esp,%ebp
  801a4e:	83 ec 04             	sub    $0x4,%esp
  801a51:	8b 45 14             	mov    0x14(%ebp),%eax
  801a54:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801a57:	8b 55 18             	mov    0x18(%ebp),%edx
  801a5a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801a5e:	52                   	push   %edx
  801a5f:	50                   	push   %eax
  801a60:	ff 75 10             	pushl  0x10(%ebp)
  801a63:	ff 75 0c             	pushl  0xc(%ebp)
  801a66:	ff 75 08             	pushl  0x8(%ebp)
  801a69:	6a 20                	push   $0x20
  801a6b:	e8 32 fc ff ff       	call   8016a2 <syscall>
  801a70:	83 c4 18             	add    $0x18,%esp
	return ;
  801a73:	90                   	nop
}
  801a74:	c9                   	leave  
  801a75:	c3                   	ret    

00801a76 <chktst>:
void chktst(uint32 n)
{
  801a76:	55                   	push   %ebp
  801a77:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801a79:	6a 00                	push   $0x0
  801a7b:	6a 00                	push   $0x0
  801a7d:	6a 00                	push   $0x0
  801a7f:	6a 00                	push   $0x0
  801a81:	ff 75 08             	pushl  0x8(%ebp)
  801a84:	6a 22                	push   $0x22
  801a86:	e8 17 fc ff ff       	call   8016a2 <syscall>
  801a8b:	83 c4 18             	add    $0x18,%esp
	return ;
  801a8e:	90                   	nop
}
  801a8f:	c9                   	leave  
  801a90:	c3                   	ret    

00801a91 <inctst>:

void inctst()
{
  801a91:	55                   	push   %ebp
  801a92:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801a94:	6a 00                	push   $0x0
  801a96:	6a 00                	push   $0x0
  801a98:	6a 00                	push   $0x0
  801a9a:	6a 00                	push   $0x0
  801a9c:	6a 00                	push   $0x0
  801a9e:	6a 23                	push   $0x23
  801aa0:	e8 fd fb ff ff       	call   8016a2 <syscall>
  801aa5:	83 c4 18             	add    $0x18,%esp
	return ;
  801aa8:	90                   	nop
}
  801aa9:	c9                   	leave  
  801aaa:	c3                   	ret    

00801aab <gettst>:
uint32 gettst()
{
  801aab:	55                   	push   %ebp
  801aac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801aae:	6a 00                	push   $0x0
  801ab0:	6a 00                	push   $0x0
  801ab2:	6a 00                	push   $0x0
  801ab4:	6a 00                	push   $0x0
  801ab6:	6a 00                	push   $0x0
  801ab8:	6a 24                	push   $0x24
  801aba:	e8 e3 fb ff ff       	call   8016a2 <syscall>
  801abf:	83 c4 18             	add    $0x18,%esp
}
  801ac2:	c9                   	leave  
  801ac3:	c3                   	ret    

00801ac4 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801ac4:	55                   	push   %ebp
  801ac5:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801ac7:	6a 00                	push   $0x0
  801ac9:	6a 00                	push   $0x0
  801acb:	6a 00                	push   $0x0
  801acd:	6a 00                	push   $0x0
  801acf:	6a 00                	push   $0x0
  801ad1:	6a 25                	push   $0x25
  801ad3:	e8 ca fb ff ff       	call   8016a2 <syscall>
  801ad8:	83 c4 18             	add    $0x18,%esp
  801adb:	a3 64 f0 80 00       	mov    %eax,0x80f064
	return uheapPlaceStrategy ;
  801ae0:	a1 64 f0 80 00       	mov    0x80f064,%eax
}
  801ae5:	c9                   	leave  
  801ae6:	c3                   	ret    

00801ae7 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801ae7:	55                   	push   %ebp
  801ae8:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801aea:	8b 45 08             	mov    0x8(%ebp),%eax
  801aed:	a3 64 f0 80 00       	mov    %eax,0x80f064
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801af2:	6a 00                	push   $0x0
  801af4:	6a 00                	push   $0x0
  801af6:	6a 00                	push   $0x0
  801af8:	6a 00                	push   $0x0
  801afa:	ff 75 08             	pushl  0x8(%ebp)
  801afd:	6a 26                	push   $0x26
  801aff:	e8 9e fb ff ff       	call   8016a2 <syscall>
  801b04:	83 c4 18             	add    $0x18,%esp
	return ;
  801b07:	90                   	nop
}
  801b08:	c9                   	leave  
  801b09:	c3                   	ret    

00801b0a <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b0a:	55                   	push   %ebp
  801b0b:	89 e5                	mov    %esp,%ebp
  801b0d:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b0e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b11:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b14:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b17:	8b 45 08             	mov    0x8(%ebp),%eax
  801b1a:	6a 00                	push   $0x0
  801b1c:	53                   	push   %ebx
  801b1d:	51                   	push   %ecx
  801b1e:	52                   	push   %edx
  801b1f:	50                   	push   %eax
  801b20:	6a 27                	push   $0x27
  801b22:	e8 7b fb ff ff       	call   8016a2 <syscall>
  801b27:	83 c4 18             	add    $0x18,%esp
}
  801b2a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b2d:	c9                   	leave  
  801b2e:	c3                   	ret    

00801b2f <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b2f:	55                   	push   %ebp
  801b30:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b32:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b35:	8b 45 08             	mov    0x8(%ebp),%eax
  801b38:	6a 00                	push   $0x0
  801b3a:	6a 00                	push   $0x0
  801b3c:	6a 00                	push   $0x0
  801b3e:	52                   	push   %edx
  801b3f:	50                   	push   %eax
  801b40:	6a 28                	push   $0x28
  801b42:	e8 5b fb ff ff       	call   8016a2 <syscall>
  801b47:	83 c4 18             	add    $0x18,%esp
}
  801b4a:	c9                   	leave  
  801b4b:	c3                   	ret    

00801b4c <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801b4c:	55                   	push   %ebp
  801b4d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801b4f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b52:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b55:	8b 45 08             	mov    0x8(%ebp),%eax
  801b58:	6a 00                	push   $0x0
  801b5a:	51                   	push   %ecx
  801b5b:	ff 75 10             	pushl  0x10(%ebp)
  801b5e:	52                   	push   %edx
  801b5f:	50                   	push   %eax
  801b60:	6a 29                	push   $0x29
  801b62:	e8 3b fb ff ff       	call   8016a2 <syscall>
  801b67:	83 c4 18             	add    $0x18,%esp
}
  801b6a:	c9                   	leave  
  801b6b:	c3                   	ret    

00801b6c <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801b6c:	55                   	push   %ebp
  801b6d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801b6f:	6a 00                	push   $0x0
  801b71:	6a 00                	push   $0x0
  801b73:	ff 75 10             	pushl  0x10(%ebp)
  801b76:	ff 75 0c             	pushl  0xc(%ebp)
  801b79:	ff 75 08             	pushl  0x8(%ebp)
  801b7c:	6a 12                	push   $0x12
  801b7e:	e8 1f fb ff ff       	call   8016a2 <syscall>
  801b83:	83 c4 18             	add    $0x18,%esp
	return ;
  801b86:	90                   	nop
}
  801b87:	c9                   	leave  
  801b88:	c3                   	ret    

00801b89 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801b89:	55                   	push   %ebp
  801b8a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801b8c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b8f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b92:	6a 00                	push   $0x0
  801b94:	6a 00                	push   $0x0
  801b96:	6a 00                	push   $0x0
  801b98:	52                   	push   %edx
  801b99:	50                   	push   %eax
  801b9a:	6a 2a                	push   $0x2a
  801b9c:	e8 01 fb ff ff       	call   8016a2 <syscall>
  801ba1:	83 c4 18             	add    $0x18,%esp
	return;
  801ba4:	90                   	nop
}
  801ba5:	c9                   	leave  
  801ba6:	c3                   	ret    

00801ba7 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801ba7:	55                   	push   %ebp
  801ba8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801baa:	6a 00                	push   $0x0
  801bac:	6a 00                	push   $0x0
  801bae:	6a 00                	push   $0x0
  801bb0:	6a 00                	push   $0x0
  801bb2:	6a 00                	push   $0x0
  801bb4:	6a 2b                	push   $0x2b
  801bb6:	e8 e7 fa ff ff       	call   8016a2 <syscall>
  801bbb:	83 c4 18             	add    $0x18,%esp
}
  801bbe:	c9                   	leave  
  801bbf:	c3                   	ret    

00801bc0 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801bc0:	55                   	push   %ebp
  801bc1:	89 e5                	mov    %esp,%ebp
  801bc3:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801bc6:	83 ec 04             	sub    $0x4,%esp
  801bc9:	68 08 28 80 00       	push   $0x802808
  801bce:	68 0a 01 00 00       	push   $0x10a
  801bd3:	68 18 28 80 00       	push   $0x802818
  801bd8:	e8 12 e9 ff ff       	call   8004ef <_panic>

00801bdd <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801bdd:	55                   	push   %ebp
  801bde:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801be0:	6a 00                	push   $0x0
  801be2:	6a 00                	push   $0x0
  801be4:	6a 00                	push   $0x0
  801be6:	ff 75 0c             	pushl  0xc(%ebp)
  801be9:	ff 75 08             	pushl  0x8(%ebp)
  801bec:	6a 33                	push   $0x33
  801bee:	e8 af fa ff ff       	call   8016a2 <syscall>
  801bf3:	83 c4 18             	add    $0x18,%esp
	return;
  801bf6:	90                   	nop
}
  801bf7:	c9                   	leave  
  801bf8:	c3                   	ret    

00801bf9 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801bf9:	55                   	push   %ebp
  801bfa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801bfc:	6a 00                	push   $0x0
  801bfe:	6a 00                	push   $0x0
  801c00:	6a 00                	push   $0x0
  801c02:	ff 75 0c             	pushl  0xc(%ebp)
  801c05:	ff 75 08             	pushl  0x8(%ebp)
  801c08:	6a 34                	push   $0x34
  801c0a:	e8 93 fa ff ff       	call   8016a2 <syscall>
  801c0f:	83 c4 18             	add    $0x18,%esp
	return ;
  801c12:	90                   	nop
}
  801c13:	c9                   	leave  
  801c14:	c3                   	ret    
  801c15:	66 90                	xchg   %ax,%ax
  801c17:	90                   	nop

00801c18 <__udivdi3>:
  801c18:	55                   	push   %ebp
  801c19:	57                   	push   %edi
  801c1a:	56                   	push   %esi
  801c1b:	53                   	push   %ebx
  801c1c:	83 ec 1c             	sub    $0x1c,%esp
  801c1f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801c23:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801c27:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801c2b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801c2f:	89 ca                	mov    %ecx,%edx
  801c31:	89 f8                	mov    %edi,%eax
  801c33:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801c37:	85 f6                	test   %esi,%esi
  801c39:	75 2d                	jne    801c68 <__udivdi3+0x50>
  801c3b:	39 cf                	cmp    %ecx,%edi
  801c3d:	77 65                	ja     801ca4 <__udivdi3+0x8c>
  801c3f:	89 fd                	mov    %edi,%ebp
  801c41:	85 ff                	test   %edi,%edi
  801c43:	75 0b                	jne    801c50 <__udivdi3+0x38>
  801c45:	b8 01 00 00 00       	mov    $0x1,%eax
  801c4a:	31 d2                	xor    %edx,%edx
  801c4c:	f7 f7                	div    %edi
  801c4e:	89 c5                	mov    %eax,%ebp
  801c50:	31 d2                	xor    %edx,%edx
  801c52:	89 c8                	mov    %ecx,%eax
  801c54:	f7 f5                	div    %ebp
  801c56:	89 c1                	mov    %eax,%ecx
  801c58:	89 d8                	mov    %ebx,%eax
  801c5a:	f7 f5                	div    %ebp
  801c5c:	89 cf                	mov    %ecx,%edi
  801c5e:	89 fa                	mov    %edi,%edx
  801c60:	83 c4 1c             	add    $0x1c,%esp
  801c63:	5b                   	pop    %ebx
  801c64:	5e                   	pop    %esi
  801c65:	5f                   	pop    %edi
  801c66:	5d                   	pop    %ebp
  801c67:	c3                   	ret    
  801c68:	39 ce                	cmp    %ecx,%esi
  801c6a:	77 28                	ja     801c94 <__udivdi3+0x7c>
  801c6c:	0f bd fe             	bsr    %esi,%edi
  801c6f:	83 f7 1f             	xor    $0x1f,%edi
  801c72:	75 40                	jne    801cb4 <__udivdi3+0x9c>
  801c74:	39 ce                	cmp    %ecx,%esi
  801c76:	72 0a                	jb     801c82 <__udivdi3+0x6a>
  801c78:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801c7c:	0f 87 9e 00 00 00    	ja     801d20 <__udivdi3+0x108>
  801c82:	b8 01 00 00 00       	mov    $0x1,%eax
  801c87:	89 fa                	mov    %edi,%edx
  801c89:	83 c4 1c             	add    $0x1c,%esp
  801c8c:	5b                   	pop    %ebx
  801c8d:	5e                   	pop    %esi
  801c8e:	5f                   	pop    %edi
  801c8f:	5d                   	pop    %ebp
  801c90:	c3                   	ret    
  801c91:	8d 76 00             	lea    0x0(%esi),%esi
  801c94:	31 ff                	xor    %edi,%edi
  801c96:	31 c0                	xor    %eax,%eax
  801c98:	89 fa                	mov    %edi,%edx
  801c9a:	83 c4 1c             	add    $0x1c,%esp
  801c9d:	5b                   	pop    %ebx
  801c9e:	5e                   	pop    %esi
  801c9f:	5f                   	pop    %edi
  801ca0:	5d                   	pop    %ebp
  801ca1:	c3                   	ret    
  801ca2:	66 90                	xchg   %ax,%ax
  801ca4:	89 d8                	mov    %ebx,%eax
  801ca6:	f7 f7                	div    %edi
  801ca8:	31 ff                	xor    %edi,%edi
  801caa:	89 fa                	mov    %edi,%edx
  801cac:	83 c4 1c             	add    $0x1c,%esp
  801caf:	5b                   	pop    %ebx
  801cb0:	5e                   	pop    %esi
  801cb1:	5f                   	pop    %edi
  801cb2:	5d                   	pop    %ebp
  801cb3:	c3                   	ret    
  801cb4:	bd 20 00 00 00       	mov    $0x20,%ebp
  801cb9:	89 eb                	mov    %ebp,%ebx
  801cbb:	29 fb                	sub    %edi,%ebx
  801cbd:	89 f9                	mov    %edi,%ecx
  801cbf:	d3 e6                	shl    %cl,%esi
  801cc1:	89 c5                	mov    %eax,%ebp
  801cc3:	88 d9                	mov    %bl,%cl
  801cc5:	d3 ed                	shr    %cl,%ebp
  801cc7:	89 e9                	mov    %ebp,%ecx
  801cc9:	09 f1                	or     %esi,%ecx
  801ccb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801ccf:	89 f9                	mov    %edi,%ecx
  801cd1:	d3 e0                	shl    %cl,%eax
  801cd3:	89 c5                	mov    %eax,%ebp
  801cd5:	89 d6                	mov    %edx,%esi
  801cd7:	88 d9                	mov    %bl,%cl
  801cd9:	d3 ee                	shr    %cl,%esi
  801cdb:	89 f9                	mov    %edi,%ecx
  801cdd:	d3 e2                	shl    %cl,%edx
  801cdf:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ce3:	88 d9                	mov    %bl,%cl
  801ce5:	d3 e8                	shr    %cl,%eax
  801ce7:	09 c2                	or     %eax,%edx
  801ce9:	89 d0                	mov    %edx,%eax
  801ceb:	89 f2                	mov    %esi,%edx
  801ced:	f7 74 24 0c          	divl   0xc(%esp)
  801cf1:	89 d6                	mov    %edx,%esi
  801cf3:	89 c3                	mov    %eax,%ebx
  801cf5:	f7 e5                	mul    %ebp
  801cf7:	39 d6                	cmp    %edx,%esi
  801cf9:	72 19                	jb     801d14 <__udivdi3+0xfc>
  801cfb:	74 0b                	je     801d08 <__udivdi3+0xf0>
  801cfd:	89 d8                	mov    %ebx,%eax
  801cff:	31 ff                	xor    %edi,%edi
  801d01:	e9 58 ff ff ff       	jmp    801c5e <__udivdi3+0x46>
  801d06:	66 90                	xchg   %ax,%ax
  801d08:	8b 54 24 08          	mov    0x8(%esp),%edx
  801d0c:	89 f9                	mov    %edi,%ecx
  801d0e:	d3 e2                	shl    %cl,%edx
  801d10:	39 c2                	cmp    %eax,%edx
  801d12:	73 e9                	jae    801cfd <__udivdi3+0xe5>
  801d14:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801d17:	31 ff                	xor    %edi,%edi
  801d19:	e9 40 ff ff ff       	jmp    801c5e <__udivdi3+0x46>
  801d1e:	66 90                	xchg   %ax,%ax
  801d20:	31 c0                	xor    %eax,%eax
  801d22:	e9 37 ff ff ff       	jmp    801c5e <__udivdi3+0x46>
  801d27:	90                   	nop

00801d28 <__umoddi3>:
  801d28:	55                   	push   %ebp
  801d29:	57                   	push   %edi
  801d2a:	56                   	push   %esi
  801d2b:	53                   	push   %ebx
  801d2c:	83 ec 1c             	sub    $0x1c,%esp
  801d2f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801d33:	8b 74 24 34          	mov    0x34(%esp),%esi
  801d37:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d3b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801d3f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801d43:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801d47:	89 f3                	mov    %esi,%ebx
  801d49:	89 fa                	mov    %edi,%edx
  801d4b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801d4f:	89 34 24             	mov    %esi,(%esp)
  801d52:	85 c0                	test   %eax,%eax
  801d54:	75 1a                	jne    801d70 <__umoddi3+0x48>
  801d56:	39 f7                	cmp    %esi,%edi
  801d58:	0f 86 a2 00 00 00    	jbe    801e00 <__umoddi3+0xd8>
  801d5e:	89 c8                	mov    %ecx,%eax
  801d60:	89 f2                	mov    %esi,%edx
  801d62:	f7 f7                	div    %edi
  801d64:	89 d0                	mov    %edx,%eax
  801d66:	31 d2                	xor    %edx,%edx
  801d68:	83 c4 1c             	add    $0x1c,%esp
  801d6b:	5b                   	pop    %ebx
  801d6c:	5e                   	pop    %esi
  801d6d:	5f                   	pop    %edi
  801d6e:	5d                   	pop    %ebp
  801d6f:	c3                   	ret    
  801d70:	39 f0                	cmp    %esi,%eax
  801d72:	0f 87 ac 00 00 00    	ja     801e24 <__umoddi3+0xfc>
  801d78:	0f bd e8             	bsr    %eax,%ebp
  801d7b:	83 f5 1f             	xor    $0x1f,%ebp
  801d7e:	0f 84 ac 00 00 00    	je     801e30 <__umoddi3+0x108>
  801d84:	bf 20 00 00 00       	mov    $0x20,%edi
  801d89:	29 ef                	sub    %ebp,%edi
  801d8b:	89 fe                	mov    %edi,%esi
  801d8d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801d91:	89 e9                	mov    %ebp,%ecx
  801d93:	d3 e0                	shl    %cl,%eax
  801d95:	89 d7                	mov    %edx,%edi
  801d97:	89 f1                	mov    %esi,%ecx
  801d99:	d3 ef                	shr    %cl,%edi
  801d9b:	09 c7                	or     %eax,%edi
  801d9d:	89 e9                	mov    %ebp,%ecx
  801d9f:	d3 e2                	shl    %cl,%edx
  801da1:	89 14 24             	mov    %edx,(%esp)
  801da4:	89 d8                	mov    %ebx,%eax
  801da6:	d3 e0                	shl    %cl,%eax
  801da8:	89 c2                	mov    %eax,%edx
  801daa:	8b 44 24 08          	mov    0x8(%esp),%eax
  801dae:	d3 e0                	shl    %cl,%eax
  801db0:	89 44 24 04          	mov    %eax,0x4(%esp)
  801db4:	8b 44 24 08          	mov    0x8(%esp),%eax
  801db8:	89 f1                	mov    %esi,%ecx
  801dba:	d3 e8                	shr    %cl,%eax
  801dbc:	09 d0                	or     %edx,%eax
  801dbe:	d3 eb                	shr    %cl,%ebx
  801dc0:	89 da                	mov    %ebx,%edx
  801dc2:	f7 f7                	div    %edi
  801dc4:	89 d3                	mov    %edx,%ebx
  801dc6:	f7 24 24             	mull   (%esp)
  801dc9:	89 c6                	mov    %eax,%esi
  801dcb:	89 d1                	mov    %edx,%ecx
  801dcd:	39 d3                	cmp    %edx,%ebx
  801dcf:	0f 82 87 00 00 00    	jb     801e5c <__umoddi3+0x134>
  801dd5:	0f 84 91 00 00 00    	je     801e6c <__umoddi3+0x144>
  801ddb:	8b 54 24 04          	mov    0x4(%esp),%edx
  801ddf:	29 f2                	sub    %esi,%edx
  801de1:	19 cb                	sbb    %ecx,%ebx
  801de3:	89 d8                	mov    %ebx,%eax
  801de5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801de9:	d3 e0                	shl    %cl,%eax
  801deb:	89 e9                	mov    %ebp,%ecx
  801ded:	d3 ea                	shr    %cl,%edx
  801def:	09 d0                	or     %edx,%eax
  801df1:	89 e9                	mov    %ebp,%ecx
  801df3:	d3 eb                	shr    %cl,%ebx
  801df5:	89 da                	mov    %ebx,%edx
  801df7:	83 c4 1c             	add    $0x1c,%esp
  801dfa:	5b                   	pop    %ebx
  801dfb:	5e                   	pop    %esi
  801dfc:	5f                   	pop    %edi
  801dfd:	5d                   	pop    %ebp
  801dfe:	c3                   	ret    
  801dff:	90                   	nop
  801e00:	89 fd                	mov    %edi,%ebp
  801e02:	85 ff                	test   %edi,%edi
  801e04:	75 0b                	jne    801e11 <__umoddi3+0xe9>
  801e06:	b8 01 00 00 00       	mov    $0x1,%eax
  801e0b:	31 d2                	xor    %edx,%edx
  801e0d:	f7 f7                	div    %edi
  801e0f:	89 c5                	mov    %eax,%ebp
  801e11:	89 f0                	mov    %esi,%eax
  801e13:	31 d2                	xor    %edx,%edx
  801e15:	f7 f5                	div    %ebp
  801e17:	89 c8                	mov    %ecx,%eax
  801e19:	f7 f5                	div    %ebp
  801e1b:	89 d0                	mov    %edx,%eax
  801e1d:	e9 44 ff ff ff       	jmp    801d66 <__umoddi3+0x3e>
  801e22:	66 90                	xchg   %ax,%ax
  801e24:	89 c8                	mov    %ecx,%eax
  801e26:	89 f2                	mov    %esi,%edx
  801e28:	83 c4 1c             	add    $0x1c,%esp
  801e2b:	5b                   	pop    %ebx
  801e2c:	5e                   	pop    %esi
  801e2d:	5f                   	pop    %edi
  801e2e:	5d                   	pop    %ebp
  801e2f:	c3                   	ret    
  801e30:	3b 04 24             	cmp    (%esp),%eax
  801e33:	72 06                	jb     801e3b <__umoddi3+0x113>
  801e35:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801e39:	77 0f                	ja     801e4a <__umoddi3+0x122>
  801e3b:	89 f2                	mov    %esi,%edx
  801e3d:	29 f9                	sub    %edi,%ecx
  801e3f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801e43:	89 14 24             	mov    %edx,(%esp)
  801e46:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e4a:	8b 44 24 04          	mov    0x4(%esp),%eax
  801e4e:	8b 14 24             	mov    (%esp),%edx
  801e51:	83 c4 1c             	add    $0x1c,%esp
  801e54:	5b                   	pop    %ebx
  801e55:	5e                   	pop    %esi
  801e56:	5f                   	pop    %edi
  801e57:	5d                   	pop    %ebp
  801e58:	c3                   	ret    
  801e59:	8d 76 00             	lea    0x0(%esi),%esi
  801e5c:	2b 04 24             	sub    (%esp),%eax
  801e5f:	19 fa                	sbb    %edi,%edx
  801e61:	89 d1                	mov    %edx,%ecx
  801e63:	89 c6                	mov    %eax,%esi
  801e65:	e9 71 ff ff ff       	jmp    801ddb <__umoddi3+0xb3>
  801e6a:	66 90                	xchg   %ax,%ax
  801e6c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801e70:	72 ea                	jb     801e5c <__umoddi3+0x134>
  801e72:	89 d9                	mov    %ebx,%ecx
  801e74:	e9 62 ff ff ff       	jmp    801ddb <__umoddi3+0xb3>
