
obj/user/tst_sharing_2slave1:     file format elf32-i386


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
  800031:	e8 94 1a 00 00       	call   801aca <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <inRange>:

bool allocSpaceInBlockAlloc(int index, uint32 size, uint32 level, uint32 expectedVA);
int initial_block_allocations();

int inRange(int val, int min, int max)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
	return (val >= min && val <= max) ? 1 : 0;
  80003b:	8b 45 08             	mov    0x8(%ebp),%eax
  80003e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800041:	7c 0f                	jl     800052 <inRange+0x1a>
  800043:	8b 45 08             	mov    0x8(%ebp),%eax
  800046:	3b 45 10             	cmp    0x10(%ebp),%eax
  800049:	7f 07                	jg     800052 <inRange+0x1a>
  80004b:	b8 01 00 00 00       	mov    $0x1,%eax
  800050:	eb 05                	jmp    800057 <inRange+0x1f>
  800052:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800057:	5d                   	pop    %ebp
  800058:	c3                   	ret    

00800059 <allocSpaceInPageAlloc>:

bool allocSpaceInPageAlloc(int index, uint32 size, bool writeData, uint32 expectedNumOfTables)
{
  800059:	55                   	push   %ebp
  80005a:	89 e5                	mov    %esp,%ebp
  80005c:	53                   	push   %ebx
  80005d:	83 ec 34             	sub    $0x34,%esp
	int correct = 1;
  800060:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	int freeFrames = (int)sys_calculate_free_frames() ;
  800067:	e8 09 3c 00 00       	call   803c75 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 4c 3c 00 00       	call   803cc0 <sys_pf_calculate_allocated_pages>
  800074:	89 45 e8             	mov    %eax,-0x18(%ebp)
	char *byteArr;

	//Allocate the required size
	requestedSizes[index] = size ;
  800077:	8b 45 08             	mov    0x8(%ebp),%eax
  80007a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80007d:	89 14 85 60 61 80 00 	mov    %edx,0x806160(,%eax,4)
	uint32 expectedNumOfFrames = ROUNDUP(requestedSizes[index], PAGE_SIZE) / PAGE_SIZE ;
  800084:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  80008b:	8b 45 08             	mov    0x8(%ebp),%eax
  80008e:	8b 14 85 60 61 80 00 	mov    0x806160(,%eax,4),%edx
  800095:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800098:	01 d0                	add    %edx,%eax
  80009a:	48                   	dec    %eax
  80009b:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80009e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8000a1:	ba 00 00 00 00       	mov    $0x0,%edx
  8000a6:	f7 75 e4             	divl   -0x1c(%ebp)
  8000a9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8000ac:	29 d0                	sub    %edx,%eax
  8000ae:	c1 e8 0c             	shr    $0xc,%eax
  8000b1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	{
		ptr_allocations[index] = malloc(requestedSizes[index]);
  8000b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8000b7:	8b 04 85 60 61 80 00 	mov    0x806160(,%eax,4),%eax
  8000be:	83 ec 0c             	sub    $0xc,%esp
  8000c1:	50                   	push   %eax
  8000c2:	e8 eb 2e 00 00       	call   802fb2 <malloc>
  8000c7:	83 c4 10             	add    $0x10,%esp
  8000ca:	89 c2                	mov    %eax,%edx
  8000cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8000cf:	89 14 85 20 60 80 00 	mov    %edx,0x806020(,%eax,4)
	}

	//Check allocation in RAM & Page File
	expectedNumOfFrames = expectedNumOfTables ;
  8000d6:	8b 45 14             	mov    0x14(%ebp),%eax
  8000d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 actualNumOfFrames = freeFrames - sys_calculate_free_frames();
  8000dc:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8000df:	e8 91 3b 00 00       	call   803c75 <sys_calculate_free_frames>
  8000e4:	29 c3                	sub    %eax,%ebx
  8000e6:	89 d8                	mov    %ebx,%eax
  8000e8:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (!inRange(actualNumOfFrames, expectedNumOfFrames, expectedNumOfFrames + 2 /*Block Alloc: max of 1 page & 1 table*/))
  8000eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000ee:	83 c0 02             	add    $0x2,%eax
  8000f1:	89 c1                	mov    %eax,%ecx
  8000f3:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8000f6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8000f9:	83 ec 04             	sub    $0x4,%esp
  8000fc:	51                   	push   %ecx
  8000fd:	52                   	push   %edx
  8000fe:	50                   	push   %eax
  8000ff:	e8 34 ff ff ff       	call   800038 <inRange>
  800104:	83 c4 10             	add    $0x10,%esp
  800107:	85 c0                	test   %eax,%eax
  800109:	75 29                	jne    800134 <allocSpaceInPageAlloc+0xdb>
	{correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong allocation in alloc#%d: unexpected number of pages that are allocated in memory! Expected = [%d, %d], Actual = %d\n", index, expectedNumOfFrames, expectedNumOfFrames+2, actualNumOfFrames);}
  80010b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800112:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800115:	83 c0 02             	add    $0x2,%eax
  800118:	83 ec 08             	sub    $0x8,%esp
  80011b:	ff 75 dc             	pushl  -0x24(%ebp)
  80011e:	50                   	push   %eax
  80011f:	ff 75 f0             	pushl  -0x10(%ebp)
  800122:	ff 75 08             	pushl  0x8(%ebp)
  800125:	68 a0 4b 80 00       	push   $0x804ba0
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 10 1f 00 00       	call   802041 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 87 3b 00 00       	call   803cc0 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 1c 4c 80 00       	push   $0x804c1c
  800150:	6a 0c                	push   $0xc
  800152:	e8 ea 1e 00 00       	call   802041 <cprintf_colored>
  800157:	83 c4 10             	add    $0x10,%esp

	lastIndices[index] = (size)/sizeof(char) - 1;
  80015a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80015d:	48                   	dec    %eax
  80015e:	89 c2                	mov    %eax,%edx
  800160:	8b 45 08             	mov    0x8(%ebp),%eax
  800163:	89 14 85 c0 60 80 00 	mov    %edx,0x8060c0(,%eax,4)
	if (writeData)
  80016a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80016e:	0f 84 25 01 00 00    	je     800299 <allocSpaceInPageAlloc+0x240>
	{
		//Write in first & last pages
		freeFrames = sys_calculate_free_frames() ;
  800174:	e8 fc 3a 00 00       	call   803c75 <sys_calculate_free_frames>
  800179:	89 45 ec             	mov    %eax,-0x14(%ebp)
		byteArr = (char *) ptr_allocations[index];
  80017c:	8b 45 08             	mov    0x8(%ebp),%eax
  80017f:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800186:	89 45 d8             	mov    %eax,-0x28(%ebp)
		byteArr[0] = maxByte ;
  800189:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80018c:	c6 00 7f             	movb   $0x7f,(%eax)
		byteArr[lastIndices[index]] = maxByte ;
  80018f:	8b 45 08             	mov    0x8(%ebp),%eax
  800192:	8b 04 85 c0 60 80 00 	mov    0x8060c0(,%eax,4),%eax
  800199:	89 c2                	mov    %eax,%edx
  80019b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80019e:	01 d0                	add    %edx,%eax
  8001a0:	c6 00 7f             	movb   $0x7f,(%eax)

		//Check allocation in RAM & Page File
		expectedNumOfFrames = 1; /*table already created in malloc due to marking the allocated pages*/ ;
  8001a3:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		if(size > PAGE_SIZE)
  8001aa:	81 7d 0c 00 10 00 00 	cmpl   $0x1000,0xc(%ebp)
  8001b1:	76 03                	jbe    8001b6 <allocSpaceInPageAlloc+0x15d>
			expectedNumOfFrames++ ;
  8001b3:	ff 45 f0             	incl   -0x10(%ebp)

		actualNumOfFrames = (freeFrames - sys_calculate_free_frames()) ;
  8001b6:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8001b9:	e8 b7 3a 00 00       	call   803c75 <sys_calculate_free_frames>
  8001be:	29 c3                	sub    %eax,%ebx
  8001c0:	89 d8                	mov    %ebx,%eax
  8001c2:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (!inRange(actualNumOfFrames, expectedNumOfFrames, expectedNumOfFrames + 2 /*Block Alloc: max of 1 page & 1 table*/))
  8001c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8001c8:	83 c0 02             	add    $0x2,%eax
  8001cb:	89 c1                	mov    %eax,%ecx
  8001cd:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8001d0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8001d3:	83 ec 04             	sub    $0x4,%esp
  8001d6:	51                   	push   %ecx
  8001d7:	52                   	push   %edx
  8001d8:	50                   	push   %eax
  8001d9:	e8 5a fe ff ff       	call   800038 <inRange>
  8001de:	83 c4 10             	add    $0x10,%esp
  8001e1:	85 c0                	test   %eax,%eax
  8001e3:	75 22                	jne    800207 <allocSpaceInPageAlloc+0x1ae>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong fault handler in alloc#%d: pages are not loaded successfully into memory/WS. Expected diff in frames at least = %d, actual = %d\n", index, expectedNumOfFrames, actualNumOfFrames);}
  8001e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8001ec:	83 ec 0c             	sub    $0xc,%esp
  8001ef:	ff 75 dc             	pushl  -0x24(%ebp)
  8001f2:	ff 75 f0             	pushl  -0x10(%ebp)
  8001f5:	ff 75 08             	pushl  0x8(%ebp)
  8001f8:	68 94 4c 80 00       	push   $0x804c94
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 3d 1e 00 00       	call   802041 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 b4 3a 00 00       	call   803cc0 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 20 4d 80 00       	push   $0x804d20
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 10 1e 00 00       	call   802041 <cprintf_colored>
  800231:	83 c4 10             	add    $0x10,%esp

		//Check WS
		uint32 expectedVAs[2] = { ROUNDDOWN((uint32)(&(byteArr[0])), PAGE_SIZE), ROUNDDOWN((uint32)(&(byteArr[lastIndices[index]])), PAGE_SIZE)} ;
  800234:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800237:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  80023a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80023d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800242:	89 45 c8             	mov    %eax,-0x38(%ebp)
  800245:	8b 45 08             	mov    0x8(%ebp),%eax
  800248:	8b 04 85 c0 60 80 00 	mov    0x8060c0(,%eax,4),%eax
  80024f:	89 c2                	mov    %eax,%edx
  800251:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800254:	01 d0                	add    %edx,%eax
  800256:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800259:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80025c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800261:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if (sys_check_WS_list(expectedVAs, expectedNumOfFrames, 0, 2) != 1)
  800264:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800267:	6a 02                	push   $0x2
  800269:	6a 00                	push   $0x0
  80026b:	50                   	push   %eax
  80026c:	8d 45 c8             	lea    -0x38(%ebp),%eax
  80026f:	50                   	push   %eax
  800270:	e8 8b 3d 00 00       	call   804000 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 98 4d 80 00       	push   $0x804d98
  80028f:	6a 0c                	push   $0xc
  800291:	e8 ab 1d 00 00       	call   802041 <cprintf_colored>
  800296:	83 c4 10             	add    $0x10,%esp
	}
	return correct;
  800299:	8b 45 f4             	mov    -0xc(%ebp),%eax

}
  80029c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80029f:	c9                   	leave  
  8002a0:	c3                   	ret    

008002a1 <freeSpaceInPageAlloc>:

bool freeSpaceInPageAlloc(int index, bool isDataWritten)
{
  8002a1:	55                   	push   %ebp
  8002a2:	89 e5                	mov    %esp,%ebp
  8002a4:	83 ec 38             	sub    $0x38,%esp
	int correct = 1;
  8002a7:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	int freeFrames = (int)sys_calculate_free_frames() ;
  8002ae:	e8 c2 39 00 00       	call   803c75 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 05 3a 00 00       	call   803cc0 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 9d 2e 00 00       	call   80316e <free>
  8002d1:	83 c4 10             	add    $0x10,%esp
	}

	uint32 expectedNumOfFrames = 0;
  8002d4:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	if (isDataWritten)
  8002db:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8002df:	74 1b                	je     8002fc <freeSpaceInPageAlloc+0x5b>
	{
		expectedNumOfFrames = 1;
  8002e1:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		if(requestedSizes[index] > PAGE_SIZE)
  8002e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8002eb:	8b 04 85 60 61 80 00 	mov    0x806160(,%eax,4),%eax
  8002f2:	3d 00 10 00 00       	cmp    $0x1000,%eax
  8002f7:	76 03                	jbe    8002fc <freeSpaceInPageAlloc+0x5b>
			expectedNumOfFrames++ ;
  8002f9:	ff 45 f0             	incl   -0x10(%ebp)
	}
	//Check allocation in RAM & Page File
	if ((usedDiskPages - sys_pf_calculate_allocated_pages()) != 0)
  8002fc:	e8 bf 39 00 00       	call   803cc0 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 d0 4d 80 00       	push   $0x804dd0
  800318:	6a 0c                	push   $0xc
  80031a:	e8 22 1d 00 00       	call   802041 <cprintf_colored>
  80031f:	83 c4 10             	add    $0x10,%esp

//	int actualNumOfFrames = (sys_calculate_free_frames() - freeFrames) ;
//	if (!inRange(actualNumOfFrames, expectedNumOfFrames, expectedNumOfFrames + 2 /*max of: 1 page for KERN Block Alloc (WSelement) + 1 page for USER block alloc (private DS) */))
//	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 Wrong free in alloc#%d: WS pages in memory are not freed correctly. Actual: %d, Expected: [%d, %d]\n", index, actualNumOfFrames, expectedNumOfFrames, expectedNumOfFrames+2);}

	if (isDataWritten)
  800322:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800326:	0f 84 d5 00 00 00    	je     800401 <freeSpaceInPageAlloc+0x160>
	{
		char* byteArr = (char *) ptr_allocations[index];
  80032c:	8b 45 08             	mov    0x8(%ebp),%eax
  80032f:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800336:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 notExpectedVAs[2] = { ROUNDDOWN((uint32)(&(byteArr[0])), PAGE_SIZE), ROUNDDOWN((uint32)(&(byteArr[lastIndices[index]])), PAGE_SIZE)} ;
  800339:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80033c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80033f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800342:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800347:	89 45 c8             	mov    %eax,-0x38(%ebp)
  80034a:	8b 45 08             	mov    0x8(%ebp),%eax
  80034d:	8b 04 85 c0 60 80 00 	mov    0x8060c0(,%eax,4),%eax
  800354:	89 c2                	mov    %eax,%edx
  800356:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800359:	01 d0                	add    %edx,%eax
  80035b:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80035e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800361:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800366:	89 45 cc             	mov    %eax,-0x34(%ebp)
		//Check Permeissions
		for (int i = 0; i < 2; ++i)
  800369:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800370:	eb 54                	jmp    8003c6 <freeSpaceInPageAlloc+0x125>
		{
			uint32 va = notExpectedVAs[i];
  800372:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800375:	8b 44 85 c8          	mov    -0x38(%ebp,%eax,4),%eax
  800379:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			uint32 perm = vpt[VPN(va)] & 0xFFF;
  80037c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80037f:	c1 e8 0c             	shr    $0xc,%eax
  800382:	8b 04 85 00 00 40 ef 	mov    -0x10c00000(,%eax,4),%eax
  800389:	25 ff 0f 00 00       	and    $0xfff,%eax
  80038e:	89 45 d0             	mov    %eax,-0x30(%ebp)
			if ((perm & PERM_PRESENT) || (perm & PERM_UHPAGE))
  800391:	8b 45 d0             	mov    -0x30(%ebp),%eax
  800394:	83 e0 01             	and    $0x1,%eax
  800397:	85 c0                	test   %eax,%eax
  800399:	75 0c                	jne    8003a7 <freeSpaceInPageAlloc+0x106>
  80039b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80039e:	25 00 04 00 00       	and    $0x400,%eax
  8003a3:	85 c0                	test   %eax,%eax
  8003a5:	74 1c                	je     8003c3 <freeSpaceInPageAlloc+0x122>
			{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 Wrong free in alloc#%d: page is not removed from memory\n", index);}
  8003a7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ae:	83 ec 04             	sub    $0x4,%esp
  8003b1:	ff 75 08             	pushl  0x8(%ebp)
  8003b4:	68 1c 4e 80 00       	push   $0x804e1c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 81 1c 00 00       	call   802041 <cprintf_colored>
  8003c0:	83 c4 10             	add    $0x10,%esp
	if (isDataWritten)
	{
		char* byteArr = (char *) ptr_allocations[index];
		uint32 notExpectedVAs[2] = { ROUNDDOWN((uint32)(&(byteArr[0])), PAGE_SIZE), ROUNDDOWN((uint32)(&(byteArr[lastIndices[index]])), PAGE_SIZE)} ;
		//Check Permeissions
		for (int i = 0; i < 2; ++i)
  8003c3:	ff 45 ec             	incl   -0x14(%ebp)
  8003c6:	83 7d ec 01          	cmpl   $0x1,-0x14(%ebp)
  8003ca:	7e a6                	jle    800372 <freeSpaceInPageAlloc+0xd1>
			uint32 perm = vpt[VPN(va)] & 0xFFF;
			if ((perm & PERM_PRESENT) || (perm & PERM_UHPAGE))
			{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 Wrong free in alloc#%d: page is not removed from memory\n", index);}
		}
		//Check WS
		if (sys_check_WS_list(notExpectedVAs, expectedNumOfFrames, 0, 3) != 1)
  8003cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8003cf:	6a 03                	push   $0x3
  8003d1:	6a 00                	push   $0x0
  8003d3:	50                   	push   %eax
  8003d4:	8d 45 c8             	lea    -0x38(%ebp),%eax
  8003d7:	50                   	push   %eax
  8003d8:	e8 23 3c 00 00       	call   804000 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 58 4e 80 00       	push   $0x804e58
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 43 1c 00 00       	call   802041 <cprintf_colored>
  8003fe:	83 c4 10             	add    $0x10,%esp
	}
	return correct;
  800401:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800404:	c9                   	leave  
  800405:	c3                   	ret    

00800406 <initial_page_allocations>:

int initial_page_allocations()
{
  800406:	55                   	push   %ebp
  800407:	89 e5                	mov    %esp,%ebp
  800409:	57                   	push   %edi
  80040a:	53                   	push   %ebx
  80040b:	81 ec 50 01 00 00    	sub    $0x150,%esp
	 * INSTEAD OF "EQUAL" RULE SINCE IT'S POSSIBLE FOR SOME
	 * IMPLEMENTATIONS TO DYNAMICALLY ALLOCATE SPECIAL DATA
	 * STRUCTURE TO MANAGE THE PAGE ALLOCATOR.
	 *********************************************************/
	//0. Alloc initial Buddy to be used for any further small allocations
	cprintf_colored(TEXT_cyan,"%~\n	1.0 Alloc initial Buddy to be used for any further small allocations\n");
  800411:	83 ec 08             	sub    $0x8,%esp
  800414:	68 90 4e 80 00       	push   $0x804e90
  800419:	6a 03                	push   $0x3
  80041b:	e8 21 1c 00 00       	call   802041 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 85 2b 00 00       	call   802fb2 <malloc>
  80042d:	83 c4 10             	add    $0x10,%esp
  800430:	89 45 ec             	mov    %eax,-0x14(%ebp)
		*dummy = 1;
  800433:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800436:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
	}

	uint32 expectedVA = ACTUAL_PAGE_ALLOC_START + PAGE_SIZE;
  80043c:	c7 45 e8 00 10 00 80 	movl   $0x80001000,-0x18(%ebp)
	totalRequestedSize = PAGE_SIZE;
  800443:	c7 05 48 62 a4 00 00 	movl   $0x1000,0xa46248
  80044a:	10 00 00 

	//malloc some spaces
	int i, freeFrames, usedDiskPages, expectedNumOfTables ;
	uint32 size = 0;
  80044d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	char* ptr;
	int sums[20] = {0};
  800454:	8d 95 b4 fe ff ff    	lea    -0x14c(%ebp),%edx
  80045a:	b9 14 00 00 00       	mov    $0x14,%ecx
  80045f:	b8 00 00 00 00       	mov    $0x0,%eax
  800464:	89 d7                	mov    %edx,%edi
  800466:	f3 ab                	rep stos %eax,%es:(%edi)

	int eval = 0;
  800468:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool correct ;

	correct = 1;
  80046f:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	//Create some areas in PAGE allocators
	cprintf_colored(TEXT_cyan,"%~\n	1.1 Create some areas in PAGE allocators\n");
  800476:	83 ec 08             	sub    $0x8,%esp
  800479:	68 dc 4e 80 00       	push   $0x804edc
  80047e:	6a 03                	push   $0x3
  800480:	e8 bc 1b 00 00       	call   802041 <cprintf_colored>
  800485:	83 c4 10             	add    $0x10,%esp
	{
		//4 MB - 4 KB
		allocIndex = 0;
  800488:	c7 05 50 62 a4 00 00 	movl   $0x0,0xa46250
  80048f:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  800492:	c7 45 e0 00 10 00 00 	movl   $0x1000,-0x20(%ebp)
  800499:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80049c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80049f:	01 d0                	add    %edx,%eax
  8004a1:	48                   	dec    %eax
  8004a2:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8004a5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004a8:	ba 00 00 00 00       	mov    $0x0,%edx
  8004ad:	f7 75 e0             	divl   -0x20(%ebp)
  8004b0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004b3:	29 d0                	sub    %edx,%eax
  8004b5:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 4*Mega - 4*kilo; /*since 1 page for Buddy is already allocated at the begin of UHEAP*/
  8004b8:	c7 45 e4 00 f0 3f 00 	movl   $0x3ff000,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  8004bf:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  8004c6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8004c9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8004cc:	01 d0                	add    %edx,%eax
  8004ce:	48                   	dec    %eax
  8004cf:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  8004d2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8004d5:	ba 00 00 00 00       	mov    $0x0,%edx
  8004da:	f7 75 d8             	divl   -0x28(%ebp)
  8004dd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8004e0:	29 d0                	sub    %edx,%eax
  8004e2:	89 c2                	mov    %eax,%edx
  8004e4:	a1 48 62 a4 00       	mov    0xa46248,%eax
  8004e9:	01 d0                	add    %edx,%eax
  8004eb:	a3 48 62 a4 00       	mov    %eax,0xa46248
		expectedNumOfTables = 0;
  8004f0:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8004f7:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8004fa:	a1 50 62 a4 00       	mov    0xa46250,%eax
  8004ff:	52                   	push   %edx
  800500:	6a 01                	push   $0x1
  800502:	ff 75 e4             	pushl  -0x1c(%ebp)
  800505:	50                   	push   %eax
  800506:	e8 4e fb ff ff       	call   800059 <allocSpaceInPageAlloc>
  80050b:	83 c4 10             	add    $0x10,%esp
  80050e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800511:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800516:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  80051d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800520:	74 2f                	je     800551 <initial_page_allocations+0x14b>
  800522:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800529:	a1 50 62 a4 00       	mov    0xa46250,%eax
  80052e:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800535:	a1 50 62 a4 00       	mov    0xa46250,%eax
  80053a:	83 ec 0c             	sub    $0xc,%esp
  80053d:	52                   	push   %edx
  80053e:	ff 75 e8             	pushl  -0x18(%ebp)
  800541:	50                   	push   %eax
  800542:	68 0c 4f 80 00       	push   $0x804f0c
  800547:	6a 0c                	push   $0xc
  800549:	e8 f3 1a 00 00       	call   802041 <cprintf_colored>
  80054e:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  800551:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800555:	74 04                	je     80055b <initial_page_allocations+0x155>
  800557:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  80055b:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
//		cprintf("%~allocation#%d with size %x is DONE\n", allocIndex, size);

		//3 MB
		allocIndex = 1;
  800562:	c7 05 50 62 a4 00 01 	movl   $0x1,0xa46250
  800569:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  80056c:	c7 45 cc 00 10 00 00 	movl   $0x1000,-0x34(%ebp)
  800573:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800576:	8b 45 cc             	mov    -0x34(%ebp),%eax
  800579:	01 d0                	add    %edx,%eax
  80057b:	48                   	dec    %eax
  80057c:	89 45 c8             	mov    %eax,-0x38(%ebp)
  80057f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800582:	ba 00 00 00 00       	mov    $0x0,%edx
  800587:	f7 75 cc             	divl   -0x34(%ebp)
  80058a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80058d:	29 d0                	sub    %edx,%eax
  80058f:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 3*Mega - kilo;
  800592:	c7 45 e4 00 fc 2f 00 	movl   $0x2ffc00,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800599:	c7 45 c4 00 10 00 00 	movl   $0x1000,-0x3c(%ebp)
  8005a0:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8005a3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8005a6:	01 d0                	add    %edx,%eax
  8005a8:	48                   	dec    %eax
  8005a9:	89 45 c0             	mov    %eax,-0x40(%ebp)
  8005ac:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8005af:	ba 00 00 00 00       	mov    $0x0,%edx
  8005b4:	f7 75 c4             	divl   -0x3c(%ebp)
  8005b7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8005ba:	29 d0                	sub    %edx,%eax
  8005bc:	89 c2                	mov    %eax,%edx
  8005be:	a1 48 62 a4 00       	mov    0xa46248,%eax
  8005c3:	01 d0                	add    %edx,%eax
  8005c5:	a3 48 62 a4 00       	mov    %eax,0xa46248
		expectedNumOfTables = 0;
  8005ca:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8005d1:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8005d4:	a1 50 62 a4 00       	mov    0xa46250,%eax
  8005d9:	52                   	push   %edx
  8005da:	6a 01                	push   $0x1
  8005dc:	ff 75 e4             	pushl  -0x1c(%ebp)
  8005df:	50                   	push   %eax
  8005e0:	e8 74 fa ff ff       	call   800059 <allocSpaceInPageAlloc>
  8005e5:	83 c4 10             	add    $0x10,%esp
  8005e8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8005eb:	a1 50 62 a4 00       	mov    0xa46250,%eax
  8005f0:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8005f7:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8005fa:	74 2f                	je     80062b <initial_page_allocations+0x225>
  8005fc:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800603:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800608:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  80060f:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800614:	83 ec 0c             	sub    $0xc,%esp
  800617:	52                   	push   %edx
  800618:	ff 75 e8             	pushl  -0x18(%ebp)
  80061b:	50                   	push   %eax
  80061c:	68 0c 4f 80 00       	push   $0x804f0c
  800621:	6a 0c                	push   $0xc
  800623:	e8 19 1a 00 00       	call   802041 <cprintf_colored>
  800628:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  80062b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80062f:	74 04                	je     800635 <initial_page_allocations+0x22f>
  800631:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  800635:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
//		cprintf("%~allocation#%d with size %x is DONE\n", allocIndex, size);

		//2 MB
		allocIndex = 2;
  80063c:	c7 05 50 62 a4 00 02 	movl   $0x2,0xa46250
  800643:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  800646:	c7 45 bc 00 10 00 00 	movl   $0x1000,-0x44(%ebp)
  80064d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800650:	8b 45 bc             	mov    -0x44(%ebp),%eax
  800653:	01 d0                	add    %edx,%eax
  800655:	48                   	dec    %eax
  800656:	89 45 b8             	mov    %eax,-0x48(%ebp)
  800659:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80065c:	ba 00 00 00 00       	mov    $0x0,%edx
  800661:	f7 75 bc             	divl   -0x44(%ebp)
  800664:	8b 45 b8             	mov    -0x48(%ebp),%eax
  800667:	29 d0                	sub    %edx,%eax
  800669:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 2*Mega ;
  80066c:	c7 45 e4 00 00 20 00 	movl   $0x200000,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800673:	c7 45 b4 00 10 00 00 	movl   $0x1000,-0x4c(%ebp)
  80067a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80067d:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  800680:	01 d0                	add    %edx,%eax
  800682:	48                   	dec    %eax
  800683:	89 45 b0             	mov    %eax,-0x50(%ebp)
  800686:	8b 45 b0             	mov    -0x50(%ebp),%eax
  800689:	ba 00 00 00 00       	mov    $0x0,%edx
  80068e:	f7 75 b4             	divl   -0x4c(%ebp)
  800691:	8b 45 b0             	mov    -0x50(%ebp),%eax
  800694:	29 d0                	sub    %edx,%eax
  800696:	89 c2                	mov    %eax,%edx
  800698:	a1 48 62 a4 00       	mov    0xa46248,%eax
  80069d:	01 d0                	add    %edx,%eax
  80069f:	a3 48 62 a4 00       	mov    %eax,0xa46248
		expectedNumOfTables = 1;
  8006a4:	c7 45 d0 01 00 00 00 	movl   $0x1,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8006ab:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8006ae:	a1 50 62 a4 00       	mov    0xa46250,%eax
  8006b3:	52                   	push   %edx
  8006b4:	6a 01                	push   $0x1
  8006b6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8006b9:	50                   	push   %eax
  8006ba:	e8 9a f9 ff ff       	call   800059 <allocSpaceInPageAlloc>
  8006bf:	83 c4 10             	add    $0x10,%esp
  8006c2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8006c5:	a1 50 62 a4 00       	mov    0xa46250,%eax
  8006ca:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8006d1:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8006d4:	74 2f                	je     800705 <initial_page_allocations+0x2ff>
  8006d6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8006dd:	a1 50 62 a4 00       	mov    0xa46250,%eax
  8006e2:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  8006e9:	a1 50 62 a4 00       	mov    0xa46250,%eax
  8006ee:	83 ec 0c             	sub    $0xc,%esp
  8006f1:	52                   	push   %edx
  8006f2:	ff 75 e8             	pushl  -0x18(%ebp)
  8006f5:	50                   	push   %eax
  8006f6:	68 0c 4f 80 00       	push   $0x804f0c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 3f 19 00 00       	call   802041 <cprintf_colored>
  800702:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  800705:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800709:	74 04                	je     80070f <initial_page_allocations+0x309>
  80070b:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  80070f:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
//		cprintf("%~allocation#%d with size %x is DONE\n", allocIndex, size);

		//4 MB
		allocIndex = 3;
  800716:	c7 05 50 62 a4 00 03 	movl   $0x3,0xa46250
  80071d:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  800720:	c7 45 ac 00 10 00 00 	movl   $0x1000,-0x54(%ebp)
  800727:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80072a:	8b 45 ac             	mov    -0x54(%ebp),%eax
  80072d:	01 d0                	add    %edx,%eax
  80072f:	48                   	dec    %eax
  800730:	89 45 a8             	mov    %eax,-0x58(%ebp)
  800733:	8b 45 a8             	mov    -0x58(%ebp),%eax
  800736:	ba 00 00 00 00       	mov    $0x0,%edx
  80073b:	f7 75 ac             	divl   -0x54(%ebp)
  80073e:	8b 45 a8             	mov    -0x58(%ebp),%eax
  800741:	29 d0                	sub    %edx,%eax
  800743:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 4*Mega - kilo;
  800746:	c7 45 e4 00 fc 3f 00 	movl   $0x3ffc00,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  80074d:	c7 45 a4 00 10 00 00 	movl   $0x1000,-0x5c(%ebp)
  800754:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800757:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  80075a:	01 d0                	add    %edx,%eax
  80075c:	48                   	dec    %eax
  80075d:	89 45 a0             	mov    %eax,-0x60(%ebp)
  800760:	8b 45 a0             	mov    -0x60(%ebp),%eax
  800763:	ba 00 00 00 00       	mov    $0x0,%edx
  800768:	f7 75 a4             	divl   -0x5c(%ebp)
  80076b:	8b 45 a0             	mov    -0x60(%ebp),%eax
  80076e:	29 d0                	sub    %edx,%eax
  800770:	89 c2                	mov    %eax,%edx
  800772:	a1 48 62 a4 00       	mov    0xa46248,%eax
  800777:	01 d0                	add    %edx,%eax
  800779:	a3 48 62 a4 00       	mov    %eax,0xa46248
		expectedNumOfTables = 1;
  80077e:	c7 45 d0 01 00 00 00 	movl   $0x1,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800785:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800788:	a1 50 62 a4 00       	mov    0xa46250,%eax
  80078d:	52                   	push   %edx
  80078e:	6a 01                	push   $0x1
  800790:	ff 75 e4             	pushl  -0x1c(%ebp)
  800793:	50                   	push   %eax
  800794:	e8 c0 f8 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800799:	83 c4 10             	add    $0x10,%esp
  80079c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  80079f:	a1 50 62 a4 00       	mov    0xa46250,%eax
  8007a4:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8007ab:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8007ae:	74 2f                	je     8007df <initial_page_allocations+0x3d9>
  8007b0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8007b7:	a1 50 62 a4 00       	mov    0xa46250,%eax
  8007bc:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  8007c3:	a1 50 62 a4 00       	mov    0xa46250,%eax
  8007c8:	83 ec 0c             	sub    $0xc,%esp
  8007cb:	52                   	push   %edx
  8007cc:	ff 75 e8             	pushl  -0x18(%ebp)
  8007cf:	50                   	push   %eax
  8007d0:	68 0c 4f 80 00       	push   $0x804f0c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 65 18 00 00       	call   802041 <cprintf_colored>
  8007dc:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  8007df:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8007e3:	74 04                	je     8007e9 <initial_page_allocations+0x3e3>
  8007e5:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  8007e9:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
//		cprintf("%~allocation#%d with size %x is DONE\n", allocIndex, size);

		//1 MB
		allocIndex = 4;
  8007f0:	c7 05 50 62 a4 00 04 	movl   $0x4,0xa46250
  8007f7:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  8007fa:	c7 45 9c 00 10 00 00 	movl   $0x1000,-0x64(%ebp)
  800801:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800804:	8b 45 9c             	mov    -0x64(%ebp),%eax
  800807:	01 d0                	add    %edx,%eax
  800809:	48                   	dec    %eax
  80080a:	89 45 98             	mov    %eax,-0x68(%ebp)
  80080d:	8b 45 98             	mov    -0x68(%ebp),%eax
  800810:	ba 00 00 00 00       	mov    $0x0,%edx
  800815:	f7 75 9c             	divl   -0x64(%ebp)
  800818:	8b 45 98             	mov    -0x68(%ebp),%eax
  80081b:	29 d0                	sub    %edx,%eax
  80081d:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 1*Mega - 3*kilo;
  800820:	c7 45 e4 00 f4 0f 00 	movl   $0xff400,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800827:	c7 45 94 00 10 00 00 	movl   $0x1000,-0x6c(%ebp)
  80082e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800831:	8b 45 94             	mov    -0x6c(%ebp),%eax
  800834:	01 d0                	add    %edx,%eax
  800836:	48                   	dec    %eax
  800837:	89 45 90             	mov    %eax,-0x70(%ebp)
  80083a:	8b 45 90             	mov    -0x70(%ebp),%eax
  80083d:	ba 00 00 00 00       	mov    $0x0,%edx
  800842:	f7 75 94             	divl   -0x6c(%ebp)
  800845:	8b 45 90             	mov    -0x70(%ebp),%eax
  800848:	29 d0                	sub    %edx,%eax
  80084a:	89 c2                	mov    %eax,%edx
  80084c:	a1 48 62 a4 00       	mov    0xa46248,%eax
  800851:	01 d0                	add    %edx,%eax
  800853:	a3 48 62 a4 00       	mov    %eax,0xa46248
		expectedNumOfTables = 0;
  800858:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  80085f:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800862:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800867:	52                   	push   %edx
  800868:	6a 01                	push   $0x1
  80086a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80086d:	50                   	push   %eax
  80086e:	e8 e6 f7 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800873:	83 c4 10             	add    $0x10,%esp
  800876:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800879:	a1 50 62 a4 00       	mov    0xa46250,%eax
  80087e:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800885:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800888:	74 2f                	je     8008b9 <initial_page_allocations+0x4b3>
  80088a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800891:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800896:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  80089d:	a1 50 62 a4 00       	mov    0xa46250,%eax
  8008a2:	83 ec 0c             	sub    $0xc,%esp
  8008a5:	52                   	push   %edx
  8008a6:	ff 75 e8             	pushl  -0x18(%ebp)
  8008a9:	50                   	push   %eax
  8008aa:	68 0c 4f 80 00       	push   $0x804f0c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 8b 17 00 00       	call   802041 <cprintf_colored>
  8008b6:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  8008b9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8008bd:	74 04                	je     8008c3 <initial_page_allocations+0x4bd>
  8008bf:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  8008c3:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//1 MB
		allocIndex = 5;
  8008ca:	c7 05 50 62 a4 00 05 	movl   $0x5,0xa46250
  8008d1:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  8008d4:	c7 45 8c 00 10 00 00 	movl   $0x1000,-0x74(%ebp)
  8008db:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8008de:	8b 45 8c             	mov    -0x74(%ebp),%eax
  8008e1:	01 d0                	add    %edx,%eax
  8008e3:	48                   	dec    %eax
  8008e4:	89 45 88             	mov    %eax,-0x78(%ebp)
  8008e7:	8b 45 88             	mov    -0x78(%ebp),%eax
  8008ea:	ba 00 00 00 00       	mov    $0x0,%edx
  8008ef:	f7 75 8c             	divl   -0x74(%ebp)
  8008f2:	8b 45 88             	mov    -0x78(%ebp),%eax
  8008f5:	29 d0                	sub    %edx,%eax
  8008f7:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 1*Mega - 2*kilo;
  8008fa:	c7 45 e4 00 f8 0f 00 	movl   $0xff800,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800901:	c7 45 84 00 10 00 00 	movl   $0x1000,-0x7c(%ebp)
  800908:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80090b:	8b 45 84             	mov    -0x7c(%ebp),%eax
  80090e:	01 d0                	add    %edx,%eax
  800910:	48                   	dec    %eax
  800911:	89 45 80             	mov    %eax,-0x80(%ebp)
  800914:	8b 45 80             	mov    -0x80(%ebp),%eax
  800917:	ba 00 00 00 00       	mov    $0x0,%edx
  80091c:	f7 75 84             	divl   -0x7c(%ebp)
  80091f:	8b 45 80             	mov    -0x80(%ebp),%eax
  800922:	29 d0                	sub    %edx,%eax
  800924:	89 c2                	mov    %eax,%edx
  800926:	a1 48 62 a4 00       	mov    0xa46248,%eax
  80092b:	01 d0                	add    %edx,%eax
  80092d:	a3 48 62 a4 00       	mov    %eax,0xa46248
		expectedNumOfTables = 0;
  800932:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800939:	8b 55 d0             	mov    -0x30(%ebp),%edx
  80093c:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800941:	52                   	push   %edx
  800942:	6a 01                	push   $0x1
  800944:	ff 75 e4             	pushl  -0x1c(%ebp)
  800947:	50                   	push   %eax
  800948:	e8 0c f7 ff ff       	call   800059 <allocSpaceInPageAlloc>
  80094d:	83 c4 10             	add    $0x10,%esp
  800950:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800953:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800958:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  80095f:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800962:	74 2f                	je     800993 <initial_page_allocations+0x58d>
  800964:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80096b:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800970:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800977:	a1 50 62 a4 00       	mov    0xa46250,%eax
  80097c:	83 ec 0c             	sub    $0xc,%esp
  80097f:	52                   	push   %edx
  800980:	ff 75 e8             	pushl  -0x18(%ebp)
  800983:	50                   	push   %eax
  800984:	68 0c 4f 80 00       	push   $0x804f0c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 b1 16 00 00       	call   802041 <cprintf_colored>
  800990:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  800993:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800997:	74 04                	je     80099d <initial_page_allocations+0x597>
  800999:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  80099d:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//1 MB
		allocIndex = 6;
  8009a4:	c7 05 50 62 a4 00 06 	movl   $0x6,0xa46250
  8009ab:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  8009ae:	c7 85 7c ff ff ff 00 	movl   $0x1000,-0x84(%ebp)
  8009b5:	10 00 00 
  8009b8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8009bb:	8b 85 7c ff ff ff    	mov    -0x84(%ebp),%eax
  8009c1:	01 d0                	add    %edx,%eax
  8009c3:	48                   	dec    %eax
  8009c4:	89 85 78 ff ff ff    	mov    %eax,-0x88(%ebp)
  8009ca:	8b 85 78 ff ff ff    	mov    -0x88(%ebp),%eax
  8009d0:	ba 00 00 00 00       	mov    $0x0,%edx
  8009d5:	f7 b5 7c ff ff ff    	divl   -0x84(%ebp)
  8009db:	8b 85 78 ff ff ff    	mov    -0x88(%ebp),%eax
  8009e1:	29 d0                	sub    %edx,%eax
  8009e3:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 1*Mega - 1*kilo;
  8009e6:	c7 45 e4 00 fc 0f 00 	movl   $0xffc00,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  8009ed:	c7 85 74 ff ff ff 00 	movl   $0x1000,-0x8c(%ebp)
  8009f4:	10 00 00 
  8009f7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8009fa:	8b 85 74 ff ff ff    	mov    -0x8c(%ebp),%eax
  800a00:	01 d0                	add    %edx,%eax
  800a02:	48                   	dec    %eax
  800a03:	89 85 70 ff ff ff    	mov    %eax,-0x90(%ebp)
  800a09:	8b 85 70 ff ff ff    	mov    -0x90(%ebp),%eax
  800a0f:	ba 00 00 00 00       	mov    $0x0,%edx
  800a14:	f7 b5 74 ff ff ff    	divl   -0x8c(%ebp)
  800a1a:	8b 85 70 ff ff ff    	mov    -0x90(%ebp),%eax
  800a20:	29 d0                	sub    %edx,%eax
  800a22:	89 c2                	mov    %eax,%edx
  800a24:	a1 48 62 a4 00       	mov    0xa46248,%eax
  800a29:	01 d0                	add    %edx,%eax
  800a2b:	a3 48 62 a4 00       	mov    %eax,0xa46248
		expectedNumOfTables = 0;
  800a30:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800a37:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800a3a:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800a3f:	52                   	push   %edx
  800a40:	6a 01                	push   $0x1
  800a42:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a45:	50                   	push   %eax
  800a46:	e8 0e f6 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800a4b:	83 c4 10             	add    $0x10,%esp
  800a4e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800a51:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800a56:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800a5d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800a60:	74 2f                	je     800a91 <initial_page_allocations+0x68b>
  800a62:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a69:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800a6e:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800a75:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800a7a:	83 ec 0c             	sub    $0xc,%esp
  800a7d:	52                   	push   %edx
  800a7e:	ff 75 e8             	pushl  -0x18(%ebp)
  800a81:	50                   	push   %eax
  800a82:	68 0c 4f 80 00       	push   $0x804f0c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 b3 15 00 00       	call   802041 <cprintf_colored>
  800a8e:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  800a91:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800a95:	74 04                	je     800a9b <initial_page_allocations+0x695>
  800a97:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  800a9b:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//2 MB
		allocIndex = 7;
  800aa2:	c7 05 50 62 a4 00 07 	movl   $0x7,0xa46250
  800aa9:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  800aac:	c7 85 6c ff ff ff 00 	movl   $0x1000,-0x94(%ebp)
  800ab3:	10 00 00 
  800ab6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800ab9:	8b 85 6c ff ff ff    	mov    -0x94(%ebp),%eax
  800abf:	01 d0                	add    %edx,%eax
  800ac1:	48                   	dec    %eax
  800ac2:	89 85 68 ff ff ff    	mov    %eax,-0x98(%ebp)
  800ac8:	8b 85 68 ff ff ff    	mov    -0x98(%ebp),%eax
  800ace:	ba 00 00 00 00       	mov    $0x0,%edx
  800ad3:	f7 b5 6c ff ff ff    	divl   -0x94(%ebp)
  800ad9:	8b 85 68 ff ff ff    	mov    -0x98(%ebp),%eax
  800adf:	29 d0                	sub    %edx,%eax
  800ae1:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 2*Mega ;
  800ae4:	c7 45 e4 00 00 20 00 	movl   $0x200000,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800aeb:	c7 85 64 ff ff ff 00 	movl   $0x1000,-0x9c(%ebp)
  800af2:	10 00 00 
  800af5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800af8:	8b 85 64 ff ff ff    	mov    -0x9c(%ebp),%eax
  800afe:	01 d0                	add    %edx,%eax
  800b00:	48                   	dec    %eax
  800b01:	89 85 60 ff ff ff    	mov    %eax,-0xa0(%ebp)
  800b07:	8b 85 60 ff ff ff    	mov    -0xa0(%ebp),%eax
  800b0d:	ba 00 00 00 00       	mov    $0x0,%edx
  800b12:	f7 b5 64 ff ff ff    	divl   -0x9c(%ebp)
  800b18:	8b 85 60 ff ff ff    	mov    -0xa0(%ebp),%eax
  800b1e:	29 d0                	sub    %edx,%eax
  800b20:	89 c2                	mov    %eax,%edx
  800b22:	a1 48 62 a4 00       	mov    0xa46248,%eax
  800b27:	01 d0                	add    %edx,%eax
  800b29:	a3 48 62 a4 00       	mov    %eax,0xa46248
		expectedNumOfTables = 0;
  800b2e:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800b35:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800b38:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800b3d:	52                   	push   %edx
  800b3e:	6a 01                	push   $0x1
  800b40:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b43:	50                   	push   %eax
  800b44:	e8 10 f5 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800b49:	83 c4 10             	add    $0x10,%esp
  800b4c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800b4f:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800b54:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800b5b:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800b5e:	74 2f                	je     800b8f <initial_page_allocations+0x789>
  800b60:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800b67:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800b6c:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800b73:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800b78:	83 ec 0c             	sub    $0xc,%esp
  800b7b:	52                   	push   %edx
  800b7c:	ff 75 e8             	pushl  -0x18(%ebp)
  800b7f:	50                   	push   %eax
  800b80:	68 0c 4f 80 00       	push   $0x804f0c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 b5 14 00 00       	call   802041 <cprintf_colored>
  800b8c:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  800b8f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800b93:	74 04                	je     800b99 <initial_page_allocations+0x793>
  800b95:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  800b99:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//2 MB
		allocIndex = 8;
  800ba0:	c7 05 50 62 a4 00 08 	movl   $0x8,0xa46250
  800ba7:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  800baa:	c7 85 5c ff ff ff 00 	movl   $0x1000,-0xa4(%ebp)
  800bb1:	10 00 00 
  800bb4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800bb7:	8b 85 5c ff ff ff    	mov    -0xa4(%ebp),%eax
  800bbd:	01 d0                	add    %edx,%eax
  800bbf:	48                   	dec    %eax
  800bc0:	89 85 58 ff ff ff    	mov    %eax,-0xa8(%ebp)
  800bc6:	8b 85 58 ff ff ff    	mov    -0xa8(%ebp),%eax
  800bcc:	ba 00 00 00 00       	mov    $0x0,%edx
  800bd1:	f7 b5 5c ff ff ff    	divl   -0xa4(%ebp)
  800bd7:	8b 85 58 ff ff ff    	mov    -0xa8(%ebp),%eax
  800bdd:	29 d0                	sub    %edx,%eax
  800bdf:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 2*Mega ;
  800be2:	c7 45 e4 00 00 20 00 	movl   $0x200000,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800be9:	c7 85 54 ff ff ff 00 	movl   $0x1000,-0xac(%ebp)
  800bf0:	10 00 00 
  800bf3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800bf6:	8b 85 54 ff ff ff    	mov    -0xac(%ebp),%eax
  800bfc:	01 d0                	add    %edx,%eax
  800bfe:	48                   	dec    %eax
  800bff:	89 85 50 ff ff ff    	mov    %eax,-0xb0(%ebp)
  800c05:	8b 85 50 ff ff ff    	mov    -0xb0(%ebp),%eax
  800c0b:	ba 00 00 00 00       	mov    $0x0,%edx
  800c10:	f7 b5 54 ff ff ff    	divl   -0xac(%ebp)
  800c16:	8b 85 50 ff ff ff    	mov    -0xb0(%ebp),%eax
  800c1c:	29 d0                	sub    %edx,%eax
  800c1e:	89 c2                	mov    %eax,%edx
  800c20:	a1 48 62 a4 00       	mov    0xa46248,%eax
  800c25:	01 d0                	add    %edx,%eax
  800c27:	a3 48 62 a4 00       	mov    %eax,0xa46248
		expectedNumOfTables = 0;
  800c2c:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800c33:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800c36:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800c3b:	52                   	push   %edx
  800c3c:	6a 01                	push   $0x1
  800c3e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c41:	50                   	push   %eax
  800c42:	e8 12 f4 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800c47:	83 c4 10             	add    $0x10,%esp
  800c4a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800c4d:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800c52:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800c59:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800c5c:	74 2f                	je     800c8d <initial_page_allocations+0x887>
  800c5e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800c65:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800c6a:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800c71:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800c76:	83 ec 0c             	sub    $0xc,%esp
  800c79:	52                   	push   %edx
  800c7a:	ff 75 e8             	pushl  -0x18(%ebp)
  800c7d:	50                   	push   %eax
  800c7e:	68 0c 4f 80 00       	push   $0x804f0c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 b7 13 00 00       	call   802041 <cprintf_colored>
  800c8a:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  800c8d:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c91:	74 04                	je     800c97 <initial_page_allocations+0x891>
  800c93:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  800c97:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//ALLOCATIONS OF KILO BYTES
		{
			//3 KB
			allocIndex = 9;
  800c9e:	c7 05 50 62 a4 00 09 	movl   $0x9,0xa46250
  800ca5:	00 00 00 
			expectedVA += ROUNDUP(size, PAGE_SIZE);
  800ca8:	c7 85 4c ff ff ff 00 	movl   $0x1000,-0xb4(%ebp)
  800caf:	10 00 00 
  800cb2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800cb5:	8b 85 4c ff ff ff    	mov    -0xb4(%ebp),%eax
  800cbb:	01 d0                	add    %edx,%eax
  800cbd:	48                   	dec    %eax
  800cbe:	89 85 48 ff ff ff    	mov    %eax,-0xb8(%ebp)
  800cc4:	8b 85 48 ff ff ff    	mov    -0xb8(%ebp),%eax
  800cca:	ba 00 00 00 00       	mov    $0x0,%edx
  800ccf:	f7 b5 4c ff ff ff    	divl   -0xb4(%ebp)
  800cd5:	8b 85 48 ff ff ff    	mov    -0xb8(%ebp),%eax
  800cdb:	29 d0                	sub    %edx,%eax
  800cdd:	01 45 e8             	add    %eax,-0x18(%ebp)
			size = 3*kilo ;
  800ce0:	c7 45 e4 00 0c 00 00 	movl   $0xc00,-0x1c(%ebp)
			totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800ce7:	c7 85 44 ff ff ff 00 	movl   $0x1000,-0xbc(%ebp)
  800cee:	10 00 00 
  800cf1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800cf4:	8b 85 44 ff ff ff    	mov    -0xbc(%ebp),%eax
  800cfa:	01 d0                	add    %edx,%eax
  800cfc:	48                   	dec    %eax
  800cfd:	89 85 40 ff ff ff    	mov    %eax,-0xc0(%ebp)
  800d03:	8b 85 40 ff ff ff    	mov    -0xc0(%ebp),%eax
  800d09:	ba 00 00 00 00       	mov    $0x0,%edx
  800d0e:	f7 b5 44 ff ff ff    	divl   -0xbc(%ebp)
  800d14:	8b 85 40 ff ff ff    	mov    -0xc0(%ebp),%eax
  800d1a:	29 d0                	sub    %edx,%eax
  800d1c:	89 c2                	mov    %eax,%edx
  800d1e:	a1 48 62 a4 00       	mov    0xa46248,%eax
  800d23:	01 d0                	add    %edx,%eax
  800d25:	a3 48 62 a4 00       	mov    %eax,0xa46248
			expectedNumOfTables = 0;
  800d2a:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800d31:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800d34:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800d39:	52                   	push   %edx
  800d3a:	6a 01                	push   $0x1
  800d3c:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d3f:	50                   	push   %eax
  800d40:	e8 14 f3 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800d45:	83 c4 10             	add    $0x10,%esp
  800d48:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800d4b:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800d50:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800d57:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800d5a:	74 2f                	je     800d8b <initial_page_allocations+0x985>
  800d5c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800d63:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800d68:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800d6f:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800d74:	83 ec 0c             	sub    $0xc,%esp
  800d77:	52                   	push   %edx
  800d78:	ff 75 e8             	pushl  -0x18(%ebp)
  800d7b:	50                   	push   %eax
  800d7c:	68 0c 4f 80 00       	push   $0x804f0c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 b9 12 00 00       	call   802041 <cprintf_colored>
  800d88:	83 c4 20             	add    $0x20,%esp

			//5 KB
			allocIndex = 10;
  800d8b:	c7 05 50 62 a4 00 0a 	movl   $0xa,0xa46250
  800d92:	00 00 00 
			expectedVA += ROUNDUP(size, PAGE_SIZE);
  800d95:	c7 85 3c ff ff ff 00 	movl   $0x1000,-0xc4(%ebp)
  800d9c:	10 00 00 
  800d9f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800da2:	8b 85 3c ff ff ff    	mov    -0xc4(%ebp),%eax
  800da8:	01 d0                	add    %edx,%eax
  800daa:	48                   	dec    %eax
  800dab:	89 85 38 ff ff ff    	mov    %eax,-0xc8(%ebp)
  800db1:	8b 85 38 ff ff ff    	mov    -0xc8(%ebp),%eax
  800db7:	ba 00 00 00 00       	mov    $0x0,%edx
  800dbc:	f7 b5 3c ff ff ff    	divl   -0xc4(%ebp)
  800dc2:	8b 85 38 ff ff ff    	mov    -0xc8(%ebp),%eax
  800dc8:	29 d0                	sub    %edx,%eax
  800dca:	01 45 e8             	add    %eax,-0x18(%ebp)
			size = 5*kilo ;
  800dcd:	c7 45 e4 00 14 00 00 	movl   $0x1400,-0x1c(%ebp)
			totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800dd4:	c7 85 34 ff ff ff 00 	movl   $0x1000,-0xcc(%ebp)
  800ddb:	10 00 00 
  800dde:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800de1:	8b 85 34 ff ff ff    	mov    -0xcc(%ebp),%eax
  800de7:	01 d0                	add    %edx,%eax
  800de9:	48                   	dec    %eax
  800dea:	89 85 30 ff ff ff    	mov    %eax,-0xd0(%ebp)
  800df0:	8b 85 30 ff ff ff    	mov    -0xd0(%ebp),%eax
  800df6:	ba 00 00 00 00       	mov    $0x0,%edx
  800dfb:	f7 b5 34 ff ff ff    	divl   -0xcc(%ebp)
  800e01:	8b 85 30 ff ff ff    	mov    -0xd0(%ebp),%eax
  800e07:	29 d0                	sub    %edx,%eax
  800e09:	89 c2                	mov    %eax,%edx
  800e0b:	a1 48 62 a4 00       	mov    0xa46248,%eax
  800e10:	01 d0                	add    %edx,%eax
  800e12:	a3 48 62 a4 00       	mov    %eax,0xa46248
			expectedNumOfTables = 0;
  800e17:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800e1e:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800e21:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800e26:	52                   	push   %edx
  800e27:	6a 01                	push   $0x1
  800e29:	ff 75 e4             	pushl  -0x1c(%ebp)
  800e2c:	50                   	push   %eax
  800e2d:	e8 27 f2 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800e32:	83 c4 10             	add    $0x10,%esp
  800e35:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800e38:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800e3d:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800e44:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800e47:	74 2f                	je     800e78 <initial_page_allocations+0xa72>
  800e49:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800e50:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800e55:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800e5c:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800e61:	83 ec 0c             	sub    $0xc,%esp
  800e64:	52                   	push   %edx
  800e65:	ff 75 e8             	pushl  -0x18(%ebp)
  800e68:	50                   	push   %eax
  800e69:	68 0c 4f 80 00       	push   $0x804f0c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 cc 11 00 00       	call   802041 <cprintf_colored>
  800e75:	83 c4 20             	add    $0x20,%esp

			//3 KB
			allocIndex = 11;
  800e78:	c7 05 50 62 a4 00 0b 	movl   $0xb,0xa46250
  800e7f:	00 00 00 
			expectedVA += ROUNDUP(size, PAGE_SIZE);
  800e82:	c7 85 2c ff ff ff 00 	movl   $0x1000,-0xd4(%ebp)
  800e89:	10 00 00 
  800e8c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800e8f:	8b 85 2c ff ff ff    	mov    -0xd4(%ebp),%eax
  800e95:	01 d0                	add    %edx,%eax
  800e97:	48                   	dec    %eax
  800e98:	89 85 28 ff ff ff    	mov    %eax,-0xd8(%ebp)
  800e9e:	8b 85 28 ff ff ff    	mov    -0xd8(%ebp),%eax
  800ea4:	ba 00 00 00 00       	mov    $0x0,%edx
  800ea9:	f7 b5 2c ff ff ff    	divl   -0xd4(%ebp)
  800eaf:	8b 85 28 ff ff ff    	mov    -0xd8(%ebp),%eax
  800eb5:	29 d0                	sub    %edx,%eax
  800eb7:	01 45 e8             	add    %eax,-0x18(%ebp)
			size = 3*kilo ;
  800eba:	c7 45 e4 00 0c 00 00 	movl   $0xc00,-0x1c(%ebp)
			totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800ec1:	c7 85 24 ff ff ff 00 	movl   $0x1000,-0xdc(%ebp)
  800ec8:	10 00 00 
  800ecb:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800ece:	8b 85 24 ff ff ff    	mov    -0xdc(%ebp),%eax
  800ed4:	01 d0                	add    %edx,%eax
  800ed6:	48                   	dec    %eax
  800ed7:	89 85 20 ff ff ff    	mov    %eax,-0xe0(%ebp)
  800edd:	8b 85 20 ff ff ff    	mov    -0xe0(%ebp),%eax
  800ee3:	ba 00 00 00 00       	mov    $0x0,%edx
  800ee8:	f7 b5 24 ff ff ff    	divl   -0xdc(%ebp)
  800eee:	8b 85 20 ff ff ff    	mov    -0xe0(%ebp),%eax
  800ef4:	29 d0                	sub    %edx,%eax
  800ef6:	89 c2                	mov    %eax,%edx
  800ef8:	a1 48 62 a4 00       	mov    0xa46248,%eax
  800efd:	01 d0                	add    %edx,%eax
  800eff:	a3 48 62 a4 00       	mov    %eax,0xa46248
			expectedNumOfTables = 0;
  800f04:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800f0b:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800f0e:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800f13:	52                   	push   %edx
  800f14:	6a 01                	push   $0x1
  800f16:	ff 75 e4             	pushl  -0x1c(%ebp)
  800f19:	50                   	push   %eax
  800f1a:	e8 3a f1 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800f1f:	83 c4 10             	add    $0x10,%esp
  800f22:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800f25:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800f2a:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800f31:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800f34:	74 2f                	je     800f65 <initial_page_allocations+0xb5f>
  800f36:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800f3d:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800f42:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800f49:	a1 50 62 a4 00       	mov    0xa46250,%eax
  800f4e:	83 ec 0c             	sub    $0xc,%esp
  800f51:	52                   	push   %edx
  800f52:	ff 75 e8             	pushl  -0x18(%ebp)
  800f55:	50                   	push   %eax
  800f56:	68 0c 4f 80 00       	push   $0x804f0c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 df 10 00 00       	call   802041 <cprintf_colored>
  800f62:	83 c4 20             	add    $0x20,%esp

			//9 KB
			allocIndex = 12;
  800f65:	c7 05 50 62 a4 00 0c 	movl   $0xc,0xa46250
  800f6c:	00 00 00 
			expectedVA += ROUNDUP(size, PAGE_SIZE);
  800f6f:	c7 85 1c ff ff ff 00 	movl   $0x1000,-0xe4(%ebp)
  800f76:	10 00 00 
  800f79:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800f7c:	8b 85 1c ff ff ff    	mov    -0xe4(%ebp),%eax
  800f82:	01 d0                	add    %edx,%eax
  800f84:	48                   	dec    %eax
  800f85:	89 85 18 ff ff ff    	mov    %eax,-0xe8(%ebp)
  800f8b:	8b 85 18 ff ff ff    	mov    -0xe8(%ebp),%eax
  800f91:	ba 00 00 00 00       	mov    $0x0,%edx
  800f96:	f7 b5 1c ff ff ff    	divl   -0xe4(%ebp)
  800f9c:	8b 85 18 ff ff ff    	mov    -0xe8(%ebp),%eax
  800fa2:	29 d0                	sub    %edx,%eax
  800fa4:	01 45 e8             	add    %eax,-0x18(%ebp)
			size = 9*kilo ;
  800fa7:	c7 45 e4 00 24 00 00 	movl   $0x2400,-0x1c(%ebp)
			totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800fae:	c7 85 14 ff ff ff 00 	movl   $0x1000,-0xec(%ebp)
  800fb5:	10 00 00 
  800fb8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800fbb:	8b 85 14 ff ff ff    	mov    -0xec(%ebp),%eax
  800fc1:	01 d0                	add    %edx,%eax
  800fc3:	48                   	dec    %eax
  800fc4:	89 85 10 ff ff ff    	mov    %eax,-0xf0(%ebp)
  800fca:	8b 85 10 ff ff ff    	mov    -0xf0(%ebp),%eax
  800fd0:	ba 00 00 00 00       	mov    $0x0,%edx
  800fd5:	f7 b5 14 ff ff ff    	divl   -0xec(%ebp)
  800fdb:	8b 85 10 ff ff ff    	mov    -0xf0(%ebp),%eax
  800fe1:	29 d0                	sub    %edx,%eax
  800fe3:	89 c2                	mov    %eax,%edx
  800fe5:	a1 48 62 a4 00       	mov    0xa46248,%eax
  800fea:	01 d0                	add    %edx,%eax
  800fec:	a3 48 62 a4 00       	mov    %eax,0xa46248
			expectedNumOfTables = 0;
  800ff1:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800ff8:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800ffb:	a1 50 62 a4 00       	mov    0xa46250,%eax
  801000:	52                   	push   %edx
  801001:	6a 01                	push   $0x1
  801003:	ff 75 e4             	pushl  -0x1c(%ebp)
  801006:	50                   	push   %eax
  801007:	e8 4d f0 ff ff       	call   800059 <allocSpaceInPageAlloc>
  80100c:	83 c4 10             	add    $0x10,%esp
  80100f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801012:	a1 50 62 a4 00       	mov    0xa46250,%eax
  801017:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  80101e:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  801021:	74 2f                	je     801052 <initial_page_allocations+0xc4c>
  801023:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80102a:	a1 50 62 a4 00       	mov    0xa46250,%eax
  80102f:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  801036:	a1 50 62 a4 00       	mov    0xa46250,%eax
  80103b:	83 ec 0c             	sub    $0xc,%esp
  80103e:	52                   	push   %edx
  80103f:	ff 75 e8             	pushl  -0x18(%ebp)
  801042:	50                   	push   %eax
  801043:	68 0c 4f 80 00       	push   $0x804f0c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 f2 0f 00 00       	call   802041 <cprintf_colored>
  80104f:	83 c4 20             	add    $0x20,%esp
		}
		if (correct) eval += 15;
  801052:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801056:	74 04                	je     80105c <initial_page_allocations+0xc56>
  801058:	83 45 f4 0f          	addl   $0xf,-0xc(%ebp)
		correct = 1;
  80105c:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	}
	//Insufficient space
	cprintf_colored(TEXT_cyan,"%~\n	1.2 Insufficient Space\n");
  801063:	83 ec 08             	sub    $0x8,%esp
  801066:	68 5e 4f 80 00       	push   $0x804f5e
  80106b:	6a 03                	push   $0x3
  80106d:	e8 cf 0f 00 00       	call   802041 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 62 a4 00 0d 	movl   $0xd,0xa46250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 ea 2b 00 00       	call   803c75 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 2a 2c 00 00       	call   803cc0 <sys_pf_calculate_allocated_pages>
  801096:	89 85 08 ff ff ff    	mov    %eax,-0xf8(%ebp)
		uint32 restOfUHeap = (USER_HEAP_MAX - ACTUAL_PAGE_ALLOC_START) - (totalRequestedSize) ;
  80109c:	a1 48 62 a4 00       	mov    0xa46248,%eax
  8010a1:	ba 00 00 00 20       	mov    $0x20000000,%edx
  8010a6:	29 c2                	sub    %eax,%edx
  8010a8:	89 d0                	mov    %edx,%eax
  8010aa:	89 85 04 ff ff ff    	mov    %eax,-0xfc(%ebp)
		ptr_allocations[allocIndex] = malloc(restOfUHeap+1);
  8010b0:	8b 1d 50 62 a4 00    	mov    0xa46250,%ebx
  8010b6:	8b 85 04 ff ff ff    	mov    -0xfc(%ebp),%eax
  8010bc:	40                   	inc    %eax
  8010bd:	83 ec 0c             	sub    $0xc,%esp
  8010c0:	50                   	push   %eax
  8010c1:	e8 ec 1e 00 00       	call   802fb2 <malloc>
  8010c6:	83 c4 10             	add    $0x10,%esp
  8010c9:	89 04 9d 20 60 80 00 	mov    %eax,0x806020(,%ebx,4)
		if (ptr_allocations[allocIndex] != NULL) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.1 Allocating insufficient space: should return NULL\n", allocIndex); }
  8010d0:	a1 50 62 a4 00       	mov    0xa46250,%eax
  8010d5:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8010dc:	85 c0                	test   %eax,%eax
  8010de:	74 1f                	je     8010ff <initial_page_allocations+0xcf9>
  8010e0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8010e7:	a1 50 62 a4 00       	mov    0xa46250,%eax
  8010ec:	83 ec 04             	sub    $0x4,%esp
  8010ef:	50                   	push   %eax
  8010f0:	68 7c 4f 80 00       	push   $0x804f7c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 45 0f 00 00       	call   802041 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 bc 2b 00 00       	call   803cc0 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 62 a4 00       	mov    0xa46250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 b8 4f 80 00       	push   $0x804fb8
  801121:	6a 0c                	push   $0xc
  801123:	e8 19 0f 00 00       	call   802041 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 45 2b 00 00       	call   803c75 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 62 a4 00       	mov    0xa46250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 28 50 80 00       	push   $0x805028
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 ed 0e 00 00       	call   802041 <cprintf_colored>
  801154:	83 c4 10             	add    $0x10,%esp
	}
	if (correct)	eval+=10 ;
  801157:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80115b:	74 04                	je     801161 <initial_page_allocations+0xd5b>
  80115d:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)

	return eval;
  801161:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801164:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801167:	5b                   	pop    %ebx
  801168:	5f                   	pop    %edi
  801169:	5d                   	pop    %ebp
  80116a:	c3                   	ret    

0080116b <allocSpaceInBlockAlloc>:
int numOfAllocBlocksPerSize[numOfLevels] = {0};
int numOfAllocPages = 0;
int numOfAllocBlocks = 0;

bool allocSpaceInBlockAlloc(int index, uint32 size, uint32 level, uint32 expectedVA)
{
  80116b:	55                   	push   %ebp
  80116c:	89 e5                	mov    %esp,%ebp
  80116e:	83 ec 28             	sub    $0x28,%esp
	int is_correct = 1;
  801171:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

	void *va ;
	//allocate a new block with the curSize
	{
		va = malloc(size);
  801178:	83 ec 0c             	sub    $0xc,%esp
  80117b:	ff 75 0c             	pushl  0xc(%ebp)
  80117e:	e8 2f 1e 00 00       	call   802fb2 <malloc>
  801183:	83 c4 10             	add    $0x10,%esp
  801186:	89 45 ec             	mov    %eax,-0x14(%ebp)
		startBlockVAs[index] = va;
  801189:	8b 45 08             	mov    0x8(%ebp),%eax
  80118c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80118f:	89 14 85 00 62 80 00 	mov    %edx,0x806200(,%eax,4)
		levelOfEachAllocBlock[index] = level;
  801196:	8b 45 10             	mov    0x10(%ebp),%eax
  801199:	88 c2                	mov    %al,%dl
  80119b:	8b 45 08             	mov    0x8(%ebp),%eax
  80119e:	05 00 62 90 00       	add    $0x906200,%eax
  8011a3:	88 10                	mov    %dl,(%eax)
	}

	//fill the entire block
	for (int i = 0; i < size/2; ++i)
  8011a5:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8011ac:	eb 1a                	jmp    8011c8 <allocSpaceInBlockAlloc+0x5d>
	{
		startBlockVAs[index][i] = index;
  8011ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b1:	8b 14 85 00 62 80 00 	mov    0x806200(,%eax,4),%edx
  8011b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011bb:	01 c0                	add    %eax,%eax
  8011bd:	01 c2                	add    %eax,%edx
  8011bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c2:	66 89 02             	mov    %ax,(%edx)
		startBlockVAs[index] = va;
		levelOfEachAllocBlock[index] = level;
	}

	//fill the entire block
	for (int i = 0; i < size/2; ++i)
  8011c5:	ff 45 f0             	incl   -0x10(%ebp)
  8011c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011cb:	d1 e8                	shr    %eax
  8011cd:	89 c2                	mov    %eax,%edx
  8011cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011d2:	39 c2                	cmp    %eax,%edx
  8011d4:	77 d8                	ja     8011ae <allocSpaceInBlockAlloc+0x43>
	{
		startBlockVAs[index][i] = index;
	}

	numOfAllocBlocksPerSize[level]++ ;
  8011d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d9:	8b 04 85 00 62 94 00 	mov    0x946200(,%eax,4),%eax
  8011e0:	8d 50 01             	lea    0x1(%eax),%edx
  8011e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e6:	89 14 85 00 62 94 00 	mov    %edx,0x946200(,%eax,4)

	if (is_correct && ROUNDDOWN((uint32)va, PAGE_SIZE) != expectedVA)
  8011ed:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8011f1:	74 41                	je     801234 <allocSpaceInBlockAlloc+0xc9>
  8011f3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011f6:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8011f9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8011fc:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801201:	3b 45 14             	cmp    0x14(%ebp),%eax
  801204:	74 2e                	je     801234 <allocSpaceInBlockAlloc+0xc9>
	{
		is_correct = 0;
  801206:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		cprintf_colored(TEXT_TESTERR_CLR, "%~allocSpaceInBlockAlloc() alloc%d: WRONG! VA is not correct. Expected VA = %x, Actual VA = %x\n", index, expectedVA, ROUNDDOWN((uint32)va, PAGE_SIZE));
  80120d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801210:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801213:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801216:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80121b:	83 ec 0c             	sub    $0xc,%esp
  80121e:	50                   	push   %eax
  80121f:	ff 75 14             	pushl  0x14(%ebp)
  801222:	ff 75 08             	pushl  0x8(%ebp)
  801225:	68 70 50 80 00       	push   $0x805070
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 10 0e 00 00       	call   802041 <cprintf_colored>
  801231:	83 c4 20             	add    $0x20,%esp
	}

	//Check WS
	uint32 expectedVAs[1] = { ROUNDDOWN((uint32)(&(startBlockVAs[index][0])), PAGE_SIZE)} ;
  801234:	8b 45 08             	mov    0x8(%ebp),%eax
  801237:	8b 04 85 00 62 80 00 	mov    0x806200(,%eax,4),%eax
  80123e:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801241:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801244:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801249:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (sys_check_WS_list(expectedVAs, 1, 0, 2) != 1)
  80124c:	6a 02                	push   $0x2
  80124e:	6a 00                	push   $0x0
  801250:	6a 01                	push   $0x1
  801252:	8d 45 dc             	lea    -0x24(%ebp),%eax
  801255:	50                   	push   %eax
  801256:	e8 a5 2d 00 00       	call   804000 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 d0 50 80 00       	push   $0x8050d0
  801275:	6a 0c                	push   $0xc
  801277:	e8 c5 0d 00 00       	call   802041 <cprintf_colored>
  80127c:	83 c4 10             	add    $0x10,%esp

	return is_correct;
  80127f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801282:	c9                   	leave  
  801283:	c3                   	ret    

00801284 <initial_block_allocations>:

int initial_block_allocations()
{
  801284:	55                   	push   %ebp
  801285:	89 e5                	mov    %esp,%ebp
  801287:	53                   	push   %ebx
  801288:	83 ec 74             	sub    $0x74,%esp
	memset(numOfAllocBlocksPerSize, 0, numOfLevels * sizeof(int)) ;
  80128b:	83 ec 04             	sub    $0x4,%esp
  80128e:	6a 30                	push   $0x30
  801290:	6a 00                	push   $0x0
  801292:	68 00 62 94 00       	push   $0x946200
  801297:	e8 3f 16 00 00       	call   8028db <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 b9 29 00 00       	call   803c75 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 fc 29 00 00       	call   803cc0 <sys_pf_calculate_allocated_pages>
  8012c4:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 currentVA = USER_HEAP_START;
  8012c7:	c7 45 ec 00 00 00 80 	movl   $0x80000000,-0x14(%ebp)

	void *va ;
	int idx = 0, size = 0, level = 0;
  8012ce:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8012d5:	c7 45 c4 00 00 00 00 	movl   $0x0,-0x3c(%ebp)
  8012dc:	c7 45 c0 00 00 00 00 	movl   $0x0,-0x40(%ebp)
	//====================================================================//
	/*0: Allocate two blocks with size 16B & 32B*/
	cprintf_colored(TEXT_cyan, "%~\n	1.0: 0: Allocate two blocks with size 16B & 32B\n\n") ;
  8012e3:	83 ec 08             	sub    $0x8,%esp
  8012e6:	68 14 51 80 00       	push   $0x805114
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 4f 0d 00 00       	call   802041 <cprintf_colored>
  8012f2:	83 c4 10             	add    $0x10,%esp
	level = 4;
  8012f5:	c7 45 c0 04 00 00 00 	movl   $0x4,-0x40(%ebp)
	size = BLOCK_SIZE(level) - META_DATA_SIZE;
  8012fc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8012ff:	ba 01 00 00 00       	mov    $0x1,%edx
  801304:	88 c1                	mov    %al,%cl
  801306:	d3 e2                	shl    %cl,%edx
  801308:	89 d0                	mov    %edx,%eax
  80130a:	83 e8 0a             	sub    $0xa,%eax
  80130d:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	is_correct = allocSpaceInBlockAlloc(idx++, size, level, currentVA);
  801310:	8b 4d c0             	mov    -0x40(%ebp),%ecx
  801313:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  801316:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801319:	8d 58 01             	lea    0x1(%eax),%ebx
  80131c:	89 5d e8             	mov    %ebx,-0x18(%ebp)
  80131f:	ff 75 ec             	pushl  -0x14(%ebp)
  801322:	51                   	push   %ecx
  801323:	52                   	push   %edx
  801324:	50                   	push   %eax
  801325:	e8 41 fe ff ff       	call   80116b <allocSpaceInBlockAlloc>
  80132a:	83 c4 10             	add    $0x10,%esp
  80132d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (!is_correct) panic("First block allocation FAILED!");
  801330:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801334:	75 17                	jne    80134d <initial_block_allocations+0xc9>
  801336:	83 ec 04             	sub    $0x4,%esp
  801339:	68 4c 51 80 00       	push   $0x80514c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 6b 51 80 00       	push   $0x80516b
  801348:	e8 f9 09 00 00       	call   801d46 <_panic>

	level = 5;
  80134d:	c7 45 c0 05 00 00 00 	movl   $0x5,-0x40(%ebp)
	size = BLOCK_SIZE(level) - META_DATA_SIZE;
  801354:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801357:	ba 01 00 00 00       	mov    $0x1,%edx
  80135c:	88 c1                	mov    %al,%cl
  80135e:	d3 e2                	shl    %cl,%edx
  801360:	89 d0                	mov    %edx,%eax
  801362:	83 e8 0a             	sub    $0xa,%eax
  801365:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	is_correct = allocSpaceInBlockAlloc(idx++, size, level, currentVA);
  801368:	8b 4d c0             	mov    -0x40(%ebp),%ecx
  80136b:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80136e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801371:	8d 58 01             	lea    0x1(%eax),%ebx
  801374:	89 5d e8             	mov    %ebx,-0x18(%ebp)
  801377:	ff 75 ec             	pushl  -0x14(%ebp)
  80137a:	51                   	push   %ecx
  80137b:	52                   	push   %edx
  80137c:	50                   	push   %eax
  80137d:	e8 e9 fd ff ff       	call   80116b <allocSpaceInBlockAlloc>
  801382:	83 c4 10             	add    $0x10,%esp
  801385:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (!is_correct) panic("Second block allocation FAILED!");
  801388:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80138c:	75 17                	jne    8013a5 <initial_block_allocations+0x121>
  80138e:	83 ec 04             	sub    $0x4,%esp
  801391:	68 88 51 80 00       	push   $0x805188
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 6b 51 80 00       	push   $0x80516b
  8013a0:	e8 a1 09 00 00       	call   801d46 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 a8 51 80 00       	push   $0x8051a8
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 8d 0c 00 00       	call   802041 <cprintf_colored>
  8013b4:	83 c4 10             	add    $0x10,%esp
	uint32 numOfRemain32 = 0;
  8013b7:	c7 45 bc 00 00 00 00 	movl   $0x0,-0x44(%ebp)
	uint32 numOfRemain16 = 1;
  8013be:	c7 45 b8 01 00 00 00 	movl   $0x1,-0x48(%ebp)
	if (LIST_SIZE(&freeBlockLists[5]) != numOfRemain32 || LIST_SIZE(&freeBlockLists[4]) != numOfRemain16)
  8013c5:	a1 bc 62 a4 00       	mov    0xa462bc,%eax
  8013ca:	3b 45 bc             	cmp    -0x44(%ebp),%eax
  8013cd:	75 0a                	jne    8013d9 <initial_block_allocations+0x155>
  8013cf:	a1 ac 62 a4 00       	mov    0xa462ac,%eax
  8013d4:	3b 45 b8             	cmp    -0x48(%ebp),%eax
  8013d7:	74 19                	je     8013f2 <initial_block_allocations+0x16e>
	{
		is_correct = 0;
  8013d9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		cprintf_colored(TEXT_TESTERR_CLR, "initial allocation #1: unexpected list size! check boot-time allocation\n");
  8013e0:	83 ec 08             	sub    $0x8,%esp
  8013e3:	68 00 52 80 00       	push   $0x805200
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 52 0c 00 00       	call   802041 <cprintf_colored>
  8013ef:	83 c4 10             	add    $0x10,%esp
	}
	numOfAllocBlocksPerSize[4]++ ;
  8013f2:	a1 10 62 94 00       	mov    0x946210,%eax
  8013f7:	40                   	inc    %eax
  8013f8:	a3 10 62 94 00       	mov    %eax,0x946210
	numOfAllocBlocksPerSize[5]++ ;
  8013fd:	a1 14 62 94 00       	mov    0x946214,%eax
  801402:	40                   	inc    %eax
  801403:	a3 14 62 94 00       	mov    %eax,0x946214
	numOfAllocPages++;
  801408:	a1 30 62 94 00       	mov    0x946230,%eax
  80140d:	40                   	inc    %eax
  80140e:	a3 30 62 94 00       	mov    %eax,0x946230

	if (is_correct) eval += 10;
  801413:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801417:	74 04                	je     80141d <initial_block_allocations+0x199>
  801419:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
	//====================================================================//
	/*2: Allocate all remaining blocks from the current page*/
	{
		cprintf_colored(TEXT_cyan, "%~\n	1.2: Allocate all remaining blocks from the current page\n\n") ;
  80141d:	83 ec 08             	sub    $0x8,%esp
  801420:	68 4c 52 80 00       	push   $0x80524c
  801425:	6a 03                	push   $0x3
  801427:	e8 15 0c 00 00       	call   802041 <cprintf_colored>
  80142c:	83 c4 10             	add    $0x10,%esp
		is_correct = 1;
  80142f:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801436:	c7 45 e4 04 00 00 00 	movl   $0x4,-0x1c(%ebp)
  80143d:	eb 4d                	jmp    80148c <initial_block_allocations+0x208>
		{
			if (l == 5) continue; //skip this level since it has no free blocks due to the previous 16B & 32B alloc's
  80143f:	83 7d e4 05          	cmpl   $0x5,-0x1c(%ebp)
  801443:	74 43                	je     801488 <initial_block_allocations+0x204>
			int curSize = BLOCK_SIZE(l) - META_DATA_SIZE ;
  801445:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801448:	ba 01 00 00 00       	mov    $0x1,%edx
  80144d:	88 c1                	mov    %al,%cl
  80144f:	d3 e2                	shl    %cl,%edx
  801451:	89 d0                	mov    %edx,%eax
  801453:	83 e8 0a             	sub    $0xa,%eax
  801456:	89 45 b4             	mov    %eax,-0x4c(%ebp)
			bool res = allocSpaceInBlockAlloc(idx++, curSize, l, currentVA);
  801459:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  80145c:	8b 55 b4             	mov    -0x4c(%ebp),%edx
  80145f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801462:	8d 58 01             	lea    0x1(%eax),%ebx
  801465:	89 5d e8             	mov    %ebx,-0x18(%ebp)
  801468:	ff 75 ec             	pushl  -0x14(%ebp)
  80146b:	51                   	push   %ecx
  80146c:	52                   	push   %edx
  80146d:	50                   	push   %eax
  80146e:	e8 f8 fc ff ff       	call   80116b <allocSpaceInBlockAlloc>
  801473:	83 c4 10             	add    $0x10,%esp
  801476:	89 45 b0             	mov    %eax,-0x50(%ebp)
			if (res == 0) { is_correct = 0; }
  801479:	83 7d b0 00          	cmpl   $0x0,-0x50(%ebp)
  80147d:	75 0a                	jne    801489 <initial_block_allocations+0x205>
  80147f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801486:	eb 01                	jmp    801489 <initial_block_allocations+0x205>
	{
		cprintf_colored(TEXT_cyan, "%~\n	1.2: Allocate all remaining blocks from the current page\n\n") ;
		is_correct = 1;
		for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
		{
			if (l == 5) continue; //skip this level since it has no free blocks due to the previous 16B & 32B alloc's
  801488:	90                   	nop
	//====================================================================//
	/*2: Allocate all remaining blocks from the current page*/
	{
		cprintf_colored(TEXT_cyan, "%~\n	1.2: Allocate all remaining blocks from the current page\n\n") ;
		is_correct = 1;
		for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801489:	ff 45 e4             	incl   -0x1c(%ebp)
  80148c:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  801490:	7e ad                	jle    80143f <initial_block_allocations+0x1bb>
			if (l == 5) continue; //skip this level since it has no free blocks due to the previous 16B & 32B alloc's
			int curSize = BLOCK_SIZE(l) - META_DATA_SIZE ;
			bool res = allocSpaceInBlockAlloc(idx++, curSize, l, currentVA);
			if (res == 0) { is_correct = 0; }
		}
		if (is_correct) eval += 20;
  801492:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801496:	74 04                	je     80149c <initial_block_allocations+0x218>
  801498:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
	}

	//====================================================================//
	/*3: For each possible block size, allocate all, except one, blocks from one page */
	cprintf_colored(TEXT_cyan, "%~\n	1.3: For each possible block size, allocate all, except one, blocks from one page\n\n") ;
  80149c:	83 ec 08             	sub    $0x8,%esp
  80149f:	68 8c 52 80 00       	push   $0x80528c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 96 0b 00 00       	call   802041 <cprintf_colored>
  8014ab:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  8014ae:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8014b5:	c7 45 e0 04 00 00 00 	movl   $0x4,-0x20(%ebp)
  8014bc:	eb 7d                	jmp    80153b <initial_block_allocations+0x2b7>
		{
			int curSize = BLOCK_SIZE(l)  ;
  8014be:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8014c1:	ba 01 00 00 00       	mov    $0x1,%edx
  8014c6:	88 c1                	mov    %al,%cl
  8014c8:	d3 e2                	shl    %cl,%edx
  8014ca:	89 d0                	mov    %edx,%eax
  8014cc:	89 45 ac             	mov    %eax,-0x54(%ebp)
			int maxNumOfBlksAtCurPage = PAGE_SIZE / curSize;
  8014cf:	b8 00 10 00 00       	mov    $0x1000,%eax
  8014d4:	99                   	cltd   
  8014d5:	f7 7d ac             	idivl  -0x54(%ebp)
  8014d8:	89 45 a8             	mov    %eax,-0x58(%ebp)
			curSize -= META_DATA_SIZE;
  8014db:	8b 45 ac             	mov    -0x54(%ebp),%eax
  8014de:	83 e8 0a             	sub    $0xa,%eax
  8014e1:	89 45 ac             	mov    %eax,-0x54(%ebp)

			numOfAllocPages++; currentVA += PAGE_SIZE;
  8014e4:	a1 30 62 94 00       	mov    0x946230,%eax
  8014e9:	40                   	inc    %eax
  8014ea:	a3 30 62 94 00       	mov    %eax,0x946230
  8014ef:	81 45 ec 00 10 00 00 	addl   $0x1000,-0x14(%ebp)

			for (int b = 0; b < maxNumOfBlksAtCurPage - 1; ++b)
  8014f6:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  8014fd:	eb 30                	jmp    80152f <initial_block_allocations+0x2ab>
			{
				bool res = allocSpaceInBlockAlloc(idx++, curSize, l, currentVA);
  8014ff:	8b 4d e0             	mov    -0x20(%ebp),%ecx
  801502:	8b 55 ac             	mov    -0x54(%ebp),%edx
  801505:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801508:	8d 58 01             	lea    0x1(%eax),%ebx
  80150b:	89 5d e8             	mov    %ebx,-0x18(%ebp)
  80150e:	ff 75 ec             	pushl  -0x14(%ebp)
  801511:	51                   	push   %ecx
  801512:	52                   	push   %edx
  801513:	50                   	push   %eax
  801514:	e8 52 fc ff ff       	call   80116b <allocSpaceInBlockAlloc>
  801519:	83 c4 10             	add    $0x10,%esp
  80151c:	89 45 a4             	mov    %eax,-0x5c(%ebp)
				if (res == 0) { is_correct = 0; }
  80151f:	83 7d a4 00          	cmpl   $0x0,-0x5c(%ebp)
  801523:	75 07                	jne    80152c <initial_block_allocations+0x2a8>
  801525:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
			int maxNumOfBlksAtCurPage = PAGE_SIZE / curSize;
			curSize -= META_DATA_SIZE;

			numOfAllocPages++; currentVA += PAGE_SIZE;

			for (int b = 0; b < maxNumOfBlksAtCurPage - 1; ++b)
  80152c:	ff 45 dc             	incl   -0x24(%ebp)
  80152f:	8b 45 a8             	mov    -0x58(%ebp),%eax
  801532:	48                   	dec    %eax
  801533:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801536:	7f c7                	jg     8014ff <initial_block_allocations+0x27b>
	//====================================================================//
	/*3: For each possible block size, allocate all, except one, blocks from one page */
	cprintf_colored(TEXT_cyan, "%~\n	1.3: For each possible block size, allocate all, except one, blocks from one page\n\n") ;
	{
		is_correct = 1;
		for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801538:	ff 45 e0             	incl   -0x20(%ebp)
  80153b:	83 7d e0 0b          	cmpl   $0xb,-0x20(%ebp)
  80153f:	0f 8e 79 ff ff ff    	jle    8014be <initial_block_allocations+0x23a>
				bool res = allocSpaceInBlockAlloc(idx++, curSize, l, currentVA);
				if (res == 0) { is_correct = 0; }
			}

		}
		if (is_correct) eval += 30;
  801545:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801549:	74 04                	je     80154f <initial_block_allocations+0x2cb>
  80154b:	83 45 f4 1e          	addl   $0x1e,-0xc(%ebp)
	}

	//====================================================================//
	/*4: Check content of each block */
	numOfAllocBlocks = idx;
  80154f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801552:	a3 34 62 94 00       	mov    %eax,0x946234
	{
		cprintf_colored(TEXT_cyan, "%~	1.4: Check content of each block \n\n") ;
  801557:	83 ec 08             	sub    $0x8,%esp
  80155a:	68 e4 52 80 00       	push   $0x8052e4
  80155f:	6a 03                	push   $0x3
  801561:	e8 db 0a 00 00       	call   802041 <cprintf_colored>
  801566:	83 c4 10             	add    $0x10,%esp
		is_correct = 1;
  801569:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		for (int b = 0; b < numOfAllocBlocks; ++b)
  801570:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  801577:	e9 94 00 00 00       	jmp    801610 <initial_block_allocations+0x38c>
		{
			//check the content of the current block
			int sum = 0;
  80157c:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
			int curSize = BLOCK_SIZE(levelOfEachAllocBlock[b]) - META_DATA_SIZE;
  801583:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801586:	05 00 62 90 00       	add    $0x906200,%eax
  80158b:	8a 00                	mov    (%eax),%al
  80158d:	0f b6 c0             	movzbl %al,%eax
  801590:	ba 01 00 00 00       	mov    $0x1,%edx
  801595:	88 c1                	mov    %al,%cl
  801597:	d3 e2                	shl    %cl,%edx
  801599:	89 d0                	mov    %edx,%eax
  80159b:	83 e8 0a             	sub    $0xa,%eax
  80159e:	89 45 a0             	mov    %eax,-0x60(%ebp)

			for (int i = 0; i < curSize/2; ++i)
  8015a1:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
  8015a8:	eb 1b                	jmp    8015c5 <initial_block_allocations+0x341>
			{
				sum += startBlockVAs[b][i] ;
  8015aa:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8015ad:	8b 14 85 00 62 80 00 	mov    0x806200(,%eax,4),%edx
  8015b4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8015b7:	01 c0                	add    %eax,%eax
  8015b9:	01 d0                	add    %edx,%eax
  8015bb:	66 8b 00             	mov    (%eax),%ax
  8015be:	98                   	cwtl   
  8015bf:	01 45 d4             	add    %eax,-0x2c(%ebp)
		{
			//check the content of the current block
			int sum = 0;
			int curSize = BLOCK_SIZE(levelOfEachAllocBlock[b]) - META_DATA_SIZE;

			for (int i = 0; i < curSize/2; ++i)
  8015c2:	ff 45 d0             	incl   -0x30(%ebp)
  8015c5:	8b 45 a0             	mov    -0x60(%ebp),%eax
  8015c8:	89 c2                	mov    %eax,%edx
  8015ca:	c1 ea 1f             	shr    $0x1f,%edx
  8015cd:	01 d0                	add    %edx,%eax
  8015cf:	d1 f8                	sar    %eax
  8015d1:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8015d4:	7f d4                	jg     8015aa <initial_block_allocations+0x326>
			{
				sum += startBlockVAs[b][i] ;
			}
			if (is_correct && sum != b * curSize/2)
  8015d6:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8015da:	74 31                	je     80160d <initial_block_allocations+0x389>
  8015dc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8015df:	0f af 45 a0          	imul   -0x60(%ebp),%eax
  8015e3:	89 c2                	mov    %eax,%edx
  8015e5:	c1 ea 1f             	shr    $0x1f,%edx
  8015e8:	01 d0                	add    %edx,%eax
  8015ea:	d1 f8                	sar    %eax
  8015ec:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  8015ef:	74 1c                	je     80160d <initial_block_allocations+0x389>
			{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d wrong content\n", b); }
  8015f1:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8015f8:	83 ec 04             	sub    $0x4,%esp
  8015fb:	ff 75 d8             	pushl  -0x28(%ebp)
  8015fe:	68 0b 53 80 00       	push   $0x80530b
  801603:	6a 0c                	push   $0xc
  801605:	e8 37 0a 00 00       	call   802041 <cprintf_colored>
  80160a:	83 c4 10             	add    $0x10,%esp
	/*4: Check content of each block */
	numOfAllocBlocks = idx;
	{
		cprintf_colored(TEXT_cyan, "%~	1.4: Check content of each block \n\n") ;
		is_correct = 1;
		for (int b = 0; b < numOfAllocBlocks; ++b)
  80160d:	ff 45 d8             	incl   -0x28(%ebp)
  801610:	a1 34 62 94 00       	mov    0x946234,%eax
  801615:	39 45 d8             	cmp    %eax,-0x28(%ebp)
  801618:	0f 8c 5e ff ff ff    	jl     80157c <initial_block_allocations+0x2f8>
				sum += startBlockVAs[b][i] ;
			}
			if (is_correct && sum != b * curSize/2)
			{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d wrong content\n", b); }
		}
		if (is_correct) eval += 20;
  80161e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801622:	74 04                	je     801628 <initial_block_allocations+0x3a4>
  801624:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
	}
	//====================================================================//
	/*5: Check number of allocated pages */
	cprintf_colored(TEXT_cyan, "%~	1.5: Check number of allocated pages \n\n") ;
  801628:	83 ec 08             	sub    $0x8,%esp
  80162b:	68 20 53 80 00       	push   $0x805320
  801630:	6a 03                	push   $0x3
  801632:	e8 0a 0a 00 00       	call   802041 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 73 26 00 00       	call   803cc0 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 4c 53 80 00       	push   $0x80534c
  801667:	6a 0c                	push   $0xc
  801669:	e8 d3 09 00 00       	call   802041 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 fc 25 00 00       	call   803c75 <sys_calculate_free_frames>
  801679:	29 c3                	sub    %eax,%ebx
  80167b:	89 d8                	mov    %ebx,%eax
  80167d:	89 45 94             	mov    %eax,-0x6c(%ebp)
		int expected =(numOfAllocPages + expectedNumOfTables);
  801680:	a1 30 62 94 00       	mov    0x946230,%eax
  801685:	89 c2                	mov    %eax,%edx
  801687:	8b 45 9c             	mov    -0x64(%ebp),%eax
  80168a:	01 d0                	add    %edx,%eax
  80168c:	89 45 90             	mov    %eax,-0x70(%ebp)
		int extraPages = 1;
  80168f:	c7 45 8c 01 00 00 00 	movl   $0x1,-0x74(%ebp)
		if (!inRange(diff, expected, expected + extraPages /*KH: Max of 1 extra Buddy page for WS elements*/))
  801696:	8b 55 90             	mov    -0x70(%ebp),%edx
  801699:	8b 45 8c             	mov    -0x74(%ebp),%eax
  80169c:	01 d0                	add    %edx,%eax
  80169e:	83 ec 04             	sub    $0x4,%esp
  8016a1:	50                   	push   %eax
  8016a2:	ff 75 90             	pushl  -0x70(%ebp)
  8016a5:	ff 75 94             	pushl  -0x6c(%ebp)
  8016a8:	e8 8b e9 ff ff       	call   800038 <inRange>
  8016ad:	83 c4 10             	add    $0x10,%esp
  8016b0:	85 c0                	test   %eax,%eax
  8016b2:	75 28                	jne    8016dc <initial_block_allocations+0x458>
		{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Wrong allocation: invalid number of allocated pages! Expected = [%d, %d], Actual = %d\n", expected, expected + extraPages, diff); }
  8016b4:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8016bb:	8b 55 90             	mov    -0x70(%ebp),%edx
  8016be:	8b 45 8c             	mov    -0x74(%ebp),%eax
  8016c1:	01 d0                	add    %edx,%eax
  8016c3:	83 ec 0c             	sub    $0xc,%esp
  8016c6:	ff 75 94             	pushl  -0x6c(%ebp)
  8016c9:	50                   	push   %eax
  8016ca:	ff 75 90             	pushl  -0x70(%ebp)
  8016cd:	68 b8 53 80 00       	push   $0x8053b8
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 68 09 00 00       	call   802041 <cprintf_colored>
  8016d9:	83 c4 20             	add    $0x20,%esp
		if (is_correct)	eval += 20;
  8016dc:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8016e0:	74 04                	je     8016e6 <initial_block_allocations+0x462>
  8016e2:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
	}
	return eval;
  8016e6:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8016e9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8016ec:	c9                   	leave  
  8016ed:	c3                   	ret    

008016ee <_main>:
#include <user/tst_malloc_helpers.h>

extern volatile bool printStats;
void
_main(void)
{
  8016ee:	55                   	push   %ebp
  8016ef:	89 e5                	mov    %esp,%ebp
  8016f1:	56                   	push   %esi
  8016f2:	53                   	push   %ebx
  8016f3:	83 ec 30             	sub    $0x30,%esp
	/*=================================================*/
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  8016f6:	a1 38 62 94 00       	mov    0x946238,%eax
  8016fb:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  801701:	a1 38 62 94 00       	mov    0x946238,%eax
  801706:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80170c:	39 c2                	cmp    %eax,%edx
  80170e:	72 14                	jb     801724 <_main+0x36>
			panic("InitialWSError1: Please increase the WS size");
  801710:	83 ec 04             	sub    $0x4,%esp
  801713:	68 10 54 80 00       	push   $0x805410
  801718:	6a 0f                	push   $0xf
  80171a:	68 3d 54 80 00       	push   $0x80543d
  80171f:	e8 22 06 00 00       	call   801d46 <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	uint32 pagealloc_start = ACTUAL_PAGE_ALLOC_START; //UHS
  801724:	c7 45 f0 00 00 00 80 	movl   $0x80000000,-0x10(%ebp)

	int extraPages = 2;
  80172b:	c7 45 f4 02 00 00 00 	movl   $0x2,-0xc(%ebp)
	uint32 *x,*y,*z, *expectedVA;
	int diff, expected;
	int freeFrames, usedDiskPages ;
	int32 parentenvID = sys_getparentenvid();
  801732:	e8 1f 27 00 00       	call   803e56 <sys_getparentenvid>
  801737:	89 45 ec             	mov    %eax,-0x14(%ebp)
	//GET: z then y then x, opposite to creation order (x then y then z)
	//So, addresses here will be different from the OWNER addresses
	sys_lock_cons();
  80173a:	e8 86 24 00 00       	call   803bc5 <sys_lock_cons>
	{
		freeFrames = sys_calculate_free_frames() ;
  80173f:	e8 31 25 00 00       	call   803c75 <sys_calculate_free_frames>
  801744:	89 45 e8             	mov    %eax,-0x18(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801747:	e8 74 25 00 00       	call   803cc0 <sys_pf_calculate_allocated_pages>
  80174c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		z = sget(parentenvID,"z");
  80174f:	83 ec 08             	sub    $0x8,%esp
  801752:	68 58 54 80 00       	push   $0x805458
  801757:	ff 75 ec             	pushl  -0x14(%ebp)
  80175a:	e8 13 1f 00 00       	call   803672 <sget>
  80175f:	83 c4 10             	add    $0x10,%esp
  801762:	89 45 e0             	mov    %eax,-0x20(%ebp)
		expectedVA = (uint32*)(pagealloc_start + 0 * PAGE_SIZE);
  801765:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801768:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (z != expectedVA) panic("Get(): Returned address is not correct. Expected = %x, Actual = %x\nMake sure that you align the allocation on 4KB boundary", expectedVA, z);
  80176b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80176e:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801771:	74 1a                	je     80178d <_main+0x9f>
  801773:	83 ec 0c             	sub    $0xc,%esp
  801776:	ff 75 e0             	pushl  -0x20(%ebp)
  801779:	ff 75 dc             	pushl  -0x24(%ebp)
  80177c:	68 5c 54 80 00       	push   $0x80545c
  801781:	6a 25                	push   $0x25
  801783:	68 3d 54 80 00       	push   $0x80543d
  801788:	e8 b9 05 00 00       	call   801d46 <_panic>
		expected = 1 ; /*1 table in UH*/
  80178d:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801794:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  801797:	e8 d9 24 00 00       	call   803c75 <sys_calculate_free_frames>
  80179c:	29 c3                	sub    %eax,%ebx
  80179e:	89 d8                	mov    %ebx,%eax
  8017a0:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (!inRange(diff, expected, expected + extraPages /*KH Block: 1 page for Buddy + UH Block: max of 1 page for Buddy (if any)*/))
  8017a3:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8017a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017a9:	01 d0                	add    %edx,%eax
  8017ab:	83 ec 04             	sub    $0x4,%esp
  8017ae:	50                   	push   %eax
  8017af:	ff 75 d8             	pushl  -0x28(%ebp)
  8017b2:	ff 75 d4             	pushl  -0x2c(%ebp)
  8017b5:	e8 7e e8 ff ff       	call   800038 <inRange>
  8017ba:	83 c4 10             	add    $0x10,%esp
  8017bd:	85 c0                	test   %eax,%eax
  8017bf:	75 2b                	jne    8017ec <_main+0xfe>
			panic("Wrong allocation (current=%d, expected=[%d, %d]): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected, expected +2);
  8017c1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8017c4:	8d 58 02             	lea    0x2(%eax),%ebx
  8017c7:	8b 75 e8             	mov    -0x18(%ebp),%esi
  8017ca:	e8 a6 24 00 00       	call   803c75 <sys_calculate_free_frames>
  8017cf:	29 c6                	sub    %eax,%esi
  8017d1:	89 f0                	mov    %esi,%eax
  8017d3:	83 ec 08             	sub    $0x8,%esp
  8017d6:	53                   	push   %ebx
  8017d7:	ff 75 d8             	pushl  -0x28(%ebp)
  8017da:	50                   	push   %eax
  8017db:	68 d8 54 80 00       	push   $0x8054d8
  8017e0:	6a 29                	push   $0x29
  8017e2:	68 3d 54 80 00       	push   $0x80543d
  8017e7:	e8 5a 05 00 00       	call   801d46 <_panic>
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) {panic("Wrong page file allocation: ");}
  8017ec:	e8 cf 24 00 00       	call   803cc0 <sys_pf_calculate_allocated_pages>
  8017f1:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8017f4:	74 14                	je     80180a <_main+0x11c>
  8017f6:	83 ec 04             	sub    $0x4,%esp
  8017f9:	68 76 55 80 00       	push   $0x805576
  8017fe:	6a 2a                	push   $0x2a
  801800:	68 3d 54 80 00       	push   $0x80543d
  801805:	e8 3c 05 00 00       	call   801d46 <_panic>
		if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  80180a:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80180d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801810:	01 d0                	add    %edx,%eax
  801812:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801815:	75 09                	jne    801820 <_main+0x132>
  801817:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80181e:	eb 15                	jmp    801835 <_main+0x147>
		else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801820:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801823:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801826:	01 d0                	add    %edx,%eax
  801828:	48                   	dec    %eax
  801829:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  80182c:	75 07                	jne    801835 <_main+0x147>
  80182e:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

	}
	sys_unlock_cons();
  801835:	e8 a5 23 00 00       	call   803bdf <sys_unlock_cons>

	sys_lock_cons();
  80183a:	e8 86 23 00 00       	call   803bc5 <sys_lock_cons>
	{
		freeFrames = sys_calculate_free_frames() ;
  80183f:	e8 31 24 00 00       	call   803c75 <sys_calculate_free_frames>
  801844:	89 45 e8             	mov    %eax,-0x18(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801847:	e8 74 24 00 00       	call   803cc0 <sys_pf_calculate_allocated_pages>
  80184c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		y = sget(parentenvID,"y");
  80184f:	83 ec 08             	sub    $0x8,%esp
  801852:	68 93 55 80 00       	push   $0x805593
  801857:	ff 75 ec             	pushl  -0x14(%ebp)
  80185a:	e8 13 1e 00 00       	call   803672 <sget>
  80185f:	83 c4 10             	add    $0x10,%esp
  801862:	89 45 d0             	mov    %eax,-0x30(%ebp)
		expectedVA = (uint32*)(pagealloc_start + 1 * PAGE_SIZE);
  801865:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801868:	05 00 10 00 00       	add    $0x1000,%eax
  80186d:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (y != expectedVA) panic("Get(): Returned address is not correct. Expected = %x, Actual = %x\nMake sure that you align the allocation on 4KB boundary", expectedVA, y);
  801870:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801873:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801876:	74 1a                	je     801892 <_main+0x1a4>
  801878:	83 ec 0c             	sub    $0xc,%esp
  80187b:	ff 75 d0             	pushl  -0x30(%ebp)
  80187e:	ff 75 dc             	pushl  -0x24(%ebp)
  801881:	68 5c 54 80 00       	push   $0x80545c
  801886:	6a 37                	push   $0x37
  801888:	68 3d 54 80 00       	push   $0x80543d
  80188d:	e8 b4 04 00 00       	call   801d46 <_panic>
		expected = 0 ;
  801892:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801899:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  80189c:	e8 d4 23 00 00       	call   803c75 <sys_calculate_free_frames>
  8018a1:	29 c3                	sub    %eax,%ebx
  8018a3:	89 d8                	mov    %ebx,%eax
  8018a5:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (!inRange(diff, expected, expected + extraPages))
  8018a8:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8018ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018ae:	01 d0                	add    %edx,%eax
  8018b0:	83 ec 04             	sub    $0x4,%esp
  8018b3:	50                   	push   %eax
  8018b4:	ff 75 d8             	pushl  -0x28(%ebp)
  8018b7:	ff 75 d4             	pushl  -0x2c(%ebp)
  8018ba:	e8 79 e7 ff ff       	call   800038 <inRange>
  8018bf:	83 c4 10             	add    $0x10,%esp
  8018c2:	85 c0                	test   %eax,%eax
  8018c4:	75 24                	jne    8018ea <_main+0x1fc>
			panic("Wrong allocation (current=%d, expected=%d): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected);
  8018c6:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  8018c9:	e8 a7 23 00 00       	call   803c75 <sys_calculate_free_frames>
  8018ce:	29 c3                	sub    %eax,%ebx
  8018d0:	89 d8                	mov    %ebx,%eax
  8018d2:	83 ec 0c             	sub    $0xc,%esp
  8018d5:	ff 75 d8             	pushl  -0x28(%ebp)
  8018d8:	50                   	push   %eax
  8018d9:	68 98 55 80 00       	push   $0x805598
  8018de:	6a 3b                	push   $0x3b
  8018e0:	68 3d 54 80 00       	push   $0x80543d
  8018e5:	e8 5c 04 00 00       	call   801d46 <_panic>
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) {panic("Wrong page file allocation: ");}
  8018ea:	e8 d1 23 00 00       	call   803cc0 <sys_pf_calculate_allocated_pages>
  8018ef:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8018f2:	74 14                	je     801908 <_main+0x21a>
  8018f4:	83 ec 04             	sub    $0x4,%esp
  8018f7:	68 76 55 80 00       	push   $0x805576
  8018fc:	6a 3c                	push   $0x3c
  8018fe:	68 3d 54 80 00       	push   $0x80543d
  801903:	e8 3e 04 00 00       	call   801d46 <_panic>
		if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  801908:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80190b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80190e:	01 d0                	add    %edx,%eax
  801910:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801913:	75 09                	jne    80191e <_main+0x230>
  801915:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80191c:	eb 15                	jmp    801933 <_main+0x245>
		else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  80191e:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801921:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801924:	01 d0                	add    %edx,%eax
  801926:	48                   	dec    %eax
  801927:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  80192a:	75 07                	jne    801933 <_main+0x245>
  80192c:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

	}
	sys_unlock_cons();
  801933:	e8 a7 22 00 00       	call   803bdf <sys_unlock_cons>

	if (*y != 20) panic("Get(): Shared Variable is not created or got correctly") ;
  801938:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80193b:	8b 00                	mov    (%eax),%eax
  80193d:	83 f8 14             	cmp    $0x14,%eax
  801940:	74 14                	je     801956 <_main+0x268>
  801942:	83 ec 04             	sub    $0x4,%esp
  801945:	68 30 56 80 00       	push   $0x805630
  80194a:	6a 43                	push   $0x43
  80194c:	68 3d 54 80 00       	push   $0x80543d
  801951:	e8 f0 03 00 00       	call   801d46 <_panic>

	sys_lock_cons();
  801956:	e8 6a 22 00 00       	call   803bc5 <sys_lock_cons>
	{
		freeFrames = sys_calculate_free_frames() ;
  80195b:	e8 15 23 00 00       	call   803c75 <sys_calculate_free_frames>
  801960:	89 45 e8             	mov    %eax,-0x18(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801963:	e8 58 23 00 00       	call   803cc0 <sys_pf_calculate_allocated_pages>
  801968:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		x = sget(parentenvID,"x");
  80196b:	83 ec 08             	sub    $0x8,%esp
  80196e:	68 67 56 80 00       	push   $0x805667
  801973:	ff 75 ec             	pushl  -0x14(%ebp)
  801976:	e8 f7 1c 00 00       	call   803672 <sget>
  80197b:	83 c4 10             	add    $0x10,%esp
  80197e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		expectedVA = (uint32*)(pagealloc_start + 2 * PAGE_SIZE);
  801981:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801984:	05 00 20 00 00       	add    $0x2000,%eax
  801989:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (x != expectedVA) panic("Get(): Returned address is not correct. Expected = %x, Actual = %x\nMake sure that you align the allocation on 4KB boundary", expectedVA, x);
  80198c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80198f:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801992:	74 1a                	je     8019ae <_main+0x2c0>
  801994:	83 ec 0c             	sub    $0xc,%esp
  801997:	ff 75 cc             	pushl  -0x34(%ebp)
  80199a:	ff 75 dc             	pushl  -0x24(%ebp)
  80199d:	68 5c 54 80 00       	push   $0x80545c
  8019a2:	6a 4b                	push   $0x4b
  8019a4:	68 3d 54 80 00       	push   $0x80543d
  8019a9:	e8 98 03 00 00       	call   801d46 <_panic>
		expected = 0 ;
  8019ae:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  8019b5:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  8019b8:	e8 b8 22 00 00       	call   803c75 <sys_calculate_free_frames>
  8019bd:	29 c3                	sub    %eax,%ebx
  8019bf:	89 d8                	mov    %ebx,%eax
  8019c1:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (!inRange(diff, expected, expected + extraPages))
  8019c4:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8019c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019ca:	01 d0                	add    %edx,%eax
  8019cc:	83 ec 04             	sub    $0x4,%esp
  8019cf:	50                   	push   %eax
  8019d0:	ff 75 d8             	pushl  -0x28(%ebp)
  8019d3:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019d6:	e8 5d e6 ff ff       	call   800038 <inRange>
  8019db:	83 c4 10             	add    $0x10,%esp
  8019de:	85 c0                	test   %eax,%eax
  8019e0:	75 24                	jne    801a06 <_main+0x318>
			panic("Wrong allocation (current=%d, expected=%d): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected);
  8019e2:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  8019e5:	e8 8b 22 00 00       	call   803c75 <sys_calculate_free_frames>
  8019ea:	29 c3                	sub    %eax,%ebx
  8019ec:	89 d8                	mov    %ebx,%eax
  8019ee:	83 ec 0c             	sub    $0xc,%esp
  8019f1:	ff 75 d8             	pushl  -0x28(%ebp)
  8019f4:	50                   	push   %eax
  8019f5:	68 98 55 80 00       	push   $0x805598
  8019fa:	6a 4f                	push   $0x4f
  8019fc:	68 3d 54 80 00       	push   $0x80543d
  801a01:	e8 40 03 00 00       	call   801d46 <_panic>
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) {panic("Wrong page file allocation: ");}
  801a06:	e8 b5 22 00 00       	call   803cc0 <sys_pf_calculate_allocated_pages>
  801a0b:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a0e:	74 14                	je     801a24 <_main+0x336>
  801a10:	83 ec 04             	sub    $0x4,%esp
  801a13:	68 76 55 80 00       	push   $0x805576
  801a18:	6a 50                	push   $0x50
  801a1a:	68 3d 54 80 00       	push   $0x80543d
  801a1f:	e8 22 03 00 00       	call   801d46 <_panic>
		if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  801a24:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801a27:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a2a:	01 d0                	add    %edx,%eax
  801a2c:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801a2f:	75 09                	jne    801a3a <_main+0x34c>
  801a31:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801a38:	eb 15                	jmp    801a4f <_main+0x361>
		else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801a3a:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801a3d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a40:	01 d0                	add    %edx,%eax
  801a42:	48                   	dec    %eax
  801a43:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801a46:	75 07                	jne    801a4f <_main+0x361>
  801a48:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	}
	sys_unlock_cons();
  801a4f:	e8 8b 21 00 00       	call   803bdf <sys_unlock_cons>

	if (*x != 10) panic("Get(): Shared Variable is not created or got correctly") ;
  801a54:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a57:	8b 00                	mov    (%eax),%eax
  801a59:	83 f8 0a             	cmp    $0xa,%eax
  801a5c:	74 14                	je     801a72 <_main+0x384>
  801a5e:	83 ec 04             	sub    $0x4,%esp
  801a61:	68 30 56 80 00       	push   $0x805630
  801a66:	6a 56                	push   $0x56
  801a68:	68 3d 54 80 00       	push   $0x80543d
  801a6d:	e8 d4 02 00 00       	call   801d46 <_panic>

	*z = *x + *y ;
  801a72:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a75:	8b 10                	mov    (%eax),%edx
  801a77:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801a7a:	8b 00                	mov    (%eax),%eax
  801a7c:	01 c2                	add    %eax,%edx
  801a7e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a81:	89 10                	mov    %edx,(%eax)
	if (*z != 30) panic("Get(): Shared Variable is not created or got correctly") ;
  801a83:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a86:	8b 00                	mov    (%eax),%eax
  801a88:	83 f8 1e             	cmp    $0x1e,%eax
  801a8b:	74 14                	je     801aa1 <_main+0x3b3>
  801a8d:	83 ec 04             	sub    $0x4,%esp
  801a90:	68 30 56 80 00       	push   $0x805630
  801a95:	6a 59                	push   $0x59
  801a97:	68 3d 54 80 00       	push   $0x80543d
  801a9c:	e8 a5 02 00 00       	call   801d46 <_panic>

	//To indicate that it's completed successfully
	inctst();
  801aa1:	e8 9f 24 00 00       	call   803f45 <inctst>

	cprintf_colored(TEXT_green, "Slave1 completed.\n");
  801aa6:	83 ec 08             	sub    $0x8,%esp
  801aa9:	68 69 56 80 00       	push   $0x805669
  801aae:	6a 02                	push   $0x2
  801ab0:	e8 8c 05 00 00       	call   802041 <cprintf_colored>
  801ab5:	83 c4 10             	add    $0x10,%esp
	printStats = 0;
  801ab8:	c7 05 00 60 80 00 00 	movl   $0x0,0x806000
  801abf:	00 00 00 
	return;
  801ac2:	90                   	nop
}
  801ac3:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801ac6:	5b                   	pop    %ebx
  801ac7:	5e                   	pop    %esi
  801ac8:	5d                   	pop    %ebp
  801ac9:	c3                   	ret    

00801aca <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801aca:	55                   	push   %ebp
  801acb:	89 e5                	mov    %esp,%ebp
  801acd:	57                   	push   %edi
  801ace:	56                   	push   %esi
  801acf:	53                   	push   %ebx
  801ad0:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  801ad6:	e8 62 23 00 00       	call   803e3d <sys_getenvindex>
  801adb:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801ade:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ae1:	89 d0                	mov    %edx,%eax
  801ae3:	c1 e0 03             	shl    $0x3,%eax
  801ae6:	01 d0                	add    %edx,%eax
  801ae8:	c1 e0 05             	shl    $0x5,%eax
  801aeb:	01 d0                	add    %edx,%eax
  801aed:	c1 e0 04             	shl    $0x4,%eax
  801af0:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801af5:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801afa:	a1 38 62 94 00       	mov    0x946238,%eax
  801aff:	8a 40 10             	mov    0x10(%eax),%al
  801b02:	84 c0                	test   %al,%al
  801b04:	74 0d                	je     801b13 <libmain+0x49>
		binaryname = myEnv->prog_name;
  801b06:	a1 38 62 94 00       	mov    0x946238,%eax
  801b0b:	83 c0 10             	add    $0x10,%eax
  801b0e:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801b13:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801b17:	7e 0a                	jle    801b23 <libmain+0x59>
		binaryname = argv[0];
  801b19:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b1c:	8b 00                	mov    (%eax),%eax
  801b1e:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  801b23:	83 ec 08             	sub    $0x8,%esp
  801b26:	ff 75 0c             	pushl  0xc(%ebp)
  801b29:	ff 75 08             	pushl  0x8(%ebp)
  801b2c:	e8 bd fb ff ff       	call   8016ee <_main>
  801b31:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801b34:	a1 00 60 80 00       	mov    0x806000,%eax
  801b39:	85 c0                	test   %eax,%eax
  801b3b:	0f 84 d3 01 00 00    	je     801d14 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801b41:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801b47:	bb f7 57 80 00       	mov    $0x8057f7,%ebx
  801b4c:	ba 0e 00 00 00       	mov    $0xe,%edx
  801b51:	89 c7                	mov    %eax,%edi
  801b53:	89 de                	mov    %ebx,%esi
  801b55:	89 d1                	mov    %edx,%ecx
  801b57:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801b59:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801b5f:	b9 56 00 00 00       	mov    $0x56,%ecx
  801b64:	b0 00                	mov    $0x0,%al
  801b66:	89 d7                	mov    %edx,%edi
  801b68:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801b6a:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801b71:	8d 45 d8             	lea    -0x28(%ebp),%eax
  801b74:	83 ec 08             	sub    $0x8,%esp
  801b77:	50                   	push   %eax
  801b78:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801b7e:	50                   	push   %eax
  801b7f:	e8 b9 24 00 00       	call   80403d <sys_utilities>
  801b84:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801b87:	e8 39 20 00 00       	call   803bc5 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801b8c:	83 ec 0c             	sub    $0xc,%esp
  801b8f:	68 94 56 80 00       	push   $0x805694
  801b94:	e8 7b 04 00 00       	call   802014 <cprintf>
  801b99:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801b9c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b9f:	85 c0                	test   %eax,%eax
  801ba1:	74 58                	je     801bfb <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801ba3:	e8 b3 24 00 00       	call   80405b <sys_get_optimal_num_faults>
  801ba8:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801bab:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801bb1:	bb 5b 58 80 00       	mov    $0x80585b,%ebx
  801bb6:	ba 11 00 00 00       	mov    $0x11,%edx
  801bbb:	89 c7                	mov    %eax,%edi
  801bbd:	89 de                	mov    %ebx,%esi
  801bbf:	89 d1                	mov    %edx,%ecx
  801bc1:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801bc3:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801bc6:	b9 53 00 00 00       	mov    $0x53,%ecx
  801bcb:	b0 00                	mov    $0x0,%al
  801bcd:	89 d7                	mov    %edx,%edi
  801bcf:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801bd1:	83 ec 08             	sub    $0x8,%esp
  801bd4:	ff 75 dc             	pushl  -0x24(%ebp)
  801bd7:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801bdd:	50                   	push   %eax
  801bde:	e8 5a 24 00 00       	call   80403d <sys_utilities>
  801be3:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801be6:	83 ec 08             	sub    $0x8,%esp
  801be9:	ff 75 dc             	pushl  -0x24(%ebp)
  801bec:	68 bc 56 80 00       	push   $0x8056bc
  801bf1:	e8 1e 04 00 00       	call   802014 <cprintf>
  801bf6:	83 c4 10             	add    $0x10,%esp
  801bf9:	eb 59                	jmp    801c54 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801bfb:	a1 38 62 94 00       	mov    0x946238,%eax
  801c00:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  801c06:	a1 38 62 94 00       	mov    0x946238,%eax
  801c0b:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801c11:	83 ec 04             	sub    $0x4,%esp
  801c14:	52                   	push   %edx
  801c15:	50                   	push   %eax
  801c16:	68 e0 56 80 00       	push   $0x8056e0
  801c1b:	e8 f4 03 00 00       	call   802014 <cprintf>
  801c20:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801c23:	a1 38 62 94 00       	mov    0x946238,%eax
  801c28:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  801c2e:	a1 38 62 94 00       	mov    0x946238,%eax
  801c33:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  801c39:	a1 38 62 94 00       	mov    0x946238,%eax
  801c3e:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  801c44:	51                   	push   %ecx
  801c45:	52                   	push   %edx
  801c46:	50                   	push   %eax
  801c47:	68 0c 57 80 00       	push   $0x80570c
  801c4c:	e8 c3 03 00 00       	call   802014 <cprintf>
  801c51:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801c54:	a1 38 62 94 00       	mov    0x946238,%eax
  801c59:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801c5f:	83 ec 08             	sub    $0x8,%esp
  801c62:	50                   	push   %eax
  801c63:	68 69 57 80 00       	push   $0x805769
  801c68:	e8 a7 03 00 00       	call   802014 <cprintf>
  801c6d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801c70:	83 ec 0c             	sub    $0xc,%esp
  801c73:	68 82 57 80 00       	push   $0x805782
  801c78:	e8 97 03 00 00       	call   802014 <cprintf>
  801c7d:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801c80:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801c87:	eb 28                	jmp    801cb1 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801c89:	a1 38 62 94 00       	mov    0x946238,%eax
  801c8e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c91:	81 c2 74 04 00 00    	add    $0x474,%edx
  801c97:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801c9a:	83 ec 04             	sub    $0x4,%esp
  801c9d:	50                   	push   %eax
  801c9e:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ca1:	68 9e 57 80 00       	push   $0x80579e
  801ca6:	e8 69 03 00 00       	call   802014 <cprintf>
  801cab:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801cae:	ff 45 e4             	incl   -0x1c(%ebp)
  801cb1:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  801cb5:	7e d2                	jle    801c89 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801cb7:	83 ec 0c             	sub    $0xc,%esp
  801cba:	68 ad 57 80 00       	push   $0x8057ad
  801cbf:	e8 50 03 00 00       	call   802014 <cprintf>
  801cc4:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801cc7:	a1 38 62 94 00       	mov    0x946238,%eax
  801ccc:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801cd2:	83 ec 08             	sub    $0x8,%esp
  801cd5:	50                   	push   %eax
  801cd6:	68 b4 57 80 00       	push   $0x8057b4
  801cdb:	e8 34 03 00 00       	call   802014 <cprintf>
  801ce0:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801ce3:	a1 38 62 94 00       	mov    0x946238,%eax
  801ce8:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  801cee:	83 ec 08             	sub    $0x8,%esp
  801cf1:	50                   	push   %eax
  801cf2:	68 d4 57 80 00       	push   $0x8057d4
  801cf7:	e8 18 03 00 00       	call   802014 <cprintf>
  801cfc:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801cff:	83 ec 0c             	sub    $0xc,%esp
  801d02:	68 94 56 80 00       	push   $0x805694
  801d07:	e8 08 03 00 00       	call   802014 <cprintf>
  801d0c:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801d0f:	e8 cb 1e 00 00       	call   803bdf <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801d14:	e8 1f 00 00 00       	call   801d38 <exit>
}
  801d19:	90                   	nop
  801d1a:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801d1d:	5b                   	pop    %ebx
  801d1e:	5e                   	pop    %esi
  801d1f:	5f                   	pop    %edi
  801d20:	5d                   	pop    %ebp
  801d21:	c3                   	ret    

00801d22 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801d22:	55                   	push   %ebp
  801d23:	89 e5                	mov    %esp,%ebp
  801d25:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801d28:	83 ec 0c             	sub    $0xc,%esp
  801d2b:	6a 00                	push   $0x0
  801d2d:	e8 d7 20 00 00       	call   803e09 <sys_destroy_env>
  801d32:	83 c4 10             	add    $0x10,%esp
}
  801d35:	90                   	nop
  801d36:	c9                   	leave  
  801d37:	c3                   	ret    

00801d38 <exit>:

void
exit(void)
{
  801d38:	55                   	push   %ebp
  801d39:	89 e5                	mov    %esp,%ebp
  801d3b:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801d3e:	e8 2c 21 00 00       	call   803e6f <sys_exit_env>
}
  801d43:	90                   	nop
  801d44:	c9                   	leave  
  801d45:	c3                   	ret    

00801d46 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801d46:	55                   	push   %ebp
  801d47:	89 e5                	mov    %esp,%ebp
  801d49:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801d4c:	8d 45 10             	lea    0x10(%ebp),%eax
  801d4f:	83 c0 04             	add    $0x4,%eax
  801d52:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801d55:	a1 28 63 a4 00       	mov    0xa46328,%eax
  801d5a:	85 c0                	test   %eax,%eax
  801d5c:	74 16                	je     801d74 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801d5e:	a1 28 63 a4 00       	mov    0xa46328,%eax
  801d63:	83 ec 08             	sub    $0x8,%esp
  801d66:	50                   	push   %eax
  801d67:	68 c0 58 80 00       	push   $0x8058c0
  801d6c:	e8 a3 02 00 00       	call   802014 <cprintf>
  801d71:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801d74:	a1 04 60 80 00       	mov    0x806004,%eax
  801d79:	83 ec 0c             	sub    $0xc,%esp
  801d7c:	ff 75 0c             	pushl  0xc(%ebp)
  801d7f:	ff 75 08             	pushl  0x8(%ebp)
  801d82:	50                   	push   %eax
  801d83:	68 c8 58 80 00       	push   $0x8058c8
  801d88:	6a 74                	push   $0x74
  801d8a:	e8 b2 02 00 00       	call   802041 <cprintf_colored>
  801d8f:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801d92:	8b 45 10             	mov    0x10(%ebp),%eax
  801d95:	83 ec 08             	sub    $0x8,%esp
  801d98:	ff 75 f4             	pushl  -0xc(%ebp)
  801d9b:	50                   	push   %eax
  801d9c:	e8 04 02 00 00       	call   801fa5 <vcprintf>
  801da1:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801da4:	83 ec 08             	sub    $0x8,%esp
  801da7:	6a 00                	push   $0x0
  801da9:	68 f0 58 80 00       	push   $0x8058f0
  801dae:	e8 f2 01 00 00       	call   801fa5 <vcprintf>
  801db3:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801db6:	e8 7d ff ff ff       	call   801d38 <exit>

	// should not return here
	while (1) ;
  801dbb:	eb fe                	jmp    801dbb <_panic+0x75>

00801dbd <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801dbd:	55                   	push   %ebp
  801dbe:	89 e5                	mov    %esp,%ebp
  801dc0:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801dc3:	a1 38 62 94 00       	mov    0x946238,%eax
  801dc8:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801dce:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dd1:	39 c2                	cmp    %eax,%edx
  801dd3:	74 14                	je     801de9 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801dd5:	83 ec 04             	sub    $0x4,%esp
  801dd8:	68 f4 58 80 00       	push   $0x8058f4
  801ddd:	6a 26                	push   $0x26
  801ddf:	68 40 59 80 00       	push   $0x805940
  801de4:	e8 5d ff ff ff       	call   801d46 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801de9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801df0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801df7:	e9 c5 00 00 00       	jmp    801ec1 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801dfc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dff:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801e06:	8b 45 08             	mov    0x8(%ebp),%eax
  801e09:	01 d0                	add    %edx,%eax
  801e0b:	8b 00                	mov    (%eax),%eax
  801e0d:	85 c0                	test   %eax,%eax
  801e0f:	75 08                	jne    801e19 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801e11:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801e14:	e9 a5 00 00 00       	jmp    801ebe <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801e19:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e20:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801e27:	eb 69                	jmp    801e92 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801e29:	a1 38 62 94 00       	mov    0x946238,%eax
  801e2e:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801e34:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801e37:	89 d0                	mov    %edx,%eax
  801e39:	01 c0                	add    %eax,%eax
  801e3b:	01 d0                	add    %edx,%eax
  801e3d:	c1 e0 03             	shl    $0x3,%eax
  801e40:	01 c8                	add    %ecx,%eax
  801e42:	8a 40 04             	mov    0x4(%eax),%al
  801e45:	84 c0                	test   %al,%al
  801e47:	75 46                	jne    801e8f <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801e49:	a1 38 62 94 00       	mov    0x946238,%eax
  801e4e:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801e54:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801e57:	89 d0                	mov    %edx,%eax
  801e59:	01 c0                	add    %eax,%eax
  801e5b:	01 d0                	add    %edx,%eax
  801e5d:	c1 e0 03             	shl    $0x3,%eax
  801e60:	01 c8                	add    %ecx,%eax
  801e62:	8b 00                	mov    (%eax),%eax
  801e64:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801e67:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e6a:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801e6f:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801e71:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e74:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801e7b:	8b 45 08             	mov    0x8(%ebp),%eax
  801e7e:	01 c8                	add    %ecx,%eax
  801e80:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801e82:	39 c2                	cmp    %eax,%edx
  801e84:	75 09                	jne    801e8f <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801e86:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801e8d:	eb 15                	jmp    801ea4 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e8f:	ff 45 e8             	incl   -0x18(%ebp)
  801e92:	a1 38 62 94 00       	mov    0x946238,%eax
  801e97:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801e9d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ea0:	39 c2                	cmp    %eax,%edx
  801ea2:	77 85                	ja     801e29 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801ea4:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801ea8:	75 14                	jne    801ebe <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801eaa:	83 ec 04             	sub    $0x4,%esp
  801ead:	68 4c 59 80 00       	push   $0x80594c
  801eb2:	6a 3a                	push   $0x3a
  801eb4:	68 40 59 80 00       	push   $0x805940
  801eb9:	e8 88 fe ff ff       	call   801d46 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801ebe:	ff 45 f0             	incl   -0x10(%ebp)
  801ec1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ec4:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801ec7:	0f 8c 2f ff ff ff    	jl     801dfc <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801ecd:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801ed4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801edb:	eb 26                	jmp    801f03 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801edd:	a1 38 62 94 00       	mov    0x946238,%eax
  801ee2:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801ee8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801eeb:	89 d0                	mov    %edx,%eax
  801eed:	01 c0                	add    %eax,%eax
  801eef:	01 d0                	add    %edx,%eax
  801ef1:	c1 e0 03             	shl    $0x3,%eax
  801ef4:	01 c8                	add    %ecx,%eax
  801ef6:	8a 40 04             	mov    0x4(%eax),%al
  801ef9:	3c 01                	cmp    $0x1,%al
  801efb:	75 03                	jne    801f00 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801efd:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801f00:	ff 45 e0             	incl   -0x20(%ebp)
  801f03:	a1 38 62 94 00       	mov    0x946238,%eax
  801f08:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801f0e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f11:	39 c2                	cmp    %eax,%edx
  801f13:	77 c8                	ja     801edd <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801f15:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f18:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801f1b:	74 14                	je     801f31 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801f1d:	83 ec 04             	sub    $0x4,%esp
  801f20:	68 a0 59 80 00       	push   $0x8059a0
  801f25:	6a 44                	push   $0x44
  801f27:	68 40 59 80 00       	push   $0x805940
  801f2c:	e8 15 fe ff ff       	call   801d46 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801f31:	90                   	nop
  801f32:	c9                   	leave  
  801f33:	c3                   	ret    

00801f34 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801f34:	55                   	push   %ebp
  801f35:	89 e5                	mov    %esp,%ebp
  801f37:	53                   	push   %ebx
  801f38:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801f3b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f3e:	8b 00                	mov    (%eax),%eax
  801f40:	8d 48 01             	lea    0x1(%eax),%ecx
  801f43:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f46:	89 0a                	mov    %ecx,(%edx)
  801f48:	8b 55 08             	mov    0x8(%ebp),%edx
  801f4b:	88 d1                	mov    %dl,%cl
  801f4d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f50:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801f54:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f57:	8b 00                	mov    (%eax),%eax
  801f59:	3d ff 00 00 00       	cmp    $0xff,%eax
  801f5e:	75 30                	jne    801f90 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801f60:	8b 15 2c 63 a4 00    	mov    0xa4632c,%edx
  801f66:	a0 40 62 a4 00       	mov    0xa46240,%al
  801f6b:	0f b6 c0             	movzbl %al,%eax
  801f6e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801f71:	8b 09                	mov    (%ecx),%ecx
  801f73:	89 cb                	mov    %ecx,%ebx
  801f75:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801f78:	83 c1 08             	add    $0x8,%ecx
  801f7b:	52                   	push   %edx
  801f7c:	50                   	push   %eax
  801f7d:	53                   	push   %ebx
  801f7e:	51                   	push   %ecx
  801f7f:	e8 fd 1b 00 00       	call   803b81 <sys_cputs>
  801f84:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801f87:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f8a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801f90:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f93:	8b 40 04             	mov    0x4(%eax),%eax
  801f96:	8d 50 01             	lea    0x1(%eax),%edx
  801f99:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f9c:	89 50 04             	mov    %edx,0x4(%eax)
}
  801f9f:	90                   	nop
  801fa0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801fa3:	c9                   	leave  
  801fa4:	c3                   	ret    

00801fa5 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801fa5:	55                   	push   %ebp
  801fa6:	89 e5                	mov    %esp,%ebp
  801fa8:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801fae:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801fb5:	00 00 00 
	b.cnt = 0;
  801fb8:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801fbf:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801fc2:	ff 75 0c             	pushl  0xc(%ebp)
  801fc5:	ff 75 08             	pushl  0x8(%ebp)
  801fc8:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801fce:	50                   	push   %eax
  801fcf:	68 34 1f 80 00       	push   $0x801f34
  801fd4:	e8 5a 02 00 00       	call   802233 <vprintfmt>
  801fd9:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801fdc:	8b 15 2c 63 a4 00    	mov    0xa4632c,%edx
  801fe2:	a0 40 62 a4 00       	mov    0xa46240,%al
  801fe7:	0f b6 c0             	movzbl %al,%eax
  801fea:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801ff0:	52                   	push   %edx
  801ff1:	50                   	push   %eax
  801ff2:	51                   	push   %ecx
  801ff3:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801ff9:	83 c0 08             	add    $0x8,%eax
  801ffc:	50                   	push   %eax
  801ffd:	e8 7f 1b 00 00       	call   803b81 <sys_cputs>
  802002:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  802005:	c6 05 40 62 a4 00 00 	movb   $0x0,0xa46240
	return b.cnt;
  80200c:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  802012:	c9                   	leave  
  802013:	c3                   	ret    

00802014 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  802014:	55                   	push   %ebp
  802015:	89 e5                	mov    %esp,%ebp
  802017:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80201a:	c6 05 40 62 a4 00 01 	movb   $0x1,0xa46240
	va_start(ap, fmt);
  802021:	8d 45 0c             	lea    0xc(%ebp),%eax
  802024:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  802027:	8b 45 08             	mov    0x8(%ebp),%eax
  80202a:	83 ec 08             	sub    $0x8,%esp
  80202d:	ff 75 f4             	pushl  -0xc(%ebp)
  802030:	50                   	push   %eax
  802031:	e8 6f ff ff ff       	call   801fa5 <vcprintf>
  802036:	83 c4 10             	add    $0x10,%esp
  802039:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80203c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80203f:	c9                   	leave  
  802040:	c3                   	ret    

00802041 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  802041:	55                   	push   %ebp
  802042:	89 e5                	mov    %esp,%ebp
  802044:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  802047:	c6 05 40 62 a4 00 01 	movb   $0x1,0xa46240
	curTextClr = (textClr << 8) ; //set text color by the given value
  80204e:	8b 45 08             	mov    0x8(%ebp),%eax
  802051:	c1 e0 08             	shl    $0x8,%eax
  802054:	a3 2c 63 a4 00       	mov    %eax,0xa4632c
	va_start(ap, fmt);
  802059:	8d 45 0c             	lea    0xc(%ebp),%eax
  80205c:	83 c0 04             	add    $0x4,%eax
  80205f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  802062:	8b 45 0c             	mov    0xc(%ebp),%eax
  802065:	83 ec 08             	sub    $0x8,%esp
  802068:	ff 75 f4             	pushl  -0xc(%ebp)
  80206b:	50                   	push   %eax
  80206c:	e8 34 ff ff ff       	call   801fa5 <vcprintf>
  802071:	83 c4 10             	add    $0x10,%esp
  802074:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  802077:	c7 05 2c 63 a4 00 00 	movl   $0x700,0xa4632c
  80207e:	07 00 00 

	return cnt;
  802081:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802084:	c9                   	leave  
  802085:	c3                   	ret    

00802086 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  802086:	55                   	push   %ebp
  802087:	89 e5                	mov    %esp,%ebp
  802089:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80208c:	e8 34 1b 00 00       	call   803bc5 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  802091:	8d 45 0c             	lea    0xc(%ebp),%eax
  802094:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  802097:	8b 45 08             	mov    0x8(%ebp),%eax
  80209a:	83 ec 08             	sub    $0x8,%esp
  80209d:	ff 75 f4             	pushl  -0xc(%ebp)
  8020a0:	50                   	push   %eax
  8020a1:	e8 ff fe ff ff       	call   801fa5 <vcprintf>
  8020a6:	83 c4 10             	add    $0x10,%esp
  8020a9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8020ac:	e8 2e 1b 00 00       	call   803bdf <sys_unlock_cons>
	return cnt;
  8020b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8020b4:	c9                   	leave  
  8020b5:	c3                   	ret    

008020b6 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8020b6:	55                   	push   %ebp
  8020b7:	89 e5                	mov    %esp,%ebp
  8020b9:	53                   	push   %ebx
  8020ba:	83 ec 14             	sub    $0x14,%esp
  8020bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8020c0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8020c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8020c6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8020c9:	8b 45 18             	mov    0x18(%ebp),%eax
  8020cc:	ba 00 00 00 00       	mov    $0x0,%edx
  8020d1:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8020d4:	77 55                	ja     80212b <printnum+0x75>
  8020d6:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8020d9:	72 05                	jb     8020e0 <printnum+0x2a>
  8020db:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8020de:	77 4b                	ja     80212b <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8020e0:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8020e3:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8020e6:	8b 45 18             	mov    0x18(%ebp),%eax
  8020e9:	ba 00 00 00 00       	mov    $0x0,%edx
  8020ee:	52                   	push   %edx
  8020ef:	50                   	push   %eax
  8020f0:	ff 75 f4             	pushl  -0xc(%ebp)
  8020f3:	ff 75 f0             	pushl  -0x10(%ebp)
  8020f6:	e8 2d 28 00 00       	call   804928 <__udivdi3>
  8020fb:	83 c4 10             	add    $0x10,%esp
  8020fe:	83 ec 04             	sub    $0x4,%esp
  802101:	ff 75 20             	pushl  0x20(%ebp)
  802104:	53                   	push   %ebx
  802105:	ff 75 18             	pushl  0x18(%ebp)
  802108:	52                   	push   %edx
  802109:	50                   	push   %eax
  80210a:	ff 75 0c             	pushl  0xc(%ebp)
  80210d:	ff 75 08             	pushl  0x8(%ebp)
  802110:	e8 a1 ff ff ff       	call   8020b6 <printnum>
  802115:	83 c4 20             	add    $0x20,%esp
  802118:	eb 1a                	jmp    802134 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80211a:	83 ec 08             	sub    $0x8,%esp
  80211d:	ff 75 0c             	pushl  0xc(%ebp)
  802120:	ff 75 20             	pushl  0x20(%ebp)
  802123:	8b 45 08             	mov    0x8(%ebp),%eax
  802126:	ff d0                	call   *%eax
  802128:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80212b:	ff 4d 1c             	decl   0x1c(%ebp)
  80212e:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  802132:	7f e6                	jg     80211a <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  802134:	8b 4d 18             	mov    0x18(%ebp),%ecx
  802137:	bb 00 00 00 00       	mov    $0x0,%ebx
  80213c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80213f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802142:	53                   	push   %ebx
  802143:	51                   	push   %ecx
  802144:	52                   	push   %edx
  802145:	50                   	push   %eax
  802146:	e8 ed 28 00 00       	call   804a38 <__umoddi3>
  80214b:	83 c4 10             	add    $0x10,%esp
  80214e:	05 14 5c 80 00       	add    $0x805c14,%eax
  802153:	8a 00                	mov    (%eax),%al
  802155:	0f be c0             	movsbl %al,%eax
  802158:	83 ec 08             	sub    $0x8,%esp
  80215b:	ff 75 0c             	pushl  0xc(%ebp)
  80215e:	50                   	push   %eax
  80215f:	8b 45 08             	mov    0x8(%ebp),%eax
  802162:	ff d0                	call   *%eax
  802164:	83 c4 10             	add    $0x10,%esp
}
  802167:	90                   	nop
  802168:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80216b:	c9                   	leave  
  80216c:	c3                   	ret    

0080216d <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80216d:	55                   	push   %ebp
  80216e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802170:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802174:	7e 1c                	jle    802192 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  802176:	8b 45 08             	mov    0x8(%ebp),%eax
  802179:	8b 00                	mov    (%eax),%eax
  80217b:	8d 50 08             	lea    0x8(%eax),%edx
  80217e:	8b 45 08             	mov    0x8(%ebp),%eax
  802181:	89 10                	mov    %edx,(%eax)
  802183:	8b 45 08             	mov    0x8(%ebp),%eax
  802186:	8b 00                	mov    (%eax),%eax
  802188:	83 e8 08             	sub    $0x8,%eax
  80218b:	8b 50 04             	mov    0x4(%eax),%edx
  80218e:	8b 00                	mov    (%eax),%eax
  802190:	eb 40                	jmp    8021d2 <getuint+0x65>
	else if (lflag)
  802192:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802196:	74 1e                	je     8021b6 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802198:	8b 45 08             	mov    0x8(%ebp),%eax
  80219b:	8b 00                	mov    (%eax),%eax
  80219d:	8d 50 04             	lea    0x4(%eax),%edx
  8021a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a3:	89 10                	mov    %edx,(%eax)
  8021a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a8:	8b 00                	mov    (%eax),%eax
  8021aa:	83 e8 04             	sub    $0x4,%eax
  8021ad:	8b 00                	mov    (%eax),%eax
  8021af:	ba 00 00 00 00       	mov    $0x0,%edx
  8021b4:	eb 1c                	jmp    8021d2 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8021b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8021b9:	8b 00                	mov    (%eax),%eax
  8021bb:	8d 50 04             	lea    0x4(%eax),%edx
  8021be:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c1:	89 10                	mov    %edx,(%eax)
  8021c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c6:	8b 00                	mov    (%eax),%eax
  8021c8:	83 e8 04             	sub    $0x4,%eax
  8021cb:	8b 00                	mov    (%eax),%eax
  8021cd:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8021d2:	5d                   	pop    %ebp
  8021d3:	c3                   	ret    

008021d4 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8021d4:	55                   	push   %ebp
  8021d5:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8021d7:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8021db:	7e 1c                	jle    8021f9 <getint+0x25>
		return va_arg(*ap, long long);
  8021dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e0:	8b 00                	mov    (%eax),%eax
  8021e2:	8d 50 08             	lea    0x8(%eax),%edx
  8021e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e8:	89 10                	mov    %edx,(%eax)
  8021ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ed:	8b 00                	mov    (%eax),%eax
  8021ef:	83 e8 08             	sub    $0x8,%eax
  8021f2:	8b 50 04             	mov    0x4(%eax),%edx
  8021f5:	8b 00                	mov    (%eax),%eax
  8021f7:	eb 38                	jmp    802231 <getint+0x5d>
	else if (lflag)
  8021f9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8021fd:	74 1a                	je     802219 <getint+0x45>
		return va_arg(*ap, long);
  8021ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802202:	8b 00                	mov    (%eax),%eax
  802204:	8d 50 04             	lea    0x4(%eax),%edx
  802207:	8b 45 08             	mov    0x8(%ebp),%eax
  80220a:	89 10                	mov    %edx,(%eax)
  80220c:	8b 45 08             	mov    0x8(%ebp),%eax
  80220f:	8b 00                	mov    (%eax),%eax
  802211:	83 e8 04             	sub    $0x4,%eax
  802214:	8b 00                	mov    (%eax),%eax
  802216:	99                   	cltd   
  802217:	eb 18                	jmp    802231 <getint+0x5d>
	else
		return va_arg(*ap, int);
  802219:	8b 45 08             	mov    0x8(%ebp),%eax
  80221c:	8b 00                	mov    (%eax),%eax
  80221e:	8d 50 04             	lea    0x4(%eax),%edx
  802221:	8b 45 08             	mov    0x8(%ebp),%eax
  802224:	89 10                	mov    %edx,(%eax)
  802226:	8b 45 08             	mov    0x8(%ebp),%eax
  802229:	8b 00                	mov    (%eax),%eax
  80222b:	83 e8 04             	sub    $0x4,%eax
  80222e:	8b 00                	mov    (%eax),%eax
  802230:	99                   	cltd   
}
  802231:	5d                   	pop    %ebp
  802232:	c3                   	ret    

00802233 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  802233:	55                   	push   %ebp
  802234:	89 e5                	mov    %esp,%ebp
  802236:	56                   	push   %esi
  802237:	53                   	push   %ebx
  802238:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80223b:	eb 17                	jmp    802254 <vprintfmt+0x21>
			if (ch == '\0')
  80223d:	85 db                	test   %ebx,%ebx
  80223f:	0f 84 c1 03 00 00    	je     802606 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  802245:	83 ec 08             	sub    $0x8,%esp
  802248:	ff 75 0c             	pushl  0xc(%ebp)
  80224b:	53                   	push   %ebx
  80224c:	8b 45 08             	mov    0x8(%ebp),%eax
  80224f:	ff d0                	call   *%eax
  802251:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802254:	8b 45 10             	mov    0x10(%ebp),%eax
  802257:	8d 50 01             	lea    0x1(%eax),%edx
  80225a:	89 55 10             	mov    %edx,0x10(%ebp)
  80225d:	8a 00                	mov    (%eax),%al
  80225f:	0f b6 d8             	movzbl %al,%ebx
  802262:	83 fb 25             	cmp    $0x25,%ebx
  802265:	75 d6                	jne    80223d <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  802267:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80226b:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  802272:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802279:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  802280:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802287:	8b 45 10             	mov    0x10(%ebp),%eax
  80228a:	8d 50 01             	lea    0x1(%eax),%edx
  80228d:	89 55 10             	mov    %edx,0x10(%ebp)
  802290:	8a 00                	mov    (%eax),%al
  802292:	0f b6 d8             	movzbl %al,%ebx
  802295:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802298:	83 f8 5b             	cmp    $0x5b,%eax
  80229b:	0f 87 3d 03 00 00    	ja     8025de <vprintfmt+0x3ab>
  8022a1:	8b 04 85 38 5c 80 00 	mov    0x805c38(,%eax,4),%eax
  8022a8:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8022aa:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8022ae:	eb d7                	jmp    802287 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8022b0:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8022b4:	eb d1                	jmp    802287 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8022b6:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8022bd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8022c0:	89 d0                	mov    %edx,%eax
  8022c2:	c1 e0 02             	shl    $0x2,%eax
  8022c5:	01 d0                	add    %edx,%eax
  8022c7:	01 c0                	add    %eax,%eax
  8022c9:	01 d8                	add    %ebx,%eax
  8022cb:	83 e8 30             	sub    $0x30,%eax
  8022ce:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8022d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8022d4:	8a 00                	mov    (%eax),%al
  8022d6:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8022d9:	83 fb 2f             	cmp    $0x2f,%ebx
  8022dc:	7e 3e                	jle    80231c <vprintfmt+0xe9>
  8022de:	83 fb 39             	cmp    $0x39,%ebx
  8022e1:	7f 39                	jg     80231c <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8022e3:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8022e6:	eb d5                	jmp    8022bd <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8022e8:	8b 45 14             	mov    0x14(%ebp),%eax
  8022eb:	83 c0 04             	add    $0x4,%eax
  8022ee:	89 45 14             	mov    %eax,0x14(%ebp)
  8022f1:	8b 45 14             	mov    0x14(%ebp),%eax
  8022f4:	83 e8 04             	sub    $0x4,%eax
  8022f7:	8b 00                	mov    (%eax),%eax
  8022f9:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8022fc:	eb 1f                	jmp    80231d <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8022fe:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802302:	79 83                	jns    802287 <vprintfmt+0x54>
				width = 0;
  802304:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80230b:	e9 77 ff ff ff       	jmp    802287 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  802310:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  802317:	e9 6b ff ff ff       	jmp    802287 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80231c:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80231d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802321:	0f 89 60 ff ff ff    	jns    802287 <vprintfmt+0x54>
				width = precision, precision = -1;
  802327:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80232a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80232d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  802334:	e9 4e ff ff ff       	jmp    802287 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  802339:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80233c:	e9 46 ff ff ff       	jmp    802287 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  802341:	8b 45 14             	mov    0x14(%ebp),%eax
  802344:	83 c0 04             	add    $0x4,%eax
  802347:	89 45 14             	mov    %eax,0x14(%ebp)
  80234a:	8b 45 14             	mov    0x14(%ebp),%eax
  80234d:	83 e8 04             	sub    $0x4,%eax
  802350:	8b 00                	mov    (%eax),%eax
  802352:	83 ec 08             	sub    $0x8,%esp
  802355:	ff 75 0c             	pushl  0xc(%ebp)
  802358:	50                   	push   %eax
  802359:	8b 45 08             	mov    0x8(%ebp),%eax
  80235c:	ff d0                	call   *%eax
  80235e:	83 c4 10             	add    $0x10,%esp
			break;
  802361:	e9 9b 02 00 00       	jmp    802601 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  802366:	8b 45 14             	mov    0x14(%ebp),%eax
  802369:	83 c0 04             	add    $0x4,%eax
  80236c:	89 45 14             	mov    %eax,0x14(%ebp)
  80236f:	8b 45 14             	mov    0x14(%ebp),%eax
  802372:	83 e8 04             	sub    $0x4,%eax
  802375:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802377:	85 db                	test   %ebx,%ebx
  802379:	79 02                	jns    80237d <vprintfmt+0x14a>
				err = -err;
  80237b:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80237d:	83 fb 64             	cmp    $0x64,%ebx
  802380:	7f 0b                	jg     80238d <vprintfmt+0x15a>
  802382:	8b 34 9d 80 5a 80 00 	mov    0x805a80(,%ebx,4),%esi
  802389:	85 f6                	test   %esi,%esi
  80238b:	75 19                	jne    8023a6 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80238d:	53                   	push   %ebx
  80238e:	68 25 5c 80 00       	push   $0x805c25
  802393:	ff 75 0c             	pushl  0xc(%ebp)
  802396:	ff 75 08             	pushl  0x8(%ebp)
  802399:	e8 70 02 00 00       	call   80260e <printfmt>
  80239e:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8023a1:	e9 5b 02 00 00       	jmp    802601 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8023a6:	56                   	push   %esi
  8023a7:	68 2e 5c 80 00       	push   $0x805c2e
  8023ac:	ff 75 0c             	pushl  0xc(%ebp)
  8023af:	ff 75 08             	pushl  0x8(%ebp)
  8023b2:	e8 57 02 00 00       	call   80260e <printfmt>
  8023b7:	83 c4 10             	add    $0x10,%esp
			break;
  8023ba:	e9 42 02 00 00       	jmp    802601 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8023bf:	8b 45 14             	mov    0x14(%ebp),%eax
  8023c2:	83 c0 04             	add    $0x4,%eax
  8023c5:	89 45 14             	mov    %eax,0x14(%ebp)
  8023c8:	8b 45 14             	mov    0x14(%ebp),%eax
  8023cb:	83 e8 04             	sub    $0x4,%eax
  8023ce:	8b 30                	mov    (%eax),%esi
  8023d0:	85 f6                	test   %esi,%esi
  8023d2:	75 05                	jne    8023d9 <vprintfmt+0x1a6>
				p = "(null)";
  8023d4:	be 31 5c 80 00       	mov    $0x805c31,%esi
			if (width > 0 && padc != '-')
  8023d9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023dd:	7e 6d                	jle    80244c <vprintfmt+0x219>
  8023df:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8023e3:	74 67                	je     80244c <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8023e5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023e8:	83 ec 08             	sub    $0x8,%esp
  8023eb:	50                   	push   %eax
  8023ec:	56                   	push   %esi
  8023ed:	e8 1e 03 00 00       	call   802710 <strnlen>
  8023f2:	83 c4 10             	add    $0x10,%esp
  8023f5:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8023f8:	eb 16                	jmp    802410 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8023fa:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8023fe:	83 ec 08             	sub    $0x8,%esp
  802401:	ff 75 0c             	pushl  0xc(%ebp)
  802404:	50                   	push   %eax
  802405:	8b 45 08             	mov    0x8(%ebp),%eax
  802408:	ff d0                	call   *%eax
  80240a:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80240d:	ff 4d e4             	decl   -0x1c(%ebp)
  802410:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802414:	7f e4                	jg     8023fa <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802416:	eb 34                	jmp    80244c <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  802418:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80241c:	74 1c                	je     80243a <vprintfmt+0x207>
  80241e:	83 fb 1f             	cmp    $0x1f,%ebx
  802421:	7e 05                	jle    802428 <vprintfmt+0x1f5>
  802423:	83 fb 7e             	cmp    $0x7e,%ebx
  802426:	7e 12                	jle    80243a <vprintfmt+0x207>
					putch('?', putdat);
  802428:	83 ec 08             	sub    $0x8,%esp
  80242b:	ff 75 0c             	pushl  0xc(%ebp)
  80242e:	6a 3f                	push   $0x3f
  802430:	8b 45 08             	mov    0x8(%ebp),%eax
  802433:	ff d0                	call   *%eax
  802435:	83 c4 10             	add    $0x10,%esp
  802438:	eb 0f                	jmp    802449 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80243a:	83 ec 08             	sub    $0x8,%esp
  80243d:	ff 75 0c             	pushl  0xc(%ebp)
  802440:	53                   	push   %ebx
  802441:	8b 45 08             	mov    0x8(%ebp),%eax
  802444:	ff d0                	call   *%eax
  802446:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802449:	ff 4d e4             	decl   -0x1c(%ebp)
  80244c:	89 f0                	mov    %esi,%eax
  80244e:	8d 70 01             	lea    0x1(%eax),%esi
  802451:	8a 00                	mov    (%eax),%al
  802453:	0f be d8             	movsbl %al,%ebx
  802456:	85 db                	test   %ebx,%ebx
  802458:	74 24                	je     80247e <vprintfmt+0x24b>
  80245a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80245e:	78 b8                	js     802418 <vprintfmt+0x1e5>
  802460:	ff 4d e0             	decl   -0x20(%ebp)
  802463:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802467:	79 af                	jns    802418 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802469:	eb 13                	jmp    80247e <vprintfmt+0x24b>
				putch(' ', putdat);
  80246b:	83 ec 08             	sub    $0x8,%esp
  80246e:	ff 75 0c             	pushl  0xc(%ebp)
  802471:	6a 20                	push   $0x20
  802473:	8b 45 08             	mov    0x8(%ebp),%eax
  802476:	ff d0                	call   *%eax
  802478:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80247b:	ff 4d e4             	decl   -0x1c(%ebp)
  80247e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802482:	7f e7                	jg     80246b <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  802484:	e9 78 01 00 00       	jmp    802601 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802489:	83 ec 08             	sub    $0x8,%esp
  80248c:	ff 75 e8             	pushl  -0x18(%ebp)
  80248f:	8d 45 14             	lea    0x14(%ebp),%eax
  802492:	50                   	push   %eax
  802493:	e8 3c fd ff ff       	call   8021d4 <getint>
  802498:	83 c4 10             	add    $0x10,%esp
  80249b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80249e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8024a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024a4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8024a7:	85 d2                	test   %edx,%edx
  8024a9:	79 23                	jns    8024ce <vprintfmt+0x29b>
				putch('-', putdat);
  8024ab:	83 ec 08             	sub    $0x8,%esp
  8024ae:	ff 75 0c             	pushl  0xc(%ebp)
  8024b1:	6a 2d                	push   $0x2d
  8024b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8024b6:	ff d0                	call   *%eax
  8024b8:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8024bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024be:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8024c1:	f7 d8                	neg    %eax
  8024c3:	83 d2 00             	adc    $0x0,%edx
  8024c6:	f7 da                	neg    %edx
  8024c8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024cb:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8024ce:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8024d5:	e9 bc 00 00 00       	jmp    802596 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8024da:	83 ec 08             	sub    $0x8,%esp
  8024dd:	ff 75 e8             	pushl  -0x18(%ebp)
  8024e0:	8d 45 14             	lea    0x14(%ebp),%eax
  8024e3:	50                   	push   %eax
  8024e4:	e8 84 fc ff ff       	call   80216d <getuint>
  8024e9:	83 c4 10             	add    $0x10,%esp
  8024ec:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024ef:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8024f2:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8024f9:	e9 98 00 00 00       	jmp    802596 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8024fe:	83 ec 08             	sub    $0x8,%esp
  802501:	ff 75 0c             	pushl  0xc(%ebp)
  802504:	6a 58                	push   $0x58
  802506:	8b 45 08             	mov    0x8(%ebp),%eax
  802509:	ff d0                	call   *%eax
  80250b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80250e:	83 ec 08             	sub    $0x8,%esp
  802511:	ff 75 0c             	pushl  0xc(%ebp)
  802514:	6a 58                	push   $0x58
  802516:	8b 45 08             	mov    0x8(%ebp),%eax
  802519:	ff d0                	call   *%eax
  80251b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80251e:	83 ec 08             	sub    $0x8,%esp
  802521:	ff 75 0c             	pushl  0xc(%ebp)
  802524:	6a 58                	push   $0x58
  802526:	8b 45 08             	mov    0x8(%ebp),%eax
  802529:	ff d0                	call   *%eax
  80252b:	83 c4 10             	add    $0x10,%esp
			break;
  80252e:	e9 ce 00 00 00       	jmp    802601 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  802533:	83 ec 08             	sub    $0x8,%esp
  802536:	ff 75 0c             	pushl  0xc(%ebp)
  802539:	6a 30                	push   $0x30
  80253b:	8b 45 08             	mov    0x8(%ebp),%eax
  80253e:	ff d0                	call   *%eax
  802540:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  802543:	83 ec 08             	sub    $0x8,%esp
  802546:	ff 75 0c             	pushl  0xc(%ebp)
  802549:	6a 78                	push   $0x78
  80254b:	8b 45 08             	mov    0x8(%ebp),%eax
  80254e:	ff d0                	call   *%eax
  802550:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  802553:	8b 45 14             	mov    0x14(%ebp),%eax
  802556:	83 c0 04             	add    $0x4,%eax
  802559:	89 45 14             	mov    %eax,0x14(%ebp)
  80255c:	8b 45 14             	mov    0x14(%ebp),%eax
  80255f:	83 e8 04             	sub    $0x4,%eax
  802562:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802564:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802567:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80256e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802575:	eb 1f                	jmp    802596 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802577:	83 ec 08             	sub    $0x8,%esp
  80257a:	ff 75 e8             	pushl  -0x18(%ebp)
  80257d:	8d 45 14             	lea    0x14(%ebp),%eax
  802580:	50                   	push   %eax
  802581:	e8 e7 fb ff ff       	call   80216d <getuint>
  802586:	83 c4 10             	add    $0x10,%esp
  802589:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80258c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80258f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802596:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80259a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80259d:	83 ec 04             	sub    $0x4,%esp
  8025a0:	52                   	push   %edx
  8025a1:	ff 75 e4             	pushl  -0x1c(%ebp)
  8025a4:	50                   	push   %eax
  8025a5:	ff 75 f4             	pushl  -0xc(%ebp)
  8025a8:	ff 75 f0             	pushl  -0x10(%ebp)
  8025ab:	ff 75 0c             	pushl  0xc(%ebp)
  8025ae:	ff 75 08             	pushl  0x8(%ebp)
  8025b1:	e8 00 fb ff ff       	call   8020b6 <printnum>
  8025b6:	83 c4 20             	add    $0x20,%esp
			break;
  8025b9:	eb 46                	jmp    802601 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8025bb:	83 ec 08             	sub    $0x8,%esp
  8025be:	ff 75 0c             	pushl  0xc(%ebp)
  8025c1:	53                   	push   %ebx
  8025c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c5:	ff d0                	call   *%eax
  8025c7:	83 c4 10             	add    $0x10,%esp
			break;
  8025ca:	eb 35                	jmp    802601 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8025cc:	c6 05 40 62 a4 00 00 	movb   $0x0,0xa46240
			break;
  8025d3:	eb 2c                	jmp    802601 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8025d5:	c6 05 40 62 a4 00 01 	movb   $0x1,0xa46240
			break;
  8025dc:	eb 23                	jmp    802601 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8025de:	83 ec 08             	sub    $0x8,%esp
  8025e1:	ff 75 0c             	pushl  0xc(%ebp)
  8025e4:	6a 25                	push   $0x25
  8025e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e9:	ff d0                	call   *%eax
  8025eb:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8025ee:	ff 4d 10             	decl   0x10(%ebp)
  8025f1:	eb 03                	jmp    8025f6 <vprintfmt+0x3c3>
  8025f3:	ff 4d 10             	decl   0x10(%ebp)
  8025f6:	8b 45 10             	mov    0x10(%ebp),%eax
  8025f9:	48                   	dec    %eax
  8025fa:	8a 00                	mov    (%eax),%al
  8025fc:	3c 25                	cmp    $0x25,%al
  8025fe:	75 f3                	jne    8025f3 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  802600:	90                   	nop
		}
	}
  802601:	e9 35 fc ff ff       	jmp    80223b <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  802606:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  802607:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80260a:	5b                   	pop    %ebx
  80260b:	5e                   	pop    %esi
  80260c:	5d                   	pop    %ebp
  80260d:	c3                   	ret    

0080260e <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80260e:	55                   	push   %ebp
  80260f:	89 e5                	mov    %esp,%ebp
  802611:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  802614:	8d 45 10             	lea    0x10(%ebp),%eax
  802617:	83 c0 04             	add    $0x4,%eax
  80261a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80261d:	8b 45 10             	mov    0x10(%ebp),%eax
  802620:	ff 75 f4             	pushl  -0xc(%ebp)
  802623:	50                   	push   %eax
  802624:	ff 75 0c             	pushl  0xc(%ebp)
  802627:	ff 75 08             	pushl  0x8(%ebp)
  80262a:	e8 04 fc ff ff       	call   802233 <vprintfmt>
  80262f:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  802632:	90                   	nop
  802633:	c9                   	leave  
  802634:	c3                   	ret    

00802635 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  802635:	55                   	push   %ebp
  802636:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  802638:	8b 45 0c             	mov    0xc(%ebp),%eax
  80263b:	8b 40 08             	mov    0x8(%eax),%eax
  80263e:	8d 50 01             	lea    0x1(%eax),%edx
  802641:	8b 45 0c             	mov    0xc(%ebp),%eax
  802644:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  802647:	8b 45 0c             	mov    0xc(%ebp),%eax
  80264a:	8b 10                	mov    (%eax),%edx
  80264c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80264f:	8b 40 04             	mov    0x4(%eax),%eax
  802652:	39 c2                	cmp    %eax,%edx
  802654:	73 12                	jae    802668 <sprintputch+0x33>
		*b->buf++ = ch;
  802656:	8b 45 0c             	mov    0xc(%ebp),%eax
  802659:	8b 00                	mov    (%eax),%eax
  80265b:	8d 48 01             	lea    0x1(%eax),%ecx
  80265e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802661:	89 0a                	mov    %ecx,(%edx)
  802663:	8b 55 08             	mov    0x8(%ebp),%edx
  802666:	88 10                	mov    %dl,(%eax)
}
  802668:	90                   	nop
  802669:	5d                   	pop    %ebp
  80266a:	c3                   	ret    

0080266b <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80266b:	55                   	push   %ebp
  80266c:	89 e5                	mov    %esp,%ebp
  80266e:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802671:	8b 45 08             	mov    0x8(%ebp),%eax
  802674:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802677:	8b 45 0c             	mov    0xc(%ebp),%eax
  80267a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80267d:	8b 45 08             	mov    0x8(%ebp),%eax
  802680:	01 d0                	add    %edx,%eax
  802682:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802685:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80268c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802690:	74 06                	je     802698 <vsnprintf+0x2d>
  802692:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802696:	7f 07                	jg     80269f <vsnprintf+0x34>
		return -E_INVAL;
  802698:	b8 03 00 00 00       	mov    $0x3,%eax
  80269d:	eb 20                	jmp    8026bf <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80269f:	ff 75 14             	pushl  0x14(%ebp)
  8026a2:	ff 75 10             	pushl  0x10(%ebp)
  8026a5:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8026a8:	50                   	push   %eax
  8026a9:	68 35 26 80 00       	push   $0x802635
  8026ae:	e8 80 fb ff ff       	call   802233 <vprintfmt>
  8026b3:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8026b6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026b9:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8026bc:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8026bf:	c9                   	leave  
  8026c0:	c3                   	ret    

008026c1 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8026c1:	55                   	push   %ebp
  8026c2:	89 e5                	mov    %esp,%ebp
  8026c4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8026c7:	8d 45 10             	lea    0x10(%ebp),%eax
  8026ca:	83 c0 04             	add    $0x4,%eax
  8026cd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8026d0:	8b 45 10             	mov    0x10(%ebp),%eax
  8026d3:	ff 75 f4             	pushl  -0xc(%ebp)
  8026d6:	50                   	push   %eax
  8026d7:	ff 75 0c             	pushl  0xc(%ebp)
  8026da:	ff 75 08             	pushl  0x8(%ebp)
  8026dd:	e8 89 ff ff ff       	call   80266b <vsnprintf>
  8026e2:	83 c4 10             	add    $0x10,%esp
  8026e5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8026e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8026eb:	c9                   	leave  
  8026ec:	c3                   	ret    

008026ed <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8026ed:	55                   	push   %ebp
  8026ee:	89 e5                	mov    %esp,%ebp
  8026f0:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8026f3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8026fa:	eb 06                	jmp    802702 <strlen+0x15>
		n++;
  8026fc:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8026ff:	ff 45 08             	incl   0x8(%ebp)
  802702:	8b 45 08             	mov    0x8(%ebp),%eax
  802705:	8a 00                	mov    (%eax),%al
  802707:	84 c0                	test   %al,%al
  802709:	75 f1                	jne    8026fc <strlen+0xf>
		n++;
	return n;
  80270b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80270e:	c9                   	leave  
  80270f:	c3                   	ret    

00802710 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  802710:	55                   	push   %ebp
  802711:	89 e5                	mov    %esp,%ebp
  802713:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802716:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80271d:	eb 09                	jmp    802728 <strnlen+0x18>
		n++;
  80271f:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802722:	ff 45 08             	incl   0x8(%ebp)
  802725:	ff 4d 0c             	decl   0xc(%ebp)
  802728:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80272c:	74 09                	je     802737 <strnlen+0x27>
  80272e:	8b 45 08             	mov    0x8(%ebp),%eax
  802731:	8a 00                	mov    (%eax),%al
  802733:	84 c0                	test   %al,%al
  802735:	75 e8                	jne    80271f <strnlen+0xf>
		n++;
	return n;
  802737:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80273a:	c9                   	leave  
  80273b:	c3                   	ret    

0080273c <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80273c:	55                   	push   %ebp
  80273d:	89 e5                	mov    %esp,%ebp
  80273f:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  802742:	8b 45 08             	mov    0x8(%ebp),%eax
  802745:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  802748:	90                   	nop
  802749:	8b 45 08             	mov    0x8(%ebp),%eax
  80274c:	8d 50 01             	lea    0x1(%eax),%edx
  80274f:	89 55 08             	mov    %edx,0x8(%ebp)
  802752:	8b 55 0c             	mov    0xc(%ebp),%edx
  802755:	8d 4a 01             	lea    0x1(%edx),%ecx
  802758:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80275b:	8a 12                	mov    (%edx),%dl
  80275d:	88 10                	mov    %dl,(%eax)
  80275f:	8a 00                	mov    (%eax),%al
  802761:	84 c0                	test   %al,%al
  802763:	75 e4                	jne    802749 <strcpy+0xd>
		/* do nothing */;
	return ret;
  802765:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802768:	c9                   	leave  
  802769:	c3                   	ret    

0080276a <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80276a:	55                   	push   %ebp
  80276b:	89 e5                	mov    %esp,%ebp
  80276d:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802770:	8b 45 08             	mov    0x8(%ebp),%eax
  802773:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802776:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80277d:	eb 1f                	jmp    80279e <strncpy+0x34>
		*dst++ = *src;
  80277f:	8b 45 08             	mov    0x8(%ebp),%eax
  802782:	8d 50 01             	lea    0x1(%eax),%edx
  802785:	89 55 08             	mov    %edx,0x8(%ebp)
  802788:	8b 55 0c             	mov    0xc(%ebp),%edx
  80278b:	8a 12                	mov    (%edx),%dl
  80278d:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80278f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802792:	8a 00                	mov    (%eax),%al
  802794:	84 c0                	test   %al,%al
  802796:	74 03                	je     80279b <strncpy+0x31>
			src++;
  802798:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80279b:	ff 45 fc             	incl   -0x4(%ebp)
  80279e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027a1:	3b 45 10             	cmp    0x10(%ebp),%eax
  8027a4:	72 d9                	jb     80277f <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8027a6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8027a9:	c9                   	leave  
  8027aa:	c3                   	ret    

008027ab <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8027ab:	55                   	push   %ebp
  8027ac:	89 e5                	mov    %esp,%ebp
  8027ae:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8027b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8027b7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8027bb:	74 30                	je     8027ed <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8027bd:	eb 16                	jmp    8027d5 <strlcpy+0x2a>
			*dst++ = *src++;
  8027bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c2:	8d 50 01             	lea    0x1(%eax),%edx
  8027c5:	89 55 08             	mov    %edx,0x8(%ebp)
  8027c8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027cb:	8d 4a 01             	lea    0x1(%edx),%ecx
  8027ce:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8027d1:	8a 12                	mov    (%edx),%dl
  8027d3:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8027d5:	ff 4d 10             	decl   0x10(%ebp)
  8027d8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8027dc:	74 09                	je     8027e7 <strlcpy+0x3c>
  8027de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027e1:	8a 00                	mov    (%eax),%al
  8027e3:	84 c0                	test   %al,%al
  8027e5:	75 d8                	jne    8027bf <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8027e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ea:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8027ed:	8b 55 08             	mov    0x8(%ebp),%edx
  8027f0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027f3:	29 c2                	sub    %eax,%edx
  8027f5:	89 d0                	mov    %edx,%eax
}
  8027f7:	c9                   	leave  
  8027f8:	c3                   	ret    

008027f9 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8027f9:	55                   	push   %ebp
  8027fa:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8027fc:	eb 06                	jmp    802804 <strcmp+0xb>
		p++, q++;
  8027fe:	ff 45 08             	incl   0x8(%ebp)
  802801:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  802804:	8b 45 08             	mov    0x8(%ebp),%eax
  802807:	8a 00                	mov    (%eax),%al
  802809:	84 c0                	test   %al,%al
  80280b:	74 0e                	je     80281b <strcmp+0x22>
  80280d:	8b 45 08             	mov    0x8(%ebp),%eax
  802810:	8a 10                	mov    (%eax),%dl
  802812:	8b 45 0c             	mov    0xc(%ebp),%eax
  802815:	8a 00                	mov    (%eax),%al
  802817:	38 c2                	cmp    %al,%dl
  802819:	74 e3                	je     8027fe <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80281b:	8b 45 08             	mov    0x8(%ebp),%eax
  80281e:	8a 00                	mov    (%eax),%al
  802820:	0f b6 d0             	movzbl %al,%edx
  802823:	8b 45 0c             	mov    0xc(%ebp),%eax
  802826:	8a 00                	mov    (%eax),%al
  802828:	0f b6 c0             	movzbl %al,%eax
  80282b:	29 c2                	sub    %eax,%edx
  80282d:	89 d0                	mov    %edx,%eax
}
  80282f:	5d                   	pop    %ebp
  802830:	c3                   	ret    

00802831 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802831:	55                   	push   %ebp
  802832:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802834:	eb 09                	jmp    80283f <strncmp+0xe>
		n--, p++, q++;
  802836:	ff 4d 10             	decl   0x10(%ebp)
  802839:	ff 45 08             	incl   0x8(%ebp)
  80283c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80283f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802843:	74 17                	je     80285c <strncmp+0x2b>
  802845:	8b 45 08             	mov    0x8(%ebp),%eax
  802848:	8a 00                	mov    (%eax),%al
  80284a:	84 c0                	test   %al,%al
  80284c:	74 0e                	je     80285c <strncmp+0x2b>
  80284e:	8b 45 08             	mov    0x8(%ebp),%eax
  802851:	8a 10                	mov    (%eax),%dl
  802853:	8b 45 0c             	mov    0xc(%ebp),%eax
  802856:	8a 00                	mov    (%eax),%al
  802858:	38 c2                	cmp    %al,%dl
  80285a:	74 da                	je     802836 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80285c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802860:	75 07                	jne    802869 <strncmp+0x38>
		return 0;
  802862:	b8 00 00 00 00       	mov    $0x0,%eax
  802867:	eb 14                	jmp    80287d <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802869:	8b 45 08             	mov    0x8(%ebp),%eax
  80286c:	8a 00                	mov    (%eax),%al
  80286e:	0f b6 d0             	movzbl %al,%edx
  802871:	8b 45 0c             	mov    0xc(%ebp),%eax
  802874:	8a 00                	mov    (%eax),%al
  802876:	0f b6 c0             	movzbl %al,%eax
  802879:	29 c2                	sub    %eax,%edx
  80287b:	89 d0                	mov    %edx,%eax
}
  80287d:	5d                   	pop    %ebp
  80287e:	c3                   	ret    

0080287f <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80287f:	55                   	push   %ebp
  802880:	89 e5                	mov    %esp,%ebp
  802882:	83 ec 04             	sub    $0x4,%esp
  802885:	8b 45 0c             	mov    0xc(%ebp),%eax
  802888:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80288b:	eb 12                	jmp    80289f <strchr+0x20>
		if (*s == c)
  80288d:	8b 45 08             	mov    0x8(%ebp),%eax
  802890:	8a 00                	mov    (%eax),%al
  802892:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802895:	75 05                	jne    80289c <strchr+0x1d>
			return (char *) s;
  802897:	8b 45 08             	mov    0x8(%ebp),%eax
  80289a:	eb 11                	jmp    8028ad <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80289c:	ff 45 08             	incl   0x8(%ebp)
  80289f:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a2:	8a 00                	mov    (%eax),%al
  8028a4:	84 c0                	test   %al,%al
  8028a6:	75 e5                	jne    80288d <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8028a8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8028ad:	c9                   	leave  
  8028ae:	c3                   	ret    

008028af <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8028af:	55                   	push   %ebp
  8028b0:	89 e5                	mov    %esp,%ebp
  8028b2:	83 ec 04             	sub    $0x4,%esp
  8028b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028b8:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8028bb:	eb 0d                	jmp    8028ca <strfind+0x1b>
		if (*s == c)
  8028bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8028c0:	8a 00                	mov    (%eax),%al
  8028c2:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8028c5:	74 0e                	je     8028d5 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8028c7:	ff 45 08             	incl   0x8(%ebp)
  8028ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8028cd:	8a 00                	mov    (%eax),%al
  8028cf:	84 c0                	test   %al,%al
  8028d1:	75 ea                	jne    8028bd <strfind+0xe>
  8028d3:	eb 01                	jmp    8028d6 <strfind+0x27>
		if (*s == c)
			break;
  8028d5:	90                   	nop
	return (char *) s;
  8028d6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8028d9:	c9                   	leave  
  8028da:	c3                   	ret    

008028db <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8028db:	55                   	push   %ebp
  8028dc:	89 e5                	mov    %esp,%ebp
  8028de:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8028e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8028e7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8028eb:	76 63                	jbe    802950 <memset+0x75>
		uint64 data_block = c;
  8028ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028f0:	99                   	cltd   
  8028f1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8028f4:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8028f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028fa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028fd:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802901:	c1 e0 08             	shl    $0x8,%eax
  802904:	09 45 f0             	or     %eax,-0x10(%ebp)
  802907:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80290a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80290d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802910:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802914:	c1 e0 10             	shl    $0x10,%eax
  802917:	09 45 f0             	or     %eax,-0x10(%ebp)
  80291a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80291d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802920:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802923:	89 c2                	mov    %eax,%edx
  802925:	b8 00 00 00 00       	mov    $0x0,%eax
  80292a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80292d:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802930:	eb 18                	jmp    80294a <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802932:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802935:	8d 41 08             	lea    0x8(%ecx),%eax
  802938:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80293b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80293e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802941:	89 01                	mov    %eax,(%ecx)
  802943:	89 51 04             	mov    %edx,0x4(%ecx)
  802946:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80294a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80294e:	77 e2                	ja     802932 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802950:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802954:	74 23                	je     802979 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802956:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802959:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80295c:	eb 0e                	jmp    80296c <memset+0x91>
			*p8++ = (uint8)c;
  80295e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802961:	8d 50 01             	lea    0x1(%eax),%edx
  802964:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802967:	8b 55 0c             	mov    0xc(%ebp),%edx
  80296a:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80296c:	8b 45 10             	mov    0x10(%ebp),%eax
  80296f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802972:	89 55 10             	mov    %edx,0x10(%ebp)
  802975:	85 c0                	test   %eax,%eax
  802977:	75 e5                	jne    80295e <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802979:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80297c:	c9                   	leave  
  80297d:	c3                   	ret    

0080297e <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80297e:	55                   	push   %ebp
  80297f:	89 e5                	mov    %esp,%ebp
  802981:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802984:	8b 45 0c             	mov    0xc(%ebp),%eax
  802987:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80298a:	8b 45 08             	mov    0x8(%ebp),%eax
  80298d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802990:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802994:	76 24                	jbe    8029ba <memcpy+0x3c>
		while(n >= 8){
  802996:	eb 1c                	jmp    8029b4 <memcpy+0x36>
			*d64 = *s64;
  802998:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80299b:	8b 50 04             	mov    0x4(%eax),%edx
  80299e:	8b 00                	mov    (%eax),%eax
  8029a0:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8029a3:	89 01                	mov    %eax,(%ecx)
  8029a5:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8029a8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8029ac:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8029b0:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8029b4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8029b8:	77 de                	ja     802998 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8029ba:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8029be:	74 31                	je     8029f1 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8029c0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029c3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8029c6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029c9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8029cc:	eb 16                	jmp    8029e4 <memcpy+0x66>
			*d8++ = *s8++;
  8029ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029d1:	8d 50 01             	lea    0x1(%eax),%edx
  8029d4:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8029d7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029da:	8d 4a 01             	lea    0x1(%edx),%ecx
  8029dd:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8029e0:	8a 12                	mov    (%edx),%dl
  8029e2:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8029e4:	8b 45 10             	mov    0x10(%ebp),%eax
  8029e7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8029ea:	89 55 10             	mov    %edx,0x10(%ebp)
  8029ed:	85 c0                	test   %eax,%eax
  8029ef:	75 dd                	jne    8029ce <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8029f1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8029f4:	c9                   	leave  
  8029f5:	c3                   	ret    

008029f6 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8029f6:	55                   	push   %ebp
  8029f7:	89 e5                	mov    %esp,%ebp
  8029f9:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8029fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029ff:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802a02:	8b 45 08             	mov    0x8(%ebp),%eax
  802a05:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802a08:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a0b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802a0e:	73 50                	jae    802a60 <memmove+0x6a>
  802a10:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802a13:	8b 45 10             	mov    0x10(%ebp),%eax
  802a16:	01 d0                	add    %edx,%eax
  802a18:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802a1b:	76 43                	jbe    802a60 <memmove+0x6a>
		s += n;
  802a1d:	8b 45 10             	mov    0x10(%ebp),%eax
  802a20:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802a23:	8b 45 10             	mov    0x10(%ebp),%eax
  802a26:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802a29:	eb 10                	jmp    802a3b <memmove+0x45>
			*--d = *--s;
  802a2b:	ff 4d f8             	decl   -0x8(%ebp)
  802a2e:	ff 4d fc             	decl   -0x4(%ebp)
  802a31:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a34:	8a 10                	mov    (%eax),%dl
  802a36:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a39:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802a3b:	8b 45 10             	mov    0x10(%ebp),%eax
  802a3e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a41:	89 55 10             	mov    %edx,0x10(%ebp)
  802a44:	85 c0                	test   %eax,%eax
  802a46:	75 e3                	jne    802a2b <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802a48:	eb 23                	jmp    802a6d <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802a4a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a4d:	8d 50 01             	lea    0x1(%eax),%edx
  802a50:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802a53:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802a56:	8d 4a 01             	lea    0x1(%edx),%ecx
  802a59:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802a5c:	8a 12                	mov    (%edx),%dl
  802a5e:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802a60:	8b 45 10             	mov    0x10(%ebp),%eax
  802a63:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a66:	89 55 10             	mov    %edx,0x10(%ebp)
  802a69:	85 c0                	test   %eax,%eax
  802a6b:	75 dd                	jne    802a4a <memmove+0x54>
			*d++ = *s++;

	return dst;
  802a6d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802a70:	c9                   	leave  
  802a71:	c3                   	ret    

00802a72 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802a72:	55                   	push   %ebp
  802a73:	89 e5                	mov    %esp,%ebp
  802a75:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802a78:	8b 45 08             	mov    0x8(%ebp),%eax
  802a7b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802a7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a81:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802a84:	eb 2a                	jmp    802ab0 <memcmp+0x3e>
		if (*s1 != *s2)
  802a86:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a89:	8a 10                	mov    (%eax),%dl
  802a8b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a8e:	8a 00                	mov    (%eax),%al
  802a90:	38 c2                	cmp    %al,%dl
  802a92:	74 16                	je     802aaa <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802a94:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a97:	8a 00                	mov    (%eax),%al
  802a99:	0f b6 d0             	movzbl %al,%edx
  802a9c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a9f:	8a 00                	mov    (%eax),%al
  802aa1:	0f b6 c0             	movzbl %al,%eax
  802aa4:	29 c2                	sub    %eax,%edx
  802aa6:	89 d0                	mov    %edx,%eax
  802aa8:	eb 18                	jmp    802ac2 <memcmp+0x50>
		s1++, s2++;
  802aaa:	ff 45 fc             	incl   -0x4(%ebp)
  802aad:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802ab0:	8b 45 10             	mov    0x10(%ebp),%eax
  802ab3:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ab6:	89 55 10             	mov    %edx,0x10(%ebp)
  802ab9:	85 c0                	test   %eax,%eax
  802abb:	75 c9                	jne    802a86 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802abd:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802ac2:	c9                   	leave  
  802ac3:	c3                   	ret    

00802ac4 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802ac4:	55                   	push   %ebp
  802ac5:	89 e5                	mov    %esp,%ebp
  802ac7:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802aca:	8b 55 08             	mov    0x8(%ebp),%edx
  802acd:	8b 45 10             	mov    0x10(%ebp),%eax
  802ad0:	01 d0                	add    %edx,%eax
  802ad2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802ad5:	eb 15                	jmp    802aec <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802ad7:	8b 45 08             	mov    0x8(%ebp),%eax
  802ada:	8a 00                	mov    (%eax),%al
  802adc:	0f b6 d0             	movzbl %al,%edx
  802adf:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ae2:	0f b6 c0             	movzbl %al,%eax
  802ae5:	39 c2                	cmp    %eax,%edx
  802ae7:	74 0d                	je     802af6 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802ae9:	ff 45 08             	incl   0x8(%ebp)
  802aec:	8b 45 08             	mov    0x8(%ebp),%eax
  802aef:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802af2:	72 e3                	jb     802ad7 <memfind+0x13>
  802af4:	eb 01                	jmp    802af7 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802af6:	90                   	nop
	return (void *) s;
  802af7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802afa:	c9                   	leave  
  802afb:	c3                   	ret    

00802afc <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802afc:	55                   	push   %ebp
  802afd:	89 e5                	mov    %esp,%ebp
  802aff:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802b02:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802b09:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802b10:	eb 03                	jmp    802b15 <strtol+0x19>
		s++;
  802b12:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802b15:	8b 45 08             	mov    0x8(%ebp),%eax
  802b18:	8a 00                	mov    (%eax),%al
  802b1a:	3c 20                	cmp    $0x20,%al
  802b1c:	74 f4                	je     802b12 <strtol+0x16>
  802b1e:	8b 45 08             	mov    0x8(%ebp),%eax
  802b21:	8a 00                	mov    (%eax),%al
  802b23:	3c 09                	cmp    $0x9,%al
  802b25:	74 eb                	je     802b12 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802b27:	8b 45 08             	mov    0x8(%ebp),%eax
  802b2a:	8a 00                	mov    (%eax),%al
  802b2c:	3c 2b                	cmp    $0x2b,%al
  802b2e:	75 05                	jne    802b35 <strtol+0x39>
		s++;
  802b30:	ff 45 08             	incl   0x8(%ebp)
  802b33:	eb 13                	jmp    802b48 <strtol+0x4c>
	else if (*s == '-')
  802b35:	8b 45 08             	mov    0x8(%ebp),%eax
  802b38:	8a 00                	mov    (%eax),%al
  802b3a:	3c 2d                	cmp    $0x2d,%al
  802b3c:	75 0a                	jne    802b48 <strtol+0x4c>
		s++, neg = 1;
  802b3e:	ff 45 08             	incl   0x8(%ebp)
  802b41:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802b48:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b4c:	74 06                	je     802b54 <strtol+0x58>
  802b4e:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802b52:	75 20                	jne    802b74 <strtol+0x78>
  802b54:	8b 45 08             	mov    0x8(%ebp),%eax
  802b57:	8a 00                	mov    (%eax),%al
  802b59:	3c 30                	cmp    $0x30,%al
  802b5b:	75 17                	jne    802b74 <strtol+0x78>
  802b5d:	8b 45 08             	mov    0x8(%ebp),%eax
  802b60:	40                   	inc    %eax
  802b61:	8a 00                	mov    (%eax),%al
  802b63:	3c 78                	cmp    $0x78,%al
  802b65:	75 0d                	jne    802b74 <strtol+0x78>
		s += 2, base = 16;
  802b67:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802b6b:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802b72:	eb 28                	jmp    802b9c <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802b74:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b78:	75 15                	jne    802b8f <strtol+0x93>
  802b7a:	8b 45 08             	mov    0x8(%ebp),%eax
  802b7d:	8a 00                	mov    (%eax),%al
  802b7f:	3c 30                	cmp    $0x30,%al
  802b81:	75 0c                	jne    802b8f <strtol+0x93>
		s++, base = 8;
  802b83:	ff 45 08             	incl   0x8(%ebp)
  802b86:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802b8d:	eb 0d                	jmp    802b9c <strtol+0xa0>
	else if (base == 0)
  802b8f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b93:	75 07                	jne    802b9c <strtol+0xa0>
		base = 10;
  802b95:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802b9c:	8b 45 08             	mov    0x8(%ebp),%eax
  802b9f:	8a 00                	mov    (%eax),%al
  802ba1:	3c 2f                	cmp    $0x2f,%al
  802ba3:	7e 19                	jle    802bbe <strtol+0xc2>
  802ba5:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba8:	8a 00                	mov    (%eax),%al
  802baa:	3c 39                	cmp    $0x39,%al
  802bac:	7f 10                	jg     802bbe <strtol+0xc2>
			dig = *s - '0';
  802bae:	8b 45 08             	mov    0x8(%ebp),%eax
  802bb1:	8a 00                	mov    (%eax),%al
  802bb3:	0f be c0             	movsbl %al,%eax
  802bb6:	83 e8 30             	sub    $0x30,%eax
  802bb9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802bbc:	eb 42                	jmp    802c00 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802bbe:	8b 45 08             	mov    0x8(%ebp),%eax
  802bc1:	8a 00                	mov    (%eax),%al
  802bc3:	3c 60                	cmp    $0x60,%al
  802bc5:	7e 19                	jle    802be0 <strtol+0xe4>
  802bc7:	8b 45 08             	mov    0x8(%ebp),%eax
  802bca:	8a 00                	mov    (%eax),%al
  802bcc:	3c 7a                	cmp    $0x7a,%al
  802bce:	7f 10                	jg     802be0 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802bd0:	8b 45 08             	mov    0x8(%ebp),%eax
  802bd3:	8a 00                	mov    (%eax),%al
  802bd5:	0f be c0             	movsbl %al,%eax
  802bd8:	83 e8 57             	sub    $0x57,%eax
  802bdb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802bde:	eb 20                	jmp    802c00 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802be0:	8b 45 08             	mov    0x8(%ebp),%eax
  802be3:	8a 00                	mov    (%eax),%al
  802be5:	3c 40                	cmp    $0x40,%al
  802be7:	7e 39                	jle    802c22 <strtol+0x126>
  802be9:	8b 45 08             	mov    0x8(%ebp),%eax
  802bec:	8a 00                	mov    (%eax),%al
  802bee:	3c 5a                	cmp    $0x5a,%al
  802bf0:	7f 30                	jg     802c22 <strtol+0x126>
			dig = *s - 'A' + 10;
  802bf2:	8b 45 08             	mov    0x8(%ebp),%eax
  802bf5:	8a 00                	mov    (%eax),%al
  802bf7:	0f be c0             	movsbl %al,%eax
  802bfa:	83 e8 37             	sub    $0x37,%eax
  802bfd:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802c00:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c03:	3b 45 10             	cmp    0x10(%ebp),%eax
  802c06:	7d 19                	jge    802c21 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802c08:	ff 45 08             	incl   0x8(%ebp)
  802c0b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c0e:	0f af 45 10          	imul   0x10(%ebp),%eax
  802c12:	89 c2                	mov    %eax,%edx
  802c14:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c17:	01 d0                	add    %edx,%eax
  802c19:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802c1c:	e9 7b ff ff ff       	jmp    802b9c <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802c21:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802c22:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802c26:	74 08                	je     802c30 <strtol+0x134>
		*endptr = (char *) s;
  802c28:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c2b:	8b 55 08             	mov    0x8(%ebp),%edx
  802c2e:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802c30:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802c34:	74 07                	je     802c3d <strtol+0x141>
  802c36:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c39:	f7 d8                	neg    %eax
  802c3b:	eb 03                	jmp    802c40 <strtol+0x144>
  802c3d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802c40:	c9                   	leave  
  802c41:	c3                   	ret    

00802c42 <ltostr>:

void
ltostr(long value, char *str)
{
  802c42:	55                   	push   %ebp
  802c43:	89 e5                	mov    %esp,%ebp
  802c45:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802c48:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802c4f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802c56:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c5a:	79 13                	jns    802c6f <ltostr+0x2d>
	{
		neg = 1;
  802c5c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802c63:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c66:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802c69:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802c6c:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802c6f:	8b 45 08             	mov    0x8(%ebp),%eax
  802c72:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802c77:	99                   	cltd   
  802c78:	f7 f9                	idiv   %ecx
  802c7a:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802c7d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c80:	8d 50 01             	lea    0x1(%eax),%edx
  802c83:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802c86:	89 c2                	mov    %eax,%edx
  802c88:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c8b:	01 d0                	add    %edx,%eax
  802c8d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c90:	83 c2 30             	add    $0x30,%edx
  802c93:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802c95:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802c98:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802c9d:	f7 e9                	imul   %ecx
  802c9f:	c1 fa 02             	sar    $0x2,%edx
  802ca2:	89 c8                	mov    %ecx,%eax
  802ca4:	c1 f8 1f             	sar    $0x1f,%eax
  802ca7:	29 c2                	sub    %eax,%edx
  802ca9:	89 d0                	mov    %edx,%eax
  802cab:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802cae:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802cb2:	75 bb                	jne    802c6f <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802cb4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802cbb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cbe:	48                   	dec    %eax
  802cbf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802cc2:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802cc6:	74 3d                	je     802d05 <ltostr+0xc3>
		start = 1 ;
  802cc8:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802ccf:	eb 34                	jmp    802d05 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802cd1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802cd4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cd7:	01 d0                	add    %edx,%eax
  802cd9:	8a 00                	mov    (%eax),%al
  802cdb:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802cde:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ce1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ce4:	01 c2                	add    %eax,%edx
  802ce6:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802ce9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cec:	01 c8                	add    %ecx,%eax
  802cee:	8a 00                	mov    (%eax),%al
  802cf0:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802cf2:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802cf5:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cf8:	01 c2                	add    %eax,%edx
  802cfa:	8a 45 eb             	mov    -0x15(%ebp),%al
  802cfd:	88 02                	mov    %al,(%edx)
		start++ ;
  802cff:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802d02:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802d05:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d08:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802d0b:	7c c4                	jl     802cd1 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802d0d:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802d10:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d13:	01 d0                	add    %edx,%eax
  802d15:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802d18:	90                   	nop
  802d19:	c9                   	leave  
  802d1a:	c3                   	ret    

00802d1b <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802d1b:	55                   	push   %ebp
  802d1c:	89 e5                	mov    %esp,%ebp
  802d1e:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802d21:	ff 75 08             	pushl  0x8(%ebp)
  802d24:	e8 c4 f9 ff ff       	call   8026ed <strlen>
  802d29:	83 c4 04             	add    $0x4,%esp
  802d2c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802d2f:	ff 75 0c             	pushl  0xc(%ebp)
  802d32:	e8 b6 f9 ff ff       	call   8026ed <strlen>
  802d37:	83 c4 04             	add    $0x4,%esp
  802d3a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802d3d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802d44:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802d4b:	eb 17                	jmp    802d64 <strcconcat+0x49>
		final[s] = str1[s] ;
  802d4d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d50:	8b 45 10             	mov    0x10(%ebp),%eax
  802d53:	01 c2                	add    %eax,%edx
  802d55:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802d58:	8b 45 08             	mov    0x8(%ebp),%eax
  802d5b:	01 c8                	add    %ecx,%eax
  802d5d:	8a 00                	mov    (%eax),%al
  802d5f:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802d61:	ff 45 fc             	incl   -0x4(%ebp)
  802d64:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d67:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d6a:	7c e1                	jl     802d4d <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802d6c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802d73:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802d7a:	eb 1f                	jmp    802d9b <strcconcat+0x80>
		final[s++] = str2[i] ;
  802d7c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d7f:	8d 50 01             	lea    0x1(%eax),%edx
  802d82:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802d85:	89 c2                	mov    %eax,%edx
  802d87:	8b 45 10             	mov    0x10(%ebp),%eax
  802d8a:	01 c2                	add    %eax,%edx
  802d8c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802d8f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d92:	01 c8                	add    %ecx,%eax
  802d94:	8a 00                	mov    (%eax),%al
  802d96:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802d98:	ff 45 f8             	incl   -0x8(%ebp)
  802d9b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d9e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802da1:	7c d9                	jl     802d7c <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802da3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802da6:	8b 45 10             	mov    0x10(%ebp),%eax
  802da9:	01 d0                	add    %edx,%eax
  802dab:	c6 00 00             	movb   $0x0,(%eax)
}
  802dae:	90                   	nop
  802daf:	c9                   	leave  
  802db0:	c3                   	ret    

00802db1 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802db1:	55                   	push   %ebp
  802db2:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802db4:	8b 45 14             	mov    0x14(%ebp),%eax
  802db7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802dbd:	8b 45 14             	mov    0x14(%ebp),%eax
  802dc0:	8b 00                	mov    (%eax),%eax
  802dc2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802dc9:	8b 45 10             	mov    0x10(%ebp),%eax
  802dcc:	01 d0                	add    %edx,%eax
  802dce:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802dd4:	eb 0c                	jmp    802de2 <strsplit+0x31>
			*string++ = 0;
  802dd6:	8b 45 08             	mov    0x8(%ebp),%eax
  802dd9:	8d 50 01             	lea    0x1(%eax),%edx
  802ddc:	89 55 08             	mov    %edx,0x8(%ebp)
  802ddf:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802de2:	8b 45 08             	mov    0x8(%ebp),%eax
  802de5:	8a 00                	mov    (%eax),%al
  802de7:	84 c0                	test   %al,%al
  802de9:	74 18                	je     802e03 <strsplit+0x52>
  802deb:	8b 45 08             	mov    0x8(%ebp),%eax
  802dee:	8a 00                	mov    (%eax),%al
  802df0:	0f be c0             	movsbl %al,%eax
  802df3:	50                   	push   %eax
  802df4:	ff 75 0c             	pushl  0xc(%ebp)
  802df7:	e8 83 fa ff ff       	call   80287f <strchr>
  802dfc:	83 c4 08             	add    $0x8,%esp
  802dff:	85 c0                	test   %eax,%eax
  802e01:	75 d3                	jne    802dd6 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802e03:	8b 45 08             	mov    0x8(%ebp),%eax
  802e06:	8a 00                	mov    (%eax),%al
  802e08:	84 c0                	test   %al,%al
  802e0a:	74 5a                	je     802e66 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802e0c:	8b 45 14             	mov    0x14(%ebp),%eax
  802e0f:	8b 00                	mov    (%eax),%eax
  802e11:	83 f8 0f             	cmp    $0xf,%eax
  802e14:	75 07                	jne    802e1d <strsplit+0x6c>
		{
			return 0;
  802e16:	b8 00 00 00 00       	mov    $0x0,%eax
  802e1b:	eb 66                	jmp    802e83 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802e1d:	8b 45 14             	mov    0x14(%ebp),%eax
  802e20:	8b 00                	mov    (%eax),%eax
  802e22:	8d 48 01             	lea    0x1(%eax),%ecx
  802e25:	8b 55 14             	mov    0x14(%ebp),%edx
  802e28:	89 0a                	mov    %ecx,(%edx)
  802e2a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802e31:	8b 45 10             	mov    0x10(%ebp),%eax
  802e34:	01 c2                	add    %eax,%edx
  802e36:	8b 45 08             	mov    0x8(%ebp),%eax
  802e39:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802e3b:	eb 03                	jmp    802e40 <strsplit+0x8f>
			string++;
  802e3d:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802e40:	8b 45 08             	mov    0x8(%ebp),%eax
  802e43:	8a 00                	mov    (%eax),%al
  802e45:	84 c0                	test   %al,%al
  802e47:	74 8b                	je     802dd4 <strsplit+0x23>
  802e49:	8b 45 08             	mov    0x8(%ebp),%eax
  802e4c:	8a 00                	mov    (%eax),%al
  802e4e:	0f be c0             	movsbl %al,%eax
  802e51:	50                   	push   %eax
  802e52:	ff 75 0c             	pushl  0xc(%ebp)
  802e55:	e8 25 fa ff ff       	call   80287f <strchr>
  802e5a:	83 c4 08             	add    $0x8,%esp
  802e5d:	85 c0                	test   %eax,%eax
  802e5f:	74 dc                	je     802e3d <strsplit+0x8c>
			string++;
	}
  802e61:	e9 6e ff ff ff       	jmp    802dd4 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802e66:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802e67:	8b 45 14             	mov    0x14(%ebp),%eax
  802e6a:	8b 00                	mov    (%eax),%eax
  802e6c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802e73:	8b 45 10             	mov    0x10(%ebp),%eax
  802e76:	01 d0                	add    %edx,%eax
  802e78:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802e7e:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802e83:	c9                   	leave  
  802e84:	c3                   	ret    

00802e85 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802e85:	55                   	push   %ebp
  802e86:	89 e5                	mov    %esp,%ebp
  802e88:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802e8b:	8b 45 08             	mov    0x8(%ebp),%eax
  802e8e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802e91:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802e98:	eb 4a                	jmp    802ee4 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802e9a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e9d:	8b 45 08             	mov    0x8(%ebp),%eax
  802ea0:	01 c2                	add    %eax,%edx
  802ea2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802ea5:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ea8:	01 c8                	add    %ecx,%eax
  802eaa:	8a 00                	mov    (%eax),%al
  802eac:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802eae:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802eb1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eb4:	01 d0                	add    %edx,%eax
  802eb6:	8a 00                	mov    (%eax),%al
  802eb8:	3c 40                	cmp    $0x40,%al
  802eba:	7e 25                	jle    802ee1 <str2lower+0x5c>
  802ebc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802ebf:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ec2:	01 d0                	add    %edx,%eax
  802ec4:	8a 00                	mov    (%eax),%al
  802ec6:	3c 5a                	cmp    $0x5a,%al
  802ec8:	7f 17                	jg     802ee1 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802eca:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802ecd:	8b 45 08             	mov    0x8(%ebp),%eax
  802ed0:	01 d0                	add    %edx,%eax
  802ed2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802ed5:	8b 55 08             	mov    0x8(%ebp),%edx
  802ed8:	01 ca                	add    %ecx,%edx
  802eda:	8a 12                	mov    (%edx),%dl
  802edc:	83 c2 20             	add    $0x20,%edx
  802edf:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802ee1:	ff 45 fc             	incl   -0x4(%ebp)
  802ee4:	ff 75 0c             	pushl  0xc(%ebp)
  802ee7:	e8 01 f8 ff ff       	call   8026ed <strlen>
  802eec:	83 c4 04             	add    $0x4,%esp
  802eef:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802ef2:	7f a6                	jg     802e9a <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802ef4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802ef7:	c9                   	leave  
  802ef8:	c3                   	ret    

00802ef9 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802ef9:	55                   	push   %ebp
  802efa:	89 e5                	mov    %esp,%ebp
  802efc:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802eff:	a1 08 60 80 00       	mov    0x806008,%eax
  802f04:	85 c0                	test   %eax,%eax
  802f06:	74 2d                	je     802f35 <uheap_init+0x3c>
	{
		buddy_init();
  802f08:	e8 bc 11 00 00       	call   8040c9 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802f0d:	e8 66 10 00 00       	call   803f78 <sys_get_uheap_strategy>
  802f12:	a3 4c 62 a4 00       	mov    %eax,0xa4624c
		uheapPageAllocStart = USER_HEAP_START;
  802f17:	c7 05 20 63 a4 00 00 	movl   $0x80000000,0xa46320
  802f1e:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802f21:	c7 05 54 62 a4 00 00 	movl   $0x80000000,0xa46254
  802f28:	00 00 80 
		__firstTimeFlag = 0;
  802f2b:	c7 05 08 60 80 00 00 	movl   $0x0,0x806008
  802f32:	00 00 00 
	}
}
  802f35:	90                   	nop
  802f36:	c9                   	leave  
  802f37:	c3                   	ret    

00802f38 <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  802f38:	55                   	push   %ebp
  802f39:	89 e5                	mov    %esp,%ebp
  802f3b:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  802f3e:	83 ec 0c             	sub    $0xc,%esp
  802f41:	68 00 10 00 00       	push   $0x1000
  802f46:	e8 67 00 00 00       	call   802fb2 <malloc>
  802f4b:	83 c4 10             	add    $0x10,%esp
  802f4e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  802f51:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802f55:	75 07                	jne    802f5e <create_buddy_space+0x26>
  802f57:	b8 00 00 00 00       	mov    $0x0,%eax
  802f5c:	eb 1f                	jmp    802f7d <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  802f5e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f61:	05 00 00 00 80       	add    $0x80000000,%eax
  802f66:	c1 e8 0c             	shr    $0xc,%eax
  802f69:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  802f6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f6f:	c7 04 85 40 62 9c 00 	movl   $0x3,0x9c6240(,%eax,4)
  802f76:	03 00 00 00 
	return va;
  802f7a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802f7d:	c9                   	leave  
  802f7e:	c3                   	ret    

00802f7f <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  802f7f:	55                   	push   %ebp
  802f80:	89 e5                	mov    %esp,%ebp
  802f82:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  802f85:	8b 45 08             	mov    0x8(%ebp),%eax
  802f88:	05 00 00 00 80       	add    $0x80000000,%eax
  802f8d:	c1 e8 0c             	shr    $0xc,%eax
  802f90:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  802f93:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f96:	c7 04 85 40 62 9c 00 	movl   $0x1,0x9c6240(,%eax,4)
  802f9d:	01 00 00 00 
	free(va);
  802fa1:	83 ec 0c             	sub    $0xc,%esp
  802fa4:	ff 75 08             	pushl  0x8(%ebp)
  802fa7:	e8 c2 01 00 00       	call   80316e <free>
  802fac:	83 c4 10             	add    $0x10,%esp

}
  802faf:	90                   	nop
  802fb0:	c9                   	leave  
  802fb1:	c3                   	ret    

00802fb2 <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  802fb2:	55                   	push   %ebp
  802fb3:	89 e5                	mov    %esp,%ebp
  802fb5:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802fb8:	e8 3c ff ff ff       	call   802ef9 <uheap_init>
	if (size == 0) return NULL ;
  802fbd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802fc1:	75 0a                	jne    802fcd <malloc+0x1b>
  802fc3:	b8 00 00 00 00       	mov    $0x0,%eax
  802fc8:	e9 9f 01 00 00       	jmp    80316c <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  802fcd:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  802fd4:	77 13                	ja     802fe9 <malloc+0x37>
  802fd6:	83 ec 0c             	sub    $0xc,%esp
  802fd9:	ff 75 08             	pushl  0x8(%ebp)
  802fdc:	e8 a3 11 00 00       	call   804184 <alloc_block>
  802fe1:	83 c4 10             	add    $0x10,%esp
  802fe4:	e9 83 01 00 00       	jmp    80316c <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  802fe9:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  802ff0:	8b 55 08             	mov    0x8(%ebp),%edx
  802ff3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ff6:	01 d0                	add    %edx,%eax
  802ff8:	48                   	dec    %eax
  802ff9:	89 45 e0             	mov    %eax,-0x20(%ebp)
  802ffc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fff:	ba 00 00 00 00       	mov    $0x0,%edx
  803004:	f7 75 e4             	divl   -0x1c(%ebp)
  803007:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80300a:	29 d0                	sub    %edx,%eax
  80300c:	c1 e8 0c             	shr    $0xc,%eax
  80300f:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  803012:	a1 54 62 a4 00       	mov    0xa46254,%eax
  803017:	05 00 00 00 80       	add    $0x80000000,%eax
  80301c:	c1 e8 0c             	shr    $0xc,%eax
  80301f:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  803022:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  803029:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  803030:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  803037:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  80303e:	eb 64                	jmp    8030a4 <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  803040:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803043:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  80304a:	83 f8 02             	cmp    $0x2,%eax
  80304d:	75 48                	jne    803097 <malloc+0xe5>
			if (areaSize[i] ==needed) {
  80304f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803052:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803059:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80305c:	75 08                	jne    803066 <malloc+0xb4>
				start=i;
  80305e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803061:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  803064:	eb 46                	jmp    8030ac <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  803066:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803069:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803070:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803073:	76 22                	jbe    803097 <malloc+0xe5>
  803075:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803078:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  80307f:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803082:	76 13                	jbe    803097 <malloc+0xe5>
				worstIndex = i;
  803084:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803087:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  80308a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80308d:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803094:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  803097:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80309a:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  8030a1:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  8030a4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8030a7:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  8030aa:	72 94                	jb     803040 <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  8030ac:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8030b0:	75 36                	jne    8030e8 <malloc+0x136>
  8030b2:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8030b6:	74 30                	je     8030e8 <malloc+0x136>
		start = worstIndex;
  8030b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030bb:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  8030be:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8030c1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8030c4:	01 c2                	add    %eax,%edx
  8030c6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030c9:	2b 45 dc             	sub    -0x24(%ebp),%eax
  8030cc:	89 04 95 40 62 94 00 	mov    %eax,0x946240(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  8030d3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8030d6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8030d9:	01 d0                	add    %edx,%eax
  8030db:	c7 04 85 40 62 9c 00 	movl   $0x2,0x9c6240(,%eax,4)
  8030e2:	02 00 00 00 
  8030e6:	eb 43                	jmp    80312b <malloc+0x179>

	else if (start ==NO_AREA){
  8030e8:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8030ec:	75 3d                	jne    80312b <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  8030ee:	a1 54 62 a4 00       	mov    0xa46254,%eax
  8030f3:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8030f8:	29 c2                	sub    %eax,%edx
  8030fa:	89 d0                	mov    %edx,%eax
  8030fc:	c1 e8 0c             	shr    $0xc,%eax
  8030ff:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  803102:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803105:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  803108:	76 07                	jbe    803111 <malloc+0x15f>
  80310a:	b8 00 00 00 00       	mov    $0x0,%eax
  80310f:	eb 5b                	jmp    80316c <malloc+0x1ba>

		start=usedPages;
  803111:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803114:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  803117:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80311a:	c1 e0 0c             	shl    $0xc,%eax
  80311d:	89 c2                	mov    %eax,%edx
  80311f:	a1 54 62 a4 00       	mov    0xa46254,%eax
  803124:	01 d0                	add    %edx,%eax
  803126:	a3 54 62 a4 00       	mov    %eax,0xa46254

	areaSize[start]= needed;
  80312b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80312e:	8b 55 dc             	mov    -0x24(%ebp),%edx
  803131:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)
	areaState[start]= AREA_USED;
  803138:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80313b:	c7 04 85 40 62 9c 00 	movl   $0x1,0x9c6240(,%eax,4)
  803142:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  803146:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803149:	05 00 00 08 00       	add    $0x80000,%eax
  80314e:	c1 e0 0c             	shl    $0xc,%eax
  803151:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  803154:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803157:	c1 e0 0c             	shl    $0xc,%eax
  80315a:	83 ec 08             	sub    $0x8,%esp
  80315d:	50                   	push   %eax
  80315e:	ff 75 d0             	pushl  -0x30(%ebp)
  803161:	e8 47 0f 00 00       	call   8040ad <sys_allocate_user_mem>
  803166:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  803169:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  80316c:	c9                   	leave  
  80316d:	c3                   	ret    

0080316e <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  80316e:	55                   	push   %ebp
  80316f:	89 e5                	mov    %esp,%ebp
  803171:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  803174:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803178:	0f 84 ea 01 00 00    	je     803368 <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  80317e:	8b 45 08             	mov    0x8(%ebp),%eax
  803181:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  803184:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803187:	85 c0                	test   %eax,%eax
  803189:	79 0a                	jns    803195 <free+0x27>
  80318b:	a1 54 62 a4 00       	mov    0xa46254,%eax
  803190:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  803193:	72 17                	jb     8031ac <free+0x3e>
  803195:	83 ec 04             	sub    $0x4,%esp
  803198:	68 a8 5d 80 00       	push   $0x805da8
  80319d:	68 86 00 00 00       	push   $0x86
  8031a2:	68 bf 5d 80 00       	push   $0x805dbf
  8031a7:	e8 9a eb ff ff       	call   801d46 <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  8031ac:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031af:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8031b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031b5:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8031ba:	05 00 00 00 80       	add    $0x80000000,%eax
  8031bf:	c1 e8 0c             	shr    $0xc,%eax
  8031c2:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  8031c5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031c8:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  8031cf:	83 f8 03             	cmp    $0x3,%eax
  8031d2:	75 13                	jne    8031e7 <free+0x79>
		free_block(virtual_address);
  8031d4:	83 ec 0c             	sub    $0xc,%esp
  8031d7:	ff 75 08             	pushl  0x8(%ebp)
  8031da:	e8 0b 13 00 00       	call   8044ea <free_block>
  8031df:	83 c4 10             	add    $0x10,%esp
		return;}
  8031e2:	e9 82 01 00 00       	jmp    803369 <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  8031e7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031ea:	25 ff 0f 00 00       	and    $0xfff,%eax
  8031ef:	85 c0                	test   %eax,%eax
  8031f1:	75 0f                	jne    803202 <free+0x94>
  8031f3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031f6:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  8031fd:	83 f8 01             	cmp    $0x1,%eax
  803200:	74 17                	je     803219 <free+0xab>
  803202:	83 ec 04             	sub    $0x4,%esp
  803205:	68 a8 5d 80 00       	push   $0x805da8
  80320a:	68 8e 00 00 00       	push   $0x8e
  80320f:	68 bf 5d 80 00       	push   $0x805dbf
  803214:	e8 2d eb ff ff       	call   801d46 <_panic>

	uint32 n =areaSize[index];
  803219:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80321c:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803223:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  803226:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803229:	c1 e0 0c             	shl    $0xc,%eax
  80322c:	83 ec 08             	sub    $0x8,%esp
  80322f:	50                   	push   %eax
  803230:	ff 75 e4             	pushl  -0x1c(%ebp)
  803233:	e8 59 0e 00 00       	call   804091 <sys_free_user_mem>
  803238:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  80323b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80323e:	c7 04 85 40 62 9c 00 	movl   $0x2,0x9c6240(,%eax,4)
  803245:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  803249:	a1 54 62 a4 00       	mov    0xa46254,%eax
  80324e:	05 00 00 00 80       	add    $0x80000000,%eax
  803253:	c1 e8 0c             	shr    $0xc,%eax
  803256:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  803259:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80325c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80325f:	01 d0                	add    %edx,%eax
  803261:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  803264:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803267:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80326a:	73 45                	jae    8032b1 <free+0x143>
  80326c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80326f:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  803276:	83 f8 02             	cmp    $0x2,%eax
  803279:	75 36                	jne    8032b1 <free+0x143>
		n +=areaSize[next];
  80327b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80327e:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803285:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  803288:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80328b:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  803292:	00 00 00 00 
		areaState[next] =AREA_NONE;
  803296:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803299:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  8032a0:	00 00 00 00 
		areaSize[index] =n;}
  8032a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032a7:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8032aa:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)

	uint32 prev =NO_AREA;
  8032b1:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  8032b8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  8032bf:	eb 13                	jmp    8032d4 <free+0x166>
		prev =i;
  8032c1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032c4:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  8032c7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032ca:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  8032d1:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  8032d4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032d7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032da:	72 e5                	jb     8032c1 <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  8032dc:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  8032e0:	74 4b                	je     80332d <free+0x1bf>
  8032e2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032e5:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  8032ec:	83 f8 02             	cmp    $0x2,%eax
  8032ef:	75 3c                	jne    80332d <free+0x1bf>
		n +=areaSize[prev];
  8032f1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032f4:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  8032fb:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  8032fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803301:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  803308:	00 00 00 00 
		areaState[index] =AREA_NONE;
  80330c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80330f:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  803316:	00 00 00 00 
		areaSize[prev] =n;
  80331a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80331d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803320:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)
		index = prev;}
  803327:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80332a:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  80332d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803330:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803333:	01 d0                	add    %edx,%eax
  803335:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803338:	75 2f                	jne    803369 <free+0x1fb>
		areaSize[index] =0;
  80333a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80333d:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  803344:	00 00 00 00 
		areaState[index] =AREA_NONE;
  803348:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80334b:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  803352:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  803356:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803359:	05 00 00 08 00       	add    $0x80000,%eax
  80335e:	c1 e0 0c             	shl    $0xc,%eax
  803361:	a3 54 62 a4 00       	mov    %eax,0xa46254
  803366:	eb 01                	jmp    803369 <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  803368:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  803369:	c9                   	leave  
  80336a:	c3                   	ret    

