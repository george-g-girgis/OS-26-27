
obj/user/sc_qs_noleak:     file format elf32-i386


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
  800031:	e8 b1 05 00 00       	call   8005e7 <libmain>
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
		int NumOfElements = 200000 ;
  800041:	c7 45 f4 40 0d 03 00 	movl   $0x30d40,-0xc(%ebp)
		//2012: lock the interrupt
		sys_lock_cons();
  800048:	e8 95 26 00 00       	call   8026e2 <sys_lock_cons>
		{
			cprintf("\n");
  80004d:	83 ec 0c             	sub    $0xc,%esp
  800050:	68 c0 36 80 00       	push   $0x8036c0
  800055:	e8 d7 0a 00 00       	call   800b31 <cprintf>
  80005a:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  80005d:	83 ec 0c             	sub    $0xc,%esp
  800060:	68 c2 36 80 00       	push   $0x8036c2
  800065:	e8 c7 0a 00 00       	call   800b31 <cprintf>
  80006a:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   QUICK SORT    !!!\n");
  80006d:	83 ec 0c             	sub    $0xc,%esp
  800070:	68 db 36 80 00       	push   $0x8036db
  800075:	e8 b7 0a 00 00       	call   800b31 <cprintf>
  80007a:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  80007d:	83 ec 0c             	sub    $0xc,%esp
  800080:	68 c2 36 80 00       	push   $0x8036c2
  800085:	e8 a7 0a 00 00       	call   800b31 <cprintf>
  80008a:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  80008d:	83 ec 0c             	sub    $0xc,%esp
  800090:	68 c0 36 80 00       	push   $0x8036c0
  800095:	e8 97 0a 00 00       	call   800b31 <cprintf>
  80009a:	83 c4 10             	add    $0x10,%esp

			cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  80009d:	83 ec 08             	sub    $0x8,%esp
  8000a0:	ff 75 f4             	pushl  -0xc(%ebp)
  8000a3:	68 f4 36 80 00       	push   $0x8036f4
  8000a8:	e8 84 0a 00 00       	call   800b31 <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp
			cprintf("Chose the initialization method:\n") ;
  8000b0:	83 ec 0c             	sub    $0xc,%esp
  8000b3:	68 18 37 80 00       	push   $0x803718
  8000b8:	e8 74 0a 00 00       	call   800b31 <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	68 3a 37 80 00       	push   $0x80373a
  8000c8:	e8 64 0a 00 00       	call   800b31 <cprintf>
  8000cd:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000d0:	83 ec 0c             	sub    $0xc,%esp
  8000d3:	68 48 37 80 00       	push   $0x803748
  8000d8:	e8 54 0a 00 00       	call   800b31 <cprintf>
  8000dd:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000e0:	83 ec 0c             	sub    $0xc,%esp
  8000e3:	68 57 37 80 00       	push   $0x803757
  8000e8:	e8 44 0a 00 00       	call   800b31 <cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  8000f0:	83 ec 0c             	sub    $0xc,%esp
  8000f3:	68 67 37 80 00       	push   $0x803767
  8000f8:	e8 34 0a 00 00       	call   800b31 <cprintf>
  8000fd:	83 c4 10             	add    $0x10,%esp
				Chose = 'c' ;
  800100:	c6 45 f3 63          	movb   $0x63,-0xd(%ebp)
				cputchar(Chose);
  800104:	0f be 45 f3          	movsbl -0xd(%ebp),%eax
  800108:	83 ec 0c             	sub    $0xc,%esp
  80010b:	50                   	push   %eax
  80010c:	e8 94 04 00 00       	call   8005a5 <cputchar>
  800111:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800114:	83 ec 0c             	sub    $0xc,%esp
  800117:	6a 0a                	push   $0xa
  800119:	e8 87 04 00 00       	call   8005a5 <cputchar>
  80011e:	83 c4 10             	add    $0x10,%esp
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800121:	80 7d f3 61          	cmpb   $0x61,-0xd(%ebp)
  800125:	74 0c                	je     800133 <_main+0xfb>
  800127:	80 7d f3 62          	cmpb   $0x62,-0xd(%ebp)
  80012b:	74 06                	je     800133 <_main+0xfb>
  80012d:	80 7d f3 63          	cmpb   $0x63,-0xd(%ebp)
  800131:	75 bd                	jne    8000f0 <_main+0xb8>

		}
		sys_unlock_cons();
  800133:	e8 c4 25 00 00       	call   8026fc <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800138:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80013b:	c1 e0 02             	shl    $0x2,%eax
  80013e:	83 ec 0c             	sub    $0xc,%esp
  800141:	50                   	push   %eax
  800142:	e8 88 19 00 00       	call   801acf <malloc>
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
  800169:	e8 f2 02 00 00       	call   800460 <InitializeAscending>
  80016e:	83 c4 10             	add    $0x10,%esp
			break ;
  800171:	eb 37                	jmp    8001aa <_main+0x172>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  800173:	83 ec 08             	sub    $0x8,%esp
  800176:	ff 75 f4             	pushl  -0xc(%ebp)
  800179:	ff 75 ec             	pushl  -0x14(%ebp)
  80017c:	e8 10 03 00 00       	call   800491 <InitializeIdentical>
  800181:	83 c4 10             	add    $0x10,%esp
			break ;
  800184:	eb 24                	jmp    8001aa <_main+0x172>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  800186:	83 ec 08             	sub    $0x8,%esp
  800189:	ff 75 f4             	pushl  -0xc(%ebp)
  80018c:	ff 75 ec             	pushl  -0x14(%ebp)
  80018f:	e8 32 03 00 00       	call   8004c6 <InitializeSemiRandom>
  800194:	83 c4 10             	add    $0x10,%esp
			break ;
  800197:	eb 11                	jmp    8001aa <_main+0x172>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  800199:	83 ec 08             	sub    $0x8,%esp
  80019c:	ff 75 f4             	pushl  -0xc(%ebp)
  80019f:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a2:	e8 1f 03 00 00       	call   8004c6 <InitializeSemiRandom>
  8001a7:	83 c4 10             	add    $0x10,%esp
		}

		QuickSort(Elements, NumOfElements);
  8001aa:	83 ec 08             	sub    $0x8,%esp
  8001ad:	ff 75 f4             	pushl  -0xc(%ebp)
  8001b0:	ff 75 ec             	pushl  -0x14(%ebp)
  8001b3:	e8 ed 00 00 00       	call   8002a5 <QuickSort>
  8001b8:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001bb:	e8 22 25 00 00       	call   8026e2 <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001c0:	83 ec 0c             	sub    $0xc,%esp
  8001c3:	68 70 37 80 00       	push   $0x803770
  8001c8:	e8 64 09 00 00       	call   800b31 <cprintf>
  8001cd:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8001d0:	e8 27 25 00 00       	call   8026fc <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001d5:	83 ec 08             	sub    $0x8,%esp
  8001d8:	ff 75 f4             	pushl  -0xc(%ebp)
  8001db:	ff 75 ec             	pushl  -0x14(%ebp)
  8001de:	e8 d3 01 00 00       	call   8003b6 <CheckSorted>
  8001e3:	83 c4 10             	add    $0x10,%esp
  8001e6:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001e9:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8001ed:	75 14                	jne    800203 <_main+0x1cb>
  8001ef:	83 ec 04             	sub    $0x4,%esp
  8001f2:	68 a4 37 80 00       	push   $0x8037a4
  8001f7:	6a 4c                	push   $0x4c
  8001f9:	68 c6 37 80 00       	push   $0x8037c6
  8001fe:	e8 60 06 00 00       	call   800863 <_panic>
		else
		{
			sys_lock_cons();
  800203:	e8 da 24 00 00       	call   8026e2 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800208:	83 ec 0c             	sub    $0xc,%esp
  80020b:	68 dc 37 80 00       	push   $0x8037dc
  800210:	e8 1c 09 00 00       	call   800b31 <cprintf>
  800215:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800218:	83 ec 0c             	sub    $0xc,%esp
  80021b:	68 10 38 80 00       	push   $0x803810
  800220:	e8 0c 09 00 00       	call   800b31 <cprintf>
  800225:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800228:	83 ec 0c             	sub    $0xc,%esp
  80022b:	68 44 38 80 00       	push   $0x803844
  800230:	e8 fc 08 00 00       	call   800b31 <cprintf>
  800235:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800238:	e8 bf 24 00 00       	call   8026fc <sys_unlock_cons>

		}

		free(Elements) ;
  80023d:	83 ec 0c             	sub    $0xc,%esp
  800240:	ff 75 ec             	pushl  -0x14(%ebp)
  800243:	e8 43 1a 00 00       	call   801c8b <free>
  800248:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80024b:	e8 92 24 00 00       	call   8026e2 <sys_lock_cons>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  800250:	83 ec 0c             	sub    $0xc,%esp
  800253:	68 76 38 80 00       	push   $0x803876
  800258:	e8 d4 08 00 00       	call   800b31 <cprintf>
  80025d:	83 c4 10             	add    $0x10,%esp
			Chose = 'n' ;
  800260:	c6 45 f3 6e          	movb   $0x6e,-0xd(%ebp)
			cputchar(Chose);
  800264:	0f be 45 f3          	movsbl -0xd(%ebp),%eax
  800268:	83 ec 0c             	sub    $0xc,%esp
  80026b:	50                   	push   %eax
  80026c:	e8 34 03 00 00       	call   8005a5 <cputchar>
  800271:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800274:	83 ec 0c             	sub    $0xc,%esp
  800277:	6a 0a                	push   $0xa
  800279:	e8 27 03 00 00       	call   8005a5 <cputchar>
  80027e:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800281:	83 ec 0c             	sub    $0xc,%esp
  800284:	6a 0a                	push   $0xa
  800286:	e8 1a 03 00 00       	call   8005a5 <cputchar>
  80028b:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80028e:	e8 69 24 00 00       	call   8026fc <sys_unlock_cons>

	} while (Chose == 'y');
  800293:	80 7d f3 79          	cmpb   $0x79,-0xd(%ebp)
  800297:	0f 84 a4 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  80029d:	e8 c0 27 00 00       	call   802a62 <inctst>
}
  8002a2:	90                   	nop
  8002a3:	c9                   	leave  
  8002a4:	c3                   	ret    

008002a5 <QuickSort>:

///Quick sort
void QuickSort(int *Elements, int NumOfElements)
{
  8002a5:	55                   	push   %ebp
  8002a6:	89 e5                	mov    %esp,%ebp
  8002a8:	83 ec 08             	sub    $0x8,%esp
	QSort(Elements, NumOfElements, 0, NumOfElements-1) ;
  8002ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002ae:	48                   	dec    %eax
  8002af:	50                   	push   %eax
  8002b0:	6a 00                	push   $0x0
  8002b2:	ff 75 0c             	pushl  0xc(%ebp)
  8002b5:	ff 75 08             	pushl  0x8(%ebp)
  8002b8:	e8 06 00 00 00       	call   8002c3 <QSort>
  8002bd:	83 c4 10             	add    $0x10,%esp
}
  8002c0:	90                   	nop
  8002c1:	c9                   	leave  
  8002c2:	c3                   	ret    

008002c3 <QSort>:


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
  8002c3:	55                   	push   %ebp
  8002c4:	89 e5                	mov    %esp,%ebp
  8002c6:	83 ec 18             	sub    $0x18,%esp
	if (startIndex >= finalIndex) return;
  8002c9:	8b 45 10             	mov    0x10(%ebp),%eax
  8002cc:	3b 45 14             	cmp    0x14(%ebp),%eax
  8002cf:	0f 8d de 00 00 00    	jge    8003b3 <QSort+0xf0>

	int i = startIndex+1, j = finalIndex;
  8002d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8002d8:	40                   	inc    %eax
  8002d9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8002dc:	8b 45 14             	mov    0x14(%ebp),%eax
  8002df:	89 45 f0             	mov    %eax,-0x10(%ebp)

	while (i <= j)
  8002e2:	e9 80 00 00 00       	jmp    800367 <QSort+0xa4>
	{
		while (i <= finalIndex && Elements[startIndex] >= Elements[i]) i++;
  8002e7:	ff 45 f4             	incl   -0xc(%ebp)
  8002ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8002ed:	3b 45 14             	cmp    0x14(%ebp),%eax
  8002f0:	7f 2b                	jg     80031d <QSort+0x5a>
  8002f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8002f5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8002ff:	01 d0                	add    %edx,%eax
  800301:	8b 10                	mov    (%eax),%edx
  800303:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800306:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80030d:	8b 45 08             	mov    0x8(%ebp),%eax
  800310:	01 c8                	add    %ecx,%eax
  800312:	8b 00                	mov    (%eax),%eax
  800314:	39 c2                	cmp    %eax,%edx
  800316:	7d cf                	jge    8002e7 <QSort+0x24>
		while (j > startIndex && Elements[startIndex] <= Elements[j]) j--;
  800318:	eb 03                	jmp    80031d <QSort+0x5a>
  80031a:	ff 4d f0             	decl   -0x10(%ebp)
  80031d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800320:	3b 45 10             	cmp    0x10(%ebp),%eax
  800323:	7e 26                	jle    80034b <QSort+0x88>
  800325:	8b 45 10             	mov    0x10(%ebp),%eax
  800328:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80032f:	8b 45 08             	mov    0x8(%ebp),%eax
  800332:	01 d0                	add    %edx,%eax
  800334:	8b 10                	mov    (%eax),%edx
  800336:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800339:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800340:	8b 45 08             	mov    0x8(%ebp),%eax
  800343:	01 c8                	add    %ecx,%eax
  800345:	8b 00                	mov    (%eax),%eax
  800347:	39 c2                	cmp    %eax,%edx
  800349:	7e cf                	jle    80031a <QSort+0x57>

		if (i <= j)
  80034b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80034e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800351:	7f 14                	jg     800367 <QSort+0xa4>
		{
			Swap(Elements, i, j);
  800353:	83 ec 04             	sub    $0x4,%esp
  800356:	ff 75 f0             	pushl  -0x10(%ebp)
  800359:	ff 75 f4             	pushl  -0xc(%ebp)
  80035c:	ff 75 08             	pushl  0x8(%ebp)
  80035f:	e8 a9 00 00 00       	call   80040d <Swap>
  800364:	83 c4 10             	add    $0x10,%esp
{
	if (startIndex >= finalIndex) return;

	int i = startIndex+1, j = finalIndex;

	while (i <= j)
  800367:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80036a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80036d:	0f 8e 77 ff ff ff    	jle    8002ea <QSort+0x27>
		{
			Swap(Elements, i, j);
		}
	}

	Swap( Elements, startIndex, j);
  800373:	83 ec 04             	sub    $0x4,%esp
  800376:	ff 75 f0             	pushl  -0x10(%ebp)
  800379:	ff 75 10             	pushl  0x10(%ebp)
  80037c:	ff 75 08             	pushl  0x8(%ebp)
  80037f:	e8 89 00 00 00       	call   80040d <Swap>
  800384:	83 c4 10             	add    $0x10,%esp

	QSort(Elements, NumOfElements, startIndex, j - 1);
  800387:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80038a:	48                   	dec    %eax
  80038b:	50                   	push   %eax
  80038c:	ff 75 10             	pushl  0x10(%ebp)
  80038f:	ff 75 0c             	pushl  0xc(%ebp)
  800392:	ff 75 08             	pushl  0x8(%ebp)
  800395:	e8 29 ff ff ff       	call   8002c3 <QSort>
  80039a:	83 c4 10             	add    $0x10,%esp
	QSort(Elements, NumOfElements, i, finalIndex);
  80039d:	ff 75 14             	pushl  0x14(%ebp)
  8003a0:	ff 75 f4             	pushl  -0xc(%ebp)
  8003a3:	ff 75 0c             	pushl  0xc(%ebp)
  8003a6:	ff 75 08             	pushl  0x8(%ebp)
  8003a9:	e8 15 ff ff ff       	call   8002c3 <QSort>
  8003ae:	83 c4 10             	add    $0x10,%esp
  8003b1:	eb 01                	jmp    8003b4 <QSort+0xf1>
}


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
	if (startIndex >= finalIndex) return;
  8003b3:	90                   	nop
	QSort(Elements, NumOfElements, startIndex, j - 1);
	QSort(Elements, NumOfElements, i, finalIndex);

	//cprintf("qs,after sorting: start = %d, end = %d\n", startIndex, finalIndex);

}
  8003b4:	c9                   	leave  
  8003b5:	c3                   	ret    

008003b6 <CheckSorted>:

uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8003b6:	55                   	push   %ebp
  8003b7:	89 e5                	mov    %esp,%ebp
  8003b9:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8003bc:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8003c3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8003ca:	eb 33                	jmp    8003ff <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8003cc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003cf:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8003d9:	01 d0                	add    %edx,%eax
  8003db:	8b 10                	mov    (%eax),%edx
  8003dd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003e0:	40                   	inc    %eax
  8003e1:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8003e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8003eb:	01 c8                	add    %ecx,%eax
  8003ed:	8b 00                	mov    (%eax),%eax
  8003ef:	39 c2                	cmp    %eax,%edx
  8003f1:	7e 09                	jle    8003fc <CheckSorted+0x46>
		{
			Sorted = 0 ;
  8003f3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  8003fa:	eb 0c                	jmp    800408 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8003fc:	ff 45 f8             	incl   -0x8(%ebp)
  8003ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  800402:	48                   	dec    %eax
  800403:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800406:	7f c4                	jg     8003cc <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  800408:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80040b:	c9                   	leave  
  80040c:	c3                   	ret    

0080040d <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  80040d:	55                   	push   %ebp
  80040e:	89 e5                	mov    %esp,%ebp
  800410:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800413:	8b 45 0c             	mov    0xc(%ebp),%eax
  800416:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80041d:	8b 45 08             	mov    0x8(%ebp),%eax
  800420:	01 d0                	add    %edx,%eax
  800422:	8b 00                	mov    (%eax),%eax
  800424:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800427:	8b 45 0c             	mov    0xc(%ebp),%eax
  80042a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800431:	8b 45 08             	mov    0x8(%ebp),%eax
  800434:	01 c2                	add    %eax,%edx
  800436:	8b 45 10             	mov    0x10(%ebp),%eax
  800439:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800440:	8b 45 08             	mov    0x8(%ebp),%eax
  800443:	01 c8                	add    %ecx,%eax
  800445:	8b 00                	mov    (%eax),%eax
  800447:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  800449:	8b 45 10             	mov    0x10(%ebp),%eax
  80044c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800453:	8b 45 08             	mov    0x8(%ebp),%eax
  800456:	01 c2                	add    %eax,%edx
  800458:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80045b:	89 02                	mov    %eax,(%edx)
}
  80045d:	90                   	nop
  80045e:	c9                   	leave  
  80045f:	c3                   	ret    

00800460 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  800460:	55                   	push   %ebp
  800461:	89 e5                	mov    %esp,%ebp
  800463:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800466:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80046d:	eb 17                	jmp    800486 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  80046f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800472:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800479:	8b 45 08             	mov    0x8(%ebp),%eax
  80047c:	01 c2                	add    %eax,%edx
  80047e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800481:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800483:	ff 45 fc             	incl   -0x4(%ebp)
  800486:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800489:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80048c:	7c e1                	jl     80046f <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  80048e:	90                   	nop
  80048f:	c9                   	leave  
  800490:	c3                   	ret    

00800491 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  800491:	55                   	push   %ebp
  800492:	89 e5                	mov    %esp,%ebp
  800494:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800497:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80049e:	eb 1b                	jmp    8004bb <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8004a0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004a3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ad:	01 c2                	add    %eax,%edx
  8004af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004b2:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8004b5:	48                   	dec    %eax
  8004b6:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004b8:	ff 45 fc             	incl   -0x4(%ebp)
  8004bb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004be:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004c1:	7c dd                	jl     8004a0 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8004c3:	90                   	nop
  8004c4:	c9                   	leave  
  8004c5:	c3                   	ret    

008004c6 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8004c6:	55                   	push   %ebp
  8004c7:	89 e5                	mov    %esp,%ebp
  8004c9:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8004cc:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8004cf:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8004d4:	f7 e9                	imul   %ecx
  8004d6:	c1 f9 1f             	sar    $0x1f,%ecx
  8004d9:	89 d0                	mov    %edx,%eax
  8004db:	29 c8                	sub    %ecx,%eax
  8004dd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8004e0:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8004e4:	75 07                	jne    8004ed <InitializeSemiRandom+0x27>
		Repetition = 3;
  8004e6:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8004ed:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8004f4:	eb 1e                	jmp    800514 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  8004f6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004f9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800500:	8b 45 08             	mov    0x8(%ebp),%eax
  800503:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800506:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800509:	99                   	cltd   
  80050a:	f7 7d f8             	idivl  -0x8(%ebp)
  80050d:	89 d0                	mov    %edx,%eax
  80050f:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
		Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800511:	ff 45 fc             	incl   -0x4(%ebp)
  800514:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800517:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80051a:	7c da                	jl     8004f6 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  80051c:	90                   	nop
  80051d:	c9                   	leave  
  80051e:	c3                   	ret    

0080051f <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  80051f:	55                   	push   %ebp
  800520:	89 e5                	mov    %esp,%ebp
  800522:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800525:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80052c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800533:	eb 42                	jmp    800577 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800535:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800538:	99                   	cltd   
  800539:	f7 7d f0             	idivl  -0x10(%ebp)
  80053c:	89 d0                	mov    %edx,%eax
  80053e:	85 c0                	test   %eax,%eax
  800540:	75 10                	jne    800552 <PrintElements+0x33>
			cprintf("\n");
  800542:	83 ec 0c             	sub    $0xc,%esp
  800545:	68 c0 36 80 00       	push   $0x8036c0
  80054a:	e8 e2 05 00 00       	call   800b31 <cprintf>
  80054f:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800552:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800555:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80055c:	8b 45 08             	mov    0x8(%ebp),%eax
  80055f:	01 d0                	add    %edx,%eax
  800561:	8b 00                	mov    (%eax),%eax
  800563:	83 ec 08             	sub    $0x8,%esp
  800566:	50                   	push   %eax
  800567:	68 94 38 80 00       	push   $0x803894
  80056c:	e8 c0 05 00 00       	call   800b31 <cprintf>
  800571:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800574:	ff 45 f4             	incl   -0xc(%ebp)
  800577:	8b 45 0c             	mov    0xc(%ebp),%eax
  80057a:	48                   	dec    %eax
  80057b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80057e:	7f b5                	jg     800535 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800580:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800583:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80058a:	8b 45 08             	mov    0x8(%ebp),%eax
  80058d:	01 d0                	add    %edx,%eax
  80058f:	8b 00                	mov    (%eax),%eax
  800591:	83 ec 08             	sub    $0x8,%esp
  800594:	50                   	push   %eax
  800595:	68 99 38 80 00       	push   $0x803899
  80059a:	e8 92 05 00 00       	call   800b31 <cprintf>
  80059f:	83 c4 10             	add    $0x10,%esp

}
  8005a2:	90                   	nop
  8005a3:	c9                   	leave  
  8005a4:	c3                   	ret    

008005a5 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8005a5:	55                   	push   %ebp
  8005a6:	89 e5                	mov    %esp,%ebp
  8005a8:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8005ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ae:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8005b1:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8005b5:	83 ec 0c             	sub    $0xc,%esp
  8005b8:	50                   	push   %eax
  8005b9:	e8 6c 22 00 00       	call   80282a <sys_cputc>
  8005be:	83 c4 10             	add    $0x10,%esp
}
  8005c1:	90                   	nop
  8005c2:	c9                   	leave  
  8005c3:	c3                   	ret    

008005c4 <getchar>:


int
getchar(void)
{
  8005c4:	55                   	push   %ebp
  8005c5:	89 e5                	mov    %esp,%ebp
  8005c7:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8005ca:	e8 fa 20 00 00       	call   8026c9 <sys_cgetc>
  8005cf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8005d2:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8005d6:	74 f2                	je     8005ca <getchar+0x6>
	return c;
  8005d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8005db:	c9                   	leave  
  8005dc:	c3                   	ret    

008005dd <iscons>:

int iscons(int fdnum)
{
  8005dd:	55                   	push   %ebp
  8005de:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  8005e0:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8005e5:	5d                   	pop    %ebp
  8005e6:	c3                   	ret    

008005e7 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8005e7:	55                   	push   %ebp
  8005e8:	89 e5                	mov    %esp,%ebp
  8005ea:	57                   	push   %edi
  8005eb:	56                   	push   %esi
  8005ec:	53                   	push   %ebx
  8005ed:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8005f3:	e8 62 23 00 00       	call   80295a <sys_getenvindex>
  8005f8:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8005fb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005fe:	89 d0                	mov    %edx,%eax
  800600:	c1 e0 03             	shl    $0x3,%eax
  800603:	01 d0                	add    %edx,%eax
  800605:	c1 e0 05             	shl    $0x5,%eax
  800608:	01 d0                	add    %edx,%eax
  80060a:	c1 e0 04             	shl    $0x4,%eax
  80060d:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800612:	a3 24 50 80 00       	mov    %eax,0x805024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800617:	a1 24 50 80 00       	mov    0x805024,%eax
  80061c:	8a 40 10             	mov    0x10(%eax),%al
  80061f:	84 c0                	test   %al,%al
  800621:	74 0d                	je     800630 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800623:	a1 24 50 80 00       	mov    0x805024,%eax
  800628:	83 c0 10             	add    $0x10,%eax
  80062b:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800630:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800634:	7e 0a                	jle    800640 <libmain+0x59>
		binaryname = argv[0];
  800636:	8b 45 0c             	mov    0xc(%ebp),%eax
  800639:	8b 00                	mov    (%eax),%eax
  80063b:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  800640:	83 ec 08             	sub    $0x8,%esp
  800643:	ff 75 0c             	pushl  0xc(%ebp)
  800646:	ff 75 08             	pushl  0x8(%ebp)
  800649:	e8 ea f9 ff ff       	call   800038 <_main>
  80064e:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800651:	a1 00 50 80 00       	mov    0x805000,%eax
  800656:	85 c0                	test   %eax,%eax
  800658:	0f 84 d3 01 00 00    	je     800831 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80065e:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800664:	bb 1b 3a 80 00       	mov    $0x803a1b,%ebx
  800669:	ba 0e 00 00 00       	mov    $0xe,%edx
  80066e:	89 c7                	mov    %eax,%edi
  800670:	89 de                	mov    %ebx,%esi
  800672:	89 d1                	mov    %edx,%ecx
  800674:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800676:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80067c:	b9 56 00 00 00       	mov    $0x56,%ecx
  800681:	b0 00                	mov    $0x0,%al
  800683:	89 d7                	mov    %edx,%edi
  800685:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800687:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80068e:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800691:	83 ec 08             	sub    $0x8,%esp
  800694:	50                   	push   %eax
  800695:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80069b:	50                   	push   %eax
  80069c:	e8 b9 24 00 00       	call   802b5a <sys_utilities>
  8006a1:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8006a4:	e8 39 20 00 00       	call   8026e2 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8006a9:	83 ec 0c             	sub    $0xc,%esp
  8006ac:	68 b8 38 80 00       	push   $0x8038b8
  8006b1:	e8 7b 04 00 00       	call   800b31 <cprintf>
  8006b6:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006b9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006bc:	85 c0                	test   %eax,%eax
  8006be:	74 58                	je     800718 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006c0:	e8 b3 24 00 00       	call   802b78 <sys_get_optimal_num_faults>
  8006c5:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006c8:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006ce:	bb 7f 3a 80 00       	mov    $0x803a7f,%ebx
  8006d3:	ba 11 00 00 00       	mov    $0x11,%edx
  8006d8:	89 c7                	mov    %eax,%edi
  8006da:	89 de                	mov    %ebx,%esi
  8006dc:	89 d1                	mov    %edx,%ecx
  8006de:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8006e0:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8006e3:	b9 53 00 00 00       	mov    $0x53,%ecx
  8006e8:	b0 00                	mov    $0x0,%al
  8006ea:	89 d7                	mov    %edx,%edi
  8006ec:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8006ee:	83 ec 08             	sub    $0x8,%esp
  8006f1:	ff 75 dc             	pushl  -0x24(%ebp)
  8006f4:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006fa:	50                   	push   %eax
  8006fb:	e8 5a 24 00 00       	call   802b5a <sys_utilities>
  800700:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800703:	83 ec 08             	sub    $0x8,%esp
  800706:	ff 75 dc             	pushl  -0x24(%ebp)
  800709:	68 e0 38 80 00       	push   $0x8038e0
  80070e:	e8 1e 04 00 00       	call   800b31 <cprintf>
  800713:	83 c4 10             	add    $0x10,%esp
  800716:	eb 59                	jmp    800771 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800718:	a1 24 50 80 00       	mov    0x805024,%eax
  80071d:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800723:	a1 24 50 80 00       	mov    0x805024,%eax
  800728:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80072e:	83 ec 04             	sub    $0x4,%esp
  800731:	52                   	push   %edx
  800732:	50                   	push   %eax
  800733:	68 04 39 80 00       	push   $0x803904
  800738:	e8 f4 03 00 00       	call   800b31 <cprintf>
  80073d:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800740:	a1 24 50 80 00       	mov    0x805024,%eax
  800745:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80074b:	a1 24 50 80 00       	mov    0x805024,%eax
  800750:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800756:	a1 24 50 80 00       	mov    0x805024,%eax
  80075b:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800761:	51                   	push   %ecx
  800762:	52                   	push   %edx
  800763:	50                   	push   %eax
  800764:	68 30 39 80 00       	push   $0x803930
  800769:	e8 c3 03 00 00       	call   800b31 <cprintf>
  80076e:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800771:	a1 24 50 80 00       	mov    0x805024,%eax
  800776:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80077c:	83 ec 08             	sub    $0x8,%esp
  80077f:	50                   	push   %eax
  800780:	68 8d 39 80 00       	push   $0x80398d
  800785:	e8 a7 03 00 00       	call   800b31 <cprintf>
  80078a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80078d:	83 ec 0c             	sub    $0xc,%esp
  800790:	68 a6 39 80 00       	push   $0x8039a6
  800795:	e8 97 03 00 00       	call   800b31 <cprintf>
  80079a:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80079d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8007a4:	eb 28                	jmp    8007ce <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8007a6:	a1 24 50 80 00       	mov    0x805024,%eax
  8007ab:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8007ae:	81 c2 74 04 00 00    	add    $0x474,%edx
  8007b4:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8007b7:	83 ec 04             	sub    $0x4,%esp
  8007ba:	50                   	push   %eax
  8007bb:	ff 75 e4             	pushl  -0x1c(%ebp)
  8007be:	68 c2 39 80 00       	push   $0x8039c2
  8007c3:	e8 69 03 00 00       	call   800b31 <cprintf>
  8007c8:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007cb:	ff 45 e4             	incl   -0x1c(%ebp)
  8007ce:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8007d2:	7e d2                	jle    8007a6 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8007d4:	83 ec 0c             	sub    $0xc,%esp
  8007d7:	68 d1 39 80 00       	push   $0x8039d1
  8007dc:	e8 50 03 00 00       	call   800b31 <cprintf>
  8007e1:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8007e4:	a1 24 50 80 00       	mov    0x805024,%eax
  8007e9:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8007ef:	83 ec 08             	sub    $0x8,%esp
  8007f2:	50                   	push   %eax
  8007f3:	68 d8 39 80 00       	push   $0x8039d8
  8007f8:	e8 34 03 00 00       	call   800b31 <cprintf>
  8007fd:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800800:	a1 24 50 80 00       	mov    0x805024,%eax
  800805:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80080b:	83 ec 08             	sub    $0x8,%esp
  80080e:	50                   	push   %eax
  80080f:	68 f8 39 80 00       	push   $0x8039f8
  800814:	e8 18 03 00 00       	call   800b31 <cprintf>
  800819:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80081c:	83 ec 0c             	sub    $0xc,%esp
  80081f:	68 b8 38 80 00       	push   $0x8038b8
  800824:	e8 08 03 00 00       	call   800b31 <cprintf>
  800829:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80082c:	e8 cb 1e 00 00       	call   8026fc <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800831:	e8 1f 00 00 00       	call   800855 <exit>
}
  800836:	90                   	nop
  800837:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80083a:	5b                   	pop    %ebx
  80083b:	5e                   	pop    %esi
  80083c:	5f                   	pop    %edi
  80083d:	5d                   	pop    %ebp
  80083e:	c3                   	ret    

0080083f <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80083f:	55                   	push   %ebp
  800840:	89 e5                	mov    %esp,%ebp
  800842:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800845:	83 ec 0c             	sub    $0xc,%esp
  800848:	6a 00                	push   $0x0
  80084a:	e8 d7 20 00 00       	call   802926 <sys_destroy_env>
  80084f:	83 c4 10             	add    $0x10,%esp
}
  800852:	90                   	nop
  800853:	c9                   	leave  
  800854:	c3                   	ret    

00800855 <exit>:

void
exit(void)
{
  800855:	55                   	push   %ebp
  800856:	89 e5                	mov    %esp,%ebp
  800858:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80085b:	e8 2c 21 00 00       	call   80298c <sys_exit_env>
}
  800860:	90                   	nop
  800861:	c9                   	leave  
  800862:	c3                   	ret    

00800863 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800863:	55                   	push   %ebp
  800864:	89 e5                	mov    %esp,%ebp
  800866:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800869:	8d 45 10             	lea    0x10(%ebp),%eax
  80086c:	83 c0 04             	add    $0x4,%eax
  80086f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800872:	a1 28 51 90 00       	mov    0x905128,%eax
  800877:	85 c0                	test   %eax,%eax
  800879:	74 16                	je     800891 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80087b:	a1 28 51 90 00       	mov    0x905128,%eax
  800880:	83 ec 08             	sub    $0x8,%esp
  800883:	50                   	push   %eax
  800884:	68 e4 3a 80 00       	push   $0x803ae4
  800889:	e8 a3 02 00 00       	call   800b31 <cprintf>
  80088e:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800891:	a1 04 50 80 00       	mov    0x805004,%eax
  800896:	83 ec 0c             	sub    $0xc,%esp
  800899:	ff 75 0c             	pushl  0xc(%ebp)
  80089c:	ff 75 08             	pushl  0x8(%ebp)
  80089f:	50                   	push   %eax
  8008a0:	68 ec 3a 80 00       	push   $0x803aec
  8008a5:	6a 74                	push   $0x74
  8008a7:	e8 b2 02 00 00       	call   800b5e <cprintf_colored>
  8008ac:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8008af:	8b 45 10             	mov    0x10(%ebp),%eax
  8008b2:	83 ec 08             	sub    $0x8,%esp
  8008b5:	ff 75 f4             	pushl  -0xc(%ebp)
  8008b8:	50                   	push   %eax
  8008b9:	e8 04 02 00 00       	call   800ac2 <vcprintf>
  8008be:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008c1:	83 ec 08             	sub    $0x8,%esp
  8008c4:	6a 00                	push   $0x0
  8008c6:	68 14 3b 80 00       	push   $0x803b14
  8008cb:	e8 f2 01 00 00       	call   800ac2 <vcprintf>
  8008d0:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8008d3:	e8 7d ff ff ff       	call   800855 <exit>

	// should not return here
	while (1) ;
  8008d8:	eb fe                	jmp    8008d8 <_panic+0x75>

008008da <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8008da:	55                   	push   %ebp
  8008db:	89 e5                	mov    %esp,%ebp
  8008dd:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8008e0:	a1 24 50 80 00       	mov    0x805024,%eax
  8008e5:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8008eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008ee:	39 c2                	cmp    %eax,%edx
  8008f0:	74 14                	je     800906 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8008f2:	83 ec 04             	sub    $0x4,%esp
  8008f5:	68 18 3b 80 00       	push   $0x803b18
  8008fa:	6a 26                	push   $0x26
  8008fc:	68 64 3b 80 00       	push   $0x803b64
  800901:	e8 5d ff ff ff       	call   800863 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800906:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80090d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800914:	e9 c5 00 00 00       	jmp    8009de <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800919:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80091c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800923:	8b 45 08             	mov    0x8(%ebp),%eax
  800926:	01 d0                	add    %edx,%eax
  800928:	8b 00                	mov    (%eax),%eax
  80092a:	85 c0                	test   %eax,%eax
  80092c:	75 08                	jne    800936 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80092e:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800931:	e9 a5 00 00 00       	jmp    8009db <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800936:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80093d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800944:	eb 69                	jmp    8009af <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800946:	a1 24 50 80 00       	mov    0x805024,%eax
  80094b:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800951:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800954:	89 d0                	mov    %edx,%eax
  800956:	01 c0                	add    %eax,%eax
  800958:	01 d0                	add    %edx,%eax
  80095a:	c1 e0 03             	shl    $0x3,%eax
  80095d:	01 c8                	add    %ecx,%eax
  80095f:	8a 40 04             	mov    0x4(%eax),%al
  800962:	84 c0                	test   %al,%al
  800964:	75 46                	jne    8009ac <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800966:	a1 24 50 80 00       	mov    0x805024,%eax
  80096b:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800971:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800974:	89 d0                	mov    %edx,%eax
  800976:	01 c0                	add    %eax,%eax
  800978:	01 d0                	add    %edx,%eax
  80097a:	c1 e0 03             	shl    $0x3,%eax
  80097d:	01 c8                	add    %ecx,%eax
  80097f:	8b 00                	mov    (%eax),%eax
  800981:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800984:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800987:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80098c:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80098e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800991:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800998:	8b 45 08             	mov    0x8(%ebp),%eax
  80099b:	01 c8                	add    %ecx,%eax
  80099d:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80099f:	39 c2                	cmp    %eax,%edx
  8009a1:	75 09                	jne    8009ac <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8009a3:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8009aa:	eb 15                	jmp    8009c1 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009ac:	ff 45 e8             	incl   -0x18(%ebp)
  8009af:	a1 24 50 80 00       	mov    0x805024,%eax
  8009b4:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8009ba:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009bd:	39 c2                	cmp    %eax,%edx
  8009bf:	77 85                	ja     800946 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009c1:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009c5:	75 14                	jne    8009db <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009c7:	83 ec 04             	sub    $0x4,%esp
  8009ca:	68 70 3b 80 00       	push   $0x803b70
  8009cf:	6a 3a                	push   $0x3a
  8009d1:	68 64 3b 80 00       	push   $0x803b64
  8009d6:	e8 88 fe ff ff       	call   800863 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8009db:	ff 45 f0             	incl   -0x10(%ebp)
  8009de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009e1:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009e4:	0f 8c 2f ff ff ff    	jl     800919 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8009ea:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009f1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8009f8:	eb 26                	jmp    800a20 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8009fa:	a1 24 50 80 00       	mov    0x805024,%eax
  8009ff:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800a05:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a08:	89 d0                	mov    %edx,%eax
  800a0a:	01 c0                	add    %eax,%eax
  800a0c:	01 d0                	add    %edx,%eax
  800a0e:	c1 e0 03             	shl    $0x3,%eax
  800a11:	01 c8                	add    %ecx,%eax
  800a13:	8a 40 04             	mov    0x4(%eax),%al
  800a16:	3c 01                	cmp    $0x1,%al
  800a18:	75 03                	jne    800a1d <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800a1a:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a1d:	ff 45 e0             	incl   -0x20(%ebp)
  800a20:	a1 24 50 80 00       	mov    0x805024,%eax
  800a25:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a2b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a2e:	39 c2                	cmp    %eax,%edx
  800a30:	77 c8                	ja     8009fa <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a32:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a35:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a38:	74 14                	je     800a4e <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a3a:	83 ec 04             	sub    $0x4,%esp
  800a3d:	68 c4 3b 80 00       	push   $0x803bc4
  800a42:	6a 44                	push   $0x44
  800a44:	68 64 3b 80 00       	push   $0x803b64
  800a49:	e8 15 fe ff ff       	call   800863 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a4e:	90                   	nop
  800a4f:	c9                   	leave  
  800a50:	c3                   	ret    

00800a51 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a51:	55                   	push   %ebp
  800a52:	89 e5                	mov    %esp,%ebp
  800a54:	53                   	push   %ebx
  800a55:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a58:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a5b:	8b 00                	mov    (%eax),%eax
  800a5d:	8d 48 01             	lea    0x1(%eax),%ecx
  800a60:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a63:	89 0a                	mov    %ecx,(%edx)
  800a65:	8b 55 08             	mov    0x8(%ebp),%edx
  800a68:	88 d1                	mov    %dl,%cl
  800a6a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a6d:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a71:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a74:	8b 00                	mov    (%eax),%eax
  800a76:	3d ff 00 00 00       	cmp    $0xff,%eax
  800a7b:	75 30                	jne    800aad <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800a7d:	8b 15 2c 51 90 00    	mov    0x90512c,%edx
  800a83:	a0 40 50 90 00       	mov    0x905040,%al
  800a88:	0f b6 c0             	movzbl %al,%eax
  800a8b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a8e:	8b 09                	mov    (%ecx),%ecx
  800a90:	89 cb                	mov    %ecx,%ebx
  800a92:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a95:	83 c1 08             	add    $0x8,%ecx
  800a98:	52                   	push   %edx
  800a99:	50                   	push   %eax
  800a9a:	53                   	push   %ebx
  800a9b:	51                   	push   %ecx
  800a9c:	e8 fd 1b 00 00       	call   80269e <sys_cputs>
  800aa1:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800aa4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aa7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800aad:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ab0:	8b 40 04             	mov    0x4(%eax),%eax
  800ab3:	8d 50 01             	lea    0x1(%eax),%edx
  800ab6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ab9:	89 50 04             	mov    %edx,0x4(%eax)
}
  800abc:	90                   	nop
  800abd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ac0:	c9                   	leave  
  800ac1:	c3                   	ret    

00800ac2 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800ac2:	55                   	push   %ebp
  800ac3:	89 e5                	mov    %esp,%ebp
  800ac5:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800acb:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800ad2:	00 00 00 
	b.cnt = 0;
  800ad5:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800adc:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800adf:	ff 75 0c             	pushl  0xc(%ebp)
  800ae2:	ff 75 08             	pushl  0x8(%ebp)
  800ae5:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800aeb:	50                   	push   %eax
  800aec:	68 51 0a 80 00       	push   $0x800a51
  800af1:	e8 5a 02 00 00       	call   800d50 <vprintfmt>
  800af6:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800af9:	8b 15 2c 51 90 00    	mov    0x90512c,%edx
  800aff:	a0 40 50 90 00       	mov    0x905040,%al
  800b04:	0f b6 c0             	movzbl %al,%eax
  800b07:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800b0d:	52                   	push   %edx
  800b0e:	50                   	push   %eax
  800b0f:	51                   	push   %ecx
  800b10:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b16:	83 c0 08             	add    $0x8,%eax
  800b19:	50                   	push   %eax
  800b1a:	e8 7f 1b 00 00       	call   80269e <sys_cputs>
  800b1f:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b22:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
	return b.cnt;
  800b29:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b2f:	c9                   	leave  
  800b30:	c3                   	ret    

00800b31 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b31:	55                   	push   %ebp
  800b32:	89 e5                	mov    %esp,%ebp
  800b34:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b37:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	va_start(ap, fmt);
  800b3e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b41:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b44:	8b 45 08             	mov    0x8(%ebp),%eax
  800b47:	83 ec 08             	sub    $0x8,%esp
  800b4a:	ff 75 f4             	pushl  -0xc(%ebp)
  800b4d:	50                   	push   %eax
  800b4e:	e8 6f ff ff ff       	call   800ac2 <vcprintf>
  800b53:	83 c4 10             	add    $0x10,%esp
  800b56:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b59:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b5c:	c9                   	leave  
  800b5d:	c3                   	ret    

00800b5e <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b5e:	55                   	push   %ebp
  800b5f:	89 e5                	mov    %esp,%ebp
  800b61:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b64:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b6e:	c1 e0 08             	shl    $0x8,%eax
  800b71:	a3 2c 51 90 00       	mov    %eax,0x90512c
	va_start(ap, fmt);
  800b76:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b79:	83 c0 04             	add    $0x4,%eax
  800b7c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b82:	83 ec 08             	sub    $0x8,%esp
  800b85:	ff 75 f4             	pushl  -0xc(%ebp)
  800b88:	50                   	push   %eax
  800b89:	e8 34 ff ff ff       	call   800ac2 <vcprintf>
  800b8e:	83 c4 10             	add    $0x10,%esp
  800b91:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800b94:	c7 05 2c 51 90 00 00 	movl   $0x700,0x90512c
  800b9b:	07 00 00 

	return cnt;
  800b9e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ba1:	c9                   	leave  
  800ba2:	c3                   	ret    

00800ba3 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800ba3:	55                   	push   %ebp
  800ba4:	89 e5                	mov    %esp,%ebp
  800ba6:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800ba9:	e8 34 1b 00 00       	call   8026e2 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800bae:	8d 45 0c             	lea    0xc(%ebp),%eax
  800bb1:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800bb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb7:	83 ec 08             	sub    $0x8,%esp
  800bba:	ff 75 f4             	pushl  -0xc(%ebp)
  800bbd:	50                   	push   %eax
  800bbe:	e8 ff fe ff ff       	call   800ac2 <vcprintf>
  800bc3:	83 c4 10             	add    $0x10,%esp
  800bc6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800bc9:	e8 2e 1b 00 00       	call   8026fc <sys_unlock_cons>
	return cnt;
  800bce:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bd1:	c9                   	leave  
  800bd2:	c3                   	ret    

00800bd3 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800bd3:	55                   	push   %ebp
  800bd4:	89 e5                	mov    %esp,%ebp
  800bd6:	53                   	push   %ebx
  800bd7:	83 ec 14             	sub    $0x14,%esp
  800bda:	8b 45 10             	mov    0x10(%ebp),%eax
  800bdd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800be0:	8b 45 14             	mov    0x14(%ebp),%eax
  800be3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800be6:	8b 45 18             	mov    0x18(%ebp),%eax
  800be9:	ba 00 00 00 00       	mov    $0x0,%edx
  800bee:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800bf1:	77 55                	ja     800c48 <printnum+0x75>
  800bf3:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800bf6:	72 05                	jb     800bfd <printnum+0x2a>
  800bf8:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800bfb:	77 4b                	ja     800c48 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800bfd:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800c00:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800c03:	8b 45 18             	mov    0x18(%ebp),%eax
  800c06:	ba 00 00 00 00       	mov    $0x0,%edx
  800c0b:	52                   	push   %edx
  800c0c:	50                   	push   %eax
  800c0d:	ff 75 f4             	pushl  -0xc(%ebp)
  800c10:	ff 75 f0             	pushl  -0x10(%ebp)
  800c13:	e8 30 28 00 00       	call   803448 <__udivdi3>
  800c18:	83 c4 10             	add    $0x10,%esp
  800c1b:	83 ec 04             	sub    $0x4,%esp
  800c1e:	ff 75 20             	pushl  0x20(%ebp)
  800c21:	53                   	push   %ebx
  800c22:	ff 75 18             	pushl  0x18(%ebp)
  800c25:	52                   	push   %edx
  800c26:	50                   	push   %eax
  800c27:	ff 75 0c             	pushl  0xc(%ebp)
  800c2a:	ff 75 08             	pushl  0x8(%ebp)
  800c2d:	e8 a1 ff ff ff       	call   800bd3 <printnum>
  800c32:	83 c4 20             	add    $0x20,%esp
  800c35:	eb 1a                	jmp    800c51 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c37:	83 ec 08             	sub    $0x8,%esp
  800c3a:	ff 75 0c             	pushl  0xc(%ebp)
  800c3d:	ff 75 20             	pushl  0x20(%ebp)
  800c40:	8b 45 08             	mov    0x8(%ebp),%eax
  800c43:	ff d0                	call   *%eax
  800c45:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c48:	ff 4d 1c             	decl   0x1c(%ebp)
  800c4b:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c4f:	7f e6                	jg     800c37 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c51:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c54:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c59:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c5c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c5f:	53                   	push   %ebx
  800c60:	51                   	push   %ecx
  800c61:	52                   	push   %edx
  800c62:	50                   	push   %eax
  800c63:	e8 f0 28 00 00       	call   803558 <__umoddi3>
  800c68:	83 c4 10             	add    $0x10,%esp
  800c6b:	05 34 3e 80 00       	add    $0x803e34,%eax
  800c70:	8a 00                	mov    (%eax),%al
  800c72:	0f be c0             	movsbl %al,%eax
  800c75:	83 ec 08             	sub    $0x8,%esp
  800c78:	ff 75 0c             	pushl  0xc(%ebp)
  800c7b:	50                   	push   %eax
  800c7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7f:	ff d0                	call   *%eax
  800c81:	83 c4 10             	add    $0x10,%esp
}
  800c84:	90                   	nop
  800c85:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c88:	c9                   	leave  
  800c89:	c3                   	ret    

00800c8a <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800c8a:	55                   	push   %ebp
  800c8b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800c8d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800c91:	7e 1c                	jle    800caf <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800c93:	8b 45 08             	mov    0x8(%ebp),%eax
  800c96:	8b 00                	mov    (%eax),%eax
  800c98:	8d 50 08             	lea    0x8(%eax),%edx
  800c9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9e:	89 10                	mov    %edx,(%eax)
  800ca0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca3:	8b 00                	mov    (%eax),%eax
  800ca5:	83 e8 08             	sub    $0x8,%eax
  800ca8:	8b 50 04             	mov    0x4(%eax),%edx
  800cab:	8b 00                	mov    (%eax),%eax
  800cad:	eb 40                	jmp    800cef <getuint+0x65>
	else if (lflag)
  800caf:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cb3:	74 1e                	je     800cd3 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800cb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb8:	8b 00                	mov    (%eax),%eax
  800cba:	8d 50 04             	lea    0x4(%eax),%edx
  800cbd:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc0:	89 10                	mov    %edx,(%eax)
  800cc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc5:	8b 00                	mov    (%eax),%eax
  800cc7:	83 e8 04             	sub    $0x4,%eax
  800cca:	8b 00                	mov    (%eax),%eax
  800ccc:	ba 00 00 00 00       	mov    $0x0,%edx
  800cd1:	eb 1c                	jmp    800cef <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800cd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd6:	8b 00                	mov    (%eax),%eax
  800cd8:	8d 50 04             	lea    0x4(%eax),%edx
  800cdb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cde:	89 10                	mov    %edx,(%eax)
  800ce0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce3:	8b 00                	mov    (%eax),%eax
  800ce5:	83 e8 04             	sub    $0x4,%eax
  800ce8:	8b 00                	mov    (%eax),%eax
  800cea:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800cef:	5d                   	pop    %ebp
  800cf0:	c3                   	ret    

00800cf1 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800cf1:	55                   	push   %ebp
  800cf2:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800cf4:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800cf8:	7e 1c                	jle    800d16 <getint+0x25>
		return va_arg(*ap, long long);
  800cfa:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfd:	8b 00                	mov    (%eax),%eax
  800cff:	8d 50 08             	lea    0x8(%eax),%edx
  800d02:	8b 45 08             	mov    0x8(%ebp),%eax
  800d05:	89 10                	mov    %edx,(%eax)
  800d07:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0a:	8b 00                	mov    (%eax),%eax
  800d0c:	83 e8 08             	sub    $0x8,%eax
  800d0f:	8b 50 04             	mov    0x4(%eax),%edx
  800d12:	8b 00                	mov    (%eax),%eax
  800d14:	eb 38                	jmp    800d4e <getint+0x5d>
	else if (lflag)
  800d16:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d1a:	74 1a                	je     800d36 <getint+0x45>
		return va_arg(*ap, long);
  800d1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1f:	8b 00                	mov    (%eax),%eax
  800d21:	8d 50 04             	lea    0x4(%eax),%edx
  800d24:	8b 45 08             	mov    0x8(%ebp),%eax
  800d27:	89 10                	mov    %edx,(%eax)
  800d29:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2c:	8b 00                	mov    (%eax),%eax
  800d2e:	83 e8 04             	sub    $0x4,%eax
  800d31:	8b 00                	mov    (%eax),%eax
  800d33:	99                   	cltd   
  800d34:	eb 18                	jmp    800d4e <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d36:	8b 45 08             	mov    0x8(%ebp),%eax
  800d39:	8b 00                	mov    (%eax),%eax
  800d3b:	8d 50 04             	lea    0x4(%eax),%edx
  800d3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d41:	89 10                	mov    %edx,(%eax)
  800d43:	8b 45 08             	mov    0x8(%ebp),%eax
  800d46:	8b 00                	mov    (%eax),%eax
  800d48:	83 e8 04             	sub    $0x4,%eax
  800d4b:	8b 00                	mov    (%eax),%eax
  800d4d:	99                   	cltd   
}
  800d4e:	5d                   	pop    %ebp
  800d4f:	c3                   	ret    

