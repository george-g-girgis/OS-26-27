
obj/user/tst_placement:     file format elf32-i386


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
  800031:	e8 df 05 00 00       	call   800615 <libmain>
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
  80003c:	81 ec 84 00 00 01    	sub    $0x1000084,%esp
#if USE_KHEAP
	//	cprintf_colored(TEXT_cyan,"envID = %d\n",envID);
	printStats = 0;
  800042:	c7 05 3c 30 80 00 00 	movl   $0x0,0x80303c
  800049:	00 00 00 

	char arr[PAGE_SIZE*1024*4];
	bool found ;
	cprintf_colored(TEXT_cyan,"STEP 0: checking Initial WS entries ...\n");
  80004c:	83 ec 08             	sub    $0x8,%esp
  80004f:	68 20 22 80 00       	push   $0x802220
  800054:	6a 03                	push   $0x3
  800056:	e8 31 0b 00 00       	call   800b8c <cprintf_colored>
  80005b:	83 c4 10             	add    $0x10,%esp
	{
		found = sys_check_WS_list(expectedInitialVAs, 15, 0, 1);
  80005e:	6a 01                	push   $0x1
  800060:	6a 00                	push   $0x0
  800062:	6a 0f                	push   $0xf
  800064:	68 00 30 80 00       	push   $0x803000
  800069:	e8 80 1e 00 00       	call   801eee <sys_check_WS_list>
  80006e:	83 c4 10             	add    $0x10,%esp
  800071:	89 45 e8             	mov    %eax,-0x18(%ebp)
		if (found != 1) panic("InitialWSError2: INITIAL PAGE WS entry checking failed! Review size of the WS..!!");
  800074:	83 7d e8 01          	cmpl   $0x1,-0x18(%ebp)
  800078:	74 14                	je     80008e <_main+0x56>
  80007a:	83 ec 04             	sub    $0x4,%esp
  80007d:	68 4c 22 80 00       	push   $0x80224c
  800082:	6a 19                	push   $0x19
  800084:	68 9e 22 80 00       	push   $0x80229e
  800089:	e8 03 08 00 00       	call   800891 <_panic>

		/*NO NEED FOR THIS IF REPL IS "LRU"*/
		if( myEnv->page_last_WS_element !=  NULL)
  80008e:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800093:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  800099:	85 c0                	test   %eax,%eax
  80009b:	74 14                	je     8000b1 <_main+0x79>
			panic("INITIAL PAGE last WS checking failed! Review size of the WS..!!");
  80009d:	83 ec 04             	sub    $0x4,%esp
  8000a0:	68 b4 22 80 00       	push   $0x8022b4
  8000a5:	6a 1d                	push   $0x1d
  8000a7:	68 9e 22 80 00       	push   $0x80229e
  8000ac:	e8 e0 07 00 00       	call   800891 <_panic>
		/*====================================*/
	}
	int eval = 0;
  8000b1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8000b8:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	cprintf_colored(TEXT_cyan,"\nSTEP 1: checking USER KERNEL STACK... [20%]\n");
  8000bf:	83 ec 08             	sub    $0x8,%esp
  8000c2:	68 f4 22 80 00       	push   $0x8022f4
  8000c7:	6a 03                	push   $0x3
  8000c9:	e8 be 0a 00 00       	call   800b8c <cprintf_colored>
  8000ce:	83 c4 10             	add    $0x10,%esp
	{
		uint32 stackIsCorrect;
		sys_utilities("__CheckUserKernStack__", (uint32)(&stackIsCorrect));
  8000d1:	8d 85 d8 ff ff fe    	lea    -0x1000028(%ebp),%eax
  8000d7:	83 ec 08             	sub    $0x8,%esp
  8000da:	50                   	push   %eax
  8000db:	68 22 23 80 00       	push   $0x802322
  8000e0:	e8 46 1e 00 00       	call   801f2b <sys_utilities>
  8000e5:	83 c4 10             	add    $0x10,%esp
		if (!stackIsCorrect)
  8000e8:	8b 85 d8 ff ff fe    	mov    -0x1000028(%ebp),%eax
  8000ee:	85 c0                	test   %eax,%eax
  8000f0:	75 19                	jne    80010b <_main+0xd3>
		{
			is_correct = 0;
  8000f2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
			cprintf_colored(TEXT_TESTERR_CLR,"User Kernel Stack is not set correctly\n");
  8000f9:	83 ec 08             	sub    $0x8,%esp
  8000fc:	68 3c 23 80 00       	push   $0x80233c
  800101:	6a 0c                	push   $0xc
  800103:	e8 84 0a 00 00       	call   800b8c <cprintf_colored>
  800108:	83 c4 10             	add    $0x10,%esp
		}
	}
	if (is_correct) eval += 20;
  80010b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80010f:	74 04                	je     800115 <_main+0xdd>
  800111:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)

	cprintf_colored(TEXT_cyan,"\nSTEP 2: checking PLACEMENT...\n");
  800115:	83 ec 08             	sub    $0x8,%esp
  800118:	68 64 23 80 00       	push   $0x802364
  80011d:	6a 03                	push   $0x3
  80011f:	e8 68 0a 00 00       	call   800b8c <cprintf_colored>
  800124:	83 c4 10             	add    $0x10,%esp
	{
		int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  800127:	e8 82 1a 00 00       	call   801bae <sys_pf_calculate_allocated_pages>
  80012c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		int freePages = sys_calculate_free_frames();
  80012f:	e8 2f 1a 00 00       	call   801b63 <sys_calculate_free_frames>
  800134:	89 45 e0             	mov    %eax,-0x20(%ebp)
		//2 stack pages & page table
		int i=PAGE_SIZE*1024;
  800137:	c7 45 ec 00 00 40 00 	movl   $0x400000,-0x14(%ebp)
		for(;i<=(PAGE_SIZE*1024 + PAGE_SIZE);i++)
  80013e:	eb 11                	jmp    800151 <_main+0x119>
		{
			arr[i] = 1;
  800140:	8d 95 dc ff ff fe    	lea    -0x1000024(%ebp),%edx
  800146:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800149:	01 d0                	add    %edx,%eax
  80014b:	c6 00 01             	movb   $0x1,(%eax)
	{
		int usedDiskPages = sys_pf_calculate_allocated_pages() ;
		int freePages = sys_calculate_free_frames();
		//2 stack pages & page table
		int i=PAGE_SIZE*1024;
		for(;i<=(PAGE_SIZE*1024 + PAGE_SIZE);i++)
  80014e:	ff 45 ec             	incl   -0x14(%ebp)
  800151:	81 7d ec 00 10 40 00 	cmpl   $0x401000,-0x14(%ebp)
  800158:	7e e6                	jle    800140 <_main+0x108>
		{
			arr[i] = 1;
		}

		//2 stack pages & page table
		i=PAGE_SIZE*1024*2;
  80015a:	c7 45 ec 00 00 80 00 	movl   $0x800000,-0x14(%ebp)
		for(;i<=(PAGE_SIZE*1024*2 + PAGE_SIZE);i++)
  800161:	eb 11                	jmp    800174 <_main+0x13c>
		{
			arr[i] = 2;
  800163:	8d 95 dc ff ff fe    	lea    -0x1000024(%ebp),%edx
  800169:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80016c:	01 d0                	add    %edx,%eax
  80016e:	c6 00 02             	movb   $0x2,(%eax)
			arr[i] = 1;
		}

		//2 stack pages & page table
		i=PAGE_SIZE*1024*2;
		for(;i<=(PAGE_SIZE*1024*2 + PAGE_SIZE);i++)
  800171:	ff 45 ec             	incl   -0x14(%ebp)
  800174:	81 7d ec 00 10 80 00 	cmpl   $0x801000,-0x14(%ebp)
  80017b:	7e e6                	jle    800163 <_main+0x12b>
		{
			arr[i] = 2;
		}

		//2 stack pages & page table
		i=PAGE_SIZE*1024*3;
  80017d:	c7 45 ec 00 00 c0 00 	movl   $0xc00000,-0x14(%ebp)
		for(;i<=(PAGE_SIZE*1024*3 + PAGE_SIZE);i++)
  800184:	eb 11                	jmp    800197 <_main+0x15f>
		{
			arr[i] = 3;
  800186:	8d 95 dc ff ff fe    	lea    -0x1000024(%ebp),%edx
  80018c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80018f:	01 d0                	add    %edx,%eax
  800191:	c6 00 03             	movb   $0x3,(%eax)
			arr[i] = 2;
		}

		//2 stack pages & page table
		i=PAGE_SIZE*1024*3;
		for(;i<=(PAGE_SIZE*1024*3 + PAGE_SIZE);i++)
  800194:	ff 45 ec             	incl   -0x14(%ebp)
  800197:	81 7d ec 00 10 c0 00 	cmpl   $0xc01000,-0x14(%ebp)
  80019e:	7e e6                	jle    800186 <_main+0x14e>
		{
			arr[i] = 3;
		}

		is_correct = 1;
  8001a0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		cprintf_colored(TEXT_cyan,"	STEP A: checking PLACEMENT fault handling... [30%] \n");
  8001a7:	83 ec 08             	sub    $0x8,%esp
  8001aa:	68 84 23 80 00       	push   $0x802384
  8001af:	6a 03                	push   $0x3
  8001b1:	e8 d6 09 00 00       	call   800b8c <cprintf_colored>
  8001b6:	83 c4 10             	add    $0x10,%esp
		{
			if( arr[PAGE_SIZE*1024] !=  1)  { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PLACEMENT of stack page failed\n");}
  8001b9:	8a 85 dc ff 3f ff    	mov    -0xc00024(%ebp),%al
  8001bf:	3c 01                	cmp    $0x1,%al
  8001c1:	74 19                	je     8001dc <_main+0x1a4>
  8001c3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8001ca:	83 ec 08             	sub    $0x8,%esp
  8001cd:	68 bc 23 80 00       	push   $0x8023bc
  8001d2:	6a 0c                	push   $0xc
  8001d4:	e8 b3 09 00 00       	call   800b8c <cprintf_colored>
  8001d9:	83 c4 10             	add    $0x10,%esp
			if( arr[PAGE_SIZE*1025] !=  1)  { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PLACEMENT of stack page failed\n");}
  8001dc:	8a 85 dc 0f 40 ff    	mov    -0xbff024(%ebp),%al
  8001e2:	3c 01                	cmp    $0x1,%al
  8001e4:	74 19                	je     8001ff <_main+0x1c7>
  8001e6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8001ed:	83 ec 08             	sub    $0x8,%esp
  8001f0:	68 bc 23 80 00       	push   $0x8023bc
  8001f5:	6a 0c                	push   $0xc
  8001f7:	e8 90 09 00 00       	call   800b8c <cprintf_colored>
  8001fc:	83 c4 10             	add    $0x10,%esp

			if( arr[PAGE_SIZE*1024*2] !=  2)  { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PLACEMENT of stack page failed\n");}
  8001ff:	8a 85 dc ff 7f ff    	mov    -0x800024(%ebp),%al
  800205:	3c 02                	cmp    $0x2,%al
  800207:	74 19                	je     800222 <_main+0x1ea>
  800209:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800210:	83 ec 08             	sub    $0x8,%esp
  800213:	68 bc 23 80 00       	push   $0x8023bc
  800218:	6a 0c                	push   $0xc
  80021a:	e8 6d 09 00 00       	call   800b8c <cprintf_colored>
  80021f:	83 c4 10             	add    $0x10,%esp
			if( arr[PAGE_SIZE*1024*2 + PAGE_SIZE] !=  2)  { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PLACEMENT of stack page failed\n");}
  800222:	8a 85 dc 0f 80 ff    	mov    -0x7ff024(%ebp),%al
  800228:	3c 02                	cmp    $0x2,%al
  80022a:	74 19                	je     800245 <_main+0x20d>
  80022c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800233:	83 ec 08             	sub    $0x8,%esp
  800236:	68 bc 23 80 00       	push   $0x8023bc
  80023b:	6a 0c                	push   $0xc
  80023d:	e8 4a 09 00 00       	call   800b8c <cprintf_colored>
  800242:	83 c4 10             	add    $0x10,%esp

			if( arr[PAGE_SIZE*1024*3] !=  3)  { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PLACEMENT of stack page failed\n");}
  800245:	8a 85 dc ff bf ff    	mov    -0x400024(%ebp),%al
  80024b:	3c 03                	cmp    $0x3,%al
  80024d:	74 19                	je     800268 <_main+0x230>
  80024f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800256:	83 ec 08             	sub    $0x8,%esp
  800259:	68 bc 23 80 00       	push   $0x8023bc
  80025e:	6a 0c                	push   $0xc
  800260:	e8 27 09 00 00       	call   800b8c <cprintf_colored>
  800265:	83 c4 10             	add    $0x10,%esp
			if( arr[PAGE_SIZE*1024*3 + PAGE_SIZE] !=  3)  { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PLACEMENT of stack page failed\n");}
  800268:	8a 85 dc 0f c0 ff    	mov    -0x3ff024(%ebp),%al
  80026e:	3c 03                	cmp    $0x3,%al
  800270:	74 19                	je     80028b <_main+0x253>
  800272:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800279:	83 ec 08             	sub    $0x8,%esp
  80027c:	68 bc 23 80 00       	push   $0x8023bc
  800281:	6a 0c                	push   $0xc
  800283:	e8 04 09 00 00       	call   800b8c <cprintf_colored>
  800288:	83 c4 10             	add    $0x10,%esp

			if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) { is_correct = 0; cprintf_colored(TEXT_cyan,"new stack pages should NOT be written to Page File until evicted as victim\n");}
  80028b:	e8 1e 19 00 00       	call   801bae <sys_pf_calculate_allocated_pages>
  800290:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800293:	74 19                	je     8002ae <_main+0x276>
  800295:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80029c:	83 ec 08             	sub    $0x8,%esp
  80029f:	68 dc 23 80 00       	push   $0x8023dc
  8002a4:	6a 03                	push   $0x3
  8002a6:	e8 e1 08 00 00       	call   800b8c <cprintf_colored>
  8002ab:	83 c4 10             	add    $0x10,%esp

			int expected = 6 /*pages*/ + 3 /*tables*/;
  8002ae:	c7 45 dc 09 00 00 00 	movl   $0x9,-0x24(%ebp)
			if( (freePages - sys_calculate_free_frames() ) != expected )
  8002b5:	8b 5d e0             	mov    -0x20(%ebp),%ebx
  8002b8:	e8 a6 18 00 00       	call   801b63 <sys_calculate_free_frames>
  8002bd:	29 c3                	sub    %eax,%ebx
  8002bf:	89 da                	mov    %ebx,%edx
  8002c1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8002c4:	39 c2                	cmp    %eax,%edx
  8002c6:	74 26                	je     8002ee <_main+0x2b6>
			{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"allocated memory size incorrect. Expected Difference = %d, Actual = %d\n", expected, (freePages - sys_calculate_free_frames() ));}
  8002c8:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8002cf:	8b 5d e0             	mov    -0x20(%ebp),%ebx
  8002d2:	e8 8c 18 00 00       	call   801b63 <sys_calculate_free_frames>
  8002d7:	29 c3                	sub    %eax,%ebx
  8002d9:	89 d8                	mov    %ebx,%eax
  8002db:	50                   	push   %eax
  8002dc:	ff 75 dc             	pushl  -0x24(%ebp)
  8002df:	68 28 24 80 00       	push   $0x802428
  8002e4:	6a 0c                	push   $0xc
  8002e6:	e8 a1 08 00 00       	call   800b8c <cprintf_colored>
  8002eb:	83 c4 10             	add    $0x10,%esp
		}
		cprintf_colored(TEXT_cyan,"	STEP A finished: PLACEMENT fault handling !\n\n\n");
  8002ee:	83 ec 08             	sub    $0x8,%esp
  8002f1:	68 70 24 80 00       	push   $0x802470
  8002f6:	6a 03                	push   $0x3
  8002f8:	e8 8f 08 00 00       	call   800b8c <cprintf_colored>
  8002fd:	83 c4 10             	add    $0x10,%esp

		if (is_correct)
  800300:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800304:	74 04                	je     80030a <_main+0x2d2>
		{
			eval += 30;
  800306:	83 45 f4 1e          	addl   $0x1e,-0xc(%ebp)
		}
		is_correct = 1;
  80030a:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		cprintf_colored(TEXT_cyan,"	STEP B: checking WS entries... [30%]\n");
  800311:	83 ec 08             	sub    $0x8,%esp
  800314:	68 a0 24 80 00       	push   $0x8024a0
  800319:	6a 03                	push   $0x3
  80031b:	e8 6c 08 00 00       	call   800b8c <cprintf_colored>
  800320:	83 c4 10             	add    $0x10,%esp
		{
			uint32 expectedPages[21] ;
			{
				expectedPages[0] = 0x800000 ;
  800323:	c7 85 80 ff ff fe 00 	movl   $0x800000,-0x1000080(%ebp)
  80032a:	00 80 00 
				expectedPages[1] = 0x801000 ;
  80032d:	c7 85 84 ff ff fe 00 	movl   $0x801000,-0x100007c(%ebp)
  800334:	10 80 00 
				expectedPages[2] = 0x802000 ;
  800337:	c7 85 88 ff ff fe 00 	movl   $0x802000,-0x1000078(%ebp)
  80033e:	20 80 00 
				expectedPages[3] = 0x803000 ;
  800341:	c7 85 8c ff ff fe 00 	movl   $0x803000,-0x1000074(%ebp)
  800348:	30 80 00 
				expectedPages[4] = 0x804000 ;
  80034b:	c7 85 90 ff ff fe 00 	movl   $0x804000,-0x1000070(%ebp)
  800352:	40 80 00 
				expectedPages[5] = 0x805000 ;
  800355:	c7 85 94 ff ff fe 00 	movl   $0x805000,-0x100006c(%ebp)
  80035c:	50 80 00 
				expectedPages[6] = 0x806000 ;
  80035f:	c7 85 98 ff ff fe 00 	movl   $0x806000,-0x1000068(%ebp)
  800366:	60 80 00 
				expectedPages[7] = 0x807000 ;
  800369:	c7 85 9c ff ff fe 00 	movl   $0x807000,-0x1000064(%ebp)
  800370:	70 80 00 
				expectedPages[8] = 0x808000 ;
  800373:	c7 85 a0 ff ff fe 00 	movl   $0x808000,-0x1000060(%ebp)
  80037a:	80 80 00 
				expectedPages[9] = 0x809000 ;
  80037d:	c7 85 a4 ff ff fe 00 	movl   $0x809000,-0x100005c(%ebp)
  800384:	90 80 00 
				expectedPages[10] = 0x80a000 ;
  800387:	c7 85 a8 ff ff fe 00 	movl   $0x80a000,-0x1000058(%ebp)
  80038e:	a0 80 00 
				expectedPages[11] = 0x80b000 ;
  800391:	c7 85 ac ff ff fe 00 	movl   $0x80b000,-0x1000054(%ebp)
  800398:	b0 80 00 
				expectedPages[12] = 0xeebfd000 ;
  80039b:	c7 85 b0 ff ff fe 00 	movl   $0xeebfd000,-0x1000050(%ebp)
  8003a2:	d0 bf ee 
				expectedPages[13] = 0x81b000;
  8003a5:	c7 85 b4 ff ff fe 00 	movl   $0x81b000,-0x100004c(%ebp)
  8003ac:	b0 81 00 
				expectedPages[14] = 0xedbfd000 ;
  8003af:	c7 85 b8 ff ff fe 00 	movl   $0xedbfd000,-0x1000048(%ebp)
  8003b6:	d0 bf ed 
				expectedPages[15] = 0xedffd000 ;
  8003b9:	c7 85 bc ff ff fe 00 	movl   $0xedffd000,-0x1000044(%ebp)
  8003c0:	d0 ff ed 
				expectedPages[16] = 0xedffe000 ;
  8003c3:	c7 85 c0 ff ff fe 00 	movl   $0xedffe000,-0x1000040(%ebp)
  8003ca:	e0 ff ed 
				expectedPages[17] = 0xee3fd000 ;
  8003cd:	c7 85 c4 ff ff fe 00 	movl   $0xee3fd000,-0x100003c(%ebp)
  8003d4:	d0 3f ee 
				expectedPages[18] = 0xee3fe000 ;
  8003d7:	c7 85 c8 ff ff fe 00 	movl   $0xee3fe000,-0x1000038(%ebp)
  8003de:	e0 3f ee 
				expectedPages[19] = 0xee7fd000 ;
  8003e1:	c7 85 cc ff ff fe 00 	movl   $0xee7fd000,-0x1000034(%ebp)
  8003e8:	d0 7f ee 
				expectedPages[20] = 0xee7fe000 ;
  8003eb:	c7 85 d0 ff ff fe 00 	movl   $0xee7fe000,-0x1000030(%ebp)
  8003f2:	e0 7f ee 
			}
			found = sys_check_WS_list(expectedPages, 21, 0, 1);
  8003f5:	6a 01                	push   $0x1
  8003f7:	6a 00                	push   $0x0
  8003f9:	6a 15                	push   $0x15
  8003fb:	8d 85 80 ff ff fe    	lea    -0x1000080(%ebp),%eax
  800401:	50                   	push   %eax
  800402:	e8 e7 1a 00 00       	call   801eee <sys_check_WS_list>
  800407:	83 c4 10             	add    $0x10,%esp
  80040a:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (found != 1)
  80040d:	83 7d e8 01          	cmpl   $0x1,-0x18(%ebp)
  800411:	74 19                	je     80042c <_main+0x3f4>
			{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PAGE WS entry checking failed... trace it by printing page WS before & after fault\n");}
  800413:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80041a:	83 ec 08             	sub    $0x8,%esp
  80041d:	68 c8 24 80 00       	push   $0x8024c8
  800422:	6a 0c                	push   $0xc
  800424:	e8 63 07 00 00       	call   800b8c <cprintf_colored>
  800429:	83 c4 10             	add    $0x10,%esp
		}
		cprintf_colored(TEXT_cyan,"	STEP B finished: WS entries test \n\n\n");
  80042c:	83 ec 08             	sub    $0x8,%esp
  80042f:	68 1c 25 80 00       	push   $0x80251c
  800434:	6a 03                	push   $0x3
  800436:	e8 51 07 00 00       	call   800b8c <cprintf_colored>
  80043b:	83 c4 10             	add    $0x10,%esp
		if (is_correct)
  80043e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800442:	74 04                	je     800448 <_main+0x410>
		{
			eval += 30;
  800444:	83 45 f4 1e          	addl   $0x1e,-0xc(%ebp)
		}
		is_correct = 1;
  800448:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		cprintf_colored(TEXT_cyan,"	STEP C: checking working sets WHEN BECOMES FULL... [20%]\n");
  80044f:	83 ec 08             	sub    $0x8,%esp
  800452:	68 44 25 80 00       	push   $0x802544
  800457:	6a 03                	push   $0x3
  800459:	e8 2e 07 00 00       	call   800b8c <cprintf_colored>
  80045e:	83 c4 10             	add    $0x10,%esp
		{
			/*NO NEED FOR THIS IF REPL IS "LRU"*/
			if(myEnv->page_last_WS_element != NULL)
  800461:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800466:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  80046c:	85 c0                	test   %eax,%eax
  80046e:	74 19                	je     800489 <_main+0x451>
			{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"wrong PAGE WS pointer location... trace it by printing page WS before & after fault\n");}
  800470:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800477:	83 ec 08             	sub    $0x8,%esp
  80047a:	68 80 25 80 00       	push   $0x802580
  80047f:	6a 0c                	push   $0xc
  800481:	e8 06 07 00 00       	call   800b8c <cprintf_colored>
  800486:	83 c4 10             	add    $0x10,%esp

			//1 stack page
			i=PAGE_SIZE*1024*3 + 2*PAGE_SIZE;
  800489:	c7 45 ec 00 20 c0 00 	movl   $0xc02000,-0x14(%ebp)
			arr[i] = 4;
  800490:	8d 95 dc ff ff fe    	lea    -0x1000024(%ebp),%edx
  800496:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800499:	01 d0                	add    %edx,%eax
  80049b:	c6 00 04             	movb   $0x4,(%eax)

			if( arr[i] != 4)  { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PLACEMENT of stack page failed\n");}
  80049e:	8d 95 dc ff ff fe    	lea    -0x1000024(%ebp),%edx
  8004a4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8004a7:	01 d0                	add    %edx,%eax
  8004a9:	8a 00                	mov    (%eax),%al
  8004ab:	3c 04                	cmp    $0x4,%al
  8004ad:	74 19                	je     8004c8 <_main+0x490>
  8004af:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8004b6:	83 ec 08             	sub    $0x8,%esp
  8004b9:	68 bc 23 80 00       	push   $0x8023bc
  8004be:	6a 0c                	push   $0xc
  8004c0:	e8 c7 06 00 00       	call   800b8c <cprintf_colored>
  8004c5:	83 c4 10             	add    $0x10,%esp
			//				0x200000,0x201000,0x202000,0x203000,0x204000,0x205000,0x206000,0x207000,
			//				0x800000,0x801000,0x802000,0x803000,
			//				0xeebfd000,0xedbfd000,0xedbfe000,0xedffd000,0xedffe000,0xee3fd000,0xee3fe000,0xee7fd000};
			uint32 expectedPages[22] ;
			{
				expectedPages[0] = 0x800000 ;
  8004c8:	c7 85 80 ff ff fe 00 	movl   $0x800000,-0x1000080(%ebp)
  8004cf:	00 80 00 
				expectedPages[1] = 0x801000 ;
  8004d2:	c7 85 84 ff ff fe 00 	movl   $0x801000,-0x100007c(%ebp)
  8004d9:	10 80 00 
				expectedPages[2] = 0x802000 ;
  8004dc:	c7 85 88 ff ff fe 00 	movl   $0x802000,-0x1000078(%ebp)
  8004e3:	20 80 00 
				expectedPages[3] = 0x803000 ;
  8004e6:	c7 85 8c ff ff fe 00 	movl   $0x803000,-0x1000074(%ebp)
  8004ed:	30 80 00 
				expectedPages[4] = 0x804000 ;
  8004f0:	c7 85 90 ff ff fe 00 	movl   $0x804000,-0x1000070(%ebp)
  8004f7:	40 80 00 
				expectedPages[5] = 0x805000 ;
  8004fa:	c7 85 94 ff ff fe 00 	movl   $0x805000,-0x100006c(%ebp)
  800501:	50 80 00 
				expectedPages[6] = 0x806000 ;
  800504:	c7 85 98 ff ff fe 00 	movl   $0x806000,-0x1000068(%ebp)
  80050b:	60 80 00 
				expectedPages[7] = 0x807000 ;
  80050e:	c7 85 9c ff ff fe 00 	movl   $0x807000,-0x1000064(%ebp)
  800515:	70 80 00 
				expectedPages[8] = 0x808000 ;
  800518:	c7 85 a0 ff ff fe 00 	movl   $0x808000,-0x1000060(%ebp)
  80051f:	80 80 00 
				expectedPages[9] = 0x809000 ;
  800522:	c7 85 a4 ff ff fe 00 	movl   $0x809000,-0x100005c(%ebp)
  800529:	90 80 00 
				expectedPages[10] = 0x80a000 ;
  80052c:	c7 85 a8 ff ff fe 00 	movl   $0x80a000,-0x1000058(%ebp)
  800533:	a0 80 00 
				expectedPages[11] = 0x80b000 ;
  800536:	c7 85 ac ff ff fe 00 	movl   $0x80b000,-0x1000054(%ebp)
  80053d:	b0 80 00 
				expectedPages[12] = 0xeebfd000 ;
  800540:	c7 85 b0 ff ff fe 00 	movl   $0xeebfd000,-0x1000050(%ebp)
  800547:	d0 bf ee 
				expectedPages[13] = 0x81b000;
  80054a:	c7 85 b4 ff ff fe 00 	movl   $0x81b000,-0x100004c(%ebp)
  800551:	b0 81 00 
				expectedPages[14] = 0xedbfd000 ;
  800554:	c7 85 b8 ff ff fe 00 	movl   $0xedbfd000,-0x1000048(%ebp)
  80055b:	d0 bf ed 
				expectedPages[15] = 0xedffd000 ;
  80055e:	c7 85 bc ff ff fe 00 	movl   $0xedffd000,-0x1000044(%ebp)
  800565:	d0 ff ed 
				expectedPages[16] = 0xedffe000 ;
  800568:	c7 85 c0 ff ff fe 00 	movl   $0xedffe000,-0x1000040(%ebp)
  80056f:	e0 ff ed 
				expectedPages[17] = 0xee3fd000 ;
  800572:	c7 85 c4 ff ff fe 00 	movl   $0xee3fd000,-0x100003c(%ebp)
  800579:	d0 3f ee 
				expectedPages[18] = 0xee3fe000 ;
  80057c:	c7 85 c8 ff ff fe 00 	movl   $0xee3fe000,-0x1000038(%ebp)
  800583:	e0 3f ee 
				expectedPages[19] = 0xee7fd000 ;
  800586:	c7 85 cc ff ff fe 00 	movl   $0xee7fd000,-0x1000034(%ebp)
  80058d:	d0 7f ee 
				expectedPages[20] = 0xee7fe000 ;
  800590:	c7 85 d0 ff ff fe 00 	movl   $0xee7fe000,-0x1000030(%ebp)
  800597:	e0 7f ee 
				expectedPages[21] = 0xee7ff000 ;
  80059a:	c7 85 d4 ff ff fe 00 	movl   $0xee7ff000,-0x100002c(%ebp)
  8005a1:	f0 7f ee 
			}
			found = sys_check_WS_list(expectedPages, 22, 0x800000, 1);
  8005a4:	6a 01                	push   $0x1
  8005a6:	68 00 00 80 00       	push   $0x800000
  8005ab:	6a 16                	push   $0x16
  8005ad:	8d 85 80 ff ff fe    	lea    -0x1000080(%ebp),%eax
  8005b3:	50                   	push   %eax
  8005b4:	e8 35 19 00 00       	call   801eee <sys_check_WS_list>
  8005b9:	83 c4 10             	add    $0x10,%esp
  8005bc:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (found != 1)
  8005bf:	83 7d e8 01          	cmpl   $0x1,-0x18(%ebp)
  8005c3:	74 19                	je     8005de <_main+0x5a6>
			{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PAGE WS entry checking failed... trace it by printing page WS before & after fault\n");}
  8005c5:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8005cc:	83 ec 08             	sub    $0x8,%esp
  8005cf:	68 c8 24 80 00       	push   $0x8024c8
  8005d4:	6a 0c                	push   $0xc
  8005d6:	e8 b1 05 00 00       	call   800b8c <cprintf_colored>
  8005db:	83 c4 10             	add    $0x10,%esp
		}
		cprintf_colored(TEXT_cyan, "	STEP C finished: WS is FULL now\n\n\n");
  8005de:	83 ec 08             	sub    $0x8,%esp
  8005e1:	68 d8 25 80 00       	push   $0x8025d8
  8005e6:	6a 03                	push   $0x3
  8005e8:	e8 9f 05 00 00       	call   800b8c <cprintf_colored>
  8005ed:	83 c4 10             	add    $0x10,%esp
		if (is_correct)
  8005f0:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8005f4:	74 04                	je     8005fa <_main+0x5c2>
		{
			eval += 20;
  8005f6:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
		}
	}
	cprintf_colored(TEXT_light_green, "%~\nTest of KERNEL STACK & PAGE PLACEMENT completed. Eval = %d%\n\n", eval);
  8005fa:	83 ec 04             	sub    $0x4,%esp
  8005fd:	ff 75 f4             	pushl  -0xc(%ebp)
  800600:	68 fc 25 80 00       	push   $0x8025fc
  800605:	6a 0a                	push   $0xa
  800607:	e8 80 05 00 00       	call   800b8c <cprintf_colored>
  80060c:	83 c4 10             	add    $0x10,%esp

	return;
  80060f:	90                   	nop
#endif
}
  800610:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800613:	c9                   	leave  
  800614:	c3                   	ret    

00800615 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800615:	55                   	push   %ebp
  800616:	89 e5                	mov    %esp,%ebp
  800618:	57                   	push   %edi
  800619:	56                   	push   %esi
  80061a:	53                   	push   %ebx
  80061b:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800621:	e8 05 17 00 00       	call   801d2b <sys_getenvindex>
  800626:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800629:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80062c:	89 d0                	mov    %edx,%eax
  80062e:	c1 e0 03             	shl    $0x3,%eax
  800631:	01 d0                	add    %edx,%eax
  800633:	c1 e0 05             	shl    $0x5,%eax
  800636:	01 d0                	add    %edx,%eax
  800638:	c1 e0 04             	shl    $0x4,%eax
  80063b:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800640:	a3 60 b0 81 00       	mov    %eax,0x81b060

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800645:	a1 60 b0 81 00       	mov    0x81b060,%eax
  80064a:	8a 40 10             	mov    0x10(%eax),%al
  80064d:	84 c0                	test   %al,%al
  80064f:	74 0d                	je     80065e <libmain+0x49>
		binaryname = myEnv->prog_name;
  800651:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800656:	83 c0 10             	add    $0x10,%eax
  800659:	a3 40 30 80 00       	mov    %eax,0x803040

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80065e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800662:	7e 0a                	jle    80066e <libmain+0x59>
		binaryname = argv[0];
  800664:	8b 45 0c             	mov    0xc(%ebp),%eax
  800667:	8b 00                	mov    (%eax),%eax
  800669:	a3 40 30 80 00       	mov    %eax,0x803040

	// call user main routine
	_main(argc, argv);
  80066e:	83 ec 08             	sub    $0x8,%esp
  800671:	ff 75 0c             	pushl  0xc(%ebp)
  800674:	ff 75 08             	pushl  0x8(%ebp)
  800677:	e8 bc f9 ff ff       	call   800038 <_main>
  80067c:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80067f:	a1 3c 30 80 00       	mov    0x80303c,%eax
  800684:	85 c0                	test   %eax,%eax
  800686:	0f 84 d3 01 00 00    	je     80085f <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80068c:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800692:	bb bb 27 80 00       	mov    $0x8027bb,%ebx
  800697:	ba 0e 00 00 00       	mov    $0xe,%edx
  80069c:	89 c7                	mov    %eax,%edi
  80069e:	89 de                	mov    %ebx,%esi
  8006a0:	89 d1                	mov    %edx,%ecx
  8006a2:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8006a4:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8006aa:	b9 56 00 00 00       	mov    $0x56,%ecx
  8006af:	b0 00                	mov    $0x0,%al
  8006b1:	89 d7                	mov    %edx,%edi
  8006b3:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8006b5:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8006bc:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8006bf:	83 ec 08             	sub    $0x8,%esp
  8006c2:	50                   	push   %eax
  8006c3:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8006c9:	50                   	push   %eax
  8006ca:	e8 5c 18 00 00       	call   801f2b <sys_utilities>
  8006cf:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8006d2:	e8 dc 13 00 00       	call   801ab3 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8006d7:	83 ec 0c             	sub    $0xc,%esp
  8006da:	68 58 26 80 00       	push   $0x802658
  8006df:	e8 7b 04 00 00       	call   800b5f <cprintf>
  8006e4:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006e7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006ea:	85 c0                	test   %eax,%eax
  8006ec:	74 58                	je     800746 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006ee:	e8 56 18 00 00       	call   801f49 <sys_get_optimal_num_faults>
  8006f3:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006f6:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006fc:	bb 1f 28 80 00       	mov    $0x80281f,%ebx
  800701:	ba 11 00 00 00       	mov    $0x11,%edx
  800706:	89 c7                	mov    %eax,%edi
  800708:	89 de                	mov    %ebx,%esi
  80070a:	89 d1                	mov    %edx,%ecx
  80070c:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80070e:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800711:	b9 53 00 00 00       	mov    $0x53,%ecx
  800716:	b0 00                	mov    $0x0,%al
  800718:	89 d7                	mov    %edx,%edi
  80071a:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80071c:	83 ec 08             	sub    $0x8,%esp
  80071f:	ff 75 dc             	pushl  -0x24(%ebp)
  800722:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800728:	50                   	push   %eax
  800729:	e8 fd 17 00 00       	call   801f2b <sys_utilities>
  80072e:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800731:	83 ec 08             	sub    $0x8,%esp
  800734:	ff 75 dc             	pushl  -0x24(%ebp)
  800737:	68 80 26 80 00       	push   $0x802680
  80073c:	e8 1e 04 00 00       	call   800b5f <cprintf>
  800741:	83 c4 10             	add    $0x10,%esp
  800744:	eb 59                	jmp    80079f <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800746:	a1 60 b0 81 00       	mov    0x81b060,%eax
  80074b:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800751:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800756:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80075c:	83 ec 04             	sub    $0x4,%esp
  80075f:	52                   	push   %edx
  800760:	50                   	push   %eax
  800761:	68 a4 26 80 00       	push   $0x8026a4
  800766:	e8 f4 03 00 00       	call   800b5f <cprintf>
  80076b:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80076e:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800773:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800779:	a1 60 b0 81 00       	mov    0x81b060,%eax
  80077e:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800784:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800789:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80078f:	51                   	push   %ecx
  800790:	52                   	push   %edx
  800791:	50                   	push   %eax
  800792:	68 d0 26 80 00       	push   $0x8026d0
  800797:	e8 c3 03 00 00       	call   800b5f <cprintf>
  80079c:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80079f:	a1 60 b0 81 00       	mov    0x81b060,%eax
  8007a4:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8007aa:	83 ec 08             	sub    $0x8,%esp
  8007ad:	50                   	push   %eax
  8007ae:	68 2d 27 80 00       	push   $0x80272d
  8007b3:	e8 a7 03 00 00       	call   800b5f <cprintf>
  8007b8:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8007bb:	83 ec 0c             	sub    $0xc,%esp
  8007be:	68 46 27 80 00       	push   $0x802746
  8007c3:	e8 97 03 00 00       	call   800b5f <cprintf>
  8007c8:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007cb:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8007d2:	eb 28                	jmp    8007fc <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8007d4:	a1 60 b0 81 00       	mov    0x81b060,%eax
  8007d9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8007dc:	81 c2 74 04 00 00    	add    $0x474,%edx
  8007e2:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8007e5:	83 ec 04             	sub    $0x4,%esp
  8007e8:	50                   	push   %eax
  8007e9:	ff 75 e4             	pushl  -0x1c(%ebp)
  8007ec:	68 62 27 80 00       	push   $0x802762
  8007f1:	e8 69 03 00 00       	call   800b5f <cprintf>
  8007f6:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007f9:	ff 45 e4             	incl   -0x1c(%ebp)
  8007fc:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800800:	7e d2                	jle    8007d4 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800802:	83 ec 0c             	sub    $0xc,%esp
  800805:	68 71 27 80 00       	push   $0x802771
  80080a:	e8 50 03 00 00       	call   800b5f <cprintf>
  80080f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800812:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800817:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80081d:	83 ec 08             	sub    $0x8,%esp
  800820:	50                   	push   %eax
  800821:	68 78 27 80 00       	push   $0x802778
  800826:	e8 34 03 00 00       	call   800b5f <cprintf>
  80082b:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80082e:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800833:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800839:	83 ec 08             	sub    $0x8,%esp
  80083c:	50                   	push   %eax
  80083d:	68 98 27 80 00       	push   $0x802798
  800842:	e8 18 03 00 00       	call   800b5f <cprintf>
  800847:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80084a:	83 ec 0c             	sub    $0xc,%esp
  80084d:	68 58 26 80 00       	push   $0x802658
  800852:	e8 08 03 00 00       	call   800b5f <cprintf>
  800857:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80085a:	e8 6e 12 00 00       	call   801acd <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80085f:	e8 1f 00 00 00       	call   800883 <exit>
}
  800864:	90                   	nop
  800865:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800868:	5b                   	pop    %ebx
  800869:	5e                   	pop    %esi
  80086a:	5f                   	pop    %edi
  80086b:	5d                   	pop    %ebp
  80086c:	c3                   	ret    

0080086d <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80086d:	55                   	push   %ebp
  80086e:	89 e5                	mov    %esp,%ebp
  800870:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800873:	83 ec 0c             	sub    $0xc,%esp
  800876:	6a 00                	push   $0x0
  800878:	e8 7a 14 00 00       	call   801cf7 <sys_destroy_env>
  80087d:	83 c4 10             	add    $0x10,%esp
}
  800880:	90                   	nop
  800881:	c9                   	leave  
  800882:	c3                   	ret    

00800883 <exit>:

void
exit(void)
{
  800883:	55                   	push   %ebp
  800884:	89 e5                	mov    %esp,%ebp
  800886:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800889:	e8 cf 14 00 00       	call   801d5d <sys_exit_env>
}
  80088e:	90                   	nop
  80088f:	c9                   	leave  
  800890:	c3                   	ret    

00800891 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800891:	55                   	push   %ebp
  800892:	89 e5                	mov    %esp,%ebp
  800894:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800897:	8d 45 10             	lea    0x10(%ebp),%eax
  80089a:	83 c0 04             	add    $0x4,%eax
  80089d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8008a0:	a1 68 b1 81 00       	mov    0x81b168,%eax
  8008a5:	85 c0                	test   %eax,%eax
  8008a7:	74 16                	je     8008bf <_panic+0x2e>
		cprintf("%s: ", argv0);
  8008a9:	a1 68 b1 81 00       	mov    0x81b168,%eax
  8008ae:	83 ec 08             	sub    $0x8,%esp
  8008b1:	50                   	push   %eax
  8008b2:	68 84 28 80 00       	push   $0x802884
  8008b7:	e8 a3 02 00 00       	call   800b5f <cprintf>
  8008bc:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8008bf:	a1 40 30 80 00       	mov    0x803040,%eax
  8008c4:	83 ec 0c             	sub    $0xc,%esp
  8008c7:	ff 75 0c             	pushl  0xc(%ebp)
  8008ca:	ff 75 08             	pushl  0x8(%ebp)
  8008cd:	50                   	push   %eax
  8008ce:	68 8c 28 80 00       	push   $0x80288c
  8008d3:	6a 74                	push   $0x74
  8008d5:	e8 b2 02 00 00       	call   800b8c <cprintf_colored>
  8008da:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8008dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8008e0:	83 ec 08             	sub    $0x8,%esp
  8008e3:	ff 75 f4             	pushl  -0xc(%ebp)
  8008e6:	50                   	push   %eax
  8008e7:	e8 04 02 00 00       	call   800af0 <vcprintf>
  8008ec:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008ef:	83 ec 08             	sub    $0x8,%esp
  8008f2:	6a 00                	push   $0x0
  8008f4:	68 b4 28 80 00       	push   $0x8028b4
  8008f9:	e8 f2 01 00 00       	call   800af0 <vcprintf>
  8008fe:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800901:	e8 7d ff ff ff       	call   800883 <exit>

	// should not return here
	while (1) ;
  800906:	eb fe                	jmp    800906 <_panic+0x75>

00800908 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800908:	55                   	push   %ebp
  800909:	89 e5                	mov    %esp,%ebp
  80090b:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80090e:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800913:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800919:	8b 45 0c             	mov    0xc(%ebp),%eax
  80091c:	39 c2                	cmp    %eax,%edx
  80091e:	74 14                	je     800934 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800920:	83 ec 04             	sub    $0x4,%esp
  800923:	68 b8 28 80 00       	push   $0x8028b8
  800928:	6a 26                	push   $0x26
  80092a:	68 04 29 80 00       	push   $0x802904
  80092f:	e8 5d ff ff ff       	call   800891 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800934:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80093b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800942:	e9 c5 00 00 00       	jmp    800a0c <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800947:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80094a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800951:	8b 45 08             	mov    0x8(%ebp),%eax
  800954:	01 d0                	add    %edx,%eax
  800956:	8b 00                	mov    (%eax),%eax
  800958:	85 c0                	test   %eax,%eax
  80095a:	75 08                	jne    800964 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80095c:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80095f:	e9 a5 00 00 00       	jmp    800a09 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800964:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80096b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800972:	eb 69                	jmp    8009dd <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800974:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800979:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80097f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800982:	89 d0                	mov    %edx,%eax
  800984:	01 c0                	add    %eax,%eax
  800986:	01 d0                	add    %edx,%eax
  800988:	c1 e0 03             	shl    $0x3,%eax
  80098b:	01 c8                	add    %ecx,%eax
  80098d:	8a 40 04             	mov    0x4(%eax),%al
  800990:	84 c0                	test   %al,%al
  800992:	75 46                	jne    8009da <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800994:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800999:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80099f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8009a2:	89 d0                	mov    %edx,%eax
  8009a4:	01 c0                	add    %eax,%eax
  8009a6:	01 d0                	add    %edx,%eax
  8009a8:	c1 e0 03             	shl    $0x3,%eax
  8009ab:	01 c8                	add    %ecx,%eax
  8009ad:	8b 00                	mov    (%eax),%eax
  8009af:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8009b2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8009b5:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8009ba:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8009bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009bf:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8009c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c9:	01 c8                	add    %ecx,%eax
  8009cb:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8009cd:	39 c2                	cmp    %eax,%edx
  8009cf:	75 09                	jne    8009da <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8009d1:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8009d8:	eb 15                	jmp    8009ef <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009da:	ff 45 e8             	incl   -0x18(%ebp)
  8009dd:	a1 60 b0 81 00       	mov    0x81b060,%eax
  8009e2:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8009e8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009eb:	39 c2                	cmp    %eax,%edx
  8009ed:	77 85                	ja     800974 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009ef:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009f3:	75 14                	jne    800a09 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009f5:	83 ec 04             	sub    $0x4,%esp
  8009f8:	68 10 29 80 00       	push   $0x802910
  8009fd:	6a 3a                	push   $0x3a
  8009ff:	68 04 29 80 00       	push   $0x802904
  800a04:	e8 88 fe ff ff       	call   800891 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800a09:	ff 45 f0             	incl   -0x10(%ebp)
  800a0c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a0f:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800a12:	0f 8c 2f ff ff ff    	jl     800947 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800a18:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a1f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800a26:	eb 26                	jmp    800a4e <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800a28:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800a2d:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800a33:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a36:	89 d0                	mov    %edx,%eax
  800a38:	01 c0                	add    %eax,%eax
  800a3a:	01 d0                	add    %edx,%eax
  800a3c:	c1 e0 03             	shl    $0x3,%eax
  800a3f:	01 c8                	add    %ecx,%eax
  800a41:	8a 40 04             	mov    0x4(%eax),%al
  800a44:	3c 01                	cmp    $0x1,%al
  800a46:	75 03                	jne    800a4b <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800a48:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a4b:	ff 45 e0             	incl   -0x20(%ebp)
  800a4e:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800a53:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a59:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a5c:	39 c2                	cmp    %eax,%edx
  800a5e:	77 c8                	ja     800a28 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a60:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a63:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a66:	74 14                	je     800a7c <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a68:	83 ec 04             	sub    $0x4,%esp
  800a6b:	68 64 29 80 00       	push   $0x802964
  800a70:	6a 44                	push   $0x44
  800a72:	68 04 29 80 00       	push   $0x802904
  800a77:	e8 15 fe ff ff       	call   800891 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a7c:	90                   	nop
  800a7d:	c9                   	leave  
  800a7e:	c3                   	ret    

00800a7f <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a7f:	55                   	push   %ebp
  800a80:	89 e5                	mov    %esp,%ebp
  800a82:	53                   	push   %ebx
  800a83:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a86:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a89:	8b 00                	mov    (%eax),%eax
  800a8b:	8d 48 01             	lea    0x1(%eax),%ecx
  800a8e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a91:	89 0a                	mov    %ecx,(%edx)
  800a93:	8b 55 08             	mov    0x8(%ebp),%edx
  800a96:	88 d1                	mov    %dl,%cl
  800a98:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a9b:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a9f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aa2:	8b 00                	mov    (%eax),%eax
  800aa4:	3d ff 00 00 00       	cmp    $0xff,%eax
  800aa9:	75 30                	jne    800adb <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800aab:	8b 15 6c b1 81 00    	mov    0x81b16c,%edx
  800ab1:	a0 80 b0 81 00       	mov    0x81b080,%al
  800ab6:	0f b6 c0             	movzbl %al,%eax
  800ab9:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800abc:	8b 09                	mov    (%ecx),%ecx
  800abe:	89 cb                	mov    %ecx,%ebx
  800ac0:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ac3:	83 c1 08             	add    $0x8,%ecx
  800ac6:	52                   	push   %edx
  800ac7:	50                   	push   %eax
  800ac8:	53                   	push   %ebx
  800ac9:	51                   	push   %ecx
  800aca:	e8 a0 0f 00 00       	call   801a6f <sys_cputs>
  800acf:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800ad2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ad5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800adb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ade:	8b 40 04             	mov    0x4(%eax),%eax
  800ae1:	8d 50 01             	lea    0x1(%eax),%edx
  800ae4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ae7:	89 50 04             	mov    %edx,0x4(%eax)
}
  800aea:	90                   	nop
  800aeb:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800aee:	c9                   	leave  
  800aef:	c3                   	ret    

00800af0 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800af0:	55                   	push   %ebp
  800af1:	89 e5                	mov    %esp,%ebp
  800af3:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800af9:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800b00:	00 00 00 
	b.cnt = 0;
  800b03:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800b0a:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800b0d:	ff 75 0c             	pushl  0xc(%ebp)
  800b10:	ff 75 08             	pushl  0x8(%ebp)
  800b13:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b19:	50                   	push   %eax
  800b1a:	68 7f 0a 80 00       	push   $0x800a7f
  800b1f:	e8 5a 02 00 00       	call   800d7e <vprintfmt>
  800b24:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800b27:	8b 15 6c b1 81 00    	mov    0x81b16c,%edx
  800b2d:	a0 80 b0 81 00       	mov    0x81b080,%al
  800b32:	0f b6 c0             	movzbl %al,%eax
  800b35:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800b3b:	52                   	push   %edx
  800b3c:	50                   	push   %eax
  800b3d:	51                   	push   %ecx
  800b3e:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b44:	83 c0 08             	add    $0x8,%eax
  800b47:	50                   	push   %eax
  800b48:	e8 22 0f 00 00       	call   801a6f <sys_cputs>
  800b4d:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b50:	c6 05 80 b0 81 00 00 	movb   $0x0,0x81b080
	return b.cnt;
  800b57:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b5d:	c9                   	leave  
  800b5e:	c3                   	ret    

00800b5f <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b5f:	55                   	push   %ebp
  800b60:	89 e5                	mov    %esp,%ebp
  800b62:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b65:	c6 05 80 b0 81 00 01 	movb   $0x1,0x81b080
	va_start(ap, fmt);
  800b6c:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b6f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b72:	8b 45 08             	mov    0x8(%ebp),%eax
  800b75:	83 ec 08             	sub    $0x8,%esp
  800b78:	ff 75 f4             	pushl  -0xc(%ebp)
  800b7b:	50                   	push   %eax
  800b7c:	e8 6f ff ff ff       	call   800af0 <vcprintf>
  800b81:	83 c4 10             	add    $0x10,%esp
  800b84:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b87:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b8a:	c9                   	leave  
  800b8b:	c3                   	ret    

00800b8c <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b8c:	55                   	push   %ebp
  800b8d:	89 e5                	mov    %esp,%ebp
  800b8f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b92:	c6 05 80 b0 81 00 01 	movb   $0x1,0x81b080
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b99:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9c:	c1 e0 08             	shl    $0x8,%eax
  800b9f:	a3 6c b1 81 00       	mov    %eax,0x81b16c
	va_start(ap, fmt);
  800ba4:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ba7:	83 c0 04             	add    $0x4,%eax
  800baa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800bad:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bb0:	83 ec 08             	sub    $0x8,%esp
  800bb3:	ff 75 f4             	pushl  -0xc(%ebp)
  800bb6:	50                   	push   %eax
  800bb7:	e8 34 ff ff ff       	call   800af0 <vcprintf>
  800bbc:	83 c4 10             	add    $0x10,%esp
  800bbf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800bc2:	c7 05 6c b1 81 00 00 	movl   $0x700,0x81b16c
  800bc9:	07 00 00 

	return cnt;
  800bcc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bcf:	c9                   	leave  
  800bd0:	c3                   	ret    

00800bd1 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800bd1:	55                   	push   %ebp
  800bd2:	89 e5                	mov    %esp,%ebp
  800bd4:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800bd7:	e8 d7 0e 00 00       	call   801ab3 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800bdc:	8d 45 0c             	lea    0xc(%ebp),%eax
  800bdf:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800be2:	8b 45 08             	mov    0x8(%ebp),%eax
  800be5:	83 ec 08             	sub    $0x8,%esp
  800be8:	ff 75 f4             	pushl  -0xc(%ebp)
  800beb:	50                   	push   %eax
  800bec:	e8 ff fe ff ff       	call   800af0 <vcprintf>
  800bf1:	83 c4 10             	add    $0x10,%esp
  800bf4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800bf7:	e8 d1 0e 00 00       	call   801acd <sys_unlock_cons>
	return cnt;
  800bfc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bff:	c9                   	leave  
  800c00:	c3                   	ret    

00800c01 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800c01:	55                   	push   %ebp
  800c02:	89 e5                	mov    %esp,%ebp
  800c04:	53                   	push   %ebx
  800c05:	83 ec 14             	sub    $0x14,%esp
  800c08:	8b 45 10             	mov    0x10(%ebp),%eax
  800c0b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c0e:	8b 45 14             	mov    0x14(%ebp),%eax
  800c11:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800c14:	8b 45 18             	mov    0x18(%ebp),%eax
  800c17:	ba 00 00 00 00       	mov    $0x0,%edx
  800c1c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c1f:	77 55                	ja     800c76 <printnum+0x75>
  800c21:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c24:	72 05                	jb     800c2b <printnum+0x2a>
  800c26:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800c29:	77 4b                	ja     800c76 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800c2b:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800c2e:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800c31:	8b 45 18             	mov    0x18(%ebp),%eax
  800c34:	ba 00 00 00 00       	mov    $0x0,%edx
  800c39:	52                   	push   %edx
  800c3a:	50                   	push   %eax
  800c3b:	ff 75 f4             	pushl  -0xc(%ebp)
  800c3e:	ff 75 f0             	pushl  -0x10(%ebp)
  800c41:	e8 72 13 00 00       	call   801fb8 <__udivdi3>
  800c46:	83 c4 10             	add    $0x10,%esp
  800c49:	83 ec 04             	sub    $0x4,%esp
  800c4c:	ff 75 20             	pushl  0x20(%ebp)
  800c4f:	53                   	push   %ebx
  800c50:	ff 75 18             	pushl  0x18(%ebp)
  800c53:	52                   	push   %edx
  800c54:	50                   	push   %eax
  800c55:	ff 75 0c             	pushl  0xc(%ebp)
  800c58:	ff 75 08             	pushl  0x8(%ebp)
  800c5b:	e8 a1 ff ff ff       	call   800c01 <printnum>
  800c60:	83 c4 20             	add    $0x20,%esp
  800c63:	eb 1a                	jmp    800c7f <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c65:	83 ec 08             	sub    $0x8,%esp
  800c68:	ff 75 0c             	pushl  0xc(%ebp)
  800c6b:	ff 75 20             	pushl  0x20(%ebp)
  800c6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c71:	ff d0                	call   *%eax
  800c73:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c76:	ff 4d 1c             	decl   0x1c(%ebp)
  800c79:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c7d:	7f e6                	jg     800c65 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c7f:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c82:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c87:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c8a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c8d:	53                   	push   %ebx
  800c8e:	51                   	push   %ecx
  800c8f:	52                   	push   %edx
  800c90:	50                   	push   %eax
  800c91:	e8 32 14 00 00       	call   8020c8 <__umoddi3>
  800c96:	83 c4 10             	add    $0x10,%esp
  800c99:	05 d4 2b 80 00       	add    $0x802bd4,%eax
  800c9e:	8a 00                	mov    (%eax),%al
  800ca0:	0f be c0             	movsbl %al,%eax
  800ca3:	83 ec 08             	sub    $0x8,%esp
  800ca6:	ff 75 0c             	pushl  0xc(%ebp)
  800ca9:	50                   	push   %eax
  800caa:	8b 45 08             	mov    0x8(%ebp),%eax
  800cad:	ff d0                	call   *%eax
  800caf:	83 c4 10             	add    $0x10,%esp
}
  800cb2:	90                   	nop
  800cb3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800cb6:	c9                   	leave  
  800cb7:	c3                   	ret    

00800cb8 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800cb8:	55                   	push   %ebp
  800cb9:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800cbb:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800cbf:	7e 1c                	jle    800cdd <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800cc1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc4:	8b 00                	mov    (%eax),%eax
  800cc6:	8d 50 08             	lea    0x8(%eax),%edx
  800cc9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccc:	89 10                	mov    %edx,(%eax)
  800cce:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd1:	8b 00                	mov    (%eax),%eax
  800cd3:	83 e8 08             	sub    $0x8,%eax
  800cd6:	8b 50 04             	mov    0x4(%eax),%edx
  800cd9:	8b 00                	mov    (%eax),%eax
  800cdb:	eb 40                	jmp    800d1d <getuint+0x65>
	else if (lflag)
  800cdd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ce1:	74 1e                	je     800d01 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800ce3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce6:	8b 00                	mov    (%eax),%eax
  800ce8:	8d 50 04             	lea    0x4(%eax),%edx
  800ceb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cee:	89 10                	mov    %edx,(%eax)
  800cf0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf3:	8b 00                	mov    (%eax),%eax
  800cf5:	83 e8 04             	sub    $0x4,%eax
  800cf8:	8b 00                	mov    (%eax),%eax
  800cfa:	ba 00 00 00 00       	mov    $0x0,%edx
  800cff:	eb 1c                	jmp    800d1d <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800d01:	8b 45 08             	mov    0x8(%ebp),%eax
  800d04:	8b 00                	mov    (%eax),%eax
  800d06:	8d 50 04             	lea    0x4(%eax),%edx
  800d09:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0c:	89 10                	mov    %edx,(%eax)
  800d0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d11:	8b 00                	mov    (%eax),%eax
  800d13:	83 e8 04             	sub    $0x4,%eax
  800d16:	8b 00                	mov    (%eax),%eax
  800d18:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800d1d:	5d                   	pop    %ebp
  800d1e:	c3                   	ret    

00800d1f <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800d1f:	55                   	push   %ebp
  800d20:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800d22:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800d26:	7e 1c                	jle    800d44 <getint+0x25>
		return va_arg(*ap, long long);
  800d28:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2b:	8b 00                	mov    (%eax),%eax
  800d2d:	8d 50 08             	lea    0x8(%eax),%edx
  800d30:	8b 45 08             	mov    0x8(%ebp),%eax
  800d33:	89 10                	mov    %edx,(%eax)
  800d35:	8b 45 08             	mov    0x8(%ebp),%eax
  800d38:	8b 00                	mov    (%eax),%eax
  800d3a:	83 e8 08             	sub    $0x8,%eax
  800d3d:	8b 50 04             	mov    0x4(%eax),%edx
  800d40:	8b 00                	mov    (%eax),%eax
  800d42:	eb 38                	jmp    800d7c <getint+0x5d>
	else if (lflag)
  800d44:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d48:	74 1a                	je     800d64 <getint+0x45>
		return va_arg(*ap, long);
  800d4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4d:	8b 00                	mov    (%eax),%eax
  800d4f:	8d 50 04             	lea    0x4(%eax),%edx
  800d52:	8b 45 08             	mov    0x8(%ebp),%eax
  800d55:	89 10                	mov    %edx,(%eax)
  800d57:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5a:	8b 00                	mov    (%eax),%eax
  800d5c:	83 e8 04             	sub    $0x4,%eax
  800d5f:	8b 00                	mov    (%eax),%eax
  800d61:	99                   	cltd   
  800d62:	eb 18                	jmp    800d7c <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d64:	8b 45 08             	mov    0x8(%ebp),%eax
  800d67:	8b 00                	mov    (%eax),%eax
  800d69:	8d 50 04             	lea    0x4(%eax),%edx
  800d6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6f:	89 10                	mov    %edx,(%eax)
  800d71:	8b 45 08             	mov    0x8(%ebp),%eax
  800d74:	8b 00                	mov    (%eax),%eax
  800d76:	83 e8 04             	sub    $0x4,%eax
  800d79:	8b 00                	mov    (%eax),%eax
  800d7b:	99                   	cltd   
}
  800d7c:	5d                   	pop    %ebp
  800d7d:	c3                   	ret    

00800d7e <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d7e:	55                   	push   %ebp
  800d7f:	89 e5                	mov    %esp,%ebp
  800d81:	56                   	push   %esi
  800d82:	53                   	push   %ebx
  800d83:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d86:	eb 17                	jmp    800d9f <vprintfmt+0x21>
			if (ch == '\0')
  800d88:	85 db                	test   %ebx,%ebx
  800d8a:	0f 84 c1 03 00 00    	je     801151 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d90:	83 ec 08             	sub    $0x8,%esp
  800d93:	ff 75 0c             	pushl  0xc(%ebp)
  800d96:	53                   	push   %ebx
  800d97:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9a:	ff d0                	call   *%eax
  800d9c:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d9f:	8b 45 10             	mov    0x10(%ebp),%eax
  800da2:	8d 50 01             	lea    0x1(%eax),%edx
  800da5:	89 55 10             	mov    %edx,0x10(%ebp)
  800da8:	8a 00                	mov    (%eax),%al
  800daa:	0f b6 d8             	movzbl %al,%ebx
  800dad:	83 fb 25             	cmp    $0x25,%ebx
  800db0:	75 d6                	jne    800d88 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800db2:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800db6:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800dbd:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800dc4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800dcb:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800dd2:	8b 45 10             	mov    0x10(%ebp),%eax
  800dd5:	8d 50 01             	lea    0x1(%eax),%edx
  800dd8:	89 55 10             	mov    %edx,0x10(%ebp)
  800ddb:	8a 00                	mov    (%eax),%al
  800ddd:	0f b6 d8             	movzbl %al,%ebx
  800de0:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800de3:	83 f8 5b             	cmp    $0x5b,%eax
  800de6:	0f 87 3d 03 00 00    	ja     801129 <vprintfmt+0x3ab>
  800dec:	8b 04 85 f8 2b 80 00 	mov    0x802bf8(,%eax,4),%eax
  800df3:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800df5:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800df9:	eb d7                	jmp    800dd2 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800dfb:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800dff:	eb d1                	jmp    800dd2 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800e01:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800e08:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800e0b:	89 d0                	mov    %edx,%eax
  800e0d:	c1 e0 02             	shl    $0x2,%eax
  800e10:	01 d0                	add    %edx,%eax
  800e12:	01 c0                	add    %eax,%eax
  800e14:	01 d8                	add    %ebx,%eax
  800e16:	83 e8 30             	sub    $0x30,%eax
  800e19:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800e1c:	8b 45 10             	mov    0x10(%ebp),%eax
  800e1f:	8a 00                	mov    (%eax),%al
  800e21:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800e24:	83 fb 2f             	cmp    $0x2f,%ebx
  800e27:	7e 3e                	jle    800e67 <vprintfmt+0xe9>
  800e29:	83 fb 39             	cmp    $0x39,%ebx
  800e2c:	7f 39                	jg     800e67 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800e2e:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800e31:	eb d5                	jmp    800e08 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800e33:	8b 45 14             	mov    0x14(%ebp),%eax
  800e36:	83 c0 04             	add    $0x4,%eax
  800e39:	89 45 14             	mov    %eax,0x14(%ebp)
  800e3c:	8b 45 14             	mov    0x14(%ebp),%eax
  800e3f:	83 e8 04             	sub    $0x4,%eax
  800e42:	8b 00                	mov    (%eax),%eax
  800e44:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800e47:	eb 1f                	jmp    800e68 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800e49:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e4d:	79 83                	jns    800dd2 <vprintfmt+0x54>
				width = 0;
  800e4f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800e56:	e9 77 ff ff ff       	jmp    800dd2 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e5b:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e62:	e9 6b ff ff ff       	jmp    800dd2 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e67:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e68:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e6c:	0f 89 60 ff ff ff    	jns    800dd2 <vprintfmt+0x54>
				width = precision, precision = -1;
  800e72:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e75:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e78:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e7f:	e9 4e ff ff ff       	jmp    800dd2 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e84:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e87:	e9 46 ff ff ff       	jmp    800dd2 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e8c:	8b 45 14             	mov    0x14(%ebp),%eax
  800e8f:	83 c0 04             	add    $0x4,%eax
  800e92:	89 45 14             	mov    %eax,0x14(%ebp)
  800e95:	8b 45 14             	mov    0x14(%ebp),%eax
  800e98:	83 e8 04             	sub    $0x4,%eax
  800e9b:	8b 00                	mov    (%eax),%eax
  800e9d:	83 ec 08             	sub    $0x8,%esp
  800ea0:	ff 75 0c             	pushl  0xc(%ebp)
  800ea3:	50                   	push   %eax
  800ea4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea7:	ff d0                	call   *%eax
  800ea9:	83 c4 10             	add    $0x10,%esp
			break;
  800eac:	e9 9b 02 00 00       	jmp    80114c <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800eb1:	8b 45 14             	mov    0x14(%ebp),%eax
  800eb4:	83 c0 04             	add    $0x4,%eax
  800eb7:	89 45 14             	mov    %eax,0x14(%ebp)
  800eba:	8b 45 14             	mov    0x14(%ebp),%eax
  800ebd:	83 e8 04             	sub    $0x4,%eax
  800ec0:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800ec2:	85 db                	test   %ebx,%ebx
  800ec4:	79 02                	jns    800ec8 <vprintfmt+0x14a>
				err = -err;
  800ec6:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800ec8:	83 fb 64             	cmp    $0x64,%ebx
  800ecb:	7f 0b                	jg     800ed8 <vprintfmt+0x15a>
  800ecd:	8b 34 9d 40 2a 80 00 	mov    0x802a40(,%ebx,4),%esi
  800ed4:	85 f6                	test   %esi,%esi
  800ed6:	75 19                	jne    800ef1 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800ed8:	53                   	push   %ebx
  800ed9:	68 e5 2b 80 00       	push   $0x802be5
  800ede:	ff 75 0c             	pushl  0xc(%ebp)
  800ee1:	ff 75 08             	pushl  0x8(%ebp)
  800ee4:	e8 70 02 00 00       	call   801159 <printfmt>
  800ee9:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800eec:	e9 5b 02 00 00       	jmp    80114c <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ef1:	56                   	push   %esi
  800ef2:	68 ee 2b 80 00       	push   $0x802bee
  800ef7:	ff 75 0c             	pushl  0xc(%ebp)
  800efa:	ff 75 08             	pushl  0x8(%ebp)
  800efd:	e8 57 02 00 00       	call   801159 <printfmt>
  800f02:	83 c4 10             	add    $0x10,%esp
			break;
  800f05:	e9 42 02 00 00       	jmp    80114c <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800f0a:	8b 45 14             	mov    0x14(%ebp),%eax
  800f0d:	83 c0 04             	add    $0x4,%eax
  800f10:	89 45 14             	mov    %eax,0x14(%ebp)
  800f13:	8b 45 14             	mov    0x14(%ebp),%eax
  800f16:	83 e8 04             	sub    $0x4,%eax
  800f19:	8b 30                	mov    (%eax),%esi
  800f1b:	85 f6                	test   %esi,%esi
  800f1d:	75 05                	jne    800f24 <vprintfmt+0x1a6>
				p = "(null)";
  800f1f:	be f1 2b 80 00       	mov    $0x802bf1,%esi
			if (width > 0 && padc != '-')
  800f24:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f28:	7e 6d                	jle    800f97 <vprintfmt+0x219>
  800f2a:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800f2e:	74 67                	je     800f97 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800f30:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f33:	83 ec 08             	sub    $0x8,%esp
  800f36:	50                   	push   %eax
  800f37:	56                   	push   %esi
  800f38:	e8 1e 03 00 00       	call   80125b <strnlen>
  800f3d:	83 c4 10             	add    $0x10,%esp
  800f40:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800f43:	eb 16                	jmp    800f5b <vprintfmt+0x1dd>
					putch(padc, putdat);
  800f45:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800f49:	83 ec 08             	sub    $0x8,%esp
  800f4c:	ff 75 0c             	pushl  0xc(%ebp)
  800f4f:	50                   	push   %eax
  800f50:	8b 45 08             	mov    0x8(%ebp),%eax
  800f53:	ff d0                	call   *%eax
  800f55:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f58:	ff 4d e4             	decl   -0x1c(%ebp)
  800f5b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f5f:	7f e4                	jg     800f45 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f61:	eb 34                	jmp    800f97 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f63:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f67:	74 1c                	je     800f85 <vprintfmt+0x207>
  800f69:	83 fb 1f             	cmp    $0x1f,%ebx
  800f6c:	7e 05                	jle    800f73 <vprintfmt+0x1f5>
  800f6e:	83 fb 7e             	cmp    $0x7e,%ebx
  800f71:	7e 12                	jle    800f85 <vprintfmt+0x207>
					putch('?', putdat);
  800f73:	83 ec 08             	sub    $0x8,%esp
  800f76:	ff 75 0c             	pushl  0xc(%ebp)
  800f79:	6a 3f                	push   $0x3f
  800f7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7e:	ff d0                	call   *%eax
  800f80:	83 c4 10             	add    $0x10,%esp
  800f83:	eb 0f                	jmp    800f94 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f85:	83 ec 08             	sub    $0x8,%esp
  800f88:	ff 75 0c             	pushl  0xc(%ebp)
  800f8b:	53                   	push   %ebx
  800f8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8f:	ff d0                	call   *%eax
  800f91:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f94:	ff 4d e4             	decl   -0x1c(%ebp)
  800f97:	89 f0                	mov    %esi,%eax
  800f99:	8d 70 01             	lea    0x1(%eax),%esi
  800f9c:	8a 00                	mov    (%eax),%al
  800f9e:	0f be d8             	movsbl %al,%ebx
  800fa1:	85 db                	test   %ebx,%ebx
  800fa3:	74 24                	je     800fc9 <vprintfmt+0x24b>
  800fa5:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800fa9:	78 b8                	js     800f63 <vprintfmt+0x1e5>
  800fab:	ff 4d e0             	decl   -0x20(%ebp)
  800fae:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800fb2:	79 af                	jns    800f63 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800fb4:	eb 13                	jmp    800fc9 <vprintfmt+0x24b>
				putch(' ', putdat);
  800fb6:	83 ec 08             	sub    $0x8,%esp
  800fb9:	ff 75 0c             	pushl  0xc(%ebp)
  800fbc:	6a 20                	push   $0x20
  800fbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc1:	ff d0                	call   *%eax
  800fc3:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800fc6:	ff 4d e4             	decl   -0x1c(%ebp)
  800fc9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fcd:	7f e7                	jg     800fb6 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800fcf:	e9 78 01 00 00       	jmp    80114c <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800fd4:	83 ec 08             	sub    $0x8,%esp
  800fd7:	ff 75 e8             	pushl  -0x18(%ebp)
  800fda:	8d 45 14             	lea    0x14(%ebp),%eax
  800fdd:	50                   	push   %eax
  800fde:	e8 3c fd ff ff       	call   800d1f <getint>
  800fe3:	83 c4 10             	add    $0x10,%esp
  800fe6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fe9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800fec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fef:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ff2:	85 d2                	test   %edx,%edx
  800ff4:	79 23                	jns    801019 <vprintfmt+0x29b>
				putch('-', putdat);
  800ff6:	83 ec 08             	sub    $0x8,%esp
  800ff9:	ff 75 0c             	pushl  0xc(%ebp)
  800ffc:	6a 2d                	push   $0x2d
  800ffe:	8b 45 08             	mov    0x8(%ebp),%eax
  801001:	ff d0                	call   *%eax
  801003:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801006:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801009:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80100c:	f7 d8                	neg    %eax
  80100e:	83 d2 00             	adc    $0x0,%edx
  801011:	f7 da                	neg    %edx
  801013:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801016:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801019:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801020:	e9 bc 00 00 00       	jmp    8010e1 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801025:	83 ec 08             	sub    $0x8,%esp
  801028:	ff 75 e8             	pushl  -0x18(%ebp)
  80102b:	8d 45 14             	lea    0x14(%ebp),%eax
  80102e:	50                   	push   %eax
  80102f:	e8 84 fc ff ff       	call   800cb8 <getuint>
  801034:	83 c4 10             	add    $0x10,%esp
  801037:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80103a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80103d:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801044:	e9 98 00 00 00       	jmp    8010e1 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801049:	83 ec 08             	sub    $0x8,%esp
  80104c:	ff 75 0c             	pushl  0xc(%ebp)
  80104f:	6a 58                	push   $0x58
  801051:	8b 45 08             	mov    0x8(%ebp),%eax
  801054:	ff d0                	call   *%eax
  801056:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801059:	83 ec 08             	sub    $0x8,%esp
  80105c:	ff 75 0c             	pushl  0xc(%ebp)
  80105f:	6a 58                	push   $0x58
  801061:	8b 45 08             	mov    0x8(%ebp),%eax
  801064:	ff d0                	call   *%eax
  801066:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801069:	83 ec 08             	sub    $0x8,%esp
  80106c:	ff 75 0c             	pushl  0xc(%ebp)
  80106f:	6a 58                	push   $0x58
  801071:	8b 45 08             	mov    0x8(%ebp),%eax
  801074:	ff d0                	call   *%eax
  801076:	83 c4 10             	add    $0x10,%esp
			break;
  801079:	e9 ce 00 00 00       	jmp    80114c <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80107e:	83 ec 08             	sub    $0x8,%esp
  801081:	ff 75 0c             	pushl  0xc(%ebp)
  801084:	6a 30                	push   $0x30
  801086:	8b 45 08             	mov    0x8(%ebp),%eax
  801089:	ff d0                	call   *%eax
  80108b:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80108e:	83 ec 08             	sub    $0x8,%esp
  801091:	ff 75 0c             	pushl  0xc(%ebp)
  801094:	6a 78                	push   $0x78
  801096:	8b 45 08             	mov    0x8(%ebp),%eax
  801099:	ff d0                	call   *%eax
  80109b:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80109e:	8b 45 14             	mov    0x14(%ebp),%eax
  8010a1:	83 c0 04             	add    $0x4,%eax
  8010a4:	89 45 14             	mov    %eax,0x14(%ebp)
  8010a7:	8b 45 14             	mov    0x14(%ebp),%eax
  8010aa:	83 e8 04             	sub    $0x4,%eax
  8010ad:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8010af:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010b2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8010b9:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8010c0:	eb 1f                	jmp    8010e1 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8010c2:	83 ec 08             	sub    $0x8,%esp
  8010c5:	ff 75 e8             	pushl  -0x18(%ebp)
  8010c8:	8d 45 14             	lea    0x14(%ebp),%eax
  8010cb:	50                   	push   %eax
  8010cc:	e8 e7 fb ff ff       	call   800cb8 <getuint>
  8010d1:	83 c4 10             	add    $0x10,%esp
  8010d4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010d7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8010da:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8010e1:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8010e5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8010e8:	83 ec 04             	sub    $0x4,%esp
  8010eb:	52                   	push   %edx
  8010ec:	ff 75 e4             	pushl  -0x1c(%ebp)
  8010ef:	50                   	push   %eax
  8010f0:	ff 75 f4             	pushl  -0xc(%ebp)
  8010f3:	ff 75 f0             	pushl  -0x10(%ebp)
  8010f6:	ff 75 0c             	pushl  0xc(%ebp)
  8010f9:	ff 75 08             	pushl  0x8(%ebp)
  8010fc:	e8 00 fb ff ff       	call   800c01 <printnum>
  801101:	83 c4 20             	add    $0x20,%esp
			break;
  801104:	eb 46                	jmp    80114c <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801106:	83 ec 08             	sub    $0x8,%esp
  801109:	ff 75 0c             	pushl  0xc(%ebp)
  80110c:	53                   	push   %ebx
  80110d:	8b 45 08             	mov    0x8(%ebp),%eax
  801110:	ff d0                	call   *%eax
  801112:	83 c4 10             	add    $0x10,%esp
			break;
  801115:	eb 35                	jmp    80114c <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801117:	c6 05 80 b0 81 00 00 	movb   $0x0,0x81b080
			break;
  80111e:	eb 2c                	jmp    80114c <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801120:	c6 05 80 b0 81 00 01 	movb   $0x1,0x81b080
			break;
  801127:	eb 23                	jmp    80114c <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801129:	83 ec 08             	sub    $0x8,%esp
  80112c:	ff 75 0c             	pushl  0xc(%ebp)
  80112f:	6a 25                	push   $0x25
  801131:	8b 45 08             	mov    0x8(%ebp),%eax
  801134:	ff d0                	call   *%eax
  801136:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801139:	ff 4d 10             	decl   0x10(%ebp)
  80113c:	eb 03                	jmp    801141 <vprintfmt+0x3c3>
  80113e:	ff 4d 10             	decl   0x10(%ebp)
  801141:	8b 45 10             	mov    0x10(%ebp),%eax
  801144:	48                   	dec    %eax
  801145:	8a 00                	mov    (%eax),%al
  801147:	3c 25                	cmp    $0x25,%al
  801149:	75 f3                	jne    80113e <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80114b:	90                   	nop
		}
	}
  80114c:	e9 35 fc ff ff       	jmp    800d86 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801151:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801152:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801155:	5b                   	pop    %ebx
  801156:	5e                   	pop    %esi
  801157:	5d                   	pop    %ebp
  801158:	c3                   	ret    

