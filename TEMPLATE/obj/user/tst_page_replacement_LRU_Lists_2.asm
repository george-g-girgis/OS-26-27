
obj/user/tst_page_replacement_LRU_Lists_2:     file format elf32-i386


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
  800031:	e8 bf 02 00 00       	call   8002f5 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
uint32 actual_active_list_init[7] = {0xeebfd000, 0x805000, 0x804000, 0x803000, 0x802000, 0x801000, 0x800000};
uint32 actual_second_list_init[5] = {0x80A000, 0x809000, 0x808000, 0x807000, 0x806000};
extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 68             	sub    $0x68,%esp
	printStats = 0;
  80003e:	c7 05 38 30 80 00 00 	movl   $0x0,0x803038
  800045:	00 00 00 
	int x = 0;
  800048:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)

	//("STEP 0: checking Initial WS entries ...\n");
	{
		int check = sys_check_LRU_lists(actual_active_list_init, actual_second_list_init, 7, 5);
  80004f:	6a 05                	push   $0x5
  800051:	6a 07                	push   $0x7
  800053:	68 24 30 80 00       	push   $0x803024
  800058:	68 08 30 80 00       	push   $0x803008
  80005d:	e8 2a 1b 00 00       	call   801b8c <sys_check_LRU_lists>
  800062:	83 c4 10             	add    $0x10,%esp
  800065:	89 45 e8             	mov    %eax,-0x18(%ebp)
		if(check == 0)
  800068:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80006c:	75 14                	jne    800082 <_main+0x4a>
			panic("INITIAL PAGE LRU LISTs entry checking failed! Review size of the LRU lists!!\n*****IF CORRECT, CHECK THE ISSUE WITH THE STAFF*****");
  80006e:	83 ec 04             	sub    $0x4,%esp
  800071:	68 00 1f 80 00       	push   $0x801f00
  800076:	6a 19                	push   $0x19
  800078:	68 84 1f 80 00       	push   $0x801f84
  80007d:	e8 ef 04 00 00       	call   800571 <_panic>
	}

	//Reading (Not Modified)
	char garbage1 = __arr__[PAGE_SIZE*11-1] ;
  800082:	a0 7f e0 80 00       	mov    0x80e07f,%al
  800087:	88 45 e7             	mov    %al,-0x19(%ebp)
	char garbage2 = __arr__[PAGE_SIZE*12-1] ;
  80008a:	a0 7f f0 80 00       	mov    0x80f07f,%al
  80008f:	88 45 e6             	mov    %al,-0x1a(%ebp)
	char garbage4,garbage5;

	//Writing (Modified)
	int i ;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  800092:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800099:	eb 4a                	jmp    8000e5 <_main+0xad>
	{
		__arr__[i] = -1 ;
  80009b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80009e:	05 80 30 80 00       	add    $0x803080,%eax
  8000a3:	c6 00 ff             	movb   $0xff,(%eax)
		/*2016: this BUGGY line is REMOVED el7! it overwrites the KERNEL CODE :( !!!*/
		//*__ptr__ = *__ptr2__ ;
		/*==========================================================================*/
		//always use pages at 0x803000 and 0x804000
		garbage4 = *__ptr__ + garbage5;
  8000a6:	a1 00 30 80 00       	mov    0x803000,%eax
  8000ab:	8a 00                	mov    (%eax),%al
  8000ad:	88 c2                	mov    %al,%dl
  8000af:	8a 45 f7             	mov    -0x9(%ebp),%al
  8000b2:	01 d0                	add    %edx,%eax
  8000b4:	88 45 e5             	mov    %al,-0x1b(%ebp)
		garbage5 = *__ptr2__ + garbage4;
  8000b7:	a1 04 30 80 00       	mov    0x803004,%eax
  8000bc:	8a 00                	mov    (%eax),%al
  8000be:	88 c2                	mov    %al,%dl
  8000c0:	8a 45 e5             	mov    -0x1b(%ebp),%al
  8000c3:	01 d0                	add    %edx,%eax
  8000c5:	88 45 f7             	mov    %al,-0x9(%ebp)
		__ptr__++ ; __ptr2__++ ;
  8000c8:	a1 00 30 80 00       	mov    0x803000,%eax
  8000cd:	40                   	inc    %eax
  8000ce:	a3 00 30 80 00       	mov    %eax,0x803000
  8000d3:	a1 04 30 80 00       	mov    0x803004,%eax
  8000d8:	40                   	inc    %eax
  8000d9:	a3 04 30 80 00       	mov    %eax,0x803004
	char garbage2 = __arr__[PAGE_SIZE*12-1] ;
	char garbage4,garbage5;

	//Writing (Modified)
	int i ;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  8000de:	81 45 f0 00 08 00 00 	addl   $0x800,-0x10(%ebp)
  8000e5:	81 7d f0 ff 9f 00 00 	cmpl   $0x9fff,-0x10(%ebp)
  8000ec:	7e ad                	jle    80009b <_main+0x63>
	//===================

	//("STEP 1: checking LRU LISTS after new page FAULTS...\n");
	uint32 actual_active_list[7] ;
	{
		actual_active_list[0] = 0x801000;
  8000ee:	c7 45 b4 00 10 80 00 	movl   $0x801000,-0x4c(%ebp)
		actual_active_list[1] = 0x800000;
  8000f5:	c7 45 b8 00 00 80 00 	movl   $0x800000,-0x48(%ebp)
		actual_active_list[2] = 0x80c000;
  8000fc:	c7 45 bc 00 c0 80 00 	movl   $0x80c000,-0x44(%ebp)
		actual_active_list[3] = 0xeebfd000;
  800103:	c7 45 c0 00 d0 bf ee 	movl   $0xeebfd000,-0x40(%ebp)
		actual_active_list[4] = 0x80b000;
  80010a:	c7 45 c4 00 b0 80 00 	movl   $0x80b000,-0x3c(%ebp)
		actual_active_list[5] = 0x804000;
  800111:	c7 45 c8 00 40 80 00 	movl   $0x804000,-0x38(%ebp)
		actual_active_list[6] = 0x803000;
  800118:	c7 45 cc 00 30 80 00 	movl   $0x803000,-0x34(%ebp)
	}
	uint32 actual_second_list[5] ;
	{
		actual_second_list[0] = 0x80a000 ;
  80011f:	c7 45 a0 00 a0 80 00 	movl   $0x80a000,-0x60(%ebp)
		actual_second_list[1] = 0x809000 ;
  800126:	c7 45 a4 00 90 80 00 	movl   $0x809000,-0x5c(%ebp)
		actual_second_list[2] = 0x808000 ;
  80012d:	c7 45 a8 00 80 80 00 	movl   $0x808000,-0x58(%ebp)
		actual_second_list[3] = 0x807000 ;
  800134:	c7 45 ac 00 70 80 00 	movl   $0x807000,-0x54(%ebp)
		actual_second_list[4] = 0x806000 ;
  80013b:	c7 45 b0 00 60 80 00 	movl   $0x806000,-0x50(%ebp)
	}

	bool is_correct = 1;
  800142:	c7 45 e0 01 00 00 00 	movl   $0x1,-0x20(%ebp)

	int check = sys_check_LRU_lists(actual_active_list, actual_second_list, 7, 5);
  800149:	6a 05                	push   $0x5
  80014b:	6a 07                	push   $0x7
  80014d:	8d 45 a0             	lea    -0x60(%ebp),%eax
  800150:	50                   	push   %eax
  800151:	8d 45 b4             	lea    -0x4c(%ebp),%eax
  800154:	50                   	push   %eax
  800155:	e8 32 1a 00 00       	call   801b8c <sys_check_LRU_lists>
  80015a:	83 c4 10             	add    $0x10,%esp
  80015d:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if(check == 0)
  800160:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800164:	75 1b                	jne    800181 <_main+0x149>
		{ is_correct = 0; panic("PAGE LRU Lists entry checking failed when new PAGE FAULTs occurred..!!\n"); }
  800166:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80016d:	83 ec 04             	sub    $0x4,%esp
  800170:	68 ac 1f 80 00       	push   $0x801fac
  800175:	6a 49                	push   $0x49
  800177:	68 84 1f 80 00       	push   $0x801f84
  80017c:	e8 f0 03 00 00       	call   800571 <_panic>

	//("STEP 2: Checking PAGE LRU LIST algorithm after faults due to ACCESS in the second chance list... \n");
	{
		uint32* secondlistVA = (uint32*)0x809000;
  800181:	c7 45 d8 00 90 80 00 	movl   $0x809000,-0x28(%ebp)
		x = x + *secondlistVA;
  800188:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80018b:	8b 10                	mov    (%eax),%edx
  80018d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800190:	01 d0                	add    %edx,%eax
  800192:	89 45 ec             	mov    %eax,-0x14(%ebp)
		secondlistVA = (uint32*)0x808000;
  800195:	c7 45 d8 00 80 80 00 	movl   $0x808000,-0x28(%ebp)
		x = x + *secondlistVA;
  80019c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80019f:	8b 10                	mov    (%eax),%edx
  8001a1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8001a4:	01 d0                	add    %edx,%eax
  8001a6:	89 45 ec             	mov    %eax,-0x14(%ebp)
		secondlistVA = (uint32*)0x807000;
  8001a9:	c7 45 d8 00 70 80 00 	movl   $0x807000,-0x28(%ebp)
		x = x + *secondlistVA;
  8001b0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001b3:	8b 10                	mov    (%eax),%edx
  8001b5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8001b8:	01 d0                	add    %edx,%eax
  8001ba:	89 45 ec             	mov    %eax,-0x14(%ebp)

		{
			actual_active_list[0] = 0x807000;
  8001bd:	c7 45 b4 00 70 80 00 	movl   $0x807000,-0x4c(%ebp)
			actual_active_list[1] = 0x808000;
  8001c4:	c7 45 b8 00 80 80 00 	movl   $0x808000,-0x48(%ebp)
			actual_active_list[2] = 0x809000;
  8001cb:	c7 45 bc 00 90 80 00 	movl   $0x809000,-0x44(%ebp)
			actual_active_list[3] = 0x801000;
  8001d2:	c7 45 c0 00 10 80 00 	movl   $0x801000,-0x40(%ebp)
			actual_active_list[4] = 0x800000;
  8001d9:	c7 45 c4 00 00 80 00 	movl   $0x800000,-0x3c(%ebp)
			actual_active_list[5] = 0x80c000;
  8001e0:	c7 45 c8 00 c0 80 00 	movl   $0x80c000,-0x38(%ebp)
			actual_active_list[6] = 0xeebfd000;
  8001e7:	c7 45 cc 00 d0 bf ee 	movl   $0xeebfd000,-0x34(%ebp)
		}
		{
			actual_second_list[0] = 0x80b000;
  8001ee:	c7 45 a0 00 b0 80 00 	movl   $0x80b000,-0x60(%ebp)
			actual_second_list[1] = 0x804000 ;
  8001f5:	c7 45 a4 00 40 80 00 	movl   $0x804000,-0x5c(%ebp)
			actual_second_list[2] = 0x803000 ;
  8001fc:	c7 45 a8 00 30 80 00 	movl   $0x803000,-0x58(%ebp)
			actual_second_list[3] = 0x80a000 ;
  800203:	c7 45 ac 00 a0 80 00 	movl   $0x80a000,-0x54(%ebp)
			actual_second_list[4] = 0x806000 ;
  80020a:	c7 45 b0 00 60 80 00 	movl   $0x806000,-0x50(%ebp)
		}

		int check = sys_check_LRU_lists(actual_active_list, actual_second_list, 7, 5);
  800211:	6a 05                	push   $0x5
  800213:	6a 07                	push   $0x7
  800215:	8d 45 a0             	lea    -0x60(%ebp),%eax
  800218:	50                   	push   %eax
  800219:	8d 45 b4             	lea    -0x4c(%ebp),%eax
  80021c:	50                   	push   %eax
  80021d:	e8 6a 19 00 00       	call   801b8c <sys_check_LRU_lists>
  800222:	83 c4 10             	add    $0x10,%esp
  800225:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(check == 0)
  800228:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80022c:	75 1b                	jne    800249 <_main+0x211>
			{ is_correct = 0; panic("PAGE LRU Lists entry checking failed when a new PAGE ACCESS from the SECOND LIST is occurred..!!\n"); }
  80022e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800235:	83 ec 04             	sub    $0x4,%esp
  800238:	68 f4 1f 80 00       	push   $0x801ff4
  80023d:	6a 67                	push   $0x67
  80023f:	68 84 1f 80 00       	push   $0x801f84
  800244:	e8 28 03 00 00       	call   800571 <_panic>
	}

	//("STEP 3: NEW FAULTS to test applying LRU algorithm on the second list by removing the LRU page... \n");
	{
		//Reading (Not Modified)
		char garbage3 = __arr__[PAGE_SIZE*13-1] ;
  800249:	a0 7f 00 81 00       	mov    0x81007f,%al
  80024e:	88 45 d3             	mov    %al,-0x2d(%ebp)
		{
			actual_active_list[0] = 0xeebfd000;
  800251:	c7 45 b4 00 d0 bf ee 	movl   $0xeebfd000,-0x4c(%ebp)
			actual_active_list[1] = 0x810000;
  800258:	c7 45 b8 00 00 81 00 	movl   $0x810000,-0x48(%ebp)
			actual_active_list[2] = 0x807000;
  80025f:	c7 45 bc 00 70 80 00 	movl   $0x807000,-0x44(%ebp)
			actual_active_list[3] = 0x808000;
  800266:	c7 45 c0 00 80 80 00 	movl   $0x808000,-0x40(%ebp)
			actual_active_list[4] = 0x809000;
  80026d:	c7 45 c4 00 90 80 00 	movl   $0x809000,-0x3c(%ebp)
			actual_active_list[5] = 0x801000;
  800274:	c7 45 c8 00 10 80 00 	movl   $0x801000,-0x38(%ebp)
			actual_active_list[6] = 0x800000;
  80027b:	c7 45 cc 00 00 80 00 	movl   $0x800000,-0x34(%ebp)
		}
		{
			actual_second_list[0] = 0x80c000;
  800282:	c7 45 a0 00 c0 80 00 	movl   $0x80c000,-0x60(%ebp)
			actual_second_list[1] = 0x80b000 ;
  800289:	c7 45 a4 00 b0 80 00 	movl   $0x80b000,-0x5c(%ebp)
			actual_second_list[2] = 0x804000 ;
  800290:	c7 45 a8 00 40 80 00 	movl   $0x804000,-0x58(%ebp)
			actual_second_list[3] = 0x803000 ;
  800297:	c7 45 ac 00 30 80 00 	movl   $0x803000,-0x54(%ebp)
			actual_second_list[4] = 0x80a000 ;
  80029e:	c7 45 b0 00 a0 80 00 	movl   $0x80a000,-0x50(%ebp)
		}

		check = sys_check_LRU_lists(actual_active_list, actual_second_list, 7, 5);
  8002a5:	6a 05                	push   $0x5
  8002a7:	6a 07                	push   $0x7
  8002a9:	8d 45 a0             	lea    -0x60(%ebp),%eax
  8002ac:	50                   	push   %eax
  8002ad:	8d 45 b4             	lea    -0x4c(%ebp),%eax
  8002b0:	50                   	push   %eax
  8002b1:	e8 d6 18 00 00       	call   801b8c <sys_check_LRU_lists>
  8002b6:	83 c4 10             	add    $0x10,%esp
  8002b9:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(check == 0)
  8002bc:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8002c0:	75 1e                	jne    8002e0 <_main+0x2a8>
			{ is_correct = 0; panic("PAGE LRU Lists entry checking failed when a new PAGE FAULT occurred..!!\n"); }
  8002c2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8002c9:	83 ec 04             	sub    $0x4,%esp
  8002cc:	68 58 20 80 00       	push   $0x802058
  8002d1:	68 81 00 00 00       	push   $0x81
  8002d6:	68 84 1f 80 00       	push   $0x801f84
  8002db:	e8 91 02 00 00       	call   800571 <_panic>
	}

	cprintf_colored(TEXT_light_green, "%~Congratulations... test PAGE replacement [LRU Alg. on the 2nd chance list] is completed successfully\n");
  8002e0:	83 ec 08             	sub    $0x8,%esp
  8002e3:	68 a4 20 80 00       	push   $0x8020a4
  8002e8:	6a 0a                	push   $0xa
  8002ea:	e8 7d 05 00 00       	call   80086c <cprintf_colored>
  8002ef:	83 c4 10             	add    $0x10,%esp
	return;
  8002f2:	90                   	nop
}
  8002f3:	c9                   	leave  
  8002f4:	c3                   	ret    