0080336b <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  80336b:	55                   	push   %ebp
  80336c:	89 e5                	mov    %esp,%ebp
  80336e:	83 ec 58             	sub    $0x58,%esp
  803371:	8b 45 10             	mov    0x10(%ebp),%eax
  803374:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803377:	e8 7d fb ff ff       	call   802ef9 <uheap_init>
	if (size == 0) return NULL ;
  80337c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803380:	75 0a                	jne    80338c <smalloc+0x21>
  803382:	b8 00 00 00 00       	mov    $0x0,%eax
  803387:	e9 e4 02 00 00       	jmp    803670 <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  80338c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803390:	75 0a                	jne    80339c <smalloc+0x31>
  803392:	b8 00 00 00 00       	mov    $0x0,%eax
  803397:	e9 d4 02 00 00       	jmp    803670 <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  80339c:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  8033a3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8033a6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033a9:	01 d0                	add    %edx,%eax
  8033ab:	48                   	dec    %eax
  8033ac:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  8033af:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8033b2:	ba 00 00 00 00       	mov    $0x0,%edx
  8033b7:	f7 75 d8             	divl   -0x28(%ebp)
  8033ba:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8033bd:	29 d0                	sub    %edx,%eax
  8033bf:	c1 e8 0c             	shr    $0xc,%eax
  8033c2:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8033c5:	a1 54 62 a4 00       	mov    0xa46254,%eax
  8033ca:	05 00 00 00 80       	add    $0x80000000,%eax
  8033cf:	c1 e8 0c             	shr    $0xc,%eax
  8033d2:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  8033d5:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  8033dc:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  8033e3:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  8033ea:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  8033f1:	eb 64                	jmp    803457 <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  8033f3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033f6:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  8033fd:	83 f8 02             	cmp    $0x2,%eax
  803400:	75 48                	jne    80344a <smalloc+0xdf>
		if (areaSize[i] == need){
  803402:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803405:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  80340c:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  80340f:	75 08                	jne    803419 <smalloc+0xae>
		 bgin = i;
  803411:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803414:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  803417:	eb 46                	jmp    80345f <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  803419:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80341c:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803423:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  803426:	76 22                	jbe    80344a <smalloc+0xdf>
  803428:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80342b:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803432:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803435:	76 13                	jbe    80344a <smalloc+0xdf>
				gindex=i;
  803437:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80343a:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  80343d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803440:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803447:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  80344a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80344d:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803454:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  803457:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80345a:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80345d:	72 94                	jb     8033f3 <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  80345f:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803463:	75 36                	jne    80349b <smalloc+0x130>
  803465:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  803469:	74 30                	je     80349b <smalloc+0x130>
		bgin = gindex;
  80346b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80346e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  803471:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803474:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803477:	01 c2                	add    %eax,%edx
  803479:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80347c:	2b 45 d0             	sub    -0x30(%ebp),%eax
  80347f:	89 04 95 40 62 94 00 	mov    %eax,0x946240(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  803486:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803489:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80348c:	01 d0                	add    %edx,%eax
  80348e:	c7 04 85 40 62 9c 00 	movl   $0x2,0x9c6240(,%eax,4)
  803495:	02 00 00 00 
  803499:	eb 46                	jmp    8034e1 <smalloc+0x176>
	else if (bgin==NO_AREA) {
  80349b:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80349f:	75 40                	jne    8034e1 <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  8034a1:	a1 54 62 a4 00       	mov    0xa46254,%eax
  8034a6:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8034ab:	29 c2                	sub    %eax,%edx
  8034ad:	89 d0                	mov    %edx,%eax
  8034af:	c1 e8 0c             	shr    $0xc,%eax
  8034b2:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  8034b5:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8034b8:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8034bb:	76 0a                	jbe    8034c7 <smalloc+0x15c>
  8034bd:	b8 00 00 00 00       	mov    $0x0,%eax
  8034c2:	e9 a9 01 00 00       	jmp    803670 <smalloc+0x305>
	bgin = uPag;
  8034c7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8034ca:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  8034cd:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8034d0:	c1 e0 0c             	shl    $0xc,%eax
  8034d3:	89 c2                	mov    %eax,%edx
  8034d5:	a1 54 62 a4 00       	mov    0xa46254,%eax
  8034da:	01 d0                	add    %edx,%eax
  8034dc:	a3 54 62 a4 00       	mov    %eax,0xa46254
}
	areaSize[bgin]=need;
  8034e1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034e4:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8034e7:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)
	areaState[bgin]=AREA_USED;
  8034ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034f1:	c7 04 85 40 62 9c 00 	movl   $0x1,0x9c6240(,%eax,4)
  8034f8:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  8034fc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034ff:	05 00 00 08 00       	add    $0x80000,%eax
  803504:	c1 e0 0c             	shl    $0xc,%eax
  803507:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  80350a:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80350d:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  803511:	52                   	push   %edx
  803512:	50                   	push   %eax
  803513:	ff 75 0c             	pushl  0xc(%ebp)
  803516:	ff 75 08             	pushl  0x8(%ebp)
  803519:	e8 2f 08 00 00       	call   803d4d <sys_create_shared_object>
  80351e:	83 c4 10             	add    $0x10,%esp
  803521:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  803524:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  803528:	0f 89 3f 01 00 00    	jns    80366d <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  80352e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803531:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803538:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  80353b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80353e:	c7 04 85 40 62 9c 00 	movl   $0x2,0x9c6240(,%eax,4)
  803545:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  803549:	a1 54 62 a4 00       	mov    0xa46254,%eax
  80354e:	05 00 00 00 80       	add    $0x80000000,%eax
  803553:	c1 e8 0c             	shr    $0xc,%eax
  803556:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  803559:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80355c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80355f:	01 d0                	add    %edx,%eax
  803561:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  803564:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803567:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80356a:	73 45                	jae    8035b1 <smalloc+0x246>
  80356c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80356f:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  803576:	83 f8 02             	cmp    $0x2,%eax
  803579:	75 36                	jne    8035b1 <smalloc+0x246>
				n +=areaSize[next];
  80357b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80357e:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803585:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  803588:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80358b:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  803592:	00 00 00 00 
				areaState[next] = AREA_NONE;
  803596:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803599:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  8035a0:	00 00 00 00 
                areaSize[bgin] = n; }
  8035a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035a7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8035aa:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)
			    uint32 pre = NO_AREA;
  8035b1:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  8035b8:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  8035bf:	eb 13                	jmp    8035d4 <smalloc+0x269>
				pre = scann;
  8035c1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8035c4:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  8035c7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8035ca:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  8035d1:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  8035d4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8035d7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8035da:	72 e5                	jb     8035c1 <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  8035dc:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  8035e0:	74 4b                	je     80362d <smalloc+0x2c2>
  8035e2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035e5:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  8035ec:	83 f8 02             	cmp    $0x2,%eax
  8035ef:	75 3c                	jne    80362d <smalloc+0x2c2>
				n+=areaSize[pre];
  8035f1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035f4:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  8035fb:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  8035fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803601:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  803608:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  80360c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80360f:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  803616:	00 00 00 00 
				areaSize[pre] = n;
  80361a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80361d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803620:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)
				bgin = pre;
  803627:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80362a:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  80362d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803630:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803633:	01 d0                	add    %edx,%eax
  803635:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803638:	75 2c                	jne    803666 <smalloc+0x2fb>
				areaSize[bgin]= 0;
  80363a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80363d:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  803644:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  803648:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80364b:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  803652:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  803656:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803659:	05 00 00 08 00       	add    $0x80000,%eax
  80365e:	c1 e0 0c             	shl    $0xc,%eax
  803661:	a3 54 62 a4 00       	mov    %eax,0xa46254
			return NULL; }
  803666:	b8 00 00 00 00       	mov    $0x0,%eax
  80366b:	eb 03                	jmp    803670 <smalloc+0x305>
	return (void*)address;
  80366d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  803670:	c9                   	leave  
  803671:	c3                   	ret    

