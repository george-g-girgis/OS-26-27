
obj/user/tst_sharing_3:     file format elf32-i386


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
  800031:	e8 6c 1b 00 00       	call   801ba2 <libmain>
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
  800067:	e8 e1 3c 00 00       	call   803d4d <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 24 3d 00 00       	call   803d98 <sys_pf_calculate_allocated_pages>
  800074:	89 45 e8             	mov    %eax,-0x18(%ebp)
	char *byteArr;

	//Allocate the required size
	requestedSizes[index] = size ;
  800077:	8b 45 08             	mov    0x8(%ebp),%eax
  80007a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80007d:	89 14 85 60 71 80 00 	mov    %edx,0x807160(,%eax,4)
	uint32 expectedNumOfFrames = ROUNDUP(requestedSizes[index], PAGE_SIZE) / PAGE_SIZE ;
  800084:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  80008b:	8b 45 08             	mov    0x8(%ebp),%eax
  80008e:	8b 14 85 60 71 80 00 	mov    0x807160(,%eax,4),%edx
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
  8000b7:	8b 04 85 60 71 80 00 	mov    0x807160(,%eax,4),%eax
  8000be:	83 ec 0c             	sub    $0xc,%esp
  8000c1:	50                   	push   %eax
  8000c2:	e8 c3 2f 00 00       	call   80308a <malloc>
  8000c7:	83 c4 10             	add    $0x10,%esp
  8000ca:	89 c2                	mov    %eax,%edx
  8000cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8000cf:	89 14 85 20 70 80 00 	mov    %edx,0x807020(,%eax,4)
	}

	//Check allocation in RAM & Page File
	expectedNumOfFrames = expectedNumOfTables ;
  8000d6:	8b 45 14             	mov    0x14(%ebp),%eax
  8000d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 actualNumOfFrames = freeFrames - sys_calculate_free_frames();
  8000dc:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8000df:	e8 69 3c 00 00       	call   803d4d <sys_calculate_free_frames>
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
  800125:	68 80 4c 80 00       	push   $0x804c80
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 e8 1f 00 00       	call   802119 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 5f 3c 00 00       	call   803d98 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 fc 4c 80 00       	push   $0x804cfc
  800150:	6a 0c                	push   $0xc
  800152:	e8 c2 1f 00 00       	call   802119 <cprintf_colored>
  800157:	83 c4 10             	add    $0x10,%esp

	lastIndices[index] = (size)/sizeof(char) - 1;
  80015a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80015d:	48                   	dec    %eax
  80015e:	89 c2                	mov    %eax,%edx
  800160:	8b 45 08             	mov    0x8(%ebp),%eax
  800163:	89 14 85 c0 70 80 00 	mov    %edx,0x8070c0(,%eax,4)
	if (writeData)
  80016a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80016e:	0f 84 25 01 00 00    	je     800299 <allocSpaceInPageAlloc+0x240>
	{
		//Write in first & last pages
		freeFrames = sys_calculate_free_frames() ;
  800174:	e8 d4 3b 00 00       	call   803d4d <sys_calculate_free_frames>
  800179:	89 45 ec             	mov    %eax,-0x14(%ebp)
		byteArr = (char *) ptr_allocations[index];
  80017c:	8b 45 08             	mov    0x8(%ebp),%eax
  80017f:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800186:	89 45 d8             	mov    %eax,-0x28(%ebp)
		byteArr[0] = maxByte ;
  800189:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80018c:	c6 00 7f             	movb   $0x7f,(%eax)
		byteArr[lastIndices[index]] = maxByte ;
  80018f:	8b 45 08             	mov    0x8(%ebp),%eax
  800192:	8b 04 85 c0 70 80 00 	mov    0x8070c0(,%eax,4),%eax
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
  8001b9:	e8 8f 3b 00 00       	call   803d4d <sys_calculate_free_frames>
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
  8001f8:	68 74 4d 80 00       	push   $0x804d74
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 15 1f 00 00       	call   802119 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 8c 3b 00 00       	call   803d98 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 00 4e 80 00       	push   $0x804e00
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 e8 1e 00 00       	call   802119 <cprintf_colored>
  800231:	83 c4 10             	add    $0x10,%esp

		//Check WS
		uint32 expectedVAs[2] = { ROUNDDOWN((uint32)(&(byteArr[0])), PAGE_SIZE), ROUNDDOWN((uint32)(&(byteArr[lastIndices[index]])), PAGE_SIZE)} ;
  800234:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800237:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  80023a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80023d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800242:	89 45 c8             	mov    %eax,-0x38(%ebp)
  800245:	8b 45 08             	mov    0x8(%ebp),%eax
  800248:	8b 04 85 c0 70 80 00 	mov    0x8070c0(,%eax,4),%eax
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
  800270:	e8 63 3e 00 00       	call   8040d8 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 78 4e 80 00       	push   $0x804e78
  80028f:	6a 0c                	push   $0xc
  800291:	e8 83 1e 00 00       	call   802119 <cprintf_colored>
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
  8002ae:	e8 9a 3a 00 00       	call   803d4d <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 dd 3a 00 00       	call   803d98 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 75 2f 00 00       	call   803246 <free>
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
  8002eb:	8b 04 85 60 71 80 00 	mov    0x807160(,%eax,4),%eax
  8002f2:	3d 00 10 00 00       	cmp    $0x1000,%eax
  8002f7:	76 03                	jbe    8002fc <freeSpaceInPageAlloc+0x5b>
			expectedNumOfFrames++ ;
  8002f9:	ff 45 f0             	incl   -0x10(%ebp)
	}
	//Check allocation in RAM & Page File
	if ((usedDiskPages - sys_pf_calculate_allocated_pages()) != 0)
  8002fc:	e8 97 3a 00 00       	call   803d98 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 b0 4e 80 00       	push   $0x804eb0
  800318:	6a 0c                	push   $0xc
  80031a:	e8 fa 1d 00 00       	call   802119 <cprintf_colored>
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
  80032f:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800336:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 notExpectedVAs[2] = { ROUNDDOWN((uint32)(&(byteArr[0])), PAGE_SIZE), ROUNDDOWN((uint32)(&(byteArr[lastIndices[index]])), PAGE_SIZE)} ;
  800339:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80033c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80033f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800342:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800347:	89 45 c8             	mov    %eax,-0x38(%ebp)
  80034a:	8b 45 08             	mov    0x8(%ebp),%eax
  80034d:	8b 04 85 c0 70 80 00 	mov    0x8070c0(,%eax,4),%eax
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
  8003b4:	68 fc 4e 80 00       	push   $0x804efc
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 59 1d 00 00       	call   802119 <cprintf_colored>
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
  8003d8:	e8 fb 3c 00 00       	call   8040d8 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 38 4f 80 00       	push   $0x804f38
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 1b 1d 00 00       	call   802119 <cprintf_colored>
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
  800414:	68 70 4f 80 00       	push   $0x804f70
  800419:	6a 03                	push   $0x3
  80041b:	e8 f9 1c 00 00       	call   802119 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 5d 2c 00 00       	call   80308a <malloc>
  80042d:	83 c4 10             	add    $0x10,%esp
  800430:	89 45 ec             	mov    %eax,-0x14(%ebp)
		*dummy = 1;
  800433:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800436:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
	}

	uint32 expectedVA = ACTUAL_PAGE_ALLOC_START + PAGE_SIZE;
  80043c:	c7 45 e8 00 10 00 80 	movl   $0x80001000,-0x18(%ebp)
	totalRequestedSize = PAGE_SIZE;
  800443:	c7 05 48 72 a4 00 00 	movl   $0x1000,0xa47248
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
  800479:	68 bc 4f 80 00       	push   $0x804fbc
  80047e:	6a 03                	push   $0x3
  800480:	e8 94 1c 00 00       	call   802119 <cprintf_colored>
  800485:	83 c4 10             	add    $0x10,%esp
	{
		//4 MB - 4 KB
		allocIndex = 0;
  800488:	c7 05 50 72 a4 00 00 	movl   $0x0,0xa47250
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
  8004e4:	a1 48 72 a4 00       	mov    0xa47248,%eax
  8004e9:	01 d0                	add    %edx,%eax
  8004eb:	a3 48 72 a4 00       	mov    %eax,0xa47248
		expectedNumOfTables = 0;
  8004f0:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8004f7:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8004fa:	a1 50 72 a4 00       	mov    0xa47250,%eax
  8004ff:	52                   	push   %edx
  800500:	6a 01                	push   $0x1
  800502:	ff 75 e4             	pushl  -0x1c(%ebp)
  800505:	50                   	push   %eax
  800506:	e8 4e fb ff ff       	call   800059 <allocSpaceInPageAlloc>
  80050b:	83 c4 10             	add    $0x10,%esp
  80050e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800511:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800516:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  80051d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800520:	74 2f                	je     800551 <initial_page_allocations+0x14b>
  800522:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800529:	a1 50 72 a4 00       	mov    0xa47250,%eax
  80052e:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800535:	a1 50 72 a4 00       	mov    0xa47250,%eax
  80053a:	83 ec 0c             	sub    $0xc,%esp
  80053d:	52                   	push   %edx
  80053e:	ff 75 e8             	pushl  -0x18(%ebp)
  800541:	50                   	push   %eax
  800542:	68 ec 4f 80 00       	push   $0x804fec
  800547:	6a 0c                	push   $0xc
  800549:	e8 cb 1b 00 00       	call   802119 <cprintf_colored>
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
  800562:	c7 05 50 72 a4 00 01 	movl   $0x1,0xa47250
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
  8005be:	a1 48 72 a4 00       	mov    0xa47248,%eax
  8005c3:	01 d0                	add    %edx,%eax
  8005c5:	a3 48 72 a4 00       	mov    %eax,0xa47248
		expectedNumOfTables = 0;
  8005ca:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8005d1:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8005d4:	a1 50 72 a4 00       	mov    0xa47250,%eax
  8005d9:	52                   	push   %edx
  8005da:	6a 01                	push   $0x1
  8005dc:	ff 75 e4             	pushl  -0x1c(%ebp)
  8005df:	50                   	push   %eax
  8005e0:	e8 74 fa ff ff       	call   800059 <allocSpaceInPageAlloc>
  8005e5:	83 c4 10             	add    $0x10,%esp
  8005e8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8005eb:	a1 50 72 a4 00       	mov    0xa47250,%eax
  8005f0:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8005f7:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8005fa:	74 2f                	je     80062b <initial_page_allocations+0x225>
  8005fc:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800603:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800608:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  80060f:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800614:	83 ec 0c             	sub    $0xc,%esp
  800617:	52                   	push   %edx
  800618:	ff 75 e8             	pushl  -0x18(%ebp)
  80061b:	50                   	push   %eax
  80061c:	68 ec 4f 80 00       	push   $0x804fec
  800621:	6a 0c                	push   $0xc
  800623:	e8 f1 1a 00 00       	call   802119 <cprintf_colored>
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
  80063c:	c7 05 50 72 a4 00 02 	movl   $0x2,0xa47250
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
  800698:	a1 48 72 a4 00       	mov    0xa47248,%eax
  80069d:	01 d0                	add    %edx,%eax
  80069f:	a3 48 72 a4 00       	mov    %eax,0xa47248
		expectedNumOfTables = 1;
  8006a4:	c7 45 d0 01 00 00 00 	movl   $0x1,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8006ab:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8006ae:	a1 50 72 a4 00       	mov    0xa47250,%eax
  8006b3:	52                   	push   %edx
  8006b4:	6a 01                	push   $0x1
  8006b6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8006b9:	50                   	push   %eax
  8006ba:	e8 9a f9 ff ff       	call   800059 <allocSpaceInPageAlloc>
  8006bf:	83 c4 10             	add    $0x10,%esp
  8006c2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8006c5:	a1 50 72 a4 00       	mov    0xa47250,%eax
  8006ca:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8006d1:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8006d4:	74 2f                	je     800705 <initial_page_allocations+0x2ff>
  8006d6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8006dd:	a1 50 72 a4 00       	mov    0xa47250,%eax
  8006e2:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  8006e9:	a1 50 72 a4 00       	mov    0xa47250,%eax
  8006ee:	83 ec 0c             	sub    $0xc,%esp
  8006f1:	52                   	push   %edx
  8006f2:	ff 75 e8             	pushl  -0x18(%ebp)
  8006f5:	50                   	push   %eax
  8006f6:	68 ec 4f 80 00       	push   $0x804fec
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 17 1a 00 00       	call   802119 <cprintf_colored>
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
  800716:	c7 05 50 72 a4 00 03 	movl   $0x3,0xa47250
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
  800772:	a1 48 72 a4 00       	mov    0xa47248,%eax
  800777:	01 d0                	add    %edx,%eax
  800779:	a3 48 72 a4 00       	mov    %eax,0xa47248
		expectedNumOfTables = 1;
  80077e:	c7 45 d0 01 00 00 00 	movl   $0x1,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800785:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800788:	a1 50 72 a4 00       	mov    0xa47250,%eax
  80078d:	52                   	push   %edx
  80078e:	6a 01                	push   $0x1
  800790:	ff 75 e4             	pushl  -0x1c(%ebp)
  800793:	50                   	push   %eax
  800794:	e8 c0 f8 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800799:	83 c4 10             	add    $0x10,%esp
  80079c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  80079f:	a1 50 72 a4 00       	mov    0xa47250,%eax
  8007a4:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8007ab:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8007ae:	74 2f                	je     8007df <initial_page_allocations+0x3d9>
  8007b0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8007b7:	a1 50 72 a4 00       	mov    0xa47250,%eax
  8007bc:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  8007c3:	a1 50 72 a4 00       	mov    0xa47250,%eax
  8007c8:	83 ec 0c             	sub    $0xc,%esp
  8007cb:	52                   	push   %edx
  8007cc:	ff 75 e8             	pushl  -0x18(%ebp)
  8007cf:	50                   	push   %eax
  8007d0:	68 ec 4f 80 00       	push   $0x804fec
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 3d 19 00 00       	call   802119 <cprintf_colored>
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
  8007f0:	c7 05 50 72 a4 00 04 	movl   $0x4,0xa47250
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
  80084c:	a1 48 72 a4 00       	mov    0xa47248,%eax
  800851:	01 d0                	add    %edx,%eax
  800853:	a3 48 72 a4 00       	mov    %eax,0xa47248
		expectedNumOfTables = 0;
  800858:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  80085f:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800862:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800867:	52                   	push   %edx
  800868:	6a 01                	push   $0x1
  80086a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80086d:	50                   	push   %eax
  80086e:	e8 e6 f7 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800873:	83 c4 10             	add    $0x10,%esp
  800876:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800879:	a1 50 72 a4 00       	mov    0xa47250,%eax
  80087e:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800885:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800888:	74 2f                	je     8008b9 <initial_page_allocations+0x4b3>
  80088a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800891:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800896:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  80089d:	a1 50 72 a4 00       	mov    0xa47250,%eax
  8008a2:	83 ec 0c             	sub    $0xc,%esp
  8008a5:	52                   	push   %edx
  8008a6:	ff 75 e8             	pushl  -0x18(%ebp)
  8008a9:	50                   	push   %eax
  8008aa:	68 ec 4f 80 00       	push   $0x804fec
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 63 18 00 00       	call   802119 <cprintf_colored>
  8008b6:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  8008b9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8008bd:	74 04                	je     8008c3 <initial_page_allocations+0x4bd>
  8008bf:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  8008c3:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//1 MB
		allocIndex = 5;
  8008ca:	c7 05 50 72 a4 00 05 	movl   $0x5,0xa47250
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
  800926:	a1 48 72 a4 00       	mov    0xa47248,%eax
  80092b:	01 d0                	add    %edx,%eax
  80092d:	a3 48 72 a4 00       	mov    %eax,0xa47248
		expectedNumOfTables = 0;
  800932:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800939:	8b 55 d0             	mov    -0x30(%ebp),%edx
  80093c:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800941:	52                   	push   %edx
  800942:	6a 01                	push   $0x1
  800944:	ff 75 e4             	pushl  -0x1c(%ebp)
  800947:	50                   	push   %eax
  800948:	e8 0c f7 ff ff       	call   800059 <allocSpaceInPageAlloc>
  80094d:	83 c4 10             	add    $0x10,%esp
  800950:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800953:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800958:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  80095f:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800962:	74 2f                	je     800993 <initial_page_allocations+0x58d>
  800964:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80096b:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800970:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800977:	a1 50 72 a4 00       	mov    0xa47250,%eax
  80097c:	83 ec 0c             	sub    $0xc,%esp
  80097f:	52                   	push   %edx
  800980:	ff 75 e8             	pushl  -0x18(%ebp)
  800983:	50                   	push   %eax
  800984:	68 ec 4f 80 00       	push   $0x804fec
  800989:	6a 0c                	push   $0xc
  80098b:	e8 89 17 00 00       	call   802119 <cprintf_colored>
  800990:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  800993:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800997:	74 04                	je     80099d <initial_page_allocations+0x597>
  800999:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  80099d:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//1 MB
		allocIndex = 6;
  8009a4:	c7 05 50 72 a4 00 06 	movl   $0x6,0xa47250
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
  800a24:	a1 48 72 a4 00       	mov    0xa47248,%eax
  800a29:	01 d0                	add    %edx,%eax
  800a2b:	a3 48 72 a4 00       	mov    %eax,0xa47248
		expectedNumOfTables = 0;
  800a30:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800a37:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800a3a:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800a3f:	52                   	push   %edx
  800a40:	6a 01                	push   $0x1
  800a42:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a45:	50                   	push   %eax
  800a46:	e8 0e f6 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800a4b:	83 c4 10             	add    $0x10,%esp
  800a4e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800a51:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800a56:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800a5d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800a60:	74 2f                	je     800a91 <initial_page_allocations+0x68b>
  800a62:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a69:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800a6e:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800a75:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800a7a:	83 ec 0c             	sub    $0xc,%esp
  800a7d:	52                   	push   %edx
  800a7e:	ff 75 e8             	pushl  -0x18(%ebp)
  800a81:	50                   	push   %eax
  800a82:	68 ec 4f 80 00       	push   $0x804fec
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 8b 16 00 00       	call   802119 <cprintf_colored>
  800a8e:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  800a91:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800a95:	74 04                	je     800a9b <initial_page_allocations+0x695>
  800a97:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  800a9b:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//2 MB
		allocIndex = 7;
  800aa2:	c7 05 50 72 a4 00 07 	movl   $0x7,0xa47250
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
  800b22:	a1 48 72 a4 00       	mov    0xa47248,%eax
  800b27:	01 d0                	add    %edx,%eax
  800b29:	a3 48 72 a4 00       	mov    %eax,0xa47248
		expectedNumOfTables = 0;
  800b2e:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800b35:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800b38:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800b3d:	52                   	push   %edx
  800b3e:	6a 01                	push   $0x1
  800b40:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b43:	50                   	push   %eax
  800b44:	e8 10 f5 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800b49:	83 c4 10             	add    $0x10,%esp
  800b4c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800b4f:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800b54:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800b5b:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800b5e:	74 2f                	je     800b8f <initial_page_allocations+0x789>
  800b60:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800b67:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800b6c:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800b73:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800b78:	83 ec 0c             	sub    $0xc,%esp
  800b7b:	52                   	push   %edx
  800b7c:	ff 75 e8             	pushl  -0x18(%ebp)
  800b7f:	50                   	push   %eax
  800b80:	68 ec 4f 80 00       	push   $0x804fec
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 8d 15 00 00       	call   802119 <cprintf_colored>
  800b8c:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  800b8f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800b93:	74 04                	je     800b99 <initial_page_allocations+0x793>
  800b95:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  800b99:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//2 MB
		allocIndex = 8;
  800ba0:	c7 05 50 72 a4 00 08 	movl   $0x8,0xa47250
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
  800c20:	a1 48 72 a4 00       	mov    0xa47248,%eax
  800c25:	01 d0                	add    %edx,%eax
  800c27:	a3 48 72 a4 00       	mov    %eax,0xa47248
		expectedNumOfTables = 0;
  800c2c:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800c33:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800c36:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800c3b:	52                   	push   %edx
  800c3c:	6a 01                	push   $0x1
  800c3e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c41:	50                   	push   %eax
  800c42:	e8 12 f4 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800c47:	83 c4 10             	add    $0x10,%esp
  800c4a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800c4d:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800c52:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800c59:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800c5c:	74 2f                	je     800c8d <initial_page_allocations+0x887>
  800c5e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800c65:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800c6a:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800c71:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800c76:	83 ec 0c             	sub    $0xc,%esp
  800c79:	52                   	push   %edx
  800c7a:	ff 75 e8             	pushl  -0x18(%ebp)
  800c7d:	50                   	push   %eax
  800c7e:	68 ec 4f 80 00       	push   $0x804fec
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 8f 14 00 00       	call   802119 <cprintf_colored>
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
  800c9e:	c7 05 50 72 a4 00 09 	movl   $0x9,0xa47250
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
  800d1e:	a1 48 72 a4 00       	mov    0xa47248,%eax
  800d23:	01 d0                	add    %edx,%eax
  800d25:	a3 48 72 a4 00       	mov    %eax,0xa47248
			expectedNumOfTables = 0;
  800d2a:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800d31:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800d34:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800d39:	52                   	push   %edx
  800d3a:	6a 01                	push   $0x1
  800d3c:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d3f:	50                   	push   %eax
  800d40:	e8 14 f3 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800d45:	83 c4 10             	add    $0x10,%esp
  800d48:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800d4b:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800d50:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800d57:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800d5a:	74 2f                	je     800d8b <initial_page_allocations+0x985>
  800d5c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800d63:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800d68:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800d6f:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800d74:	83 ec 0c             	sub    $0xc,%esp
  800d77:	52                   	push   %edx
  800d78:	ff 75 e8             	pushl  -0x18(%ebp)
  800d7b:	50                   	push   %eax
  800d7c:	68 ec 4f 80 00       	push   $0x804fec
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 91 13 00 00       	call   802119 <cprintf_colored>
  800d88:	83 c4 20             	add    $0x20,%esp

			//5 KB
			allocIndex = 10;
  800d8b:	c7 05 50 72 a4 00 0a 	movl   $0xa,0xa47250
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
  800e0b:	a1 48 72 a4 00       	mov    0xa47248,%eax
  800e10:	01 d0                	add    %edx,%eax
  800e12:	a3 48 72 a4 00       	mov    %eax,0xa47248
			expectedNumOfTables = 0;
  800e17:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800e1e:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800e21:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800e26:	52                   	push   %edx
  800e27:	6a 01                	push   $0x1
  800e29:	ff 75 e4             	pushl  -0x1c(%ebp)
  800e2c:	50                   	push   %eax
  800e2d:	e8 27 f2 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800e32:	83 c4 10             	add    $0x10,%esp
  800e35:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800e38:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800e3d:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800e44:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800e47:	74 2f                	je     800e78 <initial_page_allocations+0xa72>
  800e49:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800e50:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800e55:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800e5c:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800e61:	83 ec 0c             	sub    $0xc,%esp
  800e64:	52                   	push   %edx
  800e65:	ff 75 e8             	pushl  -0x18(%ebp)
  800e68:	50                   	push   %eax
  800e69:	68 ec 4f 80 00       	push   $0x804fec
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 a4 12 00 00       	call   802119 <cprintf_colored>
  800e75:	83 c4 20             	add    $0x20,%esp

			//3 KB
			allocIndex = 11;
  800e78:	c7 05 50 72 a4 00 0b 	movl   $0xb,0xa47250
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
  800ef8:	a1 48 72 a4 00       	mov    0xa47248,%eax
  800efd:	01 d0                	add    %edx,%eax
  800eff:	a3 48 72 a4 00       	mov    %eax,0xa47248
			expectedNumOfTables = 0;
  800f04:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800f0b:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800f0e:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800f13:	52                   	push   %edx
  800f14:	6a 01                	push   $0x1
  800f16:	ff 75 e4             	pushl  -0x1c(%ebp)
  800f19:	50                   	push   %eax
  800f1a:	e8 3a f1 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800f1f:	83 c4 10             	add    $0x10,%esp
  800f22:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800f25:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800f2a:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800f31:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800f34:	74 2f                	je     800f65 <initial_page_allocations+0xb5f>
  800f36:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800f3d:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800f42:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800f49:	a1 50 72 a4 00       	mov    0xa47250,%eax
  800f4e:	83 ec 0c             	sub    $0xc,%esp
  800f51:	52                   	push   %edx
  800f52:	ff 75 e8             	pushl  -0x18(%ebp)
  800f55:	50                   	push   %eax
  800f56:	68 ec 4f 80 00       	push   $0x804fec
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 b7 11 00 00       	call   802119 <cprintf_colored>
  800f62:	83 c4 20             	add    $0x20,%esp

			//9 KB
			allocIndex = 12;
  800f65:	c7 05 50 72 a4 00 0c 	movl   $0xc,0xa47250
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
  800fe5:	a1 48 72 a4 00       	mov    0xa47248,%eax
  800fea:	01 d0                	add    %edx,%eax
  800fec:	a3 48 72 a4 00       	mov    %eax,0xa47248
			expectedNumOfTables = 0;
  800ff1:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800ff8:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800ffb:	a1 50 72 a4 00       	mov    0xa47250,%eax
  801000:	52                   	push   %edx
  801001:	6a 01                	push   $0x1
  801003:	ff 75 e4             	pushl  -0x1c(%ebp)
  801006:	50                   	push   %eax
  801007:	e8 4d f0 ff ff       	call   800059 <allocSpaceInPageAlloc>
  80100c:	83 c4 10             	add    $0x10,%esp
  80100f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801012:	a1 50 72 a4 00       	mov    0xa47250,%eax
  801017:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  80101e:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  801021:	74 2f                	je     801052 <initial_page_allocations+0xc4c>
  801023:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80102a:	a1 50 72 a4 00       	mov    0xa47250,%eax
  80102f:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  801036:	a1 50 72 a4 00       	mov    0xa47250,%eax
  80103b:	83 ec 0c             	sub    $0xc,%esp
  80103e:	52                   	push   %edx
  80103f:	ff 75 e8             	pushl  -0x18(%ebp)
  801042:	50                   	push   %eax
  801043:	68 ec 4f 80 00       	push   $0x804fec
  801048:	6a 0c                	push   $0xc
  80104a:	e8 ca 10 00 00       	call   802119 <cprintf_colored>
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
  801066:	68 3e 50 80 00       	push   $0x80503e
  80106b:	6a 03                	push   $0x3
  80106d:	e8 a7 10 00 00       	call   802119 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 72 a4 00 0d 	movl   $0xd,0xa47250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 c2 2c 00 00       	call   803d4d <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 02 2d 00 00       	call   803d98 <sys_pf_calculate_allocated_pages>
  801096:	89 85 08 ff ff ff    	mov    %eax,-0xf8(%ebp)
		uint32 restOfUHeap = (USER_HEAP_MAX - ACTUAL_PAGE_ALLOC_START) - (totalRequestedSize) ;
  80109c:	a1 48 72 a4 00       	mov    0xa47248,%eax
  8010a1:	ba 00 00 00 20       	mov    $0x20000000,%edx
  8010a6:	29 c2                	sub    %eax,%edx
  8010a8:	89 d0                	mov    %edx,%eax
  8010aa:	89 85 04 ff ff ff    	mov    %eax,-0xfc(%ebp)
		ptr_allocations[allocIndex] = malloc(restOfUHeap+1);
  8010b0:	8b 1d 50 72 a4 00    	mov    0xa47250,%ebx
  8010b6:	8b 85 04 ff ff ff    	mov    -0xfc(%ebp),%eax
  8010bc:	40                   	inc    %eax
  8010bd:	83 ec 0c             	sub    $0xc,%esp
  8010c0:	50                   	push   %eax
  8010c1:	e8 c4 1f 00 00       	call   80308a <malloc>
  8010c6:	83 c4 10             	add    $0x10,%esp
  8010c9:	89 04 9d 20 70 80 00 	mov    %eax,0x807020(,%ebx,4)
		if (ptr_allocations[allocIndex] != NULL) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.1 Allocating insufficient space: should return NULL\n", allocIndex); }
  8010d0:	a1 50 72 a4 00       	mov    0xa47250,%eax
  8010d5:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8010dc:	85 c0                	test   %eax,%eax
  8010de:	74 1f                	je     8010ff <initial_page_allocations+0xcf9>
  8010e0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8010e7:	a1 50 72 a4 00       	mov    0xa47250,%eax
  8010ec:	83 ec 04             	sub    $0x4,%esp
  8010ef:	50                   	push   %eax
  8010f0:	68 5c 50 80 00       	push   $0x80505c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 1d 10 00 00       	call   802119 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 94 2c 00 00       	call   803d98 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 72 a4 00       	mov    0xa47250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 98 50 80 00       	push   $0x805098
  801121:	6a 0c                	push   $0xc
  801123:	e8 f1 0f 00 00       	call   802119 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 1d 2c 00 00       	call   803d4d <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 72 a4 00       	mov    0xa47250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 08 51 80 00       	push   $0x805108
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 c5 0f 00 00       	call   802119 <cprintf_colored>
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
  80117e:	e8 07 1f 00 00       	call   80308a <malloc>
  801183:	83 c4 10             	add    $0x10,%esp
  801186:	89 45 ec             	mov    %eax,-0x14(%ebp)
		startBlockVAs[index] = va;
  801189:	8b 45 08             	mov    0x8(%ebp),%eax
  80118c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80118f:	89 14 85 00 72 80 00 	mov    %edx,0x807200(,%eax,4)
		levelOfEachAllocBlock[index] = level;
  801196:	8b 45 10             	mov    0x10(%ebp),%eax
  801199:	88 c2                	mov    %al,%dl
  80119b:	8b 45 08             	mov    0x8(%ebp),%eax
  80119e:	05 00 72 90 00       	add    $0x907200,%eax
  8011a3:	88 10                	mov    %dl,(%eax)
	}

	//fill the entire block
	for (int i = 0; i < size/2; ++i)
  8011a5:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8011ac:	eb 1a                	jmp    8011c8 <allocSpaceInBlockAlloc+0x5d>
	{
		startBlockVAs[index][i] = index;
  8011ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b1:	8b 14 85 00 72 80 00 	mov    0x807200(,%eax,4),%edx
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
  8011d9:	8b 04 85 00 72 94 00 	mov    0x947200(,%eax,4),%eax
  8011e0:	8d 50 01             	lea    0x1(%eax),%edx
  8011e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e6:	89 14 85 00 72 94 00 	mov    %edx,0x947200(,%eax,4)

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
  801225:	68 50 51 80 00       	push   $0x805150
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 e8 0e 00 00       	call   802119 <cprintf_colored>
  801231:	83 c4 20             	add    $0x20,%esp
	}

	//Check WS
	uint32 expectedVAs[1] = { ROUNDDOWN((uint32)(&(startBlockVAs[index][0])), PAGE_SIZE)} ;
  801234:	8b 45 08             	mov    0x8(%ebp),%eax
  801237:	8b 04 85 00 72 80 00 	mov    0x807200(,%eax,4),%eax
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
  801256:	e8 7d 2e 00 00       	call   8040d8 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 b0 51 80 00       	push   $0x8051b0
  801275:	6a 0c                	push   $0xc
  801277:	e8 9d 0e 00 00       	call   802119 <cprintf_colored>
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
  801292:	68 00 72 94 00       	push   $0x947200
  801297:	e8 17 17 00 00       	call   8029b3 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 72 94 00 00 	movl   $0x0,0x947230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 91 2a 00 00       	call   803d4d <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 d4 2a 00 00       	call   803d98 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 f4 51 80 00       	push   $0x8051f4
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 27 0e 00 00       	call   802119 <cprintf_colored>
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
  801339:	68 2c 52 80 00       	push   $0x80522c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 4b 52 80 00       	push   $0x80524b
  801348:	e8 d1 0a 00 00       	call   801e1e <_panic>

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
  801391:	68 68 52 80 00       	push   $0x805268
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 4b 52 80 00       	push   $0x80524b
  8013a0:	e8 79 0a 00 00       	call   801e1e <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 88 52 80 00       	push   $0x805288
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 65 0d 00 00       	call   802119 <cprintf_colored>
  8013b4:	83 c4 10             	add    $0x10,%esp
	uint32 numOfRemain32 = 0;
  8013b7:	c7 45 bc 00 00 00 00 	movl   $0x0,-0x44(%ebp)
	uint32 numOfRemain16 = 1;
  8013be:	c7 45 b8 01 00 00 00 	movl   $0x1,-0x48(%ebp)
	if (LIST_SIZE(&freeBlockLists[5]) != numOfRemain32 || LIST_SIZE(&freeBlockLists[4]) != numOfRemain16)
  8013c5:	a1 bc 72 a4 00       	mov    0xa472bc,%eax
  8013ca:	3b 45 bc             	cmp    -0x44(%ebp),%eax
  8013cd:	75 0a                	jne    8013d9 <initial_block_allocations+0x155>
  8013cf:	a1 ac 72 a4 00       	mov    0xa472ac,%eax
  8013d4:	3b 45 b8             	cmp    -0x48(%ebp),%eax
  8013d7:	74 19                	je     8013f2 <initial_block_allocations+0x16e>
	{
		is_correct = 0;
  8013d9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		cprintf_colored(TEXT_TESTERR_CLR, "initial allocation #1: unexpected list size! check boot-time allocation\n");
  8013e0:	83 ec 08             	sub    $0x8,%esp
  8013e3:	68 e0 52 80 00       	push   $0x8052e0
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 2a 0d 00 00       	call   802119 <cprintf_colored>
  8013ef:	83 c4 10             	add    $0x10,%esp
	}
	numOfAllocBlocksPerSize[4]++ ;
  8013f2:	a1 10 72 94 00       	mov    0x947210,%eax
  8013f7:	40                   	inc    %eax
  8013f8:	a3 10 72 94 00       	mov    %eax,0x947210
	numOfAllocBlocksPerSize[5]++ ;
  8013fd:	a1 14 72 94 00       	mov    0x947214,%eax
  801402:	40                   	inc    %eax
  801403:	a3 14 72 94 00       	mov    %eax,0x947214
	numOfAllocPages++;
  801408:	a1 30 72 94 00       	mov    0x947230,%eax
  80140d:	40                   	inc    %eax
  80140e:	a3 30 72 94 00       	mov    %eax,0x947230

	if (is_correct) eval += 10;
  801413:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801417:	74 04                	je     80141d <initial_block_allocations+0x199>
  801419:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
	//====================================================================//
	/*2: Allocate all remaining blocks from the current page*/
	{
		cprintf_colored(TEXT_cyan, "%~\n	1.2: Allocate all remaining blocks from the current page\n\n") ;
  80141d:	83 ec 08             	sub    $0x8,%esp
  801420:	68 2c 53 80 00       	push   $0x80532c
  801425:	6a 03                	push   $0x3
  801427:	e8 ed 0c 00 00       	call   802119 <cprintf_colored>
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
  80149f:	68 6c 53 80 00       	push   $0x80536c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 6e 0c 00 00       	call   802119 <cprintf_colored>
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
  8014e4:	a1 30 72 94 00       	mov    0x947230,%eax
  8014e9:	40                   	inc    %eax
  8014ea:	a3 30 72 94 00       	mov    %eax,0x947230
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
  801552:	a3 34 72 94 00       	mov    %eax,0x947234
	{
		cprintf_colored(TEXT_cyan, "%~	1.4: Check content of each block \n\n") ;
  801557:	83 ec 08             	sub    $0x8,%esp
  80155a:	68 c4 53 80 00       	push   $0x8053c4
  80155f:	6a 03                	push   $0x3
  801561:	e8 b3 0b 00 00       	call   802119 <cprintf_colored>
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
  801586:	05 00 72 90 00       	add    $0x907200,%eax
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
  8015ad:	8b 14 85 00 72 80 00 	mov    0x807200(,%eax,4),%edx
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
  8015fe:	68 eb 53 80 00       	push   $0x8053eb
  801603:	6a 0c                	push   $0xc
  801605:	e8 0f 0b 00 00       	call   802119 <cprintf_colored>
  80160a:	83 c4 10             	add    $0x10,%esp
	/*4: Check content of each block */
	numOfAllocBlocks = idx;
	{
		cprintf_colored(TEXT_cyan, "%~	1.4: Check content of each block \n\n") ;
		is_correct = 1;
		for (int b = 0; b < numOfAllocBlocks; ++b)
  80160d:	ff 45 d8             	incl   -0x28(%ebp)
  801610:	a1 34 72 94 00       	mov    0x947234,%eax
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
  80162b:	68 00 54 80 00       	push   $0x805400
  801630:	6a 03                	push   $0x3
  801632:	e8 e2 0a 00 00       	call   802119 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 4b 27 00 00       	call   803d98 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 2c 54 80 00       	push   $0x80542c
  801667:	6a 0c                	push   $0xc
  801669:	e8 ab 0a 00 00       	call   802119 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 d4 26 00 00       	call   803d4d <sys_calculate_free_frames>
  801679:	29 c3                	sub    %eax,%ebx
  80167b:	89 d8                	mov    %ebx,%eax
  80167d:	89 45 94             	mov    %eax,-0x6c(%ebp)
		int expected =(numOfAllocPages + expectedNumOfTables);
  801680:	a1 30 72 94 00       	mov    0x947230,%eax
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
  8016cd:	68 98 54 80 00       	push   $0x805498
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 40 0a 00 00       	call   802119 <cprintf_colored>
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

extern volatile bool printStats;

void
_main(void)
{
  8016ee:	55                   	push   %ebp
  8016ef:	89 e5                	mov    %esp,%ebp
  8016f1:	81 ec 88 00 00 00    	sub    $0x88,%esp
	printStats = 0;
  8016f7:	c7 05 00 70 80 00 00 	movl   $0x0,0x807000
  8016fe:	00 00 00 

	/*=================================================*/
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  801701:	a1 38 72 94 00       	mov    0x947238,%eax
  801706:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  80170c:	a1 38 72 94 00       	mov    0x947238,%eax
  801711:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  801717:	39 c2                	cmp    %eax,%edx
  801719:	72 14                	jb     80172f <_main+0x41>
			panic("InitialWSError1: Please increase the WS size");
  80171b:	83 ec 04             	sub    $0x4,%esp
  80171e:	68 f0 54 80 00       	push   $0x8054f0
  801723:	6a 11                	push   $0x11
  801725:	68 1d 55 80 00       	push   $0x80551d
  80172a:	e8 ef 06 00 00       	call   801e1e <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	cprintf_colored(TEXT_yellow, "%~************************************************\n");
  80172f:	83 ec 08             	sub    $0x8,%esp
  801732:	68 34 55 80 00       	push   $0x805534
  801737:	6a 0e                	push   $0xe
  801739:	e8 db 09 00 00       	call   802119 <cprintf_colored>
  80173e:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  801741:	83 ec 08             	sub    $0x8,%esp
  801744:	68 68 55 80 00       	push   $0x805568
  801749:	6a 0e                	push   $0xe
  80174b:	e8 c9 09 00 00       	call   802119 <cprintf_colored>
  801750:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~************************************************\n\n\n");
  801753:	83 ec 08             	sub    $0x8,%esp
  801756:	68 c4 55 80 00       	push   $0x8055c4
  80175b:	6a 0e                	push   $0xe
  80175d:	e8 b7 09 00 00       	call   802119 <cprintf_colored>
  801762:	83 c4 10             	add    $0x10,%esp

	int eval = 0;
  801765:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	uint32 pagealloc_start = ACTUAL_PAGE_ALLOC_START; //UHS + 32MB + 4KB
  80176c:	c7 45 e8 00 00 00 80 	movl   $0x80000000,-0x18(%ebp)
	int freeFrames, usedDiskPages ;

	uint32 *x, *y, *z ;
	cprintf_colored(TEXT_cyan, "\n%~STEP A: checking creation of shared object that is already exists... [20%] \n\n");
  801773:	83 ec 08             	sub    $0x8,%esp
  801776:	68 fc 55 80 00       	push   $0x8055fc
  80177b:	6a 03                	push   $0x3
  80177d:	e8 97 09 00 00       	call   802119 <cprintf_colored>
  801782:	83 c4 10             	add    $0x10,%esp
	bool is_correct = 1;
  801785:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	{
		int ret ;
		//int ret = sys_createSharedObject("x", PAGE_SIZE, 1, (void*)&x);
		x = smalloc("x", PAGE_SIZE, 1);
  80178c:	83 ec 04             	sub    $0x4,%esp
  80178f:	6a 01                	push   $0x1
  801791:	68 00 10 00 00       	push   $0x1000
  801796:	68 4d 56 80 00       	push   $0x80564d
  80179b:	e8 a3 1c 00 00       	call   803443 <smalloc>
  8017a0:	83 c4 10             	add    $0x10,%esp
  8017a3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  8017a6:	e8 a2 25 00 00       	call   803d4d <sys_calculate_free_frames>
  8017ab:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8017ae:	e8 e5 25 00 00       	call   803d98 <sys_pf_calculate_allocated_pages>
  8017b3:	89 45 dc             	mov    %eax,-0x24(%ebp)
		x = smalloc("x", PAGE_SIZE, 1);
  8017b6:	83 ec 04             	sub    $0x4,%esp
  8017b9:	6a 01                	push   $0x1
  8017bb:	68 00 10 00 00       	push   $0x1000
  8017c0:	68 4d 56 80 00       	push   $0x80564d
  8017c5:	e8 79 1c 00 00       	call   803443 <smalloc>
  8017ca:	83 c4 10             	add    $0x10,%esp
  8017cd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if (x != NULL) {is_correct = 0;
  8017d0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8017d4:	74 19                	je     8017ef <_main+0x101>
  8017d6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to create an already exists object and corresponding error is not returned!!");}
  8017dd:	83 ec 08             	sub    $0x8,%esp
  8017e0:	68 50 56 80 00       	push   $0x805650
  8017e5:	6a 0c                	push   $0xc
  8017e7:	e8 2d 09 00 00       	call   802119 <cprintf_colored>
  8017ec:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  8017ef:	e8 59 25 00 00       	call   803d4d <sys_calculate_free_frames>
  8017f4:	89 c2                	mov    %eax,%edx
  8017f6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8017f9:	39 c2                	cmp    %eax,%edx
  8017fb:	74 19                	je     801816 <_main+0x128>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong allocation: make sure that you don't allocate any memory if the shared object exists");}
  8017fd:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801804:	83 ec 08             	sub    $0x8,%esp
  801807:	68 a8 56 80 00       	push   $0x8056a8
  80180c:	6a 0c                	push   $0xc
  80180e:	e8 06 09 00 00       	call   802119 <cprintf_colored>
  801813:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801816:	e8 7d 25 00 00       	call   803d98 <sys_pf_calculate_allocated_pages>
  80181b:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80181e:	74 19                	je     801839 <_main+0x14b>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  801820:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801827:	83 ec 08             	sub    $0x8,%esp
  80182a:	68 08 57 80 00       	push   $0x805708
  80182f:	6a 0c                	push   $0xc
  801831:	e8 e3 08 00 00       	call   802119 <cprintf_colored>
  801836:	83 c4 10             	add    $0x10,%esp
	}
	if (is_correct)	eval+=20;
  801839:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80183d:	74 04                	je     801843 <_main+0x155>
  80183f:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)

	cprintf_colored(TEXT_cyan, "\n%~STEP B: checking getting shared object that is NOT exists... [40%]\n\n");
  801843:	83 ec 08             	sub    $0x8,%esp
  801846:	68 28 57 80 00       	push   $0x805728
  80184b:	6a 03                	push   $0x3
  80184d:	e8 c7 08 00 00       	call   802119 <cprintf_colored>
  801852:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
  801855:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	{
		int ret ;
		x = sget(myEnv->env_id, "xx");
  80185c:	a1 38 72 94 00       	mov    0x947238,%eax
  801861:	8b 00                	mov    (%eax),%eax
  801863:	83 ec 08             	sub    $0x8,%esp
  801866:	68 70 57 80 00       	push   $0x805770
  80186b:	50                   	push   %eax
  80186c:	e8 d9 1e 00 00       	call   80374a <sget>
  801871:	83 c4 10             	add    $0x10,%esp
  801874:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  801877:	e8 d1 24 00 00       	call   803d4d <sys_calculate_free_frames>
  80187c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  80187f:	e8 14 25 00 00       	call   803d98 <sys_pf_calculate_allocated_pages>
  801884:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (x != NULL)
  801887:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80188b:	74 19                	je     8018a6 <_main+0x1b8>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to get a NONE existing object and corresponding error is not returned!!");}
  80188d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801894:	83 ec 08             	sub    $0x8,%esp
  801897:	68 74 57 80 00       	push   $0x805774
  80189c:	6a 0c                	push   $0xc
  80189e:	e8 76 08 00 00       	call   802119 <cprintf_colored>
  8018a3:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  8018a6:	e8 a2 24 00 00       	call   803d4d <sys_calculate_free_frames>
  8018ab:	89 c2                	mov    %eax,%edx
  8018ad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018b0:	39 c2                	cmp    %eax,%edx
  8018b2:	74 19                	je     8018cd <_main+0x1df>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong get: make sure that you don't allocate any memory if the shared object not exists");}
  8018b4:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018bb:	83 ec 08             	sub    $0x8,%esp
  8018be:	68 c8 57 80 00       	push   $0x8057c8
  8018c3:	6a 0c                	push   $0xc
  8018c5:	e8 4f 08 00 00       	call   802119 <cprintf_colored>
  8018ca:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  8018cd:	e8 c6 24 00 00       	call   803d98 <sys_pf_calculate_allocated_pages>
  8018d2:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8018d5:	74 19                	je     8018f0 <_main+0x202>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  8018d7:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018de:	83 ec 08             	sub    $0x8,%esp
  8018e1:	68 08 57 80 00       	push   $0x805708
  8018e6:	6a 0c                	push   $0xc
  8018e8:	e8 2c 08 00 00       	call   802119 <cprintf_colored>
  8018ed:	83 c4 10             	add    $0x10,%esp
		if (is_correct)	eval+=20;
  8018f0:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8018f4:	74 04                	je     8018fa <_main+0x20c>
  8018f6:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
		is_correct = 1;
  8018fa:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		int size;
		int xID = sys_get_share_info(myEnv->env_id, "x", &size);
  801901:	a1 38 72 94 00       	mov    0x947238,%eax
  801906:	8b 00                	mov    (%eax),%eax
  801908:	89 c2                	mov    %eax,%edx
  80190a:	83 ec 04             	sub    $0x4,%esp
  80190d:	8d 45 c4             	lea    -0x3c(%ebp),%eax
  801910:	50                   	push   %eax
  801911:	68 4d 56 80 00       	push   $0x80564d
  801916:	52                   	push   %edx
  801917:	e8 33 25 00 00       	call   803e4f <sys_get_share_info>
  80191c:	83 c4 10             	add    $0x10,%esp
  80191f:	89 45 d8             	mov    %eax,-0x28(%ebp)
		int wrongID = xID & 0xfffffff1 ;
  801922:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801925:	83 e0 f1             	and    $0xfffffff1,%eax
  801928:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		ret = sys_get_shared_object(wrongID, (void*)x);
  80192b:	83 ec 08             	sub    $0x8,%esp
  80192e:	ff 75 e4             	pushl  -0x1c(%ebp)
  801931:	ff 75 d4             	pushl  -0x2c(%ebp)
  801934:	e8 34 25 00 00       	call   803e6d <sys_get_shared_object>
  801939:	83 c4 10             	add    $0x10,%esp
  80193c:	89 45 d0             	mov    %eax,-0x30(%ebp)

		freeFrames = sys_calculate_free_frames() ;
  80193f:	e8 09 24 00 00       	call   803d4d <sys_calculate_free_frames>
  801944:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801947:	e8 4c 24 00 00       	call   803d98 <sys_pf_calculate_allocated_pages>
  80194c:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_SHARED_MEM_NOT_EXISTS)
  80194f:	83 7d d0 ef          	cmpl   $0xffffffef,-0x30(%ebp)
  801953:	74 19                	je     80196e <_main+0x280>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to get a NONE existing object and corresponding error is not returned!!");}
  801955:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80195c:	83 ec 08             	sub    $0x8,%esp
  80195f:	68 74 57 80 00       	push   $0x805774
  801964:	6a 0c                	push   $0xc
  801966:	e8 ae 07 00 00       	call   802119 <cprintf_colored>
  80196b:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  80196e:	e8 da 23 00 00       	call   803d4d <sys_calculate_free_frames>
  801973:	89 c2                	mov    %eax,%edx
  801975:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801978:	39 c2                	cmp    %eax,%edx
  80197a:	74 19                	je     801995 <_main+0x2a7>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong get: make sure that you don't allocate any memory if the shared object not exists");}
  80197c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801983:	83 ec 08             	sub    $0x8,%esp
  801986:	68 c8 57 80 00       	push   $0x8057c8
  80198b:	6a 0c                	push   $0xc
  80198d:	e8 87 07 00 00       	call   802119 <cprintf_colored>
  801992:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801995:	e8 fe 23 00 00       	call   803d98 <sys_pf_calculate_allocated_pages>
  80199a:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80199d:	74 19                	je     8019b8 <_main+0x2ca>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  80199f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8019a6:	83 ec 08             	sub    $0x8,%esp
  8019a9:	68 08 57 80 00       	push   $0x805708
  8019ae:	6a 0c                	push   $0xc
  8019b0:	e8 64 07 00 00       	call   802119 <cprintf_colored>
  8019b5:	83 c4 10             	add    $0x10,%esp
		if (is_correct)	eval+=20;
  8019b8:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8019bc:	74 04                	je     8019c2 <_main+0x2d4>
  8019be:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
	}

	cprintf_colored(TEXT_cyan, "\n%~STEP C: checking the creation of shared object that exceeds the SHARED area limit... [20%]\n\n");
  8019c2:	83 ec 08             	sub    $0x8,%esp
  8019c5:	68 24 58 80 00       	push   $0x805824
  8019ca:	6a 03                	push   $0x3
  8019cc:	e8 48 07 00 00       	call   802119 <cprintf_colored>
  8019d1:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
  8019d4:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	{
		freeFrames = sys_calculate_free_frames() ;
  8019db:	e8 6d 23 00 00       	call   803d4d <sys_calculate_free_frames>
  8019e0:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8019e3:	e8 b0 23 00 00       	call   803d98 <sys_pf_calculate_allocated_pages>
  8019e8:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 size = USER_HEAP_MAX - pagealloc_start - PAGE_SIZE + 1;
  8019eb:	b8 01 f0 ff 9f       	mov    $0x9ffff001,%eax
  8019f0:	2b 45 e8             	sub    -0x18(%ebp),%eax
  8019f3:	89 45 cc             	mov    %eax,-0x34(%ebp)
		y = smalloc("y", size, 1);
  8019f6:	83 ec 04             	sub    $0x4,%esp
  8019f9:	6a 01                	push   $0x1
  8019fb:	ff 75 cc             	pushl  -0x34(%ebp)
  8019fe:	68 84 58 80 00       	push   $0x805884
  801a03:	e8 3b 1a 00 00       	call   803443 <smalloc>
  801a08:	83 c4 10             	add    $0x10,%esp
  801a0b:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (y != NULL)
  801a0e:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  801a12:	74 19                	je     801a2d <_main+0x33f>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to create a shared object that exceed the SHARED area limit and the corresponding error is not returned!!");}
  801a14:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a1b:	83 ec 08             	sub    $0x8,%esp
  801a1e:	68 88 58 80 00       	push   $0x805888
  801a23:	6a 0c                	push   $0xc
  801a25:	e8 ef 06 00 00       	call   802119 <cprintf_colored>
  801a2a:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  801a2d:	e8 1b 23 00 00       	call   803d4d <sys_calculate_free_frames>
  801a32:	89 c2                	mov    %eax,%edx
  801a34:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a37:	39 c2                	cmp    %eax,%edx
  801a39:	74 19                	je     801a54 <_main+0x366>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong allocation: make sure that you don't allocate any memory if the shared object exceed the SHARED area limit");}
  801a3b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a42:	83 ec 08             	sub    $0x8,%esp
  801a45:	68 fc 58 80 00       	push   $0x8058fc
  801a4a:	6a 0c                	push   $0xc
  801a4c:	e8 c8 06 00 00       	call   802119 <cprintf_colored>
  801a51:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801a54:	e8 3f 23 00 00       	call   803d98 <sys_pf_calculate_allocated_pages>
  801a59:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801a5c:	74 19                	je     801a77 <_main+0x389>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  801a5e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a65:	83 ec 08             	sub    $0x8,%esp
  801a68:	68 08 57 80 00       	push   $0x805708
  801a6d:	6a 0c                	push   $0xc
  801a6f:	e8 a5 06 00 00       	call   802119 <cprintf_colored>
  801a74:	83 c4 10             	add    $0x10,%esp
	}
	if (is_correct)	eval+=20;
  801a77:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801a7b:	74 04                	je     801a81 <_main+0x393>
  801a7d:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)

	cprintf_colored(TEXT_cyan, "\n%~STEP D: check exceeding the number of allowed share handles... [20%]\n\n");
  801a81:	83 ec 08             	sub    $0x8,%esp
  801a84:	68 70 59 80 00       	push   $0x805970
  801a89:	6a 03                	push   $0x3
  801a8b:	e8 89 06 00 00       	call   802119 <cprintf_colored>
  801a90:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
  801a93:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	{
		//Fill-up the share handles
		for (int i = 0; i < SHARE_MAX_HANDLES - 1; ++i)
  801a9a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801aa1:	eb 2b                	jmp    801ace <_main+0x3e0>
		{
			char name[NAMELEN] ;
			ltostr(i, name);
  801aa3:	83 ec 08             	sub    $0x8,%esp
  801aa6:	8d 45 84             	lea    -0x7c(%ebp),%eax
  801aa9:	50                   	push   %eax
  801aaa:	ff 75 ec             	pushl  -0x14(%ebp)
  801aad:	e8 68 12 00 00       	call   802d1a <ltostr>
  801ab2:	83 c4 10             	add    $0x10,%esp
			y = smalloc(name, 4, 1);
  801ab5:	83 ec 04             	sub    $0x4,%esp
  801ab8:	6a 01                	push   $0x1
  801aba:	6a 04                	push   $0x4
  801abc:	8d 45 84             	lea    -0x7c(%ebp),%eax
  801abf:	50                   	push   %eax
  801ac0:	e8 7e 19 00 00       	call   803443 <smalloc>
  801ac5:	83 c4 10             	add    $0x10,%esp
  801ac8:	89 45 c8             	mov    %eax,-0x38(%ebp)

	cprintf_colored(TEXT_cyan, "\n%~STEP D: check exceeding the number of allowed share handles... [20%]\n\n");
	is_correct = 1;
	{
		//Fill-up the share handles
		for (int i = 0; i < SHARE_MAX_HANDLES - 1; ++i)
  801acb:	ff 45 ec             	incl   -0x14(%ebp)
  801ace:	83 7d ec 1e          	cmpl   $0x1e,-0x14(%ebp)
  801ad2:	7e cf                	jle    801aa3 <_main+0x3b5>
		{
			char name[NAMELEN] ;
			ltostr(i, name);
			y = smalloc(name, 4, 1);
		}
		cprintf("free share handles = %d\n", LIST_SIZE(&(myEnv->shareHandles.share_handles_list)));
  801ad4:	a1 38 72 94 00       	mov    0x947238,%eax
  801ad9:	8b 80 24 0f 00 00    	mov    0xf24(%eax),%eax
  801adf:	83 ec 08             	sub    $0x8,%esp
  801ae2:	50                   	push   %eax
  801ae3:	68 ba 59 80 00       	push   $0x8059ba
  801ae8:	e8 ff 05 00 00       	call   8020ec <cprintf>
  801aed:	83 c4 10             	add    $0x10,%esp
		freeFrames = sys_calculate_free_frames() ;
  801af0:	e8 58 22 00 00       	call   803d4d <sys_calculate_free_frames>
  801af5:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801af8:	e8 9b 22 00 00       	call   803d98 <sys_pf_calculate_allocated_pages>
  801afd:	89 45 dc             	mov    %eax,-0x24(%ebp)
		y = smalloc("ExtraVar", 5, 1);
  801b00:	83 ec 04             	sub    $0x4,%esp
  801b03:	6a 01                	push   $0x1
  801b05:	6a 05                	push   $0x5
  801b07:	68 d3 59 80 00       	push   $0x8059d3
  801b0c:	e8 32 19 00 00       	call   803443 <smalloc>
  801b11:	83 c4 10             	add    $0x10,%esp
  801b14:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (y != NULL)
  801b17:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  801b1b:	74 19                	je     801b36 <_main+0x448>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to create a shared object that exceed the number of allowed share handles!!");}
  801b1d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b24:	83 ec 08             	sub    $0x8,%esp
  801b27:	68 dc 59 80 00       	push   $0x8059dc
  801b2c:	6a 0c                	push   $0xc
  801b2e:	e8 e6 05 00 00       	call   802119 <cprintf_colored>
  801b33:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  801b36:	e8 12 22 00 00       	call   803d4d <sys_calculate_free_frames>
  801b3b:	89 c2                	mov    %eax,%edx
  801b3d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b40:	39 c2                	cmp    %eax,%edx
  801b42:	74 19                	je     801b5d <_main+0x46f>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong allocation: make sure that you don't allocate any memory if the shared object exceed the # share handles");}
  801b44:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b4b:	83 ec 08             	sub    $0x8,%esp
  801b4e:	68 34 5a 80 00       	push   $0x805a34
  801b53:	6a 0c                	push   $0xc
  801b55:	e8 bf 05 00 00       	call   802119 <cprintf_colored>
  801b5a:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801b5d:	e8 36 22 00 00       	call   803d98 <sys_pf_calculate_allocated_pages>
  801b62:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b65:	74 19                	je     801b80 <_main+0x492>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  801b67:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b6e:	83 ec 08             	sub    $0x8,%esp
  801b71:	68 08 57 80 00       	push   $0x805708
  801b76:	6a 0c                	push   $0xc
  801b78:	e8 9c 05 00 00       	call   802119 <cprintf_colored>
  801b7d:	83 c4 10             	add    $0x10,%esp
	}
	if (is_correct)	eval+=20;
  801b80:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801b84:	74 04                	je     801b8a <_main+0x49c>
  801b86:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)

	cprintf_colored(TEXT_light_green, "%~\nTest of Shared Variables [Create & Get: Special Cases] completed. Eval = %d%%\n\n", eval);
  801b8a:	83 ec 04             	sub    $0x4,%esp
  801b8d:	ff 75 f4             	pushl  -0xc(%ebp)
  801b90:	68 a8 5a 80 00       	push   $0x805aa8
  801b95:	6a 0a                	push   $0xa
  801b97:	e8 7d 05 00 00       	call   802119 <cprintf_colored>
  801b9c:	83 c4 10             	add    $0x10,%esp

}
  801b9f:	90                   	nop
  801ba0:	c9                   	leave  
  801ba1:	c3                   	ret    

00801ba2 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801ba2:	55                   	push   %ebp
  801ba3:	89 e5                	mov    %esp,%ebp
  801ba5:	57                   	push   %edi
  801ba6:	56                   	push   %esi
  801ba7:	53                   	push   %ebx
  801ba8:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  801bae:	e8 62 23 00 00       	call   803f15 <sys_getenvindex>
  801bb3:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801bb6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801bb9:	89 d0                	mov    %edx,%eax
  801bbb:	c1 e0 03             	shl    $0x3,%eax
  801bbe:	01 d0                	add    %edx,%eax
  801bc0:	c1 e0 05             	shl    $0x5,%eax
  801bc3:	01 d0                	add    %edx,%eax
  801bc5:	c1 e0 04             	shl    $0x4,%eax
  801bc8:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801bcd:	a3 38 72 94 00       	mov    %eax,0x947238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801bd2:	a1 38 72 94 00       	mov    0x947238,%eax
  801bd7:	8a 40 10             	mov    0x10(%eax),%al
  801bda:	84 c0                	test   %al,%al
  801bdc:	74 0d                	je     801beb <libmain+0x49>
		binaryname = myEnv->prog_name;
  801bde:	a1 38 72 94 00       	mov    0x947238,%eax
  801be3:	83 c0 10             	add    $0x10,%eax
  801be6:	a3 04 70 80 00       	mov    %eax,0x807004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801beb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801bef:	7e 0a                	jle    801bfb <libmain+0x59>
		binaryname = argv[0];
  801bf1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf4:	8b 00                	mov    (%eax),%eax
  801bf6:	a3 04 70 80 00       	mov    %eax,0x807004

	// call user main routine
	_main(argc, argv);
  801bfb:	83 ec 08             	sub    $0x8,%esp
  801bfe:	ff 75 0c             	pushl  0xc(%ebp)
  801c01:	ff 75 08             	pushl  0x8(%ebp)
  801c04:	e8 e5 fa ff ff       	call   8016ee <_main>
  801c09:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801c0c:	a1 00 70 80 00       	mov    0x807000,%eax
  801c11:	85 c0                	test   %eax,%eax
  801c13:	0f 84 d3 01 00 00    	je     801dec <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801c19:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801c1f:	bb 77 5c 80 00       	mov    $0x805c77,%ebx
  801c24:	ba 0e 00 00 00       	mov    $0xe,%edx
  801c29:	89 c7                	mov    %eax,%edi
  801c2b:	89 de                	mov    %ebx,%esi
  801c2d:	89 d1                	mov    %edx,%ecx
  801c2f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801c31:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801c37:	b9 56 00 00 00       	mov    $0x56,%ecx
  801c3c:	b0 00                	mov    $0x0,%al
  801c3e:	89 d7                	mov    %edx,%edi
  801c40:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801c42:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801c49:	8d 45 d8             	lea    -0x28(%ebp),%eax
  801c4c:	83 ec 08             	sub    $0x8,%esp
  801c4f:	50                   	push   %eax
  801c50:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801c56:	50                   	push   %eax
  801c57:	e8 b9 24 00 00       	call   804115 <sys_utilities>
  801c5c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801c5f:	e8 39 20 00 00       	call   803c9d <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801c64:	83 ec 0c             	sub    $0xc,%esp
  801c67:	68 14 5b 80 00       	push   $0x805b14
  801c6c:	e8 7b 04 00 00       	call   8020ec <cprintf>
  801c71:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801c74:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c77:	85 c0                	test   %eax,%eax
  801c79:	74 58                	je     801cd3 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801c7b:	e8 b3 24 00 00       	call   804133 <sys_get_optimal_num_faults>
  801c80:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801c83:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801c89:	bb db 5c 80 00       	mov    $0x805cdb,%ebx
  801c8e:	ba 11 00 00 00       	mov    $0x11,%edx
  801c93:	89 c7                	mov    %eax,%edi
  801c95:	89 de                	mov    %ebx,%esi
  801c97:	89 d1                	mov    %edx,%ecx
  801c99:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801c9b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801c9e:	b9 53 00 00 00       	mov    $0x53,%ecx
  801ca3:	b0 00                	mov    $0x0,%al
  801ca5:	89 d7                	mov    %edx,%edi
  801ca7:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801ca9:	83 ec 08             	sub    $0x8,%esp
  801cac:	ff 75 dc             	pushl  -0x24(%ebp)
  801caf:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801cb5:	50                   	push   %eax
  801cb6:	e8 5a 24 00 00       	call   804115 <sys_utilities>
  801cbb:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801cbe:	83 ec 08             	sub    $0x8,%esp
  801cc1:	ff 75 dc             	pushl  -0x24(%ebp)
  801cc4:	68 3c 5b 80 00       	push   $0x805b3c
  801cc9:	e8 1e 04 00 00       	call   8020ec <cprintf>
  801cce:	83 c4 10             	add    $0x10,%esp
  801cd1:	eb 59                	jmp    801d2c <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801cd3:	a1 38 72 94 00       	mov    0x947238,%eax
  801cd8:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  801cde:	a1 38 72 94 00       	mov    0x947238,%eax
  801ce3:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801ce9:	83 ec 04             	sub    $0x4,%esp
  801cec:	52                   	push   %edx
  801ced:	50                   	push   %eax
  801cee:	68 60 5b 80 00       	push   $0x805b60
  801cf3:	e8 f4 03 00 00       	call   8020ec <cprintf>
  801cf8:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801cfb:	a1 38 72 94 00       	mov    0x947238,%eax
  801d00:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  801d06:	a1 38 72 94 00       	mov    0x947238,%eax
  801d0b:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  801d11:	a1 38 72 94 00       	mov    0x947238,%eax
  801d16:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  801d1c:	51                   	push   %ecx
  801d1d:	52                   	push   %edx
  801d1e:	50                   	push   %eax
  801d1f:	68 8c 5b 80 00       	push   $0x805b8c
  801d24:	e8 c3 03 00 00       	call   8020ec <cprintf>
  801d29:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801d2c:	a1 38 72 94 00       	mov    0x947238,%eax
  801d31:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801d37:	83 ec 08             	sub    $0x8,%esp
  801d3a:	50                   	push   %eax
  801d3b:	68 e9 5b 80 00       	push   $0x805be9
  801d40:	e8 a7 03 00 00       	call   8020ec <cprintf>
  801d45:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801d48:	83 ec 0c             	sub    $0xc,%esp
  801d4b:	68 02 5c 80 00       	push   $0x805c02
  801d50:	e8 97 03 00 00       	call   8020ec <cprintf>
  801d55:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801d58:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801d5f:	eb 28                	jmp    801d89 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801d61:	a1 38 72 94 00       	mov    0x947238,%eax
  801d66:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801d69:	81 c2 74 04 00 00    	add    $0x474,%edx
  801d6f:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801d72:	83 ec 04             	sub    $0x4,%esp
  801d75:	50                   	push   %eax
  801d76:	ff 75 e4             	pushl  -0x1c(%ebp)
  801d79:	68 1e 5c 80 00       	push   $0x805c1e
  801d7e:	e8 69 03 00 00       	call   8020ec <cprintf>
  801d83:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801d86:	ff 45 e4             	incl   -0x1c(%ebp)
  801d89:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  801d8d:	7e d2                	jle    801d61 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801d8f:	83 ec 0c             	sub    $0xc,%esp
  801d92:	68 2d 5c 80 00       	push   $0x805c2d
  801d97:	e8 50 03 00 00       	call   8020ec <cprintf>
  801d9c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801d9f:	a1 38 72 94 00       	mov    0x947238,%eax
  801da4:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801daa:	83 ec 08             	sub    $0x8,%esp
  801dad:	50                   	push   %eax
  801dae:	68 34 5c 80 00       	push   $0x805c34
  801db3:	e8 34 03 00 00       	call   8020ec <cprintf>
  801db8:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801dbb:	a1 38 72 94 00       	mov    0x947238,%eax
  801dc0:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  801dc6:	83 ec 08             	sub    $0x8,%esp
  801dc9:	50                   	push   %eax
  801dca:	68 54 5c 80 00       	push   $0x805c54
  801dcf:	e8 18 03 00 00       	call   8020ec <cprintf>
  801dd4:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801dd7:	83 ec 0c             	sub    $0xc,%esp
  801dda:	68 14 5b 80 00       	push   $0x805b14
  801ddf:	e8 08 03 00 00       	call   8020ec <cprintf>
  801de4:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801de7:	e8 cb 1e 00 00       	call   803cb7 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801dec:	e8 1f 00 00 00       	call   801e10 <exit>
}
  801df1:	90                   	nop
  801df2:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801df5:	5b                   	pop    %ebx
  801df6:	5e                   	pop    %esi
  801df7:	5f                   	pop    %edi
  801df8:	5d                   	pop    %ebp
  801df9:	c3                   	ret    

00801dfa <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801dfa:	55                   	push   %ebp
  801dfb:	89 e5                	mov    %esp,%ebp
  801dfd:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801e00:	83 ec 0c             	sub    $0xc,%esp
  801e03:	6a 00                	push   $0x0
  801e05:	e8 d7 20 00 00       	call   803ee1 <sys_destroy_env>
  801e0a:	83 c4 10             	add    $0x10,%esp
}
  801e0d:	90                   	nop
  801e0e:	c9                   	leave  
  801e0f:	c3                   	ret    

