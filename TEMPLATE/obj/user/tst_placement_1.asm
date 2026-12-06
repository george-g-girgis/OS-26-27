
obj/user/tst_placement_1:     file format elf32-i386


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
  800031:	e8 94 03 00 00       	call   8003ca <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>
uint8 __tmpArr__[PAGE_SIZE * 6] = {0};
extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	53                   	push   %ebx
  80003c:	81 ec 74 00 00 01    	sub    $0x1000074,%esp
	printStats = 0;
  800042:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  800049:	00 00 00 

	int freePages = sys_calculate_free_frames();
  80004c:	e8 c7 18 00 00       	call   801918 <sys_calculate_free_frames>
  800051:	89 45 ec             	mov    %eax,-0x14(%ebp)
	//	panic("envID = %d\n",envID);
	char arr[PAGE_SIZE*1024*4];

	uint32 actual_active_list[17] ;
	{
		actual_active_list[0] = 0xedbfd000;
  800054:	c7 85 90 ff ff fe 00 	movl   $0xedbfd000,-0x1000070(%ebp)
  80005b:	d0 bf ed 
		actual_active_list[1] = 0xeebfd000;
  80005e:	c7 85 94 ff ff fe 00 	movl   $0xeebfd000,-0x100006c(%ebp)
  800065:	d0 bf ee 
		actual_active_list[2] = 0x809000;
  800068:	c7 85 98 ff ff fe 00 	movl   $0x809000,-0x1000068(%ebp)
  80006f:	90 80 00 
		actual_active_list[3] = 0x808000;
  800072:	c7 85 9c ff ff fe 00 	movl   $0x808000,-0x1000064(%ebp)
  800079:	80 80 00 
		actual_active_list[4] = 0x807000;
  80007c:	c7 85 a0 ff ff fe 00 	movl   $0x807000,-0x1000060(%ebp)
  800083:	70 80 00 
		actual_active_list[5] = 0x806000;
  800086:	c7 85 a4 ff ff fe 00 	movl   $0x806000,-0x100005c(%ebp)
  80008d:	60 80 00 
		actual_active_list[6] = 0x805000;
  800090:	c7 85 a8 ff ff fe 00 	movl   $0x805000,-0x1000058(%ebp)
  800097:	50 80 00 
		actual_active_list[7] = 0x804000;
  80009a:	c7 85 ac ff ff fe 00 	movl   $0x804000,-0x1000054(%ebp)
  8000a1:	40 80 00 
		actual_active_list[8] = 0x803000;
  8000a4:	c7 85 b0 ff ff fe 00 	movl   $0x803000,-0x1000050(%ebp)
  8000ab:	30 80 00 
		actual_active_list[9] = 0x802000;
  8000ae:	c7 85 b4 ff ff fe 00 	movl   $0x802000,-0x100004c(%ebp)
  8000b5:	20 80 00 
		actual_active_list[10] = 0x801000;
  8000b8:	c7 85 b8 ff ff fe 00 	movl   $0x801000,-0x1000048(%ebp)
  8000bf:	10 80 00 
		actual_active_list[11] = 0x800000;
  8000c2:	c7 85 bc ff ff fe 00 	movl   $0x800000,-0x1000044(%ebp)
  8000c9:	00 80 00 
	}
	uint32 actual_second_list[2] = {};
  8000cc:	c7 85 88 ff ff fe 00 	movl   $0x0,-0x1000078(%ebp)
  8000d3:	00 00 00 
  8000d6:	c7 85 8c ff ff fe 00 	movl   $0x0,-0x1000074(%ebp)
  8000dd:	00 00 00 

	("STEP 0: checking Initial LRU lists entries ...\n");
	{
		int check = sys_check_LRU_lists(actual_active_list, actual_second_list, 12, 0);
  8000e0:	6a 00                	push   $0x0
  8000e2:	6a 0c                	push   $0xc
  8000e4:	8d 85 88 ff ff fe    	lea    -0x1000078(%ebp),%eax
  8000ea:	50                   	push   %eax
  8000eb:	8d 85 90 ff ff fe    	lea    -0x1000070(%ebp),%eax
  8000f1:	50                   	push   %eax
  8000f2:	e8 6a 1b 00 00       	call   801c61 <sys_check_LRU_lists>
  8000f7:	83 c4 10             	add    $0x10,%esp
  8000fa:	89 45 e8             	mov    %eax,-0x18(%ebp)
		if(check == 0)
  8000fd:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800101:	75 14                	jne    800117 <_main+0xdf>
			panic("INITIAL PAGE LRU LISTs entry checking failed! Review size of the LRU lists!!\n*****IF CORRECT, CHECK THE ISSUE WITH THE STAFF*****");
  800103:	83 ec 04             	sub    $0x4,%esp
  800106:	68 e0 1f 80 00       	push   $0x801fe0
  80010b:	6a 29                	push   $0x29
  80010d:	68 62 20 80 00       	push   $0x802062
  800112:	e8 2f 05 00 00       	call   800646 <_panic>
	}

	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  800117:	e8 47 18 00 00       	call   801963 <sys_pf_calculate_allocated_pages>
  80011c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	int i=0;
  80011f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for(;i<=PAGE_SIZE;i++)
  800126:	eb 11                	jmp    800139 <_main+0x101>
	{
		arr[i] = 'A';
  800128:	8d 95 d4 ff ff fe    	lea    -0x100002c(%ebp),%edx
  80012e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800131:	01 d0                	add    %edx,%eax
  800133:	c6 00 41             	movb   $0x41,(%eax)
			panic("INITIAL PAGE LRU LISTs entry checking failed! Review size of the LRU lists!!\n*****IF CORRECT, CHECK THE ISSUE WITH THE STAFF*****");
	}

	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
	int i=0;
	for(;i<=PAGE_SIZE;i++)
  800136:	ff 45 f4             	incl   -0xc(%ebp)
  800139:	81 7d f4 00 10 00 00 	cmpl   $0x1000,-0xc(%ebp)
  800140:	7e e6                	jle    800128 <_main+0xf0>
	{
		arr[i] = 'A';
	}
//	panic("1. free frames = %d\n", sys_calculate_free_frames());

	i=PAGE_SIZE*1024;
  800142:	c7 45 f4 00 00 40 00 	movl   $0x400000,-0xc(%ebp)
	for(;i<=(PAGE_SIZE*1024 + PAGE_SIZE);i++)
  800149:	eb 11                	jmp    80015c <_main+0x124>
	{
		arr[i] = 'A';
  80014b:	8d 95 d4 ff ff fe    	lea    -0x100002c(%ebp),%edx
  800151:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800154:	01 d0                	add    %edx,%eax
  800156:	c6 00 41             	movb   $0x41,(%eax)
		arr[i] = 'A';
	}