00803672 <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  803672:	55                   	push   %ebp
  803673:	89 e5                	mov    %esp,%ebp
  803675:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803678:	e8 7c f8 ff ff       	call   802ef9 <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  80367d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803681:	75 0a                	jne    80368d <sget+0x1b>
  803683:	b8 00 00 00 00       	mov    $0x0,%eax
  803688:	e9 08 03 00 00       	jmp    803995 <sget+0x323>
	int size = 0;
  80368d:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  803694:	8b 45 08             	mov    0x8(%ebp),%eax
  803697:	83 ec 04             	sub    $0x4,%esp
  80369a:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  80369d:	52                   	push   %edx
  80369e:	ff 75 0c             	pushl  0xc(%ebp)
  8036a1:	50                   	push   %eax
  8036a2:	e8 d0 06 00 00       	call   803d77 <sys_get_share_info>
  8036a7:	83 c4 10             	add    $0x10,%esp
  8036aa:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  8036ad:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  8036b1:	78 07                	js     8036ba <sget+0x48>
  8036b3:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  8036b6:	85 c0                	test   %eax,%eax
  8036b8:	7f 0a                	jg     8036c4 <sget+0x52>
  8036ba:	b8 00 00 00 00       	mov    $0x0,%eax
  8036bf:	e9 d1 02 00 00       	jmp    803995 <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  8036c4:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  8036cb:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  8036ce:	89 c2                	mov    %eax,%edx
  8036d0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8036d3:	01 d0                	add    %edx,%eax
  8036d5:	48                   	dec    %eax
  8036d6:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8036d9:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8036dc:	ba 00 00 00 00       	mov    $0x0,%edx
  8036e1:	f7 75 d4             	divl   -0x2c(%ebp)
  8036e4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8036e7:	29 d0                	sub    %edx,%eax
  8036e9:	c1 e8 0c             	shr    $0xc,%eax
  8036ec:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8036ef:	a1 54 62 a4 00       	mov    0xa46254,%eax
  8036f4:	05 00 00 00 80       	add    $0x80000000,%eax
  8036f9:	c1 e8 0c             	shr    $0xc,%eax
  8036fc:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  8036ff:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  803706:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  80370d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  803714:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  80371b:	eb 64                	jmp    803781 <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  80371d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803720:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  803727:	83 f8 02             	cmp    $0x2,%eax
  80372a:	75 48                	jne    803774 <sget+0x102>
		if (areaSize[i]==need) {
  80372c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80372f:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803736:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803739:	75 08                	jne    803743 <sget+0xd1>
			bgin =i;
  80373b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80373e:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  803741:	eb 46                	jmp    803789 <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  803743:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803746:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  80374d:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803750:	76 22                	jbe    803774 <sget+0x102>
  803752:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803755:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  80375c:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80375f:	76 13                	jbe    803774 <sget+0x102>
			gindex = i;
  803761:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803764:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  803767:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80376a:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803771:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  803774:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803777:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  80377e:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  803781:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803784:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  803787:	72 94                	jb     80371d <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  803789:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80378d:	75 36                	jne    8037c5 <sget+0x153>
  80378f:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  803793:	74 30                	je     8037c5 <sget+0x153>
	 bgin = gindex;
  803795:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803798:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  80379b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80379e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8037a1:	01 c2                	add    %eax,%edx
  8037a3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8037a6:	2b 45 cc             	sub    -0x34(%ebp),%eax
  8037a9:	89 04 95 40 62 94 00 	mov    %eax,0x946240(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  8037b0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8037b3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8037b6:	01 d0                	add    %edx,%eax
  8037b8:	c7 04 85 40 62 9c 00 	movl   $0x2,0x9c6240(,%eax,4)
  8037bf:	02 00 00 00 
  8037c3:	eb 46                	jmp    80380b <sget+0x199>
  8037c5:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8037c9:	75 40                	jne    80380b <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  8037cb:	a1 54 62 a4 00       	mov    0xa46254,%eax
  8037d0:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8037d5:	29 c2                	sub    %eax,%edx
  8037d7:	89 d0                	mov    %edx,%eax
  8037d9:	c1 e8 0c             	shr    $0xc,%eax
  8037dc:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  8037df:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8037e2:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  8037e5:	76 0a                	jbe    8037f1 <sget+0x17f>
  8037e7:	b8 00 00 00 00       	mov    $0x0,%eax
  8037ec:	e9 a4 01 00 00       	jmp    803995 <sget+0x323>
		bgin = usPag;
  8037f1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8037f4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  8037f7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8037fa:	c1 e0 0c             	shl    $0xc,%eax
  8037fd:	89 c2                	mov    %eax,%edx
  8037ff:	a1 54 62 a4 00       	mov    0xa46254,%eax
  803804:	01 d0                	add    %edx,%eax
  803806:	a3 54 62 a4 00       	mov    %eax,0xa46254
	}
	areaSize[bgin] = need;
  80380b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80380e:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803811:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)
	areaState[bgin] = AREA_USED;
  803818:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80381b:	c7 04 85 40 62 9c 00 	movl   $0x1,0x9c6240(,%eax,4)
  803822:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  803826:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803829:	05 00 00 08 00       	add    $0x80000,%eax
  80382e:	c1 e0 0c             	shl    $0xc,%eax
  803831:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  803834:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803837:	83 ec 08             	sub    $0x8,%esp
  80383a:	50                   	push   %eax
  80383b:	ff 75 d8             	pushl  -0x28(%ebp)
  80383e:	e8 52 05 00 00       	call   803d95 <sys_get_shared_object>
  803843:	83 c4 10             	add    $0x10,%esp
  803846:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  803849:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80384d:	0f 89 3f 01 00 00    	jns    803992 <sget+0x320>
		uint32 n = areaSize[bgin];
  803853:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803856:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  80385d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  803860:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803863:	c7 04 85 40 62 9c 00 	movl   $0x2,0x9c6240(,%eax,4)
  80386a:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  80386e:	a1 54 62 a4 00       	mov    0xa46254,%eax
  803873:	05 00 00 00 80       	add    $0x80000000,%eax
  803878:	c1 e8 0c             	shr    $0xc,%eax
  80387b:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  80387e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803881:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803884:	01 d0                	add    %edx,%eax
  803886:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  803889:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80388c:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80388f:	73 45                	jae    8038d6 <sget+0x264>
  803891:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803894:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  80389b:	83 f8 02             	cmp    $0x2,%eax
  80389e:	75 36                	jne    8038d6 <sget+0x264>
		n += areaSize[next];
  8038a0:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8038a3:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  8038aa:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  8038ad:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8038b0:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  8038b7:	00 00 00 00 
			areaState[next] = AREA_NONE;
  8038bb:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8038be:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  8038c5:	00 00 00 00 
			areaSize[bgin] = n;}
  8038c9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8038cc:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8038cf:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)
		uint32 pre = NO_AREA;
  8038d6:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  8038dd:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  8038e4:	eb 13                	jmp    8038f9 <sget+0x287>
			 pre=scann;
  8038e6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8038e9:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  8038ec:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8038ef:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  8038f6:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  8038f9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8038fc:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8038ff:	72 e5                	jb     8038e6 <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  803901:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  803905:	74 4b                	je     803952 <sget+0x2e0>
  803907:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80390a:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  803911:	83 f8 02             	cmp    $0x2,%eax
  803914:	75 3c                	jne    803952 <sget+0x2e0>
			n += areaSize[pre];
  803916:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803919:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803920:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  803923:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803926:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  80392d:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  803931:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803934:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  80393b:	00 00 00 00 
			areaSize[pre]=n;
  80393f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803942:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803945:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)
			bgin = pre;}
  80394c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80394f:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  803952:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803955:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803958:	01 d0                	add    %edx,%eax
  80395a:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80395d:	75 2c                	jne    80398b <sget+0x319>
			areaSize[bgin] = 0;
  80395f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803962:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  803969:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  80396d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803970:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  803977:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  80397b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80397e:	05 00 00 08 00       	add    $0x80000,%eax
  803983:	c1 e0 0c             	shl    $0xc,%eax
  803986:	a3 54 62 a4 00       	mov    %eax,0xa46254
		return NULL;
  80398b:	b8 00 00 00 00       	mov    $0x0,%eax
  803990:	eb 03                	jmp    803995 <sget+0x323>
	}
	    return (void*)address;
  803992:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  803995:	c9                   	leave  
  803996:	c3                   	ret    