008002f5 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8002f5:	55                   	push   %ebp
  8002f6:	89 e5                	mov    %esp,%ebp
  8002f8:	57                   	push   %edi
  8002f9:	56                   	push   %esi
  8002fa:	53                   	push   %ebx
  8002fb:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800301:	e8 05 17 00 00       	call   801a0b <sys_getenvindex>
  800306:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800309:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80030c:	89 d0                	mov    %edx,%eax
  80030e:	c1 e0 03             	shl    $0x3,%eax
  800311:	01 d0                	add    %edx,%eax
  800313:	c1 e0 05             	shl    $0x5,%eax
  800316:	01 d0                	add    %edx,%eax
  800318:	c1 e0 04             	shl    $0x4,%eax
  80031b:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800320:	a3 40 30 80 00       	mov    %eax,0x803040

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800325:	a1 40 30 80 00       	mov    0x803040,%eax
  80032a:	8a 40 10             	mov    0x10(%eax),%al
  80032d:	84 c0                	test   %al,%al
  80032f:	74 0d                	je     80033e <libmain+0x49>
		binaryname = myEnv->prog_name;
  800331:	a1 40 30 80 00       	mov    0x803040,%eax
  800336:	83 c0 10             	add    $0x10,%eax
  800339:	a3 3c 30 80 00       	mov    %eax,0x80303c

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80033e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800342:	7e 0a                	jle    80034e <libmain+0x59>
		binaryname = argv[0];
  800344:	8b 45 0c             	mov    0xc(%ebp),%eax
  800347:	8b 00                	mov    (%eax),%eax
  800349:	a3 3c 30 80 00       	mov    %eax,0x80303c

	// call user main routine
	_main(argc, argv);
  80034e:	83 ec 08             	sub    $0x8,%esp
  800351:	ff 75 0c             	pushl  0xc(%ebp)
  800354:	ff 75 08             	pushl  0x8(%ebp)
  800357:	e8 dc fc ff ff       	call   800038 <_main>
  80035c:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80035f:	a1 38 30 80 00       	mov    0x803038,%eax
  800364:	85 c0                	test   %eax,%eax
  800366:	0f 84 d3 01 00 00    	je     80053f <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80036c:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800372:	bb 87 22 80 00       	mov    $0x802287,%ebx
  800377:	ba 0e 00 00 00       	mov    $0xe,%edx
  80037c:	89 c7                	mov    %eax,%edi
  80037e:	89 de                	mov    %ebx,%esi
  800380:	89 d1                	mov    %edx,%ecx
  800382:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800384:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80038a:	b9 56 00 00 00       	mov    $0x56,%ecx
  80038f:	b0 00                	mov    $0x0,%al
  800391:	89 d7                	mov    %edx,%edi
  800393:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800395:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80039c:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80039f:	83 ec 08             	sub    $0x8,%esp
  8003a2:	50                   	push   %eax
  8003a3:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8003a9:	50                   	push   %eax
  8003aa:	e8 5c 18 00 00       	call   801c0b <sys_utilities>
  8003af:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8003b2:	e8 dc 13 00 00       	call   801793 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8003b7:	83 ec 0c             	sub    $0xc,%esp
  8003ba:	68 24 21 80 00       	push   $0x802124
  8003bf:	e8 7b 04 00 00       	call   80083f <cprintf>
  8003c4:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8003c7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003ca:	85 c0                	test   %eax,%eax
  8003cc:	74 58                	je     800426 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8003ce:	e8 56 18 00 00       	call   801c29 <sys_get_optimal_num_faults>
  8003d3:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8003d6:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003dc:	bb eb 22 80 00       	mov    $0x8022eb,%ebx
  8003e1:	ba 11 00 00 00       	mov    $0x11,%edx
  8003e6:	89 c7                	mov    %eax,%edi
  8003e8:	89 de                	mov    %ebx,%esi
  8003ea:	89 d1                	mov    %edx,%ecx
  8003ec:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8003ee:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8003f1:	b9 53 00 00 00       	mov    $0x53,%ecx
  8003f6:	b0 00                	mov    $0x0,%al
  8003f8:	89 d7                	mov    %edx,%edi
  8003fa:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8003fc:	83 ec 08             	sub    $0x8,%esp
  8003ff:	ff 75 dc             	pushl  -0x24(%ebp)
  800402:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800408:	50                   	push   %eax
  800409:	e8 fd 17 00 00       	call   801c0b <sys_utilities>
  80040e:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800411:	83 ec 08             	sub    $0x8,%esp
  800414:	ff 75 dc             	pushl  -0x24(%ebp)
  800417:	68 4c 21 80 00       	push   $0x80214c
  80041c:	e8 1e 04 00 00       	call   80083f <cprintf>
  800421:	83 c4 10             	add    $0x10,%esp
  800424:	eb 59                	jmp    80047f <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800426:	a1 40 30 80 00       	mov    0x803040,%eax
  80042b:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800431:	a1 40 30 80 00       	mov    0x803040,%eax
  800436:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80043c:	83 ec 04             	sub    $0x4,%esp
  80043f:	52                   	push   %edx
  800440:	50                   	push   %eax
  800441:	68 70 21 80 00       	push   $0x802170
  800446:	e8 f4 03 00 00       	call   80083f <cprintf>
  80044b:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80044e:	a1 40 30 80 00       	mov    0x803040,%eax
  800453:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800459:	a1 40 30 80 00       	mov    0x803040,%eax
  80045e:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800464:	a1 40 30 80 00       	mov    0x803040,%eax
  800469:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80046f:	51                   	push   %ecx
  800470:	52                   	push   %edx
  800471:	50                   	push   %eax
  800472:	68 9c 21 80 00       	push   $0x80219c
  800477:	e8 c3 03 00 00       	call   80083f <cprintf>
  80047c:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80047f:	a1 40 30 80 00       	mov    0x803040,%eax
  800484:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80048a:	83 ec 08             	sub    $0x8,%esp
  80048d:	50                   	push   %eax
  80048e:	68 f9 21 80 00       	push   $0x8021f9
  800493:	e8 a7 03 00 00       	call   80083f <cprintf>
  800498:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80049b:	83 ec 0c             	sub    $0xc,%esp
  80049e:	68 12 22 80 00       	push   $0x802212
  8004a3:	e8 97 03 00 00       	call   80083f <cprintf>
  8004a8:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004ab:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8004b2:	eb 28                	jmp    8004dc <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8004b4:	a1 40 30 80 00       	mov    0x803040,%eax
  8004b9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8004bc:	81 c2 74 04 00 00    	add    $0x474,%edx
  8004c2:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8004c5:	83 ec 04             	sub    $0x4,%esp
  8004c8:	50                   	push   %eax
  8004c9:	ff 75 e4             	pushl  -0x1c(%ebp)
  8004cc:	68 2e 22 80 00       	push   $0x80222e
  8004d1:	e8 69 03 00 00       	call   80083f <cprintf>
  8004d6:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004d9:	ff 45 e4             	incl   -0x1c(%ebp)
  8004dc:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8004e0:	7e d2                	jle    8004b4 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8004e2:	83 ec 0c             	sub    $0xc,%esp
  8004e5:	68 3d 22 80 00       	push   $0x80223d
  8004ea:	e8 50 03 00 00       	call   80083f <cprintf>
  8004ef:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8004f2:	a1 40 30 80 00       	mov    0x803040,%eax
  8004f7:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8004fd:	83 ec 08             	sub    $0x8,%esp
  800500:	50                   	push   %eax
  800501:	68 44 22 80 00       	push   $0x802244
  800506:	e8 34 03 00 00       	call   80083f <cprintf>
  80050b:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80050e:	a1 40 30 80 00       	mov    0x803040,%eax
  800513:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800519:	83 ec 08             	sub    $0x8,%esp
  80051c:	50                   	push   %eax
  80051d:	68 64 22 80 00       	push   $0x802264
  800522:	e8 18 03 00 00       	call   80083f <cprintf>
  800527:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80052a:	83 ec 0c             	sub    $0xc,%esp
  80052d:	68 24 21 80 00       	push   $0x802124
  800532:	e8 08 03 00 00       	call   80083f <cprintf>
  800537:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80053a:	e8 6e 12 00 00       	call   8017ad <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80053f:	e8 1f 00 00 00       	call   800563 <exit>
}
  800544:	90                   	nop
  800545:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800548:	5b                   	pop    %ebx
  800549:	5e                   	pop    %esi
  80054a:	5f                   	pop    %edi
  80054b:	5d                   	pop    %ebp
  80054c:	c3                   	ret    

0080054d <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80054d:	55                   	push   %ebp
  80054e:	89 e5                	mov    %esp,%ebp
  800550:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800553:	83 ec 0c             	sub    $0xc,%esp
  800556:	6a 00                	push   $0x0
  800558:	e8 7a 14 00 00       	call   8019d7 <sys_destroy_env>
  80055d:	83 c4 10             	add    $0x10,%esp
}
  800560:	90                   	nop
  800561:	c9                   	leave  
  800562:	c3                   	ret    

00800563 <exit>:

void
exit(void)
{
  800563:	55                   	push   %ebp
  800564:	89 e5                	mov    %esp,%ebp
  800566:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800569:	e8 cf 14 00 00       	call   801a3d <sys_exit_env>
}
  80056e:	90                   	nop
  80056f:	c9                   	leave  
  800570:	c3                   	ret    

00800571 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800571:	55                   	push   %ebp
  800572:	89 e5                	mov    %esp,%ebp
  800574:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800577:	8d 45 10             	lea    0x10(%ebp),%eax
  80057a:	83 c0 04             	add    $0x4,%eax
  80057d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800580:	a1 68 01 81 00       	mov    0x810168,%eax
  800585:	85 c0                	test   %eax,%eax
  800587:	74 16                	je     80059f <_panic+0x2e>
		cprintf("%s: ", argv0);
  800589:	a1 68 01 81 00       	mov    0x810168,%eax
  80058e:	83 ec 08             	sub    $0x8,%esp
  800591:	50                   	push   %eax
  800592:	68 50 23 80 00       	push   $0x802350
  800597:	e8 a3 02 00 00       	call   80083f <cprintf>
  80059c:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80059f:	a1 3c 30 80 00       	mov    0x80303c,%eax
  8005a4:	83 ec 0c             	sub    $0xc,%esp
  8005a7:	ff 75 0c             	pushl  0xc(%ebp)
  8005aa:	ff 75 08             	pushl  0x8(%ebp)
  8005ad:	50                   	push   %eax
  8005ae:	68 58 23 80 00       	push   $0x802358
  8005b3:	6a 74                	push   $0x74
  8005b5:	e8 b2 02 00 00       	call   80086c <cprintf_colored>
  8005ba:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8005bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8005c0:	83 ec 08             	sub    $0x8,%esp
  8005c3:	ff 75 f4             	pushl  -0xc(%ebp)
  8005c6:	50                   	push   %eax
  8005c7:	e8 04 02 00 00       	call   8007d0 <vcprintf>
  8005cc:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8005cf:	83 ec 08             	sub    $0x8,%esp
  8005d2:	6a 00                	push   $0x0
  8005d4:	68 80 23 80 00       	push   $0x802380
  8005d9:	e8 f2 01 00 00       	call   8007d0 <vcprintf>
  8005de:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8005e1:	e8 7d ff ff ff       	call   800563 <exit>

	// should not return here
	while (1) ;
  8005e6:	eb fe                	jmp    8005e6 <_panic+0x75>

008005e8 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8005e8:	55                   	push   %ebp
  8005e9:	89 e5                	mov    %esp,%ebp
  8005eb:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8005ee:	a1 40 30 80 00       	mov    0x803040,%eax
  8005f3:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005fc:	39 c2                	cmp    %eax,%edx
  8005fe:	74 14                	je     800614 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800600:	83 ec 04             	sub    $0x4,%esp
  800603:	68 84 23 80 00       	push   $0x802384
  800608:	6a 26                	push   $0x26
  80060a:	68 d0 23 80 00       	push   $0x8023d0
  80060f:	e8 5d ff ff ff       	call   800571 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800614:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80061b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800622:	e9 c5 00 00 00       	jmp    8006ec <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800627:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80062a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800631:	8b 45 08             	mov    0x8(%ebp),%eax
  800634:	01 d0                	add    %edx,%eax
  800636:	8b 00                	mov    (%eax),%eax
  800638:	85 c0                	test   %eax,%eax
  80063a:	75 08                	jne    800644 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80063c:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80063f:	e9 a5 00 00 00       	jmp    8006e9 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800644:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80064b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800652:	eb 69                	jmp    8006bd <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800654:	a1 40 30 80 00       	mov    0x803040,%eax
  800659:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80065f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800662:	89 d0                	mov    %edx,%eax
  800664:	01 c0                	add    %eax,%eax
  800666:	01 d0                	add    %edx,%eax
  800668:	c1 e0 03             	shl    $0x3,%eax
  80066b:	01 c8                	add    %ecx,%eax
  80066d:	8a 40 04             	mov    0x4(%eax),%al
  800670:	84 c0                	test   %al,%al
  800672:	75 46                	jne    8006ba <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800674:	a1 40 30 80 00       	mov    0x803040,%eax
  800679:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80067f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800682:	89 d0                	mov    %edx,%eax
  800684:	01 c0                	add    %eax,%eax
  800686:	01 d0                	add    %edx,%eax
  800688:	c1 e0 03             	shl    $0x3,%eax
  80068b:	01 c8                	add    %ecx,%eax
  80068d:	8b 00                	mov    (%eax),%eax
  80068f:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800692:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800695:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80069a:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80069c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80069f:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8006a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a9:	01 c8                	add    %ecx,%eax
  8006ab:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8006ad:	39 c2                	cmp    %eax,%edx
  8006af:	75 09                	jne    8006ba <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8006b1:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8006b8:	eb 15                	jmp    8006cf <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006ba:	ff 45 e8             	incl   -0x18(%ebp)
  8006bd:	a1 40 30 80 00       	mov    0x803040,%eax
  8006c2:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8006c8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8006cb:	39 c2                	cmp    %eax,%edx
  8006cd:	77 85                	ja     800654 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8006cf:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8006d3:	75 14                	jne    8006e9 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8006d5:	83 ec 04             	sub    $0x4,%esp
  8006d8:	68 dc 23 80 00       	push   $0x8023dc
  8006dd:	6a 3a                	push   $0x3a
  8006df:	68 d0 23 80 00       	push   $0x8023d0
  8006e4:	e8 88 fe ff ff       	call   800571 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8006e9:	ff 45 f0             	incl   -0x10(%ebp)
  8006ec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006ef:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8006f2:	0f 8c 2f ff ff ff    	jl     800627 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8006f8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006ff:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800706:	eb 26                	jmp    80072e <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800708:	a1 40 30 80 00       	mov    0x803040,%eax
  80070d:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800713:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800716:	89 d0                	mov    %edx,%eax
  800718:	01 c0                	add    %eax,%eax
  80071a:	01 d0                	add    %edx,%eax
  80071c:	c1 e0 03             	shl    $0x3,%eax
  80071f:	01 c8                	add    %ecx,%eax
  800721:	8a 40 04             	mov    0x4(%eax),%al
  800724:	3c 01                	cmp    $0x1,%al
  800726:	75 03                	jne    80072b <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800728:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80072b:	ff 45 e0             	incl   -0x20(%ebp)
  80072e:	a1 40 30 80 00       	mov    0x803040,%eax
  800733:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800739:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80073c:	39 c2                	cmp    %eax,%edx
  80073e:	77 c8                	ja     800708 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800740:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800743:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800746:	74 14                	je     80075c <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800748:	83 ec 04             	sub    $0x4,%esp
  80074b:	68 30 24 80 00       	push   $0x802430
  800750:	6a 44                	push   $0x44
  800752:	68 d0 23 80 00       	push   $0x8023d0
  800757:	e8 15 fe ff ff       	call   800571 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80075c:	90                   	nop
  80075d:	c9                   	leave  
  80075e:	c3                   	ret    

0080075f <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80075f:	55                   	push   %ebp
  800760:	89 e5                	mov    %esp,%ebp
  800762:	53                   	push   %ebx
  800763:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800766:	8b 45 0c             	mov    0xc(%ebp),%eax
  800769:	8b 00                	mov    (%eax),%eax
  80076b:	8d 48 01             	lea    0x1(%eax),%ecx
  80076e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800771:	89 0a                	mov    %ecx,(%edx)
  800773:	8b 55 08             	mov    0x8(%ebp),%edx
  800776:	88 d1                	mov    %dl,%cl
  800778:	8b 55 0c             	mov    0xc(%ebp),%edx
  80077b:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80077f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800782:	8b 00                	mov    (%eax),%eax
  800784:	3d ff 00 00 00       	cmp    $0xff,%eax
  800789:	75 30                	jne    8007bb <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80078b:	8b 15 6c 01 81 00    	mov    0x81016c,%edx
  800791:	a0 60 30 80 00       	mov    0x803060,%al
  800796:	0f b6 c0             	movzbl %al,%eax
  800799:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80079c:	8b 09                	mov    (%ecx),%ecx
  80079e:	89 cb                	mov    %ecx,%ebx
  8007a0:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8007a3:	83 c1 08             	add    $0x8,%ecx
  8007a6:	52                   	push   %edx
  8007a7:	50                   	push   %eax
  8007a8:	53                   	push   %ebx
  8007a9:	51                   	push   %ecx
  8007aa:	e8 a0 0f 00 00       	call   80174f <sys_cputs>
  8007af:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8007b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007b5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8007bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007be:	8b 40 04             	mov    0x4(%eax),%eax
  8007c1:	8d 50 01             	lea    0x1(%eax),%edx
  8007c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007c7:	89 50 04             	mov    %edx,0x4(%eax)
}
  8007ca:	90                   	nop
  8007cb:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007ce:	c9                   	leave  
  8007cf:	c3                   	ret    

008007d0 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8007d0:	55                   	push   %ebp
  8007d1:	89 e5                	mov    %esp,%ebp
  8007d3:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8007d9:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8007e0:	00 00 00 
	b.cnt = 0;
  8007e3:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8007ea:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8007ed:	ff 75 0c             	pushl  0xc(%ebp)
  8007f0:	ff 75 08             	pushl  0x8(%ebp)
  8007f3:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007f9:	50                   	push   %eax
  8007fa:	68 5f 07 80 00       	push   $0x80075f
  8007ff:	e8 5a 02 00 00       	call   800a5e <vprintfmt>
  800804:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800807:	8b 15 6c 01 81 00    	mov    0x81016c,%edx
  80080d:	a0 60 30 80 00       	mov    0x803060,%al
  800812:	0f b6 c0             	movzbl %al,%eax
  800815:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80081b:	52                   	push   %edx
  80081c:	50                   	push   %eax
  80081d:	51                   	push   %ecx
  80081e:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800824:	83 c0 08             	add    $0x8,%eax
  800827:	50                   	push   %eax
  800828:	e8 22 0f 00 00       	call   80174f <sys_cputs>
  80082d:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800830:	c6 05 60 30 80 00 00 	movb   $0x0,0x803060
	return b.cnt;
  800837:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80083d:	c9                   	leave  
  80083e:	c3                   	ret    

0080083f <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80083f:	55                   	push   %ebp
  800840:	89 e5                	mov    %esp,%ebp
  800842:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800845:	c6 05 60 30 80 00 01 	movb   $0x1,0x803060
	va_start(ap, fmt);
  80084c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80084f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800852:	8b 45 08             	mov    0x8(%ebp),%eax
  800855:	83 ec 08             	sub    $0x8,%esp
  800858:	ff 75 f4             	pushl  -0xc(%ebp)
  80085b:	50                   	push   %eax
  80085c:	e8 6f ff ff ff       	call   8007d0 <vcprintf>
  800861:	83 c4 10             	add    $0x10,%esp
  800864:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800867:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80086a:	c9                   	leave  
  80086b:	c3                   	ret    

