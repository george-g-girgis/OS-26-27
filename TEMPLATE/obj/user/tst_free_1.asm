
obj/user/tst_free_1:     file format elf32-i386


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
  800031:	e8 4c 1a 00 00       	call   801a82 <libmain>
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
  800067:	e8 c1 3b 00 00       	call   803c2d <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 04 3c 00 00       	call   803c78 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 a3 2e 00 00       	call   802f6a <malloc>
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
  8000df:	e8 49 3b 00 00       	call   803c2d <sys_calculate_free_frames>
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
  800125:	68 20 4c 80 00       	push   $0x804c20
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 c8 1e 00 00       	call   801ff9 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 3f 3b 00 00       	call   803c78 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 9c 4c 80 00       	push   $0x804c9c
  800150:	6a 0c                	push   $0xc
  800152:	e8 a2 1e 00 00       	call   801ff9 <cprintf_colored>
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
  800174:	e8 b4 3a 00 00       	call   803c2d <sys_calculate_free_frames>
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
  8001b9:	e8 6f 3a 00 00       	call   803c2d <sys_calculate_free_frames>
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
  8001f8:	68 14 4d 80 00       	push   $0x804d14
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 f5 1d 00 00       	call   801ff9 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 6c 3a 00 00       	call   803c78 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 a0 4d 80 00       	push   $0x804da0
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 c8 1d 00 00       	call   801ff9 <cprintf_colored>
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
  800270:	e8 43 3d 00 00       	call   803fb8 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 18 4e 80 00       	push   $0x804e18
  80028f:	6a 0c                	push   $0xc
  800291:	e8 63 1d 00 00       	call   801ff9 <cprintf_colored>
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
  8002ae:	e8 7a 39 00 00       	call   803c2d <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 bd 39 00 00       	call   803c78 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 55 2e 00 00       	call   803126 <free>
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
  8002fc:	e8 77 39 00 00       	call   803c78 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 50 4e 80 00       	push   $0x804e50
  800318:	6a 0c                	push   $0xc
  80031a:	e8 da 1c 00 00       	call   801ff9 <cprintf_colored>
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
  8003b4:	68 9c 4e 80 00       	push   $0x804e9c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 39 1c 00 00       	call   801ff9 <cprintf_colored>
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
  8003d8:	e8 db 3b 00 00       	call   803fb8 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 d8 4e 80 00       	push   $0x804ed8
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 fb 1b 00 00       	call   801ff9 <cprintf_colored>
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
  800414:	68 10 4f 80 00       	push   $0x804f10
  800419:	6a 03                	push   $0x3
  80041b:	e8 d9 1b 00 00       	call   801ff9 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 3d 2b 00 00       	call   802f6a <malloc>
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
  800479:	68 5c 4f 80 00       	push   $0x804f5c
  80047e:	6a 03                	push   $0x3
  800480:	e8 74 1b 00 00       	call   801ff9 <cprintf_colored>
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
  800542:	68 8c 4f 80 00       	push   $0x804f8c
  800547:	6a 0c                	push   $0xc
  800549:	e8 ab 1a 00 00       	call   801ff9 <cprintf_colored>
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
  80061c:	68 8c 4f 80 00       	push   $0x804f8c
  800621:	6a 0c                	push   $0xc
  800623:	e8 d1 19 00 00       	call   801ff9 <cprintf_colored>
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
  8006f6:	68 8c 4f 80 00       	push   $0x804f8c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 f7 18 00 00       	call   801ff9 <cprintf_colored>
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
  8007d0:	68 8c 4f 80 00       	push   $0x804f8c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 1d 18 00 00       	call   801ff9 <cprintf_colored>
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
  8008aa:	68 8c 4f 80 00       	push   $0x804f8c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 43 17 00 00       	call   801ff9 <cprintf_colored>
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
  800984:	68 8c 4f 80 00       	push   $0x804f8c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 69 16 00 00       	call   801ff9 <cprintf_colored>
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
  800a82:	68 8c 4f 80 00       	push   $0x804f8c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 6b 15 00 00       	call   801ff9 <cprintf_colored>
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
  800b80:	68 8c 4f 80 00       	push   $0x804f8c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 6d 14 00 00       	call   801ff9 <cprintf_colored>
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
  800c7e:	68 8c 4f 80 00       	push   $0x804f8c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 6f 13 00 00       	call   801ff9 <cprintf_colored>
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
  800d7c:	68 8c 4f 80 00       	push   $0x804f8c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 71 12 00 00       	call   801ff9 <cprintf_colored>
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
  800e69:	68 8c 4f 80 00       	push   $0x804f8c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 84 11 00 00       	call   801ff9 <cprintf_colored>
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
  800f56:	68 8c 4f 80 00       	push   $0x804f8c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 97 10 00 00       	call   801ff9 <cprintf_colored>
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
  801043:	68 8c 4f 80 00       	push   $0x804f8c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 aa 0f 00 00       	call   801ff9 <cprintf_colored>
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
  801066:	68 de 4f 80 00       	push   $0x804fde
  80106b:	6a 03                	push   $0x3
  80106d:	e8 87 0f 00 00       	call   801ff9 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 62 a4 00 0d 	movl   $0xd,0xa46250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 a2 2b 00 00       	call   803c2d <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 e2 2b 00 00       	call   803c78 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 a4 1e 00 00       	call   802f6a <malloc>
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
  8010f0:	68 fc 4f 80 00       	push   $0x804ffc
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 fd 0e 00 00       	call   801ff9 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 74 2b 00 00       	call   803c78 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 62 a4 00       	mov    0xa46250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 38 50 80 00       	push   $0x805038
  801121:	6a 0c                	push   $0xc
  801123:	e8 d1 0e 00 00       	call   801ff9 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 fd 2a 00 00       	call   803c2d <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 62 a4 00       	mov    0xa46250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 a8 50 80 00       	push   $0x8050a8
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 a5 0e 00 00       	call   801ff9 <cprintf_colored>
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
  80117e:	e8 e7 1d 00 00       	call   802f6a <malloc>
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
  801225:	68 f0 50 80 00       	push   $0x8050f0
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 c8 0d 00 00       	call   801ff9 <cprintf_colored>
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
  801256:	e8 5d 2d 00 00       	call   803fb8 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 50 51 80 00       	push   $0x805150
  801275:	6a 0c                	push   $0xc
  801277:	e8 7d 0d 00 00       	call   801ff9 <cprintf_colored>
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
  801297:	e8 f7 15 00 00       	call   802893 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 71 29 00 00       	call   803c2d <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 b4 29 00 00       	call   803c78 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 94 51 80 00       	push   $0x805194
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 07 0d 00 00       	call   801ff9 <cprintf_colored>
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
  801339:	68 cc 51 80 00       	push   $0x8051cc
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 eb 51 80 00       	push   $0x8051eb
  801348:	e8 b1 09 00 00       	call   801cfe <_panic>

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
  801391:	68 08 52 80 00       	push   $0x805208
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 eb 51 80 00       	push   $0x8051eb
  8013a0:	e8 59 09 00 00       	call   801cfe <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 28 52 80 00       	push   $0x805228
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 45 0c 00 00       	call   801ff9 <cprintf_colored>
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
  8013e3:	68 80 52 80 00       	push   $0x805280
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 0a 0c 00 00       	call   801ff9 <cprintf_colored>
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
  801420:	68 cc 52 80 00       	push   $0x8052cc
  801425:	6a 03                	push   $0x3
  801427:	e8 cd 0b 00 00       	call   801ff9 <cprintf_colored>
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
  80149f:	68 0c 53 80 00       	push   $0x80530c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 4e 0b 00 00       	call   801ff9 <cprintf_colored>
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
  80155a:	68 64 53 80 00       	push   $0x805364
  80155f:	6a 03                	push   $0x3
  801561:	e8 93 0a 00 00       	call   801ff9 <cprintf_colored>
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
  8015fe:	68 8b 53 80 00       	push   $0x80538b
  801603:	6a 0c                	push   $0xc
  801605:	e8 ef 09 00 00       	call   801ff9 <cprintf_colored>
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
  80162b:	68 a0 53 80 00       	push   $0x8053a0
  801630:	6a 03                	push   $0x3
  801632:	e8 c2 09 00 00       	call   801ff9 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 2b 26 00 00       	call   803c78 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 cc 53 80 00       	push   $0x8053cc
  801667:	6a 0c                	push   $0xc
  801669:	e8 8b 09 00 00       	call   801ff9 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 b4 25 00 00       	call   803c2d <sys_calculate_free_frames>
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
  8016cd:	68 38 54 80 00       	push   $0x805438
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 20 09 00 00       	call   801ff9 <cprintf_colored>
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

void _main(void)
{
  8016ee:	55                   	push   %ebp
  8016ef:	89 e5                	mov    %esp,%ebp
  8016f1:	83 ec 28             	sub    $0x28,%esp
	printStats = 0;
  8016f4:	c7 05 00 60 80 00 00 	movl   $0x0,0x806000
  8016fb:	00 00 00 

#if USE_KHEAP
	//cprintf("1\n");
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  8016fe:	a1 38 62 94 00       	mov    0x946238,%eax
  801703:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  801709:	a1 38 62 94 00       	mov    0x946238,%eax
  80170e:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  801714:	39 c2                	cmp    %eax,%edx
  801716:	72 14                	jb     80172c <_main+0x3e>
			panic("InitialWSError1: Please increase the WS size");
  801718:	83 ec 04             	sub    $0x4,%esp
  80171b:	68 90 54 80 00       	push   $0x805490
  801720:	6a 18                	push   $0x18
  801722:	68 bd 54 80 00       	push   $0x8054bd
  801727:	e8 d2 05 00 00       	call   801cfe <_panic>
#else
	panic("not handled!");
#endif

	//1. Alloc some spaces in PAGE allocator
	int correct = 1;
  80172c:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	int eval;
	cprintf_colored(TEXT_cyan,"%~\n1. Alloc some spaces in PAGE allocator\n");
  801733:	83 ec 08             	sub    $0x8,%esp
  801736:	68 d0 54 80 00       	push   $0x8054d0
  80173b:	6a 03                	push   $0x3
  80173d:	e8 b7 08 00 00       	call   801ff9 <cprintf_colored>
  801742:	83 c4 10             	add    $0x10,%esp
	{
		eval = initial_page_allocations();
  801745:	e8 bc ec ff ff       	call   800406 <initial_page_allocations>
  80174a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if (eval != 100)
  80174d:	83 7d f0 64          	cmpl   $0x64,-0x10(%ebp)
  801751:	74 17                	je     80176a <_main+0x7c>
		{
			cprintf_colored(TEXT_TESTERR_CLR,"%~initial allocations are not correct!\nplease make sure the the kmalloc test is correct before testing the kfree\n");
  801753:	83 ec 08             	sub    $0x8,%esp
  801756:	68 fc 54 80 00       	push   $0x8054fc
  80175b:	6a 0c                	push   $0xc
  80175d:	e8 97 08 00 00       	call   801ff9 <cprintf_colored>
  801762:	83 c4 10             	add    $0x10,%esp
			return ;
  801765:	e9 16 03 00 00       	jmp    801a80 <_main+0x392>
		}
	}
	eval = 0;
  80176a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	totalRequestedSize += PAGE_SIZE;
  801771:	a1 48 62 a4 00       	mov    0xa46248,%eax
  801776:	05 00 10 00 00       	add    $0x1000,%eax
  80177b:	a3 48 62 a4 00       	mov    %eax,0xa46248

	correct = 1;
  801780:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	//2. FREE Some
	cprintf_colored(TEXT_cyan,"%~\n2. Free some allocated spaces from PAGE ALLOCATOR [50%]\n");
  801787:	83 ec 08             	sub    $0x8,%esp
  80178a:	68 70 55 80 00       	push   $0x805570
  80178f:	6a 03                	push   $0x3
  801791:	e8 63 08 00 00       	call   801ff9 <cprintf_colored>
  801796:	83 c4 10             	add    $0x10,%esp
	{
		//3 MB Hole
		correct = freeSpaceInPageAlloc(1, 1);
  801799:	83 ec 08             	sub    $0x8,%esp
  80179c:	6a 01                	push   $0x1
  80179e:	6a 01                	push   $0x1
  8017a0:	e8 fc ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8017a5:	83 c4 10             	add    $0x10,%esp
  8017a8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (correct) eval += 10;
  8017ab:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8017af:	74 04                	je     8017b5 <_main+0xc7>
  8017b1:	83 45 f0 0a          	addl   $0xa,-0x10(%ebp)
		correct = 1;
  8017b5:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

		//2nd 4 MB Hole
		correct = freeSpaceInPageAlloc(3, 1);
  8017bc:	83 ec 08             	sub    $0x8,%esp
  8017bf:	6a 01                	push   $0x1
  8017c1:	6a 03                	push   $0x3
  8017c3:	e8 d9 ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8017c8:	83 c4 10             	add    $0x10,%esp
  8017cb:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (correct) eval += 10;
  8017ce:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8017d2:	74 04                	je     8017d8 <_main+0xea>
  8017d4:	83 45 f0 0a          	addl   $0xa,-0x10(%ebp)
		correct = 1;
  8017d8:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

		//2nd 1 MB Hole
		correct = freeSpaceInPageAlloc(5, 1);
  8017df:	83 ec 08             	sub    $0x8,%esp
  8017e2:	6a 01                	push   $0x1
  8017e4:	6a 05                	push   $0x5
  8017e6:	e8 b6 ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8017eb:	83 c4 10             	add    $0x10,%esp
  8017ee:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (correct) eval += 5;
  8017f1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8017f5:	74 04                	je     8017fb <_main+0x10d>
  8017f7:	83 45 f0 05          	addl   $0x5,-0x10(%ebp)
		correct = 1;
  8017fb:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

		//2nd 2 MB Hole
		correct = freeSpaceInPageAlloc(7, 1);
  801802:	83 ec 08             	sub    $0x8,%esp
  801805:	6a 01                	push   $0x1
  801807:	6a 07                	push   $0x7
  801809:	e8 93 ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  80180e:	83 c4 10             	add    $0x10,%esp
  801811:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (correct) eval += 5;
  801814:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801818:	74 04                	je     80181e <_main+0x130>
  80181a:	83 45 f0 05          	addl   $0x5,-0x10(%ebp)
		correct = 1;
  80181e:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

		//1st 3 KB Hole
		correct = freeSpaceInPageAlloc(9, 1);
  801825:	83 ec 08             	sub    $0x8,%esp
  801828:	6a 01                	push   $0x1
  80182a:	6a 09                	push   $0x9
  80182c:	e8 70 ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801831:	83 c4 10             	add    $0x10,%esp
  801834:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (correct) eval += 5;
  801837:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80183b:	74 04                	je     801841 <_main+0x153>
  80183d:	83 45 f0 05          	addl   $0x5,-0x10(%ebp)
		correct = 1;
  801841:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

		//2nd 3 KB Hole
		correct = freeSpaceInPageAlloc(11, 1);
  801848:	83 ec 08             	sub    $0x8,%esp
  80184b:	6a 01                	push   $0x1
  80184d:	6a 0b                	push   $0xb
  80184f:	e8 4d ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801854:	83 c4 10             	add    $0x10,%esp
  801857:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (correct) eval += 5;
  80185a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80185e:	74 04                	je     801864 <_main+0x176>
  801860:	83 45 f0 05          	addl   $0x5,-0x10(%ebp)
		correct = 1;
  801864:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

		//5 KB Hole (should be merged with prev & next)
		correct = freeSpaceInPageAlloc(10, 1);
  80186b:	83 ec 08             	sub    $0x8,%esp
  80186e:	6a 01                	push   $0x1
  801870:	6a 0a                	push   $0xa
  801872:	e8 2a ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801877:	83 c4 10             	add    $0x10,%esp
  80187a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (correct) eval += 5;
  80187d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801881:	74 04                	je     801887 <_main+0x199>
  801883:	83 45 f0 05          	addl   $0x5,-0x10(%ebp)
		correct = 1;
  801887:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

		//LAST 9 KB Hole (break should be moved down to the begin of alloc#9)
		correct = freeSpaceInPageAlloc(12, 1);
  80188e:	83 ec 08             	sub    $0x8,%esp
  801891:	6a 01                	push   $0x1
  801893:	6a 0c                	push   $0xc
  801895:	e8 07 ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  80189a:	83 c4 10             	add    $0x10,%esp
  80189d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (correct) eval += 5;
  8018a0:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8018a4:	74 04                	je     8018aa <_main+0x1bc>
  8018a6:	83 45 f0 05          	addl   $0x5,-0x10(%ebp)
		correct = 1;
  8018aa:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	}

	//3. Test accessing a freed area (processes should be killed by the validation of the fault handler)
	correct = 1;
  8018b1:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	cprintf_colored(TEXT_cyan,"%~\n3. Test accessing a freed area (processes should be killed by the validation of the fault handler) [30%]\n");
  8018b8:	83 ec 08             	sub    $0x8,%esp
  8018bb:	68 ac 55 80 00       	push   $0x8055ac
  8018c0:	6a 03                	push   $0x3
  8018c2:	e8 32 07 00 00       	call   801ff9 <cprintf_colored>
  8018c7:	83 c4 10             	add    $0x10,%esp
	{
		rsttst();
  8018ca:	e8 ce 25 00 00       	call   803e9d <rsttst>
		int ID1 = sys_create_env("tf1_slave1", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  8018cf:	a1 38 62 94 00       	mov    0x946238,%eax
  8018d4:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  8018da:	a1 38 62 94 00       	mov    0x946238,%eax
  8018df:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  8018e5:	a1 38 62 94 00       	mov    0x946238,%eax
  8018ea:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  8018f0:	51                   	push   %ecx
  8018f1:	52                   	push   %edx
  8018f2:	50                   	push   %eax
  8018f3:	68 19 56 80 00       	push   $0x805619
  8018f8:	e8 8a 24 00 00       	call   803d87 <sys_create_env>
  8018fd:	83 c4 10             	add    $0x10,%esp
  801900:	89 45 ec             	mov    %eax,-0x14(%ebp)
		sys_run_env(ID1);
  801903:	83 ec 0c             	sub    $0xc,%esp
  801906:	ff 75 ec             	pushl  -0x14(%ebp)
  801909:	e8 97 24 00 00       	call   803da5 <sys_run_env>
  80190e:	83 c4 10             	add    $0x10,%esp

		//wait until the 1st slave finishes the allocation & freeing operations
		while (gettst() != 1) ;
  801911:	90                   	nop
  801912:	e8 00 26 00 00       	call   803f17 <gettst>
  801917:	83 f8 01             	cmp    $0x1,%eax
  80191a:	75 f6                	jne    801912 <_main+0x224>

		int ID2 = sys_create_env("tf1_slave2", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  80191c:	a1 38 62 94 00       	mov    0x946238,%eax
  801921:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  801927:	a1 38 62 94 00       	mov    0x946238,%eax
  80192c:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  801932:	a1 38 62 94 00       	mov    0x946238,%eax
  801937:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80193d:	51                   	push   %ecx
  80193e:	52                   	push   %edx
  80193f:	50                   	push   %eax
  801940:	68 24 56 80 00       	push   $0x805624
  801945:	e8 3d 24 00 00       	call   803d87 <sys_create_env>
  80194a:	83 c4 10             	add    $0x10,%esp
  80194d:	89 45 e8             	mov    %eax,-0x18(%ebp)
		sys_run_env(ID2);
  801950:	83 ec 0c             	sub    $0xc,%esp
  801953:	ff 75 e8             	pushl  -0x18(%ebp)
  801956:	e8 4a 24 00 00       	call   803da5 <sys_run_env>
  80195b:	83 c4 10             	add    $0x10,%esp

		//wait until the 2nd slave finishes the allocation & freeing operations
		while (gettst() != 2) ;
  80195e:	90                   	nop
  80195f:	e8 b3 25 00 00       	call   803f17 <gettst>
  801964:	83 f8 02             	cmp    $0x2,%eax
  801967:	75 f6                	jne    80195f <_main+0x271>

		//signal them to start accessing the freed area
		inctst();
  801969:	e8 8f 25 00 00       	call   803efd <inctst>

		//sleep for a while to allow each slave to try access its freed location
		env_sleep(15000);
  80196e:	83 ec 0c             	sub    $0xc,%esp
  801971:	68 98 3a 00 00       	push   $0x3a98
  801976:	e8 65 2f 00 00       	call   8048e0 <env_sleep>
  80197b:	83 c4 10             	add    $0x10,%esp

		if (gettst() > 3)
  80197e:	e8 94 25 00 00       	call   803f17 <gettst>
  801983:	83 f8 03             	cmp    $0x3,%eax
  801986:	76 19                	jbe    8019a1 <_main+0x2b3>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Free: access to freed space is done while it's NOT expected to be!! (processes should be killed by the validation of the fault handler)\n");}
  801988:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80198f:	83 ec 08             	sub    $0x8,%esp
  801992:	68 30 56 80 00       	push   $0x805630
  801997:	6a 0c                	push   $0xc
  801999:	e8 5b 06 00 00       	call   801ff9 <cprintf_colored>
  80199e:	83 c4 10             	add    $0x10,%esp
	}
	if (correct)
  8019a1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8019a5:	74 04                	je     8019ab <_main+0x2bd>
	{
		eval += 30;
  8019a7:	83 45 f0 1e          	addl   $0x1e,-0x10(%ebp)
	}

	//4. FREE ALL
	cprintf_colored(TEXT_cyan,"%~\n4. Free ALL allocated spaces from PAGE ALLOCATOR\n");
  8019ab:	83 ec 08             	sub    $0x8,%esp
  8019ae:	68 bc 56 80 00       	push   $0x8056bc
  8019b3:	6a 03                	push   $0x3
  8019b5:	e8 3f 06 00 00       	call   801ff9 <cprintf_colored>
  8019ba:	83 c4 10             	add    $0x10,%esp
	{
		correct = freeSpaceInPageAlloc(0, 1);
  8019bd:	83 ec 08             	sub    $0x8,%esp
  8019c0:	6a 01                	push   $0x1
  8019c2:	6a 00                	push   $0x0
  8019c4:	e8 d8 e8 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8019c9:	83 c4 10             	add    $0x10,%esp
  8019cc:	89 45 f4             	mov    %eax,-0xc(%ebp)
		correct = freeSpaceInPageAlloc(2, 1);
  8019cf:	83 ec 08             	sub    $0x8,%esp
  8019d2:	6a 01                	push   $0x1
  8019d4:	6a 02                	push   $0x2
  8019d6:	e8 c6 e8 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8019db:	83 c4 10             	add    $0x10,%esp
  8019de:	89 45 f4             	mov    %eax,-0xc(%ebp)
		correct = freeSpaceInPageAlloc(4, 1);
  8019e1:	83 ec 08             	sub    $0x8,%esp
  8019e4:	6a 01                	push   $0x1
  8019e6:	6a 04                	push   $0x4
  8019e8:	e8 b4 e8 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8019ed:	83 c4 10             	add    $0x10,%esp
  8019f0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		correct = freeSpaceInPageAlloc(6, 1);
  8019f3:	83 ec 08             	sub    $0x8,%esp
  8019f6:	6a 01                	push   $0x1
  8019f8:	6a 06                	push   $0x6
  8019fa:	e8 a2 e8 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8019ff:	83 c4 10             	add    $0x10,%esp
  801a02:	89 45 f4             	mov    %eax,-0xc(%ebp)
		correct = freeSpaceInPageAlloc(8, 1);
  801a05:	83 ec 08             	sub    $0x8,%esp
  801a08:	6a 01                	push   $0x1
  801a0a:	6a 08                	push   $0x8
  801a0c:	e8 90 e8 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801a11:	83 c4 10             	add    $0x10,%esp
  801a14:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}

	//5. Check the move-down of the BREAK
	correct = 1;
  801a17:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	cprintf_colored(TEXT_cyan,"%~\n5. Check the move-down of the BREAK [20%]\n");
  801a1e:	83 ec 08             	sub    $0x8,%esp
  801a21:	68 f4 56 80 00       	push   $0x8056f4
  801a26:	6a 03                	push   $0x3
  801a28:	e8 cc 05 00 00       	call   801ff9 <cprintf_colored>
  801a2d:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedBreak = ACTUAL_PAGE_ALLOC_START + PAGE_SIZE /*page that is preallocated for the initial buddy*/;
  801a30:	c7 45 e4 00 10 00 80 	movl   $0x80001000,-0x1c(%ebp)
		if(uheapPageAllocBreak != expectedBreak)
  801a37:	a1 54 62 a4 00       	mov    0xa46254,%eax
  801a3c:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a3f:	74 1f                	je     801a60 <_main+0x372>
		{correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~BREAK value is not correct! Expected = %x, Actual = %x\n", expectedBreak, uheapPageAllocBreak);}
  801a41:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801a48:	a1 54 62 a4 00       	mov    0xa46254,%eax
  801a4d:	50                   	push   %eax
  801a4e:	ff 75 e4             	pushl  -0x1c(%ebp)
  801a51:	68 24 57 80 00       	push   $0x805724
  801a56:	6a 0c                	push   $0xc
  801a58:	e8 9c 05 00 00       	call   801ff9 <cprintf_colored>
  801a5d:	83 c4 10             	add    $0x10,%esp
	}
	if (correct) eval += 20;
  801a60:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801a64:	74 04                	je     801a6a <_main+0x37c>
  801a66:	83 45 f0 14          	addl   $0x14,-0x10(%ebp)

	cprintf_colored(TEXT_light_green, "%~\ntest free [1] [PAGE ALLOCATOR] completed. Eval = %d%%\n\n", eval);
  801a6a:	83 ec 04             	sub    $0x4,%esp
  801a6d:	ff 75 f0             	pushl  -0x10(%ebp)
  801a70:	68 60 57 80 00       	push   $0x805760
  801a75:	6a 0a                	push   $0xa
  801a77:	e8 7d 05 00 00       	call   801ff9 <cprintf_colored>
  801a7c:	83 c4 10             	add    $0x10,%esp

	return;
  801a7f:	90                   	nop
}
  801a80:	c9                   	leave  
  801a81:	c3                   	ret    

00801a82 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801a82:	55                   	push   %ebp
  801a83:	89 e5                	mov    %esp,%ebp
  801a85:	57                   	push   %edi
  801a86:	56                   	push   %esi
  801a87:	53                   	push   %ebx
  801a88:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  801a8e:	e8 62 23 00 00       	call   803df5 <sys_getenvindex>
  801a93:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801a96:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a99:	89 d0                	mov    %edx,%eax
  801a9b:	c1 e0 03             	shl    $0x3,%eax
  801a9e:	01 d0                	add    %edx,%eax
  801aa0:	c1 e0 05             	shl    $0x5,%eax
  801aa3:	01 d0                	add    %edx,%eax
  801aa5:	c1 e0 04             	shl    $0x4,%eax
  801aa8:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801aad:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801ab2:	a1 38 62 94 00       	mov    0x946238,%eax
  801ab7:	8a 40 10             	mov    0x10(%eax),%al
  801aba:	84 c0                	test   %al,%al
  801abc:	74 0d                	je     801acb <libmain+0x49>
		binaryname = myEnv->prog_name;
  801abe:	a1 38 62 94 00       	mov    0x946238,%eax
  801ac3:	83 c0 10             	add    $0x10,%eax
  801ac6:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801acb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801acf:	7e 0a                	jle    801adb <libmain+0x59>
		binaryname = argv[0];
  801ad1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ad4:	8b 00                	mov    (%eax),%eax
  801ad6:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  801adb:	83 ec 08             	sub    $0x8,%esp
  801ade:	ff 75 0c             	pushl  0xc(%ebp)
  801ae1:	ff 75 08             	pushl  0x8(%ebp)
  801ae4:	e8 05 fc ff ff       	call   8016ee <_main>
  801ae9:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801aec:	a1 00 60 80 00       	mov    0x806000,%eax
  801af1:	85 c0                	test   %eax,%eax
  801af3:	0f 84 d3 01 00 00    	je     801ccc <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801af9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801aff:	bb 17 59 80 00       	mov    $0x805917,%ebx
  801b04:	ba 0e 00 00 00       	mov    $0xe,%edx
  801b09:	89 c7                	mov    %eax,%edi
  801b0b:	89 de                	mov    %ebx,%esi
  801b0d:	89 d1                	mov    %edx,%ecx
  801b0f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801b11:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801b17:	b9 56 00 00 00       	mov    $0x56,%ecx
  801b1c:	b0 00                	mov    $0x0,%al
  801b1e:	89 d7                	mov    %edx,%edi
  801b20:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801b22:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801b29:	8d 45 d8             	lea    -0x28(%ebp),%eax
  801b2c:	83 ec 08             	sub    $0x8,%esp
  801b2f:	50                   	push   %eax
  801b30:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801b36:	50                   	push   %eax
  801b37:	e8 b9 24 00 00       	call   803ff5 <sys_utilities>
  801b3c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801b3f:	e8 39 20 00 00       	call   803b7d <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801b44:	83 ec 0c             	sub    $0xc,%esp
  801b47:	68 b4 57 80 00       	push   $0x8057b4
  801b4c:	e8 7b 04 00 00       	call   801fcc <cprintf>
  801b51:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801b54:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b57:	85 c0                	test   %eax,%eax
  801b59:	74 58                	je     801bb3 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801b5b:	e8 b3 24 00 00       	call   804013 <sys_get_optimal_num_faults>
  801b60:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801b63:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801b69:	bb 7b 59 80 00       	mov    $0x80597b,%ebx
  801b6e:	ba 11 00 00 00       	mov    $0x11,%edx
  801b73:	89 c7                	mov    %eax,%edi
  801b75:	89 de                	mov    %ebx,%esi
  801b77:	89 d1                	mov    %edx,%ecx
  801b79:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801b7b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801b7e:	b9 53 00 00 00       	mov    $0x53,%ecx
  801b83:	b0 00                	mov    $0x0,%al
  801b85:	89 d7                	mov    %edx,%edi
  801b87:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801b89:	83 ec 08             	sub    $0x8,%esp
  801b8c:	ff 75 dc             	pushl  -0x24(%ebp)
  801b8f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801b95:	50                   	push   %eax
  801b96:	e8 5a 24 00 00       	call   803ff5 <sys_utilities>
  801b9b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801b9e:	83 ec 08             	sub    $0x8,%esp
  801ba1:	ff 75 dc             	pushl  -0x24(%ebp)
  801ba4:	68 dc 57 80 00       	push   $0x8057dc
  801ba9:	e8 1e 04 00 00       	call   801fcc <cprintf>
  801bae:	83 c4 10             	add    $0x10,%esp
  801bb1:	eb 59                	jmp    801c0c <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801bb3:	a1 38 62 94 00       	mov    0x946238,%eax
  801bb8:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  801bbe:	a1 38 62 94 00       	mov    0x946238,%eax
  801bc3:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801bc9:	83 ec 04             	sub    $0x4,%esp
  801bcc:	52                   	push   %edx
  801bcd:	50                   	push   %eax
  801bce:	68 00 58 80 00       	push   $0x805800
  801bd3:	e8 f4 03 00 00       	call   801fcc <cprintf>
  801bd8:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801bdb:	a1 38 62 94 00       	mov    0x946238,%eax
  801be0:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  801be6:	a1 38 62 94 00       	mov    0x946238,%eax
  801beb:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  801bf1:	a1 38 62 94 00       	mov    0x946238,%eax
  801bf6:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  801bfc:	51                   	push   %ecx
  801bfd:	52                   	push   %edx
  801bfe:	50                   	push   %eax
  801bff:	68 2c 58 80 00       	push   $0x80582c
  801c04:	e8 c3 03 00 00       	call   801fcc <cprintf>
  801c09:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801c0c:	a1 38 62 94 00       	mov    0x946238,%eax
  801c11:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801c17:	83 ec 08             	sub    $0x8,%esp
  801c1a:	50                   	push   %eax
  801c1b:	68 89 58 80 00       	push   $0x805889
  801c20:	e8 a7 03 00 00       	call   801fcc <cprintf>
  801c25:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801c28:	83 ec 0c             	sub    $0xc,%esp
  801c2b:	68 a2 58 80 00       	push   $0x8058a2
  801c30:	e8 97 03 00 00       	call   801fcc <cprintf>
  801c35:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801c38:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801c3f:	eb 28                	jmp    801c69 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801c41:	a1 38 62 94 00       	mov    0x946238,%eax
  801c46:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c49:	81 c2 74 04 00 00    	add    $0x474,%edx
  801c4f:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801c52:	83 ec 04             	sub    $0x4,%esp
  801c55:	50                   	push   %eax
  801c56:	ff 75 e4             	pushl  -0x1c(%ebp)
  801c59:	68 be 58 80 00       	push   $0x8058be
  801c5e:	e8 69 03 00 00       	call   801fcc <cprintf>
  801c63:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801c66:	ff 45 e4             	incl   -0x1c(%ebp)
  801c69:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  801c6d:	7e d2                	jle    801c41 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801c6f:	83 ec 0c             	sub    $0xc,%esp
  801c72:	68 cd 58 80 00       	push   $0x8058cd
  801c77:	e8 50 03 00 00       	call   801fcc <cprintf>
  801c7c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801c7f:	a1 38 62 94 00       	mov    0x946238,%eax
  801c84:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801c8a:	83 ec 08             	sub    $0x8,%esp
  801c8d:	50                   	push   %eax
  801c8e:	68 d4 58 80 00       	push   $0x8058d4
  801c93:	e8 34 03 00 00       	call   801fcc <cprintf>
  801c98:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801c9b:	a1 38 62 94 00       	mov    0x946238,%eax
  801ca0:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  801ca6:	83 ec 08             	sub    $0x8,%esp
  801ca9:	50                   	push   %eax
  801caa:	68 f4 58 80 00       	push   $0x8058f4
  801caf:	e8 18 03 00 00       	call   801fcc <cprintf>
  801cb4:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801cb7:	83 ec 0c             	sub    $0xc,%esp
  801cba:	68 b4 57 80 00       	push   $0x8057b4
  801cbf:	e8 08 03 00 00       	call   801fcc <cprintf>
  801cc4:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801cc7:	e8 cb 1e 00 00       	call   803b97 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801ccc:	e8 1f 00 00 00       	call   801cf0 <exit>
}
  801cd1:	90                   	nop
  801cd2:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801cd5:	5b                   	pop    %ebx
  801cd6:	5e                   	pop    %esi
  801cd7:	5f                   	pop    %edi
  801cd8:	5d                   	pop    %ebp
  801cd9:	c3                   	ret    

00801cda <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801cda:	55                   	push   %ebp
  801cdb:	89 e5                	mov    %esp,%ebp
  801cdd:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801ce0:	83 ec 0c             	sub    $0xc,%esp
  801ce3:	6a 00                	push   $0x0
  801ce5:	e8 d7 20 00 00       	call   803dc1 <sys_destroy_env>
  801cea:	83 c4 10             	add    $0x10,%esp
}
  801ced:	90                   	nop
  801cee:	c9                   	leave  
  801cef:	c3                   	ret    