00803997 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803997:	55                   	push   %ebp
  803998:	89 e5                	mov    %esp,%ebp
  80399a:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  80399d:	8b 45 08             	mov    0x8(%ebp),%eax
  8039a0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  8039a3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8039a6:	85 c0                	test   %eax,%eax
  8039a8:	79 16                	jns    8039c0 <sfree+0x29>
  8039aa:	a1 54 62 a4 00       	mov    0xa46254,%eax
  8039af:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  8039b2:	73 0c                	jae    8039c0 <sfree+0x29>
  8039b4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8039b7:	25 ff 0f 00 00       	and    $0xfff,%eax
  8039bc:	85 c0                	test   %eax,%eax
  8039be:	74 17                	je     8039d7 <sfree+0x40>
  8039c0:	83 ec 04             	sub    $0x4,%esp
  8039c3:	68 cb 5d 80 00       	push   $0x805dcb
  8039c8:	68 4e 01 00 00       	push   $0x14e
  8039cd:	68 bf 5d 80 00       	push   $0x805dbf
  8039d2:	e8 6f e3 ff ff       	call   801d46 <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  8039d7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8039da:	05 00 00 00 80       	add    $0x80000000,%eax
  8039df:	c1 e8 0c             	shr    $0xc,%eax
  8039e2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  8039e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8039e8:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  8039ef:	83 f8 01             	cmp    $0x1,%eax
  8039f2:	74 17                	je     803a0b <sfree+0x74>
  8039f4:	83 ec 04             	sub    $0x4,%esp
  8039f7:	68 cb 5d 80 00       	push   $0x805dcb
  8039fc:	68 50 01 00 00       	push   $0x150
  803a01:	68 bf 5d 80 00       	push   $0x805dbf
  803a06:	e8 3b e3 ff ff       	call   801d46 <_panic>
	sys_delete_shared_object(0, virtual_address);
  803a0b:	83 ec 08             	sub    $0x8,%esp
  803a0e:	ff 75 08             	pushl  0x8(%ebp)
  803a11:	6a 00                	push   $0x0
  803a13:	e8 9a 03 00 00       	call   803db2 <sys_delete_shared_object>
  803a18:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  803a1b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a1e:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803a25:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  803a28:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a2b:	c7 04 85 40 62 9c 00 	movl   $0x2,0x9c6240(,%eax,4)
  803a32:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  803a36:	a1 54 62 a4 00       	mov    0xa46254,%eax
  803a3b:	05 00 00 00 80       	add    $0x80000000,%eax
  803a40:	c1 e8 0c             	shr    $0xc,%eax
  803a43:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  803a46:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803a49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803a4c:	01 d0                	add    %edx,%eax
  803a4e:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  803a51:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803a54:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803a57:	73 45                	jae    803a9e <sfree+0x107>
  803a59:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803a5c:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  803a63:	83 f8 02             	cmp    $0x2,%eax
  803a66:	75 36                	jne    803a9e <sfree+0x107>
			n += areaSize[next];
  803a68:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803a6b:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803a72:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  803a75:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803a78:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  803a7f:	00 00 00 00 
			areaState[next] = AREA_NONE;
  803a83:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803a86:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  803a8d:	00 00 00 00 
			areaSize[start] = n;
  803a91:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a94:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803a97:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)
	}
	uint32 prev = NO_AREA;
  803a9e:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  803aa5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  803aac:	eb 13                	jmp    803ac1 <sfree+0x12a>
		prev = k;
  803aae:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803ab1:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  803ab4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803ab7:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803abe:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  803ac1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803ac4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803ac7:	72 e5                	jb     803aae <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  803ac9:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  803acd:	74 4b                	je     803b1a <sfree+0x183>
  803acf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ad2:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  803ad9:	83 f8 02             	cmp    $0x2,%eax
  803adc:	75 3c                	jne    803b1a <sfree+0x183>
		n += areaSize[prev];
  803ade:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ae1:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803ae8:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  803aeb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803aee:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  803af5:	00 00 00 00 
		areaState[start] = AREA_NONE;
  803af9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803afc:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  803b03:	00 00 00 00 
		areaSize[prev] = n;
  803b07:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803b0a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803b0d:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)
		start = prev;
  803b14:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803b17:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  803b1a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803b1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803b20:	01 d0                	add    %edx,%eax
  803b22:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803b25:	75 2c                	jne    803b53 <sfree+0x1bc>
		areaSize[start] = 0;
  803b27:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b2a:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  803b31:	00 00 00 00 
		areaState[start] = AREA_NONE;
  803b35:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b38:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  803b3f:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  803b43:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b46:	05 00 00 08 00       	add    $0x80000,%eax
  803b4b:	c1 e0 0c             	shl    $0xc,%eax
  803b4e:	a3 54 62 a4 00       	mov    %eax,0xa46254
	}
}
  803b53:	90                   	nop
  803b54:	c9                   	leave  
  803b55:	c3                   	ret    