00800d50 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d50:	55                   	push   %ebp
  800d51:	89 e5                	mov    %esp,%ebp
  800d53:	56                   	push   %esi
  800d54:	53                   	push   %ebx
  800d55:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d58:	eb 17                	jmp    800d71 <vprintfmt+0x21>
			if (ch == '\0')
  800d5a:	85 db                	test   %ebx,%ebx
  800d5c:	0f 84 c1 03 00 00    	je     801123 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d62:	83 ec 08             	sub    $0x8,%esp
  800d65:	ff 75 0c             	pushl  0xc(%ebp)
  800d68:	53                   	push   %ebx
  800d69:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6c:	ff d0                	call   *%eax
  800d6e:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d71:	8b 45 10             	mov    0x10(%ebp),%eax
  800d74:	8d 50 01             	lea    0x1(%eax),%edx
  800d77:	89 55 10             	mov    %edx,0x10(%ebp)
  800d7a:	8a 00                	mov    (%eax),%al
  800d7c:	0f b6 d8             	movzbl %al,%ebx
  800d7f:	83 fb 25             	cmp    $0x25,%ebx
  800d82:	75 d6                	jne    800d5a <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800d84:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800d88:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800d8f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800d96:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800d9d:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800da4:	8b 45 10             	mov    0x10(%ebp),%eax
  800da7:	8d 50 01             	lea    0x1(%eax),%edx
  800daa:	89 55 10             	mov    %edx,0x10(%ebp)
  800dad:	8a 00                	mov    (%eax),%al
  800daf:	0f b6 d8             	movzbl %al,%ebx
  800db2:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800db5:	83 f8 5b             	cmp    $0x5b,%eax
  800db8:	0f 87 3d 03 00 00    	ja     8010fb <vprintfmt+0x3ab>
  800dbe:	8b 04 85 58 3e 80 00 	mov    0x803e58(,%eax,4),%eax
  800dc5:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800dc7:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800dcb:	eb d7                	jmp    800da4 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800dcd:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800dd1:	eb d1                	jmp    800da4 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800dd3:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800dda:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800ddd:	89 d0                	mov    %edx,%eax
  800ddf:	c1 e0 02             	shl    $0x2,%eax
  800de2:	01 d0                	add    %edx,%eax
  800de4:	01 c0                	add    %eax,%eax
  800de6:	01 d8                	add    %ebx,%eax
  800de8:	83 e8 30             	sub    $0x30,%eax
  800deb:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800dee:	8b 45 10             	mov    0x10(%ebp),%eax
  800df1:	8a 00                	mov    (%eax),%al
  800df3:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800df6:	83 fb 2f             	cmp    $0x2f,%ebx
  800df9:	7e 3e                	jle    800e39 <vprintfmt+0xe9>
  800dfb:	83 fb 39             	cmp    $0x39,%ebx
  800dfe:	7f 39                	jg     800e39 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800e00:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800e03:	eb d5                	jmp    800dda <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800e05:	8b 45 14             	mov    0x14(%ebp),%eax
  800e08:	83 c0 04             	add    $0x4,%eax
  800e0b:	89 45 14             	mov    %eax,0x14(%ebp)
  800e0e:	8b 45 14             	mov    0x14(%ebp),%eax
  800e11:	83 e8 04             	sub    $0x4,%eax
  800e14:	8b 00                	mov    (%eax),%eax
  800e16:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800e19:	eb 1f                	jmp    800e3a <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800e1b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e1f:	79 83                	jns    800da4 <vprintfmt+0x54>
				width = 0;
  800e21:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800e28:	e9 77 ff ff ff       	jmp    800da4 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e2d:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e34:	e9 6b ff ff ff       	jmp    800da4 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e39:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e3a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e3e:	0f 89 60 ff ff ff    	jns    800da4 <vprintfmt+0x54>
				width = precision, precision = -1;
  800e44:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e47:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e4a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e51:	e9 4e ff ff ff       	jmp    800da4 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e56:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e59:	e9 46 ff ff ff       	jmp    800da4 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e5e:	8b 45 14             	mov    0x14(%ebp),%eax
  800e61:	83 c0 04             	add    $0x4,%eax
  800e64:	89 45 14             	mov    %eax,0x14(%ebp)
  800e67:	8b 45 14             	mov    0x14(%ebp),%eax
  800e6a:	83 e8 04             	sub    $0x4,%eax
  800e6d:	8b 00                	mov    (%eax),%eax
  800e6f:	83 ec 08             	sub    $0x8,%esp
  800e72:	ff 75 0c             	pushl  0xc(%ebp)
  800e75:	50                   	push   %eax
  800e76:	8b 45 08             	mov    0x8(%ebp),%eax
  800e79:	ff d0                	call   *%eax
  800e7b:	83 c4 10             	add    $0x10,%esp
			break;
  800e7e:	e9 9b 02 00 00       	jmp    80111e <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800e83:	8b 45 14             	mov    0x14(%ebp),%eax
  800e86:	83 c0 04             	add    $0x4,%eax
  800e89:	89 45 14             	mov    %eax,0x14(%ebp)
  800e8c:	8b 45 14             	mov    0x14(%ebp),%eax
  800e8f:	83 e8 04             	sub    $0x4,%eax
  800e92:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800e94:	85 db                	test   %ebx,%ebx
  800e96:	79 02                	jns    800e9a <vprintfmt+0x14a>
				err = -err;
  800e98:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800e9a:	83 fb 64             	cmp    $0x64,%ebx
  800e9d:	7f 0b                	jg     800eaa <vprintfmt+0x15a>
  800e9f:	8b 34 9d a0 3c 80 00 	mov    0x803ca0(,%ebx,4),%esi
  800ea6:	85 f6                	test   %esi,%esi
  800ea8:	75 19                	jne    800ec3 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800eaa:	53                   	push   %ebx
  800eab:	68 45 3e 80 00       	push   $0x803e45
  800eb0:	ff 75 0c             	pushl  0xc(%ebp)
  800eb3:	ff 75 08             	pushl  0x8(%ebp)
  800eb6:	e8 70 02 00 00       	call   80112b <printfmt>
  800ebb:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800ebe:	e9 5b 02 00 00       	jmp    80111e <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ec3:	56                   	push   %esi
  800ec4:	68 4e 3e 80 00       	push   $0x803e4e
  800ec9:	ff 75 0c             	pushl  0xc(%ebp)
  800ecc:	ff 75 08             	pushl  0x8(%ebp)
  800ecf:	e8 57 02 00 00       	call   80112b <printfmt>
  800ed4:	83 c4 10             	add    $0x10,%esp
			break;
  800ed7:	e9 42 02 00 00       	jmp    80111e <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800edc:	8b 45 14             	mov    0x14(%ebp),%eax
  800edf:	83 c0 04             	add    $0x4,%eax
  800ee2:	89 45 14             	mov    %eax,0x14(%ebp)
  800ee5:	8b 45 14             	mov    0x14(%ebp),%eax
  800ee8:	83 e8 04             	sub    $0x4,%eax
  800eeb:	8b 30                	mov    (%eax),%esi
  800eed:	85 f6                	test   %esi,%esi
  800eef:	75 05                	jne    800ef6 <vprintfmt+0x1a6>
				p = "(null)";
  800ef1:	be 51 3e 80 00       	mov    $0x803e51,%esi
			if (width > 0 && padc != '-')
  800ef6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800efa:	7e 6d                	jle    800f69 <vprintfmt+0x219>
  800efc:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800f00:	74 67                	je     800f69 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800f02:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f05:	83 ec 08             	sub    $0x8,%esp
  800f08:	50                   	push   %eax
  800f09:	56                   	push   %esi
  800f0a:	e8 1e 03 00 00       	call   80122d <strnlen>
  800f0f:	83 c4 10             	add    $0x10,%esp
  800f12:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800f15:	eb 16                	jmp    800f2d <vprintfmt+0x1dd>
					putch(padc, putdat);
  800f17:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800f1b:	83 ec 08             	sub    $0x8,%esp
  800f1e:	ff 75 0c             	pushl  0xc(%ebp)
  800f21:	50                   	push   %eax
  800f22:	8b 45 08             	mov    0x8(%ebp),%eax
  800f25:	ff d0                	call   *%eax
  800f27:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f2a:	ff 4d e4             	decl   -0x1c(%ebp)
  800f2d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f31:	7f e4                	jg     800f17 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f33:	eb 34                	jmp    800f69 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f35:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f39:	74 1c                	je     800f57 <vprintfmt+0x207>
  800f3b:	83 fb 1f             	cmp    $0x1f,%ebx
  800f3e:	7e 05                	jle    800f45 <vprintfmt+0x1f5>
  800f40:	83 fb 7e             	cmp    $0x7e,%ebx
  800f43:	7e 12                	jle    800f57 <vprintfmt+0x207>
					putch('?', putdat);
  800f45:	83 ec 08             	sub    $0x8,%esp
  800f48:	ff 75 0c             	pushl  0xc(%ebp)
  800f4b:	6a 3f                	push   $0x3f
  800f4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f50:	ff d0                	call   *%eax
  800f52:	83 c4 10             	add    $0x10,%esp
  800f55:	eb 0f                	jmp    800f66 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f57:	83 ec 08             	sub    $0x8,%esp
  800f5a:	ff 75 0c             	pushl  0xc(%ebp)
  800f5d:	53                   	push   %ebx
  800f5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f61:	ff d0                	call   *%eax
  800f63:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f66:	ff 4d e4             	decl   -0x1c(%ebp)
  800f69:	89 f0                	mov    %esi,%eax
  800f6b:	8d 70 01             	lea    0x1(%eax),%esi
  800f6e:	8a 00                	mov    (%eax),%al
  800f70:	0f be d8             	movsbl %al,%ebx
  800f73:	85 db                	test   %ebx,%ebx
  800f75:	74 24                	je     800f9b <vprintfmt+0x24b>
  800f77:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f7b:	78 b8                	js     800f35 <vprintfmt+0x1e5>
  800f7d:	ff 4d e0             	decl   -0x20(%ebp)
  800f80:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f84:	79 af                	jns    800f35 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f86:	eb 13                	jmp    800f9b <vprintfmt+0x24b>
				putch(' ', putdat);
  800f88:	83 ec 08             	sub    $0x8,%esp
  800f8b:	ff 75 0c             	pushl  0xc(%ebp)
  800f8e:	6a 20                	push   $0x20
  800f90:	8b 45 08             	mov    0x8(%ebp),%eax
  800f93:	ff d0                	call   *%eax
  800f95:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f98:	ff 4d e4             	decl   -0x1c(%ebp)
  800f9b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f9f:	7f e7                	jg     800f88 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800fa1:	e9 78 01 00 00       	jmp    80111e <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800fa6:	83 ec 08             	sub    $0x8,%esp
  800fa9:	ff 75 e8             	pushl  -0x18(%ebp)
  800fac:	8d 45 14             	lea    0x14(%ebp),%eax
  800faf:	50                   	push   %eax
  800fb0:	e8 3c fd ff ff       	call   800cf1 <getint>
  800fb5:	83 c4 10             	add    $0x10,%esp
  800fb8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fbb:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800fbe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc4:	85 d2                	test   %edx,%edx
  800fc6:	79 23                	jns    800feb <vprintfmt+0x29b>
				putch('-', putdat);
  800fc8:	83 ec 08             	sub    $0x8,%esp
  800fcb:	ff 75 0c             	pushl  0xc(%ebp)
  800fce:	6a 2d                	push   $0x2d
  800fd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd3:	ff d0                	call   *%eax
  800fd5:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800fd8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fdb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fde:	f7 d8                	neg    %eax
  800fe0:	83 d2 00             	adc    $0x0,%edx
  800fe3:	f7 da                	neg    %edx
  800fe5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fe8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800feb:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ff2:	e9 bc 00 00 00       	jmp    8010b3 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800ff7:	83 ec 08             	sub    $0x8,%esp
  800ffa:	ff 75 e8             	pushl  -0x18(%ebp)
  800ffd:	8d 45 14             	lea    0x14(%ebp),%eax
  801000:	50                   	push   %eax
  801001:	e8 84 fc ff ff       	call   800c8a <getuint>
  801006:	83 c4 10             	add    $0x10,%esp
  801009:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80100c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80100f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801016:	e9 98 00 00 00       	jmp    8010b3 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80101b:	83 ec 08             	sub    $0x8,%esp
  80101e:	ff 75 0c             	pushl  0xc(%ebp)
  801021:	6a 58                	push   $0x58
  801023:	8b 45 08             	mov    0x8(%ebp),%eax
  801026:	ff d0                	call   *%eax
  801028:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80102b:	83 ec 08             	sub    $0x8,%esp
  80102e:	ff 75 0c             	pushl  0xc(%ebp)
  801031:	6a 58                	push   $0x58
  801033:	8b 45 08             	mov    0x8(%ebp),%eax
  801036:	ff d0                	call   *%eax
  801038:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80103b:	83 ec 08             	sub    $0x8,%esp
  80103e:	ff 75 0c             	pushl  0xc(%ebp)
  801041:	6a 58                	push   $0x58
  801043:	8b 45 08             	mov    0x8(%ebp),%eax
  801046:	ff d0                	call   *%eax
  801048:	83 c4 10             	add    $0x10,%esp
			break;
  80104b:	e9 ce 00 00 00       	jmp    80111e <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801050:	83 ec 08             	sub    $0x8,%esp
  801053:	ff 75 0c             	pushl  0xc(%ebp)
  801056:	6a 30                	push   $0x30
  801058:	8b 45 08             	mov    0x8(%ebp),%eax
  80105b:	ff d0                	call   *%eax
  80105d:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801060:	83 ec 08             	sub    $0x8,%esp
  801063:	ff 75 0c             	pushl  0xc(%ebp)
  801066:	6a 78                	push   $0x78
  801068:	8b 45 08             	mov    0x8(%ebp),%eax
  80106b:	ff d0                	call   *%eax
  80106d:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801070:	8b 45 14             	mov    0x14(%ebp),%eax
  801073:	83 c0 04             	add    $0x4,%eax
  801076:	89 45 14             	mov    %eax,0x14(%ebp)
  801079:	8b 45 14             	mov    0x14(%ebp),%eax
  80107c:	83 e8 04             	sub    $0x4,%eax
  80107f:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801081:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801084:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80108b:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801092:	eb 1f                	jmp    8010b3 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801094:	83 ec 08             	sub    $0x8,%esp
  801097:	ff 75 e8             	pushl  -0x18(%ebp)
  80109a:	8d 45 14             	lea    0x14(%ebp),%eax
  80109d:	50                   	push   %eax
  80109e:	e8 e7 fb ff ff       	call   800c8a <getuint>
  8010a3:	83 c4 10             	add    $0x10,%esp
  8010a6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010a9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8010ac:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8010b3:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8010b7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8010ba:	83 ec 04             	sub    $0x4,%esp
  8010bd:	52                   	push   %edx
  8010be:	ff 75 e4             	pushl  -0x1c(%ebp)
  8010c1:	50                   	push   %eax
  8010c2:	ff 75 f4             	pushl  -0xc(%ebp)
  8010c5:	ff 75 f0             	pushl  -0x10(%ebp)
  8010c8:	ff 75 0c             	pushl  0xc(%ebp)
  8010cb:	ff 75 08             	pushl  0x8(%ebp)
  8010ce:	e8 00 fb ff ff       	call   800bd3 <printnum>
  8010d3:	83 c4 20             	add    $0x20,%esp
			break;
  8010d6:	eb 46                	jmp    80111e <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8010d8:	83 ec 08             	sub    $0x8,%esp
  8010db:	ff 75 0c             	pushl  0xc(%ebp)
  8010de:	53                   	push   %ebx
  8010df:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e2:	ff d0                	call   *%eax
  8010e4:	83 c4 10             	add    $0x10,%esp
			break;
  8010e7:	eb 35                	jmp    80111e <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8010e9:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
			break;
  8010f0:	eb 2c                	jmp    80111e <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8010f2:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
			break;
  8010f9:	eb 23                	jmp    80111e <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8010fb:	83 ec 08             	sub    $0x8,%esp
  8010fe:	ff 75 0c             	pushl  0xc(%ebp)
  801101:	6a 25                	push   $0x25
  801103:	8b 45 08             	mov    0x8(%ebp),%eax
  801106:	ff d0                	call   *%eax
  801108:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80110b:	ff 4d 10             	decl   0x10(%ebp)
  80110e:	eb 03                	jmp    801113 <vprintfmt+0x3c3>
  801110:	ff 4d 10             	decl   0x10(%ebp)
  801113:	8b 45 10             	mov    0x10(%ebp),%eax
  801116:	48                   	dec    %eax
  801117:	8a 00                	mov    (%eax),%al
  801119:	3c 25                	cmp    $0x25,%al
  80111b:	75 f3                	jne    801110 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80111d:	90                   	nop
		}
	}
  80111e:	e9 35 fc ff ff       	jmp    800d58 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801123:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801124:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801127:	5b                   	pop    %ebx
  801128:	5e                   	pop    %esi
  801129:	5d                   	pop    %ebp
  80112a:	c3                   	ret    

0080112b <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80112b:	55                   	push   %ebp
  80112c:	89 e5                	mov    %esp,%ebp
  80112e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801131:	8d 45 10             	lea    0x10(%ebp),%eax
  801134:	83 c0 04             	add    $0x4,%eax
  801137:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80113a:	8b 45 10             	mov    0x10(%ebp),%eax
  80113d:	ff 75 f4             	pushl  -0xc(%ebp)
  801140:	50                   	push   %eax
  801141:	ff 75 0c             	pushl  0xc(%ebp)
  801144:	ff 75 08             	pushl  0x8(%ebp)
  801147:	e8 04 fc ff ff       	call   800d50 <vprintfmt>
  80114c:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80114f:	90                   	nop
  801150:	c9                   	leave  
  801151:	c3                   	ret    

00801152 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801152:	55                   	push   %ebp
  801153:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801155:	8b 45 0c             	mov    0xc(%ebp),%eax
  801158:	8b 40 08             	mov    0x8(%eax),%eax
  80115b:	8d 50 01             	lea    0x1(%eax),%edx
  80115e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801161:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801164:	8b 45 0c             	mov    0xc(%ebp),%eax
  801167:	8b 10                	mov    (%eax),%edx
  801169:	8b 45 0c             	mov    0xc(%ebp),%eax
  80116c:	8b 40 04             	mov    0x4(%eax),%eax
  80116f:	39 c2                	cmp    %eax,%edx
  801171:	73 12                	jae    801185 <sprintputch+0x33>
		*b->buf++ = ch;
  801173:	8b 45 0c             	mov    0xc(%ebp),%eax
  801176:	8b 00                	mov    (%eax),%eax
  801178:	8d 48 01             	lea    0x1(%eax),%ecx
  80117b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80117e:	89 0a                	mov    %ecx,(%edx)
  801180:	8b 55 08             	mov    0x8(%ebp),%edx
  801183:	88 10                	mov    %dl,(%eax)
}
  801185:	90                   	nop
  801186:	5d                   	pop    %ebp
  801187:	c3                   	ret    

00801188 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  801188:	55                   	push   %ebp
  801189:	89 e5                	mov    %esp,%ebp
  80118b:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80118e:	8b 45 08             	mov    0x8(%ebp),%eax
  801191:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801194:	8b 45 0c             	mov    0xc(%ebp),%eax
  801197:	8d 50 ff             	lea    -0x1(%eax),%edx
  80119a:	8b 45 08             	mov    0x8(%ebp),%eax
  80119d:	01 d0                	add    %edx,%eax
  80119f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011a2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8011a9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8011ad:	74 06                	je     8011b5 <vsnprintf+0x2d>
  8011af:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011b3:	7f 07                	jg     8011bc <vsnprintf+0x34>
		return -E_INVAL;
  8011b5:	b8 03 00 00 00       	mov    $0x3,%eax
  8011ba:	eb 20                	jmp    8011dc <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8011bc:	ff 75 14             	pushl  0x14(%ebp)
  8011bf:	ff 75 10             	pushl  0x10(%ebp)
  8011c2:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8011c5:	50                   	push   %eax
  8011c6:	68 52 11 80 00       	push   $0x801152
  8011cb:	e8 80 fb ff ff       	call   800d50 <vprintfmt>
  8011d0:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8011d3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011d6:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8011d9:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8011dc:	c9                   	leave  
  8011dd:	c3                   	ret    

008011de <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8011de:	55                   	push   %ebp
  8011df:	89 e5                	mov    %esp,%ebp
  8011e1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8011e4:	8d 45 10             	lea    0x10(%ebp),%eax
  8011e7:	83 c0 04             	add    $0x4,%eax
  8011ea:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8011ed:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f0:	ff 75 f4             	pushl  -0xc(%ebp)
  8011f3:	50                   	push   %eax
  8011f4:	ff 75 0c             	pushl  0xc(%ebp)
  8011f7:	ff 75 08             	pushl  0x8(%ebp)
  8011fa:	e8 89 ff ff ff       	call   801188 <vsnprintf>
  8011ff:	83 c4 10             	add    $0x10,%esp
  801202:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801205:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801208:	c9                   	leave  
  801209:	c3                   	ret    

0080120a <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80120a:	55                   	push   %ebp
  80120b:	89 e5                	mov    %esp,%ebp
  80120d:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801210:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801217:	eb 06                	jmp    80121f <strlen+0x15>
		n++;
  801219:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80121c:	ff 45 08             	incl   0x8(%ebp)
  80121f:	8b 45 08             	mov    0x8(%ebp),%eax
  801222:	8a 00                	mov    (%eax),%al
  801224:	84 c0                	test   %al,%al
  801226:	75 f1                	jne    801219 <strlen+0xf>
		n++;
	return n;
  801228:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80122b:	c9                   	leave  
  80122c:	c3                   	ret    

0080122d <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80122d:	55                   	push   %ebp
  80122e:	89 e5                	mov    %esp,%ebp
  801230:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801233:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80123a:	eb 09                	jmp    801245 <strnlen+0x18>
		n++;
  80123c:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80123f:	ff 45 08             	incl   0x8(%ebp)
  801242:	ff 4d 0c             	decl   0xc(%ebp)
  801245:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801249:	74 09                	je     801254 <strnlen+0x27>
  80124b:	8b 45 08             	mov    0x8(%ebp),%eax
  80124e:	8a 00                	mov    (%eax),%al
  801250:	84 c0                	test   %al,%al
  801252:	75 e8                	jne    80123c <strnlen+0xf>
		n++;
	return n;
  801254:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801257:	c9                   	leave  
  801258:	c3                   	ret    

00801259 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801259:	55                   	push   %ebp
  80125a:	89 e5                	mov    %esp,%ebp
  80125c:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  80125f:	8b 45 08             	mov    0x8(%ebp),%eax
  801262:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801265:	90                   	nop
  801266:	8b 45 08             	mov    0x8(%ebp),%eax
  801269:	8d 50 01             	lea    0x1(%eax),%edx
  80126c:	89 55 08             	mov    %edx,0x8(%ebp)
  80126f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801272:	8d 4a 01             	lea    0x1(%edx),%ecx
  801275:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801278:	8a 12                	mov    (%edx),%dl
  80127a:	88 10                	mov    %dl,(%eax)
  80127c:	8a 00                	mov    (%eax),%al
  80127e:	84 c0                	test   %al,%al
  801280:	75 e4                	jne    801266 <strcpy+0xd>
		/* do nothing */;
	return ret;
  801282:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801285:	c9                   	leave  
  801286:	c3                   	ret    

00801287 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  801287:	55                   	push   %ebp
  801288:	89 e5                	mov    %esp,%ebp
  80128a:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80128d:	8b 45 08             	mov    0x8(%ebp),%eax
  801290:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801293:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80129a:	eb 1f                	jmp    8012bb <strncpy+0x34>
		*dst++ = *src;
  80129c:	8b 45 08             	mov    0x8(%ebp),%eax
  80129f:	8d 50 01             	lea    0x1(%eax),%edx
  8012a2:	89 55 08             	mov    %edx,0x8(%ebp)
  8012a5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012a8:	8a 12                	mov    (%edx),%dl
  8012aa:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8012ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012af:	8a 00                	mov    (%eax),%al
  8012b1:	84 c0                	test   %al,%al
  8012b3:	74 03                	je     8012b8 <strncpy+0x31>
			src++;
  8012b5:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8012b8:	ff 45 fc             	incl   -0x4(%ebp)
  8012bb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012be:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012c1:	72 d9                	jb     80129c <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8012c3:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012c6:	c9                   	leave  
  8012c7:	c3                   	ret    

008012c8 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8012c8:	55                   	push   %ebp
  8012c9:	89 e5                	mov    %esp,%ebp
  8012cb:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8012ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8012d4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012d8:	74 30                	je     80130a <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8012da:	eb 16                	jmp    8012f2 <strlcpy+0x2a>
			*dst++ = *src++;
  8012dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8012df:	8d 50 01             	lea    0x1(%eax),%edx
  8012e2:	89 55 08             	mov    %edx,0x8(%ebp)
  8012e5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012e8:	8d 4a 01             	lea    0x1(%edx),%ecx
  8012eb:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8012ee:	8a 12                	mov    (%edx),%dl
  8012f0:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8012f2:	ff 4d 10             	decl   0x10(%ebp)
  8012f5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012f9:	74 09                	je     801304 <strlcpy+0x3c>
  8012fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012fe:	8a 00                	mov    (%eax),%al
  801300:	84 c0                	test   %al,%al
  801302:	75 d8                	jne    8012dc <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801304:	8b 45 08             	mov    0x8(%ebp),%eax
  801307:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80130a:	8b 55 08             	mov    0x8(%ebp),%edx
  80130d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801310:	29 c2                	sub    %eax,%edx
  801312:	89 d0                	mov    %edx,%eax
}
  801314:	c9                   	leave  
  801315:	c3                   	ret    

00801316 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801316:	55                   	push   %ebp
  801317:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801319:	eb 06                	jmp    801321 <strcmp+0xb>
		p++, q++;
  80131b:	ff 45 08             	incl   0x8(%ebp)
  80131e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801321:	8b 45 08             	mov    0x8(%ebp),%eax
  801324:	8a 00                	mov    (%eax),%al
  801326:	84 c0                	test   %al,%al
  801328:	74 0e                	je     801338 <strcmp+0x22>
  80132a:	8b 45 08             	mov    0x8(%ebp),%eax
  80132d:	8a 10                	mov    (%eax),%dl
  80132f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801332:	8a 00                	mov    (%eax),%al
  801334:	38 c2                	cmp    %al,%dl
  801336:	74 e3                	je     80131b <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801338:	8b 45 08             	mov    0x8(%ebp),%eax
  80133b:	8a 00                	mov    (%eax),%al
  80133d:	0f b6 d0             	movzbl %al,%edx
  801340:	8b 45 0c             	mov    0xc(%ebp),%eax
  801343:	8a 00                	mov    (%eax),%al
  801345:	0f b6 c0             	movzbl %al,%eax
  801348:	29 c2                	sub    %eax,%edx
  80134a:	89 d0                	mov    %edx,%eax
}
  80134c:	5d                   	pop    %ebp
  80134d:	c3                   	ret    

0080134e <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80134e:	55                   	push   %ebp
  80134f:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801351:	eb 09                	jmp    80135c <strncmp+0xe>
		n--, p++, q++;
  801353:	ff 4d 10             	decl   0x10(%ebp)
  801356:	ff 45 08             	incl   0x8(%ebp)
  801359:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80135c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801360:	74 17                	je     801379 <strncmp+0x2b>
  801362:	8b 45 08             	mov    0x8(%ebp),%eax
  801365:	8a 00                	mov    (%eax),%al
  801367:	84 c0                	test   %al,%al
  801369:	74 0e                	je     801379 <strncmp+0x2b>
  80136b:	8b 45 08             	mov    0x8(%ebp),%eax
  80136e:	8a 10                	mov    (%eax),%dl
  801370:	8b 45 0c             	mov    0xc(%ebp),%eax
  801373:	8a 00                	mov    (%eax),%al
  801375:	38 c2                	cmp    %al,%dl
  801377:	74 da                	je     801353 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801379:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80137d:	75 07                	jne    801386 <strncmp+0x38>
		return 0;
  80137f:	b8 00 00 00 00       	mov    $0x0,%eax
  801384:	eb 14                	jmp    80139a <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801386:	8b 45 08             	mov    0x8(%ebp),%eax
  801389:	8a 00                	mov    (%eax),%al
  80138b:	0f b6 d0             	movzbl %al,%edx
  80138e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801391:	8a 00                	mov    (%eax),%al
  801393:	0f b6 c0             	movzbl %al,%eax
  801396:	29 c2                	sub    %eax,%edx
  801398:	89 d0                	mov    %edx,%eax
}
  80139a:	5d                   	pop    %ebp
  80139b:	c3                   	ret    