00801cf0 <exit>:

void
exit(void)
{
  801cf0:	55                   	push   %ebp
  801cf1:	89 e5                	mov    %esp,%ebp
  801cf3:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801cf6:	e8 2c 21 00 00       	call   803e27 <sys_exit_env>
}
  801cfb:	90                   	nop
  801cfc:	c9                   	leave  
  801cfd:	c3                   	ret    

00801cfe <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801cfe:	55                   	push   %ebp
  801cff:	89 e5                	mov    %esp,%ebp
  801d01:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801d04:	8d 45 10             	lea    0x10(%ebp),%eax
  801d07:	83 c0 04             	add    $0x4,%eax
  801d0a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801d0d:	a1 28 63 a4 00       	mov    0xa46328,%eax
  801d12:	85 c0                	test   %eax,%eax
  801d14:	74 16                	je     801d2c <_panic+0x2e>
		cprintf("%s: ", argv0);
  801d16:	a1 28 63 a4 00       	mov    0xa46328,%eax
  801d1b:	83 ec 08             	sub    $0x8,%esp
  801d1e:	50                   	push   %eax
  801d1f:	68 e0 59 80 00       	push   $0x8059e0
  801d24:	e8 a3 02 00 00       	call   801fcc <cprintf>
  801d29:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801d2c:	a1 04 60 80 00       	mov    0x806004,%eax
  801d31:	83 ec 0c             	sub    $0xc,%esp
  801d34:	ff 75 0c             	pushl  0xc(%ebp)
  801d37:	ff 75 08             	pushl  0x8(%ebp)
  801d3a:	50                   	push   %eax
  801d3b:	68 e8 59 80 00       	push   $0x8059e8
  801d40:	6a 74                	push   $0x74
  801d42:	e8 b2 02 00 00       	call   801ff9 <cprintf_colored>
  801d47:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801d4a:	8b 45 10             	mov    0x10(%ebp),%eax
  801d4d:	83 ec 08             	sub    $0x8,%esp
  801d50:	ff 75 f4             	pushl  -0xc(%ebp)
  801d53:	50                   	push   %eax
  801d54:	e8 04 02 00 00       	call   801f5d <vcprintf>
  801d59:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801d5c:	83 ec 08             	sub    $0x8,%esp
  801d5f:	6a 00                	push   $0x0
  801d61:	68 10 5a 80 00       	push   $0x805a10
  801d66:	e8 f2 01 00 00       	call   801f5d <vcprintf>
  801d6b:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801d6e:	e8 7d ff ff ff       	call   801cf0 <exit>

	// should not return here
	while (1) ;
  801d73:	eb fe                	jmp    801d73 <_panic+0x75>

00801d75 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801d75:	55                   	push   %ebp
  801d76:	89 e5                	mov    %esp,%ebp
  801d78:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801d7b:	a1 38 62 94 00       	mov    0x946238,%eax
  801d80:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801d86:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d89:	39 c2                	cmp    %eax,%edx
  801d8b:	74 14                	je     801da1 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801d8d:	83 ec 04             	sub    $0x4,%esp
  801d90:	68 14 5a 80 00       	push   $0x805a14
  801d95:	6a 26                	push   $0x26
  801d97:	68 60 5a 80 00       	push   $0x805a60
  801d9c:	e8 5d ff ff ff       	call   801cfe <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801da1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801da8:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801daf:	e9 c5 00 00 00       	jmp    801e79 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801db4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801db7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801dbe:	8b 45 08             	mov    0x8(%ebp),%eax
  801dc1:	01 d0                	add    %edx,%eax
  801dc3:	8b 00                	mov    (%eax),%eax
  801dc5:	85 c0                	test   %eax,%eax
  801dc7:	75 08                	jne    801dd1 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801dc9:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801dcc:	e9 a5 00 00 00       	jmp    801e76 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801dd1:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801dd8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801ddf:	eb 69                	jmp    801e4a <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801de1:	a1 38 62 94 00       	mov    0x946238,%eax
  801de6:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801dec:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801def:	89 d0                	mov    %edx,%eax
  801df1:	01 c0                	add    %eax,%eax
  801df3:	01 d0                	add    %edx,%eax
  801df5:	c1 e0 03             	shl    $0x3,%eax
  801df8:	01 c8                	add    %ecx,%eax
  801dfa:	8a 40 04             	mov    0x4(%eax),%al
  801dfd:	84 c0                	test   %al,%al
  801dff:	75 46                	jne    801e47 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801e01:	a1 38 62 94 00       	mov    0x946238,%eax
  801e06:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801e0c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801e0f:	89 d0                	mov    %edx,%eax
  801e11:	01 c0                	add    %eax,%eax
  801e13:	01 d0                	add    %edx,%eax
  801e15:	c1 e0 03             	shl    $0x3,%eax
  801e18:	01 c8                	add    %ecx,%eax
  801e1a:	8b 00                	mov    (%eax),%eax
  801e1c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801e1f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e22:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801e27:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801e29:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e2c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801e33:	8b 45 08             	mov    0x8(%ebp),%eax
  801e36:	01 c8                	add    %ecx,%eax
  801e38:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801e3a:	39 c2                	cmp    %eax,%edx
  801e3c:	75 09                	jne    801e47 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801e3e:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801e45:	eb 15                	jmp    801e5c <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e47:	ff 45 e8             	incl   -0x18(%ebp)
  801e4a:	a1 38 62 94 00       	mov    0x946238,%eax
  801e4f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801e55:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e58:	39 c2                	cmp    %eax,%edx
  801e5a:	77 85                	ja     801de1 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801e5c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e60:	75 14                	jne    801e76 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801e62:	83 ec 04             	sub    $0x4,%esp
  801e65:	68 6c 5a 80 00       	push   $0x805a6c
  801e6a:	6a 3a                	push   $0x3a
  801e6c:	68 60 5a 80 00       	push   $0x805a60
  801e71:	e8 88 fe ff ff       	call   801cfe <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801e76:	ff 45 f0             	incl   -0x10(%ebp)
  801e79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e7c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801e7f:	0f 8c 2f ff ff ff    	jl     801db4 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801e85:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e8c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801e93:	eb 26                	jmp    801ebb <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801e95:	a1 38 62 94 00       	mov    0x946238,%eax
  801e9a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801ea0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ea3:	89 d0                	mov    %edx,%eax
  801ea5:	01 c0                	add    %eax,%eax
  801ea7:	01 d0                	add    %edx,%eax
  801ea9:	c1 e0 03             	shl    $0x3,%eax
  801eac:	01 c8                	add    %ecx,%eax
  801eae:	8a 40 04             	mov    0x4(%eax),%al
  801eb1:	3c 01                	cmp    $0x1,%al
  801eb3:	75 03                	jne    801eb8 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801eb5:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801eb8:	ff 45 e0             	incl   -0x20(%ebp)
  801ebb:	a1 38 62 94 00       	mov    0x946238,%eax
  801ec0:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801ec6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ec9:	39 c2                	cmp    %eax,%edx
  801ecb:	77 c8                	ja     801e95 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801ecd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ed0:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801ed3:	74 14                	je     801ee9 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801ed5:	83 ec 04             	sub    $0x4,%esp
  801ed8:	68 c0 5a 80 00       	push   $0x805ac0
  801edd:	6a 44                	push   $0x44
  801edf:	68 60 5a 80 00       	push   $0x805a60
  801ee4:	e8 15 fe ff ff       	call   801cfe <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801ee9:	90                   	nop
  801eea:	c9                   	leave  
  801eeb:	c3                   	ret    

00801eec <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801eec:	55                   	push   %ebp
  801eed:	89 e5                	mov    %esp,%ebp
  801eef:	53                   	push   %ebx
  801ef0:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801ef3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ef6:	8b 00                	mov    (%eax),%eax
  801ef8:	8d 48 01             	lea    0x1(%eax),%ecx
  801efb:	8b 55 0c             	mov    0xc(%ebp),%edx
  801efe:	89 0a                	mov    %ecx,(%edx)
  801f00:	8b 55 08             	mov    0x8(%ebp),%edx
  801f03:	88 d1                	mov    %dl,%cl
  801f05:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f08:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801f0c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f0f:	8b 00                	mov    (%eax),%eax
  801f11:	3d ff 00 00 00       	cmp    $0xff,%eax
  801f16:	75 30                	jne    801f48 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801f18:	8b 15 2c 63 a4 00    	mov    0xa4632c,%edx
  801f1e:	a0 40 62 a4 00       	mov    0xa46240,%al
  801f23:	0f b6 c0             	movzbl %al,%eax
  801f26:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801f29:	8b 09                	mov    (%ecx),%ecx
  801f2b:	89 cb                	mov    %ecx,%ebx
  801f2d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801f30:	83 c1 08             	add    $0x8,%ecx
  801f33:	52                   	push   %edx
  801f34:	50                   	push   %eax
  801f35:	53                   	push   %ebx
  801f36:	51                   	push   %ecx
  801f37:	e8 fd 1b 00 00       	call   803b39 <sys_cputs>
  801f3c:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801f3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f42:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801f48:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f4b:	8b 40 04             	mov    0x4(%eax),%eax
  801f4e:	8d 50 01             	lea    0x1(%eax),%edx
  801f51:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f54:	89 50 04             	mov    %edx,0x4(%eax)
}
  801f57:	90                   	nop
  801f58:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801f5b:	c9                   	leave  
  801f5c:	c3                   	ret    

00801f5d <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801f5d:	55                   	push   %ebp
  801f5e:	89 e5                	mov    %esp,%ebp
  801f60:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801f66:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801f6d:	00 00 00 
	b.cnt = 0;
  801f70:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801f77:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801f7a:	ff 75 0c             	pushl  0xc(%ebp)
  801f7d:	ff 75 08             	pushl  0x8(%ebp)
  801f80:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801f86:	50                   	push   %eax
  801f87:	68 ec 1e 80 00       	push   $0x801eec
  801f8c:	e8 5a 02 00 00       	call   8021eb <vprintfmt>
  801f91:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801f94:	8b 15 2c 63 a4 00    	mov    0xa4632c,%edx
  801f9a:	a0 40 62 a4 00       	mov    0xa46240,%al
  801f9f:	0f b6 c0             	movzbl %al,%eax
  801fa2:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801fa8:	52                   	push   %edx
  801fa9:	50                   	push   %eax
  801faa:	51                   	push   %ecx
  801fab:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801fb1:	83 c0 08             	add    $0x8,%eax
  801fb4:	50                   	push   %eax
  801fb5:	e8 7f 1b 00 00       	call   803b39 <sys_cputs>
  801fba:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801fbd:	c6 05 40 62 a4 00 00 	movb   $0x0,0xa46240
	return b.cnt;
  801fc4:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801fca:	c9                   	leave  
  801fcb:	c3                   	ret    

00801fcc <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801fcc:	55                   	push   %ebp
  801fcd:	89 e5                	mov    %esp,%ebp
  801fcf:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801fd2:	c6 05 40 62 a4 00 01 	movb   $0x1,0xa46240
	va_start(ap, fmt);
  801fd9:	8d 45 0c             	lea    0xc(%ebp),%eax
  801fdc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801fdf:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe2:	83 ec 08             	sub    $0x8,%esp
  801fe5:	ff 75 f4             	pushl  -0xc(%ebp)
  801fe8:	50                   	push   %eax
  801fe9:	e8 6f ff ff ff       	call   801f5d <vcprintf>
  801fee:	83 c4 10             	add    $0x10,%esp
  801ff1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  801ff4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801ff7:	c9                   	leave  
  801ff8:	c3                   	ret    

00801ff9 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  801ff9:	55                   	push   %ebp
  801ffa:	89 e5                	mov    %esp,%ebp
  801ffc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801fff:	c6 05 40 62 a4 00 01 	movb   $0x1,0xa46240
	curTextClr = (textClr << 8) ; //set text color by the given value
  802006:	8b 45 08             	mov    0x8(%ebp),%eax
  802009:	c1 e0 08             	shl    $0x8,%eax
  80200c:	a3 2c 63 a4 00       	mov    %eax,0xa4632c
	va_start(ap, fmt);
  802011:	8d 45 0c             	lea    0xc(%ebp),%eax
  802014:	83 c0 04             	add    $0x4,%eax
  802017:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80201a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80201d:	83 ec 08             	sub    $0x8,%esp
  802020:	ff 75 f4             	pushl  -0xc(%ebp)
  802023:	50                   	push   %eax
  802024:	e8 34 ff ff ff       	call   801f5d <vcprintf>
  802029:	83 c4 10             	add    $0x10,%esp
  80202c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80202f:	c7 05 2c 63 a4 00 00 	movl   $0x700,0xa4632c
  802036:	07 00 00 

	return cnt;
  802039:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80203c:	c9                   	leave  
  80203d:	c3                   	ret    

0080203e <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80203e:	55                   	push   %ebp
  80203f:	89 e5                	mov    %esp,%ebp
  802041:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  802044:	e8 34 1b 00 00       	call   803b7d <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  802049:	8d 45 0c             	lea    0xc(%ebp),%eax
  80204c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80204f:	8b 45 08             	mov    0x8(%ebp),%eax
  802052:	83 ec 08             	sub    $0x8,%esp
  802055:	ff 75 f4             	pushl  -0xc(%ebp)
  802058:	50                   	push   %eax
  802059:	e8 ff fe ff ff       	call   801f5d <vcprintf>
  80205e:	83 c4 10             	add    $0x10,%esp
  802061:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  802064:	e8 2e 1b 00 00       	call   803b97 <sys_unlock_cons>
	return cnt;
  802069:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80206c:	c9                   	leave  
  80206d:	c3                   	ret    

0080206e <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80206e:	55                   	push   %ebp
  80206f:	89 e5                	mov    %esp,%ebp
  802071:	53                   	push   %ebx
  802072:	83 ec 14             	sub    $0x14,%esp
  802075:	8b 45 10             	mov    0x10(%ebp),%eax
  802078:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80207b:	8b 45 14             	mov    0x14(%ebp),%eax
  80207e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  802081:	8b 45 18             	mov    0x18(%ebp),%eax
  802084:	ba 00 00 00 00       	mov    $0x0,%edx
  802089:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80208c:	77 55                	ja     8020e3 <printnum+0x75>
  80208e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802091:	72 05                	jb     802098 <printnum+0x2a>
  802093:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802096:	77 4b                	ja     8020e3 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  802098:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80209b:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80209e:	8b 45 18             	mov    0x18(%ebp),%eax
  8020a1:	ba 00 00 00 00       	mov    $0x0,%edx
  8020a6:	52                   	push   %edx
  8020a7:	50                   	push   %eax
  8020a8:	ff 75 f4             	pushl  -0xc(%ebp)
  8020ab:	ff 75 f0             	pushl  -0x10(%ebp)
  8020ae:	e8 ed 28 00 00       	call   8049a0 <__udivdi3>
  8020b3:	83 c4 10             	add    $0x10,%esp
  8020b6:	83 ec 04             	sub    $0x4,%esp
  8020b9:	ff 75 20             	pushl  0x20(%ebp)
  8020bc:	53                   	push   %ebx
  8020bd:	ff 75 18             	pushl  0x18(%ebp)
  8020c0:	52                   	push   %edx
  8020c1:	50                   	push   %eax
  8020c2:	ff 75 0c             	pushl  0xc(%ebp)
  8020c5:	ff 75 08             	pushl  0x8(%ebp)
  8020c8:	e8 a1 ff ff ff       	call   80206e <printnum>
  8020cd:	83 c4 20             	add    $0x20,%esp
  8020d0:	eb 1a                	jmp    8020ec <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8020d2:	83 ec 08             	sub    $0x8,%esp
  8020d5:	ff 75 0c             	pushl  0xc(%ebp)
  8020d8:	ff 75 20             	pushl  0x20(%ebp)
  8020db:	8b 45 08             	mov    0x8(%ebp),%eax
  8020de:	ff d0                	call   *%eax
  8020e0:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8020e3:	ff 4d 1c             	decl   0x1c(%ebp)
  8020e6:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8020ea:	7f e6                	jg     8020d2 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8020ec:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8020ef:	bb 00 00 00 00       	mov    $0x0,%ebx
  8020f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020f7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8020fa:	53                   	push   %ebx
  8020fb:	51                   	push   %ecx
  8020fc:	52                   	push   %edx
  8020fd:	50                   	push   %eax
  8020fe:	e8 ad 29 00 00       	call   804ab0 <__umoddi3>
  802103:	83 c4 10             	add    $0x10,%esp
  802106:	05 34 5d 80 00       	add    $0x805d34,%eax
  80210b:	8a 00                	mov    (%eax),%al
  80210d:	0f be c0             	movsbl %al,%eax
  802110:	83 ec 08             	sub    $0x8,%esp
  802113:	ff 75 0c             	pushl  0xc(%ebp)
  802116:	50                   	push   %eax
  802117:	8b 45 08             	mov    0x8(%ebp),%eax
  80211a:	ff d0                	call   *%eax
  80211c:	83 c4 10             	add    $0x10,%esp
}
  80211f:	90                   	nop
  802120:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802123:	c9                   	leave  
  802124:	c3                   	ret    

00802125 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  802125:	55                   	push   %ebp
  802126:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802128:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80212c:	7e 1c                	jle    80214a <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80212e:	8b 45 08             	mov    0x8(%ebp),%eax
  802131:	8b 00                	mov    (%eax),%eax
  802133:	8d 50 08             	lea    0x8(%eax),%edx
  802136:	8b 45 08             	mov    0x8(%ebp),%eax
  802139:	89 10                	mov    %edx,(%eax)
  80213b:	8b 45 08             	mov    0x8(%ebp),%eax
  80213e:	8b 00                	mov    (%eax),%eax
  802140:	83 e8 08             	sub    $0x8,%eax
  802143:	8b 50 04             	mov    0x4(%eax),%edx
  802146:	8b 00                	mov    (%eax),%eax
  802148:	eb 40                	jmp    80218a <getuint+0x65>
	else if (lflag)
  80214a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80214e:	74 1e                	je     80216e <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802150:	8b 45 08             	mov    0x8(%ebp),%eax
  802153:	8b 00                	mov    (%eax),%eax
  802155:	8d 50 04             	lea    0x4(%eax),%edx
  802158:	8b 45 08             	mov    0x8(%ebp),%eax
  80215b:	89 10                	mov    %edx,(%eax)
  80215d:	8b 45 08             	mov    0x8(%ebp),%eax
  802160:	8b 00                	mov    (%eax),%eax
  802162:	83 e8 04             	sub    $0x4,%eax
  802165:	8b 00                	mov    (%eax),%eax
  802167:	ba 00 00 00 00       	mov    $0x0,%edx
  80216c:	eb 1c                	jmp    80218a <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80216e:	8b 45 08             	mov    0x8(%ebp),%eax
  802171:	8b 00                	mov    (%eax),%eax
  802173:	8d 50 04             	lea    0x4(%eax),%edx
  802176:	8b 45 08             	mov    0x8(%ebp),%eax
  802179:	89 10                	mov    %edx,(%eax)
  80217b:	8b 45 08             	mov    0x8(%ebp),%eax
  80217e:	8b 00                	mov    (%eax),%eax
  802180:	83 e8 04             	sub    $0x4,%eax
  802183:	8b 00                	mov    (%eax),%eax
  802185:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80218a:	5d                   	pop    %ebp
  80218b:	c3                   	ret    

0080218c <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80218c:	55                   	push   %ebp
  80218d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80218f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802193:	7e 1c                	jle    8021b1 <getint+0x25>
		return va_arg(*ap, long long);
  802195:	8b 45 08             	mov    0x8(%ebp),%eax
  802198:	8b 00                	mov    (%eax),%eax
  80219a:	8d 50 08             	lea    0x8(%eax),%edx
  80219d:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a0:	89 10                	mov    %edx,(%eax)
  8021a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a5:	8b 00                	mov    (%eax),%eax
  8021a7:	83 e8 08             	sub    $0x8,%eax
  8021aa:	8b 50 04             	mov    0x4(%eax),%edx
  8021ad:	8b 00                	mov    (%eax),%eax
  8021af:	eb 38                	jmp    8021e9 <getint+0x5d>
	else if (lflag)
  8021b1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8021b5:	74 1a                	je     8021d1 <getint+0x45>
		return va_arg(*ap, long);
  8021b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ba:	8b 00                	mov    (%eax),%eax
  8021bc:	8d 50 04             	lea    0x4(%eax),%edx
  8021bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c2:	89 10                	mov    %edx,(%eax)
  8021c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c7:	8b 00                	mov    (%eax),%eax
  8021c9:	83 e8 04             	sub    $0x4,%eax
  8021cc:	8b 00                	mov    (%eax),%eax
  8021ce:	99                   	cltd   
  8021cf:	eb 18                	jmp    8021e9 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8021d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8021d4:	8b 00                	mov    (%eax),%eax
  8021d6:	8d 50 04             	lea    0x4(%eax),%edx
  8021d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8021dc:	89 10                	mov    %edx,(%eax)
  8021de:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e1:	8b 00                	mov    (%eax),%eax
  8021e3:	83 e8 04             	sub    $0x4,%eax
  8021e6:	8b 00                	mov    (%eax),%eax
  8021e8:	99                   	cltd   
}
  8021e9:	5d                   	pop    %ebp
  8021ea:	c3                   	ret    

