
obj/user/tst_malloc_2:     file format elf32-i386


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
  800031:	e8 33 1d 00 00       	call   801d69 <libmain>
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
  800067:	e8 a8 3e 00 00       	call   803f14 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 eb 3e 00 00       	call   803f5f <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 8a 31 00 00       	call   803251 <malloc>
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
  8000df:	e8 30 3e 00 00       	call   803f14 <sys_calculate_free_frames>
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
  800125:	68 40 4e 80 00       	push   $0x804e40
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 af 21 00 00       	call   8022e0 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 26 3e 00 00       	call   803f5f <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 bc 4e 80 00       	push   $0x804ebc
  800150:	6a 0c                	push   $0xc
  800152:	e8 89 21 00 00       	call   8022e0 <cprintf_colored>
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
  800174:	e8 9b 3d 00 00       	call   803f14 <sys_calculate_free_frames>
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
  8001b9:	e8 56 3d 00 00       	call   803f14 <sys_calculate_free_frames>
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
  8001f8:	68 34 4f 80 00       	push   $0x804f34
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 dc 20 00 00       	call   8022e0 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 53 3d 00 00       	call   803f5f <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 c0 4f 80 00       	push   $0x804fc0
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 af 20 00 00       	call   8022e0 <cprintf_colored>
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
  800270:	e8 2a 40 00 00       	call   80429f <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 38 50 80 00       	push   $0x805038
  80028f:	6a 0c                	push   $0xc
  800291:	e8 4a 20 00 00       	call   8022e0 <cprintf_colored>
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
  8002ae:	e8 61 3c 00 00       	call   803f14 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 a4 3c 00 00       	call   803f5f <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 3c 31 00 00       	call   80340d <free>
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
  8002fc:	e8 5e 3c 00 00       	call   803f5f <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 70 50 80 00       	push   $0x805070
  800318:	6a 0c                	push   $0xc
  80031a:	e8 c1 1f 00 00       	call   8022e0 <cprintf_colored>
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
  8003b4:	68 bc 50 80 00       	push   $0x8050bc
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 20 1f 00 00       	call   8022e0 <cprintf_colored>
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
  8003d8:	e8 c2 3e 00 00       	call   80429f <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 f8 50 80 00       	push   $0x8050f8
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 e2 1e 00 00       	call   8022e0 <cprintf_colored>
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
  800414:	68 30 51 80 00       	push   $0x805130
  800419:	6a 03                	push   $0x3
  80041b:	e8 c0 1e 00 00       	call   8022e0 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 24 2e 00 00       	call   803251 <malloc>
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
  800479:	68 7c 51 80 00       	push   $0x80517c
  80047e:	6a 03                	push   $0x3
  800480:	e8 5b 1e 00 00       	call   8022e0 <cprintf_colored>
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
  800542:	68 ac 51 80 00       	push   $0x8051ac
  800547:	6a 0c                	push   $0xc
  800549:	e8 92 1d 00 00       	call   8022e0 <cprintf_colored>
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
  80061c:	68 ac 51 80 00       	push   $0x8051ac
  800621:	6a 0c                	push   $0xc
  800623:	e8 b8 1c 00 00       	call   8022e0 <cprintf_colored>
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
  8006f6:	68 ac 51 80 00       	push   $0x8051ac
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 de 1b 00 00       	call   8022e0 <cprintf_colored>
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
  8007d0:	68 ac 51 80 00       	push   $0x8051ac
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 04 1b 00 00       	call   8022e0 <cprintf_colored>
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
  8008aa:	68 ac 51 80 00       	push   $0x8051ac
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 2a 1a 00 00       	call   8022e0 <cprintf_colored>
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
  800984:	68 ac 51 80 00       	push   $0x8051ac
  800989:	6a 0c                	push   $0xc
  80098b:	e8 50 19 00 00       	call   8022e0 <cprintf_colored>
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
  800a82:	68 ac 51 80 00       	push   $0x8051ac
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 52 18 00 00       	call   8022e0 <cprintf_colored>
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
  800b80:	68 ac 51 80 00       	push   $0x8051ac
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 54 17 00 00       	call   8022e0 <cprintf_colored>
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
  800c7e:	68 ac 51 80 00       	push   $0x8051ac
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 56 16 00 00       	call   8022e0 <cprintf_colored>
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
  800d7c:	68 ac 51 80 00       	push   $0x8051ac
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 58 15 00 00       	call   8022e0 <cprintf_colored>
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
  800e69:	68 ac 51 80 00       	push   $0x8051ac
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 6b 14 00 00       	call   8022e0 <cprintf_colored>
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
  800f56:	68 ac 51 80 00       	push   $0x8051ac
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 7e 13 00 00       	call   8022e0 <cprintf_colored>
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
  801043:	68 ac 51 80 00       	push   $0x8051ac
  801048:	6a 0c                	push   $0xc
  80104a:	e8 91 12 00 00       	call   8022e0 <cprintf_colored>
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
  801066:	68 fe 51 80 00       	push   $0x8051fe
  80106b:	6a 03                	push   $0x3
  80106d:	e8 6e 12 00 00       	call   8022e0 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 72 a4 00 0d 	movl   $0xd,0xa47250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 89 2e 00 00       	call   803f14 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 c9 2e 00 00       	call   803f5f <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 8b 21 00 00       	call   803251 <malloc>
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
  8010f0:	68 1c 52 80 00       	push   $0x80521c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 e4 11 00 00       	call   8022e0 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 5b 2e 00 00       	call   803f5f <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 72 a4 00       	mov    0xa47250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 58 52 80 00       	push   $0x805258
  801121:	6a 0c                	push   $0xc
  801123:	e8 b8 11 00 00       	call   8022e0 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 e4 2d 00 00       	call   803f14 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 72 a4 00       	mov    0xa47250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 c8 52 80 00       	push   $0x8052c8
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 8c 11 00 00       	call   8022e0 <cprintf_colored>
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
  80117e:	e8 ce 20 00 00       	call   803251 <malloc>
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
  801225:	68 10 53 80 00       	push   $0x805310
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 af 10 00 00       	call   8022e0 <cprintf_colored>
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
  801256:	e8 44 30 00 00       	call   80429f <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 70 53 80 00       	push   $0x805370
  801275:	6a 0c                	push   $0xc
  801277:	e8 64 10 00 00       	call   8022e0 <cprintf_colored>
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
  801297:	e8 de 18 00 00       	call   802b7a <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 72 94 00 00 	movl   $0x0,0x947230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 58 2c 00 00       	call   803f14 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 9b 2c 00 00       	call   803f5f <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 b4 53 80 00       	push   $0x8053b4
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 ee 0f 00 00       	call   8022e0 <cprintf_colored>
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
  801339:	68 ec 53 80 00       	push   $0x8053ec
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 0b 54 80 00       	push   $0x80540b
  801348:	e8 98 0c 00 00       	call   801fe5 <_panic>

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
  801391:	68 28 54 80 00       	push   $0x805428
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 0b 54 80 00       	push   $0x80540b
  8013a0:	e8 40 0c 00 00       	call   801fe5 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 48 54 80 00       	push   $0x805448
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 2c 0f 00 00       	call   8022e0 <cprintf_colored>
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
  8013e3:	68 a0 54 80 00       	push   $0x8054a0
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 f1 0e 00 00       	call   8022e0 <cprintf_colored>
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
  801420:	68 ec 54 80 00       	push   $0x8054ec
  801425:	6a 03                	push   $0x3
  801427:	e8 b4 0e 00 00       	call   8022e0 <cprintf_colored>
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
  80149f:	68 2c 55 80 00       	push   $0x80552c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 35 0e 00 00       	call   8022e0 <cprintf_colored>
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
  80155a:	68 84 55 80 00       	push   $0x805584
  80155f:	6a 03                	push   $0x3
  801561:	e8 7a 0d 00 00       	call   8022e0 <cprintf_colored>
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
  8015fe:	68 ab 55 80 00       	push   $0x8055ab
  801603:	6a 0c                	push   $0xc
  801605:	e8 d6 0c 00 00       	call   8022e0 <cprintf_colored>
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
  80162b:	68 c0 55 80 00       	push   $0x8055c0
  801630:	6a 03                	push   $0x3
  801632:	e8 a9 0c 00 00       	call   8022e0 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 12 29 00 00       	call   803f5f <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 ec 55 80 00       	push   $0x8055ec
  801667:	6a 0c                	push   $0xc
  801669:	e8 72 0c 00 00       	call   8022e0 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 9b 28 00 00       	call   803f14 <sys_calculate_free_frames>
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
  8016cd:	68 58 56 80 00       	push   $0x805658
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 07 0c 00 00       	call   8022e0 <cprintf_colored>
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
#define sizeOfMetaData 8

extern volatile bool printStats;

void _main(void)
{
  8016ee:	55                   	push   %ebp
  8016ef:	89 e5                	mov    %esp,%ebp
  8016f1:	53                   	push   %ebx
  8016f2:	81 ec c4 00 00 00    	sub    $0xc4,%esp
	printStats = 0;
  8016f8:	c7 05 00 70 80 00 00 	movl   $0x0,0x807000
  8016ff:	00 00 00 
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  801702:	a1 38 72 94 00       	mov    0x947238,%eax
  801707:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  80170d:	a1 38 72 94 00       	mov    0x947238,%eax
  801712:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  801718:	39 c2                	cmp    %eax,%edx
  80171a:	72 14                	jb     801730 <_main+0x42>
			panic("InitialWSError1: Please increase the WS size");
  80171c:	83 ec 04             	sub    $0x4,%esp
  80171f:	68 b0 56 80 00       	push   $0x8056b0
  801724:	6a 16                	push   $0x16
  801726:	68 dd 56 80 00       	push   $0x8056dd
  80172b:	e8 b5 08 00 00       	call   801fe5 <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif

	//1. Alloc some spaces
	int eval = 0;
  801730:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	cprintf_colored(TEXT_cyan,"%~1. Alloc some spaces [50%]\n");
  801737:	83 ec 08             	sub    $0x8,%esp
  80173a:	68 f1 56 80 00       	push   $0x8056f1
  80173f:	6a 03                	push   $0x3
  801741:	e8 9a 0b 00 00       	call   8022e0 <cprintf_colored>
  801746:	83 c4 10             	add    $0x10,%esp
	{
		eval = initial_block_allocations();
  801749:	e8 36 fb ff ff       	call   801284 <initial_block_allocations>
  80174e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		eval = ROUNDUP(eval * 50 / 100, 5); //rescale
  801751:	c7 45 cc 05 00 00 00 	movl   $0x5,-0x34(%ebp)
  801758:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80175b:	89 d0                	mov    %edx,%eax
  80175d:	c1 e0 02             	shl    $0x2,%eax
  801760:	01 d0                	add    %edx,%eax
  801762:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801769:	01 d0                	add    %edx,%eax
  80176b:	01 c0                	add    %eax,%eax
  80176d:	89 c1                	mov    %eax,%ecx
  80176f:	b8 1f 85 eb 51       	mov    $0x51eb851f,%eax
  801774:	f7 e9                	imul   %ecx
  801776:	c1 fa 05             	sar    $0x5,%edx
  801779:	89 c8                	mov    %ecx,%eax
  80177b:	c1 f8 1f             	sar    $0x1f,%eax
  80177e:	29 c2                	sub    %eax,%edx
  801780:	89 d0                	mov    %edx,%eax
  801782:	89 c2                	mov    %eax,%edx
  801784:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801787:	01 d0                	add    %edx,%eax
  801789:	48                   	dec    %eax
  80178a:	89 45 c8             	mov    %eax,-0x38(%ebp)
  80178d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801790:	ba 00 00 00 00       	mov    $0x0,%edx
  801795:	f7 75 cc             	divl   -0x34(%ebp)
  801798:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80179b:	29 d0                	sub    %edx,%eax
  80179d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	//2. Fill-up the remaining pages using the 2KB block
	void *va;
	int is_correct;
	cprintf_colored(TEXT_cyan,"%~2. Fill-up the remaining pages using the 2KB block [15%]\n");
  8017a0:	83 ec 08             	sub    $0x8,%esp
  8017a3:	68 10 57 80 00       	push   $0x805710
  8017a8:	6a 03                	push   $0x3
  8017aa:	e8 31 0b 00 00       	call   8022e0 <cprintf_colored>
  8017af:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  8017b2:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int freeFrames = (int)sys_calculate_free_frames() ;
  8017b9:	e8 56 27 00 00       	call   803f14 <sys_calculate_free_frames>
  8017be:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8017c1:	e8 99 27 00 00       	call   803f5f <sys_pf_calculate_allocated_pages>
  8017c6:	89 45 c0             	mov    %eax,-0x40(%ebp)
		int remainPagesInWS = myEnv->page_WS_max_size - LIST_SIZE(&(myEnv->page_WS_active_list)) ;
  8017c9:	a1 38 72 94 00       	mov    0x947238,%eax
  8017ce:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8017d4:	a1 38 72 94 00       	mov    0x947238,%eax
  8017d9:	8b 80 90 00 00 00    	mov    0x90(%eax),%eax
  8017df:	29 c2                	sub    %eax,%edx
  8017e1:	89 d0                	mov    %edx,%eax
  8017e3:	89 45 bc             	mov    %eax,-0x44(%ebp)
		int requiredNumOf2KBBlks = MIN(remainPagesInWS, ((USER_HEAP_MAX-USER_HEAP_START)/PAGE_SIZE - numOfAllocPages)) * 2;
  8017e6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8017e9:	89 45 b8             	mov    %eax,-0x48(%ebp)
  8017ec:	a1 30 72 94 00       	mov    0x947230,%eax
  8017f1:	ba 00 00 02 00       	mov    $0x20000,%edx
  8017f6:	29 c2                	sub    %eax,%edx
  8017f8:	89 d0                	mov    %edx,%eax
  8017fa:	89 45 b4             	mov    %eax,-0x4c(%ebp)
  8017fd:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801800:	8b 55 b4             	mov    -0x4c(%ebp),%edx
  801803:	39 d0                	cmp    %edx,%eax
  801805:	76 02                	jbe    801809 <_main+0x11b>
  801807:	89 d0                	mov    %edx,%eax
  801809:	01 c0                	add    %eax,%eax
  80180b:	89 45 b0             	mov    %eax,-0x50(%ebp)
		int curIndex = BUDDY_UPPER_LEVEL;
  80180e:	c7 45 ac 0b 00 00 00 	movl   $0xb,-0x54(%ebp)
		int curSize = DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE;
  801815:	c7 45 a8 f6 07 00 00 	movl   $0x7f6,-0x58(%ebp)
		//allocate the remaining 2KB block from last level
		{
			va = malloc(curSize);
  80181c:	8b 45 a8             	mov    -0x58(%ebp),%eax
  80181f:	83 ec 0c             	sub    $0xc,%esp
  801822:	50                   	push   %eax
  801823:	e8 29 1a 00 00       	call   803251 <malloc>
  801828:	83 c4 10             	add    $0x10,%esp
  80182b:	89 45 a4             	mov    %eax,-0x5c(%ebp)
		}
		numOfAllocBlocksPerSize[curIndex]++ ;
  80182e:	8b 45 ac             	mov    -0x54(%ebp),%eax
  801831:	8b 04 85 00 72 94 00 	mov    0x947200(,%eax,4),%eax
  801838:	8d 50 01             	lea    0x1(%eax),%edx
  80183b:	8b 45 ac             	mov    -0x54(%ebp),%eax
  80183e:	89 14 85 00 72 94 00 	mov    %edx,0x947200(,%eax,4)
		//Fill-up the remaining pages in WS with 2KB alloc's
		{
			//malloc((USER_HEAP_MAX-USER_HEAP_START) - numOfAllocPages*PAGE_SIZE);
		}
		uint32 currentVA = USER_HEAP_START + numOfAllocPages*PAGE_SIZE ;
  801845:	a1 30 72 94 00       	mov    0x947230,%eax
  80184a:	c1 e0 0c             	shl    $0xc,%eax
  80184d:	05 00 00 00 80       	add    $0x80000000,%eax
  801852:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int progressBarStep = requiredNumOf2KBBlks / 20 ;
  801855:	8b 4d b0             	mov    -0x50(%ebp),%ecx
  801858:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80185d:	f7 e9                	imul   %ecx
  80185f:	c1 fa 03             	sar    $0x3,%edx
  801862:	89 c8                	mov    %ecx,%eax
  801864:	c1 f8 1f             	sar    $0x1f,%eax
  801867:	29 c2                	sub    %eax,%edx
  801869:	89 d0                	mov    %edx,%eax
  80186b:	89 45 a0             	mov    %eax,-0x60(%ebp)
		cprintf("%~\n\n>>>>>>>>>>>requiredNumOf2KBBlks = %d\n20#: ", requiredNumOf2KBBlks);
  80186e:	83 ec 08             	sub    $0x8,%esp
  801871:	ff 75 b0             	pushl  -0x50(%ebp)
  801874:	68 4c 57 80 00       	push   $0x80574c
  801879:	e8 35 0a 00 00       	call   8022b3 <cprintf>
  80187e:	83 c4 10             	add    $0x10,%esp
		for (int i = 1; i <= requiredNumOf2KBBlks; ++i)
  801881:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
  801888:	e9 b2 00 00 00       	jmp    80193f <_main+0x251>
		{
			if (i % progressBarStep == 0)
  80188d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801890:	99                   	cltd   
  801891:	f7 7d a0             	idivl  -0x60(%ebp)
  801894:	89 d0                	mov    %edx,%eax
  801896:	85 c0                	test   %eax,%eax
  801898:	75 10                	jne    8018aa <_main+0x1bc>
				cprintf("%~#");
  80189a:	83 ec 0c             	sub    $0xc,%esp
  80189d:	68 7b 57 80 00       	push   $0x80577b
  8018a2:	e8 0c 0a 00 00       	call   8022b3 <cprintf>
  8018a7:	83 c4 10             	add    $0x10,%esp
			//allocate a new block with the curSize
			{
				va = malloc(curSize);
  8018aa:	8b 45 a8             	mov    -0x58(%ebp),%eax
  8018ad:	83 ec 0c             	sub    $0xc,%esp
  8018b0:	50                   	push   %eax
  8018b1:	e8 9b 19 00 00       	call   803251 <malloc>
  8018b6:	83 c4 10             	add    $0x10,%esp
  8018b9:	89 45 a4             	mov    %eax,-0x5c(%ebp)
			}
			numOfAllocBlocksPerSize[curIndex]++ ;
  8018bc:	8b 45 ac             	mov    -0x54(%ebp),%eax
  8018bf:	8b 04 85 00 72 94 00 	mov    0x947200(,%eax,4),%eax
  8018c6:	8d 50 01             	lea    0x1(%eax),%edx
  8018c9:	8b 45 ac             	mov    -0x54(%ebp),%eax
  8018cc:	89 14 85 00 72 94 00 	mov    %edx,0x947200(,%eax,4)

			uint32 expectedVA = currentVA ;
  8018d3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018d6:	89 45 9c             	mov    %eax,-0x64(%ebp)
			if (is_correct && ROUNDDOWN((uint32)va, PAGE_SIZE) != expectedVA)
  8018d9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8018dd:	74 41                	je     801920 <_main+0x232>
  8018df:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  8018e2:	89 45 98             	mov    %eax,-0x68(%ebp)
  8018e5:	8b 45 98             	mov    -0x68(%ebp),%eax
  8018e8:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8018ed:	3b 45 9c             	cmp    -0x64(%ebp),%eax
  8018f0:	74 2e                	je     801920 <_main+0x232>
			{
				is_correct = 0;
  8018f2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
				cprintf_colored(TEXT_TESTERR_CLR, "Block Alloc #2.%d: WRONG! VA is not correct. Expected VA = %x, Actual VA = %x\n", i, expectedVA, ROUNDDOWN((uint32)va, PAGE_SIZE));
  8018f9:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  8018fc:	89 45 94             	mov    %eax,-0x6c(%ebp)
  8018ff:	8b 45 94             	mov    -0x6c(%ebp),%eax
  801902:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801907:	83 ec 0c             	sub    $0xc,%esp
  80190a:	50                   	push   %eax
  80190b:	ff 75 9c             	pushl  -0x64(%ebp)
  80190e:	ff 75 e8             	pushl  -0x18(%ebp)
  801911:	68 80 57 80 00       	push   $0x805780
  801916:	6a 0c                	push   $0xc
  801918:	e8 c3 09 00 00       	call   8022e0 <cprintf_colored>
  80191d:	83 c4 20             	add    $0x20,%esp
			}
			if (i%2 == 0)
  801920:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801923:	83 e0 01             	and    $0x1,%eax
  801926:	85 c0                	test   %eax,%eax
  801928:	75 12                	jne    80193c <_main+0x24e>
			{
				numOfAllocPages++;
  80192a:	a1 30 72 94 00       	mov    0x947230,%eax
  80192f:	40                   	inc    %eax
  801930:	a3 30 72 94 00       	mov    %eax,0x947230
				currentVA += PAGE_SIZE;
  801935:	81 45 ec 00 10 00 00 	addl   $0x1000,-0x14(%ebp)
			//malloc((USER_HEAP_MAX-USER_HEAP_START) - numOfAllocPages*PAGE_SIZE);
		}
		uint32 currentVA = USER_HEAP_START + numOfAllocPages*PAGE_SIZE ;
		int progressBarStep = requiredNumOf2KBBlks / 20 ;
		cprintf("%~\n\n>>>>>>>>>>>requiredNumOf2KBBlks = %d\n20#: ", requiredNumOf2KBBlks);
		for (int i = 1; i <= requiredNumOf2KBBlks; ++i)
  80193c:	ff 45 e8             	incl   -0x18(%ebp)
  80193f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801942:	3b 45 b0             	cmp    -0x50(%ebp),%eax
  801945:	0f 8e 42 ff ff ff    	jle    80188d <_main+0x19f>
			{
				numOfAllocPages++;
				currentVA += PAGE_SIZE;
			}
		}
		cprintf("%~\n");
  80194b:	83 ec 0c             	sub    $0xc,%esp
  80194e:	68 cf 57 80 00       	push   $0x8057cf
  801953:	e8 5b 09 00 00       	call   8022b3 <cprintf>
  801958:	83 c4 10             	add    $0x10,%esp
		//Fill-up the remaining pages in UHEAP with one BIG alloc
		uint32 oneBigAllocSize = (USER_HEAP_MAX-USER_HEAP_START) - numOfAllocPages*PAGE_SIZE ;
  80195b:	a1 30 72 94 00       	mov    0x947230,%eax
  801960:	c1 e0 0c             	shl    $0xc,%eax
  801963:	ba 00 00 00 20       	mov    $0x20000000,%edx
  801968:	29 c2                	sub    %eax,%edx
  80196a:	89 d0                	mov    %edx,%eax
  80196c:	89 45 90             	mov    %eax,-0x70(%ebp)
		{
			malloc(oneBigAllocSize);
  80196f:	83 ec 0c             	sub    $0xc,%esp
  801972:	ff 75 90             	pushl  -0x70(%ebp)
  801975:	e8 d7 18 00 00       	call   803251 <malloc>
  80197a:	83 c4 10             	add    $0x10,%esp
		}
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  80197d:	e8 dd 25 00 00       	call   803f5f <sys_pf_calculate_allocated_pages>
  801982:	89 45 8c             	mov    %eax,-0x74(%ebp)
		if ((usedDiskPagesBefore - usedDiskPagesAfter) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801985:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801988:	3b 45 8c             	cmp    -0x74(%ebp),%eax
  80198b:	74 19                	je     8019a6 <_main+0x2b8>
  80198d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801994:	83 ec 08             	sub    $0x8,%esp
  801997:	68 ec 55 80 00       	push   $0x8055ec
  80199c:	6a 0c                	push   $0xc
  80199e:	e8 3d 09 00 00       	call   8022e0 <cprintf_colored>
  8019a3:	83 c4 10             	add    $0x10,%esp

		if (is_correct) eval += 10;
  8019a6:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8019aa:	74 04                	je     8019b0 <_main+0x2c2>
  8019ac:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		is_correct = 1;
  8019b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	}

	//3: Allocate the single remaining block from each level*/
	cprintf_colored(TEXT_cyan, "%~\n3: Allocate the single remaining block from each level\n\n") ;
  8019b7:	83 ec 08             	sub    $0x8,%esp
  8019ba:	68 d4 57 80 00       	push   $0x8057d4
  8019bf:	6a 03                	push   $0x3
  8019c1:	e8 1a 09 00 00       	call   8022e0 <cprintf_colored>
  8019c6:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  8019c9:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int freeFrames = (int)sys_calculate_free_frames() ;
  8019d0:	e8 3f 25 00 00       	call   803f14 <sys_calculate_free_frames>
  8019d5:	89 45 88             	mov    %eax,-0x78(%ebp)
		int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8019d8:	e8 82 25 00 00       	call   803f5f <sys_pf_calculate_allocated_pages>
  8019dd:	89 45 84             	mov    %eax,-0x7c(%ebp)
		uint32 expectedVA = USER_HEAP_START ;
  8019e0:	c7 45 e4 00 00 00 80 	movl   $0x80000000,-0x1c(%ebp)
		for (int l = BUDDY_LOWER_LEVEL; l < BUDDY_UPPER_LEVEL; ++l) //block from last level already allocated in prev step
  8019e7:	c7 45 e0 04 00 00 00 	movl   $0x4,-0x20(%ebp)
  8019ee:	e9 94 00 00 00       	jmp    801a87 <_main+0x399>
		{
			int curSize = BLOCK_SIZE(l) - META_DATA_SIZE ;
  8019f3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019f6:	ba 01 00 00 00       	mov    $0x1,%edx
  8019fb:	88 c1                	mov    %al,%cl
  8019fd:	d3 e2                	shl    %cl,%edx
  8019ff:	89 d0                	mov    %edx,%eax
  801a01:	83 e8 0a             	sub    $0xa,%eax
  801a04:	89 45 80             	mov    %eax,-0x80(%ebp)
			//allocate a new block with the curSize
			{
				va = malloc(curSize);
  801a07:	8b 45 80             	mov    -0x80(%ebp),%eax
  801a0a:	83 ec 0c             	sub    $0xc,%esp
  801a0d:	50                   	push   %eax
  801a0e:	e8 3e 18 00 00       	call   803251 <malloc>
  801a13:	83 c4 10             	add    $0x10,%esp
  801a16:	89 45 a4             	mov    %eax,-0x5c(%ebp)
			}

			numOfAllocBlocksPerSize[l]++ ;
  801a19:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a1c:	8b 04 85 00 72 94 00 	mov    0x947200(,%eax,4),%eax
  801a23:	8d 50 01             	lea    0x1(%eax),%edx
  801a26:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a29:	89 14 85 00 72 94 00 	mov    %edx,0x947200(,%eax,4)

			expectedVA += PAGE_SIZE;
  801a30:	81 45 e4 00 10 00 00 	addl   $0x1000,-0x1c(%ebp)
			if (is_correct && ROUNDDOWN((uint32)va, PAGE_SIZE) != expectedVA)
  801a37:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801a3b:	74 47                	je     801a84 <_main+0x396>
  801a3d:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  801a40:	89 85 7c ff ff ff    	mov    %eax,-0x84(%ebp)
  801a46:	8b 85 7c ff ff ff    	mov    -0x84(%ebp),%eax
  801a4c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801a51:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a54:	74 2e                	je     801a84 <_main+0x396>
			{
				is_correct = 0;
  801a56:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
				cprintf_colored(TEXT_TESTERR_CLR, "%~Block Alloc #3: WRONG! VA is not correct. Expected VA = %x, Actual VA = %x\n",  expectedVA, ROUNDDOWN((uint32)va, PAGE_SIZE));
  801a5d:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  801a60:	89 85 78 ff ff ff    	mov    %eax,-0x88(%ebp)
  801a66:	8b 85 78 ff ff ff    	mov    -0x88(%ebp),%eax
  801a6c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801a71:	50                   	push   %eax
  801a72:	ff 75 e4             	pushl  -0x1c(%ebp)
  801a75:	68 10 58 80 00       	push   $0x805810
  801a7a:	6a 0c                	push   $0xc
  801a7c:	e8 5f 08 00 00       	call   8022e0 <cprintf_colored>
  801a81:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
		int freeFrames = (int)sys_calculate_free_frames() ;
		int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
		uint32 expectedVA = USER_HEAP_START ;
		for (int l = BUDDY_LOWER_LEVEL; l < BUDDY_UPPER_LEVEL; ++l) //block from last level already allocated in prev step
  801a84:	ff 45 e0             	incl   -0x20(%ebp)
  801a87:	83 7d e0 0a          	cmpl   $0xa,-0x20(%ebp)
  801a8b:	0f 8e 62 ff ff ff    	jle    8019f3 <_main+0x305>
			{
				is_correct = 0;
				cprintf_colored(TEXT_TESTERR_CLR, "%~Block Alloc #3: WRONG! VA is not correct. Expected VA = %x, Actual VA = %x\n",  expectedVA, ROUNDDOWN((uint32)va, PAGE_SIZE));
			}
		}
		int expectedNumOfAllocPages = 0;
  801a91:	c7 85 74 ff ff ff 00 	movl   $0x0,-0x8c(%ebp)
  801a98:	00 00 00 
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801a9b:	e8 bf 24 00 00       	call   803f5f <sys_pf_calculate_allocated_pages>
  801aa0:	89 85 70 ff ff ff    	mov    %eax,-0x90(%ebp)
		if ((usedDiskPagesBefore - usedDiskPagesAfter) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801aa6:	8b 45 84             	mov    -0x7c(%ebp),%eax
  801aa9:	3b 85 70 ff ff ff    	cmp    -0x90(%ebp),%eax
  801aaf:	74 19                	je     801aca <_main+0x3dc>
  801ab1:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801ab8:	83 ec 08             	sub    $0x8,%esp
  801abb:	68 60 58 80 00       	push   $0x805860
  801ac0:	6a 0c                	push   $0xc
  801ac2:	e8 19 08 00 00       	call   8022e0 <cprintf_colored>
  801ac7:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) != expectedNumOfAllocPages) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Wrong allocation: invalid number of allocated pages! Expected = %d, Actual = %d\n", expectedNumOfAllocPages, freeFrames - sys_calculate_free_frames()); }
  801aca:	8b 5d 88             	mov    -0x78(%ebp),%ebx
  801acd:	e8 42 24 00 00       	call   803f14 <sys_calculate_free_frames>
  801ad2:	29 c3                	sub    %eax,%ebx
  801ad4:	89 da                	mov    %ebx,%edx
  801ad6:	8b 85 74 ff ff ff    	mov    -0x8c(%ebp),%eax
  801adc:	39 c2                	cmp    %eax,%edx
  801ade:	74 29                	je     801b09 <_main+0x41b>
  801ae0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801ae7:	8b 5d 88             	mov    -0x78(%ebp),%ebx
  801aea:	e8 25 24 00 00       	call   803f14 <sys_calculate_free_frames>
  801aef:	29 c3                	sub    %eax,%ebx
  801af1:	89 d8                	mov    %ebx,%eax
  801af3:	50                   	push   %eax
  801af4:	ff b5 74 ff ff ff    	pushl  -0x8c(%ebp)
  801afa:	68 cc 58 80 00       	push   $0x8058cc
  801aff:	6a 0c                	push   $0xc
  801b01:	e8 da 07 00 00       	call   8022e0 <cprintf_colored>
  801b06:	83 c4 10             	add    $0x10,%esp
		if (is_correct) eval += 10;
  801b09:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801b0d:	74 04                	je     801b13 <_main+0x425>
  801b0f:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
	}

	//4. Run out-of-heap memory
	cprintf_colored(TEXT_cyan,"%~4. Run out-of-heap memory [15%]\n");
  801b13:	83 ec 08             	sub    $0x8,%esp
  801b16:	68 20 59 80 00       	push   $0x805920
  801b1b:	6a 03                	push   $0x3
  801b1d:	e8 be 07 00 00       	call   8022e0 <cprintf_colored>
  801b22:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  801b25:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int freeFrames = (int)sys_calculate_free_frames() ;
  801b2c:	e8 e3 23 00 00       	call   803f14 <sys_calculate_free_frames>
  801b31:	89 85 6c ff ff ff    	mov    %eax,-0x94(%ebp)
		int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  801b37:	e8 23 24 00 00       	call   803f5f <sys_pf_calculate_allocated_pages>
  801b3c:	89 85 68 ff ff ff    	mov    %eax,-0x98(%ebp)
		for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801b42:	c7 45 dc 04 00 00 00 	movl   $0x4,-0x24(%ebp)
  801b49:	e9 8c 00 00 00       	jmp    801bda <_main+0x4ec>
		{
			int curSize = BLOCK_SIZE(l) - META_DATA_SIZE ;
  801b4e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b51:	ba 01 00 00 00       	mov    $0x1,%edx
  801b56:	88 c1                	mov    %al,%cl
  801b58:	d3 e2                	shl    %cl,%edx
  801b5a:	89 d0                	mov    %edx,%eax
  801b5c:	83 e8 0a             	sub    $0xa,%eax
  801b5f:	89 85 64 ff ff ff    	mov    %eax,-0x9c(%ebp)
			//allocate a new block with the curSize
			{
				va = malloc(curSize);
  801b65:	8b 85 64 ff ff ff    	mov    -0x9c(%ebp),%eax
  801b6b:	83 ec 0c             	sub    $0xc,%esp
  801b6e:	50                   	push   %eax
  801b6f:	e8 dd 16 00 00       	call   803251 <malloc>
  801b74:	83 c4 10             	add    $0x10,%esp
  801b77:	89 45 a4             	mov    %eax,-0x5c(%ebp)
			}
			//cprintf("va = kmalloc(%d) => %x\n", curSize, va);
			uint32 expectedVA = 0;
  801b7a:	c7 85 60 ff ff ff 00 	movl   $0x0,-0xa0(%ebp)
  801b81:	00 00 00 
			if (is_correct && ROUNDDOWN((uint32)va, PAGE_SIZE) != expectedVA)
  801b84:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801b88:	74 4d                	je     801bd7 <_main+0x4e9>
  801b8a:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  801b8d:	89 85 5c ff ff ff    	mov    %eax,-0xa4(%ebp)
  801b93:	8b 85 5c ff ff ff    	mov    -0xa4(%ebp),%eax
  801b99:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801b9e:	3b 85 60 ff ff ff    	cmp    -0xa0(%ebp),%eax
  801ba4:	74 31                	je     801bd7 <_main+0x4e9>
			{
				is_correct = 0;
  801ba6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
				cprintf_colored(TEXT_TESTERR_CLR, "%~Block Alloc #4: WRONG! VA is not correct. Expected VA = %x, Actual VA = %x\n",  expectedVA, ROUNDDOWN((uint32)va, PAGE_SIZE));
  801bad:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  801bb0:	89 85 58 ff ff ff    	mov    %eax,-0xa8(%ebp)
  801bb6:	8b 85 58 ff ff ff    	mov    -0xa8(%ebp),%eax
  801bbc:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801bc1:	50                   	push   %eax
  801bc2:	ff b5 60 ff ff ff    	pushl  -0xa0(%ebp)
  801bc8:	68 44 59 80 00       	push   $0x805944
  801bcd:	6a 0c                	push   $0xc
  801bcf:	e8 0c 07 00 00       	call   8022e0 <cprintf_colored>
  801bd4:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_cyan,"%~4. Run out-of-heap memory [15%]\n");
	{
		is_correct = 1;
		int freeFrames = (int)sys_calculate_free_frames() ;
		int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
		for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801bd7:	ff 45 dc             	incl   -0x24(%ebp)
  801bda:	83 7d dc 0b          	cmpl   $0xb,-0x24(%ebp)
  801bde:	0f 8e 6a ff ff ff    	jle    801b4e <_main+0x460>
				is_correct = 0;
				cprintf_colored(TEXT_TESTERR_CLR, "%~Block Alloc #4: WRONG! VA is not correct. Expected VA = %x, Actual VA = %x\n",  expectedVA, ROUNDDOWN((uint32)va, PAGE_SIZE));
			}
		}

		int expectedNumOfAllocPages = 0;
  801be4:	c7 85 54 ff ff ff 00 	movl   $0x0,-0xac(%ebp)
  801beb:	00 00 00 
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801bee:	e8 6c 23 00 00       	call   803f5f <sys_pf_calculate_allocated_pages>
  801bf3:	89 85 50 ff ff ff    	mov    %eax,-0xb0(%ebp)
		if ((usedDiskPagesBefore - usedDiskPagesAfter) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801bf9:	8b 85 68 ff ff ff    	mov    -0x98(%ebp),%eax
  801bff:	3b 85 50 ff ff ff    	cmp    -0xb0(%ebp),%eax
  801c05:	74 19                	je     801c20 <_main+0x532>
  801c07:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c0e:	83 ec 08             	sub    $0x8,%esp
  801c11:	68 ec 55 80 00       	push   $0x8055ec
  801c16:	6a 0c                	push   $0xc
  801c18:	e8 c3 06 00 00       	call   8022e0 <cprintf_colored>
  801c1d:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) != expectedNumOfAllocPages) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Wrong allocation: invalid number of allocated pages! Expected = %d, Actual = %d\n", expectedNumOfAllocPages, freeFrames - sys_calculate_free_frames()); }
  801c20:	8b 9d 6c ff ff ff    	mov    -0x94(%ebp),%ebx
  801c26:	e8 e9 22 00 00       	call   803f14 <sys_calculate_free_frames>
  801c2b:	29 c3                	sub    %eax,%ebx
  801c2d:	89 da                	mov    %ebx,%edx
  801c2f:	8b 85 54 ff ff ff    	mov    -0xac(%ebp),%eax
  801c35:	39 c2                	cmp    %eax,%edx
  801c37:	74 2c                	je     801c65 <_main+0x577>
  801c39:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c40:	8b 9d 6c ff ff ff    	mov    -0x94(%ebp),%ebx
  801c46:	e8 c9 22 00 00       	call   803f14 <sys_calculate_free_frames>
  801c4b:	29 c3                	sub    %eax,%ebx
  801c4d:	89 d8                	mov    %ebx,%eax
  801c4f:	50                   	push   %eax
  801c50:	ff b5 54 ff ff ff    	pushl  -0xac(%ebp)
  801c56:	68 94 59 80 00       	push   $0x805994
  801c5b:	6a 0c                	push   $0xc
  801c5d:	e8 7e 06 00 00       	call   8022e0 <cprintf_colored>
  801c62:	83 c4 10             	add    $0x10,%esp
		if (is_correct) eval += 20;
  801c65:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801c69:	74 04                	je     801c6f <_main+0x581>
  801c6b:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
	}

	//5. Check Permissions
	cprintf_colored(TEXT_cyan,"%~\n5. Check permissions of allocated spaces in BLOCK ALLOCATOR [10%]\n");
  801c6f:	83 ec 08             	sub    $0x8,%esp
  801c72:	68 e8 59 80 00       	push   $0x8059e8
  801c77:	6a 03                	push   $0x3
  801c79:	e8 62 06 00 00       	call   8022e0 <cprintf_colored>
  801c7e:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  801c81:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		uint32 lastAllocAddress = (uint32)ptr_allocations[8] + 2*Mega ;
  801c88:	a1 40 70 80 00       	mov    0x807040,%eax
  801c8d:	05 00 00 20 00       	add    $0x200000,%eax
  801c92:	89 85 4c ff ff ff    	mov    %eax,-0xb4(%ebp)
		uint64 va;
		uint32 endVA = 	USER_HEAP_START + numOfAllocPages*PAGE_SIZE ;
  801c98:	a1 30 72 94 00       	mov    0x947230,%eax
  801c9d:	c1 e0 0c             	shl    $0xc,%eax
  801ca0:	05 00 00 00 80       	add    $0x80000000,%eax
  801ca5:	89 85 48 ff ff ff    	mov    %eax,-0xb8(%ebp)

		for (va = USER_HEAP_START; va < endVA; va+=PAGE_SIZE)
  801cab:	c7 45 d0 00 00 00 80 	movl   $0x80000000,-0x30(%ebp)
  801cb2:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
  801cb9:	eb 6b                	jmp    801d26 <_main+0x638>
		{
			unsigned int * table;
			uint32 perm = vpt[VPN(va)] & 0xFFF;
  801cbb:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801cbe:	c1 e8 0c             	shr    $0xc,%eax
  801cc1:	8b 04 85 00 00 40 ef 	mov    -0x10c00000(,%eax,4),%eax
  801cc8:	25 ff 0f 00 00       	and    $0xfff,%eax
  801ccd:	89 85 44 ff ff ff    	mov    %eax,-0xbc(%ebp)
			if ((perm & PERM_USER) != PERM_USER || (perm & PERM_WRITEABLE) != PERM_WRITEABLE || (perm & PERM_UHPAGE) != PERM_UHPAGE)
  801cd3:	8b 85 44 ff ff ff    	mov    -0xbc(%ebp),%eax
  801cd9:	83 e0 04             	and    $0x4,%eax
  801cdc:	85 c0                	test   %eax,%eax
  801cde:	74 1c                	je     801cfc <_main+0x60e>
  801ce0:	8b 85 44 ff ff ff    	mov    -0xbc(%ebp),%eax
  801ce6:	83 e0 02             	and    $0x2,%eax
  801ce9:	85 c0                	test   %eax,%eax
  801ceb:	74 0f                	je     801cfc <_main+0x60e>
  801ced:	8b 85 44 ff ff ff    	mov    -0xbc(%ebp),%eax
  801cf3:	25 00 04 00 00       	and    $0x400,%eax
  801cf8:	85 c0                	test   %eax,%eax
  801cfa:	75 1f                	jne    801d1b <_main+0x62d>
			{
				if (is_correct)
  801cfc:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801d00:	74 19                	je     801d1b <_main+0x62d>
				{
					is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Block Alloc #5: Wrong permissions: pages should be mapped with user permission, writeable & marked as user heap\n");
  801d02:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801d09:	83 ec 08             	sub    $0x8,%esp
  801d0c:	68 30 5a 80 00       	push   $0x805a30
  801d11:	6a 0c                	push   $0xc
  801d13:	e8 c8 05 00 00       	call   8022e0 <cprintf_colored>
  801d18:	83 c4 10             	add    $0x10,%esp
		is_correct = 1;
		uint32 lastAllocAddress = (uint32)ptr_allocations[8] + 2*Mega ;
		uint64 va;
		uint32 endVA = 	USER_HEAP_START + numOfAllocPages*PAGE_SIZE ;

		for (va = USER_HEAP_START; va < endVA; va+=PAGE_SIZE)
  801d1b:	81 45 d0 00 10 00 00 	addl   $0x1000,-0x30(%ebp)
  801d22:	83 55 d4 00          	adcl   $0x0,-0x2c(%ebp)
  801d26:	8b 85 48 ff ff ff    	mov    -0xb8(%ebp),%eax
  801d2c:	ba 00 00 00 00       	mov    $0x0,%edx
  801d31:	3b 55 d4             	cmp    -0x2c(%ebp),%edx
  801d34:	77 85                	ja     801cbb <_main+0x5cd>
  801d36:	3b 55 d4             	cmp    -0x2c(%ebp),%edx
  801d39:	72 09                	jb     801d44 <_main+0x656>
  801d3b:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801d3e:	0f 87 77 ff ff ff    	ja     801cbb <_main+0x5cd>
				{
					is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Block Alloc #5: Wrong permissions: pages should be mapped with user permission, writeable & marked as user heap\n");
				}
			}
		}
		if (is_correct) eval += 10;
  801d44:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801d48:	74 04                	je     801d4e <_main+0x660>
  801d4a:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
	}

	cprintf_colored(TEXT_light_green,"%~\nTest malloc Block Alloc Completed. Evaluation = %d%\n", eval);
  801d4e:	83 ec 04             	sub    $0x4,%esp
  801d51:	ff 75 f4             	pushl  -0xc(%ebp)
  801d54:	68 a4 5a 80 00       	push   $0x805aa4
  801d59:	6a 0a                	push   $0xa
  801d5b:	e8 80 05 00 00       	call   8022e0 <cprintf_colored>
  801d60:	83 c4 10             	add    $0x10,%esp
}
  801d63:	90                   	nop
  801d64:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801d67:	c9                   	leave  
  801d68:	c3                   	ret    