00801159 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801159:	55                   	push   %ebp
  80115a:	89 e5                	mov    %esp,%ebp
  80115c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80115f:	8d 45 10             	lea    0x10(%ebp),%eax
  801162:	83 c0 04             	add    $0x4,%eax
  801165:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801168:	8b 45 10             	mov    0x10(%ebp),%eax
  80116b:	ff 75 f4             	pushl  -0xc(%ebp)
  80116e:	50                   	push   %eax
  80116f:	ff 75 0c             	pushl  0xc(%ebp)
  801172:	ff 75 08             	pushl  0x8(%ebp)
  801175:	e8 04 fc ff ff       	call   800d7e <vprintfmt>
  80117a:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80117d:	90                   	nop
  80117e:	c9                   	leave  
  80117f:	c3                   	ret    

00801180 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801180:	55                   	push   %ebp
  801181:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801183:	8b 45 0c             	mov    0xc(%ebp),%eax
  801186:	8b 40 08             	mov    0x8(%eax),%eax
  801189:	8d 50 01             	lea    0x1(%eax),%edx
  80118c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80118f:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801192:	8b 45 0c             	mov    0xc(%ebp),%eax
  801195:	8b 10                	mov    (%eax),%edx
  801197:	8b 45 0c             	mov    0xc(%ebp),%eax
  80119a:	8b 40 04             	mov    0x4(%eax),%eax
  80119d:	39 c2                	cmp    %eax,%edx
  80119f:	73 12                	jae    8011b3 <sprintputch+0x33>
		*b->buf++ = ch;
  8011a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a4:	8b 00                	mov    (%eax),%eax
  8011a6:	8d 48 01             	lea    0x1(%eax),%ecx
  8011a9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8011ac:	89 0a                	mov    %ecx,(%edx)
  8011ae:	8b 55 08             	mov    0x8(%ebp),%edx
  8011b1:	88 10                	mov    %dl,(%eax)
}
  8011b3:	90                   	nop
  8011b4:	5d                   	pop    %ebp
  8011b5:	c3                   	ret    