0080139c <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80139c:	55                   	push   %ebp
  80139d:	89 e5                	mov    %esp,%ebp
  80139f:	83 ec 04             	sub    $0x4,%esp
  8013a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a5:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8013a8:	eb 12                	jmp    8013bc <strchr+0x20>
		if (*s == c)
  8013aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ad:	8a 00                	mov    (%eax),%al
  8013af:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8013b2:	75 05                	jne    8013b9 <strchr+0x1d>
			return (char *) s;
  8013b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b7:	eb 11                	jmp    8013ca <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8013b9:	ff 45 08             	incl   0x8(%ebp)
  8013bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bf:	8a 00                	mov    (%eax),%al
  8013c1:	84 c0                	test   %al,%al
  8013c3:	75 e5                	jne    8013aa <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8013c5:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8013ca:	c9                   	leave  
  8013cb:	c3                   	ret    

008013cc <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8013cc:	55                   	push   %ebp
  8013cd:	89 e5                	mov    %esp,%ebp
  8013cf:	83 ec 04             	sub    $0x4,%esp
  8013d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d5:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8013d8:	eb 0d                	jmp    8013e7 <strfind+0x1b>
		if (*s == c)
  8013da:	8b 45 08             	mov    0x8(%ebp),%eax
  8013dd:	8a 00                	mov    (%eax),%al
  8013df:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8013e2:	74 0e                	je     8013f2 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8013e4:	ff 45 08             	incl   0x8(%ebp)
  8013e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ea:	8a 00                	mov    (%eax),%al
  8013ec:	84 c0                	test   %al,%al
  8013ee:	75 ea                	jne    8013da <strfind+0xe>
  8013f0:	eb 01                	jmp    8013f3 <strfind+0x27>
		if (*s == c)
			break;
  8013f2:	90                   	nop
	return (char *) s;
  8013f3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8013f6:	c9                   	leave  
  8013f7:	c3                   	ret    

008013f8 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8013f8:	55                   	push   %ebp
  8013f9:	89 e5                	mov    %esp,%ebp
  8013fb:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8013fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801401:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801404:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801408:	76 63                	jbe    80146d <memset+0x75>
		uint64 data_block = c;
  80140a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80140d:	99                   	cltd   
  80140e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801411:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801414:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801417:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80141a:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80141e:	c1 e0 08             	shl    $0x8,%eax
  801421:	09 45 f0             	or     %eax,-0x10(%ebp)
  801424:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801427:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80142a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80142d:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801431:	c1 e0 10             	shl    $0x10,%eax
  801434:	09 45 f0             	or     %eax,-0x10(%ebp)
  801437:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80143a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80143d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801440:	89 c2                	mov    %eax,%edx
  801442:	b8 00 00 00 00       	mov    $0x0,%eax
  801447:	09 45 f0             	or     %eax,-0x10(%ebp)
  80144a:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80144d:	eb 18                	jmp    801467 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80144f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801452:	8d 41 08             	lea    0x8(%ecx),%eax
  801455:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801458:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80145b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80145e:	89 01                	mov    %eax,(%ecx)
  801460:	89 51 04             	mov    %edx,0x4(%ecx)
  801463:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801467:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80146b:	77 e2                	ja     80144f <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80146d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801471:	74 23                	je     801496 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801473:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801476:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801479:	eb 0e                	jmp    801489 <memset+0x91>
			*p8++ = (uint8)c;
  80147b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80147e:	8d 50 01             	lea    0x1(%eax),%edx
  801481:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801484:	8b 55 0c             	mov    0xc(%ebp),%edx
  801487:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801489:	8b 45 10             	mov    0x10(%ebp),%eax
  80148c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80148f:	89 55 10             	mov    %edx,0x10(%ebp)
  801492:	85 c0                	test   %eax,%eax
  801494:	75 e5                	jne    80147b <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801496:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801499:	c9                   	leave  
  80149a:	c3                   	ret    

0080149b <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80149b:	55                   	push   %ebp
  80149c:	89 e5                	mov    %esp,%ebp
  80149e:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8014a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8014a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014aa:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8014ad:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8014b1:	76 24                	jbe    8014d7 <memcpy+0x3c>
		while(n >= 8){
  8014b3:	eb 1c                	jmp    8014d1 <memcpy+0x36>
			*d64 = *s64;
  8014b5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014b8:	8b 50 04             	mov    0x4(%eax),%edx
  8014bb:	8b 00                	mov    (%eax),%eax
  8014bd:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8014c0:	89 01                	mov    %eax,(%ecx)
  8014c2:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8014c5:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8014c9:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8014cd:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8014d1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8014d5:	77 de                	ja     8014b5 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8014d7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014db:	74 31                	je     80150e <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8014dd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014e0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8014e3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014e6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8014e9:	eb 16                	jmp    801501 <memcpy+0x66>
			*d8++ = *s8++;
  8014eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8014ee:	8d 50 01             	lea    0x1(%eax),%edx
  8014f1:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8014f4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014f7:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014fa:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8014fd:	8a 12                	mov    (%edx),%dl
  8014ff:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801501:	8b 45 10             	mov    0x10(%ebp),%eax
  801504:	8d 50 ff             	lea    -0x1(%eax),%edx
  801507:	89 55 10             	mov    %edx,0x10(%ebp)
  80150a:	85 c0                	test   %eax,%eax
  80150c:	75 dd                	jne    8014eb <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80150e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801511:	c9                   	leave  
  801512:	c3                   	ret    

00801513 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801513:	55                   	push   %ebp
  801514:	89 e5                	mov    %esp,%ebp
  801516:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801519:	8b 45 0c             	mov    0xc(%ebp),%eax
  80151c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80151f:	8b 45 08             	mov    0x8(%ebp),%eax
  801522:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801525:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801528:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80152b:	73 50                	jae    80157d <memmove+0x6a>
  80152d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801530:	8b 45 10             	mov    0x10(%ebp),%eax
  801533:	01 d0                	add    %edx,%eax
  801535:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801538:	76 43                	jbe    80157d <memmove+0x6a>
		s += n;
  80153a:	8b 45 10             	mov    0x10(%ebp),%eax
  80153d:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801540:	8b 45 10             	mov    0x10(%ebp),%eax
  801543:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801546:	eb 10                	jmp    801558 <memmove+0x45>
			*--d = *--s;
  801548:	ff 4d f8             	decl   -0x8(%ebp)
  80154b:	ff 4d fc             	decl   -0x4(%ebp)
  80154e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801551:	8a 10                	mov    (%eax),%dl
  801553:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801556:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801558:	8b 45 10             	mov    0x10(%ebp),%eax
  80155b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80155e:	89 55 10             	mov    %edx,0x10(%ebp)
  801561:	85 c0                	test   %eax,%eax
  801563:	75 e3                	jne    801548 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801565:	eb 23                	jmp    80158a <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801567:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80156a:	8d 50 01             	lea    0x1(%eax),%edx
  80156d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801570:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801573:	8d 4a 01             	lea    0x1(%edx),%ecx
  801576:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801579:	8a 12                	mov    (%edx),%dl
  80157b:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80157d:	8b 45 10             	mov    0x10(%ebp),%eax
  801580:	8d 50 ff             	lea    -0x1(%eax),%edx
  801583:	89 55 10             	mov    %edx,0x10(%ebp)
  801586:	85 c0                	test   %eax,%eax
  801588:	75 dd                	jne    801567 <memmove+0x54>
			*d++ = *s++;

	return dst;
  80158a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80158d:	c9                   	leave  
  80158e:	c3                   	ret    

0080158f <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80158f:	55                   	push   %ebp
  801590:	89 e5                	mov    %esp,%ebp
  801592:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801595:	8b 45 08             	mov    0x8(%ebp),%eax
  801598:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80159b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80159e:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8015a1:	eb 2a                	jmp    8015cd <memcmp+0x3e>
		if (*s1 != *s2)
  8015a3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015a6:	8a 10                	mov    (%eax),%dl
  8015a8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015ab:	8a 00                	mov    (%eax),%al
  8015ad:	38 c2                	cmp    %al,%dl
  8015af:	74 16                	je     8015c7 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8015b1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015b4:	8a 00                	mov    (%eax),%al
  8015b6:	0f b6 d0             	movzbl %al,%edx
  8015b9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015bc:	8a 00                	mov    (%eax),%al
  8015be:	0f b6 c0             	movzbl %al,%eax
  8015c1:	29 c2                	sub    %eax,%edx
  8015c3:	89 d0                	mov    %edx,%eax
  8015c5:	eb 18                	jmp    8015df <memcmp+0x50>
		s1++, s2++;
  8015c7:	ff 45 fc             	incl   -0x4(%ebp)
  8015ca:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8015cd:	8b 45 10             	mov    0x10(%ebp),%eax
  8015d0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015d3:	89 55 10             	mov    %edx,0x10(%ebp)
  8015d6:	85 c0                	test   %eax,%eax
  8015d8:	75 c9                	jne    8015a3 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8015da:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015df:	c9                   	leave  
  8015e0:	c3                   	ret    

008015e1 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8015e1:	55                   	push   %ebp
  8015e2:	89 e5                	mov    %esp,%ebp
  8015e4:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8015e7:	8b 55 08             	mov    0x8(%ebp),%edx
  8015ea:	8b 45 10             	mov    0x10(%ebp),%eax
  8015ed:	01 d0                	add    %edx,%eax
  8015ef:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8015f2:	eb 15                	jmp    801609 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8015f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f7:	8a 00                	mov    (%eax),%al
  8015f9:	0f b6 d0             	movzbl %al,%edx
  8015fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ff:	0f b6 c0             	movzbl %al,%eax
  801602:	39 c2                	cmp    %eax,%edx
  801604:	74 0d                	je     801613 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801606:	ff 45 08             	incl   0x8(%ebp)
  801609:	8b 45 08             	mov    0x8(%ebp),%eax
  80160c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80160f:	72 e3                	jb     8015f4 <memfind+0x13>
  801611:	eb 01                	jmp    801614 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801613:	90                   	nop
	return (void *) s;
  801614:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801617:	c9                   	leave  
  801618:	c3                   	ret    

00801619 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801619:	55                   	push   %ebp
  80161a:	89 e5                	mov    %esp,%ebp
  80161c:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80161f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801626:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80162d:	eb 03                	jmp    801632 <strtol+0x19>
		s++;
  80162f:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801632:	8b 45 08             	mov    0x8(%ebp),%eax
  801635:	8a 00                	mov    (%eax),%al
  801637:	3c 20                	cmp    $0x20,%al
  801639:	74 f4                	je     80162f <strtol+0x16>
  80163b:	8b 45 08             	mov    0x8(%ebp),%eax
  80163e:	8a 00                	mov    (%eax),%al
  801640:	3c 09                	cmp    $0x9,%al
  801642:	74 eb                	je     80162f <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801644:	8b 45 08             	mov    0x8(%ebp),%eax
  801647:	8a 00                	mov    (%eax),%al
  801649:	3c 2b                	cmp    $0x2b,%al
  80164b:	75 05                	jne    801652 <strtol+0x39>
		s++;
  80164d:	ff 45 08             	incl   0x8(%ebp)
  801650:	eb 13                	jmp    801665 <strtol+0x4c>
	else if (*s == '-')
  801652:	8b 45 08             	mov    0x8(%ebp),%eax
  801655:	8a 00                	mov    (%eax),%al
  801657:	3c 2d                	cmp    $0x2d,%al
  801659:	75 0a                	jne    801665 <strtol+0x4c>
		s++, neg = 1;
  80165b:	ff 45 08             	incl   0x8(%ebp)
  80165e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801665:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801669:	74 06                	je     801671 <strtol+0x58>
  80166b:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80166f:	75 20                	jne    801691 <strtol+0x78>
  801671:	8b 45 08             	mov    0x8(%ebp),%eax
  801674:	8a 00                	mov    (%eax),%al
  801676:	3c 30                	cmp    $0x30,%al
  801678:	75 17                	jne    801691 <strtol+0x78>
  80167a:	8b 45 08             	mov    0x8(%ebp),%eax
  80167d:	40                   	inc    %eax
  80167e:	8a 00                	mov    (%eax),%al
  801680:	3c 78                	cmp    $0x78,%al
  801682:	75 0d                	jne    801691 <strtol+0x78>
		s += 2, base = 16;
  801684:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801688:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80168f:	eb 28                	jmp    8016b9 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801691:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801695:	75 15                	jne    8016ac <strtol+0x93>
  801697:	8b 45 08             	mov    0x8(%ebp),%eax
  80169a:	8a 00                	mov    (%eax),%al
  80169c:	3c 30                	cmp    $0x30,%al
  80169e:	75 0c                	jne    8016ac <strtol+0x93>
		s++, base = 8;
  8016a0:	ff 45 08             	incl   0x8(%ebp)
  8016a3:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8016aa:	eb 0d                	jmp    8016b9 <strtol+0xa0>
	else if (base == 0)
  8016ac:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016b0:	75 07                	jne    8016b9 <strtol+0xa0>
		base = 10;
  8016b2:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8016b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016bc:	8a 00                	mov    (%eax),%al
  8016be:	3c 2f                	cmp    $0x2f,%al
  8016c0:	7e 19                	jle    8016db <strtol+0xc2>
  8016c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c5:	8a 00                	mov    (%eax),%al
  8016c7:	3c 39                	cmp    $0x39,%al
  8016c9:	7f 10                	jg     8016db <strtol+0xc2>
			dig = *s - '0';
  8016cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ce:	8a 00                	mov    (%eax),%al
  8016d0:	0f be c0             	movsbl %al,%eax
  8016d3:	83 e8 30             	sub    $0x30,%eax
  8016d6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016d9:	eb 42                	jmp    80171d <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8016db:	8b 45 08             	mov    0x8(%ebp),%eax
  8016de:	8a 00                	mov    (%eax),%al
  8016e0:	3c 60                	cmp    $0x60,%al
  8016e2:	7e 19                	jle    8016fd <strtol+0xe4>
  8016e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e7:	8a 00                	mov    (%eax),%al
  8016e9:	3c 7a                	cmp    $0x7a,%al
  8016eb:	7f 10                	jg     8016fd <strtol+0xe4>
			dig = *s - 'a' + 10;
  8016ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f0:	8a 00                	mov    (%eax),%al
  8016f2:	0f be c0             	movsbl %al,%eax
  8016f5:	83 e8 57             	sub    $0x57,%eax
  8016f8:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016fb:	eb 20                	jmp    80171d <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8016fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801700:	8a 00                	mov    (%eax),%al
  801702:	3c 40                	cmp    $0x40,%al
  801704:	7e 39                	jle    80173f <strtol+0x126>
  801706:	8b 45 08             	mov    0x8(%ebp),%eax
  801709:	8a 00                	mov    (%eax),%al
  80170b:	3c 5a                	cmp    $0x5a,%al
  80170d:	7f 30                	jg     80173f <strtol+0x126>
			dig = *s - 'A' + 10;
  80170f:	8b 45 08             	mov    0x8(%ebp),%eax
  801712:	8a 00                	mov    (%eax),%al
  801714:	0f be c0             	movsbl %al,%eax
  801717:	83 e8 37             	sub    $0x37,%eax
  80171a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80171d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801720:	3b 45 10             	cmp    0x10(%ebp),%eax
  801723:	7d 19                	jge    80173e <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801725:	ff 45 08             	incl   0x8(%ebp)
  801728:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80172b:	0f af 45 10          	imul   0x10(%ebp),%eax
  80172f:	89 c2                	mov    %eax,%edx
  801731:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801734:	01 d0                	add    %edx,%eax
  801736:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801739:	e9 7b ff ff ff       	jmp    8016b9 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80173e:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80173f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801743:	74 08                	je     80174d <strtol+0x134>
		*endptr = (char *) s;
  801745:	8b 45 0c             	mov    0xc(%ebp),%eax
  801748:	8b 55 08             	mov    0x8(%ebp),%edx
  80174b:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80174d:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801751:	74 07                	je     80175a <strtol+0x141>
  801753:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801756:	f7 d8                	neg    %eax
  801758:	eb 03                	jmp    80175d <strtol+0x144>
  80175a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80175d:	c9                   	leave  
  80175e:	c3                   	ret    

0080175f <ltostr>:

void
ltostr(long value, char *str)
{
  80175f:	55                   	push   %ebp
  801760:	89 e5                	mov    %esp,%ebp
  801762:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801765:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80176c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801773:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801777:	79 13                	jns    80178c <ltostr+0x2d>
	{
		neg = 1;
  801779:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801780:	8b 45 0c             	mov    0xc(%ebp),%eax
  801783:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801786:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801789:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80178c:	8b 45 08             	mov    0x8(%ebp),%eax
  80178f:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801794:	99                   	cltd   
  801795:	f7 f9                	idiv   %ecx
  801797:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80179a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80179d:	8d 50 01             	lea    0x1(%eax),%edx
  8017a0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8017a3:	89 c2                	mov    %eax,%edx
  8017a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017a8:	01 d0                	add    %edx,%eax
  8017aa:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8017ad:	83 c2 30             	add    $0x30,%edx
  8017b0:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8017b2:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8017b5:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8017ba:	f7 e9                	imul   %ecx
  8017bc:	c1 fa 02             	sar    $0x2,%edx
  8017bf:	89 c8                	mov    %ecx,%eax
  8017c1:	c1 f8 1f             	sar    $0x1f,%eax
  8017c4:	29 c2                	sub    %eax,%edx
  8017c6:	89 d0                	mov    %edx,%eax
  8017c8:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8017cb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017cf:	75 bb                	jne    80178c <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8017d1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8017d8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017db:	48                   	dec    %eax
  8017dc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8017df:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8017e3:	74 3d                	je     801822 <ltostr+0xc3>
		start = 1 ;
  8017e5:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8017ec:	eb 34                	jmp    801822 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8017ee:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017f4:	01 d0                	add    %edx,%eax
  8017f6:	8a 00                	mov    (%eax),%al
  8017f8:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8017fb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  801801:	01 c2                	add    %eax,%edx
  801803:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801806:	8b 45 0c             	mov    0xc(%ebp),%eax
  801809:	01 c8                	add    %ecx,%eax
  80180b:	8a 00                	mov    (%eax),%al
  80180d:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80180f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801812:	8b 45 0c             	mov    0xc(%ebp),%eax
  801815:	01 c2                	add    %eax,%edx
  801817:	8a 45 eb             	mov    -0x15(%ebp),%al
  80181a:	88 02                	mov    %al,(%edx)
		start++ ;
  80181c:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80181f:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801822:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801825:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801828:	7c c4                	jl     8017ee <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80182a:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80182d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801830:	01 d0                	add    %edx,%eax
  801832:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801835:	90                   	nop
  801836:	c9                   	leave  
  801837:	c3                   	ret    

00801838 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801838:	55                   	push   %ebp
  801839:	89 e5                	mov    %esp,%ebp
  80183b:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80183e:	ff 75 08             	pushl  0x8(%ebp)
  801841:	e8 c4 f9 ff ff       	call   80120a <strlen>
  801846:	83 c4 04             	add    $0x4,%esp
  801849:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80184c:	ff 75 0c             	pushl  0xc(%ebp)
  80184f:	e8 b6 f9 ff ff       	call   80120a <strlen>
  801854:	83 c4 04             	add    $0x4,%esp
  801857:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80185a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801861:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801868:	eb 17                	jmp    801881 <strcconcat+0x49>
		final[s] = str1[s] ;
  80186a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80186d:	8b 45 10             	mov    0x10(%ebp),%eax
  801870:	01 c2                	add    %eax,%edx
  801872:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801875:	8b 45 08             	mov    0x8(%ebp),%eax
  801878:	01 c8                	add    %ecx,%eax
  80187a:	8a 00                	mov    (%eax),%al
  80187c:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80187e:	ff 45 fc             	incl   -0x4(%ebp)
  801881:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801884:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801887:	7c e1                	jl     80186a <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801889:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801890:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801897:	eb 1f                	jmp    8018b8 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801899:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80189c:	8d 50 01             	lea    0x1(%eax),%edx
  80189f:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8018a2:	89 c2                	mov    %eax,%edx
  8018a4:	8b 45 10             	mov    0x10(%ebp),%eax
  8018a7:	01 c2                	add    %eax,%edx
  8018a9:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8018ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018af:	01 c8                	add    %ecx,%eax
  8018b1:	8a 00                	mov    (%eax),%al
  8018b3:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8018b5:	ff 45 f8             	incl   -0x8(%ebp)
  8018b8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018bb:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8018be:	7c d9                	jl     801899 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8018c0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8018c3:	8b 45 10             	mov    0x10(%ebp),%eax
  8018c6:	01 d0                	add    %edx,%eax
  8018c8:	c6 00 00             	movb   $0x0,(%eax)
}
  8018cb:	90                   	nop
  8018cc:	c9                   	leave  
  8018cd:	c3                   	ret    

008018ce <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8018ce:	55                   	push   %ebp
  8018cf:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8018d1:	8b 45 14             	mov    0x14(%ebp),%eax
  8018d4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8018da:	8b 45 14             	mov    0x14(%ebp),%eax
  8018dd:	8b 00                	mov    (%eax),%eax
  8018df:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018e6:	8b 45 10             	mov    0x10(%ebp),%eax
  8018e9:	01 d0                	add    %edx,%eax
  8018eb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8018f1:	eb 0c                	jmp    8018ff <strsplit+0x31>
			*string++ = 0;
  8018f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f6:	8d 50 01             	lea    0x1(%eax),%edx
  8018f9:	89 55 08             	mov    %edx,0x8(%ebp)
  8018fc:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8018ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801902:	8a 00                	mov    (%eax),%al
  801904:	84 c0                	test   %al,%al
  801906:	74 18                	je     801920 <strsplit+0x52>
  801908:	8b 45 08             	mov    0x8(%ebp),%eax
  80190b:	8a 00                	mov    (%eax),%al
  80190d:	0f be c0             	movsbl %al,%eax
  801910:	50                   	push   %eax
  801911:	ff 75 0c             	pushl  0xc(%ebp)
  801914:	e8 83 fa ff ff       	call   80139c <strchr>
  801919:	83 c4 08             	add    $0x8,%esp
  80191c:	85 c0                	test   %eax,%eax
  80191e:	75 d3                	jne    8018f3 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801920:	8b 45 08             	mov    0x8(%ebp),%eax
  801923:	8a 00                	mov    (%eax),%al
  801925:	84 c0                	test   %al,%al
  801927:	74 5a                	je     801983 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801929:	8b 45 14             	mov    0x14(%ebp),%eax
  80192c:	8b 00                	mov    (%eax),%eax
  80192e:	83 f8 0f             	cmp    $0xf,%eax
  801931:	75 07                	jne    80193a <strsplit+0x6c>
		{
			return 0;
  801933:	b8 00 00 00 00       	mov    $0x0,%eax
  801938:	eb 66                	jmp    8019a0 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80193a:	8b 45 14             	mov    0x14(%ebp),%eax
  80193d:	8b 00                	mov    (%eax),%eax
  80193f:	8d 48 01             	lea    0x1(%eax),%ecx
  801942:	8b 55 14             	mov    0x14(%ebp),%edx
  801945:	89 0a                	mov    %ecx,(%edx)
  801947:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80194e:	8b 45 10             	mov    0x10(%ebp),%eax
  801951:	01 c2                	add    %eax,%edx
  801953:	8b 45 08             	mov    0x8(%ebp),%eax
  801956:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801958:	eb 03                	jmp    80195d <strsplit+0x8f>
			string++;
  80195a:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80195d:	8b 45 08             	mov    0x8(%ebp),%eax
  801960:	8a 00                	mov    (%eax),%al
  801962:	84 c0                	test   %al,%al
  801964:	74 8b                	je     8018f1 <strsplit+0x23>
  801966:	8b 45 08             	mov    0x8(%ebp),%eax
  801969:	8a 00                	mov    (%eax),%al
  80196b:	0f be c0             	movsbl %al,%eax
  80196e:	50                   	push   %eax
  80196f:	ff 75 0c             	pushl  0xc(%ebp)
  801972:	e8 25 fa ff ff       	call   80139c <strchr>
  801977:	83 c4 08             	add    $0x8,%esp
  80197a:	85 c0                	test   %eax,%eax
  80197c:	74 dc                	je     80195a <strsplit+0x8c>
			string++;
	}
  80197e:	e9 6e ff ff ff       	jmp    8018f1 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801983:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801984:	8b 45 14             	mov    0x14(%ebp),%eax
  801987:	8b 00                	mov    (%eax),%eax
  801989:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801990:	8b 45 10             	mov    0x10(%ebp),%eax
  801993:	01 d0                	add    %edx,%eax
  801995:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80199b:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8019a0:	c9                   	leave  
  8019a1:	c3                   	ret    

008019a2 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8019a2:	55                   	push   %ebp
  8019a3:	89 e5                	mov    %esp,%ebp
  8019a5:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8019a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ab:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8019ae:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019b5:	eb 4a                	jmp    801a01 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8019b7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8019bd:	01 c2                	add    %eax,%edx
  8019bf:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019c5:	01 c8                	add    %ecx,%eax
  8019c7:	8a 00                	mov    (%eax),%al
  8019c9:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8019cb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019d1:	01 d0                	add    %edx,%eax
  8019d3:	8a 00                	mov    (%eax),%al
  8019d5:	3c 40                	cmp    $0x40,%al
  8019d7:	7e 25                	jle    8019fe <str2lower+0x5c>
  8019d9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019df:	01 d0                	add    %edx,%eax
  8019e1:	8a 00                	mov    (%eax),%al
  8019e3:	3c 5a                	cmp    $0x5a,%al
  8019e5:	7f 17                	jg     8019fe <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8019e7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ed:	01 d0                	add    %edx,%eax
  8019ef:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019f2:	8b 55 08             	mov    0x8(%ebp),%edx
  8019f5:	01 ca                	add    %ecx,%edx
  8019f7:	8a 12                	mov    (%edx),%dl
  8019f9:	83 c2 20             	add    $0x20,%edx
  8019fc:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8019fe:	ff 45 fc             	incl   -0x4(%ebp)
  801a01:	ff 75 0c             	pushl  0xc(%ebp)
  801a04:	e8 01 f8 ff ff       	call   80120a <strlen>
  801a09:	83 c4 04             	add    $0x4,%esp
  801a0c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801a0f:	7f a6                	jg     8019b7 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801a11:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801a14:	c9                   	leave  
  801a15:	c3                   	ret    

00801a16 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801a16:	55                   	push   %ebp
  801a17:	89 e5                	mov    %esp,%ebp
  801a19:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801a1c:	a1 08 50 80 00       	mov    0x805008,%eax
  801a21:	85 c0                	test   %eax,%eax
  801a23:	74 2d                	je     801a52 <uheap_init+0x3c>
	{
		buddy_init();
  801a25:	e8 bc 11 00 00       	call   802be6 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801a2a:	e8 66 10 00 00       	call   802a95 <sys_get_uheap_strategy>
  801a2f:	a3 48 50 90 00       	mov    %eax,0x905048
		uheapPageAllocStart = USER_HEAP_START;
  801a34:	c7 05 20 51 90 00 00 	movl   $0x80000000,0x905120
  801a3b:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801a3e:	c7 05 4c 50 90 00 00 	movl   $0x80000000,0x90504c
  801a45:	00 00 80 
		__firstTimeFlag = 0;
  801a48:	c7 05 08 50 80 00 00 	movl   $0x0,0x805008
  801a4f:	00 00 00 
	}
}
  801a52:	90                   	nop
  801a53:	c9                   	leave  
  801a54:	c3                   	ret    

00801a55 <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  801a55:	55                   	push   %ebp
  801a56:	89 e5                	mov    %esp,%ebp
  801a58:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  801a5b:	83 ec 0c             	sub    $0xc,%esp
  801a5e:	68 00 10 00 00       	push   $0x1000
  801a63:	e8 67 00 00 00       	call   801acf <malloc>
  801a68:	83 c4 10             	add    $0x10,%esp
  801a6b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  801a6e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801a72:	75 07                	jne    801a7b <create_buddy_space+0x26>
  801a74:	b8 00 00 00 00       	mov    $0x0,%eax
  801a79:	eb 1f                	jmp    801a9a <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801a7b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a7e:	05 00 00 00 80       	add    $0x80000000,%eax
  801a83:	c1 e8 0c             	shr    $0xc,%eax
  801a86:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  801a89:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a8c:	c7 04 85 40 50 88 00 	movl   $0x3,0x885040(,%eax,4)
  801a93:	03 00 00 00 
	return va;
  801a97:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801a9a:	c9                   	leave  
  801a9b:	c3                   	ret    

00801a9c <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  801a9c:	55                   	push   %ebp
  801a9d:	89 e5                	mov    %esp,%ebp
  801a9f:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801aa2:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa5:	05 00 00 00 80       	add    $0x80000000,%eax
  801aaa:	c1 e8 0c             	shr    $0xc,%eax
  801aad:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  801ab0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ab3:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801aba:	01 00 00 00 
	free(va);
  801abe:	83 ec 0c             	sub    $0xc,%esp
  801ac1:	ff 75 08             	pushl  0x8(%ebp)
  801ac4:	e8 c2 01 00 00       	call   801c8b <free>
  801ac9:	83 c4 10             	add    $0x10,%esp

}
  801acc:	90                   	nop
  801acd:	c9                   	leave  
  801ace:	c3                   	ret    