0080086c <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80086c:	55                   	push   %ebp
  80086d:	89 e5                	mov    %esp,%ebp
  80086f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800872:	c6 05 60 30 80 00 01 	movb   $0x1,0x803060
	curTextClr = (textClr << 8) ; //set text color by the given value
  800879:	8b 45 08             	mov    0x8(%ebp),%eax
  80087c:	c1 e0 08             	shl    $0x8,%eax
  80087f:	a3 6c 01 81 00       	mov    %eax,0x81016c
	va_start(ap, fmt);
  800884:	8d 45 0c             	lea    0xc(%ebp),%eax
  800887:	83 c0 04             	add    $0x4,%eax
  80088a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80088d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800890:	83 ec 08             	sub    $0x8,%esp
  800893:	ff 75 f4             	pushl  -0xc(%ebp)
  800896:	50                   	push   %eax
  800897:	e8 34 ff ff ff       	call   8007d0 <vcprintf>
  80089c:	83 c4 10             	add    $0x10,%esp
  80089f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8008a2:	c7 05 6c 01 81 00 00 	movl   $0x700,0x81016c
  8008a9:	07 00 00 

	return cnt;
  8008ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8008af:	c9                   	leave  
  8008b0:	c3                   	ret    

008008b1 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8008b1:	55                   	push   %ebp
  8008b2:	89 e5                	mov    %esp,%ebp
  8008b4:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8008b7:	e8 d7 0e 00 00       	call   801793 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8008bc:	8d 45 0c             	lea    0xc(%ebp),%eax
  8008bf:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8008c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c5:	83 ec 08             	sub    $0x8,%esp
  8008c8:	ff 75 f4             	pushl  -0xc(%ebp)
  8008cb:	50                   	push   %eax
  8008cc:	e8 ff fe ff ff       	call   8007d0 <vcprintf>
  8008d1:	83 c4 10             	add    $0x10,%esp
  8008d4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8008d7:	e8 d1 0e 00 00       	call   8017ad <sys_unlock_cons>
	return cnt;
  8008dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8008df:	c9                   	leave  
  8008e0:	c3                   	ret    

008008e1 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8008e1:	55                   	push   %ebp
  8008e2:	89 e5                	mov    %esp,%ebp
  8008e4:	53                   	push   %ebx
  8008e5:	83 ec 14             	sub    $0x14,%esp
  8008e8:	8b 45 10             	mov    0x10(%ebp),%eax
  8008eb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008ee:	8b 45 14             	mov    0x14(%ebp),%eax
  8008f1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8008f4:	8b 45 18             	mov    0x18(%ebp),%eax
  8008f7:	ba 00 00 00 00       	mov    $0x0,%edx
  8008fc:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008ff:	77 55                	ja     800956 <printnum+0x75>
  800901:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800904:	72 05                	jb     80090b <printnum+0x2a>
  800906:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800909:	77 4b                	ja     800956 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80090b:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80090e:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800911:	8b 45 18             	mov    0x18(%ebp),%eax
  800914:	ba 00 00 00 00       	mov    $0x0,%edx
  800919:	52                   	push   %edx
  80091a:	50                   	push   %eax
  80091b:	ff 75 f4             	pushl  -0xc(%ebp)
  80091e:	ff 75 f0             	pushl  -0x10(%ebp)
  800921:	e8 72 13 00 00       	call   801c98 <__udivdi3>
  800926:	83 c4 10             	add    $0x10,%esp
  800929:	83 ec 04             	sub    $0x4,%esp
  80092c:	ff 75 20             	pushl  0x20(%ebp)
  80092f:	53                   	push   %ebx
  800930:	ff 75 18             	pushl  0x18(%ebp)
  800933:	52                   	push   %edx
  800934:	50                   	push   %eax
  800935:	ff 75 0c             	pushl  0xc(%ebp)
  800938:	ff 75 08             	pushl  0x8(%ebp)
  80093b:	e8 a1 ff ff ff       	call   8008e1 <printnum>
  800940:	83 c4 20             	add    $0x20,%esp
  800943:	eb 1a                	jmp    80095f <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800945:	83 ec 08             	sub    $0x8,%esp
  800948:	ff 75 0c             	pushl  0xc(%ebp)
  80094b:	ff 75 20             	pushl  0x20(%ebp)
  80094e:	8b 45 08             	mov    0x8(%ebp),%eax
  800951:	ff d0                	call   *%eax
  800953:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800956:	ff 4d 1c             	decl   0x1c(%ebp)
  800959:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80095d:	7f e6                	jg     800945 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80095f:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800962:	bb 00 00 00 00       	mov    $0x0,%ebx
  800967:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80096a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80096d:	53                   	push   %ebx
  80096e:	51                   	push   %ecx
  80096f:	52                   	push   %edx
  800970:	50                   	push   %eax
  800971:	e8 32 14 00 00       	call   801da8 <__umoddi3>
  800976:	83 c4 10             	add    $0x10,%esp
  800979:	05 94 26 80 00       	add    $0x802694,%eax
  80097e:	8a 00                	mov    (%eax),%al
  800980:	0f be c0             	movsbl %al,%eax
  800983:	83 ec 08             	sub    $0x8,%esp
  800986:	ff 75 0c             	pushl  0xc(%ebp)
  800989:	50                   	push   %eax
  80098a:	8b 45 08             	mov    0x8(%ebp),%eax
  80098d:	ff d0                	call   *%eax
  80098f:	83 c4 10             	add    $0x10,%esp
}
  800992:	90                   	nop
  800993:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800996:	c9                   	leave  
  800997:	c3                   	ret    

00800998 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800998:	55                   	push   %ebp
  800999:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80099b:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80099f:	7e 1c                	jle    8009bd <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8009a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a4:	8b 00                	mov    (%eax),%eax
  8009a6:	8d 50 08             	lea    0x8(%eax),%edx
  8009a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ac:	89 10                	mov    %edx,(%eax)
  8009ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b1:	8b 00                	mov    (%eax),%eax
  8009b3:	83 e8 08             	sub    $0x8,%eax
  8009b6:	8b 50 04             	mov    0x4(%eax),%edx
  8009b9:	8b 00                	mov    (%eax),%eax
  8009bb:	eb 40                	jmp    8009fd <getuint+0x65>
	else if (lflag)
  8009bd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009c1:	74 1e                	je     8009e1 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8009c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c6:	8b 00                	mov    (%eax),%eax
  8009c8:	8d 50 04             	lea    0x4(%eax),%edx
  8009cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ce:	89 10                	mov    %edx,(%eax)
  8009d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d3:	8b 00                	mov    (%eax),%eax
  8009d5:	83 e8 04             	sub    $0x4,%eax
  8009d8:	8b 00                	mov    (%eax),%eax
  8009da:	ba 00 00 00 00       	mov    $0x0,%edx
  8009df:	eb 1c                	jmp    8009fd <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8009e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e4:	8b 00                	mov    (%eax),%eax
  8009e6:	8d 50 04             	lea    0x4(%eax),%edx
  8009e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ec:	89 10                	mov    %edx,(%eax)
  8009ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f1:	8b 00                	mov    (%eax),%eax
  8009f3:	83 e8 04             	sub    $0x4,%eax
  8009f6:	8b 00                	mov    (%eax),%eax
  8009f8:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8009fd:	5d                   	pop    %ebp
  8009fe:	c3                   	ret    

008009ff <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8009ff:	55                   	push   %ebp
  800a00:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800a02:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800a06:	7e 1c                	jle    800a24 <getint+0x25>
		return va_arg(*ap, long long);
  800a08:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0b:	8b 00                	mov    (%eax),%eax
  800a0d:	8d 50 08             	lea    0x8(%eax),%edx
  800a10:	8b 45 08             	mov    0x8(%ebp),%eax
  800a13:	89 10                	mov    %edx,(%eax)
  800a15:	8b 45 08             	mov    0x8(%ebp),%eax
  800a18:	8b 00                	mov    (%eax),%eax
  800a1a:	83 e8 08             	sub    $0x8,%eax
  800a1d:	8b 50 04             	mov    0x4(%eax),%edx
  800a20:	8b 00                	mov    (%eax),%eax
  800a22:	eb 38                	jmp    800a5c <getint+0x5d>
	else if (lflag)
  800a24:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a28:	74 1a                	je     800a44 <getint+0x45>
		return va_arg(*ap, long);
  800a2a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a2d:	8b 00                	mov    (%eax),%eax
  800a2f:	8d 50 04             	lea    0x4(%eax),%edx
  800a32:	8b 45 08             	mov    0x8(%ebp),%eax
  800a35:	89 10                	mov    %edx,(%eax)
  800a37:	8b 45 08             	mov    0x8(%ebp),%eax
  800a3a:	8b 00                	mov    (%eax),%eax
  800a3c:	83 e8 04             	sub    $0x4,%eax
  800a3f:	8b 00                	mov    (%eax),%eax
  800a41:	99                   	cltd   
  800a42:	eb 18                	jmp    800a5c <getint+0x5d>
	else
		return va_arg(*ap, int);
  800a44:	8b 45 08             	mov    0x8(%ebp),%eax
  800a47:	8b 00                	mov    (%eax),%eax
  800a49:	8d 50 04             	lea    0x4(%eax),%edx
  800a4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a4f:	89 10                	mov    %edx,(%eax)
  800a51:	8b 45 08             	mov    0x8(%ebp),%eax
  800a54:	8b 00                	mov    (%eax),%eax
  800a56:	83 e8 04             	sub    $0x4,%eax
  800a59:	8b 00                	mov    (%eax),%eax
  800a5b:	99                   	cltd   
}
  800a5c:	5d                   	pop    %ebp
  800a5d:	c3                   	ret    

00800a5e <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800a5e:	55                   	push   %ebp
  800a5f:	89 e5                	mov    %esp,%ebp
  800a61:	56                   	push   %esi
  800a62:	53                   	push   %ebx
  800a63:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a66:	eb 17                	jmp    800a7f <vprintfmt+0x21>
			if (ch == '\0')
  800a68:	85 db                	test   %ebx,%ebx
  800a6a:	0f 84 c1 03 00 00    	je     800e31 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a70:	83 ec 08             	sub    $0x8,%esp
  800a73:	ff 75 0c             	pushl  0xc(%ebp)
  800a76:	53                   	push   %ebx
  800a77:	8b 45 08             	mov    0x8(%ebp),%eax
  800a7a:	ff d0                	call   *%eax
  800a7c:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a7f:	8b 45 10             	mov    0x10(%ebp),%eax
  800a82:	8d 50 01             	lea    0x1(%eax),%edx
  800a85:	89 55 10             	mov    %edx,0x10(%ebp)
  800a88:	8a 00                	mov    (%eax),%al
  800a8a:	0f b6 d8             	movzbl %al,%ebx
  800a8d:	83 fb 25             	cmp    $0x25,%ebx
  800a90:	75 d6                	jne    800a68 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a92:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a96:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a9d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800aa4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800aab:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800ab2:	8b 45 10             	mov    0x10(%ebp),%eax
  800ab5:	8d 50 01             	lea    0x1(%eax),%edx
  800ab8:	89 55 10             	mov    %edx,0x10(%ebp)
  800abb:	8a 00                	mov    (%eax),%al
  800abd:	0f b6 d8             	movzbl %al,%ebx
  800ac0:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800ac3:	83 f8 5b             	cmp    $0x5b,%eax
  800ac6:	0f 87 3d 03 00 00    	ja     800e09 <vprintfmt+0x3ab>
  800acc:	8b 04 85 b8 26 80 00 	mov    0x8026b8(,%eax,4),%eax
  800ad3:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800ad5:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800ad9:	eb d7                	jmp    800ab2 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800adb:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800adf:	eb d1                	jmp    800ab2 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800ae1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800ae8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800aeb:	89 d0                	mov    %edx,%eax
  800aed:	c1 e0 02             	shl    $0x2,%eax
  800af0:	01 d0                	add    %edx,%eax
  800af2:	01 c0                	add    %eax,%eax
  800af4:	01 d8                	add    %ebx,%eax
  800af6:	83 e8 30             	sub    $0x30,%eax
  800af9:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800afc:	8b 45 10             	mov    0x10(%ebp),%eax
  800aff:	8a 00                	mov    (%eax),%al
  800b01:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800b04:	83 fb 2f             	cmp    $0x2f,%ebx
  800b07:	7e 3e                	jle    800b47 <vprintfmt+0xe9>
  800b09:	83 fb 39             	cmp    $0x39,%ebx
  800b0c:	7f 39                	jg     800b47 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800b0e:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800b11:	eb d5                	jmp    800ae8 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800b13:	8b 45 14             	mov    0x14(%ebp),%eax
  800b16:	83 c0 04             	add    $0x4,%eax
  800b19:	89 45 14             	mov    %eax,0x14(%ebp)
  800b1c:	8b 45 14             	mov    0x14(%ebp),%eax
  800b1f:	83 e8 04             	sub    $0x4,%eax
  800b22:	8b 00                	mov    (%eax),%eax
  800b24:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800b27:	eb 1f                	jmp    800b48 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800b29:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b2d:	79 83                	jns    800ab2 <vprintfmt+0x54>
				width = 0;
  800b2f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800b36:	e9 77 ff ff ff       	jmp    800ab2 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800b3b:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800b42:	e9 6b ff ff ff       	jmp    800ab2 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800b47:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800b48:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b4c:	0f 89 60 ff ff ff    	jns    800ab2 <vprintfmt+0x54>
				width = precision, precision = -1;
  800b52:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b55:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800b58:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800b5f:	e9 4e ff ff ff       	jmp    800ab2 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800b64:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800b67:	e9 46 ff ff ff       	jmp    800ab2 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800b6c:	8b 45 14             	mov    0x14(%ebp),%eax
  800b6f:	83 c0 04             	add    $0x4,%eax
  800b72:	89 45 14             	mov    %eax,0x14(%ebp)
  800b75:	8b 45 14             	mov    0x14(%ebp),%eax
  800b78:	83 e8 04             	sub    $0x4,%eax
  800b7b:	8b 00                	mov    (%eax),%eax
  800b7d:	83 ec 08             	sub    $0x8,%esp
  800b80:	ff 75 0c             	pushl  0xc(%ebp)
  800b83:	50                   	push   %eax
  800b84:	8b 45 08             	mov    0x8(%ebp),%eax
  800b87:	ff d0                	call   *%eax
  800b89:	83 c4 10             	add    $0x10,%esp
			break;
  800b8c:	e9 9b 02 00 00       	jmp    800e2c <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b91:	8b 45 14             	mov    0x14(%ebp),%eax
  800b94:	83 c0 04             	add    $0x4,%eax
  800b97:	89 45 14             	mov    %eax,0x14(%ebp)
  800b9a:	8b 45 14             	mov    0x14(%ebp),%eax
  800b9d:	83 e8 04             	sub    $0x4,%eax
  800ba0:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800ba2:	85 db                	test   %ebx,%ebx
  800ba4:	79 02                	jns    800ba8 <vprintfmt+0x14a>
				err = -err;
  800ba6:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800ba8:	83 fb 64             	cmp    $0x64,%ebx
  800bab:	7f 0b                	jg     800bb8 <vprintfmt+0x15a>
  800bad:	8b 34 9d 00 25 80 00 	mov    0x802500(,%ebx,4),%esi
  800bb4:	85 f6                	test   %esi,%esi
  800bb6:	75 19                	jne    800bd1 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800bb8:	53                   	push   %ebx
  800bb9:	68 a5 26 80 00       	push   $0x8026a5
  800bbe:	ff 75 0c             	pushl  0xc(%ebp)
  800bc1:	ff 75 08             	pushl  0x8(%ebp)
  800bc4:	e8 70 02 00 00       	call   800e39 <printfmt>
  800bc9:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800bcc:	e9 5b 02 00 00       	jmp    800e2c <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800bd1:	56                   	push   %esi
  800bd2:	68 ae 26 80 00       	push   $0x8026ae
  800bd7:	ff 75 0c             	pushl  0xc(%ebp)
  800bda:	ff 75 08             	pushl  0x8(%ebp)
  800bdd:	e8 57 02 00 00       	call   800e39 <printfmt>
  800be2:	83 c4 10             	add    $0x10,%esp
			break;
  800be5:	e9 42 02 00 00       	jmp    800e2c <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800bea:	8b 45 14             	mov    0x14(%ebp),%eax
  800bed:	83 c0 04             	add    $0x4,%eax
  800bf0:	89 45 14             	mov    %eax,0x14(%ebp)
  800bf3:	8b 45 14             	mov    0x14(%ebp),%eax
  800bf6:	83 e8 04             	sub    $0x4,%eax
  800bf9:	8b 30                	mov    (%eax),%esi
  800bfb:	85 f6                	test   %esi,%esi
  800bfd:	75 05                	jne    800c04 <vprintfmt+0x1a6>
				p = "(null)";
  800bff:	be b1 26 80 00       	mov    $0x8026b1,%esi
			if (width > 0 && padc != '-')
  800c04:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c08:	7e 6d                	jle    800c77 <vprintfmt+0x219>
  800c0a:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800c0e:	74 67                	je     800c77 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800c10:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800c13:	83 ec 08             	sub    $0x8,%esp
  800c16:	50                   	push   %eax
  800c17:	56                   	push   %esi
  800c18:	e8 1e 03 00 00       	call   800f3b <strnlen>
  800c1d:	83 c4 10             	add    $0x10,%esp
  800c20:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800c23:	eb 16                	jmp    800c3b <vprintfmt+0x1dd>
					putch(padc, putdat);
  800c25:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800c29:	83 ec 08             	sub    $0x8,%esp
  800c2c:	ff 75 0c             	pushl  0xc(%ebp)
  800c2f:	50                   	push   %eax
  800c30:	8b 45 08             	mov    0x8(%ebp),%eax
  800c33:	ff d0                	call   *%eax
  800c35:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800c38:	ff 4d e4             	decl   -0x1c(%ebp)
  800c3b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c3f:	7f e4                	jg     800c25 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c41:	eb 34                	jmp    800c77 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800c43:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800c47:	74 1c                	je     800c65 <vprintfmt+0x207>
  800c49:	83 fb 1f             	cmp    $0x1f,%ebx
  800c4c:	7e 05                	jle    800c53 <vprintfmt+0x1f5>
  800c4e:	83 fb 7e             	cmp    $0x7e,%ebx
  800c51:	7e 12                	jle    800c65 <vprintfmt+0x207>
					putch('?', putdat);
  800c53:	83 ec 08             	sub    $0x8,%esp
  800c56:	ff 75 0c             	pushl  0xc(%ebp)
  800c59:	6a 3f                	push   $0x3f
  800c5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5e:	ff d0                	call   *%eax
  800c60:	83 c4 10             	add    $0x10,%esp
  800c63:	eb 0f                	jmp    800c74 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800c65:	83 ec 08             	sub    $0x8,%esp
  800c68:	ff 75 0c             	pushl  0xc(%ebp)
  800c6b:	53                   	push   %ebx
  800c6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6f:	ff d0                	call   *%eax
  800c71:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c74:	ff 4d e4             	decl   -0x1c(%ebp)
  800c77:	89 f0                	mov    %esi,%eax
  800c79:	8d 70 01             	lea    0x1(%eax),%esi
  800c7c:	8a 00                	mov    (%eax),%al
  800c7e:	0f be d8             	movsbl %al,%ebx
  800c81:	85 db                	test   %ebx,%ebx
  800c83:	74 24                	je     800ca9 <vprintfmt+0x24b>
  800c85:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c89:	78 b8                	js     800c43 <vprintfmt+0x1e5>
  800c8b:	ff 4d e0             	decl   -0x20(%ebp)
  800c8e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c92:	79 af                	jns    800c43 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c94:	eb 13                	jmp    800ca9 <vprintfmt+0x24b>
				putch(' ', putdat);
  800c96:	83 ec 08             	sub    $0x8,%esp
  800c99:	ff 75 0c             	pushl  0xc(%ebp)
  800c9c:	6a 20                	push   $0x20
  800c9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca1:	ff d0                	call   *%eax
  800ca3:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ca6:	ff 4d e4             	decl   -0x1c(%ebp)
  800ca9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800cad:	7f e7                	jg     800c96 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800caf:	e9 78 01 00 00       	jmp    800e2c <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800cb4:	83 ec 08             	sub    $0x8,%esp
  800cb7:	ff 75 e8             	pushl  -0x18(%ebp)
  800cba:	8d 45 14             	lea    0x14(%ebp),%eax
  800cbd:	50                   	push   %eax
  800cbe:	e8 3c fd ff ff       	call   8009ff <getint>
  800cc3:	83 c4 10             	add    $0x10,%esp
  800cc6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cc9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800ccc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ccf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cd2:	85 d2                	test   %edx,%edx
  800cd4:	79 23                	jns    800cf9 <vprintfmt+0x29b>
				putch('-', putdat);
  800cd6:	83 ec 08             	sub    $0x8,%esp
  800cd9:	ff 75 0c             	pushl  0xc(%ebp)
  800cdc:	6a 2d                	push   $0x2d
  800cde:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce1:	ff d0                	call   *%eax
  800ce3:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800ce6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ce9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cec:	f7 d8                	neg    %eax
  800cee:	83 d2 00             	adc    $0x0,%edx
  800cf1:	f7 da                	neg    %edx
  800cf3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cf6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800cf9:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800d00:	e9 bc 00 00 00       	jmp    800dc1 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800d05:	83 ec 08             	sub    $0x8,%esp
  800d08:	ff 75 e8             	pushl  -0x18(%ebp)
  800d0b:	8d 45 14             	lea    0x14(%ebp),%eax
  800d0e:	50                   	push   %eax
  800d0f:	e8 84 fc ff ff       	call   800998 <getuint>
  800d14:	83 c4 10             	add    $0x10,%esp
  800d17:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d1a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800d1d:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800d24:	e9 98 00 00 00       	jmp    800dc1 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800d29:	83 ec 08             	sub    $0x8,%esp
  800d2c:	ff 75 0c             	pushl  0xc(%ebp)
  800d2f:	6a 58                	push   $0x58
  800d31:	8b 45 08             	mov    0x8(%ebp),%eax
  800d34:	ff d0                	call   *%eax
  800d36:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d39:	83 ec 08             	sub    $0x8,%esp
  800d3c:	ff 75 0c             	pushl  0xc(%ebp)
  800d3f:	6a 58                	push   $0x58
  800d41:	8b 45 08             	mov    0x8(%ebp),%eax
  800d44:	ff d0                	call   *%eax
  800d46:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d49:	83 ec 08             	sub    $0x8,%esp
  800d4c:	ff 75 0c             	pushl  0xc(%ebp)
  800d4f:	6a 58                	push   $0x58
  800d51:	8b 45 08             	mov    0x8(%ebp),%eax
  800d54:	ff d0                	call   *%eax
  800d56:	83 c4 10             	add    $0x10,%esp
			break;
  800d59:	e9 ce 00 00 00       	jmp    800e2c <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800d5e:	83 ec 08             	sub    $0x8,%esp
  800d61:	ff 75 0c             	pushl  0xc(%ebp)
  800d64:	6a 30                	push   $0x30
  800d66:	8b 45 08             	mov    0x8(%ebp),%eax
  800d69:	ff d0                	call   *%eax
  800d6b:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800d6e:	83 ec 08             	sub    $0x8,%esp
  800d71:	ff 75 0c             	pushl  0xc(%ebp)
  800d74:	6a 78                	push   $0x78
  800d76:	8b 45 08             	mov    0x8(%ebp),%eax
  800d79:	ff d0                	call   *%eax
  800d7b:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d7e:	8b 45 14             	mov    0x14(%ebp),%eax
  800d81:	83 c0 04             	add    $0x4,%eax
  800d84:	89 45 14             	mov    %eax,0x14(%ebp)
  800d87:	8b 45 14             	mov    0x14(%ebp),%eax
  800d8a:	83 e8 04             	sub    $0x4,%eax
  800d8d:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d8f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d92:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d99:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800da0:	eb 1f                	jmp    800dc1 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800da2:	83 ec 08             	sub    $0x8,%esp
  800da5:	ff 75 e8             	pushl  -0x18(%ebp)
  800da8:	8d 45 14             	lea    0x14(%ebp),%eax
  800dab:	50                   	push   %eax
  800dac:	e8 e7 fb ff ff       	call   800998 <getuint>
  800db1:	83 c4 10             	add    $0x10,%esp
  800db4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800db7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800dba:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800dc1:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800dc5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800dc8:	83 ec 04             	sub    $0x4,%esp
  800dcb:	52                   	push   %edx
  800dcc:	ff 75 e4             	pushl  -0x1c(%ebp)
  800dcf:	50                   	push   %eax
  800dd0:	ff 75 f4             	pushl  -0xc(%ebp)
  800dd3:	ff 75 f0             	pushl  -0x10(%ebp)
  800dd6:	ff 75 0c             	pushl  0xc(%ebp)
  800dd9:	ff 75 08             	pushl  0x8(%ebp)
  800ddc:	e8 00 fb ff ff       	call   8008e1 <printnum>
  800de1:	83 c4 20             	add    $0x20,%esp
			break;
  800de4:	eb 46                	jmp    800e2c <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800de6:	83 ec 08             	sub    $0x8,%esp
  800de9:	ff 75 0c             	pushl  0xc(%ebp)
  800dec:	53                   	push   %ebx
  800ded:	8b 45 08             	mov    0x8(%ebp),%eax
  800df0:	ff d0                	call   *%eax
  800df2:	83 c4 10             	add    $0x10,%esp
			break;
  800df5:	eb 35                	jmp    800e2c <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800df7:	c6 05 60 30 80 00 00 	movb   $0x0,0x803060
			break;
  800dfe:	eb 2c                	jmp    800e2c <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800e00:	c6 05 60 30 80 00 01 	movb   $0x1,0x803060
			break;
  800e07:	eb 23                	jmp    800e2c <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800e09:	83 ec 08             	sub    $0x8,%esp
  800e0c:	ff 75 0c             	pushl  0xc(%ebp)
  800e0f:	6a 25                	push   $0x25
  800e11:	8b 45 08             	mov    0x8(%ebp),%eax
  800e14:	ff d0                	call   *%eax
  800e16:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800e19:	ff 4d 10             	decl   0x10(%ebp)
  800e1c:	eb 03                	jmp    800e21 <vprintfmt+0x3c3>
  800e1e:	ff 4d 10             	decl   0x10(%ebp)
  800e21:	8b 45 10             	mov    0x10(%ebp),%eax
  800e24:	48                   	dec    %eax
  800e25:	8a 00                	mov    (%eax),%al
  800e27:	3c 25                	cmp    $0x25,%al
  800e29:	75 f3                	jne    800e1e <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800e2b:	90                   	nop
		}
	}
  800e2c:	e9 35 fc ff ff       	jmp    800a66 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800e31:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800e32:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800e35:	5b                   	pop    %ebx
  800e36:	5e                   	pop    %esi
  800e37:	5d                   	pop    %ebp
  800e38:	c3                   	ret    

