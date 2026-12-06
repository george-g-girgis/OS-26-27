
obj/user/sc_qs_leakage_small:     file format elf32-i386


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
  800031:	e8 a3 05 00 00       	call   8005d9 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
void QuickSort(int *Elements, int NumOfElements);
void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex);
uint32 CheckSorted(int *Elements, int NumOfElements);

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	char Line[255] ;
	char Chose ;
	do
	{
		//2012: lock the interrupt
		sys_lock_cons();
  800041:	e8 8e 26 00 00       	call   8026d4 <sys_lock_cons>
		cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 a0 36 80 00       	push   $0x8036a0
  80004e:	e8 d0 0a 00 00       	call   800b23 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 a2 36 80 00       	push   $0x8036a2
  80005e:	e8 c0 0a 00 00       	call   800b23 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!   QUICK SORT    !!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 bb 36 80 00       	push   $0x8036bb
  80006e:	e8 b0 0a 00 00       	call   800b23 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 a2 36 80 00       	push   $0x8036a2
  80007e:	e8 a0 0a 00 00       	call   800b23 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 a0 36 80 00       	push   $0x8036a0
  80008e:	e8 90 0a 00 00       	call   800b23 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp

		int NumOfElements = 20000 ;
  800096:	c7 45 f4 20 4e 00 00 	movl   $0x4e20,-0xc(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  80009d:	83 ec 08             	sub    $0x8,%esp
  8000a0:	ff 75 f4             	pushl  -0xc(%ebp)
  8000a3:	68 d4 36 80 00       	push   $0x8036d4
  8000a8:	e8 76 0a 00 00       	call   800b23 <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp
		cprintf("Chose the initialization method:\n") ;
  8000b0:	83 ec 0c             	sub    $0xc,%esp
  8000b3:	68 f8 36 80 00       	push   $0x8036f8
  8000b8:	e8 66 0a 00 00       	call   800b23 <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	68 1a 37 80 00       	push   $0x80371a
  8000c8:	e8 56 0a 00 00       	call   800b23 <cprintf>
  8000cd:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000d0:	83 ec 0c             	sub    $0xc,%esp
  8000d3:	68 28 37 80 00       	push   $0x803728
  8000d8:	e8 46 0a 00 00       	call   800b23 <cprintf>
  8000dd:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000e0:	83 ec 0c             	sub    $0xc,%esp
  8000e3:	68 37 37 80 00       	push   $0x803737
  8000e8:	e8 36 0a 00 00       	call   800b23 <cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000f0:	83 ec 0c             	sub    $0xc,%esp
  8000f3:	68 47 37 80 00       	push   $0x803747
  8000f8:	e8 26 0a 00 00       	call   800b23 <cprintf>
  8000fd:	83 c4 10             	add    $0x10,%esp
			Chose = 'c' ;
  800100:	c6 45 f3 63          	movb   $0x63,-0xd(%ebp)
			cputchar(Chose);
  800104:	0f be 45 f3          	movsbl -0xd(%ebp),%eax
  800108:	83 ec 0c             	sub    $0xc,%esp
  80010b:	50                   	push   %eax
  80010c:	e8 86 04 00 00       	call   800597 <cputchar>
  800111:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800114:	83 ec 0c             	sub    $0xc,%esp
  800117:	6a 0a                	push   $0xa
  800119:	e8 79 04 00 00       	call   800597 <cputchar>
  80011e:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800121:	80 7d f3 61          	cmpb   $0x61,-0xd(%ebp)
  800125:	74 0c                	je     800133 <_main+0xfb>
  800127:	80 7d f3 62          	cmpb   $0x62,-0xd(%ebp)
  80012b:	74 06                	je     800133 <_main+0xfb>
  80012d:	80 7d f3 63          	cmpb   $0x63,-0xd(%ebp)
  800131:	75 bd                	jne    8000f0 <_main+0xb8>

		//2012: lock the interrupt
		sys_unlock_cons();
  800133:	e8 b6 25 00 00       	call   8026ee <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800138:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80013b:	c1 e0 02             	shl    $0x2,%eax
  80013e:	83 ec 0c             	sub    $0xc,%esp
  800141:	50                   	push   %eax
  800142:	e8 7a 19 00 00       	call   801ac1 <malloc>
  800147:	83 c4 10             	add    $0x10,%esp
  80014a:	89 45 ec             	mov    %eax,-0x14(%ebp)

		int  i ;
		switch (Chose)
  80014d:	0f be 45 f3          	movsbl -0xd(%ebp),%eax
  800151:	83 f8 62             	cmp    $0x62,%eax
  800154:	74 1d                	je     800173 <_main+0x13b>
  800156:	83 f8 63             	cmp    $0x63,%eax
  800159:	74 2b                	je     800186 <_main+0x14e>
  80015b:	83 f8 61             	cmp    $0x61,%eax
  80015e:	75 39                	jne    800199 <_main+0x161>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  800160:	83 ec 08             	sub    $0x8,%esp
  800163:	ff 75 f4             	pushl  -0xc(%ebp)
  800166:	ff 75 ec             	pushl  -0x14(%ebp)
  800169:	e8 e4 02 00 00       	call   800452 <InitializeAscending>
  80016e:	83 c4 10             	add    $0x10,%esp
			break ;
  800171:	eb 37                	jmp    8001aa <_main+0x172>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  800173:	83 ec 08             	sub    $0x8,%esp
  800176:	ff 75 f4             	pushl  -0xc(%ebp)
  800179:	ff 75 ec             	pushl  -0x14(%ebp)
  80017c:	e8 02 03 00 00       	call   800483 <InitializeIdentical>
  800181:	83 c4 10             	add    $0x10,%esp
			break ;
  800184:	eb 24                	jmp    8001aa <_main+0x172>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  800186:	83 ec 08             	sub    $0x8,%esp
  800189:	ff 75 f4             	pushl  -0xc(%ebp)
  80018c:	ff 75 ec             	pushl  -0x14(%ebp)
  80018f:	e8 24 03 00 00       	call   8004b8 <InitializeSemiRandom>
  800194:	83 c4 10             	add    $0x10,%esp
			break ;
  800197:	eb 11                	jmp    8001aa <_main+0x172>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  800199:	83 ec 08             	sub    $0x8,%esp
  80019c:	ff 75 f4             	pushl  -0xc(%ebp)
  80019f:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a2:	e8 11 03 00 00       	call   8004b8 <InitializeSemiRandom>
  8001a7:	83 c4 10             	add    $0x10,%esp
		}

		QuickSort(Elements, NumOfElements);
  8001aa:	83 ec 08             	sub    $0x8,%esp
  8001ad:	ff 75 f4             	pushl  -0xc(%ebp)
  8001b0:	ff 75 ec             	pushl  -0x14(%ebp)
  8001b3:	e8 df 00 00 00       	call   800297 <QuickSort>
  8001b8:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001bb:	e8 14 25 00 00       	call   8026d4 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001c0:	83 ec 0c             	sub    $0xc,%esp
  8001c3:	68 50 37 80 00       	push   $0x803750
  8001c8:	e8 56 09 00 00       	call   800b23 <cprintf>
  8001cd:	83 c4 10             	add    $0x10,%esp
		//		PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001d0:	e8 19 25 00 00       	call   8026ee <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001d5:	83 ec 08             	sub    $0x8,%esp
  8001d8:	ff 75 f4             	pushl  -0xc(%ebp)
  8001db:	ff 75 ec             	pushl  -0x14(%ebp)
  8001de:	e8 c5 01 00 00       	call   8003a8 <CheckSorted>
  8001e3:	83 c4 10             	add    $0x10,%esp
  8001e6:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001e9:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8001ed:	75 14                	jne    800203 <_main+0x1cb>
  8001ef:	83 ec 04             	sub    $0x4,%esp
  8001f2:	68 84 37 80 00       	push   $0x803784
  8001f7:	6a 4a                	push   $0x4a
  8001f9:	68 a6 37 80 00       	push   $0x8037a6
  8001fe:	e8 52 06 00 00       	call   800855 <_panic>
		else
		{
			sys_lock_cons();
  800203:	e8 cc 24 00 00       	call   8026d4 <sys_lock_cons>
			cprintf("===============================================\n") ;
  800208:	83 ec 0c             	sub    $0xc,%esp
  80020b:	68 c4 37 80 00       	push   $0x8037c4
  800210:	e8 0e 09 00 00       	call   800b23 <cprintf>
  800215:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  800218:	83 ec 0c             	sub    $0xc,%esp
  80021b:	68 f8 37 80 00       	push   $0x8037f8
  800220:	e8 fe 08 00 00       	call   800b23 <cprintf>
  800225:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  800228:	83 ec 0c             	sub    $0xc,%esp
  80022b:	68 2c 38 80 00       	push   $0x80382c
  800230:	e8 ee 08 00 00       	call   800b23 <cprintf>
  800235:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  800238:	e8 b1 24 00 00       	call   8026ee <sys_unlock_cons>

		}

		//free(Elements) ;

		sys_lock_cons();
  80023d:	e8 92 24 00 00       	call   8026d4 <sys_lock_cons>

		cprintf("Do you want to repeat (y/n): ") ;
  800242:	83 ec 0c             	sub    $0xc,%esp
  800245:	68 5e 38 80 00       	push   $0x80385e
  80024a:	e8 d4 08 00 00       	call   800b23 <cprintf>
  80024f:	83 c4 10             	add    $0x10,%esp
		Chose = 'n' ;
  800252:	c6 45 f3 6e          	movb   $0x6e,-0xd(%ebp)
		cputchar(Chose);
  800256:	0f be 45 f3          	movsbl -0xd(%ebp),%eax
  80025a:	83 ec 0c             	sub    $0xc,%esp
  80025d:	50                   	push   %eax
  80025e:	e8 34 03 00 00       	call   800597 <cputchar>
  800263:	83 c4 10             	add    $0x10,%esp
		cputchar('\n');
  800266:	83 ec 0c             	sub    $0xc,%esp
  800269:	6a 0a                	push   $0xa
  80026b:	e8 27 03 00 00       	call   800597 <cputchar>
  800270:	83 c4 10             	add    $0x10,%esp
		cputchar('\n');
  800273:	83 ec 0c             	sub    $0xc,%esp
  800276:	6a 0a                	push   $0xa
  800278:	e8 1a 03 00 00       	call   800597 <cputchar>
  80027d:	83 c4 10             	add    $0x10,%esp
		sys_unlock_cons();
  800280:	e8 69 24 00 00       	call   8026ee <sys_unlock_cons>

	} while (Chose == 'y');
  800285:	80 7d f3 79          	cmpb   $0x79,-0xd(%ebp)
  800289:	0f 84 b2 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  80028f:	e8 c0 27 00 00       	call   802a54 <inctst>
}
  800294:	90                   	nop
  800295:	c9                   	leave  
  800296:	c3                   	ret    

00800297 <QuickSort>:

///Quick sort
void QuickSort(int *Elements, int NumOfElements)
{
  800297:	55                   	push   %ebp
  800298:	89 e5                	mov    %esp,%ebp
  80029a:	83 ec 08             	sub    $0x8,%esp
	QSort(Elements, NumOfElements, 0, NumOfElements-1) ;
  80029d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002a0:	48                   	dec    %eax
  8002a1:	50                   	push   %eax
  8002a2:	6a 00                	push   $0x0
  8002a4:	ff 75 0c             	pushl  0xc(%ebp)
  8002a7:	ff 75 08             	pushl  0x8(%ebp)
  8002aa:	e8 06 00 00 00       	call   8002b5 <QSort>
  8002af:	83 c4 10             	add    $0x10,%esp
}
  8002b2:	90                   	nop
  8002b3:	c9                   	leave  
  8002b4:	c3                   	ret    

008002b5 <QSort>:


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
  8002b5:	55                   	push   %ebp
  8002b6:	89 e5                	mov    %esp,%ebp
  8002b8:	83 ec 18             	sub    $0x18,%esp
	if (startIndex >= finalIndex) return;
  8002bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8002be:	3b 45 14             	cmp    0x14(%ebp),%eax
  8002c1:	0f 8d de 00 00 00    	jge    8003a5 <QSort+0xf0>

	int i = startIndex+1, j = finalIndex;
  8002c7:	8b 45 10             	mov    0x10(%ebp),%eax
  8002ca:	40                   	inc    %eax
  8002cb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8002ce:	8b 45 14             	mov    0x14(%ebp),%eax
  8002d1:	89 45 f0             	mov    %eax,-0x10(%ebp)

	while (i <= j)
  8002d4:	e9 80 00 00 00       	jmp    800359 <QSort+0xa4>
	{
		while (i <= finalIndex && Elements[startIndex] >= Elements[i]) i++;
  8002d9:	ff 45 f4             	incl   -0xc(%ebp)
  8002dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8002df:	3b 45 14             	cmp    0x14(%ebp),%eax
  8002e2:	7f 2b                	jg     80030f <QSort+0x5a>
  8002e4:	8b 45 10             	mov    0x10(%ebp),%eax
  8002e7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8002f1:	01 d0                	add    %edx,%eax
  8002f3:	8b 10                	mov    (%eax),%edx
  8002f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8002f8:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800302:	01 c8                	add    %ecx,%eax
  800304:	8b 00                	mov    (%eax),%eax
  800306:	39 c2                	cmp    %eax,%edx
  800308:	7d cf                	jge    8002d9 <QSort+0x24>
		while (j > startIndex && Elements[startIndex] <= Elements[j]) j--;
  80030a:	eb 03                	jmp    80030f <QSort+0x5a>
  80030c:	ff 4d f0             	decl   -0x10(%ebp)
  80030f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800312:	3b 45 10             	cmp    0x10(%ebp),%eax
  800315:	7e 26                	jle    80033d <QSort+0x88>
  800317:	8b 45 10             	mov    0x10(%ebp),%eax
  80031a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800321:	8b 45 08             	mov    0x8(%ebp),%eax
  800324:	01 d0                	add    %edx,%eax
  800326:	8b 10                	mov    (%eax),%edx
  800328:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80032b:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800332:	8b 45 08             	mov    0x8(%ebp),%eax
  800335:	01 c8                	add    %ecx,%eax
  800337:	8b 00                	mov    (%eax),%eax
  800339:	39 c2                	cmp    %eax,%edx
  80033b:	7e cf                	jle    80030c <QSort+0x57>

		if (i <= j)
  80033d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800340:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800343:	7f 14                	jg     800359 <QSort+0xa4>
		{
			Swap(Elements, i, j);
  800345:	83 ec 04             	sub    $0x4,%esp
  800348:	ff 75 f0             	pushl  -0x10(%ebp)
  80034b:	ff 75 f4             	pushl  -0xc(%ebp)
  80034e:	ff 75 08             	pushl  0x8(%ebp)
  800351:	e8 a9 00 00 00       	call   8003ff <Swap>
  800356:	83 c4 10             	add    $0x10,%esp
{
	if (startIndex >= finalIndex) return;

	int i = startIndex+1, j = finalIndex;

	while (i <= j)
  800359:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80035c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80035f:	0f 8e 77 ff ff ff    	jle    8002dc <QSort+0x27>
		{
			Swap(Elements, i, j);
		}
	}

	Swap( Elements, startIndex, j);
  800365:	83 ec 04             	sub    $0x4,%esp
  800368:	ff 75 f0             	pushl  -0x10(%ebp)
  80036b:	ff 75 10             	pushl  0x10(%ebp)
  80036e:	ff 75 08             	pushl  0x8(%ebp)
  800371:	e8 89 00 00 00       	call   8003ff <Swap>
  800376:	83 c4 10             	add    $0x10,%esp

	QSort(Elements, NumOfElements, startIndex, j - 1);
  800379:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80037c:	48                   	dec    %eax
  80037d:	50                   	push   %eax
  80037e:	ff 75 10             	pushl  0x10(%ebp)
  800381:	ff 75 0c             	pushl  0xc(%ebp)
  800384:	ff 75 08             	pushl  0x8(%ebp)
  800387:	e8 29 ff ff ff       	call   8002b5 <QSort>
  80038c:	83 c4 10             	add    $0x10,%esp
	QSort(Elements, NumOfElements, i, finalIndex);
  80038f:	ff 75 14             	pushl  0x14(%ebp)
  800392:	ff 75 f4             	pushl  -0xc(%ebp)
  800395:	ff 75 0c             	pushl  0xc(%ebp)
  800398:	ff 75 08             	pushl  0x8(%ebp)
  80039b:	e8 15 ff ff ff       	call   8002b5 <QSort>
  8003a0:	83 c4 10             	add    $0x10,%esp
  8003a3:	eb 01                	jmp    8003a6 <QSort+0xf1>
}


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
	if (startIndex >= finalIndex) return;
  8003a5:	90                   	nop
	QSort(Elements, NumOfElements, startIndex, j - 1);
	QSort(Elements, NumOfElements, i, finalIndex);

	//cprintf("qs,after sorting: start = %d, end = %d\n", startIndex, finalIndex);

}
  8003a6:	c9                   	leave  
  8003a7:	c3                   	ret    

008003a8 <CheckSorted>:

uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8003a8:	55                   	push   %ebp
  8003a9:	89 e5                	mov    %esp,%ebp
  8003ab:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8003ae:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8003b5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8003bc:	eb 33                	jmp    8003f1 <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8003be:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003c1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8003cb:	01 d0                	add    %edx,%eax
  8003cd:	8b 10                	mov    (%eax),%edx
  8003cf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003d2:	40                   	inc    %eax
  8003d3:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8003da:	8b 45 08             	mov    0x8(%ebp),%eax
  8003dd:	01 c8                	add    %ecx,%eax
  8003df:	8b 00                	mov    (%eax),%eax
  8003e1:	39 c2                	cmp    %eax,%edx
  8003e3:	7e 09                	jle    8003ee <CheckSorted+0x46>
		{
			Sorted = 0 ;
  8003e5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  8003ec:	eb 0c                	jmp    8003fa <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8003ee:	ff 45 f8             	incl   -0x8(%ebp)
  8003f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003f4:	48                   	dec    %eax
  8003f5:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8003f8:	7f c4                	jg     8003be <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  8003fa:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8003fd:	c9                   	leave  
  8003fe:	c3                   	ret    

008003ff <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  8003ff:	55                   	push   %ebp
  800400:	89 e5                	mov    %esp,%ebp
  800402:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800405:	8b 45 0c             	mov    0xc(%ebp),%eax
  800408:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80040f:	8b 45 08             	mov    0x8(%ebp),%eax
  800412:	01 d0                	add    %edx,%eax
  800414:	8b 00                	mov    (%eax),%eax
  800416:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800419:	8b 45 0c             	mov    0xc(%ebp),%eax
  80041c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800423:	8b 45 08             	mov    0x8(%ebp),%eax
  800426:	01 c2                	add    %eax,%edx
  800428:	8b 45 10             	mov    0x10(%ebp),%eax
  80042b:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800432:	8b 45 08             	mov    0x8(%ebp),%eax
  800435:	01 c8                	add    %ecx,%eax
  800437:	8b 00                	mov    (%eax),%eax
  800439:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  80043b:	8b 45 10             	mov    0x10(%ebp),%eax
  80043e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800445:	8b 45 08             	mov    0x8(%ebp),%eax
  800448:	01 c2                	add    %eax,%edx
  80044a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80044d:	89 02                	mov    %eax,(%edx)
}
  80044f:	90                   	nop
  800450:	c9                   	leave  
  800451:	c3                   	ret    

00800452 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  800452:	55                   	push   %ebp
  800453:	89 e5                	mov    %esp,%ebp
  800455:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800458:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80045f:	eb 17                	jmp    800478 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  800461:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800464:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80046b:	8b 45 08             	mov    0x8(%ebp),%eax
  80046e:	01 c2                	add    %eax,%edx
  800470:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800473:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800475:	ff 45 fc             	incl   -0x4(%ebp)
  800478:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80047b:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80047e:	7c e1                	jl     800461 <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  800480:	90                   	nop
  800481:	c9                   	leave  
  800482:	c3                   	ret    

00800483 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  800483:	55                   	push   %ebp
  800484:	89 e5                	mov    %esp,%ebp
  800486:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800489:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800490:	eb 1b                	jmp    8004ad <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  800492:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800495:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80049c:	8b 45 08             	mov    0x8(%ebp),%eax
  80049f:	01 c2                	add    %eax,%edx
  8004a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004a4:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8004a7:	48                   	dec    %eax
  8004a8:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004aa:	ff 45 fc             	incl   -0x4(%ebp)
  8004ad:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004b0:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004b3:	7c dd                	jl     800492 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8004b5:	90                   	nop
  8004b6:	c9                   	leave  
  8004b7:	c3                   	ret    

008004b8 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8004b8:	55                   	push   %ebp
  8004b9:	89 e5                	mov    %esp,%ebp
  8004bb:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8004be:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8004c1:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8004c6:	f7 e9                	imul   %ecx
  8004c8:	c1 f9 1f             	sar    $0x1f,%ecx
  8004cb:	89 d0                	mov    %edx,%eax
  8004cd:	29 c8                	sub    %ecx,%eax
  8004cf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8004d2:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8004d6:	75 07                	jne    8004df <InitializeSemiRandom+0x27>
			Repetition = 3;
  8004d8:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8004df:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8004e6:	eb 1e                	jmp    800506 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  8004e8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004eb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8004f5:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8004f8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004fb:	99                   	cltd   
  8004fc:	f7 7d f8             	idivl  -0x8(%ebp)
  8004ff:	89 d0                	mov    %edx,%eax
  800501:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
			Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800503:	ff 45 fc             	incl   -0x4(%ebp)
  800506:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800509:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80050c:	7c da                	jl     8004e8 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  80050e:	90                   	nop
  80050f:	c9                   	leave  
  800510:	c3                   	ret    

00800511 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800511:	55                   	push   %ebp
  800512:	89 e5                	mov    %esp,%ebp
  800514:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800517:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80051e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800525:	eb 42                	jmp    800569 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800527:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80052a:	99                   	cltd   
  80052b:	f7 7d f0             	idivl  -0x10(%ebp)
  80052e:	89 d0                	mov    %edx,%eax
  800530:	85 c0                	test   %eax,%eax
  800532:	75 10                	jne    800544 <PrintElements+0x33>
			cprintf("\n");
  800534:	83 ec 0c             	sub    $0xc,%esp
  800537:	68 a0 36 80 00       	push   $0x8036a0
  80053c:	e8 e2 05 00 00       	call   800b23 <cprintf>
  800541:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800544:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800547:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80054e:	8b 45 08             	mov    0x8(%ebp),%eax
  800551:	01 d0                	add    %edx,%eax
  800553:	8b 00                	mov    (%eax),%eax
  800555:	83 ec 08             	sub    $0x8,%esp
  800558:	50                   	push   %eax
  800559:	68 7c 38 80 00       	push   $0x80387c
  80055e:	e8 c0 05 00 00       	call   800b23 <cprintf>
  800563:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800566:	ff 45 f4             	incl   -0xc(%ebp)
  800569:	8b 45 0c             	mov    0xc(%ebp),%eax
  80056c:	48                   	dec    %eax
  80056d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  800570:	7f b5                	jg     800527 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800572:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800575:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80057c:	8b 45 08             	mov    0x8(%ebp),%eax
  80057f:	01 d0                	add    %edx,%eax
  800581:	8b 00                	mov    (%eax),%eax
  800583:	83 ec 08             	sub    $0x8,%esp
  800586:	50                   	push   %eax
  800587:	68 81 38 80 00       	push   $0x803881
  80058c:	e8 92 05 00 00       	call   800b23 <cprintf>
  800591:	83 c4 10             	add    $0x10,%esp

}
  800594:	90                   	nop
  800595:	c9                   	leave  
  800596:	c3                   	ret    

00800597 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  800597:	55                   	push   %ebp
  800598:	89 e5                	mov    %esp,%ebp
  80059a:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  80059d:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a0:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8005a3:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8005a7:	83 ec 0c             	sub    $0xc,%esp
  8005aa:	50                   	push   %eax
  8005ab:	e8 6c 22 00 00       	call   80281c <sys_cputc>
  8005b0:	83 c4 10             	add    $0x10,%esp
}
  8005b3:	90                   	nop
  8005b4:	c9                   	leave  
  8005b5:	c3                   	ret    

008005b6 <getchar>:


int
getchar(void)
{
  8005b6:	55                   	push   %ebp
  8005b7:	89 e5                	mov    %esp,%ebp
  8005b9:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8005bc:	e8 fa 20 00 00       	call   8026bb <sys_cgetc>
  8005c1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8005c4:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8005c8:	74 f2                	je     8005bc <getchar+0x6>
	return c;
  8005ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8005cd:	c9                   	leave  
  8005ce:	c3                   	ret    

008005cf <iscons>:

int iscons(int fdnum)
{
  8005cf:	55                   	push   %ebp
  8005d0:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  8005d2:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8005d7:	5d                   	pop    %ebp
  8005d8:	c3                   	ret    

008005d9 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8005d9:	55                   	push   %ebp
  8005da:	89 e5                	mov    %esp,%ebp
  8005dc:	57                   	push   %edi
  8005dd:	56                   	push   %esi
  8005de:	53                   	push   %ebx
  8005df:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8005e5:	e8 62 23 00 00       	call   80294c <sys_getenvindex>
  8005ea:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8005ed:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005f0:	89 d0                	mov    %edx,%eax
  8005f2:	c1 e0 03             	shl    $0x3,%eax
  8005f5:	01 d0                	add    %edx,%eax
  8005f7:	c1 e0 05             	shl    $0x5,%eax
  8005fa:	01 d0                	add    %edx,%eax
  8005fc:	c1 e0 04             	shl    $0x4,%eax
  8005ff:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800604:	a3 24 50 80 00       	mov    %eax,0x805024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800609:	a1 24 50 80 00       	mov    0x805024,%eax
  80060e:	8a 40 10             	mov    0x10(%eax),%al
  800611:	84 c0                	test   %al,%al
  800613:	74 0d                	je     800622 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800615:	a1 24 50 80 00       	mov    0x805024,%eax
  80061a:	83 c0 10             	add    $0x10,%eax
  80061d:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800622:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800626:	7e 0a                	jle    800632 <libmain+0x59>
		binaryname = argv[0];
  800628:	8b 45 0c             	mov    0xc(%ebp),%eax
  80062b:	8b 00                	mov    (%eax),%eax
  80062d:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  800632:	83 ec 08             	sub    $0x8,%esp
  800635:	ff 75 0c             	pushl  0xc(%ebp)
  800638:	ff 75 08             	pushl  0x8(%ebp)
  80063b:	e8 f8 f9 ff ff       	call   800038 <_main>
  800640:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800643:	a1 00 50 80 00       	mov    0x805000,%eax
  800648:	85 c0                	test   %eax,%eax
  80064a:	0f 84 d3 01 00 00    	je     800823 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800650:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800656:	bb 03 3a 80 00       	mov    $0x803a03,%ebx
  80065b:	ba 0e 00 00 00       	mov    $0xe,%edx
  800660:	89 c7                	mov    %eax,%edi
  800662:	89 de                	mov    %ebx,%esi
  800664:	89 d1                	mov    %edx,%ecx
  800666:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800668:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80066e:	b9 56 00 00 00       	mov    $0x56,%ecx
  800673:	b0 00                	mov    $0x0,%al
  800675:	89 d7                	mov    %edx,%edi
  800677:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800679:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800680:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800683:	83 ec 08             	sub    $0x8,%esp
  800686:	50                   	push   %eax
  800687:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80068d:	50                   	push   %eax
  80068e:	e8 b9 24 00 00       	call   802b4c <sys_utilities>
  800693:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800696:	e8 39 20 00 00       	call   8026d4 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80069b:	83 ec 0c             	sub    $0xc,%esp
  80069e:	68 a0 38 80 00       	push   $0x8038a0
  8006a3:	e8 7b 04 00 00       	call   800b23 <cprintf>
  8006a8:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006ab:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006ae:	85 c0                	test   %eax,%eax
  8006b0:	74 58                	je     80070a <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006b2:	e8 b3 24 00 00       	call   802b6a <sys_get_optimal_num_faults>
  8006b7:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006ba:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006c0:	bb 67 3a 80 00       	mov    $0x803a67,%ebx
  8006c5:	ba 11 00 00 00       	mov    $0x11,%edx
  8006ca:	89 c7                	mov    %eax,%edi
  8006cc:	89 de                	mov    %ebx,%esi
  8006ce:	89 d1                	mov    %edx,%ecx
  8006d0:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8006d2:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8006d5:	b9 53 00 00 00       	mov    $0x53,%ecx
  8006da:	b0 00                	mov    $0x0,%al
  8006dc:	89 d7                	mov    %edx,%edi
  8006de:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8006e0:	83 ec 08             	sub    $0x8,%esp
  8006e3:	ff 75 dc             	pushl  -0x24(%ebp)
  8006e6:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006ec:	50                   	push   %eax
  8006ed:	e8 5a 24 00 00       	call   802b4c <sys_utilities>
  8006f2:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8006f5:	83 ec 08             	sub    $0x8,%esp
  8006f8:	ff 75 dc             	pushl  -0x24(%ebp)
  8006fb:	68 c8 38 80 00       	push   $0x8038c8
  800700:	e8 1e 04 00 00       	call   800b23 <cprintf>
  800705:	83 c4 10             	add    $0x10,%esp
  800708:	eb 59                	jmp    800763 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80070a:	a1 24 50 80 00       	mov    0x805024,%eax
  80070f:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800715:	a1 24 50 80 00       	mov    0x805024,%eax
  80071a:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800720:	83 ec 04             	sub    $0x4,%esp
  800723:	52                   	push   %edx
  800724:	50                   	push   %eax
  800725:	68 ec 38 80 00       	push   $0x8038ec
  80072a:	e8 f4 03 00 00       	call   800b23 <cprintf>
  80072f:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800732:	a1 24 50 80 00       	mov    0x805024,%eax
  800737:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80073d:	a1 24 50 80 00       	mov    0x805024,%eax
  800742:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800748:	a1 24 50 80 00       	mov    0x805024,%eax
  80074d:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800753:	51                   	push   %ecx
  800754:	52                   	push   %edx
  800755:	50                   	push   %eax
  800756:	68 18 39 80 00       	push   $0x803918
  80075b:	e8 c3 03 00 00       	call   800b23 <cprintf>
  800760:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800763:	a1 24 50 80 00       	mov    0x805024,%eax
  800768:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80076e:	83 ec 08             	sub    $0x8,%esp
  800771:	50                   	push   %eax
  800772:	68 75 39 80 00       	push   $0x803975
  800777:	e8 a7 03 00 00       	call   800b23 <cprintf>
  80077c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80077f:	83 ec 0c             	sub    $0xc,%esp
  800782:	68 8e 39 80 00       	push   $0x80398e
  800787:	e8 97 03 00 00       	call   800b23 <cprintf>
  80078c:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80078f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800796:	eb 28                	jmp    8007c0 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800798:	a1 24 50 80 00       	mov    0x805024,%eax
  80079d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8007a0:	81 c2 74 04 00 00    	add    $0x474,%edx
  8007a6:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8007a9:	83 ec 04             	sub    $0x4,%esp
  8007ac:	50                   	push   %eax
  8007ad:	ff 75 e4             	pushl  -0x1c(%ebp)
  8007b0:	68 aa 39 80 00       	push   $0x8039aa
  8007b5:	e8 69 03 00 00       	call   800b23 <cprintf>
  8007ba:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007bd:	ff 45 e4             	incl   -0x1c(%ebp)
  8007c0:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8007c4:	7e d2                	jle    800798 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8007c6:	83 ec 0c             	sub    $0xc,%esp
  8007c9:	68 b9 39 80 00       	push   $0x8039b9
  8007ce:	e8 50 03 00 00       	call   800b23 <cprintf>
  8007d3:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8007d6:	a1 24 50 80 00       	mov    0x805024,%eax
  8007db:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8007e1:	83 ec 08             	sub    $0x8,%esp
  8007e4:	50                   	push   %eax
  8007e5:	68 c0 39 80 00       	push   $0x8039c0
  8007ea:	e8 34 03 00 00       	call   800b23 <cprintf>
  8007ef:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8007f2:	a1 24 50 80 00       	mov    0x805024,%eax
  8007f7:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8007fd:	83 ec 08             	sub    $0x8,%esp
  800800:	50                   	push   %eax
  800801:	68 e0 39 80 00       	push   $0x8039e0
  800806:	e8 18 03 00 00       	call   800b23 <cprintf>
  80080b:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80080e:	83 ec 0c             	sub    $0xc,%esp
  800811:	68 a0 38 80 00       	push   $0x8038a0
  800816:	e8 08 03 00 00       	call   800b23 <cprintf>
  80081b:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80081e:	e8 cb 1e 00 00       	call   8026ee <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800823:	e8 1f 00 00 00       	call   800847 <exit>
}
  800828:	90                   	nop
  800829:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80082c:	5b                   	pop    %ebx
  80082d:	5e                   	pop    %esi
  80082e:	5f                   	pop    %edi
  80082f:	5d                   	pop    %ebp
  800830:	c3                   	ret    

00800831 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800831:	55                   	push   %ebp
  800832:	89 e5                	mov    %esp,%ebp
  800834:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800837:	83 ec 0c             	sub    $0xc,%esp
  80083a:	6a 00                	push   $0x0
  80083c:	e8 d7 20 00 00       	call   802918 <sys_destroy_env>
  800841:	83 c4 10             	add    $0x10,%esp
}
  800844:	90                   	nop
  800845:	c9                   	leave  
  800846:	c3                   	ret    

00800847 <exit>:

void
exit(void)
{
  800847:	55                   	push   %ebp
  800848:	89 e5                	mov    %esp,%ebp
  80084a:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80084d:	e8 2c 21 00 00       	call   80297e <sys_exit_env>
}
  800852:	90                   	nop
  800853:	c9                   	leave  
  800854:	c3                   	ret    

00800855 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800855:	55                   	push   %ebp
  800856:	89 e5                	mov    %esp,%ebp
  800858:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80085b:	8d 45 10             	lea    0x10(%ebp),%eax
  80085e:	83 c0 04             	add    $0x4,%eax
  800861:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800864:	a1 28 51 90 00       	mov    0x905128,%eax
  800869:	85 c0                	test   %eax,%eax
  80086b:	74 16                	je     800883 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80086d:	a1 28 51 90 00       	mov    0x905128,%eax
  800872:	83 ec 08             	sub    $0x8,%esp
  800875:	50                   	push   %eax
  800876:	68 cc 3a 80 00       	push   $0x803acc
  80087b:	e8 a3 02 00 00       	call   800b23 <cprintf>
  800880:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800883:	a1 04 50 80 00       	mov    0x805004,%eax
  800888:	83 ec 0c             	sub    $0xc,%esp
  80088b:	ff 75 0c             	pushl  0xc(%ebp)
  80088e:	ff 75 08             	pushl  0x8(%ebp)
  800891:	50                   	push   %eax
  800892:	68 d4 3a 80 00       	push   $0x803ad4
  800897:	6a 74                	push   $0x74
  800899:	e8 b2 02 00 00       	call   800b50 <cprintf_colored>
  80089e:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8008a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8008a4:	83 ec 08             	sub    $0x8,%esp
  8008a7:	ff 75 f4             	pushl  -0xc(%ebp)
  8008aa:	50                   	push   %eax
  8008ab:	e8 04 02 00 00       	call   800ab4 <vcprintf>
  8008b0:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008b3:	83 ec 08             	sub    $0x8,%esp
  8008b6:	6a 00                	push   $0x0
  8008b8:	68 fc 3a 80 00       	push   $0x803afc
  8008bd:	e8 f2 01 00 00       	call   800ab4 <vcprintf>
  8008c2:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8008c5:	e8 7d ff ff ff       	call   800847 <exit>

	// should not return here
	while (1) ;
  8008ca:	eb fe                	jmp    8008ca <_panic+0x75>

008008cc <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8008cc:	55                   	push   %ebp
  8008cd:	89 e5                	mov    %esp,%ebp
  8008cf:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8008d2:	a1 24 50 80 00       	mov    0x805024,%eax
  8008d7:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8008dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008e0:	39 c2                	cmp    %eax,%edx
  8008e2:	74 14                	je     8008f8 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8008e4:	83 ec 04             	sub    $0x4,%esp
  8008e7:	68 00 3b 80 00       	push   $0x803b00
  8008ec:	6a 26                	push   $0x26
  8008ee:	68 4c 3b 80 00       	push   $0x803b4c
  8008f3:	e8 5d ff ff ff       	call   800855 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8008f8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8008ff:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800906:	e9 c5 00 00 00       	jmp    8009d0 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80090b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80090e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800915:	8b 45 08             	mov    0x8(%ebp),%eax
  800918:	01 d0                	add    %edx,%eax
  80091a:	8b 00                	mov    (%eax),%eax
  80091c:	85 c0                	test   %eax,%eax
  80091e:	75 08                	jne    800928 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800920:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800923:	e9 a5 00 00 00       	jmp    8009cd <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800928:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80092f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800936:	eb 69                	jmp    8009a1 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800938:	a1 24 50 80 00       	mov    0x805024,%eax
  80093d:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800943:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800946:	89 d0                	mov    %edx,%eax
  800948:	01 c0                	add    %eax,%eax
  80094a:	01 d0                	add    %edx,%eax
  80094c:	c1 e0 03             	shl    $0x3,%eax
  80094f:	01 c8                	add    %ecx,%eax
  800951:	8a 40 04             	mov    0x4(%eax),%al
  800954:	84 c0                	test   %al,%al
  800956:	75 46                	jne    80099e <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800958:	a1 24 50 80 00       	mov    0x805024,%eax
  80095d:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800963:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800966:	89 d0                	mov    %edx,%eax
  800968:	01 c0                	add    %eax,%eax
  80096a:	01 d0                	add    %edx,%eax
  80096c:	c1 e0 03             	shl    $0x3,%eax
  80096f:	01 c8                	add    %ecx,%eax
  800971:	8b 00                	mov    (%eax),%eax
  800973:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800976:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800979:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80097e:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800980:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800983:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80098a:	8b 45 08             	mov    0x8(%ebp),%eax
  80098d:	01 c8                	add    %ecx,%eax
  80098f:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800991:	39 c2                	cmp    %eax,%edx
  800993:	75 09                	jne    80099e <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800995:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80099c:	eb 15                	jmp    8009b3 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80099e:	ff 45 e8             	incl   -0x18(%ebp)
  8009a1:	a1 24 50 80 00       	mov    0x805024,%eax
  8009a6:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8009ac:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009af:	39 c2                	cmp    %eax,%edx
  8009b1:	77 85                	ja     800938 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009b3:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009b7:	75 14                	jne    8009cd <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009b9:	83 ec 04             	sub    $0x4,%esp
  8009bc:	68 58 3b 80 00       	push   $0x803b58
  8009c1:	6a 3a                	push   $0x3a
  8009c3:	68 4c 3b 80 00       	push   $0x803b4c
  8009c8:	e8 88 fe ff ff       	call   800855 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8009cd:	ff 45 f0             	incl   -0x10(%ebp)
  8009d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009d3:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009d6:	0f 8c 2f ff ff ff    	jl     80090b <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8009dc:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009e3:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8009ea:	eb 26                	jmp    800a12 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8009ec:	a1 24 50 80 00       	mov    0x805024,%eax
  8009f1:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8009f7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8009fa:	89 d0                	mov    %edx,%eax
  8009fc:	01 c0                	add    %eax,%eax
  8009fe:	01 d0                	add    %edx,%eax
  800a00:	c1 e0 03             	shl    $0x3,%eax
  800a03:	01 c8                	add    %ecx,%eax
  800a05:	8a 40 04             	mov    0x4(%eax),%al
  800a08:	3c 01                	cmp    $0x1,%al
  800a0a:	75 03                	jne    800a0f <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800a0c:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a0f:	ff 45 e0             	incl   -0x20(%ebp)
  800a12:	a1 24 50 80 00       	mov    0x805024,%eax
  800a17:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a1d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a20:	39 c2                	cmp    %eax,%edx
  800a22:	77 c8                	ja     8009ec <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a24:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a27:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a2a:	74 14                	je     800a40 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a2c:	83 ec 04             	sub    $0x4,%esp
  800a2f:	68 ac 3b 80 00       	push   $0x803bac
  800a34:	6a 44                	push   $0x44
  800a36:	68 4c 3b 80 00       	push   $0x803b4c
  800a3b:	e8 15 fe ff ff       	call   800855 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a40:	90                   	nop
  800a41:	c9                   	leave  
  800a42:	c3                   	ret    

00800a43 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a43:	55                   	push   %ebp
  800a44:	89 e5                	mov    %esp,%ebp
  800a46:	53                   	push   %ebx
  800a47:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a4a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a4d:	8b 00                	mov    (%eax),%eax
  800a4f:	8d 48 01             	lea    0x1(%eax),%ecx
  800a52:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a55:	89 0a                	mov    %ecx,(%edx)
  800a57:	8b 55 08             	mov    0x8(%ebp),%edx
  800a5a:	88 d1                	mov    %dl,%cl
  800a5c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a5f:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a63:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a66:	8b 00                	mov    (%eax),%eax
  800a68:	3d ff 00 00 00       	cmp    $0xff,%eax
  800a6d:	75 30                	jne    800a9f <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800a6f:	8b 15 2c 51 90 00    	mov    0x90512c,%edx
  800a75:	a0 40 50 90 00       	mov    0x905040,%al
  800a7a:	0f b6 c0             	movzbl %al,%eax
  800a7d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a80:	8b 09                	mov    (%ecx),%ecx
  800a82:	89 cb                	mov    %ecx,%ebx
  800a84:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a87:	83 c1 08             	add    $0x8,%ecx
  800a8a:	52                   	push   %edx
  800a8b:	50                   	push   %eax
  800a8c:	53                   	push   %ebx
  800a8d:	51                   	push   %ecx
  800a8e:	e8 fd 1b 00 00       	call   802690 <sys_cputs>
  800a93:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800a96:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a99:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800a9f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aa2:	8b 40 04             	mov    0x4(%eax),%eax
  800aa5:	8d 50 01             	lea    0x1(%eax),%edx
  800aa8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aab:	89 50 04             	mov    %edx,0x4(%eax)
}
  800aae:	90                   	nop
  800aaf:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ab2:	c9                   	leave  
  800ab3:	c3                   	ret    

00800ab4 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800ab4:	55                   	push   %ebp
  800ab5:	89 e5                	mov    %esp,%ebp
  800ab7:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800abd:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800ac4:	00 00 00 
	b.cnt = 0;
  800ac7:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800ace:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800ad1:	ff 75 0c             	pushl  0xc(%ebp)
  800ad4:	ff 75 08             	pushl  0x8(%ebp)
  800ad7:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800add:	50                   	push   %eax
  800ade:	68 43 0a 80 00       	push   $0x800a43
  800ae3:	e8 5a 02 00 00       	call   800d42 <vprintfmt>
  800ae8:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800aeb:	8b 15 2c 51 90 00    	mov    0x90512c,%edx
  800af1:	a0 40 50 90 00       	mov    0x905040,%al
  800af6:	0f b6 c0             	movzbl %al,%eax
  800af9:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800aff:	52                   	push   %edx
  800b00:	50                   	push   %eax
  800b01:	51                   	push   %ecx
  800b02:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b08:	83 c0 08             	add    $0x8,%eax
  800b0b:	50                   	push   %eax
  800b0c:	e8 7f 1b 00 00       	call   802690 <sys_cputs>
  800b11:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b14:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
	return b.cnt;
  800b1b:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b21:	c9                   	leave  
  800b22:	c3                   	ret    

00800b23 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b23:	55                   	push   %ebp
  800b24:	89 e5                	mov    %esp,%ebp
  800b26:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b29:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	va_start(ap, fmt);
  800b30:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b33:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b36:	8b 45 08             	mov    0x8(%ebp),%eax
  800b39:	83 ec 08             	sub    $0x8,%esp
  800b3c:	ff 75 f4             	pushl  -0xc(%ebp)
  800b3f:	50                   	push   %eax
  800b40:	e8 6f ff ff ff       	call   800ab4 <vcprintf>
  800b45:	83 c4 10             	add    $0x10,%esp
  800b48:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b4b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b4e:	c9                   	leave  
  800b4f:	c3                   	ret    

00800b50 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b50:	55                   	push   %ebp
  800b51:	89 e5                	mov    %esp,%ebp
  800b53:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b56:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b60:	c1 e0 08             	shl    $0x8,%eax
  800b63:	a3 2c 51 90 00       	mov    %eax,0x90512c
	va_start(ap, fmt);
  800b68:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b6b:	83 c0 04             	add    $0x4,%eax
  800b6e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b71:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b74:	83 ec 08             	sub    $0x8,%esp
  800b77:	ff 75 f4             	pushl  -0xc(%ebp)
  800b7a:	50                   	push   %eax
  800b7b:	e8 34 ff ff ff       	call   800ab4 <vcprintf>
  800b80:	83 c4 10             	add    $0x10,%esp
  800b83:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800b86:	c7 05 2c 51 90 00 00 	movl   $0x700,0x90512c
  800b8d:	07 00 00 

	return cnt;
  800b90:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b93:	c9                   	leave  
  800b94:	c3                   	ret    

00800b95 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800b95:	55                   	push   %ebp
  800b96:	89 e5                	mov    %esp,%ebp
  800b98:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800b9b:	e8 34 1b 00 00       	call   8026d4 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800ba0:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ba3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800ba6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba9:	83 ec 08             	sub    $0x8,%esp
  800bac:	ff 75 f4             	pushl  -0xc(%ebp)
  800baf:	50                   	push   %eax
  800bb0:	e8 ff fe ff ff       	call   800ab4 <vcprintf>
  800bb5:	83 c4 10             	add    $0x10,%esp
  800bb8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800bbb:	e8 2e 1b 00 00       	call   8026ee <sys_unlock_cons>
	return cnt;
  800bc0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bc3:	c9                   	leave  
  800bc4:	c3                   	ret    

00800bc5 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800bc5:	55                   	push   %ebp
  800bc6:	89 e5                	mov    %esp,%ebp
  800bc8:	53                   	push   %ebx
  800bc9:	83 ec 14             	sub    $0x14,%esp
  800bcc:	8b 45 10             	mov    0x10(%ebp),%eax
  800bcf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bd2:	8b 45 14             	mov    0x14(%ebp),%eax
  800bd5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800bd8:	8b 45 18             	mov    0x18(%ebp),%eax
  800bdb:	ba 00 00 00 00       	mov    $0x0,%edx
  800be0:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800be3:	77 55                	ja     800c3a <printnum+0x75>
  800be5:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800be8:	72 05                	jb     800bef <printnum+0x2a>
  800bea:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800bed:	77 4b                	ja     800c3a <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800bef:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800bf2:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800bf5:	8b 45 18             	mov    0x18(%ebp),%eax
  800bf8:	ba 00 00 00 00       	mov    $0x0,%edx
  800bfd:	52                   	push   %edx
  800bfe:	50                   	push   %eax
  800bff:	ff 75 f4             	pushl  -0xc(%ebp)
  800c02:	ff 75 f0             	pushl  -0x10(%ebp)
  800c05:	e8 2e 28 00 00       	call   803438 <__udivdi3>
  800c0a:	83 c4 10             	add    $0x10,%esp
  800c0d:	83 ec 04             	sub    $0x4,%esp
  800c10:	ff 75 20             	pushl  0x20(%ebp)
  800c13:	53                   	push   %ebx
  800c14:	ff 75 18             	pushl  0x18(%ebp)
  800c17:	52                   	push   %edx
  800c18:	50                   	push   %eax
  800c19:	ff 75 0c             	pushl  0xc(%ebp)
  800c1c:	ff 75 08             	pushl  0x8(%ebp)
  800c1f:	e8 a1 ff ff ff       	call   800bc5 <printnum>
  800c24:	83 c4 20             	add    $0x20,%esp
  800c27:	eb 1a                	jmp    800c43 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c29:	83 ec 08             	sub    $0x8,%esp
  800c2c:	ff 75 0c             	pushl  0xc(%ebp)
  800c2f:	ff 75 20             	pushl  0x20(%ebp)
  800c32:	8b 45 08             	mov    0x8(%ebp),%eax
  800c35:	ff d0                	call   *%eax
  800c37:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c3a:	ff 4d 1c             	decl   0x1c(%ebp)
  800c3d:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c41:	7f e6                	jg     800c29 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c43:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c46:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c4b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c4e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c51:	53                   	push   %ebx
  800c52:	51                   	push   %ecx
  800c53:	52                   	push   %edx
  800c54:	50                   	push   %eax
  800c55:	e8 ee 28 00 00       	call   803548 <__umoddi3>
  800c5a:	83 c4 10             	add    $0x10,%esp
  800c5d:	05 14 3e 80 00       	add    $0x803e14,%eax
  800c62:	8a 00                	mov    (%eax),%al
  800c64:	0f be c0             	movsbl %al,%eax
  800c67:	83 ec 08             	sub    $0x8,%esp
  800c6a:	ff 75 0c             	pushl  0xc(%ebp)
  800c6d:	50                   	push   %eax
  800c6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c71:	ff d0                	call   *%eax
  800c73:	83 c4 10             	add    $0x10,%esp
}
  800c76:	90                   	nop
  800c77:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c7a:	c9                   	leave  
  800c7b:	c3                   	ret    

00800c7c <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800c7c:	55                   	push   %ebp
  800c7d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800c7f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800c83:	7e 1c                	jle    800ca1 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800c85:	8b 45 08             	mov    0x8(%ebp),%eax
  800c88:	8b 00                	mov    (%eax),%eax
  800c8a:	8d 50 08             	lea    0x8(%eax),%edx
  800c8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c90:	89 10                	mov    %edx,(%eax)
  800c92:	8b 45 08             	mov    0x8(%ebp),%eax
  800c95:	8b 00                	mov    (%eax),%eax
  800c97:	83 e8 08             	sub    $0x8,%eax
  800c9a:	8b 50 04             	mov    0x4(%eax),%edx
  800c9d:	8b 00                	mov    (%eax),%eax
  800c9f:	eb 40                	jmp    800ce1 <getuint+0x65>
	else if (lflag)
  800ca1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ca5:	74 1e                	je     800cc5 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800ca7:	8b 45 08             	mov    0x8(%ebp),%eax
  800caa:	8b 00                	mov    (%eax),%eax
  800cac:	8d 50 04             	lea    0x4(%eax),%edx
  800caf:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb2:	89 10                	mov    %edx,(%eax)
  800cb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb7:	8b 00                	mov    (%eax),%eax
  800cb9:	83 e8 04             	sub    $0x4,%eax
  800cbc:	8b 00                	mov    (%eax),%eax
  800cbe:	ba 00 00 00 00       	mov    $0x0,%edx
  800cc3:	eb 1c                	jmp    800ce1 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800cc5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc8:	8b 00                	mov    (%eax),%eax
  800cca:	8d 50 04             	lea    0x4(%eax),%edx
  800ccd:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd0:	89 10                	mov    %edx,(%eax)
  800cd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd5:	8b 00                	mov    (%eax),%eax
  800cd7:	83 e8 04             	sub    $0x4,%eax
  800cda:	8b 00                	mov    (%eax),%eax
  800cdc:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800ce1:	5d                   	pop    %ebp
  800ce2:	c3                   	ret    

00800ce3 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800ce3:	55                   	push   %ebp
  800ce4:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800ce6:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800cea:	7e 1c                	jle    800d08 <getint+0x25>
		return va_arg(*ap, long long);
  800cec:	8b 45 08             	mov    0x8(%ebp),%eax
  800cef:	8b 00                	mov    (%eax),%eax
  800cf1:	8d 50 08             	lea    0x8(%eax),%edx
  800cf4:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf7:	89 10                	mov    %edx,(%eax)
  800cf9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfc:	8b 00                	mov    (%eax),%eax
  800cfe:	83 e8 08             	sub    $0x8,%eax
  800d01:	8b 50 04             	mov    0x4(%eax),%edx
  800d04:	8b 00                	mov    (%eax),%eax
  800d06:	eb 38                	jmp    800d40 <getint+0x5d>
	else if (lflag)
  800d08:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d0c:	74 1a                	je     800d28 <getint+0x45>
		return va_arg(*ap, long);
  800d0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d11:	8b 00                	mov    (%eax),%eax
  800d13:	8d 50 04             	lea    0x4(%eax),%edx
  800d16:	8b 45 08             	mov    0x8(%ebp),%eax
  800d19:	89 10                	mov    %edx,(%eax)
  800d1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1e:	8b 00                	mov    (%eax),%eax
  800d20:	83 e8 04             	sub    $0x4,%eax
  800d23:	8b 00                	mov    (%eax),%eax
  800d25:	99                   	cltd   
  800d26:	eb 18                	jmp    800d40 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d28:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2b:	8b 00                	mov    (%eax),%eax
  800d2d:	8d 50 04             	lea    0x4(%eax),%edx
  800d30:	8b 45 08             	mov    0x8(%ebp),%eax
  800d33:	89 10                	mov    %edx,(%eax)
  800d35:	8b 45 08             	mov    0x8(%ebp),%eax
  800d38:	8b 00                	mov    (%eax),%eax
  800d3a:	83 e8 04             	sub    $0x4,%eax
  800d3d:	8b 00                	mov    (%eax),%eax
  800d3f:	99                   	cltd   
}
  800d40:	5d                   	pop    %ebp
  800d41:	c3                   	ret    