00803b56 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803b56:	55                   	push   %ebp
  803b57:	89 e5                	mov    %esp,%ebp
  803b59:	57                   	push   %edi
  803b5a:	56                   	push   %esi
  803b5b:	53                   	push   %ebx
  803b5c:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803b5f:	8b 45 08             	mov    0x8(%ebp),%eax
  803b62:	8b 55 0c             	mov    0xc(%ebp),%edx
  803b65:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803b68:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803b6b:	8b 7d 18             	mov    0x18(%ebp),%edi
  803b6e:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803b71:	cd 30                	int    $0x30
  803b73:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803b76:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803b79:	83 c4 10             	add    $0x10,%esp
  803b7c:	5b                   	pop    %ebx
  803b7d:	5e                   	pop    %esi
  803b7e:	5f                   	pop    %edi
  803b7f:	5d                   	pop    %ebp
  803b80:	c3                   	ret    

00803b81 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803b81:	55                   	push   %ebp
  803b82:	89 e5                	mov    %esp,%ebp
  803b84:	83 ec 04             	sub    $0x4,%esp
  803b87:	8b 45 10             	mov    0x10(%ebp),%eax
  803b8a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803b8d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803b90:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803b94:	8b 45 08             	mov    0x8(%ebp),%eax
  803b97:	6a 00                	push   $0x0
  803b99:	51                   	push   %ecx
  803b9a:	52                   	push   %edx
  803b9b:	ff 75 0c             	pushl  0xc(%ebp)
  803b9e:	50                   	push   %eax
  803b9f:	6a 00                	push   $0x0
  803ba1:	e8 b0 ff ff ff       	call   803b56 <syscall>
  803ba6:	83 c4 18             	add    $0x18,%esp
}
  803ba9:	90                   	nop
  803baa:	c9                   	leave  
  803bab:	c3                   	ret    