008021eb <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8021eb:	55                   	push   %ebp
  8021ec:	89 e5                	mov    %esp,%ebp
  8021ee:	56                   	push   %esi
  8021ef:	53                   	push   %ebx
  8021f0:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8021f3:	eb 17                	jmp    80220c <vprintfmt+0x21>
			if (ch == '\0')
  8021f5:	85 db                	test   %ebx,%ebx
  8021f7:	0f 84 c1 03 00 00    	je     8025be <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8021fd:	83 ec 08             	sub    $0x8,%esp
  802200:	ff 75 0c             	pushl  0xc(%ebp)
  802203:	53                   	push   %ebx
  802204:	8b 45 08             	mov    0x8(%ebp),%eax
  802207:	ff d0                	call   *%eax
  802209:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80220c:	8b 45 10             	mov    0x10(%ebp),%eax
  80220f:	8d 50 01             	lea    0x1(%eax),%edx
  802212:	89 55 10             	mov    %edx,0x10(%ebp)
  802215:	8a 00                	mov    (%eax),%al
  802217:	0f b6 d8             	movzbl %al,%ebx
  80221a:	83 fb 25             	cmp    $0x25,%ebx
  80221d:	75 d6                	jne    8021f5 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80221f:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  802223:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80222a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802231:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  802238:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80223f:	8b 45 10             	mov    0x10(%ebp),%eax
  802242:	8d 50 01             	lea    0x1(%eax),%edx
  802245:	89 55 10             	mov    %edx,0x10(%ebp)
  802248:	8a 00                	mov    (%eax),%al
  80224a:	0f b6 d8             	movzbl %al,%ebx
  80224d:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802250:	83 f8 5b             	cmp    $0x5b,%eax
  802253:	0f 87 3d 03 00 00    	ja     802596 <vprintfmt+0x3ab>
  802259:	8b 04 85 58 5d 80 00 	mov    0x805d58(,%eax,4),%eax
  802260:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802262:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802266:	eb d7                	jmp    80223f <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802268:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80226c:	eb d1                	jmp    80223f <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80226e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802275:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802278:	89 d0                	mov    %edx,%eax
  80227a:	c1 e0 02             	shl    $0x2,%eax
  80227d:	01 d0                	add    %edx,%eax
  80227f:	01 c0                	add    %eax,%eax
  802281:	01 d8                	add    %ebx,%eax
  802283:	83 e8 30             	sub    $0x30,%eax
  802286:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  802289:	8b 45 10             	mov    0x10(%ebp),%eax
  80228c:	8a 00                	mov    (%eax),%al
  80228e:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802291:	83 fb 2f             	cmp    $0x2f,%ebx
  802294:	7e 3e                	jle    8022d4 <vprintfmt+0xe9>
  802296:	83 fb 39             	cmp    $0x39,%ebx
  802299:	7f 39                	jg     8022d4 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80229b:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80229e:	eb d5                	jmp    802275 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8022a0:	8b 45 14             	mov    0x14(%ebp),%eax
  8022a3:	83 c0 04             	add    $0x4,%eax
  8022a6:	89 45 14             	mov    %eax,0x14(%ebp)
  8022a9:	8b 45 14             	mov    0x14(%ebp),%eax
  8022ac:	83 e8 04             	sub    $0x4,%eax
  8022af:	8b 00                	mov    (%eax),%eax
  8022b1:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8022b4:	eb 1f                	jmp    8022d5 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8022b6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8022ba:	79 83                	jns    80223f <vprintfmt+0x54>
				width = 0;
  8022bc:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8022c3:	e9 77 ff ff ff       	jmp    80223f <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8022c8:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8022cf:	e9 6b ff ff ff       	jmp    80223f <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8022d4:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8022d5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8022d9:	0f 89 60 ff ff ff    	jns    80223f <vprintfmt+0x54>
				width = precision, precision = -1;
  8022df:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022e2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8022e5:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8022ec:	e9 4e ff ff ff       	jmp    80223f <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8022f1:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8022f4:	e9 46 ff ff ff       	jmp    80223f <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8022f9:	8b 45 14             	mov    0x14(%ebp),%eax
  8022fc:	83 c0 04             	add    $0x4,%eax
  8022ff:	89 45 14             	mov    %eax,0x14(%ebp)
  802302:	8b 45 14             	mov    0x14(%ebp),%eax
  802305:	83 e8 04             	sub    $0x4,%eax
  802308:	8b 00                	mov    (%eax),%eax
  80230a:	83 ec 08             	sub    $0x8,%esp
  80230d:	ff 75 0c             	pushl  0xc(%ebp)
  802310:	50                   	push   %eax
  802311:	8b 45 08             	mov    0x8(%ebp),%eax
  802314:	ff d0                	call   *%eax
  802316:	83 c4 10             	add    $0x10,%esp
			break;
  802319:	e9 9b 02 00 00       	jmp    8025b9 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80231e:	8b 45 14             	mov    0x14(%ebp),%eax
  802321:	83 c0 04             	add    $0x4,%eax
  802324:	89 45 14             	mov    %eax,0x14(%ebp)
  802327:	8b 45 14             	mov    0x14(%ebp),%eax
  80232a:	83 e8 04             	sub    $0x4,%eax
  80232d:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80232f:	85 db                	test   %ebx,%ebx
  802331:	79 02                	jns    802335 <vprintfmt+0x14a>
				err = -err;
  802333:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802335:	83 fb 64             	cmp    $0x64,%ebx
  802338:	7f 0b                	jg     802345 <vprintfmt+0x15a>
  80233a:	8b 34 9d a0 5b 80 00 	mov    0x805ba0(,%ebx,4),%esi
  802341:	85 f6                	test   %esi,%esi
  802343:	75 19                	jne    80235e <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802345:	53                   	push   %ebx
  802346:	68 45 5d 80 00       	push   $0x805d45
  80234b:	ff 75 0c             	pushl  0xc(%ebp)
  80234e:	ff 75 08             	pushl  0x8(%ebp)
  802351:	e8 70 02 00 00       	call   8025c6 <printfmt>
  802356:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802359:	e9 5b 02 00 00       	jmp    8025b9 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80235e:	56                   	push   %esi
  80235f:	68 4e 5d 80 00       	push   $0x805d4e
  802364:	ff 75 0c             	pushl  0xc(%ebp)
  802367:	ff 75 08             	pushl  0x8(%ebp)
  80236a:	e8 57 02 00 00       	call   8025c6 <printfmt>
  80236f:	83 c4 10             	add    $0x10,%esp
			break;
  802372:	e9 42 02 00 00       	jmp    8025b9 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  802377:	8b 45 14             	mov    0x14(%ebp),%eax
  80237a:	83 c0 04             	add    $0x4,%eax
  80237d:	89 45 14             	mov    %eax,0x14(%ebp)
  802380:	8b 45 14             	mov    0x14(%ebp),%eax
  802383:	83 e8 04             	sub    $0x4,%eax
  802386:	8b 30                	mov    (%eax),%esi
  802388:	85 f6                	test   %esi,%esi
  80238a:	75 05                	jne    802391 <vprintfmt+0x1a6>
				p = "(null)";
  80238c:	be 51 5d 80 00       	mov    $0x805d51,%esi
			if (width > 0 && padc != '-')
  802391:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802395:	7e 6d                	jle    802404 <vprintfmt+0x219>
  802397:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80239b:	74 67                	je     802404 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80239d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023a0:	83 ec 08             	sub    $0x8,%esp
  8023a3:	50                   	push   %eax
  8023a4:	56                   	push   %esi
  8023a5:	e8 1e 03 00 00       	call   8026c8 <strnlen>
  8023aa:	83 c4 10             	add    $0x10,%esp
  8023ad:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8023b0:	eb 16                	jmp    8023c8 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8023b2:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8023b6:	83 ec 08             	sub    $0x8,%esp
  8023b9:	ff 75 0c             	pushl  0xc(%ebp)
  8023bc:	50                   	push   %eax
  8023bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8023c0:	ff d0                	call   *%eax
  8023c2:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8023c5:	ff 4d e4             	decl   -0x1c(%ebp)
  8023c8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023cc:	7f e4                	jg     8023b2 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8023ce:	eb 34                	jmp    802404 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8023d0:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8023d4:	74 1c                	je     8023f2 <vprintfmt+0x207>
  8023d6:	83 fb 1f             	cmp    $0x1f,%ebx
  8023d9:	7e 05                	jle    8023e0 <vprintfmt+0x1f5>
  8023db:	83 fb 7e             	cmp    $0x7e,%ebx
  8023de:	7e 12                	jle    8023f2 <vprintfmt+0x207>
					putch('?', putdat);
  8023e0:	83 ec 08             	sub    $0x8,%esp
  8023e3:	ff 75 0c             	pushl  0xc(%ebp)
  8023e6:	6a 3f                	push   $0x3f
  8023e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8023eb:	ff d0                	call   *%eax
  8023ed:	83 c4 10             	add    $0x10,%esp
  8023f0:	eb 0f                	jmp    802401 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8023f2:	83 ec 08             	sub    $0x8,%esp
  8023f5:	ff 75 0c             	pushl  0xc(%ebp)
  8023f8:	53                   	push   %ebx
  8023f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8023fc:	ff d0                	call   *%eax
  8023fe:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802401:	ff 4d e4             	decl   -0x1c(%ebp)
  802404:	89 f0                	mov    %esi,%eax
  802406:	8d 70 01             	lea    0x1(%eax),%esi
  802409:	8a 00                	mov    (%eax),%al
  80240b:	0f be d8             	movsbl %al,%ebx
  80240e:	85 db                	test   %ebx,%ebx
  802410:	74 24                	je     802436 <vprintfmt+0x24b>
  802412:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802416:	78 b8                	js     8023d0 <vprintfmt+0x1e5>
  802418:	ff 4d e0             	decl   -0x20(%ebp)
  80241b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80241f:	79 af                	jns    8023d0 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802421:	eb 13                	jmp    802436 <vprintfmt+0x24b>
				putch(' ', putdat);
  802423:	83 ec 08             	sub    $0x8,%esp
  802426:	ff 75 0c             	pushl  0xc(%ebp)
  802429:	6a 20                	push   $0x20
  80242b:	8b 45 08             	mov    0x8(%ebp),%eax
  80242e:	ff d0                	call   *%eax
  802430:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802433:	ff 4d e4             	decl   -0x1c(%ebp)
  802436:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80243a:	7f e7                	jg     802423 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80243c:	e9 78 01 00 00       	jmp    8025b9 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802441:	83 ec 08             	sub    $0x8,%esp
  802444:	ff 75 e8             	pushl  -0x18(%ebp)
  802447:	8d 45 14             	lea    0x14(%ebp),%eax
  80244a:	50                   	push   %eax
  80244b:	e8 3c fd ff ff       	call   80218c <getint>
  802450:	83 c4 10             	add    $0x10,%esp
  802453:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802456:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802459:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80245c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80245f:	85 d2                	test   %edx,%edx
  802461:	79 23                	jns    802486 <vprintfmt+0x29b>
				putch('-', putdat);
  802463:	83 ec 08             	sub    $0x8,%esp
  802466:	ff 75 0c             	pushl  0xc(%ebp)
  802469:	6a 2d                	push   $0x2d
  80246b:	8b 45 08             	mov    0x8(%ebp),%eax
  80246e:	ff d0                	call   *%eax
  802470:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802473:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802476:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802479:	f7 d8                	neg    %eax
  80247b:	83 d2 00             	adc    $0x0,%edx
  80247e:	f7 da                	neg    %edx
  802480:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802483:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  802486:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80248d:	e9 bc 00 00 00       	jmp    80254e <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802492:	83 ec 08             	sub    $0x8,%esp
  802495:	ff 75 e8             	pushl  -0x18(%ebp)
  802498:	8d 45 14             	lea    0x14(%ebp),%eax
  80249b:	50                   	push   %eax
  80249c:	e8 84 fc ff ff       	call   802125 <getuint>
  8024a1:	83 c4 10             	add    $0x10,%esp
  8024a4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024a7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8024aa:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8024b1:	e9 98 00 00 00       	jmp    80254e <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8024b6:	83 ec 08             	sub    $0x8,%esp
  8024b9:	ff 75 0c             	pushl  0xc(%ebp)
  8024bc:	6a 58                	push   $0x58
  8024be:	8b 45 08             	mov    0x8(%ebp),%eax
  8024c1:	ff d0                	call   *%eax
  8024c3:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8024c6:	83 ec 08             	sub    $0x8,%esp
  8024c9:	ff 75 0c             	pushl  0xc(%ebp)
  8024cc:	6a 58                	push   $0x58
  8024ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8024d1:	ff d0                	call   *%eax
  8024d3:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8024d6:	83 ec 08             	sub    $0x8,%esp
  8024d9:	ff 75 0c             	pushl  0xc(%ebp)
  8024dc:	6a 58                	push   $0x58
  8024de:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e1:	ff d0                	call   *%eax
  8024e3:	83 c4 10             	add    $0x10,%esp
			break;
  8024e6:	e9 ce 00 00 00       	jmp    8025b9 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8024eb:	83 ec 08             	sub    $0x8,%esp
  8024ee:	ff 75 0c             	pushl  0xc(%ebp)
  8024f1:	6a 30                	push   $0x30
  8024f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8024f6:	ff d0                	call   *%eax
  8024f8:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8024fb:	83 ec 08             	sub    $0x8,%esp
  8024fe:	ff 75 0c             	pushl  0xc(%ebp)
  802501:	6a 78                	push   $0x78
  802503:	8b 45 08             	mov    0x8(%ebp),%eax
  802506:	ff d0                	call   *%eax
  802508:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80250b:	8b 45 14             	mov    0x14(%ebp),%eax
  80250e:	83 c0 04             	add    $0x4,%eax
  802511:	89 45 14             	mov    %eax,0x14(%ebp)
  802514:	8b 45 14             	mov    0x14(%ebp),%eax
  802517:	83 e8 04             	sub    $0x4,%eax
  80251a:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80251c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80251f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  802526:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80252d:	eb 1f                	jmp    80254e <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80252f:	83 ec 08             	sub    $0x8,%esp
  802532:	ff 75 e8             	pushl  -0x18(%ebp)
  802535:	8d 45 14             	lea    0x14(%ebp),%eax
  802538:	50                   	push   %eax
  802539:	e8 e7 fb ff ff       	call   802125 <getuint>
  80253e:	83 c4 10             	add    $0x10,%esp
  802541:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802544:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802547:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80254e:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802552:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802555:	83 ec 04             	sub    $0x4,%esp
  802558:	52                   	push   %edx
  802559:	ff 75 e4             	pushl  -0x1c(%ebp)
  80255c:	50                   	push   %eax
  80255d:	ff 75 f4             	pushl  -0xc(%ebp)
  802560:	ff 75 f0             	pushl  -0x10(%ebp)
  802563:	ff 75 0c             	pushl  0xc(%ebp)
  802566:	ff 75 08             	pushl  0x8(%ebp)
  802569:	e8 00 fb ff ff       	call   80206e <printnum>
  80256e:	83 c4 20             	add    $0x20,%esp
			break;
  802571:	eb 46                	jmp    8025b9 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802573:	83 ec 08             	sub    $0x8,%esp
  802576:	ff 75 0c             	pushl  0xc(%ebp)
  802579:	53                   	push   %ebx
  80257a:	8b 45 08             	mov    0x8(%ebp),%eax
  80257d:	ff d0                	call   *%eax
  80257f:	83 c4 10             	add    $0x10,%esp
			break;
  802582:	eb 35                	jmp    8025b9 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802584:	c6 05 40 62 a4 00 00 	movb   $0x0,0xa46240
			break;
  80258b:	eb 2c                	jmp    8025b9 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80258d:	c6 05 40 62 a4 00 01 	movb   $0x1,0xa46240
			break;
  802594:	eb 23                	jmp    8025b9 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  802596:	83 ec 08             	sub    $0x8,%esp
  802599:	ff 75 0c             	pushl  0xc(%ebp)
  80259c:	6a 25                	push   $0x25
  80259e:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a1:	ff d0                	call   *%eax
  8025a3:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8025a6:	ff 4d 10             	decl   0x10(%ebp)
  8025a9:	eb 03                	jmp    8025ae <vprintfmt+0x3c3>
  8025ab:	ff 4d 10             	decl   0x10(%ebp)
  8025ae:	8b 45 10             	mov    0x10(%ebp),%eax
  8025b1:	48                   	dec    %eax
  8025b2:	8a 00                	mov    (%eax),%al
  8025b4:	3c 25                	cmp    $0x25,%al
  8025b6:	75 f3                	jne    8025ab <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8025b8:	90                   	nop
		}
	}
  8025b9:	e9 35 fc ff ff       	jmp    8021f3 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8025be:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8025bf:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8025c2:	5b                   	pop    %ebx
  8025c3:	5e                   	pop    %esi
  8025c4:	5d                   	pop    %ebp
  8025c5:	c3                   	ret    

008025c6 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8025c6:	55                   	push   %ebp
  8025c7:	89 e5                	mov    %esp,%ebp
  8025c9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8025cc:	8d 45 10             	lea    0x10(%ebp),%eax
  8025cf:	83 c0 04             	add    $0x4,%eax
  8025d2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8025d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8025d8:	ff 75 f4             	pushl  -0xc(%ebp)
  8025db:	50                   	push   %eax
  8025dc:	ff 75 0c             	pushl  0xc(%ebp)
  8025df:	ff 75 08             	pushl  0x8(%ebp)
  8025e2:	e8 04 fc ff ff       	call   8021eb <vprintfmt>
  8025e7:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8025ea:	90                   	nop
  8025eb:	c9                   	leave  
  8025ec:	c3                   	ret    

008025ed <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8025ed:	55                   	push   %ebp
  8025ee:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8025f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025f3:	8b 40 08             	mov    0x8(%eax),%eax
  8025f6:	8d 50 01             	lea    0x1(%eax),%edx
  8025f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025fc:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8025ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  802602:	8b 10                	mov    (%eax),%edx
  802604:	8b 45 0c             	mov    0xc(%ebp),%eax
  802607:	8b 40 04             	mov    0x4(%eax),%eax
  80260a:	39 c2                	cmp    %eax,%edx
  80260c:	73 12                	jae    802620 <sprintputch+0x33>
		*b->buf++ = ch;
  80260e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802611:	8b 00                	mov    (%eax),%eax
  802613:	8d 48 01             	lea    0x1(%eax),%ecx
  802616:	8b 55 0c             	mov    0xc(%ebp),%edx
  802619:	89 0a                	mov    %ecx,(%edx)
  80261b:	8b 55 08             	mov    0x8(%ebp),%edx
  80261e:	88 10                	mov    %dl,(%eax)
}
  802620:	90                   	nop
  802621:	5d                   	pop    %ebp
  802622:	c3                   	ret    

00802623 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802623:	55                   	push   %ebp
  802624:	89 e5                	mov    %esp,%ebp
  802626:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802629:	8b 45 08             	mov    0x8(%ebp),%eax
  80262c:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80262f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802632:	8d 50 ff             	lea    -0x1(%eax),%edx
  802635:	8b 45 08             	mov    0x8(%ebp),%eax
  802638:	01 d0                	add    %edx,%eax
  80263a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80263d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802644:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802648:	74 06                	je     802650 <vsnprintf+0x2d>
  80264a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80264e:	7f 07                	jg     802657 <vsnprintf+0x34>
		return -E_INVAL;
  802650:	b8 03 00 00 00       	mov    $0x3,%eax
  802655:	eb 20                	jmp    802677 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802657:	ff 75 14             	pushl  0x14(%ebp)
  80265a:	ff 75 10             	pushl  0x10(%ebp)
  80265d:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802660:	50                   	push   %eax
  802661:	68 ed 25 80 00       	push   $0x8025ed
  802666:	e8 80 fb ff ff       	call   8021eb <vprintfmt>
  80266b:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80266e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802671:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802674:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802677:	c9                   	leave  
  802678:	c3                   	ret    

00802679 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802679:	55                   	push   %ebp
  80267a:	89 e5                	mov    %esp,%ebp
  80267c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80267f:	8d 45 10             	lea    0x10(%ebp),%eax
  802682:	83 c0 04             	add    $0x4,%eax
  802685:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  802688:	8b 45 10             	mov    0x10(%ebp),%eax
  80268b:	ff 75 f4             	pushl  -0xc(%ebp)
  80268e:	50                   	push   %eax
  80268f:	ff 75 0c             	pushl  0xc(%ebp)
  802692:	ff 75 08             	pushl  0x8(%ebp)
  802695:	e8 89 ff ff ff       	call   802623 <vsnprintf>
  80269a:	83 c4 10             	add    $0x10,%esp
  80269d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8026a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8026a3:	c9                   	leave  
  8026a4:	c3                   	ret    

008026a5 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8026a5:	55                   	push   %ebp
  8026a6:	89 e5                	mov    %esp,%ebp
  8026a8:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8026ab:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8026b2:	eb 06                	jmp    8026ba <strlen+0x15>
		n++;
  8026b4:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8026b7:	ff 45 08             	incl   0x8(%ebp)
  8026ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8026bd:	8a 00                	mov    (%eax),%al
  8026bf:	84 c0                	test   %al,%al
  8026c1:	75 f1                	jne    8026b4 <strlen+0xf>
		n++;
	return n;
  8026c3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8026c6:	c9                   	leave  
  8026c7:	c3                   	ret    

008026c8 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8026c8:	55                   	push   %ebp
  8026c9:	89 e5                	mov    %esp,%ebp
  8026cb:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8026ce:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8026d5:	eb 09                	jmp    8026e0 <strnlen+0x18>
		n++;
  8026d7:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8026da:	ff 45 08             	incl   0x8(%ebp)
  8026dd:	ff 4d 0c             	decl   0xc(%ebp)
  8026e0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8026e4:	74 09                	je     8026ef <strnlen+0x27>
  8026e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e9:	8a 00                	mov    (%eax),%al
  8026eb:	84 c0                	test   %al,%al
  8026ed:	75 e8                	jne    8026d7 <strnlen+0xf>
		n++;
	return n;
  8026ef:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8026f2:	c9                   	leave  
  8026f3:	c3                   	ret    

008026f4 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8026f4:	55                   	push   %ebp
  8026f5:	89 e5                	mov    %esp,%ebp
  8026f7:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8026fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8026fd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  802700:	90                   	nop
  802701:	8b 45 08             	mov    0x8(%ebp),%eax
  802704:	8d 50 01             	lea    0x1(%eax),%edx
  802707:	89 55 08             	mov    %edx,0x8(%ebp)
  80270a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80270d:	8d 4a 01             	lea    0x1(%edx),%ecx
  802710:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802713:	8a 12                	mov    (%edx),%dl
  802715:	88 10                	mov    %dl,(%eax)
  802717:	8a 00                	mov    (%eax),%al
  802719:	84 c0                	test   %al,%al
  80271b:	75 e4                	jne    802701 <strcpy+0xd>
		/* do nothing */;
	return ret;
  80271d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802720:	c9                   	leave  
  802721:	c3                   	ret    

00802722 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802722:	55                   	push   %ebp
  802723:	89 e5                	mov    %esp,%ebp
  802725:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802728:	8b 45 08             	mov    0x8(%ebp),%eax
  80272b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80272e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802735:	eb 1f                	jmp    802756 <strncpy+0x34>
		*dst++ = *src;
  802737:	8b 45 08             	mov    0x8(%ebp),%eax
  80273a:	8d 50 01             	lea    0x1(%eax),%edx
  80273d:	89 55 08             	mov    %edx,0x8(%ebp)
  802740:	8b 55 0c             	mov    0xc(%ebp),%edx
  802743:	8a 12                	mov    (%edx),%dl
  802745:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802747:	8b 45 0c             	mov    0xc(%ebp),%eax
  80274a:	8a 00                	mov    (%eax),%al
  80274c:	84 c0                	test   %al,%al
  80274e:	74 03                	je     802753 <strncpy+0x31>
			src++;
  802750:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802753:	ff 45 fc             	incl   -0x4(%ebp)
  802756:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802759:	3b 45 10             	cmp    0x10(%ebp),%eax
  80275c:	72 d9                	jb     802737 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80275e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802761:	c9                   	leave  
  802762:	c3                   	ret    

00802763 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802763:	55                   	push   %ebp
  802764:	89 e5                	mov    %esp,%ebp
  802766:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802769:	8b 45 08             	mov    0x8(%ebp),%eax
  80276c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80276f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802773:	74 30                	je     8027a5 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802775:	eb 16                	jmp    80278d <strlcpy+0x2a>
			*dst++ = *src++;
  802777:	8b 45 08             	mov    0x8(%ebp),%eax
  80277a:	8d 50 01             	lea    0x1(%eax),%edx
  80277d:	89 55 08             	mov    %edx,0x8(%ebp)
  802780:	8b 55 0c             	mov    0xc(%ebp),%edx
  802783:	8d 4a 01             	lea    0x1(%edx),%ecx
  802786:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802789:	8a 12                	mov    (%edx),%dl
  80278b:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80278d:	ff 4d 10             	decl   0x10(%ebp)
  802790:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802794:	74 09                	je     80279f <strlcpy+0x3c>
  802796:	8b 45 0c             	mov    0xc(%ebp),%eax
  802799:	8a 00                	mov    (%eax),%al
  80279b:	84 c0                	test   %al,%al
  80279d:	75 d8                	jne    802777 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80279f:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a2:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8027a5:	8b 55 08             	mov    0x8(%ebp),%edx
  8027a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027ab:	29 c2                	sub    %eax,%edx
  8027ad:	89 d0                	mov    %edx,%eax
}
  8027af:	c9                   	leave  
  8027b0:	c3                   	ret    

008027b1 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8027b1:	55                   	push   %ebp
  8027b2:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8027b4:	eb 06                	jmp    8027bc <strcmp+0xb>
		p++, q++;
  8027b6:	ff 45 08             	incl   0x8(%ebp)
  8027b9:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8027bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8027bf:	8a 00                	mov    (%eax),%al
  8027c1:	84 c0                	test   %al,%al
  8027c3:	74 0e                	je     8027d3 <strcmp+0x22>
  8027c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c8:	8a 10                	mov    (%eax),%dl
  8027ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027cd:	8a 00                	mov    (%eax),%al
  8027cf:	38 c2                	cmp    %al,%dl
  8027d1:	74 e3                	je     8027b6 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8027d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8027d6:	8a 00                	mov    (%eax),%al
  8027d8:	0f b6 d0             	movzbl %al,%edx
  8027db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027de:	8a 00                	mov    (%eax),%al
  8027e0:	0f b6 c0             	movzbl %al,%eax
  8027e3:	29 c2                	sub    %eax,%edx
  8027e5:	89 d0                	mov    %edx,%eax
}
  8027e7:	5d                   	pop    %ebp
  8027e8:	c3                   	ret    

008027e9 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8027e9:	55                   	push   %ebp
  8027ea:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8027ec:	eb 09                	jmp    8027f7 <strncmp+0xe>
		n--, p++, q++;
  8027ee:	ff 4d 10             	decl   0x10(%ebp)
  8027f1:	ff 45 08             	incl   0x8(%ebp)
  8027f4:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8027f7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8027fb:	74 17                	je     802814 <strncmp+0x2b>
  8027fd:	8b 45 08             	mov    0x8(%ebp),%eax
  802800:	8a 00                	mov    (%eax),%al
  802802:	84 c0                	test   %al,%al
  802804:	74 0e                	je     802814 <strncmp+0x2b>
  802806:	8b 45 08             	mov    0x8(%ebp),%eax
  802809:	8a 10                	mov    (%eax),%dl
  80280b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80280e:	8a 00                	mov    (%eax),%al
  802810:	38 c2                	cmp    %al,%dl
  802812:	74 da                	je     8027ee <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802814:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802818:	75 07                	jne    802821 <strncmp+0x38>
		return 0;
  80281a:	b8 00 00 00 00       	mov    $0x0,%eax
  80281f:	eb 14                	jmp    802835 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802821:	8b 45 08             	mov    0x8(%ebp),%eax
  802824:	8a 00                	mov    (%eax),%al
  802826:	0f b6 d0             	movzbl %al,%edx
  802829:	8b 45 0c             	mov    0xc(%ebp),%eax
  80282c:	8a 00                	mov    (%eax),%al
  80282e:	0f b6 c0             	movzbl %al,%eax
  802831:	29 c2                	sub    %eax,%edx
  802833:	89 d0                	mov    %edx,%eax
}
  802835:	5d                   	pop    %ebp
  802836:	c3                   	ret    

00802837 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802837:	55                   	push   %ebp
  802838:	89 e5                	mov    %esp,%ebp
  80283a:	83 ec 04             	sub    $0x4,%esp
  80283d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802840:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802843:	eb 12                	jmp    802857 <strchr+0x20>
		if (*s == c)
  802845:	8b 45 08             	mov    0x8(%ebp),%eax
  802848:	8a 00                	mov    (%eax),%al
  80284a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80284d:	75 05                	jne    802854 <strchr+0x1d>
			return (char *) s;
  80284f:	8b 45 08             	mov    0x8(%ebp),%eax
  802852:	eb 11                	jmp    802865 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802854:	ff 45 08             	incl   0x8(%ebp)
  802857:	8b 45 08             	mov    0x8(%ebp),%eax
  80285a:	8a 00                	mov    (%eax),%al
  80285c:	84 c0                	test   %al,%al
  80285e:	75 e5                	jne    802845 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802860:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802865:	c9                   	leave  
  802866:	c3                   	ret    

00802867 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802867:	55                   	push   %ebp
  802868:	89 e5                	mov    %esp,%ebp
  80286a:	83 ec 04             	sub    $0x4,%esp
  80286d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802870:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802873:	eb 0d                	jmp    802882 <strfind+0x1b>
		if (*s == c)
  802875:	8b 45 08             	mov    0x8(%ebp),%eax
  802878:	8a 00                	mov    (%eax),%al
  80287a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80287d:	74 0e                	je     80288d <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80287f:	ff 45 08             	incl   0x8(%ebp)
  802882:	8b 45 08             	mov    0x8(%ebp),%eax
  802885:	8a 00                	mov    (%eax),%al
  802887:	84 c0                	test   %al,%al
  802889:	75 ea                	jne    802875 <strfind+0xe>
  80288b:	eb 01                	jmp    80288e <strfind+0x27>
		if (*s == c)
			break;
  80288d:	90                   	nop
	return (char *) s;
  80288e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802891:	c9                   	leave  
  802892:	c3                   	ret    