00800d42 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d42:	55                   	push   %ebp
  800d43:	89 e5                	mov    %esp,%ebp
  800d45:	56                   	push   %esi
  800d46:	53                   	push   %ebx
  800d47:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d4a:	eb 17                	jmp    800d63 <vprintfmt+0x21>
			if (ch == '\0')
  800d4c:	85 db                	test   %ebx,%ebx
  800d4e:	0f 84 c1 03 00 00    	je     801115 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d54:	83 ec 08             	sub    $0x8,%esp
  800d57:	ff 75 0c             	pushl  0xc(%ebp)
  800d5a:	53                   	push   %ebx
  800d5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5e:	ff d0                	call   *%eax
  800d60:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d63:	8b 45 10             	mov    0x10(%ebp),%eax
  800d66:	8d 50 01             	lea    0x1(%eax),%edx
  800d69:	89 55 10             	mov    %edx,0x10(%ebp)
  800d6c:	8a 00                	mov    (%eax),%al
  800d6e:	0f b6 d8             	movzbl %al,%ebx
  800d71:	83 fb 25             	cmp    $0x25,%ebx
  800d74:	75 d6                	jne    800d4c <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800d76:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800d7a:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800d81:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800d88:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800d8f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800d96:	8b 45 10             	mov    0x10(%ebp),%eax
  800d99:	8d 50 01             	lea    0x1(%eax),%edx
  800d9c:	89 55 10             	mov    %edx,0x10(%ebp)
  800d9f:	8a 00                	mov    (%eax),%al
  800da1:	0f b6 d8             	movzbl %al,%ebx
  800da4:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800da7:	83 f8 5b             	cmp    $0x5b,%eax
  800daa:	0f 87 3d 03 00 00    	ja     8010ed <vprintfmt+0x3ab>
  800db0:	8b 04 85 38 3e 80 00 	mov    0x803e38(,%eax,4),%eax
  800db7:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800db9:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800dbd:	eb d7                	jmp    800d96 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800dbf:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800dc3:	eb d1                	jmp    800d96 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800dc5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800dcc:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800dcf:	89 d0                	mov    %edx,%eax
  800dd1:	c1 e0 02             	shl    $0x2,%eax
  800dd4:	01 d0                	add    %edx,%eax
  800dd6:	01 c0                	add    %eax,%eax
  800dd8:	01 d8                	add    %ebx,%eax
  800dda:	83 e8 30             	sub    $0x30,%eax
  800ddd:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800de0:	8b 45 10             	mov    0x10(%ebp),%eax
  800de3:	8a 00                	mov    (%eax),%al
  800de5:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800de8:	83 fb 2f             	cmp    $0x2f,%ebx
  800deb:	7e 3e                	jle    800e2b <vprintfmt+0xe9>
  800ded:	83 fb 39             	cmp    $0x39,%ebx
  800df0:	7f 39                	jg     800e2b <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800df2:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800df5:	eb d5                	jmp    800dcc <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800df7:	8b 45 14             	mov    0x14(%ebp),%eax
  800dfa:	83 c0 04             	add    $0x4,%eax
  800dfd:	89 45 14             	mov    %eax,0x14(%ebp)
  800e00:	8b 45 14             	mov    0x14(%ebp),%eax
  800e03:	83 e8 04             	sub    $0x4,%eax
  800e06:	8b 00                	mov    (%eax),%eax
  800e08:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800e0b:	eb 1f                	jmp    800e2c <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800e0d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e11:	79 83                	jns    800d96 <vprintfmt+0x54>
				width = 0;
  800e13:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800e1a:	e9 77 ff ff ff       	jmp    800d96 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e1f:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e26:	e9 6b ff ff ff       	jmp    800d96 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e2b:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e2c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e30:	0f 89 60 ff ff ff    	jns    800d96 <vprintfmt+0x54>
				width = precision, precision = -1;
  800e36:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e39:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e3c:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e43:	e9 4e ff ff ff       	jmp    800d96 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e48:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e4b:	e9 46 ff ff ff       	jmp    800d96 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e50:	8b 45 14             	mov    0x14(%ebp),%eax
  800e53:	83 c0 04             	add    $0x4,%eax
  800e56:	89 45 14             	mov    %eax,0x14(%ebp)
  800e59:	8b 45 14             	mov    0x14(%ebp),%eax
  800e5c:	83 e8 04             	sub    $0x4,%eax
  800e5f:	8b 00                	mov    (%eax),%eax
  800e61:	83 ec 08             	sub    $0x8,%esp
  800e64:	ff 75 0c             	pushl  0xc(%ebp)
  800e67:	50                   	push   %eax
  800e68:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6b:	ff d0                	call   *%eax
  800e6d:	83 c4 10             	add    $0x10,%esp
			break;
  800e70:	e9 9b 02 00 00       	jmp    801110 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800e75:	8b 45 14             	mov    0x14(%ebp),%eax
  800e78:	83 c0 04             	add    $0x4,%eax
  800e7b:	89 45 14             	mov    %eax,0x14(%ebp)
  800e7e:	8b 45 14             	mov    0x14(%ebp),%eax
  800e81:	83 e8 04             	sub    $0x4,%eax
  800e84:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800e86:	85 db                	test   %ebx,%ebx
  800e88:	79 02                	jns    800e8c <vprintfmt+0x14a>
				err = -err;
  800e8a:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800e8c:	83 fb 64             	cmp    $0x64,%ebx
  800e8f:	7f 0b                	jg     800e9c <vprintfmt+0x15a>
  800e91:	8b 34 9d 80 3c 80 00 	mov    0x803c80(,%ebx,4),%esi
  800e98:	85 f6                	test   %esi,%esi
  800e9a:	75 19                	jne    800eb5 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800e9c:	53                   	push   %ebx
  800e9d:	68 25 3e 80 00       	push   $0x803e25
  800ea2:	ff 75 0c             	pushl  0xc(%ebp)
  800ea5:	ff 75 08             	pushl  0x8(%ebp)
  800ea8:	e8 70 02 00 00       	call   80111d <printfmt>
  800ead:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800eb0:	e9 5b 02 00 00       	jmp    801110 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800eb5:	56                   	push   %esi
  800eb6:	68 2e 3e 80 00       	push   $0x803e2e
  800ebb:	ff 75 0c             	pushl  0xc(%ebp)
  800ebe:	ff 75 08             	pushl  0x8(%ebp)
  800ec1:	e8 57 02 00 00       	call   80111d <printfmt>
  800ec6:	83 c4 10             	add    $0x10,%esp
			break;
  800ec9:	e9 42 02 00 00       	jmp    801110 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800ece:	8b 45 14             	mov    0x14(%ebp),%eax
  800ed1:	83 c0 04             	add    $0x4,%eax
  800ed4:	89 45 14             	mov    %eax,0x14(%ebp)
  800ed7:	8b 45 14             	mov    0x14(%ebp),%eax
  800eda:	83 e8 04             	sub    $0x4,%eax
  800edd:	8b 30                	mov    (%eax),%esi
  800edf:	85 f6                	test   %esi,%esi
  800ee1:	75 05                	jne    800ee8 <vprintfmt+0x1a6>
				p = "(null)";
  800ee3:	be 31 3e 80 00       	mov    $0x803e31,%esi
			if (width > 0 && padc != '-')
  800ee8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800eec:	7e 6d                	jle    800f5b <vprintfmt+0x219>
  800eee:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800ef2:	74 67                	je     800f5b <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800ef4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ef7:	83 ec 08             	sub    $0x8,%esp
  800efa:	50                   	push   %eax
  800efb:	56                   	push   %esi
  800efc:	e8 1e 03 00 00       	call   80121f <strnlen>
  800f01:	83 c4 10             	add    $0x10,%esp
  800f04:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800f07:	eb 16                	jmp    800f1f <vprintfmt+0x1dd>
					putch(padc, putdat);
  800f09:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800f0d:	83 ec 08             	sub    $0x8,%esp
  800f10:	ff 75 0c             	pushl  0xc(%ebp)
  800f13:	50                   	push   %eax
  800f14:	8b 45 08             	mov    0x8(%ebp),%eax
  800f17:	ff d0                	call   *%eax
  800f19:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f1c:	ff 4d e4             	decl   -0x1c(%ebp)
  800f1f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f23:	7f e4                	jg     800f09 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f25:	eb 34                	jmp    800f5b <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f27:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f2b:	74 1c                	je     800f49 <vprintfmt+0x207>
  800f2d:	83 fb 1f             	cmp    $0x1f,%ebx
  800f30:	7e 05                	jle    800f37 <vprintfmt+0x1f5>
  800f32:	83 fb 7e             	cmp    $0x7e,%ebx
  800f35:	7e 12                	jle    800f49 <vprintfmt+0x207>
					putch('?', putdat);
  800f37:	83 ec 08             	sub    $0x8,%esp
  800f3a:	ff 75 0c             	pushl  0xc(%ebp)
  800f3d:	6a 3f                	push   $0x3f
  800f3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f42:	ff d0                	call   *%eax
  800f44:	83 c4 10             	add    $0x10,%esp
  800f47:	eb 0f                	jmp    800f58 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f49:	83 ec 08             	sub    $0x8,%esp
  800f4c:	ff 75 0c             	pushl  0xc(%ebp)
  800f4f:	53                   	push   %ebx
  800f50:	8b 45 08             	mov    0x8(%ebp),%eax
  800f53:	ff d0                	call   *%eax
  800f55:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f58:	ff 4d e4             	decl   -0x1c(%ebp)
  800f5b:	89 f0                	mov    %esi,%eax
  800f5d:	8d 70 01             	lea    0x1(%eax),%esi
  800f60:	8a 00                	mov    (%eax),%al
  800f62:	0f be d8             	movsbl %al,%ebx
  800f65:	85 db                	test   %ebx,%ebx
  800f67:	74 24                	je     800f8d <vprintfmt+0x24b>
  800f69:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f6d:	78 b8                	js     800f27 <vprintfmt+0x1e5>
  800f6f:	ff 4d e0             	decl   -0x20(%ebp)
  800f72:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f76:	79 af                	jns    800f27 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f78:	eb 13                	jmp    800f8d <vprintfmt+0x24b>
				putch(' ', putdat);
  800f7a:	83 ec 08             	sub    $0x8,%esp
  800f7d:	ff 75 0c             	pushl  0xc(%ebp)
  800f80:	6a 20                	push   $0x20
  800f82:	8b 45 08             	mov    0x8(%ebp),%eax
  800f85:	ff d0                	call   *%eax
  800f87:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f8a:	ff 4d e4             	decl   -0x1c(%ebp)
  800f8d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f91:	7f e7                	jg     800f7a <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800f93:	e9 78 01 00 00       	jmp    801110 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800f98:	83 ec 08             	sub    $0x8,%esp
  800f9b:	ff 75 e8             	pushl  -0x18(%ebp)
  800f9e:	8d 45 14             	lea    0x14(%ebp),%eax
  800fa1:	50                   	push   %eax
  800fa2:	e8 3c fd ff ff       	call   800ce3 <getint>
  800fa7:	83 c4 10             	add    $0x10,%esp
  800faa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fad:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800fb0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fb3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fb6:	85 d2                	test   %edx,%edx
  800fb8:	79 23                	jns    800fdd <vprintfmt+0x29b>
				putch('-', putdat);
  800fba:	83 ec 08             	sub    $0x8,%esp
  800fbd:	ff 75 0c             	pushl  0xc(%ebp)
  800fc0:	6a 2d                	push   $0x2d
  800fc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc5:	ff d0                	call   *%eax
  800fc7:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800fca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fcd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fd0:	f7 d8                	neg    %eax
  800fd2:	83 d2 00             	adc    $0x0,%edx
  800fd5:	f7 da                	neg    %edx
  800fd7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fda:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800fdd:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800fe4:	e9 bc 00 00 00       	jmp    8010a5 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800fe9:	83 ec 08             	sub    $0x8,%esp
  800fec:	ff 75 e8             	pushl  -0x18(%ebp)
  800fef:	8d 45 14             	lea    0x14(%ebp),%eax
  800ff2:	50                   	push   %eax
  800ff3:	e8 84 fc ff ff       	call   800c7c <getuint>
  800ff8:	83 c4 10             	add    $0x10,%esp
  800ffb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ffe:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801001:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801008:	e9 98 00 00 00       	jmp    8010a5 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80100d:	83 ec 08             	sub    $0x8,%esp
  801010:	ff 75 0c             	pushl  0xc(%ebp)
  801013:	6a 58                	push   $0x58
  801015:	8b 45 08             	mov    0x8(%ebp),%eax
  801018:	ff d0                	call   *%eax
  80101a:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80101d:	83 ec 08             	sub    $0x8,%esp
  801020:	ff 75 0c             	pushl  0xc(%ebp)
  801023:	6a 58                	push   $0x58
  801025:	8b 45 08             	mov    0x8(%ebp),%eax
  801028:	ff d0                	call   *%eax
  80102a:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80102d:	83 ec 08             	sub    $0x8,%esp
  801030:	ff 75 0c             	pushl  0xc(%ebp)
  801033:	6a 58                	push   $0x58
  801035:	8b 45 08             	mov    0x8(%ebp),%eax
  801038:	ff d0                	call   *%eax
  80103a:	83 c4 10             	add    $0x10,%esp
			break;
  80103d:	e9 ce 00 00 00       	jmp    801110 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801042:	83 ec 08             	sub    $0x8,%esp
  801045:	ff 75 0c             	pushl  0xc(%ebp)
  801048:	6a 30                	push   $0x30
  80104a:	8b 45 08             	mov    0x8(%ebp),%eax
  80104d:	ff d0                	call   *%eax
  80104f:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801052:	83 ec 08             	sub    $0x8,%esp
  801055:	ff 75 0c             	pushl  0xc(%ebp)
  801058:	6a 78                	push   $0x78
  80105a:	8b 45 08             	mov    0x8(%ebp),%eax
  80105d:	ff d0                	call   *%eax
  80105f:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801062:	8b 45 14             	mov    0x14(%ebp),%eax
  801065:	83 c0 04             	add    $0x4,%eax
  801068:	89 45 14             	mov    %eax,0x14(%ebp)
  80106b:	8b 45 14             	mov    0x14(%ebp),%eax
  80106e:	83 e8 04             	sub    $0x4,%eax
  801071:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801073:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801076:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80107d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801084:	eb 1f                	jmp    8010a5 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801086:	83 ec 08             	sub    $0x8,%esp
  801089:	ff 75 e8             	pushl  -0x18(%ebp)
  80108c:	8d 45 14             	lea    0x14(%ebp),%eax
  80108f:	50                   	push   %eax
  801090:	e8 e7 fb ff ff       	call   800c7c <getuint>
  801095:	83 c4 10             	add    $0x10,%esp
  801098:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80109b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80109e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8010a5:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8010a9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8010ac:	83 ec 04             	sub    $0x4,%esp
  8010af:	52                   	push   %edx
  8010b0:	ff 75 e4             	pushl  -0x1c(%ebp)
  8010b3:	50                   	push   %eax
  8010b4:	ff 75 f4             	pushl  -0xc(%ebp)
  8010b7:	ff 75 f0             	pushl  -0x10(%ebp)
  8010ba:	ff 75 0c             	pushl  0xc(%ebp)
  8010bd:	ff 75 08             	pushl  0x8(%ebp)
  8010c0:	e8 00 fb ff ff       	call   800bc5 <printnum>
  8010c5:	83 c4 20             	add    $0x20,%esp
			break;
  8010c8:	eb 46                	jmp    801110 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8010ca:	83 ec 08             	sub    $0x8,%esp
  8010cd:	ff 75 0c             	pushl  0xc(%ebp)
  8010d0:	53                   	push   %ebx
  8010d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d4:	ff d0                	call   *%eax
  8010d6:	83 c4 10             	add    $0x10,%esp
			break;
  8010d9:	eb 35                	jmp    801110 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8010db:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
			break;
  8010e2:	eb 2c                	jmp    801110 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8010e4:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
			break;
  8010eb:	eb 23                	jmp    801110 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8010ed:	83 ec 08             	sub    $0x8,%esp
  8010f0:	ff 75 0c             	pushl  0xc(%ebp)
  8010f3:	6a 25                	push   $0x25
  8010f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f8:	ff d0                	call   *%eax
  8010fa:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8010fd:	ff 4d 10             	decl   0x10(%ebp)
  801100:	eb 03                	jmp    801105 <vprintfmt+0x3c3>
  801102:	ff 4d 10             	decl   0x10(%ebp)
  801105:	8b 45 10             	mov    0x10(%ebp),%eax
  801108:	48                   	dec    %eax
  801109:	8a 00                	mov    (%eax),%al
  80110b:	3c 25                	cmp    $0x25,%al
  80110d:	75 f3                	jne    801102 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80110f:	90                   	nop
		}
	}
  801110:	e9 35 fc ff ff       	jmp    800d4a <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801115:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801116:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801119:	5b                   	pop    %ebx
  80111a:	5e                   	pop    %esi
  80111b:	5d                   	pop    %ebp
  80111c:	c3                   	ret    

0080111d <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80111d:	55                   	push   %ebp
  80111e:	89 e5                	mov    %esp,%ebp
  801120:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801123:	8d 45 10             	lea    0x10(%ebp),%eax
  801126:	83 c0 04             	add    $0x4,%eax
  801129:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80112c:	8b 45 10             	mov    0x10(%ebp),%eax
  80112f:	ff 75 f4             	pushl  -0xc(%ebp)
  801132:	50                   	push   %eax
  801133:	ff 75 0c             	pushl  0xc(%ebp)
  801136:	ff 75 08             	pushl  0x8(%ebp)
  801139:	e8 04 fc ff ff       	call   800d42 <vprintfmt>
  80113e:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801141:	90                   	nop
  801142:	c9                   	leave  
  801143:	c3                   	ret    

00801144 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801144:	55                   	push   %ebp
  801145:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801147:	8b 45 0c             	mov    0xc(%ebp),%eax
  80114a:	8b 40 08             	mov    0x8(%eax),%eax
  80114d:	8d 50 01             	lea    0x1(%eax),%edx
  801150:	8b 45 0c             	mov    0xc(%ebp),%eax
  801153:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801156:	8b 45 0c             	mov    0xc(%ebp),%eax
  801159:	8b 10                	mov    (%eax),%edx
  80115b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80115e:	8b 40 04             	mov    0x4(%eax),%eax
  801161:	39 c2                	cmp    %eax,%edx
  801163:	73 12                	jae    801177 <sprintputch+0x33>
		*b->buf++ = ch;
  801165:	8b 45 0c             	mov    0xc(%ebp),%eax
  801168:	8b 00                	mov    (%eax),%eax
  80116a:	8d 48 01             	lea    0x1(%eax),%ecx
  80116d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801170:	89 0a                	mov    %ecx,(%edx)
  801172:	8b 55 08             	mov    0x8(%ebp),%edx
  801175:	88 10                	mov    %dl,(%eax)
}
  801177:	90                   	nop
  801178:	5d                   	pop    %ebp
  801179:	c3                   	ret    

0080117a <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80117a:	55                   	push   %ebp
  80117b:	89 e5                	mov    %esp,%ebp
  80117d:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801180:	8b 45 08             	mov    0x8(%ebp),%eax
  801183:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801186:	8b 45 0c             	mov    0xc(%ebp),%eax
  801189:	8d 50 ff             	lea    -0x1(%eax),%edx
  80118c:	8b 45 08             	mov    0x8(%ebp),%eax
  80118f:	01 d0                	add    %edx,%eax
  801191:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801194:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80119b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80119f:	74 06                	je     8011a7 <vsnprintf+0x2d>
  8011a1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011a5:	7f 07                	jg     8011ae <vsnprintf+0x34>
		return -E_INVAL;
  8011a7:	b8 03 00 00 00       	mov    $0x3,%eax
  8011ac:	eb 20                	jmp    8011ce <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8011ae:	ff 75 14             	pushl  0x14(%ebp)
  8011b1:	ff 75 10             	pushl  0x10(%ebp)
  8011b4:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8011b7:	50                   	push   %eax
  8011b8:	68 44 11 80 00       	push   $0x801144
  8011bd:	e8 80 fb ff ff       	call   800d42 <vprintfmt>
  8011c2:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8011c5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011c8:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8011cb:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8011ce:	c9                   	leave  
  8011cf:	c3                   	ret    

008011d0 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8011d0:	55                   	push   %ebp
  8011d1:	89 e5                	mov    %esp,%ebp
  8011d3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8011d6:	8d 45 10             	lea    0x10(%ebp),%eax
  8011d9:	83 c0 04             	add    $0x4,%eax
  8011dc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8011df:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e2:	ff 75 f4             	pushl  -0xc(%ebp)
  8011e5:	50                   	push   %eax
  8011e6:	ff 75 0c             	pushl  0xc(%ebp)
  8011e9:	ff 75 08             	pushl  0x8(%ebp)
  8011ec:	e8 89 ff ff ff       	call   80117a <vsnprintf>
  8011f1:	83 c4 10             	add    $0x10,%esp
  8011f4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8011f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8011fa:	c9                   	leave  
  8011fb:	c3                   	ret    

008011fc <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8011fc:	55                   	push   %ebp
  8011fd:	89 e5                	mov    %esp,%ebp
  8011ff:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801202:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801209:	eb 06                	jmp    801211 <strlen+0x15>
		n++;
  80120b:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80120e:	ff 45 08             	incl   0x8(%ebp)
  801211:	8b 45 08             	mov    0x8(%ebp),%eax
  801214:	8a 00                	mov    (%eax),%al
  801216:	84 c0                	test   %al,%al
  801218:	75 f1                	jne    80120b <strlen+0xf>
		n++;
	return n;
  80121a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80121d:	c9                   	leave  
  80121e:	c3                   	ret    

0080121f <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80121f:	55                   	push   %ebp
  801220:	89 e5                	mov    %esp,%ebp
  801222:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801225:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80122c:	eb 09                	jmp    801237 <strnlen+0x18>
		n++;
  80122e:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801231:	ff 45 08             	incl   0x8(%ebp)
  801234:	ff 4d 0c             	decl   0xc(%ebp)
  801237:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80123b:	74 09                	je     801246 <strnlen+0x27>
  80123d:	8b 45 08             	mov    0x8(%ebp),%eax
  801240:	8a 00                	mov    (%eax),%al
  801242:	84 c0                	test   %al,%al
  801244:	75 e8                	jne    80122e <strnlen+0xf>
		n++;
	return n;
  801246:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801249:	c9                   	leave  
  80124a:	c3                   	ret    

0080124b <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80124b:	55                   	push   %ebp
  80124c:	89 e5                	mov    %esp,%ebp
  80124e:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801251:	8b 45 08             	mov    0x8(%ebp),%eax
  801254:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801257:	90                   	nop
  801258:	8b 45 08             	mov    0x8(%ebp),%eax
  80125b:	8d 50 01             	lea    0x1(%eax),%edx
  80125e:	89 55 08             	mov    %edx,0x8(%ebp)
  801261:	8b 55 0c             	mov    0xc(%ebp),%edx
  801264:	8d 4a 01             	lea    0x1(%edx),%ecx
  801267:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80126a:	8a 12                	mov    (%edx),%dl
  80126c:	88 10                	mov    %dl,(%eax)
  80126e:	8a 00                	mov    (%eax),%al
  801270:	84 c0                	test   %al,%al
  801272:	75 e4                	jne    801258 <strcpy+0xd>
		/* do nothing */;
	return ret;
  801274:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801277:	c9                   	leave  
  801278:	c3                   	ret    

00801279 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  801279:	55                   	push   %ebp
  80127a:	89 e5                	mov    %esp,%ebp
  80127c:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80127f:	8b 45 08             	mov    0x8(%ebp),%eax
  801282:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801285:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80128c:	eb 1f                	jmp    8012ad <strncpy+0x34>
		*dst++ = *src;
  80128e:	8b 45 08             	mov    0x8(%ebp),%eax
  801291:	8d 50 01             	lea    0x1(%eax),%edx
  801294:	89 55 08             	mov    %edx,0x8(%ebp)
  801297:	8b 55 0c             	mov    0xc(%ebp),%edx
  80129a:	8a 12                	mov    (%edx),%dl
  80129c:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80129e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a1:	8a 00                	mov    (%eax),%al
  8012a3:	84 c0                	test   %al,%al
  8012a5:	74 03                	je     8012aa <strncpy+0x31>
			src++;
  8012a7:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8012aa:	ff 45 fc             	incl   -0x4(%ebp)
  8012ad:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012b0:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012b3:	72 d9                	jb     80128e <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8012b5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012b8:	c9                   	leave  
  8012b9:	c3                   	ret    

008012ba <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8012ba:	55                   	push   %ebp
  8012bb:	89 e5                	mov    %esp,%ebp
  8012bd:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8012c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8012c6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012ca:	74 30                	je     8012fc <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8012cc:	eb 16                	jmp    8012e4 <strlcpy+0x2a>
			*dst++ = *src++;
  8012ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d1:	8d 50 01             	lea    0x1(%eax),%edx
  8012d4:	89 55 08             	mov    %edx,0x8(%ebp)
  8012d7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012da:	8d 4a 01             	lea    0x1(%edx),%ecx
  8012dd:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8012e0:	8a 12                	mov    (%edx),%dl
  8012e2:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8012e4:	ff 4d 10             	decl   0x10(%ebp)
  8012e7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012eb:	74 09                	je     8012f6 <strlcpy+0x3c>
  8012ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f0:	8a 00                	mov    (%eax),%al
  8012f2:	84 c0                	test   %al,%al
  8012f4:	75 d8                	jne    8012ce <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8012f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f9:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8012fc:	8b 55 08             	mov    0x8(%ebp),%edx
  8012ff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801302:	29 c2                	sub    %eax,%edx
  801304:	89 d0                	mov    %edx,%eax
}
  801306:	c9                   	leave  
  801307:	c3                   	ret    

00801308 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801308:	55                   	push   %ebp
  801309:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80130b:	eb 06                	jmp    801313 <strcmp+0xb>
		p++, q++;
  80130d:	ff 45 08             	incl   0x8(%ebp)
  801310:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801313:	8b 45 08             	mov    0x8(%ebp),%eax
  801316:	8a 00                	mov    (%eax),%al
  801318:	84 c0                	test   %al,%al
  80131a:	74 0e                	je     80132a <strcmp+0x22>
  80131c:	8b 45 08             	mov    0x8(%ebp),%eax
  80131f:	8a 10                	mov    (%eax),%dl
  801321:	8b 45 0c             	mov    0xc(%ebp),%eax
  801324:	8a 00                	mov    (%eax),%al
  801326:	38 c2                	cmp    %al,%dl
  801328:	74 e3                	je     80130d <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80132a:	8b 45 08             	mov    0x8(%ebp),%eax
  80132d:	8a 00                	mov    (%eax),%al
  80132f:	0f b6 d0             	movzbl %al,%edx
  801332:	8b 45 0c             	mov    0xc(%ebp),%eax
  801335:	8a 00                	mov    (%eax),%al
  801337:	0f b6 c0             	movzbl %al,%eax
  80133a:	29 c2                	sub    %eax,%edx
  80133c:	89 d0                	mov    %edx,%eax
}
  80133e:	5d                   	pop    %ebp
  80133f:	c3                   	ret    