00801e10 <exit>:

void
exit(void)
{
  801e10:	55                   	push   %ebp
  801e11:	89 e5                	mov    %esp,%ebp
  801e13:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801e16:	e8 2c 21 00 00       	call   803f47 <sys_exit_env>
}
  801e1b:	90                   	nop
  801e1c:	c9                   	leave  
  801e1d:	c3                   	ret    

00801e1e <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801e1e:	55                   	push   %ebp
  801e1f:	89 e5                	mov    %esp,%ebp
  801e21:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801e24:	8d 45 10             	lea    0x10(%ebp),%eax
  801e27:	83 c0 04             	add    $0x4,%eax
  801e2a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801e2d:	a1 28 73 a4 00       	mov    0xa47328,%eax
  801e32:	85 c0                	test   %eax,%eax
  801e34:	74 16                	je     801e4c <_panic+0x2e>
		cprintf("%s: ", argv0);
  801e36:	a1 28 73 a4 00       	mov    0xa47328,%eax
  801e3b:	83 ec 08             	sub    $0x8,%esp
  801e3e:	50                   	push   %eax
  801e3f:	68 40 5d 80 00       	push   $0x805d40
  801e44:	e8 a3 02 00 00       	call   8020ec <cprintf>
  801e49:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801e4c:	a1 04 70 80 00       	mov    0x807004,%eax
  801e51:	83 ec 0c             	sub    $0xc,%esp
  801e54:	ff 75 0c             	pushl  0xc(%ebp)
  801e57:	ff 75 08             	pushl  0x8(%ebp)
  801e5a:	50                   	push   %eax
  801e5b:	68 48 5d 80 00       	push   $0x805d48
  801e60:	6a 74                	push   $0x74
  801e62:	e8 b2 02 00 00       	call   802119 <cprintf_colored>
  801e67:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801e6a:	8b 45 10             	mov    0x10(%ebp),%eax
  801e6d:	83 ec 08             	sub    $0x8,%esp
  801e70:	ff 75 f4             	pushl  -0xc(%ebp)
  801e73:	50                   	push   %eax
  801e74:	e8 04 02 00 00       	call   80207d <vcprintf>
  801e79:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801e7c:	83 ec 08             	sub    $0x8,%esp
  801e7f:	6a 00                	push   $0x0
  801e81:	68 70 5d 80 00       	push   $0x805d70
  801e86:	e8 f2 01 00 00       	call   80207d <vcprintf>
  801e8b:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801e8e:	e8 7d ff ff ff       	call   801e10 <exit>

	// should not return here
	while (1) ;
  801e93:	eb fe                	jmp    801e93 <_panic+0x75>