00803bac <sys_cgetc>:

int
sys_cgetc(void)
{
  803bac:	55                   	push   %ebp
  803bad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  803baf:	6a 00                	push   $0x0
  803bb1:	6a 00                	push   $0x0
  803bb3:	6a 00                	push   $0x0
  803bb5:	6a 00                	push   $0x0
  803bb7:	6a 00                	push   $0x0
  803bb9:	6a 02                	push   $0x2
  803bbb:	e8 96 ff ff ff       	call   803b56 <syscall>
  803bc0:	83 c4 18             	add    $0x18,%esp
}
  803bc3:	c9                   	leave  
  803bc4:	c3                   	ret    

00803bc5 <sys_lock_cons>:

void sys_lock_cons(void)
{
  803bc5:	55                   	push   %ebp
  803bc6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  803bc8:	6a 00                	push   $0x0
  803bca:	6a 00                	push   $0x0
  803bcc:	6a 00                	push   $0x0
  803bce:	6a 00                	push   $0x0
  803bd0:	6a 00                	push   $0x0
  803bd2:	6a 03                	push   $0x3
  803bd4:	e8 7d ff ff ff       	call   803b56 <syscall>
  803bd9:	83 c4 18             	add    $0x18,%esp
}
  803bdc:	90                   	nop
  803bdd:	c9                   	leave  
  803bde:	c3                   	ret    