//	panic("1. free frames = %d\n", sys_calculate_free_frames());

	i=PAGE_SIZE*1024;
	for(;i<=(PAGE_SIZE*1024 + PAGE_SIZE);i++)
  800159:	ff 45 f4             	incl   -0xc(%ebp)
  80015c:	81 7d f4 00 10 40 00 	cmpl   $0x401000,-0xc(%ebp)
  800163:	7e e6                	jle    80014b <_main+0x113>
	{
		arr[i] = 'A';
	}
	//panic("2. free frames = %d\n", sys_calculate_free_frames());

	i=PAGE_SIZE*1024*2;
  800165:	c7 45 f4 00 00 80 00 	movl   $0x800000,-0xc(%ebp)
	for(;i<=(PAGE_SIZE*1024*2 + PAGE_SIZE);i++)
  80016c:	eb 11                	jmp    80017f <_main+0x147>
	{
		arr[i] = 'A';
  80016e:	8d 95 d4 ff ff fe    	lea    -0x100002c(%ebp),%edx
  800174:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800177:	01 d0                	add    %edx,%eax
  800179:	c6 00 41             	movb   $0x41,(%eax)
		arr[i] = 'A';
	}
	//panic("2. free frames = %d\n", sys_calculate_free_frames());

	i=PAGE_SIZE*1024*2;
	for(;i<=(PAGE_SIZE*1024*2 + PAGE_SIZE);i++)
  80017c:	ff 45 f4             	incl   -0xc(%ebp)
  80017f:	81 7d f4 00 10 80 00 	cmpl   $0x801000,-0xc(%ebp)
  800186:	7e e6                	jle    80016e <_main+0x136>
		arr[i] = 'A';
	}
	//panic("3. free frames = %d\n", sys_calculate_free_frames());


	bool is_correct = 1;
  800188:	c7 45 e0 01 00 00 00 	movl   $0x1,-0x20(%ebp)
	uint32 expected, actual ;
	cprintf_colored(TEXT_light_cyan, "%~STEP A: checking PLACEMENT fault handling ... \n");
  80018f:	83 ec 08             	sub    $0x8,%esp
  800192:	68 7c 20 80 00       	push   $0x80207c
  800197:	6a 0b                	push   $0xb
  800199:	e8 a3 07 00 00       	call   800941 <cprintf_colored>
  80019e:	83 c4 10             	add    $0x10,%esp
	{
		if( arr[0] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n");}
  8001a1:	8a 85 d4 ff ff fe    	mov    -0x100002c(%ebp),%al
  8001a7:	3c 41                	cmp    $0x41,%al
  8001a9:	74 1b                	je     8001c6 <_main+0x18e>
  8001ab:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8001b2:	83 ec 04             	sub    $0x4,%esp
  8001b5:	68 b0 20 80 00       	push   $0x8020b0
  8001ba:	6a 47                	push   $0x47
  8001bc:	68 62 20 80 00       	push   $0x802062
  8001c1:	e8 80 04 00 00       	call   800646 <_panic>
		if( arr[PAGE_SIZE] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n");}
  8001c6:	8a 85 d4 0f 00 ff    	mov    -0xfff02c(%ebp),%al
  8001cc:	3c 41                	cmp    $0x41,%al
  8001ce:	74 1b                	je     8001eb <_main+0x1b3>
  8001d0:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8001d7:	83 ec 04             	sub    $0x4,%esp
  8001da:	68 b0 20 80 00       	push   $0x8020b0
  8001df:	6a 48                	push   $0x48
  8001e1:	68 62 20 80 00       	push   $0x802062
  8001e6:	e8 5b 04 00 00       	call   800646 <_panic>

		if( arr[PAGE_SIZE*1024] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n"); }
  8001eb:	8a 85 d4 ff 3f ff    	mov    -0xc0002c(%ebp),%al
  8001f1:	3c 41                	cmp    $0x41,%al
  8001f3:	74 1b                	je     800210 <_main+0x1d8>
  8001f5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8001fc:	83 ec 04             	sub    $0x4,%esp
  8001ff:	68 b0 20 80 00       	push   $0x8020b0
  800204:	6a 4a                	push   $0x4a
  800206:	68 62 20 80 00       	push   $0x802062
  80020b:	e8 36 04 00 00       	call   800646 <_panic>
		if( arr[PAGE_SIZE*1025] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n"); }
  800210:	8a 85 d4 0f 40 ff    	mov    -0xbff02c(%ebp),%al
  800216:	3c 41                	cmp    $0x41,%al
  800218:	74 1b                	je     800235 <_main+0x1fd>
  80021a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800221:	83 ec 04             	sub    $0x4,%esp
  800224:	68 b0 20 80 00       	push   $0x8020b0
  800229:	6a 4b                	push   $0x4b
  80022b:	68 62 20 80 00       	push   $0x802062
  800230:	e8 11 04 00 00       	call   800646 <_panic>

		if( arr[PAGE_SIZE*1024*2] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n"); }
  800235:	8a 85 d4 ff 7f ff    	mov    -0x80002c(%ebp),%al
  80023b:	3c 41                	cmp    $0x41,%al
  80023d:	74 1b                	je     80025a <_main+0x222>
  80023f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800246:	83 ec 04             	sub    $0x4,%esp
  800249:	68 b0 20 80 00       	push   $0x8020b0
  80024e:	6a 4d                	push   $0x4d
  800250:	68 62 20 80 00       	push   $0x802062
  800255:	e8 ec 03 00 00       	call   800646 <_panic>
		if( arr[PAGE_SIZE*1024*2 + PAGE_SIZE] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n"); }
  80025a:	8a 85 d4 0f 80 ff    	mov    -0x7ff02c(%ebp),%al
  800260:	3c 41                	cmp    $0x41,%al
  800262:	74 1b                	je     80027f <_main+0x247>
  800264:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80026b:	83 ec 04             	sub    $0x4,%esp
  80026e:	68 b0 20 80 00       	push   $0x8020b0
  800273:	6a 4e                	push   $0x4e
  800275:	68 62 20 80 00       	push   $0x802062
  80027a:	e8 c7 03 00 00       	call   800646 <_panic>

		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) { is_correct = 0; panic("new stack pages should NOT written to Page File until it's replaced\n"); }
  80027f:	e8 df 16 00 00       	call   801963 <sys_pf_calculate_allocated_pages>
  800284:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800287:	74 1b                	je     8002a4 <_main+0x26c>
  800289:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800290:	83 ec 04             	sub    $0x4,%esp
  800293:	68 d0 20 80 00       	push   $0x8020d0
  800298:	6a 50                	push   $0x50
  80029a:	68 62 20 80 00       	push   $0x802062
  80029f:	e8 a2 03 00 00       	call   800646 <_panic>

		expected = 6 /*pages*/ + 3 /*tables*/ - 2 /*table + page due to a fault in the 1st call of sys_calculate_free_frames*/;
  8002a4:	c7 45 dc 07 00 00 00 	movl   $0x7,-0x24(%ebp)
		actual = (freePages - sys_calculate_free_frames()) ;
  8002ab:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8002ae:	e8 65 16 00 00       	call   801918 <sys_calculate_free_frames>
  8002b3:	29 c3                	sub    %eax,%ebx
  8002b5:	89 d8                	mov    %ebx,%eax
  8002b7:	89 45 d8             	mov    %eax,-0x28(%ebp)
		//actual = (initFreeFrames - sys_calculate_free_frames()) ;

		if(actual != expected) { is_correct = 0; panic("allocated memory size incorrect. Expected = %d, Actual = %d\n", expected, actual); }
  8002ba:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8002bd:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8002c0:	74 21                	je     8002e3 <_main+0x2ab>
  8002c2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8002c9:	83 ec 0c             	sub    $0xc,%esp
  8002cc:	ff 75 d8             	pushl  -0x28(%ebp)
  8002cf:	ff 75 dc             	pushl  -0x24(%ebp)
  8002d2:	68 18 21 80 00       	push   $0x802118
  8002d7:	6a 56                	push   $0x56
  8002d9:	68 62 20 80 00       	push   $0x802062
  8002de:	e8 63 03 00 00       	call   800646 <_panic>
	}
	cprintf_colored(TEXT_light_cyan, "%~STEP A passed: PLACEMENT fault handling works!\n\n");
  8002e3:	83 ec 08             	sub    $0x8,%esp
  8002e6:	68 58 21 80 00       	push   $0x802158
  8002eb:	6a 0b                	push   $0xb
  8002ed:	e8 4f 06 00 00       	call   800941 <cprintf_colored>
  8002f2:	83 c4 10             	add    $0x10,%esp

	for (int i=16;i>4;i--)
  8002f5:	c7 45 f0 10 00 00 00 	movl   $0x10,-0x10(%ebp)
  8002fc:	eb 1a                	jmp    800318 <_main+0x2e0>
		actual_active_list[i]=actual_active_list[i-5];
  8002fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800301:	83 e8 05             	sub    $0x5,%eax
  800304:	8b 94 85 90 ff ff fe 	mov    -0x1000070(%ebp,%eax,4),%edx
  80030b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80030e:	89 94 85 90 ff ff fe 	mov    %edx,-0x1000070(%ebp,%eax,4)

		if(actual != expected) { is_correct = 0; panic("allocated memory size incorrect. Expected = %d, Actual = %d\n", expected, actual); }
	}
	cprintf_colored(TEXT_light_cyan, "%~STEP A passed: PLACEMENT fault handling works!\n\n");

	for (int i=16;i>4;i--)
  800315:	ff 4d f0             	decl   -0x10(%ebp)
  800318:	83 7d f0 04          	cmpl   $0x4,-0x10(%ebp)
  80031c:	7f e0                	jg     8002fe <_main+0x2c6>
		actual_active_list[i]=actual_active_list[i-5];

	actual_active_list[0]=0xee3fe000;
  80031e:	c7 85 90 ff ff fe 00 	movl   $0xee3fe000,-0x1000070(%ebp)
  800325:	e0 3f ee 
	actual_active_list[1]=0xee3fd000;
  800328:	c7 85 94 ff ff fe 00 	movl   $0xee3fd000,-0x100006c(%ebp)
  80032f:	d0 3f ee 
	actual_active_list[2]=0xedffe000;
  800332:	c7 85 98 ff ff fe 00 	movl   $0xedffe000,-0x1000068(%ebp)
  800339:	e0 ff ed 
	actual_active_list[3]=0xedffd000;
  80033c:	c7 85 9c ff ff fe 00 	movl   $0xedffd000,-0x1000064(%ebp)
  800343:	d0 ff ed 
	actual_active_list[4]=0xedbfe000;
  800346:	c7 85 a0 ff ff fe 00 	movl   $0xedbfe000,-0x1000060(%ebp)
  80034d:	e0 bf ed 

	cprintf_colored(TEXT_light_cyan, "%~STEP B: checking LRU lists entries ...\n");
  800350:	83 ec 08             	sub    $0x8,%esp
  800353:	68 8c 21 80 00       	push   $0x80218c
  800358:	6a 0b                	push   $0xb
  80035a:	e8 e2 05 00 00       	call   800941 <cprintf_colored>
  80035f:	83 c4 10             	add    $0x10,%esp
	{
		int check = sys_check_LRU_lists(actual_active_list, actual_second_list, 17, 0);
  800362:	6a 00                	push   $0x0
  800364:	6a 11                	push   $0x11
  800366:	8d 85 88 ff ff fe    	lea    -0x1000078(%ebp),%eax
  80036c:	50                   	push   %eax
  80036d:	8d 85 90 ff ff fe    	lea    -0x1000070(%ebp),%eax
  800373:	50                   	push   %eax
  800374:	e8 e8 18 00 00       	call   801c61 <sys_check_LRU_lists>
  800379:	83 c4 10             	add    $0x10,%esp
  80037c:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			if(check == 0)
  80037f:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  800383:	75 1b                	jne    8003a0 <_main+0x368>
				{ is_correct = 0; panic("LRU lists entries are not correct, check your logic again!!\n"); }
  800385:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80038c:	83 ec 04             	sub    $0x4,%esp
  80038f:	68 b8 21 80 00       	push   $0x8021b8
  800394:	6a 67                	push   $0x67
  800396:	68 62 20 80 00       	push   $0x802062
  80039b:	e8 a6 02 00 00       	call   800646 <_panic>
	}
	cprintf_colored(TEXT_light_cyan, "%~STEP B passed: LRU lists entries test are correct\n\n");
  8003a0:	83 ec 08             	sub    $0x8,%esp
  8003a3:	68 f8 21 80 00       	push   $0x8021f8
  8003a8:	6a 0b                	push   $0xb
  8003aa:	e8 92 05 00 00       	call   800941 <cprintf_colored>
  8003af:	83 c4 10             	add    $0x10,%esp

	cprintf_colored(TEXT_light_green, "%~\nCongratulations!! Test of PAGE PLACEMENT FIRST SCENARIO completed successfully\n");
  8003b2:	83 ec 08             	sub    $0x8,%esp
  8003b5:	68 30 22 80 00       	push   $0x802230
  8003ba:	6a 0a                	push   $0xa
  8003bc:	e8 80 05 00 00       	call   800941 <cprintf_colored>
  8003c1:	83 c4 10             	add    $0x10,%esp

	return;
  8003c4:	90                   	nop
}
  8003c5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8003c8:	c9                   	leave  
  8003c9:	c3                   	ret    

008003ca <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8003ca:	55                   	push   %ebp
  8003cb:	89 e5                	mov    %esp,%ebp
  8003cd:	57                   	push   %edi
  8003ce:	56                   	push   %esi
  8003cf:	53                   	push   %ebx
  8003d0:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8003d6:	e8 05 17 00 00       	call   801ae0 <sys_getenvindex>
  8003db:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8003de:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8003e1:	89 d0                	mov    %edx,%eax
  8003e3:	c1 e0 03             	shl    $0x3,%eax
  8003e6:	01 d0                	add    %edx,%eax
  8003e8:	c1 e0 05             	shl    $0x5,%eax
  8003eb:	01 d0                	add    %edx,%eax
  8003ed:	c1 e0 04             	shl    $0x4,%eax
  8003f0:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8003f5:	a3 20 90 80 00       	mov    %eax,0x809020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8003fa:	a1 20 90 80 00       	mov    0x809020,%eax
  8003ff:	8a 40 10             	mov    0x10(%eax),%al
  800402:	84 c0                	test   %al,%al
  800404:	74 0d                	je     800413 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800406:	a1 20 90 80 00       	mov    0x809020,%eax
  80040b:	83 c0 10             	add    $0x10,%eax
  80040e:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800413:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800417:	7e 0a                	jle    800423 <libmain+0x59>
		binaryname = argv[0];
  800419:	8b 45 0c             	mov    0xc(%ebp),%eax
  80041c:	8b 00                	mov    (%eax),%eax
  80041e:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800423:	83 ec 08             	sub    $0x8,%esp
  800426:	ff 75 0c             	pushl  0xc(%ebp)
  800429:	ff 75 08             	pushl  0x8(%ebp)
  80042c:	e8 07 fc ff ff       	call   800038 <_main>
  800431:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800434:	a1 00 30 80 00       	mov    0x803000,%eax
  800439:	85 c0                	test   %eax,%eax
  80043b:	0f 84 d3 01 00 00    	je     800614 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800441:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800447:	bb ff 23 80 00       	mov    $0x8023ff,%ebx
  80044c:	ba 0e 00 00 00       	mov    $0xe,%edx
  800451:	89 c7                	mov    %eax,%edi
  800453:	89 de                	mov    %ebx,%esi
  800455:	89 d1                	mov    %edx,%ecx
  800457:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800459:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80045f:	b9 56 00 00 00       	mov    $0x56,%ecx
  800464:	b0 00                	mov    $0x0,%al
  800466:	89 d7                	mov    %edx,%edi
  800468:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80046a:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800471:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800474:	83 ec 08             	sub    $0x8,%esp
  800477:	50                   	push   %eax
  800478:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80047e:	50                   	push   %eax
  80047f:	e8 5c 18 00 00       	call   801ce0 <sys_utilities>
  800484:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800487:	e8 dc 13 00 00       	call   801868 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80048c:	83 ec 0c             	sub    $0xc,%esp
  80048f:	68 9c 22 80 00       	push   $0x80229c
  800494:	e8 7b 04 00 00       	call   800914 <cprintf>
  800499:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80049c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80049f:	85 c0                	test   %eax,%eax
  8004a1:	74 58                	je     8004fb <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8004a3:	e8 56 18 00 00       	call   801cfe <sys_get_optimal_num_faults>
  8004a8:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8004ab:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8004b1:	bb 63 24 80 00       	mov    $0x802463,%ebx
  8004b6:	ba 11 00 00 00       	mov    $0x11,%edx
  8004bb:	89 c7                	mov    %eax,%edi
  8004bd:	89 de                	mov    %ebx,%esi
  8004bf:	89 d1                	mov    %edx,%ecx
  8004c1:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8004c3:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8004c6:	b9 53 00 00 00       	mov    $0x53,%ecx
  8004cb:	b0 00                	mov    $0x0,%al
  8004cd:	89 d7                	mov    %edx,%edi
  8004cf:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8004d1:	83 ec 08             	sub    $0x8,%esp
  8004d4:	ff 75 dc             	pushl  -0x24(%ebp)
  8004d7:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8004dd:	50                   	push   %eax
  8004de:	e8 fd 17 00 00       	call   801ce0 <sys_utilities>
  8004e3:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8004e6:	83 ec 08             	sub    $0x8,%esp
  8004e9:	ff 75 dc             	pushl  -0x24(%ebp)
  8004ec:	68 c4 22 80 00       	push   $0x8022c4
  8004f1:	e8 1e 04 00 00       	call   800914 <cprintf>
  8004f6:	83 c4 10             	add    $0x10,%esp
  8004f9:	eb 59                	jmp    800554 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8004fb:	a1 20 90 80 00       	mov    0x809020,%eax
  800500:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800506:	a1 20 90 80 00       	mov    0x809020,%eax
  80050b:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800511:	83 ec 04             	sub    $0x4,%esp
  800514:	52                   	push   %edx
  800515:	50                   	push   %eax
  800516:	68 e8 22 80 00       	push   $0x8022e8
  80051b:	e8 f4 03 00 00       	call   800914 <cprintf>
  800520:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800523:	a1 20 90 80 00       	mov    0x809020,%eax
  800528:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80052e:	a1 20 90 80 00       	mov    0x809020,%eax
  800533:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800539:	a1 20 90 80 00       	mov    0x809020,%eax
  80053e:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800544:	51                   	push   %ecx
  800545:	52                   	push   %edx
  800546:	50                   	push   %eax
  800547:	68 14 23 80 00       	push   $0x802314
  80054c:	e8 c3 03 00 00       	call   800914 <cprintf>
  800551:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800554:	a1 20 90 80 00       	mov    0x809020,%eax
  800559:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80055f:	83 ec 08             	sub    $0x8,%esp
  800562:	50                   	push   %eax
  800563:	68 71 23 80 00       	push   $0x802371
  800568:	e8 a7 03 00 00       	call   800914 <cprintf>
  80056d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800570:	83 ec 0c             	sub    $0xc,%esp
  800573:	68 8a 23 80 00       	push   $0x80238a
  800578:	e8 97 03 00 00       	call   800914 <cprintf>
  80057d:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800580:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800587:	eb 28                	jmp    8005b1 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800589:	a1 20 90 80 00       	mov    0x809020,%eax
  80058e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800591:	81 c2 74 04 00 00    	add    $0x474,%edx
  800597:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80059a:	83 ec 04             	sub    $0x4,%esp
  80059d:	50                   	push   %eax
  80059e:	ff 75 e4             	pushl  -0x1c(%ebp)
  8005a1:	68 a6 23 80 00       	push   $0x8023a6
  8005a6:	e8 69 03 00 00       	call   800914 <cprintf>
  8005ab:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8005ae:	ff 45 e4             	incl   -0x1c(%ebp)
  8005b1:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8005b5:	7e d2                	jle    800589 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8005b7:	83 ec 0c             	sub    $0xc,%esp
  8005ba:	68 b5 23 80 00       	push   $0x8023b5
  8005bf:	e8 50 03 00 00       	call   800914 <cprintf>
  8005c4:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8005c7:	a1 20 90 80 00       	mov    0x809020,%eax
  8005cc:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8005d2:	83 ec 08             	sub    $0x8,%esp
  8005d5:	50                   	push   %eax
  8005d6:	68 bc 23 80 00       	push   $0x8023bc
  8005db:	e8 34 03 00 00       	call   800914 <cprintf>
  8005e0:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8005e3:	a1 20 90 80 00       	mov    0x809020,%eax
  8005e8:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8005ee:	83 ec 08             	sub    $0x8,%esp
  8005f1:	50                   	push   %eax
  8005f2:	68 dc 23 80 00       	push   $0x8023dc
  8005f7:	e8 18 03 00 00       	call   800914 <cprintf>
  8005fc:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8005ff:	83 ec 0c             	sub    $0xc,%esp
  800602:	68 9c 22 80 00       	push   $0x80229c
  800607:	e8 08 03 00 00       	call   800914 <cprintf>
  80060c:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80060f:	e8 6e 12 00 00       	call   801882 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800614:	e8 1f 00 00 00       	call   800638 <exit>
}
  800619:	90                   	nop
  80061a:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80061d:	5b                   	pop    %ebx
  80061e:	5e                   	pop    %esi
  80061f:	5f                   	pop    %edi
  800620:	5d                   	pop    %ebp
  800621:	c3                   	ret    

00800622 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800622:	55                   	push   %ebp
  800623:	89 e5                	mov    %esp,%ebp
  800625:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800628:	83 ec 0c             	sub    $0xc,%esp
  80062b:	6a 00                	push   $0x0
  80062d:	e8 7a 14 00 00       	call   801aac <sys_destroy_env>
  800632:	83 c4 10             	add    $0x10,%esp
}
  800635:	90                   	nop
  800636:	c9                   	leave  
  800637:	c3                   	ret    

00800638 <exit>:

void
exit(void)
{
  800638:	55                   	push   %ebp
  800639:	89 e5                	mov    %esp,%ebp
  80063b:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80063e:	e8 cf 14 00 00       	call   801b12 <sys_exit_env>
}
  800643:	90                   	nop
  800644:	c9                   	leave  
  800645:	c3                   	ret    

00800646 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800646:	55                   	push   %ebp
  800647:	89 e5                	mov    %esp,%ebp
  800649:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80064c:	8d 45 10             	lea    0x10(%ebp),%eax
  80064f:	83 c0 04             	add    $0x4,%eax
  800652:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800655:	a1 28 91 80 00       	mov    0x809128,%eax
  80065a:	85 c0                	test   %eax,%eax
  80065c:	74 16                	je     800674 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80065e:	a1 28 91 80 00       	mov    0x809128,%eax
  800663:	83 ec 08             	sub    $0x8,%esp
  800666:	50                   	push   %eax
  800667:	68 c8 24 80 00       	push   $0x8024c8
  80066c:	e8 a3 02 00 00       	call   800914 <cprintf>
  800671:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800674:	a1 04 30 80 00       	mov    0x803004,%eax
  800679:	83 ec 0c             	sub    $0xc,%esp
  80067c:	ff 75 0c             	pushl  0xc(%ebp)
  80067f:	ff 75 08             	pushl  0x8(%ebp)
  800682:	50                   	push   %eax
  800683:	68 d0 24 80 00       	push   $0x8024d0
  800688:	6a 74                	push   $0x74
  80068a:	e8 b2 02 00 00       	call   800941 <cprintf_colored>
  80068f:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800692:	8b 45 10             	mov    0x10(%ebp),%eax
  800695:	83 ec 08             	sub    $0x8,%esp
  800698:	ff 75 f4             	pushl  -0xc(%ebp)
  80069b:	50                   	push   %eax
  80069c:	e8 04 02 00 00       	call   8008a5 <vcprintf>
  8006a1:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8006a4:	83 ec 08             	sub    $0x8,%esp
  8006a7:	6a 00                	push   $0x0
  8006a9:	68 f8 24 80 00       	push   $0x8024f8
  8006ae:	e8 f2 01 00 00       	call   8008a5 <vcprintf>
  8006b3:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8006b6:	e8 7d ff ff ff       	call   800638 <exit>

	// should not return here
	while (1) ;
  8006bb:	eb fe                	jmp    8006bb <_panic+0x75>

008006bd <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8006bd:	55                   	push   %ebp
  8006be:	89 e5                	mov    %esp,%ebp
  8006c0:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8006c3:	a1 20 90 80 00       	mov    0x809020,%eax
  8006c8:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8006ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006d1:	39 c2                	cmp    %eax,%edx
  8006d3:	74 14                	je     8006e9 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8006d5:	83 ec 04             	sub    $0x4,%esp
  8006d8:	68 fc 24 80 00       	push   $0x8024fc
  8006dd:	6a 26                	push   $0x26
  8006df:	68 48 25 80 00       	push   $0x802548
  8006e4:	e8 5d ff ff ff       	call   800646 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8006e9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8006f0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8006f7:	e9 c5 00 00 00       	jmp    8007c1 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8006fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006ff:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800706:	8b 45 08             	mov    0x8(%ebp),%eax
  800709:	01 d0                	add    %edx,%eax
  80070b:	8b 00                	mov    (%eax),%eax
  80070d:	85 c0                	test   %eax,%eax
  80070f:	75 08                	jne    800719 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800711:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800714:	e9 a5 00 00 00       	jmp    8007be <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800719:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800720:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800727:	eb 69                	jmp    800792 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800729:	a1 20 90 80 00       	mov    0x809020,%eax
  80072e:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800734:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800737:	89 d0                	mov    %edx,%eax
  800739:	01 c0                	add    %eax,%eax
  80073b:	01 d0                	add    %edx,%eax
  80073d:	c1 e0 03             	shl    $0x3,%eax
  800740:	01 c8                	add    %ecx,%eax
  800742:	8a 40 04             	mov    0x4(%eax),%al
  800745:	84 c0                	test   %al,%al
  800747:	75 46                	jne    80078f <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800749:	a1 20 90 80 00       	mov    0x809020,%eax
  80074e:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800754:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800757:	89 d0                	mov    %edx,%eax
  800759:	01 c0                	add    %eax,%eax
  80075b:	01 d0                	add    %edx,%eax
  80075d:	c1 e0 03             	shl    $0x3,%eax
  800760:	01 c8                	add    %ecx,%eax
  800762:	8b 00                	mov    (%eax),%eax
  800764:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800767:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80076a:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80076f:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800771:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800774:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80077b:	8b 45 08             	mov    0x8(%ebp),%eax
  80077e:	01 c8                	add    %ecx,%eax
  800780:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800782:	39 c2                	cmp    %eax,%edx
  800784:	75 09                	jne    80078f <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800786:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80078d:	eb 15                	jmp    8007a4 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80078f:	ff 45 e8             	incl   -0x18(%ebp)
  800792:	a1 20 90 80 00       	mov    0x809020,%eax
  800797:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80079d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8007a0:	39 c2                	cmp    %eax,%edx
  8007a2:	77 85                	ja     800729 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8007a4:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8007a8:	75 14                	jne    8007be <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8007aa:	83 ec 04             	sub    $0x4,%esp
  8007ad:	68 54 25 80 00       	push   $0x802554
  8007b2:	6a 3a                	push   $0x3a
  8007b4:	68 48 25 80 00       	push   $0x802548
  8007b9:	e8 88 fe ff ff       	call   800646 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8007be:	ff 45 f0             	incl   -0x10(%ebp)
  8007c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007c4:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8007c7:	0f 8c 2f ff ff ff    	jl     8006fc <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8007cd:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8007d4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8007db:	eb 26                	jmp    800803 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8007dd:	a1 20 90 80 00       	mov    0x809020,%eax
  8007e2:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8007e8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8007eb:	89 d0                	mov    %edx,%eax
  8007ed:	01 c0                	add    %eax,%eax
  8007ef:	01 d0                	add    %edx,%eax
  8007f1:	c1 e0 03             	shl    $0x3,%eax
  8007f4:	01 c8                	add    %ecx,%eax
  8007f6:	8a 40 04             	mov    0x4(%eax),%al
  8007f9:	3c 01                	cmp    $0x1,%al
  8007fb:	75 03                	jne    800800 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8007fd:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800800:	ff 45 e0             	incl   -0x20(%ebp)
  800803:	a1 20 90 80 00       	mov    0x809020,%eax
  800808:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80080e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800811:	39 c2                	cmp    %eax,%edx
  800813:	77 c8                	ja     8007dd <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800815:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800818:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80081b:	74 14                	je     800831 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80081d:	83 ec 04             	sub    $0x4,%esp
  800820:	68 a8 25 80 00       	push   $0x8025a8
  800825:	6a 44                	push   $0x44
  800827:	68 48 25 80 00       	push   $0x802548
  80082c:	e8 15 fe ff ff       	call   800646 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800831:	90                   	nop
  800832:	c9                   	leave  
  800833:	c3                   	ret    

00800834 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800834:	55                   	push   %ebp
  800835:	89 e5                	mov    %esp,%ebp
  800837:	53                   	push   %ebx
  800838:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80083b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80083e:	8b 00                	mov    (%eax),%eax
  800840:	8d 48 01             	lea    0x1(%eax),%ecx
  800843:	8b 55 0c             	mov    0xc(%ebp),%edx
  800846:	89 0a                	mov    %ecx,(%edx)
  800848:	8b 55 08             	mov    0x8(%ebp),%edx
  80084b:	88 d1                	mov    %dl,%cl
  80084d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800850:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800854:	8b 45 0c             	mov    0xc(%ebp),%eax
  800857:	8b 00                	mov    (%eax),%eax
  800859:	3d ff 00 00 00       	cmp    $0xff,%eax
  80085e:	75 30                	jne    800890 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800860:	8b 15 2c 91 80 00    	mov    0x80912c,%edx
  800866:	a0 40 90 80 00       	mov    0x809040,%al
  80086b:	0f b6 c0             	movzbl %al,%eax
  80086e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800871:	8b 09                	mov    (%ecx),%ecx
  800873:	89 cb                	mov    %ecx,%ebx
  800875:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800878:	83 c1 08             	add    $0x8,%ecx
  80087b:	52                   	push   %edx
  80087c:	50                   	push   %eax
  80087d:	53                   	push   %ebx
  80087e:	51                   	push   %ecx
  80087f:	e8 a0 0f 00 00       	call   801824 <sys_cputs>
  800884:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800887:	8b 45 0c             	mov    0xc(%ebp),%eax
  80088a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800890:	8b 45 0c             	mov    0xc(%ebp),%eax
  800893:	8b 40 04             	mov    0x4(%eax),%eax
  800896:	8d 50 01             	lea    0x1(%eax),%edx
  800899:	8b 45 0c             	mov    0xc(%ebp),%eax
  80089c:	89 50 04             	mov    %edx,0x4(%eax)
}
  80089f:	90                   	nop
  8008a0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8008a3:	c9                   	leave  
  8008a4:	c3                   	ret    

