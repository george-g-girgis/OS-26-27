
obj/user/tst_sharing_1:     file format elf32-i386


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
  800031:	e8 1f 1d 00 00       	call   801d55 <libmain>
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
  800067:	e8 94 3e 00 00       	call   803f00 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 d7 3e 00 00       	call   803f4b <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 76 31 00 00       	call   80323d <malloc>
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
  8000df:	e8 1c 3e 00 00       	call   803f00 <sys_calculate_free_frames>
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
  800125:	68 20 4e 80 00       	push   $0x804e20
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 9b 21 00 00       	call   8022cc <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 12 3e 00 00       	call   803f4b <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 9c 4e 80 00       	push   $0x804e9c
  800150:	6a 0c                	push   $0xc
  800152:	e8 75 21 00 00       	call   8022cc <cprintf_colored>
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
  800174:	e8 87 3d 00 00       	call   803f00 <sys_calculate_free_frames>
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
  8001b9:	e8 42 3d 00 00       	call   803f00 <sys_calculate_free_frames>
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
  8001f8:	68 14 4f 80 00       	push   $0x804f14
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 c8 20 00 00       	call   8022cc <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 3f 3d 00 00       	call   803f4b <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 a0 4f 80 00       	push   $0x804fa0
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 9b 20 00 00       	call   8022cc <cprintf_colored>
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
  800270:	e8 16 40 00 00       	call   80428b <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 18 50 80 00       	push   $0x805018
  80028f:	6a 0c                	push   $0xc
  800291:	e8 36 20 00 00       	call   8022cc <cprintf_colored>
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
  8002ae:	e8 4d 3c 00 00       	call   803f00 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 90 3c 00 00       	call   803f4b <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 28 31 00 00       	call   8033f9 <free>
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
  8002fc:	e8 4a 3c 00 00       	call   803f4b <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 50 50 80 00       	push   $0x805050
  800318:	6a 0c                	push   $0xc
  80031a:	e8 ad 1f 00 00       	call   8022cc <cprintf_colored>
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
  8003b4:	68 9c 50 80 00       	push   $0x80509c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 0c 1f 00 00       	call   8022cc <cprintf_colored>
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
  8003d8:	e8 ae 3e 00 00       	call   80428b <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 d8 50 80 00       	push   $0x8050d8
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 ce 1e 00 00       	call   8022cc <cprintf_colored>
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
  800414:	68 10 51 80 00       	push   $0x805110
  800419:	6a 03                	push   $0x3
  80041b:	e8 ac 1e 00 00       	call   8022cc <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 10 2e 00 00       	call   80323d <malloc>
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
  800479:	68 5c 51 80 00       	push   $0x80515c
  80047e:	6a 03                	push   $0x3
  800480:	e8 47 1e 00 00       	call   8022cc <cprintf_colored>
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
  800542:	68 8c 51 80 00       	push   $0x80518c
  800547:	6a 0c                	push   $0xc
  800549:	e8 7e 1d 00 00       	call   8022cc <cprintf_colored>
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
  80061c:	68 8c 51 80 00       	push   $0x80518c
  800621:	6a 0c                	push   $0xc
  800623:	e8 a4 1c 00 00       	call   8022cc <cprintf_colored>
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
  8006f6:	68 8c 51 80 00       	push   $0x80518c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 ca 1b 00 00       	call   8022cc <cprintf_colored>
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
  8007d0:	68 8c 51 80 00       	push   $0x80518c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 f0 1a 00 00       	call   8022cc <cprintf_colored>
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
  8008aa:	68 8c 51 80 00       	push   $0x80518c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 16 1a 00 00       	call   8022cc <cprintf_colored>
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
  800984:	68 8c 51 80 00       	push   $0x80518c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 3c 19 00 00       	call   8022cc <cprintf_colored>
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
  800a82:	68 8c 51 80 00       	push   $0x80518c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 3e 18 00 00       	call   8022cc <cprintf_colored>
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
  800b80:	68 8c 51 80 00       	push   $0x80518c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 40 17 00 00       	call   8022cc <cprintf_colored>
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
  800c7e:	68 8c 51 80 00       	push   $0x80518c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 42 16 00 00       	call   8022cc <cprintf_colored>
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
  800d7c:	68 8c 51 80 00       	push   $0x80518c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 44 15 00 00       	call   8022cc <cprintf_colored>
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
  800e69:	68 8c 51 80 00       	push   $0x80518c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 57 14 00 00       	call   8022cc <cprintf_colored>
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
  800f56:	68 8c 51 80 00       	push   $0x80518c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 6a 13 00 00       	call   8022cc <cprintf_colored>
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
  801043:	68 8c 51 80 00       	push   $0x80518c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 7d 12 00 00       	call   8022cc <cprintf_colored>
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
  801066:	68 de 51 80 00       	push   $0x8051de
  80106b:	6a 03                	push   $0x3
  80106d:	e8 5a 12 00 00       	call   8022cc <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 72 a4 00 0d 	movl   $0xd,0xa47250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 75 2e 00 00       	call   803f00 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 b5 2e 00 00       	call   803f4b <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 77 21 00 00       	call   80323d <malloc>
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
  8010f0:	68 fc 51 80 00       	push   $0x8051fc
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 d0 11 00 00       	call   8022cc <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 47 2e 00 00       	call   803f4b <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 72 a4 00       	mov    0xa47250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 38 52 80 00       	push   $0x805238
  801121:	6a 0c                	push   $0xc
  801123:	e8 a4 11 00 00       	call   8022cc <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 d0 2d 00 00       	call   803f00 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 72 a4 00       	mov    0xa47250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 a8 52 80 00       	push   $0x8052a8
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 78 11 00 00       	call   8022cc <cprintf_colored>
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
  80117e:	e8 ba 20 00 00       	call   80323d <malloc>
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
  801225:	68 f0 52 80 00       	push   $0x8052f0
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 9b 10 00 00       	call   8022cc <cprintf_colored>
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
  801256:	e8 30 30 00 00       	call   80428b <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 50 53 80 00       	push   $0x805350
  801275:	6a 0c                	push   $0xc
  801277:	e8 50 10 00 00       	call   8022cc <cprintf_colored>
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
  801297:	e8 ca 18 00 00       	call   802b66 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 72 94 00 00 	movl   $0x0,0x947230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 44 2c 00 00       	call   803f00 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 87 2c 00 00       	call   803f4b <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 94 53 80 00       	push   $0x805394
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 da 0f 00 00       	call   8022cc <cprintf_colored>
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
  801339:	68 cc 53 80 00       	push   $0x8053cc
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 eb 53 80 00       	push   $0x8053eb
  801348:	e8 84 0c 00 00       	call   801fd1 <_panic>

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
  801391:	68 08 54 80 00       	push   $0x805408
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 eb 53 80 00       	push   $0x8053eb
  8013a0:	e8 2c 0c 00 00       	call   801fd1 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 28 54 80 00       	push   $0x805428
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 18 0f 00 00       	call   8022cc <cprintf_colored>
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
  8013e3:	68 80 54 80 00       	push   $0x805480
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 dd 0e 00 00       	call   8022cc <cprintf_colored>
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
  801420:	68 cc 54 80 00       	push   $0x8054cc
  801425:	6a 03                	push   $0x3
  801427:	e8 a0 0e 00 00       	call   8022cc <cprintf_colored>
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
  80149f:	68 0c 55 80 00       	push   $0x80550c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 21 0e 00 00       	call   8022cc <cprintf_colored>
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
  80155a:	68 64 55 80 00       	push   $0x805564
  80155f:	6a 03                	push   $0x3
  801561:	e8 66 0d 00 00       	call   8022cc <cprintf_colored>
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
  8015fe:	68 8b 55 80 00       	push   $0x80558b
  801603:	6a 0c                	push   $0xc
  801605:	e8 c2 0c 00 00       	call   8022cc <cprintf_colored>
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
  80162b:	68 a0 55 80 00       	push   $0x8055a0
  801630:	6a 03                	push   $0x3
  801632:	e8 95 0c 00 00       	call   8022cc <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 fe 28 00 00       	call   803f4b <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 cc 55 80 00       	push   $0x8055cc
  801667:	6a 0c                	push   $0xc
  801669:	e8 5e 0c 00 00       	call   8022cc <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 87 28 00 00       	call   803f00 <sys_calculate_free_frames>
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
  8016cd:	68 38 56 80 00       	push   $0x805638
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 f3 0b 00 00       	call   8022cc <cprintf_colored>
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
  8016f3:	83 ec 40             	sub    $0x40,%esp
	printStats = 0;
  8016f6:	c7 05 00 70 80 00 00 	movl   $0x0,0x807000
  8016fd:	00 00 00 
	 * INSTEAD OF "EQUAL" RULE SINCE IT'S POSSIBLE THAT SOME
	 * PAGES ARE ALLOCATED IN KERNEL BLOCK ALLOCATOR OR USER
	 * BLOCK ALLOCATOR DUE TO DIFFERENT MANAGEMENT OF USER HEAP
	 *********************************************************/

	cprintf_colored(TEXT_yellow, "%~************************************************\n");
  801700:	83 ec 08             	sub    $0x8,%esp
  801703:	68 90 56 80 00       	push   $0x805690
  801708:	6a 0e                	push   $0xe
  80170a:	e8 bd 0b 00 00       	call   8022cc <cprintf_colored>
  80170f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  801712:	83 ec 08             	sub    $0x8,%esp
  801715:	68 c4 56 80 00       	push   $0x8056c4
  80171a:	6a 0e                	push   $0xe
  80171c:	e8 ab 0b 00 00       	call   8022cc <cprintf_colored>
  801721:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~************************************************\n\n\n");
  801724:	83 ec 08             	sub    $0x8,%esp
  801727:	68 20 57 80 00       	push   $0x805720
  80172c:	6a 0e                	push   $0xe
  80172e:	e8 99 0b 00 00       	call   8022cc <cprintf_colored>
  801733:	83 c4 10             	add    $0x10,%esp

	/*=================================================*/
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  801736:	a1 38 72 94 00       	mov    0x947238,%eax
  80173b:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  801741:	a1 38 72 94 00       	mov    0x947238,%eax
  801746:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80174c:	39 c2                	cmp    %eax,%edx
  80174e:	72 14                	jb     801764 <_main+0x76>
			panic("InitialWSError1: Please increase the WS size");
  801750:	83 ec 04             	sub    $0x4,%esp
  801753:	68 58 57 80 00       	push   $0x805758
  801758:	6a 1b                	push   $0x1b
  80175a:	68 85 57 80 00       	push   $0x805785
  80175f:	e8 6d 08 00 00       	call   801fd1 <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	int eval = 0;
  801764:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  80176b:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	int extraPages = 1;
  801772:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
	uint32 *x, *y, *z ;
	uint32 expected ;
	uint32 pagealloc_start = ACTUAL_PAGE_ALLOC_START; //UHS
  801779:	c7 45 dc 00 00 00 80 	movl   $0x80000000,-0x24(%ebp)
	int freeFrames, usedDiskPages ;

	cprintf_colored(TEXT_cyan, "\n%~STEP A: checking the creation of shared variables... [45%]\n");
  801780:	83 ec 08             	sub    $0x8,%esp
  801783:	68 9c 57 80 00       	push   $0x80579c
  801788:	6a 03                	push   $0x3
  80178a:	e8 3d 0b 00 00       	call   8022cc <cprintf_colored>
  80178f:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  801792:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  801799:	e8 62 27 00 00       	call   803f00 <sys_calculate_free_frames>
  80179e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8017a1:	e8 a5 27 00 00       	call   803f4b <sys_pf_calculate_allocated_pages>
  8017a6:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		x = smalloc("x", PAGE_SIZE, 1);
  8017a9:	83 ec 04             	sub    $0x4,%esp
  8017ac:	6a 01                	push   $0x1
  8017ae:	68 00 10 00 00       	push   $0x1000
  8017b3:	68 db 57 80 00       	push   $0x8057db
  8017b8:	e8 39 1e 00 00       	call   8035f6 <smalloc>
  8017bd:	83 c4 10             	add    $0x10,%esp
  8017c0:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if (x != (uint32*)pagealloc_start)
  8017c3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017c6:	39 45 d0             	cmp    %eax,-0x30(%ebp)
  8017c9:	74 19                	je     8017e4 <_main+0xf6>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~1 Returned address is not correct. check the setting of it and/or the updating of the shared_mem_free_address");}
  8017cb:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8017d2:	83 ec 08             	sub    $0x8,%esp
  8017d5:	68 e0 57 80 00       	push   $0x8057e0
  8017da:	6a 0c                	push   $0xc
  8017dc:	e8 eb 0a 00 00       	call   8022cc <cprintf_colored>
  8017e1:	83 c4 10             	add    $0x10,%esp
		expected = 1+1 ; /*1page +1table*/
  8017e4:	c7 45 cc 02 00 00 00 	movl   $0x2,-0x34(%ebp)
		int diff = (freeFrames - sys_calculate_free_frames());
  8017eb:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  8017ee:	e8 0d 27 00 00       	call   803f00 <sys_calculate_free_frames>
  8017f3:	29 c3                	sub    %eax,%ebx
  8017f5:	89 d8                	mov    %ebx,%eax
  8017f7:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (!inRange(diff, expected, expected + extraPages /*KH Block: 1 page for Buddy + UH Block: Max 1 page for Buddy (if any)*/ ))
  8017fa:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8017fd:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801800:	01 d0                	add    %edx,%eax
  801802:	89 c2                	mov    %eax,%edx
  801804:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801807:	83 ec 04             	sub    $0x4,%esp
  80180a:	52                   	push   %edx
  80180b:	50                   	push   %eax
  80180c:	ff 75 c8             	pushl  -0x38(%ebp)
  80180f:	e8 24 e8 ff ff       	call   800038 <inRange>
  801814:	83 c4 10             	add    $0x10,%esp
  801817:	85 c0                	test   %eax,%eax
  801819:	75 30                	jne    80184b <_main+0x15d>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~1 Wrong allocation (actual=%d, expected=[%d, %d]): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected, expected +1 +2);}
  80181b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801822:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801825:	8d 58 03             	lea    0x3(%eax),%ebx
  801828:	8b 75 d8             	mov    -0x28(%ebp),%esi
  80182b:	e8 d0 26 00 00       	call   803f00 <sys_calculate_free_frames>
  801830:	29 c6                	sub    %eax,%esi
  801832:	89 f0                	mov    %esi,%eax
  801834:	83 ec 0c             	sub    $0xc,%esp
  801837:	53                   	push   %ebx
  801838:	ff 75 cc             	pushl  -0x34(%ebp)
  80183b:	50                   	push   %eax
  80183c:	68 50 58 80 00       	push   $0x805850
  801841:	6a 0c                	push   $0xc
  801843:	e8 84 0a 00 00       	call   8022cc <cprintf_colored>
  801848:	83 c4 20             	add    $0x20,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  80184b:	e8 fb 26 00 00       	call   803f4b <sys_pf_calculate_allocated_pages>
  801850:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801853:	74 19                	je     80186e <_main+0x180>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~1 Wrong page file allocation: ");}
  801855:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80185c:	83 ec 08             	sub    $0x8,%esp
  80185f:	68 f4 58 80 00       	push   $0x8058f4
  801864:	6a 0c                	push   $0xc
  801866:	e8 61 0a 00 00       	call   8022cc <cprintf_colored>
  80186b:	83 c4 10             	add    $0x10,%esp
		if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  80186e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801871:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801874:	01 c2                	add    %eax,%edx
  801876:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801879:	39 c2                	cmp    %eax,%edx
  80187b:	75 09                	jne    801886 <_main+0x198>
  80187d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801884:	eb 19                	jmp    80189f <_main+0x1b1>
		else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801886:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801889:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80188c:	01 d0                	add    %edx,%eax
  80188e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801891:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801894:	39 c2                	cmp    %eax,%edx
  801896:	75 07                	jne    80189f <_main+0x1b1>
  801898:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
		if (is_correct) eval += 15 ;
  80189f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8018a3:	74 04                	je     8018a9 <_main+0x1bb>
  8018a5:	83 45 f4 0f          	addl   $0xf,-0xc(%ebp)

		is_correct = 1;
  8018a9:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  8018b0:	e8 4b 26 00 00       	call   803f00 <sys_calculate_free_frames>
  8018b5:	89 45 d8             	mov    %eax,-0x28(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8018b8:	e8 8e 26 00 00       	call   803f4b <sys_pf_calculate_allocated_pages>
  8018bd:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		z = smalloc("z", PAGE_SIZE + 4, 1);
  8018c0:	83 ec 04             	sub    $0x4,%esp
  8018c3:	6a 01                	push   $0x1
  8018c5:	68 04 10 00 00       	push   $0x1004
  8018ca:	68 15 59 80 00       	push   $0x805915
  8018cf:	e8 22 1d 00 00       	call   8035f6 <smalloc>
  8018d4:	83 c4 10             	add    $0x10,%esp
  8018d7:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (z != (uint32*)(pagealloc_start + 1 * PAGE_SIZE))
  8018da:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018dd:	05 00 10 00 00       	add    $0x1000,%eax
  8018e2:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  8018e5:	74 19                	je     801900 <_main+0x212>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~2 Returned address is not correct. check the setting of it and/or the updating of the shared_mem_free_address");}
  8018e7:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018ee:	83 ec 08             	sub    $0x8,%esp
  8018f1:	68 18 59 80 00       	push   $0x805918
  8018f6:	6a 0c                	push   $0xc
  8018f8:	e8 cf 09 00 00       	call   8022cc <cprintf_colored>
  8018fd:	83 c4 10             	add    $0x10,%esp
		expected = 2 ; /*2 pages*/
  801900:	c7 45 cc 02 00 00 00 	movl   $0x2,-0x34(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801907:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  80190a:	e8 f1 25 00 00       	call   803f00 <sys_calculate_free_frames>
  80190f:	29 c3                	sub    %eax,%ebx
  801911:	89 d8                	mov    %ebx,%eax
  801913:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (!inRange(diff, expected, expected+extraPages))
  801916:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801919:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80191c:	01 d0                	add    %edx,%eax
  80191e:	89 c2                	mov    %eax,%edx
  801920:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801923:	83 ec 04             	sub    $0x4,%esp
  801926:	52                   	push   %edx
  801927:	50                   	push   %eax
  801928:	ff 75 c8             	pushl  -0x38(%ebp)
  80192b:	e8 08 e7 ff ff       	call   800038 <inRange>
  801930:	83 c4 10             	add    $0x10,%esp
  801933:	85 c0                	test   %eax,%eax
  801935:	75 26                	jne    80195d <_main+0x26f>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~2 Wrong allocation (current=%d, expected=%d): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected);}
  801937:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80193e:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  801941:	e8 ba 25 00 00       	call   803f00 <sys_calculate_free_frames>
  801946:	29 c3                	sub    %eax,%ebx
  801948:	89 d8                	mov    %ebx,%eax
  80194a:	ff 75 cc             	pushl  -0x34(%ebp)
  80194d:	50                   	push   %eax
  80194e:	68 88 59 80 00       	push   $0x805988
  801953:	6a 0c                	push   $0xc
  801955:	e8 72 09 00 00       	call   8022cc <cprintf_colored>
  80195a:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  80195d:	e8 e9 25 00 00       	call   803f4b <sys_pf_calculate_allocated_pages>
  801962:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801965:	74 19                	je     801980 <_main+0x292>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~2 Wrong page file allocation: ");}
  801967:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80196e:	83 ec 08             	sub    $0x8,%esp
  801971:	68 24 5a 80 00       	push   $0x805a24
  801976:	6a 0c                	push   $0xc
  801978:	e8 4f 09 00 00       	call   8022cc <cprintf_colored>
  80197d:	83 c4 10             	add    $0x10,%esp
		if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  801980:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801983:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801986:	01 c2                	add    %eax,%edx
  801988:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80198b:	39 c2                	cmp    %eax,%edx
  80198d:	75 09                	jne    801998 <_main+0x2aa>
  80198f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801996:	eb 19                	jmp    8019b1 <_main+0x2c3>
		else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801998:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80199b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80199e:	01 d0                	add    %edx,%eax
  8019a0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019a3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8019a6:	39 c2                	cmp    %eax,%edx
  8019a8:	75 07                	jne    8019b1 <_main+0x2c3>
  8019aa:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
		if (is_correct) eval += 15 ;
  8019b1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8019b5:	74 04                	je     8019bb <_main+0x2cd>
  8019b7:	83 45 f4 0f          	addl   $0xf,-0xc(%ebp)

		is_correct = 1;
  8019bb:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  8019c2:	e8 39 25 00 00       	call   803f00 <sys_calculate_free_frames>
  8019c7:	89 45 d8             	mov    %eax,-0x28(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8019ca:	e8 7c 25 00 00       	call   803f4b <sys_pf_calculate_allocated_pages>
  8019cf:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		y = smalloc("y", 4, 1);
  8019d2:	83 ec 04             	sub    $0x4,%esp
  8019d5:	6a 01                	push   $0x1
  8019d7:	6a 04                	push   $0x4
  8019d9:	68 45 5a 80 00       	push   $0x805a45
  8019de:	e8 13 1c 00 00       	call   8035f6 <smalloc>
  8019e3:	83 c4 10             	add    $0x10,%esp
  8019e6:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if (y != (uint32*)(pagealloc_start + 3 * PAGE_SIZE))
  8019e9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8019ec:	05 00 30 00 00       	add    $0x3000,%eax
  8019f1:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  8019f4:	74 19                	je     801a0f <_main+0x321>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~3 Returned address is not correct. check the setting of it and/or the updating of the shared_mem_free_address");}
  8019f6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8019fd:	83 ec 08             	sub    $0x8,%esp
  801a00:	68 48 5a 80 00       	push   $0x805a48
  801a05:	6a 0c                	push   $0xc
  801a07:	e8 c0 08 00 00       	call   8022cc <cprintf_colored>
  801a0c:	83 c4 10             	add    $0x10,%esp
		expected = 1 ; /*1 page*/
  801a0f:	c7 45 cc 01 00 00 00 	movl   $0x1,-0x34(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801a16:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  801a19:	e8 e2 24 00 00       	call   803f00 <sys_calculate_free_frames>
  801a1e:	29 c3                	sub    %eax,%ebx
  801a20:	89 d8                	mov    %ebx,%eax
  801a22:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (!inRange(diff, expected, expected+extraPages))
  801a25:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801a28:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a2b:	01 d0                	add    %edx,%eax
  801a2d:	89 c2                	mov    %eax,%edx
  801a2f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a32:	83 ec 04             	sub    $0x4,%esp
  801a35:	52                   	push   %edx
  801a36:	50                   	push   %eax
  801a37:	ff 75 c8             	pushl  -0x38(%ebp)
  801a3a:	e8 f9 e5 ff ff       	call   800038 <inRange>
  801a3f:	83 c4 10             	add    $0x10,%esp
  801a42:	85 c0                	test   %eax,%eax
  801a44:	75 26                	jne    801a6c <_main+0x37e>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~3 Wrong allocation (current=%d, expected=%d): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected);}
  801a46:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a4d:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  801a50:	e8 ab 24 00 00       	call   803f00 <sys_calculate_free_frames>
  801a55:	29 c3                	sub    %eax,%ebx
  801a57:	89 d8                	mov    %ebx,%eax
  801a59:	ff 75 cc             	pushl  -0x34(%ebp)
  801a5c:	50                   	push   %eax
  801a5d:	68 b8 5a 80 00       	push   $0x805ab8
  801a62:	6a 0c                	push   $0xc
  801a64:	e8 63 08 00 00       	call   8022cc <cprintf_colored>
  801a69:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801a6c:	e8 da 24 00 00       	call   803f4b <sys_pf_calculate_allocated_pages>
  801a71:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801a74:	74 19                	je     801a8f <_main+0x3a1>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~3 Wrong page file allocation: ");}
  801a76:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a7d:	83 ec 08             	sub    $0x8,%esp
  801a80:	68 54 5b 80 00       	push   $0x805b54
  801a85:	6a 0c                	push   $0xc
  801a87:	e8 40 08 00 00       	call   8022cc <cprintf_colored>
  801a8c:	83 c4 10             	add    $0x10,%esp
		if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  801a8f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801a92:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a95:	01 c2                	add    %eax,%edx
  801a97:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801a9a:	39 c2                	cmp    %eax,%edx
  801a9c:	75 09                	jne    801aa7 <_main+0x3b9>
  801a9e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801aa5:	eb 19                	jmp    801ac0 <_main+0x3d2>
		else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801aa7:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801aaa:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801aad:	01 d0                	add    %edx,%eax
  801aaf:	8d 50 ff             	lea    -0x1(%eax),%edx
  801ab2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801ab5:	39 c2                	cmp    %eax,%edx
  801ab7:	75 07                	jne    801ac0 <_main+0x3d2>
  801ab9:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
		if (is_correct) eval += 15 ;
  801ac0:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801ac4:	74 04                	je     801aca <_main+0x3dc>
  801ac6:	83 45 f4 0f          	addl   $0xf,-0xc(%ebp)
	}

	is_correct = 1;
  801aca:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	cprintf_colored(TEXT_cyan, "\n%~STEP B: checking the handles... [30%]\n");
  801ad1:	83 ec 08             	sub    $0x8,%esp
  801ad4:	68 78 5b 80 00       	push   $0x805b78
  801ad9:	6a 03                	push   $0x3
  801adb:	e8 ec 07 00 00       	call   8022cc <cprintf_colored>
  801ae0:	83 c4 10             	add    $0x10,%esp
	{
		if (LIST_SIZE(&(myEnv->shareHandles.share_handles_list)) != 3)
  801ae3:	a1 38 72 94 00       	mov    0x947238,%eax
  801ae8:	8b 80 24 0f 00 00    	mov    0xf24(%eax),%eax
  801aee:	83 f8 03             	cmp    $0x3,%eax
  801af1:	74 19                	je     801b0c <_main+0x41e>
		{
			is_correct = 0;
  801af3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
			cprintf_colored(TEXT_TESTERR_CLR, "%~Share handles are not stored in the env\n");
  801afa:	83 ec 08             	sub    $0x8,%esp
  801afd:	68 a4 5b 80 00       	push   $0x805ba4
  801b02:	6a 0c                	push   $0xc
  801b04:	e8 c3 07 00 00       	call   8022cc <cprintf_colored>
  801b09:	83 c4 10             	add    $0x10,%esp
		}
		struct ShareHandle *handle ;
		int numOfCorrectHandles = 0;
  801b0c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		for (int i = 0; i < SHARE_MAX_HANDLES; ++i)
  801b13:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801b1a:	eb 7c                	jmp    801b98 <_main+0x4aa>
		{
			if (myEnv->__shs__[i].name[0] == 'x') { numOfCorrectHandles++ ; }
  801b1c:	8b 0d 38 72 94 00    	mov    0x947238,%ecx
  801b22:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b25:	89 d0                	mov    %edx,%eax
  801b27:	c1 e0 03             	shl    $0x3,%eax
  801b2a:	01 d0                	add    %edx,%eax
  801b2c:	01 c0                	add    %eax,%eax
  801b2e:	01 d0                	add    %edx,%eax
  801b30:	c1 e0 02             	shl    $0x2,%eax
  801b33:	01 c8                	add    %ecx,%eax
  801b35:	05 88 05 00 00       	add    $0x588,%eax
  801b3a:	8a 00                	mov    (%eax),%al
  801b3c:	3c 78                	cmp    $0x78,%al
  801b3e:	75 05                	jne    801b45 <_main+0x457>
  801b40:	ff 45 e8             	incl   -0x18(%ebp)
  801b43:	eb 50                	jmp    801b95 <_main+0x4a7>
			else if (myEnv->__shs__[i].name[0] == 'y') { numOfCorrectHandles++ ; }
  801b45:	8b 0d 38 72 94 00    	mov    0x947238,%ecx
  801b4b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b4e:	89 d0                	mov    %edx,%eax
  801b50:	c1 e0 03             	shl    $0x3,%eax
  801b53:	01 d0                	add    %edx,%eax
  801b55:	01 c0                	add    %eax,%eax
  801b57:	01 d0                	add    %edx,%eax
  801b59:	c1 e0 02             	shl    $0x2,%eax
  801b5c:	01 c8                	add    %ecx,%eax
  801b5e:	05 88 05 00 00       	add    $0x588,%eax
  801b63:	8a 00                	mov    (%eax),%al
  801b65:	3c 79                	cmp    $0x79,%al
  801b67:	75 05                	jne    801b6e <_main+0x480>
  801b69:	ff 45 e8             	incl   -0x18(%ebp)
  801b6c:	eb 27                	jmp    801b95 <_main+0x4a7>
			else if (myEnv->__shs__[i].name[0] == 'z') { numOfCorrectHandles++ ; }
  801b6e:	8b 0d 38 72 94 00    	mov    0x947238,%ecx
  801b74:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b77:	89 d0                	mov    %edx,%eax
  801b79:	c1 e0 03             	shl    $0x3,%eax
  801b7c:	01 d0                	add    %edx,%eax
  801b7e:	01 c0                	add    %eax,%eax
  801b80:	01 d0                	add    %edx,%eax
  801b82:	c1 e0 02             	shl    $0x2,%eax
  801b85:	01 c8                	add    %ecx,%eax
  801b87:	05 88 05 00 00       	add    $0x588,%eax
  801b8c:	8a 00                	mov    (%eax),%al
  801b8e:	3c 7a                	cmp    $0x7a,%al
  801b90:	75 03                	jne    801b95 <_main+0x4a7>
  801b92:	ff 45 e8             	incl   -0x18(%ebp)
			is_correct = 0;
			cprintf_colored(TEXT_TESTERR_CLR, "%~Share handles are not stored in the env\n");
		}
		struct ShareHandle *handle ;
		int numOfCorrectHandles = 0;
		for (int i = 0; i < SHARE_MAX_HANDLES; ++i)
  801b95:	ff 45 e4             	incl   -0x1c(%ebp)
  801b98:	83 7d e4 1f          	cmpl   $0x1f,-0x1c(%ebp)
  801b9c:	0f 8e 7a ff ff ff    	jle    801b1c <_main+0x42e>
		{
			if (myEnv->__shs__[i].name[0] == 'x') { numOfCorrectHandles++ ; }
			else if (myEnv->__shs__[i].name[0] == 'y') { numOfCorrectHandles++ ; }
			else if (myEnv->__shs__[i].name[0] == 'z') { numOfCorrectHandles++ ; }
		}
		if (numOfCorrectHandles != 3)
  801ba2:	83 7d e8 03          	cmpl   $0x3,-0x18(%ebp)
  801ba6:	74 19                	je     801bc1 <_main+0x4d3>
		{
			is_correct = 0;
  801ba8:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
			cprintf_colored(TEXT_TESTERR_CLR, "%~Share handles info is not stored correctly\n");
  801baf:	83 ec 08             	sub    $0x8,%esp
  801bb2:	68 d0 5b 80 00       	push   $0x805bd0
  801bb7:	6a 0c                	push   $0xc
  801bb9:	e8 0e 07 00 00       	call   8022cc <cprintf_colored>
  801bbe:	83 c4 10             	add    $0x10,%esp
		}
	}
	if (is_correct) eval += 30 ;
  801bc1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801bc5:	74 04                	je     801bcb <_main+0x4dd>
  801bc7:	83 45 f4 1e          	addl   $0x1e,-0xc(%ebp)

	is_correct = 1;
  801bcb:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	cprintf_colored(TEXT_cyan, "\n%~STEP C: checking reading & writing... [25%]\n");
  801bd2:	83 ec 08             	sub    $0x8,%esp
  801bd5:	68 00 5c 80 00       	push   $0x805c00
  801bda:	6a 03                	push   $0x3
  801bdc:	e8 eb 06 00 00       	call   8022cc <cprintf_colored>
  801be1:	83 c4 10             	add    $0x10,%esp
	{
		int i=0;
  801be4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
		for(;i<PAGE_SIZE/4;i++)
  801beb:	eb 2d                	jmp    801c1a <_main+0x52c>
		{
			x[i] = -1;
  801bed:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bf0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bf7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801bfa:	01 d0                	add    %edx,%eax
  801bfc:	c7 00 ff ff ff ff    	movl   $0xffffffff,(%eax)
			y[i] = -1;
  801c02:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c05:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c0c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801c0f:	01 d0                	add    %edx,%eax
  801c11:	c7 00 ff ff ff ff    	movl   $0xffffffff,(%eax)

	is_correct = 1;
	cprintf_colored(TEXT_cyan, "\n%~STEP C: checking reading & writing... [25%]\n");
	{
		int i=0;
		for(;i<PAGE_SIZE/4;i++)
  801c17:	ff 45 e0             	incl   -0x20(%ebp)
  801c1a:	81 7d e0 ff 03 00 00 	cmpl   $0x3ff,-0x20(%ebp)
  801c21:	7e ca                	jle    801bed <_main+0x4ff>
		{
			x[i] = -1;
			y[i] = -1;
		}

		i=0;
  801c23:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
		for(;i<2*PAGE_SIZE/4;i++)
  801c2a:	eb 18                	jmp    801c44 <_main+0x556>
		{
			z[i] = -1;
  801c2c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c2f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c36:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801c39:	01 d0                	add    %edx,%eax
  801c3b:	c7 00 ff ff ff ff    	movl   $0xffffffff,(%eax)
			x[i] = -1;
			y[i] = -1;
		}

		i=0;
		for(;i<2*PAGE_SIZE/4;i++)
  801c41:	ff 45 e0             	incl   -0x20(%ebp)
  801c44:	81 7d e0 ff 07 00 00 	cmpl   $0x7ff,-0x20(%ebp)
  801c4b:	7e df                	jle    801c2c <_main+0x53e>
		{
			z[i] = -1;
		}

		if( x[0] !=  -1)  					{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801c4d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c50:	8b 00                	mov    (%eax),%eax
  801c52:	83 f8 ff             	cmp    $0xffffffff,%eax
  801c55:	74 19                	je     801c70 <_main+0x582>
  801c57:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c5e:	83 ec 08             	sub    $0x8,%esp
  801c61:	68 30 5c 80 00       	push   $0x805c30
  801c66:	6a 0c                	push   $0xc
  801c68:	e8 5f 06 00 00       	call   8022cc <cprintf_colored>
  801c6d:	83 c4 10             	add    $0x10,%esp
		if( x[PAGE_SIZE/4 - 1] !=  -1)  	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801c70:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c73:	05 fc 0f 00 00       	add    $0xffc,%eax
  801c78:	8b 00                	mov    (%eax),%eax
  801c7a:	83 f8 ff             	cmp    $0xffffffff,%eax
  801c7d:	74 19                	je     801c98 <_main+0x5aa>
  801c7f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c86:	83 ec 08             	sub    $0x8,%esp
  801c89:	68 30 5c 80 00       	push   $0x805c30
  801c8e:	6a 0c                	push   $0xc
  801c90:	e8 37 06 00 00       	call   8022cc <cprintf_colored>
  801c95:	83 c4 10             	add    $0x10,%esp

		if( y[0] !=  -1)  					{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801c98:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801c9b:	8b 00                	mov    (%eax),%eax
  801c9d:	83 f8 ff             	cmp    $0xffffffff,%eax
  801ca0:	74 19                	je     801cbb <_main+0x5cd>
  801ca2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801ca9:	83 ec 08             	sub    $0x8,%esp
  801cac:	68 30 5c 80 00       	push   $0x805c30
  801cb1:	6a 0c                	push   $0xc
  801cb3:	e8 14 06 00 00       	call   8022cc <cprintf_colored>
  801cb8:	83 c4 10             	add    $0x10,%esp
		if( y[PAGE_SIZE/4 - 1] !=  -1)  	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801cbb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801cbe:	05 fc 0f 00 00       	add    $0xffc,%eax
  801cc3:	8b 00                	mov    (%eax),%eax
  801cc5:	83 f8 ff             	cmp    $0xffffffff,%eax
  801cc8:	74 19                	je     801ce3 <_main+0x5f5>
  801cca:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801cd1:	83 ec 08             	sub    $0x8,%esp
  801cd4:	68 30 5c 80 00       	push   $0x805c30
  801cd9:	6a 0c                	push   $0xc
  801cdb:	e8 ec 05 00 00       	call   8022cc <cprintf_colored>
  801ce0:	83 c4 10             	add    $0x10,%esp

		if( z[0] !=  -1)  					{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801ce3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801ce6:	8b 00                	mov    (%eax),%eax
  801ce8:	83 f8 ff             	cmp    $0xffffffff,%eax
  801ceb:	74 19                	je     801d06 <_main+0x618>
  801ced:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801cf4:	83 ec 08             	sub    $0x8,%esp
  801cf7:	68 30 5c 80 00       	push   $0x805c30
  801cfc:	6a 0c                	push   $0xc
  801cfe:	e8 c9 05 00 00       	call   8022cc <cprintf_colored>
  801d03:	83 c4 10             	add    $0x10,%esp
		if( z[2*PAGE_SIZE/4 - 1] !=  -1)  	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801d06:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801d09:	05 fc 1f 00 00       	add    $0x1ffc,%eax
  801d0e:	8b 00                	mov    (%eax),%eax
  801d10:	83 f8 ff             	cmp    $0xffffffff,%eax
  801d13:	74 19                	je     801d2e <_main+0x640>
  801d15:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801d1c:	83 ec 08             	sub    $0x8,%esp
  801d1f:	68 30 5c 80 00       	push   $0x805c30
  801d24:	6a 0c                	push   $0xc
  801d26:	e8 a1 05 00 00       	call   8022cc <cprintf_colored>
  801d2b:	83 c4 10             	add    $0x10,%esp
	}
	if (is_correct)
  801d2e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801d32:	74 04                	je     801d38 <_main+0x64a>
		eval += 25 ;
  801d34:	83 45 f4 19          	addl   $0x19,-0xc(%ebp)
	cprintf_colored(TEXT_light_green, "%~\n%~Test of Shared Variables [Create] [1] completed. Eval = %d%%\n\n", eval);
  801d38:	83 ec 04             	sub    $0x4,%esp
  801d3b:	ff 75 f4             	pushl  -0xc(%ebp)
  801d3e:	68 60 5c 80 00       	push   $0x805c60
  801d43:	6a 0a                	push   $0xa
  801d45:	e8 82 05 00 00       	call   8022cc <cprintf_colored>
  801d4a:	83 c4 10             	add    $0x10,%esp

	return;
  801d4d:	90                   	nop
}
  801d4e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801d51:	5b                   	pop    %ebx
  801d52:	5e                   	pop    %esi
  801d53:	5d                   	pop    %ebp
  801d54:	c3                   	ret    

00801d55 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801d55:	55                   	push   %ebp
  801d56:	89 e5                	mov    %esp,%ebp
  801d58:	57                   	push   %edi
  801d59:	56                   	push   %esi
  801d5a:	53                   	push   %ebx
  801d5b:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  801d61:	e8 62 23 00 00       	call   8040c8 <sys_getenvindex>
  801d66:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801d69:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d6c:	89 d0                	mov    %edx,%eax
  801d6e:	c1 e0 03             	shl    $0x3,%eax
  801d71:	01 d0                	add    %edx,%eax
  801d73:	c1 e0 05             	shl    $0x5,%eax
  801d76:	01 d0                	add    %edx,%eax
  801d78:	c1 e0 04             	shl    $0x4,%eax
  801d7b:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801d80:	a3 38 72 94 00       	mov    %eax,0x947238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801d85:	a1 38 72 94 00       	mov    0x947238,%eax
  801d8a:	8a 40 10             	mov    0x10(%eax),%al
  801d8d:	84 c0                	test   %al,%al
  801d8f:	74 0d                	je     801d9e <libmain+0x49>
		binaryname = myEnv->prog_name;
  801d91:	a1 38 72 94 00       	mov    0x947238,%eax
  801d96:	83 c0 10             	add    $0x10,%eax
  801d99:	a3 04 70 80 00       	mov    %eax,0x807004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801d9e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801da2:	7e 0a                	jle    801dae <libmain+0x59>
		binaryname = argv[0];
  801da4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801da7:	8b 00                	mov    (%eax),%eax
  801da9:	a3 04 70 80 00       	mov    %eax,0x807004

	// call user main routine
	_main(argc, argv);
  801dae:	83 ec 08             	sub    $0x8,%esp
  801db1:	ff 75 0c             	pushl  0xc(%ebp)
  801db4:	ff 75 08             	pushl  0x8(%ebp)
  801db7:	e8 32 f9 ff ff       	call   8016ee <_main>
  801dbc:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801dbf:	a1 00 70 80 00       	mov    0x807000,%eax
  801dc4:	85 c0                	test   %eax,%eax
  801dc6:	0f 84 d3 01 00 00    	je     801f9f <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801dcc:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801dd2:	bb 1f 5e 80 00       	mov    $0x805e1f,%ebx
  801dd7:	ba 0e 00 00 00       	mov    $0xe,%edx
  801ddc:	89 c7                	mov    %eax,%edi
  801dde:	89 de                	mov    %ebx,%esi
  801de0:	89 d1                	mov    %edx,%ecx
  801de2:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801de4:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801dea:	b9 56 00 00 00       	mov    $0x56,%ecx
  801def:	b0 00                	mov    $0x0,%al
  801df1:	89 d7                	mov    %edx,%edi
  801df3:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801df5:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801dfc:	8d 45 d8             	lea    -0x28(%ebp),%eax
  801dff:	83 ec 08             	sub    $0x8,%esp
  801e02:	50                   	push   %eax
  801e03:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801e09:	50                   	push   %eax
  801e0a:	e8 b9 24 00 00       	call   8042c8 <sys_utilities>
  801e0f:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801e12:	e8 39 20 00 00       	call   803e50 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801e17:	83 ec 0c             	sub    $0xc,%esp
  801e1a:	68 bc 5c 80 00       	push   $0x805cbc
  801e1f:	e8 7b 04 00 00       	call   80229f <cprintf>
  801e24:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801e27:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e2a:	85 c0                	test   %eax,%eax
  801e2c:	74 58                	je     801e86 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801e2e:	e8 b3 24 00 00       	call   8042e6 <sys_get_optimal_num_faults>
  801e33:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801e36:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801e3c:	bb 83 5e 80 00       	mov    $0x805e83,%ebx
  801e41:	ba 11 00 00 00       	mov    $0x11,%edx
  801e46:	89 c7                	mov    %eax,%edi
  801e48:	89 de                	mov    %ebx,%esi
  801e4a:	89 d1                	mov    %edx,%ecx
  801e4c:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801e4e:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801e51:	b9 53 00 00 00       	mov    $0x53,%ecx
  801e56:	b0 00                	mov    $0x0,%al
  801e58:	89 d7                	mov    %edx,%edi
  801e5a:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801e5c:	83 ec 08             	sub    $0x8,%esp
  801e5f:	ff 75 dc             	pushl  -0x24(%ebp)
  801e62:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801e68:	50                   	push   %eax
  801e69:	e8 5a 24 00 00       	call   8042c8 <sys_utilities>
  801e6e:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801e71:	83 ec 08             	sub    $0x8,%esp
  801e74:	ff 75 dc             	pushl  -0x24(%ebp)
  801e77:	68 e4 5c 80 00       	push   $0x805ce4
  801e7c:	e8 1e 04 00 00       	call   80229f <cprintf>
  801e81:	83 c4 10             	add    $0x10,%esp
  801e84:	eb 59                	jmp    801edf <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801e86:	a1 38 72 94 00       	mov    0x947238,%eax
  801e8b:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  801e91:	a1 38 72 94 00       	mov    0x947238,%eax
  801e96:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801e9c:	83 ec 04             	sub    $0x4,%esp
  801e9f:	52                   	push   %edx
  801ea0:	50                   	push   %eax
  801ea1:	68 08 5d 80 00       	push   $0x805d08
  801ea6:	e8 f4 03 00 00       	call   80229f <cprintf>
  801eab:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801eae:	a1 38 72 94 00       	mov    0x947238,%eax
  801eb3:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  801eb9:	a1 38 72 94 00       	mov    0x947238,%eax
  801ebe:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  801ec4:	a1 38 72 94 00       	mov    0x947238,%eax
  801ec9:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  801ecf:	51                   	push   %ecx
  801ed0:	52                   	push   %edx
  801ed1:	50                   	push   %eax
  801ed2:	68 34 5d 80 00       	push   $0x805d34
  801ed7:	e8 c3 03 00 00       	call   80229f <cprintf>
  801edc:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801edf:	a1 38 72 94 00       	mov    0x947238,%eax
  801ee4:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801eea:	83 ec 08             	sub    $0x8,%esp
  801eed:	50                   	push   %eax
  801eee:	68 91 5d 80 00       	push   $0x805d91
  801ef3:	e8 a7 03 00 00       	call   80229f <cprintf>
  801ef8:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801efb:	83 ec 0c             	sub    $0xc,%esp
  801efe:	68 aa 5d 80 00       	push   $0x805daa
  801f03:	e8 97 03 00 00       	call   80229f <cprintf>
  801f08:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801f0b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801f12:	eb 28                	jmp    801f3c <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801f14:	a1 38 72 94 00       	mov    0x947238,%eax
  801f19:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801f1c:	81 c2 74 04 00 00    	add    $0x474,%edx
  801f22:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801f25:	83 ec 04             	sub    $0x4,%esp
  801f28:	50                   	push   %eax
  801f29:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f2c:	68 c6 5d 80 00       	push   $0x805dc6
  801f31:	e8 69 03 00 00       	call   80229f <cprintf>
  801f36:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801f39:	ff 45 e4             	incl   -0x1c(%ebp)
  801f3c:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  801f40:	7e d2                	jle    801f14 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801f42:	83 ec 0c             	sub    $0xc,%esp
  801f45:	68 d5 5d 80 00       	push   $0x805dd5
  801f4a:	e8 50 03 00 00       	call   80229f <cprintf>
  801f4f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801f52:	a1 38 72 94 00       	mov    0x947238,%eax
  801f57:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801f5d:	83 ec 08             	sub    $0x8,%esp
  801f60:	50                   	push   %eax
  801f61:	68 dc 5d 80 00       	push   $0x805ddc
  801f66:	e8 34 03 00 00       	call   80229f <cprintf>
  801f6b:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801f6e:	a1 38 72 94 00       	mov    0x947238,%eax
  801f73:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  801f79:	83 ec 08             	sub    $0x8,%esp
  801f7c:	50                   	push   %eax
  801f7d:	68 fc 5d 80 00       	push   $0x805dfc
  801f82:	e8 18 03 00 00       	call   80229f <cprintf>
  801f87:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801f8a:	83 ec 0c             	sub    $0xc,%esp
  801f8d:	68 bc 5c 80 00       	push   $0x805cbc
  801f92:	e8 08 03 00 00       	call   80229f <cprintf>
  801f97:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801f9a:	e8 cb 1e 00 00       	call   803e6a <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801f9f:	e8 1f 00 00 00       	call   801fc3 <exit>
}
  801fa4:	90                   	nop
  801fa5:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801fa8:	5b                   	pop    %ebx
  801fa9:	5e                   	pop    %esi
  801faa:	5f                   	pop    %edi
  801fab:	5d                   	pop    %ebp
  801fac:	c3                   	ret    

00801fad <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801fad:	55                   	push   %ebp
  801fae:	89 e5                	mov    %esp,%ebp
  801fb0:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801fb3:	83 ec 0c             	sub    $0xc,%esp
  801fb6:	6a 00                	push   $0x0
  801fb8:	e8 d7 20 00 00       	call   804094 <sys_destroy_env>
  801fbd:	83 c4 10             	add    $0x10,%esp
}
  801fc0:	90                   	nop
  801fc1:	c9                   	leave  
  801fc2:	c3                   	ret    

00801fc3 <exit>:

void
exit(void)
{
  801fc3:	55                   	push   %ebp
  801fc4:	89 e5                	mov    %esp,%ebp
  801fc6:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801fc9:	e8 2c 21 00 00       	call   8040fa <sys_exit_env>
}
  801fce:	90                   	nop
  801fcf:	c9                   	leave  
  801fd0:	c3                   	ret    

00801fd1 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801fd1:	55                   	push   %ebp
  801fd2:	89 e5                	mov    %esp,%ebp
  801fd4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801fd7:	8d 45 10             	lea    0x10(%ebp),%eax
  801fda:	83 c0 04             	add    $0x4,%eax
  801fdd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801fe0:	a1 28 73 a4 00       	mov    0xa47328,%eax
  801fe5:	85 c0                	test   %eax,%eax
  801fe7:	74 16                	je     801fff <_panic+0x2e>
		cprintf("%s: ", argv0);
  801fe9:	a1 28 73 a4 00       	mov    0xa47328,%eax
  801fee:	83 ec 08             	sub    $0x8,%esp
  801ff1:	50                   	push   %eax
  801ff2:	68 e8 5e 80 00       	push   $0x805ee8
  801ff7:	e8 a3 02 00 00       	call   80229f <cprintf>
  801ffc:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801fff:	a1 04 70 80 00       	mov    0x807004,%eax
  802004:	83 ec 0c             	sub    $0xc,%esp
  802007:	ff 75 0c             	pushl  0xc(%ebp)
  80200a:	ff 75 08             	pushl  0x8(%ebp)
  80200d:	50                   	push   %eax
  80200e:	68 f0 5e 80 00       	push   $0x805ef0
  802013:	6a 74                	push   $0x74
  802015:	e8 b2 02 00 00       	call   8022cc <cprintf_colored>
  80201a:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80201d:	8b 45 10             	mov    0x10(%ebp),%eax
  802020:	83 ec 08             	sub    $0x8,%esp
  802023:	ff 75 f4             	pushl  -0xc(%ebp)
  802026:	50                   	push   %eax
  802027:	e8 04 02 00 00       	call   802230 <vcprintf>
  80202c:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80202f:	83 ec 08             	sub    $0x8,%esp
  802032:	6a 00                	push   $0x0
  802034:	68 18 5f 80 00       	push   $0x805f18
  802039:	e8 f2 01 00 00       	call   802230 <vcprintf>
  80203e:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802041:	e8 7d ff ff ff       	call   801fc3 <exit>

	// should not return here
	while (1) ;
  802046:	eb fe                	jmp    802046 <_panic+0x75>

00802048 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802048:	55                   	push   %ebp
  802049:	89 e5                	mov    %esp,%ebp
  80204b:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80204e:	a1 38 72 94 00       	mov    0x947238,%eax
  802053:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802059:	8b 45 0c             	mov    0xc(%ebp),%eax
  80205c:	39 c2                	cmp    %eax,%edx
  80205e:	74 14                	je     802074 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802060:	83 ec 04             	sub    $0x4,%esp
  802063:	68 1c 5f 80 00       	push   $0x805f1c
  802068:	6a 26                	push   $0x26
  80206a:	68 68 5f 80 00       	push   $0x805f68
  80206f:	e8 5d ff ff ff       	call   801fd1 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802074:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80207b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802082:	e9 c5 00 00 00       	jmp    80214c <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802087:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80208a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802091:	8b 45 08             	mov    0x8(%ebp),%eax
  802094:	01 d0                	add    %edx,%eax
  802096:	8b 00                	mov    (%eax),%eax
  802098:	85 c0                	test   %eax,%eax
  80209a:	75 08                	jne    8020a4 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80209c:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80209f:	e9 a5 00 00 00       	jmp    802149 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8020a4:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8020ab:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8020b2:	eb 69                	jmp    80211d <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8020b4:	a1 38 72 94 00       	mov    0x947238,%eax
  8020b9:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8020bf:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8020c2:	89 d0                	mov    %edx,%eax
  8020c4:	01 c0                	add    %eax,%eax
  8020c6:	01 d0                	add    %edx,%eax
  8020c8:	c1 e0 03             	shl    $0x3,%eax
  8020cb:	01 c8                	add    %ecx,%eax
  8020cd:	8a 40 04             	mov    0x4(%eax),%al
  8020d0:	84 c0                	test   %al,%al
  8020d2:	75 46                	jne    80211a <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8020d4:	a1 38 72 94 00       	mov    0x947238,%eax
  8020d9:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8020df:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8020e2:	89 d0                	mov    %edx,%eax
  8020e4:	01 c0                	add    %eax,%eax
  8020e6:	01 d0                	add    %edx,%eax
  8020e8:	c1 e0 03             	shl    $0x3,%eax
  8020eb:	01 c8                	add    %ecx,%eax
  8020ed:	8b 00                	mov    (%eax),%eax
  8020ef:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8020f2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020f5:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8020fa:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8020fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020ff:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802106:	8b 45 08             	mov    0x8(%ebp),%eax
  802109:	01 c8                	add    %ecx,%eax
  80210b:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80210d:	39 c2                	cmp    %eax,%edx
  80210f:	75 09                	jne    80211a <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802111:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802118:	eb 15                	jmp    80212f <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80211a:	ff 45 e8             	incl   -0x18(%ebp)
  80211d:	a1 38 72 94 00       	mov    0x947238,%eax
  802122:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802128:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80212b:	39 c2                	cmp    %eax,%edx
  80212d:	77 85                	ja     8020b4 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80212f:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802133:	75 14                	jne    802149 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802135:	83 ec 04             	sub    $0x4,%esp
  802138:	68 74 5f 80 00       	push   $0x805f74
  80213d:	6a 3a                	push   $0x3a
  80213f:	68 68 5f 80 00       	push   $0x805f68
  802144:	e8 88 fe ff ff       	call   801fd1 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802149:	ff 45 f0             	incl   -0x10(%ebp)
  80214c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80214f:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802152:	0f 8c 2f ff ff ff    	jl     802087 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802158:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80215f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802166:	eb 26                	jmp    80218e <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802168:	a1 38 72 94 00       	mov    0x947238,%eax
  80216d:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802173:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802176:	89 d0                	mov    %edx,%eax
  802178:	01 c0                	add    %eax,%eax
  80217a:	01 d0                	add    %edx,%eax
  80217c:	c1 e0 03             	shl    $0x3,%eax
  80217f:	01 c8                	add    %ecx,%eax
  802181:	8a 40 04             	mov    0x4(%eax),%al
  802184:	3c 01                	cmp    $0x1,%al
  802186:	75 03                	jne    80218b <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802188:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80218b:	ff 45 e0             	incl   -0x20(%ebp)
  80218e:	a1 38 72 94 00       	mov    0x947238,%eax
  802193:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802199:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80219c:	39 c2                	cmp    %eax,%edx
  80219e:	77 c8                	ja     802168 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8021a0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021a3:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8021a6:	74 14                	je     8021bc <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8021a8:	83 ec 04             	sub    $0x4,%esp
  8021ab:	68 c8 5f 80 00       	push   $0x805fc8
  8021b0:	6a 44                	push   $0x44
  8021b2:	68 68 5f 80 00       	push   $0x805f68
  8021b7:	e8 15 fe ff ff       	call   801fd1 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8021bc:	90                   	nop
  8021bd:	c9                   	leave  
  8021be:	c3                   	ret    

008021bf <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8021bf:	55                   	push   %ebp
  8021c0:	89 e5                	mov    %esp,%ebp
  8021c2:	53                   	push   %ebx
  8021c3:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8021c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021c9:	8b 00                	mov    (%eax),%eax
  8021cb:	8d 48 01             	lea    0x1(%eax),%ecx
  8021ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021d1:	89 0a                	mov    %ecx,(%edx)
  8021d3:	8b 55 08             	mov    0x8(%ebp),%edx
  8021d6:	88 d1                	mov    %dl,%cl
  8021d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021db:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8021df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021e2:	8b 00                	mov    (%eax),%eax
  8021e4:	3d ff 00 00 00       	cmp    $0xff,%eax
  8021e9:	75 30                	jne    80221b <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8021eb:	8b 15 2c 73 a4 00    	mov    0xa4732c,%edx
  8021f1:	a0 40 72 a4 00       	mov    0xa47240,%al
  8021f6:	0f b6 c0             	movzbl %al,%eax
  8021f9:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8021fc:	8b 09                	mov    (%ecx),%ecx
  8021fe:	89 cb                	mov    %ecx,%ebx
  802200:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  802203:	83 c1 08             	add    $0x8,%ecx
  802206:	52                   	push   %edx
  802207:	50                   	push   %eax
  802208:	53                   	push   %ebx
  802209:	51                   	push   %ecx
  80220a:	e8 fd 1b 00 00       	call   803e0c <sys_cputs>
  80220f:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  802212:	8b 45 0c             	mov    0xc(%ebp),%eax
  802215:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80221b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80221e:	8b 40 04             	mov    0x4(%eax),%eax
  802221:	8d 50 01             	lea    0x1(%eax),%edx
  802224:	8b 45 0c             	mov    0xc(%ebp),%eax
  802227:	89 50 04             	mov    %edx,0x4(%eax)
}
  80222a:	90                   	nop
  80222b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80222e:	c9                   	leave  
  80222f:	c3                   	ret    

00802230 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  802230:	55                   	push   %ebp
  802231:	89 e5                	mov    %esp,%ebp
  802233:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  802239:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  802240:	00 00 00 
	b.cnt = 0;
  802243:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80224a:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80224d:	ff 75 0c             	pushl  0xc(%ebp)
  802250:	ff 75 08             	pushl  0x8(%ebp)
  802253:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  802259:	50                   	push   %eax
  80225a:	68 bf 21 80 00       	push   $0x8021bf
  80225f:	e8 5a 02 00 00       	call   8024be <vprintfmt>
  802264:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  802267:	8b 15 2c 73 a4 00    	mov    0xa4732c,%edx
  80226d:	a0 40 72 a4 00       	mov    0xa47240,%al
  802272:	0f b6 c0             	movzbl %al,%eax
  802275:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80227b:	52                   	push   %edx
  80227c:	50                   	push   %eax
  80227d:	51                   	push   %ecx
  80227e:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  802284:	83 c0 08             	add    $0x8,%eax
  802287:	50                   	push   %eax
  802288:	e8 7f 1b 00 00       	call   803e0c <sys_cputs>
  80228d:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  802290:	c6 05 40 72 a4 00 00 	movb   $0x0,0xa47240
	return b.cnt;
  802297:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80229d:	c9                   	leave  
  80229e:	c3                   	ret    

0080229f <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80229f:	55                   	push   %ebp
  8022a0:	89 e5                	mov    %esp,%ebp
  8022a2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8022a5:	c6 05 40 72 a4 00 01 	movb   $0x1,0xa47240
	va_start(ap, fmt);
  8022ac:	8d 45 0c             	lea    0xc(%ebp),%eax
  8022af:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8022b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8022b5:	83 ec 08             	sub    $0x8,%esp
  8022b8:	ff 75 f4             	pushl  -0xc(%ebp)
  8022bb:	50                   	push   %eax
  8022bc:	e8 6f ff ff ff       	call   802230 <vcprintf>
  8022c1:	83 c4 10             	add    $0x10,%esp
  8022c4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8022c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8022ca:	c9                   	leave  
  8022cb:	c3                   	ret    

008022cc <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8022cc:	55                   	push   %ebp
  8022cd:	89 e5                	mov    %esp,%ebp
  8022cf:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8022d2:	c6 05 40 72 a4 00 01 	movb   $0x1,0xa47240
	curTextClr = (textClr << 8) ; //set text color by the given value
  8022d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8022dc:	c1 e0 08             	shl    $0x8,%eax
  8022df:	a3 2c 73 a4 00       	mov    %eax,0xa4732c
	va_start(ap, fmt);
  8022e4:	8d 45 0c             	lea    0xc(%ebp),%eax
  8022e7:	83 c0 04             	add    $0x4,%eax
  8022ea:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8022ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8022f0:	83 ec 08             	sub    $0x8,%esp
  8022f3:	ff 75 f4             	pushl  -0xc(%ebp)
  8022f6:	50                   	push   %eax
  8022f7:	e8 34 ff ff ff       	call   802230 <vcprintf>
  8022fc:	83 c4 10             	add    $0x10,%esp
  8022ff:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  802302:	c7 05 2c 73 a4 00 00 	movl   $0x700,0xa4732c
  802309:	07 00 00 

	return cnt;
  80230c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80230f:	c9                   	leave  
  802310:	c3                   	ret    

00802311 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  802311:	55                   	push   %ebp
  802312:	89 e5                	mov    %esp,%ebp
  802314:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  802317:	e8 34 1b 00 00       	call   803e50 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80231c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80231f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  802322:	8b 45 08             	mov    0x8(%ebp),%eax
  802325:	83 ec 08             	sub    $0x8,%esp
  802328:	ff 75 f4             	pushl  -0xc(%ebp)
  80232b:	50                   	push   %eax
  80232c:	e8 ff fe ff ff       	call   802230 <vcprintf>
  802331:	83 c4 10             	add    $0x10,%esp
  802334:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  802337:	e8 2e 1b 00 00       	call   803e6a <sys_unlock_cons>
	return cnt;
  80233c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80233f:	c9                   	leave  
  802340:	c3                   	ret    

00802341 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  802341:	55                   	push   %ebp
  802342:	89 e5                	mov    %esp,%ebp
  802344:	53                   	push   %ebx
  802345:	83 ec 14             	sub    $0x14,%esp
  802348:	8b 45 10             	mov    0x10(%ebp),%eax
  80234b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80234e:	8b 45 14             	mov    0x14(%ebp),%eax
  802351:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  802354:	8b 45 18             	mov    0x18(%ebp),%eax
  802357:	ba 00 00 00 00       	mov    $0x0,%edx
  80235c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80235f:	77 55                	ja     8023b6 <printnum+0x75>
  802361:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802364:	72 05                	jb     80236b <printnum+0x2a>
  802366:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802369:	77 4b                	ja     8023b6 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80236b:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80236e:	8d 58 ff             	lea    -0x1(%eax),%ebx
  802371:	8b 45 18             	mov    0x18(%ebp),%eax
  802374:	ba 00 00 00 00       	mov    $0x0,%edx
  802379:	52                   	push   %edx
  80237a:	50                   	push   %eax
  80237b:	ff 75 f4             	pushl  -0xc(%ebp)
  80237e:	ff 75 f0             	pushl  -0x10(%ebp)
  802381:	e8 2e 28 00 00       	call   804bb4 <__udivdi3>
  802386:	83 c4 10             	add    $0x10,%esp
  802389:	83 ec 04             	sub    $0x4,%esp
  80238c:	ff 75 20             	pushl  0x20(%ebp)
  80238f:	53                   	push   %ebx
  802390:	ff 75 18             	pushl  0x18(%ebp)
  802393:	52                   	push   %edx
  802394:	50                   	push   %eax
  802395:	ff 75 0c             	pushl  0xc(%ebp)
  802398:	ff 75 08             	pushl  0x8(%ebp)
  80239b:	e8 a1 ff ff ff       	call   802341 <printnum>
  8023a0:	83 c4 20             	add    $0x20,%esp
  8023a3:	eb 1a                	jmp    8023bf <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8023a5:	83 ec 08             	sub    $0x8,%esp
  8023a8:	ff 75 0c             	pushl  0xc(%ebp)
  8023ab:	ff 75 20             	pushl  0x20(%ebp)
  8023ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8023b1:	ff d0                	call   *%eax
  8023b3:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8023b6:	ff 4d 1c             	decl   0x1c(%ebp)
  8023b9:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8023bd:	7f e6                	jg     8023a5 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8023bf:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8023c2:	bb 00 00 00 00       	mov    $0x0,%ebx
  8023c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023ca:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8023cd:	53                   	push   %ebx
  8023ce:	51                   	push   %ecx
  8023cf:	52                   	push   %edx
  8023d0:	50                   	push   %eax
  8023d1:	e8 ee 28 00 00       	call   804cc4 <__umoddi3>
  8023d6:	83 c4 10             	add    $0x10,%esp
  8023d9:	05 34 62 80 00       	add    $0x806234,%eax
  8023de:	8a 00                	mov    (%eax),%al
  8023e0:	0f be c0             	movsbl %al,%eax
  8023e3:	83 ec 08             	sub    $0x8,%esp
  8023e6:	ff 75 0c             	pushl  0xc(%ebp)
  8023e9:	50                   	push   %eax
  8023ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ed:	ff d0                	call   *%eax
  8023ef:	83 c4 10             	add    $0x10,%esp
}
  8023f2:	90                   	nop
  8023f3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8023f6:	c9                   	leave  
  8023f7:	c3                   	ret    