008011b6 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8011b6:	55                   	push   %ebp
  8011b7:	89 e5                	mov    %esp,%ebp
  8011b9:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8011bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bf:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8011c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011c5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cb:	01 d0                	add    %edx,%eax
  8011cd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011d0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8011d7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8011db:	74 06                	je     8011e3 <vsnprintf+0x2d>
  8011dd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011e1:	7f 07                	jg     8011ea <vsnprintf+0x34>
		return -E_INVAL;
  8011e3:	b8 03 00 00 00       	mov    $0x3,%eax
  8011e8:	eb 20                	jmp    80120a <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8011ea:	ff 75 14             	pushl  0x14(%ebp)
  8011ed:	ff 75 10             	pushl  0x10(%ebp)
  8011f0:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8011f3:	50                   	push   %eax
  8011f4:	68 80 11 80 00       	push   $0x801180
  8011f9:	e8 80 fb ff ff       	call   800d7e <vprintfmt>
  8011fe:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801201:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801204:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801207:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80120a:	c9                   	leave  
  80120b:	c3                   	ret    

0080120c <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80120c:	55                   	push   %ebp
  80120d:	89 e5                	mov    %esp,%ebp
  80120f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801212:	8d 45 10             	lea    0x10(%ebp),%eax
  801215:	83 c0 04             	add    $0x4,%eax
  801218:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80121b:	8b 45 10             	mov    0x10(%ebp),%eax
  80121e:	ff 75 f4             	pushl  -0xc(%ebp)
  801221:	50                   	push   %eax
  801222:	ff 75 0c             	pushl  0xc(%ebp)
  801225:	ff 75 08             	pushl  0x8(%ebp)
  801228:	e8 89 ff ff ff       	call   8011b6 <vsnprintf>
  80122d:	83 c4 10             	add    $0x10,%esp
  801230:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801233:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801236:	c9                   	leave  
  801237:	c3                   	ret    