00801e95 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801e95:	55                   	push   %ebp
  801e96:	89 e5                	mov    %esp,%ebp
  801e98:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801e9b:	a1 38 72 94 00       	mov    0x947238,%eax
  801ea0:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801ea6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ea9:	39 c2                	cmp    %eax,%edx
  801eab:	74 14                	je     801ec1 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801ead:	83 ec 04             	sub    $0x4,%esp
  801eb0:	68 74 5d 80 00       	push   $0x805d74
  801eb5:	6a 26                	push   $0x26
  801eb7:	68 c0 5d 80 00       	push   $0x805dc0
  801ebc:	e8 5d ff ff ff       	call   801e1e <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801ec1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801ec8:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801ecf:	e9 c5 00 00 00       	jmp    801f99 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801ed4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ed7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ede:	8b 45 08             	mov    0x8(%ebp),%eax
  801ee1:	01 d0                	add    %edx,%eax
  801ee3:	8b 00                	mov    (%eax),%eax
  801ee5:	85 c0                	test   %eax,%eax
  801ee7:	75 08                	jne    801ef1 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801ee9:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801eec:	e9 a5 00 00 00       	jmp    801f96 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801ef1:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801ef8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801eff:	eb 69                	jmp    801f6a <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801f01:	a1 38 72 94 00       	mov    0x947238,%eax
  801f06:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801f0c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801f0f:	89 d0                	mov    %edx,%eax
  801f11:	01 c0                	add    %eax,%eax
  801f13:	01 d0                	add    %edx,%eax
  801f15:	c1 e0 03             	shl    $0x3,%eax
  801f18:	01 c8                	add    %ecx,%eax
  801f1a:	8a 40 04             	mov    0x4(%eax),%al
  801f1d:	84 c0                	test   %al,%al
  801f1f:	75 46                	jne    801f67 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801f21:	a1 38 72 94 00       	mov    0x947238,%eax
  801f26:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801f2c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801f2f:	89 d0                	mov    %edx,%eax
  801f31:	01 c0                	add    %eax,%eax
  801f33:	01 d0                	add    %edx,%eax
  801f35:	c1 e0 03             	shl    $0x3,%eax
  801f38:	01 c8                	add    %ecx,%eax
  801f3a:	8b 00                	mov    (%eax),%eax
  801f3c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801f3f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f42:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801f47:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801f49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f4c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801f53:	8b 45 08             	mov    0x8(%ebp),%eax
  801f56:	01 c8                	add    %ecx,%eax
  801f58:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801f5a:	39 c2                	cmp    %eax,%edx
  801f5c:	75 09                	jne    801f67 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801f5e:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801f65:	eb 15                	jmp    801f7c <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801f67:	ff 45 e8             	incl   -0x18(%ebp)
  801f6a:	a1 38 72 94 00       	mov    0x947238,%eax
  801f6f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801f75:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f78:	39 c2                	cmp    %eax,%edx
  801f7a:	77 85                	ja     801f01 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801f7c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801f80:	75 14                	jne    801f96 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801f82:	83 ec 04             	sub    $0x4,%esp
  801f85:	68 cc 5d 80 00       	push   $0x805dcc
  801f8a:	6a 3a                	push   $0x3a
  801f8c:	68 c0 5d 80 00       	push   $0x805dc0
  801f91:	e8 88 fe ff ff       	call   801e1e <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801f96:	ff 45 f0             	incl   -0x10(%ebp)
  801f99:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f9c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801f9f:	0f 8c 2f ff ff ff    	jl     801ed4 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801fa5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801fac:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801fb3:	eb 26                	jmp    801fdb <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801fb5:	a1 38 72 94 00       	mov    0x947238,%eax
  801fba:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801fc0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801fc3:	89 d0                	mov    %edx,%eax
  801fc5:	01 c0                	add    %eax,%eax
  801fc7:	01 d0                	add    %edx,%eax
  801fc9:	c1 e0 03             	shl    $0x3,%eax
  801fcc:	01 c8                	add    %ecx,%eax
  801fce:	8a 40 04             	mov    0x4(%eax),%al
  801fd1:	3c 01                	cmp    $0x1,%al
  801fd3:	75 03                	jne    801fd8 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801fd5:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801fd8:	ff 45 e0             	incl   -0x20(%ebp)
  801fdb:	a1 38 72 94 00       	mov    0x947238,%eax
  801fe0:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801fe6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fe9:	39 c2                	cmp    %eax,%edx
  801feb:	77 c8                	ja     801fb5 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801fed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ff0:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801ff3:	74 14                	je     802009 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801ff5:	83 ec 04             	sub    $0x4,%esp
  801ff8:	68 20 5e 80 00       	push   $0x805e20
  801ffd:	6a 44                	push   $0x44
  801fff:	68 c0 5d 80 00       	push   $0x805dc0
  802004:	e8 15 fe ff ff       	call   801e1e <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802009:	90                   	nop
  80200a:	c9                   	leave  
  80200b:	c3                   	ret    

0080200c <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80200c:	55                   	push   %ebp
  80200d:	89 e5                	mov    %esp,%ebp
  80200f:	53                   	push   %ebx
  802010:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  802013:	8b 45 0c             	mov    0xc(%ebp),%eax
  802016:	8b 00                	mov    (%eax),%eax
  802018:	8d 48 01             	lea    0x1(%eax),%ecx
  80201b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80201e:	89 0a                	mov    %ecx,(%edx)
  802020:	8b 55 08             	mov    0x8(%ebp),%edx
  802023:	88 d1                	mov    %dl,%cl
  802025:	8b 55 0c             	mov    0xc(%ebp),%edx
  802028:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80202c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80202f:	8b 00                	mov    (%eax),%eax
  802031:	3d ff 00 00 00       	cmp    $0xff,%eax
  802036:	75 30                	jne    802068 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  802038:	8b 15 2c 73 a4 00    	mov    0xa4732c,%edx
  80203e:	a0 40 72 a4 00       	mov    0xa47240,%al
  802043:	0f b6 c0             	movzbl %al,%eax
  802046:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  802049:	8b 09                	mov    (%ecx),%ecx
  80204b:	89 cb                	mov    %ecx,%ebx
  80204d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  802050:	83 c1 08             	add    $0x8,%ecx
  802053:	52                   	push   %edx
  802054:	50                   	push   %eax
  802055:	53                   	push   %ebx
  802056:	51                   	push   %ecx
  802057:	e8 fd 1b 00 00       	call   803c59 <sys_cputs>
  80205c:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80205f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802062:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  802068:	8b 45 0c             	mov    0xc(%ebp),%eax
  80206b:	8b 40 04             	mov    0x4(%eax),%eax
  80206e:	8d 50 01             	lea    0x1(%eax),%edx
  802071:	8b 45 0c             	mov    0xc(%ebp),%eax
  802074:	89 50 04             	mov    %edx,0x4(%eax)
}
  802077:	90                   	nop
  802078:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80207b:	c9                   	leave  
  80207c:	c3                   	ret    

0080207d <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80207d:	55                   	push   %ebp
  80207e:	89 e5                	mov    %esp,%ebp
  802080:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  802086:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80208d:	00 00 00 
	b.cnt = 0;
  802090:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  802097:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80209a:	ff 75 0c             	pushl  0xc(%ebp)
  80209d:	ff 75 08             	pushl  0x8(%ebp)
  8020a0:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8020a6:	50                   	push   %eax
  8020a7:	68 0c 20 80 00       	push   $0x80200c
  8020ac:	e8 5a 02 00 00       	call   80230b <vprintfmt>
  8020b1:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8020b4:	8b 15 2c 73 a4 00    	mov    0xa4732c,%edx
  8020ba:	a0 40 72 a4 00       	mov    0xa47240,%al
  8020bf:	0f b6 c0             	movzbl %al,%eax
  8020c2:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8020c8:	52                   	push   %edx
  8020c9:	50                   	push   %eax
  8020ca:	51                   	push   %ecx
  8020cb:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8020d1:	83 c0 08             	add    $0x8,%eax
  8020d4:	50                   	push   %eax
  8020d5:	e8 7f 1b 00 00       	call   803c59 <sys_cputs>
  8020da:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8020dd:	c6 05 40 72 a4 00 00 	movb   $0x0,0xa47240
	return b.cnt;
  8020e4:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8020ea:	c9                   	leave  
  8020eb:	c3                   	ret    

008020ec <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8020ec:	55                   	push   %ebp
  8020ed:	89 e5                	mov    %esp,%ebp
  8020ef:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8020f2:	c6 05 40 72 a4 00 01 	movb   $0x1,0xa47240
	va_start(ap, fmt);
  8020f9:	8d 45 0c             	lea    0xc(%ebp),%eax
  8020fc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8020ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802102:	83 ec 08             	sub    $0x8,%esp
  802105:	ff 75 f4             	pushl  -0xc(%ebp)
  802108:	50                   	push   %eax
  802109:	e8 6f ff ff ff       	call   80207d <vcprintf>
  80210e:	83 c4 10             	add    $0x10,%esp
  802111:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  802114:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802117:	c9                   	leave  
  802118:	c3                   	ret    

00802119 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  802119:	55                   	push   %ebp
  80211a:	89 e5                	mov    %esp,%ebp
  80211c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80211f:	c6 05 40 72 a4 00 01 	movb   $0x1,0xa47240
	curTextClr = (textClr << 8) ; //set text color by the given value
  802126:	8b 45 08             	mov    0x8(%ebp),%eax
  802129:	c1 e0 08             	shl    $0x8,%eax
  80212c:	a3 2c 73 a4 00       	mov    %eax,0xa4732c
	va_start(ap, fmt);
  802131:	8d 45 0c             	lea    0xc(%ebp),%eax
  802134:	83 c0 04             	add    $0x4,%eax
  802137:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80213a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80213d:	83 ec 08             	sub    $0x8,%esp
  802140:	ff 75 f4             	pushl  -0xc(%ebp)
  802143:	50                   	push   %eax
  802144:	e8 34 ff ff ff       	call   80207d <vcprintf>
  802149:	83 c4 10             	add    $0x10,%esp
  80214c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80214f:	c7 05 2c 73 a4 00 00 	movl   $0x700,0xa4732c
  802156:	07 00 00 

	return cnt;
  802159:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80215c:	c9                   	leave  
  80215d:	c3                   	ret    

0080215e <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80215e:	55                   	push   %ebp
  80215f:	89 e5                	mov    %esp,%ebp
  802161:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  802164:	e8 34 1b 00 00       	call   803c9d <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  802169:	8d 45 0c             	lea    0xc(%ebp),%eax
  80216c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80216f:	8b 45 08             	mov    0x8(%ebp),%eax
  802172:	83 ec 08             	sub    $0x8,%esp
  802175:	ff 75 f4             	pushl  -0xc(%ebp)
  802178:	50                   	push   %eax
  802179:	e8 ff fe ff ff       	call   80207d <vcprintf>
  80217e:	83 c4 10             	add    $0x10,%esp
  802181:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  802184:	e8 2e 1b 00 00       	call   803cb7 <sys_unlock_cons>
	return cnt;
  802189:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80218c:	c9                   	leave  
  80218d:	c3                   	ret    

0080218e <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80218e:	55                   	push   %ebp
  80218f:	89 e5                	mov    %esp,%ebp
  802191:	53                   	push   %ebx
  802192:	83 ec 14             	sub    $0x14,%esp
  802195:	8b 45 10             	mov    0x10(%ebp),%eax
  802198:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80219b:	8b 45 14             	mov    0x14(%ebp),%eax
  80219e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8021a1:	8b 45 18             	mov    0x18(%ebp),%eax
  8021a4:	ba 00 00 00 00       	mov    $0x0,%edx
  8021a9:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8021ac:	77 55                	ja     802203 <printnum+0x75>
  8021ae:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8021b1:	72 05                	jb     8021b8 <printnum+0x2a>
  8021b3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8021b6:	77 4b                	ja     802203 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8021b8:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8021bb:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8021be:	8b 45 18             	mov    0x18(%ebp),%eax
  8021c1:	ba 00 00 00 00       	mov    $0x0,%edx
  8021c6:	52                   	push   %edx
  8021c7:	50                   	push   %eax
  8021c8:	ff 75 f4             	pushl  -0xc(%ebp)
  8021cb:	ff 75 f0             	pushl  -0x10(%ebp)
  8021ce:	e8 2d 28 00 00       	call   804a00 <__udivdi3>
  8021d3:	83 c4 10             	add    $0x10,%esp
  8021d6:	83 ec 04             	sub    $0x4,%esp
  8021d9:	ff 75 20             	pushl  0x20(%ebp)
  8021dc:	53                   	push   %ebx
  8021dd:	ff 75 18             	pushl  0x18(%ebp)
  8021e0:	52                   	push   %edx
  8021e1:	50                   	push   %eax
  8021e2:	ff 75 0c             	pushl  0xc(%ebp)
  8021e5:	ff 75 08             	pushl  0x8(%ebp)
  8021e8:	e8 a1 ff ff ff       	call   80218e <printnum>
  8021ed:	83 c4 20             	add    $0x20,%esp
  8021f0:	eb 1a                	jmp    80220c <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8021f2:	83 ec 08             	sub    $0x8,%esp
  8021f5:	ff 75 0c             	pushl  0xc(%ebp)
  8021f8:	ff 75 20             	pushl  0x20(%ebp)
  8021fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8021fe:	ff d0                	call   *%eax
  802200:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  802203:	ff 4d 1c             	decl   0x1c(%ebp)
  802206:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80220a:	7f e6                	jg     8021f2 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80220c:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80220f:	bb 00 00 00 00       	mov    $0x0,%ebx
  802214:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802217:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80221a:	53                   	push   %ebx
  80221b:	51                   	push   %ecx
  80221c:	52                   	push   %edx
  80221d:	50                   	push   %eax
  80221e:	e8 ed 28 00 00       	call   804b10 <__umoddi3>
  802223:	83 c4 10             	add    $0x10,%esp
  802226:	05 94 60 80 00       	add    $0x806094,%eax
  80222b:	8a 00                	mov    (%eax),%al
  80222d:	0f be c0             	movsbl %al,%eax
  802230:	83 ec 08             	sub    $0x8,%esp
  802233:	ff 75 0c             	pushl  0xc(%ebp)
  802236:	50                   	push   %eax
  802237:	8b 45 08             	mov    0x8(%ebp),%eax
  80223a:	ff d0                	call   *%eax
  80223c:	83 c4 10             	add    $0x10,%esp
}
  80223f:	90                   	nop
  802240:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802243:	c9                   	leave  
  802244:	c3                   	ret    

00802245 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  802245:	55                   	push   %ebp
  802246:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802248:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80224c:	7e 1c                	jle    80226a <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80224e:	8b 45 08             	mov    0x8(%ebp),%eax
  802251:	8b 00                	mov    (%eax),%eax
  802253:	8d 50 08             	lea    0x8(%eax),%edx
  802256:	8b 45 08             	mov    0x8(%ebp),%eax
  802259:	89 10                	mov    %edx,(%eax)
  80225b:	8b 45 08             	mov    0x8(%ebp),%eax
  80225e:	8b 00                	mov    (%eax),%eax
  802260:	83 e8 08             	sub    $0x8,%eax
  802263:	8b 50 04             	mov    0x4(%eax),%edx
  802266:	8b 00                	mov    (%eax),%eax
  802268:	eb 40                	jmp    8022aa <getuint+0x65>
	else if (lflag)
  80226a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80226e:	74 1e                	je     80228e <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802270:	8b 45 08             	mov    0x8(%ebp),%eax
  802273:	8b 00                	mov    (%eax),%eax
  802275:	8d 50 04             	lea    0x4(%eax),%edx
  802278:	8b 45 08             	mov    0x8(%ebp),%eax
  80227b:	89 10                	mov    %edx,(%eax)
  80227d:	8b 45 08             	mov    0x8(%ebp),%eax
  802280:	8b 00                	mov    (%eax),%eax
  802282:	83 e8 04             	sub    $0x4,%eax
  802285:	8b 00                	mov    (%eax),%eax
  802287:	ba 00 00 00 00       	mov    $0x0,%edx
  80228c:	eb 1c                	jmp    8022aa <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80228e:	8b 45 08             	mov    0x8(%ebp),%eax
  802291:	8b 00                	mov    (%eax),%eax
  802293:	8d 50 04             	lea    0x4(%eax),%edx
  802296:	8b 45 08             	mov    0x8(%ebp),%eax
  802299:	89 10                	mov    %edx,(%eax)
  80229b:	8b 45 08             	mov    0x8(%ebp),%eax
  80229e:	8b 00                	mov    (%eax),%eax
  8022a0:	83 e8 04             	sub    $0x4,%eax
  8022a3:	8b 00                	mov    (%eax),%eax
  8022a5:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8022aa:	5d                   	pop    %ebp
  8022ab:	c3                   	ret    

008022ac <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8022ac:	55                   	push   %ebp
  8022ad:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8022af:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8022b3:	7e 1c                	jle    8022d1 <getint+0x25>
		return va_arg(*ap, long long);
  8022b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8022b8:	8b 00                	mov    (%eax),%eax
  8022ba:	8d 50 08             	lea    0x8(%eax),%edx
  8022bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c0:	89 10                	mov    %edx,(%eax)
  8022c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c5:	8b 00                	mov    (%eax),%eax
  8022c7:	83 e8 08             	sub    $0x8,%eax
  8022ca:	8b 50 04             	mov    0x4(%eax),%edx
  8022cd:	8b 00                	mov    (%eax),%eax
  8022cf:	eb 38                	jmp    802309 <getint+0x5d>
	else if (lflag)
  8022d1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022d5:	74 1a                	je     8022f1 <getint+0x45>
		return va_arg(*ap, long);
  8022d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8022da:	8b 00                	mov    (%eax),%eax
  8022dc:	8d 50 04             	lea    0x4(%eax),%edx
  8022df:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e2:	89 10                	mov    %edx,(%eax)
  8022e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e7:	8b 00                	mov    (%eax),%eax
  8022e9:	83 e8 04             	sub    $0x4,%eax
  8022ec:	8b 00                	mov    (%eax),%eax
  8022ee:	99                   	cltd   
  8022ef:	eb 18                	jmp    802309 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8022f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8022f4:	8b 00                	mov    (%eax),%eax
  8022f6:	8d 50 04             	lea    0x4(%eax),%edx
  8022f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8022fc:	89 10                	mov    %edx,(%eax)
  8022fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802301:	8b 00                	mov    (%eax),%eax
  802303:	83 e8 04             	sub    $0x4,%eax
  802306:	8b 00                	mov    (%eax),%eax
  802308:	99                   	cltd   
}
  802309:	5d                   	pop    %ebp
  80230a:	c3                   	ret    