008023f8 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8023f8:	55                   	push   %ebp
  8023f9:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8023fb:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8023ff:	7e 1c                	jle    80241d <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  802401:	8b 45 08             	mov    0x8(%ebp),%eax
  802404:	8b 00                	mov    (%eax),%eax
  802406:	8d 50 08             	lea    0x8(%eax),%edx
  802409:	8b 45 08             	mov    0x8(%ebp),%eax
  80240c:	89 10                	mov    %edx,(%eax)
  80240e:	8b 45 08             	mov    0x8(%ebp),%eax
  802411:	8b 00                	mov    (%eax),%eax
  802413:	83 e8 08             	sub    $0x8,%eax
  802416:	8b 50 04             	mov    0x4(%eax),%edx
  802419:	8b 00                	mov    (%eax),%eax
  80241b:	eb 40                	jmp    80245d <getuint+0x65>
	else if (lflag)
  80241d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802421:	74 1e                	je     802441 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802423:	8b 45 08             	mov    0x8(%ebp),%eax
  802426:	8b 00                	mov    (%eax),%eax
  802428:	8d 50 04             	lea    0x4(%eax),%edx
  80242b:	8b 45 08             	mov    0x8(%ebp),%eax
  80242e:	89 10                	mov    %edx,(%eax)
  802430:	8b 45 08             	mov    0x8(%ebp),%eax
  802433:	8b 00                	mov    (%eax),%eax
  802435:	83 e8 04             	sub    $0x4,%eax
  802438:	8b 00                	mov    (%eax),%eax
  80243a:	ba 00 00 00 00       	mov    $0x0,%edx
  80243f:	eb 1c                	jmp    80245d <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  802441:	8b 45 08             	mov    0x8(%ebp),%eax
  802444:	8b 00                	mov    (%eax),%eax
  802446:	8d 50 04             	lea    0x4(%eax),%edx
  802449:	8b 45 08             	mov    0x8(%ebp),%eax
  80244c:	89 10                	mov    %edx,(%eax)
  80244e:	8b 45 08             	mov    0x8(%ebp),%eax
  802451:	8b 00                	mov    (%eax),%eax
  802453:	83 e8 04             	sub    $0x4,%eax
  802456:	8b 00                	mov    (%eax),%eax
  802458:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80245d:	5d                   	pop    %ebp
  80245e:	c3                   	ret    