00801238 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801238:	55                   	push   %ebp
  801239:	89 e5                	mov    %esp,%ebp
  80123b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80123e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801245:	eb 06                	jmp    80124d <strlen+0x15>
		n++;
  801247:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80124a:	ff 45 08             	incl   0x8(%ebp)
  80124d:	8b 45 08             	mov    0x8(%ebp),%eax
  801250:	8a 00                	mov    (%eax),%al
  801252:	84 c0                	test   %al,%al
  801254:	75 f1                	jne    801247 <strlen+0xf>
		n++;
	return n;
  801256:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801259:	c9                   	leave  
  80125a:	c3                   	ret    

0080125b <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80125b:	55                   	push   %ebp
  80125c:	89 e5                	mov    %esp,%ebp
  80125e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801261:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801268:	eb 09                	jmp    801273 <strnlen+0x18>
		n++;
  80126a:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80126d:	ff 45 08             	incl   0x8(%ebp)
  801270:	ff 4d 0c             	decl   0xc(%ebp)
  801273:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801277:	74 09                	je     801282 <strnlen+0x27>
  801279:	8b 45 08             	mov    0x8(%ebp),%eax
  80127c:	8a 00                	mov    (%eax),%al
  80127e:	84 c0                	test   %al,%al
  801280:	75 e8                	jne    80126a <strnlen+0xf>
		n++;
	return n;
  801282:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801285:	c9                   	leave  
  801286:	c3                   	ret    