00800e39 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800e39:	55                   	push   %ebp
  800e3a:	89 e5                	mov    %esp,%ebp
  800e3c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800e3f:	8d 45 10             	lea    0x10(%ebp),%eax
  800e42:	83 c0 04             	add    $0x4,%eax
  800e45:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800e48:	8b 45 10             	mov    0x10(%ebp),%eax
  800e4b:	ff 75 f4             	pushl  -0xc(%ebp)
  800e4e:	50                   	push   %eax
  800e4f:	ff 75 0c             	pushl  0xc(%ebp)
  800e52:	ff 75 08             	pushl  0x8(%ebp)
  800e55:	e8 04 fc ff ff       	call   800a5e <vprintfmt>
  800e5a:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800e5d:	90                   	nop
  800e5e:	c9                   	leave  
  800e5f:	c3                   	ret    

00800e60 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800e60:	55                   	push   %ebp
  800e61:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800e63:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e66:	8b 40 08             	mov    0x8(%eax),%eax
  800e69:	8d 50 01             	lea    0x1(%eax),%edx
  800e6c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e6f:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e72:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e75:	8b 10                	mov    (%eax),%edx
  800e77:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e7a:	8b 40 04             	mov    0x4(%eax),%eax
  800e7d:	39 c2                	cmp    %eax,%edx
  800e7f:	73 12                	jae    800e93 <sprintputch+0x33>
		*b->buf++ = ch;
  800e81:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e84:	8b 00                	mov    (%eax),%eax
  800e86:	8d 48 01             	lea    0x1(%eax),%ecx
  800e89:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e8c:	89 0a                	mov    %ecx,(%edx)
  800e8e:	8b 55 08             	mov    0x8(%ebp),%edx
  800e91:	88 10                	mov    %dl,(%eax)
}
  800e93:	90                   	nop
  800e94:	5d                   	pop    %ebp
  800e95:	c3                   	ret    

00800e96 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e96:	55                   	push   %ebp
  800e97:	89 e5                	mov    %esp,%ebp
  800e99:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800ea2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea5:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ea8:	8b 45 08             	mov    0x8(%ebp),%eax
  800eab:	01 d0                	add    %edx,%eax
  800ead:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800eb0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800eb7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ebb:	74 06                	je     800ec3 <vsnprintf+0x2d>
  800ebd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ec1:	7f 07                	jg     800eca <vsnprintf+0x34>
		return -E_INVAL;
  800ec3:	b8 03 00 00 00       	mov    $0x3,%eax
  800ec8:	eb 20                	jmp    800eea <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800eca:	ff 75 14             	pushl  0x14(%ebp)
  800ecd:	ff 75 10             	pushl  0x10(%ebp)
  800ed0:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800ed3:	50                   	push   %eax
  800ed4:	68 60 0e 80 00       	push   $0x800e60
  800ed9:	e8 80 fb ff ff       	call   800a5e <vprintfmt>
  800ede:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ee1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ee4:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ee7:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800eea:	c9                   	leave  
  800eeb:	c3                   	ret    

00800eec <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800eec:	55                   	push   %ebp
  800eed:	89 e5                	mov    %esp,%ebp
  800eef:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ef2:	8d 45 10             	lea    0x10(%ebp),%eax
  800ef5:	83 c0 04             	add    $0x4,%eax
  800ef8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800efb:	8b 45 10             	mov    0x10(%ebp),%eax
  800efe:	ff 75 f4             	pushl  -0xc(%ebp)
  800f01:	50                   	push   %eax
  800f02:	ff 75 0c             	pushl  0xc(%ebp)
  800f05:	ff 75 08             	pushl  0x8(%ebp)
  800f08:	e8 89 ff ff ff       	call   800e96 <vsnprintf>
  800f0d:	83 c4 10             	add    $0x10,%esp
  800f10:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800f13:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800f16:	c9                   	leave  
  800f17:	c3                   	ret    

00800f18 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800f18:	55                   	push   %ebp
  800f19:	89 e5                	mov    %esp,%ebp
  800f1b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800f1e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f25:	eb 06                	jmp    800f2d <strlen+0x15>
		n++;
  800f27:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800f2a:	ff 45 08             	incl   0x8(%ebp)
  800f2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f30:	8a 00                	mov    (%eax),%al
  800f32:	84 c0                	test   %al,%al
  800f34:	75 f1                	jne    800f27 <strlen+0xf>
		n++;
	return n;
  800f36:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f39:	c9                   	leave  
  800f3a:	c3                   	ret    

00800f3b <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800f3b:	55                   	push   %ebp
  800f3c:	89 e5                	mov    %esp,%ebp
  800f3e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f41:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f48:	eb 09                	jmp    800f53 <strnlen+0x18>
		n++;
  800f4a:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f4d:	ff 45 08             	incl   0x8(%ebp)
  800f50:	ff 4d 0c             	decl   0xc(%ebp)
  800f53:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f57:	74 09                	je     800f62 <strnlen+0x27>
  800f59:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5c:	8a 00                	mov    (%eax),%al
  800f5e:	84 c0                	test   %al,%al
  800f60:	75 e8                	jne    800f4a <strnlen+0xf>
		n++;
	return n;
  800f62:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f65:	c9                   	leave  
  800f66:	c3                   	ret    

00800f67 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800f67:	55                   	push   %ebp
  800f68:	89 e5                	mov    %esp,%ebp
  800f6a:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800f6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f70:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f73:	90                   	nop
  800f74:	8b 45 08             	mov    0x8(%ebp),%eax
  800f77:	8d 50 01             	lea    0x1(%eax),%edx
  800f7a:	89 55 08             	mov    %edx,0x8(%ebp)
  800f7d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f80:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f83:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f86:	8a 12                	mov    (%edx),%dl
  800f88:	88 10                	mov    %dl,(%eax)
  800f8a:	8a 00                	mov    (%eax),%al
  800f8c:	84 c0                	test   %al,%al
  800f8e:	75 e4                	jne    800f74 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f90:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f93:	c9                   	leave  
  800f94:	c3                   	ret    

00800f95 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f95:	55                   	push   %ebp
  800f96:	89 e5                	mov    %esp,%ebp
  800f98:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800fa1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800fa8:	eb 1f                	jmp    800fc9 <strncpy+0x34>
		*dst++ = *src;
  800faa:	8b 45 08             	mov    0x8(%ebp),%eax
  800fad:	8d 50 01             	lea    0x1(%eax),%edx
  800fb0:	89 55 08             	mov    %edx,0x8(%ebp)
  800fb3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fb6:	8a 12                	mov    (%edx),%dl
  800fb8:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800fba:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fbd:	8a 00                	mov    (%eax),%al
  800fbf:	84 c0                	test   %al,%al
  800fc1:	74 03                	je     800fc6 <strncpy+0x31>
			src++;
  800fc3:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800fc6:	ff 45 fc             	incl   -0x4(%ebp)
  800fc9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fcc:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fcf:	72 d9                	jb     800faa <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800fd1:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800fd4:	c9                   	leave  
  800fd5:	c3                   	ret    

00800fd6 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800fd6:	55                   	push   %ebp
  800fd7:	89 e5                	mov    %esp,%ebp
  800fd9:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800fdc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fdf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800fe2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fe6:	74 30                	je     801018 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800fe8:	eb 16                	jmp    801000 <strlcpy+0x2a>
			*dst++ = *src++;
  800fea:	8b 45 08             	mov    0x8(%ebp),%eax
  800fed:	8d 50 01             	lea    0x1(%eax),%edx
  800ff0:	89 55 08             	mov    %edx,0x8(%ebp)
  800ff3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ff6:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ff9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ffc:	8a 12                	mov    (%edx),%dl
  800ffe:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801000:	ff 4d 10             	decl   0x10(%ebp)
  801003:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801007:	74 09                	je     801012 <strlcpy+0x3c>
  801009:	8b 45 0c             	mov    0xc(%ebp),%eax
  80100c:	8a 00                	mov    (%eax),%al
  80100e:	84 c0                	test   %al,%al
  801010:	75 d8                	jne    800fea <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801012:	8b 45 08             	mov    0x8(%ebp),%eax
  801015:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801018:	8b 55 08             	mov    0x8(%ebp),%edx
  80101b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80101e:	29 c2                	sub    %eax,%edx
  801020:	89 d0                	mov    %edx,%eax
}
  801022:	c9                   	leave  
  801023:	c3                   	ret    

00801024 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801024:	55                   	push   %ebp
  801025:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801027:	eb 06                	jmp    80102f <strcmp+0xb>
		p++, q++;
  801029:	ff 45 08             	incl   0x8(%ebp)
  80102c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80102f:	8b 45 08             	mov    0x8(%ebp),%eax
  801032:	8a 00                	mov    (%eax),%al
  801034:	84 c0                	test   %al,%al
  801036:	74 0e                	je     801046 <strcmp+0x22>
  801038:	8b 45 08             	mov    0x8(%ebp),%eax
  80103b:	8a 10                	mov    (%eax),%dl
  80103d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801040:	8a 00                	mov    (%eax),%al
  801042:	38 c2                	cmp    %al,%dl
  801044:	74 e3                	je     801029 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801046:	8b 45 08             	mov    0x8(%ebp),%eax
  801049:	8a 00                	mov    (%eax),%al
  80104b:	0f b6 d0             	movzbl %al,%edx
  80104e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801051:	8a 00                	mov    (%eax),%al
  801053:	0f b6 c0             	movzbl %al,%eax
  801056:	29 c2                	sub    %eax,%edx
  801058:	89 d0                	mov    %edx,%eax
}
  80105a:	5d                   	pop    %ebp
  80105b:	c3                   	ret    