00801acf <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  801acf:	55                   	push   %ebp
  801ad0:	89 e5                	mov    %esp,%ebp
  801ad2:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801ad5:	e8 3c ff ff ff       	call   801a16 <uheap_init>
	if (size == 0) return NULL ;
  801ada:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801ade:	75 0a                	jne    801aea <malloc+0x1b>
  801ae0:	b8 00 00 00 00       	mov    $0x0,%eax
  801ae5:	e9 9f 01 00 00       	jmp    801c89 <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801aea:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801af1:	77 13                	ja     801b06 <malloc+0x37>
  801af3:	83 ec 0c             	sub    $0xc,%esp
  801af6:	ff 75 08             	pushl  0x8(%ebp)
  801af9:	e8 a3 11 00 00       	call   802ca1 <alloc_block>
  801afe:	83 c4 10             	add    $0x10,%esp
  801b01:	e9 83 01 00 00       	jmp    801c89 <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  801b06:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  801b0d:	8b 55 08             	mov    0x8(%ebp),%edx
  801b10:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801b13:	01 d0                	add    %edx,%eax
  801b15:	48                   	dec    %eax
  801b16:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801b19:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b1c:	ba 00 00 00 00       	mov    $0x0,%edx
  801b21:	f7 75 e4             	divl   -0x1c(%ebp)
  801b24:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b27:	29 d0                	sub    %edx,%eax
  801b29:	c1 e8 0c             	shr    $0xc,%eax
  801b2c:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  801b2f:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801b34:	05 00 00 00 80       	add    $0x80000000,%eax
  801b39:	c1 e8 0c             	shr    $0xc,%eax
  801b3c:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  801b3f:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  801b46:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  801b4d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  801b54:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  801b5b:	eb 64                	jmp    801bc1 <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  801b5d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b60:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801b67:	83 f8 02             	cmp    $0x2,%eax
  801b6a:	75 48                	jne    801bb4 <malloc+0xe5>
			if (areaSize[i] ==needed) {
  801b6c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b6f:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801b76:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b79:	75 08                	jne    801b83 <malloc+0xb4>
				start=i;
  801b7b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b7e:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  801b81:	eb 46                	jmp    801bc9 <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  801b83:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b86:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801b8d:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b90:	76 22                	jbe    801bb4 <malloc+0xe5>
  801b92:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b95:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801b9c:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801b9f:	76 13                	jbe    801bb4 <malloc+0xe5>
				worstIndex = i;
  801ba1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ba4:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  801ba7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801baa:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801bb1:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  801bb4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bb7:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801bbe:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  801bc1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bc4:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  801bc7:	72 94                	jb     801b5d <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  801bc9:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801bcd:	75 36                	jne    801c05 <malloc+0x136>
  801bcf:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801bd3:	74 30                	je     801c05 <malloc+0x136>
		start = worstIndex;
  801bd5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bd8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  801bdb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801bde:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801be1:	01 c2                	add    %eax,%edx
  801be3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801be6:	2b 45 dc             	sub    -0x24(%ebp),%eax
  801be9:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  801bf0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801bf3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801bf6:	01 d0                	add    %edx,%eax
  801bf8:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801bff:	02 00 00 00 
  801c03:	eb 43                	jmp    801c48 <malloc+0x179>

	else if (start ==NO_AREA){
  801c05:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801c09:	75 3d                	jne    801c48 <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  801c0b:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801c10:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801c15:	29 c2                	sub    %eax,%edx
  801c17:	89 d0                	mov    %edx,%eax
  801c19:	c1 e8 0c             	shr    $0xc,%eax
  801c1c:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  801c1f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c22:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801c25:	76 07                	jbe    801c2e <malloc+0x15f>
  801c27:	b8 00 00 00 00       	mov    $0x0,%eax
  801c2c:	eb 5b                	jmp    801c89 <malloc+0x1ba>

		start=usedPages;
  801c2e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c31:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  801c34:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c37:	c1 e0 0c             	shl    $0xc,%eax
  801c3a:	89 c2                	mov    %eax,%edx
  801c3c:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801c41:	01 d0                	add    %edx,%eax
  801c43:	a3 4c 50 90 00       	mov    %eax,0x90504c

	areaSize[start]= needed;
  801c48:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c4b:	8b 55 dc             	mov    -0x24(%ebp),%edx
  801c4e:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[start]= AREA_USED;
  801c55:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c58:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801c5f:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  801c63:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c66:	05 00 00 08 00       	add    $0x80000,%eax
  801c6b:	c1 e0 0c             	shl    $0xc,%eax
  801c6e:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  801c71:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c74:	c1 e0 0c             	shl    $0xc,%eax
  801c77:	83 ec 08             	sub    $0x8,%esp
  801c7a:	50                   	push   %eax
  801c7b:	ff 75 d0             	pushl  -0x30(%ebp)
  801c7e:	e8 47 0f 00 00       	call   802bca <sys_allocate_user_mem>
  801c83:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  801c86:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  801c89:	c9                   	leave  
  801c8a:	c3                   	ret    

00801c8b <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  801c8b:	55                   	push   %ebp
  801c8c:	89 e5                	mov    %esp,%ebp
  801c8e:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801c91:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c95:	0f 84 ea 01 00 00    	je     801e85 <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  801c9b:	8b 45 08             	mov    0x8(%ebp),%eax
  801c9e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  801ca1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801ca4:	85 c0                	test   %eax,%eax
  801ca6:	79 0a                	jns    801cb2 <free+0x27>
  801ca8:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801cad:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801cb0:	72 17                	jb     801cc9 <free+0x3e>
  801cb2:	83 ec 04             	sub    $0x4,%esp
  801cb5:	68 c8 3f 80 00       	push   $0x803fc8
  801cba:	68 86 00 00 00       	push   $0x86
  801cbf:	68 df 3f 80 00       	push   $0x803fdf
  801cc4:	e8 9a eb ff ff       	call   800863 <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  801cc9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801ccc:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801ccf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cd2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801cd7:	05 00 00 00 80       	add    $0x80000000,%eax
  801cdc:	c1 e8 0c             	shr    $0xc,%eax
  801cdf:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  801ce2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ce5:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801cec:	83 f8 03             	cmp    $0x3,%eax
  801cef:	75 13                	jne    801d04 <free+0x79>
		free_block(virtual_address);
  801cf1:	83 ec 0c             	sub    $0xc,%esp
  801cf4:	ff 75 08             	pushl  0x8(%ebp)
  801cf7:	e8 0b 13 00 00       	call   803007 <free_block>
  801cfc:	83 c4 10             	add    $0x10,%esp
		return;}
  801cff:	e9 82 01 00 00       	jmp    801e86 <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  801d04:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d07:	25 ff 0f 00 00       	and    $0xfff,%eax
  801d0c:	85 c0                	test   %eax,%eax
  801d0e:	75 0f                	jne    801d1f <free+0x94>
  801d10:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d13:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801d1a:	83 f8 01             	cmp    $0x1,%eax
  801d1d:	74 17                	je     801d36 <free+0xab>
  801d1f:	83 ec 04             	sub    $0x4,%esp
  801d22:	68 c8 3f 80 00       	push   $0x803fc8
  801d27:	68 8e 00 00 00       	push   $0x8e
  801d2c:	68 df 3f 80 00       	push   $0x803fdf
  801d31:	e8 2d eb ff ff       	call   800863 <_panic>

	uint32 n =areaSize[index];
  801d36:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d39:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801d40:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  801d43:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d46:	c1 e0 0c             	shl    $0xc,%eax
  801d49:	83 ec 08             	sub    $0x8,%esp
  801d4c:	50                   	push   %eax
  801d4d:	ff 75 e4             	pushl  -0x1c(%ebp)
  801d50:	e8 59 0e 00 00       	call   802bae <sys_free_user_mem>
  801d55:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  801d58:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d5b:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801d62:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  801d66:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801d6b:	05 00 00 00 80       	add    $0x80000000,%eax
  801d70:	c1 e8 0c             	shr    $0xc,%eax
  801d73:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  801d76:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d7c:	01 d0                	add    %edx,%eax
  801d7e:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  801d81:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801d84:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801d87:	73 45                	jae    801dce <free+0x143>
  801d89:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801d8c:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801d93:	83 f8 02             	cmp    $0x2,%eax
  801d96:	75 36                	jne    801dce <free+0x143>
		n +=areaSize[next];
  801d98:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801d9b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801da2:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  801da5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801da8:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801daf:	00 00 00 00 
		areaState[next] =AREA_NONE;
  801db3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801db6:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801dbd:	00 00 00 00 
		areaSize[index] =n;}
  801dc1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dc4:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801dc7:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)

	uint32 prev =NO_AREA;
  801dce:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  801dd5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  801ddc:	eb 13                	jmp    801df1 <free+0x166>
		prev =i;
  801dde:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801de1:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  801de4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801de7:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801dee:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  801df1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801df4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801df7:	72 e5                	jb     801dde <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  801df9:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  801dfd:	74 4b                	je     801e4a <free+0x1bf>
  801dff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e02:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801e09:	83 f8 02             	cmp    $0x2,%eax
  801e0c:	75 3c                	jne    801e4a <free+0x1bf>
		n +=areaSize[prev];
  801e0e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e11:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801e18:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  801e1b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e1e:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801e25:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801e29:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e2c:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801e33:	00 00 00 00 
		areaSize[prev] =n;
  801e37:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e3a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801e3d:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		index = prev;}
  801e44:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e47:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  801e4a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e4d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e50:	01 d0                	add    %edx,%eax
  801e52:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801e55:	75 2f                	jne    801e86 <free+0x1fb>
		areaSize[index] =0;
  801e57:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e5a:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801e61:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801e65:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e68:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801e6f:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  801e73:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e76:	05 00 00 08 00       	add    $0x80000,%eax
  801e7b:	c1 e0 0c             	shl    $0xc,%eax
  801e7e:	a3 4c 50 90 00       	mov    %eax,0x90504c
  801e83:	eb 01                	jmp    801e86 <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801e85:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  801e86:	c9                   	leave  
  801e87:	c3                   	ret    

00801e88 <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  801e88:	55                   	push   %ebp
  801e89:	89 e5                	mov    %esp,%ebp
  801e8b:	83 ec 58             	sub    $0x58,%esp
  801e8e:	8b 45 10             	mov    0x10(%ebp),%eax
  801e91:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801e94:	e8 7d fb ff ff       	call   801a16 <uheap_init>
	if (size == 0) return NULL ;
  801e99:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801e9d:	75 0a                	jne    801ea9 <smalloc+0x21>
  801e9f:	b8 00 00 00 00       	mov    $0x0,%eax
  801ea4:	e9 e4 02 00 00       	jmp    80218d <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801ea9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801ead:	75 0a                	jne    801eb9 <smalloc+0x31>
  801eaf:	b8 00 00 00 00       	mov    $0x0,%eax
  801eb4:	e9 d4 02 00 00       	jmp    80218d <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801eb9:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  801ec0:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ec3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ec6:	01 d0                	add    %edx,%eax
  801ec8:	48                   	dec    %eax
  801ec9:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  801ecc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ecf:	ba 00 00 00 00       	mov    $0x0,%edx
  801ed4:	f7 75 d8             	divl   -0x28(%ebp)
  801ed7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801eda:	29 d0                	sub    %edx,%eax
  801edc:	c1 e8 0c             	shr    $0xc,%eax
  801edf:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801ee2:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801ee7:	05 00 00 00 80       	add    $0x80000000,%eax
  801eec:	c1 e8 0c             	shr    $0xc,%eax
  801eef:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  801ef2:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  801ef9:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  801f00:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  801f07:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  801f0e:	eb 64                	jmp    801f74 <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  801f10:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f13:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801f1a:	83 f8 02             	cmp    $0x2,%eax
  801f1d:	75 48                	jne    801f67 <smalloc+0xdf>
		if (areaSize[i] == need){
  801f1f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f22:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f29:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801f2c:	75 08                	jne    801f36 <smalloc+0xae>
		 bgin = i;
  801f2e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f31:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  801f34:	eb 46                	jmp    801f7c <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  801f36:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f39:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f40:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801f43:	76 22                	jbe    801f67 <smalloc+0xdf>
  801f45:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f48:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f4f:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801f52:	76 13                	jbe    801f67 <smalloc+0xdf>
				gindex=i;
  801f54:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f57:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  801f5a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f5d:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f64:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  801f67:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f6a:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f71:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  801f74:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f77:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801f7a:	72 94                	jb     801f10 <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  801f7c:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801f80:	75 36                	jne    801fb8 <smalloc+0x130>
  801f82:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801f86:	74 30                	je     801fb8 <smalloc+0x130>
		bgin = gindex;
  801f88:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f8b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  801f8e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801f91:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801f94:	01 c2                	add    %eax,%edx
  801f96:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f99:	2b 45 d0             	sub    -0x30(%ebp),%eax
  801f9c:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  801fa3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801fa6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801fa9:	01 d0                	add    %edx,%eax
  801fab:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801fb2:	02 00 00 00 
  801fb6:	eb 46                	jmp    801ffe <smalloc+0x176>
	else if (bgin==NO_AREA) {
  801fb8:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801fbc:	75 40                	jne    801ffe <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801fbe:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801fc3:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801fc8:	29 c2                	sub    %eax,%edx
  801fca:	89 d0                	mov    %edx,%eax
  801fcc:	c1 e8 0c             	shr    $0xc,%eax
  801fcf:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  801fd2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801fd5:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801fd8:	76 0a                	jbe    801fe4 <smalloc+0x15c>
  801fda:	b8 00 00 00 00       	mov    $0x0,%eax
  801fdf:	e9 a9 01 00 00       	jmp    80218d <smalloc+0x305>
	bgin = uPag;
  801fe4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801fe7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  801fea:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801fed:	c1 e0 0c             	shl    $0xc,%eax
  801ff0:	89 c2                	mov    %eax,%edx
  801ff2:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801ff7:	01 d0                	add    %edx,%eax
  801ff9:	a3 4c 50 90 00       	mov    %eax,0x90504c
}
	areaSize[bgin]=need;
  801ffe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802001:	8b 55 d0             	mov    -0x30(%ebp),%edx
  802004:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin]=AREA_USED;
  80200b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80200e:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  802015:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  802019:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80201c:	05 00 00 08 00       	add    $0x80000,%eax
  802021:	c1 e0 0c             	shl    $0xc,%eax
  802024:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  802027:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80202a:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  80202e:	52                   	push   %edx
  80202f:	50                   	push   %eax
  802030:	ff 75 0c             	pushl  0xc(%ebp)
  802033:	ff 75 08             	pushl  0x8(%ebp)
  802036:	e8 2f 08 00 00       	call   80286a <sys_create_shared_object>
  80203b:	83 c4 10             	add    $0x10,%esp
  80203e:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  802041:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802045:	0f 89 3f 01 00 00    	jns    80218a <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  80204b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80204e:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802055:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  802058:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80205b:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802062:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802066:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80206b:	05 00 00 00 80       	add    $0x80000000,%eax
  802070:	c1 e8 0c             	shr    $0xc,%eax
  802073:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  802076:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802079:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80207c:	01 d0                	add    %edx,%eax
  80207e:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  802081:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802084:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802087:	73 45                	jae    8020ce <smalloc+0x246>
  802089:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80208c:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802093:	83 f8 02             	cmp    $0x2,%eax
  802096:	75 36                	jne    8020ce <smalloc+0x246>
				n +=areaSize[next];
  802098:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80209b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8020a2:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  8020a5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8020a8:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8020af:	00 00 00 00 
				areaState[next] = AREA_NONE;
  8020b3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8020b6:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8020bd:	00 00 00 00 
                areaSize[bgin] = n; }
  8020c1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020c4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8020c7:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			    uint32 pre = NO_AREA;
  8020ce:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  8020d5:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  8020dc:	eb 13                	jmp    8020f1 <smalloc+0x269>
				pre = scann;
  8020de:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020e1:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  8020e4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020e7:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8020ee:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  8020f1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020f4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8020f7:	72 e5                	jb     8020de <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  8020f9:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  8020fd:	74 4b                	je     80214a <smalloc+0x2c2>
  8020ff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802102:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802109:	83 f8 02             	cmp    $0x2,%eax
  80210c:	75 3c                	jne    80214a <smalloc+0x2c2>
				n+=areaSize[pre];
  80210e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802111:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802118:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  80211b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80211e:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802125:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  802129:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80212c:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802133:	00 00 00 00 
				areaSize[pre] = n;
  802137:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80213a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80213d:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
				bgin = pre;
  802144:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802147:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  80214a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80214d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802150:	01 d0                	add    %edx,%eax
  802152:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802155:	75 2c                	jne    802183 <smalloc+0x2fb>
				areaSize[bgin]= 0;
  802157:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80215a:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802161:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  802165:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802168:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80216f:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  802173:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802176:	05 00 00 08 00       	add    $0x80000,%eax
  80217b:	c1 e0 0c             	shl    $0xc,%eax
  80217e:	a3 4c 50 90 00       	mov    %eax,0x90504c
			return NULL; }
  802183:	b8 00 00 00 00       	mov    $0x0,%eax
  802188:	eb 03                	jmp    80218d <smalloc+0x305>
	return (void*)address;
  80218a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  80218d:	c9                   	leave  
  80218e:	c3                   	ret    

0080218f <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  80218f:	55                   	push   %ebp
  802190:	89 e5                	mov    %esp,%ebp
  802192:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802195:	e8 7c f8 ff ff       	call   801a16 <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  80219a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80219e:	75 0a                	jne    8021aa <sget+0x1b>
  8021a0:	b8 00 00 00 00       	mov    $0x0,%eax
  8021a5:	e9 08 03 00 00       	jmp    8024b2 <sget+0x323>
	int size = 0;
  8021aa:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8021b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8021b4:	83 ec 04             	sub    $0x4,%esp
  8021b7:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  8021ba:	52                   	push   %edx
  8021bb:	ff 75 0c             	pushl  0xc(%ebp)
  8021be:	50                   	push   %eax
  8021bf:	e8 d0 06 00 00       	call   802894 <sys_get_share_info>
  8021c4:	83 c4 10             	add    $0x10,%esp
  8021c7:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  8021ca:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  8021ce:	78 07                	js     8021d7 <sget+0x48>
  8021d0:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  8021d3:	85 c0                	test   %eax,%eax
  8021d5:	7f 0a                	jg     8021e1 <sget+0x52>
  8021d7:	b8 00 00 00 00       	mov    $0x0,%eax
  8021dc:	e9 d1 02 00 00       	jmp    8024b2 <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  8021e1:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  8021e8:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  8021eb:	89 c2                	mov    %eax,%edx
  8021ed:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021f0:	01 d0                	add    %edx,%eax
  8021f2:	48                   	dec    %eax
  8021f3:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8021f6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8021f9:	ba 00 00 00 00       	mov    $0x0,%edx
  8021fe:	f7 75 d4             	divl   -0x2c(%ebp)
  802201:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802204:	29 d0                	sub    %edx,%eax
  802206:	c1 e8 0c             	shr    $0xc,%eax
  802209:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  80220c:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802211:	05 00 00 00 80       	add    $0x80000000,%eax
  802216:	c1 e8 0c             	shr    $0xc,%eax
  802219:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  80221c:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  802223:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  80222a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  802231:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  802238:	eb 64                	jmp    80229e <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  80223a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80223d:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802244:	83 f8 02             	cmp    $0x2,%eax
  802247:	75 48                	jne    802291 <sget+0x102>
		if (areaSize[i]==need) {
  802249:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80224c:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802253:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802256:	75 08                	jne    802260 <sget+0xd1>
			bgin =i;
  802258:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80225b:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  80225e:	eb 46                	jmp    8022a6 <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  802260:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802263:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80226a:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80226d:	76 22                	jbe    802291 <sget+0x102>
  80226f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802272:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802279:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80227c:	76 13                	jbe    802291 <sget+0x102>
			gindex = i;
  80227e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802281:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  802284:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802287:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80228e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  802291:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802294:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80229b:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  80229e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022a1:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8022a4:	72 94                	jb     80223a <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  8022a6:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8022aa:	75 36                	jne    8022e2 <sget+0x153>
  8022ac:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8022b0:	74 30                	je     8022e2 <sget+0x153>
	 bgin = gindex;
  8022b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022b5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  8022b8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8022bb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022be:	01 c2                	add    %eax,%edx
  8022c0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022c3:	2b 45 cc             	sub    -0x34(%ebp),%eax
  8022c6:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  8022cd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8022d0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022d3:	01 d0                	add    %edx,%eax
  8022d5:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8022dc:	02 00 00 00 
  8022e0:	eb 46                	jmp    802328 <sget+0x199>
  8022e2:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8022e6:	75 40                	jne    802328 <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  8022e8:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8022ed:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8022f2:	29 c2                	sub    %eax,%edx
  8022f4:	89 d0                	mov    %edx,%eax
  8022f6:	c1 e8 0c             	shr    $0xc,%eax
  8022f9:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  8022fc:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022ff:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  802302:	76 0a                	jbe    80230e <sget+0x17f>
  802304:	b8 00 00 00 00       	mov    $0x0,%eax
  802309:	e9 a4 01 00 00       	jmp    8024b2 <sget+0x323>
		bgin = usPag;
  80230e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802311:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  802314:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802317:	c1 e0 0c             	shl    $0xc,%eax
  80231a:	89 c2                	mov    %eax,%edx
  80231c:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802321:	01 d0                	add    %edx,%eax
  802323:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
	areaSize[bgin] = need;
  802328:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80232b:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80232e:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin] = AREA_USED;
  802335:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802338:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  80233f:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  802343:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802346:	05 00 00 08 00       	add    $0x80000,%eax
  80234b:	c1 e0 0c             	shl    $0xc,%eax
  80234e:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  802351:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802354:	83 ec 08             	sub    $0x8,%esp
  802357:	50                   	push   %eax
  802358:	ff 75 d8             	pushl  -0x28(%ebp)
  80235b:	e8 52 05 00 00       	call   8028b2 <sys_get_shared_object>
  802360:	83 c4 10             	add    $0x10,%esp
  802363:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  802366:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80236a:	0f 89 3f 01 00 00    	jns    8024af <sget+0x320>
		uint32 n = areaSize[bgin];
  802370:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802373:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80237a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  80237d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802380:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802387:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  80238b:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802390:	05 00 00 00 80       	add    $0x80000000,%eax
  802395:	c1 e8 0c             	shr    $0xc,%eax
  802398:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  80239b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80239e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023a1:	01 d0                	add    %edx,%eax
  8023a3:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  8023a6:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8023a9:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8023ac:	73 45                	jae    8023f3 <sget+0x264>
  8023ae:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8023b1:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8023b8:	83 f8 02             	cmp    $0x2,%eax
  8023bb:	75 36                	jne    8023f3 <sget+0x264>
		n += areaSize[next];
  8023bd:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8023c0:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8023c7:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  8023ca:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8023cd:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8023d4:	00 00 00 00 
			areaState[next] = AREA_NONE;
  8023d8:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8023db:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8023e2:	00 00 00 00 
			areaSize[bgin] = n;}
  8023e6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023e9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8023ec:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		uint32 pre = NO_AREA;
  8023f3:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  8023fa:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  802401:	eb 13                	jmp    802416 <sget+0x287>
			 pre=scann;
  802403:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802406:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  802409:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80240c:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802413:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  802416:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802419:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80241c:	72 e5                	jb     802403 <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  80241e:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  802422:	74 4b                	je     80246f <sget+0x2e0>
  802424:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802427:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80242e:	83 f8 02             	cmp    $0x2,%eax
  802431:	75 3c                	jne    80246f <sget+0x2e0>
			n += areaSize[pre];
  802433:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802436:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80243d:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  802440:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802443:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  80244a:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  80244e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802451:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802458:	00 00 00 00 
			areaSize[pre]=n;
  80245c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80245f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802462:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			bgin = pre;}
  802469:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80246c:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  80246f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802472:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802475:	01 d0                	add    %edx,%eax
  802477:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80247a:	75 2c                	jne    8024a8 <sget+0x319>
			areaSize[bgin] = 0;
  80247c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80247f:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802486:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  80248a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80248d:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802494:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  802498:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80249b:	05 00 00 08 00       	add    $0x80000,%eax
  8024a0:	c1 e0 0c             	shl    $0xc,%eax
  8024a3:	a3 4c 50 90 00       	mov    %eax,0x90504c
		return NULL;
  8024a8:	b8 00 00 00 00       	mov    $0x0,%eax
  8024ad:	eb 03                	jmp    8024b2 <sget+0x323>
	}
	    return (void*)address;
  8024af:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  8024b2:	c9                   	leave  
  8024b3:	c3                   	ret    