0080230b <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80230b:	55                   	push   %ebp
  80230c:	89 e5                	mov    %esp,%ebp
  80230e:	56                   	push   %esi
  80230f:	53                   	push   %ebx
  802310:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802313:	eb 17                	jmp    80232c <vprintfmt+0x21>
			if (ch == '\0')
  802315:	85 db                	test   %ebx,%ebx
  802317:	0f 84 c1 03 00 00    	je     8026de <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80231d:	83 ec 08             	sub    $0x8,%esp
  802320:	ff 75 0c             	pushl  0xc(%ebp)
  802323:	53                   	push   %ebx
  802324:	8b 45 08             	mov    0x8(%ebp),%eax
  802327:	ff d0                	call   *%eax
  802329:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80232c:	8b 45 10             	mov    0x10(%ebp),%eax
  80232f:	8d 50 01             	lea    0x1(%eax),%edx
  802332:	89 55 10             	mov    %edx,0x10(%ebp)
  802335:	8a 00                	mov    (%eax),%al
  802337:	0f b6 d8             	movzbl %al,%ebx
  80233a:	83 fb 25             	cmp    $0x25,%ebx
  80233d:	75 d6                	jne    802315 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80233f:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  802343:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80234a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802351:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  802358:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80235f:	8b 45 10             	mov    0x10(%ebp),%eax
  802362:	8d 50 01             	lea    0x1(%eax),%edx
  802365:	89 55 10             	mov    %edx,0x10(%ebp)
  802368:	8a 00                	mov    (%eax),%al
  80236a:	0f b6 d8             	movzbl %al,%ebx
  80236d:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802370:	83 f8 5b             	cmp    $0x5b,%eax
  802373:	0f 87 3d 03 00 00    	ja     8026b6 <vprintfmt+0x3ab>
  802379:	8b 04 85 b8 60 80 00 	mov    0x8060b8(,%eax,4),%eax
  802380:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802382:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802386:	eb d7                	jmp    80235f <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802388:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80238c:	eb d1                	jmp    80235f <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80238e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802395:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802398:	89 d0                	mov    %edx,%eax
  80239a:	c1 e0 02             	shl    $0x2,%eax
  80239d:	01 d0                	add    %edx,%eax
  80239f:	01 c0                	add    %eax,%eax
  8023a1:	01 d8                	add    %ebx,%eax
  8023a3:	83 e8 30             	sub    $0x30,%eax
  8023a6:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8023a9:	8b 45 10             	mov    0x10(%ebp),%eax
  8023ac:	8a 00                	mov    (%eax),%al
  8023ae:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8023b1:	83 fb 2f             	cmp    $0x2f,%ebx
  8023b4:	7e 3e                	jle    8023f4 <vprintfmt+0xe9>
  8023b6:	83 fb 39             	cmp    $0x39,%ebx
  8023b9:	7f 39                	jg     8023f4 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8023bb:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8023be:	eb d5                	jmp    802395 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8023c0:	8b 45 14             	mov    0x14(%ebp),%eax
  8023c3:	83 c0 04             	add    $0x4,%eax
  8023c6:	89 45 14             	mov    %eax,0x14(%ebp)
  8023c9:	8b 45 14             	mov    0x14(%ebp),%eax
  8023cc:	83 e8 04             	sub    $0x4,%eax
  8023cf:	8b 00                	mov    (%eax),%eax
  8023d1:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8023d4:	eb 1f                	jmp    8023f5 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8023d6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023da:	79 83                	jns    80235f <vprintfmt+0x54>
				width = 0;
  8023dc:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8023e3:	e9 77 ff ff ff       	jmp    80235f <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8023e8:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8023ef:	e9 6b ff ff ff       	jmp    80235f <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8023f4:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8023f5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023f9:	0f 89 60 ff ff ff    	jns    80235f <vprintfmt+0x54>
				width = precision, precision = -1;
  8023ff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802402:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802405:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80240c:	e9 4e ff ff ff       	jmp    80235f <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  802411:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  802414:	e9 46 ff ff ff       	jmp    80235f <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  802419:	8b 45 14             	mov    0x14(%ebp),%eax
  80241c:	83 c0 04             	add    $0x4,%eax
  80241f:	89 45 14             	mov    %eax,0x14(%ebp)
  802422:	8b 45 14             	mov    0x14(%ebp),%eax
  802425:	83 e8 04             	sub    $0x4,%eax
  802428:	8b 00                	mov    (%eax),%eax
  80242a:	83 ec 08             	sub    $0x8,%esp
  80242d:	ff 75 0c             	pushl  0xc(%ebp)
  802430:	50                   	push   %eax
  802431:	8b 45 08             	mov    0x8(%ebp),%eax
  802434:	ff d0                	call   *%eax
  802436:	83 c4 10             	add    $0x10,%esp
			break;
  802439:	e9 9b 02 00 00       	jmp    8026d9 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80243e:	8b 45 14             	mov    0x14(%ebp),%eax
  802441:	83 c0 04             	add    $0x4,%eax
  802444:	89 45 14             	mov    %eax,0x14(%ebp)
  802447:	8b 45 14             	mov    0x14(%ebp),%eax
  80244a:	83 e8 04             	sub    $0x4,%eax
  80244d:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80244f:	85 db                	test   %ebx,%ebx
  802451:	79 02                	jns    802455 <vprintfmt+0x14a>
				err = -err;
  802453:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802455:	83 fb 64             	cmp    $0x64,%ebx
  802458:	7f 0b                	jg     802465 <vprintfmt+0x15a>
  80245a:	8b 34 9d 00 5f 80 00 	mov    0x805f00(,%ebx,4),%esi
  802461:	85 f6                	test   %esi,%esi
  802463:	75 19                	jne    80247e <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802465:	53                   	push   %ebx
  802466:	68 a5 60 80 00       	push   $0x8060a5
  80246b:	ff 75 0c             	pushl  0xc(%ebp)
  80246e:	ff 75 08             	pushl  0x8(%ebp)
  802471:	e8 70 02 00 00       	call   8026e6 <printfmt>
  802476:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802479:	e9 5b 02 00 00       	jmp    8026d9 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80247e:	56                   	push   %esi
  80247f:	68 ae 60 80 00       	push   $0x8060ae
  802484:	ff 75 0c             	pushl  0xc(%ebp)
  802487:	ff 75 08             	pushl  0x8(%ebp)
  80248a:	e8 57 02 00 00       	call   8026e6 <printfmt>
  80248f:	83 c4 10             	add    $0x10,%esp
			break;
  802492:	e9 42 02 00 00       	jmp    8026d9 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  802497:	8b 45 14             	mov    0x14(%ebp),%eax
  80249a:	83 c0 04             	add    $0x4,%eax
  80249d:	89 45 14             	mov    %eax,0x14(%ebp)
  8024a0:	8b 45 14             	mov    0x14(%ebp),%eax
  8024a3:	83 e8 04             	sub    $0x4,%eax
  8024a6:	8b 30                	mov    (%eax),%esi
  8024a8:	85 f6                	test   %esi,%esi
  8024aa:	75 05                	jne    8024b1 <vprintfmt+0x1a6>
				p = "(null)";
  8024ac:	be b1 60 80 00       	mov    $0x8060b1,%esi
			if (width > 0 && padc != '-')
  8024b1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8024b5:	7e 6d                	jle    802524 <vprintfmt+0x219>
  8024b7:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8024bb:	74 67                	je     802524 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8024bd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024c0:	83 ec 08             	sub    $0x8,%esp
  8024c3:	50                   	push   %eax
  8024c4:	56                   	push   %esi
  8024c5:	e8 1e 03 00 00       	call   8027e8 <strnlen>
  8024ca:	83 c4 10             	add    $0x10,%esp
  8024cd:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8024d0:	eb 16                	jmp    8024e8 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8024d2:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8024d6:	83 ec 08             	sub    $0x8,%esp
  8024d9:	ff 75 0c             	pushl  0xc(%ebp)
  8024dc:	50                   	push   %eax
  8024dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e0:	ff d0                	call   *%eax
  8024e2:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8024e5:	ff 4d e4             	decl   -0x1c(%ebp)
  8024e8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8024ec:	7f e4                	jg     8024d2 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8024ee:	eb 34                	jmp    802524 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8024f0:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8024f4:	74 1c                	je     802512 <vprintfmt+0x207>
  8024f6:	83 fb 1f             	cmp    $0x1f,%ebx
  8024f9:	7e 05                	jle    802500 <vprintfmt+0x1f5>
  8024fb:	83 fb 7e             	cmp    $0x7e,%ebx
  8024fe:	7e 12                	jle    802512 <vprintfmt+0x207>
					putch('?', putdat);
  802500:	83 ec 08             	sub    $0x8,%esp
  802503:	ff 75 0c             	pushl  0xc(%ebp)
  802506:	6a 3f                	push   $0x3f
  802508:	8b 45 08             	mov    0x8(%ebp),%eax
  80250b:	ff d0                	call   *%eax
  80250d:	83 c4 10             	add    $0x10,%esp
  802510:	eb 0f                	jmp    802521 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  802512:	83 ec 08             	sub    $0x8,%esp
  802515:	ff 75 0c             	pushl  0xc(%ebp)
  802518:	53                   	push   %ebx
  802519:	8b 45 08             	mov    0x8(%ebp),%eax
  80251c:	ff d0                	call   *%eax
  80251e:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802521:	ff 4d e4             	decl   -0x1c(%ebp)
  802524:	89 f0                	mov    %esi,%eax
  802526:	8d 70 01             	lea    0x1(%eax),%esi
  802529:	8a 00                	mov    (%eax),%al
  80252b:	0f be d8             	movsbl %al,%ebx
  80252e:	85 db                	test   %ebx,%ebx
  802530:	74 24                	je     802556 <vprintfmt+0x24b>
  802532:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802536:	78 b8                	js     8024f0 <vprintfmt+0x1e5>
  802538:	ff 4d e0             	decl   -0x20(%ebp)
  80253b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80253f:	79 af                	jns    8024f0 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802541:	eb 13                	jmp    802556 <vprintfmt+0x24b>
				putch(' ', putdat);
  802543:	83 ec 08             	sub    $0x8,%esp
  802546:	ff 75 0c             	pushl  0xc(%ebp)
  802549:	6a 20                	push   $0x20
  80254b:	8b 45 08             	mov    0x8(%ebp),%eax
  80254e:	ff d0                	call   *%eax
  802550:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802553:	ff 4d e4             	decl   -0x1c(%ebp)
  802556:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80255a:	7f e7                	jg     802543 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80255c:	e9 78 01 00 00       	jmp    8026d9 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802561:	83 ec 08             	sub    $0x8,%esp
  802564:	ff 75 e8             	pushl  -0x18(%ebp)
  802567:	8d 45 14             	lea    0x14(%ebp),%eax
  80256a:	50                   	push   %eax
  80256b:	e8 3c fd ff ff       	call   8022ac <getint>
  802570:	83 c4 10             	add    $0x10,%esp
  802573:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802576:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802579:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80257c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80257f:	85 d2                	test   %edx,%edx
  802581:	79 23                	jns    8025a6 <vprintfmt+0x29b>
				putch('-', putdat);
  802583:	83 ec 08             	sub    $0x8,%esp
  802586:	ff 75 0c             	pushl  0xc(%ebp)
  802589:	6a 2d                	push   $0x2d
  80258b:	8b 45 08             	mov    0x8(%ebp),%eax
  80258e:	ff d0                	call   *%eax
  802590:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802593:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802596:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802599:	f7 d8                	neg    %eax
  80259b:	83 d2 00             	adc    $0x0,%edx
  80259e:	f7 da                	neg    %edx
  8025a0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8025a3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8025a6:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8025ad:	e9 bc 00 00 00       	jmp    80266e <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8025b2:	83 ec 08             	sub    $0x8,%esp
  8025b5:	ff 75 e8             	pushl  -0x18(%ebp)
  8025b8:	8d 45 14             	lea    0x14(%ebp),%eax
  8025bb:	50                   	push   %eax
  8025bc:	e8 84 fc ff ff       	call   802245 <getuint>
  8025c1:	83 c4 10             	add    $0x10,%esp
  8025c4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8025c7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8025ca:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8025d1:	e9 98 00 00 00       	jmp    80266e <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8025d6:	83 ec 08             	sub    $0x8,%esp
  8025d9:	ff 75 0c             	pushl  0xc(%ebp)
  8025dc:	6a 58                	push   $0x58
  8025de:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e1:	ff d0                	call   *%eax
  8025e3:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8025e6:	83 ec 08             	sub    $0x8,%esp
  8025e9:	ff 75 0c             	pushl  0xc(%ebp)
  8025ec:	6a 58                	push   $0x58
  8025ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8025f1:	ff d0                	call   *%eax
  8025f3:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8025f6:	83 ec 08             	sub    $0x8,%esp
  8025f9:	ff 75 0c             	pushl  0xc(%ebp)
  8025fc:	6a 58                	push   $0x58
  8025fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802601:	ff d0                	call   *%eax
  802603:	83 c4 10             	add    $0x10,%esp
			break;
  802606:	e9 ce 00 00 00       	jmp    8026d9 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80260b:	83 ec 08             	sub    $0x8,%esp
  80260e:	ff 75 0c             	pushl  0xc(%ebp)
  802611:	6a 30                	push   $0x30
  802613:	8b 45 08             	mov    0x8(%ebp),%eax
  802616:	ff d0                	call   *%eax
  802618:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80261b:	83 ec 08             	sub    $0x8,%esp
  80261e:	ff 75 0c             	pushl  0xc(%ebp)
  802621:	6a 78                	push   $0x78
  802623:	8b 45 08             	mov    0x8(%ebp),%eax
  802626:	ff d0                	call   *%eax
  802628:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80262b:	8b 45 14             	mov    0x14(%ebp),%eax
  80262e:	83 c0 04             	add    $0x4,%eax
  802631:	89 45 14             	mov    %eax,0x14(%ebp)
  802634:	8b 45 14             	mov    0x14(%ebp),%eax
  802637:	83 e8 04             	sub    $0x4,%eax
  80263a:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80263c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80263f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  802646:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80264d:	eb 1f                	jmp    80266e <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80264f:	83 ec 08             	sub    $0x8,%esp
  802652:	ff 75 e8             	pushl  -0x18(%ebp)
  802655:	8d 45 14             	lea    0x14(%ebp),%eax
  802658:	50                   	push   %eax
  802659:	e8 e7 fb ff ff       	call   802245 <getuint>
  80265e:	83 c4 10             	add    $0x10,%esp
  802661:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802664:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802667:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80266e:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802672:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802675:	83 ec 04             	sub    $0x4,%esp
  802678:	52                   	push   %edx
  802679:	ff 75 e4             	pushl  -0x1c(%ebp)
  80267c:	50                   	push   %eax
  80267d:	ff 75 f4             	pushl  -0xc(%ebp)
  802680:	ff 75 f0             	pushl  -0x10(%ebp)
  802683:	ff 75 0c             	pushl  0xc(%ebp)
  802686:	ff 75 08             	pushl  0x8(%ebp)
  802689:	e8 00 fb ff ff       	call   80218e <printnum>
  80268e:	83 c4 20             	add    $0x20,%esp
			break;
  802691:	eb 46                	jmp    8026d9 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802693:	83 ec 08             	sub    $0x8,%esp
  802696:	ff 75 0c             	pushl  0xc(%ebp)
  802699:	53                   	push   %ebx
  80269a:	8b 45 08             	mov    0x8(%ebp),%eax
  80269d:	ff d0                	call   *%eax
  80269f:	83 c4 10             	add    $0x10,%esp
			break;
  8026a2:	eb 35                	jmp    8026d9 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8026a4:	c6 05 40 72 a4 00 00 	movb   $0x0,0xa47240
			break;
  8026ab:	eb 2c                	jmp    8026d9 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8026ad:	c6 05 40 72 a4 00 01 	movb   $0x1,0xa47240
			break;
  8026b4:	eb 23                	jmp    8026d9 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8026b6:	83 ec 08             	sub    $0x8,%esp
  8026b9:	ff 75 0c             	pushl  0xc(%ebp)
  8026bc:	6a 25                	push   $0x25
  8026be:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c1:	ff d0                	call   *%eax
  8026c3:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8026c6:	ff 4d 10             	decl   0x10(%ebp)
  8026c9:	eb 03                	jmp    8026ce <vprintfmt+0x3c3>
  8026cb:	ff 4d 10             	decl   0x10(%ebp)
  8026ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8026d1:	48                   	dec    %eax
  8026d2:	8a 00                	mov    (%eax),%al
  8026d4:	3c 25                	cmp    $0x25,%al
  8026d6:	75 f3                	jne    8026cb <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8026d8:	90                   	nop
		}
	}
  8026d9:	e9 35 fc ff ff       	jmp    802313 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8026de:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8026df:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8026e2:	5b                   	pop    %ebx
  8026e3:	5e                   	pop    %esi
  8026e4:	5d                   	pop    %ebp
  8026e5:	c3                   	ret    

008026e6 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8026e6:	55                   	push   %ebp
  8026e7:	89 e5                	mov    %esp,%ebp
  8026e9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8026ec:	8d 45 10             	lea    0x10(%ebp),%eax
  8026ef:	83 c0 04             	add    $0x4,%eax
  8026f2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8026f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8026f8:	ff 75 f4             	pushl  -0xc(%ebp)
  8026fb:	50                   	push   %eax
  8026fc:	ff 75 0c             	pushl  0xc(%ebp)
  8026ff:	ff 75 08             	pushl  0x8(%ebp)
  802702:	e8 04 fc ff ff       	call   80230b <vprintfmt>
  802707:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80270a:	90                   	nop
  80270b:	c9                   	leave  
  80270c:	c3                   	ret    

0080270d <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80270d:	55                   	push   %ebp
  80270e:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  802710:	8b 45 0c             	mov    0xc(%ebp),%eax
  802713:	8b 40 08             	mov    0x8(%eax),%eax
  802716:	8d 50 01             	lea    0x1(%eax),%edx
  802719:	8b 45 0c             	mov    0xc(%ebp),%eax
  80271c:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80271f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802722:	8b 10                	mov    (%eax),%edx
  802724:	8b 45 0c             	mov    0xc(%ebp),%eax
  802727:	8b 40 04             	mov    0x4(%eax),%eax
  80272a:	39 c2                	cmp    %eax,%edx
  80272c:	73 12                	jae    802740 <sprintputch+0x33>
		*b->buf++ = ch;
  80272e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802731:	8b 00                	mov    (%eax),%eax
  802733:	8d 48 01             	lea    0x1(%eax),%ecx
  802736:	8b 55 0c             	mov    0xc(%ebp),%edx
  802739:	89 0a                	mov    %ecx,(%edx)
  80273b:	8b 55 08             	mov    0x8(%ebp),%edx
  80273e:	88 10                	mov    %dl,(%eax)
}
  802740:	90                   	nop
  802741:	5d                   	pop    %ebp
  802742:	c3                   	ret    

00802743 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802743:	55                   	push   %ebp
  802744:	89 e5                	mov    %esp,%ebp
  802746:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802749:	8b 45 08             	mov    0x8(%ebp),%eax
  80274c:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80274f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802752:	8d 50 ff             	lea    -0x1(%eax),%edx
  802755:	8b 45 08             	mov    0x8(%ebp),%eax
  802758:	01 d0                	add    %edx,%eax
  80275a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80275d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802764:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802768:	74 06                	je     802770 <vsnprintf+0x2d>
  80276a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80276e:	7f 07                	jg     802777 <vsnprintf+0x34>
		return -E_INVAL;
  802770:	b8 03 00 00 00       	mov    $0x3,%eax
  802775:	eb 20                	jmp    802797 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802777:	ff 75 14             	pushl  0x14(%ebp)
  80277a:	ff 75 10             	pushl  0x10(%ebp)
  80277d:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802780:	50                   	push   %eax
  802781:	68 0d 27 80 00       	push   $0x80270d
  802786:	e8 80 fb ff ff       	call   80230b <vprintfmt>
  80278b:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80278e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802791:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802794:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802797:	c9                   	leave  
  802798:	c3                   	ret    

00802799 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802799:	55                   	push   %ebp
  80279a:	89 e5                	mov    %esp,%ebp
  80279c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80279f:	8d 45 10             	lea    0x10(%ebp),%eax
  8027a2:	83 c0 04             	add    $0x4,%eax
  8027a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8027a8:	8b 45 10             	mov    0x10(%ebp),%eax
  8027ab:	ff 75 f4             	pushl  -0xc(%ebp)
  8027ae:	50                   	push   %eax
  8027af:	ff 75 0c             	pushl  0xc(%ebp)
  8027b2:	ff 75 08             	pushl  0x8(%ebp)
  8027b5:	e8 89 ff ff ff       	call   802743 <vsnprintf>
  8027ba:	83 c4 10             	add    $0x10,%esp
  8027bd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8027c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8027c3:	c9                   	leave  
  8027c4:	c3                   	ret    

008027c5 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8027c5:	55                   	push   %ebp
  8027c6:	89 e5                	mov    %esp,%ebp
  8027c8:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8027cb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8027d2:	eb 06                	jmp    8027da <strlen+0x15>
		n++;
  8027d4:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8027d7:	ff 45 08             	incl   0x8(%ebp)
  8027da:	8b 45 08             	mov    0x8(%ebp),%eax
  8027dd:	8a 00                	mov    (%eax),%al
  8027df:	84 c0                	test   %al,%al
  8027e1:	75 f1                	jne    8027d4 <strlen+0xf>
		n++;
	return n;
  8027e3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8027e6:	c9                   	leave  
  8027e7:	c3                   	ret    

008027e8 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8027e8:	55                   	push   %ebp
  8027e9:	89 e5                	mov    %esp,%ebp
  8027eb:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8027ee:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8027f5:	eb 09                	jmp    802800 <strnlen+0x18>
		n++;
  8027f7:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8027fa:	ff 45 08             	incl   0x8(%ebp)
  8027fd:	ff 4d 0c             	decl   0xc(%ebp)
  802800:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802804:	74 09                	je     80280f <strnlen+0x27>
  802806:	8b 45 08             	mov    0x8(%ebp),%eax
  802809:	8a 00                	mov    (%eax),%al
  80280b:	84 c0                	test   %al,%al
  80280d:	75 e8                	jne    8027f7 <strnlen+0xf>
		n++;
	return n;
  80280f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802812:	c9                   	leave  
  802813:	c3                   	ret    

00802814 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  802814:	55                   	push   %ebp
  802815:	89 e5                	mov    %esp,%ebp
  802817:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  80281a:	8b 45 08             	mov    0x8(%ebp),%eax
  80281d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  802820:	90                   	nop
  802821:	8b 45 08             	mov    0x8(%ebp),%eax
  802824:	8d 50 01             	lea    0x1(%eax),%edx
  802827:	89 55 08             	mov    %edx,0x8(%ebp)
  80282a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80282d:	8d 4a 01             	lea    0x1(%edx),%ecx
  802830:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802833:	8a 12                	mov    (%edx),%dl
  802835:	88 10                	mov    %dl,(%eax)
  802837:	8a 00                	mov    (%eax),%al
  802839:	84 c0                	test   %al,%al
  80283b:	75 e4                	jne    802821 <strcpy+0xd>
		/* do nothing */;
	return ret;
  80283d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802840:	c9                   	leave  
  802841:	c3                   	ret    

00802842 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802842:	55                   	push   %ebp
  802843:	89 e5                	mov    %esp,%ebp
  802845:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802848:	8b 45 08             	mov    0x8(%ebp),%eax
  80284b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80284e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802855:	eb 1f                	jmp    802876 <strncpy+0x34>
		*dst++ = *src;
  802857:	8b 45 08             	mov    0x8(%ebp),%eax
  80285a:	8d 50 01             	lea    0x1(%eax),%edx
  80285d:	89 55 08             	mov    %edx,0x8(%ebp)
  802860:	8b 55 0c             	mov    0xc(%ebp),%edx
  802863:	8a 12                	mov    (%edx),%dl
  802865:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802867:	8b 45 0c             	mov    0xc(%ebp),%eax
  80286a:	8a 00                	mov    (%eax),%al
  80286c:	84 c0                	test   %al,%al
  80286e:	74 03                	je     802873 <strncpy+0x31>
			src++;
  802870:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802873:	ff 45 fc             	incl   -0x4(%ebp)
  802876:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802879:	3b 45 10             	cmp    0x10(%ebp),%eax
  80287c:	72 d9                	jb     802857 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80287e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802881:	c9                   	leave  
  802882:	c3                   	ret    

00802883 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802883:	55                   	push   %ebp
  802884:	89 e5                	mov    %esp,%ebp
  802886:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802889:	8b 45 08             	mov    0x8(%ebp),%eax
  80288c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80288f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802893:	74 30                	je     8028c5 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802895:	eb 16                	jmp    8028ad <strlcpy+0x2a>
			*dst++ = *src++;
  802897:	8b 45 08             	mov    0x8(%ebp),%eax
  80289a:	8d 50 01             	lea    0x1(%eax),%edx
  80289d:	89 55 08             	mov    %edx,0x8(%ebp)
  8028a0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028a3:	8d 4a 01             	lea    0x1(%edx),%ecx
  8028a6:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8028a9:	8a 12                	mov    (%edx),%dl
  8028ab:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8028ad:	ff 4d 10             	decl   0x10(%ebp)
  8028b0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8028b4:	74 09                	je     8028bf <strlcpy+0x3c>
  8028b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028b9:	8a 00                	mov    (%eax),%al
  8028bb:	84 c0                	test   %al,%al
  8028bd:	75 d8                	jne    802897 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8028bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8028c2:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8028c5:	8b 55 08             	mov    0x8(%ebp),%edx
  8028c8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028cb:	29 c2                	sub    %eax,%edx
  8028cd:	89 d0                	mov    %edx,%eax
}
  8028cf:	c9                   	leave  
  8028d0:	c3                   	ret    

008028d1 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8028d1:	55                   	push   %ebp
  8028d2:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8028d4:	eb 06                	jmp    8028dc <strcmp+0xb>
		p++, q++;
  8028d6:	ff 45 08             	incl   0x8(%ebp)
  8028d9:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8028dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8028df:	8a 00                	mov    (%eax),%al
  8028e1:	84 c0                	test   %al,%al
  8028e3:	74 0e                	je     8028f3 <strcmp+0x22>
  8028e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e8:	8a 10                	mov    (%eax),%dl
  8028ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028ed:	8a 00                	mov    (%eax),%al
  8028ef:	38 c2                	cmp    %al,%dl
  8028f1:	74 e3                	je     8028d6 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8028f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f6:	8a 00                	mov    (%eax),%al
  8028f8:	0f b6 d0             	movzbl %al,%edx
  8028fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028fe:	8a 00                	mov    (%eax),%al
  802900:	0f b6 c0             	movzbl %al,%eax
  802903:	29 c2                	sub    %eax,%edx
  802905:	89 d0                	mov    %edx,%eax
}
  802907:	5d                   	pop    %ebp
  802908:	c3                   	ret    

00802909 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802909:	55                   	push   %ebp
  80290a:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80290c:	eb 09                	jmp    802917 <strncmp+0xe>
		n--, p++, q++;
  80290e:	ff 4d 10             	decl   0x10(%ebp)
  802911:	ff 45 08             	incl   0x8(%ebp)
  802914:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802917:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80291b:	74 17                	je     802934 <strncmp+0x2b>
  80291d:	8b 45 08             	mov    0x8(%ebp),%eax
  802920:	8a 00                	mov    (%eax),%al
  802922:	84 c0                	test   %al,%al
  802924:	74 0e                	je     802934 <strncmp+0x2b>
  802926:	8b 45 08             	mov    0x8(%ebp),%eax
  802929:	8a 10                	mov    (%eax),%dl
  80292b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80292e:	8a 00                	mov    (%eax),%al
  802930:	38 c2                	cmp    %al,%dl
  802932:	74 da                	je     80290e <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802934:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802938:	75 07                	jne    802941 <strncmp+0x38>
		return 0;
  80293a:	b8 00 00 00 00       	mov    $0x0,%eax
  80293f:	eb 14                	jmp    802955 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802941:	8b 45 08             	mov    0x8(%ebp),%eax
  802944:	8a 00                	mov    (%eax),%al
  802946:	0f b6 d0             	movzbl %al,%edx
  802949:	8b 45 0c             	mov    0xc(%ebp),%eax
  80294c:	8a 00                	mov    (%eax),%al
  80294e:	0f b6 c0             	movzbl %al,%eax
  802951:	29 c2                	sub    %eax,%edx
  802953:	89 d0                	mov    %edx,%eax
}
  802955:	5d                   	pop    %ebp
  802956:	c3                   	ret    

00802957 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802957:	55                   	push   %ebp
  802958:	89 e5                	mov    %esp,%ebp
  80295a:	83 ec 04             	sub    $0x4,%esp
  80295d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802960:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802963:	eb 12                	jmp    802977 <strchr+0x20>
		if (*s == c)
  802965:	8b 45 08             	mov    0x8(%ebp),%eax
  802968:	8a 00                	mov    (%eax),%al
  80296a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80296d:	75 05                	jne    802974 <strchr+0x1d>
			return (char *) s;
  80296f:	8b 45 08             	mov    0x8(%ebp),%eax
  802972:	eb 11                	jmp    802985 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802974:	ff 45 08             	incl   0x8(%ebp)
  802977:	8b 45 08             	mov    0x8(%ebp),%eax
  80297a:	8a 00                	mov    (%eax),%al
  80297c:	84 c0                	test   %al,%al
  80297e:	75 e5                	jne    802965 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802980:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802985:	c9                   	leave  
  802986:	c3                   	ret    

00802987 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802987:	55                   	push   %ebp
  802988:	89 e5                	mov    %esp,%ebp
  80298a:	83 ec 04             	sub    $0x4,%esp
  80298d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802990:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802993:	eb 0d                	jmp    8029a2 <strfind+0x1b>
		if (*s == c)
  802995:	8b 45 08             	mov    0x8(%ebp),%eax
  802998:	8a 00                	mov    (%eax),%al
  80299a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80299d:	74 0e                	je     8029ad <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80299f:	ff 45 08             	incl   0x8(%ebp)
  8029a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a5:	8a 00                	mov    (%eax),%al
  8029a7:	84 c0                	test   %al,%al
  8029a9:	75 ea                	jne    802995 <strfind+0xe>
  8029ab:	eb 01                	jmp    8029ae <strfind+0x27>
		if (*s == c)
			break;
  8029ad:	90                   	nop
	return (char *) s;
  8029ae:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8029b1:	c9                   	leave  
  8029b2:	c3                   	ret    

008029b3 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8029b3:	55                   	push   %ebp
  8029b4:	89 e5                	mov    %esp,%ebp
  8029b6:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8029b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8029bc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8029bf:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8029c3:	76 63                	jbe    802a28 <memset+0x75>
		uint64 data_block = c;
  8029c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029c8:	99                   	cltd   
  8029c9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8029cc:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8029cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029d2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029d5:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8029d9:	c1 e0 08             	shl    $0x8,%eax
  8029dc:	09 45 f0             	or     %eax,-0x10(%ebp)
  8029df:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8029e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029e8:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8029ec:	c1 e0 10             	shl    $0x10,%eax
  8029ef:	09 45 f0             	or     %eax,-0x10(%ebp)
  8029f2:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8029f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029f8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029fb:	89 c2                	mov    %eax,%edx
  8029fd:	b8 00 00 00 00       	mov    $0x0,%eax
  802a02:	09 45 f0             	or     %eax,-0x10(%ebp)
  802a05:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802a08:	eb 18                	jmp    802a22 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802a0a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802a0d:	8d 41 08             	lea    0x8(%ecx),%eax
  802a10:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802a13:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a16:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a19:	89 01                	mov    %eax,(%ecx)
  802a1b:	89 51 04             	mov    %edx,0x4(%ecx)
  802a1e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802a22:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802a26:	77 e2                	ja     802a0a <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802a28:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a2c:	74 23                	je     802a51 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802a2e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a31:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802a34:	eb 0e                	jmp    802a44 <memset+0x91>
			*p8++ = (uint8)c;
  802a36:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a39:	8d 50 01             	lea    0x1(%eax),%edx
  802a3c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802a3f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a42:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802a44:	8b 45 10             	mov    0x10(%ebp),%eax
  802a47:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a4a:	89 55 10             	mov    %edx,0x10(%ebp)
  802a4d:	85 c0                	test   %eax,%eax
  802a4f:	75 e5                	jne    802a36 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802a51:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802a54:	c9                   	leave  
  802a55:	c3                   	ret    