00803bdf <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803bdf:	55                   	push   %ebp
  803be0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803be2:	6a 00                	push   $0x0
  803be4:	6a 00                	push   $0x0
  803be6:	6a 00                	push   $0x0
  803be8:	6a 00                	push   $0x0
  803bea:	6a 00                	push   $0x0
  803bec:	6a 04                	push   $0x4
  803bee:	e8 63 ff ff ff       	call   803b56 <syscall>
  803bf3:	83 c4 18             	add    $0x18,%esp
}
  803bf6:	90                   	nop
  803bf7:	c9                   	leave  
  803bf8:	c3                   	ret    

00803bf9 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803bf9:	55                   	push   %ebp
  803bfa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803bfc:	8b 55 0c             	mov    0xc(%ebp),%edx
  803bff:	8b 45 08             	mov    0x8(%ebp),%eax
  803c02:	6a 00                	push   $0x0
  803c04:	6a 00                	push   $0x0
  803c06:	6a 00                	push   $0x0
  803c08:	52                   	push   %edx
  803c09:	50                   	push   %eax
  803c0a:	6a 08                	push   $0x8
  803c0c:	e8 45 ff ff ff       	call   803b56 <syscall>
  803c11:	83 c4 18             	add    $0x18,%esp
}
  803c14:	c9                   	leave  
  803c15:	c3                   	ret    

00803c16 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803c16:	55                   	push   %ebp
  803c17:	89 e5                	mov    %esp,%ebp
  803c19:	56                   	push   %esi
  803c1a:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803c1b:	8b 75 18             	mov    0x18(%ebp),%esi
  803c1e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803c21:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803c24:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c27:	8b 45 08             	mov    0x8(%ebp),%eax
  803c2a:	56                   	push   %esi
  803c2b:	53                   	push   %ebx
  803c2c:	51                   	push   %ecx
  803c2d:	52                   	push   %edx
  803c2e:	50                   	push   %eax
  803c2f:	6a 09                	push   $0x9
  803c31:	e8 20 ff ff ff       	call   803b56 <syscall>
  803c36:	83 c4 18             	add    $0x18,%esp
}
  803c39:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803c3c:	5b                   	pop    %ebx
  803c3d:	5e                   	pop    %esi
  803c3e:	5d                   	pop    %ebp
  803c3f:	c3                   	ret    

00803c40 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803c40:	55                   	push   %ebp
  803c41:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803c43:	6a 00                	push   $0x0
  803c45:	6a 00                	push   $0x0
  803c47:	6a 00                	push   $0x0
  803c49:	6a 00                	push   $0x0
  803c4b:	ff 75 08             	pushl  0x8(%ebp)
  803c4e:	6a 0a                	push   $0xa
  803c50:	e8 01 ff ff ff       	call   803b56 <syscall>
  803c55:	83 c4 18             	add    $0x18,%esp
}
  803c58:	c9                   	leave  
  803c59:	c3                   	ret    

00803c5a <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803c5a:	55                   	push   %ebp
  803c5b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803c5d:	6a 00                	push   $0x0
  803c5f:	6a 00                	push   $0x0
  803c61:	6a 00                	push   $0x0
  803c63:	ff 75 0c             	pushl  0xc(%ebp)
  803c66:	ff 75 08             	pushl  0x8(%ebp)
  803c69:	6a 0b                	push   $0xb
  803c6b:	e8 e6 fe ff ff       	call   803b56 <syscall>
  803c70:	83 c4 18             	add    $0x18,%esp
}
  803c73:	c9                   	leave  
  803c74:	c3                   	ret    

00803c75 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803c75:	55                   	push   %ebp
  803c76:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803c78:	6a 00                	push   $0x0
  803c7a:	6a 00                	push   $0x0
  803c7c:	6a 00                	push   $0x0
  803c7e:	6a 00                	push   $0x0
  803c80:	6a 00                	push   $0x0
  803c82:	6a 0c                	push   $0xc
  803c84:	e8 cd fe ff ff       	call   803b56 <syscall>
  803c89:	83 c4 18             	add    $0x18,%esp
}
  803c8c:	c9                   	leave  
  803c8d:	c3                   	ret    

00803c8e <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803c8e:	55                   	push   %ebp
  803c8f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803c91:	6a 00                	push   $0x0
  803c93:	6a 00                	push   $0x0
  803c95:	6a 00                	push   $0x0
  803c97:	6a 00                	push   $0x0
  803c99:	6a 00                	push   $0x0
  803c9b:	6a 0d                	push   $0xd
  803c9d:	e8 b4 fe ff ff       	call   803b56 <syscall>
  803ca2:	83 c4 18             	add    $0x18,%esp
}
  803ca5:	c9                   	leave  
  803ca6:	c3                   	ret    

00803ca7 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803ca7:	55                   	push   %ebp
  803ca8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803caa:	6a 00                	push   $0x0
  803cac:	6a 00                	push   $0x0
  803cae:	6a 00                	push   $0x0
  803cb0:	6a 00                	push   $0x0
  803cb2:	6a 00                	push   $0x0
  803cb4:	6a 0e                	push   $0xe
  803cb6:	e8 9b fe ff ff       	call   803b56 <syscall>
  803cbb:	83 c4 18             	add    $0x18,%esp
}
  803cbe:	c9                   	leave  
  803cbf:	c3                   	ret    

00803cc0 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803cc0:	55                   	push   %ebp
  803cc1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803cc3:	6a 00                	push   $0x0
  803cc5:	6a 00                	push   $0x0
  803cc7:	6a 00                	push   $0x0
  803cc9:	6a 00                	push   $0x0
  803ccb:	6a 00                	push   $0x0
  803ccd:	6a 0f                	push   $0xf
  803ccf:	e8 82 fe ff ff       	call   803b56 <syscall>
  803cd4:	83 c4 18             	add    $0x18,%esp
}
  803cd7:	c9                   	leave  
  803cd8:	c3                   	ret    

00803cd9 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803cd9:	55                   	push   %ebp
  803cda:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803cdc:	6a 00                	push   $0x0
  803cde:	6a 00                	push   $0x0
  803ce0:	6a 00                	push   $0x0
  803ce2:	6a 00                	push   $0x0
  803ce4:	ff 75 08             	pushl  0x8(%ebp)
  803ce7:	6a 10                	push   $0x10
  803ce9:	e8 68 fe ff ff       	call   803b56 <syscall>
  803cee:	83 c4 18             	add    $0x18,%esp
}
  803cf1:	c9                   	leave  
  803cf2:	c3                   	ret    

00803cf3 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803cf3:	55                   	push   %ebp
  803cf4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803cf6:	6a 00                	push   $0x0
  803cf8:	6a 00                	push   $0x0
  803cfa:	6a 00                	push   $0x0
  803cfc:	6a 00                	push   $0x0
  803cfe:	6a 00                	push   $0x0
  803d00:	6a 11                	push   $0x11
  803d02:	e8 4f fe ff ff       	call   803b56 <syscall>
  803d07:	83 c4 18             	add    $0x18,%esp
}
  803d0a:	90                   	nop
  803d0b:	c9                   	leave  
  803d0c:	c3                   	ret    

00803d0d <sys_cputc>:

void
sys_cputc(const char c)
{
  803d0d:	55                   	push   %ebp
  803d0e:	89 e5                	mov    %esp,%ebp
  803d10:	83 ec 04             	sub    $0x4,%esp
  803d13:	8b 45 08             	mov    0x8(%ebp),%eax
  803d16:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803d19:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803d1d:	6a 00                	push   $0x0
  803d1f:	6a 00                	push   $0x0
  803d21:	6a 00                	push   $0x0
  803d23:	6a 00                	push   $0x0
  803d25:	50                   	push   %eax
  803d26:	6a 01                	push   $0x1
  803d28:	e8 29 fe ff ff       	call   803b56 <syscall>
  803d2d:	83 c4 18             	add    $0x18,%esp
}
  803d30:	90                   	nop
  803d31:	c9                   	leave  
  803d32:	c3                   	ret    

00803d33 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803d33:	55                   	push   %ebp
  803d34:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803d36:	6a 00                	push   $0x0
  803d38:	6a 00                	push   $0x0
  803d3a:	6a 00                	push   $0x0
  803d3c:	6a 00                	push   $0x0
  803d3e:	6a 00                	push   $0x0
  803d40:	6a 14                	push   $0x14
  803d42:	e8 0f fe ff ff       	call   803b56 <syscall>
  803d47:	83 c4 18             	add    $0x18,%esp
}
  803d4a:	90                   	nop
  803d4b:	c9                   	leave  
  803d4c:	c3                   	ret    

00803d4d <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803d4d:	55                   	push   %ebp
  803d4e:	89 e5                	mov    %esp,%ebp
  803d50:	83 ec 04             	sub    $0x4,%esp
  803d53:	8b 45 10             	mov    0x10(%ebp),%eax
  803d56:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803d59:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803d5c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803d60:	8b 45 08             	mov    0x8(%ebp),%eax
  803d63:	6a 00                	push   $0x0
  803d65:	51                   	push   %ecx
  803d66:	52                   	push   %edx
  803d67:	ff 75 0c             	pushl  0xc(%ebp)
  803d6a:	50                   	push   %eax
  803d6b:	6a 15                	push   $0x15
  803d6d:	e8 e4 fd ff ff       	call   803b56 <syscall>
  803d72:	83 c4 18             	add    $0x18,%esp
}
  803d75:	c9                   	leave  
  803d76:	c3                   	ret    

00803d77 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803d77:	55                   	push   %ebp
  803d78:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803d7a:	8b 55 10             	mov    0x10(%ebp),%edx
  803d7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803d80:	6a 00                	push   $0x0
  803d82:	6a 00                	push   $0x0
  803d84:	52                   	push   %edx
  803d85:	50                   	push   %eax
  803d86:	ff 75 08             	pushl  0x8(%ebp)
  803d89:	6a 16                	push   $0x16
  803d8b:	e8 c6 fd ff ff       	call   803b56 <syscall>
  803d90:	83 c4 18             	add    $0x18,%esp
}
  803d93:	c9                   	leave  
  803d94:	c3                   	ret    

00803d95 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803d95:	55                   	push   %ebp
  803d96:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803d98:	8b 55 0c             	mov    0xc(%ebp),%edx
  803d9b:	8b 45 08             	mov    0x8(%ebp),%eax
  803d9e:	6a 00                	push   $0x0
  803da0:	6a 00                	push   $0x0
  803da2:	6a 00                	push   $0x0
  803da4:	52                   	push   %edx
  803da5:	50                   	push   %eax
  803da6:	6a 17                	push   $0x17
  803da8:	e8 a9 fd ff ff       	call   803b56 <syscall>
  803dad:	83 c4 18             	add    $0x18,%esp
}
  803db0:	c9                   	leave  
  803db1:	c3                   	ret    

00803db2 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803db2:	55                   	push   %ebp
  803db3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803db5:	8b 55 0c             	mov    0xc(%ebp),%edx
  803db8:	8b 45 08             	mov    0x8(%ebp),%eax
  803dbb:	6a 00                	push   $0x0
  803dbd:	6a 00                	push   $0x0
  803dbf:	6a 00                	push   $0x0
  803dc1:	52                   	push   %edx
  803dc2:	50                   	push   %eax
  803dc3:	6a 18                	push   $0x18
  803dc5:	e8 8c fd ff ff       	call   803b56 <syscall>
  803dca:	83 c4 18             	add    $0x18,%esp
}
  803dcd:	c9                   	leave  
  803dce:	c3                   	ret    

00803dcf <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803dcf:	55                   	push   %ebp
  803dd0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803dd2:	8b 45 08             	mov    0x8(%ebp),%eax
  803dd5:	6a 00                	push   $0x0
  803dd7:	ff 75 14             	pushl  0x14(%ebp)
  803dda:	ff 75 10             	pushl  0x10(%ebp)
  803ddd:	ff 75 0c             	pushl  0xc(%ebp)
  803de0:	50                   	push   %eax
  803de1:	6a 19                	push   $0x19
  803de3:	e8 6e fd ff ff       	call   803b56 <syscall>
  803de8:	83 c4 18             	add    $0x18,%esp
}
  803deb:	c9                   	leave  
  803dec:	c3                   	ret    

00803ded <sys_run_env>:

void sys_run_env(int32 envId)
{
  803ded:	55                   	push   %ebp
  803dee:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803df0:	8b 45 08             	mov    0x8(%ebp),%eax
  803df3:	6a 00                	push   $0x0
  803df5:	6a 00                	push   $0x0
  803df7:	6a 00                	push   $0x0
  803df9:	6a 00                	push   $0x0
  803dfb:	50                   	push   %eax
  803dfc:	6a 1a                	push   $0x1a
  803dfe:	e8 53 fd ff ff       	call   803b56 <syscall>
  803e03:	83 c4 18             	add    $0x18,%esp
}
  803e06:	90                   	nop
  803e07:	c9                   	leave  
  803e08:	c3                   	ret    

00803e09 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803e09:	55                   	push   %ebp
  803e0a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803e0c:	8b 45 08             	mov    0x8(%ebp),%eax
  803e0f:	6a 00                	push   $0x0
  803e11:	6a 00                	push   $0x0
  803e13:	6a 00                	push   $0x0
  803e15:	6a 00                	push   $0x0
  803e17:	50                   	push   %eax
  803e18:	6a 1b                	push   $0x1b
  803e1a:	e8 37 fd ff ff       	call   803b56 <syscall>
  803e1f:	83 c4 18             	add    $0x18,%esp
}
  803e22:	c9                   	leave  
  803e23:	c3                   	ret    

00803e24 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803e24:	55                   	push   %ebp
  803e25:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803e27:	6a 00                	push   $0x0
  803e29:	6a 00                	push   $0x0
  803e2b:	6a 00                	push   $0x0
  803e2d:	6a 00                	push   $0x0
  803e2f:	6a 00                	push   $0x0
  803e31:	6a 05                	push   $0x5
  803e33:	e8 1e fd ff ff       	call   803b56 <syscall>
  803e38:	83 c4 18             	add    $0x18,%esp
}
  803e3b:	c9                   	leave  
  803e3c:	c3                   	ret    

00803e3d <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803e3d:	55                   	push   %ebp
  803e3e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803e40:	6a 00                	push   $0x0
  803e42:	6a 00                	push   $0x0
  803e44:	6a 00                	push   $0x0
  803e46:	6a 00                	push   $0x0
  803e48:	6a 00                	push   $0x0
  803e4a:	6a 06                	push   $0x6
  803e4c:	e8 05 fd ff ff       	call   803b56 <syscall>
  803e51:	83 c4 18             	add    $0x18,%esp
}
  803e54:	c9                   	leave  
  803e55:	c3                   	ret    

00803e56 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803e56:	55                   	push   %ebp
  803e57:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803e59:	6a 00                	push   $0x0
  803e5b:	6a 00                	push   $0x0
  803e5d:	6a 00                	push   $0x0
  803e5f:	6a 00                	push   $0x0
  803e61:	6a 00                	push   $0x0
  803e63:	6a 07                	push   $0x7
  803e65:	e8 ec fc ff ff       	call   803b56 <syscall>
  803e6a:	83 c4 18             	add    $0x18,%esp
}
  803e6d:	c9                   	leave  
  803e6e:	c3                   	ret    

00803e6f <sys_exit_env>:


void sys_exit_env(void)
{
  803e6f:	55                   	push   %ebp
  803e70:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803e72:	6a 00                	push   $0x0
  803e74:	6a 00                	push   $0x0
  803e76:	6a 00                	push   $0x0
  803e78:	6a 00                	push   $0x0
  803e7a:	6a 00                	push   $0x0
  803e7c:	6a 1c                	push   $0x1c
  803e7e:	e8 d3 fc ff ff       	call   803b56 <syscall>
  803e83:	83 c4 18             	add    $0x18,%esp
}
  803e86:	90                   	nop
  803e87:	c9                   	leave  
  803e88:	c3                   	ret    

00803e89 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803e89:	55                   	push   %ebp
  803e8a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803e8c:	6a 00                	push   $0x0
  803e8e:	6a 00                	push   $0x0
  803e90:	ff 75 10             	pushl  0x10(%ebp)
  803e93:	ff 75 0c             	pushl  0xc(%ebp)
  803e96:	ff 75 08             	pushl  0x8(%ebp)
  803e99:	6a 13                	push   $0x13
  803e9b:	e8 b6 fc ff ff       	call   803b56 <syscall>
  803ea0:	83 c4 18             	add    $0x18,%esp
	return ;
  803ea3:	90                   	nop
}
  803ea4:	c9                   	leave  
  803ea5:	c3                   	ret    

00803ea6 <sys_rcr2>:
uint32 sys_rcr2()
{
  803ea6:	55                   	push   %ebp
  803ea7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803ea9:	6a 00                	push   $0x0
  803eab:	6a 00                	push   $0x0
  803ead:	6a 00                	push   $0x0
  803eaf:	6a 00                	push   $0x0
  803eb1:	6a 00                	push   $0x0
  803eb3:	6a 1e                	push   $0x1e
  803eb5:	e8 9c fc ff ff       	call   803b56 <syscall>
  803eba:	83 c4 18             	add    $0x18,%esp
}
  803ebd:	c9                   	leave  
  803ebe:	c3                   	ret    

00803ebf <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803ebf:	55                   	push   %ebp
  803ec0:	89 e5                	mov    %esp,%ebp
  803ec2:	83 ec 04             	sub    $0x4,%esp
  803ec5:	8b 45 08             	mov    0x8(%ebp),%eax
  803ec8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803ecb:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803ecf:	6a 00                	push   $0x0
  803ed1:	6a 00                	push   $0x0
  803ed3:	6a 00                	push   $0x0
  803ed5:	6a 00                	push   $0x0
  803ed7:	50                   	push   %eax
  803ed8:	6a 1f                	push   $0x1f
  803eda:	e8 77 fc ff ff       	call   803b56 <syscall>
  803edf:	83 c4 18             	add    $0x18,%esp
	return ;
  803ee2:	90                   	nop
}
  803ee3:	c9                   	leave  
  803ee4:	c3                   	ret    

00803ee5 <rsttst>:
void rsttst()
{
  803ee5:	55                   	push   %ebp
  803ee6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803ee8:	6a 00                	push   $0x0
  803eea:	6a 00                	push   $0x0
  803eec:	6a 00                	push   $0x0
  803eee:	6a 00                	push   $0x0
  803ef0:	6a 00                	push   $0x0
  803ef2:	6a 21                	push   $0x21
  803ef4:	e8 5d fc ff ff       	call   803b56 <syscall>
  803ef9:	83 c4 18             	add    $0x18,%esp
	return ;
  803efc:	90                   	nop
}
  803efd:	c9                   	leave  
  803efe:	c3                   	ret    

00803eff <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803eff:	55                   	push   %ebp
  803f00:	89 e5                	mov    %esp,%ebp
  803f02:	83 ec 04             	sub    $0x4,%esp
  803f05:	8b 45 14             	mov    0x14(%ebp),%eax
  803f08:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803f0b:	8b 55 18             	mov    0x18(%ebp),%edx
  803f0e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803f12:	52                   	push   %edx
  803f13:	50                   	push   %eax
  803f14:	ff 75 10             	pushl  0x10(%ebp)
  803f17:	ff 75 0c             	pushl  0xc(%ebp)
  803f1a:	ff 75 08             	pushl  0x8(%ebp)
  803f1d:	6a 20                	push   $0x20
  803f1f:	e8 32 fc ff ff       	call   803b56 <syscall>
  803f24:	83 c4 18             	add    $0x18,%esp
	return ;
  803f27:	90                   	nop
}
  803f28:	c9                   	leave  
  803f29:	c3                   	ret    

00803f2a <chktst>:
void chktst(uint32 n)
{
  803f2a:	55                   	push   %ebp
  803f2b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803f2d:	6a 00                	push   $0x0
  803f2f:	6a 00                	push   $0x0
  803f31:	6a 00                	push   $0x0
  803f33:	6a 00                	push   $0x0
  803f35:	ff 75 08             	pushl  0x8(%ebp)
  803f38:	6a 22                	push   $0x22
  803f3a:	e8 17 fc ff ff       	call   803b56 <syscall>
  803f3f:	83 c4 18             	add    $0x18,%esp
	return ;
  803f42:	90                   	nop
}
  803f43:	c9                   	leave  
  803f44:	c3                   	ret    

00803f45 <inctst>:

void inctst()
{
  803f45:	55                   	push   %ebp
  803f46:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803f48:	6a 00                	push   $0x0
  803f4a:	6a 00                	push   $0x0
  803f4c:	6a 00                	push   $0x0
  803f4e:	6a 00                	push   $0x0
  803f50:	6a 00                	push   $0x0
  803f52:	6a 23                	push   $0x23
  803f54:	e8 fd fb ff ff       	call   803b56 <syscall>
  803f59:	83 c4 18             	add    $0x18,%esp
	return ;
  803f5c:	90                   	nop
}
  803f5d:	c9                   	leave  
  803f5e:	c3                   	ret    

00803f5f <gettst>:
uint32 gettst()
{
  803f5f:	55                   	push   %ebp
  803f60:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803f62:	6a 00                	push   $0x0
  803f64:	6a 00                	push   $0x0
  803f66:	6a 00                	push   $0x0
  803f68:	6a 00                	push   $0x0
  803f6a:	6a 00                	push   $0x0
  803f6c:	6a 24                	push   $0x24
  803f6e:	e8 e3 fb ff ff       	call   803b56 <syscall>
  803f73:	83 c4 18             	add    $0x18,%esp
}
  803f76:	c9                   	leave  
  803f77:	c3                   	ret    

00803f78 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803f78:	55                   	push   %ebp
  803f79:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803f7b:	6a 00                	push   $0x0
  803f7d:	6a 00                	push   $0x0
  803f7f:	6a 00                	push   $0x0
  803f81:	6a 00                	push   $0x0
  803f83:	6a 00                	push   $0x0
  803f85:	6a 25                	push   $0x25
  803f87:	e8 ca fb ff ff       	call   803b56 <syscall>
  803f8c:	83 c4 18             	add    $0x18,%esp
  803f8f:	a3 4c 62 a4 00       	mov    %eax,0xa4624c
	return uheapPlaceStrategy ;
  803f94:	a1 4c 62 a4 00       	mov    0xa4624c,%eax
}
  803f99:	c9                   	leave  
  803f9a:	c3                   	ret    

00803f9b <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803f9b:	55                   	push   %ebp
  803f9c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803f9e:	8b 45 08             	mov    0x8(%ebp),%eax
  803fa1:	a3 4c 62 a4 00       	mov    %eax,0xa4624c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803fa6:	6a 00                	push   $0x0
  803fa8:	6a 00                	push   $0x0
  803faa:	6a 00                	push   $0x0
  803fac:	6a 00                	push   $0x0
  803fae:	ff 75 08             	pushl  0x8(%ebp)
  803fb1:	6a 26                	push   $0x26
  803fb3:	e8 9e fb ff ff       	call   803b56 <syscall>
  803fb8:	83 c4 18             	add    $0x18,%esp
	return ;
  803fbb:	90                   	nop
}
  803fbc:	c9                   	leave  
  803fbd:	c3                   	ret    

00803fbe <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803fbe:	55                   	push   %ebp
  803fbf:	89 e5                	mov    %esp,%ebp
  803fc1:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803fc2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803fc5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803fc8:	8b 55 0c             	mov    0xc(%ebp),%edx
  803fcb:	8b 45 08             	mov    0x8(%ebp),%eax
  803fce:	6a 00                	push   $0x0
  803fd0:	53                   	push   %ebx
  803fd1:	51                   	push   %ecx
  803fd2:	52                   	push   %edx
  803fd3:	50                   	push   %eax
  803fd4:	6a 27                	push   $0x27
  803fd6:	e8 7b fb ff ff       	call   803b56 <syscall>
  803fdb:	83 c4 18             	add    $0x18,%esp
}
  803fde:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803fe1:	c9                   	leave  
  803fe2:	c3                   	ret    

00803fe3 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803fe3:	55                   	push   %ebp
  803fe4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803fe6:	8b 55 0c             	mov    0xc(%ebp),%edx
  803fe9:	8b 45 08             	mov    0x8(%ebp),%eax
  803fec:	6a 00                	push   $0x0
  803fee:	6a 00                	push   $0x0
  803ff0:	6a 00                	push   $0x0
  803ff2:	52                   	push   %edx
  803ff3:	50                   	push   %eax
  803ff4:	6a 28                	push   $0x28
  803ff6:	e8 5b fb ff ff       	call   803b56 <syscall>
  803ffb:	83 c4 18             	add    $0x18,%esp
}
  803ffe:	c9                   	leave  
  803fff:	c3                   	ret    

00804000 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  804000:	55                   	push   %ebp
  804001:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  804003:	8b 4d 14             	mov    0x14(%ebp),%ecx
  804006:	8b 55 0c             	mov    0xc(%ebp),%edx
  804009:	8b 45 08             	mov    0x8(%ebp),%eax
  80400c:	6a 00                	push   $0x0
  80400e:	51                   	push   %ecx
  80400f:	ff 75 10             	pushl  0x10(%ebp)
  804012:	52                   	push   %edx
  804013:	50                   	push   %eax
  804014:	6a 29                	push   $0x29
  804016:	e8 3b fb ff ff       	call   803b56 <syscall>
  80401b:	83 c4 18             	add    $0x18,%esp
}
  80401e:	c9                   	leave  
  80401f:	c3                   	ret    

00804020 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  804020:	55                   	push   %ebp
  804021:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  804023:	6a 00                	push   $0x0
  804025:	6a 00                	push   $0x0
  804027:	ff 75 10             	pushl  0x10(%ebp)
  80402a:	ff 75 0c             	pushl  0xc(%ebp)
  80402d:	ff 75 08             	pushl  0x8(%ebp)
  804030:	6a 12                	push   $0x12
  804032:	e8 1f fb ff ff       	call   803b56 <syscall>
  804037:	83 c4 18             	add    $0x18,%esp
	return ;
  80403a:	90                   	nop
}
  80403b:	c9                   	leave  
  80403c:	c3                   	ret    

0080403d <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80403d:	55                   	push   %ebp
  80403e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  804040:	8b 55 0c             	mov    0xc(%ebp),%edx
  804043:	8b 45 08             	mov    0x8(%ebp),%eax
  804046:	6a 00                	push   $0x0
  804048:	6a 00                	push   $0x0
  80404a:	6a 00                	push   $0x0
  80404c:	52                   	push   %edx
  80404d:	50                   	push   %eax
  80404e:	6a 2a                	push   $0x2a
  804050:	e8 01 fb ff ff       	call   803b56 <syscall>
  804055:	83 c4 18             	add    $0x18,%esp
	return;
  804058:	90                   	nop
}
  804059:	c9                   	leave  
  80405a:	c3                   	ret    

0080405b <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80405b:	55                   	push   %ebp
  80405c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80405e:	6a 00                	push   $0x0
  804060:	6a 00                	push   $0x0
  804062:	6a 00                	push   $0x0
  804064:	6a 00                	push   $0x0
  804066:	6a 00                	push   $0x0
  804068:	6a 2b                	push   $0x2b
  80406a:	e8 e7 fa ff ff       	call   803b56 <syscall>
  80406f:	83 c4 18             	add    $0x18,%esp
}
  804072:	c9                   	leave  
  804073:	c3                   	ret    

00804074 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  804074:	55                   	push   %ebp
  804075:	89 e5                	mov    %esp,%ebp
  804077:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80407a:	83 ec 04             	sub    $0x4,%esp
  80407d:	68 e3 5d 80 00       	push   $0x805de3
  804082:	68 0a 01 00 00       	push   $0x10a
  804087:	68 f3 5d 80 00       	push   $0x805df3
  80408c:	e8 b5 dc ff ff       	call   801d46 <_panic>

00804091 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  804091:	55                   	push   %ebp
  804092:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  804094:	6a 00                	push   $0x0
  804096:	6a 00                	push   $0x0
  804098:	6a 00                	push   $0x0
  80409a:	ff 75 0c             	pushl  0xc(%ebp)
  80409d:	ff 75 08             	pushl  0x8(%ebp)
  8040a0:	6a 33                	push   $0x33
  8040a2:	e8 af fa ff ff       	call   803b56 <syscall>
  8040a7:	83 c4 18             	add    $0x18,%esp
	return;
  8040aa:	90                   	nop
}
  8040ab:	c9                   	leave  
  8040ac:	c3                   	ret    

008040ad <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8040ad:	55                   	push   %ebp
  8040ae:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8040b0:	6a 00                	push   $0x0
  8040b2:	6a 00                	push   $0x0
  8040b4:	6a 00                	push   $0x0
  8040b6:	ff 75 0c             	pushl  0xc(%ebp)
  8040b9:	ff 75 08             	pushl  0x8(%ebp)
  8040bc:	6a 34                	push   $0x34
  8040be:	e8 93 fa ff ff       	call   803b56 <syscall>
  8040c3:	83 c4 18             	add    $0x18,%esp
	return ;
  8040c6:	90                   	nop
}
  8040c7:	c9                   	leave  
  8040c8:	c3                   	ret    

008040c9 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8040c9:	55                   	push   %ebp
  8040ca:	89 e5                	mov    %esp,%ebp
  8040cc:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8040cf:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8040d6:	eb 36                	jmp    80410e <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8040d8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8040db:	c1 e0 04             	shl    $0x4,%eax
  8040de:	05 60 62 a4 00       	add    $0xa46260,%eax
  8040e3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8040e9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8040ec:	c1 e0 04             	shl    $0x4,%eax
  8040ef:	05 64 62 a4 00       	add    $0xa46264,%eax
  8040f4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8040fa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8040fd:	c1 e0 04             	shl    $0x4,%eax
  804100:	05 6c 62 a4 00       	add    $0xa4626c,%eax
  804105:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80410b:	ff 45 fc             	incl   -0x4(%ebp)
  80410e:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  804112:	7e c4                	jle    8040d8 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  804114:	90                   	nop
  804115:	c9                   	leave  
  804116:	c3                   	ret    

00804117 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  804117:	55                   	push   %ebp
  804118:	89 e5                	mov    %esp,%ebp
  80411a:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80411d:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  804124:	eb 24                	jmp    80414a <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  804126:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804129:	c1 e0 04             	shl    $0x4,%eax
  80412c:	05 6c 62 a4 00       	add    $0xa4626c,%eax
  804131:	8b 00                	mov    (%eax),%eax
  804133:	83 ec 04             	sub    $0x4,%esp
  804136:	50                   	push   %eax
  804137:	ff 75 f4             	pushl  -0xc(%ebp)
  80413a:	68 04 5e 80 00       	push   $0x805e04
  80413f:	e8 d0 de ff ff       	call   802014 <cprintf>
  804144:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  804147:	ff 45 f4             	incl   -0xc(%ebp)
  80414a:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80414e:	7e d6                	jle    804126 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  804150:	90                   	nop
  804151:	c9                   	leave  
  804152:	c3                   	ret    

00804153 <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  804153:	55                   	push   %ebp
  804154:	89 e5                	mov    %esp,%ebp
  804156:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  804159:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80415d:	75 07                	jne    804166 <get_block_size+0x13>
  80415f:	b8 00 00 00 00       	mov    $0x0,%eax
  804164:	eb 1c                	jmp    804182 <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  804166:	8b 45 08             	mov    0x8(%ebp),%eax
  804169:	83 e8 0a             	sub    $0xa,%eax
  80416c:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  80416f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  804172:	8a 00                	mov    (%eax),%al
  804174:	0f b6 c0             	movzbl %al,%eax
  804177:	ba 01 00 00 00       	mov    $0x1,%edx
  80417c:	88 c1                	mov    %al,%cl
  80417e:	d3 e2                	shl    %cl,%edx
  804180:	89 d0                	mov    %edx,%eax
}
  804182:	c9                   	leave  
  804183:	c3                   	ret    