00802893 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802893:	55                   	push   %ebp
  802894:	89 e5                	mov    %esp,%ebp
  802896:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802899:	8b 45 08             	mov    0x8(%ebp),%eax
  80289c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80289f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8028a3:	76 63                	jbe    802908 <memset+0x75>
		uint64 data_block = c;
  8028a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028a8:	99                   	cltd   
  8028a9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8028ac:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8028af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028b2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028b5:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8028b9:	c1 e0 08             	shl    $0x8,%eax
  8028bc:	09 45 f0             	or     %eax,-0x10(%ebp)
  8028bf:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8028c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028c5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028c8:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8028cc:	c1 e0 10             	shl    $0x10,%eax
  8028cf:	09 45 f0             	or     %eax,-0x10(%ebp)
  8028d2:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8028d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028d8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028db:	89 c2                	mov    %eax,%edx
  8028dd:	b8 00 00 00 00       	mov    $0x0,%eax
  8028e2:	09 45 f0             	or     %eax,-0x10(%ebp)
  8028e5:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8028e8:	eb 18                	jmp    802902 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8028ea:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8028ed:	8d 41 08             	lea    0x8(%ecx),%eax
  8028f0:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8028f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028f6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028f9:	89 01                	mov    %eax,(%ecx)
  8028fb:	89 51 04             	mov    %edx,0x4(%ecx)
  8028fe:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802902:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802906:	77 e2                	ja     8028ea <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802908:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80290c:	74 23                	je     802931 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80290e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802911:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802914:	eb 0e                	jmp    802924 <memset+0x91>
			*p8++ = (uint8)c;
  802916:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802919:	8d 50 01             	lea    0x1(%eax),%edx
  80291c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80291f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802922:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802924:	8b 45 10             	mov    0x10(%ebp),%eax
  802927:	8d 50 ff             	lea    -0x1(%eax),%edx
  80292a:	89 55 10             	mov    %edx,0x10(%ebp)
  80292d:	85 c0                	test   %eax,%eax
  80292f:	75 e5                	jne    802916 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802931:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802934:	c9                   	leave  
  802935:	c3                   	ret    

00802936 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802936:	55                   	push   %ebp
  802937:	89 e5                	mov    %esp,%ebp
  802939:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80293c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80293f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802942:	8b 45 08             	mov    0x8(%ebp),%eax
  802945:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802948:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80294c:	76 24                	jbe    802972 <memcpy+0x3c>
		while(n >= 8){
  80294e:	eb 1c                	jmp    80296c <memcpy+0x36>
			*d64 = *s64;
  802950:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802953:	8b 50 04             	mov    0x4(%eax),%edx
  802956:	8b 00                	mov    (%eax),%eax
  802958:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80295b:	89 01                	mov    %eax,(%ecx)
  80295d:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802960:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802964:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802968:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80296c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802970:	77 de                	ja     802950 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802972:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802976:	74 31                	je     8029a9 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802978:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80297b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80297e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802981:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802984:	eb 16                	jmp    80299c <memcpy+0x66>
			*d8++ = *s8++;
  802986:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802989:	8d 50 01             	lea    0x1(%eax),%edx
  80298c:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80298f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802992:	8d 4a 01             	lea    0x1(%edx),%ecx
  802995:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802998:	8a 12                	mov    (%edx),%dl
  80299a:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80299c:	8b 45 10             	mov    0x10(%ebp),%eax
  80299f:	8d 50 ff             	lea    -0x1(%eax),%edx
  8029a2:	89 55 10             	mov    %edx,0x10(%ebp)
  8029a5:	85 c0                	test   %eax,%eax
  8029a7:	75 dd                	jne    802986 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8029a9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8029ac:	c9                   	leave  
  8029ad:	c3                   	ret    

008029ae <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8029ae:	55                   	push   %ebp
  8029af:	89 e5                	mov    %esp,%ebp
  8029b1:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8029b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029b7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8029ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8029bd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8029c0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029c3:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8029c6:	73 50                	jae    802a18 <memmove+0x6a>
  8029c8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8029cb:	8b 45 10             	mov    0x10(%ebp),%eax
  8029ce:	01 d0                	add    %edx,%eax
  8029d0:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8029d3:	76 43                	jbe    802a18 <memmove+0x6a>
		s += n;
  8029d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8029d8:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8029db:	8b 45 10             	mov    0x10(%ebp),%eax
  8029de:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8029e1:	eb 10                	jmp    8029f3 <memmove+0x45>
			*--d = *--s;
  8029e3:	ff 4d f8             	decl   -0x8(%ebp)
  8029e6:	ff 4d fc             	decl   -0x4(%ebp)
  8029e9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029ec:	8a 10                	mov    (%eax),%dl
  8029ee:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029f1:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8029f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8029f6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8029f9:	89 55 10             	mov    %edx,0x10(%ebp)
  8029fc:	85 c0                	test   %eax,%eax
  8029fe:	75 e3                	jne    8029e3 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802a00:	eb 23                	jmp    802a25 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802a02:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a05:	8d 50 01             	lea    0x1(%eax),%edx
  802a08:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802a0b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802a0e:	8d 4a 01             	lea    0x1(%edx),%ecx
  802a11:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802a14:	8a 12                	mov    (%edx),%dl
  802a16:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802a18:	8b 45 10             	mov    0x10(%ebp),%eax
  802a1b:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a1e:	89 55 10             	mov    %edx,0x10(%ebp)
  802a21:	85 c0                	test   %eax,%eax
  802a23:	75 dd                	jne    802a02 <memmove+0x54>
			*d++ = *s++;

	return dst;
  802a25:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802a28:	c9                   	leave  
  802a29:	c3                   	ret    

00802a2a <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802a2a:	55                   	push   %ebp
  802a2b:	89 e5                	mov    %esp,%ebp
  802a2d:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802a30:	8b 45 08             	mov    0x8(%ebp),%eax
  802a33:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802a36:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a39:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802a3c:	eb 2a                	jmp    802a68 <memcmp+0x3e>
		if (*s1 != *s2)
  802a3e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a41:	8a 10                	mov    (%eax),%dl
  802a43:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a46:	8a 00                	mov    (%eax),%al
  802a48:	38 c2                	cmp    %al,%dl
  802a4a:	74 16                	je     802a62 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802a4c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a4f:	8a 00                	mov    (%eax),%al
  802a51:	0f b6 d0             	movzbl %al,%edx
  802a54:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a57:	8a 00                	mov    (%eax),%al
  802a59:	0f b6 c0             	movzbl %al,%eax
  802a5c:	29 c2                	sub    %eax,%edx
  802a5e:	89 d0                	mov    %edx,%eax
  802a60:	eb 18                	jmp    802a7a <memcmp+0x50>
		s1++, s2++;
  802a62:	ff 45 fc             	incl   -0x4(%ebp)
  802a65:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802a68:	8b 45 10             	mov    0x10(%ebp),%eax
  802a6b:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a6e:	89 55 10             	mov    %edx,0x10(%ebp)
  802a71:	85 c0                	test   %eax,%eax
  802a73:	75 c9                	jne    802a3e <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802a75:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802a7a:	c9                   	leave  
  802a7b:	c3                   	ret    

00802a7c <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802a7c:	55                   	push   %ebp
  802a7d:	89 e5                	mov    %esp,%ebp
  802a7f:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802a82:	8b 55 08             	mov    0x8(%ebp),%edx
  802a85:	8b 45 10             	mov    0x10(%ebp),%eax
  802a88:	01 d0                	add    %edx,%eax
  802a8a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802a8d:	eb 15                	jmp    802aa4 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802a8f:	8b 45 08             	mov    0x8(%ebp),%eax
  802a92:	8a 00                	mov    (%eax),%al
  802a94:	0f b6 d0             	movzbl %al,%edx
  802a97:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a9a:	0f b6 c0             	movzbl %al,%eax
  802a9d:	39 c2                	cmp    %eax,%edx
  802a9f:	74 0d                	je     802aae <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802aa1:	ff 45 08             	incl   0x8(%ebp)
  802aa4:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa7:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802aaa:	72 e3                	jb     802a8f <memfind+0x13>
  802aac:	eb 01                	jmp    802aaf <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802aae:	90                   	nop
	return (void *) s;
  802aaf:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802ab2:	c9                   	leave  
  802ab3:	c3                   	ret    

00802ab4 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802ab4:	55                   	push   %ebp
  802ab5:	89 e5                	mov    %esp,%ebp
  802ab7:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802aba:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802ac1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802ac8:	eb 03                	jmp    802acd <strtol+0x19>
		s++;
  802aca:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802acd:	8b 45 08             	mov    0x8(%ebp),%eax
  802ad0:	8a 00                	mov    (%eax),%al
  802ad2:	3c 20                	cmp    $0x20,%al
  802ad4:	74 f4                	je     802aca <strtol+0x16>
  802ad6:	8b 45 08             	mov    0x8(%ebp),%eax
  802ad9:	8a 00                	mov    (%eax),%al
  802adb:	3c 09                	cmp    $0x9,%al
  802add:	74 eb                	je     802aca <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802adf:	8b 45 08             	mov    0x8(%ebp),%eax
  802ae2:	8a 00                	mov    (%eax),%al
  802ae4:	3c 2b                	cmp    $0x2b,%al
  802ae6:	75 05                	jne    802aed <strtol+0x39>
		s++;
  802ae8:	ff 45 08             	incl   0x8(%ebp)
  802aeb:	eb 13                	jmp    802b00 <strtol+0x4c>
	else if (*s == '-')
  802aed:	8b 45 08             	mov    0x8(%ebp),%eax
  802af0:	8a 00                	mov    (%eax),%al
  802af2:	3c 2d                	cmp    $0x2d,%al
  802af4:	75 0a                	jne    802b00 <strtol+0x4c>
		s++, neg = 1;
  802af6:	ff 45 08             	incl   0x8(%ebp)
  802af9:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802b00:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b04:	74 06                	je     802b0c <strtol+0x58>
  802b06:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802b0a:	75 20                	jne    802b2c <strtol+0x78>
  802b0c:	8b 45 08             	mov    0x8(%ebp),%eax
  802b0f:	8a 00                	mov    (%eax),%al
  802b11:	3c 30                	cmp    $0x30,%al
  802b13:	75 17                	jne    802b2c <strtol+0x78>
  802b15:	8b 45 08             	mov    0x8(%ebp),%eax
  802b18:	40                   	inc    %eax
  802b19:	8a 00                	mov    (%eax),%al
  802b1b:	3c 78                	cmp    $0x78,%al
  802b1d:	75 0d                	jne    802b2c <strtol+0x78>
		s += 2, base = 16;
  802b1f:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802b23:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802b2a:	eb 28                	jmp    802b54 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802b2c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b30:	75 15                	jne    802b47 <strtol+0x93>
  802b32:	8b 45 08             	mov    0x8(%ebp),%eax
  802b35:	8a 00                	mov    (%eax),%al
  802b37:	3c 30                	cmp    $0x30,%al
  802b39:	75 0c                	jne    802b47 <strtol+0x93>
		s++, base = 8;
  802b3b:	ff 45 08             	incl   0x8(%ebp)
  802b3e:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802b45:	eb 0d                	jmp    802b54 <strtol+0xa0>
	else if (base == 0)
  802b47:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b4b:	75 07                	jne    802b54 <strtol+0xa0>
		base = 10;
  802b4d:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802b54:	8b 45 08             	mov    0x8(%ebp),%eax
  802b57:	8a 00                	mov    (%eax),%al
  802b59:	3c 2f                	cmp    $0x2f,%al
  802b5b:	7e 19                	jle    802b76 <strtol+0xc2>
  802b5d:	8b 45 08             	mov    0x8(%ebp),%eax
  802b60:	8a 00                	mov    (%eax),%al
  802b62:	3c 39                	cmp    $0x39,%al
  802b64:	7f 10                	jg     802b76 <strtol+0xc2>
			dig = *s - '0';
  802b66:	8b 45 08             	mov    0x8(%ebp),%eax
  802b69:	8a 00                	mov    (%eax),%al
  802b6b:	0f be c0             	movsbl %al,%eax
  802b6e:	83 e8 30             	sub    $0x30,%eax
  802b71:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802b74:	eb 42                	jmp    802bb8 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802b76:	8b 45 08             	mov    0x8(%ebp),%eax
  802b79:	8a 00                	mov    (%eax),%al
  802b7b:	3c 60                	cmp    $0x60,%al
  802b7d:	7e 19                	jle    802b98 <strtol+0xe4>
  802b7f:	8b 45 08             	mov    0x8(%ebp),%eax
  802b82:	8a 00                	mov    (%eax),%al
  802b84:	3c 7a                	cmp    $0x7a,%al
  802b86:	7f 10                	jg     802b98 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802b88:	8b 45 08             	mov    0x8(%ebp),%eax
  802b8b:	8a 00                	mov    (%eax),%al
  802b8d:	0f be c0             	movsbl %al,%eax
  802b90:	83 e8 57             	sub    $0x57,%eax
  802b93:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802b96:	eb 20                	jmp    802bb8 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802b98:	8b 45 08             	mov    0x8(%ebp),%eax
  802b9b:	8a 00                	mov    (%eax),%al
  802b9d:	3c 40                	cmp    $0x40,%al
  802b9f:	7e 39                	jle    802bda <strtol+0x126>
  802ba1:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba4:	8a 00                	mov    (%eax),%al
  802ba6:	3c 5a                	cmp    $0x5a,%al
  802ba8:	7f 30                	jg     802bda <strtol+0x126>
			dig = *s - 'A' + 10;
  802baa:	8b 45 08             	mov    0x8(%ebp),%eax
  802bad:	8a 00                	mov    (%eax),%al
  802baf:	0f be c0             	movsbl %al,%eax
  802bb2:	83 e8 37             	sub    $0x37,%eax
  802bb5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802bb8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bbb:	3b 45 10             	cmp    0x10(%ebp),%eax
  802bbe:	7d 19                	jge    802bd9 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802bc0:	ff 45 08             	incl   0x8(%ebp)
  802bc3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bc6:	0f af 45 10          	imul   0x10(%ebp),%eax
  802bca:	89 c2                	mov    %eax,%edx
  802bcc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bcf:	01 d0                	add    %edx,%eax
  802bd1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802bd4:	e9 7b ff ff ff       	jmp    802b54 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802bd9:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802bda:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802bde:	74 08                	je     802be8 <strtol+0x134>
		*endptr = (char *) s;
  802be0:	8b 45 0c             	mov    0xc(%ebp),%eax
  802be3:	8b 55 08             	mov    0x8(%ebp),%edx
  802be6:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802be8:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802bec:	74 07                	je     802bf5 <strtol+0x141>
  802bee:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bf1:	f7 d8                	neg    %eax
  802bf3:	eb 03                	jmp    802bf8 <strtol+0x144>
  802bf5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802bf8:	c9                   	leave  
  802bf9:	c3                   	ret    

00802bfa <ltostr>:

void
ltostr(long value, char *str)
{
  802bfa:	55                   	push   %ebp
  802bfb:	89 e5                	mov    %esp,%ebp
  802bfd:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802c00:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802c07:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802c0e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c12:	79 13                	jns    802c27 <ltostr+0x2d>
	{
		neg = 1;
  802c14:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802c1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c1e:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802c21:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802c24:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802c27:	8b 45 08             	mov    0x8(%ebp),%eax
  802c2a:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802c2f:	99                   	cltd   
  802c30:	f7 f9                	idiv   %ecx
  802c32:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802c35:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c38:	8d 50 01             	lea    0x1(%eax),%edx
  802c3b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802c3e:	89 c2                	mov    %eax,%edx
  802c40:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c43:	01 d0                	add    %edx,%eax
  802c45:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c48:	83 c2 30             	add    $0x30,%edx
  802c4b:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802c4d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802c50:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802c55:	f7 e9                	imul   %ecx
  802c57:	c1 fa 02             	sar    $0x2,%edx
  802c5a:	89 c8                	mov    %ecx,%eax
  802c5c:	c1 f8 1f             	sar    $0x1f,%eax
  802c5f:	29 c2                	sub    %eax,%edx
  802c61:	89 d0                	mov    %edx,%eax
  802c63:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802c66:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c6a:	75 bb                	jne    802c27 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802c6c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802c73:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c76:	48                   	dec    %eax
  802c77:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802c7a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802c7e:	74 3d                	je     802cbd <ltostr+0xc3>
		start = 1 ;
  802c80:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802c87:	eb 34                	jmp    802cbd <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802c89:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c8f:	01 d0                	add    %edx,%eax
  802c91:	8a 00                	mov    (%eax),%al
  802c93:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802c96:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c99:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c9c:	01 c2                	add    %eax,%edx
  802c9e:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802ca1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ca4:	01 c8                	add    %ecx,%eax
  802ca6:	8a 00                	mov    (%eax),%al
  802ca8:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802caa:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802cad:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cb0:	01 c2                	add    %eax,%edx
  802cb2:	8a 45 eb             	mov    -0x15(%ebp),%al
  802cb5:	88 02                	mov    %al,(%edx)
		start++ ;
  802cb7:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802cba:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802cbd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cc0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802cc3:	7c c4                	jl     802c89 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802cc5:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802cc8:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ccb:	01 d0                	add    %edx,%eax
  802ccd:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802cd0:	90                   	nop
  802cd1:	c9                   	leave  
  802cd2:	c3                   	ret    

00802cd3 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802cd3:	55                   	push   %ebp
  802cd4:	89 e5                	mov    %esp,%ebp
  802cd6:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802cd9:	ff 75 08             	pushl  0x8(%ebp)
  802cdc:	e8 c4 f9 ff ff       	call   8026a5 <strlen>
  802ce1:	83 c4 04             	add    $0x4,%esp
  802ce4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802ce7:	ff 75 0c             	pushl  0xc(%ebp)
  802cea:	e8 b6 f9 ff ff       	call   8026a5 <strlen>
  802cef:	83 c4 04             	add    $0x4,%esp
  802cf2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802cf5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802cfc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802d03:	eb 17                	jmp    802d1c <strcconcat+0x49>
		final[s] = str1[s] ;
  802d05:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d08:	8b 45 10             	mov    0x10(%ebp),%eax
  802d0b:	01 c2                	add    %eax,%edx
  802d0d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802d10:	8b 45 08             	mov    0x8(%ebp),%eax
  802d13:	01 c8                	add    %ecx,%eax
  802d15:	8a 00                	mov    (%eax),%al
  802d17:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802d19:	ff 45 fc             	incl   -0x4(%ebp)
  802d1c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d1f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d22:	7c e1                	jl     802d05 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802d24:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802d2b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802d32:	eb 1f                	jmp    802d53 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802d34:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d37:	8d 50 01             	lea    0x1(%eax),%edx
  802d3a:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802d3d:	89 c2                	mov    %eax,%edx
  802d3f:	8b 45 10             	mov    0x10(%ebp),%eax
  802d42:	01 c2                	add    %eax,%edx
  802d44:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802d47:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d4a:	01 c8                	add    %ecx,%eax
  802d4c:	8a 00                	mov    (%eax),%al
  802d4e:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802d50:	ff 45 f8             	incl   -0x8(%ebp)
  802d53:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d56:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802d59:	7c d9                	jl     802d34 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802d5b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d5e:	8b 45 10             	mov    0x10(%ebp),%eax
  802d61:	01 d0                	add    %edx,%eax
  802d63:	c6 00 00             	movb   $0x0,(%eax)
}
  802d66:	90                   	nop
  802d67:	c9                   	leave  
  802d68:	c3                   	ret    

00802d69 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802d69:	55                   	push   %ebp
  802d6a:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802d6c:	8b 45 14             	mov    0x14(%ebp),%eax
  802d6f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802d75:	8b 45 14             	mov    0x14(%ebp),%eax
  802d78:	8b 00                	mov    (%eax),%eax
  802d7a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802d81:	8b 45 10             	mov    0x10(%ebp),%eax
  802d84:	01 d0                	add    %edx,%eax
  802d86:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802d8c:	eb 0c                	jmp    802d9a <strsplit+0x31>
			*string++ = 0;
  802d8e:	8b 45 08             	mov    0x8(%ebp),%eax
  802d91:	8d 50 01             	lea    0x1(%eax),%edx
  802d94:	89 55 08             	mov    %edx,0x8(%ebp)
  802d97:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802d9a:	8b 45 08             	mov    0x8(%ebp),%eax
  802d9d:	8a 00                	mov    (%eax),%al
  802d9f:	84 c0                	test   %al,%al
  802da1:	74 18                	je     802dbb <strsplit+0x52>
  802da3:	8b 45 08             	mov    0x8(%ebp),%eax
  802da6:	8a 00                	mov    (%eax),%al
  802da8:	0f be c0             	movsbl %al,%eax
  802dab:	50                   	push   %eax
  802dac:	ff 75 0c             	pushl  0xc(%ebp)
  802daf:	e8 83 fa ff ff       	call   802837 <strchr>
  802db4:	83 c4 08             	add    $0x8,%esp
  802db7:	85 c0                	test   %eax,%eax
  802db9:	75 d3                	jne    802d8e <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802dbb:	8b 45 08             	mov    0x8(%ebp),%eax
  802dbe:	8a 00                	mov    (%eax),%al
  802dc0:	84 c0                	test   %al,%al
  802dc2:	74 5a                	je     802e1e <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802dc4:	8b 45 14             	mov    0x14(%ebp),%eax
  802dc7:	8b 00                	mov    (%eax),%eax
  802dc9:	83 f8 0f             	cmp    $0xf,%eax
  802dcc:	75 07                	jne    802dd5 <strsplit+0x6c>
		{
			return 0;
  802dce:	b8 00 00 00 00       	mov    $0x0,%eax
  802dd3:	eb 66                	jmp    802e3b <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802dd5:	8b 45 14             	mov    0x14(%ebp),%eax
  802dd8:	8b 00                	mov    (%eax),%eax
  802dda:	8d 48 01             	lea    0x1(%eax),%ecx
  802ddd:	8b 55 14             	mov    0x14(%ebp),%edx
  802de0:	89 0a                	mov    %ecx,(%edx)
  802de2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802de9:	8b 45 10             	mov    0x10(%ebp),%eax
  802dec:	01 c2                	add    %eax,%edx
  802dee:	8b 45 08             	mov    0x8(%ebp),%eax
  802df1:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802df3:	eb 03                	jmp    802df8 <strsplit+0x8f>
			string++;
  802df5:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802df8:	8b 45 08             	mov    0x8(%ebp),%eax
  802dfb:	8a 00                	mov    (%eax),%al
  802dfd:	84 c0                	test   %al,%al
  802dff:	74 8b                	je     802d8c <strsplit+0x23>
  802e01:	8b 45 08             	mov    0x8(%ebp),%eax
  802e04:	8a 00                	mov    (%eax),%al
  802e06:	0f be c0             	movsbl %al,%eax
  802e09:	50                   	push   %eax
  802e0a:	ff 75 0c             	pushl  0xc(%ebp)
  802e0d:	e8 25 fa ff ff       	call   802837 <strchr>
  802e12:	83 c4 08             	add    $0x8,%esp
  802e15:	85 c0                	test   %eax,%eax
  802e17:	74 dc                	je     802df5 <strsplit+0x8c>
			string++;
	}
  802e19:	e9 6e ff ff ff       	jmp    802d8c <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802e1e:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802e1f:	8b 45 14             	mov    0x14(%ebp),%eax
  802e22:	8b 00                	mov    (%eax),%eax
  802e24:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802e2b:	8b 45 10             	mov    0x10(%ebp),%eax
  802e2e:	01 d0                	add    %edx,%eax
  802e30:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802e36:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802e3b:	c9                   	leave  
  802e3c:	c3                   	ret    

00802e3d <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802e3d:	55                   	push   %ebp
  802e3e:	89 e5                	mov    %esp,%ebp
  802e40:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802e43:	8b 45 08             	mov    0x8(%ebp),%eax
  802e46:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802e49:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802e50:	eb 4a                	jmp    802e9c <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802e52:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e55:	8b 45 08             	mov    0x8(%ebp),%eax
  802e58:	01 c2                	add    %eax,%edx
  802e5a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802e5d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e60:	01 c8                	add    %ecx,%eax
  802e62:	8a 00                	mov    (%eax),%al
  802e64:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802e66:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e69:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e6c:	01 d0                	add    %edx,%eax
  802e6e:	8a 00                	mov    (%eax),%al
  802e70:	3c 40                	cmp    $0x40,%al
  802e72:	7e 25                	jle    802e99 <str2lower+0x5c>
  802e74:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e77:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e7a:	01 d0                	add    %edx,%eax
  802e7c:	8a 00                	mov    (%eax),%al
  802e7e:	3c 5a                	cmp    $0x5a,%al
  802e80:	7f 17                	jg     802e99 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802e82:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e85:	8b 45 08             	mov    0x8(%ebp),%eax
  802e88:	01 d0                	add    %edx,%eax
  802e8a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802e8d:	8b 55 08             	mov    0x8(%ebp),%edx
  802e90:	01 ca                	add    %ecx,%edx
  802e92:	8a 12                	mov    (%edx),%dl
  802e94:	83 c2 20             	add    $0x20,%edx
  802e97:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802e99:	ff 45 fc             	incl   -0x4(%ebp)
  802e9c:	ff 75 0c             	pushl  0xc(%ebp)
  802e9f:	e8 01 f8 ff ff       	call   8026a5 <strlen>
  802ea4:	83 c4 04             	add    $0x4,%esp
  802ea7:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802eaa:	7f a6                	jg     802e52 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802eac:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802eaf:	c9                   	leave  
  802eb0:	c3                   	ret    

00802eb1 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802eb1:	55                   	push   %ebp
  802eb2:	89 e5                	mov    %esp,%ebp
  802eb4:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802eb7:	a1 08 60 80 00       	mov    0x806008,%eax
  802ebc:	85 c0                	test   %eax,%eax
  802ebe:	74 2d                	je     802eed <uheap_init+0x3c>
	{
		buddy_init();
  802ec0:	e8 bc 11 00 00       	call   804081 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802ec5:	e8 66 10 00 00       	call   803f30 <sys_get_uheap_strategy>
  802eca:	a3 4c 62 a4 00       	mov    %eax,0xa4624c
		uheapPageAllocStart = USER_HEAP_START;
  802ecf:	c7 05 20 63 a4 00 00 	movl   $0x80000000,0xa46320
  802ed6:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802ed9:	c7 05 54 62 a4 00 00 	movl   $0x80000000,0xa46254
  802ee0:	00 00 80 
		__firstTimeFlag = 0;
  802ee3:	c7 05 08 60 80 00 00 	movl   $0x0,0x806008
  802eea:	00 00 00 
	}
}
  802eed:	90                   	nop
  802eee:	c9                   	leave  
  802eef:	c3                   	ret    

00802ef0 <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  802ef0:	55                   	push   %ebp
  802ef1:	89 e5                	mov    %esp,%ebp
  802ef3:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  802ef6:	83 ec 0c             	sub    $0xc,%esp
  802ef9:	68 00 10 00 00       	push   $0x1000
  802efe:	e8 67 00 00 00       	call   802f6a <malloc>
  802f03:	83 c4 10             	add    $0x10,%esp
  802f06:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  802f09:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802f0d:	75 07                	jne    802f16 <create_buddy_space+0x26>
  802f0f:	b8 00 00 00 00       	mov    $0x0,%eax
  802f14:	eb 1f                	jmp    802f35 <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  802f16:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f19:	05 00 00 00 80       	add    $0x80000000,%eax
  802f1e:	c1 e8 0c             	shr    $0xc,%eax
  802f21:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  802f24:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f27:	c7 04 85 40 62 9c 00 	movl   $0x3,0x9c6240(,%eax,4)
  802f2e:	03 00 00 00 
	return va;
  802f32:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802f35:	c9                   	leave  
  802f36:	c3                   	ret    

00802f37 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  802f37:	55                   	push   %ebp
  802f38:	89 e5                	mov    %esp,%ebp
  802f3a:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  802f3d:	8b 45 08             	mov    0x8(%ebp),%eax
  802f40:	05 00 00 00 80       	add    $0x80000000,%eax
  802f45:	c1 e8 0c             	shr    $0xc,%eax
  802f48:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  802f4b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f4e:	c7 04 85 40 62 9c 00 	movl   $0x1,0x9c6240(,%eax,4)
  802f55:	01 00 00 00 
	free(va);
  802f59:	83 ec 0c             	sub    $0xc,%esp
  802f5c:	ff 75 08             	pushl  0x8(%ebp)
  802f5f:	e8 c2 01 00 00       	call   803126 <free>
  802f64:	83 c4 10             	add    $0x10,%esp

}
  802f67:	90                   	nop
  802f68:	c9                   	leave  
  802f69:	c3                   	ret    