00802a56 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802a56:	55                   	push   %ebp
  802a57:	89 e5                	mov    %esp,%ebp
  802a59:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802a5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a5f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802a62:	8b 45 08             	mov    0x8(%ebp),%eax
  802a65:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802a68:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802a6c:	76 24                	jbe    802a92 <memcpy+0x3c>
		while(n >= 8){
  802a6e:	eb 1c                	jmp    802a8c <memcpy+0x36>
			*d64 = *s64;
  802a70:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a73:	8b 50 04             	mov    0x4(%eax),%edx
  802a76:	8b 00                	mov    (%eax),%eax
  802a78:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802a7b:	89 01                	mov    %eax,(%ecx)
  802a7d:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802a80:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802a84:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802a88:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802a8c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802a90:	77 de                	ja     802a70 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802a92:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a96:	74 31                	je     802ac9 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802a98:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a9b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802a9e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802aa1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802aa4:	eb 16                	jmp    802abc <memcpy+0x66>
			*d8++ = *s8++;
  802aa6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aa9:	8d 50 01             	lea    0x1(%eax),%edx
  802aac:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802aaf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ab2:	8d 4a 01             	lea    0x1(%edx),%ecx
  802ab5:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802ab8:	8a 12                	mov    (%edx),%dl
  802aba:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802abc:	8b 45 10             	mov    0x10(%ebp),%eax
  802abf:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ac2:	89 55 10             	mov    %edx,0x10(%ebp)
  802ac5:	85 c0                	test   %eax,%eax
  802ac7:	75 dd                	jne    802aa6 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802ac9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802acc:	c9                   	leave  
  802acd:	c3                   	ret    

00802ace <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802ace:	55                   	push   %ebp
  802acf:	89 e5                	mov    %esp,%ebp
  802ad1:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802ad4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ad7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802ada:	8b 45 08             	mov    0x8(%ebp),%eax
  802add:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802ae0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ae3:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802ae6:	73 50                	jae    802b38 <memmove+0x6a>
  802ae8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802aeb:	8b 45 10             	mov    0x10(%ebp),%eax
  802aee:	01 d0                	add    %edx,%eax
  802af0:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802af3:	76 43                	jbe    802b38 <memmove+0x6a>
		s += n;
  802af5:	8b 45 10             	mov    0x10(%ebp),%eax
  802af8:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802afb:	8b 45 10             	mov    0x10(%ebp),%eax
  802afe:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802b01:	eb 10                	jmp    802b13 <memmove+0x45>
			*--d = *--s;
  802b03:	ff 4d f8             	decl   -0x8(%ebp)
  802b06:	ff 4d fc             	decl   -0x4(%ebp)
  802b09:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b0c:	8a 10                	mov    (%eax),%dl
  802b0e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b11:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802b13:	8b 45 10             	mov    0x10(%ebp),%eax
  802b16:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b19:	89 55 10             	mov    %edx,0x10(%ebp)
  802b1c:	85 c0                	test   %eax,%eax
  802b1e:	75 e3                	jne    802b03 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802b20:	eb 23                	jmp    802b45 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802b22:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b25:	8d 50 01             	lea    0x1(%eax),%edx
  802b28:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802b2b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802b2e:	8d 4a 01             	lea    0x1(%edx),%ecx
  802b31:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802b34:	8a 12                	mov    (%edx),%dl
  802b36:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802b38:	8b 45 10             	mov    0x10(%ebp),%eax
  802b3b:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b3e:	89 55 10             	mov    %edx,0x10(%ebp)
  802b41:	85 c0                	test   %eax,%eax
  802b43:	75 dd                	jne    802b22 <memmove+0x54>
			*d++ = *s++;

	return dst;
  802b45:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802b48:	c9                   	leave  
  802b49:	c3                   	ret    

00802b4a <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802b4a:	55                   	push   %ebp
  802b4b:	89 e5                	mov    %esp,%ebp
  802b4d:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802b50:	8b 45 08             	mov    0x8(%ebp),%eax
  802b53:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802b56:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b59:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802b5c:	eb 2a                	jmp    802b88 <memcmp+0x3e>
		if (*s1 != *s2)
  802b5e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b61:	8a 10                	mov    (%eax),%dl
  802b63:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b66:	8a 00                	mov    (%eax),%al
  802b68:	38 c2                	cmp    %al,%dl
  802b6a:	74 16                	je     802b82 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802b6c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b6f:	8a 00                	mov    (%eax),%al
  802b71:	0f b6 d0             	movzbl %al,%edx
  802b74:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b77:	8a 00                	mov    (%eax),%al
  802b79:	0f b6 c0             	movzbl %al,%eax
  802b7c:	29 c2                	sub    %eax,%edx
  802b7e:	89 d0                	mov    %edx,%eax
  802b80:	eb 18                	jmp    802b9a <memcmp+0x50>
		s1++, s2++;
  802b82:	ff 45 fc             	incl   -0x4(%ebp)
  802b85:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802b88:	8b 45 10             	mov    0x10(%ebp),%eax
  802b8b:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b8e:	89 55 10             	mov    %edx,0x10(%ebp)
  802b91:	85 c0                	test   %eax,%eax
  802b93:	75 c9                	jne    802b5e <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802b95:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802b9a:	c9                   	leave  
  802b9b:	c3                   	ret    

00802b9c <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802b9c:	55                   	push   %ebp
  802b9d:	89 e5                	mov    %esp,%ebp
  802b9f:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802ba2:	8b 55 08             	mov    0x8(%ebp),%edx
  802ba5:	8b 45 10             	mov    0x10(%ebp),%eax
  802ba8:	01 d0                	add    %edx,%eax
  802baa:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802bad:	eb 15                	jmp    802bc4 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802baf:	8b 45 08             	mov    0x8(%ebp),%eax
  802bb2:	8a 00                	mov    (%eax),%al
  802bb4:	0f b6 d0             	movzbl %al,%edx
  802bb7:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bba:	0f b6 c0             	movzbl %al,%eax
  802bbd:	39 c2                	cmp    %eax,%edx
  802bbf:	74 0d                	je     802bce <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802bc1:	ff 45 08             	incl   0x8(%ebp)
  802bc4:	8b 45 08             	mov    0x8(%ebp),%eax
  802bc7:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802bca:	72 e3                	jb     802baf <memfind+0x13>
  802bcc:	eb 01                	jmp    802bcf <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802bce:	90                   	nop
	return (void *) s;
  802bcf:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802bd2:	c9                   	leave  
  802bd3:	c3                   	ret    

00802bd4 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802bd4:	55                   	push   %ebp
  802bd5:	89 e5                	mov    %esp,%ebp
  802bd7:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802bda:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802be1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802be8:	eb 03                	jmp    802bed <strtol+0x19>
		s++;
  802bea:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802bed:	8b 45 08             	mov    0x8(%ebp),%eax
  802bf0:	8a 00                	mov    (%eax),%al
  802bf2:	3c 20                	cmp    $0x20,%al
  802bf4:	74 f4                	je     802bea <strtol+0x16>
  802bf6:	8b 45 08             	mov    0x8(%ebp),%eax
  802bf9:	8a 00                	mov    (%eax),%al
  802bfb:	3c 09                	cmp    $0x9,%al
  802bfd:	74 eb                	je     802bea <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802bff:	8b 45 08             	mov    0x8(%ebp),%eax
  802c02:	8a 00                	mov    (%eax),%al
  802c04:	3c 2b                	cmp    $0x2b,%al
  802c06:	75 05                	jne    802c0d <strtol+0x39>
		s++;
  802c08:	ff 45 08             	incl   0x8(%ebp)
  802c0b:	eb 13                	jmp    802c20 <strtol+0x4c>
	else if (*s == '-')
  802c0d:	8b 45 08             	mov    0x8(%ebp),%eax
  802c10:	8a 00                	mov    (%eax),%al
  802c12:	3c 2d                	cmp    $0x2d,%al
  802c14:	75 0a                	jne    802c20 <strtol+0x4c>
		s++, neg = 1;
  802c16:	ff 45 08             	incl   0x8(%ebp)
  802c19:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802c20:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c24:	74 06                	je     802c2c <strtol+0x58>
  802c26:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802c2a:	75 20                	jne    802c4c <strtol+0x78>
  802c2c:	8b 45 08             	mov    0x8(%ebp),%eax
  802c2f:	8a 00                	mov    (%eax),%al
  802c31:	3c 30                	cmp    $0x30,%al
  802c33:	75 17                	jne    802c4c <strtol+0x78>
  802c35:	8b 45 08             	mov    0x8(%ebp),%eax
  802c38:	40                   	inc    %eax
  802c39:	8a 00                	mov    (%eax),%al
  802c3b:	3c 78                	cmp    $0x78,%al
  802c3d:	75 0d                	jne    802c4c <strtol+0x78>
		s += 2, base = 16;
  802c3f:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802c43:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802c4a:	eb 28                	jmp    802c74 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802c4c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c50:	75 15                	jne    802c67 <strtol+0x93>
  802c52:	8b 45 08             	mov    0x8(%ebp),%eax
  802c55:	8a 00                	mov    (%eax),%al
  802c57:	3c 30                	cmp    $0x30,%al
  802c59:	75 0c                	jne    802c67 <strtol+0x93>
		s++, base = 8;
  802c5b:	ff 45 08             	incl   0x8(%ebp)
  802c5e:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802c65:	eb 0d                	jmp    802c74 <strtol+0xa0>
	else if (base == 0)
  802c67:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c6b:	75 07                	jne    802c74 <strtol+0xa0>
		base = 10;
  802c6d:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802c74:	8b 45 08             	mov    0x8(%ebp),%eax
  802c77:	8a 00                	mov    (%eax),%al
  802c79:	3c 2f                	cmp    $0x2f,%al
  802c7b:	7e 19                	jle    802c96 <strtol+0xc2>
  802c7d:	8b 45 08             	mov    0x8(%ebp),%eax
  802c80:	8a 00                	mov    (%eax),%al
  802c82:	3c 39                	cmp    $0x39,%al
  802c84:	7f 10                	jg     802c96 <strtol+0xc2>
			dig = *s - '0';
  802c86:	8b 45 08             	mov    0x8(%ebp),%eax
  802c89:	8a 00                	mov    (%eax),%al
  802c8b:	0f be c0             	movsbl %al,%eax
  802c8e:	83 e8 30             	sub    $0x30,%eax
  802c91:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802c94:	eb 42                	jmp    802cd8 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802c96:	8b 45 08             	mov    0x8(%ebp),%eax
  802c99:	8a 00                	mov    (%eax),%al
  802c9b:	3c 60                	cmp    $0x60,%al
  802c9d:	7e 19                	jle    802cb8 <strtol+0xe4>
  802c9f:	8b 45 08             	mov    0x8(%ebp),%eax
  802ca2:	8a 00                	mov    (%eax),%al
  802ca4:	3c 7a                	cmp    $0x7a,%al
  802ca6:	7f 10                	jg     802cb8 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802ca8:	8b 45 08             	mov    0x8(%ebp),%eax
  802cab:	8a 00                	mov    (%eax),%al
  802cad:	0f be c0             	movsbl %al,%eax
  802cb0:	83 e8 57             	sub    $0x57,%eax
  802cb3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802cb6:	eb 20                	jmp    802cd8 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802cb8:	8b 45 08             	mov    0x8(%ebp),%eax
  802cbb:	8a 00                	mov    (%eax),%al
  802cbd:	3c 40                	cmp    $0x40,%al
  802cbf:	7e 39                	jle    802cfa <strtol+0x126>
  802cc1:	8b 45 08             	mov    0x8(%ebp),%eax
  802cc4:	8a 00                	mov    (%eax),%al
  802cc6:	3c 5a                	cmp    $0x5a,%al
  802cc8:	7f 30                	jg     802cfa <strtol+0x126>
			dig = *s - 'A' + 10;
  802cca:	8b 45 08             	mov    0x8(%ebp),%eax
  802ccd:	8a 00                	mov    (%eax),%al
  802ccf:	0f be c0             	movsbl %al,%eax
  802cd2:	83 e8 37             	sub    $0x37,%eax
  802cd5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802cd8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cdb:	3b 45 10             	cmp    0x10(%ebp),%eax
  802cde:	7d 19                	jge    802cf9 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802ce0:	ff 45 08             	incl   0x8(%ebp)
  802ce3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ce6:	0f af 45 10          	imul   0x10(%ebp),%eax
  802cea:	89 c2                	mov    %eax,%edx
  802cec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cef:	01 d0                	add    %edx,%eax
  802cf1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802cf4:	e9 7b ff ff ff       	jmp    802c74 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802cf9:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802cfa:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802cfe:	74 08                	je     802d08 <strtol+0x134>
		*endptr = (char *) s;
  802d00:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d03:	8b 55 08             	mov    0x8(%ebp),%edx
  802d06:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802d08:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802d0c:	74 07                	je     802d15 <strtol+0x141>
  802d0e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d11:	f7 d8                	neg    %eax
  802d13:	eb 03                	jmp    802d18 <strtol+0x144>
  802d15:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802d18:	c9                   	leave  
  802d19:	c3                   	ret    

00802d1a <ltostr>:

void
ltostr(long value, char *str)
{
  802d1a:	55                   	push   %ebp
  802d1b:	89 e5                	mov    %esp,%ebp
  802d1d:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802d20:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802d27:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802d2e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802d32:	79 13                	jns    802d47 <ltostr+0x2d>
	{
		neg = 1;
  802d34:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802d3b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d3e:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802d41:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802d44:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802d47:	8b 45 08             	mov    0x8(%ebp),%eax
  802d4a:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802d4f:	99                   	cltd   
  802d50:	f7 f9                	idiv   %ecx
  802d52:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802d55:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d58:	8d 50 01             	lea    0x1(%eax),%edx
  802d5b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802d5e:	89 c2                	mov    %eax,%edx
  802d60:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d63:	01 d0                	add    %edx,%eax
  802d65:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d68:	83 c2 30             	add    $0x30,%edx
  802d6b:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802d6d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802d70:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802d75:	f7 e9                	imul   %ecx
  802d77:	c1 fa 02             	sar    $0x2,%edx
  802d7a:	89 c8                	mov    %ecx,%eax
  802d7c:	c1 f8 1f             	sar    $0x1f,%eax
  802d7f:	29 c2                	sub    %eax,%edx
  802d81:	89 d0                	mov    %edx,%eax
  802d83:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802d86:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802d8a:	75 bb                	jne    802d47 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802d8c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802d93:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d96:	48                   	dec    %eax
  802d97:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802d9a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802d9e:	74 3d                	je     802ddd <ltostr+0xc3>
		start = 1 ;
  802da0:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802da7:	eb 34                	jmp    802ddd <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802da9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802dac:	8b 45 0c             	mov    0xc(%ebp),%eax
  802daf:	01 d0                	add    %edx,%eax
  802db1:	8a 00                	mov    (%eax),%al
  802db3:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802db6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802db9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dbc:	01 c2                	add    %eax,%edx
  802dbe:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802dc1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dc4:	01 c8                	add    %ecx,%eax
  802dc6:	8a 00                	mov    (%eax),%al
  802dc8:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802dca:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802dcd:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dd0:	01 c2                	add    %eax,%edx
  802dd2:	8a 45 eb             	mov    -0x15(%ebp),%al
  802dd5:	88 02                	mov    %al,(%edx)
		start++ ;
  802dd7:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802dda:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802ddd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802de0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802de3:	7c c4                	jl     802da9 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802de5:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802de8:	8b 45 0c             	mov    0xc(%ebp),%eax
  802deb:	01 d0                	add    %edx,%eax
  802ded:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802df0:	90                   	nop
  802df1:	c9                   	leave  
  802df2:	c3                   	ret    

00802df3 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802df3:	55                   	push   %ebp
  802df4:	89 e5                	mov    %esp,%ebp
  802df6:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802df9:	ff 75 08             	pushl  0x8(%ebp)
  802dfc:	e8 c4 f9 ff ff       	call   8027c5 <strlen>
  802e01:	83 c4 04             	add    $0x4,%esp
  802e04:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802e07:	ff 75 0c             	pushl  0xc(%ebp)
  802e0a:	e8 b6 f9 ff ff       	call   8027c5 <strlen>
  802e0f:	83 c4 04             	add    $0x4,%esp
  802e12:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802e15:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802e1c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802e23:	eb 17                	jmp    802e3c <strcconcat+0x49>
		final[s] = str1[s] ;
  802e25:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e28:	8b 45 10             	mov    0x10(%ebp),%eax
  802e2b:	01 c2                	add    %eax,%edx
  802e2d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802e30:	8b 45 08             	mov    0x8(%ebp),%eax
  802e33:	01 c8                	add    %ecx,%eax
  802e35:	8a 00                	mov    (%eax),%al
  802e37:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802e39:	ff 45 fc             	incl   -0x4(%ebp)
  802e3c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e3f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e42:	7c e1                	jl     802e25 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802e44:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802e4b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802e52:	eb 1f                	jmp    802e73 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802e54:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e57:	8d 50 01             	lea    0x1(%eax),%edx
  802e5a:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802e5d:	89 c2                	mov    %eax,%edx
  802e5f:	8b 45 10             	mov    0x10(%ebp),%eax
  802e62:	01 c2                	add    %eax,%edx
  802e64:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802e67:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e6a:	01 c8                	add    %ecx,%eax
  802e6c:	8a 00                	mov    (%eax),%al
  802e6e:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802e70:	ff 45 f8             	incl   -0x8(%ebp)
  802e73:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802e76:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802e79:	7c d9                	jl     802e54 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802e7b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e7e:	8b 45 10             	mov    0x10(%ebp),%eax
  802e81:	01 d0                	add    %edx,%eax
  802e83:	c6 00 00             	movb   $0x0,(%eax)
}
  802e86:	90                   	nop
  802e87:	c9                   	leave  
  802e88:	c3                   	ret    

00802e89 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802e89:	55                   	push   %ebp
  802e8a:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802e8c:	8b 45 14             	mov    0x14(%ebp),%eax
  802e8f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802e95:	8b 45 14             	mov    0x14(%ebp),%eax
  802e98:	8b 00                	mov    (%eax),%eax
  802e9a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802ea1:	8b 45 10             	mov    0x10(%ebp),%eax
  802ea4:	01 d0                	add    %edx,%eax
  802ea6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802eac:	eb 0c                	jmp    802eba <strsplit+0x31>
			*string++ = 0;
  802eae:	8b 45 08             	mov    0x8(%ebp),%eax
  802eb1:	8d 50 01             	lea    0x1(%eax),%edx
  802eb4:	89 55 08             	mov    %edx,0x8(%ebp)
  802eb7:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802eba:	8b 45 08             	mov    0x8(%ebp),%eax
  802ebd:	8a 00                	mov    (%eax),%al
  802ebf:	84 c0                	test   %al,%al
  802ec1:	74 18                	je     802edb <strsplit+0x52>
  802ec3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ec6:	8a 00                	mov    (%eax),%al
  802ec8:	0f be c0             	movsbl %al,%eax
  802ecb:	50                   	push   %eax
  802ecc:	ff 75 0c             	pushl  0xc(%ebp)
  802ecf:	e8 83 fa ff ff       	call   802957 <strchr>
  802ed4:	83 c4 08             	add    $0x8,%esp
  802ed7:	85 c0                	test   %eax,%eax
  802ed9:	75 d3                	jne    802eae <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802edb:	8b 45 08             	mov    0x8(%ebp),%eax
  802ede:	8a 00                	mov    (%eax),%al
  802ee0:	84 c0                	test   %al,%al
  802ee2:	74 5a                	je     802f3e <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802ee4:	8b 45 14             	mov    0x14(%ebp),%eax
  802ee7:	8b 00                	mov    (%eax),%eax
  802ee9:	83 f8 0f             	cmp    $0xf,%eax
  802eec:	75 07                	jne    802ef5 <strsplit+0x6c>
		{
			return 0;
  802eee:	b8 00 00 00 00       	mov    $0x0,%eax
  802ef3:	eb 66                	jmp    802f5b <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802ef5:	8b 45 14             	mov    0x14(%ebp),%eax
  802ef8:	8b 00                	mov    (%eax),%eax
  802efa:	8d 48 01             	lea    0x1(%eax),%ecx
  802efd:	8b 55 14             	mov    0x14(%ebp),%edx
  802f00:	89 0a                	mov    %ecx,(%edx)
  802f02:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802f09:	8b 45 10             	mov    0x10(%ebp),%eax
  802f0c:	01 c2                	add    %eax,%edx
  802f0e:	8b 45 08             	mov    0x8(%ebp),%eax
  802f11:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802f13:	eb 03                	jmp    802f18 <strsplit+0x8f>
			string++;
  802f15:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802f18:	8b 45 08             	mov    0x8(%ebp),%eax
  802f1b:	8a 00                	mov    (%eax),%al
  802f1d:	84 c0                	test   %al,%al
  802f1f:	74 8b                	je     802eac <strsplit+0x23>
  802f21:	8b 45 08             	mov    0x8(%ebp),%eax
  802f24:	8a 00                	mov    (%eax),%al
  802f26:	0f be c0             	movsbl %al,%eax
  802f29:	50                   	push   %eax
  802f2a:	ff 75 0c             	pushl  0xc(%ebp)
  802f2d:	e8 25 fa ff ff       	call   802957 <strchr>
  802f32:	83 c4 08             	add    $0x8,%esp
  802f35:	85 c0                	test   %eax,%eax
  802f37:	74 dc                	je     802f15 <strsplit+0x8c>
			string++;
	}
  802f39:	e9 6e ff ff ff       	jmp    802eac <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802f3e:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802f3f:	8b 45 14             	mov    0x14(%ebp),%eax
  802f42:	8b 00                	mov    (%eax),%eax
  802f44:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802f4b:	8b 45 10             	mov    0x10(%ebp),%eax
  802f4e:	01 d0                	add    %edx,%eax
  802f50:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802f56:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802f5b:	c9                   	leave  
  802f5c:	c3                   	ret    

00802f5d <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802f5d:	55                   	push   %ebp
  802f5e:	89 e5                	mov    %esp,%ebp
  802f60:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802f63:	8b 45 08             	mov    0x8(%ebp),%eax
  802f66:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802f69:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802f70:	eb 4a                	jmp    802fbc <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802f72:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f75:	8b 45 08             	mov    0x8(%ebp),%eax
  802f78:	01 c2                	add    %eax,%edx
  802f7a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802f7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f80:	01 c8                	add    %ecx,%eax
  802f82:	8a 00                	mov    (%eax),%al
  802f84:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802f86:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f89:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f8c:	01 d0                	add    %edx,%eax
  802f8e:	8a 00                	mov    (%eax),%al
  802f90:	3c 40                	cmp    $0x40,%al
  802f92:	7e 25                	jle    802fb9 <str2lower+0x5c>
  802f94:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f97:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f9a:	01 d0                	add    %edx,%eax
  802f9c:	8a 00                	mov    (%eax),%al
  802f9e:	3c 5a                	cmp    $0x5a,%al
  802fa0:	7f 17                	jg     802fb9 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802fa2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802fa5:	8b 45 08             	mov    0x8(%ebp),%eax
  802fa8:	01 d0                	add    %edx,%eax
  802faa:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802fad:	8b 55 08             	mov    0x8(%ebp),%edx
  802fb0:	01 ca                	add    %ecx,%edx
  802fb2:	8a 12                	mov    (%edx),%dl
  802fb4:	83 c2 20             	add    $0x20,%edx
  802fb7:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802fb9:	ff 45 fc             	incl   -0x4(%ebp)
  802fbc:	ff 75 0c             	pushl  0xc(%ebp)
  802fbf:	e8 01 f8 ff ff       	call   8027c5 <strlen>
  802fc4:	83 c4 04             	add    $0x4,%esp
  802fc7:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802fca:	7f a6                	jg     802f72 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802fcc:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802fcf:	c9                   	leave  
  802fd0:	c3                   	ret    

00802fd1 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802fd1:	55                   	push   %ebp
  802fd2:	89 e5                	mov    %esp,%ebp
  802fd4:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802fd7:	a1 08 70 80 00       	mov    0x807008,%eax
  802fdc:	85 c0                	test   %eax,%eax
  802fde:	74 2d                	je     80300d <uheap_init+0x3c>
	{
		buddy_init();
  802fe0:	e8 bc 11 00 00       	call   8041a1 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802fe5:	e8 66 10 00 00       	call   804050 <sys_get_uheap_strategy>
  802fea:	a3 4c 72 a4 00       	mov    %eax,0xa4724c
		uheapPageAllocStart = USER_HEAP_START;
  802fef:	c7 05 20 73 a4 00 00 	movl   $0x80000000,0xa47320
  802ff6:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802ff9:	c7 05 54 72 a4 00 00 	movl   $0x80000000,0xa47254
  803000:	00 00 80 
		__firstTimeFlag = 0;
  803003:	c7 05 08 70 80 00 00 	movl   $0x0,0x807008
  80300a:	00 00 00 
	}
}
  80300d:	90                   	nop
  80300e:	c9                   	leave  
  80300f:	c3                   	ret    

00803010 <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  803010:	55                   	push   %ebp
  803011:	89 e5                	mov    %esp,%ebp
  803013:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  803016:	83 ec 0c             	sub    $0xc,%esp
  803019:	68 00 10 00 00       	push   $0x1000
  80301e:	e8 67 00 00 00       	call   80308a <malloc>
  803023:	83 c4 10             	add    $0x10,%esp
  803026:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  803029:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80302d:	75 07                	jne    803036 <create_buddy_space+0x26>
  80302f:	b8 00 00 00 00       	mov    $0x0,%eax
  803034:	eb 1f                	jmp    803055 <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  803036:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803039:	05 00 00 00 80       	add    $0x80000000,%eax
  80303e:	c1 e8 0c             	shr    $0xc,%eax
  803041:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  803044:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803047:	c7 04 85 40 72 9c 00 	movl   $0x3,0x9c7240(,%eax,4)
  80304e:	03 00 00 00 
	return va;
  803052:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803055:	c9                   	leave  
  803056:	c3                   	ret    

00803057 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  803057:	55                   	push   %ebp
  803058:	89 e5                	mov    %esp,%ebp
  80305a:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  80305d:	8b 45 08             	mov    0x8(%ebp),%eax
  803060:	05 00 00 00 80       	add    $0x80000000,%eax
  803065:	c1 e8 0c             	shr    $0xc,%eax
  803068:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  80306b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80306e:	c7 04 85 40 72 9c 00 	movl   $0x1,0x9c7240(,%eax,4)
  803075:	01 00 00 00 
	free(va);
  803079:	83 ec 0c             	sub    $0xc,%esp
  80307c:	ff 75 08             	pushl  0x8(%ebp)
  80307f:	e8 c2 01 00 00       	call   803246 <free>
  803084:	83 c4 10             	add    $0x10,%esp

}
  803087:	90                   	nop
  803088:	c9                   	leave  
  803089:	c3                   	ret    

0080308a <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  80308a:	55                   	push   %ebp
  80308b:	89 e5                	mov    %esp,%ebp
  80308d:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803090:	e8 3c ff ff ff       	call   802fd1 <uheap_init>
	if (size == 0) return NULL ;
  803095:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803099:	75 0a                	jne    8030a5 <malloc+0x1b>
  80309b:	b8 00 00 00 00       	mov    $0x0,%eax
  8030a0:	e9 9f 01 00 00       	jmp    803244 <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8030a5:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8030ac:	77 13                	ja     8030c1 <malloc+0x37>
  8030ae:	83 ec 0c             	sub    $0xc,%esp
  8030b1:	ff 75 08             	pushl  0x8(%ebp)
  8030b4:	e8 a3 11 00 00       	call   80425c <alloc_block>
  8030b9:	83 c4 10             	add    $0x10,%esp
  8030bc:	e9 83 01 00 00       	jmp    803244 <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  8030c1:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  8030c8:	8b 55 08             	mov    0x8(%ebp),%edx
  8030cb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030ce:	01 d0                	add    %edx,%eax
  8030d0:	48                   	dec    %eax
  8030d1:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8030d4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8030d7:	ba 00 00 00 00       	mov    $0x0,%edx
  8030dc:	f7 75 e4             	divl   -0x1c(%ebp)
  8030df:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8030e2:	29 d0                	sub    %edx,%eax
  8030e4:	c1 e8 0c             	shr    $0xc,%eax
  8030e7:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  8030ea:	a1 54 72 a4 00       	mov    0xa47254,%eax
  8030ef:	05 00 00 00 80       	add    $0x80000000,%eax
  8030f4:	c1 e8 0c             	shr    $0xc,%eax
  8030f7:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  8030fa:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  803101:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  803108:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  80310f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  803116:	eb 64                	jmp    80317c <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  803118:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80311b:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803122:	83 f8 02             	cmp    $0x2,%eax
  803125:	75 48                	jne    80316f <malloc+0xe5>
			if (areaSize[i] ==needed) {
  803127:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80312a:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803131:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803134:	75 08                	jne    80313e <malloc+0xb4>
				start=i;
  803136:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803139:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  80313c:	eb 46                	jmp    803184 <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  80313e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803141:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803148:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80314b:	76 22                	jbe    80316f <malloc+0xe5>
  80314d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803150:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803157:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80315a:	76 13                	jbe    80316f <malloc+0xe5>
				worstIndex = i;
  80315c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80315f:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  803162:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803165:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  80316c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  80316f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803172:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803179:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  80317c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80317f:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  803182:	72 94                	jb     803118 <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  803184:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803188:	75 36                	jne    8031c0 <malloc+0x136>
  80318a:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  80318e:	74 30                	je     8031c0 <malloc+0x136>
		start = worstIndex;
  803190:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803193:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  803196:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803199:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80319c:	01 c2                	add    %eax,%edx
  80319e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031a1:	2b 45 dc             	sub    -0x24(%ebp),%eax
  8031a4:	89 04 95 40 72 94 00 	mov    %eax,0x947240(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  8031ab:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8031ae:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8031b1:	01 d0                	add    %edx,%eax
  8031b3:	c7 04 85 40 72 9c 00 	movl   $0x2,0x9c7240(,%eax,4)
  8031ba:	02 00 00 00 
  8031be:	eb 43                	jmp    803203 <malloc+0x179>

	else if (start ==NO_AREA){
  8031c0:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8031c4:	75 3d                	jne    803203 <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  8031c6:	a1 54 72 a4 00       	mov    0xa47254,%eax
  8031cb:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8031d0:	29 c2                	sub    %eax,%edx
  8031d2:	89 d0                	mov    %edx,%eax
  8031d4:	c1 e8 0c             	shr    $0xc,%eax
  8031d7:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  8031da:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8031dd:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  8031e0:	76 07                	jbe    8031e9 <malloc+0x15f>
  8031e2:	b8 00 00 00 00       	mov    $0x0,%eax
  8031e7:	eb 5b                	jmp    803244 <malloc+0x1ba>

		start=usedPages;
  8031e9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8031ec:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  8031ef:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8031f2:	c1 e0 0c             	shl    $0xc,%eax
  8031f5:	89 c2                	mov    %eax,%edx
  8031f7:	a1 54 72 a4 00       	mov    0xa47254,%eax
  8031fc:	01 d0                	add    %edx,%eax
  8031fe:	a3 54 72 a4 00       	mov    %eax,0xa47254

	areaSize[start]= needed;
  803203:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803206:	8b 55 dc             	mov    -0x24(%ebp),%edx
  803209:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
	areaState[start]= AREA_USED;
  803210:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803213:	c7 04 85 40 72 9c 00 	movl   $0x1,0x9c7240(,%eax,4)
  80321a:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  80321e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803221:	05 00 00 08 00       	add    $0x80000,%eax
  803226:	c1 e0 0c             	shl    $0xc,%eax
  803229:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  80322c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80322f:	c1 e0 0c             	shl    $0xc,%eax
  803232:	83 ec 08             	sub    $0x8,%esp
  803235:	50                   	push   %eax
  803236:	ff 75 d0             	pushl  -0x30(%ebp)
  803239:	e8 47 0f 00 00       	call   804185 <sys_allocate_user_mem>
  80323e:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  803241:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  803244:	c9                   	leave  
  803245:	c3                   	ret    

00803246 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  803246:	55                   	push   %ebp
  803247:	89 e5                	mov    %esp,%ebp
  803249:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  80324c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803250:	0f 84 ea 01 00 00    	je     803440 <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  803256:	8b 45 08             	mov    0x8(%ebp),%eax
  803259:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  80325c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80325f:	85 c0                	test   %eax,%eax
  803261:	79 0a                	jns    80326d <free+0x27>
  803263:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803268:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  80326b:	72 17                	jb     803284 <free+0x3e>
  80326d:	83 ec 04             	sub    $0x4,%esp
  803270:	68 28 62 80 00       	push   $0x806228
  803275:	68 86 00 00 00       	push   $0x86
  80327a:	68 3f 62 80 00       	push   $0x80623f
  80327f:	e8 9a eb ff ff       	call   801e1e <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  803284:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803287:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80328a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80328d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803292:	05 00 00 00 80       	add    $0x80000000,%eax
  803297:	c1 e8 0c             	shr    $0xc,%eax
  80329a:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  80329d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032a0:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  8032a7:	83 f8 03             	cmp    $0x3,%eax
  8032aa:	75 13                	jne    8032bf <free+0x79>
		free_block(virtual_address);
  8032ac:	83 ec 0c             	sub    $0xc,%esp
  8032af:	ff 75 08             	pushl  0x8(%ebp)
  8032b2:	e8 0b 13 00 00       	call   8045c2 <free_block>
  8032b7:	83 c4 10             	add    $0x10,%esp
		return;}
  8032ba:	e9 82 01 00 00       	jmp    803441 <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  8032bf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032c2:	25 ff 0f 00 00       	and    $0xfff,%eax
  8032c7:	85 c0                	test   %eax,%eax
  8032c9:	75 0f                	jne    8032da <free+0x94>
  8032cb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032ce:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  8032d5:	83 f8 01             	cmp    $0x1,%eax
  8032d8:	74 17                	je     8032f1 <free+0xab>
  8032da:	83 ec 04             	sub    $0x4,%esp
  8032dd:	68 28 62 80 00       	push   $0x806228
  8032e2:	68 8e 00 00 00       	push   $0x8e
  8032e7:	68 3f 62 80 00       	push   $0x80623f
  8032ec:	e8 2d eb ff ff       	call   801e1e <_panic>

	uint32 n =areaSize[index];
  8032f1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032f4:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8032fb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  8032fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803301:	c1 e0 0c             	shl    $0xc,%eax
  803304:	83 ec 08             	sub    $0x8,%esp
  803307:	50                   	push   %eax
  803308:	ff 75 e4             	pushl  -0x1c(%ebp)
  80330b:	e8 59 0e 00 00       	call   804169 <sys_free_user_mem>
  803310:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  803313:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803316:	c7 04 85 40 72 9c 00 	movl   $0x2,0x9c7240(,%eax,4)
  80331d:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  803321:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803326:	05 00 00 00 80       	add    $0x80000000,%eax
  80332b:	c1 e8 0c             	shr    $0xc,%eax
  80332e:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  803331:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803334:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803337:	01 d0                	add    %edx,%eax
  803339:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  80333c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80333f:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803342:	73 45                	jae    803389 <free+0x143>
  803344:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803347:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  80334e:	83 f8 02             	cmp    $0x2,%eax
  803351:	75 36                	jne    803389 <free+0x143>
		n +=areaSize[next];
  803353:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803356:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  80335d:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  803360:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803363:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  80336a:	00 00 00 00 
		areaState[next] =AREA_NONE;
  80336e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803371:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  803378:	00 00 00 00 
		areaSize[index] =n;}
  80337c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80337f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803382:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)

	uint32 prev =NO_AREA;
  803389:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  803390:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  803397:	eb 13                	jmp    8033ac <free+0x166>
		prev =i;
  803399:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80339c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  80339f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033a2:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8033a9:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  8033ac:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033af:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8033b2:	72 e5                	jb     803399 <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  8033b4:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  8033b8:	74 4b                	je     803405 <free+0x1bf>
  8033ba:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033bd:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  8033c4:	83 f8 02             	cmp    $0x2,%eax
  8033c7:	75 3c                	jne    803405 <free+0x1bf>
		n +=areaSize[prev];
  8033c9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033cc:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8033d3:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  8033d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033d9:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  8033e0:	00 00 00 00 
		areaState[index] =AREA_NONE;
  8033e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033e7:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  8033ee:	00 00 00 00 
		areaSize[prev] =n;
  8033f2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033f5:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8033f8:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
		index = prev;}
  8033ff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803402:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  803405:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803408:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80340b:	01 d0                	add    %edx,%eax
  80340d:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803410:	75 2f                	jne    803441 <free+0x1fb>
		areaSize[index] =0;
  803412:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803415:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  80341c:	00 00 00 00 
		areaState[index] =AREA_NONE;
  803420:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803423:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  80342a:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  80342e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803431:	05 00 00 08 00       	add    $0x80000,%eax
  803436:	c1 e0 0c             	shl    $0xc,%eax
  803439:	a3 54 72 a4 00       	mov    %eax,0xa47254
  80343e:	eb 01                	jmp    803441 <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  803440:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  803441:	c9                   	leave  
  803442:	c3                   	ret    