008008a5 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8008a5:	55                   	push   %ebp
  8008a6:	89 e5                	mov    %esp,%ebp
  8008a8:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8008ae:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8008b5:	00 00 00 
	b.cnt = 0;
  8008b8:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8008bf:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8008c2:	ff 75 0c             	pushl  0xc(%ebp)
  8008c5:	ff 75 08             	pushl  0x8(%ebp)
  8008c8:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8008ce:	50                   	push   %eax
  8008cf:	68 34 08 80 00       	push   $0x800834
  8008d4:	e8 5a 02 00 00       	call   800b33 <vprintfmt>
  8008d9:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8008dc:	8b 15 2c 91 80 00    	mov    0x80912c,%edx
  8008e2:	a0 40 90 80 00       	mov    0x809040,%al
  8008e7:	0f b6 c0             	movzbl %al,%eax
  8008ea:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8008f0:	52                   	push   %edx
  8008f1:	50                   	push   %eax
  8008f2:	51                   	push   %ecx
  8008f3:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8008f9:	83 c0 08             	add    $0x8,%eax
  8008fc:	50                   	push   %eax
  8008fd:	e8 22 0f 00 00       	call   801824 <sys_cputs>
  800902:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800905:	c6 05 40 90 80 00 00 	movb   $0x0,0x809040
	return b.cnt;
  80090c:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800912:	c9                   	leave  
  800913:	c3                   	ret    

00800914 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800914:	55                   	push   %ebp
  800915:	89 e5                	mov    %esp,%ebp
  800917:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80091a:	c6 05 40 90 80 00 01 	movb   $0x1,0x809040
	va_start(ap, fmt);
  800921:	8d 45 0c             	lea    0xc(%ebp),%eax
  800924:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800927:	8b 45 08             	mov    0x8(%ebp),%eax
  80092a:	83 ec 08             	sub    $0x8,%esp
  80092d:	ff 75 f4             	pushl  -0xc(%ebp)
  800930:	50                   	push   %eax
  800931:	e8 6f ff ff ff       	call   8008a5 <vcprintf>
  800936:	83 c4 10             	add    $0x10,%esp
  800939:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80093c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80093f:	c9                   	leave  
  800940:	c3                   	ret    

00800941 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800941:	55                   	push   %ebp
  800942:	89 e5                	mov    %esp,%ebp
  800944:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800947:	c6 05 40 90 80 00 01 	movb   $0x1,0x809040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80094e:	8b 45 08             	mov    0x8(%ebp),%eax
  800951:	c1 e0 08             	shl    $0x8,%eax
  800954:	a3 2c 91 80 00       	mov    %eax,0x80912c
	va_start(ap, fmt);
  800959:	8d 45 0c             	lea    0xc(%ebp),%eax
  80095c:	83 c0 04             	add    $0x4,%eax
  80095f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800962:	8b 45 0c             	mov    0xc(%ebp),%eax
  800965:	83 ec 08             	sub    $0x8,%esp
  800968:	ff 75 f4             	pushl  -0xc(%ebp)
  80096b:	50                   	push   %eax
  80096c:	e8 34 ff ff ff       	call   8008a5 <vcprintf>
  800971:	83 c4 10             	add    $0x10,%esp
  800974:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800977:	c7 05 2c 91 80 00 00 	movl   $0x700,0x80912c
  80097e:	07 00 00 

	return cnt;
  800981:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800984:	c9                   	leave  
  800985:	c3                   	ret    

00800986 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800986:	55                   	push   %ebp
  800987:	89 e5                	mov    %esp,%ebp
  800989:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80098c:	e8 d7 0e 00 00       	call   801868 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800991:	8d 45 0c             	lea    0xc(%ebp),%eax
  800994:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800997:	8b 45 08             	mov    0x8(%ebp),%eax
  80099a:	83 ec 08             	sub    $0x8,%esp
  80099d:	ff 75 f4             	pushl  -0xc(%ebp)
  8009a0:	50                   	push   %eax
  8009a1:	e8 ff fe ff ff       	call   8008a5 <vcprintf>
  8009a6:	83 c4 10             	add    $0x10,%esp
  8009a9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8009ac:	e8 d1 0e 00 00       	call   801882 <sys_unlock_cons>
	return cnt;
  8009b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8009b4:	c9                   	leave  
  8009b5:	c3                   	ret    

008009b6 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8009b6:	55                   	push   %ebp
  8009b7:	89 e5                	mov    %esp,%ebp
  8009b9:	53                   	push   %ebx
  8009ba:	83 ec 14             	sub    $0x14,%esp
  8009bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8009c0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8009c6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8009c9:	8b 45 18             	mov    0x18(%ebp),%eax
  8009cc:	ba 00 00 00 00       	mov    $0x0,%edx
  8009d1:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8009d4:	77 55                	ja     800a2b <printnum+0x75>
  8009d6:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8009d9:	72 05                	jb     8009e0 <printnum+0x2a>
  8009db:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8009de:	77 4b                	ja     800a2b <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8009e0:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8009e3:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8009e6:	8b 45 18             	mov    0x18(%ebp),%eax
  8009e9:	ba 00 00 00 00       	mov    $0x0,%edx
  8009ee:	52                   	push   %edx
  8009ef:	50                   	push   %eax
  8009f0:	ff 75 f4             	pushl  -0xc(%ebp)
  8009f3:	ff 75 f0             	pushl  -0x10(%ebp)
  8009f6:	e8 71 13 00 00       	call   801d6c <__udivdi3>
  8009fb:	83 c4 10             	add    $0x10,%esp
  8009fe:	83 ec 04             	sub    $0x4,%esp
  800a01:	ff 75 20             	pushl  0x20(%ebp)
  800a04:	53                   	push   %ebx
  800a05:	ff 75 18             	pushl  0x18(%ebp)
  800a08:	52                   	push   %edx
  800a09:	50                   	push   %eax
  800a0a:	ff 75 0c             	pushl  0xc(%ebp)
  800a0d:	ff 75 08             	pushl  0x8(%ebp)
  800a10:	e8 a1 ff ff ff       	call   8009b6 <printnum>
  800a15:	83 c4 20             	add    $0x20,%esp
  800a18:	eb 1a                	jmp    800a34 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800a1a:	83 ec 08             	sub    $0x8,%esp
  800a1d:	ff 75 0c             	pushl  0xc(%ebp)
  800a20:	ff 75 20             	pushl  0x20(%ebp)
  800a23:	8b 45 08             	mov    0x8(%ebp),%eax
  800a26:	ff d0                	call   *%eax
  800a28:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800a2b:	ff 4d 1c             	decl   0x1c(%ebp)
  800a2e:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800a32:	7f e6                	jg     800a1a <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800a34:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800a37:	bb 00 00 00 00       	mov    $0x0,%ebx
  800a3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a3f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a42:	53                   	push   %ebx
  800a43:	51                   	push   %ecx
  800a44:	52                   	push   %edx
  800a45:	50                   	push   %eax
  800a46:	e8 31 14 00 00       	call   801e7c <__umoddi3>
  800a4b:	83 c4 10             	add    $0x10,%esp
  800a4e:	05 14 28 80 00       	add    $0x802814,%eax
  800a53:	8a 00                	mov    (%eax),%al
  800a55:	0f be c0             	movsbl %al,%eax
  800a58:	83 ec 08             	sub    $0x8,%esp
  800a5b:	ff 75 0c             	pushl  0xc(%ebp)
  800a5e:	50                   	push   %eax
  800a5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a62:	ff d0                	call   *%eax
  800a64:	83 c4 10             	add    $0x10,%esp
}
  800a67:	90                   	nop
  800a68:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800a6b:	c9                   	leave  
  800a6c:	c3                   	ret    

00800a6d <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800a6d:	55                   	push   %ebp
  800a6e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800a70:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800a74:	7e 1c                	jle    800a92 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800a76:	8b 45 08             	mov    0x8(%ebp),%eax
  800a79:	8b 00                	mov    (%eax),%eax
  800a7b:	8d 50 08             	lea    0x8(%eax),%edx
  800a7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a81:	89 10                	mov    %edx,(%eax)
  800a83:	8b 45 08             	mov    0x8(%ebp),%eax
  800a86:	8b 00                	mov    (%eax),%eax
  800a88:	83 e8 08             	sub    $0x8,%eax
  800a8b:	8b 50 04             	mov    0x4(%eax),%edx
  800a8e:	8b 00                	mov    (%eax),%eax
  800a90:	eb 40                	jmp    800ad2 <getuint+0x65>
	else if (lflag)
  800a92:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a96:	74 1e                	je     800ab6 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800a98:	8b 45 08             	mov    0x8(%ebp),%eax
  800a9b:	8b 00                	mov    (%eax),%eax
  800a9d:	8d 50 04             	lea    0x4(%eax),%edx
  800aa0:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa3:	89 10                	mov    %edx,(%eax)
  800aa5:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa8:	8b 00                	mov    (%eax),%eax
  800aaa:	83 e8 04             	sub    $0x4,%eax
  800aad:	8b 00                	mov    (%eax),%eax
  800aaf:	ba 00 00 00 00       	mov    $0x0,%edx
  800ab4:	eb 1c                	jmp    800ad2 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800ab6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ab9:	8b 00                	mov    (%eax),%eax
  800abb:	8d 50 04             	lea    0x4(%eax),%edx
  800abe:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac1:	89 10                	mov    %edx,(%eax)
  800ac3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac6:	8b 00                	mov    (%eax),%eax
  800ac8:	83 e8 04             	sub    $0x4,%eax
  800acb:	8b 00                	mov    (%eax),%eax
  800acd:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800ad2:	5d                   	pop    %ebp
  800ad3:	c3                   	ret    

00800ad4 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800ad4:	55                   	push   %ebp
  800ad5:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800ad7:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800adb:	7e 1c                	jle    800af9 <getint+0x25>
		return va_arg(*ap, long long);
  800add:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae0:	8b 00                	mov    (%eax),%eax
  800ae2:	8d 50 08             	lea    0x8(%eax),%edx
  800ae5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae8:	89 10                	mov    %edx,(%eax)
  800aea:	8b 45 08             	mov    0x8(%ebp),%eax
  800aed:	8b 00                	mov    (%eax),%eax
  800aef:	83 e8 08             	sub    $0x8,%eax
  800af2:	8b 50 04             	mov    0x4(%eax),%edx
  800af5:	8b 00                	mov    (%eax),%eax
  800af7:	eb 38                	jmp    800b31 <getint+0x5d>
	else if (lflag)
  800af9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800afd:	74 1a                	je     800b19 <getint+0x45>
		return va_arg(*ap, long);
  800aff:	8b 45 08             	mov    0x8(%ebp),%eax
  800b02:	8b 00                	mov    (%eax),%eax
  800b04:	8d 50 04             	lea    0x4(%eax),%edx
  800b07:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0a:	89 10                	mov    %edx,(%eax)
  800b0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0f:	8b 00                	mov    (%eax),%eax
  800b11:	83 e8 04             	sub    $0x4,%eax
  800b14:	8b 00                	mov    (%eax),%eax
  800b16:	99                   	cltd   
  800b17:	eb 18                	jmp    800b31 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800b19:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1c:	8b 00                	mov    (%eax),%eax
  800b1e:	8d 50 04             	lea    0x4(%eax),%edx
  800b21:	8b 45 08             	mov    0x8(%ebp),%eax
  800b24:	89 10                	mov    %edx,(%eax)
  800b26:	8b 45 08             	mov    0x8(%ebp),%eax
  800b29:	8b 00                	mov    (%eax),%eax
  800b2b:	83 e8 04             	sub    $0x4,%eax
  800b2e:	8b 00                	mov    (%eax),%eax
  800b30:	99                   	cltd   
}
  800b31:	5d                   	pop    %ebp
  800b32:	c3                   	ret    