00802f6a <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  802f6a:	55                   	push   %ebp
  802f6b:	89 e5                	mov    %esp,%ebp
  802f6d:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802f70:	e8 3c ff ff ff       	call   802eb1 <uheap_init>
	if (size == 0) return NULL ;
  802f75:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802f79:	75 0a                	jne    802f85 <malloc+0x1b>
  802f7b:	b8 00 00 00 00       	mov    $0x0,%eax
  802f80:	e9 9f 01 00 00       	jmp    803124 <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  802f85:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  802f8c:	77 13                	ja     802fa1 <malloc+0x37>
  802f8e:	83 ec 0c             	sub    $0xc,%esp
  802f91:	ff 75 08             	pushl  0x8(%ebp)
  802f94:	e8 a3 11 00 00       	call   80413c <alloc_block>
  802f99:	83 c4 10             	add    $0x10,%esp
  802f9c:	e9 83 01 00 00       	jmp    803124 <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  802fa1:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  802fa8:	8b 55 08             	mov    0x8(%ebp),%edx
  802fab:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fae:	01 d0                	add    %edx,%eax
  802fb0:	48                   	dec    %eax
  802fb1:	89 45 e0             	mov    %eax,-0x20(%ebp)
  802fb4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fb7:	ba 00 00 00 00       	mov    $0x0,%edx
  802fbc:	f7 75 e4             	divl   -0x1c(%ebp)
  802fbf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fc2:	29 d0                	sub    %edx,%eax
  802fc4:	c1 e8 0c             	shr    $0xc,%eax
  802fc7:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  802fca:	a1 54 62 a4 00       	mov    0xa46254,%eax
  802fcf:	05 00 00 00 80       	add    $0x80000000,%eax
  802fd4:	c1 e8 0c             	shr    $0xc,%eax
  802fd7:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  802fda:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  802fe1:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  802fe8:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  802fef:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  802ff6:	eb 64                	jmp    80305c <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  802ff8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ffb:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  803002:	83 f8 02             	cmp    $0x2,%eax
  803005:	75 48                	jne    80304f <malloc+0xe5>
			if (areaSize[i] ==needed) {
  803007:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80300a:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803011:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803014:	75 08                	jne    80301e <malloc+0xb4>
				start=i;
  803016:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803019:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  80301c:	eb 46                	jmp    803064 <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  80301e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803021:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803028:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80302b:	76 22                	jbe    80304f <malloc+0xe5>
  80302d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803030:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803037:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80303a:	76 13                	jbe    80304f <malloc+0xe5>
				worstIndex = i;
  80303c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80303f:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  803042:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803045:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  80304c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  80304f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803052:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803059:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  80305c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80305f:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  803062:	72 94                	jb     802ff8 <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  803064:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803068:	75 36                	jne    8030a0 <malloc+0x136>
  80306a:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  80306e:	74 30                	je     8030a0 <malloc+0x136>
		start = worstIndex;
  803070:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803073:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  803076:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803079:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80307c:	01 c2                	add    %eax,%edx
  80307e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803081:	2b 45 dc             	sub    -0x24(%ebp),%eax
  803084:	89 04 95 40 62 94 00 	mov    %eax,0x946240(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  80308b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80308e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803091:	01 d0                	add    %edx,%eax
  803093:	c7 04 85 40 62 9c 00 	movl   $0x2,0x9c6240(,%eax,4)
  80309a:	02 00 00 00 
  80309e:	eb 43                	jmp    8030e3 <malloc+0x179>

	else if (start ==NO_AREA){
  8030a0:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8030a4:	75 3d                	jne    8030e3 <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  8030a6:	a1 54 62 a4 00       	mov    0xa46254,%eax
  8030ab:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8030b0:	29 c2                	sub    %eax,%edx
  8030b2:	89 d0                	mov    %edx,%eax
  8030b4:	c1 e8 0c             	shr    $0xc,%eax
  8030b7:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  8030ba:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8030bd:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  8030c0:	76 07                	jbe    8030c9 <malloc+0x15f>
  8030c2:	b8 00 00 00 00       	mov    $0x0,%eax
  8030c7:	eb 5b                	jmp    803124 <malloc+0x1ba>

		start=usedPages;
  8030c9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030cc:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  8030cf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8030d2:	c1 e0 0c             	shl    $0xc,%eax
  8030d5:	89 c2                	mov    %eax,%edx
  8030d7:	a1 54 62 a4 00       	mov    0xa46254,%eax
  8030dc:	01 d0                	add    %edx,%eax
  8030de:	a3 54 62 a4 00       	mov    %eax,0xa46254

	areaSize[start]= needed;
  8030e3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030e6:	8b 55 dc             	mov    -0x24(%ebp),%edx
  8030e9:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)
	areaState[start]= AREA_USED;
  8030f0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030f3:	c7 04 85 40 62 9c 00 	movl   $0x1,0x9c6240(,%eax,4)
  8030fa:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  8030fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803101:	05 00 00 08 00       	add    $0x80000,%eax
  803106:	c1 e0 0c             	shl    $0xc,%eax
  803109:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  80310c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80310f:	c1 e0 0c             	shl    $0xc,%eax
  803112:	83 ec 08             	sub    $0x8,%esp
  803115:	50                   	push   %eax
  803116:	ff 75 d0             	pushl  -0x30(%ebp)
  803119:	e8 47 0f 00 00       	call   804065 <sys_allocate_user_mem>
  80311e:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  803121:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  803124:	c9                   	leave  
  803125:	c3                   	ret    

00803126 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  803126:	55                   	push   %ebp
  803127:	89 e5                	mov    %esp,%ebp
  803129:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  80312c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803130:	0f 84 ea 01 00 00    	je     803320 <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  803136:	8b 45 08             	mov    0x8(%ebp),%eax
  803139:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  80313c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80313f:	85 c0                	test   %eax,%eax
  803141:	79 0a                	jns    80314d <free+0x27>
  803143:	a1 54 62 a4 00       	mov    0xa46254,%eax
  803148:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  80314b:	72 17                	jb     803164 <free+0x3e>
  80314d:	83 ec 04             	sub    $0x4,%esp
  803150:	68 c8 5e 80 00       	push   $0x805ec8
  803155:	68 86 00 00 00       	push   $0x86
  80315a:	68 df 5e 80 00       	push   $0x805edf
  80315f:	e8 9a eb ff ff       	call   801cfe <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  803164:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803167:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80316a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80316d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803172:	05 00 00 00 80       	add    $0x80000000,%eax
  803177:	c1 e8 0c             	shr    $0xc,%eax
  80317a:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  80317d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803180:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  803187:	83 f8 03             	cmp    $0x3,%eax
  80318a:	75 13                	jne    80319f <free+0x79>
		free_block(virtual_address);
  80318c:	83 ec 0c             	sub    $0xc,%esp
  80318f:	ff 75 08             	pushl  0x8(%ebp)
  803192:	e8 0b 13 00 00       	call   8044a2 <free_block>
  803197:	83 c4 10             	add    $0x10,%esp
		return;}
  80319a:	e9 82 01 00 00       	jmp    803321 <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  80319f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031a2:	25 ff 0f 00 00       	and    $0xfff,%eax
  8031a7:	85 c0                	test   %eax,%eax
  8031a9:	75 0f                	jne    8031ba <free+0x94>
  8031ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031ae:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  8031b5:	83 f8 01             	cmp    $0x1,%eax
  8031b8:	74 17                	je     8031d1 <free+0xab>
  8031ba:	83 ec 04             	sub    $0x4,%esp
  8031bd:	68 c8 5e 80 00       	push   $0x805ec8
  8031c2:	68 8e 00 00 00       	push   $0x8e
  8031c7:	68 df 5e 80 00       	push   $0x805edf
  8031cc:	e8 2d eb ff ff       	call   801cfe <_panic>

	uint32 n =areaSize[index];
  8031d1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031d4:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  8031db:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  8031de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031e1:	c1 e0 0c             	shl    $0xc,%eax
  8031e4:	83 ec 08             	sub    $0x8,%esp
  8031e7:	50                   	push   %eax
  8031e8:	ff 75 e4             	pushl  -0x1c(%ebp)
  8031eb:	e8 59 0e 00 00       	call   804049 <sys_free_user_mem>
  8031f0:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  8031f3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031f6:	c7 04 85 40 62 9c 00 	movl   $0x2,0x9c6240(,%eax,4)
  8031fd:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  803201:	a1 54 62 a4 00       	mov    0xa46254,%eax
  803206:	05 00 00 00 80       	add    $0x80000000,%eax
  80320b:	c1 e8 0c             	shr    $0xc,%eax
  80320e:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  803211:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803214:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803217:	01 d0                	add    %edx,%eax
  803219:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  80321c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80321f:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803222:	73 45                	jae    803269 <free+0x143>
  803224:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803227:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  80322e:	83 f8 02             	cmp    $0x2,%eax
  803231:	75 36                	jne    803269 <free+0x143>
		n +=areaSize[next];
  803233:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803236:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  80323d:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  803240:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803243:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  80324a:	00 00 00 00 
		areaState[next] =AREA_NONE;
  80324e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803251:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  803258:	00 00 00 00 
		areaSize[index] =n;}
  80325c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80325f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803262:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)

	uint32 prev =NO_AREA;
  803269:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  803270:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  803277:	eb 13                	jmp    80328c <free+0x166>
		prev =i;
  803279:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80327c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  80327f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803282:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803289:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  80328c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80328f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803292:	72 e5                	jb     803279 <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  803294:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  803298:	74 4b                	je     8032e5 <free+0x1bf>
  80329a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80329d:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  8032a4:	83 f8 02             	cmp    $0x2,%eax
  8032a7:	75 3c                	jne    8032e5 <free+0x1bf>
		n +=areaSize[prev];
  8032a9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032ac:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  8032b3:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  8032b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032b9:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  8032c0:	00 00 00 00 
		areaState[index] =AREA_NONE;
  8032c4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032c7:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  8032ce:	00 00 00 00 
		areaSize[prev] =n;
  8032d2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032d5:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8032d8:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)
		index = prev;}
  8032df:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032e2:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  8032e5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8032e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032eb:	01 d0                	add    %edx,%eax
  8032ed:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8032f0:	75 2f                	jne    803321 <free+0x1fb>
		areaSize[index] =0;
  8032f2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032f5:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  8032fc:	00 00 00 00 
		areaState[index] =AREA_NONE;
  803300:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803303:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  80330a:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  80330e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803311:	05 00 00 08 00       	add    $0x80000,%eax
  803316:	c1 e0 0c             	shl    $0xc,%eax
  803319:	a3 54 62 a4 00       	mov    %eax,0xa46254
  80331e:	eb 01                	jmp    803321 <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  803320:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  803321:	c9                   	leave  
  803322:	c3                   	ret    

00803323 <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  803323:	55                   	push   %ebp
  803324:	89 e5                	mov    %esp,%ebp
  803326:	83 ec 58             	sub    $0x58,%esp
  803329:	8b 45 10             	mov    0x10(%ebp),%eax
  80332c:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80332f:	e8 7d fb ff ff       	call   802eb1 <uheap_init>
	if (size == 0) return NULL ;
  803334:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803338:	75 0a                	jne    803344 <smalloc+0x21>
  80333a:	b8 00 00 00 00       	mov    $0x0,%eax
  80333f:	e9 e4 02 00 00       	jmp    803628 <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  803344:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803348:	75 0a                	jne    803354 <smalloc+0x31>
  80334a:	b8 00 00 00 00       	mov    $0x0,%eax
  80334f:	e9 d4 02 00 00       	jmp    803628 <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  803354:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  80335b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80335e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803361:	01 d0                	add    %edx,%eax
  803363:	48                   	dec    %eax
  803364:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  803367:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80336a:	ba 00 00 00 00       	mov    $0x0,%edx
  80336f:	f7 75 d8             	divl   -0x28(%ebp)
  803372:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803375:	29 d0                	sub    %edx,%eax
  803377:	c1 e8 0c             	shr    $0xc,%eax
  80337a:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  80337d:	a1 54 62 a4 00       	mov    0xa46254,%eax
  803382:	05 00 00 00 80       	add    $0x80000000,%eax
  803387:	c1 e8 0c             	shr    $0xc,%eax
  80338a:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  80338d:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  803394:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  80339b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  8033a2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  8033a9:	eb 64                	jmp    80340f <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  8033ab:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033ae:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  8033b5:	83 f8 02             	cmp    $0x2,%eax
  8033b8:	75 48                	jne    803402 <smalloc+0xdf>
		if (areaSize[i] == need){
  8033ba:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033bd:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  8033c4:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8033c7:	75 08                	jne    8033d1 <smalloc+0xae>
		 bgin = i;
  8033c9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033cc:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  8033cf:	eb 46                	jmp    803417 <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  8033d1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033d4:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  8033db:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8033de:	76 22                	jbe    803402 <smalloc+0xdf>
  8033e0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033e3:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  8033ea:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8033ed:	76 13                	jbe    803402 <smalloc+0xdf>
				gindex=i;
  8033ef:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033f2:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  8033f5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033f8:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  8033ff:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  803402:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803405:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  80340c:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  80340f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803412:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803415:	72 94                	jb     8033ab <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  803417:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80341b:	75 36                	jne    803453 <smalloc+0x130>
  80341d:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  803421:	74 30                	je     803453 <smalloc+0x130>
		bgin = gindex;
  803423:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803426:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  803429:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80342c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80342f:	01 c2                	add    %eax,%edx
  803431:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803434:	2b 45 d0             	sub    -0x30(%ebp),%eax
  803437:	89 04 95 40 62 94 00 	mov    %eax,0x946240(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  80343e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803441:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803444:	01 d0                	add    %edx,%eax
  803446:	c7 04 85 40 62 9c 00 	movl   $0x2,0x9c6240(,%eax,4)
  80344d:	02 00 00 00 
  803451:	eb 46                	jmp    803499 <smalloc+0x176>
	else if (bgin==NO_AREA) {
  803453:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803457:	75 40                	jne    803499 <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  803459:	a1 54 62 a4 00       	mov    0xa46254,%eax
  80345e:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  803463:	29 c2                	sub    %eax,%edx
  803465:	89 d0                	mov    %edx,%eax
  803467:	c1 e8 0c             	shr    $0xc,%eax
  80346a:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  80346d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803470:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  803473:	76 0a                	jbe    80347f <smalloc+0x15c>
  803475:	b8 00 00 00 00       	mov    $0x0,%eax
  80347a:	e9 a9 01 00 00       	jmp    803628 <smalloc+0x305>
	bgin = uPag;
  80347f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803482:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  803485:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803488:	c1 e0 0c             	shl    $0xc,%eax
  80348b:	89 c2                	mov    %eax,%edx
  80348d:	a1 54 62 a4 00       	mov    0xa46254,%eax
  803492:	01 d0                	add    %edx,%eax
  803494:	a3 54 62 a4 00       	mov    %eax,0xa46254
}
	areaSize[bgin]=need;
  803499:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80349c:	8b 55 d0             	mov    -0x30(%ebp),%edx
  80349f:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)
	areaState[bgin]=AREA_USED;
  8034a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034a9:	c7 04 85 40 62 9c 00 	movl   $0x1,0x9c6240(,%eax,4)
  8034b0:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  8034b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034b7:	05 00 00 08 00       	add    $0x80000,%eax
  8034bc:	c1 e0 0c             	shl    $0xc,%eax
  8034bf:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  8034c2:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8034c5:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  8034c9:	52                   	push   %edx
  8034ca:	50                   	push   %eax
  8034cb:	ff 75 0c             	pushl  0xc(%ebp)
  8034ce:	ff 75 08             	pushl  0x8(%ebp)
  8034d1:	e8 2f 08 00 00       	call   803d05 <sys_create_shared_object>
  8034d6:	83 c4 10             	add    $0x10,%esp
  8034d9:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  8034dc:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8034e0:	0f 89 3f 01 00 00    	jns    803625 <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  8034e6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034e9:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  8034f0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  8034f3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034f6:	c7 04 85 40 62 9c 00 	movl   $0x2,0x9c6240(,%eax,4)
  8034fd:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  803501:	a1 54 62 a4 00       	mov    0xa46254,%eax
  803506:	05 00 00 00 80       	add    $0x80000000,%eax
  80350b:	c1 e8 0c             	shr    $0xc,%eax
  80350e:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  803511:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803514:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803517:	01 d0                	add    %edx,%eax
  803519:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  80351c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80351f:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803522:	73 45                	jae    803569 <smalloc+0x246>
  803524:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803527:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  80352e:	83 f8 02             	cmp    $0x2,%eax
  803531:	75 36                	jne    803569 <smalloc+0x246>
				n +=areaSize[next];
  803533:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803536:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  80353d:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  803540:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803543:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  80354a:	00 00 00 00 
				areaState[next] = AREA_NONE;
  80354e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803551:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  803558:	00 00 00 00 
                areaSize[bgin] = n; }
  80355c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80355f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803562:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)
			    uint32 pre = NO_AREA;
  803569:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  803570:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  803577:	eb 13                	jmp    80358c <smalloc+0x269>
				pre = scann;
  803579:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80357c:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  80357f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803582:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803589:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  80358c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80358f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803592:	72 e5                	jb     803579 <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  803594:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  803598:	74 4b                	je     8035e5 <smalloc+0x2c2>
  80359a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80359d:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  8035a4:	83 f8 02             	cmp    $0x2,%eax
  8035a7:	75 3c                	jne    8035e5 <smalloc+0x2c2>
				n+=areaSize[pre];
  8035a9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035ac:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  8035b3:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  8035b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035b9:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  8035c0:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  8035c4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035c7:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  8035ce:	00 00 00 00 
				areaSize[pre] = n;
  8035d2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035d5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8035d8:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)
				bgin = pre;
  8035df:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035e2:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  8035e5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8035e8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8035eb:	01 d0                	add    %edx,%eax
  8035ed:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8035f0:	75 2c                	jne    80361e <smalloc+0x2fb>
				areaSize[bgin]= 0;
  8035f2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035f5:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  8035fc:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  803600:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803603:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  80360a:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  80360e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803611:	05 00 00 08 00       	add    $0x80000,%eax
  803616:	c1 e0 0c             	shl    $0xc,%eax
  803619:	a3 54 62 a4 00       	mov    %eax,0xa46254
			return NULL; }
  80361e:	b8 00 00 00 00       	mov    $0x0,%eax
  803623:	eb 03                	jmp    803628 <smalloc+0x305>
	return (void*)address;
  803625:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  803628:	c9                   	leave  
  803629:	c3                   	ret    

0080362a <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  80362a:	55                   	push   %ebp
  80362b:	89 e5                	mov    %esp,%ebp
  80362d:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803630:	e8 7c f8 ff ff       	call   802eb1 <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  803635:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803639:	75 0a                	jne    803645 <sget+0x1b>
  80363b:	b8 00 00 00 00       	mov    $0x0,%eax
  803640:	e9 08 03 00 00       	jmp    80394d <sget+0x323>
	int size = 0;
  803645:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  80364c:	8b 45 08             	mov    0x8(%ebp),%eax
  80364f:	83 ec 04             	sub    $0x4,%esp
  803652:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  803655:	52                   	push   %edx
  803656:	ff 75 0c             	pushl  0xc(%ebp)
  803659:	50                   	push   %eax
  80365a:	e8 d0 06 00 00       	call   803d2f <sys_get_share_info>
  80365f:	83 c4 10             	add    $0x10,%esp
  803662:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  803665:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  803669:	78 07                	js     803672 <sget+0x48>
  80366b:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  80366e:	85 c0                	test   %eax,%eax
  803670:	7f 0a                	jg     80367c <sget+0x52>
  803672:	b8 00 00 00 00       	mov    $0x0,%eax
  803677:	e9 d1 02 00 00       	jmp    80394d <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  80367c:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  803683:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  803686:	89 c2                	mov    %eax,%edx
  803688:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80368b:	01 d0                	add    %edx,%eax
  80368d:	48                   	dec    %eax
  80368e:	89 45 d0             	mov    %eax,-0x30(%ebp)
  803691:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803694:	ba 00 00 00 00       	mov    $0x0,%edx
  803699:	f7 75 d4             	divl   -0x2c(%ebp)
  80369c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80369f:	29 d0                	sub    %edx,%eax
  8036a1:	c1 e8 0c             	shr    $0xc,%eax
  8036a4:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8036a7:	a1 54 62 a4 00       	mov    0xa46254,%eax
  8036ac:	05 00 00 00 80       	add    $0x80000000,%eax
  8036b1:	c1 e8 0c             	shr    $0xc,%eax
  8036b4:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  8036b7:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  8036be:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  8036c5:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  8036cc:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  8036d3:	eb 64                	jmp    803739 <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  8036d5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036d8:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  8036df:	83 f8 02             	cmp    $0x2,%eax
  8036e2:	75 48                	jne    80372c <sget+0x102>
		if (areaSize[i]==need) {
  8036e4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036e7:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  8036ee:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8036f1:	75 08                	jne    8036fb <sget+0xd1>
			bgin =i;
  8036f3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036f6:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  8036f9:	eb 46                	jmp    803741 <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  8036fb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036fe:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803705:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803708:	76 22                	jbe    80372c <sget+0x102>
  80370a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80370d:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803714:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803717:	76 13                	jbe    80372c <sget+0x102>
			gindex = i;
  803719:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80371c:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  80371f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803722:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803729:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  80372c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80372f:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803736:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  803739:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80373c:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80373f:	72 94                	jb     8036d5 <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  803741:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803745:	75 36                	jne    80377d <sget+0x153>
  803747:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  80374b:	74 30                	je     80377d <sget+0x153>
	 bgin = gindex;
  80374d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803750:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  803753:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803756:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803759:	01 c2                	add    %eax,%edx
  80375b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80375e:	2b 45 cc             	sub    -0x34(%ebp),%eax
  803761:	89 04 95 40 62 94 00 	mov    %eax,0x946240(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  803768:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80376b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80376e:	01 d0                	add    %edx,%eax
  803770:	c7 04 85 40 62 9c 00 	movl   $0x2,0x9c6240(,%eax,4)
  803777:	02 00 00 00 
  80377b:	eb 46                	jmp    8037c3 <sget+0x199>
  80377d:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803781:	75 40                	jne    8037c3 <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  803783:	a1 54 62 a4 00       	mov    0xa46254,%eax
  803788:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80378d:	29 c2                	sub    %eax,%edx
  80378f:	89 d0                	mov    %edx,%eax
  803791:	c1 e8 0c             	shr    $0xc,%eax
  803794:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  803797:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80379a:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  80379d:	76 0a                	jbe    8037a9 <sget+0x17f>
  80379f:	b8 00 00 00 00       	mov    $0x0,%eax
  8037a4:	e9 a4 01 00 00       	jmp    80394d <sget+0x323>
		bgin = usPag;
  8037a9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8037ac:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  8037af:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8037b2:	c1 e0 0c             	shl    $0xc,%eax
  8037b5:	89 c2                	mov    %eax,%edx
  8037b7:	a1 54 62 a4 00       	mov    0xa46254,%eax
  8037bc:	01 d0                	add    %edx,%eax
  8037be:	a3 54 62 a4 00       	mov    %eax,0xa46254
	}
	areaSize[bgin] = need;
  8037c3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8037c6:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8037c9:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)
	areaState[bgin] = AREA_USED;
  8037d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8037d3:	c7 04 85 40 62 9c 00 	movl   $0x1,0x9c6240(,%eax,4)
  8037da:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  8037de:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8037e1:	05 00 00 08 00       	add    $0x80000,%eax
  8037e6:	c1 e0 0c             	shl    $0xc,%eax
  8037e9:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  8037ec:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8037ef:	83 ec 08             	sub    $0x8,%esp
  8037f2:	50                   	push   %eax
  8037f3:	ff 75 d8             	pushl  -0x28(%ebp)
  8037f6:	e8 52 05 00 00       	call   803d4d <sys_get_shared_object>
  8037fb:	83 c4 10             	add    $0x10,%esp
  8037fe:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  803801:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  803805:	0f 89 3f 01 00 00    	jns    80394a <sget+0x320>
		uint32 n = areaSize[bgin];
  80380b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80380e:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803815:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  803818:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80381b:	c7 04 85 40 62 9c 00 	movl   $0x2,0x9c6240(,%eax,4)
  803822:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  803826:	a1 54 62 a4 00       	mov    0xa46254,%eax
  80382b:	05 00 00 00 80       	add    $0x80000000,%eax
  803830:	c1 e8 0c             	shr    $0xc,%eax
  803833:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  803836:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803839:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80383c:	01 d0                	add    %edx,%eax
  80383e:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  803841:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803844:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  803847:	73 45                	jae    80388e <sget+0x264>
  803849:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80384c:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  803853:	83 f8 02             	cmp    $0x2,%eax
  803856:	75 36                	jne    80388e <sget+0x264>
		n += areaSize[next];
  803858:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80385b:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803862:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  803865:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803868:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  80386f:	00 00 00 00 
			areaState[next] = AREA_NONE;
  803873:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803876:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  80387d:	00 00 00 00 
			areaSize[bgin] = n;}
  803881:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803884:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803887:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)
		uint32 pre = NO_AREA;
  80388e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  803895:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  80389c:	eb 13                	jmp    8038b1 <sget+0x287>
			 pre=scann;
  80389e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8038a1:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  8038a4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8038a7:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  8038ae:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  8038b1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8038b4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8038b7:	72 e5                	jb     80389e <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  8038b9:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  8038bd:	74 4b                	je     80390a <sget+0x2e0>
  8038bf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8038c2:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  8038c9:	83 f8 02             	cmp    $0x2,%eax
  8038cc:	75 3c                	jne    80390a <sget+0x2e0>
			n += areaSize[pre];
  8038ce:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8038d1:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  8038d8:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  8038db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8038de:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  8038e5:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  8038e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8038ec:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  8038f3:	00 00 00 00 
			areaSize[pre]=n;
  8038f7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8038fa:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8038fd:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)
			bgin = pre;}
  803904:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803907:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  80390a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80390d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803910:	01 d0                	add    %edx,%eax
  803912:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  803915:	75 2c                	jne    803943 <sget+0x319>
			areaSize[bgin] = 0;
  803917:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80391a:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  803921:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  803925:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803928:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  80392f:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  803933:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803936:	05 00 00 08 00       	add    $0x80000,%eax
  80393b:	c1 e0 0c             	shl    $0xc,%eax
  80393e:	a3 54 62 a4 00       	mov    %eax,0xa46254
		return NULL;
  803943:	b8 00 00 00 00       	mov    $0x0,%eax
  803948:	eb 03                	jmp    80394d <sget+0x323>
	}
	    return (void*)address;
  80394a:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  80394d:	c9                   	leave  
  80394e:	c3                   	ret    