00801340 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801340:	55                   	push   %ebp
  801341:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801343:	eb 09                	jmp    80134e <strncmp+0xe>
		n--, p++, q++;
  801345:	ff 4d 10             	decl   0x10(%ebp)
  801348:	ff 45 08             	incl   0x8(%ebp)
  80134b:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80134e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801352:	74 17                	je     80136b <strncmp+0x2b>
  801354:	8b 45 08             	mov    0x8(%ebp),%eax
  801357:	8a 00                	mov    (%eax),%al
  801359:	84 c0                	test   %al,%al
  80135b:	74 0e                	je     80136b <strncmp+0x2b>
  80135d:	8b 45 08             	mov    0x8(%ebp),%eax
  801360:	8a 10                	mov    (%eax),%dl
  801362:	8b 45 0c             	mov    0xc(%ebp),%eax
  801365:	8a 00                	mov    (%eax),%al
  801367:	38 c2                	cmp    %al,%dl
  801369:	74 da                	je     801345 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80136b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80136f:	75 07                	jne    801378 <strncmp+0x38>
		return 0;
  801371:	b8 00 00 00 00       	mov    $0x0,%eax
  801376:	eb 14                	jmp    80138c <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801378:	8b 45 08             	mov    0x8(%ebp),%eax
  80137b:	8a 00                	mov    (%eax),%al
  80137d:	0f b6 d0             	movzbl %al,%edx
  801380:	8b 45 0c             	mov    0xc(%ebp),%eax
  801383:	8a 00                	mov    (%eax),%al
  801385:	0f b6 c0             	movzbl %al,%eax
  801388:	29 c2                	sub    %eax,%edx
  80138a:	89 d0                	mov    %edx,%eax
}
  80138c:	5d                   	pop    %ebp
  80138d:	c3                   	ret    

0080138e <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80138e:	55                   	push   %ebp
  80138f:	89 e5                	mov    %esp,%ebp
  801391:	83 ec 04             	sub    $0x4,%esp
  801394:	8b 45 0c             	mov    0xc(%ebp),%eax
  801397:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80139a:	eb 12                	jmp    8013ae <strchr+0x20>
		if (*s == c)
  80139c:	8b 45 08             	mov    0x8(%ebp),%eax
  80139f:	8a 00                	mov    (%eax),%al
  8013a1:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8013a4:	75 05                	jne    8013ab <strchr+0x1d>
			return (char *) s;
  8013a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a9:	eb 11                	jmp    8013bc <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8013ab:	ff 45 08             	incl   0x8(%ebp)
  8013ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b1:	8a 00                	mov    (%eax),%al
  8013b3:	84 c0                	test   %al,%al
  8013b5:	75 e5                	jne    80139c <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8013b7:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8013bc:	c9                   	leave  
  8013bd:	c3                   	ret    

008013be <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8013be:	55                   	push   %ebp
  8013bf:	89 e5                	mov    %esp,%ebp
  8013c1:	83 ec 04             	sub    $0x4,%esp
  8013c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c7:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8013ca:	eb 0d                	jmp    8013d9 <strfind+0x1b>
		if (*s == c)
  8013cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cf:	8a 00                	mov    (%eax),%al
  8013d1:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8013d4:	74 0e                	je     8013e4 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8013d6:	ff 45 08             	incl   0x8(%ebp)
  8013d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013dc:	8a 00                	mov    (%eax),%al
  8013de:	84 c0                	test   %al,%al
  8013e0:	75 ea                	jne    8013cc <strfind+0xe>
  8013e2:	eb 01                	jmp    8013e5 <strfind+0x27>
		if (*s == c)
			break;
  8013e4:	90                   	nop
	return (char *) s;
  8013e5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8013e8:	c9                   	leave  
  8013e9:	c3                   	ret    

008013ea <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8013ea:	55                   	push   %ebp
  8013eb:	89 e5                	mov    %esp,%ebp
  8013ed:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8013f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8013f6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8013fa:	76 63                	jbe    80145f <memset+0x75>
		uint64 data_block = c;
  8013fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ff:	99                   	cltd   
  801400:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801403:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801406:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801409:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80140c:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801410:	c1 e0 08             	shl    $0x8,%eax
  801413:	09 45 f0             	or     %eax,-0x10(%ebp)
  801416:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801419:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80141c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80141f:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801423:	c1 e0 10             	shl    $0x10,%eax
  801426:	09 45 f0             	or     %eax,-0x10(%ebp)
  801429:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80142c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80142f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801432:	89 c2                	mov    %eax,%edx
  801434:	b8 00 00 00 00       	mov    $0x0,%eax
  801439:	09 45 f0             	or     %eax,-0x10(%ebp)
  80143c:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80143f:	eb 18                	jmp    801459 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801441:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801444:	8d 41 08             	lea    0x8(%ecx),%eax
  801447:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80144a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80144d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801450:	89 01                	mov    %eax,(%ecx)
  801452:	89 51 04             	mov    %edx,0x4(%ecx)
  801455:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801459:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80145d:	77 e2                	ja     801441 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80145f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801463:	74 23                	je     801488 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801465:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801468:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80146b:	eb 0e                	jmp    80147b <memset+0x91>
			*p8++ = (uint8)c;
  80146d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801470:	8d 50 01             	lea    0x1(%eax),%edx
  801473:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801476:	8b 55 0c             	mov    0xc(%ebp),%edx
  801479:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80147b:	8b 45 10             	mov    0x10(%ebp),%eax
  80147e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801481:	89 55 10             	mov    %edx,0x10(%ebp)
  801484:	85 c0                	test   %eax,%eax
  801486:	75 e5                	jne    80146d <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801488:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80148b:	c9                   	leave  
  80148c:	c3                   	ret    

0080148d <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80148d:	55                   	push   %ebp
  80148e:	89 e5                	mov    %esp,%ebp
  801490:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801493:	8b 45 0c             	mov    0xc(%ebp),%eax
  801496:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801499:	8b 45 08             	mov    0x8(%ebp),%eax
  80149c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80149f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8014a3:	76 24                	jbe    8014c9 <memcpy+0x3c>
		while(n >= 8){
  8014a5:	eb 1c                	jmp    8014c3 <memcpy+0x36>
			*d64 = *s64;
  8014a7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014aa:	8b 50 04             	mov    0x4(%eax),%edx
  8014ad:	8b 00                	mov    (%eax),%eax
  8014af:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8014b2:	89 01                	mov    %eax,(%ecx)
  8014b4:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8014b7:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8014bb:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8014bf:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8014c3:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8014c7:	77 de                	ja     8014a7 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8014c9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014cd:	74 31                	je     801500 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8014cf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014d2:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8014d5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014d8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8014db:	eb 16                	jmp    8014f3 <memcpy+0x66>
			*d8++ = *s8++;
  8014dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8014e0:	8d 50 01             	lea    0x1(%eax),%edx
  8014e3:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8014e6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014e9:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014ec:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8014ef:	8a 12                	mov    (%edx),%dl
  8014f1:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8014f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8014f6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8014f9:	89 55 10             	mov    %edx,0x10(%ebp)
  8014fc:	85 c0                	test   %eax,%eax
  8014fe:	75 dd                	jne    8014dd <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801500:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801503:	c9                   	leave  
  801504:	c3                   	ret    

00801505 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801505:	55                   	push   %ebp
  801506:	89 e5                	mov    %esp,%ebp
  801508:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80150b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80150e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801511:	8b 45 08             	mov    0x8(%ebp),%eax
  801514:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801517:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80151a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80151d:	73 50                	jae    80156f <memmove+0x6a>
  80151f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801522:	8b 45 10             	mov    0x10(%ebp),%eax
  801525:	01 d0                	add    %edx,%eax
  801527:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80152a:	76 43                	jbe    80156f <memmove+0x6a>
		s += n;
  80152c:	8b 45 10             	mov    0x10(%ebp),%eax
  80152f:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801532:	8b 45 10             	mov    0x10(%ebp),%eax
  801535:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801538:	eb 10                	jmp    80154a <memmove+0x45>
			*--d = *--s;
  80153a:	ff 4d f8             	decl   -0x8(%ebp)
  80153d:	ff 4d fc             	decl   -0x4(%ebp)
  801540:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801543:	8a 10                	mov    (%eax),%dl
  801545:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801548:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80154a:	8b 45 10             	mov    0x10(%ebp),%eax
  80154d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801550:	89 55 10             	mov    %edx,0x10(%ebp)
  801553:	85 c0                	test   %eax,%eax
  801555:	75 e3                	jne    80153a <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801557:	eb 23                	jmp    80157c <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801559:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80155c:	8d 50 01             	lea    0x1(%eax),%edx
  80155f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801562:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801565:	8d 4a 01             	lea    0x1(%edx),%ecx
  801568:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80156b:	8a 12                	mov    (%edx),%dl
  80156d:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80156f:	8b 45 10             	mov    0x10(%ebp),%eax
  801572:	8d 50 ff             	lea    -0x1(%eax),%edx
  801575:	89 55 10             	mov    %edx,0x10(%ebp)
  801578:	85 c0                	test   %eax,%eax
  80157a:	75 dd                	jne    801559 <memmove+0x54>
			*d++ = *s++;

	return dst;
  80157c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80157f:	c9                   	leave  
  801580:	c3                   	ret    

00801581 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801581:	55                   	push   %ebp
  801582:	89 e5                	mov    %esp,%ebp
  801584:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801587:	8b 45 08             	mov    0x8(%ebp),%eax
  80158a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80158d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801590:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801593:	eb 2a                	jmp    8015bf <memcmp+0x3e>
		if (*s1 != *s2)
  801595:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801598:	8a 10                	mov    (%eax),%dl
  80159a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80159d:	8a 00                	mov    (%eax),%al
  80159f:	38 c2                	cmp    %al,%dl
  8015a1:	74 16                	je     8015b9 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8015a3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015a6:	8a 00                	mov    (%eax),%al
  8015a8:	0f b6 d0             	movzbl %al,%edx
  8015ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015ae:	8a 00                	mov    (%eax),%al
  8015b0:	0f b6 c0             	movzbl %al,%eax
  8015b3:	29 c2                	sub    %eax,%edx
  8015b5:	89 d0                	mov    %edx,%eax
  8015b7:	eb 18                	jmp    8015d1 <memcmp+0x50>
		s1++, s2++;
  8015b9:	ff 45 fc             	incl   -0x4(%ebp)
  8015bc:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8015bf:	8b 45 10             	mov    0x10(%ebp),%eax
  8015c2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015c5:	89 55 10             	mov    %edx,0x10(%ebp)
  8015c8:	85 c0                	test   %eax,%eax
  8015ca:	75 c9                	jne    801595 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8015cc:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015d1:	c9                   	leave  
  8015d2:	c3                   	ret    

008015d3 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8015d3:	55                   	push   %ebp
  8015d4:	89 e5                	mov    %esp,%ebp
  8015d6:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8015d9:	8b 55 08             	mov    0x8(%ebp),%edx
  8015dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8015df:	01 d0                	add    %edx,%eax
  8015e1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8015e4:	eb 15                	jmp    8015fb <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8015e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e9:	8a 00                	mov    (%eax),%al
  8015eb:	0f b6 d0             	movzbl %al,%edx
  8015ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015f1:	0f b6 c0             	movzbl %al,%eax
  8015f4:	39 c2                	cmp    %eax,%edx
  8015f6:	74 0d                	je     801605 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8015f8:	ff 45 08             	incl   0x8(%ebp)
  8015fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8015fe:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801601:	72 e3                	jb     8015e6 <memfind+0x13>
  801603:	eb 01                	jmp    801606 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801605:	90                   	nop
	return (void *) s;
  801606:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801609:	c9                   	leave  
  80160a:	c3                   	ret    

0080160b <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80160b:	55                   	push   %ebp
  80160c:	89 e5                	mov    %esp,%ebp
  80160e:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801611:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801618:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80161f:	eb 03                	jmp    801624 <strtol+0x19>
		s++;
  801621:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801624:	8b 45 08             	mov    0x8(%ebp),%eax
  801627:	8a 00                	mov    (%eax),%al
  801629:	3c 20                	cmp    $0x20,%al
  80162b:	74 f4                	je     801621 <strtol+0x16>
  80162d:	8b 45 08             	mov    0x8(%ebp),%eax
  801630:	8a 00                	mov    (%eax),%al
  801632:	3c 09                	cmp    $0x9,%al
  801634:	74 eb                	je     801621 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801636:	8b 45 08             	mov    0x8(%ebp),%eax
  801639:	8a 00                	mov    (%eax),%al
  80163b:	3c 2b                	cmp    $0x2b,%al
  80163d:	75 05                	jne    801644 <strtol+0x39>
		s++;
  80163f:	ff 45 08             	incl   0x8(%ebp)
  801642:	eb 13                	jmp    801657 <strtol+0x4c>
	else if (*s == '-')
  801644:	8b 45 08             	mov    0x8(%ebp),%eax
  801647:	8a 00                	mov    (%eax),%al
  801649:	3c 2d                	cmp    $0x2d,%al
  80164b:	75 0a                	jne    801657 <strtol+0x4c>
		s++, neg = 1;
  80164d:	ff 45 08             	incl   0x8(%ebp)
  801650:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801657:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80165b:	74 06                	je     801663 <strtol+0x58>
  80165d:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801661:	75 20                	jne    801683 <strtol+0x78>
  801663:	8b 45 08             	mov    0x8(%ebp),%eax
  801666:	8a 00                	mov    (%eax),%al
  801668:	3c 30                	cmp    $0x30,%al
  80166a:	75 17                	jne    801683 <strtol+0x78>
  80166c:	8b 45 08             	mov    0x8(%ebp),%eax
  80166f:	40                   	inc    %eax
  801670:	8a 00                	mov    (%eax),%al
  801672:	3c 78                	cmp    $0x78,%al
  801674:	75 0d                	jne    801683 <strtol+0x78>
		s += 2, base = 16;
  801676:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80167a:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801681:	eb 28                	jmp    8016ab <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801683:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801687:	75 15                	jne    80169e <strtol+0x93>
  801689:	8b 45 08             	mov    0x8(%ebp),%eax
  80168c:	8a 00                	mov    (%eax),%al
  80168e:	3c 30                	cmp    $0x30,%al
  801690:	75 0c                	jne    80169e <strtol+0x93>
		s++, base = 8;
  801692:	ff 45 08             	incl   0x8(%ebp)
  801695:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80169c:	eb 0d                	jmp    8016ab <strtol+0xa0>
	else if (base == 0)
  80169e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016a2:	75 07                	jne    8016ab <strtol+0xa0>
		base = 10;
  8016a4:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8016ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ae:	8a 00                	mov    (%eax),%al
  8016b0:	3c 2f                	cmp    $0x2f,%al
  8016b2:	7e 19                	jle    8016cd <strtol+0xc2>
  8016b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b7:	8a 00                	mov    (%eax),%al
  8016b9:	3c 39                	cmp    $0x39,%al
  8016bb:	7f 10                	jg     8016cd <strtol+0xc2>
			dig = *s - '0';
  8016bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c0:	8a 00                	mov    (%eax),%al
  8016c2:	0f be c0             	movsbl %al,%eax
  8016c5:	83 e8 30             	sub    $0x30,%eax
  8016c8:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016cb:	eb 42                	jmp    80170f <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8016cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d0:	8a 00                	mov    (%eax),%al
  8016d2:	3c 60                	cmp    $0x60,%al
  8016d4:	7e 19                	jle    8016ef <strtol+0xe4>
  8016d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d9:	8a 00                	mov    (%eax),%al
  8016db:	3c 7a                	cmp    $0x7a,%al
  8016dd:	7f 10                	jg     8016ef <strtol+0xe4>
			dig = *s - 'a' + 10;
  8016df:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e2:	8a 00                	mov    (%eax),%al
  8016e4:	0f be c0             	movsbl %al,%eax
  8016e7:	83 e8 57             	sub    $0x57,%eax
  8016ea:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016ed:	eb 20                	jmp    80170f <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8016ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f2:	8a 00                	mov    (%eax),%al
  8016f4:	3c 40                	cmp    $0x40,%al
  8016f6:	7e 39                	jle    801731 <strtol+0x126>
  8016f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fb:	8a 00                	mov    (%eax),%al
  8016fd:	3c 5a                	cmp    $0x5a,%al
  8016ff:	7f 30                	jg     801731 <strtol+0x126>
			dig = *s - 'A' + 10;
  801701:	8b 45 08             	mov    0x8(%ebp),%eax
  801704:	8a 00                	mov    (%eax),%al
  801706:	0f be c0             	movsbl %al,%eax
  801709:	83 e8 37             	sub    $0x37,%eax
  80170c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80170f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801712:	3b 45 10             	cmp    0x10(%ebp),%eax
  801715:	7d 19                	jge    801730 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801717:	ff 45 08             	incl   0x8(%ebp)
  80171a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80171d:	0f af 45 10          	imul   0x10(%ebp),%eax
  801721:	89 c2                	mov    %eax,%edx
  801723:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801726:	01 d0                	add    %edx,%eax
  801728:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80172b:	e9 7b ff ff ff       	jmp    8016ab <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801730:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801731:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801735:	74 08                	je     80173f <strtol+0x134>
		*endptr = (char *) s;
  801737:	8b 45 0c             	mov    0xc(%ebp),%eax
  80173a:	8b 55 08             	mov    0x8(%ebp),%edx
  80173d:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80173f:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801743:	74 07                	je     80174c <strtol+0x141>
  801745:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801748:	f7 d8                	neg    %eax
  80174a:	eb 03                	jmp    80174f <strtol+0x144>
  80174c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80174f:	c9                   	leave  
  801750:	c3                   	ret    

00801751 <ltostr>:

void
ltostr(long value, char *str)
{
  801751:	55                   	push   %ebp
  801752:	89 e5                	mov    %esp,%ebp
  801754:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801757:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80175e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801765:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801769:	79 13                	jns    80177e <ltostr+0x2d>
	{
		neg = 1;
  80176b:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801772:	8b 45 0c             	mov    0xc(%ebp),%eax
  801775:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801778:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80177b:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80177e:	8b 45 08             	mov    0x8(%ebp),%eax
  801781:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801786:	99                   	cltd   
  801787:	f7 f9                	idiv   %ecx
  801789:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80178c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80178f:	8d 50 01             	lea    0x1(%eax),%edx
  801792:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801795:	89 c2                	mov    %eax,%edx
  801797:	8b 45 0c             	mov    0xc(%ebp),%eax
  80179a:	01 d0                	add    %edx,%eax
  80179c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80179f:	83 c2 30             	add    $0x30,%edx
  8017a2:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8017a4:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8017a7:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8017ac:	f7 e9                	imul   %ecx
  8017ae:	c1 fa 02             	sar    $0x2,%edx
  8017b1:	89 c8                	mov    %ecx,%eax
  8017b3:	c1 f8 1f             	sar    $0x1f,%eax
  8017b6:	29 c2                	sub    %eax,%edx
  8017b8:	89 d0                	mov    %edx,%eax
  8017ba:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8017bd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017c1:	75 bb                	jne    80177e <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8017c3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8017ca:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017cd:	48                   	dec    %eax
  8017ce:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8017d1:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8017d5:	74 3d                	je     801814 <ltostr+0xc3>
		start = 1 ;
  8017d7:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8017de:	eb 34                	jmp    801814 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8017e0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017e6:	01 d0                	add    %edx,%eax
  8017e8:	8a 00                	mov    (%eax),%al
  8017ea:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8017ed:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017f3:	01 c2                	add    %eax,%edx
  8017f5:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8017f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017fb:	01 c8                	add    %ecx,%eax
  8017fd:	8a 00                	mov    (%eax),%al
  8017ff:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801801:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801804:	8b 45 0c             	mov    0xc(%ebp),%eax
  801807:	01 c2                	add    %eax,%edx
  801809:	8a 45 eb             	mov    -0x15(%ebp),%al
  80180c:	88 02                	mov    %al,(%edx)
		start++ ;
  80180e:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801811:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801814:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801817:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80181a:	7c c4                	jl     8017e0 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80181c:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80181f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801822:	01 d0                	add    %edx,%eax
  801824:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801827:	90                   	nop
  801828:	c9                   	leave  
  801829:	c3                   	ret    

0080182a <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80182a:	55                   	push   %ebp
  80182b:	89 e5                	mov    %esp,%ebp
  80182d:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801830:	ff 75 08             	pushl  0x8(%ebp)
  801833:	e8 c4 f9 ff ff       	call   8011fc <strlen>
  801838:	83 c4 04             	add    $0x4,%esp
  80183b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80183e:	ff 75 0c             	pushl  0xc(%ebp)
  801841:	e8 b6 f9 ff ff       	call   8011fc <strlen>
  801846:	83 c4 04             	add    $0x4,%esp
  801849:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80184c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801853:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80185a:	eb 17                	jmp    801873 <strcconcat+0x49>
		final[s] = str1[s] ;
  80185c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80185f:	8b 45 10             	mov    0x10(%ebp),%eax
  801862:	01 c2                	add    %eax,%edx
  801864:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801867:	8b 45 08             	mov    0x8(%ebp),%eax
  80186a:	01 c8                	add    %ecx,%eax
  80186c:	8a 00                	mov    (%eax),%al
  80186e:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801870:	ff 45 fc             	incl   -0x4(%ebp)
  801873:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801876:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801879:	7c e1                	jl     80185c <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80187b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801882:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801889:	eb 1f                	jmp    8018aa <strcconcat+0x80>
		final[s++] = str2[i] ;
  80188b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80188e:	8d 50 01             	lea    0x1(%eax),%edx
  801891:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801894:	89 c2                	mov    %eax,%edx
  801896:	8b 45 10             	mov    0x10(%ebp),%eax
  801899:	01 c2                	add    %eax,%edx
  80189b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80189e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018a1:	01 c8                	add    %ecx,%eax
  8018a3:	8a 00                	mov    (%eax),%al
  8018a5:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8018a7:	ff 45 f8             	incl   -0x8(%ebp)
  8018aa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018ad:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8018b0:	7c d9                	jl     80188b <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8018b2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8018b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8018b8:	01 d0                	add    %edx,%eax
  8018ba:	c6 00 00             	movb   $0x0,(%eax)
}
  8018bd:	90                   	nop
  8018be:	c9                   	leave  
  8018bf:	c3                   	ret    

008018c0 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8018c0:	55                   	push   %ebp
  8018c1:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8018c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8018c6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8018cc:	8b 45 14             	mov    0x14(%ebp),%eax
  8018cf:	8b 00                	mov    (%eax),%eax
  8018d1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8018db:	01 d0                	add    %edx,%eax
  8018dd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8018e3:	eb 0c                	jmp    8018f1 <strsplit+0x31>
			*string++ = 0;
  8018e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e8:	8d 50 01             	lea    0x1(%eax),%edx
  8018eb:	89 55 08             	mov    %edx,0x8(%ebp)
  8018ee:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8018f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f4:	8a 00                	mov    (%eax),%al
  8018f6:	84 c0                	test   %al,%al
  8018f8:	74 18                	je     801912 <strsplit+0x52>
  8018fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8018fd:	8a 00                	mov    (%eax),%al
  8018ff:	0f be c0             	movsbl %al,%eax
  801902:	50                   	push   %eax
  801903:	ff 75 0c             	pushl  0xc(%ebp)
  801906:	e8 83 fa ff ff       	call   80138e <strchr>
  80190b:	83 c4 08             	add    $0x8,%esp
  80190e:	85 c0                	test   %eax,%eax
  801910:	75 d3                	jne    8018e5 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801912:	8b 45 08             	mov    0x8(%ebp),%eax
  801915:	8a 00                	mov    (%eax),%al
  801917:	84 c0                	test   %al,%al
  801919:	74 5a                	je     801975 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80191b:	8b 45 14             	mov    0x14(%ebp),%eax
  80191e:	8b 00                	mov    (%eax),%eax
  801920:	83 f8 0f             	cmp    $0xf,%eax
  801923:	75 07                	jne    80192c <strsplit+0x6c>
		{
			return 0;
  801925:	b8 00 00 00 00       	mov    $0x0,%eax
  80192a:	eb 66                	jmp    801992 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80192c:	8b 45 14             	mov    0x14(%ebp),%eax
  80192f:	8b 00                	mov    (%eax),%eax
  801931:	8d 48 01             	lea    0x1(%eax),%ecx
  801934:	8b 55 14             	mov    0x14(%ebp),%edx
  801937:	89 0a                	mov    %ecx,(%edx)
  801939:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801940:	8b 45 10             	mov    0x10(%ebp),%eax
  801943:	01 c2                	add    %eax,%edx
  801945:	8b 45 08             	mov    0x8(%ebp),%eax
  801948:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80194a:	eb 03                	jmp    80194f <strsplit+0x8f>
			string++;
  80194c:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80194f:	8b 45 08             	mov    0x8(%ebp),%eax
  801952:	8a 00                	mov    (%eax),%al
  801954:	84 c0                	test   %al,%al
  801956:	74 8b                	je     8018e3 <strsplit+0x23>
  801958:	8b 45 08             	mov    0x8(%ebp),%eax
  80195b:	8a 00                	mov    (%eax),%al
  80195d:	0f be c0             	movsbl %al,%eax
  801960:	50                   	push   %eax
  801961:	ff 75 0c             	pushl  0xc(%ebp)
  801964:	e8 25 fa ff ff       	call   80138e <strchr>
  801969:	83 c4 08             	add    $0x8,%esp
  80196c:	85 c0                	test   %eax,%eax
  80196e:	74 dc                	je     80194c <strsplit+0x8c>
			string++;
	}
  801970:	e9 6e ff ff ff       	jmp    8018e3 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801975:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801976:	8b 45 14             	mov    0x14(%ebp),%eax
  801979:	8b 00                	mov    (%eax),%eax
  80197b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801982:	8b 45 10             	mov    0x10(%ebp),%eax
  801985:	01 d0                	add    %edx,%eax
  801987:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80198d:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801992:	c9                   	leave  
  801993:	c3                   	ret    

00801994 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801994:	55                   	push   %ebp
  801995:	89 e5                	mov    %esp,%ebp
  801997:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80199a:	8b 45 08             	mov    0x8(%ebp),%eax
  80199d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8019a0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019a7:	eb 4a                	jmp    8019f3 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8019a9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8019af:	01 c2                	add    %eax,%edx
  8019b1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b7:	01 c8                	add    %ecx,%eax
  8019b9:	8a 00                	mov    (%eax),%al
  8019bb:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8019bd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019c3:	01 d0                	add    %edx,%eax
  8019c5:	8a 00                	mov    (%eax),%al
  8019c7:	3c 40                	cmp    $0x40,%al
  8019c9:	7e 25                	jle    8019f0 <str2lower+0x5c>
  8019cb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019d1:	01 d0                	add    %edx,%eax
  8019d3:	8a 00                	mov    (%eax),%al
  8019d5:	3c 5a                	cmp    $0x5a,%al
  8019d7:	7f 17                	jg     8019f0 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8019d9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8019df:	01 d0                	add    %edx,%eax
  8019e1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019e4:	8b 55 08             	mov    0x8(%ebp),%edx
  8019e7:	01 ca                	add    %ecx,%edx
  8019e9:	8a 12                	mov    (%edx),%dl
  8019eb:	83 c2 20             	add    $0x20,%edx
  8019ee:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8019f0:	ff 45 fc             	incl   -0x4(%ebp)
  8019f3:	ff 75 0c             	pushl  0xc(%ebp)
  8019f6:	e8 01 f8 ff ff       	call   8011fc <strlen>
  8019fb:	83 c4 04             	add    $0x4,%esp
  8019fe:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801a01:	7f a6                	jg     8019a9 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801a03:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801a06:	c9                   	leave  
  801a07:	c3                   	ret    

00801a08 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801a08:	55                   	push   %ebp
  801a09:	89 e5                	mov    %esp,%ebp
  801a0b:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801a0e:	a1 08 50 80 00       	mov    0x805008,%eax
  801a13:	85 c0                	test   %eax,%eax
  801a15:	74 2d                	je     801a44 <uheap_init+0x3c>
	{
		buddy_init();
  801a17:	e8 bc 11 00 00       	call   802bd8 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801a1c:	e8 66 10 00 00       	call   802a87 <sys_get_uheap_strategy>
  801a21:	a3 48 50 90 00       	mov    %eax,0x905048
		uheapPageAllocStart = USER_HEAP_START;
  801a26:	c7 05 20 51 90 00 00 	movl   $0x80000000,0x905120
  801a2d:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801a30:	c7 05 4c 50 90 00 00 	movl   $0x80000000,0x90504c
  801a37:	00 00 80 
		__firstTimeFlag = 0;
  801a3a:	c7 05 08 50 80 00 00 	movl   $0x0,0x805008
  801a41:	00 00 00 
	}
}
  801a44:	90                   	nop
  801a45:	c9                   	leave  
  801a46:	c3                   	ret    

00801a47 <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  801a47:	55                   	push   %ebp
  801a48:	89 e5                	mov    %esp,%ebp
  801a4a:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  801a4d:	83 ec 0c             	sub    $0xc,%esp
  801a50:	68 00 10 00 00       	push   $0x1000
  801a55:	e8 67 00 00 00       	call   801ac1 <malloc>
  801a5a:	83 c4 10             	add    $0x10,%esp
  801a5d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  801a60:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801a64:	75 07                	jne    801a6d <create_buddy_space+0x26>
  801a66:	b8 00 00 00 00       	mov    $0x0,%eax
  801a6b:	eb 1f                	jmp    801a8c <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801a6d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a70:	05 00 00 00 80       	add    $0x80000000,%eax
  801a75:	c1 e8 0c             	shr    $0xc,%eax
  801a78:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  801a7b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a7e:	c7 04 85 40 50 88 00 	movl   $0x3,0x885040(,%eax,4)
  801a85:	03 00 00 00 
	return va;
  801a89:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801a8c:	c9                   	leave  
  801a8d:	c3                   	ret    

00801a8e <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  801a8e:	55                   	push   %ebp
  801a8f:	89 e5                	mov    %esp,%ebp
  801a91:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801a94:	8b 45 08             	mov    0x8(%ebp),%eax
  801a97:	05 00 00 00 80       	add    $0x80000000,%eax
  801a9c:	c1 e8 0c             	shr    $0xc,%eax
  801a9f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  801aa2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801aa5:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801aac:	01 00 00 00 
	free(va);
  801ab0:	83 ec 0c             	sub    $0xc,%esp
  801ab3:	ff 75 08             	pushl  0x8(%ebp)
  801ab6:	e8 c2 01 00 00       	call   801c7d <free>
  801abb:	83 c4 10             	add    $0x10,%esp

}
  801abe:	90                   	nop
  801abf:	c9                   	leave  
  801ac0:	c3                   	ret    