008024b4 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8024b4:	55                   	push   %ebp
  8024b5:	89 e5                	mov    %esp,%ebp
  8024b7:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8024ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8024bd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  8024c0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024c3:	85 c0                	test   %eax,%eax
  8024c5:	79 16                	jns    8024dd <sfree+0x29>
  8024c7:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8024cc:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  8024cf:	73 0c                	jae    8024dd <sfree+0x29>
  8024d1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024d4:	25 ff 0f 00 00       	and    $0xfff,%eax
  8024d9:	85 c0                	test   %eax,%eax
  8024db:	74 17                	je     8024f4 <sfree+0x40>
  8024dd:	83 ec 04             	sub    $0x4,%esp
  8024e0:	68 eb 3f 80 00       	push   $0x803feb
  8024e5:	68 4e 01 00 00       	push   $0x14e
  8024ea:	68 df 3f 80 00       	push   $0x803fdf
  8024ef:	e8 6f e3 ff ff       	call   800863 <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  8024f4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024f7:	05 00 00 00 80       	add    $0x80000000,%eax
  8024fc:	c1 e8 0c             	shr    $0xc,%eax
  8024ff:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  802502:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802505:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80250c:	83 f8 01             	cmp    $0x1,%eax
  80250f:	74 17                	je     802528 <sfree+0x74>
  802511:	83 ec 04             	sub    $0x4,%esp
  802514:	68 eb 3f 80 00       	push   $0x803feb
  802519:	68 50 01 00 00       	push   $0x150
  80251e:	68 df 3f 80 00       	push   $0x803fdf
  802523:	e8 3b e3 ff ff       	call   800863 <_panic>
	sys_delete_shared_object(0, virtual_address);
  802528:	83 ec 08             	sub    $0x8,%esp
  80252b:	ff 75 08             	pushl  0x8(%ebp)
  80252e:	6a 00                	push   $0x0
  802530:	e8 9a 03 00 00       	call   8028cf <sys_delete_shared_object>
  802535:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  802538:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80253b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802542:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  802545:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802548:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  80254f:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802553:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802558:	05 00 00 00 80       	add    $0x80000000,%eax
  80255d:	c1 e8 0c             	shr    $0xc,%eax
  802560:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  802563:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802566:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802569:	01 d0                	add    %edx,%eax
  80256b:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  80256e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802571:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802574:	73 45                	jae    8025bb <sfree+0x107>
  802576:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802579:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802580:	83 f8 02             	cmp    $0x2,%eax
  802583:	75 36                	jne    8025bb <sfree+0x107>
			n += areaSize[next];
  802585:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802588:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80258f:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  802592:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802595:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  80259c:	00 00 00 00 
			areaState[next] = AREA_NONE;
  8025a0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8025a3:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8025aa:	00 00 00 00 
			areaSize[start] = n;
  8025ae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025b1:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8025b4:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  8025bb:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  8025c2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  8025c9:	eb 13                	jmp    8025de <sfree+0x12a>
		prev = k;
  8025cb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025ce:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  8025d1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025d4:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8025db:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  8025de:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025e1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8025e4:	72 e5                	jb     8025cb <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  8025e6:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  8025ea:	74 4b                	je     802637 <sfree+0x183>
  8025ec:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025ef:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8025f6:	83 f8 02             	cmp    $0x2,%eax
  8025f9:	75 3c                	jne    802637 <sfree+0x183>
		n += areaSize[prev];
  8025fb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025fe:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802605:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  802608:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80260b:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802612:	00 00 00 00 
		areaState[start] = AREA_NONE;
  802616:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802619:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802620:	00 00 00 00 
		areaSize[prev] = n;
  802624:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802627:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80262a:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		start = prev;
  802631:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802634:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  802637:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80263a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80263d:	01 d0                	add    %edx,%eax
  80263f:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802642:	75 2c                	jne    802670 <sfree+0x1bc>
		areaSize[start] = 0;
  802644:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802647:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  80264e:	00 00 00 00 
		areaState[start] = AREA_NONE;
  802652:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802655:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80265c:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  802660:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802663:	05 00 00 08 00       	add    $0x80000,%eax
  802668:	c1 e0 0c             	shl    $0xc,%eax
  80266b:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
}
  802670:	90                   	nop
  802671:	c9                   	leave  
  802672:	c3                   	ret    

00802673 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802673:	55                   	push   %ebp
  802674:	89 e5                	mov    %esp,%ebp
  802676:	57                   	push   %edi
  802677:	56                   	push   %esi
  802678:	53                   	push   %ebx
  802679:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80267c:	8b 45 08             	mov    0x8(%ebp),%eax
  80267f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802682:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802685:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802688:	8b 7d 18             	mov    0x18(%ebp),%edi
  80268b:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80268e:	cd 30                	int    $0x30
  802690:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802693:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802696:	83 c4 10             	add    $0x10,%esp
  802699:	5b                   	pop    %ebx
  80269a:	5e                   	pop    %esi
  80269b:	5f                   	pop    %edi
  80269c:	5d                   	pop    %ebp
  80269d:	c3                   	ret    

0080269e <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80269e:	55                   	push   %ebp
  80269f:	89 e5                	mov    %esp,%ebp
  8026a1:	83 ec 04             	sub    $0x4,%esp
  8026a4:	8b 45 10             	mov    0x10(%ebp),%eax
  8026a7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8026aa:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8026ad:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8026b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b4:	6a 00                	push   $0x0
  8026b6:	51                   	push   %ecx
  8026b7:	52                   	push   %edx
  8026b8:	ff 75 0c             	pushl  0xc(%ebp)
  8026bb:	50                   	push   %eax
  8026bc:	6a 00                	push   $0x0
  8026be:	e8 b0 ff ff ff       	call   802673 <syscall>
  8026c3:	83 c4 18             	add    $0x18,%esp
}
  8026c6:	90                   	nop
  8026c7:	c9                   	leave  
  8026c8:	c3                   	ret    

008026c9 <sys_cgetc>:

int
sys_cgetc(void)
{
  8026c9:	55                   	push   %ebp
  8026ca:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8026cc:	6a 00                	push   $0x0
  8026ce:	6a 00                	push   $0x0
  8026d0:	6a 00                	push   $0x0
  8026d2:	6a 00                	push   $0x0
  8026d4:	6a 00                	push   $0x0
  8026d6:	6a 02                	push   $0x2
  8026d8:	e8 96 ff ff ff       	call   802673 <syscall>
  8026dd:	83 c4 18             	add    $0x18,%esp
}
  8026e0:	c9                   	leave  
  8026e1:	c3                   	ret    

008026e2 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8026e2:	55                   	push   %ebp
  8026e3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8026e5:	6a 00                	push   $0x0
  8026e7:	6a 00                	push   $0x0
  8026e9:	6a 00                	push   $0x0
  8026eb:	6a 00                	push   $0x0
  8026ed:	6a 00                	push   $0x0
  8026ef:	6a 03                	push   $0x3
  8026f1:	e8 7d ff ff ff       	call   802673 <syscall>
  8026f6:	83 c4 18             	add    $0x18,%esp
}
  8026f9:	90                   	nop
  8026fa:	c9                   	leave  
  8026fb:	c3                   	ret    

008026fc <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8026fc:	55                   	push   %ebp
  8026fd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8026ff:	6a 00                	push   $0x0
  802701:	6a 00                	push   $0x0
  802703:	6a 00                	push   $0x0
  802705:	6a 00                	push   $0x0
  802707:	6a 00                	push   $0x0
  802709:	6a 04                	push   $0x4
  80270b:	e8 63 ff ff ff       	call   802673 <syscall>
  802710:	83 c4 18             	add    $0x18,%esp
}
  802713:	90                   	nop
  802714:	c9                   	leave  
  802715:	c3                   	ret    

00802716 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802716:	55                   	push   %ebp
  802717:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802719:	8b 55 0c             	mov    0xc(%ebp),%edx
  80271c:	8b 45 08             	mov    0x8(%ebp),%eax
  80271f:	6a 00                	push   $0x0
  802721:	6a 00                	push   $0x0
  802723:	6a 00                	push   $0x0
  802725:	52                   	push   %edx
  802726:	50                   	push   %eax
  802727:	6a 08                	push   $0x8
  802729:	e8 45 ff ff ff       	call   802673 <syscall>
  80272e:	83 c4 18             	add    $0x18,%esp
}
  802731:	c9                   	leave  
  802732:	c3                   	ret    

00802733 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802733:	55                   	push   %ebp
  802734:	89 e5                	mov    %esp,%ebp
  802736:	56                   	push   %esi
  802737:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802738:	8b 75 18             	mov    0x18(%ebp),%esi
  80273b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80273e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802741:	8b 55 0c             	mov    0xc(%ebp),%edx
  802744:	8b 45 08             	mov    0x8(%ebp),%eax
  802747:	56                   	push   %esi
  802748:	53                   	push   %ebx
  802749:	51                   	push   %ecx
  80274a:	52                   	push   %edx
  80274b:	50                   	push   %eax
  80274c:	6a 09                	push   $0x9
  80274e:	e8 20 ff ff ff       	call   802673 <syscall>
  802753:	83 c4 18             	add    $0x18,%esp
}
  802756:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802759:	5b                   	pop    %ebx
  80275a:	5e                   	pop    %esi
  80275b:	5d                   	pop    %ebp
  80275c:	c3                   	ret    

0080275d <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80275d:	55                   	push   %ebp
  80275e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802760:	6a 00                	push   $0x0
  802762:	6a 00                	push   $0x0
  802764:	6a 00                	push   $0x0
  802766:	6a 00                	push   $0x0
  802768:	ff 75 08             	pushl  0x8(%ebp)
  80276b:	6a 0a                	push   $0xa
  80276d:	e8 01 ff ff ff       	call   802673 <syscall>
  802772:	83 c4 18             	add    $0x18,%esp
}
  802775:	c9                   	leave  
  802776:	c3                   	ret    

00802777 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802777:	55                   	push   %ebp
  802778:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80277a:	6a 00                	push   $0x0
  80277c:	6a 00                	push   $0x0
  80277e:	6a 00                	push   $0x0
  802780:	ff 75 0c             	pushl  0xc(%ebp)
  802783:	ff 75 08             	pushl  0x8(%ebp)
  802786:	6a 0b                	push   $0xb
  802788:	e8 e6 fe ff ff       	call   802673 <syscall>
  80278d:	83 c4 18             	add    $0x18,%esp
}
  802790:	c9                   	leave  
  802791:	c3                   	ret    

00802792 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802792:	55                   	push   %ebp
  802793:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802795:	6a 00                	push   $0x0
  802797:	6a 00                	push   $0x0
  802799:	6a 00                	push   $0x0
  80279b:	6a 00                	push   $0x0
  80279d:	6a 00                	push   $0x0
  80279f:	6a 0c                	push   $0xc
  8027a1:	e8 cd fe ff ff       	call   802673 <syscall>
  8027a6:	83 c4 18             	add    $0x18,%esp
}
  8027a9:	c9                   	leave  
  8027aa:	c3                   	ret    

008027ab <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8027ab:	55                   	push   %ebp
  8027ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8027ae:	6a 00                	push   $0x0
  8027b0:	6a 00                	push   $0x0
  8027b2:	6a 00                	push   $0x0
  8027b4:	6a 00                	push   $0x0
  8027b6:	6a 00                	push   $0x0
  8027b8:	6a 0d                	push   $0xd
  8027ba:	e8 b4 fe ff ff       	call   802673 <syscall>
  8027bf:	83 c4 18             	add    $0x18,%esp
}
  8027c2:	c9                   	leave  
  8027c3:	c3                   	ret    

008027c4 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8027c4:	55                   	push   %ebp
  8027c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8027c7:	6a 00                	push   $0x0
  8027c9:	6a 00                	push   $0x0
  8027cb:	6a 00                	push   $0x0
  8027cd:	6a 00                	push   $0x0
  8027cf:	6a 00                	push   $0x0
  8027d1:	6a 0e                	push   $0xe
  8027d3:	e8 9b fe ff ff       	call   802673 <syscall>
  8027d8:	83 c4 18             	add    $0x18,%esp
}
  8027db:	c9                   	leave  
  8027dc:	c3                   	ret    

008027dd <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8027dd:	55                   	push   %ebp
  8027de:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8027e0:	6a 00                	push   $0x0
  8027e2:	6a 00                	push   $0x0
  8027e4:	6a 00                	push   $0x0
  8027e6:	6a 00                	push   $0x0
  8027e8:	6a 00                	push   $0x0
  8027ea:	6a 0f                	push   $0xf
  8027ec:	e8 82 fe ff ff       	call   802673 <syscall>
  8027f1:	83 c4 18             	add    $0x18,%esp
}
  8027f4:	c9                   	leave  
  8027f5:	c3                   	ret    

008027f6 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8027f6:	55                   	push   %ebp
  8027f7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8027f9:	6a 00                	push   $0x0
  8027fb:	6a 00                	push   $0x0
  8027fd:	6a 00                	push   $0x0
  8027ff:	6a 00                	push   $0x0
  802801:	ff 75 08             	pushl  0x8(%ebp)
  802804:	6a 10                	push   $0x10
  802806:	e8 68 fe ff ff       	call   802673 <syscall>
  80280b:	83 c4 18             	add    $0x18,%esp
}
  80280e:	c9                   	leave  
  80280f:	c3                   	ret    

00802810 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802810:	55                   	push   %ebp
  802811:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802813:	6a 00                	push   $0x0
  802815:	6a 00                	push   $0x0
  802817:	6a 00                	push   $0x0
  802819:	6a 00                	push   $0x0
  80281b:	6a 00                	push   $0x0
  80281d:	6a 11                	push   $0x11
  80281f:	e8 4f fe ff ff       	call   802673 <syscall>
  802824:	83 c4 18             	add    $0x18,%esp
}
  802827:	90                   	nop
  802828:	c9                   	leave  
  802829:	c3                   	ret    

0080282a <sys_cputc>:

void
sys_cputc(const char c)
{
  80282a:	55                   	push   %ebp
  80282b:	89 e5                	mov    %esp,%ebp
  80282d:	83 ec 04             	sub    $0x4,%esp
  802830:	8b 45 08             	mov    0x8(%ebp),%eax
  802833:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802836:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80283a:	6a 00                	push   $0x0
  80283c:	6a 00                	push   $0x0
  80283e:	6a 00                	push   $0x0
  802840:	6a 00                	push   $0x0
  802842:	50                   	push   %eax
  802843:	6a 01                	push   $0x1
  802845:	e8 29 fe ff ff       	call   802673 <syscall>
  80284a:	83 c4 18             	add    $0x18,%esp
}
  80284d:	90                   	nop
  80284e:	c9                   	leave  
  80284f:	c3                   	ret    

00802850 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802850:	55                   	push   %ebp
  802851:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802853:	6a 00                	push   $0x0
  802855:	6a 00                	push   $0x0
  802857:	6a 00                	push   $0x0
  802859:	6a 00                	push   $0x0
  80285b:	6a 00                	push   $0x0
  80285d:	6a 14                	push   $0x14
  80285f:	e8 0f fe ff ff       	call   802673 <syscall>
  802864:	83 c4 18             	add    $0x18,%esp
}
  802867:	90                   	nop
  802868:	c9                   	leave  
  802869:	c3                   	ret    

0080286a <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80286a:	55                   	push   %ebp
  80286b:	89 e5                	mov    %esp,%ebp
  80286d:	83 ec 04             	sub    $0x4,%esp
  802870:	8b 45 10             	mov    0x10(%ebp),%eax
  802873:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802876:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802879:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80287d:	8b 45 08             	mov    0x8(%ebp),%eax
  802880:	6a 00                	push   $0x0
  802882:	51                   	push   %ecx
  802883:	52                   	push   %edx
  802884:	ff 75 0c             	pushl  0xc(%ebp)
  802887:	50                   	push   %eax
  802888:	6a 15                	push   $0x15
  80288a:	e8 e4 fd ff ff       	call   802673 <syscall>
  80288f:	83 c4 18             	add    $0x18,%esp
}
  802892:	c9                   	leave  
  802893:	c3                   	ret    

00802894 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802894:	55                   	push   %ebp
  802895:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802897:	8b 55 10             	mov    0x10(%ebp),%edx
  80289a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80289d:	6a 00                	push   $0x0
  80289f:	6a 00                	push   $0x0
  8028a1:	52                   	push   %edx
  8028a2:	50                   	push   %eax
  8028a3:	ff 75 08             	pushl  0x8(%ebp)
  8028a6:	6a 16                	push   $0x16
  8028a8:	e8 c6 fd ff ff       	call   802673 <syscall>
  8028ad:	83 c4 18             	add    $0x18,%esp
}
  8028b0:	c9                   	leave  
  8028b1:	c3                   	ret    

008028b2 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8028b2:	55                   	push   %ebp
  8028b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8028b5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8028bb:	6a 00                	push   $0x0
  8028bd:	6a 00                	push   $0x0
  8028bf:	6a 00                	push   $0x0
  8028c1:	52                   	push   %edx
  8028c2:	50                   	push   %eax
  8028c3:	6a 17                	push   $0x17
  8028c5:	e8 a9 fd ff ff       	call   802673 <syscall>
  8028ca:	83 c4 18             	add    $0x18,%esp
}
  8028cd:	c9                   	leave  
  8028ce:	c3                   	ret    

008028cf <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8028cf:	55                   	push   %ebp
  8028d0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8028d2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8028d8:	6a 00                	push   $0x0
  8028da:	6a 00                	push   $0x0
  8028dc:	6a 00                	push   $0x0
  8028de:	52                   	push   %edx
  8028df:	50                   	push   %eax
  8028e0:	6a 18                	push   $0x18
  8028e2:	e8 8c fd ff ff       	call   802673 <syscall>
  8028e7:	83 c4 18             	add    $0x18,%esp
}
  8028ea:	c9                   	leave  
  8028eb:	c3                   	ret    

008028ec <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8028ec:	55                   	push   %ebp
  8028ed:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8028ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f2:	6a 00                	push   $0x0
  8028f4:	ff 75 14             	pushl  0x14(%ebp)
  8028f7:	ff 75 10             	pushl  0x10(%ebp)
  8028fa:	ff 75 0c             	pushl  0xc(%ebp)
  8028fd:	50                   	push   %eax
  8028fe:	6a 19                	push   $0x19
  802900:	e8 6e fd ff ff       	call   802673 <syscall>
  802905:	83 c4 18             	add    $0x18,%esp
}
  802908:	c9                   	leave  
  802909:	c3                   	ret    

0080290a <sys_run_env>:

void sys_run_env(int32 envId)
{
  80290a:	55                   	push   %ebp
  80290b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80290d:	8b 45 08             	mov    0x8(%ebp),%eax
  802910:	6a 00                	push   $0x0
  802912:	6a 00                	push   $0x0
  802914:	6a 00                	push   $0x0
  802916:	6a 00                	push   $0x0
  802918:	50                   	push   %eax
  802919:	6a 1a                	push   $0x1a
  80291b:	e8 53 fd ff ff       	call   802673 <syscall>
  802920:	83 c4 18             	add    $0x18,%esp
}
  802923:	90                   	nop
  802924:	c9                   	leave  
  802925:	c3                   	ret    

00802926 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802926:	55                   	push   %ebp
  802927:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802929:	8b 45 08             	mov    0x8(%ebp),%eax
  80292c:	6a 00                	push   $0x0
  80292e:	6a 00                	push   $0x0
  802930:	6a 00                	push   $0x0
  802932:	6a 00                	push   $0x0
  802934:	50                   	push   %eax
  802935:	6a 1b                	push   $0x1b
  802937:	e8 37 fd ff ff       	call   802673 <syscall>
  80293c:	83 c4 18             	add    $0x18,%esp
}
  80293f:	c9                   	leave  
  802940:	c3                   	ret    

00802941 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802941:	55                   	push   %ebp
  802942:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802944:	6a 00                	push   $0x0
  802946:	6a 00                	push   $0x0
  802948:	6a 00                	push   $0x0
  80294a:	6a 00                	push   $0x0
  80294c:	6a 00                	push   $0x0
  80294e:	6a 05                	push   $0x5
  802950:	e8 1e fd ff ff       	call   802673 <syscall>
  802955:	83 c4 18             	add    $0x18,%esp
}
  802958:	c9                   	leave  
  802959:	c3                   	ret    

0080295a <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80295a:	55                   	push   %ebp
  80295b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80295d:	6a 00                	push   $0x0
  80295f:	6a 00                	push   $0x0
  802961:	6a 00                	push   $0x0
  802963:	6a 00                	push   $0x0
  802965:	6a 00                	push   $0x0
  802967:	6a 06                	push   $0x6
  802969:	e8 05 fd ff ff       	call   802673 <syscall>
  80296e:	83 c4 18             	add    $0x18,%esp
}
  802971:	c9                   	leave  
  802972:	c3                   	ret    

00802973 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802973:	55                   	push   %ebp
  802974:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802976:	6a 00                	push   $0x0
  802978:	6a 00                	push   $0x0
  80297a:	6a 00                	push   $0x0
  80297c:	6a 00                	push   $0x0
  80297e:	6a 00                	push   $0x0
  802980:	6a 07                	push   $0x7
  802982:	e8 ec fc ff ff       	call   802673 <syscall>
  802987:	83 c4 18             	add    $0x18,%esp
}
  80298a:	c9                   	leave  
  80298b:	c3                   	ret    

0080298c <sys_exit_env>:


void sys_exit_env(void)
{
  80298c:	55                   	push   %ebp
  80298d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80298f:	6a 00                	push   $0x0
  802991:	6a 00                	push   $0x0
  802993:	6a 00                	push   $0x0
  802995:	6a 00                	push   $0x0
  802997:	6a 00                	push   $0x0
  802999:	6a 1c                	push   $0x1c
  80299b:	e8 d3 fc ff ff       	call   802673 <syscall>
  8029a0:	83 c4 18             	add    $0x18,%esp
}
  8029a3:	90                   	nop
  8029a4:	c9                   	leave  
  8029a5:	c3                   	ret    

008029a6 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8029a6:	55                   	push   %ebp
  8029a7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8029a9:	6a 00                	push   $0x0
  8029ab:	6a 00                	push   $0x0
  8029ad:	ff 75 10             	pushl  0x10(%ebp)
  8029b0:	ff 75 0c             	pushl  0xc(%ebp)
  8029b3:	ff 75 08             	pushl  0x8(%ebp)
  8029b6:	6a 13                	push   $0x13
  8029b8:	e8 b6 fc ff ff       	call   802673 <syscall>
  8029bd:	83 c4 18             	add    $0x18,%esp
	return ;
  8029c0:	90                   	nop
}
  8029c1:	c9                   	leave  
  8029c2:	c3                   	ret    

008029c3 <sys_rcr2>:
uint32 sys_rcr2()
{
  8029c3:	55                   	push   %ebp
  8029c4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8029c6:	6a 00                	push   $0x0
  8029c8:	6a 00                	push   $0x0
  8029ca:	6a 00                	push   $0x0
  8029cc:	6a 00                	push   $0x0
  8029ce:	6a 00                	push   $0x0
  8029d0:	6a 1e                	push   $0x1e
  8029d2:	e8 9c fc ff ff       	call   802673 <syscall>
  8029d7:	83 c4 18             	add    $0x18,%esp
}
  8029da:	c9                   	leave  
  8029db:	c3                   	ret    

008029dc <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8029dc:	55                   	push   %ebp
  8029dd:	89 e5                	mov    %esp,%ebp
  8029df:	83 ec 04             	sub    $0x4,%esp
  8029e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8029e5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8029e8:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8029ec:	6a 00                	push   $0x0
  8029ee:	6a 00                	push   $0x0
  8029f0:	6a 00                	push   $0x0
  8029f2:	6a 00                	push   $0x0
  8029f4:	50                   	push   %eax
  8029f5:	6a 1f                	push   $0x1f
  8029f7:	e8 77 fc ff ff       	call   802673 <syscall>
  8029fc:	83 c4 18             	add    $0x18,%esp
	return ;
  8029ff:	90                   	nop
}
  802a00:	c9                   	leave  
  802a01:	c3                   	ret    

00802a02 <rsttst>:
void rsttst()
{
  802a02:	55                   	push   %ebp
  802a03:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802a05:	6a 00                	push   $0x0
  802a07:	6a 00                	push   $0x0
  802a09:	6a 00                	push   $0x0
  802a0b:	6a 00                	push   $0x0
  802a0d:	6a 00                	push   $0x0
  802a0f:	6a 21                	push   $0x21
  802a11:	e8 5d fc ff ff       	call   802673 <syscall>
  802a16:	83 c4 18             	add    $0x18,%esp
	return ;
  802a19:	90                   	nop
}
  802a1a:	c9                   	leave  
  802a1b:	c3                   	ret    

00802a1c <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802a1c:	55                   	push   %ebp
  802a1d:	89 e5                	mov    %esp,%ebp
  802a1f:	83 ec 04             	sub    $0x4,%esp
  802a22:	8b 45 14             	mov    0x14(%ebp),%eax
  802a25:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802a28:	8b 55 18             	mov    0x18(%ebp),%edx
  802a2b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802a2f:	52                   	push   %edx
  802a30:	50                   	push   %eax
  802a31:	ff 75 10             	pushl  0x10(%ebp)
  802a34:	ff 75 0c             	pushl  0xc(%ebp)
  802a37:	ff 75 08             	pushl  0x8(%ebp)
  802a3a:	6a 20                	push   $0x20
  802a3c:	e8 32 fc ff ff       	call   802673 <syscall>
  802a41:	83 c4 18             	add    $0x18,%esp
	return ;
  802a44:	90                   	nop
}
  802a45:	c9                   	leave  
  802a46:	c3                   	ret    

00802a47 <chktst>:
void chktst(uint32 n)
{
  802a47:	55                   	push   %ebp
  802a48:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802a4a:	6a 00                	push   $0x0
  802a4c:	6a 00                	push   $0x0
  802a4e:	6a 00                	push   $0x0
  802a50:	6a 00                	push   $0x0
  802a52:	ff 75 08             	pushl  0x8(%ebp)
  802a55:	6a 22                	push   $0x22
  802a57:	e8 17 fc ff ff       	call   802673 <syscall>
  802a5c:	83 c4 18             	add    $0x18,%esp
	return ;
  802a5f:	90                   	nop
}
  802a60:	c9                   	leave  
  802a61:	c3                   	ret    

00802a62 <inctst>:

void inctst()
{
  802a62:	55                   	push   %ebp
  802a63:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802a65:	6a 00                	push   $0x0
  802a67:	6a 00                	push   $0x0
  802a69:	6a 00                	push   $0x0
  802a6b:	6a 00                	push   $0x0
  802a6d:	6a 00                	push   $0x0
  802a6f:	6a 23                	push   $0x23
  802a71:	e8 fd fb ff ff       	call   802673 <syscall>
  802a76:	83 c4 18             	add    $0x18,%esp
	return ;
  802a79:	90                   	nop
}
  802a7a:	c9                   	leave  
  802a7b:	c3                   	ret    

00802a7c <gettst>:
uint32 gettst()
{
  802a7c:	55                   	push   %ebp
  802a7d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802a7f:	6a 00                	push   $0x0
  802a81:	6a 00                	push   $0x0
  802a83:	6a 00                	push   $0x0
  802a85:	6a 00                	push   $0x0
  802a87:	6a 00                	push   $0x0
  802a89:	6a 24                	push   $0x24
  802a8b:	e8 e3 fb ff ff       	call   802673 <syscall>
  802a90:	83 c4 18             	add    $0x18,%esp
}
  802a93:	c9                   	leave  
  802a94:	c3                   	ret    

00802a95 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802a95:	55                   	push   %ebp
  802a96:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802a98:	6a 00                	push   $0x0
  802a9a:	6a 00                	push   $0x0
  802a9c:	6a 00                	push   $0x0
  802a9e:	6a 00                	push   $0x0
  802aa0:	6a 00                	push   $0x0
  802aa2:	6a 25                	push   $0x25
  802aa4:	e8 ca fb ff ff       	call   802673 <syscall>
  802aa9:	83 c4 18             	add    $0x18,%esp
  802aac:	a3 48 50 90 00       	mov    %eax,0x905048
	return uheapPlaceStrategy ;
  802ab1:	a1 48 50 90 00       	mov    0x905048,%eax
}
  802ab6:	c9                   	leave  
  802ab7:	c3                   	ret    

00802ab8 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802ab8:	55                   	push   %ebp
  802ab9:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802abb:	8b 45 08             	mov    0x8(%ebp),%eax
  802abe:	a3 48 50 90 00       	mov    %eax,0x905048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802ac3:	6a 00                	push   $0x0
  802ac5:	6a 00                	push   $0x0
  802ac7:	6a 00                	push   $0x0
  802ac9:	6a 00                	push   $0x0
  802acb:	ff 75 08             	pushl  0x8(%ebp)
  802ace:	6a 26                	push   $0x26
  802ad0:	e8 9e fb ff ff       	call   802673 <syscall>
  802ad5:	83 c4 18             	add    $0x18,%esp
	return ;
  802ad8:	90                   	nop
}
  802ad9:	c9                   	leave  
  802ada:	c3                   	ret    

00802adb <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802adb:	55                   	push   %ebp
  802adc:	89 e5                	mov    %esp,%ebp
  802ade:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802adf:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802ae2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802ae5:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ae8:	8b 45 08             	mov    0x8(%ebp),%eax
  802aeb:	6a 00                	push   $0x0
  802aed:	53                   	push   %ebx
  802aee:	51                   	push   %ecx
  802aef:	52                   	push   %edx
  802af0:	50                   	push   %eax
  802af1:	6a 27                	push   $0x27
  802af3:	e8 7b fb ff ff       	call   802673 <syscall>
  802af8:	83 c4 18             	add    $0x18,%esp
}
  802afb:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802afe:	c9                   	leave  
  802aff:	c3                   	ret    

00802b00 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802b00:	55                   	push   %ebp
  802b01:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802b03:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b06:	8b 45 08             	mov    0x8(%ebp),%eax
  802b09:	6a 00                	push   $0x0
  802b0b:	6a 00                	push   $0x0
  802b0d:	6a 00                	push   $0x0
  802b0f:	52                   	push   %edx
  802b10:	50                   	push   %eax
  802b11:	6a 28                	push   $0x28
  802b13:	e8 5b fb ff ff       	call   802673 <syscall>
  802b18:	83 c4 18             	add    $0x18,%esp
}
  802b1b:	c9                   	leave  
  802b1c:	c3                   	ret    

00802b1d <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802b1d:	55                   	push   %ebp
  802b1e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802b20:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802b23:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b26:	8b 45 08             	mov    0x8(%ebp),%eax
  802b29:	6a 00                	push   $0x0
  802b2b:	51                   	push   %ecx
  802b2c:	ff 75 10             	pushl  0x10(%ebp)
  802b2f:	52                   	push   %edx
  802b30:	50                   	push   %eax
  802b31:	6a 29                	push   $0x29
  802b33:	e8 3b fb ff ff       	call   802673 <syscall>
  802b38:	83 c4 18             	add    $0x18,%esp
}
  802b3b:	c9                   	leave  
  802b3c:	c3                   	ret    

00802b3d <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802b3d:	55                   	push   %ebp
  802b3e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802b40:	6a 00                	push   $0x0
  802b42:	6a 00                	push   $0x0
  802b44:	ff 75 10             	pushl  0x10(%ebp)
  802b47:	ff 75 0c             	pushl  0xc(%ebp)
  802b4a:	ff 75 08             	pushl  0x8(%ebp)
  802b4d:	6a 12                	push   $0x12
  802b4f:	e8 1f fb ff ff       	call   802673 <syscall>
  802b54:	83 c4 18             	add    $0x18,%esp
	return ;
  802b57:	90                   	nop
}
  802b58:	c9                   	leave  
  802b59:	c3                   	ret    

00802b5a <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802b5a:	55                   	push   %ebp
  802b5b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802b5d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b60:	8b 45 08             	mov    0x8(%ebp),%eax
  802b63:	6a 00                	push   $0x0
  802b65:	6a 00                	push   $0x0
  802b67:	6a 00                	push   $0x0
  802b69:	52                   	push   %edx
  802b6a:	50                   	push   %eax
  802b6b:	6a 2a                	push   $0x2a
  802b6d:	e8 01 fb ff ff       	call   802673 <syscall>
  802b72:	83 c4 18             	add    $0x18,%esp
	return;
  802b75:	90                   	nop
}
  802b76:	c9                   	leave  
  802b77:	c3                   	ret    

00802b78 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802b78:	55                   	push   %ebp
  802b79:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802b7b:	6a 00                	push   $0x0
  802b7d:	6a 00                	push   $0x0
  802b7f:	6a 00                	push   $0x0
  802b81:	6a 00                	push   $0x0
  802b83:	6a 00                	push   $0x0
  802b85:	6a 2b                	push   $0x2b
  802b87:	e8 e7 fa ff ff       	call   802673 <syscall>
  802b8c:	83 c4 18             	add    $0x18,%esp
}
  802b8f:	c9                   	leave  
  802b90:	c3                   	ret    

00802b91 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802b91:	55                   	push   %ebp
  802b92:	89 e5                	mov    %esp,%ebp
  802b94:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802b97:	83 ec 04             	sub    $0x4,%esp
  802b9a:	68 03 40 80 00       	push   $0x804003
  802b9f:	68 0a 01 00 00       	push   $0x10a
  802ba4:	68 13 40 80 00       	push   $0x804013
  802ba9:	e8 b5 dc ff ff       	call   800863 <_panic>

00802bae <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802bae:	55                   	push   %ebp
  802baf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802bb1:	6a 00                	push   $0x0
  802bb3:	6a 00                	push   $0x0
  802bb5:	6a 00                	push   $0x0
  802bb7:	ff 75 0c             	pushl  0xc(%ebp)
  802bba:	ff 75 08             	pushl  0x8(%ebp)
  802bbd:	6a 33                	push   $0x33
  802bbf:	e8 af fa ff ff       	call   802673 <syscall>
  802bc4:	83 c4 18             	add    $0x18,%esp
	return;
  802bc7:	90                   	nop
}
  802bc8:	c9                   	leave  
  802bc9:	c3                   	ret    

00802bca <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802bca:	55                   	push   %ebp
  802bcb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802bcd:	6a 00                	push   $0x0
  802bcf:	6a 00                	push   $0x0
  802bd1:	6a 00                	push   $0x0
  802bd3:	ff 75 0c             	pushl  0xc(%ebp)
  802bd6:	ff 75 08             	pushl  0x8(%ebp)
  802bd9:	6a 34                	push   $0x34
  802bdb:	e8 93 fa ff ff       	call   802673 <syscall>
  802be0:	83 c4 18             	add    $0x18,%esp
	return ;
  802be3:	90                   	nop
}
  802be4:	c9                   	leave  
  802be5:	c3                   	ret    

00802be6 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802be6:	55                   	push   %ebp
  802be7:	89 e5                	mov    %esp,%ebp
  802be9:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802bec:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802bf3:	eb 36                	jmp    802c2b <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802bf5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bf8:	c1 e0 04             	shl    $0x4,%eax
  802bfb:	05 60 50 90 00       	add    $0x905060,%eax
  802c00:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802c06:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c09:	c1 e0 04             	shl    $0x4,%eax
  802c0c:	05 64 50 90 00       	add    $0x905064,%eax
  802c11:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802c17:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c1a:	c1 e0 04             	shl    $0x4,%eax
  802c1d:	05 6c 50 90 00       	add    $0x90506c,%eax
  802c22:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802c28:	ff 45 fc             	incl   -0x4(%ebp)
  802c2b:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802c2f:	7e c4                	jle    802bf5 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802c31:	90                   	nop
  802c32:	c9                   	leave  
  802c33:	c3                   	ret    

00802c34 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802c34:	55                   	push   %ebp
  802c35:	89 e5                	mov    %esp,%ebp
  802c37:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802c3a:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802c41:	eb 24                	jmp    802c67 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802c43:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c46:	c1 e0 04             	shl    $0x4,%eax
  802c49:	05 6c 50 90 00       	add    $0x90506c,%eax
  802c4e:	8b 00                	mov    (%eax),%eax
  802c50:	83 ec 04             	sub    $0x4,%esp
  802c53:	50                   	push   %eax
  802c54:	ff 75 f4             	pushl  -0xc(%ebp)
  802c57:	68 24 40 80 00       	push   $0x804024
  802c5c:	e8 d0 de ff ff       	call   800b31 <cprintf>
  802c61:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802c64:	ff 45 f4             	incl   -0xc(%ebp)
  802c67:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802c6b:	7e d6                	jle    802c43 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802c6d:	90                   	nop
  802c6e:	c9                   	leave  
  802c6f:	c3                   	ret    

00802c70 <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  802c70:	55                   	push   %ebp
  802c71:	89 e5                	mov    %esp,%ebp
  802c73:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  802c76:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c7a:	75 07                	jne    802c83 <get_block_size+0x13>
  802c7c:	b8 00 00 00 00       	mov    $0x0,%eax
  802c81:	eb 1c                	jmp    802c9f <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802c83:	8b 45 08             	mov    0x8(%ebp),%eax
  802c86:	83 e8 0a             	sub    $0xa,%eax
  802c89:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  802c8c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c8f:	8a 00                	mov    (%eax),%al
  802c91:	0f b6 c0             	movzbl %al,%eax
  802c94:	ba 01 00 00 00       	mov    $0x1,%edx
  802c99:	88 c1                	mov    %al,%cl
  802c9b:	d3 e2                	shl    %cl,%edx
  802c9d:	89 d0                	mov    %edx,%eax
}
  802c9f:	c9                   	leave  
  802ca0:	c3                   	ret    

00802ca1 <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  802ca1:	55                   	push   %ebp
  802ca2:	89 e5                	mov    %esp,%ebp
  802ca4:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  802ca7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802cab:	74 09                	je     802cb6 <alloc_block+0x15>
  802cad:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  802cb4:	76 0a                	jbe    802cc0 <alloc_block+0x1f>
  802cb6:	b8 00 00 00 00       	mov    $0x0,%eax
  802cbb:	e9 45 03 00 00       	jmp    803005 <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  802cc0:	8b 45 08             	mov    0x8(%ebp),%eax
  802cc3:	83 c0 0a             	add    $0xa,%eax
  802cc6:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802cc9:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  802ccd:	eb 1b                	jmp    802cea <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802ccf:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802cd3:	ba 01 00 00 00       	mov    $0x1,%edx
  802cd8:	88 c1                	mov    %al,%cl
  802cda:	d3 e2                	shl    %cl,%edx
  802cdc:	89 d0                	mov    %edx,%eax
  802cde:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802ce1:	73 0f                	jae    802cf2 <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802ce3:	8a 45 f7             	mov    -0x9(%ebp),%al
  802ce6:	40                   	inc    %eax
  802ce7:	88 45 f7             	mov    %al,-0x9(%ebp)
  802cea:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802cee:	76 df                	jbe    802ccf <alloc_block+0x2e>
  802cf0:	eb 01                	jmp    802cf3 <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802cf2:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  802cf3:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802cf7:	76 0a                	jbe    802d03 <alloc_block+0x62>
  802cf9:	b8 00 00 00 00       	mov    $0x0,%eax
  802cfe:	e9 02 03 00 00       	jmp    803005 <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802d03:	8a 45 f7             	mov    -0x9(%ebp),%al
  802d06:	88 45 f6             	mov    %al,-0xa(%ebp)
  802d09:	eb 19                	jmp    802d24 <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802d0b:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802d0f:	c1 e0 04             	shl    $0x4,%eax
  802d12:	05 60 50 90 00       	add    $0x905060,%eax
  802d17:	8b 00                	mov    (%eax),%eax
  802d19:	85 c0                	test   %eax,%eax
  802d1b:	75 0f                	jne    802d2c <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802d1d:	8a 45 f6             	mov    -0xa(%ebp),%al
  802d20:	40                   	inc    %eax
  802d21:	88 45 f6             	mov    %al,-0xa(%ebp)
  802d24:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802d28:	76 e1                	jbe    802d0b <alloc_block+0x6a>
  802d2a:	eb 01                	jmp    802d2d <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802d2c:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  802d2d:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802d31:	0f 86 0b 01 00 00    	jbe    802e42 <alloc_block+0x1a1>
		void *page =create_buddy_space();
  802d37:	e8 19 ed ff ff       	call   801a55 <create_buddy_space>
  802d3c:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  802d3f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802d43:	75 0a                	jne    802d4f <alloc_block+0xae>
  802d45:	b8 00 00 00 00       	mov    $0x0,%eax
  802d4a:	e9 b6 02 00 00       	jmp    803005 <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  802d4f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d52:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  802d55:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d58:	05 00 08 00 00       	add    $0x800,%eax
  802d5d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  802d60:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d63:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  802d66:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d69:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  802d6d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d70:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  802d73:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d76:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  802d7a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802d7e:	75 14                	jne    802d94 <alloc_block+0xf3>
  802d80:	83 ec 04             	sub    $0x4,%esp
  802d83:	68 34 40 80 00       	push   $0x804034
  802d88:	6a 55                	push   $0x55
  802d8a:	68 57 40 80 00       	push   $0x804057
  802d8f:	e8 cf da ff ff       	call   800863 <_panic>
  802d94:	8b 15 10 51 90 00    	mov    0x905110,%edx
  802d9a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d9d:	89 50 02             	mov    %edx,0x2(%eax)
  802da0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802da3:	8b 40 02             	mov    0x2(%eax),%eax
  802da6:	85 c0                	test   %eax,%eax
  802da8:	74 0d                	je     802db7 <alloc_block+0x116>
  802daa:	a1 10 51 90 00       	mov    0x905110,%eax
  802daf:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802db2:	89 50 06             	mov    %edx,0x6(%eax)
  802db5:	eb 08                	jmp    802dbf <alloc_block+0x11e>
  802db7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dba:	a3 14 51 90 00       	mov    %eax,0x905114
  802dbf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dc2:	a3 10 51 90 00       	mov    %eax,0x905110
  802dc7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dca:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dd1:	a1 1c 51 90 00       	mov    0x90511c,%eax
  802dd6:	40                   	inc    %eax
  802dd7:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  802ddc:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802de0:	75 14                	jne    802df6 <alloc_block+0x155>
  802de2:	83 ec 04             	sub    $0x4,%esp
  802de5:	68 34 40 80 00       	push   $0x804034
  802dea:	6a 56                	push   $0x56
  802dec:	68 57 40 80 00       	push   $0x804057
  802df1:	e8 6d da ff ff       	call   800863 <_panic>
  802df6:	8b 15 10 51 90 00    	mov    0x905110,%edx
  802dfc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802dff:	89 50 02             	mov    %edx,0x2(%eax)
  802e02:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802e05:	8b 40 02             	mov    0x2(%eax),%eax
  802e08:	85 c0                	test   %eax,%eax
  802e0a:	74 0d                	je     802e19 <alloc_block+0x178>
  802e0c:	a1 10 51 90 00       	mov    0x905110,%eax
  802e11:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802e14:	89 50 06             	mov    %edx,0x6(%eax)
  802e17:	eb 08                	jmp    802e21 <alloc_block+0x180>
  802e19:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802e1c:	a3 14 51 90 00       	mov    %eax,0x905114
  802e21:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802e24:	a3 10 51 90 00       	mov    %eax,0x905110
  802e29:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802e2c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e33:	a1 1c 51 90 00       	mov    0x90511c,%eax
  802e38:	40                   	inc    %eax
  802e39:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  802e3e:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  802e42:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802e46:	c1 e0 04             	shl    $0x4,%eax
  802e49:	05 60 50 90 00       	add    $0x905060,%eax
  802e4e:	8b 00                	mov    (%eax),%eax
  802e50:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  802e53:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802e57:	75 14                	jne    802e6d <alloc_block+0x1cc>
  802e59:	83 ec 04             	sub    $0x4,%esp
  802e5c:	68 6f 40 80 00       	push   $0x80406f
  802e61:	6a 5a                	push   $0x5a
  802e63:	68 57 40 80 00       	push   $0x804057
  802e68:	e8 f6 d9 ff ff       	call   800863 <_panic>
  802e6d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e70:	8b 40 02             	mov    0x2(%eax),%eax
  802e73:	85 c0                	test   %eax,%eax
  802e75:	74 11                	je     802e88 <alloc_block+0x1e7>
  802e77:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e7a:	8b 40 02             	mov    0x2(%eax),%eax
  802e7d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802e80:	8b 52 06             	mov    0x6(%edx),%edx
  802e83:	89 50 06             	mov    %edx,0x6(%eax)
  802e86:	eb 15                	jmp    802e9d <alloc_block+0x1fc>
  802e88:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802e8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e8f:	8b 40 06             	mov    0x6(%eax),%eax
  802e92:	c1 e2 04             	shl    $0x4,%edx
  802e95:	81 c2 64 50 90 00    	add    $0x905064,%edx
  802e9b:	89 02                	mov    %eax,(%edx)
  802e9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ea0:	8b 40 06             	mov    0x6(%eax),%eax
  802ea3:	85 c0                	test   %eax,%eax
  802ea5:	74 11                	je     802eb8 <alloc_block+0x217>
  802ea7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eaa:	8b 40 06             	mov    0x6(%eax),%eax
  802ead:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802eb0:	8b 52 02             	mov    0x2(%edx),%edx
  802eb3:	89 50 02             	mov    %edx,0x2(%eax)
  802eb6:	eb 15                	jmp    802ecd <alloc_block+0x22c>
  802eb8:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802ebc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ebf:	8b 40 02             	mov    0x2(%eax),%eax
  802ec2:	c1 e2 04             	shl    $0x4,%edx
  802ec5:	81 c2 60 50 90 00    	add    $0x905060,%edx
  802ecb:	89 02                	mov    %eax,(%edx)
  802ecd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ed0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ed7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eda:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ee1:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802ee5:	89 c2                	mov    %eax,%edx
  802ee7:	c1 e2 04             	shl    $0x4,%edx
  802eea:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  802ef0:	8b 12                	mov    (%edx),%edx
  802ef2:	4a                   	dec    %edx
  802ef3:	c1 e0 04             	shl    $0x4,%eax
  802ef6:	05 6c 50 90 00       	add    $0x90506c,%eax
  802efb:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  802efd:	e9 e2 00 00 00       	jmp    802fe4 <alloc_block+0x343>
		foundLevel--;
  802f02:	8a 45 f6             	mov    -0xa(%ebp),%al
  802f05:	48                   	dec    %eax
  802f06:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  802f09:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f0c:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  802f0f:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802f13:	ba 01 00 00 00       	mov    $0x1,%edx
  802f18:	88 c1                	mov    %al,%cl
  802f1a:	d3 e2                	shl    %cl,%edx
  802f1c:	89 d0                	mov    %edx,%eax
  802f1e:	89 c2                	mov    %eax,%edx
  802f20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f23:	01 d0                	add    %edx,%eax
  802f25:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  802f28:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802f2b:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802f2e:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  802f30:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802f33:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  802f37:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802f3a:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802f3d:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  802f3f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802f42:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  802f46:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  802f4a:	75 14                	jne    802f60 <alloc_block+0x2bf>
  802f4c:	83 ec 04             	sub    $0x4,%esp
  802f4f:	68 34 40 80 00       	push   $0x804034
  802f54:	6a 63                	push   $0x63
  802f56:	68 57 40 80 00       	push   $0x804057
  802f5b:	e8 03 d9 ff ff       	call   800863 <_panic>
  802f60:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802f64:	c1 e0 04             	shl    $0x4,%eax
  802f67:	05 60 50 90 00       	add    $0x905060,%eax
  802f6c:	8b 10                	mov    (%eax),%edx
  802f6e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802f71:	89 50 02             	mov    %edx,0x2(%eax)
  802f74:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802f77:	8b 40 02             	mov    0x2(%eax),%eax
  802f7a:	85 c0                	test   %eax,%eax
  802f7c:	74 16                	je     802f94 <alloc_block+0x2f3>
  802f7e:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802f82:	c1 e0 04             	shl    $0x4,%eax
  802f85:	05 60 50 90 00       	add    $0x905060,%eax
  802f8a:	8b 00                	mov    (%eax),%eax
  802f8c:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802f8f:	89 50 06             	mov    %edx,0x6(%eax)
  802f92:	eb 12                	jmp    802fa6 <alloc_block+0x305>
  802f94:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802f98:	c1 e0 04             	shl    $0x4,%eax
  802f9b:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  802fa1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802fa4:	89 02                	mov    %eax,(%edx)
  802fa6:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802faa:	c1 e0 04             	shl    $0x4,%eax
  802fad:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  802fb3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802fb6:	89 02                	mov    %eax,(%edx)
  802fb8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802fbb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fc2:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802fc6:	89 c2                	mov    %eax,%edx
  802fc8:	c1 e2 04             	shl    $0x4,%edx
  802fcb:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  802fd1:	8b 12                	mov    (%edx),%edx
  802fd3:	42                   	inc    %edx
  802fd4:	c1 e0 04             	shl    $0x4,%eax
  802fd7:	05 6c 50 90 00       	add    $0x90506c,%eax
  802fdc:	89 10                	mov    %edx,(%eax)
	    block =left;
  802fde:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802fe1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  802fe4:	8a 45 f6             	mov    -0xa(%ebp),%al
  802fe7:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802fea:	0f 87 12 ff ff ff    	ja     802f02 <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  802ff0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ff3:	8a 55 f7             	mov    -0x9(%ebp),%dl
  802ff6:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  802ff8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ffb:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  802fff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803002:	83 c0 0a             	add    $0xa,%eax
}
  803005:	c9                   	leave  
  803006:	c3                   	ret    