0080394f <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80394f:	55                   	push   %ebp
  803950:	89 e5                	mov    %esp,%ebp
  803952:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  803955:	8b 45 08             	mov    0x8(%ebp),%eax
  803958:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  80395b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80395e:	85 c0                	test   %eax,%eax
  803960:	79 16                	jns    803978 <sfree+0x29>
  803962:	a1 54 62 a4 00       	mov    0xa46254,%eax
  803967:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  80396a:	73 0c                	jae    803978 <sfree+0x29>
  80396c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80396f:	25 ff 0f 00 00       	and    $0xfff,%eax
  803974:	85 c0                	test   %eax,%eax
  803976:	74 17                	je     80398f <sfree+0x40>
  803978:	83 ec 04             	sub    $0x4,%esp
  80397b:	68 eb 5e 80 00       	push   $0x805eeb
  803980:	68 4e 01 00 00       	push   $0x14e
  803985:	68 df 5e 80 00       	push   $0x805edf
  80398a:	e8 6f e3 ff ff       	call   801cfe <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  80398f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803992:	05 00 00 00 80       	add    $0x80000000,%eax
  803997:	c1 e8 0c             	shr    $0xc,%eax
  80399a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  80399d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8039a0:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  8039a7:	83 f8 01             	cmp    $0x1,%eax
  8039aa:	74 17                	je     8039c3 <sfree+0x74>
  8039ac:	83 ec 04             	sub    $0x4,%esp
  8039af:	68 eb 5e 80 00       	push   $0x805eeb
  8039b4:	68 50 01 00 00       	push   $0x150
  8039b9:	68 df 5e 80 00       	push   $0x805edf
  8039be:	e8 3b e3 ff ff       	call   801cfe <_panic>
	sys_delete_shared_object(0, virtual_address);
  8039c3:	83 ec 08             	sub    $0x8,%esp
  8039c6:	ff 75 08             	pushl  0x8(%ebp)
  8039c9:	6a 00                	push   $0x0
  8039cb:	e8 9a 03 00 00       	call   803d6a <sys_delete_shared_object>
  8039d0:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  8039d3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8039d6:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  8039dd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  8039e0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8039e3:	c7 04 85 40 62 9c 00 	movl   $0x2,0x9c6240(,%eax,4)
  8039ea:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8039ee:	a1 54 62 a4 00       	mov    0xa46254,%eax
  8039f3:	05 00 00 00 80       	add    $0x80000000,%eax
  8039f8:	c1 e8 0c             	shr    $0xc,%eax
  8039fb:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  8039fe:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803a01:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803a04:	01 d0                	add    %edx,%eax
  803a06:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  803a09:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803a0c:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803a0f:	73 45                	jae    803a56 <sfree+0x107>
  803a11:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803a14:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  803a1b:	83 f8 02             	cmp    $0x2,%eax
  803a1e:	75 36                	jne    803a56 <sfree+0x107>
			n += areaSize[next];
  803a20:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803a23:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803a2a:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  803a2d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803a30:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  803a37:	00 00 00 00 
			areaState[next] = AREA_NONE;
  803a3b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803a3e:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  803a45:	00 00 00 00 
			areaSize[start] = n;
  803a49:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a4c:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803a4f:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)
	}
	uint32 prev = NO_AREA;
  803a56:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  803a5d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  803a64:	eb 13                	jmp    803a79 <sfree+0x12a>
		prev = k;
  803a66:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803a69:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  803a6c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803a6f:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803a76:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  803a79:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803a7c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803a7f:	72 e5                	jb     803a66 <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  803a81:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  803a85:	74 4b                	je     803ad2 <sfree+0x183>
  803a87:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803a8a:	8b 04 85 40 62 9c 00 	mov    0x9c6240(,%eax,4),%eax
  803a91:	83 f8 02             	cmp    $0x2,%eax
  803a94:	75 3c                	jne    803ad2 <sfree+0x183>
		n += areaSize[prev];
  803a96:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803a99:	8b 04 85 40 62 94 00 	mov    0x946240(,%eax,4),%eax
  803aa0:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  803aa3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803aa6:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  803aad:	00 00 00 00 
		areaState[start] = AREA_NONE;
  803ab1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ab4:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  803abb:	00 00 00 00 
		areaSize[prev] = n;
  803abf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ac2:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803ac5:	89 14 85 40 62 94 00 	mov    %edx,0x946240(,%eax,4)
		start = prev;
  803acc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803acf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  803ad2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803ad5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ad8:	01 d0                	add    %edx,%eax
  803ada:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803add:	75 2c                	jne    803b0b <sfree+0x1bc>
		areaSize[start] = 0;
  803adf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ae2:	c7 04 85 40 62 94 00 	movl   $0x0,0x946240(,%eax,4)
  803ae9:	00 00 00 00 
		areaState[start] = AREA_NONE;
  803aed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803af0:	c7 04 85 40 62 9c 00 	movl   $0x0,0x9c6240(,%eax,4)
  803af7:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  803afb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803afe:	05 00 00 08 00       	add    $0x80000,%eax
  803b03:	c1 e0 0c             	shl    $0xc,%eax
  803b06:	a3 54 62 a4 00       	mov    %eax,0xa46254
	}
}
  803b0b:	90                   	nop
  803b0c:	c9                   	leave  
  803b0d:	c3                   	ret    

00803b0e <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803b0e:	55                   	push   %ebp
  803b0f:	89 e5                	mov    %esp,%ebp
  803b11:	57                   	push   %edi
  803b12:	56                   	push   %esi
  803b13:	53                   	push   %ebx
  803b14:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803b17:	8b 45 08             	mov    0x8(%ebp),%eax
  803b1a:	8b 55 0c             	mov    0xc(%ebp),%edx
  803b1d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803b20:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803b23:	8b 7d 18             	mov    0x18(%ebp),%edi
  803b26:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803b29:	cd 30                	int    $0x30
  803b2b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803b2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803b31:	83 c4 10             	add    $0x10,%esp
  803b34:	5b                   	pop    %ebx
  803b35:	5e                   	pop    %esi
  803b36:	5f                   	pop    %edi
  803b37:	5d                   	pop    %ebp
  803b38:	c3                   	ret    

00803b39 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803b39:	55                   	push   %ebp
  803b3a:	89 e5                	mov    %esp,%ebp
  803b3c:	83 ec 04             	sub    $0x4,%esp
  803b3f:	8b 45 10             	mov    0x10(%ebp),%eax
  803b42:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803b45:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803b48:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803b4c:	8b 45 08             	mov    0x8(%ebp),%eax
  803b4f:	6a 00                	push   $0x0
  803b51:	51                   	push   %ecx
  803b52:	52                   	push   %edx
  803b53:	ff 75 0c             	pushl  0xc(%ebp)
  803b56:	50                   	push   %eax
  803b57:	6a 00                	push   $0x0
  803b59:	e8 b0 ff ff ff       	call   803b0e <syscall>
  803b5e:	83 c4 18             	add    $0x18,%esp
}
  803b61:	90                   	nop
  803b62:	c9                   	leave  
  803b63:	c3                   	ret    

00803b64 <sys_cgetc>:

int
sys_cgetc(void)
{
  803b64:	55                   	push   %ebp
  803b65:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  803b67:	6a 00                	push   $0x0
  803b69:	6a 00                	push   $0x0
  803b6b:	6a 00                	push   $0x0
  803b6d:	6a 00                	push   $0x0
  803b6f:	6a 00                	push   $0x0
  803b71:	6a 02                	push   $0x2
  803b73:	e8 96 ff ff ff       	call   803b0e <syscall>
  803b78:	83 c4 18             	add    $0x18,%esp
}
  803b7b:	c9                   	leave  
  803b7c:	c3                   	ret    

00803b7d <sys_lock_cons>:

void sys_lock_cons(void)
{
  803b7d:	55                   	push   %ebp
  803b7e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  803b80:	6a 00                	push   $0x0
  803b82:	6a 00                	push   $0x0
  803b84:	6a 00                	push   $0x0
  803b86:	6a 00                	push   $0x0
  803b88:	6a 00                	push   $0x0
  803b8a:	6a 03                	push   $0x3
  803b8c:	e8 7d ff ff ff       	call   803b0e <syscall>
  803b91:	83 c4 18             	add    $0x18,%esp
}
  803b94:	90                   	nop
  803b95:	c9                   	leave  
  803b96:	c3                   	ret    

00803b97 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803b97:	55                   	push   %ebp
  803b98:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803b9a:	6a 00                	push   $0x0
  803b9c:	6a 00                	push   $0x0
  803b9e:	6a 00                	push   $0x0
  803ba0:	6a 00                	push   $0x0
  803ba2:	6a 00                	push   $0x0
  803ba4:	6a 04                	push   $0x4
  803ba6:	e8 63 ff ff ff       	call   803b0e <syscall>
  803bab:	83 c4 18             	add    $0x18,%esp
}
  803bae:	90                   	nop
  803baf:	c9                   	leave  
  803bb0:	c3                   	ret    

00803bb1 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803bb1:	55                   	push   %ebp
  803bb2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803bb4:	8b 55 0c             	mov    0xc(%ebp),%edx
  803bb7:	8b 45 08             	mov    0x8(%ebp),%eax
  803bba:	6a 00                	push   $0x0
  803bbc:	6a 00                	push   $0x0
  803bbe:	6a 00                	push   $0x0
  803bc0:	52                   	push   %edx
  803bc1:	50                   	push   %eax
  803bc2:	6a 08                	push   $0x8
  803bc4:	e8 45 ff ff ff       	call   803b0e <syscall>
  803bc9:	83 c4 18             	add    $0x18,%esp
}
  803bcc:	c9                   	leave  
  803bcd:	c3                   	ret    

00803bce <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803bce:	55                   	push   %ebp
  803bcf:	89 e5                	mov    %esp,%ebp
  803bd1:	56                   	push   %esi
  803bd2:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803bd3:	8b 75 18             	mov    0x18(%ebp),%esi
  803bd6:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803bd9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803bdc:	8b 55 0c             	mov    0xc(%ebp),%edx
  803bdf:	8b 45 08             	mov    0x8(%ebp),%eax
  803be2:	56                   	push   %esi
  803be3:	53                   	push   %ebx
  803be4:	51                   	push   %ecx
  803be5:	52                   	push   %edx
  803be6:	50                   	push   %eax
  803be7:	6a 09                	push   $0x9
  803be9:	e8 20 ff ff ff       	call   803b0e <syscall>
  803bee:	83 c4 18             	add    $0x18,%esp
}
  803bf1:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803bf4:	5b                   	pop    %ebx
  803bf5:	5e                   	pop    %esi
  803bf6:	5d                   	pop    %ebp
  803bf7:	c3                   	ret    

00803bf8 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803bf8:	55                   	push   %ebp
  803bf9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803bfb:	6a 00                	push   $0x0
  803bfd:	6a 00                	push   $0x0
  803bff:	6a 00                	push   $0x0
  803c01:	6a 00                	push   $0x0
  803c03:	ff 75 08             	pushl  0x8(%ebp)
  803c06:	6a 0a                	push   $0xa
  803c08:	e8 01 ff ff ff       	call   803b0e <syscall>
  803c0d:	83 c4 18             	add    $0x18,%esp
}
  803c10:	c9                   	leave  
  803c11:	c3                   	ret    

00803c12 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803c12:	55                   	push   %ebp
  803c13:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803c15:	6a 00                	push   $0x0
  803c17:	6a 00                	push   $0x0
  803c19:	6a 00                	push   $0x0
  803c1b:	ff 75 0c             	pushl  0xc(%ebp)
  803c1e:	ff 75 08             	pushl  0x8(%ebp)
  803c21:	6a 0b                	push   $0xb
  803c23:	e8 e6 fe ff ff       	call   803b0e <syscall>
  803c28:	83 c4 18             	add    $0x18,%esp
}
  803c2b:	c9                   	leave  
  803c2c:	c3                   	ret    

00803c2d <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803c2d:	55                   	push   %ebp
  803c2e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803c30:	6a 00                	push   $0x0
  803c32:	6a 00                	push   $0x0
  803c34:	6a 00                	push   $0x0
  803c36:	6a 00                	push   $0x0
  803c38:	6a 00                	push   $0x0
  803c3a:	6a 0c                	push   $0xc
  803c3c:	e8 cd fe ff ff       	call   803b0e <syscall>
  803c41:	83 c4 18             	add    $0x18,%esp
}
  803c44:	c9                   	leave  
  803c45:	c3                   	ret    

00803c46 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803c46:	55                   	push   %ebp
  803c47:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803c49:	6a 00                	push   $0x0
  803c4b:	6a 00                	push   $0x0
  803c4d:	6a 00                	push   $0x0
  803c4f:	6a 00                	push   $0x0
  803c51:	6a 00                	push   $0x0
  803c53:	6a 0d                	push   $0xd
  803c55:	e8 b4 fe ff ff       	call   803b0e <syscall>
  803c5a:	83 c4 18             	add    $0x18,%esp
}
  803c5d:	c9                   	leave  
  803c5e:	c3                   	ret    

00803c5f <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803c5f:	55                   	push   %ebp
  803c60:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803c62:	6a 00                	push   $0x0
  803c64:	6a 00                	push   $0x0
  803c66:	6a 00                	push   $0x0
  803c68:	6a 00                	push   $0x0
  803c6a:	6a 00                	push   $0x0
  803c6c:	6a 0e                	push   $0xe
  803c6e:	e8 9b fe ff ff       	call   803b0e <syscall>
  803c73:	83 c4 18             	add    $0x18,%esp
}
  803c76:	c9                   	leave  
  803c77:	c3                   	ret    

00803c78 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803c78:	55                   	push   %ebp
  803c79:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803c7b:	6a 00                	push   $0x0
  803c7d:	6a 00                	push   $0x0
  803c7f:	6a 00                	push   $0x0
  803c81:	6a 00                	push   $0x0
  803c83:	6a 00                	push   $0x0
  803c85:	6a 0f                	push   $0xf
  803c87:	e8 82 fe ff ff       	call   803b0e <syscall>
  803c8c:	83 c4 18             	add    $0x18,%esp
}
  803c8f:	c9                   	leave  
  803c90:	c3                   	ret    

00803c91 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803c91:	55                   	push   %ebp
  803c92:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803c94:	6a 00                	push   $0x0
  803c96:	6a 00                	push   $0x0
  803c98:	6a 00                	push   $0x0
  803c9a:	6a 00                	push   $0x0
  803c9c:	ff 75 08             	pushl  0x8(%ebp)
  803c9f:	6a 10                	push   $0x10
  803ca1:	e8 68 fe ff ff       	call   803b0e <syscall>
  803ca6:	83 c4 18             	add    $0x18,%esp
}
  803ca9:	c9                   	leave  
  803caa:	c3                   	ret    

00803cab <sys_scarce_memory>:

void sys_scarce_memory()
{
  803cab:	55                   	push   %ebp
  803cac:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803cae:	6a 00                	push   $0x0
  803cb0:	6a 00                	push   $0x0
  803cb2:	6a 00                	push   $0x0
  803cb4:	6a 00                	push   $0x0
  803cb6:	6a 00                	push   $0x0
  803cb8:	6a 11                	push   $0x11
  803cba:	e8 4f fe ff ff       	call   803b0e <syscall>
  803cbf:	83 c4 18             	add    $0x18,%esp
}
  803cc2:	90                   	nop
  803cc3:	c9                   	leave  
  803cc4:	c3                   	ret    

00803cc5 <sys_cputc>:

void
sys_cputc(const char c)
{
  803cc5:	55                   	push   %ebp
  803cc6:	89 e5                	mov    %esp,%ebp
  803cc8:	83 ec 04             	sub    $0x4,%esp
  803ccb:	8b 45 08             	mov    0x8(%ebp),%eax
  803cce:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803cd1:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803cd5:	6a 00                	push   $0x0
  803cd7:	6a 00                	push   $0x0
  803cd9:	6a 00                	push   $0x0
  803cdb:	6a 00                	push   $0x0
  803cdd:	50                   	push   %eax
  803cde:	6a 01                	push   $0x1
  803ce0:	e8 29 fe ff ff       	call   803b0e <syscall>
  803ce5:	83 c4 18             	add    $0x18,%esp
}
  803ce8:	90                   	nop
  803ce9:	c9                   	leave  
  803cea:	c3                   	ret    

00803ceb <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803ceb:	55                   	push   %ebp
  803cec:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803cee:	6a 00                	push   $0x0
  803cf0:	6a 00                	push   $0x0
  803cf2:	6a 00                	push   $0x0
  803cf4:	6a 00                	push   $0x0
  803cf6:	6a 00                	push   $0x0
  803cf8:	6a 14                	push   $0x14
  803cfa:	e8 0f fe ff ff       	call   803b0e <syscall>
  803cff:	83 c4 18             	add    $0x18,%esp
}
  803d02:	90                   	nop
  803d03:	c9                   	leave  
  803d04:	c3                   	ret    

00803d05 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803d05:	55                   	push   %ebp
  803d06:	89 e5                	mov    %esp,%ebp
  803d08:	83 ec 04             	sub    $0x4,%esp
  803d0b:	8b 45 10             	mov    0x10(%ebp),%eax
  803d0e:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803d11:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803d14:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803d18:	8b 45 08             	mov    0x8(%ebp),%eax
  803d1b:	6a 00                	push   $0x0
  803d1d:	51                   	push   %ecx
  803d1e:	52                   	push   %edx
  803d1f:	ff 75 0c             	pushl  0xc(%ebp)
  803d22:	50                   	push   %eax
  803d23:	6a 15                	push   $0x15
  803d25:	e8 e4 fd ff ff       	call   803b0e <syscall>
  803d2a:	83 c4 18             	add    $0x18,%esp
}
  803d2d:	c9                   	leave  
  803d2e:	c3                   	ret    

00803d2f <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803d2f:	55                   	push   %ebp
  803d30:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803d32:	8b 55 10             	mov    0x10(%ebp),%edx
  803d35:	8b 45 0c             	mov    0xc(%ebp),%eax
  803d38:	6a 00                	push   $0x0
  803d3a:	6a 00                	push   $0x0
  803d3c:	52                   	push   %edx
  803d3d:	50                   	push   %eax
  803d3e:	ff 75 08             	pushl  0x8(%ebp)
  803d41:	6a 16                	push   $0x16
  803d43:	e8 c6 fd ff ff       	call   803b0e <syscall>
  803d48:	83 c4 18             	add    $0x18,%esp
}
  803d4b:	c9                   	leave  
  803d4c:	c3                   	ret    

00803d4d <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803d4d:	55                   	push   %ebp
  803d4e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803d50:	8b 55 0c             	mov    0xc(%ebp),%edx
  803d53:	8b 45 08             	mov    0x8(%ebp),%eax
  803d56:	6a 00                	push   $0x0
  803d58:	6a 00                	push   $0x0
  803d5a:	6a 00                	push   $0x0
  803d5c:	52                   	push   %edx
  803d5d:	50                   	push   %eax
  803d5e:	6a 17                	push   $0x17
  803d60:	e8 a9 fd ff ff       	call   803b0e <syscall>
  803d65:	83 c4 18             	add    $0x18,%esp
}
  803d68:	c9                   	leave  
  803d69:	c3                   	ret    

00803d6a <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803d6a:	55                   	push   %ebp
  803d6b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803d6d:	8b 55 0c             	mov    0xc(%ebp),%edx
  803d70:	8b 45 08             	mov    0x8(%ebp),%eax
  803d73:	6a 00                	push   $0x0
  803d75:	6a 00                	push   $0x0
  803d77:	6a 00                	push   $0x0
  803d79:	52                   	push   %edx
  803d7a:	50                   	push   %eax
  803d7b:	6a 18                	push   $0x18
  803d7d:	e8 8c fd ff ff       	call   803b0e <syscall>
  803d82:	83 c4 18             	add    $0x18,%esp
}
  803d85:	c9                   	leave  
  803d86:	c3                   	ret    

00803d87 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803d87:	55                   	push   %ebp
  803d88:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803d8a:	8b 45 08             	mov    0x8(%ebp),%eax
  803d8d:	6a 00                	push   $0x0
  803d8f:	ff 75 14             	pushl  0x14(%ebp)
  803d92:	ff 75 10             	pushl  0x10(%ebp)
  803d95:	ff 75 0c             	pushl  0xc(%ebp)
  803d98:	50                   	push   %eax
  803d99:	6a 19                	push   $0x19
  803d9b:	e8 6e fd ff ff       	call   803b0e <syscall>
  803da0:	83 c4 18             	add    $0x18,%esp
}
  803da3:	c9                   	leave  
  803da4:	c3                   	ret    

00803da5 <sys_run_env>:

void sys_run_env(int32 envId)
{
  803da5:	55                   	push   %ebp
  803da6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803da8:	8b 45 08             	mov    0x8(%ebp),%eax
  803dab:	6a 00                	push   $0x0
  803dad:	6a 00                	push   $0x0
  803daf:	6a 00                	push   $0x0
  803db1:	6a 00                	push   $0x0
  803db3:	50                   	push   %eax
  803db4:	6a 1a                	push   $0x1a
  803db6:	e8 53 fd ff ff       	call   803b0e <syscall>
  803dbb:	83 c4 18             	add    $0x18,%esp
}
  803dbe:	90                   	nop
  803dbf:	c9                   	leave  
  803dc0:	c3                   	ret    

00803dc1 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803dc1:	55                   	push   %ebp
  803dc2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803dc4:	8b 45 08             	mov    0x8(%ebp),%eax
  803dc7:	6a 00                	push   $0x0
  803dc9:	6a 00                	push   $0x0
  803dcb:	6a 00                	push   $0x0
  803dcd:	6a 00                	push   $0x0
  803dcf:	50                   	push   %eax
  803dd0:	6a 1b                	push   $0x1b
  803dd2:	e8 37 fd ff ff       	call   803b0e <syscall>
  803dd7:	83 c4 18             	add    $0x18,%esp
}
  803dda:	c9                   	leave  
  803ddb:	c3                   	ret    

00803ddc <sys_getenvid>:

int32 sys_getenvid(void)
{
  803ddc:	55                   	push   %ebp
  803ddd:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803ddf:	6a 00                	push   $0x0
  803de1:	6a 00                	push   $0x0
  803de3:	6a 00                	push   $0x0
  803de5:	6a 00                	push   $0x0
  803de7:	6a 00                	push   $0x0
  803de9:	6a 05                	push   $0x5
  803deb:	e8 1e fd ff ff       	call   803b0e <syscall>
  803df0:	83 c4 18             	add    $0x18,%esp
}
  803df3:	c9                   	leave  
  803df4:	c3                   	ret    

00803df5 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803df5:	55                   	push   %ebp
  803df6:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803df8:	6a 00                	push   $0x0
  803dfa:	6a 00                	push   $0x0
  803dfc:	6a 00                	push   $0x0
  803dfe:	6a 00                	push   $0x0
  803e00:	6a 00                	push   $0x0
  803e02:	6a 06                	push   $0x6
  803e04:	e8 05 fd ff ff       	call   803b0e <syscall>
  803e09:	83 c4 18             	add    $0x18,%esp
}
  803e0c:	c9                   	leave  
  803e0d:	c3                   	ret    

00803e0e <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803e0e:	55                   	push   %ebp
  803e0f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803e11:	6a 00                	push   $0x0
  803e13:	6a 00                	push   $0x0
  803e15:	6a 00                	push   $0x0
  803e17:	6a 00                	push   $0x0
  803e19:	6a 00                	push   $0x0
  803e1b:	6a 07                	push   $0x7
  803e1d:	e8 ec fc ff ff       	call   803b0e <syscall>
  803e22:	83 c4 18             	add    $0x18,%esp
}
  803e25:	c9                   	leave  
  803e26:	c3                   	ret    

00803e27 <sys_exit_env>:


void sys_exit_env(void)
{
  803e27:	55                   	push   %ebp
  803e28:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803e2a:	6a 00                	push   $0x0
  803e2c:	6a 00                	push   $0x0
  803e2e:	6a 00                	push   $0x0
  803e30:	6a 00                	push   $0x0
  803e32:	6a 00                	push   $0x0
  803e34:	6a 1c                	push   $0x1c
  803e36:	e8 d3 fc ff ff       	call   803b0e <syscall>
  803e3b:	83 c4 18             	add    $0x18,%esp
}
  803e3e:	90                   	nop
  803e3f:	c9                   	leave  
  803e40:	c3                   	ret    

00803e41 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803e41:	55                   	push   %ebp
  803e42:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803e44:	6a 00                	push   $0x0
  803e46:	6a 00                	push   $0x0
  803e48:	ff 75 10             	pushl  0x10(%ebp)
  803e4b:	ff 75 0c             	pushl  0xc(%ebp)
  803e4e:	ff 75 08             	pushl  0x8(%ebp)
  803e51:	6a 13                	push   $0x13
  803e53:	e8 b6 fc ff ff       	call   803b0e <syscall>
  803e58:	83 c4 18             	add    $0x18,%esp
	return ;
  803e5b:	90                   	nop
}
  803e5c:	c9                   	leave  
  803e5d:	c3                   	ret    

00803e5e <sys_rcr2>:
uint32 sys_rcr2()
{
  803e5e:	55                   	push   %ebp
  803e5f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803e61:	6a 00                	push   $0x0
  803e63:	6a 00                	push   $0x0
  803e65:	6a 00                	push   $0x0
  803e67:	6a 00                	push   $0x0
  803e69:	6a 00                	push   $0x0
  803e6b:	6a 1e                	push   $0x1e
  803e6d:	e8 9c fc ff ff       	call   803b0e <syscall>
  803e72:	83 c4 18             	add    $0x18,%esp
}
  803e75:	c9                   	leave  
  803e76:	c3                   	ret    

00803e77 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803e77:	55                   	push   %ebp
  803e78:	89 e5                	mov    %esp,%ebp
  803e7a:	83 ec 04             	sub    $0x4,%esp
  803e7d:	8b 45 08             	mov    0x8(%ebp),%eax
  803e80:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803e83:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803e87:	6a 00                	push   $0x0
  803e89:	6a 00                	push   $0x0
  803e8b:	6a 00                	push   $0x0
  803e8d:	6a 00                	push   $0x0
  803e8f:	50                   	push   %eax
  803e90:	6a 1f                	push   $0x1f
  803e92:	e8 77 fc ff ff       	call   803b0e <syscall>
  803e97:	83 c4 18             	add    $0x18,%esp
	return ;
  803e9a:	90                   	nop
}
  803e9b:	c9                   	leave  
  803e9c:	c3                   	ret    

00803e9d <rsttst>:
void rsttst()
{
  803e9d:	55                   	push   %ebp
  803e9e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803ea0:	6a 00                	push   $0x0
  803ea2:	6a 00                	push   $0x0
  803ea4:	6a 00                	push   $0x0
  803ea6:	6a 00                	push   $0x0
  803ea8:	6a 00                	push   $0x0
  803eaa:	6a 21                	push   $0x21
  803eac:	e8 5d fc ff ff       	call   803b0e <syscall>
  803eb1:	83 c4 18             	add    $0x18,%esp
	return ;
  803eb4:	90                   	nop
}
  803eb5:	c9                   	leave  
  803eb6:	c3                   	ret    

00803eb7 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803eb7:	55                   	push   %ebp
  803eb8:	89 e5                	mov    %esp,%ebp
  803eba:	83 ec 04             	sub    $0x4,%esp
  803ebd:	8b 45 14             	mov    0x14(%ebp),%eax
  803ec0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803ec3:	8b 55 18             	mov    0x18(%ebp),%edx
  803ec6:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803eca:	52                   	push   %edx
  803ecb:	50                   	push   %eax
  803ecc:	ff 75 10             	pushl  0x10(%ebp)
  803ecf:	ff 75 0c             	pushl  0xc(%ebp)
  803ed2:	ff 75 08             	pushl  0x8(%ebp)
  803ed5:	6a 20                	push   $0x20
  803ed7:	e8 32 fc ff ff       	call   803b0e <syscall>
  803edc:	83 c4 18             	add    $0x18,%esp
	return ;
  803edf:	90                   	nop
}
  803ee0:	c9                   	leave  
  803ee1:	c3                   	ret    

00803ee2 <chktst>:
void chktst(uint32 n)
{
  803ee2:	55                   	push   %ebp
  803ee3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803ee5:	6a 00                	push   $0x0
  803ee7:	6a 00                	push   $0x0
  803ee9:	6a 00                	push   $0x0
  803eeb:	6a 00                	push   $0x0
  803eed:	ff 75 08             	pushl  0x8(%ebp)
  803ef0:	6a 22                	push   $0x22
  803ef2:	e8 17 fc ff ff       	call   803b0e <syscall>
  803ef7:	83 c4 18             	add    $0x18,%esp
	return ;
  803efa:	90                   	nop
}
  803efb:	c9                   	leave  
  803efc:	c3                   	ret    

00803efd <inctst>:

void inctst()
{
  803efd:	55                   	push   %ebp
  803efe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803f00:	6a 00                	push   $0x0
  803f02:	6a 00                	push   $0x0
  803f04:	6a 00                	push   $0x0
  803f06:	6a 00                	push   $0x0
  803f08:	6a 00                	push   $0x0
  803f0a:	6a 23                	push   $0x23
  803f0c:	e8 fd fb ff ff       	call   803b0e <syscall>
  803f11:	83 c4 18             	add    $0x18,%esp
	return ;
  803f14:	90                   	nop
}
  803f15:	c9                   	leave  
  803f16:	c3                   	ret    

00803f17 <gettst>:
uint32 gettst()
{
  803f17:	55                   	push   %ebp
  803f18:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803f1a:	6a 00                	push   $0x0
  803f1c:	6a 00                	push   $0x0
  803f1e:	6a 00                	push   $0x0
  803f20:	6a 00                	push   $0x0
  803f22:	6a 00                	push   $0x0
  803f24:	6a 24                	push   $0x24
  803f26:	e8 e3 fb ff ff       	call   803b0e <syscall>
  803f2b:	83 c4 18             	add    $0x18,%esp
}
  803f2e:	c9                   	leave  
  803f2f:	c3                   	ret    

00803f30 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803f30:	55                   	push   %ebp
  803f31:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803f33:	6a 00                	push   $0x0
  803f35:	6a 00                	push   $0x0
  803f37:	6a 00                	push   $0x0
  803f39:	6a 00                	push   $0x0
  803f3b:	6a 00                	push   $0x0
  803f3d:	6a 25                	push   $0x25
  803f3f:	e8 ca fb ff ff       	call   803b0e <syscall>
  803f44:	83 c4 18             	add    $0x18,%esp
  803f47:	a3 4c 62 a4 00       	mov    %eax,0xa4624c
	return uheapPlaceStrategy ;
  803f4c:	a1 4c 62 a4 00       	mov    0xa4624c,%eax
}
  803f51:	c9                   	leave  
  803f52:	c3                   	ret    