00801ac1 <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  801ac1:	55                   	push   %ebp
  801ac2:	89 e5                	mov    %esp,%ebp
  801ac4:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801ac7:	e8 3c ff ff ff       	call   801a08 <uheap_init>
	if (size == 0) return NULL ;
  801acc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801ad0:	75 0a                	jne    801adc <malloc+0x1b>
  801ad2:	b8 00 00 00 00       	mov    $0x0,%eax
  801ad7:	e9 9f 01 00 00       	jmp    801c7b <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801adc:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801ae3:	77 13                	ja     801af8 <malloc+0x37>
  801ae5:	83 ec 0c             	sub    $0xc,%esp
  801ae8:	ff 75 08             	pushl  0x8(%ebp)
  801aeb:	e8 a3 11 00 00       	call   802c93 <alloc_block>
  801af0:	83 c4 10             	add    $0x10,%esp
  801af3:	e9 83 01 00 00       	jmp    801c7b <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  801af8:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  801aff:	8b 55 08             	mov    0x8(%ebp),%edx
  801b02:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801b05:	01 d0                	add    %edx,%eax
  801b07:	48                   	dec    %eax
  801b08:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801b0b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b0e:	ba 00 00 00 00       	mov    $0x0,%edx
  801b13:	f7 75 e4             	divl   -0x1c(%ebp)
  801b16:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b19:	29 d0                	sub    %edx,%eax
  801b1b:	c1 e8 0c             	shr    $0xc,%eax
  801b1e:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  801b21:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801b26:	05 00 00 00 80       	add    $0x80000000,%eax
  801b2b:	c1 e8 0c             	shr    $0xc,%eax
  801b2e:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  801b31:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  801b38:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  801b3f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  801b46:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  801b4d:	eb 64                	jmp    801bb3 <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  801b4f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b52:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801b59:	83 f8 02             	cmp    $0x2,%eax
  801b5c:	75 48                	jne    801ba6 <malloc+0xe5>
			if (areaSize[i] ==needed) {
  801b5e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b61:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801b68:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b6b:	75 08                	jne    801b75 <malloc+0xb4>
				start=i;
  801b6d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b70:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  801b73:	eb 46                	jmp    801bbb <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  801b75:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b78:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801b7f:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b82:	76 22                	jbe    801ba6 <malloc+0xe5>
  801b84:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b87:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801b8e:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801b91:	76 13                	jbe    801ba6 <malloc+0xe5>
				worstIndex = i;
  801b93:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b96:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  801b99:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b9c:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801ba3:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  801ba6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ba9:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801bb0:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  801bb3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bb6:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  801bb9:	72 94                	jb     801b4f <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  801bbb:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801bbf:	75 36                	jne    801bf7 <malloc+0x136>
  801bc1:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801bc5:	74 30                	je     801bf7 <malloc+0x136>
		start = worstIndex;
  801bc7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bca:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  801bcd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801bd0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801bd3:	01 c2                	add    %eax,%edx
  801bd5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801bd8:	2b 45 dc             	sub    -0x24(%ebp),%eax
  801bdb:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  801be2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801be5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801be8:	01 d0                	add    %edx,%eax
  801bea:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801bf1:	02 00 00 00 
  801bf5:	eb 43                	jmp    801c3a <malloc+0x179>

	else if (start ==NO_AREA){
  801bf7:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801bfb:	75 3d                	jne    801c3a <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  801bfd:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801c02:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801c07:	29 c2                	sub    %eax,%edx
  801c09:	89 d0                	mov    %edx,%eax
  801c0b:	c1 e8 0c             	shr    $0xc,%eax
  801c0e:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  801c11:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c14:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801c17:	76 07                	jbe    801c20 <malloc+0x15f>
  801c19:	b8 00 00 00 00       	mov    $0x0,%eax
  801c1e:	eb 5b                	jmp    801c7b <malloc+0x1ba>

		start=usedPages;
  801c20:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c23:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  801c26:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c29:	c1 e0 0c             	shl    $0xc,%eax
  801c2c:	89 c2                	mov    %eax,%edx
  801c2e:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801c33:	01 d0                	add    %edx,%eax
  801c35:	a3 4c 50 90 00       	mov    %eax,0x90504c

	areaSize[start]= needed;
  801c3a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c3d:	8b 55 dc             	mov    -0x24(%ebp),%edx
  801c40:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[start]= AREA_USED;
  801c47:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c4a:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801c51:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  801c55:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c58:	05 00 00 08 00       	add    $0x80000,%eax
  801c5d:	c1 e0 0c             	shl    $0xc,%eax
  801c60:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  801c63:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c66:	c1 e0 0c             	shl    $0xc,%eax
  801c69:	83 ec 08             	sub    $0x8,%esp
  801c6c:	50                   	push   %eax
  801c6d:	ff 75 d0             	pushl  -0x30(%ebp)
  801c70:	e8 47 0f 00 00       	call   802bbc <sys_allocate_user_mem>
  801c75:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  801c78:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  801c7b:	c9                   	leave  
  801c7c:	c3                   	ret    

00801c7d <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  801c7d:	55                   	push   %ebp
  801c7e:	89 e5                	mov    %esp,%ebp
  801c80:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801c83:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c87:	0f 84 ea 01 00 00    	je     801e77 <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  801c8d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c90:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  801c93:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801c96:	85 c0                	test   %eax,%eax
  801c98:	79 0a                	jns    801ca4 <free+0x27>
  801c9a:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801c9f:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801ca2:	72 17                	jb     801cbb <free+0x3e>
  801ca4:	83 ec 04             	sub    $0x4,%esp
  801ca7:	68 a8 3f 80 00       	push   $0x803fa8
  801cac:	68 86 00 00 00       	push   $0x86
  801cb1:	68 bf 3f 80 00       	push   $0x803fbf
  801cb6:	e8 9a eb ff ff       	call   800855 <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  801cbb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801cbe:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801cc1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cc4:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801cc9:	05 00 00 00 80       	add    $0x80000000,%eax
  801cce:	c1 e8 0c             	shr    $0xc,%eax
  801cd1:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  801cd4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cd7:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801cde:	83 f8 03             	cmp    $0x3,%eax
  801ce1:	75 13                	jne    801cf6 <free+0x79>
		free_block(virtual_address);
  801ce3:	83 ec 0c             	sub    $0xc,%esp
  801ce6:	ff 75 08             	pushl  0x8(%ebp)
  801ce9:	e8 0b 13 00 00       	call   802ff9 <free_block>
  801cee:	83 c4 10             	add    $0x10,%esp
		return;}
  801cf1:	e9 82 01 00 00       	jmp    801e78 <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  801cf6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801cf9:	25 ff 0f 00 00       	and    $0xfff,%eax
  801cfe:	85 c0                	test   %eax,%eax
  801d00:	75 0f                	jne    801d11 <free+0x94>
  801d02:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d05:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801d0c:	83 f8 01             	cmp    $0x1,%eax
  801d0f:	74 17                	je     801d28 <free+0xab>
  801d11:	83 ec 04             	sub    $0x4,%esp
  801d14:	68 a8 3f 80 00       	push   $0x803fa8
  801d19:	68 8e 00 00 00       	push   $0x8e
  801d1e:	68 bf 3f 80 00       	push   $0x803fbf
  801d23:	e8 2d eb ff ff       	call   800855 <_panic>

	uint32 n =areaSize[index];
  801d28:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d2b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801d32:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  801d35:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d38:	c1 e0 0c             	shl    $0xc,%eax
  801d3b:	83 ec 08             	sub    $0x8,%esp
  801d3e:	50                   	push   %eax
  801d3f:	ff 75 e4             	pushl  -0x1c(%ebp)
  801d42:	e8 59 0e 00 00       	call   802ba0 <sys_free_user_mem>
  801d47:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  801d4a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d4d:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801d54:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  801d58:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801d5d:	05 00 00 00 80       	add    $0x80000000,%eax
  801d62:	c1 e8 0c             	shr    $0xc,%eax
  801d65:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  801d68:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d6b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d6e:	01 d0                	add    %edx,%eax
  801d70:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  801d73:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801d76:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801d79:	73 45                	jae    801dc0 <free+0x143>
  801d7b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801d7e:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801d85:	83 f8 02             	cmp    $0x2,%eax
  801d88:	75 36                	jne    801dc0 <free+0x143>
		n +=areaSize[next];
  801d8a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801d8d:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801d94:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  801d97:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801d9a:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801da1:	00 00 00 00 
		areaState[next] =AREA_NONE;
  801da5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801da8:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801daf:	00 00 00 00 
		areaSize[index] =n;}
  801db3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801db6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801db9:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)

	uint32 prev =NO_AREA;
  801dc0:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  801dc7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  801dce:	eb 13                	jmp    801de3 <free+0x166>
		prev =i;
  801dd0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dd3:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  801dd6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dd9:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801de0:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  801de3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801de6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801de9:	72 e5                	jb     801dd0 <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  801deb:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  801def:	74 4b                	je     801e3c <free+0x1bf>
  801df1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801df4:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801dfb:	83 f8 02             	cmp    $0x2,%eax
  801dfe:	75 3c                	jne    801e3c <free+0x1bf>
		n +=areaSize[prev];
  801e00:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e03:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801e0a:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  801e0d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e10:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801e17:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801e1b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e1e:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801e25:	00 00 00 00 
		areaSize[prev] =n;
  801e29:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e2c:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801e2f:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		index = prev;}
  801e36:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e39:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  801e3c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e3f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e42:	01 d0                	add    %edx,%eax
  801e44:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801e47:	75 2f                	jne    801e78 <free+0x1fb>
		areaSize[index] =0;
  801e49:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e4c:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801e53:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801e57:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e5a:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801e61:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  801e65:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e68:	05 00 00 08 00       	add    $0x80000,%eax
  801e6d:	c1 e0 0c             	shl    $0xc,%eax
  801e70:	a3 4c 50 90 00       	mov    %eax,0x90504c
  801e75:	eb 01                	jmp    801e78 <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801e77:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  801e78:	c9                   	leave  
  801e79:	c3                   	ret    

00801e7a <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  801e7a:	55                   	push   %ebp
  801e7b:	89 e5                	mov    %esp,%ebp
  801e7d:	83 ec 58             	sub    $0x58,%esp
  801e80:	8b 45 10             	mov    0x10(%ebp),%eax
  801e83:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801e86:	e8 7d fb ff ff       	call   801a08 <uheap_init>
	if (size == 0) return NULL ;
  801e8b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801e8f:	75 0a                	jne    801e9b <smalloc+0x21>
  801e91:	b8 00 00 00 00       	mov    $0x0,%eax
  801e96:	e9 e4 02 00 00       	jmp    80217f <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801e9b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801e9f:	75 0a                	jne    801eab <smalloc+0x31>
  801ea1:	b8 00 00 00 00       	mov    $0x0,%eax
  801ea6:	e9 d4 02 00 00       	jmp    80217f <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801eab:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  801eb2:	8b 55 0c             	mov    0xc(%ebp),%edx
  801eb5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801eb8:	01 d0                	add    %edx,%eax
  801eba:	48                   	dec    %eax
  801ebb:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  801ebe:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ec1:	ba 00 00 00 00       	mov    $0x0,%edx
  801ec6:	f7 75 d8             	divl   -0x28(%ebp)
  801ec9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ecc:	29 d0                	sub    %edx,%eax
  801ece:	c1 e8 0c             	shr    $0xc,%eax
  801ed1:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801ed4:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801ed9:	05 00 00 00 80       	add    $0x80000000,%eax
  801ede:	c1 e8 0c             	shr    $0xc,%eax
  801ee1:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  801ee4:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  801eeb:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  801ef2:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  801ef9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  801f00:	eb 64                	jmp    801f66 <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  801f02:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f05:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801f0c:	83 f8 02             	cmp    $0x2,%eax
  801f0f:	75 48                	jne    801f59 <smalloc+0xdf>
		if (areaSize[i] == need){
  801f11:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f14:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f1b:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801f1e:	75 08                	jne    801f28 <smalloc+0xae>
		 bgin = i;
  801f20:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f23:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  801f26:	eb 46                	jmp    801f6e <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  801f28:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f2b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f32:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801f35:	76 22                	jbe    801f59 <smalloc+0xdf>
  801f37:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f3a:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f41:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801f44:	76 13                	jbe    801f59 <smalloc+0xdf>
				gindex=i;
  801f46:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f49:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  801f4c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f4f:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f56:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  801f59:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f5c:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f63:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  801f66:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f69:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801f6c:	72 94                	jb     801f02 <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  801f6e:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801f72:	75 36                	jne    801faa <smalloc+0x130>
  801f74:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801f78:	74 30                	je     801faa <smalloc+0x130>
		bgin = gindex;
  801f7a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f7d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  801f80:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801f83:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801f86:	01 c2                	add    %eax,%edx
  801f88:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f8b:	2b 45 d0             	sub    -0x30(%ebp),%eax
  801f8e:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  801f95:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801f98:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801f9b:	01 d0                	add    %edx,%eax
  801f9d:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801fa4:	02 00 00 00 
  801fa8:	eb 46                	jmp    801ff0 <smalloc+0x176>
	else if (bgin==NO_AREA) {
  801faa:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801fae:	75 40                	jne    801ff0 <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801fb0:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801fb5:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801fba:	29 c2                	sub    %eax,%edx
  801fbc:	89 d0                	mov    %edx,%eax
  801fbe:	c1 e8 0c             	shr    $0xc,%eax
  801fc1:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  801fc4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801fc7:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801fca:	76 0a                	jbe    801fd6 <smalloc+0x15c>
  801fcc:	b8 00 00 00 00       	mov    $0x0,%eax
  801fd1:	e9 a9 01 00 00       	jmp    80217f <smalloc+0x305>
	bgin = uPag;
  801fd6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801fd9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  801fdc:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801fdf:	c1 e0 0c             	shl    $0xc,%eax
  801fe2:	89 c2                	mov    %eax,%edx
  801fe4:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801fe9:	01 d0                	add    %edx,%eax
  801feb:	a3 4c 50 90 00       	mov    %eax,0x90504c
}
	areaSize[bgin]=need;
  801ff0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ff3:	8b 55 d0             	mov    -0x30(%ebp),%edx
  801ff6:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin]=AREA_USED;
  801ffd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802000:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  802007:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  80200b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80200e:	05 00 00 08 00       	add    $0x80000,%eax
  802013:	c1 e0 0c             	shl    $0xc,%eax
  802016:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  802019:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80201c:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  802020:	52                   	push   %edx
  802021:	50                   	push   %eax
  802022:	ff 75 0c             	pushl  0xc(%ebp)
  802025:	ff 75 08             	pushl  0x8(%ebp)
  802028:	e8 2f 08 00 00       	call   80285c <sys_create_shared_object>
  80202d:	83 c4 10             	add    $0x10,%esp
  802030:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  802033:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802037:	0f 89 3f 01 00 00    	jns    80217c <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  80203d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802040:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802047:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  80204a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80204d:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802054:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802058:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80205d:	05 00 00 00 80       	add    $0x80000000,%eax
  802062:	c1 e8 0c             	shr    $0xc,%eax
  802065:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  802068:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80206b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80206e:	01 d0                	add    %edx,%eax
  802070:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  802073:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802076:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802079:	73 45                	jae    8020c0 <smalloc+0x246>
  80207b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80207e:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802085:	83 f8 02             	cmp    $0x2,%eax
  802088:	75 36                	jne    8020c0 <smalloc+0x246>
				n +=areaSize[next];
  80208a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80208d:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802094:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  802097:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80209a:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8020a1:	00 00 00 00 
				areaState[next] = AREA_NONE;
  8020a5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8020a8:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8020af:	00 00 00 00 
                areaSize[bgin] = n; }
  8020b3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020b6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8020b9:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			    uint32 pre = NO_AREA;
  8020c0:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  8020c7:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  8020ce:	eb 13                	jmp    8020e3 <smalloc+0x269>
				pre = scann;
  8020d0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020d3:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  8020d6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020d9:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8020e0:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  8020e3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020e6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8020e9:	72 e5                	jb     8020d0 <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  8020eb:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  8020ef:	74 4b                	je     80213c <smalloc+0x2c2>
  8020f1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020f4:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8020fb:	83 f8 02             	cmp    $0x2,%eax
  8020fe:	75 3c                	jne    80213c <smalloc+0x2c2>
				n+=areaSize[pre];
  802100:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802103:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80210a:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  80210d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802110:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802117:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  80211b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80211e:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802125:	00 00 00 00 
				areaSize[pre] = n;
  802129:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80212c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80212f:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
				bgin = pre;
  802136:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802139:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  80213c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80213f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802142:	01 d0                	add    %edx,%eax
  802144:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802147:	75 2c                	jne    802175 <smalloc+0x2fb>
				areaSize[bgin]= 0;
  802149:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80214c:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802153:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  802157:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80215a:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802161:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  802165:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802168:	05 00 00 08 00       	add    $0x80000,%eax
  80216d:	c1 e0 0c             	shl    $0xc,%eax
  802170:	a3 4c 50 90 00       	mov    %eax,0x90504c
			return NULL; }
  802175:	b8 00 00 00 00       	mov    $0x0,%eax
  80217a:	eb 03                	jmp    80217f <smalloc+0x305>
	return (void*)address;
  80217c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  80217f:	c9                   	leave  
  802180:	c3                   	ret    

00802181 <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  802181:	55                   	push   %ebp
  802182:	89 e5                	mov    %esp,%ebp
  802184:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802187:	e8 7c f8 ff ff       	call   801a08 <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  80218c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802190:	75 0a                	jne    80219c <sget+0x1b>
  802192:	b8 00 00 00 00       	mov    $0x0,%eax
  802197:	e9 08 03 00 00       	jmp    8024a4 <sget+0x323>
	int size = 0;
  80219c:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8021a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a6:	83 ec 04             	sub    $0x4,%esp
  8021a9:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  8021ac:	52                   	push   %edx
  8021ad:	ff 75 0c             	pushl  0xc(%ebp)
  8021b0:	50                   	push   %eax
  8021b1:	e8 d0 06 00 00       	call   802886 <sys_get_share_info>
  8021b6:	83 c4 10             	add    $0x10,%esp
  8021b9:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  8021bc:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  8021c0:	78 07                	js     8021c9 <sget+0x48>
  8021c2:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  8021c5:	85 c0                	test   %eax,%eax
  8021c7:	7f 0a                	jg     8021d3 <sget+0x52>
  8021c9:	b8 00 00 00 00       	mov    $0x0,%eax
  8021ce:	e9 d1 02 00 00       	jmp    8024a4 <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  8021d3:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  8021da:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  8021dd:	89 c2                	mov    %eax,%edx
  8021df:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021e2:	01 d0                	add    %edx,%eax
  8021e4:	48                   	dec    %eax
  8021e5:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8021e8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8021eb:	ba 00 00 00 00       	mov    $0x0,%edx
  8021f0:	f7 75 d4             	divl   -0x2c(%ebp)
  8021f3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8021f6:	29 d0                	sub    %edx,%eax
  8021f8:	c1 e8 0c             	shr    $0xc,%eax
  8021fb:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8021fe:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802203:	05 00 00 00 80       	add    $0x80000000,%eax
  802208:	c1 e8 0c             	shr    $0xc,%eax
  80220b:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  80220e:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  802215:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  80221c:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  802223:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  80222a:	eb 64                	jmp    802290 <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  80222c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80222f:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802236:	83 f8 02             	cmp    $0x2,%eax
  802239:	75 48                	jne    802283 <sget+0x102>
		if (areaSize[i]==need) {
  80223b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80223e:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802245:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802248:	75 08                	jne    802252 <sget+0xd1>
			bgin =i;
  80224a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80224d:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  802250:	eb 46                	jmp    802298 <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  802252:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802255:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80225c:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80225f:	76 22                	jbe    802283 <sget+0x102>
  802261:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802264:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80226b:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80226e:	76 13                	jbe    802283 <sget+0x102>
			gindex = i;
  802270:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802273:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  802276:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802279:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802280:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  802283:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802286:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80228d:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  802290:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802293:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802296:	72 94                	jb     80222c <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  802298:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80229c:	75 36                	jne    8022d4 <sget+0x153>
  80229e:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8022a2:	74 30                	je     8022d4 <sget+0x153>
	 bgin = gindex;
  8022a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022a7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  8022aa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8022ad:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022b0:	01 c2                	add    %eax,%edx
  8022b2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022b5:	2b 45 cc             	sub    -0x34(%ebp),%eax
  8022b8:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  8022bf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8022c2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022c5:	01 d0                	add    %edx,%eax
  8022c7:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8022ce:	02 00 00 00 
  8022d2:	eb 46                	jmp    80231a <sget+0x199>
  8022d4:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8022d8:	75 40                	jne    80231a <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  8022da:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8022df:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8022e4:	29 c2                	sub    %eax,%edx
  8022e6:	89 d0                	mov    %edx,%eax
  8022e8:	c1 e8 0c             	shr    $0xc,%eax
  8022eb:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  8022ee:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022f1:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  8022f4:	76 0a                	jbe    802300 <sget+0x17f>
  8022f6:	b8 00 00 00 00       	mov    $0x0,%eax
  8022fb:	e9 a4 01 00 00       	jmp    8024a4 <sget+0x323>
		bgin = usPag;
  802300:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802303:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  802306:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802309:	c1 e0 0c             	shl    $0xc,%eax
  80230c:	89 c2                	mov    %eax,%edx
  80230e:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802313:	01 d0                	add    %edx,%eax
  802315:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
	areaSize[bgin] = need;
  80231a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80231d:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802320:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin] = AREA_USED;
  802327:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80232a:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  802331:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  802335:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802338:	05 00 00 08 00       	add    $0x80000,%eax
  80233d:	c1 e0 0c             	shl    $0xc,%eax
  802340:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  802343:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802346:	83 ec 08             	sub    $0x8,%esp
  802349:	50                   	push   %eax
  80234a:	ff 75 d8             	pushl  -0x28(%ebp)
  80234d:	e8 52 05 00 00       	call   8028a4 <sys_get_shared_object>
  802352:	83 c4 10             	add    $0x10,%esp
  802355:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  802358:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80235c:	0f 89 3f 01 00 00    	jns    8024a1 <sget+0x320>
		uint32 n = areaSize[bgin];
  802362:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802365:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80236c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  80236f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802372:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802379:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  80237d:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802382:	05 00 00 00 80       	add    $0x80000000,%eax
  802387:	c1 e8 0c             	shr    $0xc,%eax
  80238a:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  80238d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802390:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802393:	01 d0                	add    %edx,%eax
  802395:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  802398:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80239b:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80239e:	73 45                	jae    8023e5 <sget+0x264>
  8023a0:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8023a3:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8023aa:	83 f8 02             	cmp    $0x2,%eax
  8023ad:	75 36                	jne    8023e5 <sget+0x264>
		n += areaSize[next];
  8023af:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8023b2:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8023b9:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  8023bc:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8023bf:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8023c6:	00 00 00 00 
			areaState[next] = AREA_NONE;
  8023ca:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8023cd:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8023d4:	00 00 00 00 
			areaSize[bgin] = n;}
  8023d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023db:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8023de:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		uint32 pre = NO_AREA;
  8023e5:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  8023ec:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  8023f3:	eb 13                	jmp    802408 <sget+0x287>
			 pre=scann;
  8023f5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8023f8:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  8023fb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8023fe:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802405:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  802408:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80240b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80240e:	72 e5                	jb     8023f5 <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  802410:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  802414:	74 4b                	je     802461 <sget+0x2e0>
  802416:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802419:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802420:	83 f8 02             	cmp    $0x2,%eax
  802423:	75 3c                	jne    802461 <sget+0x2e0>
			n += areaSize[pre];
  802425:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802428:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80242f:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  802432:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802435:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  80243c:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  802440:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802443:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80244a:	00 00 00 00 
			areaSize[pre]=n;
  80244e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802451:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802454:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			bgin = pre;}
  80245b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80245e:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  802461:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802464:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802467:	01 d0                	add    %edx,%eax
  802469:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80246c:	75 2c                	jne    80249a <sget+0x319>
			areaSize[bgin] = 0;
  80246e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802471:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802478:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  80247c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80247f:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802486:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  80248a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80248d:	05 00 00 08 00       	add    $0x80000,%eax
  802492:	c1 e0 0c             	shl    $0xc,%eax
  802495:	a3 4c 50 90 00       	mov    %eax,0x90504c
		return NULL;
  80249a:	b8 00 00 00 00       	mov    $0x0,%eax
  80249f:	eb 03                	jmp    8024a4 <sget+0x323>
	}
	    return (void*)address;
  8024a1:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  8024a4:	c9                   	leave  
  8024a5:	c3                   	ret    