00801d69 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801d69:	55                   	push   %ebp
  801d6a:	89 e5                	mov    %esp,%ebp
  801d6c:	57                   	push   %edi
  801d6d:	56                   	push   %esi
  801d6e:	53                   	push   %ebx
  801d6f:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  801d75:	e8 62 23 00 00       	call   8040dc <sys_getenvindex>
  801d7a:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801d7d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d80:	89 d0                	mov    %edx,%eax
  801d82:	c1 e0 03             	shl    $0x3,%eax
  801d85:	01 d0                	add    %edx,%eax
  801d87:	c1 e0 05             	shl    $0x5,%eax
  801d8a:	01 d0                	add    %edx,%eax
  801d8c:	c1 e0 04             	shl    $0x4,%eax
  801d8f:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801d94:	a3 38 72 94 00       	mov    %eax,0x947238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801d99:	a1 38 72 94 00       	mov    0x947238,%eax
  801d9e:	8a 40 10             	mov    0x10(%eax),%al
  801da1:	84 c0                	test   %al,%al
  801da3:	74 0d                	je     801db2 <libmain+0x49>
		binaryname = myEnv->prog_name;
  801da5:	a1 38 72 94 00       	mov    0x947238,%eax
  801daa:	83 c0 10             	add    $0x10,%eax
  801dad:	a3 04 70 80 00       	mov    %eax,0x807004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801db2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801db6:	7e 0a                	jle    801dc2 <libmain+0x59>
		binaryname = argv[0];
  801db8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dbb:	8b 00                	mov    (%eax),%eax
  801dbd:	a3 04 70 80 00       	mov    %eax,0x807004

	// call user main routine
	_main(argc, argv);
  801dc2:	83 ec 08             	sub    $0x8,%esp
  801dc5:	ff 75 0c             	pushl  0xc(%ebp)
  801dc8:	ff 75 08             	pushl  0x8(%ebp)
  801dcb:	e8 1e f9 ff ff       	call   8016ee <_main>
  801dd0:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801dd3:	a1 00 70 80 00       	mov    0x807000,%eax
  801dd8:	85 c0                	test   %eax,%eax
  801dda:	0f 84 d3 01 00 00    	je     801fb3 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801de0:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801de6:	bb 57 5c 80 00       	mov    $0x805c57,%ebx
  801deb:	ba 0e 00 00 00       	mov    $0xe,%edx
  801df0:	89 c7                	mov    %eax,%edi
  801df2:	89 de                	mov    %ebx,%esi
  801df4:	89 d1                	mov    %edx,%ecx
  801df6:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801df8:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801dfe:	b9 56 00 00 00       	mov    $0x56,%ecx
  801e03:	b0 00                	mov    $0x0,%al
  801e05:	89 d7                	mov    %edx,%edi
  801e07:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801e09:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801e10:	8d 45 d8             	lea    -0x28(%ebp),%eax
  801e13:	83 ec 08             	sub    $0x8,%esp
  801e16:	50                   	push   %eax
  801e17:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801e1d:	50                   	push   %eax
  801e1e:	e8 b9 24 00 00       	call   8042dc <sys_utilities>
  801e23:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801e26:	e8 39 20 00 00       	call   803e64 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801e2b:	83 ec 0c             	sub    $0xc,%esp
  801e2e:	68 f4 5a 80 00       	push   $0x805af4
  801e33:	e8 7b 04 00 00       	call   8022b3 <cprintf>
  801e38:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801e3b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e3e:	85 c0                	test   %eax,%eax
  801e40:	74 58                	je     801e9a <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801e42:	e8 b3 24 00 00       	call   8042fa <sys_get_optimal_num_faults>
  801e47:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801e4a:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801e50:	bb bb 5c 80 00       	mov    $0x805cbb,%ebx
  801e55:	ba 11 00 00 00       	mov    $0x11,%edx
  801e5a:	89 c7                	mov    %eax,%edi
  801e5c:	89 de                	mov    %ebx,%esi
  801e5e:	89 d1                	mov    %edx,%ecx
  801e60:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801e62:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801e65:	b9 53 00 00 00       	mov    $0x53,%ecx
  801e6a:	b0 00                	mov    $0x0,%al
  801e6c:	89 d7                	mov    %edx,%edi
  801e6e:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801e70:	83 ec 08             	sub    $0x8,%esp
  801e73:	ff 75 dc             	pushl  -0x24(%ebp)
  801e76:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801e7c:	50                   	push   %eax
  801e7d:	e8 5a 24 00 00       	call   8042dc <sys_utilities>
  801e82:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801e85:	83 ec 08             	sub    $0x8,%esp
  801e88:	ff 75 dc             	pushl  -0x24(%ebp)
  801e8b:	68 1c 5b 80 00       	push   $0x805b1c
  801e90:	e8 1e 04 00 00       	call   8022b3 <cprintf>
  801e95:	83 c4 10             	add    $0x10,%esp
  801e98:	eb 59                	jmp    801ef3 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801e9a:	a1 38 72 94 00       	mov    0x947238,%eax
  801e9f:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  801ea5:	a1 38 72 94 00       	mov    0x947238,%eax
  801eaa:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801eb0:	83 ec 04             	sub    $0x4,%esp
  801eb3:	52                   	push   %edx
  801eb4:	50                   	push   %eax
  801eb5:	68 40 5b 80 00       	push   $0x805b40
  801eba:	e8 f4 03 00 00       	call   8022b3 <cprintf>
  801ebf:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801ec2:	a1 38 72 94 00       	mov    0x947238,%eax
  801ec7:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  801ecd:	a1 38 72 94 00       	mov    0x947238,%eax
  801ed2:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  801ed8:	a1 38 72 94 00       	mov    0x947238,%eax
  801edd:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  801ee3:	51                   	push   %ecx
  801ee4:	52                   	push   %edx
  801ee5:	50                   	push   %eax
  801ee6:	68 6c 5b 80 00       	push   $0x805b6c
  801eeb:	e8 c3 03 00 00       	call   8022b3 <cprintf>
  801ef0:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801ef3:	a1 38 72 94 00       	mov    0x947238,%eax
  801ef8:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801efe:	83 ec 08             	sub    $0x8,%esp
  801f01:	50                   	push   %eax
  801f02:	68 c9 5b 80 00       	push   $0x805bc9
  801f07:	e8 a7 03 00 00       	call   8022b3 <cprintf>
  801f0c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801f0f:	83 ec 0c             	sub    $0xc,%esp
  801f12:	68 e2 5b 80 00       	push   $0x805be2
  801f17:	e8 97 03 00 00       	call   8022b3 <cprintf>
  801f1c:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801f1f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801f26:	eb 28                	jmp    801f50 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801f28:	a1 38 72 94 00       	mov    0x947238,%eax
  801f2d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801f30:	81 c2 74 04 00 00    	add    $0x474,%edx
  801f36:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801f39:	83 ec 04             	sub    $0x4,%esp
  801f3c:	50                   	push   %eax
  801f3d:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f40:	68 fe 5b 80 00       	push   $0x805bfe
  801f45:	e8 69 03 00 00       	call   8022b3 <cprintf>
  801f4a:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801f4d:	ff 45 e4             	incl   -0x1c(%ebp)
  801f50:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  801f54:	7e d2                	jle    801f28 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801f56:	83 ec 0c             	sub    $0xc,%esp
  801f59:	68 0d 5c 80 00       	push   $0x805c0d
  801f5e:	e8 50 03 00 00       	call   8022b3 <cprintf>
  801f63:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801f66:	a1 38 72 94 00       	mov    0x947238,%eax
  801f6b:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801f71:	83 ec 08             	sub    $0x8,%esp
  801f74:	50                   	push   %eax
  801f75:	68 14 5c 80 00       	push   $0x805c14
  801f7a:	e8 34 03 00 00       	call   8022b3 <cprintf>
  801f7f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801f82:	a1 38 72 94 00       	mov    0x947238,%eax
  801f87:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  801f8d:	83 ec 08             	sub    $0x8,%esp
  801f90:	50                   	push   %eax
  801f91:	68 34 5c 80 00       	push   $0x805c34
  801f96:	e8 18 03 00 00       	call   8022b3 <cprintf>
  801f9b:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801f9e:	83 ec 0c             	sub    $0xc,%esp
  801fa1:	68 f4 5a 80 00       	push   $0x805af4
  801fa6:	e8 08 03 00 00       	call   8022b3 <cprintf>
  801fab:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801fae:	e8 cb 1e 00 00       	call   803e7e <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801fb3:	e8 1f 00 00 00       	call   801fd7 <exit>
}
  801fb8:	90                   	nop
  801fb9:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801fbc:	5b                   	pop    %ebx
  801fbd:	5e                   	pop    %esi
  801fbe:	5f                   	pop    %edi
  801fbf:	5d                   	pop    %ebp
  801fc0:	c3                   	ret    

00801fc1 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801fc1:	55                   	push   %ebp
  801fc2:	89 e5                	mov    %esp,%ebp
  801fc4:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801fc7:	83 ec 0c             	sub    $0xc,%esp
  801fca:	6a 00                	push   $0x0
  801fcc:	e8 d7 20 00 00       	call   8040a8 <sys_destroy_env>
  801fd1:	83 c4 10             	add    $0x10,%esp
}
  801fd4:	90                   	nop
  801fd5:	c9                   	leave  
  801fd6:	c3                   	ret    

00801fd7 <exit>:

void
exit(void)
{
  801fd7:	55                   	push   %ebp
  801fd8:	89 e5                	mov    %esp,%ebp
  801fda:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801fdd:	e8 2c 21 00 00       	call   80410e <sys_exit_env>
}
  801fe2:	90                   	nop
  801fe3:	c9                   	leave  
  801fe4:	c3                   	ret    

00801fe5 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801fe5:	55                   	push   %ebp
  801fe6:	89 e5                	mov    %esp,%ebp
  801fe8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801feb:	8d 45 10             	lea    0x10(%ebp),%eax
  801fee:	83 c0 04             	add    $0x4,%eax
  801ff1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801ff4:	a1 28 73 a4 00       	mov    0xa47328,%eax
  801ff9:	85 c0                	test   %eax,%eax
  801ffb:	74 16                	je     802013 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801ffd:	a1 28 73 a4 00       	mov    0xa47328,%eax
  802002:	83 ec 08             	sub    $0x8,%esp
  802005:	50                   	push   %eax
  802006:	68 20 5d 80 00       	push   $0x805d20
  80200b:	e8 a3 02 00 00       	call   8022b3 <cprintf>
  802010:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802013:	a1 04 70 80 00       	mov    0x807004,%eax
  802018:	83 ec 0c             	sub    $0xc,%esp
  80201b:	ff 75 0c             	pushl  0xc(%ebp)
  80201e:	ff 75 08             	pushl  0x8(%ebp)
  802021:	50                   	push   %eax
  802022:	68 28 5d 80 00       	push   $0x805d28
  802027:	6a 74                	push   $0x74
  802029:	e8 b2 02 00 00       	call   8022e0 <cprintf_colored>
  80202e:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802031:	8b 45 10             	mov    0x10(%ebp),%eax
  802034:	83 ec 08             	sub    $0x8,%esp
  802037:	ff 75 f4             	pushl  -0xc(%ebp)
  80203a:	50                   	push   %eax
  80203b:	e8 04 02 00 00       	call   802244 <vcprintf>
  802040:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802043:	83 ec 08             	sub    $0x8,%esp
  802046:	6a 00                	push   $0x0
  802048:	68 50 5d 80 00       	push   $0x805d50
  80204d:	e8 f2 01 00 00       	call   802244 <vcprintf>
  802052:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802055:	e8 7d ff ff ff       	call   801fd7 <exit>

	// should not return here
	while (1) ;
  80205a:	eb fe                	jmp    80205a <_panic+0x75>

0080205c <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80205c:	55                   	push   %ebp
  80205d:	89 e5                	mov    %esp,%ebp
  80205f:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802062:	a1 38 72 94 00       	mov    0x947238,%eax
  802067:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80206d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802070:	39 c2                	cmp    %eax,%edx
  802072:	74 14                	je     802088 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802074:	83 ec 04             	sub    $0x4,%esp
  802077:	68 54 5d 80 00       	push   $0x805d54
  80207c:	6a 26                	push   $0x26
  80207e:	68 a0 5d 80 00       	push   $0x805da0
  802083:	e8 5d ff ff ff       	call   801fe5 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802088:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80208f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802096:	e9 c5 00 00 00       	jmp    802160 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80209b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80209e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8020a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8020a8:	01 d0                	add    %edx,%eax
  8020aa:	8b 00                	mov    (%eax),%eax
  8020ac:	85 c0                	test   %eax,%eax
  8020ae:	75 08                	jne    8020b8 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8020b0:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8020b3:	e9 a5 00 00 00       	jmp    80215d <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8020b8:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8020bf:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8020c6:	eb 69                	jmp    802131 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8020c8:	a1 38 72 94 00       	mov    0x947238,%eax
  8020cd:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8020d3:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8020d6:	89 d0                	mov    %edx,%eax
  8020d8:	01 c0                	add    %eax,%eax
  8020da:	01 d0                	add    %edx,%eax
  8020dc:	c1 e0 03             	shl    $0x3,%eax
  8020df:	01 c8                	add    %ecx,%eax
  8020e1:	8a 40 04             	mov    0x4(%eax),%al
  8020e4:	84 c0                	test   %al,%al
  8020e6:	75 46                	jne    80212e <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8020e8:	a1 38 72 94 00       	mov    0x947238,%eax
  8020ed:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8020f3:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8020f6:	89 d0                	mov    %edx,%eax
  8020f8:	01 c0                	add    %eax,%eax
  8020fa:	01 d0                	add    %edx,%eax
  8020fc:	c1 e0 03             	shl    $0x3,%eax
  8020ff:	01 c8                	add    %ecx,%eax
  802101:	8b 00                	mov    (%eax),%eax
  802103:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802106:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802109:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80210e:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802110:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802113:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80211a:	8b 45 08             	mov    0x8(%ebp),%eax
  80211d:	01 c8                	add    %ecx,%eax
  80211f:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802121:	39 c2                	cmp    %eax,%edx
  802123:	75 09                	jne    80212e <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802125:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80212c:	eb 15                	jmp    802143 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80212e:	ff 45 e8             	incl   -0x18(%ebp)
  802131:	a1 38 72 94 00       	mov    0x947238,%eax
  802136:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80213c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80213f:	39 c2                	cmp    %eax,%edx
  802141:	77 85                	ja     8020c8 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802143:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802147:	75 14                	jne    80215d <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802149:	83 ec 04             	sub    $0x4,%esp
  80214c:	68 ac 5d 80 00       	push   $0x805dac
  802151:	6a 3a                	push   $0x3a
  802153:	68 a0 5d 80 00       	push   $0x805da0
  802158:	e8 88 fe ff ff       	call   801fe5 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80215d:	ff 45 f0             	incl   -0x10(%ebp)
  802160:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802163:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802166:	0f 8c 2f ff ff ff    	jl     80209b <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80216c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802173:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80217a:	eb 26                	jmp    8021a2 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80217c:	a1 38 72 94 00       	mov    0x947238,%eax
  802181:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802187:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80218a:	89 d0                	mov    %edx,%eax
  80218c:	01 c0                	add    %eax,%eax
  80218e:	01 d0                	add    %edx,%eax
  802190:	c1 e0 03             	shl    $0x3,%eax
  802193:	01 c8                	add    %ecx,%eax
  802195:	8a 40 04             	mov    0x4(%eax),%al
  802198:	3c 01                	cmp    $0x1,%al
  80219a:	75 03                	jne    80219f <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80219c:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80219f:	ff 45 e0             	incl   -0x20(%ebp)
  8021a2:	a1 38 72 94 00       	mov    0x947238,%eax
  8021a7:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8021ad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021b0:	39 c2                	cmp    %eax,%edx
  8021b2:	77 c8                	ja     80217c <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8021b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021b7:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8021ba:	74 14                	je     8021d0 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8021bc:	83 ec 04             	sub    $0x4,%esp
  8021bf:	68 00 5e 80 00       	push   $0x805e00
  8021c4:	6a 44                	push   $0x44
  8021c6:	68 a0 5d 80 00       	push   $0x805da0
  8021cb:	e8 15 fe ff ff       	call   801fe5 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8021d0:	90                   	nop
  8021d1:	c9                   	leave  
  8021d2:	c3                   	ret    