00800b33 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800b33:	55                   	push   %ebp
  800b34:	89 e5                	mov    %esp,%ebp
  800b36:	56                   	push   %esi
  800b37:	53                   	push   %ebx
  800b38:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800b3b:	eb 17                	jmp    800b54 <vprintfmt+0x21>
			if (ch == '\0')
  800b3d:	85 db                	test   %ebx,%ebx
  800b3f:	0f 84 c1 03 00 00    	je     800f06 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800b45:	83 ec 08             	sub    $0x8,%esp
  800b48:	ff 75 0c             	pushl  0xc(%ebp)
  800b4b:	53                   	push   %ebx
  800b4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b4f:	ff d0                	call   *%eax
  800b51:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800b54:	8b 45 10             	mov    0x10(%ebp),%eax
  800b57:	8d 50 01             	lea    0x1(%eax),%edx
  800b5a:	89 55 10             	mov    %edx,0x10(%ebp)
  800b5d:	8a 00                	mov    (%eax),%al
  800b5f:	0f b6 d8             	movzbl %al,%ebx
  800b62:	83 fb 25             	cmp    $0x25,%ebx
  800b65:	75 d6                	jne    800b3d <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800b67:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800b6b:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800b72:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800b79:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800b80:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800b87:	8b 45 10             	mov    0x10(%ebp),%eax
  800b8a:	8d 50 01             	lea    0x1(%eax),%edx
  800b8d:	89 55 10             	mov    %edx,0x10(%ebp)
  800b90:	8a 00                	mov    (%eax),%al
  800b92:	0f b6 d8             	movzbl %al,%ebx
  800b95:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800b98:	83 f8 5b             	cmp    $0x5b,%eax
  800b9b:	0f 87 3d 03 00 00    	ja     800ede <vprintfmt+0x3ab>
  800ba1:	8b 04 85 38 28 80 00 	mov    0x802838(,%eax,4),%eax
  800ba8:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800baa:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800bae:	eb d7                	jmp    800b87 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800bb0:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800bb4:	eb d1                	jmp    800b87 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800bb6:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800bbd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800bc0:	89 d0                	mov    %edx,%eax
  800bc2:	c1 e0 02             	shl    $0x2,%eax
  800bc5:	01 d0                	add    %edx,%eax
  800bc7:	01 c0                	add    %eax,%eax
  800bc9:	01 d8                	add    %ebx,%eax
  800bcb:	83 e8 30             	sub    $0x30,%eax
  800bce:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800bd1:	8b 45 10             	mov    0x10(%ebp),%eax
  800bd4:	8a 00                	mov    (%eax),%al
  800bd6:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800bd9:	83 fb 2f             	cmp    $0x2f,%ebx
  800bdc:	7e 3e                	jle    800c1c <vprintfmt+0xe9>
  800bde:	83 fb 39             	cmp    $0x39,%ebx
  800be1:	7f 39                	jg     800c1c <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800be3:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800be6:	eb d5                	jmp    800bbd <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800be8:	8b 45 14             	mov    0x14(%ebp),%eax
  800beb:	83 c0 04             	add    $0x4,%eax
  800bee:	89 45 14             	mov    %eax,0x14(%ebp)
  800bf1:	8b 45 14             	mov    0x14(%ebp),%eax
  800bf4:	83 e8 04             	sub    $0x4,%eax
  800bf7:	8b 00                	mov    (%eax),%eax
  800bf9:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800bfc:	eb 1f                	jmp    800c1d <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800bfe:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c02:	79 83                	jns    800b87 <vprintfmt+0x54>
				width = 0;
  800c04:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800c0b:	e9 77 ff ff ff       	jmp    800b87 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800c10:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800c17:	e9 6b ff ff ff       	jmp    800b87 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800c1c:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800c1d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c21:	0f 89 60 ff ff ff    	jns    800b87 <vprintfmt+0x54>
				width = precision, precision = -1;
  800c27:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800c2a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800c2d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800c34:	e9 4e ff ff ff       	jmp    800b87 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800c39:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800c3c:	e9 46 ff ff ff       	jmp    800b87 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800c41:	8b 45 14             	mov    0x14(%ebp),%eax
  800c44:	83 c0 04             	add    $0x4,%eax
  800c47:	89 45 14             	mov    %eax,0x14(%ebp)
  800c4a:	8b 45 14             	mov    0x14(%ebp),%eax
  800c4d:	83 e8 04             	sub    $0x4,%eax
  800c50:	8b 00                	mov    (%eax),%eax
  800c52:	83 ec 08             	sub    $0x8,%esp
  800c55:	ff 75 0c             	pushl  0xc(%ebp)
  800c58:	50                   	push   %eax
  800c59:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5c:	ff d0                	call   *%eax
  800c5e:	83 c4 10             	add    $0x10,%esp
			break;
  800c61:	e9 9b 02 00 00       	jmp    800f01 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800c66:	8b 45 14             	mov    0x14(%ebp),%eax
  800c69:	83 c0 04             	add    $0x4,%eax
  800c6c:	89 45 14             	mov    %eax,0x14(%ebp)
  800c6f:	8b 45 14             	mov    0x14(%ebp),%eax
  800c72:	83 e8 04             	sub    $0x4,%eax
  800c75:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800c77:	85 db                	test   %ebx,%ebx
  800c79:	79 02                	jns    800c7d <vprintfmt+0x14a>
				err = -err;
  800c7b:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800c7d:	83 fb 64             	cmp    $0x64,%ebx
  800c80:	7f 0b                	jg     800c8d <vprintfmt+0x15a>
  800c82:	8b 34 9d 80 26 80 00 	mov    0x802680(,%ebx,4),%esi
  800c89:	85 f6                	test   %esi,%esi
  800c8b:	75 19                	jne    800ca6 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800c8d:	53                   	push   %ebx
  800c8e:	68 25 28 80 00       	push   $0x802825
  800c93:	ff 75 0c             	pushl  0xc(%ebp)
  800c96:	ff 75 08             	pushl  0x8(%ebp)
  800c99:	e8 70 02 00 00       	call   800f0e <printfmt>
  800c9e:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800ca1:	e9 5b 02 00 00       	jmp    800f01 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ca6:	56                   	push   %esi
  800ca7:	68 2e 28 80 00       	push   $0x80282e
  800cac:	ff 75 0c             	pushl  0xc(%ebp)
  800caf:	ff 75 08             	pushl  0x8(%ebp)
  800cb2:	e8 57 02 00 00       	call   800f0e <printfmt>
  800cb7:	83 c4 10             	add    $0x10,%esp
			break;
  800cba:	e9 42 02 00 00       	jmp    800f01 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800cbf:	8b 45 14             	mov    0x14(%ebp),%eax
  800cc2:	83 c0 04             	add    $0x4,%eax
  800cc5:	89 45 14             	mov    %eax,0x14(%ebp)
  800cc8:	8b 45 14             	mov    0x14(%ebp),%eax
  800ccb:	83 e8 04             	sub    $0x4,%eax
  800cce:	8b 30                	mov    (%eax),%esi
  800cd0:	85 f6                	test   %esi,%esi
  800cd2:	75 05                	jne    800cd9 <vprintfmt+0x1a6>
				p = "(null)";
  800cd4:	be 31 28 80 00       	mov    $0x802831,%esi
			if (width > 0 && padc != '-')
  800cd9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800cdd:	7e 6d                	jle    800d4c <vprintfmt+0x219>
  800cdf:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800ce3:	74 67                	je     800d4c <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800ce5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ce8:	83 ec 08             	sub    $0x8,%esp
  800ceb:	50                   	push   %eax
  800cec:	56                   	push   %esi
  800ced:	e8 1e 03 00 00       	call   801010 <strnlen>
  800cf2:	83 c4 10             	add    $0x10,%esp
  800cf5:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800cf8:	eb 16                	jmp    800d10 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800cfa:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800cfe:	83 ec 08             	sub    $0x8,%esp
  800d01:	ff 75 0c             	pushl  0xc(%ebp)
  800d04:	50                   	push   %eax
  800d05:	8b 45 08             	mov    0x8(%ebp),%eax
  800d08:	ff d0                	call   *%eax
  800d0a:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800d0d:	ff 4d e4             	decl   -0x1c(%ebp)
  800d10:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800d14:	7f e4                	jg     800cfa <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800d16:	eb 34                	jmp    800d4c <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800d18:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800d1c:	74 1c                	je     800d3a <vprintfmt+0x207>
  800d1e:	83 fb 1f             	cmp    $0x1f,%ebx
  800d21:	7e 05                	jle    800d28 <vprintfmt+0x1f5>
  800d23:	83 fb 7e             	cmp    $0x7e,%ebx
  800d26:	7e 12                	jle    800d3a <vprintfmt+0x207>
					putch('?', putdat);
  800d28:	83 ec 08             	sub    $0x8,%esp
  800d2b:	ff 75 0c             	pushl  0xc(%ebp)
  800d2e:	6a 3f                	push   $0x3f
  800d30:	8b 45 08             	mov    0x8(%ebp),%eax
  800d33:	ff d0                	call   *%eax
  800d35:	83 c4 10             	add    $0x10,%esp
  800d38:	eb 0f                	jmp    800d49 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800d3a:	83 ec 08             	sub    $0x8,%esp
  800d3d:	ff 75 0c             	pushl  0xc(%ebp)
  800d40:	53                   	push   %ebx
  800d41:	8b 45 08             	mov    0x8(%ebp),%eax
  800d44:	ff d0                	call   *%eax
  800d46:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800d49:	ff 4d e4             	decl   -0x1c(%ebp)
  800d4c:	89 f0                	mov    %esi,%eax
  800d4e:	8d 70 01             	lea    0x1(%eax),%esi
  800d51:	8a 00                	mov    (%eax),%al
  800d53:	0f be d8             	movsbl %al,%ebx
  800d56:	85 db                	test   %ebx,%ebx
  800d58:	74 24                	je     800d7e <vprintfmt+0x24b>
  800d5a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800d5e:	78 b8                	js     800d18 <vprintfmt+0x1e5>
  800d60:	ff 4d e0             	decl   -0x20(%ebp)
  800d63:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800d67:	79 af                	jns    800d18 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800d69:	eb 13                	jmp    800d7e <vprintfmt+0x24b>
				putch(' ', putdat);
  800d6b:	83 ec 08             	sub    $0x8,%esp
  800d6e:	ff 75 0c             	pushl  0xc(%ebp)
  800d71:	6a 20                	push   $0x20
  800d73:	8b 45 08             	mov    0x8(%ebp),%eax
  800d76:	ff d0                	call   *%eax
  800d78:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800d7b:	ff 4d e4             	decl   -0x1c(%ebp)
  800d7e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800d82:	7f e7                	jg     800d6b <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800d84:	e9 78 01 00 00       	jmp    800f01 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800d89:	83 ec 08             	sub    $0x8,%esp
  800d8c:	ff 75 e8             	pushl  -0x18(%ebp)
  800d8f:	8d 45 14             	lea    0x14(%ebp),%eax
  800d92:	50                   	push   %eax
  800d93:	e8 3c fd ff ff       	call   800ad4 <getint>
  800d98:	83 c4 10             	add    $0x10,%esp
  800d9b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d9e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800da1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800da4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800da7:	85 d2                	test   %edx,%edx
  800da9:	79 23                	jns    800dce <vprintfmt+0x29b>
				putch('-', putdat);
  800dab:	83 ec 08             	sub    $0x8,%esp
  800dae:	ff 75 0c             	pushl  0xc(%ebp)
  800db1:	6a 2d                	push   $0x2d
  800db3:	8b 45 08             	mov    0x8(%ebp),%eax
  800db6:	ff d0                	call   *%eax
  800db8:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800dbb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800dbe:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dc1:	f7 d8                	neg    %eax
  800dc3:	83 d2 00             	adc    $0x0,%edx
  800dc6:	f7 da                	neg    %edx
  800dc8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800dcb:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800dce:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800dd5:	e9 bc 00 00 00       	jmp    800e96 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800dda:	83 ec 08             	sub    $0x8,%esp
  800ddd:	ff 75 e8             	pushl  -0x18(%ebp)
  800de0:	8d 45 14             	lea    0x14(%ebp),%eax
  800de3:	50                   	push   %eax
  800de4:	e8 84 fc ff ff       	call   800a6d <getuint>
  800de9:	83 c4 10             	add    $0x10,%esp
  800dec:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800def:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800df2:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800df9:	e9 98 00 00 00       	jmp    800e96 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800dfe:	83 ec 08             	sub    $0x8,%esp
  800e01:	ff 75 0c             	pushl  0xc(%ebp)
  800e04:	6a 58                	push   $0x58
  800e06:	8b 45 08             	mov    0x8(%ebp),%eax
  800e09:	ff d0                	call   *%eax
  800e0b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800e0e:	83 ec 08             	sub    $0x8,%esp
  800e11:	ff 75 0c             	pushl  0xc(%ebp)
  800e14:	6a 58                	push   $0x58
  800e16:	8b 45 08             	mov    0x8(%ebp),%eax
  800e19:	ff d0                	call   *%eax
  800e1b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800e1e:	83 ec 08             	sub    $0x8,%esp
  800e21:	ff 75 0c             	pushl  0xc(%ebp)
  800e24:	6a 58                	push   $0x58
  800e26:	8b 45 08             	mov    0x8(%ebp),%eax
  800e29:	ff d0                	call   *%eax
  800e2b:	83 c4 10             	add    $0x10,%esp
			break;
  800e2e:	e9 ce 00 00 00       	jmp    800f01 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800e33:	83 ec 08             	sub    $0x8,%esp
  800e36:	ff 75 0c             	pushl  0xc(%ebp)
  800e39:	6a 30                	push   $0x30
  800e3b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3e:	ff d0                	call   *%eax
  800e40:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800e43:	83 ec 08             	sub    $0x8,%esp
  800e46:	ff 75 0c             	pushl  0xc(%ebp)
  800e49:	6a 78                	push   $0x78
  800e4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4e:	ff d0                	call   *%eax
  800e50:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800e53:	8b 45 14             	mov    0x14(%ebp),%eax
  800e56:	83 c0 04             	add    $0x4,%eax
  800e59:	89 45 14             	mov    %eax,0x14(%ebp)
  800e5c:	8b 45 14             	mov    0x14(%ebp),%eax
  800e5f:	83 e8 04             	sub    $0x4,%eax
  800e62:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800e64:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e67:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800e6e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800e75:	eb 1f                	jmp    800e96 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800e77:	83 ec 08             	sub    $0x8,%esp
  800e7a:	ff 75 e8             	pushl  -0x18(%ebp)
  800e7d:	8d 45 14             	lea    0x14(%ebp),%eax
  800e80:	50                   	push   %eax
  800e81:	e8 e7 fb ff ff       	call   800a6d <getuint>
  800e86:	83 c4 10             	add    $0x10,%esp
  800e89:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e8c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800e8f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800e96:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800e9a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e9d:	83 ec 04             	sub    $0x4,%esp
  800ea0:	52                   	push   %edx
  800ea1:	ff 75 e4             	pushl  -0x1c(%ebp)
  800ea4:	50                   	push   %eax
  800ea5:	ff 75 f4             	pushl  -0xc(%ebp)
  800ea8:	ff 75 f0             	pushl  -0x10(%ebp)
  800eab:	ff 75 0c             	pushl  0xc(%ebp)
  800eae:	ff 75 08             	pushl  0x8(%ebp)
  800eb1:	e8 00 fb ff ff       	call   8009b6 <printnum>
  800eb6:	83 c4 20             	add    $0x20,%esp
			break;
  800eb9:	eb 46                	jmp    800f01 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800ebb:	83 ec 08             	sub    $0x8,%esp
  800ebe:	ff 75 0c             	pushl  0xc(%ebp)
  800ec1:	53                   	push   %ebx
  800ec2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec5:	ff d0                	call   *%eax
  800ec7:	83 c4 10             	add    $0x10,%esp
			break;
  800eca:	eb 35                	jmp    800f01 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800ecc:	c6 05 40 90 80 00 00 	movb   $0x0,0x809040
			break;
  800ed3:	eb 2c                	jmp    800f01 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800ed5:	c6 05 40 90 80 00 01 	movb   $0x1,0x809040
			break;
  800edc:	eb 23                	jmp    800f01 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800ede:	83 ec 08             	sub    $0x8,%esp
  800ee1:	ff 75 0c             	pushl  0xc(%ebp)
  800ee4:	6a 25                	push   $0x25
  800ee6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee9:	ff d0                	call   *%eax
  800eeb:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800eee:	ff 4d 10             	decl   0x10(%ebp)
  800ef1:	eb 03                	jmp    800ef6 <vprintfmt+0x3c3>
  800ef3:	ff 4d 10             	decl   0x10(%ebp)
  800ef6:	8b 45 10             	mov    0x10(%ebp),%eax
  800ef9:	48                   	dec    %eax
  800efa:	8a 00                	mov    (%eax),%al
  800efc:	3c 25                	cmp    $0x25,%al
  800efe:	75 f3                	jne    800ef3 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800f00:	90                   	nop
		}
	}
  800f01:	e9 35 fc ff ff       	jmp    800b3b <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800f06:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800f07:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800f0a:	5b                   	pop    %ebx
  800f0b:	5e                   	pop    %esi
  800f0c:	5d                   	pop    %ebp
  800f0d:	c3                   	ret    

00800f0e <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800f0e:	55                   	push   %ebp
  800f0f:	89 e5                	mov    %esp,%ebp
  800f11:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800f14:	8d 45 10             	lea    0x10(%ebp),%eax
  800f17:	83 c0 04             	add    $0x4,%eax
  800f1a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800f1d:	8b 45 10             	mov    0x10(%ebp),%eax
  800f20:	ff 75 f4             	pushl  -0xc(%ebp)
  800f23:	50                   	push   %eax
  800f24:	ff 75 0c             	pushl  0xc(%ebp)
  800f27:	ff 75 08             	pushl  0x8(%ebp)
  800f2a:	e8 04 fc ff ff       	call   800b33 <vprintfmt>
  800f2f:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800f32:	90                   	nop
  800f33:	c9                   	leave  
  800f34:	c3                   	ret    

00800f35 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800f35:	55                   	push   %ebp
  800f36:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800f38:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f3b:	8b 40 08             	mov    0x8(%eax),%eax
  800f3e:	8d 50 01             	lea    0x1(%eax),%edx
  800f41:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f44:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800f47:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f4a:	8b 10                	mov    (%eax),%edx
  800f4c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f4f:	8b 40 04             	mov    0x4(%eax),%eax
  800f52:	39 c2                	cmp    %eax,%edx
  800f54:	73 12                	jae    800f68 <sprintputch+0x33>
		*b->buf++ = ch;
  800f56:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f59:	8b 00                	mov    (%eax),%eax
  800f5b:	8d 48 01             	lea    0x1(%eax),%ecx
  800f5e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f61:	89 0a                	mov    %ecx,(%edx)
  800f63:	8b 55 08             	mov    0x8(%ebp),%edx
  800f66:	88 10                	mov    %dl,(%eax)
}
  800f68:	90                   	nop
  800f69:	5d                   	pop    %ebp
  800f6a:	c3                   	ret    

00800f6b <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800f6b:	55                   	push   %ebp
  800f6c:	89 e5                	mov    %esp,%ebp
  800f6e:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800f71:	8b 45 08             	mov    0x8(%ebp),%eax
  800f74:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800f77:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f7a:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f80:	01 d0                	add    %edx,%eax
  800f82:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f85:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800f8c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800f90:	74 06                	je     800f98 <vsnprintf+0x2d>
  800f92:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f96:	7f 07                	jg     800f9f <vsnprintf+0x34>
		return -E_INVAL;
  800f98:	b8 03 00 00 00       	mov    $0x3,%eax
  800f9d:	eb 20                	jmp    800fbf <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800f9f:	ff 75 14             	pushl  0x14(%ebp)
  800fa2:	ff 75 10             	pushl  0x10(%ebp)
  800fa5:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800fa8:	50                   	push   %eax
  800fa9:	68 35 0f 80 00       	push   $0x800f35
  800fae:	e8 80 fb ff ff       	call   800b33 <vprintfmt>
  800fb3:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800fb6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800fb9:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800fbc:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800fbf:	c9                   	leave  
  800fc0:	c3                   	ret    

00800fc1 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800fc1:	55                   	push   %ebp
  800fc2:	89 e5                	mov    %esp,%ebp
  800fc4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800fc7:	8d 45 10             	lea    0x10(%ebp),%eax
  800fca:	83 c0 04             	add    $0x4,%eax
  800fcd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800fd0:	8b 45 10             	mov    0x10(%ebp),%eax
  800fd3:	ff 75 f4             	pushl  -0xc(%ebp)
  800fd6:	50                   	push   %eax
  800fd7:	ff 75 0c             	pushl  0xc(%ebp)
  800fda:	ff 75 08             	pushl  0x8(%ebp)
  800fdd:	e8 89 ff ff ff       	call   800f6b <vsnprintf>
  800fe2:	83 c4 10             	add    $0x10,%esp
  800fe5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800fe8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800feb:	c9                   	leave  
  800fec:	c3                   	ret    

00800fed <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800fed:	55                   	push   %ebp
  800fee:	89 e5                	mov    %esp,%ebp
  800ff0:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800ff3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ffa:	eb 06                	jmp    801002 <strlen+0x15>
		n++;
  800ffc:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800fff:	ff 45 08             	incl   0x8(%ebp)
  801002:	8b 45 08             	mov    0x8(%ebp),%eax
  801005:	8a 00                	mov    (%eax),%al
  801007:	84 c0                	test   %al,%al
  801009:	75 f1                	jne    800ffc <strlen+0xf>
		n++;
	return n;
  80100b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80100e:	c9                   	leave  
  80100f:	c3                   	ret    

00801010 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801010:	55                   	push   %ebp
  801011:	89 e5                	mov    %esp,%ebp
  801013:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801016:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80101d:	eb 09                	jmp    801028 <strnlen+0x18>
		n++;
  80101f:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801022:	ff 45 08             	incl   0x8(%ebp)
  801025:	ff 4d 0c             	decl   0xc(%ebp)
  801028:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80102c:	74 09                	je     801037 <strnlen+0x27>
  80102e:	8b 45 08             	mov    0x8(%ebp),%eax
  801031:	8a 00                	mov    (%eax),%al
  801033:	84 c0                	test   %al,%al
  801035:	75 e8                	jne    80101f <strnlen+0xf>
		n++;
	return n;
  801037:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80103a:	c9                   	leave  
  80103b:	c3                   	ret    

0080103c <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80103c:	55                   	push   %ebp
  80103d:	89 e5                	mov    %esp,%ebp
  80103f:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801042:	8b 45 08             	mov    0x8(%ebp),%eax
  801045:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801048:	90                   	nop
  801049:	8b 45 08             	mov    0x8(%ebp),%eax
  80104c:	8d 50 01             	lea    0x1(%eax),%edx
  80104f:	89 55 08             	mov    %edx,0x8(%ebp)
  801052:	8b 55 0c             	mov    0xc(%ebp),%edx
  801055:	8d 4a 01             	lea    0x1(%edx),%ecx
  801058:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80105b:	8a 12                	mov    (%edx),%dl
  80105d:	88 10                	mov    %dl,(%eax)
  80105f:	8a 00                	mov    (%eax),%al
  801061:	84 c0                	test   %al,%al
  801063:	75 e4                	jne    801049 <strcpy+0xd>
		/* do nothing */;
	return ret;
  801065:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801068:	c9                   	leave  
  801069:	c3                   	ret    

0080106a <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80106a:	55                   	push   %ebp
  80106b:	89 e5                	mov    %esp,%ebp
  80106d:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801070:	8b 45 08             	mov    0x8(%ebp),%eax
  801073:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801076:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80107d:	eb 1f                	jmp    80109e <strncpy+0x34>
		*dst++ = *src;
  80107f:	8b 45 08             	mov    0x8(%ebp),%eax
  801082:	8d 50 01             	lea    0x1(%eax),%edx
  801085:	89 55 08             	mov    %edx,0x8(%ebp)
  801088:	8b 55 0c             	mov    0xc(%ebp),%edx
  80108b:	8a 12                	mov    (%edx),%dl
  80108d:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80108f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801092:	8a 00                	mov    (%eax),%al
  801094:	84 c0                	test   %al,%al
  801096:	74 03                	je     80109b <strncpy+0x31>
			src++;
  801098:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80109b:	ff 45 fc             	incl   -0x4(%ebp)
  80109e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010a1:	3b 45 10             	cmp    0x10(%ebp),%eax
  8010a4:	72 d9                	jb     80107f <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8010a6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8010a9:	c9                   	leave  
  8010aa:	c3                   	ret    

008010ab <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8010ab:	55                   	push   %ebp
  8010ac:	89 e5                	mov    %esp,%ebp
  8010ae:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8010b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8010b7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010bb:	74 30                	je     8010ed <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8010bd:	eb 16                	jmp    8010d5 <strlcpy+0x2a>
			*dst++ = *src++;
  8010bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c2:	8d 50 01             	lea    0x1(%eax),%edx
  8010c5:	89 55 08             	mov    %edx,0x8(%ebp)
  8010c8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8010cb:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010ce:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8010d1:	8a 12                	mov    (%edx),%dl
  8010d3:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8010d5:	ff 4d 10             	decl   0x10(%ebp)
  8010d8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010dc:	74 09                	je     8010e7 <strlcpy+0x3c>
  8010de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e1:	8a 00                	mov    (%eax),%al
  8010e3:	84 c0                	test   %al,%al
  8010e5:	75 d8                	jne    8010bf <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8010e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ea:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8010ed:	8b 55 08             	mov    0x8(%ebp),%edx
  8010f0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010f3:	29 c2                	sub    %eax,%edx
  8010f5:	89 d0                	mov    %edx,%eax
}
  8010f7:	c9                   	leave  
  8010f8:	c3                   	ret    