00801287 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801287:	55                   	push   %ebp
  801288:	89 e5                	mov    %esp,%ebp
  80128a:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  80128d:	8b 45 08             	mov    0x8(%ebp),%eax
  801290:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801293:	90                   	nop
  801294:	8b 45 08             	mov    0x8(%ebp),%eax
  801297:	8d 50 01             	lea    0x1(%eax),%edx
  80129a:	89 55 08             	mov    %edx,0x8(%ebp)
  80129d:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012a0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8012a3:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8012a6:	8a 12                	mov    (%edx),%dl
  8012a8:	88 10                	mov    %dl,(%eax)
  8012aa:	8a 00                	mov    (%eax),%al
  8012ac:	84 c0                	test   %al,%al
  8012ae:	75 e4                	jne    801294 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8012b0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8012b3:	c9                   	leave  
  8012b4:	c3                   	ret    

008012b5 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8012b5:	55                   	push   %ebp
  8012b6:	89 e5                	mov    %esp,%ebp
  8012b8:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8012bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8012be:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8012c1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012c8:	eb 1f                	jmp    8012e9 <strncpy+0x34>
		*dst++ = *src;
  8012ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cd:	8d 50 01             	lea    0x1(%eax),%edx
  8012d0:	89 55 08             	mov    %edx,0x8(%ebp)
  8012d3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012d6:	8a 12                	mov    (%edx),%dl
  8012d8:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8012da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012dd:	8a 00                	mov    (%eax),%al
  8012df:	84 c0                	test   %al,%al
  8012e1:	74 03                	je     8012e6 <strncpy+0x31>
			src++;
  8012e3:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8012e6:	ff 45 fc             	incl   -0x4(%ebp)
  8012e9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012ec:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012ef:	72 d9                	jb     8012ca <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8012f1:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012f4:	c9                   	leave  
  8012f5:	c3                   	ret    

008012f6 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8012f6:	55                   	push   %ebp
  8012f7:	89 e5                	mov    %esp,%ebp
  8012f9:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8012fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ff:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801302:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801306:	74 30                	je     801338 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801308:	eb 16                	jmp    801320 <strlcpy+0x2a>
			*dst++ = *src++;
  80130a:	8b 45 08             	mov    0x8(%ebp),%eax
  80130d:	8d 50 01             	lea    0x1(%eax),%edx
  801310:	89 55 08             	mov    %edx,0x8(%ebp)
  801313:	8b 55 0c             	mov    0xc(%ebp),%edx
  801316:	8d 4a 01             	lea    0x1(%edx),%ecx
  801319:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80131c:	8a 12                	mov    (%edx),%dl
  80131e:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801320:	ff 4d 10             	decl   0x10(%ebp)
  801323:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801327:	74 09                	je     801332 <strlcpy+0x3c>
  801329:	8b 45 0c             	mov    0xc(%ebp),%eax
  80132c:	8a 00                	mov    (%eax),%al
  80132e:	84 c0                	test   %al,%al
  801330:	75 d8                	jne    80130a <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801332:	8b 45 08             	mov    0x8(%ebp),%eax
  801335:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801338:	8b 55 08             	mov    0x8(%ebp),%edx
  80133b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80133e:	29 c2                	sub    %eax,%edx
  801340:	89 d0                	mov    %edx,%eax
}
  801342:	c9                   	leave  
  801343:	c3                   	ret    

00801344 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801344:	55                   	push   %ebp
  801345:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801347:	eb 06                	jmp    80134f <strcmp+0xb>
		p++, q++;
  801349:	ff 45 08             	incl   0x8(%ebp)
  80134c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80134f:	8b 45 08             	mov    0x8(%ebp),%eax
  801352:	8a 00                	mov    (%eax),%al
  801354:	84 c0                	test   %al,%al
  801356:	74 0e                	je     801366 <strcmp+0x22>
  801358:	8b 45 08             	mov    0x8(%ebp),%eax
  80135b:	8a 10                	mov    (%eax),%dl
  80135d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801360:	8a 00                	mov    (%eax),%al
  801362:	38 c2                	cmp    %al,%dl
  801364:	74 e3                	je     801349 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801366:	8b 45 08             	mov    0x8(%ebp),%eax
  801369:	8a 00                	mov    (%eax),%al
  80136b:	0f b6 d0             	movzbl %al,%edx
  80136e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801371:	8a 00                	mov    (%eax),%al
  801373:	0f b6 c0             	movzbl %al,%eax
  801376:	29 c2                	sub    %eax,%edx
  801378:	89 d0                	mov    %edx,%eax
}
  80137a:	5d                   	pop    %ebp
  80137b:	c3                   	ret    

0080137c <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80137c:	55                   	push   %ebp
  80137d:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80137f:	eb 09                	jmp    80138a <strncmp+0xe>
		n--, p++, q++;
  801381:	ff 4d 10             	decl   0x10(%ebp)
  801384:	ff 45 08             	incl   0x8(%ebp)
  801387:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80138a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80138e:	74 17                	je     8013a7 <strncmp+0x2b>
  801390:	8b 45 08             	mov    0x8(%ebp),%eax
  801393:	8a 00                	mov    (%eax),%al
  801395:	84 c0                	test   %al,%al
  801397:	74 0e                	je     8013a7 <strncmp+0x2b>
  801399:	8b 45 08             	mov    0x8(%ebp),%eax
  80139c:	8a 10                	mov    (%eax),%dl
  80139e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a1:	8a 00                	mov    (%eax),%al
  8013a3:	38 c2                	cmp    %al,%dl
  8013a5:	74 da                	je     801381 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8013a7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8013ab:	75 07                	jne    8013b4 <strncmp+0x38>
		return 0;
  8013ad:	b8 00 00 00 00       	mov    $0x0,%eax
  8013b2:	eb 14                	jmp    8013c8 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8013b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b7:	8a 00                	mov    (%eax),%al
  8013b9:	0f b6 d0             	movzbl %al,%edx
  8013bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013bf:	8a 00                	mov    (%eax),%al
  8013c1:	0f b6 c0             	movzbl %al,%eax
  8013c4:	29 c2                	sub    %eax,%edx
  8013c6:	89 d0                	mov    %edx,%eax
}
  8013c8:	5d                   	pop    %ebp
  8013c9:	c3                   	ret    

008013ca <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8013ca:	55                   	push   %ebp
  8013cb:	89 e5                	mov    %esp,%ebp
  8013cd:	83 ec 04             	sub    $0x4,%esp
  8013d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d3:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8013d6:	eb 12                	jmp    8013ea <strchr+0x20>
		if (*s == c)
  8013d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013db:	8a 00                	mov    (%eax),%al
  8013dd:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8013e0:	75 05                	jne    8013e7 <strchr+0x1d>
			return (char *) s;
  8013e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e5:	eb 11                	jmp    8013f8 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8013e7:	ff 45 08             	incl   0x8(%ebp)
  8013ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ed:	8a 00                	mov    (%eax),%al
  8013ef:	84 c0                	test   %al,%al
  8013f1:	75 e5                	jne    8013d8 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8013f3:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8013f8:	c9                   	leave  
  8013f9:	c3                   	ret    

008013fa <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8013fa:	55                   	push   %ebp
  8013fb:	89 e5                	mov    %esp,%ebp
  8013fd:	83 ec 04             	sub    $0x4,%esp
  801400:	8b 45 0c             	mov    0xc(%ebp),%eax
  801403:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801406:	eb 0d                	jmp    801415 <strfind+0x1b>
		if (*s == c)
  801408:	8b 45 08             	mov    0x8(%ebp),%eax
  80140b:	8a 00                	mov    (%eax),%al
  80140d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801410:	74 0e                	je     801420 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801412:	ff 45 08             	incl   0x8(%ebp)
  801415:	8b 45 08             	mov    0x8(%ebp),%eax
  801418:	8a 00                	mov    (%eax),%al
  80141a:	84 c0                	test   %al,%al
  80141c:	75 ea                	jne    801408 <strfind+0xe>
  80141e:	eb 01                	jmp    801421 <strfind+0x27>
		if (*s == c)
			break;
  801420:	90                   	nop
	return (char *) s;
  801421:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801424:	c9                   	leave  
  801425:	c3                   	ret    

00801426 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801426:	55                   	push   %ebp
  801427:	89 e5                	mov    %esp,%ebp
  801429:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80142c:	8b 45 08             	mov    0x8(%ebp),%eax
  80142f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801432:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801436:	76 63                	jbe    80149b <memset+0x75>
		uint64 data_block = c;
  801438:	8b 45 0c             	mov    0xc(%ebp),%eax
  80143b:	99                   	cltd   
  80143c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80143f:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801442:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801445:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801448:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80144c:	c1 e0 08             	shl    $0x8,%eax
  80144f:	09 45 f0             	or     %eax,-0x10(%ebp)
  801452:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801455:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801458:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80145b:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80145f:	c1 e0 10             	shl    $0x10,%eax
  801462:	09 45 f0             	or     %eax,-0x10(%ebp)
  801465:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801468:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80146b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80146e:	89 c2                	mov    %eax,%edx
  801470:	b8 00 00 00 00       	mov    $0x0,%eax
  801475:	09 45 f0             	or     %eax,-0x10(%ebp)
  801478:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80147b:	eb 18                	jmp    801495 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80147d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801480:	8d 41 08             	lea    0x8(%ecx),%eax
  801483:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801486:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801489:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80148c:	89 01                	mov    %eax,(%ecx)
  80148e:	89 51 04             	mov    %edx,0x4(%ecx)
  801491:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801495:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801499:	77 e2                	ja     80147d <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80149b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80149f:	74 23                	je     8014c4 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8014a1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014a4:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8014a7:	eb 0e                	jmp    8014b7 <memset+0x91>
			*p8++ = (uint8)c;
  8014a9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014ac:	8d 50 01             	lea    0x1(%eax),%edx
  8014af:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8014b2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014b5:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8014b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8014ba:	8d 50 ff             	lea    -0x1(%eax),%edx
  8014bd:	89 55 10             	mov    %edx,0x10(%ebp)
  8014c0:	85 c0                	test   %eax,%eax
  8014c2:	75 e5                	jne    8014a9 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8014c4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8014c7:	c9                   	leave  
  8014c8:	c3                   	ret    