008021d3 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8021d3:	55                   	push   %ebp
  8021d4:	89 e5                	mov    %esp,%ebp
  8021d6:	53                   	push   %ebx
  8021d7:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8021da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021dd:	8b 00                	mov    (%eax),%eax
  8021df:	8d 48 01             	lea    0x1(%eax),%ecx
  8021e2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021e5:	89 0a                	mov    %ecx,(%edx)
  8021e7:	8b 55 08             	mov    0x8(%ebp),%edx
  8021ea:	88 d1                	mov    %dl,%cl
  8021ec:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021ef:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8021f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021f6:	8b 00                	mov    (%eax),%eax
  8021f8:	3d ff 00 00 00       	cmp    $0xff,%eax
  8021fd:	75 30                	jne    80222f <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8021ff:	8b 15 2c 73 a4 00    	mov    0xa4732c,%edx
  802205:	a0 40 72 a4 00       	mov    0xa47240,%al
  80220a:	0f b6 c0             	movzbl %al,%eax
  80220d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  802210:	8b 09                	mov    (%ecx),%ecx
  802212:	89 cb                	mov    %ecx,%ebx
  802214:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  802217:	83 c1 08             	add    $0x8,%ecx
  80221a:	52                   	push   %edx
  80221b:	50                   	push   %eax
  80221c:	53                   	push   %ebx
  80221d:	51                   	push   %ecx
  80221e:	e8 fd 1b 00 00       	call   803e20 <sys_cputs>
  802223:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  802226:	8b 45 0c             	mov    0xc(%ebp),%eax
  802229:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80222f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802232:	8b 40 04             	mov    0x4(%eax),%eax
  802235:	8d 50 01             	lea    0x1(%eax),%edx
  802238:	8b 45 0c             	mov    0xc(%ebp),%eax
  80223b:	89 50 04             	mov    %edx,0x4(%eax)
}
  80223e:	90                   	nop
  80223f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802242:	c9                   	leave  
  802243:	c3                   	ret    

00802244 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  802244:	55                   	push   %ebp
  802245:	89 e5                	mov    %esp,%ebp
  802247:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80224d:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  802254:	00 00 00 
	b.cnt = 0;
  802257:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80225e:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  802261:	ff 75 0c             	pushl  0xc(%ebp)
  802264:	ff 75 08             	pushl  0x8(%ebp)
  802267:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80226d:	50                   	push   %eax
  80226e:	68 d3 21 80 00       	push   $0x8021d3
  802273:	e8 5a 02 00 00       	call   8024d2 <vprintfmt>
  802278:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80227b:	8b 15 2c 73 a4 00    	mov    0xa4732c,%edx
  802281:	a0 40 72 a4 00       	mov    0xa47240,%al
  802286:	0f b6 c0             	movzbl %al,%eax
  802289:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80228f:	52                   	push   %edx
  802290:	50                   	push   %eax
  802291:	51                   	push   %ecx
  802292:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  802298:	83 c0 08             	add    $0x8,%eax
  80229b:	50                   	push   %eax
  80229c:	e8 7f 1b 00 00       	call   803e20 <sys_cputs>
  8022a1:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8022a4:	c6 05 40 72 a4 00 00 	movb   $0x0,0xa47240
	return b.cnt;
  8022ab:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8022b1:	c9                   	leave  
  8022b2:	c3                   	ret    

008022b3 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8022b3:	55                   	push   %ebp
  8022b4:	89 e5                	mov    %esp,%ebp
  8022b6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8022b9:	c6 05 40 72 a4 00 01 	movb   $0x1,0xa47240
	va_start(ap, fmt);
  8022c0:	8d 45 0c             	lea    0xc(%ebp),%eax
  8022c3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8022c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c9:	83 ec 08             	sub    $0x8,%esp
  8022cc:	ff 75 f4             	pushl  -0xc(%ebp)
  8022cf:	50                   	push   %eax
  8022d0:	e8 6f ff ff ff       	call   802244 <vcprintf>
  8022d5:	83 c4 10             	add    $0x10,%esp
  8022d8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8022db:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8022de:	c9                   	leave  
  8022df:	c3                   	ret    

008022e0 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8022e0:	55                   	push   %ebp
  8022e1:	89 e5                	mov    %esp,%ebp
  8022e3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8022e6:	c6 05 40 72 a4 00 01 	movb   $0x1,0xa47240
	curTextClr = (textClr << 8) ; //set text color by the given value
  8022ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8022f0:	c1 e0 08             	shl    $0x8,%eax
  8022f3:	a3 2c 73 a4 00       	mov    %eax,0xa4732c
	va_start(ap, fmt);
  8022f8:	8d 45 0c             	lea    0xc(%ebp),%eax
  8022fb:	83 c0 04             	add    $0x4,%eax
  8022fe:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  802301:	8b 45 0c             	mov    0xc(%ebp),%eax
  802304:	83 ec 08             	sub    $0x8,%esp
  802307:	ff 75 f4             	pushl  -0xc(%ebp)
  80230a:	50                   	push   %eax
  80230b:	e8 34 ff ff ff       	call   802244 <vcprintf>
  802310:	83 c4 10             	add    $0x10,%esp
  802313:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  802316:	c7 05 2c 73 a4 00 00 	movl   $0x700,0xa4732c
  80231d:	07 00 00 

	return cnt;
  802320:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802323:	c9                   	leave  
  802324:	c3                   	ret    

00802325 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  802325:	55                   	push   %ebp
  802326:	89 e5                	mov    %esp,%ebp
  802328:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80232b:	e8 34 1b 00 00       	call   803e64 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  802330:	8d 45 0c             	lea    0xc(%ebp),%eax
  802333:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  802336:	8b 45 08             	mov    0x8(%ebp),%eax
  802339:	83 ec 08             	sub    $0x8,%esp
  80233c:	ff 75 f4             	pushl  -0xc(%ebp)
  80233f:	50                   	push   %eax
  802340:	e8 ff fe ff ff       	call   802244 <vcprintf>
  802345:	83 c4 10             	add    $0x10,%esp
  802348:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80234b:	e8 2e 1b 00 00       	call   803e7e <sys_unlock_cons>
	return cnt;
  802350:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802353:	c9                   	leave  
  802354:	c3                   	ret    

00802355 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  802355:	55                   	push   %ebp
  802356:	89 e5                	mov    %esp,%ebp
  802358:	53                   	push   %ebx
  802359:	83 ec 14             	sub    $0x14,%esp
  80235c:	8b 45 10             	mov    0x10(%ebp),%eax
  80235f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802362:	8b 45 14             	mov    0x14(%ebp),%eax
  802365:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  802368:	8b 45 18             	mov    0x18(%ebp),%eax
  80236b:	ba 00 00 00 00       	mov    $0x0,%edx
  802370:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802373:	77 55                	ja     8023ca <printnum+0x75>
  802375:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802378:	72 05                	jb     80237f <printnum+0x2a>
  80237a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80237d:	77 4b                	ja     8023ca <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80237f:	8b 45 1c             	mov    0x1c(%ebp),%eax
  802382:	8d 58 ff             	lea    -0x1(%eax),%ebx
  802385:	8b 45 18             	mov    0x18(%ebp),%eax
  802388:	ba 00 00 00 00       	mov    $0x0,%edx
  80238d:	52                   	push   %edx
  80238e:	50                   	push   %eax
  80238f:	ff 75 f4             	pushl  -0xc(%ebp)
  802392:	ff 75 f0             	pushl  -0x10(%ebp)
  802395:	e8 2e 28 00 00       	call   804bc8 <__udivdi3>
  80239a:	83 c4 10             	add    $0x10,%esp
  80239d:	83 ec 04             	sub    $0x4,%esp
  8023a0:	ff 75 20             	pushl  0x20(%ebp)
  8023a3:	53                   	push   %ebx
  8023a4:	ff 75 18             	pushl  0x18(%ebp)
  8023a7:	52                   	push   %edx
  8023a8:	50                   	push   %eax
  8023a9:	ff 75 0c             	pushl  0xc(%ebp)
  8023ac:	ff 75 08             	pushl  0x8(%ebp)
  8023af:	e8 a1 ff ff ff       	call   802355 <printnum>
  8023b4:	83 c4 20             	add    $0x20,%esp
  8023b7:	eb 1a                	jmp    8023d3 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8023b9:	83 ec 08             	sub    $0x8,%esp
  8023bc:	ff 75 0c             	pushl  0xc(%ebp)
  8023bf:	ff 75 20             	pushl  0x20(%ebp)
  8023c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8023c5:	ff d0                	call   *%eax
  8023c7:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8023ca:	ff 4d 1c             	decl   0x1c(%ebp)
  8023cd:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8023d1:	7f e6                	jg     8023b9 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8023d3:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8023d6:	bb 00 00 00 00       	mov    $0x0,%ebx
  8023db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023de:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8023e1:	53                   	push   %ebx
  8023e2:	51                   	push   %ecx
  8023e3:	52                   	push   %edx
  8023e4:	50                   	push   %eax
  8023e5:	e8 ee 28 00 00       	call   804cd8 <__umoddi3>
  8023ea:	83 c4 10             	add    $0x10,%esp
  8023ed:	05 74 60 80 00       	add    $0x806074,%eax
  8023f2:	8a 00                	mov    (%eax),%al
  8023f4:	0f be c0             	movsbl %al,%eax
  8023f7:	83 ec 08             	sub    $0x8,%esp
  8023fa:	ff 75 0c             	pushl  0xc(%ebp)
  8023fd:	50                   	push   %eax
  8023fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802401:	ff d0                	call   *%eax
  802403:	83 c4 10             	add    $0x10,%esp
}
  802406:	90                   	nop
  802407:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80240a:	c9                   	leave  
  80240b:	c3                   	ret    

0080240c <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80240c:	55                   	push   %ebp
  80240d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80240f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802413:	7e 1c                	jle    802431 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  802415:	8b 45 08             	mov    0x8(%ebp),%eax
  802418:	8b 00                	mov    (%eax),%eax
  80241a:	8d 50 08             	lea    0x8(%eax),%edx
  80241d:	8b 45 08             	mov    0x8(%ebp),%eax
  802420:	89 10                	mov    %edx,(%eax)
  802422:	8b 45 08             	mov    0x8(%ebp),%eax
  802425:	8b 00                	mov    (%eax),%eax
  802427:	83 e8 08             	sub    $0x8,%eax
  80242a:	8b 50 04             	mov    0x4(%eax),%edx
  80242d:	8b 00                	mov    (%eax),%eax
  80242f:	eb 40                	jmp    802471 <getuint+0x65>
	else if (lflag)
  802431:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802435:	74 1e                	je     802455 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802437:	8b 45 08             	mov    0x8(%ebp),%eax
  80243a:	8b 00                	mov    (%eax),%eax
  80243c:	8d 50 04             	lea    0x4(%eax),%edx
  80243f:	8b 45 08             	mov    0x8(%ebp),%eax
  802442:	89 10                	mov    %edx,(%eax)
  802444:	8b 45 08             	mov    0x8(%ebp),%eax
  802447:	8b 00                	mov    (%eax),%eax
  802449:	83 e8 04             	sub    $0x4,%eax
  80244c:	8b 00                	mov    (%eax),%eax
  80244e:	ba 00 00 00 00       	mov    $0x0,%edx
  802453:	eb 1c                	jmp    802471 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  802455:	8b 45 08             	mov    0x8(%ebp),%eax
  802458:	8b 00                	mov    (%eax),%eax
  80245a:	8d 50 04             	lea    0x4(%eax),%edx
  80245d:	8b 45 08             	mov    0x8(%ebp),%eax
  802460:	89 10                	mov    %edx,(%eax)
  802462:	8b 45 08             	mov    0x8(%ebp),%eax
  802465:	8b 00                	mov    (%eax),%eax
  802467:	83 e8 04             	sub    $0x4,%eax
  80246a:	8b 00                	mov    (%eax),%eax
  80246c:	ba 00 00 00 00       	mov    $0x0,%edx
}
  802471:	5d                   	pop    %ebp
  802472:	c3                   	ret    

00802473 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  802473:	55                   	push   %ebp
  802474:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802476:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80247a:	7e 1c                	jle    802498 <getint+0x25>
		return va_arg(*ap, long long);
  80247c:	8b 45 08             	mov    0x8(%ebp),%eax
  80247f:	8b 00                	mov    (%eax),%eax
  802481:	8d 50 08             	lea    0x8(%eax),%edx
  802484:	8b 45 08             	mov    0x8(%ebp),%eax
  802487:	89 10                	mov    %edx,(%eax)
  802489:	8b 45 08             	mov    0x8(%ebp),%eax
  80248c:	8b 00                	mov    (%eax),%eax
  80248e:	83 e8 08             	sub    $0x8,%eax
  802491:	8b 50 04             	mov    0x4(%eax),%edx
  802494:	8b 00                	mov    (%eax),%eax
  802496:	eb 38                	jmp    8024d0 <getint+0x5d>
	else if (lflag)
  802498:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80249c:	74 1a                	je     8024b8 <getint+0x45>
		return va_arg(*ap, long);
  80249e:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a1:	8b 00                	mov    (%eax),%eax
  8024a3:	8d 50 04             	lea    0x4(%eax),%edx
  8024a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a9:	89 10                	mov    %edx,(%eax)
  8024ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ae:	8b 00                	mov    (%eax),%eax
  8024b0:	83 e8 04             	sub    $0x4,%eax
  8024b3:	8b 00                	mov    (%eax),%eax
  8024b5:	99                   	cltd   
  8024b6:	eb 18                	jmp    8024d0 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8024b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8024bb:	8b 00                	mov    (%eax),%eax
  8024bd:	8d 50 04             	lea    0x4(%eax),%edx
  8024c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8024c3:	89 10                	mov    %edx,(%eax)
  8024c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8024c8:	8b 00                	mov    (%eax),%eax
  8024ca:	83 e8 04             	sub    $0x4,%eax
  8024cd:	8b 00                	mov    (%eax),%eax
  8024cf:	99                   	cltd   
}
  8024d0:	5d                   	pop    %ebp
  8024d1:	c3                   	ret    

008024d2 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8024d2:	55                   	push   %ebp
  8024d3:	89 e5                	mov    %esp,%ebp
  8024d5:	56                   	push   %esi
  8024d6:	53                   	push   %ebx
  8024d7:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8024da:	eb 17                	jmp    8024f3 <vprintfmt+0x21>
			if (ch == '\0')
  8024dc:	85 db                	test   %ebx,%ebx
  8024de:	0f 84 c1 03 00 00    	je     8028a5 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8024e4:	83 ec 08             	sub    $0x8,%esp
  8024e7:	ff 75 0c             	pushl  0xc(%ebp)
  8024ea:	53                   	push   %ebx
  8024eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ee:	ff d0                	call   *%eax
  8024f0:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8024f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8024f6:	8d 50 01             	lea    0x1(%eax),%edx
  8024f9:	89 55 10             	mov    %edx,0x10(%ebp)
  8024fc:	8a 00                	mov    (%eax),%al
  8024fe:	0f b6 d8             	movzbl %al,%ebx
  802501:	83 fb 25             	cmp    $0x25,%ebx
  802504:	75 d6                	jne    8024dc <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  802506:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80250a:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  802511:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802518:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80251f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802526:	8b 45 10             	mov    0x10(%ebp),%eax
  802529:	8d 50 01             	lea    0x1(%eax),%edx
  80252c:	89 55 10             	mov    %edx,0x10(%ebp)
  80252f:	8a 00                	mov    (%eax),%al
  802531:	0f b6 d8             	movzbl %al,%ebx
  802534:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802537:	83 f8 5b             	cmp    $0x5b,%eax
  80253a:	0f 87 3d 03 00 00    	ja     80287d <vprintfmt+0x3ab>
  802540:	8b 04 85 98 60 80 00 	mov    0x806098(,%eax,4),%eax
  802547:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802549:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80254d:	eb d7                	jmp    802526 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80254f:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802553:	eb d1                	jmp    802526 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802555:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80255c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80255f:	89 d0                	mov    %edx,%eax
  802561:	c1 e0 02             	shl    $0x2,%eax
  802564:	01 d0                	add    %edx,%eax
  802566:	01 c0                	add    %eax,%eax
  802568:	01 d8                	add    %ebx,%eax
  80256a:	83 e8 30             	sub    $0x30,%eax
  80256d:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  802570:	8b 45 10             	mov    0x10(%ebp),%eax
  802573:	8a 00                	mov    (%eax),%al
  802575:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802578:	83 fb 2f             	cmp    $0x2f,%ebx
  80257b:	7e 3e                	jle    8025bb <vprintfmt+0xe9>
  80257d:	83 fb 39             	cmp    $0x39,%ebx
  802580:	7f 39                	jg     8025bb <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802582:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  802585:	eb d5                	jmp    80255c <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  802587:	8b 45 14             	mov    0x14(%ebp),%eax
  80258a:	83 c0 04             	add    $0x4,%eax
  80258d:	89 45 14             	mov    %eax,0x14(%ebp)
  802590:	8b 45 14             	mov    0x14(%ebp),%eax
  802593:	83 e8 04             	sub    $0x4,%eax
  802596:	8b 00                	mov    (%eax),%eax
  802598:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80259b:	eb 1f                	jmp    8025bc <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80259d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025a1:	79 83                	jns    802526 <vprintfmt+0x54>
				width = 0;
  8025a3:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8025aa:	e9 77 ff ff ff       	jmp    802526 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8025af:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8025b6:	e9 6b ff ff ff       	jmp    802526 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8025bb:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8025bc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025c0:	0f 89 60 ff ff ff    	jns    802526 <vprintfmt+0x54>
				width = precision, precision = -1;
  8025c6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025c9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8025cc:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8025d3:	e9 4e ff ff ff       	jmp    802526 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8025d8:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8025db:	e9 46 ff ff ff       	jmp    802526 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8025e0:	8b 45 14             	mov    0x14(%ebp),%eax
  8025e3:	83 c0 04             	add    $0x4,%eax
  8025e6:	89 45 14             	mov    %eax,0x14(%ebp)
  8025e9:	8b 45 14             	mov    0x14(%ebp),%eax
  8025ec:	83 e8 04             	sub    $0x4,%eax
  8025ef:	8b 00                	mov    (%eax),%eax
  8025f1:	83 ec 08             	sub    $0x8,%esp
  8025f4:	ff 75 0c             	pushl  0xc(%ebp)
  8025f7:	50                   	push   %eax
  8025f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8025fb:	ff d0                	call   *%eax
  8025fd:	83 c4 10             	add    $0x10,%esp
			break;
  802600:	e9 9b 02 00 00       	jmp    8028a0 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  802605:	8b 45 14             	mov    0x14(%ebp),%eax
  802608:	83 c0 04             	add    $0x4,%eax
  80260b:	89 45 14             	mov    %eax,0x14(%ebp)
  80260e:	8b 45 14             	mov    0x14(%ebp),%eax
  802611:	83 e8 04             	sub    $0x4,%eax
  802614:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802616:	85 db                	test   %ebx,%ebx
  802618:	79 02                	jns    80261c <vprintfmt+0x14a>
				err = -err;
  80261a:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80261c:	83 fb 64             	cmp    $0x64,%ebx
  80261f:	7f 0b                	jg     80262c <vprintfmt+0x15a>
  802621:	8b 34 9d e0 5e 80 00 	mov    0x805ee0(,%ebx,4),%esi
  802628:	85 f6                	test   %esi,%esi
  80262a:	75 19                	jne    802645 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80262c:	53                   	push   %ebx
  80262d:	68 85 60 80 00       	push   $0x806085
  802632:	ff 75 0c             	pushl  0xc(%ebp)
  802635:	ff 75 08             	pushl  0x8(%ebp)
  802638:	e8 70 02 00 00       	call   8028ad <printfmt>
  80263d:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802640:	e9 5b 02 00 00       	jmp    8028a0 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802645:	56                   	push   %esi
  802646:	68 8e 60 80 00       	push   $0x80608e
  80264b:	ff 75 0c             	pushl  0xc(%ebp)
  80264e:	ff 75 08             	pushl  0x8(%ebp)
  802651:	e8 57 02 00 00       	call   8028ad <printfmt>
  802656:	83 c4 10             	add    $0x10,%esp
			break;
  802659:	e9 42 02 00 00       	jmp    8028a0 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80265e:	8b 45 14             	mov    0x14(%ebp),%eax
  802661:	83 c0 04             	add    $0x4,%eax
  802664:	89 45 14             	mov    %eax,0x14(%ebp)
  802667:	8b 45 14             	mov    0x14(%ebp),%eax
  80266a:	83 e8 04             	sub    $0x4,%eax
  80266d:	8b 30                	mov    (%eax),%esi
  80266f:	85 f6                	test   %esi,%esi
  802671:	75 05                	jne    802678 <vprintfmt+0x1a6>
				p = "(null)";
  802673:	be 91 60 80 00       	mov    $0x806091,%esi
			if (width > 0 && padc != '-')
  802678:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80267c:	7e 6d                	jle    8026eb <vprintfmt+0x219>
  80267e:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  802682:	74 67                	je     8026eb <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  802684:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802687:	83 ec 08             	sub    $0x8,%esp
  80268a:	50                   	push   %eax
  80268b:	56                   	push   %esi
  80268c:	e8 1e 03 00 00       	call   8029af <strnlen>
  802691:	83 c4 10             	add    $0x10,%esp
  802694:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  802697:	eb 16                	jmp    8026af <vprintfmt+0x1dd>
					putch(padc, putdat);
  802699:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80269d:	83 ec 08             	sub    $0x8,%esp
  8026a0:	ff 75 0c             	pushl  0xc(%ebp)
  8026a3:	50                   	push   %eax
  8026a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a7:	ff d0                	call   *%eax
  8026a9:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8026ac:	ff 4d e4             	decl   -0x1c(%ebp)
  8026af:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8026b3:	7f e4                	jg     802699 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8026b5:	eb 34                	jmp    8026eb <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8026b7:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8026bb:	74 1c                	je     8026d9 <vprintfmt+0x207>
  8026bd:	83 fb 1f             	cmp    $0x1f,%ebx
  8026c0:	7e 05                	jle    8026c7 <vprintfmt+0x1f5>
  8026c2:	83 fb 7e             	cmp    $0x7e,%ebx
  8026c5:	7e 12                	jle    8026d9 <vprintfmt+0x207>
					putch('?', putdat);
  8026c7:	83 ec 08             	sub    $0x8,%esp
  8026ca:	ff 75 0c             	pushl  0xc(%ebp)
  8026cd:	6a 3f                	push   $0x3f
  8026cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d2:	ff d0                	call   *%eax
  8026d4:	83 c4 10             	add    $0x10,%esp
  8026d7:	eb 0f                	jmp    8026e8 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8026d9:	83 ec 08             	sub    $0x8,%esp
  8026dc:	ff 75 0c             	pushl  0xc(%ebp)
  8026df:	53                   	push   %ebx
  8026e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e3:	ff d0                	call   *%eax
  8026e5:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8026e8:	ff 4d e4             	decl   -0x1c(%ebp)
  8026eb:	89 f0                	mov    %esi,%eax
  8026ed:	8d 70 01             	lea    0x1(%eax),%esi
  8026f0:	8a 00                	mov    (%eax),%al
  8026f2:	0f be d8             	movsbl %al,%ebx
  8026f5:	85 db                	test   %ebx,%ebx
  8026f7:	74 24                	je     80271d <vprintfmt+0x24b>
  8026f9:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8026fd:	78 b8                	js     8026b7 <vprintfmt+0x1e5>
  8026ff:	ff 4d e0             	decl   -0x20(%ebp)
  802702:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802706:	79 af                	jns    8026b7 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802708:	eb 13                	jmp    80271d <vprintfmt+0x24b>
				putch(' ', putdat);
  80270a:	83 ec 08             	sub    $0x8,%esp
  80270d:	ff 75 0c             	pushl  0xc(%ebp)
  802710:	6a 20                	push   $0x20
  802712:	8b 45 08             	mov    0x8(%ebp),%eax
  802715:	ff d0                	call   *%eax
  802717:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80271a:	ff 4d e4             	decl   -0x1c(%ebp)
  80271d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802721:	7f e7                	jg     80270a <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  802723:	e9 78 01 00 00       	jmp    8028a0 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802728:	83 ec 08             	sub    $0x8,%esp
  80272b:	ff 75 e8             	pushl  -0x18(%ebp)
  80272e:	8d 45 14             	lea    0x14(%ebp),%eax
  802731:	50                   	push   %eax
  802732:	e8 3c fd ff ff       	call   802473 <getint>
  802737:	83 c4 10             	add    $0x10,%esp
  80273a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80273d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802740:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802743:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802746:	85 d2                	test   %edx,%edx
  802748:	79 23                	jns    80276d <vprintfmt+0x29b>
				putch('-', putdat);
  80274a:	83 ec 08             	sub    $0x8,%esp
  80274d:	ff 75 0c             	pushl  0xc(%ebp)
  802750:	6a 2d                	push   $0x2d
  802752:	8b 45 08             	mov    0x8(%ebp),%eax
  802755:	ff d0                	call   *%eax
  802757:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80275a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80275d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802760:	f7 d8                	neg    %eax
  802762:	83 d2 00             	adc    $0x0,%edx
  802765:	f7 da                	neg    %edx
  802767:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80276a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80276d:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802774:	e9 bc 00 00 00       	jmp    802835 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802779:	83 ec 08             	sub    $0x8,%esp
  80277c:	ff 75 e8             	pushl  -0x18(%ebp)
  80277f:	8d 45 14             	lea    0x14(%ebp),%eax
  802782:	50                   	push   %eax
  802783:	e8 84 fc ff ff       	call   80240c <getuint>
  802788:	83 c4 10             	add    $0x10,%esp
  80278b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80278e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  802791:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802798:	e9 98 00 00 00       	jmp    802835 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80279d:	83 ec 08             	sub    $0x8,%esp
  8027a0:	ff 75 0c             	pushl  0xc(%ebp)
  8027a3:	6a 58                	push   $0x58
  8027a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a8:	ff d0                	call   *%eax
  8027aa:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8027ad:	83 ec 08             	sub    $0x8,%esp
  8027b0:	ff 75 0c             	pushl  0xc(%ebp)
  8027b3:	6a 58                	push   $0x58
  8027b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b8:	ff d0                	call   *%eax
  8027ba:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8027bd:	83 ec 08             	sub    $0x8,%esp
  8027c0:	ff 75 0c             	pushl  0xc(%ebp)
  8027c3:	6a 58                	push   $0x58
  8027c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c8:	ff d0                	call   *%eax
  8027ca:	83 c4 10             	add    $0x10,%esp
			break;
  8027cd:	e9 ce 00 00 00       	jmp    8028a0 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8027d2:	83 ec 08             	sub    $0x8,%esp
  8027d5:	ff 75 0c             	pushl  0xc(%ebp)
  8027d8:	6a 30                	push   $0x30
  8027da:	8b 45 08             	mov    0x8(%ebp),%eax
  8027dd:	ff d0                	call   *%eax
  8027df:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8027e2:	83 ec 08             	sub    $0x8,%esp
  8027e5:	ff 75 0c             	pushl  0xc(%ebp)
  8027e8:	6a 78                	push   $0x78
  8027ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ed:	ff d0                	call   *%eax
  8027ef:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8027f2:	8b 45 14             	mov    0x14(%ebp),%eax
  8027f5:	83 c0 04             	add    $0x4,%eax
  8027f8:	89 45 14             	mov    %eax,0x14(%ebp)
  8027fb:	8b 45 14             	mov    0x14(%ebp),%eax
  8027fe:	83 e8 04             	sub    $0x4,%eax
  802801:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802803:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802806:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80280d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802814:	eb 1f                	jmp    802835 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802816:	83 ec 08             	sub    $0x8,%esp
  802819:	ff 75 e8             	pushl  -0x18(%ebp)
  80281c:	8d 45 14             	lea    0x14(%ebp),%eax
  80281f:	50                   	push   %eax
  802820:	e8 e7 fb ff ff       	call   80240c <getuint>
  802825:	83 c4 10             	add    $0x10,%esp
  802828:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80282b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80282e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802835:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802839:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80283c:	83 ec 04             	sub    $0x4,%esp
  80283f:	52                   	push   %edx
  802840:	ff 75 e4             	pushl  -0x1c(%ebp)
  802843:	50                   	push   %eax
  802844:	ff 75 f4             	pushl  -0xc(%ebp)
  802847:	ff 75 f0             	pushl  -0x10(%ebp)
  80284a:	ff 75 0c             	pushl  0xc(%ebp)
  80284d:	ff 75 08             	pushl  0x8(%ebp)
  802850:	e8 00 fb ff ff       	call   802355 <printnum>
  802855:	83 c4 20             	add    $0x20,%esp
			break;
  802858:	eb 46                	jmp    8028a0 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80285a:	83 ec 08             	sub    $0x8,%esp
  80285d:	ff 75 0c             	pushl  0xc(%ebp)
  802860:	53                   	push   %ebx
  802861:	8b 45 08             	mov    0x8(%ebp),%eax
  802864:	ff d0                	call   *%eax
  802866:	83 c4 10             	add    $0x10,%esp
			break;
  802869:	eb 35                	jmp    8028a0 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80286b:	c6 05 40 72 a4 00 00 	movb   $0x0,0xa47240
			break;
  802872:	eb 2c                	jmp    8028a0 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802874:	c6 05 40 72 a4 00 01 	movb   $0x1,0xa47240
			break;
  80287b:	eb 23                	jmp    8028a0 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80287d:	83 ec 08             	sub    $0x8,%esp
  802880:	ff 75 0c             	pushl  0xc(%ebp)
  802883:	6a 25                	push   $0x25
  802885:	8b 45 08             	mov    0x8(%ebp),%eax
  802888:	ff d0                	call   *%eax
  80288a:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80288d:	ff 4d 10             	decl   0x10(%ebp)
  802890:	eb 03                	jmp    802895 <vprintfmt+0x3c3>
  802892:	ff 4d 10             	decl   0x10(%ebp)
  802895:	8b 45 10             	mov    0x10(%ebp),%eax
  802898:	48                   	dec    %eax
  802899:	8a 00                	mov    (%eax),%al
  80289b:	3c 25                	cmp    $0x25,%al
  80289d:	75 f3                	jne    802892 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80289f:	90                   	nop
		}
	}
  8028a0:	e9 35 fc ff ff       	jmp    8024da <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8028a5:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8028a6:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8028a9:	5b                   	pop    %ebx
  8028aa:	5e                   	pop    %esi
  8028ab:	5d                   	pop    %ebp
  8028ac:	c3                   	ret    

008028ad <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8028ad:	55                   	push   %ebp
  8028ae:	89 e5                	mov    %esp,%ebp
  8028b0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8028b3:	8d 45 10             	lea    0x10(%ebp),%eax
  8028b6:	83 c0 04             	add    $0x4,%eax
  8028b9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8028bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8028bf:	ff 75 f4             	pushl  -0xc(%ebp)
  8028c2:	50                   	push   %eax
  8028c3:	ff 75 0c             	pushl  0xc(%ebp)
  8028c6:	ff 75 08             	pushl  0x8(%ebp)
  8028c9:	e8 04 fc ff ff       	call   8024d2 <vprintfmt>
  8028ce:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8028d1:	90                   	nop
  8028d2:	c9                   	leave  
  8028d3:	c3                   	ret    