00804184 <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  804184:	55                   	push   %ebp
  804185:	89 e5                	mov    %esp,%ebp
  804187:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  80418a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80418e:	74 09                	je     804199 <alloc_block+0x15>
  804190:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  804197:	76 0a                	jbe    8041a3 <alloc_block+0x1f>
  804199:	b8 00 00 00 00       	mov    $0x0,%eax
  80419e:	e9 45 03 00 00       	jmp    8044e8 <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  8041a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8041a6:	83 c0 0a             	add    $0xa,%eax
  8041a9:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  8041ac:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  8041b0:	eb 1b                	jmp    8041cd <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  8041b2:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  8041b6:	ba 01 00 00 00       	mov    $0x1,%edx
  8041bb:	88 c1                	mov    %al,%cl
  8041bd:	d3 e2                	shl    %cl,%edx
  8041bf:	89 d0                	mov    %edx,%eax
  8041c1:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8041c4:	73 0f                	jae    8041d5 <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  8041c6:	8a 45 f7             	mov    -0x9(%ebp),%al
  8041c9:	40                   	inc    %eax
  8041ca:	88 45 f7             	mov    %al,-0x9(%ebp)
  8041cd:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  8041d1:	76 df                	jbe    8041b2 <alloc_block+0x2e>
  8041d3:	eb 01                	jmp    8041d6 <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  8041d5:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  8041d6:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  8041da:	76 0a                	jbe    8041e6 <alloc_block+0x62>
  8041dc:	b8 00 00 00 00       	mov    $0x0,%eax
  8041e1:	e9 02 03 00 00       	jmp    8044e8 <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  8041e6:	8a 45 f7             	mov    -0x9(%ebp),%al
  8041e9:	88 45 f6             	mov    %al,-0xa(%ebp)
  8041ec:	eb 19                	jmp    804207 <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  8041ee:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8041f2:	c1 e0 04             	shl    $0x4,%eax
  8041f5:	05 60 62 a4 00       	add    $0xa46260,%eax
  8041fa:	8b 00                	mov    (%eax),%eax
  8041fc:	85 c0                	test   %eax,%eax
  8041fe:	75 0f                	jne    80420f <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  804200:	8a 45 f6             	mov    -0xa(%ebp),%al
  804203:	40                   	inc    %eax
  804204:	88 45 f6             	mov    %al,-0xa(%ebp)
  804207:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  80420b:	76 e1                	jbe    8041ee <alloc_block+0x6a>
  80420d:	eb 01                	jmp    804210 <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  80420f:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  804210:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  804214:	0f 86 0b 01 00 00    	jbe    804325 <alloc_block+0x1a1>
		void *page =create_buddy_space();
  80421a:	e8 19 ed ff ff       	call   802f38 <create_buddy_space>
  80421f:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  804222:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  804226:	75 0a                	jne    804232 <alloc_block+0xae>
  804228:	b8 00 00 00 00       	mov    $0x0,%eax
  80422d:	e9 b6 02 00 00       	jmp    8044e8 <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  804232:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804235:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  804238:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80423b:	05 00 08 00 00       	add    $0x800,%eax
  804240:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  804243:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804246:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  804249:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80424c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  804250:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804253:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  804256:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804259:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  80425d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  804261:	75 14                	jne    804277 <alloc_block+0xf3>
  804263:	83 ec 04             	sub    $0x4,%esp
  804266:	68 14 5e 80 00       	push   $0x805e14
  80426b:	6a 55                	push   $0x55
  80426d:	68 37 5e 80 00       	push   $0x805e37
  804272:	e8 cf da ff ff       	call   801d46 <_panic>
  804277:	8b 15 10 63 a4 00    	mov    0xa46310,%edx
  80427d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804280:	89 50 02             	mov    %edx,0x2(%eax)
  804283:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804286:	8b 40 02             	mov    0x2(%eax),%eax
  804289:	85 c0                	test   %eax,%eax
  80428b:	74 0d                	je     80429a <alloc_block+0x116>
  80428d:	a1 10 63 a4 00       	mov    0xa46310,%eax
  804292:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804295:	89 50 06             	mov    %edx,0x6(%eax)
  804298:	eb 08                	jmp    8042a2 <alloc_block+0x11e>
  80429a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80429d:	a3 14 63 a4 00       	mov    %eax,0xa46314
  8042a2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042a5:	a3 10 63 a4 00       	mov    %eax,0xa46310
  8042aa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042ad:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8042b4:	a1 1c 63 a4 00       	mov    0xa4631c,%eax
  8042b9:	40                   	inc    %eax
  8042ba:	a3 1c 63 a4 00       	mov    %eax,0xa4631c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  8042bf:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8042c3:	75 14                	jne    8042d9 <alloc_block+0x155>
  8042c5:	83 ec 04             	sub    $0x4,%esp
  8042c8:	68 14 5e 80 00       	push   $0x805e14
  8042cd:	6a 56                	push   $0x56
  8042cf:	68 37 5e 80 00       	push   $0x805e37
  8042d4:	e8 6d da ff ff       	call   801d46 <_panic>
  8042d9:	8b 15 10 63 a4 00    	mov    0xa46310,%edx
  8042df:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8042e2:	89 50 02             	mov    %edx,0x2(%eax)
  8042e5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8042e8:	8b 40 02             	mov    0x2(%eax),%eax
  8042eb:	85 c0                	test   %eax,%eax
  8042ed:	74 0d                	je     8042fc <alloc_block+0x178>
  8042ef:	a1 10 63 a4 00       	mov    0xa46310,%eax
  8042f4:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8042f7:	89 50 06             	mov    %edx,0x6(%eax)
  8042fa:	eb 08                	jmp    804304 <alloc_block+0x180>
  8042fc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8042ff:	a3 14 63 a4 00       	mov    %eax,0xa46314
  804304:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804307:	a3 10 63 a4 00       	mov    %eax,0xa46310
  80430c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80430f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804316:	a1 1c 63 a4 00       	mov    0xa4631c,%eax
  80431b:	40                   	inc    %eax
  80431c:	a3 1c 63 a4 00       	mov    %eax,0xa4631c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  804321:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  804325:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  804329:	c1 e0 04             	shl    $0x4,%eax
  80432c:	05 60 62 a4 00       	add    $0xa46260,%eax
  804331:	8b 00                	mov    (%eax),%eax
  804333:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  804336:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80433a:	75 14                	jne    804350 <alloc_block+0x1cc>
  80433c:	83 ec 04             	sub    $0x4,%esp
  80433f:	68 4f 5e 80 00       	push   $0x805e4f
  804344:	6a 5a                	push   $0x5a
  804346:	68 37 5e 80 00       	push   $0x805e37
  80434b:	e8 f6 d9 ff ff       	call   801d46 <_panic>
  804350:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804353:	8b 40 02             	mov    0x2(%eax),%eax
  804356:	85 c0                	test   %eax,%eax
  804358:	74 11                	je     80436b <alloc_block+0x1e7>
  80435a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80435d:	8b 40 02             	mov    0x2(%eax),%eax
  804360:	8b 55 f0             	mov    -0x10(%ebp),%edx
  804363:	8b 52 06             	mov    0x6(%edx),%edx
  804366:	89 50 06             	mov    %edx,0x6(%eax)
  804369:	eb 15                	jmp    804380 <alloc_block+0x1fc>
  80436b:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  80436f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804372:	8b 40 06             	mov    0x6(%eax),%eax
  804375:	c1 e2 04             	shl    $0x4,%edx
  804378:	81 c2 64 62 a4 00    	add    $0xa46264,%edx
  80437e:	89 02                	mov    %eax,(%edx)
  804380:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804383:	8b 40 06             	mov    0x6(%eax),%eax
  804386:	85 c0                	test   %eax,%eax
  804388:	74 11                	je     80439b <alloc_block+0x217>
  80438a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80438d:	8b 40 06             	mov    0x6(%eax),%eax
  804390:	8b 55 f0             	mov    -0x10(%ebp),%edx
  804393:	8b 52 02             	mov    0x2(%edx),%edx
  804396:	89 50 02             	mov    %edx,0x2(%eax)
  804399:	eb 15                	jmp    8043b0 <alloc_block+0x22c>
  80439b:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  80439f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043a2:	8b 40 02             	mov    0x2(%eax),%eax
  8043a5:	c1 e2 04             	shl    $0x4,%edx
  8043a8:	81 c2 60 62 a4 00    	add    $0xa46260,%edx
  8043ae:	89 02                	mov    %eax,(%edx)
  8043b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043b3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8043ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043bd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8043c4:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8043c8:	89 c2                	mov    %eax,%edx
  8043ca:	c1 e2 04             	shl    $0x4,%edx
  8043cd:	81 c2 6c 62 a4 00    	add    $0xa4626c,%edx
  8043d3:	8b 12                	mov    (%edx),%edx
  8043d5:	4a                   	dec    %edx
  8043d6:	c1 e0 04             	shl    $0x4,%eax
  8043d9:	05 6c 62 a4 00       	add    $0xa4626c,%eax
  8043de:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  8043e0:	e9 e2 00 00 00       	jmp    8044c7 <alloc_block+0x343>
		foundLevel--;
  8043e5:	8a 45 f6             	mov    -0xa(%ebp),%al
  8043e8:	48                   	dec    %eax
  8043e9:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  8043ec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043ef:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  8043f2:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8043f6:	ba 01 00 00 00       	mov    $0x1,%edx
  8043fb:	88 c1                	mov    %al,%cl
  8043fd:	d3 e2                	shl    %cl,%edx
  8043ff:	89 d0                	mov    %edx,%eax
  804401:	89 c2                	mov    %eax,%edx
  804403:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804406:	01 d0                	add    %edx,%eax
  804408:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  80440b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80440e:	8a 55 f6             	mov    -0xa(%ebp),%dl
  804411:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  804413:	8b 45 dc             	mov    -0x24(%ebp),%eax
  804416:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  80441a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80441d:	8a 55 f6             	mov    -0xa(%ebp),%dl
  804420:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  804422:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804425:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  804429:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80442d:	75 14                	jne    804443 <alloc_block+0x2bf>
  80442f:	83 ec 04             	sub    $0x4,%esp
  804432:	68 14 5e 80 00       	push   $0x805e14
  804437:	6a 63                	push   $0x63
  804439:	68 37 5e 80 00       	push   $0x805e37
  80443e:	e8 03 d9 ff ff       	call   801d46 <_panic>
  804443:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  804447:	c1 e0 04             	shl    $0x4,%eax
  80444a:	05 60 62 a4 00       	add    $0xa46260,%eax
  80444f:	8b 10                	mov    (%eax),%edx
  804451:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804454:	89 50 02             	mov    %edx,0x2(%eax)
  804457:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80445a:	8b 40 02             	mov    0x2(%eax),%eax
  80445d:	85 c0                	test   %eax,%eax
  80445f:	74 16                	je     804477 <alloc_block+0x2f3>
  804461:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  804465:	c1 e0 04             	shl    $0x4,%eax
  804468:	05 60 62 a4 00       	add    $0xa46260,%eax
  80446d:	8b 00                	mov    (%eax),%eax
  80446f:	8b 55 d8             	mov    -0x28(%ebp),%edx
  804472:	89 50 06             	mov    %edx,0x6(%eax)
  804475:	eb 12                	jmp    804489 <alloc_block+0x305>
  804477:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80447b:	c1 e0 04             	shl    $0x4,%eax
  80447e:	8d 90 64 62 a4 00    	lea    0xa46264(%eax),%edx
  804484:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804487:	89 02                	mov    %eax,(%edx)
  804489:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80448d:	c1 e0 04             	shl    $0x4,%eax
  804490:	8d 90 60 62 a4 00    	lea    0xa46260(%eax),%edx
  804496:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804499:	89 02                	mov    %eax,(%edx)
  80449b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80449e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8044a5:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8044a9:	89 c2                	mov    %eax,%edx
  8044ab:	c1 e2 04             	shl    $0x4,%edx
  8044ae:	81 c2 6c 62 a4 00    	add    $0xa4626c,%edx
  8044b4:	8b 12                	mov    (%edx),%edx
  8044b6:	42                   	inc    %edx
  8044b7:	c1 e0 04             	shl    $0x4,%eax
  8044ba:	05 6c 62 a4 00       	add    $0xa4626c,%eax
  8044bf:	89 10                	mov    %edx,(%eax)
	    block =left;
  8044c1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8044c4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  8044c7:	8a 45 f6             	mov    -0xa(%ebp),%al
  8044ca:	3a 45 f7             	cmp    -0x9(%ebp),%al
  8044cd:	0f 87 12 ff ff ff    	ja     8043e5 <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  8044d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044d6:	8a 55 f7             	mov    -0x9(%ebp),%dl
  8044d9:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  8044db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044de:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  8044e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044e5:	83 c0 0a             	add    $0xa,%eax
}
  8044e8:	c9                   	leave  
  8044e9:	c3                   	ret    

008044ea <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  8044ea:	55                   	push   %ebp
  8044eb:	89 e5                	mov    %esp,%ebp
  8044ed:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  8044f0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8044f4:	0f 84 3c 02 00 00    	je     804736 <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  8044fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8044fd:	83 e8 0a             	sub    $0xa,%eax
  804500:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  804503:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804506:	8a 40 01             	mov    0x1(%eax),%al
  804509:	3c 01                	cmp    $0x1,%al
  80450b:	0f 84 28 02 00 00    	je     804739 <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  804511:	e9 5b 01 00 00       	jmp    804671 <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  804516:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804519:	8a 00                	mov    (%eax),%al
  80451b:	0f b6 c0             	movzbl %al,%eax
  80451e:	ba 01 00 00 00       	mov    $0x1,%edx
  804523:	88 c1                	mov    %al,%cl
  804525:	d3 e2                	shl    %cl,%edx
  804527:	89 d0                	mov    %edx,%eax
  804529:	89 c2                	mov    %eax,%edx
  80452b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80452e:	31 d0                	xor    %edx,%eax
  804530:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  804533:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804536:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  804539:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80453c:	8a 40 01             	mov    0x1(%eax),%al
  80453f:	84 c0                	test   %al,%al
  804541:	0f 84 37 01 00 00    	je     80467e <free_block+0x194>
  804547:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80454a:	8a 10                	mov    (%eax),%dl
  80454c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80454f:	8a 00                	mov    (%eax),%al
  804551:	38 c2                	cmp    %al,%dl
  804553:	0f 85 25 01 00 00    	jne    80467e <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  804559:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80455d:	75 14                	jne    804573 <free_block+0x89>
  80455f:	83 ec 04             	sub    $0x4,%esp
  804562:	68 4f 5e 80 00       	push   $0x805e4f
  804567:	6a 7a                	push   $0x7a
  804569:	68 37 5e 80 00       	push   $0x805e37
  80456e:	e8 d3 d7 ff ff       	call   801d46 <_panic>
  804573:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804576:	8b 40 02             	mov    0x2(%eax),%eax
  804579:	85 c0                	test   %eax,%eax
  80457b:	74 11                	je     80458e <free_block+0xa4>
  80457d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804580:	8b 40 02             	mov    0x2(%eax),%eax
  804583:	8b 55 ec             	mov    -0x14(%ebp),%edx
  804586:	8b 52 06             	mov    0x6(%edx),%edx
  804589:	89 50 06             	mov    %edx,0x6(%eax)
  80458c:	eb 19                	jmp    8045a7 <free_block+0xbd>
  80458e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804591:	8a 00                	mov    (%eax),%al
  804593:	0f b6 d0             	movzbl %al,%edx
  804596:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804599:	8b 40 06             	mov    0x6(%eax),%eax
  80459c:	c1 e2 04             	shl    $0x4,%edx
  80459f:	81 c2 64 62 a4 00    	add    $0xa46264,%edx
  8045a5:	89 02                	mov    %eax,(%edx)
  8045a7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045aa:	8b 40 06             	mov    0x6(%eax),%eax
  8045ad:	85 c0                	test   %eax,%eax
  8045af:	74 11                	je     8045c2 <free_block+0xd8>
  8045b1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045b4:	8b 40 06             	mov    0x6(%eax),%eax
  8045b7:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8045ba:	8b 52 02             	mov    0x2(%edx),%edx
  8045bd:	89 50 02             	mov    %edx,0x2(%eax)
  8045c0:	eb 19                	jmp    8045db <free_block+0xf1>
  8045c2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045c5:	8a 00                	mov    (%eax),%al
  8045c7:	0f b6 d0             	movzbl %al,%edx
  8045ca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045cd:	8b 40 02             	mov    0x2(%eax),%eax
  8045d0:	c1 e2 04             	shl    $0x4,%edx
  8045d3:	81 c2 60 62 a4 00    	add    $0xa46260,%edx
  8045d9:	89 02                	mov    %eax,(%edx)
  8045db:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045de:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8045e5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045e8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8045ef:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045f2:	8a 00                	mov    (%eax),%al
  8045f4:	0f b6 c0             	movzbl %al,%eax
  8045f7:	89 c2                	mov    %eax,%edx
  8045f9:	c1 e2 04             	shl    $0x4,%edx
  8045fc:	81 c2 6c 62 a4 00    	add    $0xa4626c,%edx
  804602:	8b 12                	mov    (%edx),%edx
  804604:	4a                   	dec    %edx
  804605:	c1 e0 04             	shl    $0x4,%eax
  804608:	05 6c 62 a4 00       	add    $0xa4626c,%eax
  80460d:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  80460f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  804612:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804615:	39 c2                	cmp    %eax,%edx
  804617:	73 15                	jae    80462e <free_block+0x144>
			block->level =0;
  804619:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80461c:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  80461f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804622:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  804626:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804629:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80462c:	eb 0d                	jmp    80463b <free_block+0x151>
		} else {
			buddy->level =0;
  80462e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804631:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  804634:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804637:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  80463b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80463e:	8a 00                	mov    (%eax),%al
  804640:	3c 0b                	cmp    $0xb,%al
  804642:	75 20                	jne    804664 <free_block+0x17a>
			block->level =0;
  804644:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804647:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  80464a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80464d:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  804651:	83 ec 0c             	sub    $0xc,%esp
  804654:	ff 75 f4             	pushl  -0xc(%ebp)
  804657:	e8 23 e9 ff ff       	call   802f7f <delete_buddy_space>
  80465c:	83 c4 10             	add    $0x10,%esp
			return;
  80465f:	e9 d6 00 00 00       	jmp    80473a <free_block+0x250>
		}
		block->level++;
  804664:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804667:	8a 00                	mov    (%eax),%al
  804669:	8d 50 01             	lea    0x1(%eax),%edx
  80466c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80466f:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  804671:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804674:	8a 00                	mov    (%eax),%al
  804676:	3c 0b                	cmp    $0xb,%al
  804678:	0f 86 98 fe ff ff    	jbe    804516 <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  80467e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804681:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  804685:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  804689:	75 17                	jne    8046a2 <free_block+0x1b8>
  80468b:	83 ec 04             	sub    $0x4,%esp
  80468e:	68 70 5e 80 00       	push   $0x805e70
  804693:	68 8c 00 00 00       	push   $0x8c
  804698:	68 37 5e 80 00       	push   $0x805e37
  80469d:	e8 a4 d6 ff ff       	call   801d46 <_panic>
  8046a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8046a5:	8a 00                	mov    (%eax),%al
  8046a7:	0f b6 c0             	movzbl %al,%eax
  8046aa:	c1 e0 04             	shl    $0x4,%eax
  8046ad:	05 64 62 a4 00       	add    $0xa46264,%eax
  8046b2:	8b 10                	mov    (%eax),%edx
  8046b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8046b7:	89 50 06             	mov    %edx,0x6(%eax)
  8046ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8046bd:	8b 40 06             	mov    0x6(%eax),%eax
  8046c0:	85 c0                	test   %eax,%eax
  8046c2:	74 1a                	je     8046de <free_block+0x1f4>
  8046c4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8046c7:	8a 00                	mov    (%eax),%al
  8046c9:	0f b6 c0             	movzbl %al,%eax
  8046cc:	c1 e0 04             	shl    $0x4,%eax
  8046cf:	05 64 62 a4 00       	add    $0xa46264,%eax
  8046d4:	8b 00                	mov    (%eax),%eax
  8046d6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8046d9:	89 50 02             	mov    %edx,0x2(%eax)
  8046dc:	eb 16                	jmp    8046f4 <free_block+0x20a>
  8046de:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8046e1:	8a 00                	mov    (%eax),%al
  8046e3:	0f b6 c0             	movzbl %al,%eax
  8046e6:	c1 e0 04             	shl    $0x4,%eax
  8046e9:	8d 90 60 62 a4 00    	lea    0xa46260(%eax),%edx
  8046ef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8046f2:	89 02                	mov    %eax,(%edx)
  8046f4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8046f7:	8a 00                	mov    (%eax),%al
  8046f9:	0f b6 c0             	movzbl %al,%eax
  8046fc:	c1 e0 04             	shl    $0x4,%eax
  8046ff:	8d 90 64 62 a4 00    	lea    0xa46264(%eax),%edx
  804705:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804708:	89 02                	mov    %eax,(%edx)
  80470a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80470d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804714:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804717:	8a 00                	mov    (%eax),%al
  804719:	0f b6 c0             	movzbl %al,%eax
  80471c:	89 c2                	mov    %eax,%edx
  80471e:	c1 e2 04             	shl    $0x4,%edx
  804721:	81 c2 6c 62 a4 00    	add    $0xa4626c,%edx
  804727:	8b 12                	mov    (%edx),%edx
  804729:	42                   	inc    %edx
  80472a:	c1 e0 04             	shl    $0x4,%eax
  80472d:	05 6c 62 a4 00       	add    $0xa4626c,%eax
  804732:	89 10                	mov    %edx,(%eax)
  804734:	eb 04                	jmp    80473a <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  804736:	90                   	nop
  804737:	eb 01                	jmp    80473a <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  804739:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  80473a:	c9                   	leave  
  80473b:	c3                   	ret    

0080473c <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  80473c:	55                   	push   %ebp
  80473d:	89 e5                	mov    %esp,%ebp
  80473f:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  804742:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  804746:	75 13                	jne    80475b <realloc_block+0x1f>
  804748:	83 ec 0c             	sub    $0xc,%esp
  80474b:	ff 75 0c             	pushl  0xc(%ebp)
  80474e:	e8 31 fa ff ff       	call   804184 <alloc_block>
  804753:	83 c4 10             	add    $0x10,%esp
  804756:	e9 cb 01 00 00       	jmp    804926 <realloc_block+0x1ea>
	if (newSize == 0) {
  80475b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80475f:	75 18                	jne    804779 <realloc_block+0x3d>
		free_block(va);
  804761:	83 ec 0c             	sub    $0xc,%esp
  804764:	ff 75 08             	pushl  0x8(%ebp)
  804767:	e8 7e fd ff ff       	call   8044ea <free_block>
  80476c:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80476f:	b8 00 00 00 00       	mov    $0x0,%eax
  804774:	e9 ad 01 00 00       	jmp    804926 <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  804779:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  804780:	76 0a                	jbe    80478c <realloc_block+0x50>
  804782:	b8 00 00 00 00       	mov    $0x0,%eax
  804787:	e9 9a 01 00 00       	jmp    804926 <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  80478c:	8b 45 08             	mov    0x8(%ebp),%eax
  80478f:	83 e8 0a             	sub    $0xa,%eax
  804792:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  804795:	8b 45 0c             	mov    0xc(%ebp),%eax
  804798:	83 c0 0a             	add    $0xa,%eax
  80479b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  80479e:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  8047a2:	eb 07                	jmp    8047ab <realloc_block+0x6f>
  8047a4:	8a 45 f7             	mov    -0x9(%ebp),%al
  8047a7:	40                   	inc    %eax
  8047a8:	88 45 f7             	mov    %al,-0x9(%ebp)
  8047ab:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  8047af:	ba 01 00 00 00       	mov    $0x1,%edx
  8047b4:	88 c1                	mov    %al,%cl
  8047b6:	d3 e2                	shl    %cl,%edx
  8047b8:	89 d0                	mov    %edx,%eax
  8047ba:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8047bd:	72 e5                	jb     8047a4 <realloc_block+0x68>
	if (newLevel <= block->level) {
  8047bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8047c2:	8a 00                	mov    (%eax),%al
  8047c4:	3a 45 f7             	cmp    -0x9(%ebp),%al
  8047c7:	0f 82 02 01 00 00    	jb     8048cf <realloc_block+0x193>
		while (block->level > newLevel) {
  8047cd:	e9 ea 00 00 00       	jmp    8048bc <realloc_block+0x180>
			block->level--;
  8047d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8047d5:	8a 00                	mov    (%eax),%al
  8047d7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8047da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8047dd:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  8047df:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8047e2:	8a 00                	mov    (%eax),%al
  8047e4:	0f b6 c0             	movzbl %al,%eax
  8047e7:	ba 01 00 00 00       	mov    $0x1,%edx
  8047ec:	88 c1                	mov    %al,%cl
  8047ee:	d3 e2                	shl    %cl,%edx
  8047f0:	89 d0                	mov    %edx,%eax
  8047f2:	89 c2                	mov    %eax,%edx
  8047f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8047f7:	01 d0                	add    %edx,%eax
  8047f9:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  8047fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8047ff:	8a 10                	mov    (%eax),%dl
  804801:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804804:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  804806:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804809:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  80480d:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  804811:	75 17                	jne    80482a <realloc_block+0xee>
  804813:	83 ec 04             	sub    $0x4,%esp
  804816:	68 14 5e 80 00       	push   $0x805e14
  80481b:	68 ab 00 00 00       	push   $0xab
  804820:	68 37 5e 80 00       	push   $0x805e37
  804825:	e8 1c d5 ff ff       	call   801d46 <_panic>
  80482a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80482d:	8a 00                	mov    (%eax),%al
  80482f:	0f b6 c0             	movzbl %al,%eax
  804832:	c1 e0 04             	shl    $0x4,%eax
  804835:	05 60 62 a4 00       	add    $0xa46260,%eax
  80483a:	8b 10                	mov    (%eax),%edx
  80483c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80483f:	89 50 02             	mov    %edx,0x2(%eax)
  804842:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804845:	8b 40 02             	mov    0x2(%eax),%eax
  804848:	85 c0                	test   %eax,%eax
  80484a:	74 1a                	je     804866 <realloc_block+0x12a>
  80484c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80484f:	8a 00                	mov    (%eax),%al
  804851:	0f b6 c0             	movzbl %al,%eax
  804854:	c1 e0 04             	shl    $0x4,%eax
  804857:	05 60 62 a4 00       	add    $0xa46260,%eax
  80485c:	8b 00                	mov    (%eax),%eax
  80485e:	8b 55 e8             	mov    -0x18(%ebp),%edx
  804861:	89 50 06             	mov    %edx,0x6(%eax)
  804864:	eb 16                	jmp    80487c <realloc_block+0x140>
  804866:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804869:	8a 00                	mov    (%eax),%al
  80486b:	0f b6 c0             	movzbl %al,%eax
  80486e:	c1 e0 04             	shl    $0x4,%eax
  804871:	8d 90 64 62 a4 00    	lea    0xa46264(%eax),%edx
  804877:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80487a:	89 02                	mov    %eax,(%edx)
  80487c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80487f:	8a 00                	mov    (%eax),%al
  804881:	0f b6 c0             	movzbl %al,%eax
  804884:	c1 e0 04             	shl    $0x4,%eax
  804887:	8d 90 60 62 a4 00    	lea    0xa46260(%eax),%edx
  80488d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804890:	89 02                	mov    %eax,(%edx)
  804892:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804895:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80489c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80489f:	8a 00                	mov    (%eax),%al
  8048a1:	0f b6 c0             	movzbl %al,%eax
  8048a4:	89 c2                	mov    %eax,%edx
  8048a6:	c1 e2 04             	shl    $0x4,%edx
  8048a9:	81 c2 6c 62 a4 00    	add    $0xa4626c,%edx
  8048af:	8b 12                	mov    (%edx),%edx
  8048b1:	42                   	inc    %edx
  8048b2:	c1 e0 04             	shl    $0x4,%eax
  8048b5:	05 6c 62 a4 00       	add    $0xa4626c,%eax
  8048ba:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  8048bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048bf:	8a 00                	mov    (%eax),%al
  8048c1:	3a 45 f7             	cmp    -0x9(%ebp),%al
  8048c4:	0f 87 08 ff ff ff    	ja     8047d2 <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  8048ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8048cd:	eb 57                	jmp    804926 <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  8048cf:	83 ec 0c             	sub    $0xc,%esp
  8048d2:	ff 75 0c             	pushl  0xc(%ebp)
  8048d5:	e8 aa f8 ff ff       	call   804184 <alloc_block>
  8048da:	83 c4 10             	add    $0x10,%esp
  8048dd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  8048e0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8048e4:	75 07                	jne    8048ed <realloc_block+0x1b1>
  8048e6:	b8 00 00 00 00       	mov    $0x0,%eax
  8048eb:	eb 39                	jmp    804926 <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  8048ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048f0:	8a 00                	mov    (%eax),%al
  8048f2:	0f b6 c0             	movzbl %al,%eax
  8048f5:	ba 01 00 00 00       	mov    $0x1,%edx
  8048fa:	88 c1                	mov    %al,%cl
  8048fc:	d3 e2                	shl    %cl,%edx
  8048fe:	89 d0                	mov    %edx,%eax
  804900:	83 e8 0a             	sub    $0xa,%eax
  804903:	83 ec 04             	sub    $0x4,%esp
  804906:	50                   	push   %eax
  804907:	ff 75 08             	pushl  0x8(%ebp)
  80490a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80490d:	e8 6c e0 ff ff       	call   80297e <memcpy>
  804912:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  804915:	83 ec 0c             	sub    $0xc,%esp
  804918:	ff 75 08             	pushl  0x8(%ebp)
  80491b:	e8 ca fb ff ff       	call   8044ea <free_block>
  804920:	83 c4 10             	add    $0x10,%esp
	return newVA;
  804923:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  804926:	c9                   	leave  
  804927:	c3                   	ret    

00804928 <__udivdi3>:
  804928:	55                   	push   %ebp
  804929:	57                   	push   %edi
  80492a:	56                   	push   %esi
  80492b:	53                   	push   %ebx
  80492c:	83 ec 1c             	sub    $0x1c,%esp
  80492f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  804933:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  804937:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80493b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80493f:	89 ca                	mov    %ecx,%edx
  804941:	89 f8                	mov    %edi,%eax
  804943:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  804947:	85 f6                	test   %esi,%esi
  804949:	75 2d                	jne    804978 <__udivdi3+0x50>
  80494b:	39 cf                	cmp    %ecx,%edi
  80494d:	77 65                	ja     8049b4 <__udivdi3+0x8c>
  80494f:	89 fd                	mov    %edi,%ebp
  804951:	85 ff                	test   %edi,%edi
  804953:	75 0b                	jne    804960 <__udivdi3+0x38>
  804955:	b8 01 00 00 00       	mov    $0x1,%eax
  80495a:	31 d2                	xor    %edx,%edx
  80495c:	f7 f7                	div    %edi
  80495e:	89 c5                	mov    %eax,%ebp
  804960:	31 d2                	xor    %edx,%edx
  804962:	89 c8                	mov    %ecx,%eax
  804964:	f7 f5                	div    %ebp
  804966:	89 c1                	mov    %eax,%ecx
  804968:	89 d8                	mov    %ebx,%eax
  80496a:	f7 f5                	div    %ebp
  80496c:	89 cf                	mov    %ecx,%edi
  80496e:	89 fa                	mov    %edi,%edx
  804970:	83 c4 1c             	add    $0x1c,%esp
  804973:	5b                   	pop    %ebx
  804974:	5e                   	pop    %esi
  804975:	5f                   	pop    %edi
  804976:	5d                   	pop    %ebp
  804977:	c3                   	ret    
  804978:	39 ce                	cmp    %ecx,%esi
  80497a:	77 28                	ja     8049a4 <__udivdi3+0x7c>
  80497c:	0f bd fe             	bsr    %esi,%edi
  80497f:	83 f7 1f             	xor    $0x1f,%edi
  804982:	75 40                	jne    8049c4 <__udivdi3+0x9c>
  804984:	39 ce                	cmp    %ecx,%esi
  804986:	72 0a                	jb     804992 <__udivdi3+0x6a>
  804988:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80498c:	0f 87 9e 00 00 00    	ja     804a30 <__udivdi3+0x108>
  804992:	b8 01 00 00 00       	mov    $0x1,%eax
  804997:	89 fa                	mov    %edi,%edx
  804999:	83 c4 1c             	add    $0x1c,%esp
  80499c:	5b                   	pop    %ebx
  80499d:	5e                   	pop    %esi
  80499e:	5f                   	pop    %edi
  80499f:	5d                   	pop    %ebp
  8049a0:	c3                   	ret    
  8049a1:	8d 76 00             	lea    0x0(%esi),%esi
  8049a4:	31 ff                	xor    %edi,%edi
  8049a6:	31 c0                	xor    %eax,%eax
  8049a8:	89 fa                	mov    %edi,%edx
  8049aa:	83 c4 1c             	add    $0x1c,%esp
  8049ad:	5b                   	pop    %ebx
  8049ae:	5e                   	pop    %esi
  8049af:	5f                   	pop    %edi
  8049b0:	5d                   	pop    %ebp
  8049b1:	c3                   	ret    
  8049b2:	66 90                	xchg   %ax,%ax
  8049b4:	89 d8                	mov    %ebx,%eax
  8049b6:	f7 f7                	div    %edi
  8049b8:	31 ff                	xor    %edi,%edi
  8049ba:	89 fa                	mov    %edi,%edx
  8049bc:	83 c4 1c             	add    $0x1c,%esp
  8049bf:	5b                   	pop    %ebx
  8049c0:	5e                   	pop    %esi
  8049c1:	5f                   	pop    %edi
  8049c2:	5d                   	pop    %ebp
  8049c3:	c3                   	ret    
  8049c4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8049c9:	89 eb                	mov    %ebp,%ebx
  8049cb:	29 fb                	sub    %edi,%ebx
  8049cd:	89 f9                	mov    %edi,%ecx
  8049cf:	d3 e6                	shl    %cl,%esi
  8049d1:	89 c5                	mov    %eax,%ebp
  8049d3:	88 d9                	mov    %bl,%cl
  8049d5:	d3 ed                	shr    %cl,%ebp
  8049d7:	89 e9                	mov    %ebp,%ecx
  8049d9:	09 f1                	or     %esi,%ecx
  8049db:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8049df:	89 f9                	mov    %edi,%ecx
  8049e1:	d3 e0                	shl    %cl,%eax
  8049e3:	89 c5                	mov    %eax,%ebp
  8049e5:	89 d6                	mov    %edx,%esi
  8049e7:	88 d9                	mov    %bl,%cl
  8049e9:	d3 ee                	shr    %cl,%esi
  8049eb:	89 f9                	mov    %edi,%ecx
  8049ed:	d3 e2                	shl    %cl,%edx
  8049ef:	8b 44 24 08          	mov    0x8(%esp),%eax
  8049f3:	88 d9                	mov    %bl,%cl
  8049f5:	d3 e8                	shr    %cl,%eax
  8049f7:	09 c2                	or     %eax,%edx
  8049f9:	89 d0                	mov    %edx,%eax
  8049fb:	89 f2                	mov    %esi,%edx
  8049fd:	f7 74 24 0c          	divl   0xc(%esp)
  804a01:	89 d6                	mov    %edx,%esi
  804a03:	89 c3                	mov    %eax,%ebx
  804a05:	f7 e5                	mul    %ebp
  804a07:	39 d6                	cmp    %edx,%esi
  804a09:	72 19                	jb     804a24 <__udivdi3+0xfc>
  804a0b:	74 0b                	je     804a18 <__udivdi3+0xf0>
  804a0d:	89 d8                	mov    %ebx,%eax
  804a0f:	31 ff                	xor    %edi,%edi
  804a11:	e9 58 ff ff ff       	jmp    80496e <__udivdi3+0x46>
  804a16:	66 90                	xchg   %ax,%ax
  804a18:	8b 54 24 08          	mov    0x8(%esp),%edx
  804a1c:	89 f9                	mov    %edi,%ecx
  804a1e:	d3 e2                	shl    %cl,%edx
  804a20:	39 c2                	cmp    %eax,%edx
  804a22:	73 e9                	jae    804a0d <__udivdi3+0xe5>
  804a24:	8d 43 ff             	lea    -0x1(%ebx),%eax
  804a27:	31 ff                	xor    %edi,%edi
  804a29:	e9 40 ff ff ff       	jmp    80496e <__udivdi3+0x46>
  804a2e:	66 90                	xchg   %ax,%ax
  804a30:	31 c0                	xor    %eax,%eax
  804a32:	e9 37 ff ff ff       	jmp    80496e <__udivdi3+0x46>
  804a37:	90                   	nop

00804a38 <__umoddi3>:
  804a38:	55                   	push   %ebp
  804a39:	57                   	push   %edi
  804a3a:	56                   	push   %esi
  804a3b:	53                   	push   %ebx
  804a3c:	83 ec 1c             	sub    $0x1c,%esp
  804a3f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  804a43:	8b 74 24 34          	mov    0x34(%esp),%esi
  804a47:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804a4b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  804a4f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804a53:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  804a57:	89 f3                	mov    %esi,%ebx
  804a59:	89 fa                	mov    %edi,%edx
  804a5b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804a5f:	89 34 24             	mov    %esi,(%esp)
  804a62:	85 c0                	test   %eax,%eax
  804a64:	75 1a                	jne    804a80 <__umoddi3+0x48>
  804a66:	39 f7                	cmp    %esi,%edi
  804a68:	0f 86 a2 00 00 00    	jbe    804b10 <__umoddi3+0xd8>
  804a6e:	89 c8                	mov    %ecx,%eax
  804a70:	89 f2                	mov    %esi,%edx
  804a72:	f7 f7                	div    %edi
  804a74:	89 d0                	mov    %edx,%eax
  804a76:	31 d2                	xor    %edx,%edx
  804a78:	83 c4 1c             	add    $0x1c,%esp
  804a7b:	5b                   	pop    %ebx
  804a7c:	5e                   	pop    %esi
  804a7d:	5f                   	pop    %edi
  804a7e:	5d                   	pop    %ebp
  804a7f:	c3                   	ret    
  804a80:	39 f0                	cmp    %esi,%eax
  804a82:	0f 87 ac 00 00 00    	ja     804b34 <__umoddi3+0xfc>
  804a88:	0f bd e8             	bsr    %eax,%ebp
  804a8b:	83 f5 1f             	xor    $0x1f,%ebp
  804a8e:	0f 84 ac 00 00 00    	je     804b40 <__umoddi3+0x108>
  804a94:	bf 20 00 00 00       	mov    $0x20,%edi
  804a99:	29 ef                	sub    %ebp,%edi
  804a9b:	89 fe                	mov    %edi,%esi
  804a9d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804aa1:	89 e9                	mov    %ebp,%ecx
  804aa3:	d3 e0                	shl    %cl,%eax
  804aa5:	89 d7                	mov    %edx,%edi
  804aa7:	89 f1                	mov    %esi,%ecx
  804aa9:	d3 ef                	shr    %cl,%edi
  804aab:	09 c7                	or     %eax,%edi
  804aad:	89 e9                	mov    %ebp,%ecx
  804aaf:	d3 e2                	shl    %cl,%edx
  804ab1:	89 14 24             	mov    %edx,(%esp)
  804ab4:	89 d8                	mov    %ebx,%eax
  804ab6:	d3 e0                	shl    %cl,%eax
  804ab8:	89 c2                	mov    %eax,%edx
  804aba:	8b 44 24 08          	mov    0x8(%esp),%eax
  804abe:	d3 e0                	shl    %cl,%eax
  804ac0:	89 44 24 04          	mov    %eax,0x4(%esp)
  804ac4:	8b 44 24 08          	mov    0x8(%esp),%eax
  804ac8:	89 f1                	mov    %esi,%ecx
  804aca:	d3 e8                	shr    %cl,%eax
  804acc:	09 d0                	or     %edx,%eax
  804ace:	d3 eb                	shr    %cl,%ebx
  804ad0:	89 da                	mov    %ebx,%edx
  804ad2:	f7 f7                	div    %edi
  804ad4:	89 d3                	mov    %edx,%ebx
  804ad6:	f7 24 24             	mull   (%esp)
  804ad9:	89 c6                	mov    %eax,%esi
  804adb:	89 d1                	mov    %edx,%ecx
  804add:	39 d3                	cmp    %edx,%ebx
  804adf:	0f 82 87 00 00 00    	jb     804b6c <__umoddi3+0x134>
  804ae5:	0f 84 91 00 00 00    	je     804b7c <__umoddi3+0x144>
  804aeb:	8b 54 24 04          	mov    0x4(%esp),%edx
  804aef:	29 f2                	sub    %esi,%edx
  804af1:	19 cb                	sbb    %ecx,%ebx
  804af3:	89 d8                	mov    %ebx,%eax
  804af5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804af9:	d3 e0                	shl    %cl,%eax
  804afb:	89 e9                	mov    %ebp,%ecx
  804afd:	d3 ea                	shr    %cl,%edx
  804aff:	09 d0                	or     %edx,%eax
  804b01:	89 e9                	mov    %ebp,%ecx
  804b03:	d3 eb                	shr    %cl,%ebx
  804b05:	89 da                	mov    %ebx,%edx
  804b07:	83 c4 1c             	add    $0x1c,%esp
  804b0a:	5b                   	pop    %ebx
  804b0b:	5e                   	pop    %esi
  804b0c:	5f                   	pop    %edi
  804b0d:	5d                   	pop    %ebp
  804b0e:	c3                   	ret    
  804b0f:	90                   	nop
  804b10:	89 fd                	mov    %edi,%ebp
  804b12:	85 ff                	test   %edi,%edi
  804b14:	75 0b                	jne    804b21 <__umoddi3+0xe9>
  804b16:	b8 01 00 00 00       	mov    $0x1,%eax
  804b1b:	31 d2                	xor    %edx,%edx
  804b1d:	f7 f7                	div    %edi
  804b1f:	89 c5                	mov    %eax,%ebp
  804b21:	89 f0                	mov    %esi,%eax
  804b23:	31 d2                	xor    %edx,%edx
  804b25:	f7 f5                	div    %ebp
  804b27:	89 c8                	mov    %ecx,%eax
  804b29:	f7 f5                	div    %ebp
  804b2b:	89 d0                	mov    %edx,%eax
  804b2d:	e9 44 ff ff ff       	jmp    804a76 <__umoddi3+0x3e>
  804b32:	66 90                	xchg   %ax,%ax
  804b34:	89 c8                	mov    %ecx,%eax
  804b36:	89 f2                	mov    %esi,%edx
  804b38:	83 c4 1c             	add    $0x1c,%esp
  804b3b:	5b                   	pop    %ebx
  804b3c:	5e                   	pop    %esi
  804b3d:	5f                   	pop    %edi
  804b3e:	5d                   	pop    %ebp
  804b3f:	c3                   	ret    
  804b40:	3b 04 24             	cmp    (%esp),%eax
  804b43:	72 06                	jb     804b4b <__umoddi3+0x113>
  804b45:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804b49:	77 0f                	ja     804b5a <__umoddi3+0x122>
  804b4b:	89 f2                	mov    %esi,%edx
  804b4d:	29 f9                	sub    %edi,%ecx
  804b4f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804b53:	89 14 24             	mov    %edx,(%esp)
  804b56:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804b5a:	8b 44 24 04          	mov    0x4(%esp),%eax
  804b5e:	8b 14 24             	mov    (%esp),%edx
  804b61:	83 c4 1c             	add    $0x1c,%esp
  804b64:	5b                   	pop    %ebx
  804b65:	5e                   	pop    %esi
  804b66:	5f                   	pop    %edi
  804b67:	5d                   	pop    %ebp
  804b68:	c3                   	ret    
  804b69:	8d 76 00             	lea    0x0(%esi),%esi
  804b6c:	2b 04 24             	sub    (%esp),%eax
  804b6f:	19 fa                	sbb    %edi,%edx
  804b71:	89 d1                	mov    %edx,%ecx
  804b73:	89 c6                	mov    %eax,%esi
  804b75:	e9 71 ff ff ff       	jmp    804aeb <__umoddi3+0xb3>
  804b7a:	66 90                	xchg   %ax,%ax
  804b7c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804b80:	72 ea                	jb     804b6c <__umoddi3+0x134>
  804b82:	89 d9                	mov    %ebx,%ecx
  804b84:	e9 62 ff ff ff       	jmp    804aeb <__umoddi3+0xb3>