0080245f <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80245f:	55                   	push   %ebp
  802460:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802462:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802466:	7e 1c                	jle    802484 <getint+0x25>
		return va_arg(*ap, long long);
  802468:	8b 45 08             	mov    0x8(%ebp),%eax
  80246b:	8b 00                	mov    (%eax),%eax
  80246d:	8d 50 08             	lea    0x8(%eax),%edx
  802470:	8b 45 08             	mov    0x8(%ebp),%eax
  802473:	89 10                	mov    %edx,(%eax)
  802475:	8b 45 08             	mov    0x8(%ebp),%eax
  802478:	8b 00                	mov    (%eax),%eax
  80247a:	83 e8 08             	sub    $0x8,%eax
  80247d:	8b 50 04             	mov    0x4(%eax),%edx
  802480:	8b 00                	mov    (%eax),%eax
  802482:	eb 38                	jmp    8024bc <getint+0x5d>
	else if (lflag)
  802484:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802488:	74 1a                	je     8024a4 <getint+0x45>
		return va_arg(*ap, long);
  80248a:	8b 45 08             	mov    0x8(%ebp),%eax
  80248d:	8b 00                	mov    (%eax),%eax
  80248f:	8d 50 04             	lea    0x4(%eax),%edx
  802492:	8b 45 08             	mov    0x8(%ebp),%eax
  802495:	89 10                	mov    %edx,(%eax)
  802497:	8b 45 08             	mov    0x8(%ebp),%eax
  80249a:	8b 00                	mov    (%eax),%eax
  80249c:	83 e8 04             	sub    $0x4,%eax
  80249f:	8b 00                	mov    (%eax),%eax
  8024a1:	99                   	cltd   
  8024a2:	eb 18                	jmp    8024bc <getint+0x5d>
	else
		return va_arg(*ap, int);
  8024a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a7:	8b 00                	mov    (%eax),%eax
  8024a9:	8d 50 04             	lea    0x4(%eax),%edx
  8024ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8024af:	89 10                	mov    %edx,(%eax)
  8024b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8024b4:	8b 00                	mov    (%eax),%eax
  8024b6:	83 e8 04             	sub    $0x4,%eax
  8024b9:	8b 00                	mov    (%eax),%eax
  8024bb:	99                   	cltd   
}
  8024bc:	5d                   	pop    %ebp
  8024bd:	c3                   	ret    

008024be <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8024be:	55                   	push   %ebp
  8024bf:	89 e5                	mov    %esp,%ebp
  8024c1:	56                   	push   %esi
  8024c2:	53                   	push   %ebx
  8024c3:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8024c6:	eb 17                	jmp    8024df <vprintfmt+0x21>
			if (ch == '\0')
  8024c8:	85 db                	test   %ebx,%ebx
  8024ca:	0f 84 c1 03 00 00    	je     802891 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8024d0:	83 ec 08             	sub    $0x8,%esp
  8024d3:	ff 75 0c             	pushl  0xc(%ebp)
  8024d6:	53                   	push   %ebx
  8024d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8024da:	ff d0                	call   *%eax
  8024dc:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8024df:	8b 45 10             	mov    0x10(%ebp),%eax
  8024e2:	8d 50 01             	lea    0x1(%eax),%edx
  8024e5:	89 55 10             	mov    %edx,0x10(%ebp)
  8024e8:	8a 00                	mov    (%eax),%al
  8024ea:	0f b6 d8             	movzbl %al,%ebx
  8024ed:	83 fb 25             	cmp    $0x25,%ebx
  8024f0:	75 d6                	jne    8024c8 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8024f2:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8024f6:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8024fd:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802504:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80250b:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802512:	8b 45 10             	mov    0x10(%ebp),%eax
  802515:	8d 50 01             	lea    0x1(%eax),%edx
  802518:	89 55 10             	mov    %edx,0x10(%ebp)
  80251b:	8a 00                	mov    (%eax),%al
  80251d:	0f b6 d8             	movzbl %al,%ebx
  802520:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802523:	83 f8 5b             	cmp    $0x5b,%eax
  802526:	0f 87 3d 03 00 00    	ja     802869 <vprintfmt+0x3ab>
  80252c:	8b 04 85 58 62 80 00 	mov    0x806258(,%eax,4),%eax
  802533:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802535:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802539:	eb d7                	jmp    802512 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80253b:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80253f:	eb d1                	jmp    802512 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802541:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802548:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80254b:	89 d0                	mov    %edx,%eax
  80254d:	c1 e0 02             	shl    $0x2,%eax
  802550:	01 d0                	add    %edx,%eax
  802552:	01 c0                	add    %eax,%eax
  802554:	01 d8                	add    %ebx,%eax
  802556:	83 e8 30             	sub    $0x30,%eax
  802559:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80255c:	8b 45 10             	mov    0x10(%ebp),%eax
  80255f:	8a 00                	mov    (%eax),%al
  802561:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802564:	83 fb 2f             	cmp    $0x2f,%ebx
  802567:	7e 3e                	jle    8025a7 <vprintfmt+0xe9>
  802569:	83 fb 39             	cmp    $0x39,%ebx
  80256c:	7f 39                	jg     8025a7 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80256e:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  802571:	eb d5                	jmp    802548 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  802573:	8b 45 14             	mov    0x14(%ebp),%eax
  802576:	83 c0 04             	add    $0x4,%eax
  802579:	89 45 14             	mov    %eax,0x14(%ebp)
  80257c:	8b 45 14             	mov    0x14(%ebp),%eax
  80257f:	83 e8 04             	sub    $0x4,%eax
  802582:	8b 00                	mov    (%eax),%eax
  802584:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  802587:	eb 1f                	jmp    8025a8 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  802589:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80258d:	79 83                	jns    802512 <vprintfmt+0x54>
				width = 0;
  80258f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  802596:	e9 77 ff ff ff       	jmp    802512 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80259b:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8025a2:	e9 6b ff ff ff       	jmp    802512 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8025a7:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8025a8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025ac:	0f 89 60 ff ff ff    	jns    802512 <vprintfmt+0x54>
				width = precision, precision = -1;
  8025b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025b5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8025b8:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8025bf:	e9 4e ff ff ff       	jmp    802512 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8025c4:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8025c7:	e9 46 ff ff ff       	jmp    802512 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8025cc:	8b 45 14             	mov    0x14(%ebp),%eax
  8025cf:	83 c0 04             	add    $0x4,%eax
  8025d2:	89 45 14             	mov    %eax,0x14(%ebp)
  8025d5:	8b 45 14             	mov    0x14(%ebp),%eax
  8025d8:	83 e8 04             	sub    $0x4,%eax
  8025db:	8b 00                	mov    (%eax),%eax
  8025dd:	83 ec 08             	sub    $0x8,%esp
  8025e0:	ff 75 0c             	pushl  0xc(%ebp)
  8025e3:	50                   	push   %eax
  8025e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e7:	ff d0                	call   *%eax
  8025e9:	83 c4 10             	add    $0x10,%esp
			break;
  8025ec:	e9 9b 02 00 00       	jmp    80288c <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8025f1:	8b 45 14             	mov    0x14(%ebp),%eax
  8025f4:	83 c0 04             	add    $0x4,%eax
  8025f7:	89 45 14             	mov    %eax,0x14(%ebp)
  8025fa:	8b 45 14             	mov    0x14(%ebp),%eax
  8025fd:	83 e8 04             	sub    $0x4,%eax
  802600:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802602:	85 db                	test   %ebx,%ebx
  802604:	79 02                	jns    802608 <vprintfmt+0x14a>
				err = -err;
  802606:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802608:	83 fb 64             	cmp    $0x64,%ebx
  80260b:	7f 0b                	jg     802618 <vprintfmt+0x15a>
  80260d:	8b 34 9d a0 60 80 00 	mov    0x8060a0(,%ebx,4),%esi
  802614:	85 f6                	test   %esi,%esi
  802616:	75 19                	jne    802631 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802618:	53                   	push   %ebx
  802619:	68 45 62 80 00       	push   $0x806245
  80261e:	ff 75 0c             	pushl  0xc(%ebp)
  802621:	ff 75 08             	pushl  0x8(%ebp)
  802624:	e8 70 02 00 00       	call   802899 <printfmt>
  802629:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80262c:	e9 5b 02 00 00       	jmp    80288c <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802631:	56                   	push   %esi
  802632:	68 4e 62 80 00       	push   $0x80624e
  802637:	ff 75 0c             	pushl  0xc(%ebp)
  80263a:	ff 75 08             	pushl  0x8(%ebp)
  80263d:	e8 57 02 00 00       	call   802899 <printfmt>
  802642:	83 c4 10             	add    $0x10,%esp
			break;
  802645:	e9 42 02 00 00       	jmp    80288c <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80264a:	8b 45 14             	mov    0x14(%ebp),%eax
  80264d:	83 c0 04             	add    $0x4,%eax
  802650:	89 45 14             	mov    %eax,0x14(%ebp)
  802653:	8b 45 14             	mov    0x14(%ebp),%eax
  802656:	83 e8 04             	sub    $0x4,%eax
  802659:	8b 30                	mov    (%eax),%esi
  80265b:	85 f6                	test   %esi,%esi
  80265d:	75 05                	jne    802664 <vprintfmt+0x1a6>
				p = "(null)";
  80265f:	be 51 62 80 00       	mov    $0x806251,%esi
			if (width > 0 && padc != '-')
  802664:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802668:	7e 6d                	jle    8026d7 <vprintfmt+0x219>
  80266a:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80266e:	74 67                	je     8026d7 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  802670:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802673:	83 ec 08             	sub    $0x8,%esp
  802676:	50                   	push   %eax
  802677:	56                   	push   %esi
  802678:	e8 1e 03 00 00       	call   80299b <strnlen>
  80267d:	83 c4 10             	add    $0x10,%esp
  802680:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  802683:	eb 16                	jmp    80269b <vprintfmt+0x1dd>
					putch(padc, putdat);
  802685:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  802689:	83 ec 08             	sub    $0x8,%esp
  80268c:	ff 75 0c             	pushl  0xc(%ebp)
  80268f:	50                   	push   %eax
  802690:	8b 45 08             	mov    0x8(%ebp),%eax
  802693:	ff d0                	call   *%eax
  802695:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  802698:	ff 4d e4             	decl   -0x1c(%ebp)
  80269b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80269f:	7f e4                	jg     802685 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8026a1:	eb 34                	jmp    8026d7 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8026a3:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8026a7:	74 1c                	je     8026c5 <vprintfmt+0x207>
  8026a9:	83 fb 1f             	cmp    $0x1f,%ebx
  8026ac:	7e 05                	jle    8026b3 <vprintfmt+0x1f5>
  8026ae:	83 fb 7e             	cmp    $0x7e,%ebx
  8026b1:	7e 12                	jle    8026c5 <vprintfmt+0x207>
					putch('?', putdat);
  8026b3:	83 ec 08             	sub    $0x8,%esp
  8026b6:	ff 75 0c             	pushl  0xc(%ebp)
  8026b9:	6a 3f                	push   $0x3f
  8026bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8026be:	ff d0                	call   *%eax
  8026c0:	83 c4 10             	add    $0x10,%esp
  8026c3:	eb 0f                	jmp    8026d4 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8026c5:	83 ec 08             	sub    $0x8,%esp
  8026c8:	ff 75 0c             	pushl  0xc(%ebp)
  8026cb:	53                   	push   %ebx
  8026cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8026cf:	ff d0                	call   *%eax
  8026d1:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8026d4:	ff 4d e4             	decl   -0x1c(%ebp)
  8026d7:	89 f0                	mov    %esi,%eax
  8026d9:	8d 70 01             	lea    0x1(%eax),%esi
  8026dc:	8a 00                	mov    (%eax),%al
  8026de:	0f be d8             	movsbl %al,%ebx
  8026e1:	85 db                	test   %ebx,%ebx
  8026e3:	74 24                	je     802709 <vprintfmt+0x24b>
  8026e5:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8026e9:	78 b8                	js     8026a3 <vprintfmt+0x1e5>
  8026eb:	ff 4d e0             	decl   -0x20(%ebp)
  8026ee:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8026f2:	79 af                	jns    8026a3 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8026f4:	eb 13                	jmp    802709 <vprintfmt+0x24b>
				putch(' ', putdat);
  8026f6:	83 ec 08             	sub    $0x8,%esp
  8026f9:	ff 75 0c             	pushl  0xc(%ebp)
  8026fc:	6a 20                	push   $0x20
  8026fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802701:	ff d0                	call   *%eax
  802703:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802706:	ff 4d e4             	decl   -0x1c(%ebp)
  802709:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80270d:	7f e7                	jg     8026f6 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80270f:	e9 78 01 00 00       	jmp    80288c <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802714:	83 ec 08             	sub    $0x8,%esp
  802717:	ff 75 e8             	pushl  -0x18(%ebp)
  80271a:	8d 45 14             	lea    0x14(%ebp),%eax
  80271d:	50                   	push   %eax
  80271e:	e8 3c fd ff ff       	call   80245f <getint>
  802723:	83 c4 10             	add    $0x10,%esp
  802726:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802729:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80272c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80272f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802732:	85 d2                	test   %edx,%edx
  802734:	79 23                	jns    802759 <vprintfmt+0x29b>
				putch('-', putdat);
  802736:	83 ec 08             	sub    $0x8,%esp
  802739:	ff 75 0c             	pushl  0xc(%ebp)
  80273c:	6a 2d                	push   $0x2d
  80273e:	8b 45 08             	mov    0x8(%ebp),%eax
  802741:	ff d0                	call   *%eax
  802743:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802746:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802749:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80274c:	f7 d8                	neg    %eax
  80274e:	83 d2 00             	adc    $0x0,%edx
  802751:	f7 da                	neg    %edx
  802753:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802756:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  802759:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802760:	e9 bc 00 00 00       	jmp    802821 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802765:	83 ec 08             	sub    $0x8,%esp
  802768:	ff 75 e8             	pushl  -0x18(%ebp)
  80276b:	8d 45 14             	lea    0x14(%ebp),%eax
  80276e:	50                   	push   %eax
  80276f:	e8 84 fc ff ff       	call   8023f8 <getuint>
  802774:	83 c4 10             	add    $0x10,%esp
  802777:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80277a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80277d:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802784:	e9 98 00 00 00       	jmp    802821 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  802789:	83 ec 08             	sub    $0x8,%esp
  80278c:	ff 75 0c             	pushl  0xc(%ebp)
  80278f:	6a 58                	push   $0x58
  802791:	8b 45 08             	mov    0x8(%ebp),%eax
  802794:	ff d0                	call   *%eax
  802796:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802799:	83 ec 08             	sub    $0x8,%esp
  80279c:	ff 75 0c             	pushl  0xc(%ebp)
  80279f:	6a 58                	push   $0x58
  8027a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a4:	ff d0                	call   *%eax
  8027a6:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8027a9:	83 ec 08             	sub    $0x8,%esp
  8027ac:	ff 75 0c             	pushl  0xc(%ebp)
  8027af:	6a 58                	push   $0x58
  8027b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b4:	ff d0                	call   *%eax
  8027b6:	83 c4 10             	add    $0x10,%esp
			break;
  8027b9:	e9 ce 00 00 00       	jmp    80288c <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8027be:	83 ec 08             	sub    $0x8,%esp
  8027c1:	ff 75 0c             	pushl  0xc(%ebp)
  8027c4:	6a 30                	push   $0x30
  8027c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c9:	ff d0                	call   *%eax
  8027cb:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8027ce:	83 ec 08             	sub    $0x8,%esp
  8027d1:	ff 75 0c             	pushl  0xc(%ebp)
  8027d4:	6a 78                	push   $0x78
  8027d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027d9:	ff d0                	call   *%eax
  8027db:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8027de:	8b 45 14             	mov    0x14(%ebp),%eax
  8027e1:	83 c0 04             	add    $0x4,%eax
  8027e4:	89 45 14             	mov    %eax,0x14(%ebp)
  8027e7:	8b 45 14             	mov    0x14(%ebp),%eax
  8027ea:	83 e8 04             	sub    $0x4,%eax
  8027ed:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8027ef:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8027f2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8027f9:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802800:	eb 1f                	jmp    802821 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802802:	83 ec 08             	sub    $0x8,%esp
  802805:	ff 75 e8             	pushl  -0x18(%ebp)
  802808:	8d 45 14             	lea    0x14(%ebp),%eax
  80280b:	50                   	push   %eax
  80280c:	e8 e7 fb ff ff       	call   8023f8 <getuint>
  802811:	83 c4 10             	add    $0x10,%esp
  802814:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802817:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80281a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802821:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802825:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802828:	83 ec 04             	sub    $0x4,%esp
  80282b:	52                   	push   %edx
  80282c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80282f:	50                   	push   %eax
  802830:	ff 75 f4             	pushl  -0xc(%ebp)
  802833:	ff 75 f0             	pushl  -0x10(%ebp)
  802836:	ff 75 0c             	pushl  0xc(%ebp)
  802839:	ff 75 08             	pushl  0x8(%ebp)
  80283c:	e8 00 fb ff ff       	call   802341 <printnum>
  802841:	83 c4 20             	add    $0x20,%esp
			break;
  802844:	eb 46                	jmp    80288c <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802846:	83 ec 08             	sub    $0x8,%esp
  802849:	ff 75 0c             	pushl  0xc(%ebp)
  80284c:	53                   	push   %ebx
  80284d:	8b 45 08             	mov    0x8(%ebp),%eax
  802850:	ff d0                	call   *%eax
  802852:	83 c4 10             	add    $0x10,%esp
			break;
  802855:	eb 35                	jmp    80288c <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802857:	c6 05 40 72 a4 00 00 	movb   $0x0,0xa47240
			break;
  80285e:	eb 2c                	jmp    80288c <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802860:	c6 05 40 72 a4 00 01 	movb   $0x1,0xa47240
			break;
  802867:	eb 23                	jmp    80288c <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  802869:	83 ec 08             	sub    $0x8,%esp
  80286c:	ff 75 0c             	pushl  0xc(%ebp)
  80286f:	6a 25                	push   $0x25
  802871:	8b 45 08             	mov    0x8(%ebp),%eax
  802874:	ff d0                	call   *%eax
  802876:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  802879:	ff 4d 10             	decl   0x10(%ebp)
  80287c:	eb 03                	jmp    802881 <vprintfmt+0x3c3>
  80287e:	ff 4d 10             	decl   0x10(%ebp)
  802881:	8b 45 10             	mov    0x10(%ebp),%eax
  802884:	48                   	dec    %eax
  802885:	8a 00                	mov    (%eax),%al
  802887:	3c 25                	cmp    $0x25,%al
  802889:	75 f3                	jne    80287e <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80288b:	90                   	nop
		}
	}
  80288c:	e9 35 fc ff ff       	jmp    8024c6 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  802891:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  802892:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802895:	5b                   	pop    %ebx
  802896:	5e                   	pop    %esi
  802897:	5d                   	pop    %ebp
  802898:	c3                   	ret    

00802899 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  802899:	55                   	push   %ebp
  80289a:	89 e5                	mov    %esp,%ebp
  80289c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80289f:	8d 45 10             	lea    0x10(%ebp),%eax
  8028a2:	83 c0 04             	add    $0x4,%eax
  8028a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8028a8:	8b 45 10             	mov    0x10(%ebp),%eax
  8028ab:	ff 75 f4             	pushl  -0xc(%ebp)
  8028ae:	50                   	push   %eax
  8028af:	ff 75 0c             	pushl  0xc(%ebp)
  8028b2:	ff 75 08             	pushl  0x8(%ebp)
  8028b5:	e8 04 fc ff ff       	call   8024be <vprintfmt>
  8028ba:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8028bd:	90                   	nop
  8028be:	c9                   	leave  
  8028bf:	c3                   	ret    

008028c0 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8028c0:	55                   	push   %ebp
  8028c1:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8028c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028c6:	8b 40 08             	mov    0x8(%eax),%eax
  8028c9:	8d 50 01             	lea    0x1(%eax),%edx
  8028cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028cf:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8028d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028d5:	8b 10                	mov    (%eax),%edx
  8028d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028da:	8b 40 04             	mov    0x4(%eax),%eax
  8028dd:	39 c2                	cmp    %eax,%edx
  8028df:	73 12                	jae    8028f3 <sprintputch+0x33>
		*b->buf++ = ch;
  8028e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028e4:	8b 00                	mov    (%eax),%eax
  8028e6:	8d 48 01             	lea    0x1(%eax),%ecx
  8028e9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028ec:	89 0a                	mov    %ecx,(%edx)
  8028ee:	8b 55 08             	mov    0x8(%ebp),%edx
  8028f1:	88 10                	mov    %dl,(%eax)
}
  8028f3:	90                   	nop
  8028f4:	5d                   	pop    %ebp
  8028f5:	c3                   	ret    

008028f6 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8028f6:	55                   	push   %ebp
  8028f7:	89 e5                	mov    %esp,%ebp
  8028f9:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8028fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ff:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802902:	8b 45 0c             	mov    0xc(%ebp),%eax
  802905:	8d 50 ff             	lea    -0x1(%eax),%edx
  802908:	8b 45 08             	mov    0x8(%ebp),%eax
  80290b:	01 d0                	add    %edx,%eax
  80290d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802910:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802917:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80291b:	74 06                	je     802923 <vsnprintf+0x2d>
  80291d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802921:	7f 07                	jg     80292a <vsnprintf+0x34>
		return -E_INVAL;
  802923:	b8 03 00 00 00       	mov    $0x3,%eax
  802928:	eb 20                	jmp    80294a <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80292a:	ff 75 14             	pushl  0x14(%ebp)
  80292d:	ff 75 10             	pushl  0x10(%ebp)
  802930:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802933:	50                   	push   %eax
  802934:	68 c0 28 80 00       	push   $0x8028c0
  802939:	e8 80 fb ff ff       	call   8024be <vprintfmt>
  80293e:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802941:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802944:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802947:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80294a:	c9                   	leave  
  80294b:	c3                   	ret    

0080294c <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80294c:	55                   	push   %ebp
  80294d:	89 e5                	mov    %esp,%ebp
  80294f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802952:	8d 45 10             	lea    0x10(%ebp),%eax
  802955:	83 c0 04             	add    $0x4,%eax
  802958:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80295b:	8b 45 10             	mov    0x10(%ebp),%eax
  80295e:	ff 75 f4             	pushl  -0xc(%ebp)
  802961:	50                   	push   %eax
  802962:	ff 75 0c             	pushl  0xc(%ebp)
  802965:	ff 75 08             	pushl  0x8(%ebp)
  802968:	e8 89 ff ff ff       	call   8028f6 <vsnprintf>
  80296d:	83 c4 10             	add    $0x10,%esp
  802970:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802973:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802976:	c9                   	leave  
  802977:	c3                   	ret    