00803443 <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  803443:	55                   	push   %ebp
  803444:	89 e5                	mov    %esp,%ebp
  803446:	83 ec 58             	sub    $0x58,%esp
  803449:	8b 45 10             	mov    0x10(%ebp),%eax
  80344c:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80344f:	e8 7d fb ff ff       	call   802fd1 <uheap_init>
	if (size == 0) return NULL ;
  803454:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803458:	75 0a                	jne    803464 <smalloc+0x21>
  80345a:	b8 00 00 00 00       	mov    $0x0,%eax
  80345f:	e9 e4 02 00 00       	jmp    803748 <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  803464:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803468:	75 0a                	jne    803474 <smalloc+0x31>
  80346a:	b8 00 00 00 00       	mov    $0x0,%eax
  80346f:	e9 d4 02 00 00       	jmp    803748 <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  803474:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  80347b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80347e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803481:	01 d0                	add    %edx,%eax
  803483:	48                   	dec    %eax
  803484:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  803487:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80348a:	ba 00 00 00 00       	mov    $0x0,%edx
  80348f:	f7 75 d8             	divl   -0x28(%ebp)
  803492:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803495:	29 d0                	sub    %edx,%eax
  803497:	c1 e8 0c             	shr    $0xc,%eax
  80349a:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  80349d:	a1 54 72 a4 00       	mov    0xa47254,%eax
  8034a2:	05 00 00 00 80       	add    $0x80000000,%eax
  8034a7:	c1 e8 0c             	shr    $0xc,%eax
  8034aa:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  8034ad:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  8034b4:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  8034bb:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  8034c2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  8034c9:	eb 64                	jmp    80352f <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  8034cb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034ce:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  8034d5:	83 f8 02             	cmp    $0x2,%eax
  8034d8:	75 48                	jne    803522 <smalloc+0xdf>
		if (areaSize[i] == need){
  8034da:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034dd:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8034e4:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8034e7:	75 08                	jne    8034f1 <smalloc+0xae>
		 bgin = i;
  8034e9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034ec:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  8034ef:	eb 46                	jmp    803537 <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  8034f1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034f4:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8034fb:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8034fe:	76 22                	jbe    803522 <smalloc+0xdf>
  803500:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803503:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  80350a:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80350d:	76 13                	jbe    803522 <smalloc+0xdf>
				gindex=i;
  80350f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803512:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  803515:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803518:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  80351f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  803522:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803525:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  80352c:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  80352f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803532:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803535:	72 94                	jb     8034cb <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  803537:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80353b:	75 36                	jne    803573 <smalloc+0x130>
  80353d:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  803541:	74 30                	je     803573 <smalloc+0x130>
		bgin = gindex;
  803543:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803546:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  803549:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80354c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80354f:	01 c2                	add    %eax,%edx
  803551:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803554:	2b 45 d0             	sub    -0x30(%ebp),%eax
  803557:	89 04 95 40 72 94 00 	mov    %eax,0x947240(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  80355e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803561:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803564:	01 d0                	add    %edx,%eax
  803566:	c7 04 85 40 72 9c 00 	movl   $0x2,0x9c7240(,%eax,4)
  80356d:	02 00 00 00 
  803571:	eb 46                	jmp    8035b9 <smalloc+0x176>
	else if (bgin==NO_AREA) {
  803573:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803577:	75 40                	jne    8035b9 <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  803579:	a1 54 72 a4 00       	mov    0xa47254,%eax
  80357e:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  803583:	29 c2                	sub    %eax,%edx
  803585:	89 d0                	mov    %edx,%eax
  803587:	c1 e8 0c             	shr    $0xc,%eax
  80358a:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  80358d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803590:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  803593:	76 0a                	jbe    80359f <smalloc+0x15c>
  803595:	b8 00 00 00 00       	mov    $0x0,%eax
  80359a:	e9 a9 01 00 00       	jmp    803748 <smalloc+0x305>
	bgin = uPag;
  80359f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8035a2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  8035a5:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8035a8:	c1 e0 0c             	shl    $0xc,%eax
  8035ab:	89 c2                	mov    %eax,%edx
  8035ad:	a1 54 72 a4 00       	mov    0xa47254,%eax
  8035b2:	01 d0                	add    %edx,%eax
  8035b4:	a3 54 72 a4 00       	mov    %eax,0xa47254
}
	areaSize[bgin]=need;
  8035b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035bc:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8035bf:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
	areaState[bgin]=AREA_USED;
  8035c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035c9:	c7 04 85 40 72 9c 00 	movl   $0x1,0x9c7240(,%eax,4)
  8035d0:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  8035d4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035d7:	05 00 00 08 00       	add    $0x80000,%eax
  8035dc:	c1 e0 0c             	shl    $0xc,%eax
  8035df:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  8035e2:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8035e5:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  8035e9:	52                   	push   %edx
  8035ea:	50                   	push   %eax
  8035eb:	ff 75 0c             	pushl  0xc(%ebp)
  8035ee:	ff 75 08             	pushl  0x8(%ebp)
  8035f1:	e8 2f 08 00 00       	call   803e25 <sys_create_shared_object>
  8035f6:	83 c4 10             	add    $0x10,%esp
  8035f9:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  8035fc:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  803600:	0f 89 3f 01 00 00    	jns    803745 <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  803606:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803609:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803610:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  803613:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803616:	c7 04 85 40 72 9c 00 	movl   $0x2,0x9c7240(,%eax,4)
  80361d:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  803621:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803626:	05 00 00 00 80       	add    $0x80000000,%eax
  80362b:	c1 e8 0c             	shr    $0xc,%eax
  80362e:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  803631:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803634:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803637:	01 d0                	add    %edx,%eax
  803639:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  80363c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80363f:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803642:	73 45                	jae    803689 <smalloc+0x246>
  803644:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803647:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  80364e:	83 f8 02             	cmp    $0x2,%eax
  803651:	75 36                	jne    803689 <smalloc+0x246>
				n +=areaSize[next];
  803653:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803656:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  80365d:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  803660:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803663:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  80366a:	00 00 00 00 
				areaState[next] = AREA_NONE;
  80366e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803671:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  803678:	00 00 00 00 
                areaSize[bgin] = n; }
  80367c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80367f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803682:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
			    uint32 pre = NO_AREA;
  803689:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  803690:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  803697:	eb 13                	jmp    8036ac <smalloc+0x269>
				pre = scann;
  803699:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80369c:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  80369f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8036a2:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8036a9:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  8036ac:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8036af:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8036b2:	72 e5                	jb     803699 <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  8036b4:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  8036b8:	74 4b                	je     803705 <smalloc+0x2c2>
  8036ba:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036bd:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  8036c4:	83 f8 02             	cmp    $0x2,%eax
  8036c7:	75 3c                	jne    803705 <smalloc+0x2c2>
				n+=areaSize[pre];
  8036c9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036cc:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8036d3:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  8036d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8036d9:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  8036e0:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  8036e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8036e7:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  8036ee:	00 00 00 00 
				areaSize[pre] = n;
  8036f2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036f5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8036f8:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
				bgin = pre;
  8036ff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803702:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  803705:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803708:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80370b:	01 d0                	add    %edx,%eax
  80370d:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803710:	75 2c                	jne    80373e <smalloc+0x2fb>
				areaSize[bgin]= 0;
  803712:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803715:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  80371c:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  803720:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803723:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  80372a:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  80372e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803731:	05 00 00 08 00       	add    $0x80000,%eax
  803736:	c1 e0 0c             	shl    $0xc,%eax
  803739:	a3 54 72 a4 00       	mov    %eax,0xa47254
			return NULL; }
  80373e:	b8 00 00 00 00       	mov    $0x0,%eax
  803743:	eb 03                	jmp    803748 <smalloc+0x305>
	return (void*)address;
  803745:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  803748:	c9                   	leave  
  803749:	c3                   	ret    

0080374a <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  80374a:	55                   	push   %ebp
  80374b:	89 e5                	mov    %esp,%ebp
  80374d:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803750:	e8 7c f8 ff ff       	call   802fd1 <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  803755:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803759:	75 0a                	jne    803765 <sget+0x1b>
  80375b:	b8 00 00 00 00       	mov    $0x0,%eax
  803760:	e9 08 03 00 00       	jmp    803a6d <sget+0x323>
	int size = 0;
  803765:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  80376c:	8b 45 08             	mov    0x8(%ebp),%eax
  80376f:	83 ec 04             	sub    $0x4,%esp
  803772:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  803775:	52                   	push   %edx
  803776:	ff 75 0c             	pushl  0xc(%ebp)
  803779:	50                   	push   %eax
  80377a:	e8 d0 06 00 00       	call   803e4f <sys_get_share_info>
  80377f:	83 c4 10             	add    $0x10,%esp
  803782:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  803785:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  803789:	78 07                	js     803792 <sget+0x48>
  80378b:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  80378e:	85 c0                	test   %eax,%eax
  803790:	7f 0a                	jg     80379c <sget+0x52>
  803792:	b8 00 00 00 00       	mov    $0x0,%eax
  803797:	e9 d1 02 00 00       	jmp    803a6d <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  80379c:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  8037a3:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  8037a6:	89 c2                	mov    %eax,%edx
  8037a8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8037ab:	01 d0                	add    %edx,%eax
  8037ad:	48                   	dec    %eax
  8037ae:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8037b1:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8037b4:	ba 00 00 00 00       	mov    $0x0,%edx
  8037b9:	f7 75 d4             	divl   -0x2c(%ebp)
  8037bc:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8037bf:	29 d0                	sub    %edx,%eax
  8037c1:	c1 e8 0c             	shr    $0xc,%eax
  8037c4:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8037c7:	a1 54 72 a4 00       	mov    0xa47254,%eax
  8037cc:	05 00 00 00 80       	add    $0x80000000,%eax
  8037d1:	c1 e8 0c             	shr    $0xc,%eax
  8037d4:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  8037d7:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  8037de:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  8037e5:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  8037ec:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  8037f3:	eb 64                	jmp    803859 <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  8037f5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8037f8:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  8037ff:	83 f8 02             	cmp    $0x2,%eax
  803802:	75 48                	jne    80384c <sget+0x102>
		if (areaSize[i]==need) {
  803804:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803807:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  80380e:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803811:	75 08                	jne    80381b <sget+0xd1>
			bgin =i;
  803813:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803816:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  803819:	eb 46                	jmp    803861 <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  80381b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80381e:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803825:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803828:	76 22                	jbe    80384c <sget+0x102>
  80382a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80382d:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803834:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803837:	76 13                	jbe    80384c <sget+0x102>
			gindex = i;
  803839:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80383c:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  80383f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803842:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803849:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  80384c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80384f:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803856:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  803859:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80385c:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80385f:	72 94                	jb     8037f5 <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  803861:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803865:	75 36                	jne    80389d <sget+0x153>
  803867:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  80386b:	74 30                	je     80389d <sget+0x153>
	 bgin = gindex;
  80386d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803870:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  803873:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803876:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803879:	01 c2                	add    %eax,%edx
  80387b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80387e:	2b 45 cc             	sub    -0x34(%ebp),%eax
  803881:	89 04 95 40 72 94 00 	mov    %eax,0x947240(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  803888:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80388b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80388e:	01 d0                	add    %edx,%eax
  803890:	c7 04 85 40 72 9c 00 	movl   $0x2,0x9c7240(,%eax,4)
  803897:	02 00 00 00 
  80389b:	eb 46                	jmp    8038e3 <sget+0x199>
  80389d:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8038a1:	75 40                	jne    8038e3 <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  8038a3:	a1 54 72 a4 00       	mov    0xa47254,%eax
  8038a8:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8038ad:	29 c2                	sub    %eax,%edx
  8038af:	89 d0                	mov    %edx,%eax
  8038b1:	c1 e8 0c             	shr    $0xc,%eax
  8038b4:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  8038b7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8038ba:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  8038bd:	76 0a                	jbe    8038c9 <sget+0x17f>
  8038bf:	b8 00 00 00 00       	mov    $0x0,%eax
  8038c4:	e9 a4 01 00 00       	jmp    803a6d <sget+0x323>
		bgin = usPag;
  8038c9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8038cc:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  8038cf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8038d2:	c1 e0 0c             	shl    $0xc,%eax
  8038d5:	89 c2                	mov    %eax,%edx
  8038d7:	a1 54 72 a4 00       	mov    0xa47254,%eax
  8038dc:	01 d0                	add    %edx,%eax
  8038de:	a3 54 72 a4 00       	mov    %eax,0xa47254
	}
	areaSize[bgin] = need;
  8038e3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8038e6:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8038e9:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
	areaState[bgin] = AREA_USED;
  8038f0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8038f3:	c7 04 85 40 72 9c 00 	movl   $0x1,0x9c7240(,%eax,4)
  8038fa:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  8038fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803901:	05 00 00 08 00       	add    $0x80000,%eax
  803906:	c1 e0 0c             	shl    $0xc,%eax
  803909:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  80390c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80390f:	83 ec 08             	sub    $0x8,%esp
  803912:	50                   	push   %eax
  803913:	ff 75 d8             	pushl  -0x28(%ebp)
  803916:	e8 52 05 00 00       	call   803e6d <sys_get_shared_object>
  80391b:	83 c4 10             	add    $0x10,%esp
  80391e:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  803921:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  803925:	0f 89 3f 01 00 00    	jns    803a6a <sget+0x320>
		uint32 n = areaSize[bgin];
  80392b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80392e:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803935:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  803938:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80393b:	c7 04 85 40 72 9c 00 	movl   $0x2,0x9c7240(,%eax,4)
  803942:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  803946:	a1 54 72 a4 00       	mov    0xa47254,%eax
  80394b:	05 00 00 00 80       	add    $0x80000000,%eax
  803950:	c1 e8 0c             	shr    $0xc,%eax
  803953:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  803956:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803959:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80395c:	01 d0                	add    %edx,%eax
  80395e:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  803961:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803964:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  803967:	73 45                	jae    8039ae <sget+0x264>
  803969:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80396c:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803973:	83 f8 02             	cmp    $0x2,%eax
  803976:	75 36                	jne    8039ae <sget+0x264>
		n += areaSize[next];
  803978:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80397b:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803982:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  803985:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803988:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  80398f:	00 00 00 00 
			areaState[next] = AREA_NONE;
  803993:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803996:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  80399d:	00 00 00 00 
			areaSize[bgin] = n;}
  8039a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8039a4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8039a7:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
		uint32 pre = NO_AREA;
  8039ae:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  8039b5:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  8039bc:	eb 13                	jmp    8039d1 <sget+0x287>
			 pre=scann;
  8039be:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8039c1:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  8039c4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8039c7:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8039ce:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  8039d1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8039d4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8039d7:	72 e5                	jb     8039be <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  8039d9:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  8039dd:	74 4b                	je     803a2a <sget+0x2e0>
  8039df:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8039e2:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  8039e9:	83 f8 02             	cmp    $0x2,%eax
  8039ec:	75 3c                	jne    803a2a <sget+0x2e0>
			n += areaSize[pre];
  8039ee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8039f1:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8039f8:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  8039fb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8039fe:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  803a05:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  803a09:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a0c:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  803a13:	00 00 00 00 
			areaSize[pre]=n;
  803a17:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803a1a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803a1d:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
			bgin = pre;}
  803a24:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803a27:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  803a2a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803a2d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803a30:	01 d0                	add    %edx,%eax
  803a32:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  803a35:	75 2c                	jne    803a63 <sget+0x319>
			areaSize[bgin] = 0;
  803a37:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a3a:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  803a41:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  803a45:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a48:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  803a4f:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  803a53:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a56:	05 00 00 08 00       	add    $0x80000,%eax
  803a5b:	c1 e0 0c             	shl    $0xc,%eax
  803a5e:	a3 54 72 a4 00       	mov    %eax,0xa47254
		return NULL;
  803a63:	b8 00 00 00 00       	mov    $0x0,%eax
  803a68:	eb 03                	jmp    803a6d <sget+0x323>
	}
	    return (void*)address;
  803a6a:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  803a6d:	c9                   	leave  
  803a6e:	c3                   	ret    

00803a6f <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803a6f:	55                   	push   %ebp
  803a70:	89 e5                	mov    %esp,%ebp
  803a72:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  803a75:	8b 45 08             	mov    0x8(%ebp),%eax
  803a78:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  803a7b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803a7e:	85 c0                	test   %eax,%eax
  803a80:	79 16                	jns    803a98 <sfree+0x29>
  803a82:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803a87:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  803a8a:	73 0c                	jae    803a98 <sfree+0x29>
  803a8c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803a8f:	25 ff 0f 00 00       	and    $0xfff,%eax
  803a94:	85 c0                	test   %eax,%eax
  803a96:	74 17                	je     803aaf <sfree+0x40>
  803a98:	83 ec 04             	sub    $0x4,%esp
  803a9b:	68 4b 62 80 00       	push   $0x80624b
  803aa0:	68 4e 01 00 00       	push   $0x14e
  803aa5:	68 3f 62 80 00       	push   $0x80623f
  803aaa:	e8 6f e3 ff ff       	call   801e1e <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  803aaf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803ab2:	05 00 00 00 80       	add    $0x80000000,%eax
  803ab7:	c1 e8 0c             	shr    $0xc,%eax
  803aba:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  803abd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ac0:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803ac7:	83 f8 01             	cmp    $0x1,%eax
  803aca:	74 17                	je     803ae3 <sfree+0x74>
  803acc:	83 ec 04             	sub    $0x4,%esp
  803acf:	68 4b 62 80 00       	push   $0x80624b
  803ad4:	68 50 01 00 00       	push   $0x150
  803ad9:	68 3f 62 80 00       	push   $0x80623f
  803ade:	e8 3b e3 ff ff       	call   801e1e <_panic>
	sys_delete_shared_object(0, virtual_address);
  803ae3:	83 ec 08             	sub    $0x8,%esp
  803ae6:	ff 75 08             	pushl  0x8(%ebp)
  803ae9:	6a 00                	push   $0x0
  803aeb:	e8 9a 03 00 00       	call   803e8a <sys_delete_shared_object>
  803af0:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  803af3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803af6:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803afd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  803b00:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b03:	c7 04 85 40 72 9c 00 	movl   $0x2,0x9c7240(,%eax,4)
  803b0a:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  803b0e:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803b13:	05 00 00 00 80       	add    $0x80000000,%eax
  803b18:	c1 e8 0c             	shr    $0xc,%eax
  803b1b:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  803b1e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803b21:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803b24:	01 d0                	add    %edx,%eax
  803b26:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  803b29:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803b2c:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803b2f:	73 45                	jae    803b76 <sfree+0x107>
  803b31:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803b34:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803b3b:	83 f8 02             	cmp    $0x2,%eax
  803b3e:	75 36                	jne    803b76 <sfree+0x107>
			n += areaSize[next];
  803b40:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803b43:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803b4a:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  803b4d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803b50:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  803b57:	00 00 00 00 
			areaState[next] = AREA_NONE;
  803b5b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803b5e:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  803b65:	00 00 00 00 
			areaSize[start] = n;
  803b69:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b6c:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803b6f:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
	}
	uint32 prev = NO_AREA;
  803b76:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  803b7d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  803b84:	eb 13                	jmp    803b99 <sfree+0x12a>
		prev = k;
  803b86:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803b89:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  803b8c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803b8f:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803b96:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  803b99:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803b9c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803b9f:	72 e5                	jb     803b86 <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  803ba1:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  803ba5:	74 4b                	je     803bf2 <sfree+0x183>
  803ba7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803baa:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803bb1:	83 f8 02             	cmp    $0x2,%eax
  803bb4:	75 3c                	jne    803bf2 <sfree+0x183>
		n += areaSize[prev];
  803bb6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803bb9:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803bc0:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  803bc3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803bc6:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  803bcd:	00 00 00 00 
		areaState[start] = AREA_NONE;
  803bd1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803bd4:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  803bdb:	00 00 00 00 
		areaSize[prev] = n;
  803bdf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803be2:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803be5:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
		start = prev;
  803bec:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803bef:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  803bf2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803bf5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803bf8:	01 d0                	add    %edx,%eax
  803bfa:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803bfd:	75 2c                	jne    803c2b <sfree+0x1bc>
		areaSize[start] = 0;
  803bff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c02:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  803c09:	00 00 00 00 
		areaState[start] = AREA_NONE;
  803c0d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c10:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  803c17:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  803c1b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c1e:	05 00 00 08 00       	add    $0x80000,%eax
  803c23:	c1 e0 0c             	shl    $0xc,%eax
  803c26:	a3 54 72 a4 00       	mov    %eax,0xa47254
	}
}
  803c2b:	90                   	nop
  803c2c:	c9                   	leave  
  803c2d:	c3                   	ret    

00803c2e <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803c2e:	55                   	push   %ebp
  803c2f:	89 e5                	mov    %esp,%ebp
  803c31:	57                   	push   %edi
  803c32:	56                   	push   %esi
  803c33:	53                   	push   %ebx
  803c34:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803c37:	8b 45 08             	mov    0x8(%ebp),%eax
  803c3a:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c3d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803c40:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803c43:	8b 7d 18             	mov    0x18(%ebp),%edi
  803c46:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803c49:	cd 30                	int    $0x30
  803c4b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803c4e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803c51:	83 c4 10             	add    $0x10,%esp
  803c54:	5b                   	pop    %ebx
  803c55:	5e                   	pop    %esi
  803c56:	5f                   	pop    %edi
  803c57:	5d                   	pop    %ebp
  803c58:	c3                   	ret    

00803c59 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803c59:	55                   	push   %ebp
  803c5a:	89 e5                	mov    %esp,%ebp
  803c5c:	83 ec 04             	sub    $0x4,%esp
  803c5f:	8b 45 10             	mov    0x10(%ebp),%eax
  803c62:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803c65:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803c68:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803c6c:	8b 45 08             	mov    0x8(%ebp),%eax
  803c6f:	6a 00                	push   $0x0
  803c71:	51                   	push   %ecx
  803c72:	52                   	push   %edx
  803c73:	ff 75 0c             	pushl  0xc(%ebp)
  803c76:	50                   	push   %eax
  803c77:	6a 00                	push   $0x0
  803c79:	e8 b0 ff ff ff       	call   803c2e <syscall>
  803c7e:	83 c4 18             	add    $0x18,%esp
}
  803c81:	90                   	nop
  803c82:	c9                   	leave  
  803c83:	c3                   	ret    

00803c84 <sys_cgetc>:

int
sys_cgetc(void)
{
  803c84:	55                   	push   %ebp
  803c85:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  803c87:	6a 00                	push   $0x0
  803c89:	6a 00                	push   $0x0
  803c8b:	6a 00                	push   $0x0
  803c8d:	6a 00                	push   $0x0
  803c8f:	6a 00                	push   $0x0
  803c91:	6a 02                	push   $0x2
  803c93:	e8 96 ff ff ff       	call   803c2e <syscall>
  803c98:	83 c4 18             	add    $0x18,%esp
}
  803c9b:	c9                   	leave  
  803c9c:	c3                   	ret    

00803c9d <sys_lock_cons>:

void sys_lock_cons(void)
{
  803c9d:	55                   	push   %ebp
  803c9e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  803ca0:	6a 00                	push   $0x0
  803ca2:	6a 00                	push   $0x0
  803ca4:	6a 00                	push   $0x0
  803ca6:	6a 00                	push   $0x0
  803ca8:	6a 00                	push   $0x0
  803caa:	6a 03                	push   $0x3
  803cac:	e8 7d ff ff ff       	call   803c2e <syscall>
  803cb1:	83 c4 18             	add    $0x18,%esp
}
  803cb4:	90                   	nop
  803cb5:	c9                   	leave  
  803cb6:	c3                   	ret    

00803cb7 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803cb7:	55                   	push   %ebp
  803cb8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803cba:	6a 00                	push   $0x0
  803cbc:	6a 00                	push   $0x0
  803cbe:	6a 00                	push   $0x0
  803cc0:	6a 00                	push   $0x0
  803cc2:	6a 00                	push   $0x0
  803cc4:	6a 04                	push   $0x4
  803cc6:	e8 63 ff ff ff       	call   803c2e <syscall>
  803ccb:	83 c4 18             	add    $0x18,%esp
}
  803cce:	90                   	nop
  803ccf:	c9                   	leave  
  803cd0:	c3                   	ret    

00803cd1 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803cd1:	55                   	push   %ebp
  803cd2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803cd4:	8b 55 0c             	mov    0xc(%ebp),%edx
  803cd7:	8b 45 08             	mov    0x8(%ebp),%eax
  803cda:	6a 00                	push   $0x0
  803cdc:	6a 00                	push   $0x0
  803cde:	6a 00                	push   $0x0
  803ce0:	52                   	push   %edx
  803ce1:	50                   	push   %eax
  803ce2:	6a 08                	push   $0x8
  803ce4:	e8 45 ff ff ff       	call   803c2e <syscall>
  803ce9:	83 c4 18             	add    $0x18,%esp
}
  803cec:	c9                   	leave  
  803ced:	c3                   	ret    

00803cee <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803cee:	55                   	push   %ebp
  803cef:	89 e5                	mov    %esp,%ebp
  803cf1:	56                   	push   %esi
  803cf2:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803cf3:	8b 75 18             	mov    0x18(%ebp),%esi
  803cf6:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803cf9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803cfc:	8b 55 0c             	mov    0xc(%ebp),%edx
  803cff:	8b 45 08             	mov    0x8(%ebp),%eax
  803d02:	56                   	push   %esi
  803d03:	53                   	push   %ebx
  803d04:	51                   	push   %ecx
  803d05:	52                   	push   %edx
  803d06:	50                   	push   %eax
  803d07:	6a 09                	push   $0x9
  803d09:	e8 20 ff ff ff       	call   803c2e <syscall>
  803d0e:	83 c4 18             	add    $0x18,%esp
}
  803d11:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803d14:	5b                   	pop    %ebx
  803d15:	5e                   	pop    %esi
  803d16:	5d                   	pop    %ebp
  803d17:	c3                   	ret    

00803d18 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803d18:	55                   	push   %ebp
  803d19:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803d1b:	6a 00                	push   $0x0
  803d1d:	6a 00                	push   $0x0
  803d1f:	6a 00                	push   $0x0
  803d21:	6a 00                	push   $0x0
  803d23:	ff 75 08             	pushl  0x8(%ebp)
  803d26:	6a 0a                	push   $0xa
  803d28:	e8 01 ff ff ff       	call   803c2e <syscall>
  803d2d:	83 c4 18             	add    $0x18,%esp
}
  803d30:	c9                   	leave  
  803d31:	c3                   	ret    

00803d32 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803d32:	55                   	push   %ebp
  803d33:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803d35:	6a 00                	push   $0x0
  803d37:	6a 00                	push   $0x0
  803d39:	6a 00                	push   $0x0
  803d3b:	ff 75 0c             	pushl  0xc(%ebp)
  803d3e:	ff 75 08             	pushl  0x8(%ebp)
  803d41:	6a 0b                	push   $0xb
  803d43:	e8 e6 fe ff ff       	call   803c2e <syscall>
  803d48:	83 c4 18             	add    $0x18,%esp
}
  803d4b:	c9                   	leave  
  803d4c:	c3                   	ret    

00803d4d <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803d4d:	55                   	push   %ebp
  803d4e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803d50:	6a 00                	push   $0x0
  803d52:	6a 00                	push   $0x0
  803d54:	6a 00                	push   $0x0
  803d56:	6a 00                	push   $0x0
  803d58:	6a 00                	push   $0x0
  803d5a:	6a 0c                	push   $0xc
  803d5c:	e8 cd fe ff ff       	call   803c2e <syscall>
  803d61:	83 c4 18             	add    $0x18,%esp
}
  803d64:	c9                   	leave  
  803d65:	c3                   	ret    

00803d66 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803d66:	55                   	push   %ebp
  803d67:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803d69:	6a 00                	push   $0x0
  803d6b:	6a 00                	push   $0x0
  803d6d:	6a 00                	push   $0x0
  803d6f:	6a 00                	push   $0x0
  803d71:	6a 00                	push   $0x0
  803d73:	6a 0d                	push   $0xd
  803d75:	e8 b4 fe ff ff       	call   803c2e <syscall>
  803d7a:	83 c4 18             	add    $0x18,%esp
}
  803d7d:	c9                   	leave  
  803d7e:	c3                   	ret    

00803d7f <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803d7f:	55                   	push   %ebp
  803d80:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803d82:	6a 00                	push   $0x0
  803d84:	6a 00                	push   $0x0
  803d86:	6a 00                	push   $0x0
  803d88:	6a 00                	push   $0x0
  803d8a:	6a 00                	push   $0x0
  803d8c:	6a 0e                	push   $0xe
  803d8e:	e8 9b fe ff ff       	call   803c2e <syscall>
  803d93:	83 c4 18             	add    $0x18,%esp
}
  803d96:	c9                   	leave  
  803d97:	c3                   	ret    

00803d98 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803d98:	55                   	push   %ebp
  803d99:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803d9b:	6a 00                	push   $0x0
  803d9d:	6a 00                	push   $0x0
  803d9f:	6a 00                	push   $0x0
  803da1:	6a 00                	push   $0x0
  803da3:	6a 00                	push   $0x0
  803da5:	6a 0f                	push   $0xf
  803da7:	e8 82 fe ff ff       	call   803c2e <syscall>
  803dac:	83 c4 18             	add    $0x18,%esp
}
  803daf:	c9                   	leave  
  803db0:	c3                   	ret    

00803db1 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803db1:	55                   	push   %ebp
  803db2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803db4:	6a 00                	push   $0x0
  803db6:	6a 00                	push   $0x0
  803db8:	6a 00                	push   $0x0
  803dba:	6a 00                	push   $0x0
  803dbc:	ff 75 08             	pushl  0x8(%ebp)
  803dbf:	6a 10                	push   $0x10
  803dc1:	e8 68 fe ff ff       	call   803c2e <syscall>
  803dc6:	83 c4 18             	add    $0x18,%esp
}
  803dc9:	c9                   	leave  
  803dca:	c3                   	ret    

00803dcb <sys_scarce_memory>:

void sys_scarce_memory()
{
  803dcb:	55                   	push   %ebp
  803dcc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803dce:	6a 00                	push   $0x0
  803dd0:	6a 00                	push   $0x0
  803dd2:	6a 00                	push   $0x0
  803dd4:	6a 00                	push   $0x0
  803dd6:	6a 00                	push   $0x0
  803dd8:	6a 11                	push   $0x11
  803dda:	e8 4f fe ff ff       	call   803c2e <syscall>
  803ddf:	83 c4 18             	add    $0x18,%esp
}
  803de2:	90                   	nop
  803de3:	c9                   	leave  
  803de4:	c3                   	ret    

00803de5 <sys_cputc>:

void
sys_cputc(const char c)
{
  803de5:	55                   	push   %ebp
  803de6:	89 e5                	mov    %esp,%ebp
  803de8:	83 ec 04             	sub    $0x4,%esp
  803deb:	8b 45 08             	mov    0x8(%ebp),%eax
  803dee:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803df1:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803df5:	6a 00                	push   $0x0
  803df7:	6a 00                	push   $0x0
  803df9:	6a 00                	push   $0x0
  803dfb:	6a 00                	push   $0x0
  803dfd:	50                   	push   %eax
  803dfe:	6a 01                	push   $0x1
  803e00:	e8 29 fe ff ff       	call   803c2e <syscall>
  803e05:	83 c4 18             	add    $0x18,%esp
}
  803e08:	90                   	nop
  803e09:	c9                   	leave  
  803e0a:	c3                   	ret    

00803e0b <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803e0b:	55                   	push   %ebp
  803e0c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803e0e:	6a 00                	push   $0x0
  803e10:	6a 00                	push   $0x0
  803e12:	6a 00                	push   $0x0
  803e14:	6a 00                	push   $0x0
  803e16:	6a 00                	push   $0x0
  803e18:	6a 14                	push   $0x14
  803e1a:	e8 0f fe ff ff       	call   803c2e <syscall>
  803e1f:	83 c4 18             	add    $0x18,%esp
}
  803e22:	90                   	nop
  803e23:	c9                   	leave  
  803e24:	c3                   	ret    

00803e25 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803e25:	55                   	push   %ebp
  803e26:	89 e5                	mov    %esp,%ebp
  803e28:	83 ec 04             	sub    $0x4,%esp
  803e2b:	8b 45 10             	mov    0x10(%ebp),%eax
  803e2e:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803e31:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803e34:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803e38:	8b 45 08             	mov    0x8(%ebp),%eax
  803e3b:	6a 00                	push   $0x0
  803e3d:	51                   	push   %ecx
  803e3e:	52                   	push   %edx
  803e3f:	ff 75 0c             	pushl  0xc(%ebp)
  803e42:	50                   	push   %eax
  803e43:	6a 15                	push   $0x15
  803e45:	e8 e4 fd ff ff       	call   803c2e <syscall>
  803e4a:	83 c4 18             	add    $0x18,%esp
}
  803e4d:	c9                   	leave  
  803e4e:	c3                   	ret    

00803e4f <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803e4f:	55                   	push   %ebp
  803e50:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803e52:	8b 55 10             	mov    0x10(%ebp),%edx
  803e55:	8b 45 0c             	mov    0xc(%ebp),%eax
  803e58:	6a 00                	push   $0x0
  803e5a:	6a 00                	push   $0x0
  803e5c:	52                   	push   %edx
  803e5d:	50                   	push   %eax
  803e5e:	ff 75 08             	pushl  0x8(%ebp)
  803e61:	6a 16                	push   $0x16
  803e63:	e8 c6 fd ff ff       	call   803c2e <syscall>
  803e68:	83 c4 18             	add    $0x18,%esp
}
  803e6b:	c9                   	leave  
  803e6c:	c3                   	ret    

00803e6d <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803e6d:	55                   	push   %ebp
  803e6e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803e70:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e73:	8b 45 08             	mov    0x8(%ebp),%eax
  803e76:	6a 00                	push   $0x0
  803e78:	6a 00                	push   $0x0
  803e7a:	6a 00                	push   $0x0
  803e7c:	52                   	push   %edx
  803e7d:	50                   	push   %eax
  803e7e:	6a 17                	push   $0x17
  803e80:	e8 a9 fd ff ff       	call   803c2e <syscall>
  803e85:	83 c4 18             	add    $0x18,%esp
}
  803e88:	c9                   	leave  
  803e89:	c3                   	ret    

00803e8a <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803e8a:	55                   	push   %ebp
  803e8b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803e8d:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e90:	8b 45 08             	mov    0x8(%ebp),%eax
  803e93:	6a 00                	push   $0x0
  803e95:	6a 00                	push   $0x0
  803e97:	6a 00                	push   $0x0
  803e99:	52                   	push   %edx
  803e9a:	50                   	push   %eax
  803e9b:	6a 18                	push   $0x18
  803e9d:	e8 8c fd ff ff       	call   803c2e <syscall>
  803ea2:	83 c4 18             	add    $0x18,%esp
}
  803ea5:	c9                   	leave  
  803ea6:	c3                   	ret    