008024a6 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8024a6:	55                   	push   %ebp
  8024a7:	89 e5                	mov    %esp,%ebp
  8024a9:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8024ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8024af:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  8024b2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024b5:	85 c0                	test   %eax,%eax
  8024b7:	79 16                	jns    8024cf <sfree+0x29>
  8024b9:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8024be:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  8024c1:	73 0c                	jae    8024cf <sfree+0x29>
  8024c3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024c6:	25 ff 0f 00 00       	and    $0xfff,%eax
  8024cb:	85 c0                	test   %eax,%eax
  8024cd:	74 17                	je     8024e6 <sfree+0x40>
  8024cf:	83 ec 04             	sub    $0x4,%esp
  8024d2:	68 cb 3f 80 00       	push   $0x803fcb
  8024d7:	68 4e 01 00 00       	push   $0x14e
  8024dc:	68 bf 3f 80 00       	push   $0x803fbf
  8024e1:	e8 6f e3 ff ff       	call   800855 <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  8024e6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024e9:	05 00 00 00 80       	add    $0x80000000,%eax
  8024ee:	c1 e8 0c             	shr    $0xc,%eax
  8024f1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  8024f4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024f7:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8024fe:	83 f8 01             	cmp    $0x1,%eax
  802501:	74 17                	je     80251a <sfree+0x74>
  802503:	83 ec 04             	sub    $0x4,%esp
  802506:	68 cb 3f 80 00       	push   $0x803fcb
  80250b:	68 50 01 00 00       	push   $0x150
  802510:	68 bf 3f 80 00       	push   $0x803fbf
  802515:	e8 3b e3 ff ff       	call   800855 <_panic>
	sys_delete_shared_object(0, virtual_address);
  80251a:	83 ec 08             	sub    $0x8,%esp
  80251d:	ff 75 08             	pushl  0x8(%ebp)
  802520:	6a 00                	push   $0x0
  802522:	e8 9a 03 00 00       	call   8028c1 <sys_delete_shared_object>
  802527:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  80252a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80252d:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802534:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  802537:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80253a:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802541:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802545:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80254a:	05 00 00 00 80       	add    $0x80000000,%eax
  80254f:	c1 e8 0c             	shr    $0xc,%eax
  802552:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  802555:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802558:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80255b:	01 d0                	add    %edx,%eax
  80255d:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  802560:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802563:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802566:	73 45                	jae    8025ad <sfree+0x107>
  802568:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80256b:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802572:	83 f8 02             	cmp    $0x2,%eax
  802575:	75 36                	jne    8025ad <sfree+0x107>
			n += areaSize[next];
  802577:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80257a:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802581:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  802584:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802587:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  80258e:	00 00 00 00 
			areaState[next] = AREA_NONE;
  802592:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802595:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80259c:	00 00 00 00 
			areaSize[start] = n;
  8025a0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025a3:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8025a6:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  8025ad:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  8025b4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  8025bb:	eb 13                	jmp    8025d0 <sfree+0x12a>
		prev = k;
  8025bd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025c0:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  8025c3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025c6:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8025cd:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  8025d0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025d3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8025d6:	72 e5                	jb     8025bd <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  8025d8:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  8025dc:	74 4b                	je     802629 <sfree+0x183>
  8025de:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025e1:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8025e8:	83 f8 02             	cmp    $0x2,%eax
  8025eb:	75 3c                	jne    802629 <sfree+0x183>
		n += areaSize[prev];
  8025ed:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025f0:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8025f7:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  8025fa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025fd:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802604:	00 00 00 00 
		areaState[start] = AREA_NONE;
  802608:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80260b:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802612:	00 00 00 00 
		areaSize[prev] = n;
  802616:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802619:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80261c:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		start = prev;
  802623:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802626:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  802629:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80262c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80262f:	01 d0                	add    %edx,%eax
  802631:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802634:	75 2c                	jne    802662 <sfree+0x1bc>
		areaSize[start] = 0;
  802636:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802639:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802640:	00 00 00 00 
		areaState[start] = AREA_NONE;
  802644:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802647:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80264e:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  802652:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802655:	05 00 00 08 00       	add    $0x80000,%eax
  80265a:	c1 e0 0c             	shl    $0xc,%eax
  80265d:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
}
  802662:	90                   	nop
  802663:	c9                   	leave  
  802664:	c3                   	ret    

00802665 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802665:	55                   	push   %ebp
  802666:	89 e5                	mov    %esp,%ebp
  802668:	57                   	push   %edi
  802669:	56                   	push   %esi
  80266a:	53                   	push   %ebx
  80266b:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80266e:	8b 45 08             	mov    0x8(%ebp),%eax
  802671:	8b 55 0c             	mov    0xc(%ebp),%edx
  802674:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802677:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80267a:	8b 7d 18             	mov    0x18(%ebp),%edi
  80267d:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802680:	cd 30                	int    $0x30
  802682:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802685:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802688:	83 c4 10             	add    $0x10,%esp
  80268b:	5b                   	pop    %ebx
  80268c:	5e                   	pop    %esi
  80268d:	5f                   	pop    %edi
  80268e:	5d                   	pop    %ebp
  80268f:	c3                   	ret    

00802690 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802690:	55                   	push   %ebp
  802691:	89 e5                	mov    %esp,%ebp
  802693:	83 ec 04             	sub    $0x4,%esp
  802696:	8b 45 10             	mov    0x10(%ebp),%eax
  802699:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80269c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80269f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8026a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a6:	6a 00                	push   $0x0
  8026a8:	51                   	push   %ecx
  8026a9:	52                   	push   %edx
  8026aa:	ff 75 0c             	pushl  0xc(%ebp)
  8026ad:	50                   	push   %eax
  8026ae:	6a 00                	push   $0x0
  8026b0:	e8 b0 ff ff ff       	call   802665 <syscall>
  8026b5:	83 c4 18             	add    $0x18,%esp
}
  8026b8:	90                   	nop
  8026b9:	c9                   	leave  
  8026ba:	c3                   	ret    

008026bb <sys_cgetc>:

int
sys_cgetc(void)
{
  8026bb:	55                   	push   %ebp
  8026bc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8026be:	6a 00                	push   $0x0
  8026c0:	6a 00                	push   $0x0
  8026c2:	6a 00                	push   $0x0
  8026c4:	6a 00                	push   $0x0
  8026c6:	6a 00                	push   $0x0
  8026c8:	6a 02                	push   $0x2
  8026ca:	e8 96 ff ff ff       	call   802665 <syscall>
  8026cf:	83 c4 18             	add    $0x18,%esp
}
  8026d2:	c9                   	leave  
  8026d3:	c3                   	ret    

008026d4 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8026d4:	55                   	push   %ebp
  8026d5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8026d7:	6a 00                	push   $0x0
  8026d9:	6a 00                	push   $0x0
  8026db:	6a 00                	push   $0x0
  8026dd:	6a 00                	push   $0x0
  8026df:	6a 00                	push   $0x0
  8026e1:	6a 03                	push   $0x3
  8026e3:	e8 7d ff ff ff       	call   802665 <syscall>
  8026e8:	83 c4 18             	add    $0x18,%esp
}
  8026eb:	90                   	nop
  8026ec:	c9                   	leave  
  8026ed:	c3                   	ret    

008026ee <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8026ee:	55                   	push   %ebp
  8026ef:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8026f1:	6a 00                	push   $0x0
  8026f3:	6a 00                	push   $0x0
  8026f5:	6a 00                	push   $0x0
  8026f7:	6a 00                	push   $0x0
  8026f9:	6a 00                	push   $0x0
  8026fb:	6a 04                	push   $0x4
  8026fd:	e8 63 ff ff ff       	call   802665 <syscall>
  802702:	83 c4 18             	add    $0x18,%esp
}
  802705:	90                   	nop
  802706:	c9                   	leave  
  802707:	c3                   	ret    

00802708 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802708:	55                   	push   %ebp
  802709:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80270b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80270e:	8b 45 08             	mov    0x8(%ebp),%eax
  802711:	6a 00                	push   $0x0
  802713:	6a 00                	push   $0x0
  802715:	6a 00                	push   $0x0
  802717:	52                   	push   %edx
  802718:	50                   	push   %eax
  802719:	6a 08                	push   $0x8
  80271b:	e8 45 ff ff ff       	call   802665 <syscall>
  802720:	83 c4 18             	add    $0x18,%esp
}
  802723:	c9                   	leave  
  802724:	c3                   	ret    

00802725 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802725:	55                   	push   %ebp
  802726:	89 e5                	mov    %esp,%ebp
  802728:	56                   	push   %esi
  802729:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80272a:	8b 75 18             	mov    0x18(%ebp),%esi
  80272d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802730:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802733:	8b 55 0c             	mov    0xc(%ebp),%edx
  802736:	8b 45 08             	mov    0x8(%ebp),%eax
  802739:	56                   	push   %esi
  80273a:	53                   	push   %ebx
  80273b:	51                   	push   %ecx
  80273c:	52                   	push   %edx
  80273d:	50                   	push   %eax
  80273e:	6a 09                	push   $0x9
  802740:	e8 20 ff ff ff       	call   802665 <syscall>
  802745:	83 c4 18             	add    $0x18,%esp
}
  802748:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80274b:	5b                   	pop    %ebx
  80274c:	5e                   	pop    %esi
  80274d:	5d                   	pop    %ebp
  80274e:	c3                   	ret    

0080274f <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80274f:	55                   	push   %ebp
  802750:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802752:	6a 00                	push   $0x0
  802754:	6a 00                	push   $0x0
  802756:	6a 00                	push   $0x0
  802758:	6a 00                	push   $0x0
  80275a:	ff 75 08             	pushl  0x8(%ebp)
  80275d:	6a 0a                	push   $0xa
  80275f:	e8 01 ff ff ff       	call   802665 <syscall>
  802764:	83 c4 18             	add    $0x18,%esp
}
  802767:	c9                   	leave  
  802768:	c3                   	ret    

00802769 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802769:	55                   	push   %ebp
  80276a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80276c:	6a 00                	push   $0x0
  80276e:	6a 00                	push   $0x0
  802770:	6a 00                	push   $0x0
  802772:	ff 75 0c             	pushl  0xc(%ebp)
  802775:	ff 75 08             	pushl  0x8(%ebp)
  802778:	6a 0b                	push   $0xb
  80277a:	e8 e6 fe ff ff       	call   802665 <syscall>
  80277f:	83 c4 18             	add    $0x18,%esp
}
  802782:	c9                   	leave  
  802783:	c3                   	ret    

00802784 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802784:	55                   	push   %ebp
  802785:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802787:	6a 00                	push   $0x0
  802789:	6a 00                	push   $0x0
  80278b:	6a 00                	push   $0x0
  80278d:	6a 00                	push   $0x0
  80278f:	6a 00                	push   $0x0
  802791:	6a 0c                	push   $0xc
  802793:	e8 cd fe ff ff       	call   802665 <syscall>
  802798:	83 c4 18             	add    $0x18,%esp
}
  80279b:	c9                   	leave  
  80279c:	c3                   	ret    

0080279d <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80279d:	55                   	push   %ebp
  80279e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8027a0:	6a 00                	push   $0x0
  8027a2:	6a 00                	push   $0x0
  8027a4:	6a 00                	push   $0x0
  8027a6:	6a 00                	push   $0x0
  8027a8:	6a 00                	push   $0x0
  8027aa:	6a 0d                	push   $0xd
  8027ac:	e8 b4 fe ff ff       	call   802665 <syscall>
  8027b1:	83 c4 18             	add    $0x18,%esp
}
  8027b4:	c9                   	leave  
  8027b5:	c3                   	ret    

008027b6 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8027b6:	55                   	push   %ebp
  8027b7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8027b9:	6a 00                	push   $0x0
  8027bb:	6a 00                	push   $0x0
  8027bd:	6a 00                	push   $0x0
  8027bf:	6a 00                	push   $0x0
  8027c1:	6a 00                	push   $0x0
  8027c3:	6a 0e                	push   $0xe
  8027c5:	e8 9b fe ff ff       	call   802665 <syscall>
  8027ca:	83 c4 18             	add    $0x18,%esp
}
  8027cd:	c9                   	leave  
  8027ce:	c3                   	ret    

008027cf <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8027cf:	55                   	push   %ebp
  8027d0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8027d2:	6a 00                	push   $0x0
  8027d4:	6a 00                	push   $0x0
  8027d6:	6a 00                	push   $0x0
  8027d8:	6a 00                	push   $0x0
  8027da:	6a 00                	push   $0x0
  8027dc:	6a 0f                	push   $0xf
  8027de:	e8 82 fe ff ff       	call   802665 <syscall>
  8027e3:	83 c4 18             	add    $0x18,%esp
}
  8027e6:	c9                   	leave  
  8027e7:	c3                   	ret    

008027e8 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8027e8:	55                   	push   %ebp
  8027e9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8027eb:	6a 00                	push   $0x0
  8027ed:	6a 00                	push   $0x0
  8027ef:	6a 00                	push   $0x0
  8027f1:	6a 00                	push   $0x0
  8027f3:	ff 75 08             	pushl  0x8(%ebp)
  8027f6:	6a 10                	push   $0x10
  8027f8:	e8 68 fe ff ff       	call   802665 <syscall>
  8027fd:	83 c4 18             	add    $0x18,%esp
}
  802800:	c9                   	leave  
  802801:	c3                   	ret    

00802802 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802802:	55                   	push   %ebp
  802803:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802805:	6a 00                	push   $0x0
  802807:	6a 00                	push   $0x0
  802809:	6a 00                	push   $0x0
  80280b:	6a 00                	push   $0x0
  80280d:	6a 00                	push   $0x0
  80280f:	6a 11                	push   $0x11
  802811:	e8 4f fe ff ff       	call   802665 <syscall>
  802816:	83 c4 18             	add    $0x18,%esp
}
  802819:	90                   	nop
  80281a:	c9                   	leave  
  80281b:	c3                   	ret    

0080281c <sys_cputc>:

void
sys_cputc(const char c)
{
  80281c:	55                   	push   %ebp
  80281d:	89 e5                	mov    %esp,%ebp
  80281f:	83 ec 04             	sub    $0x4,%esp
  802822:	8b 45 08             	mov    0x8(%ebp),%eax
  802825:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802828:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80282c:	6a 00                	push   $0x0
  80282e:	6a 00                	push   $0x0
  802830:	6a 00                	push   $0x0
  802832:	6a 00                	push   $0x0
  802834:	50                   	push   %eax
  802835:	6a 01                	push   $0x1
  802837:	e8 29 fe ff ff       	call   802665 <syscall>
  80283c:	83 c4 18             	add    $0x18,%esp
}
  80283f:	90                   	nop
  802840:	c9                   	leave  
  802841:	c3                   	ret    

00802842 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802842:	55                   	push   %ebp
  802843:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802845:	6a 00                	push   $0x0
  802847:	6a 00                	push   $0x0
  802849:	6a 00                	push   $0x0
  80284b:	6a 00                	push   $0x0
  80284d:	6a 00                	push   $0x0
  80284f:	6a 14                	push   $0x14
  802851:	e8 0f fe ff ff       	call   802665 <syscall>
  802856:	83 c4 18             	add    $0x18,%esp
}
  802859:	90                   	nop
  80285a:	c9                   	leave  
  80285b:	c3                   	ret    

0080285c <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80285c:	55                   	push   %ebp
  80285d:	89 e5                	mov    %esp,%ebp
  80285f:	83 ec 04             	sub    $0x4,%esp
  802862:	8b 45 10             	mov    0x10(%ebp),%eax
  802865:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802868:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80286b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80286f:	8b 45 08             	mov    0x8(%ebp),%eax
  802872:	6a 00                	push   $0x0
  802874:	51                   	push   %ecx
  802875:	52                   	push   %edx
  802876:	ff 75 0c             	pushl  0xc(%ebp)
  802879:	50                   	push   %eax
  80287a:	6a 15                	push   $0x15
  80287c:	e8 e4 fd ff ff       	call   802665 <syscall>
  802881:	83 c4 18             	add    $0x18,%esp
}
  802884:	c9                   	leave  
  802885:	c3                   	ret    

00802886 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802886:	55                   	push   %ebp
  802887:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802889:	8b 55 10             	mov    0x10(%ebp),%edx
  80288c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80288f:	6a 00                	push   $0x0
  802891:	6a 00                	push   $0x0
  802893:	52                   	push   %edx
  802894:	50                   	push   %eax
  802895:	ff 75 08             	pushl  0x8(%ebp)
  802898:	6a 16                	push   $0x16
  80289a:	e8 c6 fd ff ff       	call   802665 <syscall>
  80289f:	83 c4 18             	add    $0x18,%esp
}
  8028a2:	c9                   	leave  
  8028a3:	c3                   	ret    

008028a4 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8028a4:	55                   	push   %ebp
  8028a5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8028a7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ad:	6a 00                	push   $0x0
  8028af:	6a 00                	push   $0x0
  8028b1:	6a 00                	push   $0x0
  8028b3:	52                   	push   %edx
  8028b4:	50                   	push   %eax
  8028b5:	6a 17                	push   $0x17
  8028b7:	e8 a9 fd ff ff       	call   802665 <syscall>
  8028bc:	83 c4 18             	add    $0x18,%esp
}
  8028bf:	c9                   	leave  
  8028c0:	c3                   	ret    

008028c1 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8028c1:	55                   	push   %ebp
  8028c2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8028c4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ca:	6a 00                	push   $0x0
  8028cc:	6a 00                	push   $0x0
  8028ce:	6a 00                	push   $0x0
  8028d0:	52                   	push   %edx
  8028d1:	50                   	push   %eax
  8028d2:	6a 18                	push   $0x18
  8028d4:	e8 8c fd ff ff       	call   802665 <syscall>
  8028d9:	83 c4 18             	add    $0x18,%esp
}
  8028dc:	c9                   	leave  
  8028dd:	c3                   	ret    

008028de <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8028de:	55                   	push   %ebp
  8028df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8028e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e4:	6a 00                	push   $0x0
  8028e6:	ff 75 14             	pushl  0x14(%ebp)
  8028e9:	ff 75 10             	pushl  0x10(%ebp)
  8028ec:	ff 75 0c             	pushl  0xc(%ebp)
  8028ef:	50                   	push   %eax
  8028f0:	6a 19                	push   $0x19
  8028f2:	e8 6e fd ff ff       	call   802665 <syscall>
  8028f7:	83 c4 18             	add    $0x18,%esp
}
  8028fa:	c9                   	leave  
  8028fb:	c3                   	ret    

008028fc <sys_run_env>:

void sys_run_env(int32 envId)
{
  8028fc:	55                   	push   %ebp
  8028fd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8028ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802902:	6a 00                	push   $0x0
  802904:	6a 00                	push   $0x0
  802906:	6a 00                	push   $0x0
  802908:	6a 00                	push   $0x0
  80290a:	50                   	push   %eax
  80290b:	6a 1a                	push   $0x1a
  80290d:	e8 53 fd ff ff       	call   802665 <syscall>
  802912:	83 c4 18             	add    $0x18,%esp
}
  802915:	90                   	nop
  802916:	c9                   	leave  
  802917:	c3                   	ret    

00802918 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802918:	55                   	push   %ebp
  802919:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80291b:	8b 45 08             	mov    0x8(%ebp),%eax
  80291e:	6a 00                	push   $0x0
  802920:	6a 00                	push   $0x0
  802922:	6a 00                	push   $0x0
  802924:	6a 00                	push   $0x0
  802926:	50                   	push   %eax
  802927:	6a 1b                	push   $0x1b
  802929:	e8 37 fd ff ff       	call   802665 <syscall>
  80292e:	83 c4 18             	add    $0x18,%esp
}
  802931:	c9                   	leave  
  802932:	c3                   	ret    

00802933 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802933:	55                   	push   %ebp
  802934:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802936:	6a 00                	push   $0x0
  802938:	6a 00                	push   $0x0
  80293a:	6a 00                	push   $0x0
  80293c:	6a 00                	push   $0x0
  80293e:	6a 00                	push   $0x0
  802940:	6a 05                	push   $0x5
  802942:	e8 1e fd ff ff       	call   802665 <syscall>
  802947:	83 c4 18             	add    $0x18,%esp
}
  80294a:	c9                   	leave  
  80294b:	c3                   	ret    

0080294c <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80294c:	55                   	push   %ebp
  80294d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80294f:	6a 00                	push   $0x0
  802951:	6a 00                	push   $0x0
  802953:	6a 00                	push   $0x0
  802955:	6a 00                	push   $0x0
  802957:	6a 00                	push   $0x0
  802959:	6a 06                	push   $0x6
  80295b:	e8 05 fd ff ff       	call   802665 <syscall>
  802960:	83 c4 18             	add    $0x18,%esp
}
  802963:	c9                   	leave  
  802964:	c3                   	ret    

00802965 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802965:	55                   	push   %ebp
  802966:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802968:	6a 00                	push   $0x0
  80296a:	6a 00                	push   $0x0
  80296c:	6a 00                	push   $0x0
  80296e:	6a 00                	push   $0x0
  802970:	6a 00                	push   $0x0
  802972:	6a 07                	push   $0x7
  802974:	e8 ec fc ff ff       	call   802665 <syscall>
  802979:	83 c4 18             	add    $0x18,%esp
}
  80297c:	c9                   	leave  
  80297d:	c3                   	ret    

0080297e <sys_exit_env>:


void sys_exit_env(void)
{
  80297e:	55                   	push   %ebp
  80297f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802981:	6a 00                	push   $0x0
  802983:	6a 00                	push   $0x0
  802985:	6a 00                	push   $0x0
  802987:	6a 00                	push   $0x0
  802989:	6a 00                	push   $0x0
  80298b:	6a 1c                	push   $0x1c
  80298d:	e8 d3 fc ff ff       	call   802665 <syscall>
  802992:	83 c4 18             	add    $0x18,%esp
}
  802995:	90                   	nop
  802996:	c9                   	leave  
  802997:	c3                   	ret    

00802998 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802998:	55                   	push   %ebp
  802999:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80299b:	6a 00                	push   $0x0
  80299d:	6a 00                	push   $0x0
  80299f:	ff 75 10             	pushl  0x10(%ebp)
  8029a2:	ff 75 0c             	pushl  0xc(%ebp)
  8029a5:	ff 75 08             	pushl  0x8(%ebp)
  8029a8:	6a 13                	push   $0x13
  8029aa:	e8 b6 fc ff ff       	call   802665 <syscall>
  8029af:	83 c4 18             	add    $0x18,%esp
	return ;
  8029b2:	90                   	nop
}
  8029b3:	c9                   	leave  
  8029b4:	c3                   	ret    

008029b5 <sys_rcr2>:
uint32 sys_rcr2()
{
  8029b5:	55                   	push   %ebp
  8029b6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8029b8:	6a 00                	push   $0x0
  8029ba:	6a 00                	push   $0x0
  8029bc:	6a 00                	push   $0x0
  8029be:	6a 00                	push   $0x0
  8029c0:	6a 00                	push   $0x0
  8029c2:	6a 1e                	push   $0x1e
  8029c4:	e8 9c fc ff ff       	call   802665 <syscall>
  8029c9:	83 c4 18             	add    $0x18,%esp
}
  8029cc:	c9                   	leave  
  8029cd:	c3                   	ret    

008029ce <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8029ce:	55                   	push   %ebp
  8029cf:	89 e5                	mov    %esp,%ebp
  8029d1:	83 ec 04             	sub    $0x4,%esp
  8029d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8029d7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8029da:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8029de:	6a 00                	push   $0x0
  8029e0:	6a 00                	push   $0x0
  8029e2:	6a 00                	push   $0x0
  8029e4:	6a 00                	push   $0x0
  8029e6:	50                   	push   %eax
  8029e7:	6a 1f                	push   $0x1f
  8029e9:	e8 77 fc ff ff       	call   802665 <syscall>
  8029ee:	83 c4 18             	add    $0x18,%esp
	return ;
  8029f1:	90                   	nop
}
  8029f2:	c9                   	leave  
  8029f3:	c3                   	ret    

008029f4 <rsttst>:
void rsttst()
{
  8029f4:	55                   	push   %ebp
  8029f5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8029f7:	6a 00                	push   $0x0
  8029f9:	6a 00                	push   $0x0
  8029fb:	6a 00                	push   $0x0
  8029fd:	6a 00                	push   $0x0
  8029ff:	6a 00                	push   $0x0
  802a01:	6a 21                	push   $0x21
  802a03:	e8 5d fc ff ff       	call   802665 <syscall>
  802a08:	83 c4 18             	add    $0x18,%esp
	return ;
  802a0b:	90                   	nop
}
  802a0c:	c9                   	leave  
  802a0d:	c3                   	ret    

00802a0e <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802a0e:	55                   	push   %ebp
  802a0f:	89 e5                	mov    %esp,%ebp
  802a11:	83 ec 04             	sub    $0x4,%esp
  802a14:	8b 45 14             	mov    0x14(%ebp),%eax
  802a17:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802a1a:	8b 55 18             	mov    0x18(%ebp),%edx
  802a1d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802a21:	52                   	push   %edx
  802a22:	50                   	push   %eax
  802a23:	ff 75 10             	pushl  0x10(%ebp)
  802a26:	ff 75 0c             	pushl  0xc(%ebp)
  802a29:	ff 75 08             	pushl  0x8(%ebp)
  802a2c:	6a 20                	push   $0x20
  802a2e:	e8 32 fc ff ff       	call   802665 <syscall>
  802a33:	83 c4 18             	add    $0x18,%esp
	return ;
  802a36:	90                   	nop
}
  802a37:	c9                   	leave  
  802a38:	c3                   	ret    

00802a39 <chktst>:
void chktst(uint32 n)
{
  802a39:	55                   	push   %ebp
  802a3a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802a3c:	6a 00                	push   $0x0
  802a3e:	6a 00                	push   $0x0
  802a40:	6a 00                	push   $0x0
  802a42:	6a 00                	push   $0x0
  802a44:	ff 75 08             	pushl  0x8(%ebp)
  802a47:	6a 22                	push   $0x22
  802a49:	e8 17 fc ff ff       	call   802665 <syscall>
  802a4e:	83 c4 18             	add    $0x18,%esp
	return ;
  802a51:	90                   	nop
}
  802a52:	c9                   	leave  
  802a53:	c3                   	ret    

00802a54 <inctst>:

void inctst()
{
  802a54:	55                   	push   %ebp
  802a55:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802a57:	6a 00                	push   $0x0
  802a59:	6a 00                	push   $0x0
  802a5b:	6a 00                	push   $0x0
  802a5d:	6a 00                	push   $0x0
  802a5f:	6a 00                	push   $0x0
  802a61:	6a 23                	push   $0x23
  802a63:	e8 fd fb ff ff       	call   802665 <syscall>
  802a68:	83 c4 18             	add    $0x18,%esp
	return ;
  802a6b:	90                   	nop
}
  802a6c:	c9                   	leave  
  802a6d:	c3                   	ret    

00802a6e <gettst>:
uint32 gettst()
{
  802a6e:	55                   	push   %ebp
  802a6f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802a71:	6a 00                	push   $0x0
  802a73:	6a 00                	push   $0x0
  802a75:	6a 00                	push   $0x0
  802a77:	6a 00                	push   $0x0
  802a79:	6a 00                	push   $0x0
  802a7b:	6a 24                	push   $0x24
  802a7d:	e8 e3 fb ff ff       	call   802665 <syscall>
  802a82:	83 c4 18             	add    $0x18,%esp
}
  802a85:	c9                   	leave  
  802a86:	c3                   	ret    

00802a87 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802a87:	55                   	push   %ebp
  802a88:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802a8a:	6a 00                	push   $0x0
  802a8c:	6a 00                	push   $0x0
  802a8e:	6a 00                	push   $0x0
  802a90:	6a 00                	push   $0x0
  802a92:	6a 00                	push   $0x0
  802a94:	6a 25                	push   $0x25
  802a96:	e8 ca fb ff ff       	call   802665 <syscall>
  802a9b:	83 c4 18             	add    $0x18,%esp
  802a9e:	a3 48 50 90 00       	mov    %eax,0x905048
	return uheapPlaceStrategy ;
  802aa3:	a1 48 50 90 00       	mov    0x905048,%eax
}
  802aa8:	c9                   	leave  
  802aa9:	c3                   	ret    

00802aaa <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802aaa:	55                   	push   %ebp
  802aab:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802aad:	8b 45 08             	mov    0x8(%ebp),%eax
  802ab0:	a3 48 50 90 00       	mov    %eax,0x905048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802ab5:	6a 00                	push   $0x0
  802ab7:	6a 00                	push   $0x0
  802ab9:	6a 00                	push   $0x0
  802abb:	6a 00                	push   $0x0
  802abd:	ff 75 08             	pushl  0x8(%ebp)
  802ac0:	6a 26                	push   $0x26
  802ac2:	e8 9e fb ff ff       	call   802665 <syscall>
  802ac7:	83 c4 18             	add    $0x18,%esp
	return ;
  802aca:	90                   	nop
}
  802acb:	c9                   	leave  
  802acc:	c3                   	ret    

00802acd <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802acd:	55                   	push   %ebp
  802ace:	89 e5                	mov    %esp,%ebp
  802ad0:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802ad1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802ad4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802ad7:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ada:	8b 45 08             	mov    0x8(%ebp),%eax
  802add:	6a 00                	push   $0x0
  802adf:	53                   	push   %ebx
  802ae0:	51                   	push   %ecx
  802ae1:	52                   	push   %edx
  802ae2:	50                   	push   %eax
  802ae3:	6a 27                	push   $0x27
  802ae5:	e8 7b fb ff ff       	call   802665 <syscall>
  802aea:	83 c4 18             	add    $0x18,%esp
}
  802aed:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802af0:	c9                   	leave  
  802af1:	c3                   	ret    

00802af2 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802af2:	55                   	push   %ebp
  802af3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802af5:	8b 55 0c             	mov    0xc(%ebp),%edx
  802af8:	8b 45 08             	mov    0x8(%ebp),%eax
  802afb:	6a 00                	push   $0x0
  802afd:	6a 00                	push   $0x0
  802aff:	6a 00                	push   $0x0
  802b01:	52                   	push   %edx
  802b02:	50                   	push   %eax
  802b03:	6a 28                	push   $0x28
  802b05:	e8 5b fb ff ff       	call   802665 <syscall>
  802b0a:	83 c4 18             	add    $0x18,%esp
}
  802b0d:	c9                   	leave  
  802b0e:	c3                   	ret    

00802b0f <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802b0f:	55                   	push   %ebp
  802b10:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802b12:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802b15:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b18:	8b 45 08             	mov    0x8(%ebp),%eax
  802b1b:	6a 00                	push   $0x0
  802b1d:	51                   	push   %ecx
  802b1e:	ff 75 10             	pushl  0x10(%ebp)
  802b21:	52                   	push   %edx
  802b22:	50                   	push   %eax
  802b23:	6a 29                	push   $0x29
  802b25:	e8 3b fb ff ff       	call   802665 <syscall>
  802b2a:	83 c4 18             	add    $0x18,%esp
}
  802b2d:	c9                   	leave  
  802b2e:	c3                   	ret    

00802b2f <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802b2f:	55                   	push   %ebp
  802b30:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802b32:	6a 00                	push   $0x0
  802b34:	6a 00                	push   $0x0
  802b36:	ff 75 10             	pushl  0x10(%ebp)
  802b39:	ff 75 0c             	pushl  0xc(%ebp)
  802b3c:	ff 75 08             	pushl  0x8(%ebp)
  802b3f:	6a 12                	push   $0x12
  802b41:	e8 1f fb ff ff       	call   802665 <syscall>
  802b46:	83 c4 18             	add    $0x18,%esp
	return ;
  802b49:	90                   	nop
}
  802b4a:	c9                   	leave  
  802b4b:	c3                   	ret    

00802b4c <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802b4c:	55                   	push   %ebp
  802b4d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802b4f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b52:	8b 45 08             	mov    0x8(%ebp),%eax
  802b55:	6a 00                	push   $0x0
  802b57:	6a 00                	push   $0x0
  802b59:	6a 00                	push   $0x0
  802b5b:	52                   	push   %edx
  802b5c:	50                   	push   %eax
  802b5d:	6a 2a                	push   $0x2a
  802b5f:	e8 01 fb ff ff       	call   802665 <syscall>
  802b64:	83 c4 18             	add    $0x18,%esp
	return;
  802b67:	90                   	nop
}
  802b68:	c9                   	leave  
  802b69:	c3                   	ret    

00802b6a <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802b6a:	55                   	push   %ebp
  802b6b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802b6d:	6a 00                	push   $0x0
  802b6f:	6a 00                	push   $0x0
  802b71:	6a 00                	push   $0x0
  802b73:	6a 00                	push   $0x0
  802b75:	6a 00                	push   $0x0
  802b77:	6a 2b                	push   $0x2b
  802b79:	e8 e7 fa ff ff       	call   802665 <syscall>
  802b7e:	83 c4 18             	add    $0x18,%esp
}
  802b81:	c9                   	leave  
  802b82:	c3                   	ret    

00802b83 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802b83:	55                   	push   %ebp
  802b84:	89 e5                	mov    %esp,%ebp
  802b86:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802b89:	83 ec 04             	sub    $0x4,%esp
  802b8c:	68 e3 3f 80 00       	push   $0x803fe3
  802b91:	68 0a 01 00 00       	push   $0x10a
  802b96:	68 f3 3f 80 00       	push   $0x803ff3
  802b9b:	e8 b5 dc ff ff       	call   800855 <_panic>

00802ba0 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802ba0:	55                   	push   %ebp
  802ba1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802ba3:	6a 00                	push   $0x0
  802ba5:	6a 00                	push   $0x0
  802ba7:	6a 00                	push   $0x0
  802ba9:	ff 75 0c             	pushl  0xc(%ebp)
  802bac:	ff 75 08             	pushl  0x8(%ebp)
  802baf:	6a 33                	push   $0x33
  802bb1:	e8 af fa ff ff       	call   802665 <syscall>
  802bb6:	83 c4 18             	add    $0x18,%esp
	return;
  802bb9:	90                   	nop
}
  802bba:	c9                   	leave  
  802bbb:	c3                   	ret    

00802bbc <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802bbc:	55                   	push   %ebp
  802bbd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802bbf:	6a 00                	push   $0x0
  802bc1:	6a 00                	push   $0x0
  802bc3:	6a 00                	push   $0x0
  802bc5:	ff 75 0c             	pushl  0xc(%ebp)
  802bc8:	ff 75 08             	pushl  0x8(%ebp)
  802bcb:	6a 34                	push   $0x34
  802bcd:	e8 93 fa ff ff       	call   802665 <syscall>
  802bd2:	83 c4 18             	add    $0x18,%esp
	return ;
  802bd5:	90                   	nop
}
  802bd6:	c9                   	leave  
  802bd7:	c3                   	ret    

00802bd8 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802bd8:	55                   	push   %ebp
  802bd9:	89 e5                	mov    %esp,%ebp
  802bdb:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802bde:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802be5:	eb 36                	jmp    802c1d <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802be7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bea:	c1 e0 04             	shl    $0x4,%eax
  802bed:	05 60 50 90 00       	add    $0x905060,%eax
  802bf2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802bf8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bfb:	c1 e0 04             	shl    $0x4,%eax
  802bfe:	05 64 50 90 00       	add    $0x905064,%eax
  802c03:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802c09:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c0c:	c1 e0 04             	shl    $0x4,%eax
  802c0f:	05 6c 50 90 00       	add    $0x90506c,%eax
  802c14:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802c1a:	ff 45 fc             	incl   -0x4(%ebp)
  802c1d:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802c21:	7e c4                	jle    802be7 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802c23:	90                   	nop
  802c24:	c9                   	leave  
  802c25:	c3                   	ret    

00802c26 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802c26:	55                   	push   %ebp
  802c27:	89 e5                	mov    %esp,%ebp
  802c29:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802c2c:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802c33:	eb 24                	jmp    802c59 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802c35:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c38:	c1 e0 04             	shl    $0x4,%eax
  802c3b:	05 6c 50 90 00       	add    $0x90506c,%eax
  802c40:	8b 00                	mov    (%eax),%eax
  802c42:	83 ec 04             	sub    $0x4,%esp
  802c45:	50                   	push   %eax
  802c46:	ff 75 f4             	pushl  -0xc(%ebp)
  802c49:	68 04 40 80 00       	push   $0x804004
  802c4e:	e8 d0 de ff ff       	call   800b23 <cprintf>
  802c53:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802c56:	ff 45 f4             	incl   -0xc(%ebp)
  802c59:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802c5d:	7e d6                	jle    802c35 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802c5f:	90                   	nop
  802c60:	c9                   	leave  
  802c61:	c3                   	ret    

00802c62 <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  802c62:	55                   	push   %ebp
  802c63:	89 e5                	mov    %esp,%ebp
  802c65:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  802c68:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c6c:	75 07                	jne    802c75 <get_block_size+0x13>
  802c6e:	b8 00 00 00 00       	mov    $0x0,%eax
  802c73:	eb 1c                	jmp    802c91 <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802c75:	8b 45 08             	mov    0x8(%ebp),%eax
  802c78:	83 e8 0a             	sub    $0xa,%eax
  802c7b:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  802c7e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c81:	8a 00                	mov    (%eax),%al
  802c83:	0f b6 c0             	movzbl %al,%eax
  802c86:	ba 01 00 00 00       	mov    $0x1,%edx
  802c8b:	88 c1                	mov    %al,%cl
  802c8d:	d3 e2                	shl    %cl,%edx
  802c8f:	89 d0                	mov    %edx,%eax
}
  802c91:	c9                   	leave  
  802c92:	c3                   	ret    

00802c93 <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  802c93:	55                   	push   %ebp
  802c94:	89 e5                	mov    %esp,%ebp
  802c96:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  802c99:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c9d:	74 09                	je     802ca8 <alloc_block+0x15>
  802c9f:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  802ca6:	76 0a                	jbe    802cb2 <alloc_block+0x1f>
  802ca8:	b8 00 00 00 00       	mov    $0x0,%eax
  802cad:	e9 45 03 00 00       	jmp    802ff7 <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  802cb2:	8b 45 08             	mov    0x8(%ebp),%eax
  802cb5:	83 c0 0a             	add    $0xa,%eax
  802cb8:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802cbb:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  802cbf:	eb 1b                	jmp    802cdc <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802cc1:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802cc5:	ba 01 00 00 00       	mov    $0x1,%edx
  802cca:	88 c1                	mov    %al,%cl
  802ccc:	d3 e2                	shl    %cl,%edx
  802cce:	89 d0                	mov    %edx,%eax
  802cd0:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802cd3:	73 0f                	jae    802ce4 <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802cd5:	8a 45 f7             	mov    -0x9(%ebp),%al
  802cd8:	40                   	inc    %eax
  802cd9:	88 45 f7             	mov    %al,-0x9(%ebp)
  802cdc:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802ce0:	76 df                	jbe    802cc1 <alloc_block+0x2e>
  802ce2:	eb 01                	jmp    802ce5 <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802ce4:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  802ce5:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802ce9:	76 0a                	jbe    802cf5 <alloc_block+0x62>
  802ceb:	b8 00 00 00 00       	mov    $0x0,%eax
  802cf0:	e9 02 03 00 00       	jmp    802ff7 <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802cf5:	8a 45 f7             	mov    -0x9(%ebp),%al
  802cf8:	88 45 f6             	mov    %al,-0xa(%ebp)
  802cfb:	eb 19                	jmp    802d16 <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802cfd:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802d01:	c1 e0 04             	shl    $0x4,%eax
  802d04:	05 60 50 90 00       	add    $0x905060,%eax
  802d09:	8b 00                	mov    (%eax),%eax
  802d0b:	85 c0                	test   %eax,%eax
  802d0d:	75 0f                	jne    802d1e <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802d0f:	8a 45 f6             	mov    -0xa(%ebp),%al
  802d12:	40                   	inc    %eax
  802d13:	88 45 f6             	mov    %al,-0xa(%ebp)
  802d16:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802d1a:	76 e1                	jbe    802cfd <alloc_block+0x6a>
  802d1c:	eb 01                	jmp    802d1f <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802d1e:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  802d1f:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802d23:	0f 86 0b 01 00 00    	jbe    802e34 <alloc_block+0x1a1>
		void *page =create_buddy_space();
  802d29:	e8 19 ed ff ff       	call   801a47 <create_buddy_space>
  802d2e:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  802d31:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802d35:	75 0a                	jne    802d41 <alloc_block+0xae>
  802d37:	b8 00 00 00 00       	mov    $0x0,%eax
  802d3c:	e9 b6 02 00 00       	jmp    802ff7 <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  802d41:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d44:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  802d47:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d4a:	05 00 08 00 00       	add    $0x800,%eax
  802d4f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  802d52:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d55:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  802d58:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d5b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  802d5f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d62:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  802d65:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d68:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  802d6c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802d70:	75 14                	jne    802d86 <alloc_block+0xf3>
  802d72:	83 ec 04             	sub    $0x4,%esp
  802d75:	68 14 40 80 00       	push   $0x804014
  802d7a:	6a 55                	push   $0x55
  802d7c:	68 37 40 80 00       	push   $0x804037
  802d81:	e8 cf da ff ff       	call   800855 <_panic>
  802d86:	8b 15 10 51 90 00    	mov    0x905110,%edx
  802d8c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d8f:	89 50 02             	mov    %edx,0x2(%eax)
  802d92:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d95:	8b 40 02             	mov    0x2(%eax),%eax
  802d98:	85 c0                	test   %eax,%eax
  802d9a:	74 0d                	je     802da9 <alloc_block+0x116>
  802d9c:	a1 10 51 90 00       	mov    0x905110,%eax
  802da1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802da4:	89 50 06             	mov    %edx,0x6(%eax)
  802da7:	eb 08                	jmp    802db1 <alloc_block+0x11e>
  802da9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dac:	a3 14 51 90 00       	mov    %eax,0x905114
  802db1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802db4:	a3 10 51 90 00       	mov    %eax,0x905110
  802db9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dbc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dc3:	a1 1c 51 90 00       	mov    0x90511c,%eax
  802dc8:	40                   	inc    %eax
  802dc9:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  802dce:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802dd2:	75 14                	jne    802de8 <alloc_block+0x155>
  802dd4:	83 ec 04             	sub    $0x4,%esp
  802dd7:	68 14 40 80 00       	push   $0x804014
  802ddc:	6a 56                	push   $0x56
  802dde:	68 37 40 80 00       	push   $0x804037
  802de3:	e8 6d da ff ff       	call   800855 <_panic>
  802de8:	8b 15 10 51 90 00    	mov    0x905110,%edx
  802dee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802df1:	89 50 02             	mov    %edx,0x2(%eax)
  802df4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802df7:	8b 40 02             	mov    0x2(%eax),%eax
  802dfa:	85 c0                	test   %eax,%eax
  802dfc:	74 0d                	je     802e0b <alloc_block+0x178>
  802dfe:	a1 10 51 90 00       	mov    0x905110,%eax
  802e03:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802e06:	89 50 06             	mov    %edx,0x6(%eax)
  802e09:	eb 08                	jmp    802e13 <alloc_block+0x180>
  802e0b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802e0e:	a3 14 51 90 00       	mov    %eax,0x905114
  802e13:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802e16:	a3 10 51 90 00       	mov    %eax,0x905110
  802e1b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802e1e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e25:	a1 1c 51 90 00       	mov    0x90511c,%eax
  802e2a:	40                   	inc    %eax
  802e2b:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  802e30:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  802e34:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802e38:	c1 e0 04             	shl    $0x4,%eax
  802e3b:	05 60 50 90 00       	add    $0x905060,%eax
  802e40:	8b 00                	mov    (%eax),%eax
  802e42:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  802e45:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802e49:	75 14                	jne    802e5f <alloc_block+0x1cc>
  802e4b:	83 ec 04             	sub    $0x4,%esp
  802e4e:	68 4f 40 80 00       	push   $0x80404f
  802e53:	6a 5a                	push   $0x5a
  802e55:	68 37 40 80 00       	push   $0x804037
  802e5a:	e8 f6 d9 ff ff       	call   800855 <_panic>
  802e5f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e62:	8b 40 02             	mov    0x2(%eax),%eax
  802e65:	85 c0                	test   %eax,%eax
  802e67:	74 11                	je     802e7a <alloc_block+0x1e7>
  802e69:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e6c:	8b 40 02             	mov    0x2(%eax),%eax
  802e6f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802e72:	8b 52 06             	mov    0x6(%edx),%edx
  802e75:	89 50 06             	mov    %edx,0x6(%eax)
  802e78:	eb 15                	jmp    802e8f <alloc_block+0x1fc>
  802e7a:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802e7e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e81:	8b 40 06             	mov    0x6(%eax),%eax
  802e84:	c1 e2 04             	shl    $0x4,%edx
  802e87:	81 c2 64 50 90 00    	add    $0x905064,%edx
  802e8d:	89 02                	mov    %eax,(%edx)
  802e8f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e92:	8b 40 06             	mov    0x6(%eax),%eax
  802e95:	85 c0                	test   %eax,%eax
  802e97:	74 11                	je     802eaa <alloc_block+0x217>
  802e99:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e9c:	8b 40 06             	mov    0x6(%eax),%eax
  802e9f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802ea2:	8b 52 02             	mov    0x2(%edx),%edx
  802ea5:	89 50 02             	mov    %edx,0x2(%eax)
  802ea8:	eb 15                	jmp    802ebf <alloc_block+0x22c>
  802eaa:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802eae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eb1:	8b 40 02             	mov    0x2(%eax),%eax
  802eb4:	c1 e2 04             	shl    $0x4,%edx
  802eb7:	81 c2 60 50 90 00    	add    $0x905060,%edx
  802ebd:	89 02                	mov    %eax,(%edx)
  802ebf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ec2:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ec9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ecc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ed3:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802ed7:	89 c2                	mov    %eax,%edx
  802ed9:	c1 e2 04             	shl    $0x4,%edx
  802edc:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  802ee2:	8b 12                	mov    (%edx),%edx
  802ee4:	4a                   	dec    %edx
  802ee5:	c1 e0 04             	shl    $0x4,%eax
  802ee8:	05 6c 50 90 00       	add    $0x90506c,%eax
  802eed:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  802eef:	e9 e2 00 00 00       	jmp    802fd6 <alloc_block+0x343>
		foundLevel--;
  802ef4:	8a 45 f6             	mov    -0xa(%ebp),%al
  802ef7:	48                   	dec    %eax
  802ef8:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  802efb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802efe:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  802f01:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802f05:	ba 01 00 00 00       	mov    $0x1,%edx
  802f0a:	88 c1                	mov    %al,%cl
  802f0c:	d3 e2                	shl    %cl,%edx
  802f0e:	89 d0                	mov    %edx,%eax
  802f10:	89 c2                	mov    %eax,%edx
  802f12:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f15:	01 d0                	add    %edx,%eax
  802f17:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  802f1a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802f1d:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802f20:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  802f22:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802f25:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  802f29:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802f2c:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802f2f:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  802f31:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802f34:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  802f38:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  802f3c:	75 14                	jne    802f52 <alloc_block+0x2bf>
  802f3e:	83 ec 04             	sub    $0x4,%esp
  802f41:	68 14 40 80 00       	push   $0x804014
  802f46:	6a 63                	push   $0x63
  802f48:	68 37 40 80 00       	push   $0x804037
  802f4d:	e8 03 d9 ff ff       	call   800855 <_panic>
  802f52:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802f56:	c1 e0 04             	shl    $0x4,%eax
  802f59:	05 60 50 90 00       	add    $0x905060,%eax
  802f5e:	8b 10                	mov    (%eax),%edx
  802f60:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802f63:	89 50 02             	mov    %edx,0x2(%eax)
  802f66:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802f69:	8b 40 02             	mov    0x2(%eax),%eax
  802f6c:	85 c0                	test   %eax,%eax
  802f6e:	74 16                	je     802f86 <alloc_block+0x2f3>
  802f70:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802f74:	c1 e0 04             	shl    $0x4,%eax
  802f77:	05 60 50 90 00       	add    $0x905060,%eax
  802f7c:	8b 00                	mov    (%eax),%eax
  802f7e:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802f81:	89 50 06             	mov    %edx,0x6(%eax)
  802f84:	eb 12                	jmp    802f98 <alloc_block+0x305>
  802f86:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802f8a:	c1 e0 04             	shl    $0x4,%eax
  802f8d:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  802f93:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802f96:	89 02                	mov    %eax,(%edx)
  802f98:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802f9c:	c1 e0 04             	shl    $0x4,%eax
  802f9f:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  802fa5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802fa8:	89 02                	mov    %eax,(%edx)
  802faa:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802fad:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fb4:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802fb8:	89 c2                	mov    %eax,%edx
  802fba:	c1 e2 04             	shl    $0x4,%edx
  802fbd:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  802fc3:	8b 12                	mov    (%edx),%edx
  802fc5:	42                   	inc    %edx
  802fc6:	c1 e0 04             	shl    $0x4,%eax
  802fc9:	05 6c 50 90 00       	add    $0x90506c,%eax
  802fce:	89 10                	mov    %edx,(%eax)
	    block =left;
  802fd0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802fd3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  802fd6:	8a 45 f6             	mov    -0xa(%ebp),%al
  802fd9:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802fdc:	0f 87 12 ff ff ff    	ja     802ef4 <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  802fe2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fe5:	8a 55 f7             	mov    -0x9(%ebp),%dl
  802fe8:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  802fea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fed:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  802ff1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ff4:	83 c0 0a             	add    $0xa,%eax
}
  802ff7:	c9                   	leave  
  802ff8:	c3                   	ret    