00802978 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  802978:	55                   	push   %ebp
  802979:	89 e5                	mov    %esp,%ebp
  80297b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80297e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802985:	eb 06                	jmp    80298d <strlen+0x15>
		n++;
  802987:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80298a:	ff 45 08             	incl   0x8(%ebp)
  80298d:	8b 45 08             	mov    0x8(%ebp),%eax
  802990:	8a 00                	mov    (%eax),%al
  802992:	84 c0                	test   %al,%al
  802994:	75 f1                	jne    802987 <strlen+0xf>
		n++;
	return n;
  802996:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802999:	c9                   	leave  
  80299a:	c3                   	ret    

0080299b <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80299b:	55                   	push   %ebp
  80299c:	89 e5                	mov    %esp,%ebp
  80299e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8029a1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8029a8:	eb 09                	jmp    8029b3 <strnlen+0x18>
		n++;
  8029aa:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8029ad:	ff 45 08             	incl   0x8(%ebp)
  8029b0:	ff 4d 0c             	decl   0xc(%ebp)
  8029b3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8029b7:	74 09                	je     8029c2 <strnlen+0x27>
  8029b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8029bc:	8a 00                	mov    (%eax),%al
  8029be:	84 c0                	test   %al,%al
  8029c0:	75 e8                	jne    8029aa <strnlen+0xf>
		n++;
	return n;
  8029c2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8029c5:	c9                   	leave  
  8029c6:	c3                   	ret    

008029c7 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8029c7:	55                   	push   %ebp
  8029c8:	89 e5                	mov    %esp,%ebp
  8029ca:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8029cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8029d0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8029d3:	90                   	nop
  8029d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8029d7:	8d 50 01             	lea    0x1(%eax),%edx
  8029da:	89 55 08             	mov    %edx,0x8(%ebp)
  8029dd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029e0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8029e3:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8029e6:	8a 12                	mov    (%edx),%dl
  8029e8:	88 10                	mov    %dl,(%eax)
  8029ea:	8a 00                	mov    (%eax),%al
  8029ec:	84 c0                	test   %al,%al
  8029ee:	75 e4                	jne    8029d4 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8029f0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8029f3:	c9                   	leave  
  8029f4:	c3                   	ret    

008029f5 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8029f5:	55                   	push   %ebp
  8029f6:	89 e5                	mov    %esp,%ebp
  8029f8:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8029fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8029fe:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802a01:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802a08:	eb 1f                	jmp    802a29 <strncpy+0x34>
		*dst++ = *src;
  802a0a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a0d:	8d 50 01             	lea    0x1(%eax),%edx
  802a10:	89 55 08             	mov    %edx,0x8(%ebp)
  802a13:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a16:	8a 12                	mov    (%edx),%dl
  802a18:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802a1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a1d:	8a 00                	mov    (%eax),%al
  802a1f:	84 c0                	test   %al,%al
  802a21:	74 03                	je     802a26 <strncpy+0x31>
			src++;
  802a23:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802a26:	ff 45 fc             	incl   -0x4(%ebp)
  802a29:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a2c:	3b 45 10             	cmp    0x10(%ebp),%eax
  802a2f:	72 d9                	jb     802a0a <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802a31:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802a34:	c9                   	leave  
  802a35:	c3                   	ret    

00802a36 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802a36:	55                   	push   %ebp
  802a37:	89 e5                	mov    %esp,%ebp
  802a39:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802a3c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a3f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802a42:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a46:	74 30                	je     802a78 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802a48:	eb 16                	jmp    802a60 <strlcpy+0x2a>
			*dst++ = *src++;
  802a4a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a4d:	8d 50 01             	lea    0x1(%eax),%edx
  802a50:	89 55 08             	mov    %edx,0x8(%ebp)
  802a53:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a56:	8d 4a 01             	lea    0x1(%edx),%ecx
  802a59:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802a5c:	8a 12                	mov    (%edx),%dl
  802a5e:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802a60:	ff 4d 10             	decl   0x10(%ebp)
  802a63:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a67:	74 09                	je     802a72 <strlcpy+0x3c>
  802a69:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a6c:	8a 00                	mov    (%eax),%al
  802a6e:	84 c0                	test   %al,%al
  802a70:	75 d8                	jne    802a4a <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802a72:	8b 45 08             	mov    0x8(%ebp),%eax
  802a75:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  802a78:	8b 55 08             	mov    0x8(%ebp),%edx
  802a7b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a7e:	29 c2                	sub    %eax,%edx
  802a80:	89 d0                	mov    %edx,%eax
}
  802a82:	c9                   	leave  
  802a83:	c3                   	ret    

00802a84 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802a84:	55                   	push   %ebp
  802a85:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802a87:	eb 06                	jmp    802a8f <strcmp+0xb>
		p++, q++;
  802a89:	ff 45 08             	incl   0x8(%ebp)
  802a8c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  802a8f:	8b 45 08             	mov    0x8(%ebp),%eax
  802a92:	8a 00                	mov    (%eax),%al
  802a94:	84 c0                	test   %al,%al
  802a96:	74 0e                	je     802aa6 <strcmp+0x22>
  802a98:	8b 45 08             	mov    0x8(%ebp),%eax
  802a9b:	8a 10                	mov    (%eax),%dl
  802a9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802aa0:	8a 00                	mov    (%eax),%al
  802aa2:	38 c2                	cmp    %al,%dl
  802aa4:	74 e3                	je     802a89 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  802aa6:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa9:	8a 00                	mov    (%eax),%al
  802aab:	0f b6 d0             	movzbl %al,%edx
  802aae:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ab1:	8a 00                	mov    (%eax),%al
  802ab3:	0f b6 c0             	movzbl %al,%eax
  802ab6:	29 c2                	sub    %eax,%edx
  802ab8:	89 d0                	mov    %edx,%eax
}
  802aba:	5d                   	pop    %ebp
  802abb:	c3                   	ret    

00802abc <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802abc:	55                   	push   %ebp
  802abd:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802abf:	eb 09                	jmp    802aca <strncmp+0xe>
		n--, p++, q++;
  802ac1:	ff 4d 10             	decl   0x10(%ebp)
  802ac4:	ff 45 08             	incl   0x8(%ebp)
  802ac7:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802aca:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802ace:	74 17                	je     802ae7 <strncmp+0x2b>
  802ad0:	8b 45 08             	mov    0x8(%ebp),%eax
  802ad3:	8a 00                	mov    (%eax),%al
  802ad5:	84 c0                	test   %al,%al
  802ad7:	74 0e                	je     802ae7 <strncmp+0x2b>
  802ad9:	8b 45 08             	mov    0x8(%ebp),%eax
  802adc:	8a 10                	mov    (%eax),%dl
  802ade:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ae1:	8a 00                	mov    (%eax),%al
  802ae3:	38 c2                	cmp    %al,%dl
  802ae5:	74 da                	je     802ac1 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802ae7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802aeb:	75 07                	jne    802af4 <strncmp+0x38>
		return 0;
  802aed:	b8 00 00 00 00       	mov    $0x0,%eax
  802af2:	eb 14                	jmp    802b08 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802af4:	8b 45 08             	mov    0x8(%ebp),%eax
  802af7:	8a 00                	mov    (%eax),%al
  802af9:	0f b6 d0             	movzbl %al,%edx
  802afc:	8b 45 0c             	mov    0xc(%ebp),%eax
  802aff:	8a 00                	mov    (%eax),%al
  802b01:	0f b6 c0             	movzbl %al,%eax
  802b04:	29 c2                	sub    %eax,%edx
  802b06:	89 d0                	mov    %edx,%eax
}
  802b08:	5d                   	pop    %ebp
  802b09:	c3                   	ret    

00802b0a <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802b0a:	55                   	push   %ebp
  802b0b:	89 e5                	mov    %esp,%ebp
  802b0d:	83 ec 04             	sub    $0x4,%esp
  802b10:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b13:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802b16:	eb 12                	jmp    802b2a <strchr+0x20>
		if (*s == c)
  802b18:	8b 45 08             	mov    0x8(%ebp),%eax
  802b1b:	8a 00                	mov    (%eax),%al
  802b1d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802b20:	75 05                	jne    802b27 <strchr+0x1d>
			return (char *) s;
  802b22:	8b 45 08             	mov    0x8(%ebp),%eax
  802b25:	eb 11                	jmp    802b38 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802b27:	ff 45 08             	incl   0x8(%ebp)
  802b2a:	8b 45 08             	mov    0x8(%ebp),%eax
  802b2d:	8a 00                	mov    (%eax),%al
  802b2f:	84 c0                	test   %al,%al
  802b31:	75 e5                	jne    802b18 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802b33:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802b38:	c9                   	leave  
  802b39:	c3                   	ret    

00802b3a <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802b3a:	55                   	push   %ebp
  802b3b:	89 e5                	mov    %esp,%ebp
  802b3d:	83 ec 04             	sub    $0x4,%esp
  802b40:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b43:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802b46:	eb 0d                	jmp    802b55 <strfind+0x1b>
		if (*s == c)
  802b48:	8b 45 08             	mov    0x8(%ebp),%eax
  802b4b:	8a 00                	mov    (%eax),%al
  802b4d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802b50:	74 0e                	je     802b60 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802b52:	ff 45 08             	incl   0x8(%ebp)
  802b55:	8b 45 08             	mov    0x8(%ebp),%eax
  802b58:	8a 00                	mov    (%eax),%al
  802b5a:	84 c0                	test   %al,%al
  802b5c:	75 ea                	jne    802b48 <strfind+0xe>
  802b5e:	eb 01                	jmp    802b61 <strfind+0x27>
		if (*s == c)
			break;
  802b60:	90                   	nop
	return (char *) s;
  802b61:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802b64:	c9                   	leave  
  802b65:	c3                   	ret    

00802b66 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802b66:	55                   	push   %ebp
  802b67:	89 e5                	mov    %esp,%ebp
  802b69:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802b6c:	8b 45 08             	mov    0x8(%ebp),%eax
  802b6f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802b72:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802b76:	76 63                	jbe    802bdb <memset+0x75>
		uint64 data_block = c;
  802b78:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b7b:	99                   	cltd   
  802b7c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802b7f:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802b82:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b85:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b88:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802b8c:	c1 e0 08             	shl    $0x8,%eax
  802b8f:	09 45 f0             	or     %eax,-0x10(%ebp)
  802b92:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  802b95:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b98:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b9b:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802b9f:	c1 e0 10             	shl    $0x10,%eax
  802ba2:	09 45 f0             	or     %eax,-0x10(%ebp)
  802ba5:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802ba8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bab:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802bae:	89 c2                	mov    %eax,%edx
  802bb0:	b8 00 00 00 00       	mov    $0x0,%eax
  802bb5:	09 45 f0             	or     %eax,-0x10(%ebp)
  802bb8:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802bbb:	eb 18                	jmp    802bd5 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802bbd:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802bc0:	8d 41 08             	lea    0x8(%ecx),%eax
  802bc3:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802bc6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bc9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802bcc:	89 01                	mov    %eax,(%ecx)
  802bce:	89 51 04             	mov    %edx,0x4(%ecx)
  802bd1:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802bd5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802bd9:	77 e2                	ja     802bbd <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802bdb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802bdf:	74 23                	je     802c04 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802be1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802be4:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802be7:	eb 0e                	jmp    802bf7 <memset+0x91>
			*p8++ = (uint8)c;
  802be9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bec:	8d 50 01             	lea    0x1(%eax),%edx
  802bef:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802bf2:	8b 55 0c             	mov    0xc(%ebp),%edx
  802bf5:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802bf7:	8b 45 10             	mov    0x10(%ebp),%eax
  802bfa:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bfd:	89 55 10             	mov    %edx,0x10(%ebp)
  802c00:	85 c0                	test   %eax,%eax
  802c02:	75 e5                	jne    802be9 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802c04:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802c07:	c9                   	leave  
  802c08:	c3                   	ret    