0080105c <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80105c:	55                   	push   %ebp
  80105d:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80105f:	eb 09                	jmp    80106a <strncmp+0xe>
		n--, p++, q++;
  801061:	ff 4d 10             	decl   0x10(%ebp)
  801064:	ff 45 08             	incl   0x8(%ebp)
  801067:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80106a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80106e:	74 17                	je     801087 <strncmp+0x2b>
  801070:	8b 45 08             	mov    0x8(%ebp),%eax
  801073:	8a 00                	mov    (%eax),%al
  801075:	84 c0                	test   %al,%al
  801077:	74 0e                	je     801087 <strncmp+0x2b>
  801079:	8b 45 08             	mov    0x8(%ebp),%eax
  80107c:	8a 10                	mov    (%eax),%dl
  80107e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801081:	8a 00                	mov    (%eax),%al
  801083:	38 c2                	cmp    %al,%dl
  801085:	74 da                	je     801061 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801087:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80108b:	75 07                	jne    801094 <strncmp+0x38>
		return 0;
  80108d:	b8 00 00 00 00       	mov    $0x0,%eax
  801092:	eb 14                	jmp    8010a8 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801094:	8b 45 08             	mov    0x8(%ebp),%eax
  801097:	8a 00                	mov    (%eax),%al
  801099:	0f b6 d0             	movzbl %al,%edx
  80109c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80109f:	8a 00                	mov    (%eax),%al
  8010a1:	0f b6 c0             	movzbl %al,%eax
  8010a4:	29 c2                	sub    %eax,%edx
  8010a6:	89 d0                	mov    %edx,%eax
}
  8010a8:	5d                   	pop    %ebp
  8010a9:	c3                   	ret    

008010aa <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8010aa:	55                   	push   %ebp
  8010ab:	89 e5                	mov    %esp,%ebp
  8010ad:	83 ec 04             	sub    $0x4,%esp
  8010b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b3:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8010b6:	eb 12                	jmp    8010ca <strchr+0x20>
		if (*s == c)
  8010b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010bb:	8a 00                	mov    (%eax),%al
  8010bd:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8010c0:	75 05                	jne    8010c7 <strchr+0x1d>
			return (char *) s;
  8010c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c5:	eb 11                	jmp    8010d8 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8010c7:	ff 45 08             	incl   0x8(%ebp)
  8010ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8010cd:	8a 00                	mov    (%eax),%al
  8010cf:	84 c0                	test   %al,%al
  8010d1:	75 e5                	jne    8010b8 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8010d3:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010d8:	c9                   	leave  
  8010d9:	c3                   	ret    

008010da <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8010da:	55                   	push   %ebp
  8010db:	89 e5                	mov    %esp,%ebp
  8010dd:	83 ec 04             	sub    $0x4,%esp
  8010e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e3:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8010e6:	eb 0d                	jmp    8010f5 <strfind+0x1b>
		if (*s == c)
  8010e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010eb:	8a 00                	mov    (%eax),%al
  8010ed:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8010f0:	74 0e                	je     801100 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8010f2:	ff 45 08             	incl   0x8(%ebp)
  8010f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f8:	8a 00                	mov    (%eax),%al
  8010fa:	84 c0                	test   %al,%al
  8010fc:	75 ea                	jne    8010e8 <strfind+0xe>
  8010fe:	eb 01                	jmp    801101 <strfind+0x27>
		if (*s == c)
			break;
  801100:	90                   	nop
	return (char *) s;
  801101:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801104:	c9                   	leave  
  801105:	c3                   	ret    

00801106 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801106:	55                   	push   %ebp
  801107:	89 e5                	mov    %esp,%ebp
  801109:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80110c:	8b 45 08             	mov    0x8(%ebp),%eax
  80110f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801112:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801116:	76 63                	jbe    80117b <memset+0x75>
		uint64 data_block = c;
  801118:	8b 45 0c             	mov    0xc(%ebp),%eax
  80111b:	99                   	cltd   
  80111c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80111f:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801122:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801125:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801128:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80112c:	c1 e0 08             	shl    $0x8,%eax
  80112f:	09 45 f0             	or     %eax,-0x10(%ebp)
  801132:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801135:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801138:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80113b:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80113f:	c1 e0 10             	shl    $0x10,%eax
  801142:	09 45 f0             	or     %eax,-0x10(%ebp)
  801145:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801148:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80114b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80114e:	89 c2                	mov    %eax,%edx
  801150:	b8 00 00 00 00       	mov    $0x0,%eax
  801155:	09 45 f0             	or     %eax,-0x10(%ebp)
  801158:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80115b:	eb 18                	jmp    801175 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80115d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801160:	8d 41 08             	lea    0x8(%ecx),%eax
  801163:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801166:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801169:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80116c:	89 01                	mov    %eax,(%ecx)
  80116e:	89 51 04             	mov    %edx,0x4(%ecx)
  801171:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801175:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801179:	77 e2                	ja     80115d <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80117b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80117f:	74 23                	je     8011a4 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801181:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801184:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801187:	eb 0e                	jmp    801197 <memset+0x91>
			*p8++ = (uint8)c;
  801189:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80118c:	8d 50 01             	lea    0x1(%eax),%edx
  80118f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801192:	8b 55 0c             	mov    0xc(%ebp),%edx
  801195:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801197:	8b 45 10             	mov    0x10(%ebp),%eax
  80119a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80119d:	89 55 10             	mov    %edx,0x10(%ebp)
  8011a0:	85 c0                	test   %eax,%eax
  8011a2:	75 e5                	jne    801189 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8011a4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011a7:	c9                   	leave  
  8011a8:	c3                   	ret    

008011a9 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8011a9:	55                   	push   %ebp
  8011aa:	89 e5                	mov    %esp,%ebp
  8011ac:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8011af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011b2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8011b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8011bb:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011bf:	76 24                	jbe    8011e5 <memcpy+0x3c>
		while(n >= 8){
  8011c1:	eb 1c                	jmp    8011df <memcpy+0x36>
			*d64 = *s64;
  8011c3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011c6:	8b 50 04             	mov    0x4(%eax),%edx
  8011c9:	8b 00                	mov    (%eax),%eax
  8011cb:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8011ce:	89 01                	mov    %eax,(%ecx)
  8011d0:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8011d3:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8011d7:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8011db:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8011df:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011e3:	77 de                	ja     8011c3 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8011e5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011e9:	74 31                	je     80121c <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8011eb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011ee:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8011f1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011f4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8011f7:	eb 16                	jmp    80120f <memcpy+0x66>
			*d8++ = *s8++;
  8011f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011fc:	8d 50 01             	lea    0x1(%eax),%edx
  8011ff:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801202:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801205:	8d 4a 01             	lea    0x1(%edx),%ecx
  801208:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80120b:	8a 12                	mov    (%edx),%dl
  80120d:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80120f:	8b 45 10             	mov    0x10(%ebp),%eax
  801212:	8d 50 ff             	lea    -0x1(%eax),%edx
  801215:	89 55 10             	mov    %edx,0x10(%ebp)
  801218:	85 c0                	test   %eax,%eax
  80121a:	75 dd                	jne    8011f9 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80121c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80121f:	c9                   	leave  
  801220:	c3                   	ret    

00801221 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801221:	55                   	push   %ebp
  801222:	89 e5                	mov    %esp,%ebp
  801224:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801227:	8b 45 0c             	mov    0xc(%ebp),%eax
  80122a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80122d:	8b 45 08             	mov    0x8(%ebp),%eax
  801230:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801233:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801236:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801239:	73 50                	jae    80128b <memmove+0x6a>
  80123b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80123e:	8b 45 10             	mov    0x10(%ebp),%eax
  801241:	01 d0                	add    %edx,%eax
  801243:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801246:	76 43                	jbe    80128b <memmove+0x6a>
		s += n;
  801248:	8b 45 10             	mov    0x10(%ebp),%eax
  80124b:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80124e:	8b 45 10             	mov    0x10(%ebp),%eax
  801251:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801254:	eb 10                	jmp    801266 <memmove+0x45>
			*--d = *--s;
  801256:	ff 4d f8             	decl   -0x8(%ebp)
  801259:	ff 4d fc             	decl   -0x4(%ebp)
  80125c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80125f:	8a 10                	mov    (%eax),%dl
  801261:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801264:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801266:	8b 45 10             	mov    0x10(%ebp),%eax
  801269:	8d 50 ff             	lea    -0x1(%eax),%edx
  80126c:	89 55 10             	mov    %edx,0x10(%ebp)
  80126f:	85 c0                	test   %eax,%eax
  801271:	75 e3                	jne    801256 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801273:	eb 23                	jmp    801298 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801275:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801278:	8d 50 01             	lea    0x1(%eax),%edx
  80127b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80127e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801281:	8d 4a 01             	lea    0x1(%edx),%ecx
  801284:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801287:	8a 12                	mov    (%edx),%dl
  801289:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80128b:	8b 45 10             	mov    0x10(%ebp),%eax
  80128e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801291:	89 55 10             	mov    %edx,0x10(%ebp)
  801294:	85 c0                	test   %eax,%eax
  801296:	75 dd                	jne    801275 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801298:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80129b:	c9                   	leave  
  80129c:	c3                   	ret    

0080129d <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80129d:	55                   	push   %ebp
  80129e:	89 e5                	mov    %esp,%ebp
  8012a0:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8012a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8012a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ac:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8012af:	eb 2a                	jmp    8012db <memcmp+0x3e>
		if (*s1 != *s2)
  8012b1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012b4:	8a 10                	mov    (%eax),%dl
  8012b6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012b9:	8a 00                	mov    (%eax),%al
  8012bb:	38 c2                	cmp    %al,%dl
  8012bd:	74 16                	je     8012d5 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8012bf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012c2:	8a 00                	mov    (%eax),%al
  8012c4:	0f b6 d0             	movzbl %al,%edx
  8012c7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ca:	8a 00                	mov    (%eax),%al
  8012cc:	0f b6 c0             	movzbl %al,%eax
  8012cf:	29 c2                	sub    %eax,%edx
  8012d1:	89 d0                	mov    %edx,%eax
  8012d3:	eb 18                	jmp    8012ed <memcmp+0x50>
		s1++, s2++;
  8012d5:	ff 45 fc             	incl   -0x4(%ebp)
  8012d8:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8012db:	8b 45 10             	mov    0x10(%ebp),%eax
  8012de:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012e1:	89 55 10             	mov    %edx,0x10(%ebp)
  8012e4:	85 c0                	test   %eax,%eax
  8012e6:	75 c9                	jne    8012b1 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8012e8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8012ed:	c9                   	leave  
  8012ee:	c3                   	ret    

008012ef <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8012ef:	55                   	push   %ebp
  8012f0:	89 e5                	mov    %esp,%ebp
  8012f2:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8012f5:	8b 55 08             	mov    0x8(%ebp),%edx
  8012f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8012fb:	01 d0                	add    %edx,%eax
  8012fd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801300:	eb 15                	jmp    801317 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801302:	8b 45 08             	mov    0x8(%ebp),%eax
  801305:	8a 00                	mov    (%eax),%al
  801307:	0f b6 d0             	movzbl %al,%edx
  80130a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80130d:	0f b6 c0             	movzbl %al,%eax
  801310:	39 c2                	cmp    %eax,%edx
  801312:	74 0d                	je     801321 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801314:	ff 45 08             	incl   0x8(%ebp)
  801317:	8b 45 08             	mov    0x8(%ebp),%eax
  80131a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80131d:	72 e3                	jb     801302 <memfind+0x13>
  80131f:	eb 01                	jmp    801322 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801321:	90                   	nop
	return (void *) s;
  801322:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801325:	c9                   	leave  
  801326:	c3                   	ret    

00801327 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801327:	55                   	push   %ebp
  801328:	89 e5                	mov    %esp,%ebp
  80132a:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80132d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801334:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80133b:	eb 03                	jmp    801340 <strtol+0x19>
		s++;
  80133d:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801340:	8b 45 08             	mov    0x8(%ebp),%eax
  801343:	8a 00                	mov    (%eax),%al
  801345:	3c 20                	cmp    $0x20,%al
  801347:	74 f4                	je     80133d <strtol+0x16>
  801349:	8b 45 08             	mov    0x8(%ebp),%eax
  80134c:	8a 00                	mov    (%eax),%al
  80134e:	3c 09                	cmp    $0x9,%al
  801350:	74 eb                	je     80133d <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801352:	8b 45 08             	mov    0x8(%ebp),%eax
  801355:	8a 00                	mov    (%eax),%al
  801357:	3c 2b                	cmp    $0x2b,%al
  801359:	75 05                	jne    801360 <strtol+0x39>
		s++;
  80135b:	ff 45 08             	incl   0x8(%ebp)
  80135e:	eb 13                	jmp    801373 <strtol+0x4c>
	else if (*s == '-')
  801360:	8b 45 08             	mov    0x8(%ebp),%eax
  801363:	8a 00                	mov    (%eax),%al
  801365:	3c 2d                	cmp    $0x2d,%al
  801367:	75 0a                	jne    801373 <strtol+0x4c>
		s++, neg = 1;
  801369:	ff 45 08             	incl   0x8(%ebp)
  80136c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801373:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801377:	74 06                	je     80137f <strtol+0x58>
  801379:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80137d:	75 20                	jne    80139f <strtol+0x78>
  80137f:	8b 45 08             	mov    0x8(%ebp),%eax
  801382:	8a 00                	mov    (%eax),%al
  801384:	3c 30                	cmp    $0x30,%al
  801386:	75 17                	jne    80139f <strtol+0x78>
  801388:	8b 45 08             	mov    0x8(%ebp),%eax
  80138b:	40                   	inc    %eax
  80138c:	8a 00                	mov    (%eax),%al
  80138e:	3c 78                	cmp    $0x78,%al
  801390:	75 0d                	jne    80139f <strtol+0x78>
		s += 2, base = 16;
  801392:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801396:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80139d:	eb 28                	jmp    8013c7 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80139f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8013a3:	75 15                	jne    8013ba <strtol+0x93>
  8013a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a8:	8a 00                	mov    (%eax),%al
  8013aa:	3c 30                	cmp    $0x30,%al
  8013ac:	75 0c                	jne    8013ba <strtol+0x93>
		s++, base = 8;
  8013ae:	ff 45 08             	incl   0x8(%ebp)
  8013b1:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8013b8:	eb 0d                	jmp    8013c7 <strtol+0xa0>
	else if (base == 0)
  8013ba:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8013be:	75 07                	jne    8013c7 <strtol+0xa0>
		base = 10;
  8013c0:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8013c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ca:	8a 00                	mov    (%eax),%al
  8013cc:	3c 2f                	cmp    $0x2f,%al
  8013ce:	7e 19                	jle    8013e9 <strtol+0xc2>
  8013d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d3:	8a 00                	mov    (%eax),%al
  8013d5:	3c 39                	cmp    $0x39,%al
  8013d7:	7f 10                	jg     8013e9 <strtol+0xc2>
			dig = *s - '0';
  8013d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013dc:	8a 00                	mov    (%eax),%al
  8013de:	0f be c0             	movsbl %al,%eax
  8013e1:	83 e8 30             	sub    $0x30,%eax
  8013e4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013e7:	eb 42                	jmp    80142b <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8013e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ec:	8a 00                	mov    (%eax),%al
  8013ee:	3c 60                	cmp    $0x60,%al
  8013f0:	7e 19                	jle    80140b <strtol+0xe4>
  8013f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f5:	8a 00                	mov    (%eax),%al
  8013f7:	3c 7a                	cmp    $0x7a,%al
  8013f9:	7f 10                	jg     80140b <strtol+0xe4>
			dig = *s - 'a' + 10;
  8013fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8013fe:	8a 00                	mov    (%eax),%al
  801400:	0f be c0             	movsbl %al,%eax
  801403:	83 e8 57             	sub    $0x57,%eax
  801406:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801409:	eb 20                	jmp    80142b <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80140b:	8b 45 08             	mov    0x8(%ebp),%eax
  80140e:	8a 00                	mov    (%eax),%al
  801410:	3c 40                	cmp    $0x40,%al
  801412:	7e 39                	jle    80144d <strtol+0x126>
  801414:	8b 45 08             	mov    0x8(%ebp),%eax
  801417:	8a 00                	mov    (%eax),%al
  801419:	3c 5a                	cmp    $0x5a,%al
  80141b:	7f 30                	jg     80144d <strtol+0x126>
			dig = *s - 'A' + 10;
  80141d:	8b 45 08             	mov    0x8(%ebp),%eax
  801420:	8a 00                	mov    (%eax),%al
  801422:	0f be c0             	movsbl %al,%eax
  801425:	83 e8 37             	sub    $0x37,%eax
  801428:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80142b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80142e:	3b 45 10             	cmp    0x10(%ebp),%eax
  801431:	7d 19                	jge    80144c <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801433:	ff 45 08             	incl   0x8(%ebp)
  801436:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801439:	0f af 45 10          	imul   0x10(%ebp),%eax
  80143d:	89 c2                	mov    %eax,%edx
  80143f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801442:	01 d0                	add    %edx,%eax
  801444:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801447:	e9 7b ff ff ff       	jmp    8013c7 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80144c:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80144d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801451:	74 08                	je     80145b <strtol+0x134>
		*endptr = (char *) s;
  801453:	8b 45 0c             	mov    0xc(%ebp),%eax
  801456:	8b 55 08             	mov    0x8(%ebp),%edx
  801459:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80145b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80145f:	74 07                	je     801468 <strtol+0x141>
  801461:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801464:	f7 d8                	neg    %eax
  801466:	eb 03                	jmp    80146b <strtol+0x144>
  801468:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80146b:	c9                   	leave  
  80146c:	c3                   	ret    

0080146d <ltostr>:

void
ltostr(long value, char *str)
{
  80146d:	55                   	push   %ebp
  80146e:	89 e5                	mov    %esp,%ebp
  801470:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801473:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80147a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801481:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801485:	79 13                	jns    80149a <ltostr+0x2d>
	{
		neg = 1;
  801487:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80148e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801491:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801494:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801497:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80149a:	8b 45 08             	mov    0x8(%ebp),%eax
  80149d:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8014a2:	99                   	cltd   
  8014a3:	f7 f9                	idiv   %ecx
  8014a5:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8014a8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014ab:	8d 50 01             	lea    0x1(%eax),%edx
  8014ae:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8014b1:	89 c2                	mov    %eax,%edx
  8014b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b6:	01 d0                	add    %edx,%eax
  8014b8:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8014bb:	83 c2 30             	add    $0x30,%edx
  8014be:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8014c0:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8014c3:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8014c8:	f7 e9                	imul   %ecx
  8014ca:	c1 fa 02             	sar    $0x2,%edx
  8014cd:	89 c8                	mov    %ecx,%eax
  8014cf:	c1 f8 1f             	sar    $0x1f,%eax
  8014d2:	29 c2                	sub    %eax,%edx
  8014d4:	89 d0                	mov    %edx,%eax
  8014d6:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8014d9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8014dd:	75 bb                	jne    80149a <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8014df:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8014e6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014e9:	48                   	dec    %eax
  8014ea:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8014ed:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8014f1:	74 3d                	je     801530 <ltostr+0xc3>
		start = 1 ;
  8014f3:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8014fa:	eb 34                	jmp    801530 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8014fc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801502:	01 d0                	add    %edx,%eax
  801504:	8a 00                	mov    (%eax),%al
  801506:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801509:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80150c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80150f:	01 c2                	add    %eax,%edx
  801511:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801514:	8b 45 0c             	mov    0xc(%ebp),%eax
  801517:	01 c8                	add    %ecx,%eax
  801519:	8a 00                	mov    (%eax),%al
  80151b:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80151d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801520:	8b 45 0c             	mov    0xc(%ebp),%eax
  801523:	01 c2                	add    %eax,%edx
  801525:	8a 45 eb             	mov    -0x15(%ebp),%al
  801528:	88 02                	mov    %al,(%edx)
		start++ ;
  80152a:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80152d:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801530:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801533:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801536:	7c c4                	jl     8014fc <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801538:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80153b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80153e:	01 d0                	add    %edx,%eax
  801540:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801543:	90                   	nop
  801544:	c9                   	leave  
  801545:	c3                   	ret    

00801546 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801546:	55                   	push   %ebp
  801547:	89 e5                	mov    %esp,%ebp
  801549:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80154c:	ff 75 08             	pushl  0x8(%ebp)
  80154f:	e8 c4 f9 ff ff       	call   800f18 <strlen>
  801554:	83 c4 04             	add    $0x4,%esp
  801557:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80155a:	ff 75 0c             	pushl  0xc(%ebp)
  80155d:	e8 b6 f9 ff ff       	call   800f18 <strlen>
  801562:	83 c4 04             	add    $0x4,%esp
  801565:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801568:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80156f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801576:	eb 17                	jmp    80158f <strcconcat+0x49>
		final[s] = str1[s] ;
  801578:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80157b:	8b 45 10             	mov    0x10(%ebp),%eax
  80157e:	01 c2                	add    %eax,%edx
  801580:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801583:	8b 45 08             	mov    0x8(%ebp),%eax
  801586:	01 c8                	add    %ecx,%eax
  801588:	8a 00                	mov    (%eax),%al
  80158a:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80158c:	ff 45 fc             	incl   -0x4(%ebp)
  80158f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801592:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801595:	7c e1                	jl     801578 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801597:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80159e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8015a5:	eb 1f                	jmp    8015c6 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8015a7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015aa:	8d 50 01             	lea    0x1(%eax),%edx
  8015ad:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8015b0:	89 c2                	mov    %eax,%edx
  8015b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8015b5:	01 c2                	add    %eax,%edx
  8015b7:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8015ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015bd:	01 c8                	add    %ecx,%eax
  8015bf:	8a 00                	mov    (%eax),%al
  8015c1:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8015c3:	ff 45 f8             	incl   -0x8(%ebp)
  8015c6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015c9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8015cc:	7c d9                	jl     8015a7 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8015ce:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8015d4:	01 d0                	add    %edx,%eax
  8015d6:	c6 00 00             	movb   $0x0,(%eax)
}
  8015d9:	90                   	nop
  8015da:	c9                   	leave  
  8015db:	c3                   	ret    

008015dc <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8015dc:	55                   	push   %ebp
  8015dd:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8015df:	8b 45 14             	mov    0x14(%ebp),%eax
  8015e2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8015e8:	8b 45 14             	mov    0x14(%ebp),%eax
  8015eb:	8b 00                	mov    (%eax),%eax
  8015ed:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8015f7:	01 d0                	add    %edx,%eax
  8015f9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015ff:	eb 0c                	jmp    80160d <strsplit+0x31>
			*string++ = 0;
  801601:	8b 45 08             	mov    0x8(%ebp),%eax
  801604:	8d 50 01             	lea    0x1(%eax),%edx
  801607:	89 55 08             	mov    %edx,0x8(%ebp)
  80160a:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80160d:	8b 45 08             	mov    0x8(%ebp),%eax
  801610:	8a 00                	mov    (%eax),%al
  801612:	84 c0                	test   %al,%al
  801614:	74 18                	je     80162e <strsplit+0x52>
  801616:	8b 45 08             	mov    0x8(%ebp),%eax
  801619:	8a 00                	mov    (%eax),%al
  80161b:	0f be c0             	movsbl %al,%eax
  80161e:	50                   	push   %eax
  80161f:	ff 75 0c             	pushl  0xc(%ebp)
  801622:	e8 83 fa ff ff       	call   8010aa <strchr>
  801627:	83 c4 08             	add    $0x8,%esp
  80162a:	85 c0                	test   %eax,%eax
  80162c:	75 d3                	jne    801601 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80162e:	8b 45 08             	mov    0x8(%ebp),%eax
  801631:	8a 00                	mov    (%eax),%al
  801633:	84 c0                	test   %al,%al
  801635:	74 5a                	je     801691 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801637:	8b 45 14             	mov    0x14(%ebp),%eax
  80163a:	8b 00                	mov    (%eax),%eax
  80163c:	83 f8 0f             	cmp    $0xf,%eax
  80163f:	75 07                	jne    801648 <strsplit+0x6c>
		{
			return 0;
  801641:	b8 00 00 00 00       	mov    $0x0,%eax
  801646:	eb 66                	jmp    8016ae <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801648:	8b 45 14             	mov    0x14(%ebp),%eax
  80164b:	8b 00                	mov    (%eax),%eax
  80164d:	8d 48 01             	lea    0x1(%eax),%ecx
  801650:	8b 55 14             	mov    0x14(%ebp),%edx
  801653:	89 0a                	mov    %ecx,(%edx)
  801655:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80165c:	8b 45 10             	mov    0x10(%ebp),%eax
  80165f:	01 c2                	add    %eax,%edx
  801661:	8b 45 08             	mov    0x8(%ebp),%eax
  801664:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801666:	eb 03                	jmp    80166b <strsplit+0x8f>
			string++;
  801668:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80166b:	8b 45 08             	mov    0x8(%ebp),%eax
  80166e:	8a 00                	mov    (%eax),%al
  801670:	84 c0                	test   %al,%al
  801672:	74 8b                	je     8015ff <strsplit+0x23>
  801674:	8b 45 08             	mov    0x8(%ebp),%eax
  801677:	8a 00                	mov    (%eax),%al
  801679:	0f be c0             	movsbl %al,%eax
  80167c:	50                   	push   %eax
  80167d:	ff 75 0c             	pushl  0xc(%ebp)
  801680:	e8 25 fa ff ff       	call   8010aa <strchr>
  801685:	83 c4 08             	add    $0x8,%esp
  801688:	85 c0                	test   %eax,%eax
  80168a:	74 dc                	je     801668 <strsplit+0x8c>
			string++;
	}
  80168c:	e9 6e ff ff ff       	jmp    8015ff <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801691:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801692:	8b 45 14             	mov    0x14(%ebp),%eax
  801695:	8b 00                	mov    (%eax),%eax
  801697:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80169e:	8b 45 10             	mov    0x10(%ebp),%eax
  8016a1:	01 d0                	add    %edx,%eax
  8016a3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8016a9:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8016ae:	c9                   	leave  
  8016af:	c3                   	ret    

008016b0 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8016b0:	55                   	push   %ebp
  8016b1:	89 e5                	mov    %esp,%ebp
  8016b3:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8016b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8016bc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8016c3:	eb 4a                	jmp    80170f <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8016c5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016cb:	01 c2                	add    %eax,%edx
  8016cd:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d3:	01 c8                	add    %ecx,%eax
  8016d5:	8a 00                	mov    (%eax),%al
  8016d7:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8016d9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016df:	01 d0                	add    %edx,%eax
  8016e1:	8a 00                	mov    (%eax),%al
  8016e3:	3c 40                	cmp    $0x40,%al
  8016e5:	7e 25                	jle    80170c <str2lower+0x5c>
  8016e7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ed:	01 d0                	add    %edx,%eax
  8016ef:	8a 00                	mov    (%eax),%al
  8016f1:	3c 5a                	cmp    $0x5a,%al
  8016f3:	7f 17                	jg     80170c <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8016f5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fb:	01 d0                	add    %edx,%eax
  8016fd:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801700:	8b 55 08             	mov    0x8(%ebp),%edx
  801703:	01 ca                	add    %ecx,%edx
  801705:	8a 12                	mov    (%edx),%dl
  801707:	83 c2 20             	add    $0x20,%edx
  80170a:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80170c:	ff 45 fc             	incl   -0x4(%ebp)
  80170f:	ff 75 0c             	pushl  0xc(%ebp)
  801712:	e8 01 f8 ff ff       	call   800f18 <strlen>
  801717:	83 c4 04             	add    $0x4,%esp
  80171a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80171d:	7f a6                	jg     8016c5 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80171f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801722:	c9                   	leave  
  801723:	c3                   	ret    

00801724 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801724:	55                   	push   %ebp
  801725:	89 e5                	mov    %esp,%ebp
  801727:	57                   	push   %edi
  801728:	56                   	push   %esi
  801729:	53                   	push   %ebx
  80172a:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80172d:	8b 45 08             	mov    0x8(%ebp),%eax
  801730:	8b 55 0c             	mov    0xc(%ebp),%edx
  801733:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801736:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801739:	8b 7d 18             	mov    0x18(%ebp),%edi
  80173c:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80173f:	cd 30                	int    $0x30
  801741:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801744:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801747:	83 c4 10             	add    $0x10,%esp
  80174a:	5b                   	pop    %ebx
  80174b:	5e                   	pop    %esi
  80174c:	5f                   	pop    %edi
  80174d:	5d                   	pop    %ebp
  80174e:	c3                   	ret    

0080174f <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80174f:	55                   	push   %ebp
  801750:	89 e5                	mov    %esp,%ebp
  801752:	83 ec 04             	sub    $0x4,%esp
  801755:	8b 45 10             	mov    0x10(%ebp),%eax
  801758:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80175b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80175e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801762:	8b 45 08             	mov    0x8(%ebp),%eax
  801765:	6a 00                	push   $0x0
  801767:	51                   	push   %ecx
  801768:	52                   	push   %edx
  801769:	ff 75 0c             	pushl  0xc(%ebp)
  80176c:	50                   	push   %eax
  80176d:	6a 00                	push   $0x0
  80176f:	e8 b0 ff ff ff       	call   801724 <syscall>
  801774:	83 c4 18             	add    $0x18,%esp
}
  801777:	90                   	nop
  801778:	c9                   	leave  
  801779:	c3                   	ret    

0080177a <sys_cgetc>:

int
sys_cgetc(void)
{
  80177a:	55                   	push   %ebp
  80177b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80177d:	6a 00                	push   $0x0
  80177f:	6a 00                	push   $0x0
  801781:	6a 00                	push   $0x0
  801783:	6a 00                	push   $0x0
  801785:	6a 00                	push   $0x0
  801787:	6a 02                	push   $0x2
  801789:	e8 96 ff ff ff       	call   801724 <syscall>
  80178e:	83 c4 18             	add    $0x18,%esp
}
  801791:	c9                   	leave  
  801792:	c3                   	ret    

00801793 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801793:	55                   	push   %ebp
  801794:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801796:	6a 00                	push   $0x0
  801798:	6a 00                	push   $0x0
  80179a:	6a 00                	push   $0x0
  80179c:	6a 00                	push   $0x0
  80179e:	6a 00                	push   $0x0
  8017a0:	6a 03                	push   $0x3
  8017a2:	e8 7d ff ff ff       	call   801724 <syscall>
  8017a7:	83 c4 18             	add    $0x18,%esp
}
  8017aa:	90                   	nop
  8017ab:	c9                   	leave  
  8017ac:	c3                   	ret    