008010f9 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8010f9:	55                   	push   %ebp
  8010fa:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8010fc:	eb 06                	jmp    801104 <strcmp+0xb>
		p++, q++;
  8010fe:	ff 45 08             	incl   0x8(%ebp)
  801101:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801104:	8b 45 08             	mov    0x8(%ebp),%eax
  801107:	8a 00                	mov    (%eax),%al
  801109:	84 c0                	test   %al,%al
  80110b:	74 0e                	je     80111b <strcmp+0x22>
  80110d:	8b 45 08             	mov    0x8(%ebp),%eax
  801110:	8a 10                	mov    (%eax),%dl
  801112:	8b 45 0c             	mov    0xc(%ebp),%eax
  801115:	8a 00                	mov    (%eax),%al
  801117:	38 c2                	cmp    %al,%dl
  801119:	74 e3                	je     8010fe <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80111b:	8b 45 08             	mov    0x8(%ebp),%eax
  80111e:	8a 00                	mov    (%eax),%al
  801120:	0f b6 d0             	movzbl %al,%edx
  801123:	8b 45 0c             	mov    0xc(%ebp),%eax
  801126:	8a 00                	mov    (%eax),%al
  801128:	0f b6 c0             	movzbl %al,%eax
  80112b:	29 c2                	sub    %eax,%edx
  80112d:	89 d0                	mov    %edx,%eax
}
  80112f:	5d                   	pop    %ebp
  801130:	c3                   	ret    

00801131 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801131:	55                   	push   %ebp
  801132:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801134:	eb 09                	jmp    80113f <strncmp+0xe>
		n--, p++, q++;
  801136:	ff 4d 10             	decl   0x10(%ebp)
  801139:	ff 45 08             	incl   0x8(%ebp)
  80113c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80113f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801143:	74 17                	je     80115c <strncmp+0x2b>
  801145:	8b 45 08             	mov    0x8(%ebp),%eax
  801148:	8a 00                	mov    (%eax),%al
  80114a:	84 c0                	test   %al,%al
  80114c:	74 0e                	je     80115c <strncmp+0x2b>
  80114e:	8b 45 08             	mov    0x8(%ebp),%eax
  801151:	8a 10                	mov    (%eax),%dl
  801153:	8b 45 0c             	mov    0xc(%ebp),%eax
  801156:	8a 00                	mov    (%eax),%al
  801158:	38 c2                	cmp    %al,%dl
  80115a:	74 da                	je     801136 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80115c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801160:	75 07                	jne    801169 <strncmp+0x38>
		return 0;
  801162:	b8 00 00 00 00       	mov    $0x0,%eax
  801167:	eb 14                	jmp    80117d <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801169:	8b 45 08             	mov    0x8(%ebp),%eax
  80116c:	8a 00                	mov    (%eax),%al
  80116e:	0f b6 d0             	movzbl %al,%edx
  801171:	8b 45 0c             	mov    0xc(%ebp),%eax
  801174:	8a 00                	mov    (%eax),%al
  801176:	0f b6 c0             	movzbl %al,%eax
  801179:	29 c2                	sub    %eax,%edx
  80117b:	89 d0                	mov    %edx,%eax
}
  80117d:	5d                   	pop    %ebp
  80117e:	c3                   	ret    

0080117f <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80117f:	55                   	push   %ebp
  801180:	89 e5                	mov    %esp,%ebp
  801182:	83 ec 04             	sub    $0x4,%esp
  801185:	8b 45 0c             	mov    0xc(%ebp),%eax
  801188:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80118b:	eb 12                	jmp    80119f <strchr+0x20>
		if (*s == c)
  80118d:	8b 45 08             	mov    0x8(%ebp),%eax
  801190:	8a 00                	mov    (%eax),%al
  801192:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801195:	75 05                	jne    80119c <strchr+0x1d>
			return (char *) s;
  801197:	8b 45 08             	mov    0x8(%ebp),%eax
  80119a:	eb 11                	jmp    8011ad <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80119c:	ff 45 08             	incl   0x8(%ebp)
  80119f:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a2:	8a 00                	mov    (%eax),%al
  8011a4:	84 c0                	test   %al,%al
  8011a6:	75 e5                	jne    80118d <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8011a8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8011ad:	c9                   	leave  
  8011ae:	c3                   	ret    

008011af <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8011af:	55                   	push   %ebp
  8011b0:	89 e5                	mov    %esp,%ebp
  8011b2:	83 ec 04             	sub    $0x4,%esp
  8011b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011b8:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8011bb:	eb 0d                	jmp    8011ca <strfind+0x1b>
		if (*s == c)
  8011bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c0:	8a 00                	mov    (%eax),%al
  8011c2:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8011c5:	74 0e                	je     8011d5 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8011c7:	ff 45 08             	incl   0x8(%ebp)
  8011ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cd:	8a 00                	mov    (%eax),%al
  8011cf:	84 c0                	test   %al,%al
  8011d1:	75 ea                	jne    8011bd <strfind+0xe>
  8011d3:	eb 01                	jmp    8011d6 <strfind+0x27>
		if (*s == c)
			break;
  8011d5:	90                   	nop
	return (char *) s;
  8011d6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011d9:	c9                   	leave  
  8011da:	c3                   	ret    

008011db <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8011db:	55                   	push   %ebp
  8011dc:	89 e5                	mov    %esp,%ebp
  8011de:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8011e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8011e7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011eb:	76 63                	jbe    801250 <memset+0x75>
		uint64 data_block = c;
  8011ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011f0:	99                   	cltd   
  8011f1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011f4:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8011f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011fa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011fd:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801201:	c1 e0 08             	shl    $0x8,%eax
  801204:	09 45 f0             	or     %eax,-0x10(%ebp)
  801207:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80120a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80120d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801210:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801214:	c1 e0 10             	shl    $0x10,%eax
  801217:	09 45 f0             	or     %eax,-0x10(%ebp)
  80121a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80121d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801220:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801223:	89 c2                	mov    %eax,%edx
  801225:	b8 00 00 00 00       	mov    $0x0,%eax
  80122a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80122d:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801230:	eb 18                	jmp    80124a <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801232:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801235:	8d 41 08             	lea    0x8(%ecx),%eax
  801238:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80123b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80123e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801241:	89 01                	mov    %eax,(%ecx)
  801243:	89 51 04             	mov    %edx,0x4(%ecx)
  801246:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80124a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80124e:	77 e2                	ja     801232 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801250:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801254:	74 23                	je     801279 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801256:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801259:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80125c:	eb 0e                	jmp    80126c <memset+0x91>
			*p8++ = (uint8)c;
  80125e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801261:	8d 50 01             	lea    0x1(%eax),%edx
  801264:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801267:	8b 55 0c             	mov    0xc(%ebp),%edx
  80126a:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80126c:	8b 45 10             	mov    0x10(%ebp),%eax
  80126f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801272:	89 55 10             	mov    %edx,0x10(%ebp)
  801275:	85 c0                	test   %eax,%eax
  801277:	75 e5                	jne    80125e <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801279:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80127c:	c9                   	leave  
  80127d:	c3                   	ret    