008028d4 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8028d4:	55                   	push   %ebp
  8028d5:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8028d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028da:	8b 40 08             	mov    0x8(%eax),%eax
  8028dd:	8d 50 01             	lea    0x1(%eax),%edx
  8028e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028e3:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8028e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028e9:	8b 10                	mov    (%eax),%edx
  8028eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028ee:	8b 40 04             	mov    0x4(%eax),%eax
  8028f1:	39 c2                	cmp    %eax,%edx
  8028f3:	73 12                	jae    802907 <sprintputch+0x33>
		*b->buf++ = ch;
  8028f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028f8:	8b 00                	mov    (%eax),%eax
  8028fa:	8d 48 01             	lea    0x1(%eax),%ecx
  8028fd:	8b 55 0c             	mov    0xc(%ebp),%edx
  802900:	89 0a                	mov    %ecx,(%edx)
  802902:	8b 55 08             	mov    0x8(%ebp),%edx
  802905:	88 10                	mov    %dl,(%eax)
}
  802907:	90                   	nop
  802908:	5d                   	pop    %ebp
  802909:	c3                   	ret    

0080290a <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80290a:	55                   	push   %ebp
  80290b:	89 e5                	mov    %esp,%ebp
  80290d:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802910:	8b 45 08             	mov    0x8(%ebp),%eax
  802913:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802916:	8b 45 0c             	mov    0xc(%ebp),%eax
  802919:	8d 50 ff             	lea    -0x1(%eax),%edx
  80291c:	8b 45 08             	mov    0x8(%ebp),%eax
  80291f:	01 d0                	add    %edx,%eax
  802921:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802924:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80292b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80292f:	74 06                	je     802937 <vsnprintf+0x2d>
  802931:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802935:	7f 07                	jg     80293e <vsnprintf+0x34>
		return -E_INVAL;
  802937:	b8 03 00 00 00       	mov    $0x3,%eax
  80293c:	eb 20                	jmp    80295e <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80293e:	ff 75 14             	pushl  0x14(%ebp)
  802941:	ff 75 10             	pushl  0x10(%ebp)
  802944:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802947:	50                   	push   %eax
  802948:	68 d4 28 80 00       	push   $0x8028d4
  80294d:	e8 80 fb ff ff       	call   8024d2 <vprintfmt>
  802952:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802955:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802958:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80295b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80295e:	c9                   	leave  
  80295f:	c3                   	ret    

00802960 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802960:	55                   	push   %ebp
  802961:	89 e5                	mov    %esp,%ebp
  802963:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802966:	8d 45 10             	lea    0x10(%ebp),%eax
  802969:	83 c0 04             	add    $0x4,%eax
  80296c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80296f:	8b 45 10             	mov    0x10(%ebp),%eax
  802972:	ff 75 f4             	pushl  -0xc(%ebp)
  802975:	50                   	push   %eax
  802976:	ff 75 0c             	pushl  0xc(%ebp)
  802979:	ff 75 08             	pushl  0x8(%ebp)
  80297c:	e8 89 ff ff ff       	call   80290a <vsnprintf>
  802981:	83 c4 10             	add    $0x10,%esp
  802984:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802987:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80298a:	c9                   	leave  
  80298b:	c3                   	ret    

0080298c <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80298c:	55                   	push   %ebp
  80298d:	89 e5                	mov    %esp,%ebp
  80298f:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  802992:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802999:	eb 06                	jmp    8029a1 <strlen+0x15>
		n++;
  80299b:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80299e:	ff 45 08             	incl   0x8(%ebp)
  8029a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a4:	8a 00                	mov    (%eax),%al
  8029a6:	84 c0                	test   %al,%al
  8029a8:	75 f1                	jne    80299b <strlen+0xf>
		n++;
	return n;
  8029aa:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8029ad:	c9                   	leave  
  8029ae:	c3                   	ret    

008029af <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8029af:	55                   	push   %ebp
  8029b0:	89 e5                	mov    %esp,%ebp
  8029b2:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8029b5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8029bc:	eb 09                	jmp    8029c7 <strnlen+0x18>
		n++;
  8029be:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8029c1:	ff 45 08             	incl   0x8(%ebp)
  8029c4:	ff 4d 0c             	decl   0xc(%ebp)
  8029c7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8029cb:	74 09                	je     8029d6 <strnlen+0x27>
  8029cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8029d0:	8a 00                	mov    (%eax),%al
  8029d2:	84 c0                	test   %al,%al
  8029d4:	75 e8                	jne    8029be <strnlen+0xf>
		n++;
	return n;
  8029d6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8029d9:	c9                   	leave  
  8029da:	c3                   	ret    

008029db <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8029db:	55                   	push   %ebp
  8029dc:	89 e5                	mov    %esp,%ebp
  8029de:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8029e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8029e4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8029e7:	90                   	nop
  8029e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8029eb:	8d 50 01             	lea    0x1(%eax),%edx
  8029ee:	89 55 08             	mov    %edx,0x8(%ebp)
  8029f1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029f4:	8d 4a 01             	lea    0x1(%edx),%ecx
  8029f7:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8029fa:	8a 12                	mov    (%edx),%dl
  8029fc:	88 10                	mov    %dl,(%eax)
  8029fe:	8a 00                	mov    (%eax),%al
  802a00:	84 c0                	test   %al,%al
  802a02:	75 e4                	jne    8029e8 <strcpy+0xd>
		/* do nothing */;
	return ret;
  802a04:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802a07:	c9                   	leave  
  802a08:	c3                   	ret    

00802a09 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802a09:	55                   	push   %ebp
  802a0a:	89 e5                	mov    %esp,%ebp
  802a0c:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802a0f:	8b 45 08             	mov    0x8(%ebp),%eax
  802a12:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802a15:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802a1c:	eb 1f                	jmp    802a3d <strncpy+0x34>
		*dst++ = *src;
  802a1e:	8b 45 08             	mov    0x8(%ebp),%eax
  802a21:	8d 50 01             	lea    0x1(%eax),%edx
  802a24:	89 55 08             	mov    %edx,0x8(%ebp)
  802a27:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a2a:	8a 12                	mov    (%edx),%dl
  802a2c:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802a2e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a31:	8a 00                	mov    (%eax),%al
  802a33:	84 c0                	test   %al,%al
  802a35:	74 03                	je     802a3a <strncpy+0x31>
			src++;
  802a37:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802a3a:	ff 45 fc             	incl   -0x4(%ebp)
  802a3d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a40:	3b 45 10             	cmp    0x10(%ebp),%eax
  802a43:	72 d9                	jb     802a1e <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802a45:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802a48:	c9                   	leave  
  802a49:	c3                   	ret    

00802a4a <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802a4a:	55                   	push   %ebp
  802a4b:	89 e5                	mov    %esp,%ebp
  802a4d:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802a50:	8b 45 08             	mov    0x8(%ebp),%eax
  802a53:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802a56:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a5a:	74 30                	je     802a8c <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802a5c:	eb 16                	jmp    802a74 <strlcpy+0x2a>
			*dst++ = *src++;
  802a5e:	8b 45 08             	mov    0x8(%ebp),%eax
  802a61:	8d 50 01             	lea    0x1(%eax),%edx
  802a64:	89 55 08             	mov    %edx,0x8(%ebp)
  802a67:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a6a:	8d 4a 01             	lea    0x1(%edx),%ecx
  802a6d:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802a70:	8a 12                	mov    (%edx),%dl
  802a72:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802a74:	ff 4d 10             	decl   0x10(%ebp)
  802a77:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a7b:	74 09                	je     802a86 <strlcpy+0x3c>
  802a7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a80:	8a 00                	mov    (%eax),%al
  802a82:	84 c0                	test   %al,%al
  802a84:	75 d8                	jne    802a5e <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802a86:	8b 45 08             	mov    0x8(%ebp),%eax
  802a89:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  802a8c:	8b 55 08             	mov    0x8(%ebp),%edx
  802a8f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a92:	29 c2                	sub    %eax,%edx
  802a94:	89 d0                	mov    %edx,%eax
}
  802a96:	c9                   	leave  
  802a97:	c3                   	ret    

00802a98 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802a98:	55                   	push   %ebp
  802a99:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802a9b:	eb 06                	jmp    802aa3 <strcmp+0xb>
		p++, q++;
  802a9d:	ff 45 08             	incl   0x8(%ebp)
  802aa0:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  802aa3:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa6:	8a 00                	mov    (%eax),%al
  802aa8:	84 c0                	test   %al,%al
  802aaa:	74 0e                	je     802aba <strcmp+0x22>
  802aac:	8b 45 08             	mov    0x8(%ebp),%eax
  802aaf:	8a 10                	mov    (%eax),%dl
  802ab1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ab4:	8a 00                	mov    (%eax),%al
  802ab6:	38 c2                	cmp    %al,%dl
  802ab8:	74 e3                	je     802a9d <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  802aba:	8b 45 08             	mov    0x8(%ebp),%eax
  802abd:	8a 00                	mov    (%eax),%al
  802abf:	0f b6 d0             	movzbl %al,%edx
  802ac2:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ac5:	8a 00                	mov    (%eax),%al
  802ac7:	0f b6 c0             	movzbl %al,%eax
  802aca:	29 c2                	sub    %eax,%edx
  802acc:	89 d0                	mov    %edx,%eax
}
  802ace:	5d                   	pop    %ebp
  802acf:	c3                   	ret    

00802ad0 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802ad0:	55                   	push   %ebp
  802ad1:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802ad3:	eb 09                	jmp    802ade <strncmp+0xe>
		n--, p++, q++;
  802ad5:	ff 4d 10             	decl   0x10(%ebp)
  802ad8:	ff 45 08             	incl   0x8(%ebp)
  802adb:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802ade:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802ae2:	74 17                	je     802afb <strncmp+0x2b>
  802ae4:	8b 45 08             	mov    0x8(%ebp),%eax
  802ae7:	8a 00                	mov    (%eax),%al
  802ae9:	84 c0                	test   %al,%al
  802aeb:	74 0e                	je     802afb <strncmp+0x2b>
  802aed:	8b 45 08             	mov    0x8(%ebp),%eax
  802af0:	8a 10                	mov    (%eax),%dl
  802af2:	8b 45 0c             	mov    0xc(%ebp),%eax
  802af5:	8a 00                	mov    (%eax),%al
  802af7:	38 c2                	cmp    %al,%dl
  802af9:	74 da                	je     802ad5 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802afb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802aff:	75 07                	jne    802b08 <strncmp+0x38>
		return 0;
  802b01:	b8 00 00 00 00       	mov    $0x0,%eax
  802b06:	eb 14                	jmp    802b1c <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802b08:	8b 45 08             	mov    0x8(%ebp),%eax
  802b0b:	8a 00                	mov    (%eax),%al
  802b0d:	0f b6 d0             	movzbl %al,%edx
  802b10:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b13:	8a 00                	mov    (%eax),%al
  802b15:	0f b6 c0             	movzbl %al,%eax
  802b18:	29 c2                	sub    %eax,%edx
  802b1a:	89 d0                	mov    %edx,%eax
}
  802b1c:	5d                   	pop    %ebp
  802b1d:	c3                   	ret    

00802b1e <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802b1e:	55                   	push   %ebp
  802b1f:	89 e5                	mov    %esp,%ebp
  802b21:	83 ec 04             	sub    $0x4,%esp
  802b24:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b27:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802b2a:	eb 12                	jmp    802b3e <strchr+0x20>
		if (*s == c)
  802b2c:	8b 45 08             	mov    0x8(%ebp),%eax
  802b2f:	8a 00                	mov    (%eax),%al
  802b31:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802b34:	75 05                	jne    802b3b <strchr+0x1d>
			return (char *) s;
  802b36:	8b 45 08             	mov    0x8(%ebp),%eax
  802b39:	eb 11                	jmp    802b4c <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802b3b:	ff 45 08             	incl   0x8(%ebp)
  802b3e:	8b 45 08             	mov    0x8(%ebp),%eax
  802b41:	8a 00                	mov    (%eax),%al
  802b43:	84 c0                	test   %al,%al
  802b45:	75 e5                	jne    802b2c <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802b47:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802b4c:	c9                   	leave  
  802b4d:	c3                   	ret    

00802b4e <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802b4e:	55                   	push   %ebp
  802b4f:	89 e5                	mov    %esp,%ebp
  802b51:	83 ec 04             	sub    $0x4,%esp
  802b54:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b57:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802b5a:	eb 0d                	jmp    802b69 <strfind+0x1b>
		if (*s == c)
  802b5c:	8b 45 08             	mov    0x8(%ebp),%eax
  802b5f:	8a 00                	mov    (%eax),%al
  802b61:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802b64:	74 0e                	je     802b74 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802b66:	ff 45 08             	incl   0x8(%ebp)
  802b69:	8b 45 08             	mov    0x8(%ebp),%eax
  802b6c:	8a 00                	mov    (%eax),%al
  802b6e:	84 c0                	test   %al,%al
  802b70:	75 ea                	jne    802b5c <strfind+0xe>
  802b72:	eb 01                	jmp    802b75 <strfind+0x27>
		if (*s == c)
			break;
  802b74:	90                   	nop
	return (char *) s;
  802b75:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802b78:	c9                   	leave  
  802b79:	c3                   	ret    

00802b7a <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802b7a:	55                   	push   %ebp
  802b7b:	89 e5                	mov    %esp,%ebp
  802b7d:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802b80:	8b 45 08             	mov    0x8(%ebp),%eax
  802b83:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802b86:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802b8a:	76 63                	jbe    802bef <memset+0x75>
		uint64 data_block = c;
  802b8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b8f:	99                   	cltd   
  802b90:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802b93:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802b96:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b99:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b9c:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802ba0:	c1 e0 08             	shl    $0x8,%eax
  802ba3:	09 45 f0             	or     %eax,-0x10(%ebp)
  802ba6:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  802ba9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bac:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802baf:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802bb3:	c1 e0 10             	shl    $0x10,%eax
  802bb6:	09 45 f0             	or     %eax,-0x10(%ebp)
  802bb9:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802bbc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bbf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802bc2:	89 c2                	mov    %eax,%edx
  802bc4:	b8 00 00 00 00       	mov    $0x0,%eax
  802bc9:	09 45 f0             	or     %eax,-0x10(%ebp)
  802bcc:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802bcf:	eb 18                	jmp    802be9 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802bd1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802bd4:	8d 41 08             	lea    0x8(%ecx),%eax
  802bd7:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802bda:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bdd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802be0:	89 01                	mov    %eax,(%ecx)
  802be2:	89 51 04             	mov    %edx,0x4(%ecx)
  802be5:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802be9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802bed:	77 e2                	ja     802bd1 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802bef:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802bf3:	74 23                	je     802c18 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802bf5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bf8:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802bfb:	eb 0e                	jmp    802c0b <memset+0x91>
			*p8++ = (uint8)c;
  802bfd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c00:	8d 50 01             	lea    0x1(%eax),%edx
  802c03:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802c06:	8b 55 0c             	mov    0xc(%ebp),%edx
  802c09:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802c0b:	8b 45 10             	mov    0x10(%ebp),%eax
  802c0e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c11:	89 55 10             	mov    %edx,0x10(%ebp)
  802c14:	85 c0                	test   %eax,%eax
  802c16:	75 e5                	jne    802bfd <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802c18:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802c1b:	c9                   	leave  
  802c1c:	c3                   	ret    

00802c1d <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802c1d:	55                   	push   %ebp
  802c1e:	89 e5                	mov    %esp,%ebp
  802c20:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802c23:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c26:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802c29:	8b 45 08             	mov    0x8(%ebp),%eax
  802c2c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802c2f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802c33:	76 24                	jbe    802c59 <memcpy+0x3c>
		while(n >= 8){
  802c35:	eb 1c                	jmp    802c53 <memcpy+0x36>
			*d64 = *s64;
  802c37:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c3a:	8b 50 04             	mov    0x4(%eax),%edx
  802c3d:	8b 00                	mov    (%eax),%eax
  802c3f:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802c42:	89 01                	mov    %eax,(%ecx)
  802c44:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802c47:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802c4b:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802c4f:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802c53:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802c57:	77 de                	ja     802c37 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802c59:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c5d:	74 31                	je     802c90 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802c5f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c62:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802c65:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c68:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802c6b:	eb 16                	jmp    802c83 <memcpy+0x66>
			*d8++ = *s8++;
  802c6d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c70:	8d 50 01             	lea    0x1(%eax),%edx
  802c73:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802c76:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c79:	8d 4a 01             	lea    0x1(%edx),%ecx
  802c7c:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802c7f:	8a 12                	mov    (%edx),%dl
  802c81:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802c83:	8b 45 10             	mov    0x10(%ebp),%eax
  802c86:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c89:	89 55 10             	mov    %edx,0x10(%ebp)
  802c8c:	85 c0                	test   %eax,%eax
  802c8e:	75 dd                	jne    802c6d <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802c90:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802c93:	c9                   	leave  
  802c94:	c3                   	ret    

00802c95 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802c95:	55                   	push   %ebp
  802c96:	89 e5                	mov    %esp,%ebp
  802c98:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802c9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c9e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802ca1:	8b 45 08             	mov    0x8(%ebp),%eax
  802ca4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802ca7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802caa:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802cad:	73 50                	jae    802cff <memmove+0x6a>
  802caf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802cb2:	8b 45 10             	mov    0x10(%ebp),%eax
  802cb5:	01 d0                	add    %edx,%eax
  802cb7:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802cba:	76 43                	jbe    802cff <memmove+0x6a>
		s += n;
  802cbc:	8b 45 10             	mov    0x10(%ebp),%eax
  802cbf:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802cc2:	8b 45 10             	mov    0x10(%ebp),%eax
  802cc5:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802cc8:	eb 10                	jmp    802cda <memmove+0x45>
			*--d = *--s;
  802cca:	ff 4d f8             	decl   -0x8(%ebp)
  802ccd:	ff 4d fc             	decl   -0x4(%ebp)
  802cd0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802cd3:	8a 10                	mov    (%eax),%dl
  802cd5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cd8:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802cda:	8b 45 10             	mov    0x10(%ebp),%eax
  802cdd:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ce0:	89 55 10             	mov    %edx,0x10(%ebp)
  802ce3:	85 c0                	test   %eax,%eax
  802ce5:	75 e3                	jne    802cca <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802ce7:	eb 23                	jmp    802d0c <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802ce9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cec:	8d 50 01             	lea    0x1(%eax),%edx
  802cef:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802cf2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802cf5:	8d 4a 01             	lea    0x1(%edx),%ecx
  802cf8:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802cfb:	8a 12                	mov    (%edx),%dl
  802cfd:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802cff:	8b 45 10             	mov    0x10(%ebp),%eax
  802d02:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d05:	89 55 10             	mov    %edx,0x10(%ebp)
  802d08:	85 c0                	test   %eax,%eax
  802d0a:	75 dd                	jne    802ce9 <memmove+0x54>
			*d++ = *s++;

	return dst;
  802d0c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802d0f:	c9                   	leave  
  802d10:	c3                   	ret    

00802d11 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802d11:	55                   	push   %ebp
  802d12:	89 e5                	mov    %esp,%ebp
  802d14:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802d17:	8b 45 08             	mov    0x8(%ebp),%eax
  802d1a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802d1d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d20:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802d23:	eb 2a                	jmp    802d4f <memcmp+0x3e>
		if (*s1 != *s2)
  802d25:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d28:	8a 10                	mov    (%eax),%dl
  802d2a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d2d:	8a 00                	mov    (%eax),%al
  802d2f:	38 c2                	cmp    %al,%dl
  802d31:	74 16                	je     802d49 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802d33:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d36:	8a 00                	mov    (%eax),%al
  802d38:	0f b6 d0             	movzbl %al,%edx
  802d3b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d3e:	8a 00                	mov    (%eax),%al
  802d40:	0f b6 c0             	movzbl %al,%eax
  802d43:	29 c2                	sub    %eax,%edx
  802d45:	89 d0                	mov    %edx,%eax
  802d47:	eb 18                	jmp    802d61 <memcmp+0x50>
		s1++, s2++;
  802d49:	ff 45 fc             	incl   -0x4(%ebp)
  802d4c:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802d4f:	8b 45 10             	mov    0x10(%ebp),%eax
  802d52:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d55:	89 55 10             	mov    %edx,0x10(%ebp)
  802d58:	85 c0                	test   %eax,%eax
  802d5a:	75 c9                	jne    802d25 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802d5c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802d61:	c9                   	leave  
  802d62:	c3                   	ret    

00802d63 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802d63:	55                   	push   %ebp
  802d64:	89 e5                	mov    %esp,%ebp
  802d66:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802d69:	8b 55 08             	mov    0x8(%ebp),%edx
  802d6c:	8b 45 10             	mov    0x10(%ebp),%eax
  802d6f:	01 d0                	add    %edx,%eax
  802d71:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802d74:	eb 15                	jmp    802d8b <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802d76:	8b 45 08             	mov    0x8(%ebp),%eax
  802d79:	8a 00                	mov    (%eax),%al
  802d7b:	0f b6 d0             	movzbl %al,%edx
  802d7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d81:	0f b6 c0             	movzbl %al,%eax
  802d84:	39 c2                	cmp    %eax,%edx
  802d86:	74 0d                	je     802d95 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802d88:	ff 45 08             	incl   0x8(%ebp)
  802d8b:	8b 45 08             	mov    0x8(%ebp),%eax
  802d8e:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802d91:	72 e3                	jb     802d76 <memfind+0x13>
  802d93:	eb 01                	jmp    802d96 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802d95:	90                   	nop
	return (void *) s;
  802d96:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802d99:	c9                   	leave  
  802d9a:	c3                   	ret    

00802d9b <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802d9b:	55                   	push   %ebp
  802d9c:	89 e5                	mov    %esp,%ebp
  802d9e:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802da1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802da8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802daf:	eb 03                	jmp    802db4 <strtol+0x19>
		s++;
  802db1:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802db4:	8b 45 08             	mov    0x8(%ebp),%eax
  802db7:	8a 00                	mov    (%eax),%al
  802db9:	3c 20                	cmp    $0x20,%al
  802dbb:	74 f4                	je     802db1 <strtol+0x16>
  802dbd:	8b 45 08             	mov    0x8(%ebp),%eax
  802dc0:	8a 00                	mov    (%eax),%al
  802dc2:	3c 09                	cmp    $0x9,%al
  802dc4:	74 eb                	je     802db1 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802dc6:	8b 45 08             	mov    0x8(%ebp),%eax
  802dc9:	8a 00                	mov    (%eax),%al
  802dcb:	3c 2b                	cmp    $0x2b,%al
  802dcd:	75 05                	jne    802dd4 <strtol+0x39>
		s++;
  802dcf:	ff 45 08             	incl   0x8(%ebp)
  802dd2:	eb 13                	jmp    802de7 <strtol+0x4c>
	else if (*s == '-')
  802dd4:	8b 45 08             	mov    0x8(%ebp),%eax
  802dd7:	8a 00                	mov    (%eax),%al
  802dd9:	3c 2d                	cmp    $0x2d,%al
  802ddb:	75 0a                	jne    802de7 <strtol+0x4c>
		s++, neg = 1;
  802ddd:	ff 45 08             	incl   0x8(%ebp)
  802de0:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802de7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802deb:	74 06                	je     802df3 <strtol+0x58>
  802ded:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802df1:	75 20                	jne    802e13 <strtol+0x78>
  802df3:	8b 45 08             	mov    0x8(%ebp),%eax
  802df6:	8a 00                	mov    (%eax),%al
  802df8:	3c 30                	cmp    $0x30,%al
  802dfa:	75 17                	jne    802e13 <strtol+0x78>
  802dfc:	8b 45 08             	mov    0x8(%ebp),%eax
  802dff:	40                   	inc    %eax
  802e00:	8a 00                	mov    (%eax),%al
  802e02:	3c 78                	cmp    $0x78,%al
  802e04:	75 0d                	jne    802e13 <strtol+0x78>
		s += 2, base = 16;
  802e06:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802e0a:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802e11:	eb 28                	jmp    802e3b <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802e13:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802e17:	75 15                	jne    802e2e <strtol+0x93>
  802e19:	8b 45 08             	mov    0x8(%ebp),%eax
  802e1c:	8a 00                	mov    (%eax),%al
  802e1e:	3c 30                	cmp    $0x30,%al
  802e20:	75 0c                	jne    802e2e <strtol+0x93>
		s++, base = 8;
  802e22:	ff 45 08             	incl   0x8(%ebp)
  802e25:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802e2c:	eb 0d                	jmp    802e3b <strtol+0xa0>
	else if (base == 0)
  802e2e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802e32:	75 07                	jne    802e3b <strtol+0xa0>
		base = 10;
  802e34:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802e3b:	8b 45 08             	mov    0x8(%ebp),%eax
  802e3e:	8a 00                	mov    (%eax),%al
  802e40:	3c 2f                	cmp    $0x2f,%al
  802e42:	7e 19                	jle    802e5d <strtol+0xc2>
  802e44:	8b 45 08             	mov    0x8(%ebp),%eax
  802e47:	8a 00                	mov    (%eax),%al
  802e49:	3c 39                	cmp    $0x39,%al
  802e4b:	7f 10                	jg     802e5d <strtol+0xc2>
			dig = *s - '0';
  802e4d:	8b 45 08             	mov    0x8(%ebp),%eax
  802e50:	8a 00                	mov    (%eax),%al
  802e52:	0f be c0             	movsbl %al,%eax
  802e55:	83 e8 30             	sub    $0x30,%eax
  802e58:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e5b:	eb 42                	jmp    802e9f <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802e5d:	8b 45 08             	mov    0x8(%ebp),%eax
  802e60:	8a 00                	mov    (%eax),%al
  802e62:	3c 60                	cmp    $0x60,%al
  802e64:	7e 19                	jle    802e7f <strtol+0xe4>
  802e66:	8b 45 08             	mov    0x8(%ebp),%eax
  802e69:	8a 00                	mov    (%eax),%al
  802e6b:	3c 7a                	cmp    $0x7a,%al
  802e6d:	7f 10                	jg     802e7f <strtol+0xe4>
			dig = *s - 'a' + 10;
  802e6f:	8b 45 08             	mov    0x8(%ebp),%eax
  802e72:	8a 00                	mov    (%eax),%al
  802e74:	0f be c0             	movsbl %al,%eax
  802e77:	83 e8 57             	sub    $0x57,%eax
  802e7a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e7d:	eb 20                	jmp    802e9f <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802e7f:	8b 45 08             	mov    0x8(%ebp),%eax
  802e82:	8a 00                	mov    (%eax),%al
  802e84:	3c 40                	cmp    $0x40,%al
  802e86:	7e 39                	jle    802ec1 <strtol+0x126>
  802e88:	8b 45 08             	mov    0x8(%ebp),%eax
  802e8b:	8a 00                	mov    (%eax),%al
  802e8d:	3c 5a                	cmp    $0x5a,%al
  802e8f:	7f 30                	jg     802ec1 <strtol+0x126>
			dig = *s - 'A' + 10;
  802e91:	8b 45 08             	mov    0x8(%ebp),%eax
  802e94:	8a 00                	mov    (%eax),%al
  802e96:	0f be c0             	movsbl %al,%eax
  802e99:	83 e8 37             	sub    $0x37,%eax
  802e9c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802e9f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ea2:	3b 45 10             	cmp    0x10(%ebp),%eax
  802ea5:	7d 19                	jge    802ec0 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802ea7:	ff 45 08             	incl   0x8(%ebp)
  802eaa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ead:	0f af 45 10          	imul   0x10(%ebp),%eax
  802eb1:	89 c2                	mov    %eax,%edx
  802eb3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eb6:	01 d0                	add    %edx,%eax
  802eb8:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802ebb:	e9 7b ff ff ff       	jmp    802e3b <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802ec0:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802ec1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802ec5:	74 08                	je     802ecf <strtol+0x134>
		*endptr = (char *) s;
  802ec7:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eca:	8b 55 08             	mov    0x8(%ebp),%edx
  802ecd:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802ecf:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802ed3:	74 07                	je     802edc <strtol+0x141>
  802ed5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ed8:	f7 d8                	neg    %eax
  802eda:	eb 03                	jmp    802edf <strtol+0x144>
  802edc:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802edf:	c9                   	leave  
  802ee0:	c3                   	ret    

00802ee1 <ltostr>:

void
ltostr(long value, char *str)
{
  802ee1:	55                   	push   %ebp
  802ee2:	89 e5                	mov    %esp,%ebp
  802ee4:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802ee7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802eee:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802ef5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ef9:	79 13                	jns    802f0e <ltostr+0x2d>
	{
		neg = 1;
  802efb:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802f02:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f05:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802f08:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802f0b:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802f0e:	8b 45 08             	mov    0x8(%ebp),%eax
  802f11:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802f16:	99                   	cltd   
  802f17:	f7 f9                	idiv   %ecx
  802f19:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802f1c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f1f:	8d 50 01             	lea    0x1(%eax),%edx
  802f22:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802f25:	89 c2                	mov    %eax,%edx
  802f27:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f2a:	01 d0                	add    %edx,%eax
  802f2c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802f2f:	83 c2 30             	add    $0x30,%edx
  802f32:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802f34:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802f37:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802f3c:	f7 e9                	imul   %ecx
  802f3e:	c1 fa 02             	sar    $0x2,%edx
  802f41:	89 c8                	mov    %ecx,%eax
  802f43:	c1 f8 1f             	sar    $0x1f,%eax
  802f46:	29 c2                	sub    %eax,%edx
  802f48:	89 d0                	mov    %edx,%eax
  802f4a:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802f4d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802f51:	75 bb                	jne    802f0e <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802f53:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802f5a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f5d:	48                   	dec    %eax
  802f5e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802f61:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802f65:	74 3d                	je     802fa4 <ltostr+0xc3>
		start = 1 ;
  802f67:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802f6e:	eb 34                	jmp    802fa4 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802f70:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f73:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f76:	01 d0                	add    %edx,%eax
  802f78:	8a 00                	mov    (%eax),%al
  802f7a:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802f7d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f80:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f83:	01 c2                	add    %eax,%edx
  802f85:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802f88:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f8b:	01 c8                	add    %ecx,%eax
  802f8d:	8a 00                	mov    (%eax),%al
  802f8f:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802f91:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802f94:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f97:	01 c2                	add    %eax,%edx
  802f99:	8a 45 eb             	mov    -0x15(%ebp),%al
  802f9c:	88 02                	mov    %al,(%edx)
		start++ ;
  802f9e:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802fa1:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802fa4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fa7:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802faa:	7c c4                	jl     802f70 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802fac:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802faf:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fb2:	01 d0                	add    %edx,%eax
  802fb4:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802fb7:	90                   	nop
  802fb8:	c9                   	leave  
  802fb9:	c3                   	ret    

00802fba <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802fba:	55                   	push   %ebp
  802fbb:	89 e5                	mov    %esp,%ebp
  802fbd:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802fc0:	ff 75 08             	pushl  0x8(%ebp)
  802fc3:	e8 c4 f9 ff ff       	call   80298c <strlen>
  802fc8:	83 c4 04             	add    $0x4,%esp
  802fcb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802fce:	ff 75 0c             	pushl  0xc(%ebp)
  802fd1:	e8 b6 f9 ff ff       	call   80298c <strlen>
  802fd6:	83 c4 04             	add    $0x4,%esp
  802fd9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802fdc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802fe3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802fea:	eb 17                	jmp    803003 <strcconcat+0x49>
		final[s] = str1[s] ;
  802fec:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802fef:	8b 45 10             	mov    0x10(%ebp),%eax
  802ff2:	01 c2                	add    %eax,%edx
  802ff4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802ff7:	8b 45 08             	mov    0x8(%ebp),%eax
  802ffa:	01 c8                	add    %ecx,%eax
  802ffc:	8a 00                	mov    (%eax),%al
  802ffe:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  803000:	ff 45 fc             	incl   -0x4(%ebp)
  803003:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803006:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803009:	7c e1                	jl     802fec <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80300b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  803012:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  803019:	eb 1f                	jmp    80303a <strcconcat+0x80>
		final[s++] = str2[i] ;
  80301b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80301e:	8d 50 01             	lea    0x1(%eax),%edx
  803021:	89 55 fc             	mov    %edx,-0x4(%ebp)
  803024:	89 c2                	mov    %eax,%edx
  803026:	8b 45 10             	mov    0x10(%ebp),%eax
  803029:	01 c2                	add    %eax,%edx
  80302b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80302e:	8b 45 0c             	mov    0xc(%ebp),%eax
  803031:	01 c8                	add    %ecx,%eax
  803033:	8a 00                	mov    (%eax),%al
  803035:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  803037:	ff 45 f8             	incl   -0x8(%ebp)
  80303a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80303d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  803040:	7c d9                	jl     80301b <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  803042:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803045:	8b 45 10             	mov    0x10(%ebp),%eax
  803048:	01 d0                	add    %edx,%eax
  80304a:	c6 00 00             	movb   $0x0,(%eax)
}
  80304d:	90                   	nop
  80304e:	c9                   	leave  
  80304f:	c3                   	ret    

00803050 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  803050:	55                   	push   %ebp
  803051:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  803053:	8b 45 14             	mov    0x14(%ebp),%eax
  803056:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80305c:	8b 45 14             	mov    0x14(%ebp),%eax
  80305f:	8b 00                	mov    (%eax),%eax
  803061:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803068:	8b 45 10             	mov    0x10(%ebp),%eax
  80306b:	01 d0                	add    %edx,%eax
  80306d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  803073:	eb 0c                	jmp    803081 <strsplit+0x31>
			*string++ = 0;
  803075:	8b 45 08             	mov    0x8(%ebp),%eax
  803078:	8d 50 01             	lea    0x1(%eax),%edx
  80307b:	89 55 08             	mov    %edx,0x8(%ebp)
  80307e:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  803081:	8b 45 08             	mov    0x8(%ebp),%eax
  803084:	8a 00                	mov    (%eax),%al
  803086:	84 c0                	test   %al,%al
  803088:	74 18                	je     8030a2 <strsplit+0x52>
  80308a:	8b 45 08             	mov    0x8(%ebp),%eax
  80308d:	8a 00                	mov    (%eax),%al
  80308f:	0f be c0             	movsbl %al,%eax
  803092:	50                   	push   %eax
  803093:	ff 75 0c             	pushl  0xc(%ebp)
  803096:	e8 83 fa ff ff       	call   802b1e <strchr>
  80309b:	83 c4 08             	add    $0x8,%esp
  80309e:	85 c0                	test   %eax,%eax
  8030a0:	75 d3                	jne    803075 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8030a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8030a5:	8a 00                	mov    (%eax),%al
  8030a7:	84 c0                	test   %al,%al
  8030a9:	74 5a                	je     803105 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8030ab:	8b 45 14             	mov    0x14(%ebp),%eax
  8030ae:	8b 00                	mov    (%eax),%eax
  8030b0:	83 f8 0f             	cmp    $0xf,%eax
  8030b3:	75 07                	jne    8030bc <strsplit+0x6c>
		{
			return 0;
  8030b5:	b8 00 00 00 00       	mov    $0x0,%eax
  8030ba:	eb 66                	jmp    803122 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8030bc:	8b 45 14             	mov    0x14(%ebp),%eax
  8030bf:	8b 00                	mov    (%eax),%eax
  8030c1:	8d 48 01             	lea    0x1(%eax),%ecx
  8030c4:	8b 55 14             	mov    0x14(%ebp),%edx
  8030c7:	89 0a                	mov    %ecx,(%edx)
  8030c9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8030d0:	8b 45 10             	mov    0x10(%ebp),%eax
  8030d3:	01 c2                	add    %eax,%edx
  8030d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8030d8:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8030da:	eb 03                	jmp    8030df <strsplit+0x8f>
			string++;
  8030dc:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8030df:	8b 45 08             	mov    0x8(%ebp),%eax
  8030e2:	8a 00                	mov    (%eax),%al
  8030e4:	84 c0                	test   %al,%al
  8030e6:	74 8b                	je     803073 <strsplit+0x23>
  8030e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8030eb:	8a 00                	mov    (%eax),%al
  8030ed:	0f be c0             	movsbl %al,%eax
  8030f0:	50                   	push   %eax
  8030f1:	ff 75 0c             	pushl  0xc(%ebp)
  8030f4:	e8 25 fa ff ff       	call   802b1e <strchr>
  8030f9:	83 c4 08             	add    $0x8,%esp
  8030fc:	85 c0                	test   %eax,%eax
  8030fe:	74 dc                	je     8030dc <strsplit+0x8c>
			string++;
	}
  803100:	e9 6e ff ff ff       	jmp    803073 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  803105:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  803106:	8b 45 14             	mov    0x14(%ebp),%eax
  803109:	8b 00                	mov    (%eax),%eax
  80310b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803112:	8b 45 10             	mov    0x10(%ebp),%eax
  803115:	01 d0                	add    %edx,%eax
  803117:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80311d:	b8 01 00 00 00       	mov    $0x1,%eax
}
  803122:	c9                   	leave  
  803123:	c3                   	ret    

00803124 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  803124:	55                   	push   %ebp
  803125:	89 e5                	mov    %esp,%ebp
  803127:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80312a:	8b 45 08             	mov    0x8(%ebp),%eax
  80312d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  803130:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  803137:	eb 4a                	jmp    803183 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  803139:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80313c:	8b 45 08             	mov    0x8(%ebp),%eax
  80313f:	01 c2                	add    %eax,%edx
  803141:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803144:	8b 45 0c             	mov    0xc(%ebp),%eax
  803147:	01 c8                	add    %ecx,%eax
  803149:	8a 00                	mov    (%eax),%al
  80314b:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80314d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803150:	8b 45 0c             	mov    0xc(%ebp),%eax
  803153:	01 d0                	add    %edx,%eax
  803155:	8a 00                	mov    (%eax),%al
  803157:	3c 40                	cmp    $0x40,%al
  803159:	7e 25                	jle    803180 <str2lower+0x5c>
  80315b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80315e:	8b 45 0c             	mov    0xc(%ebp),%eax
  803161:	01 d0                	add    %edx,%eax
  803163:	8a 00                	mov    (%eax),%al
  803165:	3c 5a                	cmp    $0x5a,%al
  803167:	7f 17                	jg     803180 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  803169:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80316c:	8b 45 08             	mov    0x8(%ebp),%eax
  80316f:	01 d0                	add    %edx,%eax
  803171:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803174:	8b 55 08             	mov    0x8(%ebp),%edx
  803177:	01 ca                	add    %ecx,%edx
  803179:	8a 12                	mov    (%edx),%dl
  80317b:	83 c2 20             	add    $0x20,%edx
  80317e:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  803180:	ff 45 fc             	incl   -0x4(%ebp)
  803183:	ff 75 0c             	pushl  0xc(%ebp)
  803186:	e8 01 f8 ff ff       	call   80298c <strlen>
  80318b:	83 c4 04             	add    $0x4,%esp
  80318e:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  803191:	7f a6                	jg     803139 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  803193:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  803196:	c9                   	leave  
  803197:	c3                   	ret    

00803198 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  803198:	55                   	push   %ebp
  803199:	89 e5                	mov    %esp,%ebp
  80319b:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  80319e:	a1 08 70 80 00       	mov    0x807008,%eax
  8031a3:	85 c0                	test   %eax,%eax
  8031a5:	74 2d                	je     8031d4 <uheap_init+0x3c>
	{
		buddy_init();
  8031a7:	e8 bc 11 00 00       	call   804368 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8031ac:	e8 66 10 00 00       	call   804217 <sys_get_uheap_strategy>
  8031b1:	a3 4c 72 a4 00       	mov    %eax,0xa4724c
		uheapPageAllocStart = USER_HEAP_START;
  8031b6:	c7 05 20 73 a4 00 00 	movl   $0x80000000,0xa47320
  8031bd:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8031c0:	c7 05 54 72 a4 00 00 	movl   $0x80000000,0xa47254
  8031c7:	00 00 80 
		__firstTimeFlag = 0;
  8031ca:	c7 05 08 70 80 00 00 	movl   $0x0,0x807008
  8031d1:	00 00 00 
	}
}
  8031d4:	90                   	nop
  8031d5:	c9                   	leave  
  8031d6:	c3                   	ret    