00803ea7 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803ea7:	55                   	push   %ebp
  803ea8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803eaa:	8b 45 08             	mov    0x8(%ebp),%eax
  803ead:	6a 00                	push   $0x0
  803eaf:	ff 75 14             	pushl  0x14(%ebp)
  803eb2:	ff 75 10             	pushl  0x10(%ebp)
  803eb5:	ff 75 0c             	pushl  0xc(%ebp)
  803eb8:	50                   	push   %eax
  803eb9:	6a 19                	push   $0x19
  803ebb:	e8 6e fd ff ff       	call   803c2e <syscall>
  803ec0:	83 c4 18             	add    $0x18,%esp
}
  803ec3:	c9                   	leave  
  803ec4:	c3                   	ret    

00803ec5 <sys_run_env>:

void sys_run_env(int32 envId)
{
  803ec5:	55                   	push   %ebp
  803ec6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803ec8:	8b 45 08             	mov    0x8(%ebp),%eax
  803ecb:	6a 00                	push   $0x0
  803ecd:	6a 00                	push   $0x0
  803ecf:	6a 00                	push   $0x0
  803ed1:	6a 00                	push   $0x0
  803ed3:	50                   	push   %eax
  803ed4:	6a 1a                	push   $0x1a
  803ed6:	e8 53 fd ff ff       	call   803c2e <syscall>
  803edb:	83 c4 18             	add    $0x18,%esp
}
  803ede:	90                   	nop
  803edf:	c9                   	leave  
  803ee0:	c3                   	ret    

00803ee1 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803ee1:	55                   	push   %ebp
  803ee2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803ee4:	8b 45 08             	mov    0x8(%ebp),%eax
  803ee7:	6a 00                	push   $0x0
  803ee9:	6a 00                	push   $0x0
  803eeb:	6a 00                	push   $0x0
  803eed:	6a 00                	push   $0x0
  803eef:	50                   	push   %eax
  803ef0:	6a 1b                	push   $0x1b
  803ef2:	e8 37 fd ff ff       	call   803c2e <syscall>
  803ef7:	83 c4 18             	add    $0x18,%esp
}
  803efa:	c9                   	leave  
  803efb:	c3                   	ret    

00803efc <sys_getenvid>:

int32 sys_getenvid(void)
{
  803efc:	55                   	push   %ebp
  803efd:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803eff:	6a 00                	push   $0x0
  803f01:	6a 00                	push   $0x0
  803f03:	6a 00                	push   $0x0
  803f05:	6a 00                	push   $0x0
  803f07:	6a 00                	push   $0x0
  803f09:	6a 05                	push   $0x5
  803f0b:	e8 1e fd ff ff       	call   803c2e <syscall>
  803f10:	83 c4 18             	add    $0x18,%esp
}
  803f13:	c9                   	leave  
  803f14:	c3                   	ret    

00803f15 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803f15:	55                   	push   %ebp
  803f16:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803f18:	6a 00                	push   $0x0
  803f1a:	6a 00                	push   $0x0
  803f1c:	6a 00                	push   $0x0
  803f1e:	6a 00                	push   $0x0
  803f20:	6a 00                	push   $0x0
  803f22:	6a 06                	push   $0x6
  803f24:	e8 05 fd ff ff       	call   803c2e <syscall>
  803f29:	83 c4 18             	add    $0x18,%esp
}
  803f2c:	c9                   	leave  
  803f2d:	c3                   	ret    

00803f2e <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803f2e:	55                   	push   %ebp
  803f2f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803f31:	6a 00                	push   $0x0
  803f33:	6a 00                	push   $0x0
  803f35:	6a 00                	push   $0x0
  803f37:	6a 00                	push   $0x0
  803f39:	6a 00                	push   $0x0
  803f3b:	6a 07                	push   $0x7
  803f3d:	e8 ec fc ff ff       	call   803c2e <syscall>
  803f42:	83 c4 18             	add    $0x18,%esp
}
  803f45:	c9                   	leave  
  803f46:	c3                   	ret    

00803f47 <sys_exit_env>:


void sys_exit_env(void)
{
  803f47:	55                   	push   %ebp
  803f48:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803f4a:	6a 00                	push   $0x0
  803f4c:	6a 00                	push   $0x0
  803f4e:	6a 00                	push   $0x0
  803f50:	6a 00                	push   $0x0
  803f52:	6a 00                	push   $0x0
  803f54:	6a 1c                	push   $0x1c
  803f56:	e8 d3 fc ff ff       	call   803c2e <syscall>
  803f5b:	83 c4 18             	add    $0x18,%esp
}
  803f5e:	90                   	nop
  803f5f:	c9                   	leave  
  803f60:	c3                   	ret    

00803f61 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803f61:	55                   	push   %ebp
  803f62:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803f64:	6a 00                	push   $0x0
  803f66:	6a 00                	push   $0x0
  803f68:	ff 75 10             	pushl  0x10(%ebp)
  803f6b:	ff 75 0c             	pushl  0xc(%ebp)
  803f6e:	ff 75 08             	pushl  0x8(%ebp)
  803f71:	6a 13                	push   $0x13
  803f73:	e8 b6 fc ff ff       	call   803c2e <syscall>
  803f78:	83 c4 18             	add    $0x18,%esp
	return ;
  803f7b:	90                   	nop
}
  803f7c:	c9                   	leave  
  803f7d:	c3                   	ret    

00803f7e <sys_rcr2>:
uint32 sys_rcr2()
{
  803f7e:	55                   	push   %ebp
  803f7f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803f81:	6a 00                	push   $0x0
  803f83:	6a 00                	push   $0x0
  803f85:	6a 00                	push   $0x0
  803f87:	6a 00                	push   $0x0
  803f89:	6a 00                	push   $0x0
  803f8b:	6a 1e                	push   $0x1e
  803f8d:	e8 9c fc ff ff       	call   803c2e <syscall>
  803f92:	83 c4 18             	add    $0x18,%esp
}
  803f95:	c9                   	leave  
  803f96:	c3                   	ret    

00803f97 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803f97:	55                   	push   %ebp
  803f98:	89 e5                	mov    %esp,%ebp
  803f9a:	83 ec 04             	sub    $0x4,%esp
  803f9d:	8b 45 08             	mov    0x8(%ebp),%eax
  803fa0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803fa3:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803fa7:	6a 00                	push   $0x0
  803fa9:	6a 00                	push   $0x0
  803fab:	6a 00                	push   $0x0
  803fad:	6a 00                	push   $0x0
  803faf:	50                   	push   %eax
  803fb0:	6a 1f                	push   $0x1f
  803fb2:	e8 77 fc ff ff       	call   803c2e <syscall>
  803fb7:	83 c4 18             	add    $0x18,%esp
	return ;
  803fba:	90                   	nop
}
  803fbb:	c9                   	leave  
  803fbc:	c3                   	ret    

00803fbd <rsttst>:
void rsttst()
{
  803fbd:	55                   	push   %ebp
  803fbe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803fc0:	6a 00                	push   $0x0
  803fc2:	6a 00                	push   $0x0
  803fc4:	6a 00                	push   $0x0
  803fc6:	6a 00                	push   $0x0
  803fc8:	6a 00                	push   $0x0
  803fca:	6a 21                	push   $0x21
  803fcc:	e8 5d fc ff ff       	call   803c2e <syscall>
  803fd1:	83 c4 18             	add    $0x18,%esp
	return ;
  803fd4:	90                   	nop
}
  803fd5:	c9                   	leave  
  803fd6:	c3                   	ret    

00803fd7 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803fd7:	55                   	push   %ebp
  803fd8:	89 e5                	mov    %esp,%ebp
  803fda:	83 ec 04             	sub    $0x4,%esp
  803fdd:	8b 45 14             	mov    0x14(%ebp),%eax
  803fe0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803fe3:	8b 55 18             	mov    0x18(%ebp),%edx
  803fe6:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803fea:	52                   	push   %edx
  803feb:	50                   	push   %eax
  803fec:	ff 75 10             	pushl  0x10(%ebp)
  803fef:	ff 75 0c             	pushl  0xc(%ebp)
  803ff2:	ff 75 08             	pushl  0x8(%ebp)
  803ff5:	6a 20                	push   $0x20
  803ff7:	e8 32 fc ff ff       	call   803c2e <syscall>
  803ffc:	83 c4 18             	add    $0x18,%esp
	return ;
  803fff:	90                   	nop
}
  804000:	c9                   	leave  
  804001:	c3                   	ret    

00804002 <chktst>:
void chktst(uint32 n)
{
  804002:	55                   	push   %ebp
  804003:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  804005:	6a 00                	push   $0x0
  804007:	6a 00                	push   $0x0
  804009:	6a 00                	push   $0x0
  80400b:	6a 00                	push   $0x0
  80400d:	ff 75 08             	pushl  0x8(%ebp)
  804010:	6a 22                	push   $0x22
  804012:	e8 17 fc ff ff       	call   803c2e <syscall>
  804017:	83 c4 18             	add    $0x18,%esp
	return ;
  80401a:	90                   	nop
}
  80401b:	c9                   	leave  
  80401c:	c3                   	ret    

0080401d <inctst>:

void inctst()
{
  80401d:	55                   	push   %ebp
  80401e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  804020:	6a 00                	push   $0x0
  804022:	6a 00                	push   $0x0
  804024:	6a 00                	push   $0x0
  804026:	6a 00                	push   $0x0
  804028:	6a 00                	push   $0x0
  80402a:	6a 23                	push   $0x23
  80402c:	e8 fd fb ff ff       	call   803c2e <syscall>
  804031:	83 c4 18             	add    $0x18,%esp
	return ;
  804034:	90                   	nop
}
  804035:	c9                   	leave  
  804036:	c3                   	ret    

00804037 <gettst>:
uint32 gettst()
{
  804037:	55                   	push   %ebp
  804038:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80403a:	6a 00                	push   $0x0
  80403c:	6a 00                	push   $0x0
  80403e:	6a 00                	push   $0x0
  804040:	6a 00                	push   $0x0
  804042:	6a 00                	push   $0x0
  804044:	6a 24                	push   $0x24
  804046:	e8 e3 fb ff ff       	call   803c2e <syscall>
  80404b:	83 c4 18             	add    $0x18,%esp
}
  80404e:	c9                   	leave  
  80404f:	c3                   	ret    

00804050 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  804050:	55                   	push   %ebp
  804051:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  804053:	6a 00                	push   $0x0
  804055:	6a 00                	push   $0x0
  804057:	6a 00                	push   $0x0
  804059:	6a 00                	push   $0x0
  80405b:	6a 00                	push   $0x0
  80405d:	6a 25                	push   $0x25
  80405f:	e8 ca fb ff ff       	call   803c2e <syscall>
  804064:	83 c4 18             	add    $0x18,%esp
  804067:	a3 4c 72 a4 00       	mov    %eax,0xa4724c
	return uheapPlaceStrategy ;
  80406c:	a1 4c 72 a4 00       	mov    0xa4724c,%eax
}
  804071:	c9                   	leave  
  804072:	c3                   	ret    

00804073 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  804073:	55                   	push   %ebp
  804074:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  804076:	8b 45 08             	mov    0x8(%ebp),%eax
  804079:	a3 4c 72 a4 00       	mov    %eax,0xa4724c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80407e:	6a 00                	push   $0x0
  804080:	6a 00                	push   $0x0
  804082:	6a 00                	push   $0x0
  804084:	6a 00                	push   $0x0
  804086:	ff 75 08             	pushl  0x8(%ebp)
  804089:	6a 26                	push   $0x26
  80408b:	e8 9e fb ff ff       	call   803c2e <syscall>
  804090:	83 c4 18             	add    $0x18,%esp
	return ;
  804093:	90                   	nop
}
  804094:	c9                   	leave  
  804095:	c3                   	ret    

00804096 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  804096:	55                   	push   %ebp
  804097:	89 e5                	mov    %esp,%ebp
  804099:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80409a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80409d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8040a0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8040a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8040a6:	6a 00                	push   $0x0
  8040a8:	53                   	push   %ebx
  8040a9:	51                   	push   %ecx
  8040aa:	52                   	push   %edx
  8040ab:	50                   	push   %eax
  8040ac:	6a 27                	push   $0x27
  8040ae:	e8 7b fb ff ff       	call   803c2e <syscall>
  8040b3:	83 c4 18             	add    $0x18,%esp
}
  8040b6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8040b9:	c9                   	leave  
  8040ba:	c3                   	ret    

008040bb <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8040bb:	55                   	push   %ebp
  8040bc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8040be:	8b 55 0c             	mov    0xc(%ebp),%edx
  8040c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8040c4:	6a 00                	push   $0x0
  8040c6:	6a 00                	push   $0x0
  8040c8:	6a 00                	push   $0x0
  8040ca:	52                   	push   %edx
  8040cb:	50                   	push   %eax
  8040cc:	6a 28                	push   $0x28
  8040ce:	e8 5b fb ff ff       	call   803c2e <syscall>
  8040d3:	83 c4 18             	add    $0x18,%esp
}
  8040d6:	c9                   	leave  
  8040d7:	c3                   	ret    

008040d8 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8040d8:	55                   	push   %ebp
  8040d9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8040db:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8040de:	8b 55 0c             	mov    0xc(%ebp),%edx
  8040e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8040e4:	6a 00                	push   $0x0
  8040e6:	51                   	push   %ecx
  8040e7:	ff 75 10             	pushl  0x10(%ebp)
  8040ea:	52                   	push   %edx
  8040eb:	50                   	push   %eax
  8040ec:	6a 29                	push   $0x29
  8040ee:	e8 3b fb ff ff       	call   803c2e <syscall>
  8040f3:	83 c4 18             	add    $0x18,%esp
}
  8040f6:	c9                   	leave  
  8040f7:	c3                   	ret    

008040f8 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8040f8:	55                   	push   %ebp
  8040f9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8040fb:	6a 00                	push   $0x0
  8040fd:	6a 00                	push   $0x0
  8040ff:	ff 75 10             	pushl  0x10(%ebp)
  804102:	ff 75 0c             	pushl  0xc(%ebp)
  804105:	ff 75 08             	pushl  0x8(%ebp)
  804108:	6a 12                	push   $0x12
  80410a:	e8 1f fb ff ff       	call   803c2e <syscall>
  80410f:	83 c4 18             	add    $0x18,%esp
	return ;
  804112:	90                   	nop
}
  804113:	c9                   	leave  
  804114:	c3                   	ret    

00804115 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  804115:	55                   	push   %ebp
  804116:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  804118:	8b 55 0c             	mov    0xc(%ebp),%edx
  80411b:	8b 45 08             	mov    0x8(%ebp),%eax
  80411e:	6a 00                	push   $0x0
  804120:	6a 00                	push   $0x0
  804122:	6a 00                	push   $0x0
  804124:	52                   	push   %edx
  804125:	50                   	push   %eax
  804126:	6a 2a                	push   $0x2a
  804128:	e8 01 fb ff ff       	call   803c2e <syscall>
  80412d:	83 c4 18             	add    $0x18,%esp
	return;
  804130:	90                   	nop
}
  804131:	c9                   	leave  
  804132:	c3                   	ret    

00804133 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  804133:	55                   	push   %ebp
  804134:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  804136:	6a 00                	push   $0x0
  804138:	6a 00                	push   $0x0
  80413a:	6a 00                	push   $0x0
  80413c:	6a 00                	push   $0x0
  80413e:	6a 00                	push   $0x0
  804140:	6a 2b                	push   $0x2b
  804142:	e8 e7 fa ff ff       	call   803c2e <syscall>
  804147:	83 c4 18             	add    $0x18,%esp
}
  80414a:	c9                   	leave  
  80414b:	c3                   	ret    

0080414c <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80414c:	55                   	push   %ebp
  80414d:	89 e5                	mov    %esp,%ebp
  80414f:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  804152:	83 ec 04             	sub    $0x4,%esp
  804155:	68 63 62 80 00       	push   $0x806263
  80415a:	68 0a 01 00 00       	push   $0x10a
  80415f:	68 73 62 80 00       	push   $0x806273
  804164:	e8 b5 dc ff ff       	call   801e1e <_panic>

00804169 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  804169:	55                   	push   %ebp
  80416a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80416c:	6a 00                	push   $0x0
  80416e:	6a 00                	push   $0x0
  804170:	6a 00                	push   $0x0
  804172:	ff 75 0c             	pushl  0xc(%ebp)
  804175:	ff 75 08             	pushl  0x8(%ebp)
  804178:	6a 33                	push   $0x33
  80417a:	e8 af fa ff ff       	call   803c2e <syscall>
  80417f:	83 c4 18             	add    $0x18,%esp
	return;
  804182:	90                   	nop
}
  804183:	c9                   	leave  
  804184:	c3                   	ret    

00804185 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  804185:	55                   	push   %ebp
  804186:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  804188:	6a 00                	push   $0x0
  80418a:	6a 00                	push   $0x0
  80418c:	6a 00                	push   $0x0
  80418e:	ff 75 0c             	pushl  0xc(%ebp)
  804191:	ff 75 08             	pushl  0x8(%ebp)
  804194:	6a 34                	push   $0x34
  804196:	e8 93 fa ff ff       	call   803c2e <syscall>
  80419b:	83 c4 18             	add    $0x18,%esp
	return ;
  80419e:	90                   	nop
}
  80419f:	c9                   	leave  
  8041a0:	c3                   	ret    

008041a1 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8041a1:	55                   	push   %ebp
  8041a2:	89 e5                	mov    %esp,%ebp
  8041a4:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8041a7:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8041ae:	eb 36                	jmp    8041e6 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8041b0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8041b3:	c1 e0 04             	shl    $0x4,%eax
  8041b6:	05 60 72 a4 00       	add    $0xa47260,%eax
  8041bb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8041c1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8041c4:	c1 e0 04             	shl    $0x4,%eax
  8041c7:	05 64 72 a4 00       	add    $0xa47264,%eax
  8041cc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8041d2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8041d5:	c1 e0 04             	shl    $0x4,%eax
  8041d8:	05 6c 72 a4 00       	add    $0xa4726c,%eax
  8041dd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8041e3:	ff 45 fc             	incl   -0x4(%ebp)
  8041e6:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8041ea:	7e c4                	jle    8041b0 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8041ec:	90                   	nop
  8041ed:	c9                   	leave  
  8041ee:	c3                   	ret    

008041ef <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8041ef:	55                   	push   %ebp
  8041f0:	89 e5                	mov    %esp,%ebp
  8041f2:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8041f5:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8041fc:	eb 24                	jmp    804222 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8041fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804201:	c1 e0 04             	shl    $0x4,%eax
  804204:	05 6c 72 a4 00       	add    $0xa4726c,%eax
  804209:	8b 00                	mov    (%eax),%eax
  80420b:	83 ec 04             	sub    $0x4,%esp
  80420e:	50                   	push   %eax
  80420f:	ff 75 f4             	pushl  -0xc(%ebp)
  804212:	68 84 62 80 00       	push   $0x806284
  804217:	e8 d0 de ff ff       	call   8020ec <cprintf>
  80421c:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80421f:	ff 45 f4             	incl   -0xc(%ebp)
  804222:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  804226:	7e d6                	jle    8041fe <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  804228:	90                   	nop
  804229:	c9                   	leave  
  80422a:	c3                   	ret    

0080422b <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  80422b:	55                   	push   %ebp
  80422c:	89 e5                	mov    %esp,%ebp
  80422e:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  804231:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  804235:	75 07                	jne    80423e <get_block_size+0x13>
  804237:	b8 00 00 00 00       	mov    $0x0,%eax
  80423c:	eb 1c                	jmp    80425a <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  80423e:	8b 45 08             	mov    0x8(%ebp),%eax
  804241:	83 e8 0a             	sub    $0xa,%eax
  804244:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  804247:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80424a:	8a 00                	mov    (%eax),%al
  80424c:	0f b6 c0             	movzbl %al,%eax
  80424f:	ba 01 00 00 00       	mov    $0x1,%edx
  804254:	88 c1                	mov    %al,%cl
  804256:	d3 e2                	shl    %cl,%edx
  804258:	89 d0                	mov    %edx,%eax
}
  80425a:	c9                   	leave  
  80425b:	c3                   	ret    

0080425c <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  80425c:	55                   	push   %ebp
  80425d:	89 e5                	mov    %esp,%ebp
  80425f:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  804262:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  804266:	74 09                	je     804271 <alloc_block+0x15>
  804268:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  80426f:	76 0a                	jbe    80427b <alloc_block+0x1f>
  804271:	b8 00 00 00 00       	mov    $0x0,%eax
  804276:	e9 45 03 00 00       	jmp    8045c0 <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  80427b:	8b 45 08             	mov    0x8(%ebp),%eax
  80427e:	83 c0 0a             	add    $0xa,%eax
  804281:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  804284:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  804288:	eb 1b                	jmp    8042a5 <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  80428a:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  80428e:	ba 01 00 00 00       	mov    $0x1,%edx
  804293:	88 c1                	mov    %al,%cl
  804295:	d3 e2                	shl    %cl,%edx
  804297:	89 d0                	mov    %edx,%eax
  804299:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80429c:	73 0f                	jae    8042ad <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  80429e:	8a 45 f7             	mov    -0x9(%ebp),%al
  8042a1:	40                   	inc    %eax
  8042a2:	88 45 f7             	mov    %al,-0x9(%ebp)
  8042a5:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  8042a9:	76 df                	jbe    80428a <alloc_block+0x2e>
  8042ab:	eb 01                	jmp    8042ae <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  8042ad:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  8042ae:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  8042b2:	76 0a                	jbe    8042be <alloc_block+0x62>
  8042b4:	b8 00 00 00 00       	mov    $0x0,%eax
  8042b9:	e9 02 03 00 00       	jmp    8045c0 <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  8042be:	8a 45 f7             	mov    -0x9(%ebp),%al
  8042c1:	88 45 f6             	mov    %al,-0xa(%ebp)
  8042c4:	eb 19                	jmp    8042df <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  8042c6:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8042ca:	c1 e0 04             	shl    $0x4,%eax
  8042cd:	05 60 72 a4 00       	add    $0xa47260,%eax
  8042d2:	8b 00                	mov    (%eax),%eax
  8042d4:	85 c0                	test   %eax,%eax
  8042d6:	75 0f                	jne    8042e7 <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  8042d8:	8a 45 f6             	mov    -0xa(%ebp),%al
  8042db:	40                   	inc    %eax
  8042dc:	88 45 f6             	mov    %al,-0xa(%ebp)
  8042df:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  8042e3:	76 e1                	jbe    8042c6 <alloc_block+0x6a>
  8042e5:	eb 01                	jmp    8042e8 <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  8042e7:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  8042e8:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  8042ec:	0f 86 0b 01 00 00    	jbe    8043fd <alloc_block+0x1a1>
		void *page =create_buddy_space();
  8042f2:	e8 19 ed ff ff       	call   803010 <create_buddy_space>
  8042f7:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  8042fa:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8042fe:	75 0a                	jne    80430a <alloc_block+0xae>
  804300:	b8 00 00 00 00       	mov    $0x0,%eax
  804305:	e9 b6 02 00 00       	jmp    8045c0 <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  80430a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80430d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  804310:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804313:	05 00 08 00 00       	add    $0x800,%eax
  804318:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  80431b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80431e:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  804321:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804324:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  804328:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80432b:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  80432e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804331:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  804335:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  804339:	75 14                	jne    80434f <alloc_block+0xf3>
  80433b:	83 ec 04             	sub    $0x4,%esp
  80433e:	68 94 62 80 00       	push   $0x806294
  804343:	6a 55                	push   $0x55
  804345:	68 b7 62 80 00       	push   $0x8062b7
  80434a:	e8 cf da ff ff       	call   801e1e <_panic>
  80434f:	8b 15 10 73 a4 00    	mov    0xa47310,%edx
  804355:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804358:	89 50 02             	mov    %edx,0x2(%eax)
  80435b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80435e:	8b 40 02             	mov    0x2(%eax),%eax
  804361:	85 c0                	test   %eax,%eax
  804363:	74 0d                	je     804372 <alloc_block+0x116>
  804365:	a1 10 73 a4 00       	mov    0xa47310,%eax
  80436a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80436d:	89 50 06             	mov    %edx,0x6(%eax)
  804370:	eb 08                	jmp    80437a <alloc_block+0x11e>
  804372:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804375:	a3 14 73 a4 00       	mov    %eax,0xa47314
  80437a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80437d:	a3 10 73 a4 00       	mov    %eax,0xa47310
  804382:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804385:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80438c:	a1 1c 73 a4 00       	mov    0xa4731c,%eax
  804391:	40                   	inc    %eax
  804392:	a3 1c 73 a4 00       	mov    %eax,0xa4731c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  804397:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80439b:	75 14                	jne    8043b1 <alloc_block+0x155>
  80439d:	83 ec 04             	sub    $0x4,%esp
  8043a0:	68 94 62 80 00       	push   $0x806294
  8043a5:	6a 56                	push   $0x56
  8043a7:	68 b7 62 80 00       	push   $0x8062b7
  8043ac:	e8 6d da ff ff       	call   801e1e <_panic>
  8043b1:	8b 15 10 73 a4 00    	mov    0xa47310,%edx
  8043b7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8043ba:	89 50 02             	mov    %edx,0x2(%eax)
  8043bd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8043c0:	8b 40 02             	mov    0x2(%eax),%eax
  8043c3:	85 c0                	test   %eax,%eax
  8043c5:	74 0d                	je     8043d4 <alloc_block+0x178>
  8043c7:	a1 10 73 a4 00       	mov    0xa47310,%eax
  8043cc:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8043cf:	89 50 06             	mov    %edx,0x6(%eax)
  8043d2:	eb 08                	jmp    8043dc <alloc_block+0x180>
  8043d4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8043d7:	a3 14 73 a4 00       	mov    %eax,0xa47314
  8043dc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8043df:	a3 10 73 a4 00       	mov    %eax,0xa47310
  8043e4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8043e7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8043ee:	a1 1c 73 a4 00       	mov    0xa4731c,%eax
  8043f3:	40                   	inc    %eax
  8043f4:	a3 1c 73 a4 00       	mov    %eax,0xa4731c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  8043f9:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  8043fd:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  804401:	c1 e0 04             	shl    $0x4,%eax
  804404:	05 60 72 a4 00       	add    $0xa47260,%eax
  804409:	8b 00                	mov    (%eax),%eax
  80440b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  80440e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  804412:	75 14                	jne    804428 <alloc_block+0x1cc>
  804414:	83 ec 04             	sub    $0x4,%esp
  804417:	68 cf 62 80 00       	push   $0x8062cf
  80441c:	6a 5a                	push   $0x5a
  80441e:	68 b7 62 80 00       	push   $0x8062b7
  804423:	e8 f6 d9 ff ff       	call   801e1e <_panic>
  804428:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80442b:	8b 40 02             	mov    0x2(%eax),%eax
  80442e:	85 c0                	test   %eax,%eax
  804430:	74 11                	je     804443 <alloc_block+0x1e7>
  804432:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804435:	8b 40 02             	mov    0x2(%eax),%eax
  804438:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80443b:	8b 52 06             	mov    0x6(%edx),%edx
  80443e:	89 50 06             	mov    %edx,0x6(%eax)
  804441:	eb 15                	jmp    804458 <alloc_block+0x1fc>
  804443:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  804447:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80444a:	8b 40 06             	mov    0x6(%eax),%eax
  80444d:	c1 e2 04             	shl    $0x4,%edx
  804450:	81 c2 64 72 a4 00    	add    $0xa47264,%edx
  804456:	89 02                	mov    %eax,(%edx)
  804458:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80445b:	8b 40 06             	mov    0x6(%eax),%eax
  80445e:	85 c0                	test   %eax,%eax
  804460:	74 11                	je     804473 <alloc_block+0x217>
  804462:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804465:	8b 40 06             	mov    0x6(%eax),%eax
  804468:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80446b:	8b 52 02             	mov    0x2(%edx),%edx
  80446e:	89 50 02             	mov    %edx,0x2(%eax)
  804471:	eb 15                	jmp    804488 <alloc_block+0x22c>
  804473:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  804477:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80447a:	8b 40 02             	mov    0x2(%eax),%eax
  80447d:	c1 e2 04             	shl    $0x4,%edx
  804480:	81 c2 60 72 a4 00    	add    $0xa47260,%edx
  804486:	89 02                	mov    %eax,(%edx)
  804488:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80448b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804492:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804495:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80449c:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8044a0:	89 c2                	mov    %eax,%edx
  8044a2:	c1 e2 04             	shl    $0x4,%edx
  8044a5:	81 c2 6c 72 a4 00    	add    $0xa4726c,%edx
  8044ab:	8b 12                	mov    (%edx),%edx
  8044ad:	4a                   	dec    %edx
  8044ae:	c1 e0 04             	shl    $0x4,%eax
  8044b1:	05 6c 72 a4 00       	add    $0xa4726c,%eax
  8044b6:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  8044b8:	e9 e2 00 00 00       	jmp    80459f <alloc_block+0x343>
		foundLevel--;
  8044bd:	8a 45 f6             	mov    -0xa(%ebp),%al
  8044c0:	48                   	dec    %eax
  8044c1:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  8044c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044c7:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  8044ca:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8044ce:	ba 01 00 00 00       	mov    $0x1,%edx
  8044d3:	88 c1                	mov    %al,%cl
  8044d5:	d3 e2                	shl    %cl,%edx
  8044d7:	89 d0                	mov    %edx,%eax
  8044d9:	89 c2                	mov    %eax,%edx
  8044db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044de:	01 d0                	add    %edx,%eax
  8044e0:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  8044e3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8044e6:	8a 55 f6             	mov    -0xa(%ebp),%dl
  8044e9:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  8044eb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8044ee:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  8044f2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8044f5:	8a 55 f6             	mov    -0xa(%ebp),%dl
  8044f8:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  8044fa:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8044fd:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  804501:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  804505:	75 14                	jne    80451b <alloc_block+0x2bf>
  804507:	83 ec 04             	sub    $0x4,%esp
  80450a:	68 94 62 80 00       	push   $0x806294
  80450f:	6a 63                	push   $0x63
  804511:	68 b7 62 80 00       	push   $0x8062b7
  804516:	e8 03 d9 ff ff       	call   801e1e <_panic>
  80451b:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80451f:	c1 e0 04             	shl    $0x4,%eax
  804522:	05 60 72 a4 00       	add    $0xa47260,%eax
  804527:	8b 10                	mov    (%eax),%edx
  804529:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80452c:	89 50 02             	mov    %edx,0x2(%eax)
  80452f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804532:	8b 40 02             	mov    0x2(%eax),%eax
  804535:	85 c0                	test   %eax,%eax
  804537:	74 16                	je     80454f <alloc_block+0x2f3>
  804539:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80453d:	c1 e0 04             	shl    $0x4,%eax
  804540:	05 60 72 a4 00       	add    $0xa47260,%eax
  804545:	8b 00                	mov    (%eax),%eax
  804547:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80454a:	89 50 06             	mov    %edx,0x6(%eax)
  80454d:	eb 12                	jmp    804561 <alloc_block+0x305>
  80454f:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  804553:	c1 e0 04             	shl    $0x4,%eax
  804556:	8d 90 64 72 a4 00    	lea    0xa47264(%eax),%edx
  80455c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80455f:	89 02                	mov    %eax,(%edx)
  804561:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  804565:	c1 e0 04             	shl    $0x4,%eax
  804568:	8d 90 60 72 a4 00    	lea    0xa47260(%eax),%edx
  80456e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804571:	89 02                	mov    %eax,(%edx)
  804573:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804576:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80457d:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  804581:	89 c2                	mov    %eax,%edx
  804583:	c1 e2 04             	shl    $0x4,%edx
  804586:	81 c2 6c 72 a4 00    	add    $0xa4726c,%edx
  80458c:	8b 12                	mov    (%edx),%edx
  80458e:	42                   	inc    %edx
  80458f:	c1 e0 04             	shl    $0x4,%eax
  804592:	05 6c 72 a4 00       	add    $0xa4726c,%eax
  804597:	89 10                	mov    %edx,(%eax)
	    block =left;
  804599:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80459c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  80459f:	8a 45 f6             	mov    -0xa(%ebp),%al
  8045a2:	3a 45 f7             	cmp    -0x9(%ebp),%al
  8045a5:	0f 87 12 ff ff ff    	ja     8044bd <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  8045ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045ae:	8a 55 f7             	mov    -0x9(%ebp),%dl
  8045b1:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  8045b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045b6:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  8045ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045bd:	83 c0 0a             	add    $0xa,%eax
}
  8045c0:	c9                   	leave  
  8045c1:	c3                   	ret    