00802c09 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802c09:	55                   	push   %ebp
  802c0a:	89 e5                	mov    %esp,%ebp
  802c0c:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802c0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c12:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802c15:	8b 45 08             	mov    0x8(%ebp),%eax
  802c18:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802c1b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802c1f:	76 24                	jbe    802c45 <memcpy+0x3c>
		while(n >= 8){
  802c21:	eb 1c                	jmp    802c3f <memcpy+0x36>
			*d64 = *s64;
  802c23:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c26:	8b 50 04             	mov    0x4(%eax),%edx
  802c29:	8b 00                	mov    (%eax),%eax
  802c2b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802c2e:	89 01                	mov    %eax,(%ecx)
  802c30:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802c33:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802c37:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802c3b:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802c3f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802c43:	77 de                	ja     802c23 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802c45:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c49:	74 31                	je     802c7c <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802c4b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c4e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802c51:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c54:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802c57:	eb 16                	jmp    802c6f <memcpy+0x66>
			*d8++ = *s8++;
  802c59:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c5c:	8d 50 01             	lea    0x1(%eax),%edx
  802c5f:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802c62:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c65:	8d 4a 01             	lea    0x1(%edx),%ecx
  802c68:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802c6b:	8a 12                	mov    (%edx),%dl
  802c6d:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802c6f:	8b 45 10             	mov    0x10(%ebp),%eax
  802c72:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c75:	89 55 10             	mov    %edx,0x10(%ebp)
  802c78:	85 c0                	test   %eax,%eax
  802c7a:	75 dd                	jne    802c59 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802c7c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802c7f:	c9                   	leave  
  802c80:	c3                   	ret    

00802c81 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802c81:	55                   	push   %ebp
  802c82:	89 e5                	mov    %esp,%ebp
  802c84:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802c87:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c8a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802c8d:	8b 45 08             	mov    0x8(%ebp),%eax
  802c90:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802c93:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c96:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802c99:	73 50                	jae    802ceb <memmove+0x6a>
  802c9b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c9e:	8b 45 10             	mov    0x10(%ebp),%eax
  802ca1:	01 d0                	add    %edx,%eax
  802ca3:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802ca6:	76 43                	jbe    802ceb <memmove+0x6a>
		s += n;
  802ca8:	8b 45 10             	mov    0x10(%ebp),%eax
  802cab:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802cae:	8b 45 10             	mov    0x10(%ebp),%eax
  802cb1:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802cb4:	eb 10                	jmp    802cc6 <memmove+0x45>
			*--d = *--s;
  802cb6:	ff 4d f8             	decl   -0x8(%ebp)
  802cb9:	ff 4d fc             	decl   -0x4(%ebp)
  802cbc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802cbf:	8a 10                	mov    (%eax),%dl
  802cc1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cc4:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802cc6:	8b 45 10             	mov    0x10(%ebp),%eax
  802cc9:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ccc:	89 55 10             	mov    %edx,0x10(%ebp)
  802ccf:	85 c0                	test   %eax,%eax
  802cd1:	75 e3                	jne    802cb6 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802cd3:	eb 23                	jmp    802cf8 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802cd5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cd8:	8d 50 01             	lea    0x1(%eax),%edx
  802cdb:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802cde:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802ce1:	8d 4a 01             	lea    0x1(%edx),%ecx
  802ce4:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802ce7:	8a 12                	mov    (%edx),%dl
  802ce9:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802ceb:	8b 45 10             	mov    0x10(%ebp),%eax
  802cee:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cf1:	89 55 10             	mov    %edx,0x10(%ebp)
  802cf4:	85 c0                	test   %eax,%eax
  802cf6:	75 dd                	jne    802cd5 <memmove+0x54>
			*d++ = *s++;

	return dst;
  802cf8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802cfb:	c9                   	leave  
  802cfc:	c3                   	ret    

00802cfd <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802cfd:	55                   	push   %ebp
  802cfe:	89 e5                	mov    %esp,%ebp
  802d00:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802d03:	8b 45 08             	mov    0x8(%ebp),%eax
  802d06:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802d09:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d0c:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802d0f:	eb 2a                	jmp    802d3b <memcmp+0x3e>
		if (*s1 != *s2)
  802d11:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d14:	8a 10                	mov    (%eax),%dl
  802d16:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d19:	8a 00                	mov    (%eax),%al
  802d1b:	38 c2                	cmp    %al,%dl
  802d1d:	74 16                	je     802d35 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802d1f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d22:	8a 00                	mov    (%eax),%al
  802d24:	0f b6 d0             	movzbl %al,%edx
  802d27:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d2a:	8a 00                	mov    (%eax),%al
  802d2c:	0f b6 c0             	movzbl %al,%eax
  802d2f:	29 c2                	sub    %eax,%edx
  802d31:	89 d0                	mov    %edx,%eax
  802d33:	eb 18                	jmp    802d4d <memcmp+0x50>
		s1++, s2++;
  802d35:	ff 45 fc             	incl   -0x4(%ebp)
  802d38:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802d3b:	8b 45 10             	mov    0x10(%ebp),%eax
  802d3e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d41:	89 55 10             	mov    %edx,0x10(%ebp)
  802d44:	85 c0                	test   %eax,%eax
  802d46:	75 c9                	jne    802d11 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802d48:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802d4d:	c9                   	leave  
  802d4e:	c3                   	ret    

00802d4f <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802d4f:	55                   	push   %ebp
  802d50:	89 e5                	mov    %esp,%ebp
  802d52:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802d55:	8b 55 08             	mov    0x8(%ebp),%edx
  802d58:	8b 45 10             	mov    0x10(%ebp),%eax
  802d5b:	01 d0                	add    %edx,%eax
  802d5d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802d60:	eb 15                	jmp    802d77 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802d62:	8b 45 08             	mov    0x8(%ebp),%eax
  802d65:	8a 00                	mov    (%eax),%al
  802d67:	0f b6 d0             	movzbl %al,%edx
  802d6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d6d:	0f b6 c0             	movzbl %al,%eax
  802d70:	39 c2                	cmp    %eax,%edx
  802d72:	74 0d                	je     802d81 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802d74:	ff 45 08             	incl   0x8(%ebp)
  802d77:	8b 45 08             	mov    0x8(%ebp),%eax
  802d7a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802d7d:	72 e3                	jb     802d62 <memfind+0x13>
  802d7f:	eb 01                	jmp    802d82 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802d81:	90                   	nop
	return (void *) s;
  802d82:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802d85:	c9                   	leave  
  802d86:	c3                   	ret    

00802d87 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802d87:	55                   	push   %ebp
  802d88:	89 e5                	mov    %esp,%ebp
  802d8a:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802d8d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802d94:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802d9b:	eb 03                	jmp    802da0 <strtol+0x19>
		s++;
  802d9d:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802da0:	8b 45 08             	mov    0x8(%ebp),%eax
  802da3:	8a 00                	mov    (%eax),%al
  802da5:	3c 20                	cmp    $0x20,%al
  802da7:	74 f4                	je     802d9d <strtol+0x16>
  802da9:	8b 45 08             	mov    0x8(%ebp),%eax
  802dac:	8a 00                	mov    (%eax),%al
  802dae:	3c 09                	cmp    $0x9,%al
  802db0:	74 eb                	je     802d9d <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802db2:	8b 45 08             	mov    0x8(%ebp),%eax
  802db5:	8a 00                	mov    (%eax),%al
  802db7:	3c 2b                	cmp    $0x2b,%al
  802db9:	75 05                	jne    802dc0 <strtol+0x39>
		s++;
  802dbb:	ff 45 08             	incl   0x8(%ebp)
  802dbe:	eb 13                	jmp    802dd3 <strtol+0x4c>
	else if (*s == '-')
  802dc0:	8b 45 08             	mov    0x8(%ebp),%eax
  802dc3:	8a 00                	mov    (%eax),%al
  802dc5:	3c 2d                	cmp    $0x2d,%al
  802dc7:	75 0a                	jne    802dd3 <strtol+0x4c>
		s++, neg = 1;
  802dc9:	ff 45 08             	incl   0x8(%ebp)
  802dcc:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802dd3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802dd7:	74 06                	je     802ddf <strtol+0x58>
  802dd9:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802ddd:	75 20                	jne    802dff <strtol+0x78>
  802ddf:	8b 45 08             	mov    0x8(%ebp),%eax
  802de2:	8a 00                	mov    (%eax),%al
  802de4:	3c 30                	cmp    $0x30,%al
  802de6:	75 17                	jne    802dff <strtol+0x78>
  802de8:	8b 45 08             	mov    0x8(%ebp),%eax
  802deb:	40                   	inc    %eax
  802dec:	8a 00                	mov    (%eax),%al
  802dee:	3c 78                	cmp    $0x78,%al
  802df0:	75 0d                	jne    802dff <strtol+0x78>
		s += 2, base = 16;
  802df2:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802df6:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802dfd:	eb 28                	jmp    802e27 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802dff:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802e03:	75 15                	jne    802e1a <strtol+0x93>
  802e05:	8b 45 08             	mov    0x8(%ebp),%eax
  802e08:	8a 00                	mov    (%eax),%al
  802e0a:	3c 30                	cmp    $0x30,%al
  802e0c:	75 0c                	jne    802e1a <strtol+0x93>
		s++, base = 8;
  802e0e:	ff 45 08             	incl   0x8(%ebp)
  802e11:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802e18:	eb 0d                	jmp    802e27 <strtol+0xa0>
	else if (base == 0)
  802e1a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802e1e:	75 07                	jne    802e27 <strtol+0xa0>
		base = 10;
  802e20:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802e27:	8b 45 08             	mov    0x8(%ebp),%eax
  802e2a:	8a 00                	mov    (%eax),%al
  802e2c:	3c 2f                	cmp    $0x2f,%al
  802e2e:	7e 19                	jle    802e49 <strtol+0xc2>
  802e30:	8b 45 08             	mov    0x8(%ebp),%eax
  802e33:	8a 00                	mov    (%eax),%al
  802e35:	3c 39                	cmp    $0x39,%al
  802e37:	7f 10                	jg     802e49 <strtol+0xc2>
			dig = *s - '0';
  802e39:	8b 45 08             	mov    0x8(%ebp),%eax
  802e3c:	8a 00                	mov    (%eax),%al
  802e3e:	0f be c0             	movsbl %al,%eax
  802e41:	83 e8 30             	sub    $0x30,%eax
  802e44:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e47:	eb 42                	jmp    802e8b <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802e49:	8b 45 08             	mov    0x8(%ebp),%eax
  802e4c:	8a 00                	mov    (%eax),%al
  802e4e:	3c 60                	cmp    $0x60,%al
  802e50:	7e 19                	jle    802e6b <strtol+0xe4>
  802e52:	8b 45 08             	mov    0x8(%ebp),%eax
  802e55:	8a 00                	mov    (%eax),%al
  802e57:	3c 7a                	cmp    $0x7a,%al
  802e59:	7f 10                	jg     802e6b <strtol+0xe4>
			dig = *s - 'a' + 10;
  802e5b:	8b 45 08             	mov    0x8(%ebp),%eax
  802e5e:	8a 00                	mov    (%eax),%al
  802e60:	0f be c0             	movsbl %al,%eax
  802e63:	83 e8 57             	sub    $0x57,%eax
  802e66:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e69:	eb 20                	jmp    802e8b <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802e6b:	8b 45 08             	mov    0x8(%ebp),%eax
  802e6e:	8a 00                	mov    (%eax),%al
  802e70:	3c 40                	cmp    $0x40,%al
  802e72:	7e 39                	jle    802ead <strtol+0x126>
  802e74:	8b 45 08             	mov    0x8(%ebp),%eax
  802e77:	8a 00                	mov    (%eax),%al
  802e79:	3c 5a                	cmp    $0x5a,%al
  802e7b:	7f 30                	jg     802ead <strtol+0x126>
			dig = *s - 'A' + 10;
  802e7d:	8b 45 08             	mov    0x8(%ebp),%eax
  802e80:	8a 00                	mov    (%eax),%al
  802e82:	0f be c0             	movsbl %al,%eax
  802e85:	83 e8 37             	sub    $0x37,%eax
  802e88:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802e8b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e8e:	3b 45 10             	cmp    0x10(%ebp),%eax
  802e91:	7d 19                	jge    802eac <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802e93:	ff 45 08             	incl   0x8(%ebp)
  802e96:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802e99:	0f af 45 10          	imul   0x10(%ebp),%eax
  802e9d:	89 c2                	mov    %eax,%edx
  802e9f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ea2:	01 d0                	add    %edx,%eax
  802ea4:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802ea7:	e9 7b ff ff ff       	jmp    802e27 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802eac:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802ead:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802eb1:	74 08                	je     802ebb <strtol+0x134>
		*endptr = (char *) s;
  802eb3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eb6:	8b 55 08             	mov    0x8(%ebp),%edx
  802eb9:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802ebb:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802ebf:	74 07                	je     802ec8 <strtol+0x141>
  802ec1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ec4:	f7 d8                	neg    %eax
  802ec6:	eb 03                	jmp    802ecb <strtol+0x144>
  802ec8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802ecb:	c9                   	leave  
  802ecc:	c3                   	ret    

00802ecd <ltostr>:

void
ltostr(long value, char *str)
{
  802ecd:	55                   	push   %ebp
  802ece:	89 e5                	mov    %esp,%ebp
  802ed0:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802ed3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802eda:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802ee1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ee5:	79 13                	jns    802efa <ltostr+0x2d>
	{
		neg = 1;
  802ee7:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802eee:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ef1:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802ef4:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802ef7:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802efa:	8b 45 08             	mov    0x8(%ebp),%eax
  802efd:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802f02:	99                   	cltd   
  802f03:	f7 f9                	idiv   %ecx
  802f05:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802f08:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f0b:	8d 50 01             	lea    0x1(%eax),%edx
  802f0e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802f11:	89 c2                	mov    %eax,%edx
  802f13:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f16:	01 d0                	add    %edx,%eax
  802f18:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802f1b:	83 c2 30             	add    $0x30,%edx
  802f1e:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802f20:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802f23:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802f28:	f7 e9                	imul   %ecx
  802f2a:	c1 fa 02             	sar    $0x2,%edx
  802f2d:	89 c8                	mov    %ecx,%eax
  802f2f:	c1 f8 1f             	sar    $0x1f,%eax
  802f32:	29 c2                	sub    %eax,%edx
  802f34:	89 d0                	mov    %edx,%eax
  802f36:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802f39:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802f3d:	75 bb                	jne    802efa <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802f3f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802f46:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f49:	48                   	dec    %eax
  802f4a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802f4d:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802f51:	74 3d                	je     802f90 <ltostr+0xc3>
		start = 1 ;
  802f53:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802f5a:	eb 34                	jmp    802f90 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802f5c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f5f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f62:	01 d0                	add    %edx,%eax
  802f64:	8a 00                	mov    (%eax),%al
  802f66:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802f69:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f6c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f6f:	01 c2                	add    %eax,%edx
  802f71:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802f74:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f77:	01 c8                	add    %ecx,%eax
  802f79:	8a 00                	mov    (%eax),%al
  802f7b:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802f7d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802f80:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f83:	01 c2                	add    %eax,%edx
  802f85:	8a 45 eb             	mov    -0x15(%ebp),%al
  802f88:	88 02                	mov    %al,(%edx)
		start++ ;
  802f8a:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802f8d:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802f90:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f93:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802f96:	7c c4                	jl     802f5c <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802f98:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802f9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f9e:	01 d0                	add    %edx,%eax
  802fa0:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802fa3:	90                   	nop
  802fa4:	c9                   	leave  
  802fa5:	c3                   	ret    

00802fa6 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802fa6:	55                   	push   %ebp
  802fa7:	89 e5                	mov    %esp,%ebp
  802fa9:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802fac:	ff 75 08             	pushl  0x8(%ebp)
  802faf:	e8 c4 f9 ff ff       	call   802978 <strlen>
  802fb4:	83 c4 04             	add    $0x4,%esp
  802fb7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802fba:	ff 75 0c             	pushl  0xc(%ebp)
  802fbd:	e8 b6 f9 ff ff       	call   802978 <strlen>
  802fc2:	83 c4 04             	add    $0x4,%esp
  802fc5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802fc8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802fcf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802fd6:	eb 17                	jmp    802fef <strcconcat+0x49>
		final[s] = str1[s] ;
  802fd8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802fdb:	8b 45 10             	mov    0x10(%ebp),%eax
  802fde:	01 c2                	add    %eax,%edx
  802fe0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802fe3:	8b 45 08             	mov    0x8(%ebp),%eax
  802fe6:	01 c8                	add    %ecx,%eax
  802fe8:	8a 00                	mov    (%eax),%al
  802fea:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802fec:	ff 45 fc             	incl   -0x4(%ebp)
  802fef:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ff2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ff5:	7c e1                	jl     802fd8 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802ff7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802ffe:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  803005:	eb 1f                	jmp    803026 <strcconcat+0x80>
		final[s++] = str2[i] ;
  803007:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80300a:	8d 50 01             	lea    0x1(%eax),%edx
  80300d:	89 55 fc             	mov    %edx,-0x4(%ebp)
  803010:	89 c2                	mov    %eax,%edx
  803012:	8b 45 10             	mov    0x10(%ebp),%eax
  803015:	01 c2                	add    %eax,%edx
  803017:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80301a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80301d:	01 c8                	add    %ecx,%eax
  80301f:	8a 00                	mov    (%eax),%al
  803021:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  803023:	ff 45 f8             	incl   -0x8(%ebp)
  803026:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803029:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80302c:	7c d9                	jl     803007 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80302e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803031:	8b 45 10             	mov    0x10(%ebp),%eax
  803034:	01 d0                	add    %edx,%eax
  803036:	c6 00 00             	movb   $0x0,(%eax)
}
  803039:	90                   	nop
  80303a:	c9                   	leave  
  80303b:	c3                   	ret    

0080303c <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80303c:	55                   	push   %ebp
  80303d:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80303f:	8b 45 14             	mov    0x14(%ebp),%eax
  803042:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  803048:	8b 45 14             	mov    0x14(%ebp),%eax
  80304b:	8b 00                	mov    (%eax),%eax
  80304d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803054:	8b 45 10             	mov    0x10(%ebp),%eax
  803057:	01 d0                	add    %edx,%eax
  803059:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80305f:	eb 0c                	jmp    80306d <strsplit+0x31>
			*string++ = 0;
  803061:	8b 45 08             	mov    0x8(%ebp),%eax
  803064:	8d 50 01             	lea    0x1(%eax),%edx
  803067:	89 55 08             	mov    %edx,0x8(%ebp)
  80306a:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80306d:	8b 45 08             	mov    0x8(%ebp),%eax
  803070:	8a 00                	mov    (%eax),%al
  803072:	84 c0                	test   %al,%al
  803074:	74 18                	je     80308e <strsplit+0x52>
  803076:	8b 45 08             	mov    0x8(%ebp),%eax
  803079:	8a 00                	mov    (%eax),%al
  80307b:	0f be c0             	movsbl %al,%eax
  80307e:	50                   	push   %eax
  80307f:	ff 75 0c             	pushl  0xc(%ebp)
  803082:	e8 83 fa ff ff       	call   802b0a <strchr>
  803087:	83 c4 08             	add    $0x8,%esp
  80308a:	85 c0                	test   %eax,%eax
  80308c:	75 d3                	jne    803061 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80308e:	8b 45 08             	mov    0x8(%ebp),%eax
  803091:	8a 00                	mov    (%eax),%al
  803093:	84 c0                	test   %al,%al
  803095:	74 5a                	je     8030f1 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  803097:	8b 45 14             	mov    0x14(%ebp),%eax
  80309a:	8b 00                	mov    (%eax),%eax
  80309c:	83 f8 0f             	cmp    $0xf,%eax
  80309f:	75 07                	jne    8030a8 <strsplit+0x6c>
		{
			return 0;
  8030a1:	b8 00 00 00 00       	mov    $0x0,%eax
  8030a6:	eb 66                	jmp    80310e <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8030a8:	8b 45 14             	mov    0x14(%ebp),%eax
  8030ab:	8b 00                	mov    (%eax),%eax
  8030ad:	8d 48 01             	lea    0x1(%eax),%ecx
  8030b0:	8b 55 14             	mov    0x14(%ebp),%edx
  8030b3:	89 0a                	mov    %ecx,(%edx)
  8030b5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8030bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8030bf:	01 c2                	add    %eax,%edx
  8030c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8030c4:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8030c6:	eb 03                	jmp    8030cb <strsplit+0x8f>
			string++;
  8030c8:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8030cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8030ce:	8a 00                	mov    (%eax),%al
  8030d0:	84 c0                	test   %al,%al
  8030d2:	74 8b                	je     80305f <strsplit+0x23>
  8030d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8030d7:	8a 00                	mov    (%eax),%al
  8030d9:	0f be c0             	movsbl %al,%eax
  8030dc:	50                   	push   %eax
  8030dd:	ff 75 0c             	pushl  0xc(%ebp)
  8030e0:	e8 25 fa ff ff       	call   802b0a <strchr>
  8030e5:	83 c4 08             	add    $0x8,%esp
  8030e8:	85 c0                	test   %eax,%eax
  8030ea:	74 dc                	je     8030c8 <strsplit+0x8c>
			string++;
	}
  8030ec:	e9 6e ff ff ff       	jmp    80305f <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8030f1:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8030f2:	8b 45 14             	mov    0x14(%ebp),%eax
  8030f5:	8b 00                	mov    (%eax),%eax
  8030f7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8030fe:	8b 45 10             	mov    0x10(%ebp),%eax
  803101:	01 d0                	add    %edx,%eax
  803103:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  803109:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80310e:	c9                   	leave  
  80310f:	c3                   	ret    

00803110 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  803110:	55                   	push   %ebp
  803111:	89 e5                	mov    %esp,%ebp
  803113:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  803116:	8b 45 08             	mov    0x8(%ebp),%eax
  803119:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80311c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  803123:	eb 4a                	jmp    80316f <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  803125:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803128:	8b 45 08             	mov    0x8(%ebp),%eax
  80312b:	01 c2                	add    %eax,%edx
  80312d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803130:	8b 45 0c             	mov    0xc(%ebp),%eax
  803133:	01 c8                	add    %ecx,%eax
  803135:	8a 00                	mov    (%eax),%al
  803137:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  803139:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80313c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80313f:	01 d0                	add    %edx,%eax
  803141:	8a 00                	mov    (%eax),%al
  803143:	3c 40                	cmp    $0x40,%al
  803145:	7e 25                	jle    80316c <str2lower+0x5c>
  803147:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80314a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80314d:	01 d0                	add    %edx,%eax
  80314f:	8a 00                	mov    (%eax),%al
  803151:	3c 5a                	cmp    $0x5a,%al
  803153:	7f 17                	jg     80316c <str2lower+0x5c>
		{
			dst[i] += 32 ;
  803155:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803158:	8b 45 08             	mov    0x8(%ebp),%eax
  80315b:	01 d0                	add    %edx,%eax
  80315d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803160:	8b 55 08             	mov    0x8(%ebp),%edx
  803163:	01 ca                	add    %ecx,%edx
  803165:	8a 12                	mov    (%edx),%dl
  803167:	83 c2 20             	add    $0x20,%edx
  80316a:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80316c:	ff 45 fc             	incl   -0x4(%ebp)
  80316f:	ff 75 0c             	pushl  0xc(%ebp)
  803172:	e8 01 f8 ff ff       	call   802978 <strlen>
  803177:	83 c4 04             	add    $0x4,%esp
  80317a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80317d:	7f a6                	jg     803125 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80317f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  803182:	c9                   	leave  
  803183:	c3                   	ret    

00803184 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  803184:	55                   	push   %ebp
  803185:	89 e5                	mov    %esp,%ebp
  803187:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  80318a:	a1 08 70 80 00       	mov    0x807008,%eax
  80318f:	85 c0                	test   %eax,%eax
  803191:	74 2d                	je     8031c0 <uheap_init+0x3c>
	{
		buddy_init();
  803193:	e8 bc 11 00 00       	call   804354 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  803198:	e8 66 10 00 00       	call   804203 <sys_get_uheap_strategy>
  80319d:	a3 4c 72 a4 00       	mov    %eax,0xa4724c
		uheapPageAllocStart = USER_HEAP_START;
  8031a2:	c7 05 20 73 a4 00 00 	movl   $0x80000000,0xa47320
  8031a9:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8031ac:	c7 05 54 72 a4 00 00 	movl   $0x80000000,0xa47254
  8031b3:	00 00 80 
		__firstTimeFlag = 0;
  8031b6:	c7 05 08 70 80 00 00 	movl   $0x0,0x807008
  8031bd:	00 00 00 
	}
}
  8031c0:	90                   	nop
  8031c1:	c9                   	leave  
  8031c2:	c3                   	ret    

008031c3 <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  8031c3:	55                   	push   %ebp
  8031c4:	89 e5                	mov    %esp,%ebp
  8031c6:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  8031c9:	83 ec 0c             	sub    $0xc,%esp
  8031cc:	68 00 10 00 00       	push   $0x1000
  8031d1:	e8 67 00 00 00       	call   80323d <malloc>
  8031d6:	83 c4 10             	add    $0x10,%esp
  8031d9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  8031dc:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8031e0:	75 07                	jne    8031e9 <create_buddy_space+0x26>
  8031e2:	b8 00 00 00 00       	mov    $0x0,%eax
  8031e7:	eb 1f                	jmp    803208 <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  8031e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031ec:	05 00 00 00 80       	add    $0x80000000,%eax
  8031f1:	c1 e8 0c             	shr    $0xc,%eax
  8031f4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  8031f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031fa:	c7 04 85 40 72 9c 00 	movl   $0x3,0x9c7240(,%eax,4)
  803201:	03 00 00 00 
	return va;
  803205:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803208:	c9                   	leave  
  803209:	c3                   	ret    

0080320a <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  80320a:	55                   	push   %ebp
  80320b:	89 e5                	mov    %esp,%ebp
  80320d:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  803210:	8b 45 08             	mov    0x8(%ebp),%eax
  803213:	05 00 00 00 80       	add    $0x80000000,%eax
  803218:	c1 e8 0c             	shr    $0xc,%eax
  80321b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  80321e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803221:	c7 04 85 40 72 9c 00 	movl   $0x1,0x9c7240(,%eax,4)
  803228:	01 00 00 00 
	free(va);
  80322c:	83 ec 0c             	sub    $0xc,%esp
  80322f:	ff 75 08             	pushl  0x8(%ebp)
  803232:	e8 c2 01 00 00       	call   8033f9 <free>
  803237:	83 c4 10             	add    $0x10,%esp

}
  80323a:	90                   	nop
  80323b:	c9                   	leave  
  80323c:	c3                   	ret    

0080323d <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  80323d:	55                   	push   %ebp
  80323e:	89 e5                	mov    %esp,%ebp
  803240:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803243:	e8 3c ff ff ff       	call   803184 <uheap_init>
	if (size == 0) return NULL ;
  803248:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80324c:	75 0a                	jne    803258 <malloc+0x1b>
  80324e:	b8 00 00 00 00       	mov    $0x0,%eax
  803253:	e9 9f 01 00 00       	jmp    8033f7 <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  803258:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  80325f:	77 13                	ja     803274 <malloc+0x37>
  803261:	83 ec 0c             	sub    $0xc,%esp
  803264:	ff 75 08             	pushl  0x8(%ebp)
  803267:	e8 a3 11 00 00       	call   80440f <alloc_block>
  80326c:	83 c4 10             	add    $0x10,%esp
  80326f:	e9 83 01 00 00       	jmp    8033f7 <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  803274:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  80327b:	8b 55 08             	mov    0x8(%ebp),%edx
  80327e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803281:	01 d0                	add    %edx,%eax
  803283:	48                   	dec    %eax
  803284:	89 45 e0             	mov    %eax,-0x20(%ebp)
  803287:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80328a:	ba 00 00 00 00       	mov    $0x0,%edx
  80328f:	f7 75 e4             	divl   -0x1c(%ebp)
  803292:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803295:	29 d0                	sub    %edx,%eax
  803297:	c1 e8 0c             	shr    $0xc,%eax
  80329a:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  80329d:	a1 54 72 a4 00       	mov    0xa47254,%eax
  8032a2:	05 00 00 00 80       	add    $0x80000000,%eax
  8032a7:	c1 e8 0c             	shr    $0xc,%eax
  8032aa:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  8032ad:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  8032b4:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  8032bb:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  8032c2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  8032c9:	eb 64                	jmp    80332f <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  8032cb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032ce:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  8032d5:	83 f8 02             	cmp    $0x2,%eax
  8032d8:	75 48                	jne    803322 <malloc+0xe5>
			if (areaSize[i] ==needed) {
  8032da:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032dd:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8032e4:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8032e7:	75 08                	jne    8032f1 <malloc+0xb4>
				start=i;
  8032e9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032ec:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  8032ef:	eb 46                	jmp    803337 <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  8032f1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032f4:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8032fb:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8032fe:	76 22                	jbe    803322 <malloc+0xe5>
  803300:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803303:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  80330a:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80330d:	76 13                	jbe    803322 <malloc+0xe5>
				worstIndex = i;
  80330f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803312:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  803315:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803318:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  80331f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  803322:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803325:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  80332c:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  80332f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803332:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  803335:	72 94                	jb     8032cb <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  803337:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80333b:	75 36                	jne    803373 <malloc+0x136>
  80333d:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  803341:	74 30                	je     803373 <malloc+0x136>
		start = worstIndex;
  803343:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803346:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  803349:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80334c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80334f:	01 c2                	add    %eax,%edx
  803351:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803354:	2b 45 dc             	sub    -0x24(%ebp),%eax
  803357:	89 04 95 40 72 94 00 	mov    %eax,0x947240(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  80335e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803361:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803364:	01 d0                	add    %edx,%eax
  803366:	c7 04 85 40 72 9c 00 	movl   $0x2,0x9c7240(,%eax,4)
  80336d:	02 00 00 00 
  803371:	eb 43                	jmp    8033b6 <malloc+0x179>

	else if (start ==NO_AREA){
  803373:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803377:	75 3d                	jne    8033b6 <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  803379:	a1 54 72 a4 00       	mov    0xa47254,%eax
  80337e:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  803383:	29 c2                	sub    %eax,%edx
  803385:	89 d0                	mov    %edx,%eax
  803387:	c1 e8 0c             	shr    $0xc,%eax
  80338a:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  80338d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803390:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  803393:	76 07                	jbe    80339c <malloc+0x15f>
  803395:	b8 00 00 00 00       	mov    $0x0,%eax
  80339a:	eb 5b                	jmp    8033f7 <malloc+0x1ba>

		start=usedPages;
  80339c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80339f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  8033a2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8033a5:	c1 e0 0c             	shl    $0xc,%eax
  8033a8:	89 c2                	mov    %eax,%edx
  8033aa:	a1 54 72 a4 00       	mov    0xa47254,%eax
  8033af:	01 d0                	add    %edx,%eax
  8033b1:	a3 54 72 a4 00       	mov    %eax,0xa47254

	areaSize[start]= needed;
  8033b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033b9:	8b 55 dc             	mov    -0x24(%ebp),%edx
  8033bc:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
	areaState[start]= AREA_USED;
  8033c3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033c6:	c7 04 85 40 72 9c 00 	movl   $0x1,0x9c7240(,%eax,4)
  8033cd:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  8033d1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033d4:	05 00 00 08 00       	add    $0x80000,%eax
  8033d9:	c1 e0 0c             	shl    $0xc,%eax
  8033dc:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  8033df:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8033e2:	c1 e0 0c             	shl    $0xc,%eax
  8033e5:	83 ec 08             	sub    $0x8,%esp
  8033e8:	50                   	push   %eax
  8033e9:	ff 75 d0             	pushl  -0x30(%ebp)
  8033ec:	e8 47 0f 00 00       	call   804338 <sys_allocate_user_mem>
  8033f1:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  8033f4:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  8033f7:	c9                   	leave  
  8033f8:	c3                   	ret    

008033f9 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  8033f9:	55                   	push   %ebp
  8033fa:	89 e5                	mov    %esp,%ebp
  8033fc:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  8033ff:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803403:	0f 84 ea 01 00 00    	je     8035f3 <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  803409:	8b 45 08             	mov    0x8(%ebp),%eax
  80340c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  80340f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803412:	85 c0                	test   %eax,%eax
  803414:	79 0a                	jns    803420 <free+0x27>
  803416:	a1 54 72 a4 00       	mov    0xa47254,%eax
  80341b:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  80341e:	72 17                	jb     803437 <free+0x3e>
  803420:	83 ec 04             	sub    $0x4,%esp
  803423:	68 c8 63 80 00       	push   $0x8063c8
  803428:	68 86 00 00 00       	push   $0x86
  80342d:	68 df 63 80 00       	push   $0x8063df
  803432:	e8 9a eb ff ff       	call   801fd1 <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  803437:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80343a:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80343d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803440:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803445:	05 00 00 00 80       	add    $0x80000000,%eax
  80344a:	c1 e8 0c             	shr    $0xc,%eax
  80344d:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  803450:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803453:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  80345a:	83 f8 03             	cmp    $0x3,%eax
  80345d:	75 13                	jne    803472 <free+0x79>
		free_block(virtual_address);
  80345f:	83 ec 0c             	sub    $0xc,%esp
  803462:	ff 75 08             	pushl  0x8(%ebp)
  803465:	e8 0b 13 00 00       	call   804775 <free_block>
  80346a:	83 c4 10             	add    $0x10,%esp
		return;}
  80346d:	e9 82 01 00 00       	jmp    8035f4 <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  803472:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803475:	25 ff 0f 00 00       	and    $0xfff,%eax
  80347a:	85 c0                	test   %eax,%eax
  80347c:	75 0f                	jne    80348d <free+0x94>
  80347e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803481:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803488:	83 f8 01             	cmp    $0x1,%eax
  80348b:	74 17                	je     8034a4 <free+0xab>
  80348d:	83 ec 04             	sub    $0x4,%esp
  803490:	68 c8 63 80 00       	push   $0x8063c8
  803495:	68 8e 00 00 00       	push   $0x8e
  80349a:	68 df 63 80 00       	push   $0x8063df
  80349f:	e8 2d eb ff ff       	call   801fd1 <_panic>

	uint32 n =areaSize[index];
  8034a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034a7:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8034ae:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  8034b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034b4:	c1 e0 0c             	shl    $0xc,%eax
  8034b7:	83 ec 08             	sub    $0x8,%esp
  8034ba:	50                   	push   %eax
  8034bb:	ff 75 e4             	pushl  -0x1c(%ebp)
  8034be:	e8 59 0e 00 00       	call   80431c <sys_free_user_mem>
  8034c3:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  8034c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034c9:	c7 04 85 40 72 9c 00 	movl   $0x2,0x9c7240(,%eax,4)
  8034d0:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  8034d4:	a1 54 72 a4 00       	mov    0xa47254,%eax
  8034d9:	05 00 00 00 80       	add    $0x80000000,%eax
  8034de:	c1 e8 0c             	shr    $0xc,%eax
  8034e1:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  8034e4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8034e7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034ea:	01 d0                	add    %edx,%eax
  8034ec:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  8034ef:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8034f2:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8034f5:	73 45                	jae    80353c <free+0x143>
  8034f7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8034fa:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803501:	83 f8 02             	cmp    $0x2,%eax
  803504:	75 36                	jne    80353c <free+0x143>
		n +=areaSize[next];
  803506:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803509:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803510:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  803513:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803516:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  80351d:	00 00 00 00 
		areaState[next] =AREA_NONE;
  803521:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803524:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  80352b:	00 00 00 00 
		areaSize[index] =n;}
  80352f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803532:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803535:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)

	uint32 prev =NO_AREA;
  80353c:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  803543:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  80354a:	eb 13                	jmp    80355f <free+0x166>
		prev =i;
  80354c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80354f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  803552:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803555:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  80355c:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  80355f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803562:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803565:	72 e5                	jb     80354c <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  803567:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  80356b:	74 4b                	je     8035b8 <free+0x1bf>
  80356d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803570:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803577:	83 f8 02             	cmp    $0x2,%eax
  80357a:	75 3c                	jne    8035b8 <free+0x1bf>
		n +=areaSize[prev];
  80357c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80357f:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803586:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  803589:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80358c:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  803593:	00 00 00 00 
		areaState[index] =AREA_NONE;
  803597:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80359a:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  8035a1:	00 00 00 00 
		areaSize[prev] =n;
  8035a5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8035a8:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8035ab:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
		index = prev;}
  8035b2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8035b5:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  8035b8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8035bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8035be:	01 d0                	add    %edx,%eax
  8035c0:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8035c3:	75 2f                	jne    8035f4 <free+0x1fb>
		areaSize[index] =0;
  8035c5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035c8:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  8035cf:	00 00 00 00 
		areaState[index] =AREA_NONE;
  8035d3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035d6:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  8035dd:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  8035e1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035e4:	05 00 00 08 00       	add    $0x80000,%eax
  8035e9:	c1 e0 0c             	shl    $0xc,%eax
  8035ec:	a3 54 72 a4 00       	mov    %eax,0xa47254
  8035f1:	eb 01                	jmp    8035f4 <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  8035f3:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  8035f4:	c9                   	leave  
  8035f5:	c3                   	ret    

008035f6 <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  8035f6:	55                   	push   %ebp
  8035f7:	89 e5                	mov    %esp,%ebp
  8035f9:	83 ec 58             	sub    $0x58,%esp
  8035fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8035ff:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803602:	e8 7d fb ff ff       	call   803184 <uheap_init>
	if (size == 0) return NULL ;
  803607:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80360b:	75 0a                	jne    803617 <smalloc+0x21>
  80360d:	b8 00 00 00 00       	mov    $0x0,%eax
  803612:	e9 e4 02 00 00       	jmp    8038fb <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  803617:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80361b:	75 0a                	jne    803627 <smalloc+0x31>
  80361d:	b8 00 00 00 00       	mov    $0x0,%eax
  803622:	e9 d4 02 00 00       	jmp    8038fb <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  803627:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  80362e:	8b 55 0c             	mov    0xc(%ebp),%edx
  803631:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803634:	01 d0                	add    %edx,%eax
  803636:	48                   	dec    %eax
  803637:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  80363a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80363d:	ba 00 00 00 00       	mov    $0x0,%edx
  803642:	f7 75 d8             	divl   -0x28(%ebp)
  803645:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803648:	29 d0                	sub    %edx,%eax
  80364a:	c1 e8 0c             	shr    $0xc,%eax
  80364d:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  803650:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803655:	05 00 00 00 80       	add    $0x80000000,%eax
  80365a:	c1 e8 0c             	shr    $0xc,%eax
  80365d:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  803660:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  803667:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  80366e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  803675:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  80367c:	eb 64                	jmp    8036e2 <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  80367e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803681:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803688:	83 f8 02             	cmp    $0x2,%eax
  80368b:	75 48                	jne    8036d5 <smalloc+0xdf>
		if (areaSize[i] == need){
  80368d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803690:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803697:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  80369a:	75 08                	jne    8036a4 <smalloc+0xae>
		 bgin = i;
  80369c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80369f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  8036a2:	eb 46                	jmp    8036ea <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  8036a4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036a7:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8036ae:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8036b1:	76 22                	jbe    8036d5 <smalloc+0xdf>
  8036b3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036b6:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8036bd:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8036c0:	76 13                	jbe    8036d5 <smalloc+0xdf>
				gindex=i;
  8036c2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036c5:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  8036c8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036cb:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8036d2:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  8036d5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036d8:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8036df:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  8036e2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036e5:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8036e8:	72 94                	jb     80367e <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  8036ea:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8036ee:	75 36                	jne    803726 <smalloc+0x130>
  8036f0:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8036f4:	74 30                	je     803726 <smalloc+0x130>
		bgin = gindex;
  8036f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8036f9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  8036fc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8036ff:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803702:	01 c2                	add    %eax,%edx
  803704:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803707:	2b 45 d0             	sub    -0x30(%ebp),%eax
  80370a:	89 04 95 40 72 94 00 	mov    %eax,0x947240(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  803711:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803714:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803717:	01 d0                	add    %edx,%eax
  803719:	c7 04 85 40 72 9c 00 	movl   $0x2,0x9c7240(,%eax,4)
  803720:	02 00 00 00 
  803724:	eb 46                	jmp    80376c <smalloc+0x176>
	else if (bgin==NO_AREA) {
  803726:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80372a:	75 40                	jne    80376c <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  80372c:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803731:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  803736:	29 c2                	sub    %eax,%edx
  803738:	89 d0                	mov    %edx,%eax
  80373a:	c1 e8 0c             	shr    $0xc,%eax
  80373d:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  803740:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803743:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  803746:	76 0a                	jbe    803752 <smalloc+0x15c>
  803748:	b8 00 00 00 00       	mov    $0x0,%eax
  80374d:	e9 a9 01 00 00       	jmp    8038fb <smalloc+0x305>
	bgin = uPag;
  803752:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803755:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  803758:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80375b:	c1 e0 0c             	shl    $0xc,%eax
  80375e:	89 c2                	mov    %eax,%edx
  803760:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803765:	01 d0                	add    %edx,%eax
  803767:	a3 54 72 a4 00       	mov    %eax,0xa47254
}
	areaSize[bgin]=need;
  80376c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80376f:	8b 55 d0             	mov    -0x30(%ebp),%edx
  803772:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
	areaState[bgin]=AREA_USED;
  803779:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80377c:	c7 04 85 40 72 9c 00 	movl   $0x1,0x9c7240(,%eax,4)
  803783:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  803787:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80378a:	05 00 00 08 00       	add    $0x80000,%eax
  80378f:	c1 e0 0c             	shl    $0xc,%eax
  803792:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  803795:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803798:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  80379c:	52                   	push   %edx
  80379d:	50                   	push   %eax
  80379e:	ff 75 0c             	pushl  0xc(%ebp)
  8037a1:	ff 75 08             	pushl  0x8(%ebp)
  8037a4:	e8 2f 08 00 00       	call   803fd8 <sys_create_shared_object>
  8037a9:	83 c4 10             	add    $0x10,%esp
  8037ac:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  8037af:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8037b3:	0f 89 3f 01 00 00    	jns    8038f8 <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  8037b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8037bc:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8037c3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  8037c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8037c9:	c7 04 85 40 72 9c 00 	movl   $0x2,0x9c7240(,%eax,4)
  8037d0:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8037d4:	a1 54 72 a4 00       	mov    0xa47254,%eax
  8037d9:	05 00 00 00 80       	add    $0x80000000,%eax
  8037de:	c1 e8 0c             	shr    $0xc,%eax
  8037e1:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  8037e4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8037e7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8037ea:	01 d0                	add    %edx,%eax
  8037ec:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  8037ef:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8037f2:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8037f5:	73 45                	jae    80383c <smalloc+0x246>
  8037f7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8037fa:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803801:	83 f8 02             	cmp    $0x2,%eax
  803804:	75 36                	jne    80383c <smalloc+0x246>
				n +=areaSize[next];
  803806:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803809:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803810:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  803813:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803816:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  80381d:	00 00 00 00 
				areaState[next] = AREA_NONE;
  803821:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803824:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  80382b:	00 00 00 00 
                areaSize[bgin] = n; }
  80382f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803832:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803835:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
			    uint32 pre = NO_AREA;
  80383c:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  803843:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  80384a:	eb 13                	jmp    80385f <smalloc+0x269>
				pre = scann;
  80384c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80384f:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  803852:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803855:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  80385c:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  80385f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803862:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803865:	72 e5                	jb     80384c <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  803867:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  80386b:	74 4b                	je     8038b8 <smalloc+0x2c2>
  80386d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803870:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803877:	83 f8 02             	cmp    $0x2,%eax
  80387a:	75 3c                	jne    8038b8 <smalloc+0x2c2>
				n+=areaSize[pre];
  80387c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80387f:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803886:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  803889:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80388c:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  803893:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  803897:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80389a:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  8038a1:	00 00 00 00 
				areaSize[pre] = n;
  8038a5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8038a8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8038ab:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
				bgin = pre;
  8038b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8038b5:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  8038b8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8038bb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8038be:	01 d0                	add    %edx,%eax
  8038c0:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8038c3:	75 2c                	jne    8038f1 <smalloc+0x2fb>
				areaSize[bgin]= 0;
  8038c5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8038c8:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  8038cf:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  8038d3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8038d6:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  8038dd:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  8038e1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8038e4:	05 00 00 08 00       	add    $0x80000,%eax
  8038e9:	c1 e0 0c             	shl    $0xc,%eax
  8038ec:	a3 54 72 a4 00       	mov    %eax,0xa47254
			return NULL; }
  8038f1:	b8 00 00 00 00       	mov    $0x0,%eax
  8038f6:	eb 03                	jmp    8038fb <smalloc+0x305>
	return (void*)address;
  8038f8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  8038fb:	c9                   	leave  
  8038fc:	c3                   	ret    