008017ad <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8017ad:	55                   	push   %ebp
  8017ae:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8017b0:	6a 00                	push   $0x0
  8017b2:	6a 00                	push   $0x0
  8017b4:	6a 00                	push   $0x0
  8017b6:	6a 00                	push   $0x0
  8017b8:	6a 00                	push   $0x0
  8017ba:	6a 04                	push   $0x4
  8017bc:	e8 63 ff ff ff       	call   801724 <syscall>
  8017c1:	83 c4 18             	add    $0x18,%esp
}
  8017c4:	90                   	nop
  8017c5:	c9                   	leave  
  8017c6:	c3                   	ret    

008017c7 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8017c7:	55                   	push   %ebp
  8017c8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8017ca:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d0:	6a 00                	push   $0x0
  8017d2:	6a 00                	push   $0x0
  8017d4:	6a 00                	push   $0x0
  8017d6:	52                   	push   %edx
  8017d7:	50                   	push   %eax
  8017d8:	6a 08                	push   $0x8
  8017da:	e8 45 ff ff ff       	call   801724 <syscall>
  8017df:	83 c4 18             	add    $0x18,%esp
}
  8017e2:	c9                   	leave  
  8017e3:	c3                   	ret    

008017e4 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8017e4:	55                   	push   %ebp
  8017e5:	89 e5                	mov    %esp,%ebp
  8017e7:	56                   	push   %esi
  8017e8:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8017e9:	8b 75 18             	mov    0x18(%ebp),%esi
  8017ec:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8017ef:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8017f2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f8:	56                   	push   %esi
  8017f9:	53                   	push   %ebx
  8017fa:	51                   	push   %ecx
  8017fb:	52                   	push   %edx
  8017fc:	50                   	push   %eax
  8017fd:	6a 09                	push   $0x9
  8017ff:	e8 20 ff ff ff       	call   801724 <syscall>
  801804:	83 c4 18             	add    $0x18,%esp
}
  801807:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80180a:	5b                   	pop    %ebx
  80180b:	5e                   	pop    %esi
  80180c:	5d                   	pop    %ebp
  80180d:	c3                   	ret    

0080180e <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80180e:	55                   	push   %ebp
  80180f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801811:	6a 00                	push   $0x0
  801813:	6a 00                	push   $0x0
  801815:	6a 00                	push   $0x0
  801817:	6a 00                	push   $0x0
  801819:	ff 75 08             	pushl  0x8(%ebp)
  80181c:	6a 0a                	push   $0xa
  80181e:	e8 01 ff ff ff       	call   801724 <syscall>
  801823:	83 c4 18             	add    $0x18,%esp
}
  801826:	c9                   	leave  
  801827:	c3                   	ret    

00801828 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801828:	55                   	push   %ebp
  801829:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80182b:	6a 00                	push   $0x0
  80182d:	6a 00                	push   $0x0
  80182f:	6a 00                	push   $0x0
  801831:	ff 75 0c             	pushl  0xc(%ebp)
  801834:	ff 75 08             	pushl  0x8(%ebp)
  801837:	6a 0b                	push   $0xb
  801839:	e8 e6 fe ff ff       	call   801724 <syscall>
  80183e:	83 c4 18             	add    $0x18,%esp
}
  801841:	c9                   	leave  
  801842:	c3                   	ret    

00801843 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801843:	55                   	push   %ebp
  801844:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801846:	6a 00                	push   $0x0
  801848:	6a 00                	push   $0x0
  80184a:	6a 00                	push   $0x0
  80184c:	6a 00                	push   $0x0
  80184e:	6a 00                	push   $0x0
  801850:	6a 0c                	push   $0xc
  801852:	e8 cd fe ff ff       	call   801724 <syscall>
  801857:	83 c4 18             	add    $0x18,%esp
}
  80185a:	c9                   	leave  
  80185b:	c3                   	ret    

0080185c <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80185c:	55                   	push   %ebp
  80185d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80185f:	6a 00                	push   $0x0
  801861:	6a 00                	push   $0x0
  801863:	6a 00                	push   $0x0
  801865:	6a 00                	push   $0x0
  801867:	6a 00                	push   $0x0
  801869:	6a 0d                	push   $0xd
  80186b:	e8 b4 fe ff ff       	call   801724 <syscall>
  801870:	83 c4 18             	add    $0x18,%esp
}
  801873:	c9                   	leave  
  801874:	c3                   	ret    

00801875 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801875:	55                   	push   %ebp
  801876:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801878:	6a 00                	push   $0x0
  80187a:	6a 00                	push   $0x0
  80187c:	6a 00                	push   $0x0
  80187e:	6a 00                	push   $0x0
  801880:	6a 00                	push   $0x0
  801882:	6a 0e                	push   $0xe
  801884:	e8 9b fe ff ff       	call   801724 <syscall>
  801889:	83 c4 18             	add    $0x18,%esp
}
  80188c:	c9                   	leave  
  80188d:	c3                   	ret    

0080188e <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80188e:	55                   	push   %ebp
  80188f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801891:	6a 00                	push   $0x0
  801893:	6a 00                	push   $0x0
  801895:	6a 00                	push   $0x0
  801897:	6a 00                	push   $0x0
  801899:	6a 00                	push   $0x0
  80189b:	6a 0f                	push   $0xf
  80189d:	e8 82 fe ff ff       	call   801724 <syscall>
  8018a2:	83 c4 18             	add    $0x18,%esp
}
  8018a5:	c9                   	leave  
  8018a6:	c3                   	ret    

008018a7 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8018a7:	55                   	push   %ebp
  8018a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8018aa:	6a 00                	push   $0x0
  8018ac:	6a 00                	push   $0x0
  8018ae:	6a 00                	push   $0x0
  8018b0:	6a 00                	push   $0x0
  8018b2:	ff 75 08             	pushl  0x8(%ebp)
  8018b5:	6a 10                	push   $0x10
  8018b7:	e8 68 fe ff ff       	call   801724 <syscall>
  8018bc:	83 c4 18             	add    $0x18,%esp
}
  8018bf:	c9                   	leave  
  8018c0:	c3                   	ret    