008031d7 <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  8031d7:	55                   	push   %ebp
  8031d8:	89 e5                	mov    %esp,%ebp
  8031da:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  8031dd:	83 ec 0c             	sub    $0xc,%esp
  8031e0:	68 00 10 00 00       	push   $0x1000
  8031e5:	e8 67 00 00 00       	call   803251 <malloc>
  8031ea:	83 c4 10             	add    $0x10,%esp
  8031ed:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  8031f0:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8031f4:	75 07                	jne    8031fd <create_buddy_space+0x26>
  8031f6:	b8 00 00 00 00       	mov    $0x0,%eax
  8031fb:	eb 1f                	jmp    80321c <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  8031fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803200:	05 00 00 00 80       	add    $0x80000000,%eax
  803205:	c1 e8 0c             	shr    $0xc,%eax
  803208:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  80320b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80320e:	c7 04 85 40 72 9c 00 	movl   $0x3,0x9c7240(,%eax,4)
  803215:	03 00 00 00 
	return va;
  803219:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80321c:	c9                   	leave  
  80321d:	c3                   	ret    

0080321e <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  80321e:	55                   	push   %ebp
  80321f:	89 e5                	mov    %esp,%ebp
  803221:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  803224:	8b 45 08             	mov    0x8(%ebp),%eax
  803227:	05 00 00 00 80       	add    $0x80000000,%eax
  80322c:	c1 e8 0c             	shr    $0xc,%eax
  80322f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  803232:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803235:	c7 04 85 40 72 9c 00 	movl   $0x1,0x9c7240(,%eax,4)
  80323c:	01 00 00 00 
	free(va);
  803240:	83 ec 0c             	sub    $0xc,%esp
  803243:	ff 75 08             	pushl  0x8(%ebp)
  803246:	e8 c2 01 00 00       	call   80340d <free>
  80324b:	83 c4 10             	add    $0x10,%esp

}
  80324e:	90                   	nop
  80324f:	c9                   	leave  
  803250:	c3                   	ret    

00803251 <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  803251:	55                   	push   %ebp
  803252:	89 e5                	mov    %esp,%ebp
  803254:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803257:	e8 3c ff ff ff       	call   803198 <uheap_init>
	if (size == 0) return NULL ;
  80325c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803260:	75 0a                	jne    80326c <malloc+0x1b>
  803262:	b8 00 00 00 00       	mov    $0x0,%eax
  803267:	e9 9f 01 00 00       	jmp    80340b <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  80326c:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  803273:	77 13                	ja     803288 <malloc+0x37>
  803275:	83 ec 0c             	sub    $0xc,%esp
  803278:	ff 75 08             	pushl  0x8(%ebp)
  80327b:	e8 a3 11 00 00       	call   804423 <alloc_block>
  803280:	83 c4 10             	add    $0x10,%esp
  803283:	e9 83 01 00 00       	jmp    80340b <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  803288:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  80328f:	8b 55 08             	mov    0x8(%ebp),%edx
  803292:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803295:	01 d0                	add    %edx,%eax
  803297:	48                   	dec    %eax
  803298:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80329b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80329e:	ba 00 00 00 00       	mov    $0x0,%edx
  8032a3:	f7 75 e4             	divl   -0x1c(%ebp)
  8032a6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032a9:	29 d0                	sub    %edx,%eax
  8032ab:	c1 e8 0c             	shr    $0xc,%eax
  8032ae:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  8032b1:	a1 54 72 a4 00       	mov    0xa47254,%eax
  8032b6:	05 00 00 00 80       	add    $0x80000000,%eax
  8032bb:	c1 e8 0c             	shr    $0xc,%eax
  8032be:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  8032c1:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  8032c8:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  8032cf:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  8032d6:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  8032dd:	eb 64                	jmp    803343 <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  8032df:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032e2:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  8032e9:	83 f8 02             	cmp    $0x2,%eax
  8032ec:	75 48                	jne    803336 <malloc+0xe5>
			if (areaSize[i] ==needed) {
  8032ee:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032f1:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8032f8:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8032fb:	75 08                	jne    803305 <malloc+0xb4>
				start=i;
  8032fd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803300:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  803303:	eb 46                	jmp    80334b <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  803305:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803308:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  80330f:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803312:	76 22                	jbe    803336 <malloc+0xe5>
  803314:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803317:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  80331e:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803321:	76 13                	jbe    803336 <malloc+0xe5>
				worstIndex = i;
  803323:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803326:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  803329:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80332c:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803333:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  803336:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803339:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803340:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  803343:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803346:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  803349:	72 94                	jb     8032df <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  80334b:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80334f:	75 36                	jne    803387 <malloc+0x136>
  803351:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  803355:	74 30                	je     803387 <malloc+0x136>
		start = worstIndex;
  803357:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80335a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  80335d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803360:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803363:	01 c2                	add    %eax,%edx
  803365:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803368:	2b 45 dc             	sub    -0x24(%ebp),%eax
  80336b:	89 04 95 40 72 94 00 	mov    %eax,0x947240(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  803372:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803375:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803378:	01 d0                	add    %edx,%eax
  80337a:	c7 04 85 40 72 9c 00 	movl   $0x2,0x9c7240(,%eax,4)
  803381:	02 00 00 00 
  803385:	eb 43                	jmp    8033ca <malloc+0x179>

	else if (start ==NO_AREA){
  803387:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80338b:	75 3d                	jne    8033ca <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  80338d:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803392:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  803397:	29 c2                	sub    %eax,%edx
  803399:	89 d0                	mov    %edx,%eax
  80339b:	c1 e8 0c             	shr    $0xc,%eax
  80339e:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  8033a1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8033a4:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  8033a7:	76 07                	jbe    8033b0 <malloc+0x15f>
  8033a9:	b8 00 00 00 00       	mov    $0x0,%eax
  8033ae:	eb 5b                	jmp    80340b <malloc+0x1ba>

		start=usedPages;
  8033b0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033b3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  8033b6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8033b9:	c1 e0 0c             	shl    $0xc,%eax
  8033bc:	89 c2                	mov    %eax,%edx
  8033be:	a1 54 72 a4 00       	mov    0xa47254,%eax
  8033c3:	01 d0                	add    %edx,%eax
  8033c5:	a3 54 72 a4 00       	mov    %eax,0xa47254

	areaSize[start]= needed;
  8033ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033cd:	8b 55 dc             	mov    -0x24(%ebp),%edx
  8033d0:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
	areaState[start]= AREA_USED;
  8033d7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033da:	c7 04 85 40 72 9c 00 	movl   $0x1,0x9c7240(,%eax,4)
  8033e1:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  8033e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033e8:	05 00 00 08 00       	add    $0x80000,%eax
  8033ed:	c1 e0 0c             	shl    $0xc,%eax
  8033f0:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  8033f3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8033f6:	c1 e0 0c             	shl    $0xc,%eax
  8033f9:	83 ec 08             	sub    $0x8,%esp
  8033fc:	50                   	push   %eax
  8033fd:	ff 75 d0             	pushl  -0x30(%ebp)
  803400:	e8 47 0f 00 00       	call   80434c <sys_allocate_user_mem>
  803405:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  803408:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  80340b:	c9                   	leave  
  80340c:	c3                   	ret    

0080340d <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  80340d:	55                   	push   %ebp
  80340e:	89 e5                	mov    %esp,%ebp
  803410:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  803413:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803417:	0f 84 ea 01 00 00    	je     803607 <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  80341d:	8b 45 08             	mov    0x8(%ebp),%eax
  803420:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  803423:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803426:	85 c0                	test   %eax,%eax
  803428:	79 0a                	jns    803434 <free+0x27>
  80342a:	a1 54 72 a4 00       	mov    0xa47254,%eax
  80342f:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  803432:	72 17                	jb     80344b <free+0x3e>
  803434:	83 ec 04             	sub    $0x4,%esp
  803437:	68 08 62 80 00       	push   $0x806208
  80343c:	68 86 00 00 00       	push   $0x86
  803441:	68 1f 62 80 00       	push   $0x80621f
  803446:	e8 9a eb ff ff       	call   801fe5 <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  80344b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80344e:	89 45 e0             	mov    %eax,-0x20(%ebp)
  803451:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803454:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803459:	05 00 00 00 80       	add    $0x80000000,%eax
  80345e:	c1 e8 0c             	shr    $0xc,%eax
  803461:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  803464:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803467:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  80346e:	83 f8 03             	cmp    $0x3,%eax
  803471:	75 13                	jne    803486 <free+0x79>
		free_block(virtual_address);
  803473:	83 ec 0c             	sub    $0xc,%esp
  803476:	ff 75 08             	pushl  0x8(%ebp)
  803479:	e8 0b 13 00 00       	call   804789 <free_block>
  80347e:	83 c4 10             	add    $0x10,%esp
		return;}
  803481:	e9 82 01 00 00       	jmp    803608 <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  803486:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803489:	25 ff 0f 00 00       	and    $0xfff,%eax
  80348e:	85 c0                	test   %eax,%eax
  803490:	75 0f                	jne    8034a1 <free+0x94>
  803492:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803495:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  80349c:	83 f8 01             	cmp    $0x1,%eax
  80349f:	74 17                	je     8034b8 <free+0xab>
  8034a1:	83 ec 04             	sub    $0x4,%esp
  8034a4:	68 08 62 80 00       	push   $0x806208
  8034a9:	68 8e 00 00 00       	push   $0x8e
  8034ae:	68 1f 62 80 00       	push   $0x80621f
  8034b3:	e8 2d eb ff ff       	call   801fe5 <_panic>

	uint32 n =areaSize[index];
  8034b8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034bb:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8034c2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  8034c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034c8:	c1 e0 0c             	shl    $0xc,%eax
  8034cb:	83 ec 08             	sub    $0x8,%esp
  8034ce:	50                   	push   %eax
  8034cf:	ff 75 e4             	pushl  -0x1c(%ebp)
  8034d2:	e8 59 0e 00 00       	call   804330 <sys_free_user_mem>
  8034d7:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  8034da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034dd:	c7 04 85 40 72 9c 00 	movl   $0x2,0x9c7240(,%eax,4)
  8034e4:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  8034e8:	a1 54 72 a4 00       	mov    0xa47254,%eax
  8034ed:	05 00 00 00 80       	add    $0x80000000,%eax
  8034f2:	c1 e8 0c             	shr    $0xc,%eax
  8034f5:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  8034f8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8034fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034fe:	01 d0                	add    %edx,%eax
  803500:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  803503:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803506:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803509:	73 45                	jae    803550 <free+0x143>
  80350b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80350e:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803515:	83 f8 02             	cmp    $0x2,%eax
  803518:	75 36                	jne    803550 <free+0x143>
		n +=areaSize[next];
  80351a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80351d:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803524:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  803527:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80352a:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  803531:	00 00 00 00 
		areaState[next] =AREA_NONE;
  803535:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803538:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  80353f:	00 00 00 00 
		areaSize[index] =n;}
  803543:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803546:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803549:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)

	uint32 prev =NO_AREA;
  803550:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  803557:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  80355e:	eb 13                	jmp    803573 <free+0x166>
		prev =i;
  803560:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803563:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  803566:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803569:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803570:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  803573:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803576:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803579:	72 e5                	jb     803560 <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  80357b:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  80357f:	74 4b                	je     8035cc <free+0x1bf>
  803581:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803584:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  80358b:	83 f8 02             	cmp    $0x2,%eax
  80358e:	75 3c                	jne    8035cc <free+0x1bf>
		n +=areaSize[prev];
  803590:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803593:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  80359a:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  80359d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035a0:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  8035a7:	00 00 00 00 
		areaState[index] =AREA_NONE;
  8035ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035ae:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  8035b5:	00 00 00 00 
		areaSize[prev] =n;
  8035b9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8035bc:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8035bf:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
		index = prev;}
  8035c6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8035c9:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  8035cc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8035cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8035d2:	01 d0                	add    %edx,%eax
  8035d4:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8035d7:	75 2f                	jne    803608 <free+0x1fb>
		areaSize[index] =0;
  8035d9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035dc:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  8035e3:	00 00 00 00 
		areaState[index] =AREA_NONE;
  8035e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035ea:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  8035f1:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  8035f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035f8:	05 00 00 08 00       	add    $0x80000,%eax
  8035fd:	c1 e0 0c             	shl    $0xc,%eax
  803600:	a3 54 72 a4 00       	mov    %eax,0xa47254
  803605:	eb 01                	jmp    803608 <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  803607:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  803608:	c9                   	leave  
  803609:	c3                   	ret    

0080360a <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  80360a:	55                   	push   %ebp
  80360b:	89 e5                	mov    %esp,%ebp
  80360d:	83 ec 58             	sub    $0x58,%esp
  803610:	8b 45 10             	mov    0x10(%ebp),%eax
  803613:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803616:	e8 7d fb ff ff       	call   803198 <uheap_init>
	if (size == 0) return NULL ;
  80361b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80361f:	75 0a                	jne    80362b <smalloc+0x21>
  803621:	b8 00 00 00 00       	mov    $0x0,%eax
  803626:	e9 e4 02 00 00       	jmp    80390f <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  80362b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80362f:	75 0a                	jne    80363b <smalloc+0x31>
  803631:	b8 00 00 00 00       	mov    $0x0,%eax
  803636:	e9 d4 02 00 00       	jmp    80390f <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  80363b:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  803642:	8b 55 0c             	mov    0xc(%ebp),%edx
  803645:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803648:	01 d0                	add    %edx,%eax
  80364a:	48                   	dec    %eax
  80364b:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  80364e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803651:	ba 00 00 00 00       	mov    $0x0,%edx
  803656:	f7 75 d8             	divl   -0x28(%ebp)
  803659:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80365c:	29 d0                	sub    %edx,%eax
  80365e:	c1 e8 0c             	shr    $0xc,%eax
  803661:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  803664:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803669:	05 00 00 00 80       	add    $0x80000000,%eax
  80366e:	c1 e8 0c             	shr    $0xc,%eax
  803671:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  803674:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  80367b:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  803682:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  803689:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  803690:	eb 64                	jmp    8036f6 <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  803692:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803695:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  80369c:	83 f8 02             	cmp    $0x2,%eax
  80369f:	75 48                	jne    8036e9 <smalloc+0xdf>
		if (areaSize[i] == need){
  8036a1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036a4:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8036ab:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8036ae:	75 08                	jne    8036b8 <smalloc+0xae>
		 bgin = i;
  8036b0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036b3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  8036b6:	eb 46                	jmp    8036fe <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  8036b8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036bb:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8036c2:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8036c5:	76 22                	jbe    8036e9 <smalloc+0xdf>
  8036c7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036ca:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8036d1:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8036d4:	76 13                	jbe    8036e9 <smalloc+0xdf>
				gindex=i;
  8036d6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  8036dc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036df:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8036e6:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  8036e9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036ec:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8036f3:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  8036f6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036f9:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8036fc:	72 94                	jb     803692 <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  8036fe:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803702:	75 36                	jne    80373a <smalloc+0x130>
  803704:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  803708:	74 30                	je     80373a <smalloc+0x130>
		bgin = gindex;
  80370a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80370d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  803710:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803713:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803716:	01 c2                	add    %eax,%edx
  803718:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80371b:	2b 45 d0             	sub    -0x30(%ebp),%eax
  80371e:	89 04 95 40 72 94 00 	mov    %eax,0x947240(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  803725:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803728:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80372b:	01 d0                	add    %edx,%eax
  80372d:	c7 04 85 40 72 9c 00 	movl   $0x2,0x9c7240(,%eax,4)
  803734:	02 00 00 00 
  803738:	eb 46                	jmp    803780 <smalloc+0x176>
	else if (bgin==NO_AREA) {
  80373a:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80373e:	75 40                	jne    803780 <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  803740:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803745:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80374a:	29 c2                	sub    %eax,%edx
  80374c:	89 d0                	mov    %edx,%eax
  80374e:	c1 e8 0c             	shr    $0xc,%eax
  803751:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  803754:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803757:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80375a:	76 0a                	jbe    803766 <smalloc+0x15c>
  80375c:	b8 00 00 00 00       	mov    $0x0,%eax
  803761:	e9 a9 01 00 00       	jmp    80390f <smalloc+0x305>
	bgin = uPag;
  803766:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803769:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  80376c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80376f:	c1 e0 0c             	shl    $0xc,%eax
  803772:	89 c2                	mov    %eax,%edx
  803774:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803779:	01 d0                	add    %edx,%eax
  80377b:	a3 54 72 a4 00       	mov    %eax,0xa47254
}
	areaSize[bgin]=need;
  803780:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803783:	8b 55 d0             	mov    -0x30(%ebp),%edx
  803786:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
	areaState[bgin]=AREA_USED;
  80378d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803790:	c7 04 85 40 72 9c 00 	movl   $0x1,0x9c7240(,%eax,4)
  803797:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  80379b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80379e:	05 00 00 08 00       	add    $0x80000,%eax
  8037a3:	c1 e0 0c             	shl    $0xc,%eax
  8037a6:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  8037a9:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8037ac:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  8037b0:	52                   	push   %edx
  8037b1:	50                   	push   %eax
  8037b2:	ff 75 0c             	pushl  0xc(%ebp)
  8037b5:	ff 75 08             	pushl  0x8(%ebp)
  8037b8:	e8 2f 08 00 00       	call   803fec <sys_create_shared_object>
  8037bd:	83 c4 10             	add    $0x10,%esp
  8037c0:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  8037c3:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8037c7:	0f 89 3f 01 00 00    	jns    80390c <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  8037cd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8037d0:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8037d7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  8037da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8037dd:	c7 04 85 40 72 9c 00 	movl   $0x2,0x9c7240(,%eax,4)
  8037e4:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8037e8:	a1 54 72 a4 00       	mov    0xa47254,%eax
  8037ed:	05 00 00 00 80       	add    $0x80000000,%eax
  8037f2:	c1 e8 0c             	shr    $0xc,%eax
  8037f5:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  8037f8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8037fb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8037fe:	01 d0                	add    %edx,%eax
  803800:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  803803:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803806:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803809:	73 45                	jae    803850 <smalloc+0x246>
  80380b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80380e:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803815:	83 f8 02             	cmp    $0x2,%eax
  803818:	75 36                	jne    803850 <smalloc+0x246>
				n +=areaSize[next];
  80381a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80381d:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803824:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  803827:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80382a:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  803831:	00 00 00 00 
				areaState[next] = AREA_NONE;
  803835:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803838:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  80383f:	00 00 00 00 
                areaSize[bgin] = n; }
  803843:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803846:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803849:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
			    uint32 pre = NO_AREA;
  803850:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  803857:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  80385e:	eb 13                	jmp    803873 <smalloc+0x269>
				pre = scann;
  803860:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803863:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  803866:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803869:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803870:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  803873:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803876:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803879:	72 e5                	jb     803860 <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  80387b:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  80387f:	74 4b                	je     8038cc <smalloc+0x2c2>
  803881:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803884:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  80388b:	83 f8 02             	cmp    $0x2,%eax
  80388e:	75 3c                	jne    8038cc <smalloc+0x2c2>
				n+=areaSize[pre];
  803890:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803893:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  80389a:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  80389d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8038a0:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  8038a7:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  8038ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8038ae:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  8038b5:	00 00 00 00 
				areaSize[pre] = n;
  8038b9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8038bc:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8038bf:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
				bgin = pre;
  8038c6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8038c9:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  8038cc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8038cf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8038d2:	01 d0                	add    %edx,%eax
  8038d4:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8038d7:	75 2c                	jne    803905 <smalloc+0x2fb>
				areaSize[bgin]= 0;
  8038d9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8038dc:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  8038e3:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  8038e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8038ea:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  8038f1:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  8038f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8038f8:	05 00 00 08 00       	add    $0x80000,%eax
  8038fd:	c1 e0 0c             	shl    $0xc,%eax
  803900:	a3 54 72 a4 00       	mov    %eax,0xa47254
			return NULL; }
  803905:	b8 00 00 00 00       	mov    $0x0,%eax
  80390a:	eb 03                	jmp    80390f <smalloc+0x305>
	return (void*)address;
  80390c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  80390f:	c9                   	leave  
  803910:	c3                   	ret    