0080127e <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80127e:	55                   	push   %ebp
  80127f:	89 e5                	mov    %esp,%ebp
  801281:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801284:	8b 45 0c             	mov    0xc(%ebp),%eax
  801287:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80128a:	8b 45 08             	mov    0x8(%ebp),%eax
  80128d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801290:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801294:	76 24                	jbe    8012ba <memcpy+0x3c>
		while(n >= 8){
  801296:	eb 1c                	jmp    8012b4 <memcpy+0x36>
			*d64 = *s64;
  801298:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80129b:	8b 50 04             	mov    0x4(%eax),%edx
  80129e:	8b 00                	mov    (%eax),%eax
  8012a0:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8012a3:	89 01                	mov    %eax,(%ecx)
  8012a5:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8012a8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8012ac:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8012b0:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8012b4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8012b8:	77 de                	ja     801298 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8012ba:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012be:	74 31                	je     8012f1 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8012c0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012c3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8012c6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012c9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8012cc:	eb 16                	jmp    8012e4 <memcpy+0x66>
			*d8++ = *s8++;
  8012ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8012d1:	8d 50 01             	lea    0x1(%eax),%edx
  8012d4:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8012d7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012da:	8d 4a 01             	lea    0x1(%edx),%ecx
  8012dd:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8012e0:	8a 12                	mov    (%edx),%dl
  8012e2:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8012e4:	8b 45 10             	mov    0x10(%ebp),%eax
  8012e7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012ea:	89 55 10             	mov    %edx,0x10(%ebp)
  8012ed:	85 c0                	test   %eax,%eax
  8012ef:	75 dd                	jne    8012ce <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8012f1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012f4:	c9                   	leave  
  8012f5:	c3                   	ret    

008012f6 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8012f6:	55                   	push   %ebp
  8012f7:	89 e5                	mov    %esp,%ebp
  8012f9:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8012fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ff:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801302:	8b 45 08             	mov    0x8(%ebp),%eax
  801305:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801308:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80130b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80130e:	73 50                	jae    801360 <memmove+0x6a>
  801310:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801313:	8b 45 10             	mov    0x10(%ebp),%eax
  801316:	01 d0                	add    %edx,%eax
  801318:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80131b:	76 43                	jbe    801360 <memmove+0x6a>
		s += n;
  80131d:	8b 45 10             	mov    0x10(%ebp),%eax
  801320:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801323:	8b 45 10             	mov    0x10(%ebp),%eax
  801326:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801329:	eb 10                	jmp    80133b <memmove+0x45>
			*--d = *--s;
  80132b:	ff 4d f8             	decl   -0x8(%ebp)
  80132e:	ff 4d fc             	decl   -0x4(%ebp)
  801331:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801334:	8a 10                	mov    (%eax),%dl
  801336:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801339:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80133b:	8b 45 10             	mov    0x10(%ebp),%eax
  80133e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801341:	89 55 10             	mov    %edx,0x10(%ebp)
  801344:	85 c0                	test   %eax,%eax
  801346:	75 e3                	jne    80132b <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801348:	eb 23                	jmp    80136d <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80134a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80134d:	8d 50 01             	lea    0x1(%eax),%edx
  801350:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801353:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801356:	8d 4a 01             	lea    0x1(%edx),%ecx
  801359:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80135c:	8a 12                	mov    (%edx),%dl
  80135e:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801360:	8b 45 10             	mov    0x10(%ebp),%eax
  801363:	8d 50 ff             	lea    -0x1(%eax),%edx
  801366:	89 55 10             	mov    %edx,0x10(%ebp)
  801369:	85 c0                	test   %eax,%eax
  80136b:	75 dd                	jne    80134a <memmove+0x54>
			*d++ = *s++;

	return dst;
  80136d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801370:	c9                   	leave  
  801371:	c3                   	ret    

00801372 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801372:	55                   	push   %ebp
  801373:	89 e5                	mov    %esp,%ebp
  801375:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801378:	8b 45 08             	mov    0x8(%ebp),%eax
  80137b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80137e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801381:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801384:	eb 2a                	jmp    8013b0 <memcmp+0x3e>
		if (*s1 != *s2)
  801386:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801389:	8a 10                	mov    (%eax),%dl
  80138b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80138e:	8a 00                	mov    (%eax),%al
  801390:	38 c2                	cmp    %al,%dl
  801392:	74 16                	je     8013aa <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801394:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801397:	8a 00                	mov    (%eax),%al
  801399:	0f b6 d0             	movzbl %al,%edx
  80139c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80139f:	8a 00                	mov    (%eax),%al
  8013a1:	0f b6 c0             	movzbl %al,%eax
  8013a4:	29 c2                	sub    %eax,%edx
  8013a6:	89 d0                	mov    %edx,%eax
  8013a8:	eb 18                	jmp    8013c2 <memcmp+0x50>
		s1++, s2++;
  8013aa:	ff 45 fc             	incl   -0x4(%ebp)
  8013ad:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8013b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8013b6:	89 55 10             	mov    %edx,0x10(%ebp)
  8013b9:	85 c0                	test   %eax,%eax
  8013bb:	75 c9                	jne    801386 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8013bd:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8013c2:	c9                   	leave  
  8013c3:	c3                   	ret    

008013c4 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8013c4:	55                   	push   %ebp
  8013c5:	89 e5                	mov    %esp,%ebp
  8013c7:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8013ca:	8b 55 08             	mov    0x8(%ebp),%edx
  8013cd:	8b 45 10             	mov    0x10(%ebp),%eax
  8013d0:	01 d0                	add    %edx,%eax
  8013d2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8013d5:	eb 15                	jmp    8013ec <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8013d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013da:	8a 00                	mov    (%eax),%al
  8013dc:	0f b6 d0             	movzbl %al,%edx
  8013df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e2:	0f b6 c0             	movzbl %al,%eax
  8013e5:	39 c2                	cmp    %eax,%edx
  8013e7:	74 0d                	je     8013f6 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8013e9:	ff 45 08             	incl   0x8(%ebp)
  8013ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ef:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8013f2:	72 e3                	jb     8013d7 <memfind+0x13>
  8013f4:	eb 01                	jmp    8013f7 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8013f6:	90                   	nop
	return (void *) s;
  8013f7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8013fa:	c9                   	leave  
  8013fb:	c3                   	ret    

008013fc <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8013fc:	55                   	push   %ebp
  8013fd:	89 e5                	mov    %esp,%ebp
  8013ff:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801402:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801409:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801410:	eb 03                	jmp    801415 <strtol+0x19>
		s++;
  801412:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801415:	8b 45 08             	mov    0x8(%ebp),%eax
  801418:	8a 00                	mov    (%eax),%al
  80141a:	3c 20                	cmp    $0x20,%al
  80141c:	74 f4                	je     801412 <strtol+0x16>
  80141e:	8b 45 08             	mov    0x8(%ebp),%eax
  801421:	8a 00                	mov    (%eax),%al
  801423:	3c 09                	cmp    $0x9,%al
  801425:	74 eb                	je     801412 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801427:	8b 45 08             	mov    0x8(%ebp),%eax
  80142a:	8a 00                	mov    (%eax),%al
  80142c:	3c 2b                	cmp    $0x2b,%al
  80142e:	75 05                	jne    801435 <strtol+0x39>
		s++;
  801430:	ff 45 08             	incl   0x8(%ebp)
  801433:	eb 13                	jmp    801448 <strtol+0x4c>
	else if (*s == '-')
  801435:	8b 45 08             	mov    0x8(%ebp),%eax
  801438:	8a 00                	mov    (%eax),%al
  80143a:	3c 2d                	cmp    $0x2d,%al
  80143c:	75 0a                	jne    801448 <strtol+0x4c>
		s++, neg = 1;
  80143e:	ff 45 08             	incl   0x8(%ebp)
  801441:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801448:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80144c:	74 06                	je     801454 <strtol+0x58>
  80144e:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801452:	75 20                	jne    801474 <strtol+0x78>
  801454:	8b 45 08             	mov    0x8(%ebp),%eax
  801457:	8a 00                	mov    (%eax),%al
  801459:	3c 30                	cmp    $0x30,%al
  80145b:	75 17                	jne    801474 <strtol+0x78>
  80145d:	8b 45 08             	mov    0x8(%ebp),%eax
  801460:	40                   	inc    %eax
  801461:	8a 00                	mov    (%eax),%al
  801463:	3c 78                	cmp    $0x78,%al
  801465:	75 0d                	jne    801474 <strtol+0x78>
		s += 2, base = 16;
  801467:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80146b:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801472:	eb 28                	jmp    80149c <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801474:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801478:	75 15                	jne    80148f <strtol+0x93>
  80147a:	8b 45 08             	mov    0x8(%ebp),%eax
  80147d:	8a 00                	mov    (%eax),%al
  80147f:	3c 30                	cmp    $0x30,%al
  801481:	75 0c                	jne    80148f <strtol+0x93>
		s++, base = 8;
  801483:	ff 45 08             	incl   0x8(%ebp)
  801486:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80148d:	eb 0d                	jmp    80149c <strtol+0xa0>
	else if (base == 0)
  80148f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801493:	75 07                	jne    80149c <strtol+0xa0>
		base = 10;
  801495:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80149c:	8b 45 08             	mov    0x8(%ebp),%eax
  80149f:	8a 00                	mov    (%eax),%al
  8014a1:	3c 2f                	cmp    $0x2f,%al
  8014a3:	7e 19                	jle    8014be <strtol+0xc2>
  8014a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a8:	8a 00                	mov    (%eax),%al
  8014aa:	3c 39                	cmp    $0x39,%al
  8014ac:	7f 10                	jg     8014be <strtol+0xc2>
			dig = *s - '0';
  8014ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b1:	8a 00                	mov    (%eax),%al
  8014b3:	0f be c0             	movsbl %al,%eax
  8014b6:	83 e8 30             	sub    $0x30,%eax
  8014b9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8014bc:	eb 42                	jmp    801500 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8014be:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c1:	8a 00                	mov    (%eax),%al
  8014c3:	3c 60                	cmp    $0x60,%al
  8014c5:	7e 19                	jle    8014e0 <strtol+0xe4>
  8014c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ca:	8a 00                	mov    (%eax),%al
  8014cc:	3c 7a                	cmp    $0x7a,%al
  8014ce:	7f 10                	jg     8014e0 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8014d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d3:	8a 00                	mov    (%eax),%al
  8014d5:	0f be c0             	movsbl %al,%eax
  8014d8:	83 e8 57             	sub    $0x57,%eax
  8014db:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8014de:	eb 20                	jmp    801500 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8014e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e3:	8a 00                	mov    (%eax),%al
  8014e5:	3c 40                	cmp    $0x40,%al
  8014e7:	7e 39                	jle    801522 <strtol+0x126>
  8014e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ec:	8a 00                	mov    (%eax),%al
  8014ee:	3c 5a                	cmp    $0x5a,%al
  8014f0:	7f 30                	jg     801522 <strtol+0x126>
			dig = *s - 'A' + 10;
  8014f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f5:	8a 00                	mov    (%eax),%al
  8014f7:	0f be c0             	movsbl %al,%eax
  8014fa:	83 e8 37             	sub    $0x37,%eax
  8014fd:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801500:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801503:	3b 45 10             	cmp    0x10(%ebp),%eax
  801506:	7d 19                	jge    801521 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801508:	ff 45 08             	incl   0x8(%ebp)
  80150b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80150e:	0f af 45 10          	imul   0x10(%ebp),%eax
  801512:	89 c2                	mov    %eax,%edx
  801514:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801517:	01 d0                	add    %edx,%eax
  801519:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80151c:	e9 7b ff ff ff       	jmp    80149c <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801521:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801522:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801526:	74 08                	je     801530 <strtol+0x134>
		*endptr = (char *) s;
  801528:	8b 45 0c             	mov    0xc(%ebp),%eax
  80152b:	8b 55 08             	mov    0x8(%ebp),%edx
  80152e:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801530:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801534:	74 07                	je     80153d <strtol+0x141>
  801536:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801539:	f7 d8                	neg    %eax
  80153b:	eb 03                	jmp    801540 <strtol+0x144>
  80153d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801540:	c9                   	leave  
  801541:	c3                   	ret    

00801542 <ltostr>:

void
ltostr(long value, char *str)
{
  801542:	55                   	push   %ebp
  801543:	89 e5                	mov    %esp,%ebp
  801545:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801548:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80154f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801556:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80155a:	79 13                	jns    80156f <ltostr+0x2d>
	{
		neg = 1;
  80155c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801563:	8b 45 0c             	mov    0xc(%ebp),%eax
  801566:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801569:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80156c:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80156f:	8b 45 08             	mov    0x8(%ebp),%eax
  801572:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801577:	99                   	cltd   
  801578:	f7 f9                	idiv   %ecx
  80157a:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80157d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801580:	8d 50 01             	lea    0x1(%eax),%edx
  801583:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801586:	89 c2                	mov    %eax,%edx
  801588:	8b 45 0c             	mov    0xc(%ebp),%eax
  80158b:	01 d0                	add    %edx,%eax
  80158d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801590:	83 c2 30             	add    $0x30,%edx
  801593:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801595:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801598:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80159d:	f7 e9                	imul   %ecx
  80159f:	c1 fa 02             	sar    $0x2,%edx
  8015a2:	89 c8                	mov    %ecx,%eax
  8015a4:	c1 f8 1f             	sar    $0x1f,%eax
  8015a7:	29 c2                	sub    %eax,%edx
  8015a9:	89 d0                	mov    %edx,%eax
  8015ab:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8015ae:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8015b2:	75 bb                	jne    80156f <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8015b4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8015bb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015be:	48                   	dec    %eax
  8015bf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8015c2:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8015c6:	74 3d                	je     801605 <ltostr+0xc3>
		start = 1 ;
  8015c8:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8015cf:	eb 34                	jmp    801605 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8015d1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015d7:	01 d0                	add    %edx,%eax
  8015d9:	8a 00                	mov    (%eax),%al
  8015db:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8015de:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015e4:	01 c2                	add    %eax,%edx
  8015e6:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8015e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ec:	01 c8                	add    %ecx,%eax
  8015ee:	8a 00                	mov    (%eax),%al
  8015f0:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8015f2:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8015f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015f8:	01 c2                	add    %eax,%edx
  8015fa:	8a 45 eb             	mov    -0x15(%ebp),%al
  8015fd:	88 02                	mov    %al,(%edx)
		start++ ;
  8015ff:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801602:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801605:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801608:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80160b:	7c c4                	jl     8015d1 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80160d:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801610:	8b 45 0c             	mov    0xc(%ebp),%eax
  801613:	01 d0                	add    %edx,%eax
  801615:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801618:	90                   	nop
  801619:	c9                   	leave  
  80161a:	c3                   	ret    

0080161b <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80161b:	55                   	push   %ebp
  80161c:	89 e5                	mov    %esp,%ebp
  80161e:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801621:	ff 75 08             	pushl  0x8(%ebp)
  801624:	e8 c4 f9 ff ff       	call   800fed <strlen>
  801629:	83 c4 04             	add    $0x4,%esp
  80162c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80162f:	ff 75 0c             	pushl  0xc(%ebp)
  801632:	e8 b6 f9 ff ff       	call   800fed <strlen>
  801637:	83 c4 04             	add    $0x4,%esp
  80163a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80163d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801644:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80164b:	eb 17                	jmp    801664 <strcconcat+0x49>
		final[s] = str1[s] ;
  80164d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801650:	8b 45 10             	mov    0x10(%ebp),%eax
  801653:	01 c2                	add    %eax,%edx
  801655:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801658:	8b 45 08             	mov    0x8(%ebp),%eax
  80165b:	01 c8                	add    %ecx,%eax
  80165d:	8a 00                	mov    (%eax),%al
  80165f:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801661:	ff 45 fc             	incl   -0x4(%ebp)
  801664:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801667:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80166a:	7c e1                	jl     80164d <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80166c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801673:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80167a:	eb 1f                	jmp    80169b <strcconcat+0x80>
		final[s++] = str2[i] ;
  80167c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80167f:	8d 50 01             	lea    0x1(%eax),%edx
  801682:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801685:	89 c2                	mov    %eax,%edx
  801687:	8b 45 10             	mov    0x10(%ebp),%eax
  80168a:	01 c2                	add    %eax,%edx
  80168c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80168f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801692:	01 c8                	add    %ecx,%eax
  801694:	8a 00                	mov    (%eax),%al
  801696:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801698:	ff 45 f8             	incl   -0x8(%ebp)
  80169b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80169e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8016a1:	7c d9                	jl     80167c <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8016a3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016a6:	8b 45 10             	mov    0x10(%ebp),%eax
  8016a9:	01 d0                	add    %edx,%eax
  8016ab:	c6 00 00             	movb   $0x0,(%eax)
}
  8016ae:	90                   	nop
  8016af:	c9                   	leave  
  8016b0:	c3                   	ret    

008016b1 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8016b1:	55                   	push   %ebp
  8016b2:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8016b4:	8b 45 14             	mov    0x14(%ebp),%eax
  8016b7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8016bd:	8b 45 14             	mov    0x14(%ebp),%eax
  8016c0:	8b 00                	mov    (%eax),%eax
  8016c2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8016c9:	8b 45 10             	mov    0x10(%ebp),%eax
  8016cc:	01 d0                	add    %edx,%eax
  8016ce:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8016d4:	eb 0c                	jmp    8016e2 <strsplit+0x31>
			*string++ = 0;
  8016d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d9:	8d 50 01             	lea    0x1(%eax),%edx
  8016dc:	89 55 08             	mov    %edx,0x8(%ebp)
  8016df:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8016e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e5:	8a 00                	mov    (%eax),%al
  8016e7:	84 c0                	test   %al,%al
  8016e9:	74 18                	je     801703 <strsplit+0x52>
  8016eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ee:	8a 00                	mov    (%eax),%al
  8016f0:	0f be c0             	movsbl %al,%eax
  8016f3:	50                   	push   %eax
  8016f4:	ff 75 0c             	pushl  0xc(%ebp)
  8016f7:	e8 83 fa ff ff       	call   80117f <strchr>
  8016fc:	83 c4 08             	add    $0x8,%esp
  8016ff:	85 c0                	test   %eax,%eax
  801701:	75 d3                	jne    8016d6 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801703:	8b 45 08             	mov    0x8(%ebp),%eax
  801706:	8a 00                	mov    (%eax),%al
  801708:	84 c0                	test   %al,%al
  80170a:	74 5a                	je     801766 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80170c:	8b 45 14             	mov    0x14(%ebp),%eax
  80170f:	8b 00                	mov    (%eax),%eax
  801711:	83 f8 0f             	cmp    $0xf,%eax
  801714:	75 07                	jne    80171d <strsplit+0x6c>
		{
			return 0;
  801716:	b8 00 00 00 00       	mov    $0x0,%eax
  80171b:	eb 66                	jmp    801783 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80171d:	8b 45 14             	mov    0x14(%ebp),%eax
  801720:	8b 00                	mov    (%eax),%eax
  801722:	8d 48 01             	lea    0x1(%eax),%ecx
  801725:	8b 55 14             	mov    0x14(%ebp),%edx
  801728:	89 0a                	mov    %ecx,(%edx)
  80172a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801731:	8b 45 10             	mov    0x10(%ebp),%eax
  801734:	01 c2                	add    %eax,%edx
  801736:	8b 45 08             	mov    0x8(%ebp),%eax
  801739:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80173b:	eb 03                	jmp    801740 <strsplit+0x8f>
			string++;
  80173d:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801740:	8b 45 08             	mov    0x8(%ebp),%eax
  801743:	8a 00                	mov    (%eax),%al
  801745:	84 c0                	test   %al,%al
  801747:	74 8b                	je     8016d4 <strsplit+0x23>
  801749:	8b 45 08             	mov    0x8(%ebp),%eax
  80174c:	8a 00                	mov    (%eax),%al
  80174e:	0f be c0             	movsbl %al,%eax
  801751:	50                   	push   %eax
  801752:	ff 75 0c             	pushl  0xc(%ebp)
  801755:	e8 25 fa ff ff       	call   80117f <strchr>
  80175a:	83 c4 08             	add    $0x8,%esp
  80175d:	85 c0                	test   %eax,%eax
  80175f:	74 dc                	je     80173d <strsplit+0x8c>
			string++;
	}
  801761:	e9 6e ff ff ff       	jmp    8016d4 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801766:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801767:	8b 45 14             	mov    0x14(%ebp),%eax
  80176a:	8b 00                	mov    (%eax),%eax
  80176c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801773:	8b 45 10             	mov    0x10(%ebp),%eax
  801776:	01 d0                	add    %edx,%eax
  801778:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80177e:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801783:	c9                   	leave  
  801784:	c3                   	ret    

00801785 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801785:	55                   	push   %ebp
  801786:	89 e5                	mov    %esp,%ebp
  801788:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80178b:	8b 45 08             	mov    0x8(%ebp),%eax
  80178e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801791:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801798:	eb 4a                	jmp    8017e4 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80179a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80179d:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a0:	01 c2                	add    %eax,%edx
  8017a2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8017a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017a8:	01 c8                	add    %ecx,%eax
  8017aa:	8a 00                	mov    (%eax),%al
  8017ac:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8017ae:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8017b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017b4:	01 d0                	add    %edx,%eax
  8017b6:	8a 00                	mov    (%eax),%al
  8017b8:	3c 40                	cmp    $0x40,%al
  8017ba:	7e 25                	jle    8017e1 <str2lower+0x5c>
  8017bc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8017bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017c2:	01 d0                	add    %edx,%eax
  8017c4:	8a 00                	mov    (%eax),%al
  8017c6:	3c 5a                	cmp    $0x5a,%al
  8017c8:	7f 17                	jg     8017e1 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8017ca:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8017cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d0:	01 d0                	add    %edx,%eax
  8017d2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8017d5:	8b 55 08             	mov    0x8(%ebp),%edx
  8017d8:	01 ca                	add    %ecx,%edx
  8017da:	8a 12                	mov    (%edx),%dl
  8017dc:	83 c2 20             	add    $0x20,%edx
  8017df:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8017e1:	ff 45 fc             	incl   -0x4(%ebp)
  8017e4:	ff 75 0c             	pushl  0xc(%ebp)
  8017e7:	e8 01 f8 ff ff       	call   800fed <strlen>
  8017ec:	83 c4 04             	add    $0x4,%esp
  8017ef:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8017f2:	7f a6                	jg     80179a <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8017f4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8017f7:	c9                   	leave  
  8017f8:	c3                   	ret    

008017f9 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8017f9:	55                   	push   %ebp
  8017fa:	89 e5                	mov    %esp,%ebp
  8017fc:	57                   	push   %edi
  8017fd:	56                   	push   %esi
  8017fe:	53                   	push   %ebx
  8017ff:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801802:	8b 45 08             	mov    0x8(%ebp),%eax
  801805:	8b 55 0c             	mov    0xc(%ebp),%edx
  801808:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80180b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80180e:	8b 7d 18             	mov    0x18(%ebp),%edi
  801811:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801814:	cd 30                	int    $0x30
  801816:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801819:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80181c:	83 c4 10             	add    $0x10,%esp
  80181f:	5b                   	pop    %ebx
  801820:	5e                   	pop    %esi
  801821:	5f                   	pop    %edi
  801822:	5d                   	pop    %ebp
  801823:	c3                   	ret    

00801824 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801824:	55                   	push   %ebp
  801825:	89 e5                	mov    %esp,%ebp
  801827:	83 ec 04             	sub    $0x4,%esp
  80182a:	8b 45 10             	mov    0x10(%ebp),%eax
  80182d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801830:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801833:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801837:	8b 45 08             	mov    0x8(%ebp),%eax
  80183a:	6a 00                	push   $0x0
  80183c:	51                   	push   %ecx
  80183d:	52                   	push   %edx
  80183e:	ff 75 0c             	pushl  0xc(%ebp)
  801841:	50                   	push   %eax
  801842:	6a 00                	push   $0x0
  801844:	e8 b0 ff ff ff       	call   8017f9 <syscall>
  801849:	83 c4 18             	add    $0x18,%esp
}
  80184c:	90                   	nop
  80184d:	c9                   	leave  
  80184e:	c3                   	ret    

0080184f <sys_cgetc>:

int
sys_cgetc(void)
{
  80184f:	55                   	push   %ebp
  801850:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801852:	6a 00                	push   $0x0
  801854:	6a 00                	push   $0x0
  801856:	6a 00                	push   $0x0
  801858:	6a 00                	push   $0x0
  80185a:	6a 00                	push   $0x0
  80185c:	6a 02                	push   $0x2
  80185e:	e8 96 ff ff ff       	call   8017f9 <syscall>
  801863:	83 c4 18             	add    $0x18,%esp
}
  801866:	c9                   	leave  
  801867:	c3                   	ret    

00801868 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801868:	55                   	push   %ebp
  801869:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80186b:	6a 00                	push   $0x0
  80186d:	6a 00                	push   $0x0
  80186f:	6a 00                	push   $0x0
  801871:	6a 00                	push   $0x0
  801873:	6a 00                	push   $0x0
  801875:	6a 03                	push   $0x3
  801877:	e8 7d ff ff ff       	call   8017f9 <syscall>
  80187c:	83 c4 18             	add    $0x18,%esp
}
  80187f:	90                   	nop
  801880:	c9                   	leave  
  801881:	c3                   	ret    

00801882 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801882:	55                   	push   %ebp
  801883:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801885:	6a 00                	push   $0x0
  801887:	6a 00                	push   $0x0
  801889:	6a 00                	push   $0x0
  80188b:	6a 00                	push   $0x0
  80188d:	6a 00                	push   $0x0
  80188f:	6a 04                	push   $0x4
  801891:	e8 63 ff ff ff       	call   8017f9 <syscall>
  801896:	83 c4 18             	add    $0x18,%esp
}
  801899:	90                   	nop
  80189a:	c9                   	leave  
  80189b:	c3                   	ret    

0080189c <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80189c:	55                   	push   %ebp
  80189d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80189f:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a5:	6a 00                	push   $0x0
  8018a7:	6a 00                	push   $0x0
  8018a9:	6a 00                	push   $0x0
  8018ab:	52                   	push   %edx
  8018ac:	50                   	push   %eax
  8018ad:	6a 08                	push   $0x8
  8018af:	e8 45 ff ff ff       	call   8017f9 <syscall>
  8018b4:	83 c4 18             	add    $0x18,%esp
}
  8018b7:	c9                   	leave  
  8018b8:	c3                   	ret    

008018b9 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8018b9:	55                   	push   %ebp
  8018ba:	89 e5                	mov    %esp,%ebp
  8018bc:	56                   	push   %esi
  8018bd:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8018be:	8b 75 18             	mov    0x18(%ebp),%esi
  8018c1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8018c4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8018c7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8018cd:	56                   	push   %esi
  8018ce:	53                   	push   %ebx
  8018cf:	51                   	push   %ecx
  8018d0:	52                   	push   %edx
  8018d1:	50                   	push   %eax
  8018d2:	6a 09                	push   $0x9
  8018d4:	e8 20 ff ff ff       	call   8017f9 <syscall>
  8018d9:	83 c4 18             	add    $0x18,%esp
}
  8018dc:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8018df:	5b                   	pop    %ebx
  8018e0:	5e                   	pop    %esi
  8018e1:	5d                   	pop    %ebp
  8018e2:	c3                   	ret    

008018e3 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8018e3:	55                   	push   %ebp
  8018e4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8018e6:	6a 00                	push   $0x0
  8018e8:	6a 00                	push   $0x0
  8018ea:	6a 00                	push   $0x0
  8018ec:	6a 00                	push   $0x0
  8018ee:	ff 75 08             	pushl  0x8(%ebp)
  8018f1:	6a 0a                	push   $0xa
  8018f3:	e8 01 ff ff ff       	call   8017f9 <syscall>
  8018f8:	83 c4 18             	add    $0x18,%esp
}
  8018fb:	c9                   	leave  
  8018fc:	c3                   	ret    

008018fd <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8018fd:	55                   	push   %ebp
  8018fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801900:	6a 00                	push   $0x0
  801902:	6a 00                	push   $0x0
  801904:	6a 00                	push   $0x0
  801906:	ff 75 0c             	pushl  0xc(%ebp)
  801909:	ff 75 08             	pushl  0x8(%ebp)
  80190c:	6a 0b                	push   $0xb
  80190e:	e8 e6 fe ff ff       	call   8017f9 <syscall>
  801913:	83 c4 18             	add    $0x18,%esp
}
  801916:	c9                   	leave  
  801917:	c3                   	ret    

00801918 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801918:	55                   	push   %ebp
  801919:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80191b:	6a 00                	push   $0x0
  80191d:	6a 00                	push   $0x0
  80191f:	6a 00                	push   $0x0
  801921:	6a 00                	push   $0x0
  801923:	6a 00                	push   $0x0
  801925:	6a 0c                	push   $0xc
  801927:	e8 cd fe ff ff       	call   8017f9 <syscall>
  80192c:	83 c4 18             	add    $0x18,%esp
}
  80192f:	c9                   	leave  
  801930:	c3                   	ret    

00801931 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801931:	55                   	push   %ebp
  801932:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801934:	6a 00                	push   $0x0
  801936:	6a 00                	push   $0x0
  801938:	6a 00                	push   $0x0
  80193a:	6a 00                	push   $0x0
  80193c:	6a 00                	push   $0x0
  80193e:	6a 0d                	push   $0xd
  801940:	e8 b4 fe ff ff       	call   8017f9 <syscall>
  801945:	83 c4 18             	add    $0x18,%esp
}
  801948:	c9                   	leave  
  801949:	c3                   	ret    

0080194a <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80194a:	55                   	push   %ebp
  80194b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80194d:	6a 00                	push   $0x0
  80194f:	6a 00                	push   $0x0
  801951:	6a 00                	push   $0x0
  801953:	6a 00                	push   $0x0
  801955:	6a 00                	push   $0x0
  801957:	6a 0e                	push   $0xe
  801959:	e8 9b fe ff ff       	call   8017f9 <syscall>
  80195e:	83 c4 18             	add    $0x18,%esp
}
  801961:	c9                   	leave  
  801962:	c3                   	ret    