00802ff9 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  802ff9:	55                   	push   %ebp
  802ffa:	89 e5                	mov    %esp,%ebp
  802ffc:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802fff:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803003:	0f 84 3c 02 00 00    	je     803245 <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  803009:	8b 45 08             	mov    0x8(%ebp),%eax
  80300c:	83 e8 0a             	sub    $0xa,%eax
  80300f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  803012:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803015:	8a 40 01             	mov    0x1(%eax),%al
  803018:	3c 01                	cmp    $0x1,%al
  80301a:	0f 84 28 02 00 00    	je     803248 <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  803020:	e9 5b 01 00 00       	jmp    803180 <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  803025:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803028:	8a 00                	mov    (%eax),%al
  80302a:	0f b6 c0             	movzbl %al,%eax
  80302d:	ba 01 00 00 00       	mov    $0x1,%edx
  803032:	88 c1                	mov    %al,%cl
  803034:	d3 e2                	shl    %cl,%edx
  803036:	89 d0                	mov    %edx,%eax
  803038:	89 c2                	mov    %eax,%edx
  80303a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80303d:	31 d0                	xor    %edx,%eax
  80303f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  803042:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803045:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  803048:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80304b:	8a 40 01             	mov    0x1(%eax),%al
  80304e:	84 c0                	test   %al,%al
  803050:	0f 84 37 01 00 00    	je     80318d <free_block+0x194>
  803056:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803059:	8a 10                	mov    (%eax),%dl
  80305b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80305e:	8a 00                	mov    (%eax),%al
  803060:	38 c2                	cmp    %al,%dl
  803062:	0f 85 25 01 00 00    	jne    80318d <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  803068:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80306c:	75 14                	jne    803082 <free_block+0x89>
  80306e:	83 ec 04             	sub    $0x4,%esp
  803071:	68 4f 40 80 00       	push   $0x80404f
  803076:	6a 7a                	push   $0x7a
  803078:	68 37 40 80 00       	push   $0x804037
  80307d:	e8 d3 d7 ff ff       	call   800855 <_panic>
  803082:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803085:	8b 40 02             	mov    0x2(%eax),%eax
  803088:	85 c0                	test   %eax,%eax
  80308a:	74 11                	je     80309d <free_block+0xa4>
  80308c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80308f:	8b 40 02             	mov    0x2(%eax),%eax
  803092:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803095:	8b 52 06             	mov    0x6(%edx),%edx
  803098:	89 50 06             	mov    %edx,0x6(%eax)
  80309b:	eb 19                	jmp    8030b6 <free_block+0xbd>
  80309d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030a0:	8a 00                	mov    (%eax),%al
  8030a2:	0f b6 d0             	movzbl %al,%edx
  8030a5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030a8:	8b 40 06             	mov    0x6(%eax),%eax
  8030ab:	c1 e2 04             	shl    $0x4,%edx
  8030ae:	81 c2 64 50 90 00    	add    $0x905064,%edx
  8030b4:	89 02                	mov    %eax,(%edx)
  8030b6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030b9:	8b 40 06             	mov    0x6(%eax),%eax
  8030bc:	85 c0                	test   %eax,%eax
  8030be:	74 11                	je     8030d1 <free_block+0xd8>
  8030c0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030c3:	8b 40 06             	mov    0x6(%eax),%eax
  8030c6:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8030c9:	8b 52 02             	mov    0x2(%edx),%edx
  8030cc:	89 50 02             	mov    %edx,0x2(%eax)
  8030cf:	eb 19                	jmp    8030ea <free_block+0xf1>
  8030d1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030d4:	8a 00                	mov    (%eax),%al
  8030d6:	0f b6 d0             	movzbl %al,%edx
  8030d9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030dc:	8b 40 02             	mov    0x2(%eax),%eax
  8030df:	c1 e2 04             	shl    $0x4,%edx
  8030e2:	81 c2 60 50 90 00    	add    $0x905060,%edx
  8030e8:	89 02                	mov    %eax,(%edx)
  8030ea:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030ed:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8030f4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030f7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803101:	8a 00                	mov    (%eax),%al
  803103:	0f b6 c0             	movzbl %al,%eax
  803106:	89 c2                	mov    %eax,%edx
  803108:	c1 e2 04             	shl    $0x4,%edx
  80310b:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803111:	8b 12                	mov    (%edx),%edx
  803113:	4a                   	dec    %edx
  803114:	c1 e0 04             	shl    $0x4,%eax
  803117:	05 6c 50 90 00       	add    $0x90506c,%eax
  80311c:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  80311e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803121:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803124:	39 c2                	cmp    %eax,%edx
  803126:	73 15                	jae    80313d <free_block+0x144>
			block->level =0;
  803128:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80312b:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  80312e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803131:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  803135:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803138:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80313b:	eb 0d                	jmp    80314a <free_block+0x151>
		} else {
			buddy->level =0;
  80313d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803140:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  803143:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803146:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  80314a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80314d:	8a 00                	mov    (%eax),%al
  80314f:	3c 0b                	cmp    $0xb,%al
  803151:	75 20                	jne    803173 <free_block+0x17a>
			block->level =0;
  803153:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803156:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  803159:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80315c:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  803160:	83 ec 0c             	sub    $0xc,%esp
  803163:	ff 75 f4             	pushl  -0xc(%ebp)
  803166:	e8 23 e9 ff ff       	call   801a8e <delete_buddy_space>
  80316b:	83 c4 10             	add    $0x10,%esp
			return;
  80316e:	e9 d6 00 00 00       	jmp    803249 <free_block+0x250>
		}
		block->level++;
  803173:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803176:	8a 00                	mov    (%eax),%al
  803178:	8d 50 01             	lea    0x1(%eax),%edx
  80317b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80317e:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  803180:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803183:	8a 00                	mov    (%eax),%al
  803185:	3c 0b                	cmp    $0xb,%al
  803187:	0f 86 98 fe ff ff    	jbe    803025 <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  80318d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803190:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  803194:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803198:	75 17                	jne    8031b1 <free_block+0x1b8>
  80319a:	83 ec 04             	sub    $0x4,%esp
  80319d:	68 70 40 80 00       	push   $0x804070
  8031a2:	68 8c 00 00 00       	push   $0x8c
  8031a7:	68 37 40 80 00       	push   $0x804037
  8031ac:	e8 a4 d6 ff ff       	call   800855 <_panic>
  8031b1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031b4:	8a 00                	mov    (%eax),%al
  8031b6:	0f b6 c0             	movzbl %al,%eax
  8031b9:	c1 e0 04             	shl    $0x4,%eax
  8031bc:	05 64 50 90 00       	add    $0x905064,%eax
  8031c1:	8b 10                	mov    (%eax),%edx
  8031c3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031c6:	89 50 06             	mov    %edx,0x6(%eax)
  8031c9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031cc:	8b 40 06             	mov    0x6(%eax),%eax
  8031cf:	85 c0                	test   %eax,%eax
  8031d1:	74 1a                	je     8031ed <free_block+0x1f4>
  8031d3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031d6:	8a 00                	mov    (%eax),%al
  8031d8:	0f b6 c0             	movzbl %al,%eax
  8031db:	c1 e0 04             	shl    $0x4,%eax
  8031de:	05 64 50 90 00       	add    $0x905064,%eax
  8031e3:	8b 00                	mov    (%eax),%eax
  8031e5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8031e8:	89 50 02             	mov    %edx,0x2(%eax)
  8031eb:	eb 16                	jmp    803203 <free_block+0x20a>
  8031ed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031f0:	8a 00                	mov    (%eax),%al
  8031f2:	0f b6 c0             	movzbl %al,%eax
  8031f5:	c1 e0 04             	shl    $0x4,%eax
  8031f8:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  8031fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803201:	89 02                	mov    %eax,(%edx)
  803203:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803206:	8a 00                	mov    (%eax),%al
  803208:	0f b6 c0             	movzbl %al,%eax
  80320b:	c1 e0 04             	shl    $0x4,%eax
  80320e:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  803214:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803217:	89 02                	mov    %eax,(%edx)
  803219:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80321c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803223:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803226:	8a 00                	mov    (%eax),%al
  803228:	0f b6 c0             	movzbl %al,%eax
  80322b:	89 c2                	mov    %eax,%edx
  80322d:	c1 e2 04             	shl    $0x4,%edx
  803230:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803236:	8b 12                	mov    (%edx),%edx
  803238:	42                   	inc    %edx
  803239:	c1 e0 04             	shl    $0x4,%eax
  80323c:	05 6c 50 90 00       	add    $0x90506c,%eax
  803241:	89 10                	mov    %edx,(%eax)
  803243:	eb 04                	jmp    803249 <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  803245:	90                   	nop
  803246:	eb 01                	jmp    803249 <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  803248:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  803249:	c9                   	leave  
  80324a:	c3                   	ret    

0080324b <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  80324b:	55                   	push   %ebp
  80324c:	89 e5                	mov    %esp,%ebp
  80324e:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  803251:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803255:	75 13                	jne    80326a <realloc_block+0x1f>
  803257:	83 ec 0c             	sub    $0xc,%esp
  80325a:	ff 75 0c             	pushl  0xc(%ebp)
  80325d:	e8 31 fa ff ff       	call   802c93 <alloc_block>
  803262:	83 c4 10             	add    $0x10,%esp
  803265:	e9 cb 01 00 00       	jmp    803435 <realloc_block+0x1ea>
	if (newSize == 0) {
  80326a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80326e:	75 18                	jne    803288 <realloc_block+0x3d>
		free_block(va);
  803270:	83 ec 0c             	sub    $0xc,%esp
  803273:	ff 75 08             	pushl  0x8(%ebp)
  803276:	e8 7e fd ff ff       	call   802ff9 <free_block>
  80327b:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80327e:	b8 00 00 00 00       	mov    $0x0,%eax
  803283:	e9 ad 01 00 00       	jmp    803435 <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  803288:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  80328f:	76 0a                	jbe    80329b <realloc_block+0x50>
  803291:	b8 00 00 00 00       	mov    $0x0,%eax
  803296:	e9 9a 01 00 00       	jmp    803435 <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  80329b:	8b 45 08             	mov    0x8(%ebp),%eax
  80329e:	83 e8 0a             	sub    $0xa,%eax
  8032a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  8032a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032a7:	83 c0 0a             	add    $0xa,%eax
  8032aa:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  8032ad:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  8032b1:	eb 07                	jmp    8032ba <realloc_block+0x6f>
  8032b3:	8a 45 f7             	mov    -0x9(%ebp),%al
  8032b6:	40                   	inc    %eax
  8032b7:	88 45 f7             	mov    %al,-0x9(%ebp)
  8032ba:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  8032be:	ba 01 00 00 00       	mov    $0x1,%edx
  8032c3:	88 c1                	mov    %al,%cl
  8032c5:	d3 e2                	shl    %cl,%edx
  8032c7:	89 d0                	mov    %edx,%eax
  8032c9:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8032cc:	72 e5                	jb     8032b3 <realloc_block+0x68>
	if (newLevel <= block->level) {
  8032ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032d1:	8a 00                	mov    (%eax),%al
  8032d3:	3a 45 f7             	cmp    -0x9(%ebp),%al
  8032d6:	0f 82 02 01 00 00    	jb     8033de <realloc_block+0x193>
		while (block->level > newLevel) {
  8032dc:	e9 ea 00 00 00       	jmp    8033cb <realloc_block+0x180>
			block->level--;
  8032e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032e4:	8a 00                	mov    (%eax),%al
  8032e6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8032e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032ec:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  8032ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032f1:	8a 00                	mov    (%eax),%al
  8032f3:	0f b6 c0             	movzbl %al,%eax
  8032f6:	ba 01 00 00 00       	mov    $0x1,%edx
  8032fb:	88 c1                	mov    %al,%cl
  8032fd:	d3 e2                	shl    %cl,%edx
  8032ff:	89 d0                	mov    %edx,%eax
  803301:	89 c2                	mov    %eax,%edx
  803303:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803306:	01 d0                	add    %edx,%eax
  803308:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  80330b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80330e:	8a 10                	mov    (%eax),%dl
  803310:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803313:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  803315:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803318:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  80331c:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803320:	75 17                	jne    803339 <realloc_block+0xee>
  803322:	83 ec 04             	sub    $0x4,%esp
  803325:	68 14 40 80 00       	push   $0x804014
  80332a:	68 ab 00 00 00       	push   $0xab
  80332f:	68 37 40 80 00       	push   $0x804037
  803334:	e8 1c d5 ff ff       	call   800855 <_panic>
  803339:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80333c:	8a 00                	mov    (%eax),%al
  80333e:	0f b6 c0             	movzbl %al,%eax
  803341:	c1 e0 04             	shl    $0x4,%eax
  803344:	05 60 50 90 00       	add    $0x905060,%eax
  803349:	8b 10                	mov    (%eax),%edx
  80334b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80334e:	89 50 02             	mov    %edx,0x2(%eax)
  803351:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803354:	8b 40 02             	mov    0x2(%eax),%eax
  803357:	85 c0                	test   %eax,%eax
  803359:	74 1a                	je     803375 <realloc_block+0x12a>
  80335b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80335e:	8a 00                	mov    (%eax),%al
  803360:	0f b6 c0             	movzbl %al,%eax
  803363:	c1 e0 04             	shl    $0x4,%eax
  803366:	05 60 50 90 00       	add    $0x905060,%eax
  80336b:	8b 00                	mov    (%eax),%eax
  80336d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803370:	89 50 06             	mov    %edx,0x6(%eax)
  803373:	eb 16                	jmp    80338b <realloc_block+0x140>
  803375:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803378:	8a 00                	mov    (%eax),%al
  80337a:	0f b6 c0             	movzbl %al,%eax
  80337d:	c1 e0 04             	shl    $0x4,%eax
  803380:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  803386:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803389:	89 02                	mov    %eax,(%edx)
  80338b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80338e:	8a 00                	mov    (%eax),%al
  803390:	0f b6 c0             	movzbl %al,%eax
  803393:	c1 e0 04             	shl    $0x4,%eax
  803396:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  80339c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80339f:	89 02                	mov    %eax,(%edx)
  8033a1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033a4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8033ab:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033ae:	8a 00                	mov    (%eax),%al
  8033b0:	0f b6 c0             	movzbl %al,%eax
  8033b3:	89 c2                	mov    %eax,%edx
  8033b5:	c1 e2 04             	shl    $0x4,%edx
  8033b8:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  8033be:	8b 12                	mov    (%edx),%edx
  8033c0:	42                   	inc    %edx
  8033c1:	c1 e0 04             	shl    $0x4,%eax
  8033c4:	05 6c 50 90 00       	add    $0x90506c,%eax
  8033c9:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  8033cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033ce:	8a 00                	mov    (%eax),%al
  8033d0:	3a 45 f7             	cmp    -0x9(%ebp),%al
  8033d3:	0f 87 08 ff ff ff    	ja     8032e1 <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  8033d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8033dc:	eb 57                	jmp    803435 <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  8033de:	83 ec 0c             	sub    $0xc,%esp
  8033e1:	ff 75 0c             	pushl  0xc(%ebp)
  8033e4:	e8 aa f8 ff ff       	call   802c93 <alloc_block>
  8033e9:	83 c4 10             	add    $0x10,%esp
  8033ec:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  8033ef:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8033f3:	75 07                	jne    8033fc <realloc_block+0x1b1>
  8033f5:	b8 00 00 00 00       	mov    $0x0,%eax
  8033fa:	eb 39                	jmp    803435 <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  8033fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033ff:	8a 00                	mov    (%eax),%al
  803401:	0f b6 c0             	movzbl %al,%eax
  803404:	ba 01 00 00 00       	mov    $0x1,%edx
  803409:	88 c1                	mov    %al,%cl
  80340b:	d3 e2                	shl    %cl,%edx
  80340d:	89 d0                	mov    %edx,%eax
  80340f:	83 e8 0a             	sub    $0xa,%eax
  803412:	83 ec 04             	sub    $0x4,%esp
  803415:	50                   	push   %eax
  803416:	ff 75 08             	pushl  0x8(%ebp)
  803419:	ff 75 e4             	pushl  -0x1c(%ebp)
  80341c:	e8 6c e0 ff ff       	call   80148d <memcpy>
  803421:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  803424:	83 ec 0c             	sub    $0xc,%esp
  803427:	ff 75 08             	pushl  0x8(%ebp)
  80342a:	e8 ca fb ff ff       	call   802ff9 <free_block>
  80342f:	83 c4 10             	add    $0x10,%esp
	return newVA;
  803432:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  803435:	c9                   	leave  
  803436:	c3                   	ret    
  803437:	90                   	nop

00803438 <__udivdi3>:
  803438:	55                   	push   %ebp
  803439:	57                   	push   %edi
  80343a:	56                   	push   %esi
  80343b:	53                   	push   %ebx
  80343c:	83 ec 1c             	sub    $0x1c,%esp
  80343f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803443:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803447:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80344b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80344f:	89 ca                	mov    %ecx,%edx
  803451:	89 f8                	mov    %edi,%eax
  803453:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803457:	85 f6                	test   %esi,%esi
  803459:	75 2d                	jne    803488 <__udivdi3+0x50>
  80345b:	39 cf                	cmp    %ecx,%edi
  80345d:	77 65                	ja     8034c4 <__udivdi3+0x8c>
  80345f:	89 fd                	mov    %edi,%ebp
  803461:	85 ff                	test   %edi,%edi
  803463:	75 0b                	jne    803470 <__udivdi3+0x38>
  803465:	b8 01 00 00 00       	mov    $0x1,%eax
  80346a:	31 d2                	xor    %edx,%edx
  80346c:	f7 f7                	div    %edi
  80346e:	89 c5                	mov    %eax,%ebp
  803470:	31 d2                	xor    %edx,%edx
  803472:	89 c8                	mov    %ecx,%eax
  803474:	f7 f5                	div    %ebp
  803476:	89 c1                	mov    %eax,%ecx
  803478:	89 d8                	mov    %ebx,%eax
  80347a:	f7 f5                	div    %ebp
  80347c:	89 cf                	mov    %ecx,%edi
  80347e:	89 fa                	mov    %edi,%edx
  803480:	83 c4 1c             	add    $0x1c,%esp
  803483:	5b                   	pop    %ebx
  803484:	5e                   	pop    %esi
  803485:	5f                   	pop    %edi
  803486:	5d                   	pop    %ebp
  803487:	c3                   	ret    
  803488:	39 ce                	cmp    %ecx,%esi
  80348a:	77 28                	ja     8034b4 <__udivdi3+0x7c>
  80348c:	0f bd fe             	bsr    %esi,%edi
  80348f:	83 f7 1f             	xor    $0x1f,%edi
  803492:	75 40                	jne    8034d4 <__udivdi3+0x9c>
  803494:	39 ce                	cmp    %ecx,%esi
  803496:	72 0a                	jb     8034a2 <__udivdi3+0x6a>
  803498:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80349c:	0f 87 9e 00 00 00    	ja     803540 <__udivdi3+0x108>
  8034a2:	b8 01 00 00 00       	mov    $0x1,%eax
  8034a7:	89 fa                	mov    %edi,%edx
  8034a9:	83 c4 1c             	add    $0x1c,%esp
  8034ac:	5b                   	pop    %ebx
  8034ad:	5e                   	pop    %esi
  8034ae:	5f                   	pop    %edi
  8034af:	5d                   	pop    %ebp
  8034b0:	c3                   	ret    
  8034b1:	8d 76 00             	lea    0x0(%esi),%esi
  8034b4:	31 ff                	xor    %edi,%edi
  8034b6:	31 c0                	xor    %eax,%eax
  8034b8:	89 fa                	mov    %edi,%edx
  8034ba:	83 c4 1c             	add    $0x1c,%esp
  8034bd:	5b                   	pop    %ebx
  8034be:	5e                   	pop    %esi
  8034bf:	5f                   	pop    %edi
  8034c0:	5d                   	pop    %ebp
  8034c1:	c3                   	ret    
  8034c2:	66 90                	xchg   %ax,%ax
  8034c4:	89 d8                	mov    %ebx,%eax
  8034c6:	f7 f7                	div    %edi
  8034c8:	31 ff                	xor    %edi,%edi
  8034ca:	89 fa                	mov    %edi,%edx
  8034cc:	83 c4 1c             	add    $0x1c,%esp
  8034cf:	5b                   	pop    %ebx
  8034d0:	5e                   	pop    %esi
  8034d1:	5f                   	pop    %edi
  8034d2:	5d                   	pop    %ebp
  8034d3:	c3                   	ret    
  8034d4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8034d9:	89 eb                	mov    %ebp,%ebx
  8034db:	29 fb                	sub    %edi,%ebx
  8034dd:	89 f9                	mov    %edi,%ecx
  8034df:	d3 e6                	shl    %cl,%esi
  8034e1:	89 c5                	mov    %eax,%ebp
  8034e3:	88 d9                	mov    %bl,%cl
  8034e5:	d3 ed                	shr    %cl,%ebp
  8034e7:	89 e9                	mov    %ebp,%ecx
  8034e9:	09 f1                	or     %esi,%ecx
  8034eb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8034ef:	89 f9                	mov    %edi,%ecx
  8034f1:	d3 e0                	shl    %cl,%eax
  8034f3:	89 c5                	mov    %eax,%ebp
  8034f5:	89 d6                	mov    %edx,%esi
  8034f7:	88 d9                	mov    %bl,%cl
  8034f9:	d3 ee                	shr    %cl,%esi
  8034fb:	89 f9                	mov    %edi,%ecx
  8034fd:	d3 e2                	shl    %cl,%edx
  8034ff:	8b 44 24 08          	mov    0x8(%esp),%eax
  803503:	88 d9                	mov    %bl,%cl
  803505:	d3 e8                	shr    %cl,%eax
  803507:	09 c2                	or     %eax,%edx
  803509:	89 d0                	mov    %edx,%eax
  80350b:	89 f2                	mov    %esi,%edx
  80350d:	f7 74 24 0c          	divl   0xc(%esp)
  803511:	89 d6                	mov    %edx,%esi
  803513:	89 c3                	mov    %eax,%ebx
  803515:	f7 e5                	mul    %ebp
  803517:	39 d6                	cmp    %edx,%esi
  803519:	72 19                	jb     803534 <__udivdi3+0xfc>
  80351b:	74 0b                	je     803528 <__udivdi3+0xf0>
  80351d:	89 d8                	mov    %ebx,%eax
  80351f:	31 ff                	xor    %edi,%edi
  803521:	e9 58 ff ff ff       	jmp    80347e <__udivdi3+0x46>
  803526:	66 90                	xchg   %ax,%ax
  803528:	8b 54 24 08          	mov    0x8(%esp),%edx
  80352c:	89 f9                	mov    %edi,%ecx
  80352e:	d3 e2                	shl    %cl,%edx
  803530:	39 c2                	cmp    %eax,%edx
  803532:	73 e9                	jae    80351d <__udivdi3+0xe5>
  803534:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803537:	31 ff                	xor    %edi,%edi
  803539:	e9 40 ff ff ff       	jmp    80347e <__udivdi3+0x46>
  80353e:	66 90                	xchg   %ax,%ax
  803540:	31 c0                	xor    %eax,%eax
  803542:	e9 37 ff ff ff       	jmp    80347e <__udivdi3+0x46>
  803547:	90                   	nop

00803548 <__umoddi3>:
  803548:	55                   	push   %ebp
  803549:	57                   	push   %edi
  80354a:	56                   	push   %esi
  80354b:	53                   	push   %ebx
  80354c:	83 ec 1c             	sub    $0x1c,%esp
  80354f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803553:	8b 74 24 34          	mov    0x34(%esp),%esi
  803557:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80355b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80355f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803563:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803567:	89 f3                	mov    %esi,%ebx
  803569:	89 fa                	mov    %edi,%edx
  80356b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80356f:	89 34 24             	mov    %esi,(%esp)
  803572:	85 c0                	test   %eax,%eax
  803574:	75 1a                	jne    803590 <__umoddi3+0x48>
  803576:	39 f7                	cmp    %esi,%edi
  803578:	0f 86 a2 00 00 00    	jbe    803620 <__umoddi3+0xd8>
  80357e:	89 c8                	mov    %ecx,%eax
  803580:	89 f2                	mov    %esi,%edx
  803582:	f7 f7                	div    %edi
  803584:	89 d0                	mov    %edx,%eax
  803586:	31 d2                	xor    %edx,%edx
  803588:	83 c4 1c             	add    $0x1c,%esp
  80358b:	5b                   	pop    %ebx
  80358c:	5e                   	pop    %esi
  80358d:	5f                   	pop    %edi
  80358e:	5d                   	pop    %ebp
  80358f:	c3                   	ret    
  803590:	39 f0                	cmp    %esi,%eax
  803592:	0f 87 ac 00 00 00    	ja     803644 <__umoddi3+0xfc>
  803598:	0f bd e8             	bsr    %eax,%ebp
  80359b:	83 f5 1f             	xor    $0x1f,%ebp
  80359e:	0f 84 ac 00 00 00    	je     803650 <__umoddi3+0x108>
  8035a4:	bf 20 00 00 00       	mov    $0x20,%edi
  8035a9:	29 ef                	sub    %ebp,%edi
  8035ab:	89 fe                	mov    %edi,%esi
  8035ad:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8035b1:	89 e9                	mov    %ebp,%ecx
  8035b3:	d3 e0                	shl    %cl,%eax
  8035b5:	89 d7                	mov    %edx,%edi
  8035b7:	89 f1                	mov    %esi,%ecx
  8035b9:	d3 ef                	shr    %cl,%edi
  8035bb:	09 c7                	or     %eax,%edi
  8035bd:	89 e9                	mov    %ebp,%ecx
  8035bf:	d3 e2                	shl    %cl,%edx
  8035c1:	89 14 24             	mov    %edx,(%esp)
  8035c4:	89 d8                	mov    %ebx,%eax
  8035c6:	d3 e0                	shl    %cl,%eax
  8035c8:	89 c2                	mov    %eax,%edx
  8035ca:	8b 44 24 08          	mov    0x8(%esp),%eax
  8035ce:	d3 e0                	shl    %cl,%eax
  8035d0:	89 44 24 04          	mov    %eax,0x4(%esp)
  8035d4:	8b 44 24 08          	mov    0x8(%esp),%eax
  8035d8:	89 f1                	mov    %esi,%ecx
  8035da:	d3 e8                	shr    %cl,%eax
  8035dc:	09 d0                	or     %edx,%eax
  8035de:	d3 eb                	shr    %cl,%ebx
  8035e0:	89 da                	mov    %ebx,%edx
  8035e2:	f7 f7                	div    %edi
  8035e4:	89 d3                	mov    %edx,%ebx
  8035e6:	f7 24 24             	mull   (%esp)
  8035e9:	89 c6                	mov    %eax,%esi
  8035eb:	89 d1                	mov    %edx,%ecx
  8035ed:	39 d3                	cmp    %edx,%ebx
  8035ef:	0f 82 87 00 00 00    	jb     80367c <__umoddi3+0x134>
  8035f5:	0f 84 91 00 00 00    	je     80368c <__umoddi3+0x144>
  8035fb:	8b 54 24 04          	mov    0x4(%esp),%edx
  8035ff:	29 f2                	sub    %esi,%edx
  803601:	19 cb                	sbb    %ecx,%ebx
  803603:	89 d8                	mov    %ebx,%eax
  803605:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803609:	d3 e0                	shl    %cl,%eax
  80360b:	89 e9                	mov    %ebp,%ecx
  80360d:	d3 ea                	shr    %cl,%edx
  80360f:	09 d0                	or     %edx,%eax
  803611:	89 e9                	mov    %ebp,%ecx
  803613:	d3 eb                	shr    %cl,%ebx
  803615:	89 da                	mov    %ebx,%edx
  803617:	83 c4 1c             	add    $0x1c,%esp
  80361a:	5b                   	pop    %ebx
  80361b:	5e                   	pop    %esi
  80361c:	5f                   	pop    %edi
  80361d:	5d                   	pop    %ebp
  80361e:	c3                   	ret    
  80361f:	90                   	nop
  803620:	89 fd                	mov    %edi,%ebp
  803622:	85 ff                	test   %edi,%edi
  803624:	75 0b                	jne    803631 <__umoddi3+0xe9>
  803626:	b8 01 00 00 00       	mov    $0x1,%eax
  80362b:	31 d2                	xor    %edx,%edx
  80362d:	f7 f7                	div    %edi
  80362f:	89 c5                	mov    %eax,%ebp
  803631:	89 f0                	mov    %esi,%eax
  803633:	31 d2                	xor    %edx,%edx
  803635:	f7 f5                	div    %ebp
  803637:	89 c8                	mov    %ecx,%eax
  803639:	f7 f5                	div    %ebp
  80363b:	89 d0                	mov    %edx,%eax
  80363d:	e9 44 ff ff ff       	jmp    803586 <__umoddi3+0x3e>
  803642:	66 90                	xchg   %ax,%ax
  803644:	89 c8                	mov    %ecx,%eax
  803646:	89 f2                	mov    %esi,%edx
  803648:	83 c4 1c             	add    $0x1c,%esp
  80364b:	5b                   	pop    %ebx
  80364c:	5e                   	pop    %esi
  80364d:	5f                   	pop    %edi
  80364e:	5d                   	pop    %ebp
  80364f:	c3                   	ret    
  803650:	3b 04 24             	cmp    (%esp),%eax
  803653:	72 06                	jb     80365b <__umoddi3+0x113>
  803655:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803659:	77 0f                	ja     80366a <__umoddi3+0x122>
  80365b:	89 f2                	mov    %esi,%edx
  80365d:	29 f9                	sub    %edi,%ecx
  80365f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803663:	89 14 24             	mov    %edx,(%esp)
  803666:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80366a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80366e:	8b 14 24             	mov    (%esp),%edx
  803671:	83 c4 1c             	add    $0x1c,%esp
  803674:	5b                   	pop    %ebx
  803675:	5e                   	pop    %esi
  803676:	5f                   	pop    %edi
  803677:	5d                   	pop    %ebp
  803678:	c3                   	ret    
  803679:	8d 76 00             	lea    0x0(%esi),%esi
  80367c:	2b 04 24             	sub    (%esp),%eax
  80367f:	19 fa                	sbb    %edi,%edx
  803681:	89 d1                	mov    %edx,%ecx
  803683:	89 c6                	mov    %eax,%esi
  803685:	e9 71 ff ff ff       	jmp    8035fb <__umoddi3+0xb3>
  80368a:	66 90                	xchg   %ax,%ax
  80368c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803690:	72 ea                	jb     80367c <__umoddi3+0x134>
  803692:	89 d9                	mov    %ebx,%ecx
  803694:	e9 62 ff ff ff       	jmp    8035fb <__umoddi3+0xb3>