008038fd <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  8038fd:	55                   	push   %ebp
  8038fe:	89 e5                	mov    %esp,%ebp
  803900:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803903:	e8 7c f8 ff ff       	call   803184 <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  803908:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80390c:	75 0a                	jne    803918 <sget+0x1b>
  80390e:	b8 00 00 00 00       	mov    $0x0,%eax
  803913:	e9 08 03 00 00       	jmp    803c20 <sget+0x323>
	int size = 0;
  803918:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  80391f:	8b 45 08             	mov    0x8(%ebp),%eax
  803922:	83 ec 04             	sub    $0x4,%esp
  803925:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  803928:	52                   	push   %edx
  803929:	ff 75 0c             	pushl  0xc(%ebp)
  80392c:	50                   	push   %eax
  80392d:	e8 d0 06 00 00       	call   804002 <sys_get_share_info>
  803932:	83 c4 10             	add    $0x10,%esp
  803935:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  803938:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80393c:	78 07                	js     803945 <sget+0x48>
  80393e:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  803941:	85 c0                	test   %eax,%eax
  803943:	7f 0a                	jg     80394f <sget+0x52>
  803945:	b8 00 00 00 00       	mov    $0x0,%eax
  80394a:	e9 d1 02 00 00       	jmp    803c20 <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  80394f:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  803956:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  803959:	89 c2                	mov    %eax,%edx
  80395b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80395e:	01 d0                	add    %edx,%eax
  803960:	48                   	dec    %eax
  803961:	89 45 d0             	mov    %eax,-0x30(%ebp)
  803964:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803967:	ba 00 00 00 00       	mov    $0x0,%edx
  80396c:	f7 75 d4             	divl   -0x2c(%ebp)
  80396f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803972:	29 d0                	sub    %edx,%eax
  803974:	c1 e8 0c             	shr    $0xc,%eax
  803977:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  80397a:	a1 54 72 a4 00       	mov    0xa47254,%eax
  80397f:	05 00 00 00 80       	add    $0x80000000,%eax
  803984:	c1 e8 0c             	shr    $0xc,%eax
  803987:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  80398a:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  803991:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  803998:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  80399f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  8039a6:	eb 64                	jmp    803a0c <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  8039a8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8039ab:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  8039b2:	83 f8 02             	cmp    $0x2,%eax
  8039b5:	75 48                	jne    8039ff <sget+0x102>
		if (areaSize[i]==need) {
  8039b7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8039ba:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8039c1:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8039c4:	75 08                	jne    8039ce <sget+0xd1>
			bgin =i;
  8039c6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8039c9:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  8039cc:	eb 46                	jmp    803a14 <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  8039ce:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8039d1:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8039d8:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8039db:	76 22                	jbe    8039ff <sget+0x102>
  8039dd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8039e0:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8039e7:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8039ea:	76 13                	jbe    8039ff <sget+0x102>
			gindex = i;
  8039ec:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8039ef:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  8039f2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8039f5:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8039fc:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  8039ff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803a02:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803a09:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  803a0c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803a0f:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  803a12:	72 94                	jb     8039a8 <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  803a14:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803a18:	75 36                	jne    803a50 <sget+0x153>
  803a1a:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  803a1e:	74 30                	je     803a50 <sget+0x153>
	 bgin = gindex;
  803a20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803a23:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  803a26:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803a29:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803a2c:	01 c2                	add    %eax,%edx
  803a2e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803a31:	2b 45 cc             	sub    -0x34(%ebp),%eax
  803a34:	89 04 95 40 72 94 00 	mov    %eax,0x947240(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  803a3b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803a3e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803a41:	01 d0                	add    %edx,%eax
  803a43:	c7 04 85 40 72 9c 00 	movl   $0x2,0x9c7240(,%eax,4)
  803a4a:	02 00 00 00 
  803a4e:	eb 46                	jmp    803a96 <sget+0x199>
  803a50:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803a54:	75 40                	jne    803a96 <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  803a56:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803a5b:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  803a60:	29 c2                	sub    %eax,%edx
  803a62:	89 d0                	mov    %edx,%eax
  803a64:	c1 e8 0c             	shr    $0xc,%eax
  803a67:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  803a6a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803a6d:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  803a70:	76 0a                	jbe    803a7c <sget+0x17f>
  803a72:	b8 00 00 00 00       	mov    $0x0,%eax
  803a77:	e9 a4 01 00 00       	jmp    803c20 <sget+0x323>
		bgin = usPag;
  803a7c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803a7f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  803a82:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803a85:	c1 e0 0c             	shl    $0xc,%eax
  803a88:	89 c2                	mov    %eax,%edx
  803a8a:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803a8f:	01 d0                	add    %edx,%eax
  803a91:	a3 54 72 a4 00       	mov    %eax,0xa47254
	}
	areaSize[bgin] = need;
  803a96:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a99:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803a9c:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
	areaState[bgin] = AREA_USED;
  803aa3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803aa6:	c7 04 85 40 72 9c 00 	movl   $0x1,0x9c7240(,%eax,4)
  803aad:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  803ab1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ab4:	05 00 00 08 00       	add    $0x80000,%eax
  803ab9:	c1 e0 0c             	shl    $0xc,%eax
  803abc:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  803abf:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803ac2:	83 ec 08             	sub    $0x8,%esp
  803ac5:	50                   	push   %eax
  803ac6:	ff 75 d8             	pushl  -0x28(%ebp)
  803ac9:	e8 52 05 00 00       	call   804020 <sys_get_shared_object>
  803ace:	83 c4 10             	add    $0x10,%esp
  803ad1:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  803ad4:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  803ad8:	0f 89 3f 01 00 00    	jns    803c1d <sget+0x320>
		uint32 n = areaSize[bgin];
  803ade:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ae1:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803ae8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  803aeb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803aee:	c7 04 85 40 72 9c 00 	movl   $0x2,0x9c7240(,%eax,4)
  803af5:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  803af9:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803afe:	05 00 00 00 80       	add    $0x80000000,%eax
  803b03:	c1 e8 0c             	shr    $0xc,%eax
  803b06:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  803b09:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803b0c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803b0f:	01 d0                	add    %edx,%eax
  803b11:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  803b14:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803b17:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  803b1a:	73 45                	jae    803b61 <sget+0x264>
  803b1c:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803b1f:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803b26:	83 f8 02             	cmp    $0x2,%eax
  803b29:	75 36                	jne    803b61 <sget+0x264>
		n += areaSize[next];
  803b2b:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803b2e:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803b35:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  803b38:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803b3b:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  803b42:	00 00 00 00 
			areaState[next] = AREA_NONE;
  803b46:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803b49:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  803b50:	00 00 00 00 
			areaSize[bgin] = n;}
  803b54:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b57:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803b5a:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
		uint32 pre = NO_AREA;
  803b61:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  803b68:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  803b6f:	eb 13                	jmp    803b84 <sget+0x287>
			 pre=scann;
  803b71:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803b74:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  803b77:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803b7a:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803b81:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  803b84:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803b87:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803b8a:	72 e5                	jb     803b71 <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  803b8c:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  803b90:	74 4b                	je     803bdd <sget+0x2e0>
  803b92:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803b95:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803b9c:	83 f8 02             	cmp    $0x2,%eax
  803b9f:	75 3c                	jne    803bdd <sget+0x2e0>
			n += areaSize[pre];
  803ba1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803ba4:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803bab:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  803bae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803bb1:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  803bb8:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  803bbc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803bbf:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  803bc6:	00 00 00 00 
			areaSize[pre]=n;
  803bca:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803bcd:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803bd0:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
			bgin = pre;}
  803bd7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803bda:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  803bdd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803be0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803be3:	01 d0                	add    %edx,%eax
  803be5:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  803be8:	75 2c                	jne    803c16 <sget+0x319>
			areaSize[bgin] = 0;
  803bea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803bed:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  803bf4:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  803bf8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803bfb:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  803c02:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  803c06:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c09:	05 00 00 08 00       	add    $0x80000,%eax
  803c0e:	c1 e0 0c             	shl    $0xc,%eax
  803c11:	a3 54 72 a4 00       	mov    %eax,0xa47254
		return NULL;
  803c16:	b8 00 00 00 00       	mov    $0x0,%eax
  803c1b:	eb 03                	jmp    803c20 <sget+0x323>
	}
	    return (void*)address;
  803c1d:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  803c20:	c9                   	leave  
  803c21:	c3                   	ret    

00803c22 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803c22:	55                   	push   %ebp
  803c23:	89 e5                	mov    %esp,%ebp
  803c25:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  803c28:	8b 45 08             	mov    0x8(%ebp),%eax
  803c2b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  803c2e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803c31:	85 c0                	test   %eax,%eax
  803c33:	79 16                	jns    803c4b <sfree+0x29>
  803c35:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803c3a:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  803c3d:	73 0c                	jae    803c4b <sfree+0x29>
  803c3f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803c42:	25 ff 0f 00 00       	and    $0xfff,%eax
  803c47:	85 c0                	test   %eax,%eax
  803c49:	74 17                	je     803c62 <sfree+0x40>
  803c4b:	83 ec 04             	sub    $0x4,%esp
  803c4e:	68 eb 63 80 00       	push   $0x8063eb
  803c53:	68 4e 01 00 00       	push   $0x14e
  803c58:	68 df 63 80 00       	push   $0x8063df
  803c5d:	e8 6f e3 ff ff       	call   801fd1 <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  803c62:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803c65:	05 00 00 00 80       	add    $0x80000000,%eax
  803c6a:	c1 e8 0c             	shr    $0xc,%eax
  803c6d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  803c70:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c73:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803c7a:	83 f8 01             	cmp    $0x1,%eax
  803c7d:	74 17                	je     803c96 <sfree+0x74>
  803c7f:	83 ec 04             	sub    $0x4,%esp
  803c82:	68 eb 63 80 00       	push   $0x8063eb
  803c87:	68 50 01 00 00       	push   $0x150
  803c8c:	68 df 63 80 00       	push   $0x8063df
  803c91:	e8 3b e3 ff ff       	call   801fd1 <_panic>
	sys_delete_shared_object(0, virtual_address);
  803c96:	83 ec 08             	sub    $0x8,%esp
  803c99:	ff 75 08             	pushl  0x8(%ebp)
  803c9c:	6a 00                	push   $0x0
  803c9e:	e8 9a 03 00 00       	call   80403d <sys_delete_shared_object>
  803ca3:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  803ca6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ca9:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803cb0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  803cb3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803cb6:	c7 04 85 40 72 9c 00 	movl   $0x2,0x9c7240(,%eax,4)
  803cbd:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  803cc1:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803cc6:	05 00 00 00 80       	add    $0x80000000,%eax
  803ccb:	c1 e8 0c             	shr    $0xc,%eax
  803cce:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  803cd1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803cd4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803cd7:	01 d0                	add    %edx,%eax
  803cd9:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  803cdc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803cdf:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803ce2:	73 45                	jae    803d29 <sfree+0x107>
  803ce4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803ce7:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803cee:	83 f8 02             	cmp    $0x2,%eax
  803cf1:	75 36                	jne    803d29 <sfree+0x107>
			n += areaSize[next];
  803cf3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803cf6:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803cfd:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  803d00:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803d03:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  803d0a:	00 00 00 00 
			areaState[next] = AREA_NONE;
  803d0e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803d11:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  803d18:	00 00 00 00 
			areaSize[start] = n;
  803d1c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d1f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803d22:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
	}
	uint32 prev = NO_AREA;
  803d29:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  803d30:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  803d37:	eb 13                	jmp    803d4c <sfree+0x12a>
		prev = k;
  803d39:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803d3c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  803d3f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803d42:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803d49:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  803d4c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803d4f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803d52:	72 e5                	jb     803d39 <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  803d54:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  803d58:	74 4b                	je     803da5 <sfree+0x183>
  803d5a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d5d:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803d64:	83 f8 02             	cmp    $0x2,%eax
  803d67:	75 3c                	jne    803da5 <sfree+0x183>
		n += areaSize[prev];
  803d69:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d6c:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803d73:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  803d76:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d79:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  803d80:	00 00 00 00 
		areaState[start] = AREA_NONE;
  803d84:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d87:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  803d8e:	00 00 00 00 
		areaSize[prev] = n;
  803d92:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d95:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803d98:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
		start = prev;
  803d9f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803da2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  803da5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803da8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803dab:	01 d0                	add    %edx,%eax
  803dad:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803db0:	75 2c                	jne    803dde <sfree+0x1bc>
		areaSize[start] = 0;
  803db2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803db5:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  803dbc:	00 00 00 00 
		areaState[start] = AREA_NONE;
  803dc0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803dc3:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  803dca:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  803dce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803dd1:	05 00 00 08 00       	add    $0x80000,%eax
  803dd6:	c1 e0 0c             	shl    $0xc,%eax
  803dd9:	a3 54 72 a4 00       	mov    %eax,0xa47254
	}
}
  803dde:	90                   	nop
  803ddf:	c9                   	leave  
  803de0:	c3                   	ret    

00803de1 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803de1:	55                   	push   %ebp
  803de2:	89 e5                	mov    %esp,%ebp
  803de4:	57                   	push   %edi
  803de5:	56                   	push   %esi
  803de6:	53                   	push   %ebx
  803de7:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803dea:	8b 45 08             	mov    0x8(%ebp),%eax
  803ded:	8b 55 0c             	mov    0xc(%ebp),%edx
  803df0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803df3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803df6:	8b 7d 18             	mov    0x18(%ebp),%edi
  803df9:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803dfc:	cd 30                	int    $0x30
  803dfe:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803e01:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803e04:	83 c4 10             	add    $0x10,%esp
  803e07:	5b                   	pop    %ebx
  803e08:	5e                   	pop    %esi
  803e09:	5f                   	pop    %edi
  803e0a:	5d                   	pop    %ebp
  803e0b:	c3                   	ret    

00803e0c <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803e0c:	55                   	push   %ebp
  803e0d:	89 e5                	mov    %esp,%ebp
  803e0f:	83 ec 04             	sub    $0x4,%esp
  803e12:	8b 45 10             	mov    0x10(%ebp),%eax
  803e15:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803e18:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803e1b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803e1f:	8b 45 08             	mov    0x8(%ebp),%eax
  803e22:	6a 00                	push   $0x0
  803e24:	51                   	push   %ecx
  803e25:	52                   	push   %edx
  803e26:	ff 75 0c             	pushl  0xc(%ebp)
  803e29:	50                   	push   %eax
  803e2a:	6a 00                	push   $0x0
  803e2c:	e8 b0 ff ff ff       	call   803de1 <syscall>
  803e31:	83 c4 18             	add    $0x18,%esp
}
  803e34:	90                   	nop
  803e35:	c9                   	leave  
  803e36:	c3                   	ret    

00803e37 <sys_cgetc>:

int
sys_cgetc(void)
{
  803e37:	55                   	push   %ebp
  803e38:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  803e3a:	6a 00                	push   $0x0
  803e3c:	6a 00                	push   $0x0
  803e3e:	6a 00                	push   $0x0
  803e40:	6a 00                	push   $0x0
  803e42:	6a 00                	push   $0x0
  803e44:	6a 02                	push   $0x2
  803e46:	e8 96 ff ff ff       	call   803de1 <syscall>
  803e4b:	83 c4 18             	add    $0x18,%esp
}
  803e4e:	c9                   	leave  
  803e4f:	c3                   	ret    

00803e50 <sys_lock_cons>:

void sys_lock_cons(void)
{
  803e50:	55                   	push   %ebp
  803e51:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  803e53:	6a 00                	push   $0x0
  803e55:	6a 00                	push   $0x0
  803e57:	6a 00                	push   $0x0
  803e59:	6a 00                	push   $0x0
  803e5b:	6a 00                	push   $0x0
  803e5d:	6a 03                	push   $0x3
  803e5f:	e8 7d ff ff ff       	call   803de1 <syscall>
  803e64:	83 c4 18             	add    $0x18,%esp
}
  803e67:	90                   	nop
  803e68:	c9                   	leave  
  803e69:	c3                   	ret    

00803e6a <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803e6a:	55                   	push   %ebp
  803e6b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803e6d:	6a 00                	push   $0x0
  803e6f:	6a 00                	push   $0x0
  803e71:	6a 00                	push   $0x0
  803e73:	6a 00                	push   $0x0
  803e75:	6a 00                	push   $0x0
  803e77:	6a 04                	push   $0x4
  803e79:	e8 63 ff ff ff       	call   803de1 <syscall>
  803e7e:	83 c4 18             	add    $0x18,%esp
}
  803e81:	90                   	nop
  803e82:	c9                   	leave  
  803e83:	c3                   	ret    

00803e84 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803e84:	55                   	push   %ebp
  803e85:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803e87:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e8a:	8b 45 08             	mov    0x8(%ebp),%eax
  803e8d:	6a 00                	push   $0x0
  803e8f:	6a 00                	push   $0x0
  803e91:	6a 00                	push   $0x0
  803e93:	52                   	push   %edx
  803e94:	50                   	push   %eax
  803e95:	6a 08                	push   $0x8
  803e97:	e8 45 ff ff ff       	call   803de1 <syscall>
  803e9c:	83 c4 18             	add    $0x18,%esp
}
  803e9f:	c9                   	leave  
  803ea0:	c3                   	ret    

00803ea1 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803ea1:	55                   	push   %ebp
  803ea2:	89 e5                	mov    %esp,%ebp
  803ea4:	56                   	push   %esi
  803ea5:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803ea6:	8b 75 18             	mov    0x18(%ebp),%esi
  803ea9:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803eac:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803eaf:	8b 55 0c             	mov    0xc(%ebp),%edx
  803eb2:	8b 45 08             	mov    0x8(%ebp),%eax
  803eb5:	56                   	push   %esi
  803eb6:	53                   	push   %ebx
  803eb7:	51                   	push   %ecx
  803eb8:	52                   	push   %edx
  803eb9:	50                   	push   %eax
  803eba:	6a 09                	push   $0x9
  803ebc:	e8 20 ff ff ff       	call   803de1 <syscall>
  803ec1:	83 c4 18             	add    $0x18,%esp
}
  803ec4:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803ec7:	5b                   	pop    %ebx
  803ec8:	5e                   	pop    %esi
  803ec9:	5d                   	pop    %ebp
  803eca:	c3                   	ret    

00803ecb <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803ecb:	55                   	push   %ebp
  803ecc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803ece:	6a 00                	push   $0x0
  803ed0:	6a 00                	push   $0x0
  803ed2:	6a 00                	push   $0x0
  803ed4:	6a 00                	push   $0x0
  803ed6:	ff 75 08             	pushl  0x8(%ebp)
  803ed9:	6a 0a                	push   $0xa
  803edb:	e8 01 ff ff ff       	call   803de1 <syscall>
  803ee0:	83 c4 18             	add    $0x18,%esp
}
  803ee3:	c9                   	leave  
  803ee4:	c3                   	ret    

00803ee5 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803ee5:	55                   	push   %ebp
  803ee6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803ee8:	6a 00                	push   $0x0
  803eea:	6a 00                	push   $0x0
  803eec:	6a 00                	push   $0x0
  803eee:	ff 75 0c             	pushl  0xc(%ebp)
  803ef1:	ff 75 08             	pushl  0x8(%ebp)
  803ef4:	6a 0b                	push   $0xb
  803ef6:	e8 e6 fe ff ff       	call   803de1 <syscall>
  803efb:	83 c4 18             	add    $0x18,%esp
}
  803efe:	c9                   	leave  
  803eff:	c3                   	ret    

00803f00 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803f00:	55                   	push   %ebp
  803f01:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803f03:	6a 00                	push   $0x0
  803f05:	6a 00                	push   $0x0
  803f07:	6a 00                	push   $0x0
  803f09:	6a 00                	push   $0x0
  803f0b:	6a 00                	push   $0x0
  803f0d:	6a 0c                	push   $0xc
  803f0f:	e8 cd fe ff ff       	call   803de1 <syscall>
  803f14:	83 c4 18             	add    $0x18,%esp
}
  803f17:	c9                   	leave  
  803f18:	c3                   	ret    

00803f19 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803f19:	55                   	push   %ebp
  803f1a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803f1c:	6a 00                	push   $0x0
  803f1e:	6a 00                	push   $0x0
  803f20:	6a 00                	push   $0x0
  803f22:	6a 00                	push   $0x0
  803f24:	6a 00                	push   $0x0
  803f26:	6a 0d                	push   $0xd
  803f28:	e8 b4 fe ff ff       	call   803de1 <syscall>
  803f2d:	83 c4 18             	add    $0x18,%esp
}
  803f30:	c9                   	leave  
  803f31:	c3                   	ret    

00803f32 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803f32:	55                   	push   %ebp
  803f33:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803f35:	6a 00                	push   $0x0
  803f37:	6a 00                	push   $0x0
  803f39:	6a 00                	push   $0x0
  803f3b:	6a 00                	push   $0x0
  803f3d:	6a 00                	push   $0x0
  803f3f:	6a 0e                	push   $0xe
  803f41:	e8 9b fe ff ff       	call   803de1 <syscall>
  803f46:	83 c4 18             	add    $0x18,%esp
}
  803f49:	c9                   	leave  
  803f4a:	c3                   	ret    

00803f4b <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803f4b:	55                   	push   %ebp
  803f4c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803f4e:	6a 00                	push   $0x0
  803f50:	6a 00                	push   $0x0
  803f52:	6a 00                	push   $0x0
  803f54:	6a 00                	push   $0x0
  803f56:	6a 00                	push   $0x0
  803f58:	6a 0f                	push   $0xf
  803f5a:	e8 82 fe ff ff       	call   803de1 <syscall>
  803f5f:	83 c4 18             	add    $0x18,%esp
}
  803f62:	c9                   	leave  
  803f63:	c3                   	ret    

00803f64 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803f64:	55                   	push   %ebp
  803f65:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803f67:	6a 00                	push   $0x0
  803f69:	6a 00                	push   $0x0
  803f6b:	6a 00                	push   $0x0
  803f6d:	6a 00                	push   $0x0
  803f6f:	ff 75 08             	pushl  0x8(%ebp)
  803f72:	6a 10                	push   $0x10
  803f74:	e8 68 fe ff ff       	call   803de1 <syscall>
  803f79:	83 c4 18             	add    $0x18,%esp
}
  803f7c:	c9                   	leave  
  803f7d:	c3                   	ret    

00803f7e <sys_scarce_memory>:

void sys_scarce_memory()
{
  803f7e:	55                   	push   %ebp
  803f7f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803f81:	6a 00                	push   $0x0
  803f83:	6a 00                	push   $0x0
  803f85:	6a 00                	push   $0x0
  803f87:	6a 00                	push   $0x0
  803f89:	6a 00                	push   $0x0
  803f8b:	6a 11                	push   $0x11
  803f8d:	e8 4f fe ff ff       	call   803de1 <syscall>
  803f92:	83 c4 18             	add    $0x18,%esp
}
  803f95:	90                   	nop
  803f96:	c9                   	leave  
  803f97:	c3                   	ret    

00803f98 <sys_cputc>:

void
sys_cputc(const char c)
{
  803f98:	55                   	push   %ebp
  803f99:	89 e5                	mov    %esp,%ebp
  803f9b:	83 ec 04             	sub    $0x4,%esp
  803f9e:	8b 45 08             	mov    0x8(%ebp),%eax
  803fa1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803fa4:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803fa8:	6a 00                	push   $0x0
  803faa:	6a 00                	push   $0x0
  803fac:	6a 00                	push   $0x0
  803fae:	6a 00                	push   $0x0
  803fb0:	50                   	push   %eax
  803fb1:	6a 01                	push   $0x1
  803fb3:	e8 29 fe ff ff       	call   803de1 <syscall>
  803fb8:	83 c4 18             	add    $0x18,%esp
}
  803fbb:	90                   	nop
  803fbc:	c9                   	leave  
  803fbd:	c3                   	ret    

00803fbe <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803fbe:	55                   	push   %ebp
  803fbf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803fc1:	6a 00                	push   $0x0
  803fc3:	6a 00                	push   $0x0
  803fc5:	6a 00                	push   $0x0
  803fc7:	6a 00                	push   $0x0
  803fc9:	6a 00                	push   $0x0
  803fcb:	6a 14                	push   $0x14
  803fcd:	e8 0f fe ff ff       	call   803de1 <syscall>
  803fd2:	83 c4 18             	add    $0x18,%esp
}
  803fd5:	90                   	nop
  803fd6:	c9                   	leave  
  803fd7:	c3                   	ret    

00803fd8 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803fd8:	55                   	push   %ebp
  803fd9:	89 e5                	mov    %esp,%ebp
  803fdb:	83 ec 04             	sub    $0x4,%esp
  803fde:	8b 45 10             	mov    0x10(%ebp),%eax
  803fe1:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803fe4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803fe7:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803feb:	8b 45 08             	mov    0x8(%ebp),%eax
  803fee:	6a 00                	push   $0x0
  803ff0:	51                   	push   %ecx
  803ff1:	52                   	push   %edx
  803ff2:	ff 75 0c             	pushl  0xc(%ebp)
  803ff5:	50                   	push   %eax
  803ff6:	6a 15                	push   $0x15
  803ff8:	e8 e4 fd ff ff       	call   803de1 <syscall>
  803ffd:	83 c4 18             	add    $0x18,%esp
}
  804000:	c9                   	leave  
  804001:	c3                   	ret    

00804002 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  804002:	55                   	push   %ebp
  804003:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  804005:	8b 55 10             	mov    0x10(%ebp),%edx
  804008:	8b 45 0c             	mov    0xc(%ebp),%eax
  80400b:	6a 00                	push   $0x0
  80400d:	6a 00                	push   $0x0
  80400f:	52                   	push   %edx
  804010:	50                   	push   %eax
  804011:	ff 75 08             	pushl  0x8(%ebp)
  804014:	6a 16                	push   $0x16
  804016:	e8 c6 fd ff ff       	call   803de1 <syscall>
  80401b:	83 c4 18             	add    $0x18,%esp
}
  80401e:	c9                   	leave  
  80401f:	c3                   	ret    

00804020 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  804020:	55                   	push   %ebp
  804021:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  804023:	8b 55 0c             	mov    0xc(%ebp),%edx
  804026:	8b 45 08             	mov    0x8(%ebp),%eax
  804029:	6a 00                	push   $0x0
  80402b:	6a 00                	push   $0x0
  80402d:	6a 00                	push   $0x0
  80402f:	52                   	push   %edx
  804030:	50                   	push   %eax
  804031:	6a 17                	push   $0x17
  804033:	e8 a9 fd ff ff       	call   803de1 <syscall>
  804038:	83 c4 18             	add    $0x18,%esp
}
  80403b:	c9                   	leave  
  80403c:	c3                   	ret    

0080403d <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80403d:	55                   	push   %ebp
  80403e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  804040:	8b 55 0c             	mov    0xc(%ebp),%edx
  804043:	8b 45 08             	mov    0x8(%ebp),%eax
  804046:	6a 00                	push   $0x0
  804048:	6a 00                	push   $0x0
  80404a:	6a 00                	push   $0x0
  80404c:	52                   	push   %edx
  80404d:	50                   	push   %eax
  80404e:	6a 18                	push   $0x18
  804050:	e8 8c fd ff ff       	call   803de1 <syscall>
  804055:	83 c4 18             	add    $0x18,%esp
}
  804058:	c9                   	leave  
  804059:	c3                   	ret    

0080405a <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80405a:	55                   	push   %ebp
  80405b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80405d:	8b 45 08             	mov    0x8(%ebp),%eax
  804060:	6a 00                	push   $0x0
  804062:	ff 75 14             	pushl  0x14(%ebp)
  804065:	ff 75 10             	pushl  0x10(%ebp)
  804068:	ff 75 0c             	pushl  0xc(%ebp)
  80406b:	50                   	push   %eax
  80406c:	6a 19                	push   $0x19
  80406e:	e8 6e fd ff ff       	call   803de1 <syscall>
  804073:	83 c4 18             	add    $0x18,%esp
}
  804076:	c9                   	leave  
  804077:	c3                   	ret    

00804078 <sys_run_env>:

void sys_run_env(int32 envId)
{
  804078:	55                   	push   %ebp
  804079:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80407b:	8b 45 08             	mov    0x8(%ebp),%eax
  80407e:	6a 00                	push   $0x0
  804080:	6a 00                	push   $0x0
  804082:	6a 00                	push   $0x0
  804084:	6a 00                	push   $0x0
  804086:	50                   	push   %eax
  804087:	6a 1a                	push   $0x1a
  804089:	e8 53 fd ff ff       	call   803de1 <syscall>
  80408e:	83 c4 18             	add    $0x18,%esp
}
  804091:	90                   	nop
  804092:	c9                   	leave  
  804093:	c3                   	ret    

00804094 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  804094:	55                   	push   %ebp
  804095:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  804097:	8b 45 08             	mov    0x8(%ebp),%eax
  80409a:	6a 00                	push   $0x0
  80409c:	6a 00                	push   $0x0
  80409e:	6a 00                	push   $0x0
  8040a0:	6a 00                	push   $0x0
  8040a2:	50                   	push   %eax
  8040a3:	6a 1b                	push   $0x1b
  8040a5:	e8 37 fd ff ff       	call   803de1 <syscall>
  8040aa:	83 c4 18             	add    $0x18,%esp
}
  8040ad:	c9                   	leave  
  8040ae:	c3                   	ret    

008040af <sys_getenvid>:

int32 sys_getenvid(void)
{
  8040af:	55                   	push   %ebp
  8040b0:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8040b2:	6a 00                	push   $0x0
  8040b4:	6a 00                	push   $0x0
  8040b6:	6a 00                	push   $0x0
  8040b8:	6a 00                	push   $0x0
  8040ba:	6a 00                	push   $0x0
  8040bc:	6a 05                	push   $0x5
  8040be:	e8 1e fd ff ff       	call   803de1 <syscall>
  8040c3:	83 c4 18             	add    $0x18,%esp
}
  8040c6:	c9                   	leave  
  8040c7:	c3                   	ret    

008040c8 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8040c8:	55                   	push   %ebp
  8040c9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8040cb:	6a 00                	push   $0x0
  8040cd:	6a 00                	push   $0x0
  8040cf:	6a 00                	push   $0x0
  8040d1:	6a 00                	push   $0x0
  8040d3:	6a 00                	push   $0x0
  8040d5:	6a 06                	push   $0x6
  8040d7:	e8 05 fd ff ff       	call   803de1 <syscall>
  8040dc:	83 c4 18             	add    $0x18,%esp
}
  8040df:	c9                   	leave  
  8040e0:	c3                   	ret    

008040e1 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8040e1:	55                   	push   %ebp
  8040e2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8040e4:	6a 00                	push   $0x0
  8040e6:	6a 00                	push   $0x0
  8040e8:	6a 00                	push   $0x0
  8040ea:	6a 00                	push   $0x0
  8040ec:	6a 00                	push   $0x0
  8040ee:	6a 07                	push   $0x7
  8040f0:	e8 ec fc ff ff       	call   803de1 <syscall>
  8040f5:	83 c4 18             	add    $0x18,%esp
}
  8040f8:	c9                   	leave  
  8040f9:	c3                   	ret    

008040fa <sys_exit_env>:


void sys_exit_env(void)
{
  8040fa:	55                   	push   %ebp
  8040fb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8040fd:	6a 00                	push   $0x0
  8040ff:	6a 00                	push   $0x0
  804101:	6a 00                	push   $0x0
  804103:	6a 00                	push   $0x0
  804105:	6a 00                	push   $0x0
  804107:	6a 1c                	push   $0x1c
  804109:	e8 d3 fc ff ff       	call   803de1 <syscall>
  80410e:	83 c4 18             	add    $0x18,%esp
}
  804111:	90                   	nop
  804112:	c9                   	leave  
  804113:	c3                   	ret    

00804114 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  804114:	55                   	push   %ebp
  804115:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  804117:	6a 00                	push   $0x0
  804119:	6a 00                	push   $0x0
  80411b:	ff 75 10             	pushl  0x10(%ebp)
  80411e:	ff 75 0c             	pushl  0xc(%ebp)
  804121:	ff 75 08             	pushl  0x8(%ebp)
  804124:	6a 13                	push   $0x13
  804126:	e8 b6 fc ff ff       	call   803de1 <syscall>
  80412b:	83 c4 18             	add    $0x18,%esp
	return ;
  80412e:	90                   	nop
}
  80412f:	c9                   	leave  
  804130:	c3                   	ret    

00804131 <sys_rcr2>:
uint32 sys_rcr2()
{
  804131:	55                   	push   %ebp
  804132:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  804134:	6a 00                	push   $0x0
  804136:	6a 00                	push   $0x0
  804138:	6a 00                	push   $0x0
  80413a:	6a 00                	push   $0x0
  80413c:	6a 00                	push   $0x0
  80413e:	6a 1e                	push   $0x1e
  804140:	e8 9c fc ff ff       	call   803de1 <syscall>
  804145:	83 c4 18             	add    $0x18,%esp
}
  804148:	c9                   	leave  
  804149:	c3                   	ret    