008045c2 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  8045c2:	55                   	push   %ebp
  8045c3:	89 e5                	mov    %esp,%ebp
  8045c5:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  8045c8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8045cc:	0f 84 3c 02 00 00    	je     80480e <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  8045d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8045d5:	83 e8 0a             	sub    $0xa,%eax
  8045d8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  8045db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8045de:	8a 40 01             	mov    0x1(%eax),%al
  8045e1:	3c 01                	cmp    $0x1,%al
  8045e3:	0f 84 28 02 00 00    	je     804811 <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  8045e9:	e9 5b 01 00 00       	jmp    804749 <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  8045ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8045f1:	8a 00                	mov    (%eax),%al
  8045f3:	0f b6 c0             	movzbl %al,%eax
  8045f6:	ba 01 00 00 00       	mov    $0x1,%edx
  8045fb:	88 c1                	mov    %al,%cl
  8045fd:	d3 e2                	shl    %cl,%edx
  8045ff:	89 d0                	mov    %edx,%eax
  804601:	89 c2                	mov    %eax,%edx
  804603:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804606:	31 d0                	xor    %edx,%eax
  804608:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  80460b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80460e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  804611:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804614:	8a 40 01             	mov    0x1(%eax),%al
  804617:	84 c0                	test   %al,%al
  804619:	0f 84 37 01 00 00    	je     804756 <free_block+0x194>
  80461f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804622:	8a 10                	mov    (%eax),%dl
  804624:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804627:	8a 00                	mov    (%eax),%al
  804629:	38 c2                	cmp    %al,%dl
  80462b:	0f 85 25 01 00 00    	jne    804756 <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  804631:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  804635:	75 14                	jne    80464b <free_block+0x89>
  804637:	83 ec 04             	sub    $0x4,%esp
  80463a:	68 cf 62 80 00       	push   $0x8062cf
  80463f:	6a 7a                	push   $0x7a
  804641:	68 b7 62 80 00       	push   $0x8062b7
  804646:	e8 d3 d7 ff ff       	call   801e1e <_panic>
  80464b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80464e:	8b 40 02             	mov    0x2(%eax),%eax
  804651:	85 c0                	test   %eax,%eax
  804653:	74 11                	je     804666 <free_block+0xa4>
  804655:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804658:	8b 40 02             	mov    0x2(%eax),%eax
  80465b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80465e:	8b 52 06             	mov    0x6(%edx),%edx
  804661:	89 50 06             	mov    %edx,0x6(%eax)
  804664:	eb 19                	jmp    80467f <free_block+0xbd>
  804666:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804669:	8a 00                	mov    (%eax),%al
  80466b:	0f b6 d0             	movzbl %al,%edx
  80466e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804671:	8b 40 06             	mov    0x6(%eax),%eax
  804674:	c1 e2 04             	shl    $0x4,%edx
  804677:	81 c2 64 72 a4 00    	add    $0xa47264,%edx
  80467d:	89 02                	mov    %eax,(%edx)
  80467f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804682:	8b 40 06             	mov    0x6(%eax),%eax
  804685:	85 c0                	test   %eax,%eax
  804687:	74 11                	je     80469a <free_block+0xd8>
  804689:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80468c:	8b 40 06             	mov    0x6(%eax),%eax
  80468f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  804692:	8b 52 02             	mov    0x2(%edx),%edx
  804695:	89 50 02             	mov    %edx,0x2(%eax)
  804698:	eb 19                	jmp    8046b3 <free_block+0xf1>
  80469a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80469d:	8a 00                	mov    (%eax),%al
  80469f:	0f b6 d0             	movzbl %al,%edx
  8046a2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8046a5:	8b 40 02             	mov    0x2(%eax),%eax
  8046a8:	c1 e2 04             	shl    $0x4,%edx
  8046ab:	81 c2 60 72 a4 00    	add    $0xa47260,%edx
  8046b1:	89 02                	mov    %eax,(%edx)
  8046b3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8046b6:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8046bd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8046c0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8046c7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8046ca:	8a 00                	mov    (%eax),%al
  8046cc:	0f b6 c0             	movzbl %al,%eax
  8046cf:	89 c2                	mov    %eax,%edx
  8046d1:	c1 e2 04             	shl    $0x4,%edx
  8046d4:	81 c2 6c 72 a4 00    	add    $0xa4726c,%edx
  8046da:	8b 12                	mov    (%edx),%edx
  8046dc:	4a                   	dec    %edx
  8046dd:	c1 e0 04             	shl    $0x4,%eax
  8046e0:	05 6c 72 a4 00       	add    $0xa4726c,%eax
  8046e5:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  8046e7:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8046ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8046ed:	39 c2                	cmp    %eax,%edx
  8046ef:	73 15                	jae    804706 <free_block+0x144>
			block->level =0;
  8046f1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8046f4:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  8046f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8046fa:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  8046fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804701:	89 45 f4             	mov    %eax,-0xc(%ebp)
  804704:	eb 0d                	jmp    804713 <free_block+0x151>
		} else {
			buddy->level =0;
  804706:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804709:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  80470c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80470f:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  804713:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804716:	8a 00                	mov    (%eax),%al
  804718:	3c 0b                	cmp    $0xb,%al
  80471a:	75 20                	jne    80473c <free_block+0x17a>
			block->level =0;
  80471c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80471f:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  804722:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804725:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  804729:	83 ec 0c             	sub    $0xc,%esp
  80472c:	ff 75 f4             	pushl  -0xc(%ebp)
  80472f:	e8 23 e9 ff ff       	call   803057 <delete_buddy_space>
  804734:	83 c4 10             	add    $0x10,%esp
			return;
  804737:	e9 d6 00 00 00       	jmp    804812 <free_block+0x250>
		}
		block->level++;
  80473c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80473f:	8a 00                	mov    (%eax),%al
  804741:	8d 50 01             	lea    0x1(%eax),%edx
  804744:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804747:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  804749:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80474c:	8a 00                	mov    (%eax),%al
  80474e:	3c 0b                	cmp    $0xb,%al
  804750:	0f 86 98 fe ff ff    	jbe    8045ee <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  804756:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804759:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  80475d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  804761:	75 17                	jne    80477a <free_block+0x1b8>
  804763:	83 ec 04             	sub    $0x4,%esp
  804766:	68 f0 62 80 00       	push   $0x8062f0
  80476b:	68 8c 00 00 00       	push   $0x8c
  804770:	68 b7 62 80 00       	push   $0x8062b7
  804775:	e8 a4 d6 ff ff       	call   801e1e <_panic>
  80477a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80477d:	8a 00                	mov    (%eax),%al
  80477f:	0f b6 c0             	movzbl %al,%eax
  804782:	c1 e0 04             	shl    $0x4,%eax
  804785:	05 64 72 a4 00       	add    $0xa47264,%eax
  80478a:	8b 10                	mov    (%eax),%edx
  80478c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80478f:	89 50 06             	mov    %edx,0x6(%eax)
  804792:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804795:	8b 40 06             	mov    0x6(%eax),%eax
  804798:	85 c0                	test   %eax,%eax
  80479a:	74 1a                	je     8047b6 <free_block+0x1f4>
  80479c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80479f:	8a 00                	mov    (%eax),%al
  8047a1:	0f b6 c0             	movzbl %al,%eax
  8047a4:	c1 e0 04             	shl    $0x4,%eax
  8047a7:	05 64 72 a4 00       	add    $0xa47264,%eax
  8047ac:	8b 00                	mov    (%eax),%eax
  8047ae:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8047b1:	89 50 02             	mov    %edx,0x2(%eax)
  8047b4:	eb 16                	jmp    8047cc <free_block+0x20a>
  8047b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8047b9:	8a 00                	mov    (%eax),%al
  8047bb:	0f b6 c0             	movzbl %al,%eax
  8047be:	c1 e0 04             	shl    $0x4,%eax
  8047c1:	8d 90 60 72 a4 00    	lea    0xa47260(%eax),%edx
  8047c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8047ca:	89 02                	mov    %eax,(%edx)
  8047cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8047cf:	8a 00                	mov    (%eax),%al
  8047d1:	0f b6 c0             	movzbl %al,%eax
  8047d4:	c1 e0 04             	shl    $0x4,%eax
  8047d7:	8d 90 64 72 a4 00    	lea    0xa47264(%eax),%edx
  8047dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8047e0:	89 02                	mov    %eax,(%edx)
  8047e2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8047e5:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8047ec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8047ef:	8a 00                	mov    (%eax),%al
  8047f1:	0f b6 c0             	movzbl %al,%eax
  8047f4:	89 c2                	mov    %eax,%edx
  8047f6:	c1 e2 04             	shl    $0x4,%edx
  8047f9:	81 c2 6c 72 a4 00    	add    $0xa4726c,%edx
  8047ff:	8b 12                	mov    (%edx),%edx
  804801:	42                   	inc    %edx
  804802:	c1 e0 04             	shl    $0x4,%eax
  804805:	05 6c 72 a4 00       	add    $0xa4726c,%eax
  80480a:	89 10                	mov    %edx,(%eax)
  80480c:	eb 04                	jmp    804812 <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  80480e:	90                   	nop
  80480f:	eb 01                	jmp    804812 <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  804811:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  804812:	c9                   	leave  
  804813:	c3                   	ret    

00804814 <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  804814:	55                   	push   %ebp
  804815:	89 e5                	mov    %esp,%ebp
  804817:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  80481a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80481e:	75 13                	jne    804833 <realloc_block+0x1f>
  804820:	83 ec 0c             	sub    $0xc,%esp
  804823:	ff 75 0c             	pushl  0xc(%ebp)
  804826:	e8 31 fa ff ff       	call   80425c <alloc_block>
  80482b:	83 c4 10             	add    $0x10,%esp
  80482e:	e9 cb 01 00 00       	jmp    8049fe <realloc_block+0x1ea>
	if (newSize == 0) {
  804833:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  804837:	75 18                	jne    804851 <realloc_block+0x3d>
		free_block(va);
  804839:	83 ec 0c             	sub    $0xc,%esp
  80483c:	ff 75 08             	pushl  0x8(%ebp)
  80483f:	e8 7e fd ff ff       	call   8045c2 <free_block>
  804844:	83 c4 10             	add    $0x10,%esp
		return NULL;
  804847:	b8 00 00 00 00       	mov    $0x0,%eax
  80484c:	e9 ad 01 00 00       	jmp    8049fe <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  804851:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  804858:	76 0a                	jbe    804864 <realloc_block+0x50>
  80485a:	b8 00 00 00 00       	mov    $0x0,%eax
  80485f:	e9 9a 01 00 00       	jmp    8049fe <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  804864:	8b 45 08             	mov    0x8(%ebp),%eax
  804867:	83 e8 0a             	sub    $0xa,%eax
  80486a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  80486d:	8b 45 0c             	mov    0xc(%ebp),%eax
  804870:	83 c0 0a             	add    $0xa,%eax
  804873:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  804876:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  80487a:	eb 07                	jmp    804883 <realloc_block+0x6f>
  80487c:	8a 45 f7             	mov    -0x9(%ebp),%al
  80487f:	40                   	inc    %eax
  804880:	88 45 f7             	mov    %al,-0x9(%ebp)
  804883:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  804887:	ba 01 00 00 00       	mov    $0x1,%edx
  80488c:	88 c1                	mov    %al,%cl
  80488e:	d3 e2                	shl    %cl,%edx
  804890:	89 d0                	mov    %edx,%eax
  804892:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  804895:	72 e5                	jb     80487c <realloc_block+0x68>
	if (newLevel <= block->level) {
  804897:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80489a:	8a 00                	mov    (%eax),%al
  80489c:	3a 45 f7             	cmp    -0x9(%ebp),%al
  80489f:	0f 82 02 01 00 00    	jb     8049a7 <realloc_block+0x193>
		while (block->level > newLevel) {
  8048a5:	e9 ea 00 00 00       	jmp    804994 <realloc_block+0x180>
			block->level--;
  8048aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048ad:	8a 00                	mov    (%eax),%al
  8048af:	8d 50 ff             	lea    -0x1(%eax),%edx
  8048b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048b5:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  8048b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048ba:	8a 00                	mov    (%eax),%al
  8048bc:	0f b6 c0             	movzbl %al,%eax
  8048bf:	ba 01 00 00 00       	mov    $0x1,%edx
  8048c4:	88 c1                	mov    %al,%cl
  8048c6:	d3 e2                	shl    %cl,%edx
  8048c8:	89 d0                	mov    %edx,%eax
  8048ca:	89 c2                	mov    %eax,%edx
  8048cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048cf:	01 d0                	add    %edx,%eax
  8048d1:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  8048d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048d7:	8a 10                	mov    (%eax),%dl
  8048d9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8048dc:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  8048de:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8048e1:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  8048e5:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8048e9:	75 17                	jne    804902 <realloc_block+0xee>
  8048eb:	83 ec 04             	sub    $0x4,%esp
  8048ee:	68 94 62 80 00       	push   $0x806294
  8048f3:	68 ab 00 00 00       	push   $0xab
  8048f8:	68 b7 62 80 00       	push   $0x8062b7
  8048fd:	e8 1c d5 ff ff       	call   801e1e <_panic>
  804902:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804905:	8a 00                	mov    (%eax),%al
  804907:	0f b6 c0             	movzbl %al,%eax
  80490a:	c1 e0 04             	shl    $0x4,%eax
  80490d:	05 60 72 a4 00       	add    $0xa47260,%eax
  804912:	8b 10                	mov    (%eax),%edx
  804914:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804917:	89 50 02             	mov    %edx,0x2(%eax)
  80491a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80491d:	8b 40 02             	mov    0x2(%eax),%eax
  804920:	85 c0                	test   %eax,%eax
  804922:	74 1a                	je     80493e <realloc_block+0x12a>
  804924:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804927:	8a 00                	mov    (%eax),%al
  804929:	0f b6 c0             	movzbl %al,%eax
  80492c:	c1 e0 04             	shl    $0x4,%eax
  80492f:	05 60 72 a4 00       	add    $0xa47260,%eax
  804934:	8b 00                	mov    (%eax),%eax
  804936:	8b 55 e8             	mov    -0x18(%ebp),%edx
  804939:	89 50 06             	mov    %edx,0x6(%eax)
  80493c:	eb 16                	jmp    804954 <realloc_block+0x140>
  80493e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804941:	8a 00                	mov    (%eax),%al
  804943:	0f b6 c0             	movzbl %al,%eax
  804946:	c1 e0 04             	shl    $0x4,%eax
  804949:	8d 90 64 72 a4 00    	lea    0xa47264(%eax),%edx
  80494f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804952:	89 02                	mov    %eax,(%edx)
  804954:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804957:	8a 00                	mov    (%eax),%al
  804959:	0f b6 c0             	movzbl %al,%eax
  80495c:	c1 e0 04             	shl    $0x4,%eax
  80495f:	8d 90 60 72 a4 00    	lea    0xa47260(%eax),%edx
  804965:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804968:	89 02                	mov    %eax,(%edx)
  80496a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80496d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804974:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804977:	8a 00                	mov    (%eax),%al
  804979:	0f b6 c0             	movzbl %al,%eax
  80497c:	89 c2                	mov    %eax,%edx
  80497e:	c1 e2 04             	shl    $0x4,%edx
  804981:	81 c2 6c 72 a4 00    	add    $0xa4726c,%edx
  804987:	8b 12                	mov    (%edx),%edx
  804989:	42                   	inc    %edx
  80498a:	c1 e0 04             	shl    $0x4,%eax
  80498d:	05 6c 72 a4 00       	add    $0xa4726c,%eax
  804992:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  804994:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804997:	8a 00                	mov    (%eax),%al
  804999:	3a 45 f7             	cmp    -0x9(%ebp),%al
  80499c:	0f 87 08 ff ff ff    	ja     8048aa <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  8049a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8049a5:	eb 57                	jmp    8049fe <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  8049a7:	83 ec 0c             	sub    $0xc,%esp
  8049aa:	ff 75 0c             	pushl  0xc(%ebp)
  8049ad:	e8 aa f8 ff ff       	call   80425c <alloc_block>
  8049b2:	83 c4 10             	add    $0x10,%esp
  8049b5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  8049b8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8049bc:	75 07                	jne    8049c5 <realloc_block+0x1b1>
  8049be:	b8 00 00 00 00       	mov    $0x0,%eax
  8049c3:	eb 39                	jmp    8049fe <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  8049c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8049c8:	8a 00                	mov    (%eax),%al
  8049ca:	0f b6 c0             	movzbl %al,%eax
  8049cd:	ba 01 00 00 00       	mov    $0x1,%edx
  8049d2:	88 c1                	mov    %al,%cl
  8049d4:	d3 e2                	shl    %cl,%edx
  8049d6:	89 d0                	mov    %edx,%eax
  8049d8:	83 e8 0a             	sub    $0xa,%eax
  8049db:	83 ec 04             	sub    $0x4,%esp
  8049de:	50                   	push   %eax
  8049df:	ff 75 08             	pushl  0x8(%ebp)
  8049e2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8049e5:	e8 6c e0 ff ff       	call   802a56 <memcpy>
  8049ea:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  8049ed:	83 ec 0c             	sub    $0xc,%esp
  8049f0:	ff 75 08             	pushl  0x8(%ebp)
  8049f3:	e8 ca fb ff ff       	call   8045c2 <free_block>
  8049f8:	83 c4 10             	add    $0x10,%esp
	return newVA;
  8049fb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  8049fe:	c9                   	leave  
  8049ff:	c3                   	ret    

00804a00 <__udivdi3>:
  804a00:	55                   	push   %ebp
  804a01:	57                   	push   %edi
  804a02:	56                   	push   %esi
  804a03:	53                   	push   %ebx
  804a04:	83 ec 1c             	sub    $0x1c,%esp
  804a07:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  804a0b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  804a0f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804a13:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  804a17:	89 ca                	mov    %ecx,%edx
  804a19:	89 f8                	mov    %edi,%eax
  804a1b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  804a1f:	85 f6                	test   %esi,%esi
  804a21:	75 2d                	jne    804a50 <__udivdi3+0x50>
  804a23:	39 cf                	cmp    %ecx,%edi
  804a25:	77 65                	ja     804a8c <__udivdi3+0x8c>
  804a27:	89 fd                	mov    %edi,%ebp
  804a29:	85 ff                	test   %edi,%edi
  804a2b:	75 0b                	jne    804a38 <__udivdi3+0x38>
  804a2d:	b8 01 00 00 00       	mov    $0x1,%eax
  804a32:	31 d2                	xor    %edx,%edx
  804a34:	f7 f7                	div    %edi
  804a36:	89 c5                	mov    %eax,%ebp
  804a38:	31 d2                	xor    %edx,%edx
  804a3a:	89 c8                	mov    %ecx,%eax
  804a3c:	f7 f5                	div    %ebp
  804a3e:	89 c1                	mov    %eax,%ecx
  804a40:	89 d8                	mov    %ebx,%eax
  804a42:	f7 f5                	div    %ebp
  804a44:	89 cf                	mov    %ecx,%edi
  804a46:	89 fa                	mov    %edi,%edx
  804a48:	83 c4 1c             	add    $0x1c,%esp
  804a4b:	5b                   	pop    %ebx
  804a4c:	5e                   	pop    %esi
  804a4d:	5f                   	pop    %edi
  804a4e:	5d                   	pop    %ebp
  804a4f:	c3                   	ret    
  804a50:	39 ce                	cmp    %ecx,%esi
  804a52:	77 28                	ja     804a7c <__udivdi3+0x7c>
  804a54:	0f bd fe             	bsr    %esi,%edi
  804a57:	83 f7 1f             	xor    $0x1f,%edi
  804a5a:	75 40                	jne    804a9c <__udivdi3+0x9c>
  804a5c:	39 ce                	cmp    %ecx,%esi
  804a5e:	72 0a                	jb     804a6a <__udivdi3+0x6a>
  804a60:	3b 44 24 08          	cmp    0x8(%esp),%eax
  804a64:	0f 87 9e 00 00 00    	ja     804b08 <__udivdi3+0x108>
  804a6a:	b8 01 00 00 00       	mov    $0x1,%eax
  804a6f:	89 fa                	mov    %edi,%edx
  804a71:	83 c4 1c             	add    $0x1c,%esp
  804a74:	5b                   	pop    %ebx
  804a75:	5e                   	pop    %esi
  804a76:	5f                   	pop    %edi
  804a77:	5d                   	pop    %ebp
  804a78:	c3                   	ret    
  804a79:	8d 76 00             	lea    0x0(%esi),%esi
  804a7c:	31 ff                	xor    %edi,%edi
  804a7e:	31 c0                	xor    %eax,%eax
  804a80:	89 fa                	mov    %edi,%edx
  804a82:	83 c4 1c             	add    $0x1c,%esp
  804a85:	5b                   	pop    %ebx
  804a86:	5e                   	pop    %esi
  804a87:	5f                   	pop    %edi
  804a88:	5d                   	pop    %ebp
  804a89:	c3                   	ret    
  804a8a:	66 90                	xchg   %ax,%ax
  804a8c:	89 d8                	mov    %ebx,%eax
  804a8e:	f7 f7                	div    %edi
  804a90:	31 ff                	xor    %edi,%edi
  804a92:	89 fa                	mov    %edi,%edx
  804a94:	83 c4 1c             	add    $0x1c,%esp
  804a97:	5b                   	pop    %ebx
  804a98:	5e                   	pop    %esi
  804a99:	5f                   	pop    %edi
  804a9a:	5d                   	pop    %ebp
  804a9b:	c3                   	ret    
  804a9c:	bd 20 00 00 00       	mov    $0x20,%ebp
  804aa1:	89 eb                	mov    %ebp,%ebx
  804aa3:	29 fb                	sub    %edi,%ebx
  804aa5:	89 f9                	mov    %edi,%ecx
  804aa7:	d3 e6                	shl    %cl,%esi
  804aa9:	89 c5                	mov    %eax,%ebp
  804aab:	88 d9                	mov    %bl,%cl
  804aad:	d3 ed                	shr    %cl,%ebp
  804aaf:	89 e9                	mov    %ebp,%ecx
  804ab1:	09 f1                	or     %esi,%ecx
  804ab3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  804ab7:	89 f9                	mov    %edi,%ecx
  804ab9:	d3 e0                	shl    %cl,%eax
  804abb:	89 c5                	mov    %eax,%ebp
  804abd:	89 d6                	mov    %edx,%esi
  804abf:	88 d9                	mov    %bl,%cl
  804ac1:	d3 ee                	shr    %cl,%esi
  804ac3:	89 f9                	mov    %edi,%ecx
  804ac5:	d3 e2                	shl    %cl,%edx
  804ac7:	8b 44 24 08          	mov    0x8(%esp),%eax
  804acb:	88 d9                	mov    %bl,%cl
  804acd:	d3 e8                	shr    %cl,%eax
  804acf:	09 c2                	or     %eax,%edx
  804ad1:	89 d0                	mov    %edx,%eax
  804ad3:	89 f2                	mov    %esi,%edx
  804ad5:	f7 74 24 0c          	divl   0xc(%esp)
  804ad9:	89 d6                	mov    %edx,%esi
  804adb:	89 c3                	mov    %eax,%ebx
  804add:	f7 e5                	mul    %ebp
  804adf:	39 d6                	cmp    %edx,%esi
  804ae1:	72 19                	jb     804afc <__udivdi3+0xfc>
  804ae3:	74 0b                	je     804af0 <__udivdi3+0xf0>
  804ae5:	89 d8                	mov    %ebx,%eax
  804ae7:	31 ff                	xor    %edi,%edi
  804ae9:	e9 58 ff ff ff       	jmp    804a46 <__udivdi3+0x46>
  804aee:	66 90                	xchg   %ax,%ax
  804af0:	8b 54 24 08          	mov    0x8(%esp),%edx
  804af4:	89 f9                	mov    %edi,%ecx
  804af6:	d3 e2                	shl    %cl,%edx
  804af8:	39 c2                	cmp    %eax,%edx
  804afa:	73 e9                	jae    804ae5 <__udivdi3+0xe5>
  804afc:	8d 43 ff             	lea    -0x1(%ebx),%eax
  804aff:	31 ff                	xor    %edi,%edi
  804b01:	e9 40 ff ff ff       	jmp    804a46 <__udivdi3+0x46>
  804b06:	66 90                	xchg   %ax,%ax
  804b08:	31 c0                	xor    %eax,%eax
  804b0a:	e9 37 ff ff ff       	jmp    804a46 <__udivdi3+0x46>
  804b0f:	90                   	nop

00804b10 <__umoddi3>:
  804b10:	55                   	push   %ebp
  804b11:	57                   	push   %edi
  804b12:	56                   	push   %esi
  804b13:	53                   	push   %ebx
  804b14:	83 ec 1c             	sub    $0x1c,%esp
  804b17:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  804b1b:	8b 74 24 34          	mov    0x34(%esp),%esi
  804b1f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804b23:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  804b27:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804b2b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  804b2f:	89 f3                	mov    %esi,%ebx
  804b31:	89 fa                	mov    %edi,%edx
  804b33:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804b37:	89 34 24             	mov    %esi,(%esp)
  804b3a:	85 c0                	test   %eax,%eax
  804b3c:	75 1a                	jne    804b58 <__umoddi3+0x48>
  804b3e:	39 f7                	cmp    %esi,%edi
  804b40:	0f 86 a2 00 00 00    	jbe    804be8 <__umoddi3+0xd8>
  804b46:	89 c8                	mov    %ecx,%eax
  804b48:	89 f2                	mov    %esi,%edx
  804b4a:	f7 f7                	div    %edi
  804b4c:	89 d0                	mov    %edx,%eax
  804b4e:	31 d2                	xor    %edx,%edx
  804b50:	83 c4 1c             	add    $0x1c,%esp
  804b53:	5b                   	pop    %ebx
  804b54:	5e                   	pop    %esi
  804b55:	5f                   	pop    %edi
  804b56:	5d                   	pop    %ebp
  804b57:	c3                   	ret    
  804b58:	39 f0                	cmp    %esi,%eax
  804b5a:	0f 87 ac 00 00 00    	ja     804c0c <__umoddi3+0xfc>
  804b60:	0f bd e8             	bsr    %eax,%ebp
  804b63:	83 f5 1f             	xor    $0x1f,%ebp
  804b66:	0f 84 ac 00 00 00    	je     804c18 <__umoddi3+0x108>
  804b6c:	bf 20 00 00 00       	mov    $0x20,%edi
  804b71:	29 ef                	sub    %ebp,%edi
  804b73:	89 fe                	mov    %edi,%esi
  804b75:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804b79:	89 e9                	mov    %ebp,%ecx
  804b7b:	d3 e0                	shl    %cl,%eax
  804b7d:	89 d7                	mov    %edx,%edi
  804b7f:	89 f1                	mov    %esi,%ecx
  804b81:	d3 ef                	shr    %cl,%edi
  804b83:	09 c7                	or     %eax,%edi
  804b85:	89 e9                	mov    %ebp,%ecx
  804b87:	d3 e2                	shl    %cl,%edx
  804b89:	89 14 24             	mov    %edx,(%esp)
  804b8c:	89 d8                	mov    %ebx,%eax
  804b8e:	d3 e0                	shl    %cl,%eax
  804b90:	89 c2                	mov    %eax,%edx
  804b92:	8b 44 24 08          	mov    0x8(%esp),%eax
  804b96:	d3 e0                	shl    %cl,%eax
  804b98:	89 44 24 04          	mov    %eax,0x4(%esp)
  804b9c:	8b 44 24 08          	mov    0x8(%esp),%eax
  804ba0:	89 f1                	mov    %esi,%ecx
  804ba2:	d3 e8                	shr    %cl,%eax
  804ba4:	09 d0                	or     %edx,%eax
  804ba6:	d3 eb                	shr    %cl,%ebx
  804ba8:	89 da                	mov    %ebx,%edx
  804baa:	f7 f7                	div    %edi
  804bac:	89 d3                	mov    %edx,%ebx
  804bae:	f7 24 24             	mull   (%esp)
  804bb1:	89 c6                	mov    %eax,%esi
  804bb3:	89 d1                	mov    %edx,%ecx
  804bb5:	39 d3                	cmp    %edx,%ebx
  804bb7:	0f 82 87 00 00 00    	jb     804c44 <__umoddi3+0x134>
  804bbd:	0f 84 91 00 00 00    	je     804c54 <__umoddi3+0x144>
  804bc3:	8b 54 24 04          	mov    0x4(%esp),%edx
  804bc7:	29 f2                	sub    %esi,%edx
  804bc9:	19 cb                	sbb    %ecx,%ebx
  804bcb:	89 d8                	mov    %ebx,%eax
  804bcd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804bd1:	d3 e0                	shl    %cl,%eax
  804bd3:	89 e9                	mov    %ebp,%ecx
  804bd5:	d3 ea                	shr    %cl,%edx
  804bd7:	09 d0                	or     %edx,%eax
  804bd9:	89 e9                	mov    %ebp,%ecx
  804bdb:	d3 eb                	shr    %cl,%ebx
  804bdd:	89 da                	mov    %ebx,%edx
  804bdf:	83 c4 1c             	add    $0x1c,%esp
  804be2:	5b                   	pop    %ebx
  804be3:	5e                   	pop    %esi
  804be4:	5f                   	pop    %edi
  804be5:	5d                   	pop    %ebp
  804be6:	c3                   	ret    
  804be7:	90                   	nop
  804be8:	89 fd                	mov    %edi,%ebp
  804bea:	85 ff                	test   %edi,%edi
  804bec:	75 0b                	jne    804bf9 <__umoddi3+0xe9>
  804bee:	b8 01 00 00 00       	mov    $0x1,%eax
  804bf3:	31 d2                	xor    %edx,%edx
  804bf5:	f7 f7                	div    %edi
  804bf7:	89 c5                	mov    %eax,%ebp
  804bf9:	89 f0                	mov    %esi,%eax
  804bfb:	31 d2                	xor    %edx,%edx
  804bfd:	f7 f5                	div    %ebp
  804bff:	89 c8                	mov    %ecx,%eax
  804c01:	f7 f5                	div    %ebp
  804c03:	89 d0                	mov    %edx,%eax
  804c05:	e9 44 ff ff ff       	jmp    804b4e <__umoddi3+0x3e>
  804c0a:	66 90                	xchg   %ax,%ax
  804c0c:	89 c8                	mov    %ecx,%eax
  804c0e:	89 f2                	mov    %esi,%edx
  804c10:	83 c4 1c             	add    $0x1c,%esp
  804c13:	5b                   	pop    %ebx
  804c14:	5e                   	pop    %esi
  804c15:	5f                   	pop    %edi
  804c16:	5d                   	pop    %ebp
  804c17:	c3                   	ret    
  804c18:	3b 04 24             	cmp    (%esp),%eax
  804c1b:	72 06                	jb     804c23 <__umoddi3+0x113>
  804c1d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804c21:	77 0f                	ja     804c32 <__umoddi3+0x122>
  804c23:	89 f2                	mov    %esi,%edx
  804c25:	29 f9                	sub    %edi,%ecx
  804c27:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804c2b:	89 14 24             	mov    %edx,(%esp)
  804c2e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804c32:	8b 44 24 04          	mov    0x4(%esp),%eax
  804c36:	8b 14 24             	mov    (%esp),%edx
  804c39:	83 c4 1c             	add    $0x1c,%esp
  804c3c:	5b                   	pop    %ebx
  804c3d:	5e                   	pop    %esi
  804c3e:	5f                   	pop    %edi
  804c3f:	5d                   	pop    %ebp
  804c40:	c3                   	ret    
  804c41:	8d 76 00             	lea    0x0(%esi),%esi
  804c44:	2b 04 24             	sub    (%esp),%eax
  804c47:	19 fa                	sbb    %edi,%edx
  804c49:	89 d1                	mov    %edx,%ecx
  804c4b:	89 c6                	mov    %eax,%esi
  804c4d:	e9 71 ff ff ff       	jmp    804bc3 <__umoddi3+0xb3>
  804c52:	66 90                	xchg   %ax,%ax
  804c54:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804c58:	72 ea                	jb     804c44 <__umoddi3+0x134>
  804c5a:	89 d9                	mov    %ebx,%ecx
  804c5c:	e9 62 ff ff ff       	jmp    804bc3 <__umoddi3+0xb3>