008018c1 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8018c1:	55                   	push   %ebp
  8018c2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8018c4:	6a 00                	push   $0x0
  8018c6:	6a 00                	push   $0x0
  8018c8:	6a 00                	push   $0x0
  8018ca:	6a 00                	push   $0x0
  8018cc:	6a 00                	push   $0x0
  8018ce:	6a 11                	push   $0x11
  8018d0:	e8 4f fe ff ff       	call   801724 <syscall>
  8018d5:	83 c4 18             	add    $0x18,%esp
}
  8018d8:	90                   	nop
  8018d9:	c9                   	leave  
  8018da:	c3                   	ret    

008018db <sys_cputc>:

void
sys_cputc(const char c)
{
  8018db:	55                   	push   %ebp
  8018dc:	89 e5                	mov    %esp,%ebp
  8018de:	83 ec 04             	sub    $0x4,%esp
  8018e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8018e7:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018eb:	6a 00                	push   $0x0
  8018ed:	6a 00                	push   $0x0
  8018ef:	6a 00                	push   $0x0
  8018f1:	6a 00                	push   $0x0
  8018f3:	50                   	push   %eax
  8018f4:	6a 01                	push   $0x1
  8018f6:	e8 29 fe ff ff       	call   801724 <syscall>
  8018fb:	83 c4 18             	add    $0x18,%esp
}
  8018fe:	90                   	nop
  8018ff:	c9                   	leave  
  801900:	c3                   	ret    

00801901 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801901:	55                   	push   %ebp
  801902:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801904:	6a 00                	push   $0x0
  801906:	6a 00                	push   $0x0
  801908:	6a 00                	push   $0x0
  80190a:	6a 00                	push   $0x0
  80190c:	6a 00                	push   $0x0
  80190e:	6a 14                	push   $0x14
  801910:	e8 0f fe ff ff       	call   801724 <syscall>
  801915:	83 c4 18             	add    $0x18,%esp
}
  801918:	90                   	nop
  801919:	c9                   	leave  
  80191a:	c3                   	ret    

0080191b <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80191b:	55                   	push   %ebp
  80191c:	89 e5                	mov    %esp,%ebp
  80191e:	83 ec 04             	sub    $0x4,%esp
  801921:	8b 45 10             	mov    0x10(%ebp),%eax
  801924:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801927:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80192a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80192e:	8b 45 08             	mov    0x8(%ebp),%eax
  801931:	6a 00                	push   $0x0
  801933:	51                   	push   %ecx
  801934:	52                   	push   %edx
  801935:	ff 75 0c             	pushl  0xc(%ebp)
  801938:	50                   	push   %eax
  801939:	6a 15                	push   $0x15
  80193b:	e8 e4 fd ff ff       	call   801724 <syscall>
  801940:	83 c4 18             	add    $0x18,%esp
}
  801943:	c9                   	leave  
  801944:	c3                   	ret    

00801945 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801945:	55                   	push   %ebp
  801946:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801948:	8b 55 10             	mov    0x10(%ebp),%edx
  80194b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80194e:	6a 00                	push   $0x0
  801950:	6a 00                	push   $0x0
  801952:	52                   	push   %edx
  801953:	50                   	push   %eax
  801954:	ff 75 08             	pushl  0x8(%ebp)
  801957:	6a 16                	push   $0x16
  801959:	e8 c6 fd ff ff       	call   801724 <syscall>
  80195e:	83 c4 18             	add    $0x18,%esp
}
  801961:	c9                   	leave  
  801962:	c3                   	ret    

00801963 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801963:	55                   	push   %ebp
  801964:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801966:	8b 55 0c             	mov    0xc(%ebp),%edx
  801969:	8b 45 08             	mov    0x8(%ebp),%eax
  80196c:	6a 00                	push   $0x0
  80196e:	6a 00                	push   $0x0
  801970:	6a 00                	push   $0x0
  801972:	52                   	push   %edx
  801973:	50                   	push   %eax
  801974:	6a 17                	push   $0x17
  801976:	e8 a9 fd ff ff       	call   801724 <syscall>
  80197b:	83 c4 18             	add    $0x18,%esp
}
  80197e:	c9                   	leave  
  80197f:	c3                   	ret    

00801980 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801980:	55                   	push   %ebp
  801981:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801983:	8b 55 0c             	mov    0xc(%ebp),%edx
  801986:	8b 45 08             	mov    0x8(%ebp),%eax
  801989:	6a 00                	push   $0x0
  80198b:	6a 00                	push   $0x0
  80198d:	6a 00                	push   $0x0
  80198f:	52                   	push   %edx
  801990:	50                   	push   %eax
  801991:	6a 18                	push   $0x18
  801993:	e8 8c fd ff ff       	call   801724 <syscall>
  801998:	83 c4 18             	add    $0x18,%esp
}
  80199b:	c9                   	leave  
  80199c:	c3                   	ret    

0080199d <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80199d:	55                   	push   %ebp
  80199e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8019a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a3:	6a 00                	push   $0x0
  8019a5:	ff 75 14             	pushl  0x14(%ebp)
  8019a8:	ff 75 10             	pushl  0x10(%ebp)
  8019ab:	ff 75 0c             	pushl  0xc(%ebp)
  8019ae:	50                   	push   %eax
  8019af:	6a 19                	push   $0x19
  8019b1:	e8 6e fd ff ff       	call   801724 <syscall>
  8019b6:	83 c4 18             	add    $0x18,%esp
}
  8019b9:	c9                   	leave  
  8019ba:	c3                   	ret    

008019bb <sys_run_env>:

void sys_run_env(int32 envId)
{
  8019bb:	55                   	push   %ebp
  8019bc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8019be:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c1:	6a 00                	push   $0x0
  8019c3:	6a 00                	push   $0x0
  8019c5:	6a 00                	push   $0x0
  8019c7:	6a 00                	push   $0x0
  8019c9:	50                   	push   %eax
  8019ca:	6a 1a                	push   $0x1a
  8019cc:	e8 53 fd ff ff       	call   801724 <syscall>
  8019d1:	83 c4 18             	add    $0x18,%esp
}
  8019d4:	90                   	nop
  8019d5:	c9                   	leave  
  8019d6:	c3                   	ret    

008019d7 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8019d7:	55                   	push   %ebp
  8019d8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8019da:	8b 45 08             	mov    0x8(%ebp),%eax
  8019dd:	6a 00                	push   $0x0
  8019df:	6a 00                	push   $0x0
  8019e1:	6a 00                	push   $0x0
  8019e3:	6a 00                	push   $0x0
  8019e5:	50                   	push   %eax
  8019e6:	6a 1b                	push   $0x1b
  8019e8:	e8 37 fd ff ff       	call   801724 <syscall>
  8019ed:	83 c4 18             	add    $0x18,%esp
}
  8019f0:	c9                   	leave  
  8019f1:	c3                   	ret    

008019f2 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8019f2:	55                   	push   %ebp
  8019f3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8019f5:	6a 00                	push   $0x0
  8019f7:	6a 00                	push   $0x0
  8019f9:	6a 00                	push   $0x0
  8019fb:	6a 00                	push   $0x0
  8019fd:	6a 00                	push   $0x0
  8019ff:	6a 05                	push   $0x5
  801a01:	e8 1e fd ff ff       	call   801724 <syscall>
  801a06:	83 c4 18             	add    $0x18,%esp
}
  801a09:	c9                   	leave  
  801a0a:	c3                   	ret    

00801a0b <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801a0b:	55                   	push   %ebp
  801a0c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801a0e:	6a 00                	push   $0x0
  801a10:	6a 00                	push   $0x0
  801a12:	6a 00                	push   $0x0
  801a14:	6a 00                	push   $0x0
  801a16:	6a 00                	push   $0x0
  801a18:	6a 06                	push   $0x6
  801a1a:	e8 05 fd ff ff       	call   801724 <syscall>
  801a1f:	83 c4 18             	add    $0x18,%esp
}
  801a22:	c9                   	leave  
  801a23:	c3                   	ret    

00801a24 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801a24:	55                   	push   %ebp
  801a25:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801a27:	6a 00                	push   $0x0
  801a29:	6a 00                	push   $0x0
  801a2b:	6a 00                	push   $0x0
  801a2d:	6a 00                	push   $0x0
  801a2f:	6a 00                	push   $0x0
  801a31:	6a 07                	push   $0x7
  801a33:	e8 ec fc ff ff       	call   801724 <syscall>
  801a38:	83 c4 18             	add    $0x18,%esp
}
  801a3b:	c9                   	leave  
  801a3c:	c3                   	ret    

00801a3d <sys_exit_env>:


void sys_exit_env(void)
{
  801a3d:	55                   	push   %ebp
  801a3e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801a40:	6a 00                	push   $0x0
  801a42:	6a 00                	push   $0x0
  801a44:	6a 00                	push   $0x0
  801a46:	6a 00                	push   $0x0
  801a48:	6a 00                	push   $0x0
  801a4a:	6a 1c                	push   $0x1c
  801a4c:	e8 d3 fc ff ff       	call   801724 <syscall>
  801a51:	83 c4 18             	add    $0x18,%esp
}
  801a54:	90                   	nop
  801a55:	c9                   	leave  
  801a56:	c3                   	ret    

00801a57 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801a57:	55                   	push   %ebp
  801a58:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801a5a:	6a 00                	push   $0x0
  801a5c:	6a 00                	push   $0x0
  801a5e:	ff 75 10             	pushl  0x10(%ebp)
  801a61:	ff 75 0c             	pushl  0xc(%ebp)
  801a64:	ff 75 08             	pushl  0x8(%ebp)
  801a67:	6a 13                	push   $0x13
  801a69:	e8 b6 fc ff ff       	call   801724 <syscall>
  801a6e:	83 c4 18             	add    $0x18,%esp
	return ;
  801a71:	90                   	nop
}
  801a72:	c9                   	leave  
  801a73:	c3                   	ret    

00801a74 <sys_rcr2>:
uint32 sys_rcr2()
{
  801a74:	55                   	push   %ebp
  801a75:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a77:	6a 00                	push   $0x0
  801a79:	6a 00                	push   $0x0
  801a7b:	6a 00                	push   $0x0
  801a7d:	6a 00                	push   $0x0
  801a7f:	6a 00                	push   $0x0
  801a81:	6a 1e                	push   $0x1e
  801a83:	e8 9c fc ff ff       	call   801724 <syscall>
  801a88:	83 c4 18             	add    $0x18,%esp
}
  801a8b:	c9                   	leave  
  801a8c:	c3                   	ret    

00801a8d <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a8d:	55                   	push   %ebp
  801a8e:	89 e5                	mov    %esp,%ebp
  801a90:	83 ec 04             	sub    $0x4,%esp
  801a93:	8b 45 08             	mov    0x8(%ebp),%eax
  801a96:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a99:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a9d:	6a 00                	push   $0x0
  801a9f:	6a 00                	push   $0x0
  801aa1:	6a 00                	push   $0x0
  801aa3:	6a 00                	push   $0x0
  801aa5:	50                   	push   %eax
  801aa6:	6a 1f                	push   $0x1f
  801aa8:	e8 77 fc ff ff       	call   801724 <syscall>
  801aad:	83 c4 18             	add    $0x18,%esp
	return ;
  801ab0:	90                   	nop
}
  801ab1:	c9                   	leave  
  801ab2:	c3                   	ret    

00801ab3 <rsttst>:
void rsttst()
{
  801ab3:	55                   	push   %ebp
  801ab4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801ab6:	6a 00                	push   $0x0
  801ab8:	6a 00                	push   $0x0
  801aba:	6a 00                	push   $0x0
  801abc:	6a 00                	push   $0x0
  801abe:	6a 00                	push   $0x0
  801ac0:	6a 21                	push   $0x21
  801ac2:	e8 5d fc ff ff       	call   801724 <syscall>
  801ac7:	83 c4 18             	add    $0x18,%esp
	return ;
  801aca:	90                   	nop
}
  801acb:	c9                   	leave  
  801acc:	c3                   	ret    

00801acd <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801acd:	55                   	push   %ebp
  801ace:	89 e5                	mov    %esp,%ebp
  801ad0:	83 ec 04             	sub    $0x4,%esp
  801ad3:	8b 45 14             	mov    0x14(%ebp),%eax
  801ad6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801ad9:	8b 55 18             	mov    0x18(%ebp),%edx
  801adc:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801ae0:	52                   	push   %edx
  801ae1:	50                   	push   %eax
  801ae2:	ff 75 10             	pushl  0x10(%ebp)
  801ae5:	ff 75 0c             	pushl  0xc(%ebp)
  801ae8:	ff 75 08             	pushl  0x8(%ebp)
  801aeb:	6a 20                	push   $0x20
  801aed:	e8 32 fc ff ff       	call   801724 <syscall>
  801af2:	83 c4 18             	add    $0x18,%esp
	return ;
  801af5:	90                   	nop
}
  801af6:	c9                   	leave  
  801af7:	c3                   	ret    

00801af8 <chktst>:
void chktst(uint32 n)
{
  801af8:	55                   	push   %ebp
  801af9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801afb:	6a 00                	push   $0x0
  801afd:	6a 00                	push   $0x0
  801aff:	6a 00                	push   $0x0
  801b01:	6a 00                	push   $0x0
  801b03:	ff 75 08             	pushl  0x8(%ebp)
  801b06:	6a 22                	push   $0x22
  801b08:	e8 17 fc ff ff       	call   801724 <syscall>
  801b0d:	83 c4 18             	add    $0x18,%esp
	return ;
  801b10:	90                   	nop
}
  801b11:	c9                   	leave  
  801b12:	c3                   	ret    

00801b13 <inctst>:

void inctst()
{
  801b13:	55                   	push   %ebp
  801b14:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801b16:	6a 00                	push   $0x0
  801b18:	6a 00                	push   $0x0
  801b1a:	6a 00                	push   $0x0
  801b1c:	6a 00                	push   $0x0
  801b1e:	6a 00                	push   $0x0
  801b20:	6a 23                	push   $0x23
  801b22:	e8 fd fb ff ff       	call   801724 <syscall>
  801b27:	83 c4 18             	add    $0x18,%esp
	return ;
  801b2a:	90                   	nop
}
  801b2b:	c9                   	leave  
  801b2c:	c3                   	ret    

00801b2d <gettst>:
uint32 gettst()
{
  801b2d:	55                   	push   %ebp
  801b2e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801b30:	6a 00                	push   $0x0
  801b32:	6a 00                	push   $0x0
  801b34:	6a 00                	push   $0x0
  801b36:	6a 00                	push   $0x0
  801b38:	6a 00                	push   $0x0
  801b3a:	6a 24                	push   $0x24
  801b3c:	e8 e3 fb ff ff       	call   801724 <syscall>
  801b41:	83 c4 18             	add    $0x18,%esp
}
  801b44:	c9                   	leave  
  801b45:	c3                   	ret    

00801b46 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801b46:	55                   	push   %ebp
  801b47:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801b49:	6a 00                	push   $0x0
  801b4b:	6a 00                	push   $0x0
  801b4d:	6a 00                	push   $0x0
  801b4f:	6a 00                	push   $0x0
  801b51:	6a 00                	push   $0x0
  801b53:	6a 25                	push   $0x25
  801b55:	e8 ca fb ff ff       	call   801724 <syscall>
  801b5a:	83 c4 18             	add    $0x18,%esp
  801b5d:	a3 84 00 81 00       	mov    %eax,0x810084
	return uheapPlaceStrategy ;
  801b62:	a1 84 00 81 00       	mov    0x810084,%eax
}
  801b67:	c9                   	leave  
  801b68:	c3                   	ret    

00801b69 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801b69:	55                   	push   %ebp
  801b6a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801b6c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6f:	a3 84 00 81 00       	mov    %eax,0x810084
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b74:	6a 00                	push   $0x0
  801b76:	6a 00                	push   $0x0
  801b78:	6a 00                	push   $0x0
  801b7a:	6a 00                	push   $0x0
  801b7c:	ff 75 08             	pushl  0x8(%ebp)
  801b7f:	6a 26                	push   $0x26
  801b81:	e8 9e fb ff ff       	call   801724 <syscall>
  801b86:	83 c4 18             	add    $0x18,%esp
	return ;
  801b89:	90                   	nop
}
  801b8a:	c9                   	leave  
  801b8b:	c3                   	ret    

00801b8c <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b8c:	55                   	push   %ebp
  801b8d:	89 e5                	mov    %esp,%ebp
  801b8f:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b90:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b93:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b96:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b99:	8b 45 08             	mov    0x8(%ebp),%eax
  801b9c:	6a 00                	push   $0x0
  801b9e:	53                   	push   %ebx
  801b9f:	51                   	push   %ecx
  801ba0:	52                   	push   %edx
  801ba1:	50                   	push   %eax
  801ba2:	6a 27                	push   $0x27
  801ba4:	e8 7b fb ff ff       	call   801724 <syscall>
  801ba9:	83 c4 18             	add    $0x18,%esp
}
  801bac:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801baf:	c9                   	leave  
  801bb0:	c3                   	ret    

00801bb1 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801bb1:	55                   	push   %ebp
  801bb2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801bb4:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bb7:	8b 45 08             	mov    0x8(%ebp),%eax
  801bba:	6a 00                	push   $0x0
  801bbc:	6a 00                	push   $0x0
  801bbe:	6a 00                	push   $0x0
  801bc0:	52                   	push   %edx
  801bc1:	50                   	push   %eax
  801bc2:	6a 28                	push   $0x28
  801bc4:	e8 5b fb ff ff       	call   801724 <syscall>
  801bc9:	83 c4 18             	add    $0x18,%esp
}
  801bcc:	c9                   	leave  
  801bcd:	c3                   	ret    

00801bce <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801bce:	55                   	push   %ebp
  801bcf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801bd1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801bd4:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bd7:	8b 45 08             	mov    0x8(%ebp),%eax
  801bda:	6a 00                	push   $0x0
  801bdc:	51                   	push   %ecx
  801bdd:	ff 75 10             	pushl  0x10(%ebp)
  801be0:	52                   	push   %edx
  801be1:	50                   	push   %eax
  801be2:	6a 29                	push   $0x29
  801be4:	e8 3b fb ff ff       	call   801724 <syscall>
  801be9:	83 c4 18             	add    $0x18,%esp
}
  801bec:	c9                   	leave  
  801bed:	c3                   	ret    