0080414a <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80414a:	55                   	push   %ebp
  80414b:	89 e5                	mov    %esp,%ebp
  80414d:	83 ec 04             	sub    $0x4,%esp
  804150:	8b 45 08             	mov    0x8(%ebp),%eax
  804153:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  804156:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80415a:	6a 00                	push   $0x0
  80415c:	6a 00                	push   $0x0
  80415e:	6a 00                	push   $0x0
  804160:	6a 00                	push   $0x0
  804162:	50                   	push   %eax
  804163:	6a 1f                	push   $0x1f
  804165:	e8 77 fc ff ff       	call   803de1 <syscall>
  80416a:	83 c4 18             	add    $0x18,%esp
	return ;
  80416d:	90                   	nop
}
  80416e:	c9                   	leave  
  80416f:	c3                   	ret    

00804170 <rsttst>:
void rsttst()
{
  804170:	55                   	push   %ebp
  804171:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  804173:	6a 00                	push   $0x0
  804175:	6a 00                	push   $0x0
  804177:	6a 00                	push   $0x0
  804179:	6a 00                	push   $0x0
  80417b:	6a 00                	push   $0x0
  80417d:	6a 21                	push   $0x21
  80417f:	e8 5d fc ff ff       	call   803de1 <syscall>
  804184:	83 c4 18             	add    $0x18,%esp
	return ;
  804187:	90                   	nop
}
  804188:	c9                   	leave  
  804189:	c3                   	ret    

0080418a <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80418a:	55                   	push   %ebp
  80418b:	89 e5                	mov    %esp,%ebp
  80418d:	83 ec 04             	sub    $0x4,%esp
  804190:	8b 45 14             	mov    0x14(%ebp),%eax
  804193:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  804196:	8b 55 18             	mov    0x18(%ebp),%edx
  804199:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80419d:	52                   	push   %edx
  80419e:	50                   	push   %eax
  80419f:	ff 75 10             	pushl  0x10(%ebp)
  8041a2:	ff 75 0c             	pushl  0xc(%ebp)
  8041a5:	ff 75 08             	pushl  0x8(%ebp)
  8041a8:	6a 20                	push   $0x20
  8041aa:	e8 32 fc ff ff       	call   803de1 <syscall>
  8041af:	83 c4 18             	add    $0x18,%esp
	return ;
  8041b2:	90                   	nop
}
  8041b3:	c9                   	leave  
  8041b4:	c3                   	ret    

008041b5 <chktst>:
void chktst(uint32 n)
{
  8041b5:	55                   	push   %ebp
  8041b6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8041b8:	6a 00                	push   $0x0
  8041ba:	6a 00                	push   $0x0
  8041bc:	6a 00                	push   $0x0
  8041be:	6a 00                	push   $0x0
  8041c0:	ff 75 08             	pushl  0x8(%ebp)
  8041c3:	6a 22                	push   $0x22
  8041c5:	e8 17 fc ff ff       	call   803de1 <syscall>
  8041ca:	83 c4 18             	add    $0x18,%esp
	return ;
  8041cd:	90                   	nop
}
  8041ce:	c9                   	leave  
  8041cf:	c3                   	ret    

008041d0 <inctst>:

void inctst()
{
  8041d0:	55                   	push   %ebp
  8041d1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8041d3:	6a 00                	push   $0x0
  8041d5:	6a 00                	push   $0x0
  8041d7:	6a 00                	push   $0x0
  8041d9:	6a 00                	push   $0x0
  8041db:	6a 00                	push   $0x0
  8041dd:	6a 23                	push   $0x23
  8041df:	e8 fd fb ff ff       	call   803de1 <syscall>
  8041e4:	83 c4 18             	add    $0x18,%esp
	return ;
  8041e7:	90                   	nop
}
  8041e8:	c9                   	leave  
  8041e9:	c3                   	ret    

008041ea <gettst>:
uint32 gettst()
{
  8041ea:	55                   	push   %ebp
  8041eb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8041ed:	6a 00                	push   $0x0
  8041ef:	6a 00                	push   $0x0
  8041f1:	6a 00                	push   $0x0
  8041f3:	6a 00                	push   $0x0
  8041f5:	6a 00                	push   $0x0
  8041f7:	6a 24                	push   $0x24
  8041f9:	e8 e3 fb ff ff       	call   803de1 <syscall>
  8041fe:	83 c4 18             	add    $0x18,%esp
}
  804201:	c9                   	leave  
  804202:	c3                   	ret    

00804203 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  804203:	55                   	push   %ebp
  804204:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  804206:	6a 00                	push   $0x0
  804208:	6a 00                	push   $0x0
  80420a:	6a 00                	push   $0x0
  80420c:	6a 00                	push   $0x0
  80420e:	6a 00                	push   $0x0
  804210:	6a 25                	push   $0x25
  804212:	e8 ca fb ff ff       	call   803de1 <syscall>
  804217:	83 c4 18             	add    $0x18,%esp
  80421a:	a3 4c 72 a4 00       	mov    %eax,0xa4724c
	return uheapPlaceStrategy ;
  80421f:	a1 4c 72 a4 00       	mov    0xa4724c,%eax
}
  804224:	c9                   	leave  
  804225:	c3                   	ret    

00804226 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  804226:	55                   	push   %ebp
  804227:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  804229:	8b 45 08             	mov    0x8(%ebp),%eax
  80422c:	a3 4c 72 a4 00       	mov    %eax,0xa4724c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  804231:	6a 00                	push   $0x0
  804233:	6a 00                	push   $0x0
  804235:	6a 00                	push   $0x0
  804237:	6a 00                	push   $0x0
  804239:	ff 75 08             	pushl  0x8(%ebp)
  80423c:	6a 26                	push   $0x26
  80423e:	e8 9e fb ff ff       	call   803de1 <syscall>
  804243:	83 c4 18             	add    $0x18,%esp
	return ;
  804246:	90                   	nop
}
  804247:	c9                   	leave  
  804248:	c3                   	ret    

00804249 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  804249:	55                   	push   %ebp
  80424a:	89 e5                	mov    %esp,%ebp
  80424c:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80424d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  804250:	8b 4d 10             	mov    0x10(%ebp),%ecx
  804253:	8b 55 0c             	mov    0xc(%ebp),%edx
  804256:	8b 45 08             	mov    0x8(%ebp),%eax
  804259:	6a 00                	push   $0x0
  80425b:	53                   	push   %ebx
  80425c:	51                   	push   %ecx
  80425d:	52                   	push   %edx
  80425e:	50                   	push   %eax
  80425f:	6a 27                	push   $0x27
  804261:	e8 7b fb ff ff       	call   803de1 <syscall>
  804266:	83 c4 18             	add    $0x18,%esp
}
  804269:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80426c:	c9                   	leave  
  80426d:	c3                   	ret    

0080426e <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80426e:	55                   	push   %ebp
  80426f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  804271:	8b 55 0c             	mov    0xc(%ebp),%edx
  804274:	8b 45 08             	mov    0x8(%ebp),%eax
  804277:	6a 00                	push   $0x0
  804279:	6a 00                	push   $0x0
  80427b:	6a 00                	push   $0x0
  80427d:	52                   	push   %edx
  80427e:	50                   	push   %eax
  80427f:	6a 28                	push   $0x28
  804281:	e8 5b fb ff ff       	call   803de1 <syscall>
  804286:	83 c4 18             	add    $0x18,%esp
}
  804289:	c9                   	leave  
  80428a:	c3                   	ret    

0080428b <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80428b:	55                   	push   %ebp
  80428c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80428e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  804291:	8b 55 0c             	mov    0xc(%ebp),%edx
  804294:	8b 45 08             	mov    0x8(%ebp),%eax
  804297:	6a 00                	push   $0x0
  804299:	51                   	push   %ecx
  80429a:	ff 75 10             	pushl  0x10(%ebp)
  80429d:	52                   	push   %edx
  80429e:	50                   	push   %eax
  80429f:	6a 29                	push   $0x29
  8042a1:	e8 3b fb ff ff       	call   803de1 <syscall>
  8042a6:	83 c4 18             	add    $0x18,%esp
}
  8042a9:	c9                   	leave  
  8042aa:	c3                   	ret    

008042ab <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8042ab:	55                   	push   %ebp
  8042ac:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8042ae:	6a 00                	push   $0x0
  8042b0:	6a 00                	push   $0x0
  8042b2:	ff 75 10             	pushl  0x10(%ebp)
  8042b5:	ff 75 0c             	pushl  0xc(%ebp)
  8042b8:	ff 75 08             	pushl  0x8(%ebp)
  8042bb:	6a 12                	push   $0x12
  8042bd:	e8 1f fb ff ff       	call   803de1 <syscall>
  8042c2:	83 c4 18             	add    $0x18,%esp
	return ;
  8042c5:	90                   	nop
}
  8042c6:	c9                   	leave  
  8042c7:	c3                   	ret    

008042c8 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8042c8:	55                   	push   %ebp
  8042c9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8042cb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8042ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8042d1:	6a 00                	push   $0x0
  8042d3:	6a 00                	push   $0x0
  8042d5:	6a 00                	push   $0x0
  8042d7:	52                   	push   %edx
  8042d8:	50                   	push   %eax
  8042d9:	6a 2a                	push   $0x2a
  8042db:	e8 01 fb ff ff       	call   803de1 <syscall>
  8042e0:	83 c4 18             	add    $0x18,%esp
	return;
  8042e3:	90                   	nop
}
  8042e4:	c9                   	leave  
  8042e5:	c3                   	ret    

008042e6 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8042e6:	55                   	push   %ebp
  8042e7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8042e9:	6a 00                	push   $0x0
  8042eb:	6a 00                	push   $0x0
  8042ed:	6a 00                	push   $0x0
  8042ef:	6a 00                	push   $0x0
  8042f1:	6a 00                	push   $0x0
  8042f3:	6a 2b                	push   $0x2b
  8042f5:	e8 e7 fa ff ff       	call   803de1 <syscall>
  8042fa:	83 c4 18             	add    $0x18,%esp
}
  8042fd:	c9                   	leave  
  8042fe:	c3                   	ret    

008042ff <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8042ff:	55                   	push   %ebp
  804300:	89 e5                	mov    %esp,%ebp
  804302:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  804305:	83 ec 04             	sub    $0x4,%esp
  804308:	68 03 64 80 00       	push   $0x806403
  80430d:	68 0a 01 00 00       	push   $0x10a
  804312:	68 13 64 80 00       	push   $0x806413
  804317:	e8 b5 dc ff ff       	call   801fd1 <_panic>

0080431c <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80431c:	55                   	push   %ebp
  80431d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80431f:	6a 00                	push   $0x0
  804321:	6a 00                	push   $0x0
  804323:	6a 00                	push   $0x0
  804325:	ff 75 0c             	pushl  0xc(%ebp)
  804328:	ff 75 08             	pushl  0x8(%ebp)
  80432b:	6a 33                	push   $0x33
  80432d:	e8 af fa ff ff       	call   803de1 <syscall>
  804332:	83 c4 18             	add    $0x18,%esp
	return;
  804335:	90                   	nop
}
  804336:	c9                   	leave  
  804337:	c3                   	ret    

00804338 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  804338:	55                   	push   %ebp
  804339:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80433b:	6a 00                	push   $0x0
  80433d:	6a 00                	push   $0x0
  80433f:	6a 00                	push   $0x0
  804341:	ff 75 0c             	pushl  0xc(%ebp)
  804344:	ff 75 08             	pushl  0x8(%ebp)
  804347:	6a 34                	push   $0x34
  804349:	e8 93 fa ff ff       	call   803de1 <syscall>
  80434e:	83 c4 18             	add    $0x18,%esp
	return ;
  804351:	90                   	nop
}
  804352:	c9                   	leave  
  804353:	c3                   	ret    

00804354 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  804354:	55                   	push   %ebp
  804355:	89 e5                	mov    %esp,%ebp
  804357:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80435a:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  804361:	eb 36                	jmp    804399 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  804363:	8b 45 fc             	mov    -0x4(%ebp),%eax
  804366:	c1 e0 04             	shl    $0x4,%eax
  804369:	05 60 72 a4 00       	add    $0xa47260,%eax
  80436e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  804374:	8b 45 fc             	mov    -0x4(%ebp),%eax
  804377:	c1 e0 04             	shl    $0x4,%eax
  80437a:	05 64 72 a4 00       	add    $0xa47264,%eax
  80437f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  804385:	8b 45 fc             	mov    -0x4(%ebp),%eax
  804388:	c1 e0 04             	shl    $0x4,%eax
  80438b:	05 6c 72 a4 00       	add    $0xa4726c,%eax
  804390:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  804396:	ff 45 fc             	incl   -0x4(%ebp)
  804399:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80439d:	7e c4                	jle    804363 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80439f:	90                   	nop
  8043a0:	c9                   	leave  
  8043a1:	c3                   	ret    

008043a2 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8043a2:	55                   	push   %ebp
  8043a3:	89 e5                	mov    %esp,%ebp
  8043a5:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8043a8:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8043af:	eb 24                	jmp    8043d5 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8043b1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8043b4:	c1 e0 04             	shl    $0x4,%eax
  8043b7:	05 6c 72 a4 00       	add    $0xa4726c,%eax
  8043bc:	8b 00                	mov    (%eax),%eax
  8043be:	83 ec 04             	sub    $0x4,%esp
  8043c1:	50                   	push   %eax
  8043c2:	ff 75 f4             	pushl  -0xc(%ebp)
  8043c5:	68 24 64 80 00       	push   $0x806424
  8043ca:	e8 d0 de ff ff       	call   80229f <cprintf>
  8043cf:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8043d2:	ff 45 f4             	incl   -0xc(%ebp)
  8043d5:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8043d9:	7e d6                	jle    8043b1 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8043db:	90                   	nop
  8043dc:	c9                   	leave  
  8043dd:	c3                   	ret    

008043de <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  8043de:	55                   	push   %ebp
  8043df:	89 e5                	mov    %esp,%ebp
  8043e1:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  8043e4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8043e8:	75 07                	jne    8043f1 <get_block_size+0x13>
  8043ea:	b8 00 00 00 00       	mov    $0x0,%eax
  8043ef:	eb 1c                	jmp    80440d <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  8043f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8043f4:	83 e8 0a             	sub    $0xa,%eax
  8043f7:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  8043fa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8043fd:	8a 00                	mov    (%eax),%al
  8043ff:	0f b6 c0             	movzbl %al,%eax
  804402:	ba 01 00 00 00       	mov    $0x1,%edx
  804407:	88 c1                	mov    %al,%cl
  804409:	d3 e2                	shl    %cl,%edx
  80440b:	89 d0                	mov    %edx,%eax
}
  80440d:	c9                   	leave  
  80440e:	c3                   	ret    

0080440f <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  80440f:	55                   	push   %ebp
  804410:	89 e5                	mov    %esp,%ebp
  804412:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  804415:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  804419:	74 09                	je     804424 <alloc_block+0x15>
  80441b:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  804422:	76 0a                	jbe    80442e <alloc_block+0x1f>
  804424:	b8 00 00 00 00       	mov    $0x0,%eax
  804429:	e9 45 03 00 00       	jmp    804773 <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  80442e:	8b 45 08             	mov    0x8(%ebp),%eax
  804431:	83 c0 0a             	add    $0xa,%eax
  804434:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  804437:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  80443b:	eb 1b                	jmp    804458 <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  80443d:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  804441:	ba 01 00 00 00       	mov    $0x1,%edx
  804446:	88 c1                	mov    %al,%cl
  804448:	d3 e2                	shl    %cl,%edx
  80444a:	89 d0                	mov    %edx,%eax
  80444c:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80444f:	73 0f                	jae    804460 <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  804451:	8a 45 f7             	mov    -0x9(%ebp),%al
  804454:	40                   	inc    %eax
  804455:	88 45 f7             	mov    %al,-0x9(%ebp)
  804458:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  80445c:	76 df                	jbe    80443d <alloc_block+0x2e>
  80445e:	eb 01                	jmp    804461 <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  804460:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  804461:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  804465:	76 0a                	jbe    804471 <alloc_block+0x62>
  804467:	b8 00 00 00 00       	mov    $0x0,%eax
  80446c:	e9 02 03 00 00       	jmp    804773 <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  804471:	8a 45 f7             	mov    -0x9(%ebp),%al
  804474:	88 45 f6             	mov    %al,-0xa(%ebp)
  804477:	eb 19                	jmp    804492 <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  804479:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80447d:	c1 e0 04             	shl    $0x4,%eax
  804480:	05 60 72 a4 00       	add    $0xa47260,%eax
  804485:	8b 00                	mov    (%eax),%eax
  804487:	85 c0                	test   %eax,%eax
  804489:	75 0f                	jne    80449a <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  80448b:	8a 45 f6             	mov    -0xa(%ebp),%al
  80448e:	40                   	inc    %eax
  80448f:	88 45 f6             	mov    %al,-0xa(%ebp)
  804492:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  804496:	76 e1                	jbe    804479 <alloc_block+0x6a>
  804498:	eb 01                	jmp    80449b <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  80449a:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  80449b:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  80449f:	0f 86 0b 01 00 00    	jbe    8045b0 <alloc_block+0x1a1>
		void *page =create_buddy_space();
  8044a5:	e8 19 ed ff ff       	call   8031c3 <create_buddy_space>
  8044aa:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  8044ad:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8044b1:	75 0a                	jne    8044bd <alloc_block+0xae>
  8044b3:	b8 00 00 00 00       	mov    $0x0,%eax
  8044b8:	e9 b6 02 00 00       	jmp    804773 <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  8044bd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8044c0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  8044c3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8044c6:	05 00 08 00 00       	add    $0x800,%eax
  8044cb:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  8044ce:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044d1:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  8044d4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044d7:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  8044db:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8044de:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  8044e1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8044e4:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  8044e8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8044ec:	75 14                	jne    804502 <alloc_block+0xf3>
  8044ee:	83 ec 04             	sub    $0x4,%esp
  8044f1:	68 34 64 80 00       	push   $0x806434
  8044f6:	6a 55                	push   $0x55
  8044f8:	68 57 64 80 00       	push   $0x806457
  8044fd:	e8 cf da ff ff       	call   801fd1 <_panic>
  804502:	8b 15 10 73 a4 00    	mov    0xa47310,%edx
  804508:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80450b:	89 50 02             	mov    %edx,0x2(%eax)
  80450e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804511:	8b 40 02             	mov    0x2(%eax),%eax
  804514:	85 c0                	test   %eax,%eax
  804516:	74 0d                	je     804525 <alloc_block+0x116>
  804518:	a1 10 73 a4 00       	mov    0xa47310,%eax
  80451d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804520:	89 50 06             	mov    %edx,0x6(%eax)
  804523:	eb 08                	jmp    80452d <alloc_block+0x11e>
  804525:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804528:	a3 14 73 a4 00       	mov    %eax,0xa47314
  80452d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804530:	a3 10 73 a4 00       	mov    %eax,0xa47310
  804535:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804538:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80453f:	a1 1c 73 a4 00       	mov    0xa4731c,%eax
  804544:	40                   	inc    %eax
  804545:	a3 1c 73 a4 00       	mov    %eax,0xa4731c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  80454a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80454e:	75 14                	jne    804564 <alloc_block+0x155>
  804550:	83 ec 04             	sub    $0x4,%esp
  804553:	68 34 64 80 00       	push   $0x806434
  804558:	6a 56                	push   $0x56
  80455a:	68 57 64 80 00       	push   $0x806457
  80455f:	e8 6d da ff ff       	call   801fd1 <_panic>
  804564:	8b 15 10 73 a4 00    	mov    0xa47310,%edx
  80456a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80456d:	89 50 02             	mov    %edx,0x2(%eax)
  804570:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804573:	8b 40 02             	mov    0x2(%eax),%eax
  804576:	85 c0                	test   %eax,%eax
  804578:	74 0d                	je     804587 <alloc_block+0x178>
  80457a:	a1 10 73 a4 00       	mov    0xa47310,%eax
  80457f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  804582:	89 50 06             	mov    %edx,0x6(%eax)
  804585:	eb 08                	jmp    80458f <alloc_block+0x180>
  804587:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80458a:	a3 14 73 a4 00       	mov    %eax,0xa47314
  80458f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804592:	a3 10 73 a4 00       	mov    %eax,0xa47310
  804597:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80459a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8045a1:	a1 1c 73 a4 00       	mov    0xa4731c,%eax
  8045a6:	40                   	inc    %eax
  8045a7:	a3 1c 73 a4 00       	mov    %eax,0xa4731c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  8045ac:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  8045b0:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8045b4:	c1 e0 04             	shl    $0x4,%eax
  8045b7:	05 60 72 a4 00       	add    $0xa47260,%eax
  8045bc:	8b 00                	mov    (%eax),%eax
  8045be:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  8045c1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8045c5:	75 14                	jne    8045db <alloc_block+0x1cc>
  8045c7:	83 ec 04             	sub    $0x4,%esp
  8045ca:	68 6f 64 80 00       	push   $0x80646f
  8045cf:	6a 5a                	push   $0x5a
  8045d1:	68 57 64 80 00       	push   $0x806457
  8045d6:	e8 f6 d9 ff ff       	call   801fd1 <_panic>
  8045db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045de:	8b 40 02             	mov    0x2(%eax),%eax
  8045e1:	85 c0                	test   %eax,%eax
  8045e3:	74 11                	je     8045f6 <alloc_block+0x1e7>
  8045e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045e8:	8b 40 02             	mov    0x2(%eax),%eax
  8045eb:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8045ee:	8b 52 06             	mov    0x6(%edx),%edx
  8045f1:	89 50 06             	mov    %edx,0x6(%eax)
  8045f4:	eb 15                	jmp    80460b <alloc_block+0x1fc>
  8045f6:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  8045fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045fd:	8b 40 06             	mov    0x6(%eax),%eax
  804600:	c1 e2 04             	shl    $0x4,%edx
  804603:	81 c2 64 72 a4 00    	add    $0xa47264,%edx
  804609:	89 02                	mov    %eax,(%edx)
  80460b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80460e:	8b 40 06             	mov    0x6(%eax),%eax
  804611:	85 c0                	test   %eax,%eax
  804613:	74 11                	je     804626 <alloc_block+0x217>
  804615:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804618:	8b 40 06             	mov    0x6(%eax),%eax
  80461b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80461e:	8b 52 02             	mov    0x2(%edx),%edx
  804621:	89 50 02             	mov    %edx,0x2(%eax)
  804624:	eb 15                	jmp    80463b <alloc_block+0x22c>
  804626:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  80462a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80462d:	8b 40 02             	mov    0x2(%eax),%eax
  804630:	c1 e2 04             	shl    $0x4,%edx
  804633:	81 c2 60 72 a4 00    	add    $0xa47260,%edx
  804639:	89 02                	mov    %eax,(%edx)
  80463b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80463e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804645:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804648:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80464f:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  804653:	89 c2                	mov    %eax,%edx
  804655:	c1 e2 04             	shl    $0x4,%edx
  804658:	81 c2 6c 72 a4 00    	add    $0xa4726c,%edx
  80465e:	8b 12                	mov    (%edx),%edx
  804660:	4a                   	dec    %edx
  804661:	c1 e0 04             	shl    $0x4,%eax
  804664:	05 6c 72 a4 00       	add    $0xa4726c,%eax
  804669:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  80466b:	e9 e2 00 00 00       	jmp    804752 <alloc_block+0x343>
		foundLevel--;
  804670:	8a 45 f6             	mov    -0xa(%ebp),%al
  804673:	48                   	dec    %eax
  804674:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  804677:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80467a:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  80467d:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  804681:	ba 01 00 00 00       	mov    $0x1,%edx
  804686:	88 c1                	mov    %al,%cl
  804688:	d3 e2                	shl    %cl,%edx
  80468a:	89 d0                	mov    %edx,%eax
  80468c:	89 c2                	mov    %eax,%edx
  80468e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804691:	01 d0                	add    %edx,%eax
  804693:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  804696:	8b 45 dc             	mov    -0x24(%ebp),%eax
  804699:	8a 55 f6             	mov    -0xa(%ebp),%dl
  80469c:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  80469e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8046a1:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  8046a5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8046a8:	8a 55 f6             	mov    -0xa(%ebp),%dl
  8046ab:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  8046ad:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8046b0:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  8046b4:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  8046b8:	75 14                	jne    8046ce <alloc_block+0x2bf>
  8046ba:	83 ec 04             	sub    $0x4,%esp
  8046bd:	68 34 64 80 00       	push   $0x806434
  8046c2:	6a 63                	push   $0x63
  8046c4:	68 57 64 80 00       	push   $0x806457
  8046c9:	e8 03 d9 ff ff       	call   801fd1 <_panic>
  8046ce:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8046d2:	c1 e0 04             	shl    $0x4,%eax
  8046d5:	05 60 72 a4 00       	add    $0xa47260,%eax
  8046da:	8b 10                	mov    (%eax),%edx
  8046dc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8046df:	89 50 02             	mov    %edx,0x2(%eax)
  8046e2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8046e5:	8b 40 02             	mov    0x2(%eax),%eax
  8046e8:	85 c0                	test   %eax,%eax
  8046ea:	74 16                	je     804702 <alloc_block+0x2f3>
  8046ec:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8046f0:	c1 e0 04             	shl    $0x4,%eax
  8046f3:	05 60 72 a4 00       	add    $0xa47260,%eax
  8046f8:	8b 00                	mov    (%eax),%eax
  8046fa:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8046fd:	89 50 06             	mov    %edx,0x6(%eax)
  804700:	eb 12                	jmp    804714 <alloc_block+0x305>
  804702:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  804706:	c1 e0 04             	shl    $0x4,%eax
  804709:	8d 90 64 72 a4 00    	lea    0xa47264(%eax),%edx
  80470f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804712:	89 02                	mov    %eax,(%edx)
  804714:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  804718:	c1 e0 04             	shl    $0x4,%eax
  80471b:	8d 90 60 72 a4 00    	lea    0xa47260(%eax),%edx
  804721:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804724:	89 02                	mov    %eax,(%edx)
  804726:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804729:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804730:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  804734:	89 c2                	mov    %eax,%edx
  804736:	c1 e2 04             	shl    $0x4,%edx
  804739:	81 c2 6c 72 a4 00    	add    $0xa4726c,%edx
  80473f:	8b 12                	mov    (%edx),%edx
  804741:	42                   	inc    %edx
  804742:	c1 e0 04             	shl    $0x4,%eax
  804745:	05 6c 72 a4 00       	add    $0xa4726c,%eax
  80474a:	89 10                	mov    %edx,(%eax)
	    block =left;
  80474c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80474f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  804752:	8a 45 f6             	mov    -0xa(%ebp),%al
  804755:	3a 45 f7             	cmp    -0x9(%ebp),%al
  804758:	0f 87 12 ff ff ff    	ja     804670 <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  80475e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804761:	8a 55 f7             	mov    -0x9(%ebp),%dl
  804764:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  804766:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804769:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  80476d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804770:	83 c0 0a             	add    $0xa,%eax
}
  804773:	c9                   	leave  
  804774:	c3                   	ret    