00803911 <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  803911:	55                   	push   %ebp
  803912:	89 e5                	mov    %esp,%ebp
  803914:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803917:	e8 7c f8 ff ff       	call   803198 <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  80391c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803920:	75 0a                	jne    80392c <sget+0x1b>
  803922:	b8 00 00 00 00       	mov    $0x0,%eax
  803927:	e9 08 03 00 00       	jmp    803c34 <sget+0x323>
	int size = 0;
  80392c:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  803933:	8b 45 08             	mov    0x8(%ebp),%eax
  803936:	83 ec 04             	sub    $0x4,%esp
  803939:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  80393c:	52                   	push   %edx
  80393d:	ff 75 0c             	pushl  0xc(%ebp)
  803940:	50                   	push   %eax
  803941:	e8 d0 06 00 00       	call   804016 <sys_get_share_info>
  803946:	83 c4 10             	add    $0x10,%esp
  803949:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  80394c:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  803950:	78 07                	js     803959 <sget+0x48>
  803952:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  803955:	85 c0                	test   %eax,%eax
  803957:	7f 0a                	jg     803963 <sget+0x52>
  803959:	b8 00 00 00 00       	mov    $0x0,%eax
  80395e:	e9 d1 02 00 00       	jmp    803c34 <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  803963:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  80396a:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  80396d:	89 c2                	mov    %eax,%edx
  80396f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803972:	01 d0                	add    %edx,%eax
  803974:	48                   	dec    %eax
  803975:	89 45 d0             	mov    %eax,-0x30(%ebp)
  803978:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80397b:	ba 00 00 00 00       	mov    $0x0,%edx
  803980:	f7 75 d4             	divl   -0x2c(%ebp)
  803983:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803986:	29 d0                	sub    %edx,%eax
  803988:	c1 e8 0c             	shr    $0xc,%eax
  80398b:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  80398e:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803993:	05 00 00 00 80       	add    $0x80000000,%eax
  803998:	c1 e8 0c             	shr    $0xc,%eax
  80399b:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  80399e:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  8039a5:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  8039ac:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  8039b3:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  8039ba:	eb 64                	jmp    803a20 <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  8039bc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8039bf:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  8039c6:	83 f8 02             	cmp    $0x2,%eax
  8039c9:	75 48                	jne    803a13 <sget+0x102>
		if (areaSize[i]==need) {
  8039cb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8039ce:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8039d5:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8039d8:	75 08                	jne    8039e2 <sget+0xd1>
			bgin =i;
  8039da:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8039dd:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  8039e0:	eb 46                	jmp    803a28 <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  8039e2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8039e5:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8039ec:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8039ef:	76 22                	jbe    803a13 <sget+0x102>
  8039f1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8039f4:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  8039fb:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8039fe:	76 13                	jbe    803a13 <sget+0x102>
			gindex = i;
  803a00:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803a03:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  803a06:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803a09:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803a10:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  803a13:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803a16:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803a1d:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  803a20:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803a23:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  803a26:	72 94                	jb     8039bc <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  803a28:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803a2c:	75 36                	jne    803a64 <sget+0x153>
  803a2e:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  803a32:	74 30                	je     803a64 <sget+0x153>
	 bgin = gindex;
  803a34:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803a37:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  803a3a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803a3d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803a40:	01 c2                	add    %eax,%edx
  803a42:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803a45:	2b 45 cc             	sub    -0x34(%ebp),%eax
  803a48:	89 04 95 40 72 94 00 	mov    %eax,0x947240(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  803a4f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803a52:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803a55:	01 d0                	add    %edx,%eax
  803a57:	c7 04 85 40 72 9c 00 	movl   $0x2,0x9c7240(,%eax,4)
  803a5e:	02 00 00 00 
  803a62:	eb 46                	jmp    803aaa <sget+0x199>
  803a64:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803a68:	75 40                	jne    803aaa <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  803a6a:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803a6f:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  803a74:	29 c2                	sub    %eax,%edx
  803a76:	89 d0                	mov    %edx,%eax
  803a78:	c1 e8 0c             	shr    $0xc,%eax
  803a7b:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  803a7e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803a81:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  803a84:	76 0a                	jbe    803a90 <sget+0x17f>
  803a86:	b8 00 00 00 00       	mov    $0x0,%eax
  803a8b:	e9 a4 01 00 00       	jmp    803c34 <sget+0x323>
		bgin = usPag;
  803a90:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803a93:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  803a96:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803a99:	c1 e0 0c             	shl    $0xc,%eax
  803a9c:	89 c2                	mov    %eax,%edx
  803a9e:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803aa3:	01 d0                	add    %edx,%eax
  803aa5:	a3 54 72 a4 00       	mov    %eax,0xa47254
	}
	areaSize[bgin] = need;
  803aaa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803aad:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803ab0:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
	areaState[bgin] = AREA_USED;
  803ab7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803aba:	c7 04 85 40 72 9c 00 	movl   $0x1,0x9c7240(,%eax,4)
  803ac1:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  803ac5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ac8:	05 00 00 08 00       	add    $0x80000,%eax
  803acd:	c1 e0 0c             	shl    $0xc,%eax
  803ad0:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  803ad3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803ad6:	83 ec 08             	sub    $0x8,%esp
  803ad9:	50                   	push   %eax
  803ada:	ff 75 d8             	pushl  -0x28(%ebp)
  803add:	e8 52 05 00 00       	call   804034 <sys_get_shared_object>
  803ae2:	83 c4 10             	add    $0x10,%esp
  803ae5:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  803ae8:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  803aec:	0f 89 3f 01 00 00    	jns    803c31 <sget+0x320>
		uint32 n = areaSize[bgin];
  803af2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803af5:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803afc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  803aff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b02:	c7 04 85 40 72 9c 00 	movl   $0x2,0x9c7240(,%eax,4)
  803b09:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  803b0d:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803b12:	05 00 00 00 80       	add    $0x80000000,%eax
  803b17:	c1 e8 0c             	shr    $0xc,%eax
  803b1a:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  803b1d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803b20:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803b23:	01 d0                	add    %edx,%eax
  803b25:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  803b28:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803b2b:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  803b2e:	73 45                	jae    803b75 <sget+0x264>
  803b30:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803b33:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803b3a:	83 f8 02             	cmp    $0x2,%eax
  803b3d:	75 36                	jne    803b75 <sget+0x264>
		n += areaSize[next];
  803b3f:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803b42:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803b49:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  803b4c:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803b4f:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  803b56:	00 00 00 00 
			areaState[next] = AREA_NONE;
  803b5a:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803b5d:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  803b64:	00 00 00 00 
			areaSize[bgin] = n;}
  803b68:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b6b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803b6e:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
		uint32 pre = NO_AREA;
  803b75:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  803b7c:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  803b83:	eb 13                	jmp    803b98 <sget+0x287>
			 pre=scann;
  803b85:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803b88:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  803b8b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803b8e:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803b95:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  803b98:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803b9b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803b9e:	72 e5                	jb     803b85 <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  803ba0:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  803ba4:	74 4b                	je     803bf1 <sget+0x2e0>
  803ba6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803ba9:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803bb0:	83 f8 02             	cmp    $0x2,%eax
  803bb3:	75 3c                	jne    803bf1 <sget+0x2e0>
			n += areaSize[pre];
  803bb5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803bb8:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803bbf:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  803bc2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803bc5:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  803bcc:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  803bd0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803bd3:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  803bda:	00 00 00 00 
			areaSize[pre]=n;
  803bde:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803be1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803be4:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
			bgin = pre;}
  803beb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803bee:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  803bf1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803bf4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803bf7:	01 d0                	add    %edx,%eax
  803bf9:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  803bfc:	75 2c                	jne    803c2a <sget+0x319>
			areaSize[bgin] = 0;
  803bfe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c01:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  803c08:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  803c0c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c0f:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  803c16:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  803c1a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c1d:	05 00 00 08 00       	add    $0x80000,%eax
  803c22:	c1 e0 0c             	shl    $0xc,%eax
  803c25:	a3 54 72 a4 00       	mov    %eax,0xa47254
		return NULL;
  803c2a:	b8 00 00 00 00       	mov    $0x0,%eax
  803c2f:	eb 03                	jmp    803c34 <sget+0x323>
	}
	    return (void*)address;
  803c31:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  803c34:	c9                   	leave  
  803c35:	c3                   	ret    

00803c36 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803c36:	55                   	push   %ebp
  803c37:	89 e5                	mov    %esp,%ebp
  803c39:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  803c3c:	8b 45 08             	mov    0x8(%ebp),%eax
  803c3f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  803c42:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803c45:	85 c0                	test   %eax,%eax
  803c47:	79 16                	jns    803c5f <sfree+0x29>
  803c49:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803c4e:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  803c51:	73 0c                	jae    803c5f <sfree+0x29>
  803c53:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803c56:	25 ff 0f 00 00       	and    $0xfff,%eax
  803c5b:	85 c0                	test   %eax,%eax
  803c5d:	74 17                	je     803c76 <sfree+0x40>
  803c5f:	83 ec 04             	sub    $0x4,%esp
  803c62:	68 2b 62 80 00       	push   $0x80622b
  803c67:	68 4e 01 00 00       	push   $0x14e
  803c6c:	68 1f 62 80 00       	push   $0x80621f
  803c71:	e8 6f e3 ff ff       	call   801fe5 <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  803c76:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803c79:	05 00 00 00 80       	add    $0x80000000,%eax
  803c7e:	c1 e8 0c             	shr    $0xc,%eax
  803c81:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  803c84:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c87:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803c8e:	83 f8 01             	cmp    $0x1,%eax
  803c91:	74 17                	je     803caa <sfree+0x74>
  803c93:	83 ec 04             	sub    $0x4,%esp
  803c96:	68 2b 62 80 00       	push   $0x80622b
  803c9b:	68 50 01 00 00       	push   $0x150
  803ca0:	68 1f 62 80 00       	push   $0x80621f
  803ca5:	e8 3b e3 ff ff       	call   801fe5 <_panic>
	sys_delete_shared_object(0, virtual_address);
  803caa:	83 ec 08             	sub    $0x8,%esp
  803cad:	ff 75 08             	pushl  0x8(%ebp)
  803cb0:	6a 00                	push   $0x0
  803cb2:	e8 9a 03 00 00       	call   804051 <sys_delete_shared_object>
  803cb7:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  803cba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803cbd:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803cc4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  803cc7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803cca:	c7 04 85 40 72 9c 00 	movl   $0x2,0x9c7240(,%eax,4)
  803cd1:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  803cd5:	a1 54 72 a4 00       	mov    0xa47254,%eax
  803cda:	05 00 00 00 80       	add    $0x80000000,%eax
  803cdf:	c1 e8 0c             	shr    $0xc,%eax
  803ce2:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  803ce5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803ce8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ceb:	01 d0                	add    %edx,%eax
  803ced:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  803cf0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803cf3:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803cf6:	73 45                	jae    803d3d <sfree+0x107>
  803cf8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803cfb:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803d02:	83 f8 02             	cmp    $0x2,%eax
  803d05:	75 36                	jne    803d3d <sfree+0x107>
			n += areaSize[next];
  803d07:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803d0a:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803d11:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  803d14:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803d17:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  803d1e:	00 00 00 00 
			areaState[next] = AREA_NONE;
  803d22:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803d25:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  803d2c:	00 00 00 00 
			areaSize[start] = n;
  803d30:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d33:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803d36:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
	}
	uint32 prev = NO_AREA;
  803d3d:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  803d44:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  803d4b:	eb 13                	jmp    803d60 <sfree+0x12a>
		prev = k;
  803d4d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803d50:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  803d53:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803d56:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803d5d:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  803d60:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803d63:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803d66:	72 e5                	jb     803d4d <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  803d68:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  803d6c:	74 4b                	je     803db9 <sfree+0x183>
  803d6e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d71:	8b 04 85 40 72 9c 00 	mov    0x9c7240(,%eax,4),%eax
  803d78:	83 f8 02             	cmp    $0x2,%eax
  803d7b:	75 3c                	jne    803db9 <sfree+0x183>
		n += areaSize[prev];
  803d7d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d80:	8b 04 85 40 72 94 00 	mov    0x947240(,%eax,4),%eax
  803d87:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  803d8a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d8d:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  803d94:	00 00 00 00 
		areaState[start] = AREA_NONE;
  803d98:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d9b:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  803da2:	00 00 00 00 
		areaSize[prev] = n;
  803da6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803da9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803dac:	89 14 85 40 72 94 00 	mov    %edx,0x947240(,%eax,4)
		start = prev;
  803db3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803db6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  803db9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803dbc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803dbf:	01 d0                	add    %edx,%eax
  803dc1:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803dc4:	75 2c                	jne    803df2 <sfree+0x1bc>
		areaSize[start] = 0;
  803dc6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803dc9:	c7 04 85 40 72 94 00 	movl   $0x0,0x947240(,%eax,4)
  803dd0:	00 00 00 00 
		areaState[start] = AREA_NONE;
  803dd4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803dd7:	c7 04 85 40 72 9c 00 	movl   $0x0,0x9c7240(,%eax,4)
  803dde:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  803de2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803de5:	05 00 00 08 00       	add    $0x80000,%eax
  803dea:	c1 e0 0c             	shl    $0xc,%eax
  803ded:	a3 54 72 a4 00       	mov    %eax,0xa47254
	}
}
  803df2:	90                   	nop
  803df3:	c9                   	leave  
  803df4:	c3                   	ret    

00803df5 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803df5:	55                   	push   %ebp
  803df6:	89 e5                	mov    %esp,%ebp
  803df8:	57                   	push   %edi
  803df9:	56                   	push   %esi
  803dfa:	53                   	push   %ebx
  803dfb:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803dfe:	8b 45 08             	mov    0x8(%ebp),%eax
  803e01:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e04:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803e07:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803e0a:	8b 7d 18             	mov    0x18(%ebp),%edi
  803e0d:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803e10:	cd 30                	int    $0x30
  803e12:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803e15:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803e18:	83 c4 10             	add    $0x10,%esp
  803e1b:	5b                   	pop    %ebx
  803e1c:	5e                   	pop    %esi
  803e1d:	5f                   	pop    %edi
  803e1e:	5d                   	pop    %ebp
  803e1f:	c3                   	ret    

00803e20 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803e20:	55                   	push   %ebp
  803e21:	89 e5                	mov    %esp,%ebp
  803e23:	83 ec 04             	sub    $0x4,%esp
  803e26:	8b 45 10             	mov    0x10(%ebp),%eax
  803e29:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803e2c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803e2f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803e33:	8b 45 08             	mov    0x8(%ebp),%eax
  803e36:	6a 00                	push   $0x0
  803e38:	51                   	push   %ecx
  803e39:	52                   	push   %edx
  803e3a:	ff 75 0c             	pushl  0xc(%ebp)
  803e3d:	50                   	push   %eax
  803e3e:	6a 00                	push   $0x0
  803e40:	e8 b0 ff ff ff       	call   803df5 <syscall>
  803e45:	83 c4 18             	add    $0x18,%esp
}
  803e48:	90                   	nop
  803e49:	c9                   	leave  
  803e4a:	c3                   	ret    

00803e4b <sys_cgetc>:

int
sys_cgetc(void)
{
  803e4b:	55                   	push   %ebp
  803e4c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  803e4e:	6a 00                	push   $0x0
  803e50:	6a 00                	push   $0x0
  803e52:	6a 00                	push   $0x0
  803e54:	6a 00                	push   $0x0
  803e56:	6a 00                	push   $0x0
  803e58:	6a 02                	push   $0x2
  803e5a:	e8 96 ff ff ff       	call   803df5 <syscall>
  803e5f:	83 c4 18             	add    $0x18,%esp
}
  803e62:	c9                   	leave  
  803e63:	c3                   	ret    

00803e64 <sys_lock_cons>:

void sys_lock_cons(void)
{
  803e64:	55                   	push   %ebp
  803e65:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  803e67:	6a 00                	push   $0x0
  803e69:	6a 00                	push   $0x0
  803e6b:	6a 00                	push   $0x0
  803e6d:	6a 00                	push   $0x0
  803e6f:	6a 00                	push   $0x0
  803e71:	6a 03                	push   $0x3
  803e73:	e8 7d ff ff ff       	call   803df5 <syscall>
  803e78:	83 c4 18             	add    $0x18,%esp
}
  803e7b:	90                   	nop
  803e7c:	c9                   	leave  
  803e7d:	c3                   	ret    

00803e7e <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803e7e:	55                   	push   %ebp
  803e7f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803e81:	6a 00                	push   $0x0
  803e83:	6a 00                	push   $0x0
  803e85:	6a 00                	push   $0x0
  803e87:	6a 00                	push   $0x0
  803e89:	6a 00                	push   $0x0
  803e8b:	6a 04                	push   $0x4
  803e8d:	e8 63 ff ff ff       	call   803df5 <syscall>
  803e92:	83 c4 18             	add    $0x18,%esp
}
  803e95:	90                   	nop
  803e96:	c9                   	leave  
  803e97:	c3                   	ret    

00803e98 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803e98:	55                   	push   %ebp
  803e99:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803e9b:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e9e:	8b 45 08             	mov    0x8(%ebp),%eax
  803ea1:	6a 00                	push   $0x0
  803ea3:	6a 00                	push   $0x0
  803ea5:	6a 00                	push   $0x0
  803ea7:	52                   	push   %edx
  803ea8:	50                   	push   %eax
  803ea9:	6a 08                	push   $0x8
  803eab:	e8 45 ff ff ff       	call   803df5 <syscall>
  803eb0:	83 c4 18             	add    $0x18,%esp
}
  803eb3:	c9                   	leave  
  803eb4:	c3                   	ret    

00803eb5 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803eb5:	55                   	push   %ebp
  803eb6:	89 e5                	mov    %esp,%ebp
  803eb8:	56                   	push   %esi
  803eb9:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803eba:	8b 75 18             	mov    0x18(%ebp),%esi
  803ebd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803ec0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803ec3:	8b 55 0c             	mov    0xc(%ebp),%edx
  803ec6:	8b 45 08             	mov    0x8(%ebp),%eax
  803ec9:	56                   	push   %esi
  803eca:	53                   	push   %ebx
  803ecb:	51                   	push   %ecx
  803ecc:	52                   	push   %edx
  803ecd:	50                   	push   %eax
  803ece:	6a 09                	push   $0x9
  803ed0:	e8 20 ff ff ff       	call   803df5 <syscall>
  803ed5:	83 c4 18             	add    $0x18,%esp
}
  803ed8:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803edb:	5b                   	pop    %ebx
  803edc:	5e                   	pop    %esi
  803edd:	5d                   	pop    %ebp
  803ede:	c3                   	ret    

00803edf <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803edf:	55                   	push   %ebp
  803ee0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803ee2:	6a 00                	push   $0x0
  803ee4:	6a 00                	push   $0x0
  803ee6:	6a 00                	push   $0x0
  803ee8:	6a 00                	push   $0x0
  803eea:	ff 75 08             	pushl  0x8(%ebp)
  803eed:	6a 0a                	push   $0xa
  803eef:	e8 01 ff ff ff       	call   803df5 <syscall>
  803ef4:	83 c4 18             	add    $0x18,%esp
}
  803ef7:	c9                   	leave  
  803ef8:	c3                   	ret    

00803ef9 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803ef9:	55                   	push   %ebp
  803efa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803efc:	6a 00                	push   $0x0
  803efe:	6a 00                	push   $0x0
  803f00:	6a 00                	push   $0x0
  803f02:	ff 75 0c             	pushl  0xc(%ebp)
  803f05:	ff 75 08             	pushl  0x8(%ebp)
  803f08:	6a 0b                	push   $0xb
  803f0a:	e8 e6 fe ff ff       	call   803df5 <syscall>
  803f0f:	83 c4 18             	add    $0x18,%esp
}
  803f12:	c9                   	leave  
  803f13:	c3                   	ret    

00803f14 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803f14:	55                   	push   %ebp
  803f15:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803f17:	6a 00                	push   $0x0
  803f19:	6a 00                	push   $0x0
  803f1b:	6a 00                	push   $0x0
  803f1d:	6a 00                	push   $0x0
  803f1f:	6a 00                	push   $0x0
  803f21:	6a 0c                	push   $0xc
  803f23:	e8 cd fe ff ff       	call   803df5 <syscall>
  803f28:	83 c4 18             	add    $0x18,%esp
}
  803f2b:	c9                   	leave  
  803f2c:	c3                   	ret    

00803f2d <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803f2d:	55                   	push   %ebp
  803f2e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803f30:	6a 00                	push   $0x0
  803f32:	6a 00                	push   $0x0
  803f34:	6a 00                	push   $0x0
  803f36:	6a 00                	push   $0x0
  803f38:	6a 00                	push   $0x0
  803f3a:	6a 0d                	push   $0xd
  803f3c:	e8 b4 fe ff ff       	call   803df5 <syscall>
  803f41:	83 c4 18             	add    $0x18,%esp
}
  803f44:	c9                   	leave  
  803f45:	c3                   	ret    

00803f46 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803f46:	55                   	push   %ebp
  803f47:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803f49:	6a 00                	push   $0x0
  803f4b:	6a 00                	push   $0x0
  803f4d:	6a 00                	push   $0x0
  803f4f:	6a 00                	push   $0x0
  803f51:	6a 00                	push   $0x0
  803f53:	6a 0e                	push   $0xe
  803f55:	e8 9b fe ff ff       	call   803df5 <syscall>
  803f5a:	83 c4 18             	add    $0x18,%esp
}
  803f5d:	c9                   	leave  
  803f5e:	c3                   	ret    

00803f5f <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803f5f:	55                   	push   %ebp
  803f60:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803f62:	6a 00                	push   $0x0
  803f64:	6a 00                	push   $0x0
  803f66:	6a 00                	push   $0x0
  803f68:	6a 00                	push   $0x0
  803f6a:	6a 00                	push   $0x0
  803f6c:	6a 0f                	push   $0xf
  803f6e:	e8 82 fe ff ff       	call   803df5 <syscall>
  803f73:	83 c4 18             	add    $0x18,%esp
}
  803f76:	c9                   	leave  
  803f77:	c3                   	ret    

00803f78 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803f78:	55                   	push   %ebp
  803f79:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803f7b:	6a 00                	push   $0x0
  803f7d:	6a 00                	push   $0x0
  803f7f:	6a 00                	push   $0x0
  803f81:	6a 00                	push   $0x0
  803f83:	ff 75 08             	pushl  0x8(%ebp)
  803f86:	6a 10                	push   $0x10
  803f88:	e8 68 fe ff ff       	call   803df5 <syscall>
  803f8d:	83 c4 18             	add    $0x18,%esp
}
  803f90:	c9                   	leave  
  803f91:	c3                   	ret    

00803f92 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803f92:	55                   	push   %ebp
  803f93:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803f95:	6a 00                	push   $0x0
  803f97:	6a 00                	push   $0x0
  803f99:	6a 00                	push   $0x0
  803f9b:	6a 00                	push   $0x0
  803f9d:	6a 00                	push   $0x0
  803f9f:	6a 11                	push   $0x11
  803fa1:	e8 4f fe ff ff       	call   803df5 <syscall>
  803fa6:	83 c4 18             	add    $0x18,%esp
}
  803fa9:	90                   	nop
  803faa:	c9                   	leave  
  803fab:	c3                   	ret    

00803fac <sys_cputc>:

void
sys_cputc(const char c)
{
  803fac:	55                   	push   %ebp
  803fad:	89 e5                	mov    %esp,%ebp
  803faf:	83 ec 04             	sub    $0x4,%esp
  803fb2:	8b 45 08             	mov    0x8(%ebp),%eax
  803fb5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803fb8:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803fbc:	6a 00                	push   $0x0
  803fbe:	6a 00                	push   $0x0
  803fc0:	6a 00                	push   $0x0
  803fc2:	6a 00                	push   $0x0
  803fc4:	50                   	push   %eax
  803fc5:	6a 01                	push   $0x1
  803fc7:	e8 29 fe ff ff       	call   803df5 <syscall>
  803fcc:	83 c4 18             	add    $0x18,%esp
}
  803fcf:	90                   	nop
  803fd0:	c9                   	leave  
  803fd1:	c3                   	ret    

00803fd2 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803fd2:	55                   	push   %ebp
  803fd3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803fd5:	6a 00                	push   $0x0
  803fd7:	6a 00                	push   $0x0
  803fd9:	6a 00                	push   $0x0
  803fdb:	6a 00                	push   $0x0
  803fdd:	6a 00                	push   $0x0
  803fdf:	6a 14                	push   $0x14
  803fe1:	e8 0f fe ff ff       	call   803df5 <syscall>
  803fe6:	83 c4 18             	add    $0x18,%esp
}
  803fe9:	90                   	nop
  803fea:	c9                   	leave  
  803feb:	c3                   	ret    

00803fec <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803fec:	55                   	push   %ebp
  803fed:	89 e5                	mov    %esp,%ebp
  803fef:	83 ec 04             	sub    $0x4,%esp
  803ff2:	8b 45 10             	mov    0x10(%ebp),%eax
  803ff5:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803ff8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803ffb:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803fff:	8b 45 08             	mov    0x8(%ebp),%eax
  804002:	6a 00                	push   $0x0
  804004:	51                   	push   %ecx
  804005:	52                   	push   %edx
  804006:	ff 75 0c             	pushl  0xc(%ebp)
  804009:	50                   	push   %eax
  80400a:	6a 15                	push   $0x15
  80400c:	e8 e4 fd ff ff       	call   803df5 <syscall>
  804011:	83 c4 18             	add    $0x18,%esp
}
  804014:	c9                   	leave  
  804015:	c3                   	ret    

00804016 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  804016:	55                   	push   %ebp
  804017:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  804019:	8b 55 10             	mov    0x10(%ebp),%edx
  80401c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80401f:	6a 00                	push   $0x0
  804021:	6a 00                	push   $0x0
  804023:	52                   	push   %edx
  804024:	50                   	push   %eax
  804025:	ff 75 08             	pushl  0x8(%ebp)
  804028:	6a 16                	push   $0x16
  80402a:	e8 c6 fd ff ff       	call   803df5 <syscall>
  80402f:	83 c4 18             	add    $0x18,%esp
}
  804032:	c9                   	leave  
  804033:	c3                   	ret    

00804034 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  804034:	55                   	push   %ebp
  804035:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  804037:	8b 55 0c             	mov    0xc(%ebp),%edx
  80403a:	8b 45 08             	mov    0x8(%ebp),%eax
  80403d:	6a 00                	push   $0x0
  80403f:	6a 00                	push   $0x0
  804041:	6a 00                	push   $0x0
  804043:	52                   	push   %edx
  804044:	50                   	push   %eax
  804045:	6a 17                	push   $0x17
  804047:	e8 a9 fd ff ff       	call   803df5 <syscall>
  80404c:	83 c4 18             	add    $0x18,%esp
}
  80404f:	c9                   	leave  
  804050:	c3                   	ret    

00804051 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  804051:	55                   	push   %ebp
  804052:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  804054:	8b 55 0c             	mov    0xc(%ebp),%edx
  804057:	8b 45 08             	mov    0x8(%ebp),%eax
  80405a:	6a 00                	push   $0x0
  80405c:	6a 00                	push   $0x0
  80405e:	6a 00                	push   $0x0
  804060:	52                   	push   %edx
  804061:	50                   	push   %eax
  804062:	6a 18                	push   $0x18
  804064:	e8 8c fd ff ff       	call   803df5 <syscall>
  804069:	83 c4 18             	add    $0x18,%esp
}
  80406c:	c9                   	leave  
  80406d:	c3                   	ret    

0080406e <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80406e:	55                   	push   %ebp
  80406f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  804071:	8b 45 08             	mov    0x8(%ebp),%eax
  804074:	6a 00                	push   $0x0
  804076:	ff 75 14             	pushl  0x14(%ebp)
  804079:	ff 75 10             	pushl  0x10(%ebp)
  80407c:	ff 75 0c             	pushl  0xc(%ebp)
  80407f:	50                   	push   %eax
  804080:	6a 19                	push   $0x19
  804082:	e8 6e fd ff ff       	call   803df5 <syscall>
  804087:	83 c4 18             	add    $0x18,%esp
}
  80408a:	c9                   	leave  
  80408b:	c3                   	ret    

0080408c <sys_run_env>:

void sys_run_env(int32 envId)
{
  80408c:	55                   	push   %ebp
  80408d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80408f:	8b 45 08             	mov    0x8(%ebp),%eax
  804092:	6a 00                	push   $0x0
  804094:	6a 00                	push   $0x0
  804096:	6a 00                	push   $0x0
  804098:	6a 00                	push   $0x0
  80409a:	50                   	push   %eax
  80409b:	6a 1a                	push   $0x1a
  80409d:	e8 53 fd ff ff       	call   803df5 <syscall>
  8040a2:	83 c4 18             	add    $0x18,%esp
}
  8040a5:	90                   	nop
  8040a6:	c9                   	leave  
  8040a7:	c3                   	ret    

008040a8 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8040a8:	55                   	push   %ebp
  8040a9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8040ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8040ae:	6a 00                	push   $0x0
  8040b0:	6a 00                	push   $0x0
  8040b2:	6a 00                	push   $0x0
  8040b4:	6a 00                	push   $0x0
  8040b6:	50                   	push   %eax
  8040b7:	6a 1b                	push   $0x1b
  8040b9:	e8 37 fd ff ff       	call   803df5 <syscall>
  8040be:	83 c4 18             	add    $0x18,%esp
}
  8040c1:	c9                   	leave  
  8040c2:	c3                   	ret    

008040c3 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8040c3:	55                   	push   %ebp
  8040c4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8040c6:	6a 00                	push   $0x0
  8040c8:	6a 00                	push   $0x0
  8040ca:	6a 00                	push   $0x0
  8040cc:	6a 00                	push   $0x0
  8040ce:	6a 00                	push   $0x0
  8040d0:	6a 05                	push   $0x5
  8040d2:	e8 1e fd ff ff       	call   803df5 <syscall>
  8040d7:	83 c4 18             	add    $0x18,%esp
}
  8040da:	c9                   	leave  
  8040db:	c3                   	ret    

008040dc <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8040dc:	55                   	push   %ebp
  8040dd:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8040df:	6a 00                	push   $0x0
  8040e1:	6a 00                	push   $0x0
  8040e3:	6a 00                	push   $0x0
  8040e5:	6a 00                	push   $0x0
  8040e7:	6a 00                	push   $0x0
  8040e9:	6a 06                	push   $0x6
  8040eb:	e8 05 fd ff ff       	call   803df5 <syscall>
  8040f0:	83 c4 18             	add    $0x18,%esp
}
  8040f3:	c9                   	leave  
  8040f4:	c3                   	ret    

008040f5 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8040f5:	55                   	push   %ebp
  8040f6:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8040f8:	6a 00                	push   $0x0
  8040fa:	6a 00                	push   $0x0
  8040fc:	6a 00                	push   $0x0
  8040fe:	6a 00                	push   $0x0
  804100:	6a 00                	push   $0x0
  804102:	6a 07                	push   $0x7
  804104:	e8 ec fc ff ff       	call   803df5 <syscall>
  804109:	83 c4 18             	add    $0x18,%esp
}
  80410c:	c9                   	leave  
  80410d:	c3                   	ret    

0080410e <sys_exit_env>:


void sys_exit_env(void)
{
  80410e:	55                   	push   %ebp
  80410f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  804111:	6a 00                	push   $0x0
  804113:	6a 00                	push   $0x0
  804115:	6a 00                	push   $0x0
  804117:	6a 00                	push   $0x0
  804119:	6a 00                	push   $0x0
  80411b:	6a 1c                	push   $0x1c
  80411d:	e8 d3 fc ff ff       	call   803df5 <syscall>
  804122:	83 c4 18             	add    $0x18,%esp
}
  804125:	90                   	nop
  804126:	c9                   	leave  
  804127:	c3                   	ret    