00803007 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  803007:	55                   	push   %ebp
  803008:	89 e5                	mov    %esp,%ebp
  80300a:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  80300d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803011:	0f 84 3c 02 00 00    	je     803253 <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  803017:	8b 45 08             	mov    0x8(%ebp),%eax
  80301a:	83 e8 0a             	sub    $0xa,%eax
  80301d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  803020:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803023:	8a 40 01             	mov    0x1(%eax),%al
  803026:	3c 01                	cmp    $0x1,%al
  803028:	0f 84 28 02 00 00    	je     803256 <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  80302e:	e9 5b 01 00 00       	jmp    80318e <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  803033:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803036:	8a 00                	mov    (%eax),%al
  803038:	0f b6 c0             	movzbl %al,%eax
  80303b:	ba 01 00 00 00       	mov    $0x1,%edx
  803040:	88 c1                	mov    %al,%cl
  803042:	d3 e2                	shl    %cl,%edx
  803044:	89 d0                	mov    %edx,%eax
  803046:	89 c2                	mov    %eax,%edx
  803048:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80304b:	31 d0                	xor    %edx,%eax
  80304d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  803050:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803053:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  803056:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803059:	8a 40 01             	mov    0x1(%eax),%al
  80305c:	84 c0                	test   %al,%al
  80305e:	0f 84 37 01 00 00    	je     80319b <free_block+0x194>
  803064:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803067:	8a 10                	mov    (%eax),%dl
  803069:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80306c:	8a 00                	mov    (%eax),%al
  80306e:	38 c2                	cmp    %al,%dl
  803070:	0f 85 25 01 00 00    	jne    80319b <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  803076:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80307a:	75 14                	jne    803090 <free_block+0x89>
  80307c:	83 ec 04             	sub    $0x4,%esp
  80307f:	68 6f 40 80 00       	push   $0x80406f
  803084:	6a 7a                	push   $0x7a
  803086:	68 57 40 80 00       	push   $0x804057
  80308b:	e8 d3 d7 ff ff       	call   800863 <_panic>
  803090:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803093:	8b 40 02             	mov    0x2(%eax),%eax
  803096:	85 c0                	test   %eax,%eax
  803098:	74 11                	je     8030ab <free_block+0xa4>
  80309a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80309d:	8b 40 02             	mov    0x2(%eax),%eax
  8030a0:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8030a3:	8b 52 06             	mov    0x6(%edx),%edx
  8030a6:	89 50 06             	mov    %edx,0x6(%eax)
  8030a9:	eb 19                	jmp    8030c4 <free_block+0xbd>
  8030ab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030ae:	8a 00                	mov    (%eax),%al
  8030b0:	0f b6 d0             	movzbl %al,%edx
  8030b3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030b6:	8b 40 06             	mov    0x6(%eax),%eax
  8030b9:	c1 e2 04             	shl    $0x4,%edx
  8030bc:	81 c2 64 50 90 00    	add    $0x905064,%edx
  8030c2:	89 02                	mov    %eax,(%edx)
  8030c4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030c7:	8b 40 06             	mov    0x6(%eax),%eax
  8030ca:	85 c0                	test   %eax,%eax
  8030cc:	74 11                	je     8030df <free_block+0xd8>
  8030ce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030d1:	8b 40 06             	mov    0x6(%eax),%eax
  8030d4:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8030d7:	8b 52 02             	mov    0x2(%edx),%edx
  8030da:	89 50 02             	mov    %edx,0x2(%eax)
  8030dd:	eb 19                	jmp    8030f8 <free_block+0xf1>
  8030df:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030e2:	8a 00                	mov    (%eax),%al
  8030e4:	0f b6 d0             	movzbl %al,%edx
  8030e7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030ea:	8b 40 02             	mov    0x2(%eax),%eax
  8030ed:	c1 e2 04             	shl    $0x4,%edx
  8030f0:	81 c2 60 50 90 00    	add    $0x905060,%edx
  8030f6:	89 02                	mov    %eax,(%edx)
  8030f8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030fb:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803102:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803105:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80310c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80310f:	8a 00                	mov    (%eax),%al
  803111:	0f b6 c0             	movzbl %al,%eax
  803114:	89 c2                	mov    %eax,%edx
  803116:	c1 e2 04             	shl    $0x4,%edx
  803119:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  80311f:	8b 12                	mov    (%edx),%edx
  803121:	4a                   	dec    %edx
  803122:	c1 e0 04             	shl    $0x4,%eax
  803125:	05 6c 50 90 00       	add    $0x90506c,%eax
  80312a:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  80312c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80312f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803132:	39 c2                	cmp    %eax,%edx
  803134:	73 15                	jae    80314b <free_block+0x144>
			block->level =0;
  803136:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803139:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  80313c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80313f:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  803143:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803146:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803149:	eb 0d                	jmp    803158 <free_block+0x151>
		} else {
			buddy->level =0;
  80314b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80314e:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  803151:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803154:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  803158:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80315b:	8a 00                	mov    (%eax),%al
  80315d:	3c 0b                	cmp    $0xb,%al
  80315f:	75 20                	jne    803181 <free_block+0x17a>
			block->level =0;
  803161:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803164:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  803167:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80316a:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  80316e:	83 ec 0c             	sub    $0xc,%esp
  803171:	ff 75 f4             	pushl  -0xc(%ebp)
  803174:	e8 23 e9 ff ff       	call   801a9c <delete_buddy_space>
  803179:	83 c4 10             	add    $0x10,%esp
			return;
  80317c:	e9 d6 00 00 00       	jmp    803257 <free_block+0x250>
		}
		block->level++;
  803181:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803184:	8a 00                	mov    (%eax),%al
  803186:	8d 50 01             	lea    0x1(%eax),%edx
  803189:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80318c:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  80318e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803191:	8a 00                	mov    (%eax),%al
  803193:	3c 0b                	cmp    $0xb,%al
  803195:	0f 86 98 fe ff ff    	jbe    803033 <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  80319b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80319e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  8031a2:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8031a6:	75 17                	jne    8031bf <free_block+0x1b8>
  8031a8:	83 ec 04             	sub    $0x4,%esp
  8031ab:	68 90 40 80 00       	push   $0x804090
  8031b0:	68 8c 00 00 00       	push   $0x8c
  8031b5:	68 57 40 80 00       	push   $0x804057
  8031ba:	e8 a4 d6 ff ff       	call   800863 <_panic>
  8031bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031c2:	8a 00                	mov    (%eax),%al
  8031c4:	0f b6 c0             	movzbl %al,%eax
  8031c7:	c1 e0 04             	shl    $0x4,%eax
  8031ca:	05 64 50 90 00       	add    $0x905064,%eax
  8031cf:	8b 10                	mov    (%eax),%edx
  8031d1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031d4:	89 50 06             	mov    %edx,0x6(%eax)
  8031d7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031da:	8b 40 06             	mov    0x6(%eax),%eax
  8031dd:	85 c0                	test   %eax,%eax
  8031df:	74 1a                	je     8031fb <free_block+0x1f4>
  8031e1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031e4:	8a 00                	mov    (%eax),%al
  8031e6:	0f b6 c0             	movzbl %al,%eax
  8031e9:	c1 e0 04             	shl    $0x4,%eax
  8031ec:	05 64 50 90 00       	add    $0x905064,%eax
  8031f1:	8b 00                	mov    (%eax),%eax
  8031f3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8031f6:	89 50 02             	mov    %edx,0x2(%eax)
  8031f9:	eb 16                	jmp    803211 <free_block+0x20a>
  8031fb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031fe:	8a 00                	mov    (%eax),%al
  803200:	0f b6 c0             	movzbl %al,%eax
  803203:	c1 e0 04             	shl    $0x4,%eax
  803206:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  80320c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80320f:	89 02                	mov    %eax,(%edx)
  803211:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803214:	8a 00                	mov    (%eax),%al
  803216:	0f b6 c0             	movzbl %al,%eax
  803219:	c1 e0 04             	shl    $0x4,%eax
  80321c:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  803222:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803225:	89 02                	mov    %eax,(%edx)
  803227:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80322a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803231:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803234:	8a 00                	mov    (%eax),%al
  803236:	0f b6 c0             	movzbl %al,%eax
  803239:	89 c2                	mov    %eax,%edx
  80323b:	c1 e2 04             	shl    $0x4,%edx
  80323e:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803244:	8b 12                	mov    (%edx),%edx
  803246:	42                   	inc    %edx
  803247:	c1 e0 04             	shl    $0x4,%eax
  80324a:	05 6c 50 90 00       	add    $0x90506c,%eax
  80324f:	89 10                	mov    %edx,(%eax)
  803251:	eb 04                	jmp    803257 <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  803253:	90                   	nop
  803254:	eb 01                	jmp    803257 <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  803256:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  803257:	c9                   	leave  
  803258:	c3                   	ret    

00803259 <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  803259:	55                   	push   %ebp
  80325a:	89 e5                	mov    %esp,%ebp
  80325c:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  80325f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803263:	75 13                	jne    803278 <realloc_block+0x1f>
  803265:	83 ec 0c             	sub    $0xc,%esp
  803268:	ff 75 0c             	pushl  0xc(%ebp)
  80326b:	e8 31 fa ff ff       	call   802ca1 <alloc_block>
  803270:	83 c4 10             	add    $0x10,%esp
  803273:	e9 cb 01 00 00       	jmp    803443 <realloc_block+0x1ea>
	if (newSize == 0) {
  803278:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80327c:	75 18                	jne    803296 <realloc_block+0x3d>
		free_block(va);
  80327e:	83 ec 0c             	sub    $0xc,%esp
  803281:	ff 75 08             	pushl  0x8(%ebp)
  803284:	e8 7e fd ff ff       	call   803007 <free_block>
  803289:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80328c:	b8 00 00 00 00       	mov    $0x0,%eax
  803291:	e9 ad 01 00 00       	jmp    803443 <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  803296:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  80329d:	76 0a                	jbe    8032a9 <realloc_block+0x50>
  80329f:	b8 00 00 00 00       	mov    $0x0,%eax
  8032a4:	e9 9a 01 00 00       	jmp    803443 <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  8032a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8032ac:	83 e8 0a             	sub    $0xa,%eax
  8032af:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  8032b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032b5:	83 c0 0a             	add    $0xa,%eax
  8032b8:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  8032bb:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  8032bf:	eb 07                	jmp    8032c8 <realloc_block+0x6f>
  8032c1:	8a 45 f7             	mov    -0x9(%ebp),%al
  8032c4:	40                   	inc    %eax
  8032c5:	88 45 f7             	mov    %al,-0x9(%ebp)
  8032c8:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  8032cc:	ba 01 00 00 00       	mov    $0x1,%edx
  8032d1:	88 c1                	mov    %al,%cl
  8032d3:	d3 e2                	shl    %cl,%edx
  8032d5:	89 d0                	mov    %edx,%eax
  8032d7:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8032da:	72 e5                	jb     8032c1 <realloc_block+0x68>
	if (newLevel <= block->level) {
  8032dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032df:	8a 00                	mov    (%eax),%al
  8032e1:	3a 45 f7             	cmp    -0x9(%ebp),%al
  8032e4:	0f 82 02 01 00 00    	jb     8033ec <realloc_block+0x193>
		while (block->level > newLevel) {
  8032ea:	e9 ea 00 00 00       	jmp    8033d9 <realloc_block+0x180>
			block->level--;
  8032ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032f2:	8a 00                	mov    (%eax),%al
  8032f4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8032f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032fa:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  8032fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032ff:	8a 00                	mov    (%eax),%al
  803301:	0f b6 c0             	movzbl %al,%eax
  803304:	ba 01 00 00 00       	mov    $0x1,%edx
  803309:	88 c1                	mov    %al,%cl
  80330b:	d3 e2                	shl    %cl,%edx
  80330d:	89 d0                	mov    %edx,%eax
  80330f:	89 c2                	mov    %eax,%edx
  803311:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803314:	01 d0                	add    %edx,%eax
  803316:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  803319:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80331c:	8a 10                	mov    (%eax),%dl
  80331e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803321:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  803323:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803326:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  80332a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80332e:	75 17                	jne    803347 <realloc_block+0xee>
  803330:	83 ec 04             	sub    $0x4,%esp
  803333:	68 34 40 80 00       	push   $0x804034
  803338:	68 ab 00 00 00       	push   $0xab
  80333d:	68 57 40 80 00       	push   $0x804057
  803342:	e8 1c d5 ff ff       	call   800863 <_panic>
  803347:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80334a:	8a 00                	mov    (%eax),%al
  80334c:	0f b6 c0             	movzbl %al,%eax
  80334f:	c1 e0 04             	shl    $0x4,%eax
  803352:	05 60 50 90 00       	add    $0x905060,%eax
  803357:	8b 10                	mov    (%eax),%edx
  803359:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80335c:	89 50 02             	mov    %edx,0x2(%eax)
  80335f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803362:	8b 40 02             	mov    0x2(%eax),%eax
  803365:	85 c0                	test   %eax,%eax
  803367:	74 1a                	je     803383 <realloc_block+0x12a>
  803369:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80336c:	8a 00                	mov    (%eax),%al
  80336e:	0f b6 c0             	movzbl %al,%eax
  803371:	c1 e0 04             	shl    $0x4,%eax
  803374:	05 60 50 90 00       	add    $0x905060,%eax
  803379:	8b 00                	mov    (%eax),%eax
  80337b:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80337e:	89 50 06             	mov    %edx,0x6(%eax)
  803381:	eb 16                	jmp    803399 <realloc_block+0x140>
  803383:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803386:	8a 00                	mov    (%eax),%al
  803388:	0f b6 c0             	movzbl %al,%eax
  80338b:	c1 e0 04             	shl    $0x4,%eax
  80338e:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  803394:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803397:	89 02                	mov    %eax,(%edx)
  803399:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80339c:	8a 00                	mov    (%eax),%al
  80339e:	0f b6 c0             	movzbl %al,%eax
  8033a1:	c1 e0 04             	shl    $0x4,%eax
  8033a4:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  8033aa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033ad:	89 02                	mov    %eax,(%edx)
  8033af:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033b2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8033b9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033bc:	8a 00                	mov    (%eax),%al
  8033be:	0f b6 c0             	movzbl %al,%eax
  8033c1:	89 c2                	mov    %eax,%edx
  8033c3:	c1 e2 04             	shl    $0x4,%edx
  8033c6:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  8033cc:	8b 12                	mov    (%edx),%edx
  8033ce:	42                   	inc    %edx
  8033cf:	c1 e0 04             	shl    $0x4,%eax
  8033d2:	05 6c 50 90 00       	add    $0x90506c,%eax
  8033d7:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  8033d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033dc:	8a 00                	mov    (%eax),%al
  8033de:	3a 45 f7             	cmp    -0x9(%ebp),%al
  8033e1:	0f 87 08 ff ff ff    	ja     8032ef <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  8033e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8033ea:	eb 57                	jmp    803443 <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  8033ec:	83 ec 0c             	sub    $0xc,%esp
  8033ef:	ff 75 0c             	pushl  0xc(%ebp)
  8033f2:	e8 aa f8 ff ff       	call   802ca1 <alloc_block>
  8033f7:	83 c4 10             	add    $0x10,%esp
  8033fa:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  8033fd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803401:	75 07                	jne    80340a <realloc_block+0x1b1>
  803403:	b8 00 00 00 00       	mov    $0x0,%eax
  803408:	eb 39                	jmp    803443 <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  80340a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80340d:	8a 00                	mov    (%eax),%al
  80340f:	0f b6 c0             	movzbl %al,%eax
  803412:	ba 01 00 00 00       	mov    $0x1,%edx
  803417:	88 c1                	mov    %al,%cl
  803419:	d3 e2                	shl    %cl,%edx
  80341b:	89 d0                	mov    %edx,%eax
  80341d:	83 e8 0a             	sub    $0xa,%eax
  803420:	83 ec 04             	sub    $0x4,%esp
  803423:	50                   	push   %eax
  803424:	ff 75 08             	pushl  0x8(%ebp)
  803427:	ff 75 e4             	pushl  -0x1c(%ebp)
  80342a:	e8 6c e0 ff ff       	call   80149b <memcpy>
  80342f:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  803432:	83 ec 0c             	sub    $0xc,%esp
  803435:	ff 75 08             	pushl  0x8(%ebp)
  803438:	e8 ca fb ff ff       	call   803007 <free_block>
  80343d:	83 c4 10             	add    $0x10,%esp
	return newVA;
  803440:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  803443:	c9                   	leave  
  803444:	c3                   	ret    
  803445:	66 90                	xchg   %ax,%ax
  803447:	90                   	nop

00803448 <__udivdi3>:
  803448:	55                   	push   %ebp
  803449:	57                   	push   %edi
  80344a:	56                   	push   %esi
  80344b:	53                   	push   %ebx
  80344c:	83 ec 1c             	sub    $0x1c,%esp
  80344f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803453:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803457:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80345b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80345f:	89 ca                	mov    %ecx,%edx
  803461:	89 f8                	mov    %edi,%eax
  803463:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803467:	85 f6                	test   %esi,%esi
  803469:	75 2d                	jne    803498 <__udivdi3+0x50>
  80346b:	39 cf                	cmp    %ecx,%edi
  80346d:	77 65                	ja     8034d4 <__udivdi3+0x8c>
  80346f:	89 fd                	mov    %edi,%ebp
  803471:	85 ff                	test   %edi,%edi
  803473:	75 0b                	jne    803480 <__udivdi3+0x38>
  803475:	b8 01 00 00 00       	mov    $0x1,%eax
  80347a:	31 d2                	xor    %edx,%edx
  80347c:	f7 f7                	div    %edi
  80347e:	89 c5                	mov    %eax,%ebp
  803480:	31 d2                	xor    %edx,%edx
  803482:	89 c8                	mov    %ecx,%eax
  803484:	f7 f5                	div    %ebp
  803486:	89 c1                	mov    %eax,%ecx
  803488:	89 d8                	mov    %ebx,%eax
  80348a:	f7 f5                	div    %ebp
  80348c:	89 cf                	mov    %ecx,%edi
  80348e:	89 fa                	mov    %edi,%edx
  803490:	83 c4 1c             	add    $0x1c,%esp
  803493:	5b                   	pop    %ebx
  803494:	5e                   	pop    %esi
  803495:	5f                   	pop    %edi
  803496:	5d                   	pop    %ebp
  803497:	c3                   	ret    
  803498:	39 ce                	cmp    %ecx,%esi
  80349a:	77 28                	ja     8034c4 <__udivdi3+0x7c>
  80349c:	0f bd fe             	bsr    %esi,%edi
  80349f:	83 f7 1f             	xor    $0x1f,%edi
  8034a2:	75 40                	jne    8034e4 <__udivdi3+0x9c>
  8034a4:	39 ce                	cmp    %ecx,%esi
  8034a6:	72 0a                	jb     8034b2 <__udivdi3+0x6a>
  8034a8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8034ac:	0f 87 9e 00 00 00    	ja     803550 <__udivdi3+0x108>
  8034b2:	b8 01 00 00 00       	mov    $0x1,%eax
  8034b7:	89 fa                	mov    %edi,%edx
  8034b9:	83 c4 1c             	add    $0x1c,%esp
  8034bc:	5b                   	pop    %ebx
  8034bd:	5e                   	pop    %esi
  8034be:	5f                   	pop    %edi
  8034bf:	5d                   	pop    %ebp
  8034c0:	c3                   	ret    
  8034c1:	8d 76 00             	lea    0x0(%esi),%esi
  8034c4:	31 ff                	xor    %edi,%edi
  8034c6:	31 c0                	xor    %eax,%eax
  8034c8:	89 fa                	mov    %edi,%edx
  8034ca:	83 c4 1c             	add    $0x1c,%esp
  8034cd:	5b                   	pop    %ebx
  8034ce:	5e                   	pop    %esi
  8034cf:	5f                   	pop    %edi
  8034d0:	5d                   	pop    %ebp
  8034d1:	c3                   	ret    
  8034d2:	66 90                	xchg   %ax,%ax
  8034d4:	89 d8                	mov    %ebx,%eax
  8034d6:	f7 f7                	div    %edi
  8034d8:	31 ff                	xor    %edi,%edi
  8034da:	89 fa                	mov    %edi,%edx
  8034dc:	83 c4 1c             	add    $0x1c,%esp
  8034df:	5b                   	pop    %ebx
  8034e0:	5e                   	pop    %esi
  8034e1:	5f                   	pop    %edi
  8034e2:	5d                   	pop    %ebp
  8034e3:	c3                   	ret    
  8034e4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8034e9:	89 eb                	mov    %ebp,%ebx
  8034eb:	29 fb                	sub    %edi,%ebx
  8034ed:	89 f9                	mov    %edi,%ecx
  8034ef:	d3 e6                	shl    %cl,%esi
  8034f1:	89 c5                	mov    %eax,%ebp
  8034f3:	88 d9                	mov    %bl,%cl
  8034f5:	d3 ed                	shr    %cl,%ebp
  8034f7:	89 e9                	mov    %ebp,%ecx
  8034f9:	09 f1                	or     %esi,%ecx
  8034fb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8034ff:	89 f9                	mov    %edi,%ecx
  803501:	d3 e0                	shl    %cl,%eax
  803503:	89 c5                	mov    %eax,%ebp
  803505:	89 d6                	mov    %edx,%esi
  803507:	88 d9                	mov    %bl,%cl
  803509:	d3 ee                	shr    %cl,%esi
  80350b:	89 f9                	mov    %edi,%ecx
  80350d:	d3 e2                	shl    %cl,%edx
  80350f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803513:	88 d9                	mov    %bl,%cl
  803515:	d3 e8                	shr    %cl,%eax
  803517:	09 c2                	or     %eax,%edx
  803519:	89 d0                	mov    %edx,%eax
  80351b:	89 f2                	mov    %esi,%edx
  80351d:	f7 74 24 0c          	divl   0xc(%esp)
  803521:	89 d6                	mov    %edx,%esi
  803523:	89 c3                	mov    %eax,%ebx
  803525:	f7 e5                	mul    %ebp
  803527:	39 d6                	cmp    %edx,%esi
  803529:	72 19                	jb     803544 <__udivdi3+0xfc>
  80352b:	74 0b                	je     803538 <__udivdi3+0xf0>
  80352d:	89 d8                	mov    %ebx,%eax
  80352f:	31 ff                	xor    %edi,%edi
  803531:	e9 58 ff ff ff       	jmp    80348e <__udivdi3+0x46>
  803536:	66 90                	xchg   %ax,%ax
  803538:	8b 54 24 08          	mov    0x8(%esp),%edx
  80353c:	89 f9                	mov    %edi,%ecx
  80353e:	d3 e2                	shl    %cl,%edx
  803540:	39 c2                	cmp    %eax,%edx
  803542:	73 e9                	jae    80352d <__udivdi3+0xe5>
  803544:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803547:	31 ff                	xor    %edi,%edi
  803549:	e9 40 ff ff ff       	jmp    80348e <__udivdi3+0x46>
  80354e:	66 90                	xchg   %ax,%ax
  803550:	31 c0                	xor    %eax,%eax
  803552:	e9 37 ff ff ff       	jmp    80348e <__udivdi3+0x46>
  803557:	90                   	nop

00803558 <__umoddi3>:
  803558:	55                   	push   %ebp
  803559:	57                   	push   %edi
  80355a:	56                   	push   %esi
  80355b:	53                   	push   %ebx
  80355c:	83 ec 1c             	sub    $0x1c,%esp
  80355f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803563:	8b 74 24 34          	mov    0x34(%esp),%esi
  803567:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80356b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80356f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803573:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803577:	89 f3                	mov    %esi,%ebx
  803579:	89 fa                	mov    %edi,%edx
  80357b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80357f:	89 34 24             	mov    %esi,(%esp)
  803582:	85 c0                	test   %eax,%eax
  803584:	75 1a                	jne    8035a0 <__umoddi3+0x48>
  803586:	39 f7                	cmp    %esi,%edi
  803588:	0f 86 a2 00 00 00    	jbe    803630 <__umoddi3+0xd8>
  80358e:	89 c8                	mov    %ecx,%eax
  803590:	89 f2                	mov    %esi,%edx
  803592:	f7 f7                	div    %edi
  803594:	89 d0                	mov    %edx,%eax
  803596:	31 d2                	xor    %edx,%edx
  803598:	83 c4 1c             	add    $0x1c,%esp
  80359b:	5b                   	pop    %ebx
  80359c:	5e                   	pop    %esi
  80359d:	5f                   	pop    %edi
  80359e:	5d                   	pop    %ebp
  80359f:	c3                   	ret    
  8035a0:	39 f0                	cmp    %esi,%eax
  8035a2:	0f 87 ac 00 00 00    	ja     803654 <__umoddi3+0xfc>
  8035a8:	0f bd e8             	bsr    %eax,%ebp
  8035ab:	83 f5 1f             	xor    $0x1f,%ebp
  8035ae:	0f 84 ac 00 00 00    	je     803660 <__umoddi3+0x108>
  8035b4:	bf 20 00 00 00       	mov    $0x20,%edi
  8035b9:	29 ef                	sub    %ebp,%edi
  8035bb:	89 fe                	mov    %edi,%esi
  8035bd:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8035c1:	89 e9                	mov    %ebp,%ecx
  8035c3:	d3 e0                	shl    %cl,%eax
  8035c5:	89 d7                	mov    %edx,%edi
  8035c7:	89 f1                	mov    %esi,%ecx
  8035c9:	d3 ef                	shr    %cl,%edi
  8035cb:	09 c7                	or     %eax,%edi
  8035cd:	89 e9                	mov    %ebp,%ecx
  8035cf:	d3 e2                	shl    %cl,%edx
  8035d1:	89 14 24             	mov    %edx,(%esp)
  8035d4:	89 d8                	mov    %ebx,%eax
  8035d6:	d3 e0                	shl    %cl,%eax
  8035d8:	89 c2                	mov    %eax,%edx
  8035da:	8b 44 24 08          	mov    0x8(%esp),%eax
  8035de:	d3 e0                	shl    %cl,%eax
  8035e0:	89 44 24 04          	mov    %eax,0x4(%esp)
  8035e4:	8b 44 24 08          	mov    0x8(%esp),%eax
  8035e8:	89 f1                	mov    %esi,%ecx
  8035ea:	d3 e8                	shr    %cl,%eax
  8035ec:	09 d0                	or     %edx,%eax
  8035ee:	d3 eb                	shr    %cl,%ebx
  8035f0:	89 da                	mov    %ebx,%edx
  8035f2:	f7 f7                	div    %edi
  8035f4:	89 d3                	mov    %edx,%ebx
  8035f6:	f7 24 24             	mull   (%esp)
  8035f9:	89 c6                	mov    %eax,%esi
  8035fb:	89 d1                	mov    %edx,%ecx
  8035fd:	39 d3                	cmp    %edx,%ebx
  8035ff:	0f 82 87 00 00 00    	jb     80368c <__umoddi3+0x134>
  803605:	0f 84 91 00 00 00    	je     80369c <__umoddi3+0x144>
  80360b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80360f:	29 f2                	sub    %esi,%edx
  803611:	19 cb                	sbb    %ecx,%ebx
  803613:	89 d8                	mov    %ebx,%eax
  803615:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803619:	d3 e0                	shl    %cl,%eax
  80361b:	89 e9                	mov    %ebp,%ecx
  80361d:	d3 ea                	shr    %cl,%edx
  80361f:	09 d0                	or     %edx,%eax
  803621:	89 e9                	mov    %ebp,%ecx
  803623:	d3 eb                	shr    %cl,%ebx
  803625:	89 da                	mov    %ebx,%edx
  803627:	83 c4 1c             	add    $0x1c,%esp
  80362a:	5b                   	pop    %ebx
  80362b:	5e                   	pop    %esi
  80362c:	5f                   	pop    %edi
  80362d:	5d                   	pop    %ebp
  80362e:	c3                   	ret    
  80362f:	90                   	nop
  803630:	89 fd                	mov    %edi,%ebp
  803632:	85 ff                	test   %edi,%edi
  803634:	75 0b                	jne    803641 <__umoddi3+0xe9>
  803636:	b8 01 00 00 00       	mov    $0x1,%eax
  80363b:	31 d2                	xor    %edx,%edx
  80363d:	f7 f7                	div    %edi
  80363f:	89 c5                	mov    %eax,%ebp
  803641:	89 f0                	mov    %esi,%eax
  803643:	31 d2                	xor    %edx,%edx
  803645:	f7 f5                	div    %ebp
  803647:	89 c8                	mov    %ecx,%eax
  803649:	f7 f5                	div    %ebp
  80364b:	89 d0                	mov    %edx,%eax
  80364d:	e9 44 ff ff ff       	jmp    803596 <__umoddi3+0x3e>
  803652:	66 90                	xchg   %ax,%ax
  803654:	89 c8                	mov    %ecx,%eax
  803656:	89 f2                	mov    %esi,%edx
  803658:	83 c4 1c             	add    $0x1c,%esp
  80365b:	5b                   	pop    %ebx
  80365c:	5e                   	pop    %esi
  80365d:	5f                   	pop    %edi
  80365e:	5d                   	pop    %ebp
  80365f:	c3                   	ret    
  803660:	3b 04 24             	cmp    (%esp),%eax
  803663:	72 06                	jb     80366b <__umoddi3+0x113>
  803665:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803669:	77 0f                	ja     80367a <__umoddi3+0x122>
  80366b:	89 f2                	mov    %esi,%edx
  80366d:	29 f9                	sub    %edi,%ecx
  80366f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803673:	89 14 24             	mov    %edx,(%esp)
  803676:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80367a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80367e:	8b 14 24             	mov    (%esp),%edx
  803681:	83 c4 1c             	add    $0x1c,%esp
  803684:	5b                   	pop    %ebx
  803685:	5e                   	pop    %esi
  803686:	5f                   	pop    %edi
  803687:	5d                   	pop    %ebp
  803688:	c3                   	ret    
  803689:	8d 76 00             	lea    0x0(%esi),%esi
  80368c:	2b 04 24             	sub    (%esp),%eax
  80368f:	19 fa                	sbb    %edi,%edx
  803691:	89 d1                	mov    %edx,%ecx
  803693:	89 c6                	mov    %eax,%esi
  803695:	e9 71 ff ff ff       	jmp    80360b <__umoddi3+0xb3>
  80369a:	66 90                	xchg   %ax,%ax
  80369c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8036a0:	72 ea                	jb     80368c <__umoddi3+0x134>
  8036a2:	89 d9                	mov    %ebx,%ecx
  8036a4:	e9 62 ff ff ff       	jmp    80360b <__umoddi3+0xb3>