008014c9 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8014c9:	55                   	push   %ebp
  8014ca:	89 e5                	mov    %esp,%ebp
  8014cc:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8014cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8014d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8014db:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8014df:	76 24                	jbe    801505 <memcpy+0x3c>
		while(n >= 8){
  8014e1:	eb 1c                	jmp    8014ff <memcpy+0x36>
			*d64 = *s64;
  8014e3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014e6:	8b 50 04             	mov    0x4(%eax),%edx
  8014e9:	8b 00                	mov    (%eax),%eax
  8014eb:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8014ee:	89 01                	mov    %eax,(%ecx)
  8014f0:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8014f3:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8014f7:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8014fb:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8014ff:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801503:	77 de                	ja     8014e3 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801505:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801509:	74 31                	je     80153c <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80150b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80150e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801511:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801514:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801517:	eb 16                	jmp    80152f <memcpy+0x66>
			*d8++ = *s8++;
  801519:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80151c:	8d 50 01             	lea    0x1(%eax),%edx
  80151f:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801522:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801525:	8d 4a 01             	lea    0x1(%edx),%ecx
  801528:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80152b:	8a 12                	mov    (%edx),%dl
  80152d:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80152f:	8b 45 10             	mov    0x10(%ebp),%eax
  801532:	8d 50 ff             	lea    -0x1(%eax),%edx
  801535:	89 55 10             	mov    %edx,0x10(%ebp)
  801538:	85 c0                	test   %eax,%eax
  80153a:	75 dd                	jne    801519 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80153c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80153f:	c9                   	leave  
  801540:	c3                   	ret    

00801541 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801541:	55                   	push   %ebp
  801542:	89 e5                	mov    %esp,%ebp
  801544:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801547:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80154d:	8b 45 08             	mov    0x8(%ebp),%eax
  801550:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801553:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801556:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801559:	73 50                	jae    8015ab <memmove+0x6a>
  80155b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80155e:	8b 45 10             	mov    0x10(%ebp),%eax
  801561:	01 d0                	add    %edx,%eax
  801563:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801566:	76 43                	jbe    8015ab <memmove+0x6a>
		s += n;
  801568:	8b 45 10             	mov    0x10(%ebp),%eax
  80156b:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80156e:	8b 45 10             	mov    0x10(%ebp),%eax
  801571:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801574:	eb 10                	jmp    801586 <memmove+0x45>
			*--d = *--s;
  801576:	ff 4d f8             	decl   -0x8(%ebp)
  801579:	ff 4d fc             	decl   -0x4(%ebp)
  80157c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80157f:	8a 10                	mov    (%eax),%dl
  801581:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801584:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801586:	8b 45 10             	mov    0x10(%ebp),%eax
  801589:	8d 50 ff             	lea    -0x1(%eax),%edx
  80158c:	89 55 10             	mov    %edx,0x10(%ebp)
  80158f:	85 c0                	test   %eax,%eax
  801591:	75 e3                	jne    801576 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801593:	eb 23                	jmp    8015b8 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801595:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801598:	8d 50 01             	lea    0x1(%eax),%edx
  80159b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80159e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015a1:	8d 4a 01             	lea    0x1(%edx),%ecx
  8015a4:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8015a7:	8a 12                	mov    (%edx),%dl
  8015a9:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8015ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8015ae:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015b1:	89 55 10             	mov    %edx,0x10(%ebp)
  8015b4:	85 c0                	test   %eax,%eax
  8015b6:	75 dd                	jne    801595 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8015b8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015bb:	c9                   	leave  
  8015bc:	c3                   	ret    

008015bd <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8015bd:	55                   	push   %ebp
  8015be:	89 e5                	mov    %esp,%ebp
  8015c0:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8015c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8015c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015cc:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8015cf:	eb 2a                	jmp    8015fb <memcmp+0x3e>
		if (*s1 != *s2)
  8015d1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015d4:	8a 10                	mov    (%eax),%dl
  8015d6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015d9:	8a 00                	mov    (%eax),%al
  8015db:	38 c2                	cmp    %al,%dl
  8015dd:	74 16                	je     8015f5 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8015df:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015e2:	8a 00                	mov    (%eax),%al
  8015e4:	0f b6 d0             	movzbl %al,%edx
  8015e7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015ea:	8a 00                	mov    (%eax),%al
  8015ec:	0f b6 c0             	movzbl %al,%eax
  8015ef:	29 c2                	sub    %eax,%edx
  8015f1:	89 d0                	mov    %edx,%eax
  8015f3:	eb 18                	jmp    80160d <memcmp+0x50>
		s1++, s2++;
  8015f5:	ff 45 fc             	incl   -0x4(%ebp)
  8015f8:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8015fb:	8b 45 10             	mov    0x10(%ebp),%eax
  8015fe:	8d 50 ff             	lea    -0x1(%eax),%edx
  801601:	89 55 10             	mov    %edx,0x10(%ebp)
  801604:	85 c0                	test   %eax,%eax
  801606:	75 c9                	jne    8015d1 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801608:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80160d:	c9                   	leave  
  80160e:	c3                   	ret    

0080160f <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80160f:	55                   	push   %ebp
  801610:	89 e5                	mov    %esp,%ebp
  801612:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801615:	8b 55 08             	mov    0x8(%ebp),%edx
  801618:	8b 45 10             	mov    0x10(%ebp),%eax
  80161b:	01 d0                	add    %edx,%eax
  80161d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801620:	eb 15                	jmp    801637 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801622:	8b 45 08             	mov    0x8(%ebp),%eax
  801625:	8a 00                	mov    (%eax),%al
  801627:	0f b6 d0             	movzbl %al,%edx
  80162a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80162d:	0f b6 c0             	movzbl %al,%eax
  801630:	39 c2                	cmp    %eax,%edx
  801632:	74 0d                	je     801641 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801634:	ff 45 08             	incl   0x8(%ebp)
  801637:	8b 45 08             	mov    0x8(%ebp),%eax
  80163a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80163d:	72 e3                	jb     801622 <memfind+0x13>
  80163f:	eb 01                	jmp    801642 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801641:	90                   	nop
	return (void *) s;
  801642:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801645:	c9                   	leave  
  801646:	c3                   	ret    

00801647 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801647:	55                   	push   %ebp
  801648:	89 e5                	mov    %esp,%ebp
  80164a:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80164d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801654:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80165b:	eb 03                	jmp    801660 <strtol+0x19>
		s++;
  80165d:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801660:	8b 45 08             	mov    0x8(%ebp),%eax
  801663:	8a 00                	mov    (%eax),%al
  801665:	3c 20                	cmp    $0x20,%al
  801667:	74 f4                	je     80165d <strtol+0x16>
  801669:	8b 45 08             	mov    0x8(%ebp),%eax
  80166c:	8a 00                	mov    (%eax),%al
  80166e:	3c 09                	cmp    $0x9,%al
  801670:	74 eb                	je     80165d <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801672:	8b 45 08             	mov    0x8(%ebp),%eax
  801675:	8a 00                	mov    (%eax),%al
  801677:	3c 2b                	cmp    $0x2b,%al
  801679:	75 05                	jne    801680 <strtol+0x39>
		s++;
  80167b:	ff 45 08             	incl   0x8(%ebp)
  80167e:	eb 13                	jmp    801693 <strtol+0x4c>
	else if (*s == '-')
  801680:	8b 45 08             	mov    0x8(%ebp),%eax
  801683:	8a 00                	mov    (%eax),%al
  801685:	3c 2d                	cmp    $0x2d,%al
  801687:	75 0a                	jne    801693 <strtol+0x4c>
		s++, neg = 1;
  801689:	ff 45 08             	incl   0x8(%ebp)
  80168c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801693:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801697:	74 06                	je     80169f <strtol+0x58>
  801699:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80169d:	75 20                	jne    8016bf <strtol+0x78>
  80169f:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a2:	8a 00                	mov    (%eax),%al
  8016a4:	3c 30                	cmp    $0x30,%al
  8016a6:	75 17                	jne    8016bf <strtol+0x78>
  8016a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ab:	40                   	inc    %eax
  8016ac:	8a 00                	mov    (%eax),%al
  8016ae:	3c 78                	cmp    $0x78,%al
  8016b0:	75 0d                	jne    8016bf <strtol+0x78>
		s += 2, base = 16;
  8016b2:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8016b6:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8016bd:	eb 28                	jmp    8016e7 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8016bf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016c3:	75 15                	jne    8016da <strtol+0x93>
  8016c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c8:	8a 00                	mov    (%eax),%al
  8016ca:	3c 30                	cmp    $0x30,%al
  8016cc:	75 0c                	jne    8016da <strtol+0x93>
		s++, base = 8;
  8016ce:	ff 45 08             	incl   0x8(%ebp)
  8016d1:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8016d8:	eb 0d                	jmp    8016e7 <strtol+0xa0>
	else if (base == 0)
  8016da:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016de:	75 07                	jne    8016e7 <strtol+0xa0>
		base = 10;
  8016e0:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8016e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ea:	8a 00                	mov    (%eax),%al
  8016ec:	3c 2f                	cmp    $0x2f,%al
  8016ee:	7e 19                	jle    801709 <strtol+0xc2>
  8016f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f3:	8a 00                	mov    (%eax),%al
  8016f5:	3c 39                	cmp    $0x39,%al
  8016f7:	7f 10                	jg     801709 <strtol+0xc2>
			dig = *s - '0';
  8016f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fc:	8a 00                	mov    (%eax),%al
  8016fe:	0f be c0             	movsbl %al,%eax
  801701:	83 e8 30             	sub    $0x30,%eax
  801704:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801707:	eb 42                	jmp    80174b <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801709:	8b 45 08             	mov    0x8(%ebp),%eax
  80170c:	8a 00                	mov    (%eax),%al
  80170e:	3c 60                	cmp    $0x60,%al
  801710:	7e 19                	jle    80172b <strtol+0xe4>
  801712:	8b 45 08             	mov    0x8(%ebp),%eax
  801715:	8a 00                	mov    (%eax),%al
  801717:	3c 7a                	cmp    $0x7a,%al
  801719:	7f 10                	jg     80172b <strtol+0xe4>
			dig = *s - 'a' + 10;
  80171b:	8b 45 08             	mov    0x8(%ebp),%eax
  80171e:	8a 00                	mov    (%eax),%al
  801720:	0f be c0             	movsbl %al,%eax
  801723:	83 e8 57             	sub    $0x57,%eax
  801726:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801729:	eb 20                	jmp    80174b <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80172b:	8b 45 08             	mov    0x8(%ebp),%eax
  80172e:	8a 00                	mov    (%eax),%al
  801730:	3c 40                	cmp    $0x40,%al
  801732:	7e 39                	jle    80176d <strtol+0x126>
  801734:	8b 45 08             	mov    0x8(%ebp),%eax
  801737:	8a 00                	mov    (%eax),%al
  801739:	3c 5a                	cmp    $0x5a,%al
  80173b:	7f 30                	jg     80176d <strtol+0x126>
			dig = *s - 'A' + 10;
  80173d:	8b 45 08             	mov    0x8(%ebp),%eax
  801740:	8a 00                	mov    (%eax),%al
  801742:	0f be c0             	movsbl %al,%eax
  801745:	83 e8 37             	sub    $0x37,%eax
  801748:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80174b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80174e:	3b 45 10             	cmp    0x10(%ebp),%eax
  801751:	7d 19                	jge    80176c <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801753:	ff 45 08             	incl   0x8(%ebp)
  801756:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801759:	0f af 45 10          	imul   0x10(%ebp),%eax
  80175d:	89 c2                	mov    %eax,%edx
  80175f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801762:	01 d0                	add    %edx,%eax
  801764:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801767:	e9 7b ff ff ff       	jmp    8016e7 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80176c:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80176d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801771:	74 08                	je     80177b <strtol+0x134>
		*endptr = (char *) s;
  801773:	8b 45 0c             	mov    0xc(%ebp),%eax
  801776:	8b 55 08             	mov    0x8(%ebp),%edx
  801779:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80177b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80177f:	74 07                	je     801788 <strtol+0x141>
  801781:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801784:	f7 d8                	neg    %eax
  801786:	eb 03                	jmp    80178b <strtol+0x144>
  801788:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80178b:	c9                   	leave  
  80178c:	c3                   	ret    

0080178d <ltostr>:

void
ltostr(long value, char *str)
{
  80178d:	55                   	push   %ebp
  80178e:	89 e5                	mov    %esp,%ebp
  801790:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801793:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80179a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8017a1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017a5:	79 13                	jns    8017ba <ltostr+0x2d>
	{
		neg = 1;
  8017a7:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8017ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017b1:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8017b4:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8017b7:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8017ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bd:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8017c2:	99                   	cltd   
  8017c3:	f7 f9                	idiv   %ecx
  8017c5:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8017c8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017cb:	8d 50 01             	lea    0x1(%eax),%edx
  8017ce:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8017d1:	89 c2                	mov    %eax,%edx
  8017d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017d6:	01 d0                	add    %edx,%eax
  8017d8:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8017db:	83 c2 30             	add    $0x30,%edx
  8017de:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8017e0:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8017e3:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8017e8:	f7 e9                	imul   %ecx
  8017ea:	c1 fa 02             	sar    $0x2,%edx
  8017ed:	89 c8                	mov    %ecx,%eax
  8017ef:	c1 f8 1f             	sar    $0x1f,%eax
  8017f2:	29 c2                	sub    %eax,%edx
  8017f4:	89 d0                	mov    %edx,%eax
  8017f6:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8017f9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017fd:	75 bb                	jne    8017ba <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8017ff:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801806:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801809:	48                   	dec    %eax
  80180a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80180d:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801811:	74 3d                	je     801850 <ltostr+0xc3>
		start = 1 ;
  801813:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80181a:	eb 34                	jmp    801850 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80181c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80181f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801822:	01 d0                	add    %edx,%eax
  801824:	8a 00                	mov    (%eax),%al
  801826:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801829:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80182c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80182f:	01 c2                	add    %eax,%edx
  801831:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801834:	8b 45 0c             	mov    0xc(%ebp),%eax
  801837:	01 c8                	add    %ecx,%eax
  801839:	8a 00                	mov    (%eax),%al
  80183b:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80183d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801840:	8b 45 0c             	mov    0xc(%ebp),%eax
  801843:	01 c2                	add    %eax,%edx
  801845:	8a 45 eb             	mov    -0x15(%ebp),%al
  801848:	88 02                	mov    %al,(%edx)
		start++ ;
  80184a:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80184d:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801850:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801853:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801856:	7c c4                	jl     80181c <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801858:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80185b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80185e:	01 d0                	add    %edx,%eax
  801860:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801863:	90                   	nop
  801864:	c9                   	leave  
  801865:	c3                   	ret    

00801866 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801866:	55                   	push   %ebp
  801867:	89 e5                	mov    %esp,%ebp
  801869:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80186c:	ff 75 08             	pushl  0x8(%ebp)
  80186f:	e8 c4 f9 ff ff       	call   801238 <strlen>
  801874:	83 c4 04             	add    $0x4,%esp
  801877:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80187a:	ff 75 0c             	pushl  0xc(%ebp)
  80187d:	e8 b6 f9 ff ff       	call   801238 <strlen>
  801882:	83 c4 04             	add    $0x4,%esp
  801885:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801888:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80188f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801896:	eb 17                	jmp    8018af <strcconcat+0x49>
		final[s] = str1[s] ;
  801898:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80189b:	8b 45 10             	mov    0x10(%ebp),%eax
  80189e:	01 c2                	add    %eax,%edx
  8018a0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8018a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a6:	01 c8                	add    %ecx,%eax
  8018a8:	8a 00                	mov    (%eax),%al
  8018aa:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8018ac:	ff 45 fc             	incl   -0x4(%ebp)
  8018af:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018b2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8018b5:	7c e1                	jl     801898 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8018b7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8018be:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8018c5:	eb 1f                	jmp    8018e6 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8018c7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018ca:	8d 50 01             	lea    0x1(%eax),%edx
  8018cd:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8018d0:	89 c2                	mov    %eax,%edx
  8018d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8018d5:	01 c2                	add    %eax,%edx
  8018d7:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8018da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018dd:	01 c8                	add    %ecx,%eax
  8018df:	8a 00                	mov    (%eax),%al
  8018e1:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8018e3:	ff 45 f8             	incl   -0x8(%ebp)
  8018e6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018e9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8018ec:	7c d9                	jl     8018c7 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8018ee:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8018f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8018f4:	01 d0                	add    %edx,%eax
  8018f6:	c6 00 00             	movb   $0x0,(%eax)
}
  8018f9:	90                   	nop
  8018fa:	c9                   	leave  
  8018fb:	c3                   	ret    

008018fc <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8018fc:	55                   	push   %ebp
  8018fd:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8018ff:	8b 45 14             	mov    0x14(%ebp),%eax
  801902:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801908:	8b 45 14             	mov    0x14(%ebp),%eax
  80190b:	8b 00                	mov    (%eax),%eax
  80190d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801914:	8b 45 10             	mov    0x10(%ebp),%eax
  801917:	01 d0                	add    %edx,%eax
  801919:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80191f:	eb 0c                	jmp    80192d <strsplit+0x31>
			*string++ = 0;
  801921:	8b 45 08             	mov    0x8(%ebp),%eax
  801924:	8d 50 01             	lea    0x1(%eax),%edx
  801927:	89 55 08             	mov    %edx,0x8(%ebp)
  80192a:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80192d:	8b 45 08             	mov    0x8(%ebp),%eax
  801930:	8a 00                	mov    (%eax),%al
  801932:	84 c0                	test   %al,%al
  801934:	74 18                	je     80194e <strsplit+0x52>
  801936:	8b 45 08             	mov    0x8(%ebp),%eax
  801939:	8a 00                	mov    (%eax),%al
  80193b:	0f be c0             	movsbl %al,%eax
  80193e:	50                   	push   %eax
  80193f:	ff 75 0c             	pushl  0xc(%ebp)
  801942:	e8 83 fa ff ff       	call   8013ca <strchr>
  801947:	83 c4 08             	add    $0x8,%esp
  80194a:	85 c0                	test   %eax,%eax
  80194c:	75 d3                	jne    801921 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80194e:	8b 45 08             	mov    0x8(%ebp),%eax
  801951:	8a 00                	mov    (%eax),%al
  801953:	84 c0                	test   %al,%al
  801955:	74 5a                	je     8019b1 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801957:	8b 45 14             	mov    0x14(%ebp),%eax
  80195a:	8b 00                	mov    (%eax),%eax
  80195c:	83 f8 0f             	cmp    $0xf,%eax
  80195f:	75 07                	jne    801968 <strsplit+0x6c>
		{
			return 0;
  801961:	b8 00 00 00 00       	mov    $0x0,%eax
  801966:	eb 66                	jmp    8019ce <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801968:	8b 45 14             	mov    0x14(%ebp),%eax
  80196b:	8b 00                	mov    (%eax),%eax
  80196d:	8d 48 01             	lea    0x1(%eax),%ecx
  801970:	8b 55 14             	mov    0x14(%ebp),%edx
  801973:	89 0a                	mov    %ecx,(%edx)
  801975:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80197c:	8b 45 10             	mov    0x10(%ebp),%eax
  80197f:	01 c2                	add    %eax,%edx
  801981:	8b 45 08             	mov    0x8(%ebp),%eax
  801984:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801986:	eb 03                	jmp    80198b <strsplit+0x8f>
			string++;
  801988:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80198b:	8b 45 08             	mov    0x8(%ebp),%eax
  80198e:	8a 00                	mov    (%eax),%al
  801990:	84 c0                	test   %al,%al
  801992:	74 8b                	je     80191f <strsplit+0x23>
  801994:	8b 45 08             	mov    0x8(%ebp),%eax
  801997:	8a 00                	mov    (%eax),%al
  801999:	0f be c0             	movsbl %al,%eax
  80199c:	50                   	push   %eax
  80199d:	ff 75 0c             	pushl  0xc(%ebp)
  8019a0:	e8 25 fa ff ff       	call   8013ca <strchr>
  8019a5:	83 c4 08             	add    $0x8,%esp
  8019a8:	85 c0                	test   %eax,%eax
  8019aa:	74 dc                	je     801988 <strsplit+0x8c>
			string++;
	}
  8019ac:	e9 6e ff ff ff       	jmp    80191f <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8019b1:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8019b2:	8b 45 14             	mov    0x14(%ebp),%eax
  8019b5:	8b 00                	mov    (%eax),%eax
  8019b7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8019be:	8b 45 10             	mov    0x10(%ebp),%eax
  8019c1:	01 d0                	add    %edx,%eax
  8019c3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8019c9:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8019ce:	c9                   	leave  
  8019cf:	c3                   	ret    

008019d0 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8019d0:	55                   	push   %ebp
  8019d1:	89 e5                	mov    %esp,%ebp
  8019d3:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8019d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8019dc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019e3:	eb 4a                	jmp    801a2f <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8019e5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019eb:	01 c2                	add    %eax,%edx
  8019ed:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019f3:	01 c8                	add    %ecx,%eax
  8019f5:	8a 00                	mov    (%eax),%al
  8019f7:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8019f9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019ff:	01 d0                	add    %edx,%eax
  801a01:	8a 00                	mov    (%eax),%al
  801a03:	3c 40                	cmp    $0x40,%al
  801a05:	7e 25                	jle    801a2c <str2lower+0x5c>
  801a07:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a0d:	01 d0                	add    %edx,%eax
  801a0f:	8a 00                	mov    (%eax),%al
  801a11:	3c 5a                	cmp    $0x5a,%al
  801a13:	7f 17                	jg     801a2c <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801a15:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a18:	8b 45 08             	mov    0x8(%ebp),%eax
  801a1b:	01 d0                	add    %edx,%eax
  801a1d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801a20:	8b 55 08             	mov    0x8(%ebp),%edx
  801a23:	01 ca                	add    %ecx,%edx
  801a25:	8a 12                	mov    (%edx),%dl
  801a27:	83 c2 20             	add    $0x20,%edx
  801a2a:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801a2c:	ff 45 fc             	incl   -0x4(%ebp)
  801a2f:	ff 75 0c             	pushl  0xc(%ebp)
  801a32:	e8 01 f8 ff ff       	call   801238 <strlen>
  801a37:	83 c4 04             	add    $0x4,%esp
  801a3a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801a3d:	7f a6                	jg     8019e5 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801a3f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801a42:	c9                   	leave  
  801a43:	c3                   	ret    

00801a44 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801a44:	55                   	push   %ebp
  801a45:	89 e5                	mov    %esp,%ebp
  801a47:	57                   	push   %edi
  801a48:	56                   	push   %esi
  801a49:	53                   	push   %ebx
  801a4a:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801a4d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a50:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a53:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801a56:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801a59:	8b 7d 18             	mov    0x18(%ebp),%edi
  801a5c:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801a5f:	cd 30                	int    $0x30
  801a61:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801a64:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801a67:	83 c4 10             	add    $0x10,%esp
  801a6a:	5b                   	pop    %ebx
  801a6b:	5e                   	pop    %esi
  801a6c:	5f                   	pop    %edi
  801a6d:	5d                   	pop    %ebp
  801a6e:	c3                   	ret    

00801a6f <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801a6f:	55                   	push   %ebp
  801a70:	89 e5                	mov    %esp,%ebp
  801a72:	83 ec 04             	sub    $0x4,%esp
  801a75:	8b 45 10             	mov    0x10(%ebp),%eax
  801a78:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801a7b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801a7e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801a82:	8b 45 08             	mov    0x8(%ebp),%eax
  801a85:	6a 00                	push   $0x0
  801a87:	51                   	push   %ecx
  801a88:	52                   	push   %edx
  801a89:	ff 75 0c             	pushl  0xc(%ebp)
  801a8c:	50                   	push   %eax
  801a8d:	6a 00                	push   $0x0
  801a8f:	e8 b0 ff ff ff       	call   801a44 <syscall>
  801a94:	83 c4 18             	add    $0x18,%esp
}
  801a97:	90                   	nop
  801a98:	c9                   	leave  
  801a99:	c3                   	ret    

00801a9a <sys_cgetc>:

int
sys_cgetc(void)
{
  801a9a:	55                   	push   %ebp
  801a9b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801a9d:	6a 00                	push   $0x0
  801a9f:	6a 00                	push   $0x0
  801aa1:	6a 00                	push   $0x0
  801aa3:	6a 00                	push   $0x0
  801aa5:	6a 00                	push   $0x0
  801aa7:	6a 02                	push   $0x2
  801aa9:	e8 96 ff ff ff       	call   801a44 <syscall>
  801aae:	83 c4 18             	add    $0x18,%esp
}
  801ab1:	c9                   	leave  
  801ab2:	c3                   	ret    

00801ab3 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801ab3:	55                   	push   %ebp
  801ab4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801ab6:	6a 00                	push   $0x0
  801ab8:	6a 00                	push   $0x0
  801aba:	6a 00                	push   $0x0
  801abc:	6a 00                	push   $0x0
  801abe:	6a 00                	push   $0x0
  801ac0:	6a 03                	push   $0x3
  801ac2:	e8 7d ff ff ff       	call   801a44 <syscall>
  801ac7:	83 c4 18             	add    $0x18,%esp
}
  801aca:	90                   	nop
  801acb:	c9                   	leave  
  801acc:	c3                   	ret    

00801acd <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801acd:	55                   	push   %ebp
  801ace:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801ad0:	6a 00                	push   $0x0
  801ad2:	6a 00                	push   $0x0
  801ad4:	6a 00                	push   $0x0
  801ad6:	6a 00                	push   $0x0
  801ad8:	6a 00                	push   $0x0
  801ada:	6a 04                	push   $0x4
  801adc:	e8 63 ff ff ff       	call   801a44 <syscall>
  801ae1:	83 c4 18             	add    $0x18,%esp
}
  801ae4:	90                   	nop
  801ae5:	c9                   	leave  
  801ae6:	c3                   	ret    

00801ae7 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801ae7:	55                   	push   %ebp
  801ae8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801aea:	8b 55 0c             	mov    0xc(%ebp),%edx
  801aed:	8b 45 08             	mov    0x8(%ebp),%eax
  801af0:	6a 00                	push   $0x0
  801af2:	6a 00                	push   $0x0
  801af4:	6a 00                	push   $0x0
  801af6:	52                   	push   %edx
  801af7:	50                   	push   %eax
  801af8:	6a 08                	push   $0x8
  801afa:	e8 45 ff ff ff       	call   801a44 <syscall>
  801aff:	83 c4 18             	add    $0x18,%esp
}
  801b02:	c9                   	leave  
  801b03:	c3                   	ret    

00801b04 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801b04:	55                   	push   %ebp
  801b05:	89 e5                	mov    %esp,%ebp
  801b07:	56                   	push   %esi
  801b08:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801b09:	8b 75 18             	mov    0x18(%ebp),%esi
  801b0c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b0f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b12:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b15:	8b 45 08             	mov    0x8(%ebp),%eax
  801b18:	56                   	push   %esi
  801b19:	53                   	push   %ebx
  801b1a:	51                   	push   %ecx
  801b1b:	52                   	push   %edx
  801b1c:	50                   	push   %eax
  801b1d:	6a 09                	push   $0x9
  801b1f:	e8 20 ff ff ff       	call   801a44 <syscall>
  801b24:	83 c4 18             	add    $0x18,%esp
}
  801b27:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801b2a:	5b                   	pop    %ebx
  801b2b:	5e                   	pop    %esi
  801b2c:	5d                   	pop    %ebp
  801b2d:	c3                   	ret    