00804128 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  804128:	55                   	push   %ebp
  804129:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80412b:	6a 00                	push   $0x0
  80412d:	6a 00                	push   $0x0
  80412f:	ff 75 10             	pushl  0x10(%ebp)
  804132:	ff 75 0c             	pushl  0xc(%ebp)
  804135:	ff 75 08             	pushl  0x8(%ebp)
  804138:	6a 13                	push   $0x13
  80413a:	e8 b6 fc ff ff       	call   803df5 <syscall>
  80413f:	83 c4 18             	add    $0x18,%esp
	return ;
  804142:	90                   	nop
}
  804143:	c9                   	leave  
  804144:	c3                   	ret    

00804145 <sys_rcr2>:
uint32 sys_rcr2()
{
  804145:	55                   	push   %ebp
  804146:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  804148:	6a 00                	push   $0x0
  80414a:	6a 00                	push   $0x0
  80414c:	6a 00                	push   $0x0
  80414e:	6a 00                	push   $0x0
  804150:	6a 00                	push   $0x0
  804152:	6a 1e                	push   $0x1e
  804154:	e8 9c fc ff ff       	call   803df5 <syscall>
  804159:	83 c4 18             	add    $0x18,%esp
}
  80415c:	c9                   	leave  
  80415d:	c3                   	ret    

0080415e <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80415e:	55                   	push   %ebp
  80415f:	89 e5                	mov    %esp,%ebp
  804161:	83 ec 04             	sub    $0x4,%esp
  804164:	8b 45 08             	mov    0x8(%ebp),%eax
  804167:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80416a:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80416e:	6a 00                	push   $0x0
  804170:	6a 00                	push   $0x0
  804172:	6a 00                	push   $0x0
  804174:	6a 00                	push   $0x0
  804176:	50                   	push   %eax
  804177:	6a 1f                	push   $0x1f
  804179:	e8 77 fc ff ff       	call   803df5 <syscall>
  80417e:	83 c4 18             	add    $0x18,%esp
	return ;
  804181:	90                   	nop
}
  804182:	c9                   	leave  
  804183:	c3                   	ret    

00804184 <rsttst>:
void rsttst()
{
  804184:	55                   	push   %ebp
  804185:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  804187:	6a 00                	push   $0x0
  804189:	6a 00                	push   $0x0
  80418b:	6a 00                	push   $0x0
  80418d:	6a 00                	push   $0x0
  80418f:	6a 00                	push   $0x0
  804191:	6a 21                	push   $0x21
  804193:	e8 5d fc ff ff       	call   803df5 <syscall>
  804198:	83 c4 18             	add    $0x18,%esp
	return ;
  80419b:	90                   	nop
}
  80419c:	c9                   	leave  
  80419d:	c3                   	ret    

0080419e <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80419e:	55                   	push   %ebp
  80419f:	89 e5                	mov    %esp,%ebp
  8041a1:	83 ec 04             	sub    $0x4,%esp
  8041a4:	8b 45 14             	mov    0x14(%ebp),%eax
  8041a7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8041aa:	8b 55 18             	mov    0x18(%ebp),%edx
  8041ad:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8041b1:	52                   	push   %edx
  8041b2:	50                   	push   %eax
  8041b3:	ff 75 10             	pushl  0x10(%ebp)
  8041b6:	ff 75 0c             	pushl  0xc(%ebp)
  8041b9:	ff 75 08             	pushl  0x8(%ebp)
  8041bc:	6a 20                	push   $0x20
  8041be:	e8 32 fc ff ff       	call   803df5 <syscall>
  8041c3:	83 c4 18             	add    $0x18,%esp
	return ;
  8041c6:	90                   	nop
}
  8041c7:	c9                   	leave  
  8041c8:	c3                   	ret    

008041c9 <chktst>:
void chktst(uint32 n)
{
  8041c9:	55                   	push   %ebp
  8041ca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8041cc:	6a 00                	push   $0x0
  8041ce:	6a 00                	push   $0x0
  8041d0:	6a 00                	push   $0x0
  8041d2:	6a 00                	push   $0x0
  8041d4:	ff 75 08             	pushl  0x8(%ebp)
  8041d7:	6a 22                	push   $0x22
  8041d9:	e8 17 fc ff ff       	call   803df5 <syscall>
  8041de:	83 c4 18             	add    $0x18,%esp
	return ;
  8041e1:	90                   	nop
}
  8041e2:	c9                   	leave  
  8041e3:	c3                   	ret    

008041e4 <inctst>:

void inctst()
{
  8041e4:	55                   	push   %ebp
  8041e5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8041e7:	6a 00                	push   $0x0
  8041e9:	6a 00                	push   $0x0
  8041eb:	6a 00                	push   $0x0
  8041ed:	6a 00                	push   $0x0
  8041ef:	6a 00                	push   $0x0
  8041f1:	6a 23                	push   $0x23
  8041f3:	e8 fd fb ff ff       	call   803df5 <syscall>
  8041f8:	83 c4 18             	add    $0x18,%esp
	return ;
  8041fb:	90                   	nop
}
  8041fc:	c9                   	leave  
  8041fd:	c3                   	ret    

008041fe <gettst>:
uint32 gettst()
{
  8041fe:	55                   	push   %ebp
  8041ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  804201:	6a 00                	push   $0x0
  804203:	6a 00                	push   $0x0
  804205:	6a 00                	push   $0x0
  804207:	6a 00                	push   $0x0
  804209:	6a 00                	push   $0x0
  80420b:	6a 24                	push   $0x24
  80420d:	e8 e3 fb ff ff       	call   803df5 <syscall>
  804212:	83 c4 18             	add    $0x18,%esp
}
  804215:	c9                   	leave  
  804216:	c3                   	ret    

00804217 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  804217:	55                   	push   %ebp
  804218:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80421a:	6a 00                	push   $0x0
  80421c:	6a 00                	push   $0x0
  80421e:	6a 00                	push   $0x0
  804220:	6a 00                	push   $0x0
  804222:	6a 00                	push   $0x0
  804224:	6a 25                	push   $0x25
  804226:	e8 ca fb ff ff       	call   803df5 <syscall>
  80422b:	83 c4 18             	add    $0x18,%esp
  80422e:	a3 4c 72 a4 00       	mov    %eax,0xa4724c
	return uheapPlaceStrategy ;
  804233:	a1 4c 72 a4 00       	mov    0xa4724c,%eax
}
  804238:	c9                   	leave  
  804239:	c3                   	ret    

0080423a <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80423a:	55                   	push   %ebp
  80423b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80423d:	8b 45 08             	mov    0x8(%ebp),%eax
  804240:	a3 4c 72 a4 00       	mov    %eax,0xa4724c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  804245:	6a 00                	push   $0x0
  804247:	6a 00                	push   $0x0
  804249:	6a 00                	push   $0x0
  80424b:	6a 00                	push   $0x0
  80424d:	ff 75 08             	pushl  0x8(%ebp)
  804250:	6a 26                	push   $0x26
  804252:	e8 9e fb ff ff       	call   803df5 <syscall>
  804257:	83 c4 18             	add    $0x18,%esp
	return ;
  80425a:	90                   	nop
}
  80425b:	c9                   	leave  
  80425c:	c3                   	ret    

0080425d <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80425d:	55                   	push   %ebp
  80425e:	89 e5                	mov    %esp,%ebp
  804260:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  804261:	8b 5d 14             	mov    0x14(%ebp),%ebx
  804264:	8b 4d 10             	mov    0x10(%ebp),%ecx
  804267:	8b 55 0c             	mov    0xc(%ebp),%edx
  80426a:	8b 45 08             	mov    0x8(%ebp),%eax
  80426d:	6a 00                	push   $0x0
  80426f:	53                   	push   %ebx
  804270:	51                   	push   %ecx
  804271:	52                   	push   %edx
  804272:	50                   	push   %eax
  804273:	6a 27                	push   $0x27
  804275:	e8 7b fb ff ff       	call   803df5 <syscall>
  80427a:	83 c4 18             	add    $0x18,%esp
}
  80427d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  804280:	c9                   	leave  
  804281:	c3                   	ret    

00804282 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  804282:	55                   	push   %ebp
  804283:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  804285:	8b 55 0c             	mov    0xc(%ebp),%edx
  804288:	8b 45 08             	mov    0x8(%ebp),%eax
  80428b:	6a 00                	push   $0x0
  80428d:	6a 00                	push   $0x0
  80428f:	6a 00                	push   $0x0
  804291:	52                   	push   %edx
  804292:	50                   	push   %eax
  804293:	6a 28                	push   $0x28
  804295:	e8 5b fb ff ff       	call   803df5 <syscall>
  80429a:	83 c4 18             	add    $0x18,%esp
}
  80429d:	c9                   	leave  
  80429e:	c3                   	ret    

0080429f <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80429f:	55                   	push   %ebp
  8042a0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8042a2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8042a5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8042a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8042ab:	6a 00                	push   $0x0
  8042ad:	51                   	push   %ecx
  8042ae:	ff 75 10             	pushl  0x10(%ebp)
  8042b1:	52                   	push   %edx
  8042b2:	50                   	push   %eax
  8042b3:	6a 29                	push   $0x29
  8042b5:	e8 3b fb ff ff       	call   803df5 <syscall>
  8042ba:	83 c4 18             	add    $0x18,%esp
}
  8042bd:	c9                   	leave  
  8042be:	c3                   	ret    

008042bf <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8042bf:	55                   	push   %ebp
  8042c0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8042c2:	6a 00                	push   $0x0
  8042c4:	6a 00                	push   $0x0
  8042c6:	ff 75 10             	pushl  0x10(%ebp)
  8042c9:	ff 75 0c             	pushl  0xc(%ebp)
  8042cc:	ff 75 08             	pushl  0x8(%ebp)
  8042cf:	6a 12                	push   $0x12
  8042d1:	e8 1f fb ff ff       	call   803df5 <syscall>
  8042d6:	83 c4 18             	add    $0x18,%esp
	return ;
  8042d9:	90                   	nop
}
  8042da:	c9                   	leave  
  8042db:	c3                   	ret    

008042dc <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8042dc:	55                   	push   %ebp
  8042dd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8042df:	8b 55 0c             	mov    0xc(%ebp),%edx
  8042e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8042e5:	6a 00                	push   $0x0
  8042e7:	6a 00                	push   $0x0
  8042e9:	6a 00                	push   $0x0
  8042eb:	52                   	push   %edx
  8042ec:	50                   	push   %eax
  8042ed:	6a 2a                	push   $0x2a
  8042ef:	e8 01 fb ff ff       	call   803df5 <syscall>
  8042f4:	83 c4 18             	add    $0x18,%esp
	return;
  8042f7:	90                   	nop
}
  8042f8:	c9                   	leave  
  8042f9:	c3                   	ret    

008042fa <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8042fa:	55                   	push   %ebp
  8042fb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8042fd:	6a 00                	push   $0x0
  8042ff:	6a 00                	push   $0x0
  804301:	6a 00                	push   $0x0
  804303:	6a 00                	push   $0x0
  804305:	6a 00                	push   $0x0
  804307:	6a 2b                	push   $0x2b
  804309:	e8 e7 fa ff ff       	call   803df5 <syscall>
  80430e:	83 c4 18             	add    $0x18,%esp
}
  804311:	c9                   	leave  
  804312:	c3                   	ret    

00804313 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  804313:	55                   	push   %ebp
  804314:	89 e5                	mov    %esp,%ebp
  804316:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  804319:	83 ec 04             	sub    $0x4,%esp
  80431c:	68 43 62 80 00       	push   $0x806243
  804321:	68 0a 01 00 00       	push   $0x10a
  804326:	68 53 62 80 00       	push   $0x806253
  80432b:	e8 b5 dc ff ff       	call   801fe5 <_panic>

00804330 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  804330:	55                   	push   %ebp
  804331:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  804333:	6a 00                	push   $0x0
  804335:	6a 00                	push   $0x0
  804337:	6a 00                	push   $0x0
  804339:	ff 75 0c             	pushl  0xc(%ebp)
  80433c:	ff 75 08             	pushl  0x8(%ebp)
  80433f:	6a 33                	push   $0x33
  804341:	e8 af fa ff ff       	call   803df5 <syscall>
  804346:	83 c4 18             	add    $0x18,%esp
	return;
  804349:	90                   	nop
}
  80434a:	c9                   	leave  
  80434b:	c3                   	ret    

0080434c <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80434c:	55                   	push   %ebp
  80434d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80434f:	6a 00                	push   $0x0
  804351:	6a 00                	push   $0x0
  804353:	6a 00                	push   $0x0
  804355:	ff 75 0c             	pushl  0xc(%ebp)
  804358:	ff 75 08             	pushl  0x8(%ebp)
  80435b:	6a 34                	push   $0x34
  80435d:	e8 93 fa ff ff       	call   803df5 <syscall>
  804362:	83 c4 18             	add    $0x18,%esp
	return ;
  804365:	90                   	nop
}
  804366:	c9                   	leave  
  804367:	c3                   	ret    

00804368 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  804368:	55                   	push   %ebp
  804369:	89 e5                	mov    %esp,%ebp
  80436b:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80436e:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  804375:	eb 36                	jmp    8043ad <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  804377:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80437a:	c1 e0 04             	shl    $0x4,%eax
  80437d:	05 60 72 a4 00       	add    $0xa47260,%eax
  804382:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  804388:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80438b:	c1 e0 04             	shl    $0x4,%eax
  80438e:	05 64 72 a4 00       	add    $0xa47264,%eax
  804393:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  804399:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80439c:	c1 e0 04             	shl    $0x4,%eax
  80439f:	05 6c 72 a4 00       	add    $0xa4726c,%eax
  8043a4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8043aa:	ff 45 fc             	incl   -0x4(%ebp)
  8043ad:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8043b1:	7e c4                	jle    804377 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8043b3:	90                   	nop
  8043b4:	c9                   	leave  
  8043b5:	c3                   	ret    

008043b6 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8043b6:	55                   	push   %ebp
  8043b7:	89 e5                	mov    %esp,%ebp
  8043b9:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8043bc:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8043c3:	eb 24                	jmp    8043e9 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8043c5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8043c8:	c1 e0 04             	shl    $0x4,%eax
  8043cb:	05 6c 72 a4 00       	add    $0xa4726c,%eax
  8043d0:	8b 00                	mov    (%eax),%eax
  8043d2:	83 ec 04             	sub    $0x4,%esp
  8043d5:	50                   	push   %eax
  8043d6:	ff 75 f4             	pushl  -0xc(%ebp)
  8043d9:	68 64 62 80 00       	push   $0x806264
  8043de:	e8 d0 de ff ff       	call   8022b3 <cprintf>
  8043e3:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8043e6:	ff 45 f4             	incl   -0xc(%ebp)
  8043e9:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8043ed:	7e d6                	jle    8043c5 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8043ef:	90                   	nop
  8043f0:	c9                   	leave  
  8043f1:	c3                   	ret    

008043f2 <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  8043f2:	55                   	push   %ebp
  8043f3:	89 e5                	mov    %esp,%ebp
  8043f5:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  8043f8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8043fc:	75 07                	jne    804405 <get_block_size+0x13>
  8043fe:	b8 00 00 00 00       	mov    $0x0,%eax
  804403:	eb 1c                	jmp    804421 <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  804405:	8b 45 08             	mov    0x8(%ebp),%eax
  804408:	83 e8 0a             	sub    $0xa,%eax
  80440b:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  80440e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  804411:	8a 00                	mov    (%eax),%al
  804413:	0f b6 c0             	movzbl %al,%eax
  804416:	ba 01 00 00 00       	mov    $0x1,%edx
  80441b:	88 c1                	mov    %al,%cl
  80441d:	d3 e2                	shl    %cl,%edx
  80441f:	89 d0                	mov    %edx,%eax
}
  804421:	c9                   	leave  
  804422:	c3                   	ret    

00804423 <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  804423:	55                   	push   %ebp
  804424:	89 e5                	mov    %esp,%ebp
  804426:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  804429:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80442d:	74 09                	je     804438 <alloc_block+0x15>
  80442f:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  804436:	76 0a                	jbe    804442 <alloc_block+0x1f>
  804438:	b8 00 00 00 00       	mov    $0x0,%eax
  80443d:	e9 45 03 00 00       	jmp    804787 <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  804442:	8b 45 08             	mov    0x8(%ebp),%eax
  804445:	83 c0 0a             	add    $0xa,%eax
  804448:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  80444b:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  80444f:	eb 1b                	jmp    80446c <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  804451:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  804455:	ba 01 00 00 00       	mov    $0x1,%edx
  80445a:	88 c1                	mov    %al,%cl
  80445c:	d3 e2                	shl    %cl,%edx
  80445e:	89 d0                	mov    %edx,%eax
  804460:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  804463:	73 0f                	jae    804474 <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  804465:	8a 45 f7             	mov    -0x9(%ebp),%al
  804468:	40                   	inc    %eax
  804469:	88 45 f7             	mov    %al,-0x9(%ebp)
  80446c:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  804470:	76 df                	jbe    804451 <alloc_block+0x2e>
  804472:	eb 01                	jmp    804475 <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  804474:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  804475:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  804479:	76 0a                	jbe    804485 <alloc_block+0x62>
  80447b:	b8 00 00 00 00       	mov    $0x0,%eax
  804480:	e9 02 03 00 00       	jmp    804787 <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  804485:	8a 45 f7             	mov    -0x9(%ebp),%al
  804488:	88 45 f6             	mov    %al,-0xa(%ebp)
  80448b:	eb 19                	jmp    8044a6 <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  80448d:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  804491:	c1 e0 04             	shl    $0x4,%eax
  804494:	05 60 72 a4 00       	add    $0xa47260,%eax
  804499:	8b 00                	mov    (%eax),%eax
  80449b:	85 c0                	test   %eax,%eax
  80449d:	75 0f                	jne    8044ae <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  80449f:	8a 45 f6             	mov    -0xa(%ebp),%al
  8044a2:	40                   	inc    %eax
  8044a3:	88 45 f6             	mov    %al,-0xa(%ebp)
  8044a6:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  8044aa:	76 e1                	jbe    80448d <alloc_block+0x6a>
  8044ac:	eb 01                	jmp    8044af <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  8044ae:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  8044af:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  8044b3:	0f 86 0b 01 00 00    	jbe    8045c4 <alloc_block+0x1a1>
		void *page =create_buddy_space();
  8044b9:	e8 19 ed ff ff       	call   8031d7 <create_buddy_space>
  8044be:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  8044c1:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8044c5:	75 0a                	jne    8044d1 <alloc_block+0xae>
  8044c7:	b8 00 00 00 00       	mov    $0x0,%eax
  8044cc:	e9 b6 02 00 00       	jmp    804787 <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  8044d1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8044d4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  8044d7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8044da:	05 00 08 00 00       	add    $0x800,%eax
  8044df:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  8044e2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044e5:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  8044e8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044eb:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  8044ef:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8044f2:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  8044f5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8044f8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  8044fc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  804500:	75 14                	jne    804516 <alloc_block+0xf3>
  804502:	83 ec 04             	sub    $0x4,%esp
  804505:	68 74 62 80 00       	push   $0x806274
  80450a:	6a 55                	push   $0x55
  80450c:	68 97 62 80 00       	push   $0x806297
  804511:	e8 cf da ff ff       	call   801fe5 <_panic>
  804516:	8b 15 10 73 a4 00    	mov    0xa47310,%edx
  80451c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80451f:	89 50 02             	mov    %edx,0x2(%eax)
  804522:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804525:	8b 40 02             	mov    0x2(%eax),%eax
  804528:	85 c0                	test   %eax,%eax
  80452a:	74 0d                	je     804539 <alloc_block+0x116>
  80452c:	a1 10 73 a4 00       	mov    0xa47310,%eax
  804531:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804534:	89 50 06             	mov    %edx,0x6(%eax)
  804537:	eb 08                	jmp    804541 <alloc_block+0x11e>
  804539:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80453c:	a3 14 73 a4 00       	mov    %eax,0xa47314
  804541:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804544:	a3 10 73 a4 00       	mov    %eax,0xa47310
  804549:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80454c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804553:	a1 1c 73 a4 00       	mov    0xa4731c,%eax
  804558:	40                   	inc    %eax
  804559:	a3 1c 73 a4 00       	mov    %eax,0xa4731c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  80455e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  804562:	75 14                	jne    804578 <alloc_block+0x155>
  804564:	83 ec 04             	sub    $0x4,%esp
  804567:	68 74 62 80 00       	push   $0x806274
  80456c:	6a 56                	push   $0x56
  80456e:	68 97 62 80 00       	push   $0x806297
  804573:	e8 6d da ff ff       	call   801fe5 <_panic>
  804578:	8b 15 10 73 a4 00    	mov    0xa47310,%edx
  80457e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804581:	89 50 02             	mov    %edx,0x2(%eax)
  804584:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804587:	8b 40 02             	mov    0x2(%eax),%eax
  80458a:	85 c0                	test   %eax,%eax
  80458c:	74 0d                	je     80459b <alloc_block+0x178>
  80458e:	a1 10 73 a4 00       	mov    0xa47310,%eax
  804593:	8b 55 e0             	mov    -0x20(%ebp),%edx
  804596:	89 50 06             	mov    %edx,0x6(%eax)
  804599:	eb 08                	jmp    8045a3 <alloc_block+0x180>
  80459b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80459e:	a3 14 73 a4 00       	mov    %eax,0xa47314
  8045a3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8045a6:	a3 10 73 a4 00       	mov    %eax,0xa47310
  8045ab:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8045ae:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8045b5:	a1 1c 73 a4 00       	mov    0xa4731c,%eax
  8045ba:	40                   	inc    %eax
  8045bb:	a3 1c 73 a4 00       	mov    %eax,0xa4731c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  8045c0:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  8045c4:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8045c8:	c1 e0 04             	shl    $0x4,%eax
  8045cb:	05 60 72 a4 00       	add    $0xa47260,%eax
  8045d0:	8b 00                	mov    (%eax),%eax
  8045d2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  8045d5:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8045d9:	75 14                	jne    8045ef <alloc_block+0x1cc>
  8045db:	83 ec 04             	sub    $0x4,%esp
  8045de:	68 af 62 80 00       	push   $0x8062af
  8045e3:	6a 5a                	push   $0x5a
  8045e5:	68 97 62 80 00       	push   $0x806297
  8045ea:	e8 f6 d9 ff ff       	call   801fe5 <_panic>
  8045ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045f2:	8b 40 02             	mov    0x2(%eax),%eax
  8045f5:	85 c0                	test   %eax,%eax
  8045f7:	74 11                	je     80460a <alloc_block+0x1e7>
  8045f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045fc:	8b 40 02             	mov    0x2(%eax),%eax
  8045ff:	8b 55 f0             	mov    -0x10(%ebp),%edx
  804602:	8b 52 06             	mov    0x6(%edx),%edx
  804605:	89 50 06             	mov    %edx,0x6(%eax)
  804608:	eb 15                	jmp    80461f <alloc_block+0x1fc>
  80460a:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  80460e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804611:	8b 40 06             	mov    0x6(%eax),%eax
  804614:	c1 e2 04             	shl    $0x4,%edx
  804617:	81 c2 64 72 a4 00    	add    $0xa47264,%edx
  80461d:	89 02                	mov    %eax,(%edx)
  80461f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804622:	8b 40 06             	mov    0x6(%eax),%eax
  804625:	85 c0                	test   %eax,%eax
  804627:	74 11                	je     80463a <alloc_block+0x217>
  804629:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80462c:	8b 40 06             	mov    0x6(%eax),%eax
  80462f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  804632:	8b 52 02             	mov    0x2(%edx),%edx
  804635:	89 50 02             	mov    %edx,0x2(%eax)
  804638:	eb 15                	jmp    80464f <alloc_block+0x22c>
  80463a:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  80463e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804641:	8b 40 02             	mov    0x2(%eax),%eax
  804644:	c1 e2 04             	shl    $0x4,%edx
  804647:	81 c2 60 72 a4 00    	add    $0xa47260,%edx
  80464d:	89 02                	mov    %eax,(%edx)
  80464f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804652:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804659:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80465c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804663:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  804667:	89 c2                	mov    %eax,%edx
  804669:	c1 e2 04             	shl    $0x4,%edx
  80466c:	81 c2 6c 72 a4 00    	add    $0xa4726c,%edx
  804672:	8b 12                	mov    (%edx),%edx
  804674:	4a                   	dec    %edx
  804675:	c1 e0 04             	shl    $0x4,%eax
  804678:	05 6c 72 a4 00       	add    $0xa4726c,%eax
  80467d:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  80467f:	e9 e2 00 00 00       	jmp    804766 <alloc_block+0x343>
		foundLevel--;
  804684:	8a 45 f6             	mov    -0xa(%ebp),%al
  804687:	48                   	dec    %eax
  804688:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  80468b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80468e:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  804691:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  804695:	ba 01 00 00 00       	mov    $0x1,%edx
  80469a:	88 c1                	mov    %al,%cl
  80469c:	d3 e2                	shl    %cl,%edx
  80469e:	89 d0                	mov    %edx,%eax
  8046a0:	89 c2                	mov    %eax,%edx
  8046a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8046a5:	01 d0                	add    %edx,%eax
  8046a7:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  8046aa:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8046ad:	8a 55 f6             	mov    -0xa(%ebp),%dl
  8046b0:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  8046b2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8046b5:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  8046b9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8046bc:	8a 55 f6             	mov    -0xa(%ebp),%dl
  8046bf:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  8046c1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8046c4:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  8046c8:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  8046cc:	75 14                	jne    8046e2 <alloc_block+0x2bf>
  8046ce:	83 ec 04             	sub    $0x4,%esp
  8046d1:	68 74 62 80 00       	push   $0x806274
  8046d6:	6a 63                	push   $0x63
  8046d8:	68 97 62 80 00       	push   $0x806297
  8046dd:	e8 03 d9 ff ff       	call   801fe5 <_panic>
  8046e2:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8046e6:	c1 e0 04             	shl    $0x4,%eax
  8046e9:	05 60 72 a4 00       	add    $0xa47260,%eax
  8046ee:	8b 10                	mov    (%eax),%edx
  8046f0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8046f3:	89 50 02             	mov    %edx,0x2(%eax)
  8046f6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8046f9:	8b 40 02             	mov    0x2(%eax),%eax
  8046fc:	85 c0                	test   %eax,%eax
  8046fe:	74 16                	je     804716 <alloc_block+0x2f3>
  804700:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  804704:	c1 e0 04             	shl    $0x4,%eax
  804707:	05 60 72 a4 00       	add    $0xa47260,%eax
  80470c:	8b 00                	mov    (%eax),%eax
  80470e:	8b 55 d8             	mov    -0x28(%ebp),%edx
  804711:	89 50 06             	mov    %edx,0x6(%eax)
  804714:	eb 12                	jmp    804728 <alloc_block+0x305>
  804716:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80471a:	c1 e0 04             	shl    $0x4,%eax
  80471d:	8d 90 64 72 a4 00    	lea    0xa47264(%eax),%edx
  804723:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804726:	89 02                	mov    %eax,(%edx)
  804728:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80472c:	c1 e0 04             	shl    $0x4,%eax
  80472f:	8d 90 60 72 a4 00    	lea    0xa47260(%eax),%edx
  804735:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804738:	89 02                	mov    %eax,(%edx)
  80473a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80473d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804744:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  804748:	89 c2                	mov    %eax,%edx
  80474a:	c1 e2 04             	shl    $0x4,%edx
  80474d:	81 c2 6c 72 a4 00    	add    $0xa4726c,%edx
  804753:	8b 12                	mov    (%edx),%edx
  804755:	42                   	inc    %edx
  804756:	c1 e0 04             	shl    $0x4,%eax
  804759:	05 6c 72 a4 00       	add    $0xa4726c,%eax
  80475e:	89 10                	mov    %edx,(%eax)
	    block =left;
  804760:	8b 45 dc             	mov    -0x24(%ebp),%eax
  804763:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  804766:	8a 45 f6             	mov    -0xa(%ebp),%al
  804769:	3a 45 f7             	cmp    -0x9(%ebp),%al
  80476c:	0f 87 12 ff ff ff    	ja     804684 <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  804772:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804775:	8a 55 f7             	mov    -0x9(%ebp),%dl
  804778:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  80477a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80477d:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  804781:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804784:	83 c0 0a             	add    $0xa,%eax
}
  804787:	c9                   	leave  
  804788:	c3                   	ret    