00801963 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801963:	55                   	push   %ebp
  801964:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801966:	6a 00                	push   $0x0
  801968:	6a 00                	push   $0x0
  80196a:	6a 00                	push   $0x0
  80196c:	6a 00                	push   $0x0
  80196e:	6a 00                	push   $0x0
  801970:	6a 0f                	push   $0xf
  801972:	e8 82 fe ff ff       	call   8017f9 <syscall>
  801977:	83 c4 18             	add    $0x18,%esp
}
  80197a:	c9                   	leave  
  80197b:	c3                   	ret    

0080197c <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80197c:	55                   	push   %ebp
  80197d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80197f:	6a 00                	push   $0x0
  801981:	6a 00                	push   $0x0
  801983:	6a 00                	push   $0x0
  801985:	6a 00                	push   $0x0
  801987:	ff 75 08             	pushl  0x8(%ebp)
  80198a:	6a 10                	push   $0x10
  80198c:	e8 68 fe ff ff       	call   8017f9 <syscall>
  801991:	83 c4 18             	add    $0x18,%esp
}
  801994:	c9                   	leave  
  801995:	c3                   	ret    

00801996 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801996:	55                   	push   %ebp
  801997:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801999:	6a 00                	push   $0x0
  80199b:	6a 00                	push   $0x0
  80199d:	6a 00                	push   $0x0
  80199f:	6a 00                	push   $0x0
  8019a1:	6a 00                	push   $0x0
  8019a3:	6a 11                	push   $0x11
  8019a5:	e8 4f fe ff ff       	call   8017f9 <syscall>
  8019aa:	83 c4 18             	add    $0x18,%esp
}
  8019ad:	90                   	nop
  8019ae:	c9                   	leave  
  8019af:	c3                   	ret    

008019b0 <sys_cputc>:

void
sys_cputc(const char c)
{
  8019b0:	55                   	push   %ebp
  8019b1:	89 e5                	mov    %esp,%ebp
  8019b3:	83 ec 04             	sub    $0x4,%esp
  8019b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8019bc:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8019c0:	6a 00                	push   $0x0
  8019c2:	6a 00                	push   $0x0
  8019c4:	6a 00                	push   $0x0
  8019c6:	6a 00                	push   $0x0
  8019c8:	50                   	push   %eax
  8019c9:	6a 01                	push   $0x1
  8019cb:	e8 29 fe ff ff       	call   8017f9 <syscall>
  8019d0:	83 c4 18             	add    $0x18,%esp
}
  8019d3:	90                   	nop
  8019d4:	c9                   	leave  
  8019d5:	c3                   	ret    

008019d6 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8019d6:	55                   	push   %ebp
  8019d7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8019d9:	6a 00                	push   $0x0
  8019db:	6a 00                	push   $0x0
  8019dd:	6a 00                	push   $0x0
  8019df:	6a 00                	push   $0x0
  8019e1:	6a 00                	push   $0x0
  8019e3:	6a 14                	push   $0x14
  8019e5:	e8 0f fe ff ff       	call   8017f9 <syscall>
  8019ea:	83 c4 18             	add    $0x18,%esp
}
  8019ed:	90                   	nop
  8019ee:	c9                   	leave  
  8019ef:	c3                   	ret    

008019f0 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8019f0:	55                   	push   %ebp
  8019f1:	89 e5                	mov    %esp,%ebp
  8019f3:	83 ec 04             	sub    $0x4,%esp
  8019f6:	8b 45 10             	mov    0x10(%ebp),%eax
  8019f9:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8019fc:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8019ff:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801a03:	8b 45 08             	mov    0x8(%ebp),%eax
  801a06:	6a 00                	push   $0x0
  801a08:	51                   	push   %ecx
  801a09:	52                   	push   %edx
  801a0a:	ff 75 0c             	pushl  0xc(%ebp)
  801a0d:	50                   	push   %eax
  801a0e:	6a 15                	push   $0x15
  801a10:	e8 e4 fd ff ff       	call   8017f9 <syscall>
  801a15:	83 c4 18             	add    $0x18,%esp
}
  801a18:	c9                   	leave  
  801a19:	c3                   	ret    

00801a1a <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801a1a:	55                   	push   %ebp
  801a1b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801a1d:	8b 55 10             	mov    0x10(%ebp),%edx
  801a20:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a23:	6a 00                	push   $0x0
  801a25:	6a 00                	push   $0x0
  801a27:	52                   	push   %edx
  801a28:	50                   	push   %eax
  801a29:	ff 75 08             	pushl  0x8(%ebp)
  801a2c:	6a 16                	push   $0x16
  801a2e:	e8 c6 fd ff ff       	call   8017f9 <syscall>
  801a33:	83 c4 18             	add    $0x18,%esp
}
  801a36:	c9                   	leave  
  801a37:	c3                   	ret    

00801a38 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801a38:	55                   	push   %ebp
  801a39:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801a3b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a41:	6a 00                	push   $0x0
  801a43:	6a 00                	push   $0x0
  801a45:	6a 00                	push   $0x0
  801a47:	52                   	push   %edx
  801a48:	50                   	push   %eax
  801a49:	6a 17                	push   $0x17
  801a4b:	e8 a9 fd ff ff       	call   8017f9 <syscall>
  801a50:	83 c4 18             	add    $0x18,%esp
}
  801a53:	c9                   	leave  
  801a54:	c3                   	ret    

00801a55 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801a55:	55                   	push   %ebp
  801a56:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801a58:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a5b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5e:	6a 00                	push   $0x0
  801a60:	6a 00                	push   $0x0
  801a62:	6a 00                	push   $0x0
  801a64:	52                   	push   %edx
  801a65:	50                   	push   %eax
  801a66:	6a 18                	push   $0x18
  801a68:	e8 8c fd ff ff       	call   8017f9 <syscall>
  801a6d:	83 c4 18             	add    $0x18,%esp
}
  801a70:	c9                   	leave  
  801a71:	c3                   	ret    

00801a72 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801a72:	55                   	push   %ebp
  801a73:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801a75:	8b 45 08             	mov    0x8(%ebp),%eax
  801a78:	6a 00                	push   $0x0
  801a7a:	ff 75 14             	pushl  0x14(%ebp)
  801a7d:	ff 75 10             	pushl  0x10(%ebp)
  801a80:	ff 75 0c             	pushl  0xc(%ebp)
  801a83:	50                   	push   %eax
  801a84:	6a 19                	push   $0x19
  801a86:	e8 6e fd ff ff       	call   8017f9 <syscall>
  801a8b:	83 c4 18             	add    $0x18,%esp
}
  801a8e:	c9                   	leave  
  801a8f:	c3                   	ret    

00801a90 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801a90:	55                   	push   %ebp
  801a91:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801a93:	8b 45 08             	mov    0x8(%ebp),%eax
  801a96:	6a 00                	push   $0x0
  801a98:	6a 00                	push   $0x0
  801a9a:	6a 00                	push   $0x0
  801a9c:	6a 00                	push   $0x0
  801a9e:	50                   	push   %eax
  801a9f:	6a 1a                	push   $0x1a
  801aa1:	e8 53 fd ff ff       	call   8017f9 <syscall>
  801aa6:	83 c4 18             	add    $0x18,%esp
}
  801aa9:	90                   	nop
  801aaa:	c9                   	leave  
  801aab:	c3                   	ret    

00801aac <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801aac:	55                   	push   %ebp
  801aad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801aaf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab2:	6a 00                	push   $0x0
  801ab4:	6a 00                	push   $0x0
  801ab6:	6a 00                	push   $0x0
  801ab8:	6a 00                	push   $0x0
  801aba:	50                   	push   %eax
  801abb:	6a 1b                	push   $0x1b
  801abd:	e8 37 fd ff ff       	call   8017f9 <syscall>
  801ac2:	83 c4 18             	add    $0x18,%esp
}
  801ac5:	c9                   	leave  
  801ac6:	c3                   	ret    

00801ac7 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801ac7:	55                   	push   %ebp
  801ac8:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801aca:	6a 00                	push   $0x0
  801acc:	6a 00                	push   $0x0
  801ace:	6a 00                	push   $0x0
  801ad0:	6a 00                	push   $0x0
  801ad2:	6a 00                	push   $0x0
  801ad4:	6a 05                	push   $0x5
  801ad6:	e8 1e fd ff ff       	call   8017f9 <syscall>
  801adb:	83 c4 18             	add    $0x18,%esp
}
  801ade:	c9                   	leave  
  801adf:	c3                   	ret    

00801ae0 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801ae0:	55                   	push   %ebp
  801ae1:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801ae3:	6a 00                	push   $0x0
  801ae5:	6a 00                	push   $0x0
  801ae7:	6a 00                	push   $0x0
  801ae9:	6a 00                	push   $0x0
  801aeb:	6a 00                	push   $0x0
  801aed:	6a 06                	push   $0x6
  801aef:	e8 05 fd ff ff       	call   8017f9 <syscall>
  801af4:	83 c4 18             	add    $0x18,%esp
}
  801af7:	c9                   	leave  
  801af8:	c3                   	ret    

00801af9 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801af9:	55                   	push   %ebp
  801afa:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801afc:	6a 00                	push   $0x0
  801afe:	6a 00                	push   $0x0
  801b00:	6a 00                	push   $0x0
  801b02:	6a 00                	push   $0x0
  801b04:	6a 00                	push   $0x0
  801b06:	6a 07                	push   $0x7
  801b08:	e8 ec fc ff ff       	call   8017f9 <syscall>
  801b0d:	83 c4 18             	add    $0x18,%esp
}
  801b10:	c9                   	leave  
  801b11:	c3                   	ret    

00801b12 <sys_exit_env>:


void sys_exit_env(void)
{
  801b12:	55                   	push   %ebp
  801b13:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801b15:	6a 00                	push   $0x0
  801b17:	6a 00                	push   $0x0
  801b19:	6a 00                	push   $0x0
  801b1b:	6a 00                	push   $0x0
  801b1d:	6a 00                	push   $0x0
  801b1f:	6a 1c                	push   $0x1c
  801b21:	e8 d3 fc ff ff       	call   8017f9 <syscall>
  801b26:	83 c4 18             	add    $0x18,%esp
}
  801b29:	90                   	nop
  801b2a:	c9                   	leave  
  801b2b:	c3                   	ret    

00801b2c <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801b2c:	55                   	push   %ebp
  801b2d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801b2f:	6a 00                	push   $0x0
  801b31:	6a 00                	push   $0x0
  801b33:	ff 75 10             	pushl  0x10(%ebp)
  801b36:	ff 75 0c             	pushl  0xc(%ebp)
  801b39:	ff 75 08             	pushl  0x8(%ebp)
  801b3c:	6a 13                	push   $0x13
  801b3e:	e8 b6 fc ff ff       	call   8017f9 <syscall>
  801b43:	83 c4 18             	add    $0x18,%esp
	return ;
  801b46:	90                   	nop
}
  801b47:	c9                   	leave  
  801b48:	c3                   	ret    

00801b49 <sys_rcr2>:
uint32 sys_rcr2()
{
  801b49:	55                   	push   %ebp
  801b4a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801b4c:	6a 00                	push   $0x0
  801b4e:	6a 00                	push   $0x0
  801b50:	6a 00                	push   $0x0
  801b52:	6a 00                	push   $0x0
  801b54:	6a 00                	push   $0x0
  801b56:	6a 1e                	push   $0x1e
  801b58:	e8 9c fc ff ff       	call   8017f9 <syscall>
  801b5d:	83 c4 18             	add    $0x18,%esp
}
  801b60:	c9                   	leave  
  801b61:	c3                   	ret    

00801b62 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801b62:	55                   	push   %ebp
  801b63:	89 e5                	mov    %esp,%ebp
  801b65:	83 ec 04             	sub    $0x4,%esp
  801b68:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801b6e:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801b72:	6a 00                	push   $0x0
  801b74:	6a 00                	push   $0x0
  801b76:	6a 00                	push   $0x0
  801b78:	6a 00                	push   $0x0
  801b7a:	50                   	push   %eax
  801b7b:	6a 1f                	push   $0x1f
  801b7d:	e8 77 fc ff ff       	call   8017f9 <syscall>
  801b82:	83 c4 18             	add    $0x18,%esp
	return ;
  801b85:	90                   	nop
}
  801b86:	c9                   	leave  
  801b87:	c3                   	ret    

00801b88 <rsttst>:
void rsttst()
{
  801b88:	55                   	push   %ebp
  801b89:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801b8b:	6a 00                	push   $0x0
  801b8d:	6a 00                	push   $0x0
  801b8f:	6a 00                	push   $0x0
  801b91:	6a 00                	push   $0x0
  801b93:	6a 00                	push   $0x0
  801b95:	6a 21                	push   $0x21
  801b97:	e8 5d fc ff ff       	call   8017f9 <syscall>
  801b9c:	83 c4 18             	add    $0x18,%esp
	return ;
  801b9f:	90                   	nop
}
  801ba0:	c9                   	leave  
  801ba1:	c3                   	ret    

00801ba2 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801ba2:	55                   	push   %ebp
  801ba3:	89 e5                	mov    %esp,%ebp
  801ba5:	83 ec 04             	sub    $0x4,%esp
  801ba8:	8b 45 14             	mov    0x14(%ebp),%eax
  801bab:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801bae:	8b 55 18             	mov    0x18(%ebp),%edx
  801bb1:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801bb5:	52                   	push   %edx
  801bb6:	50                   	push   %eax
  801bb7:	ff 75 10             	pushl  0x10(%ebp)
  801bba:	ff 75 0c             	pushl  0xc(%ebp)
  801bbd:	ff 75 08             	pushl  0x8(%ebp)
  801bc0:	6a 20                	push   $0x20
  801bc2:	e8 32 fc ff ff       	call   8017f9 <syscall>
  801bc7:	83 c4 18             	add    $0x18,%esp
	return ;
  801bca:	90                   	nop
}
  801bcb:	c9                   	leave  
  801bcc:	c3                   	ret    

00801bcd <chktst>:
void chktst(uint32 n)
{
  801bcd:	55                   	push   %ebp
  801bce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801bd0:	6a 00                	push   $0x0
  801bd2:	6a 00                	push   $0x0
  801bd4:	6a 00                	push   $0x0
  801bd6:	6a 00                	push   $0x0
  801bd8:	ff 75 08             	pushl  0x8(%ebp)
  801bdb:	6a 22                	push   $0x22
  801bdd:	e8 17 fc ff ff       	call   8017f9 <syscall>
  801be2:	83 c4 18             	add    $0x18,%esp
	return ;
  801be5:	90                   	nop
}
  801be6:	c9                   	leave  
  801be7:	c3                   	ret    

00801be8 <inctst>:

void inctst()
{
  801be8:	55                   	push   %ebp
  801be9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801beb:	6a 00                	push   $0x0
  801bed:	6a 00                	push   $0x0
  801bef:	6a 00                	push   $0x0
  801bf1:	6a 00                	push   $0x0
  801bf3:	6a 00                	push   $0x0
  801bf5:	6a 23                	push   $0x23
  801bf7:	e8 fd fb ff ff       	call   8017f9 <syscall>
  801bfc:	83 c4 18             	add    $0x18,%esp
	return ;
  801bff:	90                   	nop
}
  801c00:	c9                   	leave  
  801c01:	c3                   	ret    

00801c02 <gettst>:
uint32 gettst()
{
  801c02:	55                   	push   %ebp
  801c03:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801c05:	6a 00                	push   $0x0
  801c07:	6a 00                	push   $0x0
  801c09:	6a 00                	push   $0x0
  801c0b:	6a 00                	push   $0x0
  801c0d:	6a 00                	push   $0x0
  801c0f:	6a 24                	push   $0x24
  801c11:	e8 e3 fb ff ff       	call   8017f9 <syscall>
  801c16:	83 c4 18             	add    $0x18,%esp
}
  801c19:	c9                   	leave  
  801c1a:	c3                   	ret    

00801c1b <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801c1b:	55                   	push   %ebp
  801c1c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801c1e:	6a 00                	push   $0x0
  801c20:	6a 00                	push   $0x0
  801c22:	6a 00                	push   $0x0
  801c24:	6a 00                	push   $0x0
  801c26:	6a 00                	push   $0x0
  801c28:	6a 25                	push   $0x25
  801c2a:	e8 ca fb ff ff       	call   8017f9 <syscall>
  801c2f:	83 c4 18             	add    $0x18,%esp
  801c32:	a3 48 90 80 00       	mov    %eax,0x809048
	return uheapPlaceStrategy ;
  801c37:	a1 48 90 80 00       	mov    0x809048,%eax
}
  801c3c:	c9                   	leave  
  801c3d:	c3                   	ret    

00801c3e <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801c3e:	55                   	push   %ebp
  801c3f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801c41:	8b 45 08             	mov    0x8(%ebp),%eax
  801c44:	a3 48 90 80 00       	mov    %eax,0x809048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801c49:	6a 00                	push   $0x0
  801c4b:	6a 00                	push   $0x0
  801c4d:	6a 00                	push   $0x0
  801c4f:	6a 00                	push   $0x0
  801c51:	ff 75 08             	pushl  0x8(%ebp)
  801c54:	6a 26                	push   $0x26
  801c56:	e8 9e fb ff ff       	call   8017f9 <syscall>
  801c5b:	83 c4 18             	add    $0x18,%esp
	return ;
  801c5e:	90                   	nop
}
  801c5f:	c9                   	leave  
  801c60:	c3                   	ret    

00801c61 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801c61:	55                   	push   %ebp
  801c62:	89 e5                	mov    %esp,%ebp
  801c64:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801c65:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801c68:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801c6b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c6e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c71:	6a 00                	push   $0x0
  801c73:	53                   	push   %ebx
  801c74:	51                   	push   %ecx
  801c75:	52                   	push   %edx
  801c76:	50                   	push   %eax
  801c77:	6a 27                	push   $0x27
  801c79:	e8 7b fb ff ff       	call   8017f9 <syscall>
  801c7e:	83 c4 18             	add    $0x18,%esp
}
  801c81:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801c84:	c9                   	leave  
  801c85:	c3                   	ret    

00801c86 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801c86:	55                   	push   %ebp
  801c87:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801c89:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801c8f:	6a 00                	push   $0x0
  801c91:	6a 00                	push   $0x0
  801c93:	6a 00                	push   $0x0
  801c95:	52                   	push   %edx
  801c96:	50                   	push   %eax
  801c97:	6a 28                	push   $0x28
  801c99:	e8 5b fb ff ff       	call   8017f9 <syscall>
  801c9e:	83 c4 18             	add    $0x18,%esp
}
  801ca1:	c9                   	leave  
  801ca2:	c3                   	ret    

00801ca3 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801ca3:	55                   	push   %ebp
  801ca4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801ca6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ca9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cac:	8b 45 08             	mov    0x8(%ebp),%eax
  801caf:	6a 00                	push   $0x0
  801cb1:	51                   	push   %ecx
  801cb2:	ff 75 10             	pushl  0x10(%ebp)
  801cb5:	52                   	push   %edx
  801cb6:	50                   	push   %eax
  801cb7:	6a 29                	push   $0x29
  801cb9:	e8 3b fb ff ff       	call   8017f9 <syscall>
  801cbe:	83 c4 18             	add    $0x18,%esp
}
  801cc1:	c9                   	leave  
  801cc2:	c3                   	ret    