00801b2e <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801b2e:	55                   	push   %ebp
  801b2f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801b31:	6a 00                	push   $0x0
  801b33:	6a 00                	push   $0x0
  801b35:	6a 00                	push   $0x0
  801b37:	6a 00                	push   $0x0
  801b39:	ff 75 08             	pushl  0x8(%ebp)
  801b3c:	6a 0a                	push   $0xa
  801b3e:	e8 01 ff ff ff       	call   801a44 <syscall>
  801b43:	83 c4 18             	add    $0x18,%esp
}
  801b46:	c9                   	leave  
  801b47:	c3                   	ret    

00801b48 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801b48:	55                   	push   %ebp
  801b49:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801b4b:	6a 00                	push   $0x0
  801b4d:	6a 00                	push   $0x0
  801b4f:	6a 00                	push   $0x0
  801b51:	ff 75 0c             	pushl  0xc(%ebp)
  801b54:	ff 75 08             	pushl  0x8(%ebp)
  801b57:	6a 0b                	push   $0xb
  801b59:	e8 e6 fe ff ff       	call   801a44 <syscall>
  801b5e:	83 c4 18             	add    $0x18,%esp
}
  801b61:	c9                   	leave  
  801b62:	c3                   	ret    

00801b63 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801b63:	55                   	push   %ebp
  801b64:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801b66:	6a 00                	push   $0x0
  801b68:	6a 00                	push   $0x0
  801b6a:	6a 00                	push   $0x0
  801b6c:	6a 00                	push   $0x0
  801b6e:	6a 00                	push   $0x0
  801b70:	6a 0c                	push   $0xc
  801b72:	e8 cd fe ff ff       	call   801a44 <syscall>
  801b77:	83 c4 18             	add    $0x18,%esp
}
  801b7a:	c9                   	leave  
  801b7b:	c3                   	ret    

00801b7c <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801b7c:	55                   	push   %ebp
  801b7d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801b7f:	6a 00                	push   $0x0
  801b81:	6a 00                	push   $0x0
  801b83:	6a 00                	push   $0x0
  801b85:	6a 00                	push   $0x0
  801b87:	6a 00                	push   $0x0
  801b89:	6a 0d                	push   $0xd
  801b8b:	e8 b4 fe ff ff       	call   801a44 <syscall>
  801b90:	83 c4 18             	add    $0x18,%esp
}
  801b93:	c9                   	leave  
  801b94:	c3                   	ret    

00801b95 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801b95:	55                   	push   %ebp
  801b96:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801b98:	6a 00                	push   $0x0
  801b9a:	6a 00                	push   $0x0
  801b9c:	6a 00                	push   $0x0
  801b9e:	6a 00                	push   $0x0
  801ba0:	6a 00                	push   $0x0
  801ba2:	6a 0e                	push   $0xe
  801ba4:	e8 9b fe ff ff       	call   801a44 <syscall>
  801ba9:	83 c4 18             	add    $0x18,%esp
}
  801bac:	c9                   	leave  
  801bad:	c3                   	ret    

00801bae <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801bae:	55                   	push   %ebp
  801baf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801bb1:	6a 00                	push   $0x0
  801bb3:	6a 00                	push   $0x0
  801bb5:	6a 00                	push   $0x0
  801bb7:	6a 00                	push   $0x0
  801bb9:	6a 00                	push   $0x0
  801bbb:	6a 0f                	push   $0xf
  801bbd:	e8 82 fe ff ff       	call   801a44 <syscall>
  801bc2:	83 c4 18             	add    $0x18,%esp
}
  801bc5:	c9                   	leave  
  801bc6:	c3                   	ret    

00801bc7 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801bc7:	55                   	push   %ebp
  801bc8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801bca:	6a 00                	push   $0x0
  801bcc:	6a 00                	push   $0x0
  801bce:	6a 00                	push   $0x0
  801bd0:	6a 00                	push   $0x0
  801bd2:	ff 75 08             	pushl  0x8(%ebp)
  801bd5:	6a 10                	push   $0x10
  801bd7:	e8 68 fe ff ff       	call   801a44 <syscall>
  801bdc:	83 c4 18             	add    $0x18,%esp
}
  801bdf:	c9                   	leave  
  801be0:	c3                   	ret    

00801be1 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801be1:	55                   	push   %ebp
  801be2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801be4:	6a 00                	push   $0x0
  801be6:	6a 00                	push   $0x0
  801be8:	6a 00                	push   $0x0
  801bea:	6a 00                	push   $0x0
  801bec:	6a 00                	push   $0x0
  801bee:	6a 11                	push   $0x11
  801bf0:	e8 4f fe ff ff       	call   801a44 <syscall>
  801bf5:	83 c4 18             	add    $0x18,%esp
}
  801bf8:	90                   	nop
  801bf9:	c9                   	leave  
  801bfa:	c3                   	ret    

00801bfb <sys_cputc>:

void
sys_cputc(const char c)
{
  801bfb:	55                   	push   %ebp
  801bfc:	89 e5                	mov    %esp,%ebp
  801bfe:	83 ec 04             	sub    $0x4,%esp
  801c01:	8b 45 08             	mov    0x8(%ebp),%eax
  801c04:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801c07:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801c0b:	6a 00                	push   $0x0
  801c0d:	6a 00                	push   $0x0
  801c0f:	6a 00                	push   $0x0
  801c11:	6a 00                	push   $0x0
  801c13:	50                   	push   %eax
  801c14:	6a 01                	push   $0x1
  801c16:	e8 29 fe ff ff       	call   801a44 <syscall>
  801c1b:	83 c4 18             	add    $0x18,%esp
}
  801c1e:	90                   	nop
  801c1f:	c9                   	leave  
  801c20:	c3                   	ret    

00801c21 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801c21:	55                   	push   %ebp
  801c22:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801c24:	6a 00                	push   $0x0
  801c26:	6a 00                	push   $0x0
  801c28:	6a 00                	push   $0x0
  801c2a:	6a 00                	push   $0x0
  801c2c:	6a 00                	push   $0x0
  801c2e:	6a 14                	push   $0x14
  801c30:	e8 0f fe ff ff       	call   801a44 <syscall>
  801c35:	83 c4 18             	add    $0x18,%esp
}
  801c38:	90                   	nop
  801c39:	c9                   	leave  
  801c3a:	c3                   	ret    

00801c3b <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801c3b:	55                   	push   %ebp
  801c3c:	89 e5                	mov    %esp,%ebp
  801c3e:	83 ec 04             	sub    $0x4,%esp
  801c41:	8b 45 10             	mov    0x10(%ebp),%eax
  801c44:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801c47:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801c4a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801c4e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c51:	6a 00                	push   $0x0
  801c53:	51                   	push   %ecx
  801c54:	52                   	push   %edx
  801c55:	ff 75 0c             	pushl  0xc(%ebp)
  801c58:	50                   	push   %eax
  801c59:	6a 15                	push   $0x15
  801c5b:	e8 e4 fd ff ff       	call   801a44 <syscall>
  801c60:	83 c4 18             	add    $0x18,%esp
}
  801c63:	c9                   	leave  
  801c64:	c3                   	ret    

00801c65 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801c65:	55                   	push   %ebp
  801c66:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801c68:	8b 55 10             	mov    0x10(%ebp),%edx
  801c6b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c6e:	6a 00                	push   $0x0
  801c70:	6a 00                	push   $0x0
  801c72:	52                   	push   %edx
  801c73:	50                   	push   %eax
  801c74:	ff 75 08             	pushl  0x8(%ebp)
  801c77:	6a 16                	push   $0x16
  801c79:	e8 c6 fd ff ff       	call   801a44 <syscall>
  801c7e:	83 c4 18             	add    $0x18,%esp
}
  801c81:	c9                   	leave  
  801c82:	c3                   	ret    

00801c83 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801c83:	55                   	push   %ebp
  801c84:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801c86:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c89:	8b 45 08             	mov    0x8(%ebp),%eax
  801c8c:	6a 00                	push   $0x0
  801c8e:	6a 00                	push   $0x0
  801c90:	6a 00                	push   $0x0
  801c92:	52                   	push   %edx
  801c93:	50                   	push   %eax
  801c94:	6a 17                	push   $0x17
  801c96:	e8 a9 fd ff ff       	call   801a44 <syscall>
  801c9b:	83 c4 18             	add    $0x18,%esp
}
  801c9e:	c9                   	leave  
  801c9f:	c3                   	ret    

00801ca0 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801ca0:	55                   	push   %ebp
  801ca1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801ca3:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ca6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ca9:	6a 00                	push   $0x0
  801cab:	6a 00                	push   $0x0
  801cad:	6a 00                	push   $0x0
  801caf:	52                   	push   %edx
  801cb0:	50                   	push   %eax
  801cb1:	6a 18                	push   $0x18
  801cb3:	e8 8c fd ff ff       	call   801a44 <syscall>
  801cb8:	83 c4 18             	add    $0x18,%esp
}
  801cbb:	c9                   	leave  
  801cbc:	c3                   	ret    

00801cbd <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801cbd:	55                   	push   %ebp
  801cbe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801cc0:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc3:	6a 00                	push   $0x0
  801cc5:	ff 75 14             	pushl  0x14(%ebp)
  801cc8:	ff 75 10             	pushl  0x10(%ebp)
  801ccb:	ff 75 0c             	pushl  0xc(%ebp)
  801cce:	50                   	push   %eax
  801ccf:	6a 19                	push   $0x19
  801cd1:	e8 6e fd ff ff       	call   801a44 <syscall>
  801cd6:	83 c4 18             	add    $0x18,%esp
}
  801cd9:	c9                   	leave  
  801cda:	c3                   	ret    

00801cdb <sys_run_env>:

void sys_run_env(int32 envId)
{
  801cdb:	55                   	push   %ebp
  801cdc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801cde:	8b 45 08             	mov    0x8(%ebp),%eax
  801ce1:	6a 00                	push   $0x0
  801ce3:	6a 00                	push   $0x0
  801ce5:	6a 00                	push   $0x0
  801ce7:	6a 00                	push   $0x0
  801ce9:	50                   	push   %eax
  801cea:	6a 1a                	push   $0x1a
  801cec:	e8 53 fd ff ff       	call   801a44 <syscall>
  801cf1:	83 c4 18             	add    $0x18,%esp
}
  801cf4:	90                   	nop
  801cf5:	c9                   	leave  
  801cf6:	c3                   	ret    

00801cf7 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801cf7:	55                   	push   %ebp
  801cf8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801cfa:	8b 45 08             	mov    0x8(%ebp),%eax
  801cfd:	6a 00                	push   $0x0
  801cff:	6a 00                	push   $0x0
  801d01:	6a 00                	push   $0x0
  801d03:	6a 00                	push   $0x0
  801d05:	50                   	push   %eax
  801d06:	6a 1b                	push   $0x1b
  801d08:	e8 37 fd ff ff       	call   801a44 <syscall>
  801d0d:	83 c4 18             	add    $0x18,%esp
}
  801d10:	c9                   	leave  
  801d11:	c3                   	ret    

00801d12 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801d12:	55                   	push   %ebp
  801d13:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801d15:	6a 00                	push   $0x0
  801d17:	6a 00                	push   $0x0
  801d19:	6a 00                	push   $0x0
  801d1b:	6a 00                	push   $0x0
  801d1d:	6a 00                	push   $0x0
  801d1f:	6a 05                	push   $0x5
  801d21:	e8 1e fd ff ff       	call   801a44 <syscall>
  801d26:	83 c4 18             	add    $0x18,%esp
}
  801d29:	c9                   	leave  
  801d2a:	c3                   	ret    

00801d2b <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801d2b:	55                   	push   %ebp
  801d2c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801d2e:	6a 00                	push   $0x0
  801d30:	6a 00                	push   $0x0
  801d32:	6a 00                	push   $0x0
  801d34:	6a 00                	push   $0x0
  801d36:	6a 00                	push   $0x0
  801d38:	6a 06                	push   $0x6
  801d3a:	e8 05 fd ff ff       	call   801a44 <syscall>
  801d3f:	83 c4 18             	add    $0x18,%esp
}
  801d42:	c9                   	leave  
  801d43:	c3                   	ret    

00801d44 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801d44:	55                   	push   %ebp
  801d45:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801d47:	6a 00                	push   $0x0
  801d49:	6a 00                	push   $0x0
  801d4b:	6a 00                	push   $0x0
  801d4d:	6a 00                	push   $0x0
  801d4f:	6a 00                	push   $0x0
  801d51:	6a 07                	push   $0x7
  801d53:	e8 ec fc ff ff       	call   801a44 <syscall>
  801d58:	83 c4 18             	add    $0x18,%esp
}
  801d5b:	c9                   	leave  
  801d5c:	c3                   	ret    

00801d5d <sys_exit_env>:


void sys_exit_env(void)
{
  801d5d:	55                   	push   %ebp
  801d5e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801d60:	6a 00                	push   $0x0
  801d62:	6a 00                	push   $0x0
  801d64:	6a 00                	push   $0x0
  801d66:	6a 00                	push   $0x0
  801d68:	6a 00                	push   $0x0
  801d6a:	6a 1c                	push   $0x1c
  801d6c:	e8 d3 fc ff ff       	call   801a44 <syscall>
  801d71:	83 c4 18             	add    $0x18,%esp
}
  801d74:	90                   	nop
  801d75:	c9                   	leave  
  801d76:	c3                   	ret    

00801d77 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801d77:	55                   	push   %ebp
  801d78:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801d7a:	6a 00                	push   $0x0
  801d7c:	6a 00                	push   $0x0
  801d7e:	ff 75 10             	pushl  0x10(%ebp)
  801d81:	ff 75 0c             	pushl  0xc(%ebp)
  801d84:	ff 75 08             	pushl  0x8(%ebp)
  801d87:	6a 13                	push   $0x13
  801d89:	e8 b6 fc ff ff       	call   801a44 <syscall>
  801d8e:	83 c4 18             	add    $0x18,%esp
	return ;
  801d91:	90                   	nop
}
  801d92:	c9                   	leave  
  801d93:	c3                   	ret    

00801d94 <sys_rcr2>:
uint32 sys_rcr2()
{
  801d94:	55                   	push   %ebp
  801d95:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801d97:	6a 00                	push   $0x0
  801d99:	6a 00                	push   $0x0
  801d9b:	6a 00                	push   $0x0
  801d9d:	6a 00                	push   $0x0
  801d9f:	6a 00                	push   $0x0
  801da1:	6a 1e                	push   $0x1e
  801da3:	e8 9c fc ff ff       	call   801a44 <syscall>
  801da8:	83 c4 18             	add    $0x18,%esp
}
  801dab:	c9                   	leave  
  801dac:	c3                   	ret    

00801dad <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801dad:	55                   	push   %ebp
  801dae:	89 e5                	mov    %esp,%ebp
  801db0:	83 ec 04             	sub    $0x4,%esp
  801db3:	8b 45 08             	mov    0x8(%ebp),%eax
  801db6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801db9:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801dbd:	6a 00                	push   $0x0
  801dbf:	6a 00                	push   $0x0
  801dc1:	6a 00                	push   $0x0
  801dc3:	6a 00                	push   $0x0
  801dc5:	50                   	push   %eax
  801dc6:	6a 1f                	push   $0x1f
  801dc8:	e8 77 fc ff ff       	call   801a44 <syscall>
  801dcd:	83 c4 18             	add    $0x18,%esp
	return ;
  801dd0:	90                   	nop
}
  801dd1:	c9                   	leave  
  801dd2:	c3                   	ret    

00801dd3 <rsttst>:
void rsttst()
{
  801dd3:	55                   	push   %ebp
  801dd4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801dd6:	6a 00                	push   $0x0
  801dd8:	6a 00                	push   $0x0
  801dda:	6a 00                	push   $0x0
  801ddc:	6a 00                	push   $0x0
  801dde:	6a 00                	push   $0x0
  801de0:	6a 21                	push   $0x21
  801de2:	e8 5d fc ff ff       	call   801a44 <syscall>
  801de7:	83 c4 18             	add    $0x18,%esp
	return ;
  801dea:	90                   	nop
}
  801deb:	c9                   	leave  
  801dec:	c3                   	ret    

00801ded <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801ded:	55                   	push   %ebp
  801dee:	89 e5                	mov    %esp,%ebp
  801df0:	83 ec 04             	sub    $0x4,%esp
  801df3:	8b 45 14             	mov    0x14(%ebp),%eax
  801df6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801df9:	8b 55 18             	mov    0x18(%ebp),%edx
  801dfc:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801e00:	52                   	push   %edx
  801e01:	50                   	push   %eax
  801e02:	ff 75 10             	pushl  0x10(%ebp)
  801e05:	ff 75 0c             	pushl  0xc(%ebp)
  801e08:	ff 75 08             	pushl  0x8(%ebp)
  801e0b:	6a 20                	push   $0x20
  801e0d:	e8 32 fc ff ff       	call   801a44 <syscall>
  801e12:	83 c4 18             	add    $0x18,%esp
	return ;
  801e15:	90                   	nop
}
  801e16:	c9                   	leave  
  801e17:	c3                   	ret    

00801e18 <chktst>:
void chktst(uint32 n)
{
  801e18:	55                   	push   %ebp
  801e19:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801e1b:	6a 00                	push   $0x0
  801e1d:	6a 00                	push   $0x0
  801e1f:	6a 00                	push   $0x0
  801e21:	6a 00                	push   $0x0
  801e23:	ff 75 08             	pushl  0x8(%ebp)
  801e26:	6a 22                	push   $0x22
  801e28:	e8 17 fc ff ff       	call   801a44 <syscall>
  801e2d:	83 c4 18             	add    $0x18,%esp
	return ;
  801e30:	90                   	nop
}
  801e31:	c9                   	leave  
  801e32:	c3                   	ret    

00801e33 <inctst>:

void inctst()
{
  801e33:	55                   	push   %ebp
  801e34:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801e36:	6a 00                	push   $0x0
  801e38:	6a 00                	push   $0x0
  801e3a:	6a 00                	push   $0x0
  801e3c:	6a 00                	push   $0x0
  801e3e:	6a 00                	push   $0x0
  801e40:	6a 23                	push   $0x23
  801e42:	e8 fd fb ff ff       	call   801a44 <syscall>
  801e47:	83 c4 18             	add    $0x18,%esp
	return ;
  801e4a:	90                   	nop
}
  801e4b:	c9                   	leave  
  801e4c:	c3                   	ret    

00801e4d <gettst>:
uint32 gettst()
{
  801e4d:	55                   	push   %ebp
  801e4e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801e50:	6a 00                	push   $0x0
  801e52:	6a 00                	push   $0x0
  801e54:	6a 00                	push   $0x0
  801e56:	6a 00                	push   $0x0
  801e58:	6a 00                	push   $0x0
  801e5a:	6a 24                	push   $0x24
  801e5c:	e8 e3 fb ff ff       	call   801a44 <syscall>
  801e61:	83 c4 18             	add    $0x18,%esp
}
  801e64:	c9                   	leave  
  801e65:	c3                   	ret    

00801e66 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801e66:	55                   	push   %ebp
  801e67:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801e69:	6a 00                	push   $0x0
  801e6b:	6a 00                	push   $0x0
  801e6d:	6a 00                	push   $0x0
  801e6f:	6a 00                	push   $0x0
  801e71:	6a 00                	push   $0x0
  801e73:	6a 25                	push   $0x25
  801e75:	e8 ca fb ff ff       	call   801a44 <syscall>
  801e7a:	83 c4 18             	add    $0x18,%esp
  801e7d:	a3 88 b0 81 00       	mov    %eax,0x81b088
	return uheapPlaceStrategy ;
  801e82:	a1 88 b0 81 00       	mov    0x81b088,%eax
}
  801e87:	c9                   	leave  
  801e88:	c3                   	ret    

00801e89 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801e89:	55                   	push   %ebp
  801e8a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801e8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801e8f:	a3 88 b0 81 00       	mov    %eax,0x81b088
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801e94:	6a 00                	push   $0x0
  801e96:	6a 00                	push   $0x0
  801e98:	6a 00                	push   $0x0
  801e9a:	6a 00                	push   $0x0
  801e9c:	ff 75 08             	pushl  0x8(%ebp)
  801e9f:	6a 26                	push   $0x26
  801ea1:	e8 9e fb ff ff       	call   801a44 <syscall>
  801ea6:	83 c4 18             	add    $0x18,%esp
	return ;
  801ea9:	90                   	nop
}
  801eaa:	c9                   	leave  
  801eab:	c3                   	ret    