00804789 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  804789:	55                   	push   %ebp
  80478a:	89 e5                	mov    %esp,%ebp
  80478c:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  80478f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  804793:	0f 84 3c 02 00 00    	je     8049d5 <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  804799:	8b 45 08             	mov    0x8(%ebp),%eax
  80479c:	83 e8 0a             	sub    $0xa,%eax
  80479f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  8047a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8047a5:	8a 40 01             	mov    0x1(%eax),%al
  8047a8:	3c 01                	cmp    $0x1,%al
  8047aa:	0f 84 28 02 00 00    	je     8049d8 <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  8047b0:	e9 5b 01 00 00       	jmp    804910 <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  8047b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8047b8:	8a 00                	mov    (%eax),%al
  8047ba:	0f b6 c0             	movzbl %al,%eax
  8047bd:	ba 01 00 00 00       	mov    $0x1,%edx
  8047c2:	88 c1                	mov    %al,%cl
  8047c4:	d3 e2                	shl    %cl,%edx
  8047c6:	89 d0                	mov    %edx,%eax
  8047c8:	89 c2                	mov    %eax,%edx
  8047ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8047cd:	31 d0                	xor    %edx,%eax
  8047cf:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  8047d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8047d5:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  8047d8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8047db:	8a 40 01             	mov    0x1(%eax),%al
  8047de:	84 c0                	test   %al,%al
  8047e0:	0f 84 37 01 00 00    	je     80491d <free_block+0x194>
  8047e6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8047e9:	8a 10                	mov    (%eax),%dl
  8047eb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8047ee:	8a 00                	mov    (%eax),%al
  8047f0:	38 c2                	cmp    %al,%dl
  8047f2:	0f 85 25 01 00 00    	jne    80491d <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  8047f8:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8047fc:	75 14                	jne    804812 <free_block+0x89>
  8047fe:	83 ec 04             	sub    $0x4,%esp
  804801:	68 af 62 80 00       	push   $0x8062af
  804806:	6a 7a                	push   $0x7a
  804808:	68 97 62 80 00       	push   $0x806297
  80480d:	e8 d3 d7 ff ff       	call   801fe5 <_panic>
  804812:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804815:	8b 40 02             	mov    0x2(%eax),%eax
  804818:	85 c0                	test   %eax,%eax
  80481a:	74 11                	je     80482d <free_block+0xa4>
  80481c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80481f:	8b 40 02             	mov    0x2(%eax),%eax
  804822:	8b 55 ec             	mov    -0x14(%ebp),%edx
  804825:	8b 52 06             	mov    0x6(%edx),%edx
  804828:	89 50 06             	mov    %edx,0x6(%eax)
  80482b:	eb 19                	jmp    804846 <free_block+0xbd>
  80482d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804830:	8a 00                	mov    (%eax),%al
  804832:	0f b6 d0             	movzbl %al,%edx
  804835:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804838:	8b 40 06             	mov    0x6(%eax),%eax
  80483b:	c1 e2 04             	shl    $0x4,%edx
  80483e:	81 c2 64 72 a4 00    	add    $0xa47264,%edx
  804844:	89 02                	mov    %eax,(%edx)
  804846:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804849:	8b 40 06             	mov    0x6(%eax),%eax
  80484c:	85 c0                	test   %eax,%eax
  80484e:	74 11                	je     804861 <free_block+0xd8>
  804850:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804853:	8b 40 06             	mov    0x6(%eax),%eax
  804856:	8b 55 ec             	mov    -0x14(%ebp),%edx
  804859:	8b 52 02             	mov    0x2(%edx),%edx
  80485c:	89 50 02             	mov    %edx,0x2(%eax)
  80485f:	eb 19                	jmp    80487a <free_block+0xf1>
  804861:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804864:	8a 00                	mov    (%eax),%al
  804866:	0f b6 d0             	movzbl %al,%edx
  804869:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80486c:	8b 40 02             	mov    0x2(%eax),%eax
  80486f:	c1 e2 04             	shl    $0x4,%edx
  804872:	81 c2 60 72 a4 00    	add    $0xa47260,%edx
  804878:	89 02                	mov    %eax,(%edx)
  80487a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80487d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804884:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804887:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80488e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804891:	8a 00                	mov    (%eax),%al
  804893:	0f b6 c0             	movzbl %al,%eax
  804896:	89 c2                	mov    %eax,%edx
  804898:	c1 e2 04             	shl    $0x4,%edx
  80489b:	81 c2 6c 72 a4 00    	add    $0xa4726c,%edx
  8048a1:	8b 12                	mov    (%edx),%edx
  8048a3:	4a                   	dec    %edx
  8048a4:	c1 e0 04             	shl    $0x4,%eax
  8048a7:	05 6c 72 a4 00       	add    $0xa4726c,%eax
  8048ac:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  8048ae:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8048b1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8048b4:	39 c2                	cmp    %eax,%edx
  8048b6:	73 15                	jae    8048cd <free_block+0x144>
			block->level =0;
  8048b8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8048bb:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  8048be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8048c1:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  8048c5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8048c8:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8048cb:	eb 0d                	jmp    8048da <free_block+0x151>
		} else {
			buddy->level =0;
  8048cd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8048d0:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  8048d3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8048d6:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  8048da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8048dd:	8a 00                	mov    (%eax),%al
  8048df:	3c 0b                	cmp    $0xb,%al
  8048e1:	75 20                	jne    804903 <free_block+0x17a>
			block->level =0;
  8048e3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8048e6:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  8048e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8048ec:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  8048f0:	83 ec 0c             	sub    $0xc,%esp
  8048f3:	ff 75 f4             	pushl  -0xc(%ebp)
  8048f6:	e8 23 e9 ff ff       	call   80321e <delete_buddy_space>
  8048fb:	83 c4 10             	add    $0x10,%esp
			return;
  8048fe:	e9 d6 00 00 00       	jmp    8049d9 <free_block+0x250>
		}
		block->level++;
  804903:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804906:	8a 00                	mov    (%eax),%al
  804908:	8d 50 01             	lea    0x1(%eax),%edx
  80490b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80490e:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  804910:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804913:	8a 00                	mov    (%eax),%al
  804915:	3c 0b                	cmp    $0xb,%al
  804917:	0f 86 98 fe ff ff    	jbe    8047b5 <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  80491d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804920:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  804924:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  804928:	75 17                	jne    804941 <free_block+0x1b8>
  80492a:	83 ec 04             	sub    $0x4,%esp
  80492d:	68 d0 62 80 00       	push   $0x8062d0
  804932:	68 8c 00 00 00       	push   $0x8c
  804937:	68 97 62 80 00       	push   $0x806297
  80493c:	e8 a4 d6 ff ff       	call   801fe5 <_panic>
  804941:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804944:	8a 00                	mov    (%eax),%al
  804946:	0f b6 c0             	movzbl %al,%eax
  804949:	c1 e0 04             	shl    $0x4,%eax
  80494c:	05 64 72 a4 00       	add    $0xa47264,%eax
  804951:	8b 10                	mov    (%eax),%edx
  804953:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804956:	89 50 06             	mov    %edx,0x6(%eax)
  804959:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80495c:	8b 40 06             	mov    0x6(%eax),%eax
  80495f:	85 c0                	test   %eax,%eax
  804961:	74 1a                	je     80497d <free_block+0x1f4>
  804963:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804966:	8a 00                	mov    (%eax),%al
  804968:	0f b6 c0             	movzbl %al,%eax
  80496b:	c1 e0 04             	shl    $0x4,%eax
  80496e:	05 64 72 a4 00       	add    $0xa47264,%eax
  804973:	8b 00                	mov    (%eax),%eax
  804975:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804978:	89 50 02             	mov    %edx,0x2(%eax)
  80497b:	eb 16                	jmp    804993 <free_block+0x20a>
  80497d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804980:	8a 00                	mov    (%eax),%al
  804982:	0f b6 c0             	movzbl %al,%eax
  804985:	c1 e0 04             	shl    $0x4,%eax
  804988:	8d 90 60 72 a4 00    	lea    0xa47260(%eax),%edx
  80498e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804991:	89 02                	mov    %eax,(%edx)
  804993:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804996:	8a 00                	mov    (%eax),%al
  804998:	0f b6 c0             	movzbl %al,%eax
  80499b:	c1 e0 04             	shl    $0x4,%eax
  80499e:	8d 90 64 72 a4 00    	lea    0xa47264(%eax),%edx
  8049a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8049a7:	89 02                	mov    %eax,(%edx)
  8049a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8049ac:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8049b3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8049b6:	8a 00                	mov    (%eax),%al
  8049b8:	0f b6 c0             	movzbl %al,%eax
  8049bb:	89 c2                	mov    %eax,%edx
  8049bd:	c1 e2 04             	shl    $0x4,%edx
  8049c0:	81 c2 6c 72 a4 00    	add    $0xa4726c,%edx
  8049c6:	8b 12                	mov    (%edx),%edx
  8049c8:	42                   	inc    %edx
  8049c9:	c1 e0 04             	shl    $0x4,%eax
  8049cc:	05 6c 72 a4 00       	add    $0xa4726c,%eax
  8049d1:	89 10                	mov    %edx,(%eax)
  8049d3:	eb 04                	jmp    8049d9 <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  8049d5:	90                   	nop
  8049d6:	eb 01                	jmp    8049d9 <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  8049d8:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  8049d9:	c9                   	leave  
  8049da:	c3                   	ret    

008049db <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  8049db:	55                   	push   %ebp
  8049dc:	89 e5                	mov    %esp,%ebp
  8049de:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  8049e1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8049e5:	75 13                	jne    8049fa <realloc_block+0x1f>
  8049e7:	83 ec 0c             	sub    $0xc,%esp
  8049ea:	ff 75 0c             	pushl  0xc(%ebp)
  8049ed:	e8 31 fa ff ff       	call   804423 <alloc_block>
  8049f2:	83 c4 10             	add    $0x10,%esp
  8049f5:	e9 cb 01 00 00       	jmp    804bc5 <realloc_block+0x1ea>
	if (newSize == 0) {
  8049fa:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8049fe:	75 18                	jne    804a18 <realloc_block+0x3d>
		free_block(va);
  804a00:	83 ec 0c             	sub    $0xc,%esp
  804a03:	ff 75 08             	pushl  0x8(%ebp)
  804a06:	e8 7e fd ff ff       	call   804789 <free_block>
  804a0b:	83 c4 10             	add    $0x10,%esp
		return NULL;
  804a0e:	b8 00 00 00 00       	mov    $0x0,%eax
  804a13:	e9 ad 01 00 00       	jmp    804bc5 <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  804a18:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  804a1f:	76 0a                	jbe    804a2b <realloc_block+0x50>
  804a21:	b8 00 00 00 00       	mov    $0x0,%eax
  804a26:	e9 9a 01 00 00       	jmp    804bc5 <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  804a2b:	8b 45 08             	mov    0x8(%ebp),%eax
  804a2e:	83 e8 0a             	sub    $0xa,%eax
  804a31:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  804a34:	8b 45 0c             	mov    0xc(%ebp),%eax
  804a37:	83 c0 0a             	add    $0xa,%eax
  804a3a:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  804a3d:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  804a41:	eb 07                	jmp    804a4a <realloc_block+0x6f>
  804a43:	8a 45 f7             	mov    -0x9(%ebp),%al
  804a46:	40                   	inc    %eax
  804a47:	88 45 f7             	mov    %al,-0x9(%ebp)
  804a4a:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  804a4e:	ba 01 00 00 00       	mov    $0x1,%edx
  804a53:	88 c1                	mov    %al,%cl
  804a55:	d3 e2                	shl    %cl,%edx
  804a57:	89 d0                	mov    %edx,%eax
  804a59:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  804a5c:	72 e5                	jb     804a43 <realloc_block+0x68>
	if (newLevel <= block->level) {
  804a5e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804a61:	8a 00                	mov    (%eax),%al
  804a63:	3a 45 f7             	cmp    -0x9(%ebp),%al
  804a66:	0f 82 02 01 00 00    	jb     804b6e <realloc_block+0x193>
		while (block->level > newLevel) {
  804a6c:	e9 ea 00 00 00       	jmp    804b5b <realloc_block+0x180>
			block->level--;
  804a71:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804a74:	8a 00                	mov    (%eax),%al
  804a76:	8d 50 ff             	lea    -0x1(%eax),%edx
  804a79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804a7c:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  804a7e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804a81:	8a 00                	mov    (%eax),%al
  804a83:	0f b6 c0             	movzbl %al,%eax
  804a86:	ba 01 00 00 00       	mov    $0x1,%edx
  804a8b:	88 c1                	mov    %al,%cl
  804a8d:	d3 e2                	shl    %cl,%edx
  804a8f:	89 d0                	mov    %edx,%eax
  804a91:	89 c2                	mov    %eax,%edx
  804a93:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804a96:	01 d0                	add    %edx,%eax
  804a98:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  804a9b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804a9e:	8a 10                	mov    (%eax),%dl
  804aa0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804aa3:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  804aa5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804aa8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  804aac:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  804ab0:	75 17                	jne    804ac9 <realloc_block+0xee>
  804ab2:	83 ec 04             	sub    $0x4,%esp
  804ab5:	68 74 62 80 00       	push   $0x806274
  804aba:	68 ab 00 00 00       	push   $0xab
  804abf:	68 97 62 80 00       	push   $0x806297
  804ac4:	e8 1c d5 ff ff       	call   801fe5 <_panic>
  804ac9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804acc:	8a 00                	mov    (%eax),%al
  804ace:	0f b6 c0             	movzbl %al,%eax
  804ad1:	c1 e0 04             	shl    $0x4,%eax
  804ad4:	05 60 72 a4 00       	add    $0xa47260,%eax
  804ad9:	8b 10                	mov    (%eax),%edx
  804adb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804ade:	89 50 02             	mov    %edx,0x2(%eax)
  804ae1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804ae4:	8b 40 02             	mov    0x2(%eax),%eax
  804ae7:	85 c0                	test   %eax,%eax
  804ae9:	74 1a                	je     804b05 <realloc_block+0x12a>
  804aeb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804aee:	8a 00                	mov    (%eax),%al
  804af0:	0f b6 c0             	movzbl %al,%eax
  804af3:	c1 e0 04             	shl    $0x4,%eax
  804af6:	05 60 72 a4 00       	add    $0xa47260,%eax
  804afb:	8b 00                	mov    (%eax),%eax
  804afd:	8b 55 e8             	mov    -0x18(%ebp),%edx
  804b00:	89 50 06             	mov    %edx,0x6(%eax)
  804b03:	eb 16                	jmp    804b1b <realloc_block+0x140>
  804b05:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804b08:	8a 00                	mov    (%eax),%al
  804b0a:	0f b6 c0             	movzbl %al,%eax
  804b0d:	c1 e0 04             	shl    $0x4,%eax
  804b10:	8d 90 64 72 a4 00    	lea    0xa47264(%eax),%edx
  804b16:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804b19:	89 02                	mov    %eax,(%edx)
  804b1b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804b1e:	8a 00                	mov    (%eax),%al
  804b20:	0f b6 c0             	movzbl %al,%eax
  804b23:	c1 e0 04             	shl    $0x4,%eax
  804b26:	8d 90 60 72 a4 00    	lea    0xa47260(%eax),%edx
  804b2c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804b2f:	89 02                	mov    %eax,(%edx)
  804b31:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804b34:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804b3b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804b3e:	8a 00                	mov    (%eax),%al
  804b40:	0f b6 c0             	movzbl %al,%eax
  804b43:	89 c2                	mov    %eax,%edx
  804b45:	c1 e2 04             	shl    $0x4,%edx
  804b48:	81 c2 6c 72 a4 00    	add    $0xa4726c,%edx
  804b4e:	8b 12                	mov    (%edx),%edx
  804b50:	42                   	inc    %edx
  804b51:	c1 e0 04             	shl    $0x4,%eax
  804b54:	05 6c 72 a4 00       	add    $0xa4726c,%eax
  804b59:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  804b5b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804b5e:	8a 00                	mov    (%eax),%al
  804b60:	3a 45 f7             	cmp    -0x9(%ebp),%al
  804b63:	0f 87 08 ff ff ff    	ja     804a71 <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  804b69:	8b 45 08             	mov    0x8(%ebp),%eax
  804b6c:	eb 57                	jmp    804bc5 <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  804b6e:	83 ec 0c             	sub    $0xc,%esp
  804b71:	ff 75 0c             	pushl  0xc(%ebp)
  804b74:	e8 aa f8 ff ff       	call   804423 <alloc_block>
  804b79:	83 c4 10             	add    $0x10,%esp
  804b7c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  804b7f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  804b83:	75 07                	jne    804b8c <realloc_block+0x1b1>
  804b85:	b8 00 00 00 00       	mov    $0x0,%eax
  804b8a:	eb 39                	jmp    804bc5 <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  804b8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804b8f:	8a 00                	mov    (%eax),%al
  804b91:	0f b6 c0             	movzbl %al,%eax
  804b94:	ba 01 00 00 00       	mov    $0x1,%edx
  804b99:	88 c1                	mov    %al,%cl
  804b9b:	d3 e2                	shl    %cl,%edx
  804b9d:	89 d0                	mov    %edx,%eax
  804b9f:	83 e8 0a             	sub    $0xa,%eax
  804ba2:	83 ec 04             	sub    $0x4,%esp
  804ba5:	50                   	push   %eax
  804ba6:	ff 75 08             	pushl  0x8(%ebp)
  804ba9:	ff 75 e4             	pushl  -0x1c(%ebp)
  804bac:	e8 6c e0 ff ff       	call   802c1d <memcpy>
  804bb1:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  804bb4:	83 ec 0c             	sub    $0xc,%esp
  804bb7:	ff 75 08             	pushl  0x8(%ebp)
  804bba:	e8 ca fb ff ff       	call   804789 <free_block>
  804bbf:	83 c4 10             	add    $0x10,%esp
	return newVA;
  804bc2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  804bc5:	c9                   	leave  
  804bc6:	c3                   	ret    
  804bc7:	90                   	nop

00804bc8 <__udivdi3>:
  804bc8:	55                   	push   %ebp
  804bc9:	57                   	push   %edi
  804bca:	56                   	push   %esi
  804bcb:	53                   	push   %ebx
  804bcc:	83 ec 1c             	sub    $0x1c,%esp
  804bcf:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  804bd3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  804bd7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804bdb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  804bdf:	89 ca                	mov    %ecx,%edx
  804be1:	89 f8                	mov    %edi,%eax
  804be3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  804be7:	85 f6                	test   %esi,%esi
  804be9:	75 2d                	jne    804c18 <__udivdi3+0x50>
  804beb:	39 cf                	cmp    %ecx,%edi
  804bed:	77 65                	ja     804c54 <__udivdi3+0x8c>
  804bef:	89 fd                	mov    %edi,%ebp
  804bf1:	85 ff                	test   %edi,%edi
  804bf3:	75 0b                	jne    804c00 <__udivdi3+0x38>
  804bf5:	b8 01 00 00 00       	mov    $0x1,%eax
  804bfa:	31 d2                	xor    %edx,%edx
  804bfc:	f7 f7                	div    %edi
  804bfe:	89 c5                	mov    %eax,%ebp
  804c00:	31 d2                	xor    %edx,%edx
  804c02:	89 c8                	mov    %ecx,%eax
  804c04:	f7 f5                	div    %ebp
  804c06:	89 c1                	mov    %eax,%ecx
  804c08:	89 d8                	mov    %ebx,%eax
  804c0a:	f7 f5                	div    %ebp
  804c0c:	89 cf                	mov    %ecx,%edi
  804c0e:	89 fa                	mov    %edi,%edx
  804c10:	83 c4 1c             	add    $0x1c,%esp
  804c13:	5b                   	pop    %ebx
  804c14:	5e                   	pop    %esi
  804c15:	5f                   	pop    %edi
  804c16:	5d                   	pop    %ebp
  804c17:	c3                   	ret    
  804c18:	39 ce                	cmp    %ecx,%esi
  804c1a:	77 28                	ja     804c44 <__udivdi3+0x7c>
  804c1c:	0f bd fe             	bsr    %esi,%edi
  804c1f:	83 f7 1f             	xor    $0x1f,%edi
  804c22:	75 40                	jne    804c64 <__udivdi3+0x9c>
  804c24:	39 ce                	cmp    %ecx,%esi
  804c26:	72 0a                	jb     804c32 <__udivdi3+0x6a>
  804c28:	3b 44 24 08          	cmp    0x8(%esp),%eax
  804c2c:	0f 87 9e 00 00 00    	ja     804cd0 <__udivdi3+0x108>
  804c32:	b8 01 00 00 00       	mov    $0x1,%eax
  804c37:	89 fa                	mov    %edi,%edx
  804c39:	83 c4 1c             	add    $0x1c,%esp
  804c3c:	5b                   	pop    %ebx
  804c3d:	5e                   	pop    %esi
  804c3e:	5f                   	pop    %edi
  804c3f:	5d                   	pop    %ebp
  804c40:	c3                   	ret    
  804c41:	8d 76 00             	lea    0x0(%esi),%esi
  804c44:	31 ff                	xor    %edi,%edi
  804c46:	31 c0                	xor    %eax,%eax
  804c48:	89 fa                	mov    %edi,%edx
  804c4a:	83 c4 1c             	add    $0x1c,%esp
  804c4d:	5b                   	pop    %ebx
  804c4e:	5e                   	pop    %esi
  804c4f:	5f                   	pop    %edi
  804c50:	5d                   	pop    %ebp
  804c51:	c3                   	ret    
  804c52:	66 90                	xchg   %ax,%ax
  804c54:	89 d8                	mov    %ebx,%eax
  804c56:	f7 f7                	div    %edi
  804c58:	31 ff                	xor    %edi,%edi
  804c5a:	89 fa                	mov    %edi,%edx
  804c5c:	83 c4 1c             	add    $0x1c,%esp
  804c5f:	5b                   	pop    %ebx
  804c60:	5e                   	pop    %esi
  804c61:	5f                   	pop    %edi
  804c62:	5d                   	pop    %ebp
  804c63:	c3                   	ret    
  804c64:	bd 20 00 00 00       	mov    $0x20,%ebp
  804c69:	89 eb                	mov    %ebp,%ebx
  804c6b:	29 fb                	sub    %edi,%ebx
  804c6d:	89 f9                	mov    %edi,%ecx
  804c6f:	d3 e6                	shl    %cl,%esi
  804c71:	89 c5                	mov    %eax,%ebp
  804c73:	88 d9                	mov    %bl,%cl
  804c75:	d3 ed                	shr    %cl,%ebp
  804c77:	89 e9                	mov    %ebp,%ecx
  804c79:	09 f1                	or     %esi,%ecx
  804c7b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  804c7f:	89 f9                	mov    %edi,%ecx
  804c81:	d3 e0                	shl    %cl,%eax
  804c83:	89 c5                	mov    %eax,%ebp
  804c85:	89 d6                	mov    %edx,%esi
  804c87:	88 d9                	mov    %bl,%cl
  804c89:	d3 ee                	shr    %cl,%esi
  804c8b:	89 f9                	mov    %edi,%ecx
  804c8d:	d3 e2                	shl    %cl,%edx
  804c8f:	8b 44 24 08          	mov    0x8(%esp),%eax
  804c93:	88 d9                	mov    %bl,%cl
  804c95:	d3 e8                	shr    %cl,%eax
  804c97:	09 c2                	or     %eax,%edx
  804c99:	89 d0                	mov    %edx,%eax
  804c9b:	89 f2                	mov    %esi,%edx
  804c9d:	f7 74 24 0c          	divl   0xc(%esp)
  804ca1:	89 d6                	mov    %edx,%esi
  804ca3:	89 c3                	mov    %eax,%ebx
  804ca5:	f7 e5                	mul    %ebp
  804ca7:	39 d6                	cmp    %edx,%esi
  804ca9:	72 19                	jb     804cc4 <__udivdi3+0xfc>
  804cab:	74 0b                	je     804cb8 <__udivdi3+0xf0>
  804cad:	89 d8                	mov    %ebx,%eax
  804caf:	31 ff                	xor    %edi,%edi
  804cb1:	e9 58 ff ff ff       	jmp    804c0e <__udivdi3+0x46>
  804cb6:	66 90                	xchg   %ax,%ax
  804cb8:	8b 54 24 08          	mov    0x8(%esp),%edx
  804cbc:	89 f9                	mov    %edi,%ecx
  804cbe:	d3 e2                	shl    %cl,%edx
  804cc0:	39 c2                	cmp    %eax,%edx
  804cc2:	73 e9                	jae    804cad <__udivdi3+0xe5>
  804cc4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  804cc7:	31 ff                	xor    %edi,%edi
  804cc9:	e9 40 ff ff ff       	jmp    804c0e <__udivdi3+0x46>
  804cce:	66 90                	xchg   %ax,%ax
  804cd0:	31 c0                	xor    %eax,%eax
  804cd2:	e9 37 ff ff ff       	jmp    804c0e <__udivdi3+0x46>
  804cd7:	90                   	nop

00804cd8 <__umoddi3>:
  804cd8:	55                   	push   %ebp
  804cd9:	57                   	push   %edi
  804cda:	56                   	push   %esi
  804cdb:	53                   	push   %ebx
  804cdc:	83 ec 1c             	sub    $0x1c,%esp
  804cdf:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  804ce3:	8b 74 24 34          	mov    0x34(%esp),%esi
  804ce7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804ceb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  804cef:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804cf3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  804cf7:	89 f3                	mov    %esi,%ebx
  804cf9:	89 fa                	mov    %edi,%edx
  804cfb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804cff:	89 34 24             	mov    %esi,(%esp)
  804d02:	85 c0                	test   %eax,%eax
  804d04:	75 1a                	jne    804d20 <__umoddi3+0x48>
  804d06:	39 f7                	cmp    %esi,%edi
  804d08:	0f 86 a2 00 00 00    	jbe    804db0 <__umoddi3+0xd8>
  804d0e:	89 c8                	mov    %ecx,%eax
  804d10:	89 f2                	mov    %esi,%edx
  804d12:	f7 f7                	div    %edi
  804d14:	89 d0                	mov    %edx,%eax
  804d16:	31 d2                	xor    %edx,%edx
  804d18:	83 c4 1c             	add    $0x1c,%esp
  804d1b:	5b                   	pop    %ebx
  804d1c:	5e                   	pop    %esi
  804d1d:	5f                   	pop    %edi
  804d1e:	5d                   	pop    %ebp
  804d1f:	c3                   	ret    
  804d20:	39 f0                	cmp    %esi,%eax
  804d22:	0f 87 ac 00 00 00    	ja     804dd4 <__umoddi3+0xfc>
  804d28:	0f bd e8             	bsr    %eax,%ebp
  804d2b:	83 f5 1f             	xor    $0x1f,%ebp
  804d2e:	0f 84 ac 00 00 00    	je     804de0 <__umoddi3+0x108>
  804d34:	bf 20 00 00 00       	mov    $0x20,%edi
  804d39:	29 ef                	sub    %ebp,%edi
  804d3b:	89 fe                	mov    %edi,%esi
  804d3d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804d41:	89 e9                	mov    %ebp,%ecx
  804d43:	d3 e0                	shl    %cl,%eax
  804d45:	89 d7                	mov    %edx,%edi
  804d47:	89 f1                	mov    %esi,%ecx
  804d49:	d3 ef                	shr    %cl,%edi
  804d4b:	09 c7                	or     %eax,%edi
  804d4d:	89 e9                	mov    %ebp,%ecx
  804d4f:	d3 e2                	shl    %cl,%edx
  804d51:	89 14 24             	mov    %edx,(%esp)
  804d54:	89 d8                	mov    %ebx,%eax
  804d56:	d3 e0                	shl    %cl,%eax
  804d58:	89 c2                	mov    %eax,%edx
  804d5a:	8b 44 24 08          	mov    0x8(%esp),%eax
  804d5e:	d3 e0                	shl    %cl,%eax
  804d60:	89 44 24 04          	mov    %eax,0x4(%esp)
  804d64:	8b 44 24 08          	mov    0x8(%esp),%eax
  804d68:	89 f1                	mov    %esi,%ecx
  804d6a:	d3 e8                	shr    %cl,%eax
  804d6c:	09 d0                	or     %edx,%eax
  804d6e:	d3 eb                	shr    %cl,%ebx
  804d70:	89 da                	mov    %ebx,%edx
  804d72:	f7 f7                	div    %edi
  804d74:	89 d3                	mov    %edx,%ebx
  804d76:	f7 24 24             	mull   (%esp)
  804d79:	89 c6                	mov    %eax,%esi
  804d7b:	89 d1                	mov    %edx,%ecx
  804d7d:	39 d3                	cmp    %edx,%ebx
  804d7f:	0f 82 87 00 00 00    	jb     804e0c <__umoddi3+0x134>
  804d85:	0f 84 91 00 00 00    	je     804e1c <__umoddi3+0x144>
  804d8b:	8b 54 24 04          	mov    0x4(%esp),%edx
  804d8f:	29 f2                	sub    %esi,%edx
  804d91:	19 cb                	sbb    %ecx,%ebx
  804d93:	89 d8                	mov    %ebx,%eax
  804d95:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804d99:	d3 e0                	shl    %cl,%eax
  804d9b:	89 e9                	mov    %ebp,%ecx
  804d9d:	d3 ea                	shr    %cl,%edx
  804d9f:	09 d0                	or     %edx,%eax
  804da1:	89 e9                	mov    %ebp,%ecx
  804da3:	d3 eb                	shr    %cl,%ebx
  804da5:	89 da                	mov    %ebx,%edx
  804da7:	83 c4 1c             	add    $0x1c,%esp
  804daa:	5b                   	pop    %ebx
  804dab:	5e                   	pop    %esi
  804dac:	5f                   	pop    %edi
  804dad:	5d                   	pop    %ebp
  804dae:	c3                   	ret    
  804daf:	90                   	nop
  804db0:	89 fd                	mov    %edi,%ebp
  804db2:	85 ff                	test   %edi,%edi
  804db4:	75 0b                	jne    804dc1 <__umoddi3+0xe9>
  804db6:	b8 01 00 00 00       	mov    $0x1,%eax
  804dbb:	31 d2                	xor    %edx,%edx
  804dbd:	f7 f7                	div    %edi
  804dbf:	89 c5                	mov    %eax,%ebp
  804dc1:	89 f0                	mov    %esi,%eax
  804dc3:	31 d2                	xor    %edx,%edx
  804dc5:	f7 f5                	div    %ebp
  804dc7:	89 c8                	mov    %ecx,%eax
  804dc9:	f7 f5                	div    %ebp
  804dcb:	89 d0                	mov    %edx,%eax
  804dcd:	e9 44 ff ff ff       	jmp    804d16 <__umoddi3+0x3e>
  804dd2:	66 90                	xchg   %ax,%ax
  804dd4:	89 c8                	mov    %ecx,%eax
  804dd6:	89 f2                	mov    %esi,%edx
  804dd8:	83 c4 1c             	add    $0x1c,%esp
  804ddb:	5b                   	pop    %ebx
  804ddc:	5e                   	pop    %esi
  804ddd:	5f                   	pop    %edi
  804dde:	5d                   	pop    %ebp
  804ddf:	c3                   	ret    
  804de0:	3b 04 24             	cmp    (%esp),%eax
  804de3:	72 06                	jb     804deb <__umoddi3+0x113>
  804de5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804de9:	77 0f                	ja     804dfa <__umoddi3+0x122>
  804deb:	89 f2                	mov    %esi,%edx
  804ded:	29 f9                	sub    %edi,%ecx
  804def:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804df3:	89 14 24             	mov    %edx,(%esp)
  804df6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804dfa:	8b 44 24 04          	mov    0x4(%esp),%eax
  804dfe:	8b 14 24             	mov    (%esp),%edx
  804e01:	83 c4 1c             	add    $0x1c,%esp
  804e04:	5b                   	pop    %ebx
  804e05:	5e                   	pop    %esi
  804e06:	5f                   	pop    %edi
  804e07:	5d                   	pop    %ebp
  804e08:	c3                   	ret    
  804e09:	8d 76 00             	lea    0x0(%esi),%esi
  804e0c:	2b 04 24             	sub    (%esp),%eax
  804e0f:	19 fa                	sbb    %edi,%edx
  804e11:	89 d1                	mov    %edx,%ecx
  804e13:	89 c6                	mov    %eax,%esi
  804e15:	e9 71 ff ff ff       	jmp    804d8b <__umoddi3+0xb3>
  804e1a:	66 90                	xchg   %ax,%ax
  804e1c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804e20:	72 ea                	jb     804e0c <__umoddi3+0x134>
  804e22:	89 d9                	mov    %ebx,%ecx
  804e24:	e9 62 ff ff ff       	jmp    804d8b <__umoddi3+0xb3>