00804775 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  804775:	55                   	push   %ebp
  804776:	89 e5                	mov    %esp,%ebp
  804778:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  80477b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80477f:	0f 84 3c 02 00 00    	je     8049c1 <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  804785:	8b 45 08             	mov    0x8(%ebp),%eax
  804788:	83 e8 0a             	sub    $0xa,%eax
  80478b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  80478e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804791:	8a 40 01             	mov    0x1(%eax),%al
  804794:	3c 01                	cmp    $0x1,%al
  804796:	0f 84 28 02 00 00    	je     8049c4 <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  80479c:	e9 5b 01 00 00       	jmp    8048fc <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  8047a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8047a4:	8a 00                	mov    (%eax),%al
  8047a6:	0f b6 c0             	movzbl %al,%eax
  8047a9:	ba 01 00 00 00       	mov    $0x1,%edx
  8047ae:	88 c1                	mov    %al,%cl
  8047b0:	d3 e2                	shl    %cl,%edx
  8047b2:	89 d0                	mov    %edx,%eax
  8047b4:	89 c2                	mov    %eax,%edx
  8047b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8047b9:	31 d0                	xor    %edx,%eax
  8047bb:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  8047be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8047c1:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  8047c4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8047c7:	8a 40 01             	mov    0x1(%eax),%al
  8047ca:	84 c0                	test   %al,%al
  8047cc:	0f 84 37 01 00 00    	je     804909 <free_block+0x194>
  8047d2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8047d5:	8a 10                	mov    (%eax),%dl
  8047d7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8047da:	8a 00                	mov    (%eax),%al
  8047dc:	38 c2                	cmp    %al,%dl
  8047de:	0f 85 25 01 00 00    	jne    804909 <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  8047e4:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8047e8:	75 14                	jne    8047fe <free_block+0x89>
  8047ea:	83 ec 04             	sub    $0x4,%esp
  8047ed:	68 6f 64 80 00       	push   $0x80646f
  8047f2:	6a 7a                	push   $0x7a
  8047f4:	68 57 64 80 00       	push   $0x806457
  8047f9:	e8 d3 d7 ff ff       	call   801fd1 <_panic>
  8047fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804801:	8b 40 02             	mov    0x2(%eax),%eax
  804804:	85 c0                	test   %eax,%eax
  804806:	74 11                	je     804819 <free_block+0xa4>
  804808:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80480b:	8b 40 02             	mov    0x2(%eax),%eax
  80480e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  804811:	8b 52 06             	mov    0x6(%edx),%edx
  804814:	89 50 06             	mov    %edx,0x6(%eax)
  804817:	eb 19                	jmp    804832 <free_block+0xbd>
  804819:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80481c:	8a 00                	mov    (%eax),%al
  80481e:	0f b6 d0             	movzbl %al,%edx
  804821:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804824:	8b 40 06             	mov    0x6(%eax),%eax
  804827:	c1 e2 04             	shl    $0x4,%edx
  80482a:	81 c2 64 72 a4 00    	add    $0xa47264,%edx
  804830:	89 02                	mov    %eax,(%edx)
  804832:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804835:	8b 40 06             	mov    0x6(%eax),%eax
  804838:	85 c0                	test   %eax,%eax
  80483a:	74 11                	je     80484d <free_block+0xd8>
  80483c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80483f:	8b 40 06             	mov    0x6(%eax),%eax
  804842:	8b 55 ec             	mov    -0x14(%ebp),%edx
  804845:	8b 52 02             	mov    0x2(%edx),%edx
  804848:	89 50 02             	mov    %edx,0x2(%eax)
  80484b:	eb 19                	jmp    804866 <free_block+0xf1>
  80484d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804850:	8a 00                	mov    (%eax),%al
  804852:	0f b6 d0             	movzbl %al,%edx
  804855:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804858:	8b 40 02             	mov    0x2(%eax),%eax
  80485b:	c1 e2 04             	shl    $0x4,%edx
  80485e:	81 c2 60 72 a4 00    	add    $0xa47260,%edx
  804864:	89 02                	mov    %eax,(%edx)
  804866:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804869:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804870:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804873:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80487a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80487d:	8a 00                	mov    (%eax),%al
  80487f:	0f b6 c0             	movzbl %al,%eax
  804882:	89 c2                	mov    %eax,%edx
  804884:	c1 e2 04             	shl    $0x4,%edx
  804887:	81 c2 6c 72 a4 00    	add    $0xa4726c,%edx
  80488d:	8b 12                	mov    (%edx),%edx
  80488f:	4a                   	dec    %edx
  804890:	c1 e0 04             	shl    $0x4,%eax
  804893:	05 6c 72 a4 00       	add    $0xa4726c,%eax
  804898:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  80489a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80489d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8048a0:	39 c2                	cmp    %eax,%edx
  8048a2:	73 15                	jae    8048b9 <free_block+0x144>
			block->level =0;
  8048a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8048a7:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  8048aa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8048ad:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  8048b1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8048b4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8048b7:	eb 0d                	jmp    8048c6 <free_block+0x151>
		} else {
			buddy->level =0;
  8048b9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8048bc:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  8048bf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8048c2:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  8048c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8048c9:	8a 00                	mov    (%eax),%al
  8048cb:	3c 0b                	cmp    $0xb,%al
  8048cd:	75 20                	jne    8048ef <free_block+0x17a>
			block->level =0;
  8048cf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8048d2:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  8048d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8048d8:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  8048dc:	83 ec 0c             	sub    $0xc,%esp
  8048df:	ff 75 f4             	pushl  -0xc(%ebp)
  8048e2:	e8 23 e9 ff ff       	call   80320a <delete_buddy_space>
  8048e7:	83 c4 10             	add    $0x10,%esp
			return;
  8048ea:	e9 d6 00 00 00       	jmp    8049c5 <free_block+0x250>
		}
		block->level++;
  8048ef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8048f2:	8a 00                	mov    (%eax),%al
  8048f4:	8d 50 01             	lea    0x1(%eax),%edx
  8048f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8048fa:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  8048fc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8048ff:	8a 00                	mov    (%eax),%al
  804901:	3c 0b                	cmp    $0xb,%al
  804903:	0f 86 98 fe ff ff    	jbe    8047a1 <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  804909:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80490c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  804910:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  804914:	75 17                	jne    80492d <free_block+0x1b8>
  804916:	83 ec 04             	sub    $0x4,%esp
  804919:	68 90 64 80 00       	push   $0x806490
  80491e:	68 8c 00 00 00       	push   $0x8c
  804923:	68 57 64 80 00       	push   $0x806457
  804928:	e8 a4 d6 ff ff       	call   801fd1 <_panic>
  80492d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804930:	8a 00                	mov    (%eax),%al
  804932:	0f b6 c0             	movzbl %al,%eax
  804935:	c1 e0 04             	shl    $0x4,%eax
  804938:	05 64 72 a4 00       	add    $0xa47264,%eax
  80493d:	8b 10                	mov    (%eax),%edx
  80493f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804942:	89 50 06             	mov    %edx,0x6(%eax)
  804945:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804948:	8b 40 06             	mov    0x6(%eax),%eax
  80494b:	85 c0                	test   %eax,%eax
  80494d:	74 1a                	je     804969 <free_block+0x1f4>
  80494f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804952:	8a 00                	mov    (%eax),%al
  804954:	0f b6 c0             	movzbl %al,%eax
  804957:	c1 e0 04             	shl    $0x4,%eax
  80495a:	05 64 72 a4 00       	add    $0xa47264,%eax
  80495f:	8b 00                	mov    (%eax),%eax
  804961:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804964:	89 50 02             	mov    %edx,0x2(%eax)
  804967:	eb 16                	jmp    80497f <free_block+0x20a>
  804969:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80496c:	8a 00                	mov    (%eax),%al
  80496e:	0f b6 c0             	movzbl %al,%eax
  804971:	c1 e0 04             	shl    $0x4,%eax
  804974:	8d 90 60 72 a4 00    	lea    0xa47260(%eax),%edx
  80497a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80497d:	89 02                	mov    %eax,(%edx)
  80497f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804982:	8a 00                	mov    (%eax),%al
  804984:	0f b6 c0             	movzbl %al,%eax
  804987:	c1 e0 04             	shl    $0x4,%eax
  80498a:	8d 90 64 72 a4 00    	lea    0xa47264(%eax),%edx
  804990:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804993:	89 02                	mov    %eax,(%edx)
  804995:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804998:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80499f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8049a2:	8a 00                	mov    (%eax),%al
  8049a4:	0f b6 c0             	movzbl %al,%eax
  8049a7:	89 c2                	mov    %eax,%edx
  8049a9:	c1 e2 04             	shl    $0x4,%edx
  8049ac:	81 c2 6c 72 a4 00    	add    $0xa4726c,%edx
  8049b2:	8b 12                	mov    (%edx),%edx
  8049b4:	42                   	inc    %edx
  8049b5:	c1 e0 04             	shl    $0x4,%eax
  8049b8:	05 6c 72 a4 00       	add    $0xa4726c,%eax
  8049bd:	89 10                	mov    %edx,(%eax)
  8049bf:	eb 04                	jmp    8049c5 <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  8049c1:	90                   	nop
  8049c2:	eb 01                	jmp    8049c5 <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  8049c4:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  8049c5:	c9                   	leave  
  8049c6:	c3                   	ret    

008049c7 <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  8049c7:	55                   	push   %ebp
  8049c8:	89 e5                	mov    %esp,%ebp
  8049ca:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  8049cd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8049d1:	75 13                	jne    8049e6 <realloc_block+0x1f>
  8049d3:	83 ec 0c             	sub    $0xc,%esp
  8049d6:	ff 75 0c             	pushl  0xc(%ebp)
  8049d9:	e8 31 fa ff ff       	call   80440f <alloc_block>
  8049de:	83 c4 10             	add    $0x10,%esp
  8049e1:	e9 cb 01 00 00       	jmp    804bb1 <realloc_block+0x1ea>
	if (newSize == 0) {
  8049e6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8049ea:	75 18                	jne    804a04 <realloc_block+0x3d>
		free_block(va);
  8049ec:	83 ec 0c             	sub    $0xc,%esp
  8049ef:	ff 75 08             	pushl  0x8(%ebp)
  8049f2:	e8 7e fd ff ff       	call   804775 <free_block>
  8049f7:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8049fa:	b8 00 00 00 00       	mov    $0x0,%eax
  8049ff:	e9 ad 01 00 00       	jmp    804bb1 <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  804a04:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  804a0b:	76 0a                	jbe    804a17 <realloc_block+0x50>
  804a0d:	b8 00 00 00 00       	mov    $0x0,%eax
  804a12:	e9 9a 01 00 00       	jmp    804bb1 <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  804a17:	8b 45 08             	mov    0x8(%ebp),%eax
  804a1a:	83 e8 0a             	sub    $0xa,%eax
  804a1d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  804a20:	8b 45 0c             	mov    0xc(%ebp),%eax
  804a23:	83 c0 0a             	add    $0xa,%eax
  804a26:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  804a29:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  804a2d:	eb 07                	jmp    804a36 <realloc_block+0x6f>
  804a2f:	8a 45 f7             	mov    -0x9(%ebp),%al
  804a32:	40                   	inc    %eax
  804a33:	88 45 f7             	mov    %al,-0x9(%ebp)
  804a36:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  804a3a:	ba 01 00 00 00       	mov    $0x1,%edx
  804a3f:	88 c1                	mov    %al,%cl
  804a41:	d3 e2                	shl    %cl,%edx
  804a43:	89 d0                	mov    %edx,%eax
  804a45:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  804a48:	72 e5                	jb     804a2f <realloc_block+0x68>
	if (newLevel <= block->level) {
  804a4a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804a4d:	8a 00                	mov    (%eax),%al
  804a4f:	3a 45 f7             	cmp    -0x9(%ebp),%al
  804a52:	0f 82 02 01 00 00    	jb     804b5a <realloc_block+0x193>
		while (block->level > newLevel) {
  804a58:	e9 ea 00 00 00       	jmp    804b47 <realloc_block+0x180>
			block->level--;
  804a5d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804a60:	8a 00                	mov    (%eax),%al
  804a62:	8d 50 ff             	lea    -0x1(%eax),%edx
  804a65:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804a68:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  804a6a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804a6d:	8a 00                	mov    (%eax),%al
  804a6f:	0f b6 c0             	movzbl %al,%eax
  804a72:	ba 01 00 00 00       	mov    $0x1,%edx
  804a77:	88 c1                	mov    %al,%cl
  804a79:	d3 e2                	shl    %cl,%edx
  804a7b:	89 d0                	mov    %edx,%eax
  804a7d:	89 c2                	mov    %eax,%edx
  804a7f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804a82:	01 d0                	add    %edx,%eax
  804a84:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  804a87:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804a8a:	8a 10                	mov    (%eax),%dl
  804a8c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804a8f:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  804a91:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804a94:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  804a98:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  804a9c:	75 17                	jne    804ab5 <realloc_block+0xee>
  804a9e:	83 ec 04             	sub    $0x4,%esp
  804aa1:	68 34 64 80 00       	push   $0x806434
  804aa6:	68 ab 00 00 00       	push   $0xab
  804aab:	68 57 64 80 00       	push   $0x806457
  804ab0:	e8 1c d5 ff ff       	call   801fd1 <_panic>
  804ab5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804ab8:	8a 00                	mov    (%eax),%al
  804aba:	0f b6 c0             	movzbl %al,%eax
  804abd:	c1 e0 04             	shl    $0x4,%eax
  804ac0:	05 60 72 a4 00       	add    $0xa47260,%eax
  804ac5:	8b 10                	mov    (%eax),%edx
  804ac7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804aca:	89 50 02             	mov    %edx,0x2(%eax)
  804acd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804ad0:	8b 40 02             	mov    0x2(%eax),%eax
  804ad3:	85 c0                	test   %eax,%eax
  804ad5:	74 1a                	je     804af1 <realloc_block+0x12a>
  804ad7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804ada:	8a 00                	mov    (%eax),%al
  804adc:	0f b6 c0             	movzbl %al,%eax
  804adf:	c1 e0 04             	shl    $0x4,%eax
  804ae2:	05 60 72 a4 00       	add    $0xa47260,%eax
  804ae7:	8b 00                	mov    (%eax),%eax
  804ae9:	8b 55 e8             	mov    -0x18(%ebp),%edx
  804aec:	89 50 06             	mov    %edx,0x6(%eax)
  804aef:	eb 16                	jmp    804b07 <realloc_block+0x140>
  804af1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804af4:	8a 00                	mov    (%eax),%al
  804af6:	0f b6 c0             	movzbl %al,%eax
  804af9:	c1 e0 04             	shl    $0x4,%eax
  804afc:	8d 90 64 72 a4 00    	lea    0xa47264(%eax),%edx
  804b02:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804b05:	89 02                	mov    %eax,(%edx)
  804b07:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804b0a:	8a 00                	mov    (%eax),%al
  804b0c:	0f b6 c0             	movzbl %al,%eax
  804b0f:	c1 e0 04             	shl    $0x4,%eax
  804b12:	8d 90 60 72 a4 00    	lea    0xa47260(%eax),%edx
  804b18:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804b1b:	89 02                	mov    %eax,(%edx)
  804b1d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804b20:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804b27:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804b2a:	8a 00                	mov    (%eax),%al
  804b2c:	0f b6 c0             	movzbl %al,%eax
  804b2f:	89 c2                	mov    %eax,%edx
  804b31:	c1 e2 04             	shl    $0x4,%edx
  804b34:	81 c2 6c 72 a4 00    	add    $0xa4726c,%edx
  804b3a:	8b 12                	mov    (%edx),%edx
  804b3c:	42                   	inc    %edx
  804b3d:	c1 e0 04             	shl    $0x4,%eax
  804b40:	05 6c 72 a4 00       	add    $0xa4726c,%eax
  804b45:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  804b47:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804b4a:	8a 00                	mov    (%eax),%al
  804b4c:	3a 45 f7             	cmp    -0x9(%ebp),%al
  804b4f:	0f 87 08 ff ff ff    	ja     804a5d <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  804b55:	8b 45 08             	mov    0x8(%ebp),%eax
  804b58:	eb 57                	jmp    804bb1 <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  804b5a:	83 ec 0c             	sub    $0xc,%esp
  804b5d:	ff 75 0c             	pushl  0xc(%ebp)
  804b60:	e8 aa f8 ff ff       	call   80440f <alloc_block>
  804b65:	83 c4 10             	add    $0x10,%esp
  804b68:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  804b6b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  804b6f:	75 07                	jne    804b78 <realloc_block+0x1b1>
  804b71:	b8 00 00 00 00       	mov    $0x0,%eax
  804b76:	eb 39                	jmp    804bb1 <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  804b78:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804b7b:	8a 00                	mov    (%eax),%al
  804b7d:	0f b6 c0             	movzbl %al,%eax
  804b80:	ba 01 00 00 00       	mov    $0x1,%edx
  804b85:	88 c1                	mov    %al,%cl
  804b87:	d3 e2                	shl    %cl,%edx
  804b89:	89 d0                	mov    %edx,%eax
  804b8b:	83 e8 0a             	sub    $0xa,%eax
  804b8e:	83 ec 04             	sub    $0x4,%esp
  804b91:	50                   	push   %eax
  804b92:	ff 75 08             	pushl  0x8(%ebp)
  804b95:	ff 75 e4             	pushl  -0x1c(%ebp)
  804b98:	e8 6c e0 ff ff       	call   802c09 <memcpy>
  804b9d:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  804ba0:	83 ec 0c             	sub    $0xc,%esp
  804ba3:	ff 75 08             	pushl  0x8(%ebp)
  804ba6:	e8 ca fb ff ff       	call   804775 <free_block>
  804bab:	83 c4 10             	add    $0x10,%esp
	return newVA;
  804bae:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  804bb1:	c9                   	leave  
  804bb2:	c3                   	ret    
  804bb3:	90                   	nop

00804bb4 <__udivdi3>:
  804bb4:	55                   	push   %ebp
  804bb5:	57                   	push   %edi
  804bb6:	56                   	push   %esi
  804bb7:	53                   	push   %ebx
  804bb8:	83 ec 1c             	sub    $0x1c,%esp
  804bbb:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  804bbf:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  804bc3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804bc7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  804bcb:	89 ca                	mov    %ecx,%edx
  804bcd:	89 f8                	mov    %edi,%eax
  804bcf:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  804bd3:	85 f6                	test   %esi,%esi
  804bd5:	75 2d                	jne    804c04 <__udivdi3+0x50>
  804bd7:	39 cf                	cmp    %ecx,%edi
  804bd9:	77 65                	ja     804c40 <__udivdi3+0x8c>
  804bdb:	89 fd                	mov    %edi,%ebp
  804bdd:	85 ff                	test   %edi,%edi
  804bdf:	75 0b                	jne    804bec <__udivdi3+0x38>
  804be1:	b8 01 00 00 00       	mov    $0x1,%eax
  804be6:	31 d2                	xor    %edx,%edx
  804be8:	f7 f7                	div    %edi
  804bea:	89 c5                	mov    %eax,%ebp
  804bec:	31 d2                	xor    %edx,%edx
  804bee:	89 c8                	mov    %ecx,%eax
  804bf0:	f7 f5                	div    %ebp
  804bf2:	89 c1                	mov    %eax,%ecx
  804bf4:	89 d8                	mov    %ebx,%eax
  804bf6:	f7 f5                	div    %ebp
  804bf8:	89 cf                	mov    %ecx,%edi
  804bfa:	89 fa                	mov    %edi,%edx
  804bfc:	83 c4 1c             	add    $0x1c,%esp
  804bff:	5b                   	pop    %ebx
  804c00:	5e                   	pop    %esi
  804c01:	5f                   	pop    %edi
  804c02:	5d                   	pop    %ebp
  804c03:	c3                   	ret    
  804c04:	39 ce                	cmp    %ecx,%esi
  804c06:	77 28                	ja     804c30 <__udivdi3+0x7c>
  804c08:	0f bd fe             	bsr    %esi,%edi
  804c0b:	83 f7 1f             	xor    $0x1f,%edi
  804c0e:	75 40                	jne    804c50 <__udivdi3+0x9c>
  804c10:	39 ce                	cmp    %ecx,%esi
  804c12:	72 0a                	jb     804c1e <__udivdi3+0x6a>
  804c14:	3b 44 24 08          	cmp    0x8(%esp),%eax
  804c18:	0f 87 9e 00 00 00    	ja     804cbc <__udivdi3+0x108>
  804c1e:	b8 01 00 00 00       	mov    $0x1,%eax
  804c23:	89 fa                	mov    %edi,%edx
  804c25:	83 c4 1c             	add    $0x1c,%esp
  804c28:	5b                   	pop    %ebx
  804c29:	5e                   	pop    %esi
  804c2a:	5f                   	pop    %edi
  804c2b:	5d                   	pop    %ebp
  804c2c:	c3                   	ret    
  804c2d:	8d 76 00             	lea    0x0(%esi),%esi
  804c30:	31 ff                	xor    %edi,%edi
  804c32:	31 c0                	xor    %eax,%eax
  804c34:	89 fa                	mov    %edi,%edx
  804c36:	83 c4 1c             	add    $0x1c,%esp
  804c39:	5b                   	pop    %ebx
  804c3a:	5e                   	pop    %esi
  804c3b:	5f                   	pop    %edi
  804c3c:	5d                   	pop    %ebp
  804c3d:	c3                   	ret    
  804c3e:	66 90                	xchg   %ax,%ax
  804c40:	89 d8                	mov    %ebx,%eax
  804c42:	f7 f7                	div    %edi
  804c44:	31 ff                	xor    %edi,%edi
  804c46:	89 fa                	mov    %edi,%edx
  804c48:	83 c4 1c             	add    $0x1c,%esp
  804c4b:	5b                   	pop    %ebx
  804c4c:	5e                   	pop    %esi
  804c4d:	5f                   	pop    %edi
  804c4e:	5d                   	pop    %ebp
  804c4f:	c3                   	ret    
  804c50:	bd 20 00 00 00       	mov    $0x20,%ebp
  804c55:	89 eb                	mov    %ebp,%ebx
  804c57:	29 fb                	sub    %edi,%ebx
  804c59:	89 f9                	mov    %edi,%ecx
  804c5b:	d3 e6                	shl    %cl,%esi
  804c5d:	89 c5                	mov    %eax,%ebp
  804c5f:	88 d9                	mov    %bl,%cl
  804c61:	d3 ed                	shr    %cl,%ebp
  804c63:	89 e9                	mov    %ebp,%ecx
  804c65:	09 f1                	or     %esi,%ecx
  804c67:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  804c6b:	89 f9                	mov    %edi,%ecx
  804c6d:	d3 e0                	shl    %cl,%eax
  804c6f:	89 c5                	mov    %eax,%ebp
  804c71:	89 d6                	mov    %edx,%esi
  804c73:	88 d9                	mov    %bl,%cl
  804c75:	d3 ee                	shr    %cl,%esi
  804c77:	89 f9                	mov    %edi,%ecx
  804c79:	d3 e2                	shl    %cl,%edx
  804c7b:	8b 44 24 08          	mov    0x8(%esp),%eax
  804c7f:	88 d9                	mov    %bl,%cl
  804c81:	d3 e8                	shr    %cl,%eax
  804c83:	09 c2                	or     %eax,%edx
  804c85:	89 d0                	mov    %edx,%eax
  804c87:	89 f2                	mov    %esi,%edx
  804c89:	f7 74 24 0c          	divl   0xc(%esp)
  804c8d:	89 d6                	mov    %edx,%esi
  804c8f:	89 c3                	mov    %eax,%ebx
  804c91:	f7 e5                	mul    %ebp
  804c93:	39 d6                	cmp    %edx,%esi
  804c95:	72 19                	jb     804cb0 <__udivdi3+0xfc>
  804c97:	74 0b                	je     804ca4 <__udivdi3+0xf0>
  804c99:	89 d8                	mov    %ebx,%eax
  804c9b:	31 ff                	xor    %edi,%edi
  804c9d:	e9 58 ff ff ff       	jmp    804bfa <__udivdi3+0x46>
  804ca2:	66 90                	xchg   %ax,%ax
  804ca4:	8b 54 24 08          	mov    0x8(%esp),%edx
  804ca8:	89 f9                	mov    %edi,%ecx
  804caa:	d3 e2                	shl    %cl,%edx
  804cac:	39 c2                	cmp    %eax,%edx
  804cae:	73 e9                	jae    804c99 <__udivdi3+0xe5>
  804cb0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  804cb3:	31 ff                	xor    %edi,%edi
  804cb5:	e9 40 ff ff ff       	jmp    804bfa <__udivdi3+0x46>
  804cba:	66 90                	xchg   %ax,%ax
  804cbc:	31 c0                	xor    %eax,%eax
  804cbe:	e9 37 ff ff ff       	jmp    804bfa <__udivdi3+0x46>
  804cc3:	90                   	nop

00804cc4 <__umoddi3>:
  804cc4:	55                   	push   %ebp
  804cc5:	57                   	push   %edi
  804cc6:	56                   	push   %esi
  804cc7:	53                   	push   %ebx
  804cc8:	83 ec 1c             	sub    $0x1c,%esp
  804ccb:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  804ccf:	8b 74 24 34          	mov    0x34(%esp),%esi
  804cd3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804cd7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  804cdb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804cdf:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  804ce3:	89 f3                	mov    %esi,%ebx
  804ce5:	89 fa                	mov    %edi,%edx
  804ce7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804ceb:	89 34 24             	mov    %esi,(%esp)
  804cee:	85 c0                	test   %eax,%eax
  804cf0:	75 1a                	jne    804d0c <__umoddi3+0x48>
  804cf2:	39 f7                	cmp    %esi,%edi
  804cf4:	0f 86 a2 00 00 00    	jbe    804d9c <__umoddi3+0xd8>
  804cfa:	89 c8                	mov    %ecx,%eax
  804cfc:	89 f2                	mov    %esi,%edx
  804cfe:	f7 f7                	div    %edi
  804d00:	89 d0                	mov    %edx,%eax
  804d02:	31 d2                	xor    %edx,%edx
  804d04:	83 c4 1c             	add    $0x1c,%esp
  804d07:	5b                   	pop    %ebx
  804d08:	5e                   	pop    %esi
  804d09:	5f                   	pop    %edi
  804d0a:	5d                   	pop    %ebp
  804d0b:	c3                   	ret    
  804d0c:	39 f0                	cmp    %esi,%eax
  804d0e:	0f 87 ac 00 00 00    	ja     804dc0 <__umoddi3+0xfc>
  804d14:	0f bd e8             	bsr    %eax,%ebp
  804d17:	83 f5 1f             	xor    $0x1f,%ebp
  804d1a:	0f 84 ac 00 00 00    	je     804dcc <__umoddi3+0x108>
  804d20:	bf 20 00 00 00       	mov    $0x20,%edi
  804d25:	29 ef                	sub    %ebp,%edi
  804d27:	89 fe                	mov    %edi,%esi
  804d29:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804d2d:	89 e9                	mov    %ebp,%ecx
  804d2f:	d3 e0                	shl    %cl,%eax
  804d31:	89 d7                	mov    %edx,%edi
  804d33:	89 f1                	mov    %esi,%ecx
  804d35:	d3 ef                	shr    %cl,%edi
  804d37:	09 c7                	or     %eax,%edi
  804d39:	89 e9                	mov    %ebp,%ecx
  804d3b:	d3 e2                	shl    %cl,%edx
  804d3d:	89 14 24             	mov    %edx,(%esp)
  804d40:	89 d8                	mov    %ebx,%eax
  804d42:	d3 e0                	shl    %cl,%eax
  804d44:	89 c2                	mov    %eax,%edx
  804d46:	8b 44 24 08          	mov    0x8(%esp),%eax
  804d4a:	d3 e0                	shl    %cl,%eax
  804d4c:	89 44 24 04          	mov    %eax,0x4(%esp)
  804d50:	8b 44 24 08          	mov    0x8(%esp),%eax
  804d54:	89 f1                	mov    %esi,%ecx
  804d56:	d3 e8                	shr    %cl,%eax
  804d58:	09 d0                	or     %edx,%eax
  804d5a:	d3 eb                	shr    %cl,%ebx
  804d5c:	89 da                	mov    %ebx,%edx
  804d5e:	f7 f7                	div    %edi
  804d60:	89 d3                	mov    %edx,%ebx
  804d62:	f7 24 24             	mull   (%esp)
  804d65:	89 c6                	mov    %eax,%esi
  804d67:	89 d1                	mov    %edx,%ecx
  804d69:	39 d3                	cmp    %edx,%ebx
  804d6b:	0f 82 87 00 00 00    	jb     804df8 <__umoddi3+0x134>
  804d71:	0f 84 91 00 00 00    	je     804e08 <__umoddi3+0x144>
  804d77:	8b 54 24 04          	mov    0x4(%esp),%edx
  804d7b:	29 f2                	sub    %esi,%edx
  804d7d:	19 cb                	sbb    %ecx,%ebx
  804d7f:	89 d8                	mov    %ebx,%eax
  804d81:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804d85:	d3 e0                	shl    %cl,%eax
  804d87:	89 e9                	mov    %ebp,%ecx
  804d89:	d3 ea                	shr    %cl,%edx
  804d8b:	09 d0                	or     %edx,%eax
  804d8d:	89 e9                	mov    %ebp,%ecx
  804d8f:	d3 eb                	shr    %cl,%ebx
  804d91:	89 da                	mov    %ebx,%edx
  804d93:	83 c4 1c             	add    $0x1c,%esp
  804d96:	5b                   	pop    %ebx
  804d97:	5e                   	pop    %esi
  804d98:	5f                   	pop    %edi
  804d99:	5d                   	pop    %ebp
  804d9a:	c3                   	ret    
  804d9b:	90                   	nop
  804d9c:	89 fd                	mov    %edi,%ebp
  804d9e:	85 ff                	test   %edi,%edi
  804da0:	75 0b                	jne    804dad <__umoddi3+0xe9>
  804da2:	b8 01 00 00 00       	mov    $0x1,%eax
  804da7:	31 d2                	xor    %edx,%edx
  804da9:	f7 f7                	div    %edi
  804dab:	89 c5                	mov    %eax,%ebp
  804dad:	89 f0                	mov    %esi,%eax
  804daf:	31 d2                	xor    %edx,%edx
  804db1:	f7 f5                	div    %ebp
  804db3:	89 c8                	mov    %ecx,%eax
  804db5:	f7 f5                	div    %ebp
  804db7:	89 d0                	mov    %edx,%eax
  804db9:	e9 44 ff ff ff       	jmp    804d02 <__umoddi3+0x3e>
  804dbe:	66 90                	xchg   %ax,%ax
  804dc0:	89 c8                	mov    %ecx,%eax
  804dc2:	89 f2                	mov    %esi,%edx
  804dc4:	83 c4 1c             	add    $0x1c,%esp
  804dc7:	5b                   	pop    %ebx
  804dc8:	5e                   	pop    %esi
  804dc9:	5f                   	pop    %edi
  804dca:	5d                   	pop    %ebp
  804dcb:	c3                   	ret    
  804dcc:	3b 04 24             	cmp    (%esp),%eax
  804dcf:	72 06                	jb     804dd7 <__umoddi3+0x113>
  804dd1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804dd5:	77 0f                	ja     804de6 <__umoddi3+0x122>
  804dd7:	89 f2                	mov    %esi,%edx
  804dd9:	29 f9                	sub    %edi,%ecx
  804ddb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804ddf:	89 14 24             	mov    %edx,(%esp)
  804de2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804de6:	8b 44 24 04          	mov    0x4(%esp),%eax
  804dea:	8b 14 24             	mov    (%esp),%edx
  804ded:	83 c4 1c             	add    $0x1c,%esp
  804df0:	5b                   	pop    %ebx
  804df1:	5e                   	pop    %esi
  804df2:	5f                   	pop    %edi
  804df3:	5d                   	pop    %ebp
  804df4:	c3                   	ret    
  804df5:	8d 76 00             	lea    0x0(%esi),%esi
  804df8:	2b 04 24             	sub    (%esp),%eax
  804dfb:	19 fa                	sbb    %edi,%edx
  804dfd:	89 d1                	mov    %edx,%ecx
  804dff:	89 c6                	mov    %eax,%esi
  804e01:	e9 71 ff ff ff       	jmp    804d77 <__umoddi3+0xb3>
  804e06:	66 90                	xchg   %ax,%ax
  804e08:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804e0c:	72 ea                	jb     804df8 <__umoddi3+0x134>
  804e0e:	89 d9                	mov    %ebx,%ecx
  804e10:	e9 62 ff ff ff       	jmp    804d77 <__umoddi3+0xb3>