00803f53 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803f53:	55                   	push   %ebp
  803f54:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803f56:	8b 45 08             	mov    0x8(%ebp),%eax
  803f59:	a3 4c 62 a4 00       	mov    %eax,0xa4624c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803f5e:	6a 00                	push   $0x0
  803f60:	6a 00                	push   $0x0
  803f62:	6a 00                	push   $0x0
  803f64:	6a 00                	push   $0x0
  803f66:	ff 75 08             	pushl  0x8(%ebp)
  803f69:	6a 26                	push   $0x26
  803f6b:	e8 9e fb ff ff       	call   803b0e <syscall>
  803f70:	83 c4 18             	add    $0x18,%esp
	return ;
  803f73:	90                   	nop
}
  803f74:	c9                   	leave  
  803f75:	c3                   	ret    

00803f76 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803f76:	55                   	push   %ebp
  803f77:	89 e5                	mov    %esp,%ebp
  803f79:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803f7a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803f7d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803f80:	8b 55 0c             	mov    0xc(%ebp),%edx
  803f83:	8b 45 08             	mov    0x8(%ebp),%eax
  803f86:	6a 00                	push   $0x0
  803f88:	53                   	push   %ebx
  803f89:	51                   	push   %ecx
  803f8a:	52                   	push   %edx
  803f8b:	50                   	push   %eax
  803f8c:	6a 27                	push   $0x27
  803f8e:	e8 7b fb ff ff       	call   803b0e <syscall>
  803f93:	83 c4 18             	add    $0x18,%esp
}
  803f96:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803f99:	c9                   	leave  
  803f9a:	c3                   	ret    

00803f9b <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803f9b:	55                   	push   %ebp
  803f9c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803f9e:	8b 55 0c             	mov    0xc(%ebp),%edx
  803fa1:	8b 45 08             	mov    0x8(%ebp),%eax
  803fa4:	6a 00                	push   $0x0
  803fa6:	6a 00                	push   $0x0
  803fa8:	6a 00                	push   $0x0
  803faa:	52                   	push   %edx
  803fab:	50                   	push   %eax
  803fac:	6a 28                	push   $0x28
  803fae:	e8 5b fb ff ff       	call   803b0e <syscall>
  803fb3:	83 c4 18             	add    $0x18,%esp
}
  803fb6:	c9                   	leave  
  803fb7:	c3                   	ret    

00803fb8 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803fb8:	55                   	push   %ebp
  803fb9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803fbb:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803fbe:	8b 55 0c             	mov    0xc(%ebp),%edx
  803fc1:	8b 45 08             	mov    0x8(%ebp),%eax
  803fc4:	6a 00                	push   $0x0
  803fc6:	51                   	push   %ecx
  803fc7:	ff 75 10             	pushl  0x10(%ebp)
  803fca:	52                   	push   %edx
  803fcb:	50                   	push   %eax
  803fcc:	6a 29                	push   $0x29
  803fce:	e8 3b fb ff ff       	call   803b0e <syscall>
  803fd3:	83 c4 18             	add    $0x18,%esp
}
  803fd6:	c9                   	leave  
  803fd7:	c3                   	ret    

00803fd8 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803fd8:	55                   	push   %ebp
  803fd9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803fdb:	6a 00                	push   $0x0
  803fdd:	6a 00                	push   $0x0
  803fdf:	ff 75 10             	pushl  0x10(%ebp)
  803fe2:	ff 75 0c             	pushl  0xc(%ebp)
  803fe5:	ff 75 08             	pushl  0x8(%ebp)
  803fe8:	6a 12                	push   $0x12
  803fea:	e8 1f fb ff ff       	call   803b0e <syscall>
  803fef:	83 c4 18             	add    $0x18,%esp
	return ;
  803ff2:	90                   	nop
}
  803ff3:	c9                   	leave  
  803ff4:	c3                   	ret    

00803ff5 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803ff5:	55                   	push   %ebp
  803ff6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803ff8:	8b 55 0c             	mov    0xc(%ebp),%edx
  803ffb:	8b 45 08             	mov    0x8(%ebp),%eax
  803ffe:	6a 00                	push   $0x0
  804000:	6a 00                	push   $0x0
  804002:	6a 00                	push   $0x0
  804004:	52                   	push   %edx
  804005:	50                   	push   %eax
  804006:	6a 2a                	push   $0x2a
  804008:	e8 01 fb ff ff       	call   803b0e <syscall>
  80400d:	83 c4 18             	add    $0x18,%esp
	return;
  804010:	90                   	nop
}
  804011:	c9                   	leave  
  804012:	c3                   	ret    

00804013 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  804013:	55                   	push   %ebp
  804014:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  804016:	6a 00                	push   $0x0
  804018:	6a 00                	push   $0x0
  80401a:	6a 00                	push   $0x0
  80401c:	6a 00                	push   $0x0
  80401e:	6a 00                	push   $0x0
  804020:	6a 2b                	push   $0x2b
  804022:	e8 e7 fa ff ff       	call   803b0e <syscall>
  804027:	83 c4 18             	add    $0x18,%esp
}
  80402a:	c9                   	leave  
  80402b:	c3                   	ret    

0080402c <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80402c:	55                   	push   %ebp
  80402d:	89 e5                	mov    %esp,%ebp
  80402f:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  804032:	83 ec 04             	sub    $0x4,%esp
  804035:	68 03 5f 80 00       	push   $0x805f03
  80403a:	68 0a 01 00 00       	push   $0x10a
  80403f:	68 13 5f 80 00       	push   $0x805f13
  804044:	e8 b5 dc ff ff       	call   801cfe <_panic>

00804049 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  804049:	55                   	push   %ebp
  80404a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80404c:	6a 00                	push   $0x0
  80404e:	6a 00                	push   $0x0
  804050:	6a 00                	push   $0x0
  804052:	ff 75 0c             	pushl  0xc(%ebp)
  804055:	ff 75 08             	pushl  0x8(%ebp)
  804058:	6a 33                	push   $0x33
  80405a:	e8 af fa ff ff       	call   803b0e <syscall>
  80405f:	83 c4 18             	add    $0x18,%esp
	return;
  804062:	90                   	nop
}
  804063:	c9                   	leave  
  804064:	c3                   	ret    

00804065 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  804065:	55                   	push   %ebp
  804066:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  804068:	6a 00                	push   $0x0
  80406a:	6a 00                	push   $0x0
  80406c:	6a 00                	push   $0x0
  80406e:	ff 75 0c             	pushl  0xc(%ebp)
  804071:	ff 75 08             	pushl  0x8(%ebp)
  804074:	6a 34                	push   $0x34
  804076:	e8 93 fa ff ff       	call   803b0e <syscall>
  80407b:	83 c4 18             	add    $0x18,%esp
	return ;
  80407e:	90                   	nop
}
  80407f:	c9                   	leave  
  804080:	c3                   	ret    

00804081 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  804081:	55                   	push   %ebp
  804082:	89 e5                	mov    %esp,%ebp
  804084:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  804087:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80408e:	eb 36                	jmp    8040c6 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  804090:	8b 45 fc             	mov    -0x4(%ebp),%eax
  804093:	c1 e0 04             	shl    $0x4,%eax
  804096:	05 60 62 a4 00       	add    $0xa46260,%eax
  80409b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8040a1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8040a4:	c1 e0 04             	shl    $0x4,%eax
  8040a7:	05 64 62 a4 00       	add    $0xa46264,%eax
  8040ac:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8040b2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8040b5:	c1 e0 04             	shl    $0x4,%eax
  8040b8:	05 6c 62 a4 00       	add    $0xa4626c,%eax
  8040bd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8040c3:	ff 45 fc             	incl   -0x4(%ebp)
  8040c6:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8040ca:	7e c4                	jle    804090 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8040cc:	90                   	nop
  8040cd:	c9                   	leave  
  8040ce:	c3                   	ret    

008040cf <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8040cf:	55                   	push   %ebp
  8040d0:	89 e5                	mov    %esp,%ebp
  8040d2:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8040d5:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8040dc:	eb 24                	jmp    804102 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8040de:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040e1:	c1 e0 04             	shl    $0x4,%eax
  8040e4:	05 6c 62 a4 00       	add    $0xa4626c,%eax
  8040e9:	8b 00                	mov    (%eax),%eax
  8040eb:	83 ec 04             	sub    $0x4,%esp
  8040ee:	50                   	push   %eax
  8040ef:	ff 75 f4             	pushl  -0xc(%ebp)
  8040f2:	68 24 5f 80 00       	push   $0x805f24
  8040f7:	e8 d0 de ff ff       	call   801fcc <cprintf>
  8040fc:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8040ff:	ff 45 f4             	incl   -0xc(%ebp)
  804102:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  804106:	7e d6                	jle    8040de <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  804108:	90                   	nop
  804109:	c9                   	leave  
  80410a:	c3                   	ret    

0080410b <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  80410b:	55                   	push   %ebp
  80410c:	89 e5                	mov    %esp,%ebp
  80410e:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  804111:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  804115:	75 07                	jne    80411e <get_block_size+0x13>
  804117:	b8 00 00 00 00       	mov    $0x0,%eax
  80411c:	eb 1c                	jmp    80413a <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  80411e:	8b 45 08             	mov    0x8(%ebp),%eax
  804121:	83 e8 0a             	sub    $0xa,%eax
  804124:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  804127:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80412a:	8a 00                	mov    (%eax),%al
  80412c:	0f b6 c0             	movzbl %al,%eax
  80412f:	ba 01 00 00 00       	mov    $0x1,%edx
  804134:	88 c1                	mov    %al,%cl
  804136:	d3 e2                	shl    %cl,%edx
  804138:	89 d0                	mov    %edx,%eax
}
  80413a:	c9                   	leave  
  80413b:	c3                   	ret    

0080413c <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  80413c:	55                   	push   %ebp
  80413d:	89 e5                	mov    %esp,%ebp
  80413f:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  804142:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  804146:	74 09                	je     804151 <alloc_block+0x15>
  804148:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  80414f:	76 0a                	jbe    80415b <alloc_block+0x1f>
  804151:	b8 00 00 00 00       	mov    $0x0,%eax
  804156:	e9 45 03 00 00       	jmp    8044a0 <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  80415b:	8b 45 08             	mov    0x8(%ebp),%eax
  80415e:	83 c0 0a             	add    $0xa,%eax
  804161:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  804164:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  804168:	eb 1b                	jmp    804185 <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  80416a:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  80416e:	ba 01 00 00 00       	mov    $0x1,%edx
  804173:	88 c1                	mov    %al,%cl
  804175:	d3 e2                	shl    %cl,%edx
  804177:	89 d0                	mov    %edx,%eax
  804179:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80417c:	73 0f                	jae    80418d <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  80417e:	8a 45 f7             	mov    -0x9(%ebp),%al
  804181:	40                   	inc    %eax
  804182:	88 45 f7             	mov    %al,-0x9(%ebp)
  804185:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  804189:	76 df                	jbe    80416a <alloc_block+0x2e>
  80418b:	eb 01                	jmp    80418e <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  80418d:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  80418e:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  804192:	76 0a                	jbe    80419e <alloc_block+0x62>
  804194:	b8 00 00 00 00       	mov    $0x0,%eax
  804199:	e9 02 03 00 00       	jmp    8044a0 <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  80419e:	8a 45 f7             	mov    -0x9(%ebp),%al
  8041a1:	88 45 f6             	mov    %al,-0xa(%ebp)
  8041a4:	eb 19                	jmp    8041bf <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  8041a6:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8041aa:	c1 e0 04             	shl    $0x4,%eax
  8041ad:	05 60 62 a4 00       	add    $0xa46260,%eax
  8041b2:	8b 00                	mov    (%eax),%eax
  8041b4:	85 c0                	test   %eax,%eax
  8041b6:	75 0f                	jne    8041c7 <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  8041b8:	8a 45 f6             	mov    -0xa(%ebp),%al
  8041bb:	40                   	inc    %eax
  8041bc:	88 45 f6             	mov    %al,-0xa(%ebp)
  8041bf:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  8041c3:	76 e1                	jbe    8041a6 <alloc_block+0x6a>
  8041c5:	eb 01                	jmp    8041c8 <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  8041c7:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  8041c8:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  8041cc:	0f 86 0b 01 00 00    	jbe    8042dd <alloc_block+0x1a1>
		void *page =create_buddy_space();
  8041d2:	e8 19 ed ff ff       	call   802ef0 <create_buddy_space>
  8041d7:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  8041da:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8041de:	75 0a                	jne    8041ea <alloc_block+0xae>
  8041e0:	b8 00 00 00 00       	mov    $0x0,%eax
  8041e5:	e9 b6 02 00 00       	jmp    8044a0 <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  8041ea:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8041ed:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  8041f0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8041f3:	05 00 08 00 00       	add    $0x800,%eax
  8041f8:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  8041fb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041fe:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  804201:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804204:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  804208:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80420b:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  80420e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804211:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  804215:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  804219:	75 14                	jne    80422f <alloc_block+0xf3>
  80421b:	83 ec 04             	sub    $0x4,%esp
  80421e:	68 34 5f 80 00       	push   $0x805f34
  804223:	6a 55                	push   $0x55
  804225:	68 57 5f 80 00       	push   $0x805f57
  80422a:	e8 cf da ff ff       	call   801cfe <_panic>
  80422f:	8b 15 10 63 a4 00    	mov    0xa46310,%edx
  804235:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804238:	89 50 02             	mov    %edx,0x2(%eax)
  80423b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80423e:	8b 40 02             	mov    0x2(%eax),%eax
  804241:	85 c0                	test   %eax,%eax
  804243:	74 0d                	je     804252 <alloc_block+0x116>
  804245:	a1 10 63 a4 00       	mov    0xa46310,%eax
  80424a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80424d:	89 50 06             	mov    %edx,0x6(%eax)
  804250:	eb 08                	jmp    80425a <alloc_block+0x11e>
  804252:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804255:	a3 14 63 a4 00       	mov    %eax,0xa46314
  80425a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80425d:	a3 10 63 a4 00       	mov    %eax,0xa46310
  804262:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804265:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80426c:	a1 1c 63 a4 00       	mov    0xa4631c,%eax
  804271:	40                   	inc    %eax
  804272:	a3 1c 63 a4 00       	mov    %eax,0xa4631c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  804277:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80427b:	75 14                	jne    804291 <alloc_block+0x155>
  80427d:	83 ec 04             	sub    $0x4,%esp
  804280:	68 34 5f 80 00       	push   $0x805f34
  804285:	6a 56                	push   $0x56
  804287:	68 57 5f 80 00       	push   $0x805f57
  80428c:	e8 6d da ff ff       	call   801cfe <_panic>
  804291:	8b 15 10 63 a4 00    	mov    0xa46310,%edx
  804297:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80429a:	89 50 02             	mov    %edx,0x2(%eax)
  80429d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8042a0:	8b 40 02             	mov    0x2(%eax),%eax
  8042a3:	85 c0                	test   %eax,%eax
  8042a5:	74 0d                	je     8042b4 <alloc_block+0x178>
  8042a7:	a1 10 63 a4 00       	mov    0xa46310,%eax
  8042ac:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8042af:	89 50 06             	mov    %edx,0x6(%eax)
  8042b2:	eb 08                	jmp    8042bc <alloc_block+0x180>
  8042b4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8042b7:	a3 14 63 a4 00       	mov    %eax,0xa46314
  8042bc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8042bf:	a3 10 63 a4 00       	mov    %eax,0xa46310
  8042c4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8042c7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8042ce:	a1 1c 63 a4 00       	mov    0xa4631c,%eax
  8042d3:	40                   	inc    %eax
  8042d4:	a3 1c 63 a4 00       	mov    %eax,0xa4631c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  8042d9:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  8042dd:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8042e1:	c1 e0 04             	shl    $0x4,%eax
  8042e4:	05 60 62 a4 00       	add    $0xa46260,%eax
  8042e9:	8b 00                	mov    (%eax),%eax
  8042eb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  8042ee:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8042f2:	75 14                	jne    804308 <alloc_block+0x1cc>
  8042f4:	83 ec 04             	sub    $0x4,%esp
  8042f7:	68 6f 5f 80 00       	push   $0x805f6f
  8042fc:	6a 5a                	push   $0x5a
  8042fe:	68 57 5f 80 00       	push   $0x805f57
  804303:	e8 f6 d9 ff ff       	call   801cfe <_panic>
  804308:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80430b:	8b 40 02             	mov    0x2(%eax),%eax
  80430e:	85 c0                	test   %eax,%eax
  804310:	74 11                	je     804323 <alloc_block+0x1e7>
  804312:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804315:	8b 40 02             	mov    0x2(%eax),%eax
  804318:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80431b:	8b 52 06             	mov    0x6(%edx),%edx
  80431e:	89 50 06             	mov    %edx,0x6(%eax)
  804321:	eb 15                	jmp    804338 <alloc_block+0x1fc>
  804323:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  804327:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80432a:	8b 40 06             	mov    0x6(%eax),%eax
  80432d:	c1 e2 04             	shl    $0x4,%edx
  804330:	81 c2 64 62 a4 00    	add    $0xa46264,%edx
  804336:	89 02                	mov    %eax,(%edx)
  804338:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80433b:	8b 40 06             	mov    0x6(%eax),%eax
  80433e:	85 c0                	test   %eax,%eax
  804340:	74 11                	je     804353 <alloc_block+0x217>
  804342:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804345:	8b 40 06             	mov    0x6(%eax),%eax
  804348:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80434b:	8b 52 02             	mov    0x2(%edx),%edx
  80434e:	89 50 02             	mov    %edx,0x2(%eax)
  804351:	eb 15                	jmp    804368 <alloc_block+0x22c>
  804353:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  804357:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80435a:	8b 40 02             	mov    0x2(%eax),%eax
  80435d:	c1 e2 04             	shl    $0x4,%edx
  804360:	81 c2 60 62 a4 00    	add    $0xa46260,%edx
  804366:	89 02                	mov    %eax,(%edx)
  804368:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80436b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804372:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804375:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80437c:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  804380:	89 c2                	mov    %eax,%edx
  804382:	c1 e2 04             	shl    $0x4,%edx
  804385:	81 c2 6c 62 a4 00    	add    $0xa4626c,%edx
  80438b:	8b 12                	mov    (%edx),%edx
  80438d:	4a                   	dec    %edx
  80438e:	c1 e0 04             	shl    $0x4,%eax
  804391:	05 6c 62 a4 00       	add    $0xa4626c,%eax
  804396:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  804398:	e9 e2 00 00 00       	jmp    80447f <alloc_block+0x343>
		foundLevel--;
  80439d:	8a 45 f6             	mov    -0xa(%ebp),%al
  8043a0:	48                   	dec    %eax
  8043a1:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  8043a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043a7:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  8043aa:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8043ae:	ba 01 00 00 00       	mov    $0x1,%edx
  8043b3:	88 c1                	mov    %al,%cl
  8043b5:	d3 e2                	shl    %cl,%edx
  8043b7:	89 d0                	mov    %edx,%eax
  8043b9:	89 c2                	mov    %eax,%edx
  8043bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043be:	01 d0                	add    %edx,%eax
  8043c0:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  8043c3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8043c6:	8a 55 f6             	mov    -0xa(%ebp),%dl
  8043c9:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  8043cb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8043ce:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  8043d2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8043d5:	8a 55 f6             	mov    -0xa(%ebp),%dl
  8043d8:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  8043da:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8043dd:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  8043e1:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  8043e5:	75 14                	jne    8043fb <alloc_block+0x2bf>
  8043e7:	83 ec 04             	sub    $0x4,%esp
  8043ea:	68 34 5f 80 00       	push   $0x805f34
  8043ef:	6a 63                	push   $0x63
  8043f1:	68 57 5f 80 00       	push   $0x805f57
  8043f6:	e8 03 d9 ff ff       	call   801cfe <_panic>
  8043fb:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8043ff:	c1 e0 04             	shl    $0x4,%eax
  804402:	05 60 62 a4 00       	add    $0xa46260,%eax
  804407:	8b 10                	mov    (%eax),%edx
  804409:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80440c:	89 50 02             	mov    %edx,0x2(%eax)
  80440f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804412:	8b 40 02             	mov    0x2(%eax),%eax
  804415:	85 c0                	test   %eax,%eax
  804417:	74 16                	je     80442f <alloc_block+0x2f3>
  804419:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80441d:	c1 e0 04             	shl    $0x4,%eax
  804420:	05 60 62 a4 00       	add    $0xa46260,%eax
  804425:	8b 00                	mov    (%eax),%eax
  804427:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80442a:	89 50 06             	mov    %edx,0x6(%eax)
  80442d:	eb 12                	jmp    804441 <alloc_block+0x305>
  80442f:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  804433:	c1 e0 04             	shl    $0x4,%eax
  804436:	8d 90 64 62 a4 00    	lea    0xa46264(%eax),%edx
  80443c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80443f:	89 02                	mov    %eax,(%edx)
  804441:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  804445:	c1 e0 04             	shl    $0x4,%eax
  804448:	8d 90 60 62 a4 00    	lea    0xa46260(%eax),%edx
  80444e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804451:	89 02                	mov    %eax,(%edx)
  804453:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804456:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80445d:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  804461:	89 c2                	mov    %eax,%edx
  804463:	c1 e2 04             	shl    $0x4,%edx
  804466:	81 c2 6c 62 a4 00    	add    $0xa4626c,%edx
  80446c:	8b 12                	mov    (%edx),%edx
  80446e:	42                   	inc    %edx
  80446f:	c1 e0 04             	shl    $0x4,%eax
  804472:	05 6c 62 a4 00       	add    $0xa4626c,%eax
  804477:	89 10                	mov    %edx,(%eax)
	    block =left;
  804479:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80447c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  80447f:	8a 45 f6             	mov    -0xa(%ebp),%al
  804482:	3a 45 f7             	cmp    -0x9(%ebp),%al
  804485:	0f 87 12 ff ff ff    	ja     80439d <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  80448b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80448e:	8a 55 f7             	mov    -0x9(%ebp),%dl
  804491:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  804493:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804496:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  80449a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80449d:	83 c0 0a             	add    $0xa,%eax
}
  8044a0:	c9                   	leave  
  8044a1:	c3                   	ret    

008044a2 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  8044a2:	55                   	push   %ebp
  8044a3:	89 e5                	mov    %esp,%ebp
  8044a5:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  8044a8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8044ac:	0f 84 3c 02 00 00    	je     8046ee <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  8044b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8044b5:	83 e8 0a             	sub    $0xa,%eax
  8044b8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  8044bb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8044be:	8a 40 01             	mov    0x1(%eax),%al
  8044c1:	3c 01                	cmp    $0x1,%al
  8044c3:	0f 84 28 02 00 00    	je     8046f1 <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  8044c9:	e9 5b 01 00 00       	jmp    804629 <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  8044ce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8044d1:	8a 00                	mov    (%eax),%al
  8044d3:	0f b6 c0             	movzbl %al,%eax
  8044d6:	ba 01 00 00 00       	mov    $0x1,%edx
  8044db:	88 c1                	mov    %al,%cl
  8044dd:	d3 e2                	shl    %cl,%edx
  8044df:	89 d0                	mov    %edx,%eax
  8044e1:	89 c2                	mov    %eax,%edx
  8044e3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8044e6:	31 d0                	xor    %edx,%eax
  8044e8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  8044eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044ee:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  8044f1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8044f4:	8a 40 01             	mov    0x1(%eax),%al
  8044f7:	84 c0                	test   %al,%al
  8044f9:	0f 84 37 01 00 00    	je     804636 <free_block+0x194>
  8044ff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804502:	8a 10                	mov    (%eax),%dl
  804504:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804507:	8a 00                	mov    (%eax),%al
  804509:	38 c2                	cmp    %al,%dl
  80450b:	0f 85 25 01 00 00    	jne    804636 <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  804511:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  804515:	75 14                	jne    80452b <free_block+0x89>
  804517:	83 ec 04             	sub    $0x4,%esp
  80451a:	68 6f 5f 80 00       	push   $0x805f6f
  80451f:	6a 7a                	push   $0x7a
  804521:	68 57 5f 80 00       	push   $0x805f57
  804526:	e8 d3 d7 ff ff       	call   801cfe <_panic>
  80452b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80452e:	8b 40 02             	mov    0x2(%eax),%eax
  804531:	85 c0                	test   %eax,%eax
  804533:	74 11                	je     804546 <free_block+0xa4>
  804535:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804538:	8b 40 02             	mov    0x2(%eax),%eax
  80453b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80453e:	8b 52 06             	mov    0x6(%edx),%edx
  804541:	89 50 06             	mov    %edx,0x6(%eax)
  804544:	eb 19                	jmp    80455f <free_block+0xbd>
  804546:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804549:	8a 00                	mov    (%eax),%al
  80454b:	0f b6 d0             	movzbl %al,%edx
  80454e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804551:	8b 40 06             	mov    0x6(%eax),%eax
  804554:	c1 e2 04             	shl    $0x4,%edx
  804557:	81 c2 64 62 a4 00    	add    $0xa46264,%edx
  80455d:	89 02                	mov    %eax,(%edx)
  80455f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804562:	8b 40 06             	mov    0x6(%eax),%eax
  804565:	85 c0                	test   %eax,%eax
  804567:	74 11                	je     80457a <free_block+0xd8>
  804569:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80456c:	8b 40 06             	mov    0x6(%eax),%eax
  80456f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  804572:	8b 52 02             	mov    0x2(%edx),%edx
  804575:	89 50 02             	mov    %edx,0x2(%eax)
  804578:	eb 19                	jmp    804593 <free_block+0xf1>
  80457a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80457d:	8a 00                	mov    (%eax),%al
  80457f:	0f b6 d0             	movzbl %al,%edx
  804582:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804585:	8b 40 02             	mov    0x2(%eax),%eax
  804588:	c1 e2 04             	shl    $0x4,%edx
  80458b:	81 c2 60 62 a4 00    	add    $0xa46260,%edx
  804591:	89 02                	mov    %eax,(%edx)
  804593:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804596:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80459d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045a0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8045a7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045aa:	8a 00                	mov    (%eax),%al
  8045ac:	0f b6 c0             	movzbl %al,%eax
  8045af:	89 c2                	mov    %eax,%edx
  8045b1:	c1 e2 04             	shl    $0x4,%edx
  8045b4:	81 c2 6c 62 a4 00    	add    $0xa4626c,%edx
  8045ba:	8b 12                	mov    (%edx),%edx
  8045bc:	4a                   	dec    %edx
  8045bd:	c1 e0 04             	shl    $0x4,%eax
  8045c0:	05 6c 62 a4 00       	add    $0xa4626c,%eax
  8045c5:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  8045c7:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8045ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8045cd:	39 c2                	cmp    %eax,%edx
  8045cf:	73 15                	jae    8045e6 <free_block+0x144>
			block->level =0;
  8045d1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8045d4:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  8045d7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8045da:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  8045de:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045e1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8045e4:	eb 0d                	jmp    8045f3 <free_block+0x151>
		} else {
			buddy->level =0;
  8045e6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045e9:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  8045ec:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045ef:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  8045f3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8045f6:	8a 00                	mov    (%eax),%al
  8045f8:	3c 0b                	cmp    $0xb,%al
  8045fa:	75 20                	jne    80461c <free_block+0x17a>
			block->level =0;
  8045fc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8045ff:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  804602:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804605:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  804609:	83 ec 0c             	sub    $0xc,%esp
  80460c:	ff 75 f4             	pushl  -0xc(%ebp)
  80460f:	e8 23 e9 ff ff       	call   802f37 <delete_buddy_space>
  804614:	83 c4 10             	add    $0x10,%esp
			return;
  804617:	e9 d6 00 00 00       	jmp    8046f2 <free_block+0x250>
		}
		block->level++;
  80461c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80461f:	8a 00                	mov    (%eax),%al
  804621:	8d 50 01             	lea    0x1(%eax),%edx
  804624:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804627:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  804629:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80462c:	8a 00                	mov    (%eax),%al
  80462e:	3c 0b                	cmp    $0xb,%al
  804630:	0f 86 98 fe ff ff    	jbe    8044ce <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  804636:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804639:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  80463d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  804641:	75 17                	jne    80465a <free_block+0x1b8>
  804643:	83 ec 04             	sub    $0x4,%esp
  804646:	68 90 5f 80 00       	push   $0x805f90
  80464b:	68 8c 00 00 00       	push   $0x8c
  804650:	68 57 5f 80 00       	push   $0x805f57
  804655:	e8 a4 d6 ff ff       	call   801cfe <_panic>
  80465a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80465d:	8a 00                	mov    (%eax),%al
  80465f:	0f b6 c0             	movzbl %al,%eax
  804662:	c1 e0 04             	shl    $0x4,%eax
  804665:	05 64 62 a4 00       	add    $0xa46264,%eax
  80466a:	8b 10                	mov    (%eax),%edx
  80466c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80466f:	89 50 06             	mov    %edx,0x6(%eax)
  804672:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804675:	8b 40 06             	mov    0x6(%eax),%eax
  804678:	85 c0                	test   %eax,%eax
  80467a:	74 1a                	je     804696 <free_block+0x1f4>
  80467c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80467f:	8a 00                	mov    (%eax),%al
  804681:	0f b6 c0             	movzbl %al,%eax
  804684:	c1 e0 04             	shl    $0x4,%eax
  804687:	05 64 62 a4 00       	add    $0xa46264,%eax
  80468c:	8b 00                	mov    (%eax),%eax
  80468e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804691:	89 50 02             	mov    %edx,0x2(%eax)
  804694:	eb 16                	jmp    8046ac <free_block+0x20a>
  804696:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804699:	8a 00                	mov    (%eax),%al
  80469b:	0f b6 c0             	movzbl %al,%eax
  80469e:	c1 e0 04             	shl    $0x4,%eax
  8046a1:	8d 90 60 62 a4 00    	lea    0xa46260(%eax),%edx
  8046a7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8046aa:	89 02                	mov    %eax,(%edx)
  8046ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8046af:	8a 00                	mov    (%eax),%al
  8046b1:	0f b6 c0             	movzbl %al,%eax
  8046b4:	c1 e0 04             	shl    $0x4,%eax
  8046b7:	8d 90 64 62 a4 00    	lea    0xa46264(%eax),%edx
  8046bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8046c0:	89 02                	mov    %eax,(%edx)
  8046c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8046c5:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8046cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8046cf:	8a 00                	mov    (%eax),%al
  8046d1:	0f b6 c0             	movzbl %al,%eax
  8046d4:	89 c2                	mov    %eax,%edx
  8046d6:	c1 e2 04             	shl    $0x4,%edx
  8046d9:	81 c2 6c 62 a4 00    	add    $0xa4626c,%edx
  8046df:	8b 12                	mov    (%edx),%edx
  8046e1:	42                   	inc    %edx
  8046e2:	c1 e0 04             	shl    $0x4,%eax
  8046e5:	05 6c 62 a4 00       	add    $0xa4626c,%eax
  8046ea:	89 10                	mov    %edx,(%eax)
  8046ec:	eb 04                	jmp    8046f2 <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  8046ee:	90                   	nop
  8046ef:	eb 01                	jmp    8046f2 <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  8046f1:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  8046f2:	c9                   	leave  
  8046f3:	c3                   	ret    