00801eac <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801eac:	55                   	push   %ebp
  801ead:	89 e5                	mov    %esp,%ebp
  801eaf:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801eb0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801eb3:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801eb6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801eb9:	8b 45 08             	mov    0x8(%ebp),%eax
  801ebc:	6a 00                	push   $0x0
  801ebe:	53                   	push   %ebx
  801ebf:	51                   	push   %ecx
  801ec0:	52                   	push   %edx
  801ec1:	50                   	push   %eax
  801ec2:	6a 27                	push   $0x27
  801ec4:	e8 7b fb ff ff       	call   801a44 <syscall>
  801ec9:	83 c4 18             	add    $0x18,%esp
}
  801ecc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801ecf:	c9                   	leave  
  801ed0:	c3                   	ret    

00801ed1 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801ed1:	55                   	push   %ebp
  801ed2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801ed4:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ed7:	8b 45 08             	mov    0x8(%ebp),%eax
  801eda:	6a 00                	push   $0x0
  801edc:	6a 00                	push   $0x0
  801ede:	6a 00                	push   $0x0
  801ee0:	52                   	push   %edx
  801ee1:	50                   	push   %eax
  801ee2:	6a 28                	push   $0x28
  801ee4:	e8 5b fb ff ff       	call   801a44 <syscall>
  801ee9:	83 c4 18             	add    $0x18,%esp
}
  801eec:	c9                   	leave  
  801eed:	c3                   	ret    

00801eee <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801eee:	55                   	push   %ebp
  801eef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801ef1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ef4:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ef7:	8b 45 08             	mov    0x8(%ebp),%eax
  801efa:	6a 00                	push   $0x0
  801efc:	51                   	push   %ecx
  801efd:	ff 75 10             	pushl  0x10(%ebp)
  801f00:	52                   	push   %edx
  801f01:	50                   	push   %eax
  801f02:	6a 29                	push   $0x29
  801f04:	e8 3b fb ff ff       	call   801a44 <syscall>
  801f09:	83 c4 18             	add    $0x18,%esp
}
  801f0c:	c9                   	leave  
  801f0d:	c3                   	ret    

00801f0e <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801f0e:	55                   	push   %ebp
  801f0f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801f11:	6a 00                	push   $0x0
  801f13:	6a 00                	push   $0x0
  801f15:	ff 75 10             	pushl  0x10(%ebp)
  801f18:	ff 75 0c             	pushl  0xc(%ebp)
  801f1b:	ff 75 08             	pushl  0x8(%ebp)
  801f1e:	6a 12                	push   $0x12
  801f20:	e8 1f fb ff ff       	call   801a44 <syscall>
  801f25:	83 c4 18             	add    $0x18,%esp
	return ;
  801f28:	90                   	nop
}
  801f29:	c9                   	leave  
  801f2a:	c3                   	ret    

00801f2b <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801f2b:	55                   	push   %ebp
  801f2c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801f2e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f31:	8b 45 08             	mov    0x8(%ebp),%eax
  801f34:	6a 00                	push   $0x0
  801f36:	6a 00                	push   $0x0
  801f38:	6a 00                	push   $0x0
  801f3a:	52                   	push   %edx
  801f3b:	50                   	push   %eax
  801f3c:	6a 2a                	push   $0x2a
  801f3e:	e8 01 fb ff ff       	call   801a44 <syscall>
  801f43:	83 c4 18             	add    $0x18,%esp
	return;
  801f46:	90                   	nop
}
  801f47:	c9                   	leave  
  801f48:	c3                   	ret    

00801f49 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801f49:	55                   	push   %ebp
  801f4a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801f4c:	6a 00                	push   $0x0
  801f4e:	6a 00                	push   $0x0
  801f50:	6a 00                	push   $0x0
  801f52:	6a 00                	push   $0x0
  801f54:	6a 00                	push   $0x0
  801f56:	6a 2b                	push   $0x2b
  801f58:	e8 e7 fa ff ff       	call   801a44 <syscall>
  801f5d:	83 c4 18             	add    $0x18,%esp
}
  801f60:	c9                   	leave  
  801f61:	c3                   	ret    

00801f62 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801f62:	55                   	push   %ebp
  801f63:	89 e5                	mov    %esp,%ebp
  801f65:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801f68:	83 ec 04             	sub    $0x4,%esp
  801f6b:	68 68 2d 80 00       	push   $0x802d68
  801f70:	68 0a 01 00 00       	push   $0x10a
  801f75:	68 78 2d 80 00       	push   $0x802d78
  801f7a:	e8 12 e9 ff ff       	call   800891 <_panic>

00801f7f <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801f7f:	55                   	push   %ebp
  801f80:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801f82:	6a 00                	push   $0x0
  801f84:	6a 00                	push   $0x0
  801f86:	6a 00                	push   $0x0
  801f88:	ff 75 0c             	pushl  0xc(%ebp)
  801f8b:	ff 75 08             	pushl  0x8(%ebp)
  801f8e:	6a 33                	push   $0x33
  801f90:	e8 af fa ff ff       	call   801a44 <syscall>
  801f95:	83 c4 18             	add    $0x18,%esp
	return;
  801f98:	90                   	nop
}
  801f99:	c9                   	leave  
  801f9a:	c3                   	ret    

00801f9b <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801f9b:	55                   	push   %ebp
  801f9c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801f9e:	6a 00                	push   $0x0
  801fa0:	6a 00                	push   $0x0
  801fa2:	6a 00                	push   $0x0
  801fa4:	ff 75 0c             	pushl  0xc(%ebp)
  801fa7:	ff 75 08             	pushl  0x8(%ebp)
  801faa:	6a 34                	push   $0x34
  801fac:	e8 93 fa ff ff       	call   801a44 <syscall>
  801fb1:	83 c4 18             	add    $0x18,%esp
	return ;
  801fb4:	90                   	nop
}
  801fb5:	c9                   	leave  
  801fb6:	c3                   	ret    
  801fb7:	90                   	nop

00801fb8 <__udivdi3>:
  801fb8:	55                   	push   %ebp
  801fb9:	57                   	push   %edi
  801fba:	56                   	push   %esi
  801fbb:	53                   	push   %ebx
  801fbc:	83 ec 1c             	sub    $0x1c,%esp
  801fbf:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801fc3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801fc7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801fcb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801fcf:	89 ca                	mov    %ecx,%edx
  801fd1:	89 f8                	mov    %edi,%eax
  801fd3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801fd7:	85 f6                	test   %esi,%esi
  801fd9:	75 2d                	jne    802008 <__udivdi3+0x50>
  801fdb:	39 cf                	cmp    %ecx,%edi
  801fdd:	77 65                	ja     802044 <__udivdi3+0x8c>
  801fdf:	89 fd                	mov    %edi,%ebp
  801fe1:	85 ff                	test   %edi,%edi
  801fe3:	75 0b                	jne    801ff0 <__udivdi3+0x38>
  801fe5:	b8 01 00 00 00       	mov    $0x1,%eax
  801fea:	31 d2                	xor    %edx,%edx
  801fec:	f7 f7                	div    %edi
  801fee:	89 c5                	mov    %eax,%ebp
  801ff0:	31 d2                	xor    %edx,%edx
  801ff2:	89 c8                	mov    %ecx,%eax
  801ff4:	f7 f5                	div    %ebp
  801ff6:	89 c1                	mov    %eax,%ecx
  801ff8:	89 d8                	mov    %ebx,%eax
  801ffa:	f7 f5                	div    %ebp
  801ffc:	89 cf                	mov    %ecx,%edi
  801ffe:	89 fa                	mov    %edi,%edx
  802000:	83 c4 1c             	add    $0x1c,%esp
  802003:	5b                   	pop    %ebx
  802004:	5e                   	pop    %esi
  802005:	5f                   	pop    %edi
  802006:	5d                   	pop    %ebp
  802007:	c3                   	ret    
  802008:	39 ce                	cmp    %ecx,%esi
  80200a:	77 28                	ja     802034 <__udivdi3+0x7c>
  80200c:	0f bd fe             	bsr    %esi,%edi
  80200f:	83 f7 1f             	xor    $0x1f,%edi
  802012:	75 40                	jne    802054 <__udivdi3+0x9c>
  802014:	39 ce                	cmp    %ecx,%esi
  802016:	72 0a                	jb     802022 <__udivdi3+0x6a>
  802018:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80201c:	0f 87 9e 00 00 00    	ja     8020c0 <__udivdi3+0x108>
  802022:	b8 01 00 00 00       	mov    $0x1,%eax
  802027:	89 fa                	mov    %edi,%edx
  802029:	83 c4 1c             	add    $0x1c,%esp
  80202c:	5b                   	pop    %ebx
  80202d:	5e                   	pop    %esi
  80202e:	5f                   	pop    %edi
  80202f:	5d                   	pop    %ebp
  802030:	c3                   	ret    
  802031:	8d 76 00             	lea    0x0(%esi),%esi
  802034:	31 ff                	xor    %edi,%edi
  802036:	31 c0                	xor    %eax,%eax
  802038:	89 fa                	mov    %edi,%edx
  80203a:	83 c4 1c             	add    $0x1c,%esp
  80203d:	5b                   	pop    %ebx
  80203e:	5e                   	pop    %esi
  80203f:	5f                   	pop    %edi
  802040:	5d                   	pop    %ebp
  802041:	c3                   	ret    
  802042:	66 90                	xchg   %ax,%ax
  802044:	89 d8                	mov    %ebx,%eax
  802046:	f7 f7                	div    %edi
  802048:	31 ff                	xor    %edi,%edi
  80204a:	89 fa                	mov    %edi,%edx
  80204c:	83 c4 1c             	add    $0x1c,%esp
  80204f:	5b                   	pop    %ebx
  802050:	5e                   	pop    %esi
  802051:	5f                   	pop    %edi
  802052:	5d                   	pop    %ebp
  802053:	c3                   	ret    
  802054:	bd 20 00 00 00       	mov    $0x20,%ebp
  802059:	89 eb                	mov    %ebp,%ebx
  80205b:	29 fb                	sub    %edi,%ebx
  80205d:	89 f9                	mov    %edi,%ecx
  80205f:	d3 e6                	shl    %cl,%esi
  802061:	89 c5                	mov    %eax,%ebp
  802063:	88 d9                	mov    %bl,%cl
  802065:	d3 ed                	shr    %cl,%ebp
  802067:	89 e9                	mov    %ebp,%ecx
  802069:	09 f1                	or     %esi,%ecx
  80206b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80206f:	89 f9                	mov    %edi,%ecx
  802071:	d3 e0                	shl    %cl,%eax
  802073:	89 c5                	mov    %eax,%ebp
  802075:	89 d6                	mov    %edx,%esi
  802077:	88 d9                	mov    %bl,%cl
  802079:	d3 ee                	shr    %cl,%esi
  80207b:	89 f9                	mov    %edi,%ecx
  80207d:	d3 e2                	shl    %cl,%edx
  80207f:	8b 44 24 08          	mov    0x8(%esp),%eax
  802083:	88 d9                	mov    %bl,%cl
  802085:	d3 e8                	shr    %cl,%eax
  802087:	09 c2                	or     %eax,%edx
  802089:	89 d0                	mov    %edx,%eax
  80208b:	89 f2                	mov    %esi,%edx
  80208d:	f7 74 24 0c          	divl   0xc(%esp)
  802091:	89 d6                	mov    %edx,%esi
  802093:	89 c3                	mov    %eax,%ebx
  802095:	f7 e5                	mul    %ebp
  802097:	39 d6                	cmp    %edx,%esi
  802099:	72 19                	jb     8020b4 <__udivdi3+0xfc>
  80209b:	74 0b                	je     8020a8 <__udivdi3+0xf0>
  80209d:	89 d8                	mov    %ebx,%eax
  80209f:	31 ff                	xor    %edi,%edi
  8020a1:	e9 58 ff ff ff       	jmp    801ffe <__udivdi3+0x46>
  8020a6:	66 90                	xchg   %ax,%ax
  8020a8:	8b 54 24 08          	mov    0x8(%esp),%edx
  8020ac:	89 f9                	mov    %edi,%ecx
  8020ae:	d3 e2                	shl    %cl,%edx
  8020b0:	39 c2                	cmp    %eax,%edx
  8020b2:	73 e9                	jae    80209d <__udivdi3+0xe5>
  8020b4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8020b7:	31 ff                	xor    %edi,%edi
  8020b9:	e9 40 ff ff ff       	jmp    801ffe <__udivdi3+0x46>
  8020be:	66 90                	xchg   %ax,%ax
  8020c0:	31 c0                	xor    %eax,%eax
  8020c2:	e9 37 ff ff ff       	jmp    801ffe <__udivdi3+0x46>
  8020c7:	90                   	nop

008020c8 <__umoddi3>:
  8020c8:	55                   	push   %ebp
  8020c9:	57                   	push   %edi
  8020ca:	56                   	push   %esi
  8020cb:	53                   	push   %ebx
  8020cc:	83 ec 1c             	sub    $0x1c,%esp
  8020cf:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8020d3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8020d7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8020db:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8020df:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8020e3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8020e7:	89 f3                	mov    %esi,%ebx
  8020e9:	89 fa                	mov    %edi,%edx
  8020eb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8020ef:	89 34 24             	mov    %esi,(%esp)
  8020f2:	85 c0                	test   %eax,%eax
  8020f4:	75 1a                	jne    802110 <__umoddi3+0x48>
  8020f6:	39 f7                	cmp    %esi,%edi
  8020f8:	0f 86 a2 00 00 00    	jbe    8021a0 <__umoddi3+0xd8>
  8020fe:	89 c8                	mov    %ecx,%eax
  802100:	89 f2                	mov    %esi,%edx
  802102:	f7 f7                	div    %edi
  802104:	89 d0                	mov    %edx,%eax
  802106:	31 d2                	xor    %edx,%edx
  802108:	83 c4 1c             	add    $0x1c,%esp
  80210b:	5b                   	pop    %ebx
  80210c:	5e                   	pop    %esi
  80210d:	5f                   	pop    %edi
  80210e:	5d                   	pop    %ebp
  80210f:	c3                   	ret    
  802110:	39 f0                	cmp    %esi,%eax
  802112:	0f 87 ac 00 00 00    	ja     8021c4 <__umoddi3+0xfc>
  802118:	0f bd e8             	bsr    %eax,%ebp
  80211b:	83 f5 1f             	xor    $0x1f,%ebp
  80211e:	0f 84 ac 00 00 00    	je     8021d0 <__umoddi3+0x108>
  802124:	bf 20 00 00 00       	mov    $0x20,%edi
  802129:	29 ef                	sub    %ebp,%edi
  80212b:	89 fe                	mov    %edi,%esi
  80212d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802131:	89 e9                	mov    %ebp,%ecx
  802133:	d3 e0                	shl    %cl,%eax
  802135:	89 d7                	mov    %edx,%edi
  802137:	89 f1                	mov    %esi,%ecx
  802139:	d3 ef                	shr    %cl,%edi
  80213b:	09 c7                	or     %eax,%edi
  80213d:	89 e9                	mov    %ebp,%ecx
  80213f:	d3 e2                	shl    %cl,%edx
  802141:	89 14 24             	mov    %edx,(%esp)
  802144:	89 d8                	mov    %ebx,%eax
  802146:	d3 e0                	shl    %cl,%eax
  802148:	89 c2                	mov    %eax,%edx
  80214a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80214e:	d3 e0                	shl    %cl,%eax
  802150:	89 44 24 04          	mov    %eax,0x4(%esp)
  802154:	8b 44 24 08          	mov    0x8(%esp),%eax
  802158:	89 f1                	mov    %esi,%ecx
  80215a:	d3 e8                	shr    %cl,%eax
  80215c:	09 d0                	or     %edx,%eax
  80215e:	d3 eb                	shr    %cl,%ebx
  802160:	89 da                	mov    %ebx,%edx
  802162:	f7 f7                	div    %edi
  802164:	89 d3                	mov    %edx,%ebx
  802166:	f7 24 24             	mull   (%esp)
  802169:	89 c6                	mov    %eax,%esi
  80216b:	89 d1                	mov    %edx,%ecx
  80216d:	39 d3                	cmp    %edx,%ebx
  80216f:	0f 82 87 00 00 00    	jb     8021fc <__umoddi3+0x134>
  802175:	0f 84 91 00 00 00    	je     80220c <__umoddi3+0x144>
  80217b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80217f:	29 f2                	sub    %esi,%edx
  802181:	19 cb                	sbb    %ecx,%ebx
  802183:	89 d8                	mov    %ebx,%eax
  802185:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802189:	d3 e0                	shl    %cl,%eax
  80218b:	89 e9                	mov    %ebp,%ecx
  80218d:	d3 ea                	shr    %cl,%edx
  80218f:	09 d0                	or     %edx,%eax
  802191:	89 e9                	mov    %ebp,%ecx
  802193:	d3 eb                	shr    %cl,%ebx
  802195:	89 da                	mov    %ebx,%edx
  802197:	83 c4 1c             	add    $0x1c,%esp
  80219a:	5b                   	pop    %ebx
  80219b:	5e                   	pop    %esi
  80219c:	5f                   	pop    %edi
  80219d:	5d                   	pop    %ebp
  80219e:	c3                   	ret    
  80219f:	90                   	nop
  8021a0:	89 fd                	mov    %edi,%ebp
  8021a2:	85 ff                	test   %edi,%edi
  8021a4:	75 0b                	jne    8021b1 <__umoddi3+0xe9>
  8021a6:	b8 01 00 00 00       	mov    $0x1,%eax
  8021ab:	31 d2                	xor    %edx,%edx
  8021ad:	f7 f7                	div    %edi
  8021af:	89 c5                	mov    %eax,%ebp
  8021b1:	89 f0                	mov    %esi,%eax
  8021b3:	31 d2                	xor    %edx,%edx
  8021b5:	f7 f5                	div    %ebp
  8021b7:	89 c8                	mov    %ecx,%eax
  8021b9:	f7 f5                	div    %ebp
  8021bb:	89 d0                	mov    %edx,%eax
  8021bd:	e9 44 ff ff ff       	jmp    802106 <__umoddi3+0x3e>
  8021c2:	66 90                	xchg   %ax,%ax
  8021c4:	89 c8                	mov    %ecx,%eax
  8021c6:	89 f2                	mov    %esi,%edx
  8021c8:	83 c4 1c             	add    $0x1c,%esp
  8021cb:	5b                   	pop    %ebx
  8021cc:	5e                   	pop    %esi
  8021cd:	5f                   	pop    %edi
  8021ce:	5d                   	pop    %ebp
  8021cf:	c3                   	ret    
  8021d0:	3b 04 24             	cmp    (%esp),%eax
  8021d3:	72 06                	jb     8021db <__umoddi3+0x113>
  8021d5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8021d9:	77 0f                	ja     8021ea <__umoddi3+0x122>
  8021db:	89 f2                	mov    %esi,%edx
  8021dd:	29 f9                	sub    %edi,%ecx
  8021df:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8021e3:	89 14 24             	mov    %edx,(%esp)
  8021e6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8021ea:	8b 44 24 04          	mov    0x4(%esp),%eax
  8021ee:	8b 14 24             	mov    (%esp),%edx
  8021f1:	83 c4 1c             	add    $0x1c,%esp
  8021f4:	5b                   	pop    %ebx
  8021f5:	5e                   	pop    %esi
  8021f6:	5f                   	pop    %edi
  8021f7:	5d                   	pop    %ebp
  8021f8:	c3                   	ret    
  8021f9:	8d 76 00             	lea    0x0(%esi),%esi
  8021fc:	2b 04 24             	sub    (%esp),%eax
  8021ff:	19 fa                	sbb    %edi,%edx
  802201:	89 d1                	mov    %edx,%ecx
  802203:	89 c6                	mov    %eax,%esi
  802205:	e9 71 ff ff ff       	jmp    80217b <__umoddi3+0xb3>
  80220a:	66 90                	xchg   %ax,%ax
  80220c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802210:	72 ea                	jb     8021fc <__umoddi3+0x134>
  802212:	89 d9                	mov    %ebx,%ecx
  802214:	e9 62 ff ff ff       	jmp    80217b <__umoddi3+0xb3>