00801cc3 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801cc3:	55                   	push   %ebp
  801cc4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801cc6:	6a 00                	push   $0x0
  801cc8:	6a 00                	push   $0x0
  801cca:	ff 75 10             	pushl  0x10(%ebp)
  801ccd:	ff 75 0c             	pushl  0xc(%ebp)
  801cd0:	ff 75 08             	pushl  0x8(%ebp)
  801cd3:	6a 12                	push   $0x12
  801cd5:	e8 1f fb ff ff       	call   8017f9 <syscall>
  801cda:	83 c4 18             	add    $0x18,%esp
	return ;
  801cdd:	90                   	nop
}
  801cde:	c9                   	leave  
  801cdf:	c3                   	ret    

00801ce0 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801ce0:	55                   	push   %ebp
  801ce1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801ce3:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ce6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ce9:	6a 00                	push   $0x0
  801ceb:	6a 00                	push   $0x0
  801ced:	6a 00                	push   $0x0
  801cef:	52                   	push   %edx
  801cf0:	50                   	push   %eax
  801cf1:	6a 2a                	push   $0x2a
  801cf3:	e8 01 fb ff ff       	call   8017f9 <syscall>
  801cf8:	83 c4 18             	add    $0x18,%esp
	return;
  801cfb:	90                   	nop
}
  801cfc:	c9                   	leave  
  801cfd:	c3                   	ret    

00801cfe <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801cfe:	55                   	push   %ebp
  801cff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801d01:	6a 00                	push   $0x0
  801d03:	6a 00                	push   $0x0
  801d05:	6a 00                	push   $0x0
  801d07:	6a 00                	push   $0x0
  801d09:	6a 00                	push   $0x0
  801d0b:	6a 2b                	push   $0x2b
  801d0d:	e8 e7 fa ff ff       	call   8017f9 <syscall>
  801d12:	83 c4 18             	add    $0x18,%esp
}
  801d15:	c9                   	leave  
  801d16:	c3                   	ret    

00801d17 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801d17:	55                   	push   %ebp
  801d18:	89 e5                	mov    %esp,%ebp
  801d1a:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801d1d:	83 ec 04             	sub    $0x4,%esp
  801d20:	68 a8 29 80 00       	push   $0x8029a8
  801d25:	68 0a 01 00 00       	push   $0x10a
  801d2a:	68 b8 29 80 00       	push   $0x8029b8
  801d2f:	e8 12 e9 ff ff       	call   800646 <_panic>

00801d34 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801d34:	55                   	push   %ebp
  801d35:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801d37:	6a 00                	push   $0x0
  801d39:	6a 00                	push   $0x0
  801d3b:	6a 00                	push   $0x0
  801d3d:	ff 75 0c             	pushl  0xc(%ebp)
  801d40:	ff 75 08             	pushl  0x8(%ebp)
  801d43:	6a 33                	push   $0x33
  801d45:	e8 af fa ff ff       	call   8017f9 <syscall>
  801d4a:	83 c4 18             	add    $0x18,%esp
	return;
  801d4d:	90                   	nop
}
  801d4e:	c9                   	leave  
  801d4f:	c3                   	ret    

00801d50 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801d50:	55                   	push   %ebp
  801d51:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801d53:	6a 00                	push   $0x0
  801d55:	6a 00                	push   $0x0
  801d57:	6a 00                	push   $0x0
  801d59:	ff 75 0c             	pushl  0xc(%ebp)
  801d5c:	ff 75 08             	pushl  0x8(%ebp)
  801d5f:	6a 34                	push   $0x34
  801d61:	e8 93 fa ff ff       	call   8017f9 <syscall>
  801d66:	83 c4 18             	add    $0x18,%esp
	return ;
  801d69:	90                   	nop
}
  801d6a:	c9                   	leave  
  801d6b:	c3                   	ret    

00801d6c <__udivdi3>:
  801d6c:	55                   	push   %ebp
  801d6d:	57                   	push   %edi
  801d6e:	56                   	push   %esi
  801d6f:	53                   	push   %ebx
  801d70:	83 ec 1c             	sub    $0x1c,%esp
  801d73:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801d77:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801d7b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d7f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801d83:	89 ca                	mov    %ecx,%edx
  801d85:	89 f8                	mov    %edi,%eax
  801d87:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801d8b:	85 f6                	test   %esi,%esi
  801d8d:	75 2d                	jne    801dbc <__udivdi3+0x50>
  801d8f:	39 cf                	cmp    %ecx,%edi
  801d91:	77 65                	ja     801df8 <__udivdi3+0x8c>
  801d93:	89 fd                	mov    %edi,%ebp
  801d95:	85 ff                	test   %edi,%edi
  801d97:	75 0b                	jne    801da4 <__udivdi3+0x38>
  801d99:	b8 01 00 00 00       	mov    $0x1,%eax
  801d9e:	31 d2                	xor    %edx,%edx
  801da0:	f7 f7                	div    %edi
  801da2:	89 c5                	mov    %eax,%ebp
  801da4:	31 d2                	xor    %edx,%edx
  801da6:	89 c8                	mov    %ecx,%eax
  801da8:	f7 f5                	div    %ebp
  801daa:	89 c1                	mov    %eax,%ecx
  801dac:	89 d8                	mov    %ebx,%eax
  801dae:	f7 f5                	div    %ebp
  801db0:	89 cf                	mov    %ecx,%edi
  801db2:	89 fa                	mov    %edi,%edx
  801db4:	83 c4 1c             	add    $0x1c,%esp
  801db7:	5b                   	pop    %ebx
  801db8:	5e                   	pop    %esi
  801db9:	5f                   	pop    %edi
  801dba:	5d                   	pop    %ebp
  801dbb:	c3                   	ret    
  801dbc:	39 ce                	cmp    %ecx,%esi
  801dbe:	77 28                	ja     801de8 <__udivdi3+0x7c>
  801dc0:	0f bd fe             	bsr    %esi,%edi
  801dc3:	83 f7 1f             	xor    $0x1f,%edi
  801dc6:	75 40                	jne    801e08 <__udivdi3+0x9c>
  801dc8:	39 ce                	cmp    %ecx,%esi
  801dca:	72 0a                	jb     801dd6 <__udivdi3+0x6a>
  801dcc:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801dd0:	0f 87 9e 00 00 00    	ja     801e74 <__udivdi3+0x108>
  801dd6:	b8 01 00 00 00       	mov    $0x1,%eax
  801ddb:	89 fa                	mov    %edi,%edx
  801ddd:	83 c4 1c             	add    $0x1c,%esp
  801de0:	5b                   	pop    %ebx
  801de1:	5e                   	pop    %esi
  801de2:	5f                   	pop    %edi
  801de3:	5d                   	pop    %ebp
  801de4:	c3                   	ret    
  801de5:	8d 76 00             	lea    0x0(%esi),%esi
  801de8:	31 ff                	xor    %edi,%edi
  801dea:	31 c0                	xor    %eax,%eax
  801dec:	89 fa                	mov    %edi,%edx
  801dee:	83 c4 1c             	add    $0x1c,%esp
  801df1:	5b                   	pop    %ebx
  801df2:	5e                   	pop    %esi
  801df3:	5f                   	pop    %edi
  801df4:	5d                   	pop    %ebp
  801df5:	c3                   	ret    
  801df6:	66 90                	xchg   %ax,%ax
  801df8:	89 d8                	mov    %ebx,%eax
  801dfa:	f7 f7                	div    %edi
  801dfc:	31 ff                	xor    %edi,%edi
  801dfe:	89 fa                	mov    %edi,%edx
  801e00:	83 c4 1c             	add    $0x1c,%esp
  801e03:	5b                   	pop    %ebx
  801e04:	5e                   	pop    %esi
  801e05:	5f                   	pop    %edi
  801e06:	5d                   	pop    %ebp
  801e07:	c3                   	ret    
  801e08:	bd 20 00 00 00       	mov    $0x20,%ebp
  801e0d:	89 eb                	mov    %ebp,%ebx
  801e0f:	29 fb                	sub    %edi,%ebx
  801e11:	89 f9                	mov    %edi,%ecx
  801e13:	d3 e6                	shl    %cl,%esi
  801e15:	89 c5                	mov    %eax,%ebp
  801e17:	88 d9                	mov    %bl,%cl
  801e19:	d3 ed                	shr    %cl,%ebp
  801e1b:	89 e9                	mov    %ebp,%ecx
  801e1d:	09 f1                	or     %esi,%ecx
  801e1f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801e23:	89 f9                	mov    %edi,%ecx
  801e25:	d3 e0                	shl    %cl,%eax
  801e27:	89 c5                	mov    %eax,%ebp
  801e29:	89 d6                	mov    %edx,%esi
  801e2b:	88 d9                	mov    %bl,%cl
  801e2d:	d3 ee                	shr    %cl,%esi
  801e2f:	89 f9                	mov    %edi,%ecx
  801e31:	d3 e2                	shl    %cl,%edx
  801e33:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e37:	88 d9                	mov    %bl,%cl
  801e39:	d3 e8                	shr    %cl,%eax
  801e3b:	09 c2                	or     %eax,%edx
  801e3d:	89 d0                	mov    %edx,%eax
  801e3f:	89 f2                	mov    %esi,%edx
  801e41:	f7 74 24 0c          	divl   0xc(%esp)
  801e45:	89 d6                	mov    %edx,%esi
  801e47:	89 c3                	mov    %eax,%ebx
  801e49:	f7 e5                	mul    %ebp
  801e4b:	39 d6                	cmp    %edx,%esi
  801e4d:	72 19                	jb     801e68 <__udivdi3+0xfc>
  801e4f:	74 0b                	je     801e5c <__udivdi3+0xf0>
  801e51:	89 d8                	mov    %ebx,%eax
  801e53:	31 ff                	xor    %edi,%edi
  801e55:	e9 58 ff ff ff       	jmp    801db2 <__udivdi3+0x46>
  801e5a:	66 90                	xchg   %ax,%ax
  801e5c:	8b 54 24 08          	mov    0x8(%esp),%edx
  801e60:	89 f9                	mov    %edi,%ecx
  801e62:	d3 e2                	shl    %cl,%edx
  801e64:	39 c2                	cmp    %eax,%edx
  801e66:	73 e9                	jae    801e51 <__udivdi3+0xe5>
  801e68:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801e6b:	31 ff                	xor    %edi,%edi
  801e6d:	e9 40 ff ff ff       	jmp    801db2 <__udivdi3+0x46>
  801e72:	66 90                	xchg   %ax,%ax
  801e74:	31 c0                	xor    %eax,%eax
  801e76:	e9 37 ff ff ff       	jmp    801db2 <__udivdi3+0x46>
  801e7b:	90                   	nop

00801e7c <__umoddi3>:
  801e7c:	55                   	push   %ebp
  801e7d:	57                   	push   %edi
  801e7e:	56                   	push   %esi
  801e7f:	53                   	push   %ebx
  801e80:	83 ec 1c             	sub    $0x1c,%esp
  801e83:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801e87:	8b 74 24 34          	mov    0x34(%esp),%esi
  801e8b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801e8f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801e93:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801e97:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801e9b:	89 f3                	mov    %esi,%ebx
  801e9d:	89 fa                	mov    %edi,%edx
  801e9f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801ea3:	89 34 24             	mov    %esi,(%esp)
  801ea6:	85 c0                	test   %eax,%eax
  801ea8:	75 1a                	jne    801ec4 <__umoddi3+0x48>
  801eaa:	39 f7                	cmp    %esi,%edi
  801eac:	0f 86 a2 00 00 00    	jbe    801f54 <__umoddi3+0xd8>
  801eb2:	89 c8                	mov    %ecx,%eax
  801eb4:	89 f2                	mov    %esi,%edx
  801eb6:	f7 f7                	div    %edi
  801eb8:	89 d0                	mov    %edx,%eax
  801eba:	31 d2                	xor    %edx,%edx
  801ebc:	83 c4 1c             	add    $0x1c,%esp
  801ebf:	5b                   	pop    %ebx
  801ec0:	5e                   	pop    %esi
  801ec1:	5f                   	pop    %edi
  801ec2:	5d                   	pop    %ebp
  801ec3:	c3                   	ret    
  801ec4:	39 f0                	cmp    %esi,%eax
  801ec6:	0f 87 ac 00 00 00    	ja     801f78 <__umoddi3+0xfc>
  801ecc:	0f bd e8             	bsr    %eax,%ebp
  801ecf:	83 f5 1f             	xor    $0x1f,%ebp
  801ed2:	0f 84 ac 00 00 00    	je     801f84 <__umoddi3+0x108>
  801ed8:	bf 20 00 00 00       	mov    $0x20,%edi
  801edd:	29 ef                	sub    %ebp,%edi
  801edf:	89 fe                	mov    %edi,%esi
  801ee1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801ee5:	89 e9                	mov    %ebp,%ecx
  801ee7:	d3 e0                	shl    %cl,%eax
  801ee9:	89 d7                	mov    %edx,%edi
  801eeb:	89 f1                	mov    %esi,%ecx
  801eed:	d3 ef                	shr    %cl,%edi
  801eef:	09 c7                	or     %eax,%edi
  801ef1:	89 e9                	mov    %ebp,%ecx
  801ef3:	d3 e2                	shl    %cl,%edx
  801ef5:	89 14 24             	mov    %edx,(%esp)
  801ef8:	89 d8                	mov    %ebx,%eax
  801efa:	d3 e0                	shl    %cl,%eax
  801efc:	89 c2                	mov    %eax,%edx
  801efe:	8b 44 24 08          	mov    0x8(%esp),%eax
  801f02:	d3 e0                	shl    %cl,%eax
  801f04:	89 44 24 04          	mov    %eax,0x4(%esp)
  801f08:	8b 44 24 08          	mov    0x8(%esp),%eax
  801f0c:	89 f1                	mov    %esi,%ecx
  801f0e:	d3 e8                	shr    %cl,%eax
  801f10:	09 d0                	or     %edx,%eax
  801f12:	d3 eb                	shr    %cl,%ebx
  801f14:	89 da                	mov    %ebx,%edx
  801f16:	f7 f7                	div    %edi
  801f18:	89 d3                	mov    %edx,%ebx
  801f1a:	f7 24 24             	mull   (%esp)
  801f1d:	89 c6                	mov    %eax,%esi
  801f1f:	89 d1                	mov    %edx,%ecx
  801f21:	39 d3                	cmp    %edx,%ebx
  801f23:	0f 82 87 00 00 00    	jb     801fb0 <__umoddi3+0x134>
  801f29:	0f 84 91 00 00 00    	je     801fc0 <__umoddi3+0x144>
  801f2f:	8b 54 24 04          	mov    0x4(%esp),%edx
  801f33:	29 f2                	sub    %esi,%edx
  801f35:	19 cb                	sbb    %ecx,%ebx
  801f37:	89 d8                	mov    %ebx,%eax
  801f39:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801f3d:	d3 e0                	shl    %cl,%eax
  801f3f:	89 e9                	mov    %ebp,%ecx
  801f41:	d3 ea                	shr    %cl,%edx
  801f43:	09 d0                	or     %edx,%eax
  801f45:	89 e9                	mov    %ebp,%ecx
  801f47:	d3 eb                	shr    %cl,%ebx
  801f49:	89 da                	mov    %ebx,%edx
  801f4b:	83 c4 1c             	add    $0x1c,%esp
  801f4e:	5b                   	pop    %ebx
  801f4f:	5e                   	pop    %esi
  801f50:	5f                   	pop    %edi
  801f51:	5d                   	pop    %ebp
  801f52:	c3                   	ret    
  801f53:	90                   	nop
  801f54:	89 fd                	mov    %edi,%ebp
  801f56:	85 ff                	test   %edi,%edi
  801f58:	75 0b                	jne    801f65 <__umoddi3+0xe9>
  801f5a:	b8 01 00 00 00       	mov    $0x1,%eax
  801f5f:	31 d2                	xor    %edx,%edx
  801f61:	f7 f7                	div    %edi
  801f63:	89 c5                	mov    %eax,%ebp
  801f65:	89 f0                	mov    %esi,%eax
  801f67:	31 d2                	xor    %edx,%edx
  801f69:	f7 f5                	div    %ebp
  801f6b:	89 c8                	mov    %ecx,%eax
  801f6d:	f7 f5                	div    %ebp
  801f6f:	89 d0                	mov    %edx,%eax
  801f71:	e9 44 ff ff ff       	jmp    801eba <__umoddi3+0x3e>
  801f76:	66 90                	xchg   %ax,%ax
  801f78:	89 c8                	mov    %ecx,%eax
  801f7a:	89 f2                	mov    %esi,%edx
  801f7c:	83 c4 1c             	add    $0x1c,%esp
  801f7f:	5b                   	pop    %ebx
  801f80:	5e                   	pop    %esi
  801f81:	5f                   	pop    %edi
  801f82:	5d                   	pop    %ebp
  801f83:	c3                   	ret    
  801f84:	3b 04 24             	cmp    (%esp),%eax
  801f87:	72 06                	jb     801f8f <__umoddi3+0x113>
  801f89:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801f8d:	77 0f                	ja     801f9e <__umoddi3+0x122>
  801f8f:	89 f2                	mov    %esi,%edx
  801f91:	29 f9                	sub    %edi,%ecx
  801f93:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801f97:	89 14 24             	mov    %edx,(%esp)
  801f9a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801f9e:	8b 44 24 04          	mov    0x4(%esp),%eax
  801fa2:	8b 14 24             	mov    (%esp),%edx
  801fa5:	83 c4 1c             	add    $0x1c,%esp
  801fa8:	5b                   	pop    %ebx
  801fa9:	5e                   	pop    %esi
  801faa:	5f                   	pop    %edi
  801fab:	5d                   	pop    %ebp
  801fac:	c3                   	ret    
  801fad:	8d 76 00             	lea    0x0(%esi),%esi
  801fb0:	2b 04 24             	sub    (%esp),%eax
  801fb3:	19 fa                	sbb    %edi,%edx
  801fb5:	89 d1                	mov    %edx,%ecx
  801fb7:	89 c6                	mov    %eax,%esi
  801fb9:	e9 71 ff ff ff       	jmp    801f2f <__umoddi3+0xb3>
  801fbe:	66 90                	xchg   %ax,%ax
  801fc0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801fc4:	72 ea                	jb     801fb0 <__umoddi3+0x134>
  801fc6:	89 d9                	mov    %ebx,%ecx
  801fc8:	e9 62 ff ff ff       	jmp    801f2f <__umoddi3+0xb3>