008046f4 <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  8046f4:	55                   	push   %ebp
  8046f5:	89 e5                	mov    %esp,%ebp
  8046f7:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  8046fa:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8046fe:	75 13                	jne    804713 <realloc_block+0x1f>
  804700:	83 ec 0c             	sub    $0xc,%esp
  804703:	ff 75 0c             	pushl  0xc(%ebp)
  804706:	e8 31 fa ff ff       	call   80413c <alloc_block>
  80470b:	83 c4 10             	add    $0x10,%esp
  80470e:	e9 cb 01 00 00       	jmp    8048de <realloc_block+0x1ea>
	if (newSize == 0) {
  804713:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  804717:	75 18                	jne    804731 <realloc_block+0x3d>
		free_block(va);
  804719:	83 ec 0c             	sub    $0xc,%esp
  80471c:	ff 75 08             	pushl  0x8(%ebp)
  80471f:	e8 7e fd ff ff       	call   8044a2 <free_block>
  804724:	83 c4 10             	add    $0x10,%esp
		return NULL;
  804727:	b8 00 00 00 00       	mov    $0x0,%eax
  80472c:	e9 ad 01 00 00       	jmp    8048de <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  804731:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  804738:	76 0a                	jbe    804744 <realloc_block+0x50>
  80473a:	b8 00 00 00 00       	mov    $0x0,%eax
  80473f:	e9 9a 01 00 00       	jmp    8048de <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  804744:	8b 45 08             	mov    0x8(%ebp),%eax
  804747:	83 e8 0a             	sub    $0xa,%eax
  80474a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  80474d:	8b 45 0c             	mov    0xc(%ebp),%eax
  804750:	83 c0 0a             	add    $0xa,%eax
  804753:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  804756:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  80475a:	eb 07                	jmp    804763 <realloc_block+0x6f>
  80475c:	8a 45 f7             	mov    -0x9(%ebp),%al
  80475f:	40                   	inc    %eax
  804760:	88 45 f7             	mov    %al,-0x9(%ebp)
  804763:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  804767:	ba 01 00 00 00       	mov    $0x1,%edx
  80476c:	88 c1                	mov    %al,%cl
  80476e:	d3 e2                	shl    %cl,%edx
  804770:	89 d0                	mov    %edx,%eax
  804772:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  804775:	72 e5                	jb     80475c <realloc_block+0x68>
	if (newLevel <= block->level) {
  804777:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80477a:	8a 00                	mov    (%eax),%al
  80477c:	3a 45 f7             	cmp    -0x9(%ebp),%al
  80477f:	0f 82 02 01 00 00    	jb     804887 <realloc_block+0x193>
		while (block->level > newLevel) {
  804785:	e9 ea 00 00 00       	jmp    804874 <realloc_block+0x180>
			block->level--;
  80478a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80478d:	8a 00                	mov    (%eax),%al
  80478f:	8d 50 ff             	lea    -0x1(%eax),%edx
  804792:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804795:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  804797:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80479a:	8a 00                	mov    (%eax),%al
  80479c:	0f b6 c0             	movzbl %al,%eax
  80479f:	ba 01 00 00 00       	mov    $0x1,%edx
  8047a4:	88 c1                	mov    %al,%cl
  8047a6:	d3 e2                	shl    %cl,%edx
  8047a8:	89 d0                	mov    %edx,%eax
  8047aa:	89 c2                	mov    %eax,%edx
  8047ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8047af:	01 d0                	add    %edx,%eax
  8047b1:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  8047b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8047b7:	8a 10                	mov    (%eax),%dl
  8047b9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8047bc:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  8047be:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8047c1:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  8047c5:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8047c9:	75 17                	jne    8047e2 <realloc_block+0xee>
  8047cb:	83 ec 04             	sub    $0x4,%esp
  8047ce:	68 34 5f 80 00       	push   $0x805f34
  8047d3:	68 ab 00 00 00       	push   $0xab
  8047d8:	68 57 5f 80 00       	push   $0x805f57
  8047dd:	e8 1c d5 ff ff       	call   801cfe <_panic>
  8047e2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8047e5:	8a 00                	mov    (%eax),%al
  8047e7:	0f b6 c0             	movzbl %al,%eax
  8047ea:	c1 e0 04             	shl    $0x4,%eax
  8047ed:	05 60 62 a4 00       	add    $0xa46260,%eax
  8047f2:	8b 10                	mov    (%eax),%edx
  8047f4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8047f7:	89 50 02             	mov    %edx,0x2(%eax)
  8047fa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8047fd:	8b 40 02             	mov    0x2(%eax),%eax
  804800:	85 c0                	test   %eax,%eax
  804802:	74 1a                	je     80481e <realloc_block+0x12a>
  804804:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804807:	8a 00                	mov    (%eax),%al
  804809:	0f b6 c0             	movzbl %al,%eax
  80480c:	c1 e0 04             	shl    $0x4,%eax
  80480f:	05 60 62 a4 00       	add    $0xa46260,%eax
  804814:	8b 00                	mov    (%eax),%eax
  804816:	8b 55 e8             	mov    -0x18(%ebp),%edx
  804819:	89 50 06             	mov    %edx,0x6(%eax)
  80481c:	eb 16                	jmp    804834 <realloc_block+0x140>
  80481e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804821:	8a 00                	mov    (%eax),%al
  804823:	0f b6 c0             	movzbl %al,%eax
  804826:	c1 e0 04             	shl    $0x4,%eax
  804829:	8d 90 64 62 a4 00    	lea    0xa46264(%eax),%edx
  80482f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804832:	89 02                	mov    %eax,(%edx)
  804834:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804837:	8a 00                	mov    (%eax),%al
  804839:	0f b6 c0             	movzbl %al,%eax
  80483c:	c1 e0 04             	shl    $0x4,%eax
  80483f:	8d 90 60 62 a4 00    	lea    0xa46260(%eax),%edx
  804845:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804848:	89 02                	mov    %eax,(%edx)
  80484a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80484d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804854:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804857:	8a 00                	mov    (%eax),%al
  804859:	0f b6 c0             	movzbl %al,%eax
  80485c:	89 c2                	mov    %eax,%edx
  80485e:	c1 e2 04             	shl    $0x4,%edx
  804861:	81 c2 6c 62 a4 00    	add    $0xa4626c,%edx
  804867:	8b 12                	mov    (%edx),%edx
  804869:	42                   	inc    %edx
  80486a:	c1 e0 04             	shl    $0x4,%eax
  80486d:	05 6c 62 a4 00       	add    $0xa4626c,%eax
  804872:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  804874:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804877:	8a 00                	mov    (%eax),%al
  804879:	3a 45 f7             	cmp    -0x9(%ebp),%al
  80487c:	0f 87 08 ff ff ff    	ja     80478a <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  804882:	8b 45 08             	mov    0x8(%ebp),%eax
  804885:	eb 57                	jmp    8048de <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  804887:	83 ec 0c             	sub    $0xc,%esp
  80488a:	ff 75 0c             	pushl  0xc(%ebp)
  80488d:	e8 aa f8 ff ff       	call   80413c <alloc_block>
  804892:	83 c4 10             	add    $0x10,%esp
  804895:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  804898:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80489c:	75 07                	jne    8048a5 <realloc_block+0x1b1>
  80489e:	b8 00 00 00 00       	mov    $0x0,%eax
  8048a3:	eb 39                	jmp    8048de <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  8048a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048a8:	8a 00                	mov    (%eax),%al
  8048aa:	0f b6 c0             	movzbl %al,%eax
  8048ad:	ba 01 00 00 00       	mov    $0x1,%edx
  8048b2:	88 c1                	mov    %al,%cl
  8048b4:	d3 e2                	shl    %cl,%edx
  8048b6:	89 d0                	mov    %edx,%eax
  8048b8:	83 e8 0a             	sub    $0xa,%eax
  8048bb:	83 ec 04             	sub    $0x4,%esp
  8048be:	50                   	push   %eax
  8048bf:	ff 75 08             	pushl  0x8(%ebp)
  8048c2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8048c5:	e8 6c e0 ff ff       	call   802936 <memcpy>
  8048ca:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  8048cd:	83 ec 0c             	sub    $0xc,%esp
  8048d0:	ff 75 08             	pushl  0x8(%ebp)
  8048d3:	e8 ca fb ff ff       	call   8044a2 <free_block>
  8048d8:	83 c4 10             	add    $0x10,%esp
	return newVA;
  8048db:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  8048de:	c9                   	leave  
  8048df:	c3                   	ret    

008048e0 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  8048e0:	55                   	push   %ebp
  8048e1:	89 e5                	mov    %esp,%ebp
  8048e3:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  8048e6:	8b 55 08             	mov    0x8(%ebp),%edx
  8048e9:	89 d0                	mov    %edx,%eax
  8048eb:	c1 e0 02             	shl    $0x2,%eax
  8048ee:	01 d0                	add    %edx,%eax
  8048f0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8048f7:	01 d0                	add    %edx,%eax
  8048f9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  804900:	01 d0                	add    %edx,%eax
  804902:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  804909:	01 d0                	add    %edx,%eax
  80490b:	c1 e0 04             	shl    $0x4,%eax
  80490e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  804911:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  804918:	0f 31                	rdtsc  
  80491a:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80491d:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  804920:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804923:	8b 55 ec             	mov    -0x14(%ebp),%edx
  804926:	89 45 f0             	mov    %eax,-0x10(%ebp)
  804929:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  80492c:	eb 46                	jmp    804974 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  80492e:	0f 31                	rdtsc  
  804930:	89 45 d0             	mov    %eax,-0x30(%ebp)
  804933:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  804936:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804939:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80493c:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80493f:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  804942:	8b 55 e0             	mov    -0x20(%ebp),%edx
  804945:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804948:	29 c2                	sub    %eax,%edx
  80494a:	89 d0                	mov    %edx,%eax
  80494c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  80494f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804952:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804955:	89 d1                	mov    %edx,%ecx
  804957:	29 c1                	sub    %eax,%ecx
  804959:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80495c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80495f:	39 c2                	cmp    %eax,%edx
  804961:	0f 97 c0             	seta   %al
  804964:	0f b6 c0             	movzbl %al,%eax
  804967:	29 c1                	sub    %eax,%ecx
  804969:	89 c8                	mov    %ecx,%eax
  80496b:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  80496e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804971:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  804974:	8b 45 fc             	mov    -0x4(%ebp),%eax
  804977:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80497a:	72 b2                	jb     80492e <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  80497c:	90                   	nop
  80497d:	c9                   	leave  
  80497e:	c3                   	ret    

0080497f <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  80497f:	55                   	push   %ebp
  804980:	89 e5                	mov    %esp,%ebp
  804982:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  804985:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  80498c:	eb 03                	jmp    804991 <busy_wait+0x12>
  80498e:	ff 45 fc             	incl   -0x4(%ebp)
  804991:	8b 45 fc             	mov    -0x4(%ebp),%eax
  804994:	3b 45 08             	cmp    0x8(%ebp),%eax
  804997:	72 f5                	jb     80498e <busy_wait+0xf>
	return i;
  804999:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80499c:	c9                   	leave  
  80499d:	c3                   	ret    
  80499e:	66 90                	xchg   %ax,%ax

008049a0 <__udivdi3>:
  8049a0:	55                   	push   %ebp
  8049a1:	57                   	push   %edi
  8049a2:	56                   	push   %esi
  8049a3:	53                   	push   %ebx
  8049a4:	83 ec 1c             	sub    $0x1c,%esp
  8049a7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8049ab:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8049af:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8049b3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8049b7:	89 ca                	mov    %ecx,%edx
  8049b9:	89 f8                	mov    %edi,%eax
  8049bb:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8049bf:	85 f6                	test   %esi,%esi
  8049c1:	75 2d                	jne    8049f0 <__udivdi3+0x50>
  8049c3:	39 cf                	cmp    %ecx,%edi
  8049c5:	77 65                	ja     804a2c <__udivdi3+0x8c>
  8049c7:	89 fd                	mov    %edi,%ebp
  8049c9:	85 ff                	test   %edi,%edi
  8049cb:	75 0b                	jne    8049d8 <__udivdi3+0x38>
  8049cd:	b8 01 00 00 00       	mov    $0x1,%eax
  8049d2:	31 d2                	xor    %edx,%edx
  8049d4:	f7 f7                	div    %edi
  8049d6:	89 c5                	mov    %eax,%ebp
  8049d8:	31 d2                	xor    %edx,%edx
  8049da:	89 c8                	mov    %ecx,%eax
  8049dc:	f7 f5                	div    %ebp
  8049de:	89 c1                	mov    %eax,%ecx
  8049e0:	89 d8                	mov    %ebx,%eax
  8049e2:	f7 f5                	div    %ebp
  8049e4:	89 cf                	mov    %ecx,%edi
  8049e6:	89 fa                	mov    %edi,%edx
  8049e8:	83 c4 1c             	add    $0x1c,%esp
  8049eb:	5b                   	pop    %ebx
  8049ec:	5e                   	pop    %esi
  8049ed:	5f                   	pop    %edi
  8049ee:	5d                   	pop    %ebp
  8049ef:	c3                   	ret    
  8049f0:	39 ce                	cmp    %ecx,%esi
  8049f2:	77 28                	ja     804a1c <__udivdi3+0x7c>
  8049f4:	0f bd fe             	bsr    %esi,%edi
  8049f7:	83 f7 1f             	xor    $0x1f,%edi
  8049fa:	75 40                	jne    804a3c <__udivdi3+0x9c>
  8049fc:	39 ce                	cmp    %ecx,%esi
  8049fe:	72 0a                	jb     804a0a <__udivdi3+0x6a>
  804a00:	3b 44 24 08          	cmp    0x8(%esp),%eax
  804a04:	0f 87 9e 00 00 00    	ja     804aa8 <__udivdi3+0x108>
  804a0a:	b8 01 00 00 00       	mov    $0x1,%eax
  804a0f:	89 fa                	mov    %edi,%edx
  804a11:	83 c4 1c             	add    $0x1c,%esp
  804a14:	5b                   	pop    %ebx
  804a15:	5e                   	pop    %esi
  804a16:	5f                   	pop    %edi
  804a17:	5d                   	pop    %ebp
  804a18:	c3                   	ret    
  804a19:	8d 76 00             	lea    0x0(%esi),%esi
  804a1c:	31 ff                	xor    %edi,%edi
  804a1e:	31 c0                	xor    %eax,%eax
  804a20:	89 fa                	mov    %edi,%edx
  804a22:	83 c4 1c             	add    $0x1c,%esp
  804a25:	5b                   	pop    %ebx
  804a26:	5e                   	pop    %esi
  804a27:	5f                   	pop    %edi
  804a28:	5d                   	pop    %ebp
  804a29:	c3                   	ret    
  804a2a:	66 90                	xchg   %ax,%ax
  804a2c:	89 d8                	mov    %ebx,%eax
  804a2e:	f7 f7                	div    %edi
  804a30:	31 ff                	xor    %edi,%edi
  804a32:	89 fa                	mov    %edi,%edx
  804a34:	83 c4 1c             	add    $0x1c,%esp
  804a37:	5b                   	pop    %ebx
  804a38:	5e                   	pop    %esi
  804a39:	5f                   	pop    %edi
  804a3a:	5d                   	pop    %ebp
  804a3b:	c3                   	ret    
  804a3c:	bd 20 00 00 00       	mov    $0x20,%ebp
  804a41:	89 eb                	mov    %ebp,%ebx
  804a43:	29 fb                	sub    %edi,%ebx
  804a45:	89 f9                	mov    %edi,%ecx
  804a47:	d3 e6                	shl    %cl,%esi
  804a49:	89 c5                	mov    %eax,%ebp
  804a4b:	88 d9                	mov    %bl,%cl
  804a4d:	d3 ed                	shr    %cl,%ebp
  804a4f:	89 e9                	mov    %ebp,%ecx
  804a51:	09 f1                	or     %esi,%ecx
  804a53:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  804a57:	89 f9                	mov    %edi,%ecx
  804a59:	d3 e0                	shl    %cl,%eax
  804a5b:	89 c5                	mov    %eax,%ebp
  804a5d:	89 d6                	mov    %edx,%esi
  804a5f:	88 d9                	mov    %bl,%cl
  804a61:	d3 ee                	shr    %cl,%esi
  804a63:	89 f9                	mov    %edi,%ecx
  804a65:	d3 e2                	shl    %cl,%edx
  804a67:	8b 44 24 08          	mov    0x8(%esp),%eax
  804a6b:	88 d9                	mov    %bl,%cl
  804a6d:	d3 e8                	shr    %cl,%eax
  804a6f:	09 c2                	or     %eax,%edx
  804a71:	89 d0                	mov    %edx,%eax
  804a73:	89 f2                	mov    %esi,%edx
  804a75:	f7 74 24 0c          	divl   0xc(%esp)
  804a79:	89 d6                	mov    %edx,%esi
  804a7b:	89 c3                	mov    %eax,%ebx
  804a7d:	f7 e5                	mul    %ebp
  804a7f:	39 d6                	cmp    %edx,%esi
  804a81:	72 19                	jb     804a9c <__udivdi3+0xfc>
  804a83:	74 0b                	je     804a90 <__udivdi3+0xf0>
  804a85:	89 d8                	mov    %ebx,%eax
  804a87:	31 ff                	xor    %edi,%edi
  804a89:	e9 58 ff ff ff       	jmp    8049e6 <__udivdi3+0x46>
  804a8e:	66 90                	xchg   %ax,%ax
  804a90:	8b 54 24 08          	mov    0x8(%esp),%edx
  804a94:	89 f9                	mov    %edi,%ecx
  804a96:	d3 e2                	shl    %cl,%edx
  804a98:	39 c2                	cmp    %eax,%edx
  804a9a:	73 e9                	jae    804a85 <__udivdi3+0xe5>
  804a9c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  804a9f:	31 ff                	xor    %edi,%edi
  804aa1:	e9 40 ff ff ff       	jmp    8049e6 <__udivdi3+0x46>
  804aa6:	66 90                	xchg   %ax,%ax
  804aa8:	31 c0                	xor    %eax,%eax
  804aaa:	e9 37 ff ff ff       	jmp    8049e6 <__udivdi3+0x46>
  804aaf:	90                   	nop

00804ab0 <__umoddi3>:
  804ab0:	55                   	push   %ebp
  804ab1:	57                   	push   %edi
  804ab2:	56                   	push   %esi
  804ab3:	53                   	push   %ebx
  804ab4:	83 ec 1c             	sub    $0x1c,%esp
  804ab7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  804abb:	8b 74 24 34          	mov    0x34(%esp),%esi
  804abf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804ac3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  804ac7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804acb:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  804acf:	89 f3                	mov    %esi,%ebx
  804ad1:	89 fa                	mov    %edi,%edx
  804ad3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804ad7:	89 34 24             	mov    %esi,(%esp)
  804ada:	85 c0                	test   %eax,%eax
  804adc:	75 1a                	jne    804af8 <__umoddi3+0x48>
  804ade:	39 f7                	cmp    %esi,%edi
  804ae0:	0f 86 a2 00 00 00    	jbe    804b88 <__umoddi3+0xd8>
  804ae6:	89 c8                	mov    %ecx,%eax
  804ae8:	89 f2                	mov    %esi,%edx
  804aea:	f7 f7                	div    %edi
  804aec:	89 d0                	mov    %edx,%eax
  804aee:	31 d2                	xor    %edx,%edx
  804af0:	83 c4 1c             	add    $0x1c,%esp
  804af3:	5b                   	pop    %ebx
  804af4:	5e                   	pop    %esi
  804af5:	5f                   	pop    %edi
  804af6:	5d                   	pop    %ebp
  804af7:	c3                   	ret    
  804af8:	39 f0                	cmp    %esi,%eax
  804afa:	0f 87 ac 00 00 00    	ja     804bac <__umoddi3+0xfc>
  804b00:	0f bd e8             	bsr    %eax,%ebp
  804b03:	83 f5 1f             	xor    $0x1f,%ebp
  804b06:	0f 84 ac 00 00 00    	je     804bb8 <__umoddi3+0x108>
  804b0c:	bf 20 00 00 00       	mov    $0x20,%edi
  804b11:	29 ef                	sub    %ebp,%edi
  804b13:	89 fe                	mov    %edi,%esi
  804b15:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804b19:	89 e9                	mov    %ebp,%ecx
  804b1b:	d3 e0                	shl    %cl,%eax
  804b1d:	89 d7                	mov    %edx,%edi
  804b1f:	89 f1                	mov    %esi,%ecx
  804b21:	d3 ef                	shr    %cl,%edi
  804b23:	09 c7                	or     %eax,%edi
  804b25:	89 e9                	mov    %ebp,%ecx
  804b27:	d3 e2                	shl    %cl,%edx
  804b29:	89 14 24             	mov    %edx,(%esp)
  804b2c:	89 d8                	mov    %ebx,%eax
  804b2e:	d3 e0                	shl    %cl,%eax
  804b30:	89 c2                	mov    %eax,%edx
  804b32:	8b 44 24 08          	mov    0x8(%esp),%eax
  804b36:	d3 e0                	shl    %cl,%eax
  804b38:	89 44 24 04          	mov    %eax,0x4(%esp)
  804b3c:	8b 44 24 08          	mov    0x8(%esp),%eax
  804b40:	89 f1                	mov    %esi,%ecx
  804b42:	d3 e8                	shr    %cl,%eax
  804b44:	09 d0                	or     %edx,%eax
  804b46:	d3 eb                	shr    %cl,%ebx
  804b48:	89 da                	mov    %ebx,%edx
  804b4a:	f7 f7                	div    %edi
  804b4c:	89 d3                	mov    %edx,%ebx
  804b4e:	f7 24 24             	mull   (%esp)
  804b51:	89 c6                	mov    %eax,%esi
  804b53:	89 d1                	mov    %edx,%ecx
  804b55:	39 d3                	cmp    %edx,%ebx
  804b57:	0f 82 87 00 00 00    	jb     804be4 <__umoddi3+0x134>
  804b5d:	0f 84 91 00 00 00    	je     804bf4 <__umoddi3+0x144>
  804b63:	8b 54 24 04          	mov    0x4(%esp),%edx
  804b67:	29 f2                	sub    %esi,%edx
  804b69:	19 cb                	sbb    %ecx,%ebx
  804b6b:	89 d8                	mov    %ebx,%eax
  804b6d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804b71:	d3 e0                	shl    %cl,%eax
  804b73:	89 e9                	mov    %ebp,%ecx
  804b75:	d3 ea                	shr    %cl,%edx
  804b77:	09 d0                	or     %edx,%eax
  804b79:	89 e9                	mov    %ebp,%ecx
  804b7b:	d3 eb                	shr    %cl,%ebx
  804b7d:	89 da                	mov    %ebx,%edx
  804b7f:	83 c4 1c             	add    $0x1c,%esp
  804b82:	5b                   	pop    %ebx
  804b83:	5e                   	pop    %esi
  804b84:	5f                   	pop    %edi
  804b85:	5d                   	pop    %ebp
  804b86:	c3                   	ret    
  804b87:	90                   	nop
  804b88:	89 fd                	mov    %edi,%ebp
  804b8a:	85 ff                	test   %edi,%edi
  804b8c:	75 0b                	jne    804b99 <__umoddi3+0xe9>
  804b8e:	b8 01 00 00 00       	mov    $0x1,%eax
  804b93:	31 d2                	xor    %edx,%edx
  804b95:	f7 f7                	div    %edi
  804b97:	89 c5                	mov    %eax,%ebp
  804b99:	89 f0                	mov    %esi,%eax
  804b9b:	31 d2                	xor    %edx,%edx
  804b9d:	f7 f5                	div    %ebp
  804b9f:	89 c8                	mov    %ecx,%eax
  804ba1:	f7 f5                	div    %ebp
  804ba3:	89 d0                	mov    %edx,%eax
  804ba5:	e9 44 ff ff ff       	jmp    804aee <__umoddi3+0x3e>
  804baa:	66 90                	xchg   %ax,%ax
  804bac:	89 c8                	mov    %ecx,%eax
  804bae:	89 f2                	mov    %esi,%edx
  804bb0:	83 c4 1c             	add    $0x1c,%esp
  804bb3:	5b                   	pop    %ebx
  804bb4:	5e                   	pop    %esi
  804bb5:	5f                   	pop    %edi
  804bb6:	5d                   	pop    %ebp
  804bb7:	c3                   	ret    
  804bb8:	3b 04 24             	cmp    (%esp),%eax
  804bbb:	72 06                	jb     804bc3 <__umoddi3+0x113>
  804bbd:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804bc1:	77 0f                	ja     804bd2 <__umoddi3+0x122>
  804bc3:	89 f2                	mov    %esi,%edx
  804bc5:	29 f9                	sub    %edi,%ecx
  804bc7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804bcb:	89 14 24             	mov    %edx,(%esp)
  804bce:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804bd2:	8b 44 24 04          	mov    0x4(%esp),%eax
  804bd6:	8b 14 24             	mov    (%esp),%edx
  804bd9:	83 c4 1c             	add    $0x1c,%esp
  804bdc:	5b                   	pop    %ebx
  804bdd:	5e                   	pop    %esi
  804bde:	5f                   	pop    %edi
  804bdf:	5d                   	pop    %ebp
  804be0:	c3                   	ret    
  804be1:	8d 76 00             	lea    0x0(%esi),%esi
  804be4:	2b 04 24             	sub    (%esp),%eax
  804be7:	19 fa                	sbb    %edi,%edx
  804be9:	89 d1                	mov    %edx,%ecx
  804beb:	89 c6                	mov    %eax,%esi
  804bed:	e9 71 ff ff ff       	jmp    804b63 <__umoddi3+0xb3>
  804bf2:	66 90                	xchg   %ax,%ax
  804bf4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804bf8:	72 ea                	jb     804be4 <__umoddi3+0x134>
  804bfa:	89 d9                	mov    %ebx,%ecx
  804bfc:	e9 62 ff ff ff       	jmp    804b63 <__umoddi3+0xb3>