00801bee <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801bee:	55                   	push   %ebp
  801bef:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801bf1:	6a 00                	push   $0x0
  801bf3:	6a 00                	push   $0x0
  801bf5:	ff 75 10             	pushl  0x10(%ebp)
  801bf8:	ff 75 0c             	pushl  0xc(%ebp)
  801bfb:	ff 75 08             	pushl  0x8(%ebp)
  801bfe:	6a 12                	push   $0x12
  801c00:	e8 1f fb ff ff       	call   801724 <syscall>
  801c05:	83 c4 18             	add    $0x18,%esp
	return ;
  801c08:	90                   	nop
}
  801c09:	c9                   	leave  
  801c0a:	c3                   	ret    

00801c0b <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801c0b:	55                   	push   %ebp
  801c0c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801c0e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c11:	8b 45 08             	mov    0x8(%ebp),%eax
  801c14:	6a 00                	push   $0x0
  801c16:	6a 00                	push   $0x0
  801c18:	6a 00                	push   $0x0
  801c1a:	52                   	push   %edx
  801c1b:	50                   	push   %eax
  801c1c:	6a 2a                	push   $0x2a
  801c1e:	e8 01 fb ff ff       	call   801724 <syscall>
  801c23:	83 c4 18             	add    $0x18,%esp
	return;
  801c26:	90                   	nop
}
  801c27:	c9                   	leave  
  801c28:	c3                   	ret    

00801c29 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801c29:	55                   	push   %ebp
  801c2a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801c2c:	6a 00                	push   $0x0
  801c2e:	6a 00                	push   $0x0
  801c30:	6a 00                	push   $0x0
  801c32:	6a 00                	push   $0x0
  801c34:	6a 00                	push   $0x0
  801c36:	6a 2b                	push   $0x2b
  801c38:	e8 e7 fa ff ff       	call   801724 <syscall>
  801c3d:	83 c4 18             	add    $0x18,%esp
}
  801c40:	c9                   	leave  
  801c41:	c3                   	ret    

00801c42 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801c42:	55                   	push   %ebp
  801c43:	89 e5                	mov    %esp,%ebp
  801c45:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801c48:	83 ec 04             	sub    $0x4,%esp
  801c4b:	68 28 28 80 00       	push   $0x802828
  801c50:	68 0a 01 00 00       	push   $0x10a
  801c55:	68 38 28 80 00       	push   $0x802838
  801c5a:	e8 12 e9 ff ff       	call   800571 <_panic>

00801c5f <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801c5f:	55                   	push   %ebp
  801c60:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801c62:	6a 00                	push   $0x0
  801c64:	6a 00                	push   $0x0
  801c66:	6a 00                	push   $0x0
  801c68:	ff 75 0c             	pushl  0xc(%ebp)
  801c6b:	ff 75 08             	pushl  0x8(%ebp)
  801c6e:	6a 33                	push   $0x33
  801c70:	e8 af fa ff ff       	call   801724 <syscall>
  801c75:	83 c4 18             	add    $0x18,%esp
	return;
  801c78:	90                   	nop
}
  801c79:	c9                   	leave  
  801c7a:	c3                   	ret    

00801c7b <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c7b:	55                   	push   %ebp
  801c7c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c7e:	6a 00                	push   $0x0
  801c80:	6a 00                	push   $0x0
  801c82:	6a 00                	push   $0x0
  801c84:	ff 75 0c             	pushl  0xc(%ebp)
  801c87:	ff 75 08             	pushl  0x8(%ebp)
  801c8a:	6a 34                	push   $0x34
  801c8c:	e8 93 fa ff ff       	call   801724 <syscall>
  801c91:	83 c4 18             	add    $0x18,%esp
	return ;
  801c94:	90                   	nop
}
  801c95:	c9                   	leave  
  801c96:	c3                   	ret    
  801c97:	90                   	nop

00801c98 <__udivdi3>:
  801c98:	55                   	push   %ebp
  801c99:	57                   	push   %edi
  801c9a:	56                   	push   %esi
  801c9b:	53                   	push   %ebx
  801c9c:	83 ec 1c             	sub    $0x1c,%esp
  801c9f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801ca3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801ca7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801cab:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801caf:	89 ca                	mov    %ecx,%edx
  801cb1:	89 f8                	mov    %edi,%eax
  801cb3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801cb7:	85 f6                	test   %esi,%esi
  801cb9:	75 2d                	jne    801ce8 <__udivdi3+0x50>
  801cbb:	39 cf                	cmp    %ecx,%edi
  801cbd:	77 65                	ja     801d24 <__udivdi3+0x8c>
  801cbf:	89 fd                	mov    %edi,%ebp
  801cc1:	85 ff                	test   %edi,%edi
  801cc3:	75 0b                	jne    801cd0 <__udivdi3+0x38>
  801cc5:	b8 01 00 00 00       	mov    $0x1,%eax
  801cca:	31 d2                	xor    %edx,%edx
  801ccc:	f7 f7                	div    %edi
  801cce:	89 c5                	mov    %eax,%ebp
  801cd0:	31 d2                	xor    %edx,%edx
  801cd2:	89 c8                	mov    %ecx,%eax
  801cd4:	f7 f5                	div    %ebp
  801cd6:	89 c1                	mov    %eax,%ecx
  801cd8:	89 d8                	mov    %ebx,%eax
  801cda:	f7 f5                	div    %ebp
  801cdc:	89 cf                	mov    %ecx,%edi
  801cde:	89 fa                	mov    %edi,%edx
  801ce0:	83 c4 1c             	add    $0x1c,%esp
  801ce3:	5b                   	pop    %ebx
  801ce4:	5e                   	pop    %esi
  801ce5:	5f                   	pop    %edi
  801ce6:	5d                   	pop    %ebp
  801ce7:	c3                   	ret    
  801ce8:	39 ce                	cmp    %ecx,%esi
  801cea:	77 28                	ja     801d14 <__udivdi3+0x7c>
  801cec:	0f bd fe             	bsr    %esi,%edi
  801cef:	83 f7 1f             	xor    $0x1f,%edi
  801cf2:	75 40                	jne    801d34 <__udivdi3+0x9c>
  801cf4:	39 ce                	cmp    %ecx,%esi
  801cf6:	72 0a                	jb     801d02 <__udivdi3+0x6a>
  801cf8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801cfc:	0f 87 9e 00 00 00    	ja     801da0 <__udivdi3+0x108>
  801d02:	b8 01 00 00 00       	mov    $0x1,%eax
  801d07:	89 fa                	mov    %edi,%edx
  801d09:	83 c4 1c             	add    $0x1c,%esp
  801d0c:	5b                   	pop    %ebx
  801d0d:	5e                   	pop    %esi
  801d0e:	5f                   	pop    %edi
  801d0f:	5d                   	pop    %ebp
  801d10:	c3                   	ret    
  801d11:	8d 76 00             	lea    0x0(%esi),%esi
  801d14:	31 ff                	xor    %edi,%edi
  801d16:	31 c0                	xor    %eax,%eax
  801d18:	89 fa                	mov    %edi,%edx
  801d1a:	83 c4 1c             	add    $0x1c,%esp
  801d1d:	5b                   	pop    %ebx
  801d1e:	5e                   	pop    %esi
  801d1f:	5f                   	pop    %edi
  801d20:	5d                   	pop    %ebp
  801d21:	c3                   	ret    
  801d22:	66 90                	xchg   %ax,%ax
  801d24:	89 d8                	mov    %ebx,%eax
  801d26:	f7 f7                	div    %edi
  801d28:	31 ff                	xor    %edi,%edi
  801d2a:	89 fa                	mov    %edi,%edx
  801d2c:	83 c4 1c             	add    $0x1c,%esp
  801d2f:	5b                   	pop    %ebx
  801d30:	5e                   	pop    %esi
  801d31:	5f                   	pop    %edi
  801d32:	5d                   	pop    %ebp
  801d33:	c3                   	ret    
  801d34:	bd 20 00 00 00       	mov    $0x20,%ebp
  801d39:	89 eb                	mov    %ebp,%ebx
  801d3b:	29 fb                	sub    %edi,%ebx
  801d3d:	89 f9                	mov    %edi,%ecx
  801d3f:	d3 e6                	shl    %cl,%esi
  801d41:	89 c5                	mov    %eax,%ebp
  801d43:	88 d9                	mov    %bl,%cl
  801d45:	d3 ed                	shr    %cl,%ebp
  801d47:	89 e9                	mov    %ebp,%ecx
  801d49:	09 f1                	or     %esi,%ecx
  801d4b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801d4f:	89 f9                	mov    %edi,%ecx
  801d51:	d3 e0                	shl    %cl,%eax
  801d53:	89 c5                	mov    %eax,%ebp
  801d55:	89 d6                	mov    %edx,%esi
  801d57:	88 d9                	mov    %bl,%cl
  801d59:	d3 ee                	shr    %cl,%esi
  801d5b:	89 f9                	mov    %edi,%ecx
  801d5d:	d3 e2                	shl    %cl,%edx
  801d5f:	8b 44 24 08          	mov    0x8(%esp),%eax
  801d63:	88 d9                	mov    %bl,%cl
  801d65:	d3 e8                	shr    %cl,%eax
  801d67:	09 c2                	or     %eax,%edx
  801d69:	89 d0                	mov    %edx,%eax
  801d6b:	89 f2                	mov    %esi,%edx
  801d6d:	f7 74 24 0c          	divl   0xc(%esp)
  801d71:	89 d6                	mov    %edx,%esi
  801d73:	89 c3                	mov    %eax,%ebx
  801d75:	f7 e5                	mul    %ebp
  801d77:	39 d6                	cmp    %edx,%esi
  801d79:	72 19                	jb     801d94 <__udivdi3+0xfc>
  801d7b:	74 0b                	je     801d88 <__udivdi3+0xf0>
  801d7d:	89 d8                	mov    %ebx,%eax
  801d7f:	31 ff                	xor    %edi,%edi
  801d81:	e9 58 ff ff ff       	jmp    801cde <__udivdi3+0x46>
  801d86:	66 90                	xchg   %ax,%ax
  801d88:	8b 54 24 08          	mov    0x8(%esp),%edx
  801d8c:	89 f9                	mov    %edi,%ecx
  801d8e:	d3 e2                	shl    %cl,%edx
  801d90:	39 c2                	cmp    %eax,%edx
  801d92:	73 e9                	jae    801d7d <__udivdi3+0xe5>
  801d94:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801d97:	31 ff                	xor    %edi,%edi
  801d99:	e9 40 ff ff ff       	jmp    801cde <__udivdi3+0x46>
  801d9e:	66 90                	xchg   %ax,%ax
  801da0:	31 c0                	xor    %eax,%eax
  801da2:	e9 37 ff ff ff       	jmp    801cde <__udivdi3+0x46>
  801da7:	90                   	nop

00801da8 <__umoddi3>:
  801da8:	55                   	push   %ebp
  801da9:	57                   	push   %edi
  801daa:	56                   	push   %esi
  801dab:	53                   	push   %ebx
  801dac:	83 ec 1c             	sub    $0x1c,%esp
  801daf:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801db3:	8b 74 24 34          	mov    0x34(%esp),%esi
  801db7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801dbb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801dbf:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801dc3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801dc7:	89 f3                	mov    %esi,%ebx
  801dc9:	89 fa                	mov    %edi,%edx
  801dcb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801dcf:	89 34 24             	mov    %esi,(%esp)
  801dd2:	85 c0                	test   %eax,%eax
  801dd4:	75 1a                	jne    801df0 <__umoddi3+0x48>
  801dd6:	39 f7                	cmp    %esi,%edi
  801dd8:	0f 86 a2 00 00 00    	jbe    801e80 <__umoddi3+0xd8>
  801dde:	89 c8                	mov    %ecx,%eax
  801de0:	89 f2                	mov    %esi,%edx
  801de2:	f7 f7                	div    %edi
  801de4:	89 d0                	mov    %edx,%eax
  801de6:	31 d2                	xor    %edx,%edx
  801de8:	83 c4 1c             	add    $0x1c,%esp
  801deb:	5b                   	pop    %ebx
  801dec:	5e                   	pop    %esi
  801ded:	5f                   	pop    %edi
  801dee:	5d                   	pop    %ebp
  801def:	c3                   	ret    
  801df0:	39 f0                	cmp    %esi,%eax
  801df2:	0f 87 ac 00 00 00    	ja     801ea4 <__umoddi3+0xfc>
  801df8:	0f bd e8             	bsr    %eax,%ebp
  801dfb:	83 f5 1f             	xor    $0x1f,%ebp
  801dfe:	0f 84 ac 00 00 00    	je     801eb0 <__umoddi3+0x108>
  801e04:	bf 20 00 00 00       	mov    $0x20,%edi
  801e09:	29 ef                	sub    %ebp,%edi
  801e0b:	89 fe                	mov    %edi,%esi
  801e0d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801e11:	89 e9                	mov    %ebp,%ecx
  801e13:	d3 e0                	shl    %cl,%eax
  801e15:	89 d7                	mov    %edx,%edi
  801e17:	89 f1                	mov    %esi,%ecx
  801e19:	d3 ef                	shr    %cl,%edi
  801e1b:	09 c7                	or     %eax,%edi
  801e1d:	89 e9                	mov    %ebp,%ecx
  801e1f:	d3 e2                	shl    %cl,%edx
  801e21:	89 14 24             	mov    %edx,(%esp)
  801e24:	89 d8                	mov    %ebx,%eax
  801e26:	d3 e0                	shl    %cl,%eax
  801e28:	89 c2                	mov    %eax,%edx
  801e2a:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e2e:	d3 e0                	shl    %cl,%eax
  801e30:	89 44 24 04          	mov    %eax,0x4(%esp)
  801e34:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e38:	89 f1                	mov    %esi,%ecx
  801e3a:	d3 e8                	shr    %cl,%eax
  801e3c:	09 d0                	or     %edx,%eax
  801e3e:	d3 eb                	shr    %cl,%ebx
  801e40:	89 da                	mov    %ebx,%edx
  801e42:	f7 f7                	div    %edi
  801e44:	89 d3                	mov    %edx,%ebx
  801e46:	f7 24 24             	mull   (%esp)
  801e49:	89 c6                	mov    %eax,%esi
  801e4b:	89 d1                	mov    %edx,%ecx
  801e4d:	39 d3                	cmp    %edx,%ebx
  801e4f:	0f 82 87 00 00 00    	jb     801edc <__umoddi3+0x134>
  801e55:	0f 84 91 00 00 00    	je     801eec <__umoddi3+0x144>
  801e5b:	8b 54 24 04          	mov    0x4(%esp),%edx
  801e5f:	29 f2                	sub    %esi,%edx
  801e61:	19 cb                	sbb    %ecx,%ebx
  801e63:	89 d8                	mov    %ebx,%eax
  801e65:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801e69:	d3 e0                	shl    %cl,%eax
  801e6b:	89 e9                	mov    %ebp,%ecx
  801e6d:	d3 ea                	shr    %cl,%edx
  801e6f:	09 d0                	or     %edx,%eax
  801e71:	89 e9                	mov    %ebp,%ecx
  801e73:	d3 eb                	shr    %cl,%ebx
  801e75:	89 da                	mov    %ebx,%edx
  801e77:	83 c4 1c             	add    $0x1c,%esp
  801e7a:	5b                   	pop    %ebx
  801e7b:	5e                   	pop    %esi
  801e7c:	5f                   	pop    %edi
  801e7d:	5d                   	pop    %ebp
  801e7e:	c3                   	ret    
  801e7f:	90                   	nop
  801e80:	89 fd                	mov    %edi,%ebp
  801e82:	85 ff                	test   %edi,%edi
  801e84:	75 0b                	jne    801e91 <__umoddi3+0xe9>
  801e86:	b8 01 00 00 00       	mov    $0x1,%eax
  801e8b:	31 d2                	xor    %edx,%edx
  801e8d:	f7 f7                	div    %edi
  801e8f:	89 c5                	mov    %eax,%ebp
  801e91:	89 f0                	mov    %esi,%eax
  801e93:	31 d2                	xor    %edx,%edx
  801e95:	f7 f5                	div    %ebp
  801e97:	89 c8                	mov    %ecx,%eax
  801e99:	f7 f5                	div    %ebp
  801e9b:	89 d0                	mov    %edx,%eax
  801e9d:	e9 44 ff ff ff       	jmp    801de6 <__umoddi3+0x3e>
  801ea2:	66 90                	xchg   %ax,%ax
  801ea4:	89 c8                	mov    %ecx,%eax
  801ea6:	89 f2                	mov    %esi,%edx
  801ea8:	83 c4 1c             	add    $0x1c,%esp
  801eab:	5b                   	pop    %ebx
  801eac:	5e                   	pop    %esi
  801ead:	5f                   	pop    %edi
  801eae:	5d                   	pop    %ebp
  801eaf:	c3                   	ret    
  801eb0:	3b 04 24             	cmp    (%esp),%eax
  801eb3:	72 06                	jb     801ebb <__umoddi3+0x113>
  801eb5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801eb9:	77 0f                	ja     801eca <__umoddi3+0x122>
  801ebb:	89 f2                	mov    %esi,%edx
  801ebd:	29 f9                	sub    %edi,%ecx
  801ebf:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801ec3:	89 14 24             	mov    %edx,(%esp)
  801ec6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801eca:	8b 44 24 04          	mov    0x4(%esp),%eax
  801ece:	8b 14 24             	mov    (%esp),%edx
  801ed1:	83 c4 1c             	add    $0x1c,%esp
  801ed4:	5b                   	pop    %ebx
  801ed5:	5e                   	pop    %esi
  801ed6:	5f                   	pop    %edi
  801ed7:	5d                   	pop    %ebp
  801ed8:	c3                   	ret    
  801ed9:	8d 76 00             	lea    0x0(%esi),%esi
  801edc:	2b 04 24             	sub    (%esp),%eax
  801edf:	19 fa                	sbb    %edi,%edx
  801ee1:	89 d1                	mov    %edx,%ecx
  801ee3:	89 c6                	mov    %eax,%esi
  801ee5:	e9 71 ff ff ff       	jmp    801e5b <__umoddi3+0xb3>
  801eea:	66 90                	xchg   %ax,%ax
  801eec:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801ef0:	72 ea                	jb     801edc <__umoddi3+0x134>
  801ef2:	89 d9                	mov    %ebx,%ecx
  801ef4:	e9 62 ff ff ff       	jmp    801e5b <__umoddi3+0xb3>
