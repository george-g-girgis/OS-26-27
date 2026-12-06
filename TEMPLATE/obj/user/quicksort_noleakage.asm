
obj/user/quicksort_noleakage:     file format elf32-i386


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
  800031:	e8 dc 05 00 00       	call   800612 <libmain>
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
		//2012: lock the interrupt
		//sys_lock_cons();
		//2024: lock the console only using a sleepLock
		int NumOfElements;
		int *Elements;
		sys_lock_cons();
  800041:	e8 cf 28 00 00       	call   802915 <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 e0 38 80 00       	push   $0x8038e0
  80004e:	e8 09 0b 00 00       	call   800b5c <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 e2 38 80 00       	push   $0x8038e2
  80005e:	e8 f9 0a 00 00       	call   800b5c <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   QUICK SORT    !!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 fb 38 80 00       	push   $0x8038fb
  80006e:	e8 e9 0a 00 00       	call   800b5c <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 e2 38 80 00       	push   $0x8038e2
  80007e:	e8 d9 0a 00 00       	call   800b5c <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 e0 38 80 00       	push   $0x8038e0
  80008e:	e8 c9 0a 00 00       	call   800b5c <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp

			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 14 39 80 00       	push   $0x803914
  8000a5:	e8 8b 11 00 00       	call   801235 <readline>
  8000aa:	83 c4 10             	add    $0x10,%esp
			NumOfElements = strtol(Line, NULL, 10) ;
  8000ad:	83 ec 04             	sub    $0x4,%esp
  8000b0:	6a 0a                	push   $0xa
  8000b2:	6a 00                	push   $0x0
  8000b4:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  8000ba:	50                   	push   %eax
  8000bb:	e8 8c 17 00 00       	call   80184c <strtol>
  8000c0:	83 c4 10             	add    $0x10,%esp
  8000c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cprintf("Chose the initialization method:\n") ;
  8000c6:	83 ec 0c             	sub    $0xc,%esp
  8000c9:	68 34 39 80 00       	push   $0x803934
  8000ce:	e8 89 0a 00 00       	call   800b5c <cprintf>
  8000d3:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000d6:	83 ec 0c             	sub    $0xc,%esp
  8000d9:	68 56 39 80 00       	push   $0x803956
  8000de:	e8 79 0a 00 00       	call   800b5c <cprintf>
  8000e3:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	68 64 39 80 00       	push   $0x803964
  8000ee:	e8 69 0a 00 00       	call   800b5c <cprintf>
  8000f3:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000f6:	83 ec 0c             	sub    $0xc,%esp
  8000f9:	68 73 39 80 00       	push   $0x803973
  8000fe:	e8 59 0a 00 00       	call   800b5c <cprintf>
  800103:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  800106:	83 ec 0c             	sub    $0xc,%esp
  800109:	68 83 39 80 00       	push   $0x803983
  80010e:	e8 49 0a 00 00       	call   800b5c <cprintf>
  800113:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  800116:	e8 d4 04 00 00       	call   8005ef <getchar>
  80011b:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  80011e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800122:	83 ec 0c             	sub    $0xc,%esp
  800125:	50                   	push   %eax
  800126:	e8 a5 04 00 00       	call   8005d0 <cputchar>
  80012b:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80012e:	83 ec 0c             	sub    $0xc,%esp
  800131:	6a 0a                	push   $0xa
  800133:	e8 98 04 00 00       	call   8005d0 <cputchar>
  800138:	83 c4 10             	add    $0x10,%esp
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  80013b:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  80013f:	74 0c                	je     80014d <_main+0x115>
  800141:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800145:	74 06                	je     80014d <_main+0x115>
  800147:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  80014b:	75 b9                	jne    800106 <_main+0xce>
		}
		//2012: unlock
		sys_unlock_cons();
  80014d:	e8 dd 27 00 00       	call   80292f <sys_unlock_cons>
		//sys_unlock_cons();

		Elements = malloc(sizeof(int) * NumOfElements) ;
  800152:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800155:	c1 e0 02             	shl    $0x2,%eax
  800158:	83 ec 0c             	sub    $0xc,%esp
  80015b:	50                   	push   %eax
  80015c:	e8 a1 1b 00 00       	call   801d02 <malloc>
  800161:	83 c4 10             	add    $0x10,%esp
  800164:	89 45 ec             	mov    %eax,-0x14(%ebp)

		int  i ;
		switch (Chose)
  800167:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80016b:	83 f8 62             	cmp    $0x62,%eax
  80016e:	74 1d                	je     80018d <_main+0x155>
  800170:	83 f8 63             	cmp    $0x63,%eax
  800173:	74 2b                	je     8001a0 <_main+0x168>
  800175:	83 f8 61             	cmp    $0x61,%eax
  800178:	75 39                	jne    8001b3 <_main+0x17b>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  80017a:	83 ec 08             	sub    $0x8,%esp
  80017d:	ff 75 f0             	pushl  -0x10(%ebp)
  800180:	ff 75 ec             	pushl  -0x14(%ebp)
  800183:	e8 03 03 00 00       	call   80048b <InitializeAscending>
  800188:	83 c4 10             	add    $0x10,%esp
			break ;
  80018b:	eb 37                	jmp    8001c4 <_main+0x18c>
		case 'b':
			InitializeDescending(Elements, NumOfElements);
  80018d:	83 ec 08             	sub    $0x8,%esp
  800190:	ff 75 f0             	pushl  -0x10(%ebp)
  800193:	ff 75 ec             	pushl  -0x14(%ebp)
  800196:	e8 21 03 00 00       	call   8004bc <InitializeDescending>
  80019b:	83 c4 10             	add    $0x10,%esp
			break ;
  80019e:	eb 24                	jmp    8001c4 <_main+0x18c>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  8001a0:	83 ec 08             	sub    $0x8,%esp
  8001a3:	ff 75 f0             	pushl  -0x10(%ebp)
  8001a6:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a9:	e8 43 03 00 00       	call   8004f1 <InitializeSemiRandom>
  8001ae:	83 c4 10             	add    $0x10,%esp
			break ;
  8001b1:	eb 11                	jmp    8001c4 <_main+0x18c>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  8001b3:	83 ec 08             	sub    $0x8,%esp
  8001b6:	ff 75 f0             	pushl  -0x10(%ebp)
  8001b9:	ff 75 ec             	pushl  -0x14(%ebp)
  8001bc:	e8 30 03 00 00       	call   8004f1 <InitializeSemiRandom>
  8001c1:	83 c4 10             	add    $0x10,%esp
		}

		QuickSort(Elements, NumOfElements);
  8001c4:	83 ec 08             	sub    $0x8,%esp
  8001c7:	ff 75 f0             	pushl  -0x10(%ebp)
  8001ca:	ff 75 ec             	pushl  -0x14(%ebp)
  8001cd:	e8 fe 00 00 00       	call   8002d0 <QuickSort>
  8001d2:	83 c4 10             	add    $0x10,%esp

		//sys_lock_cons();
		sys_lock_cons();
  8001d5:	e8 3b 27 00 00       	call   802915 <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001da:	83 ec 0c             	sub    $0xc,%esp
  8001dd:	68 8c 39 80 00       	push   $0x80398c
  8001e2:	e8 75 09 00 00       	call   800b5c <cprintf>
  8001e7:	83 c4 10             	add    $0x10,%esp
			//		PrintElements(Elements, NumOfElements);
		}
		sys_unlock_cons();
  8001ea:	e8 40 27 00 00       	call   80292f <sys_unlock_cons>
		//sys_unlock_cons();

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001ef:	83 ec 08             	sub    $0x8,%esp
  8001f2:	ff 75 f0             	pushl  -0x10(%ebp)
  8001f5:	ff 75 ec             	pushl  -0x14(%ebp)
  8001f8:	e8 e4 01 00 00       	call   8003e1 <CheckSorted>
  8001fd:	83 c4 10             	add    $0x10,%esp
  800200:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  800203:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800207:	75 14                	jne    80021d <_main+0x1e5>
  800209:	83 ec 04             	sub    $0x4,%esp
  80020c:	68 c0 39 80 00       	push   $0x8039c0
  800211:	6a 54                	push   $0x54
  800213:	68 e2 39 80 00       	push   $0x8039e2
  800218:	e8 71 06 00 00       	call   80088e <_panic>
		else
		{
			//			sys_lock_cons();
			sys_lock_cons();
  80021d:	e8 f3 26 00 00       	call   802915 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800222:	83 ec 0c             	sub    $0xc,%esp
  800225:	68 00 3a 80 00       	push   $0x803a00
  80022a:	e8 2d 09 00 00       	call   800b5c <cprintf>
  80022f:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800232:	83 ec 0c             	sub    $0xc,%esp
  800235:	68 34 3a 80 00       	push   $0x803a34
  80023a:	e8 1d 09 00 00       	call   800b5c <cprintf>
  80023f:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800242:	83 ec 0c             	sub    $0xc,%esp
  800245:	68 68 3a 80 00       	push   $0x803a68
  80024a:	e8 0d 09 00 00       	call   800b5c <cprintf>
  80024f:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800252:	e8 d8 26 00 00       	call   80292f <sys_unlock_cons>
			//			sys_unlock_cons();


		}

		free(Elements) ;
  800257:	83 ec 0c             	sub    $0xc,%esp
  80025a:	ff 75 ec             	pushl  -0x14(%ebp)
  80025d:	e8 5c 1c 00 00       	call   801ebe <free>
  800262:	83 c4 10             	add    $0x10,%esp

		//		sys_lock_cons();
		sys_lock_cons();
  800265:	e8 ab 26 00 00       	call   802915 <sys_lock_cons>
		{
			Chose = 0 ;
  80026a:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  80026e:	eb 42                	jmp    8002b2 <_main+0x27a>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800270:	83 ec 0c             	sub    $0xc,%esp
  800273:	68 9a 3a 80 00       	push   $0x803a9a
  800278:	e8 df 08 00 00       	call   800b5c <cprintf>
  80027d:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  800280:	e8 6a 03 00 00       	call   8005ef <getchar>
  800285:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  800288:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80028c:	83 ec 0c             	sub    $0xc,%esp
  80028f:	50                   	push   %eax
  800290:	e8 3b 03 00 00       	call   8005d0 <cputchar>
  800295:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800298:	83 ec 0c             	sub    $0xc,%esp
  80029b:	6a 0a                	push   $0xa
  80029d:	e8 2e 03 00 00       	call   8005d0 <cputchar>
  8002a2:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  8002a5:	83 ec 0c             	sub    $0xc,%esp
  8002a8:	6a 0a                	push   $0xa
  8002aa:	e8 21 03 00 00       	call   8005d0 <cputchar>
  8002af:	83 c4 10             	add    $0x10,%esp

		//		sys_lock_cons();
		sys_lock_cons();
		{
			Chose = 0 ;
			while (Chose != 'y' && Chose != 'n')
  8002b2:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002b6:	74 06                	je     8002be <_main+0x286>
  8002b8:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  8002bc:	75 b2                	jne    800270 <_main+0x238>
				cputchar(Chose);
				cputchar('\n');
				cputchar('\n');
			}
		}
		sys_unlock_cons();
  8002be:	e8 6c 26 00 00       	call   80292f <sys_unlock_cons>
		//		sys_unlock_cons();

	} while (Chose == 'y');
  8002c3:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002c7:	0f 84 74 fd ff ff    	je     800041 <_main+0x9>

}
  8002cd:	90                   	nop
  8002ce:	c9                   	leave  
  8002cf:	c3                   	ret    

008002d0 <QuickSort>:

///Quick sort
void QuickSort(int *Elements, int NumOfElements)
{
  8002d0:	55                   	push   %ebp
  8002d1:	89 e5                	mov    %esp,%ebp
  8002d3:	83 ec 08             	sub    $0x8,%esp
	QSort(Elements, NumOfElements, 0, NumOfElements-1) ;
  8002d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002d9:	48                   	dec    %eax
  8002da:	50                   	push   %eax
  8002db:	6a 00                	push   $0x0
  8002dd:	ff 75 0c             	pushl  0xc(%ebp)
  8002e0:	ff 75 08             	pushl  0x8(%ebp)
  8002e3:	e8 06 00 00 00       	call   8002ee <QSort>
  8002e8:	83 c4 10             	add    $0x10,%esp
}
  8002eb:	90                   	nop
  8002ec:	c9                   	leave  
  8002ed:	c3                   	ret    

008002ee <QSort>:


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
  8002ee:	55                   	push   %ebp
  8002ef:	89 e5                	mov    %esp,%ebp
  8002f1:	83 ec 18             	sub    $0x18,%esp
	if (startIndex >= finalIndex) return;
  8002f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8002f7:	3b 45 14             	cmp    0x14(%ebp),%eax
  8002fa:	0f 8d de 00 00 00    	jge    8003de <QSort+0xf0>

	int i = startIndex+1, j = finalIndex;
  800300:	8b 45 10             	mov    0x10(%ebp),%eax
  800303:	40                   	inc    %eax
  800304:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800307:	8b 45 14             	mov    0x14(%ebp),%eax
  80030a:	89 45 f0             	mov    %eax,-0x10(%ebp)

	while (i <= j)
  80030d:	e9 80 00 00 00       	jmp    800392 <QSort+0xa4>
	{
		while (i <= finalIndex && Elements[startIndex] >= Elements[i]) i++;
  800312:	ff 45 f4             	incl   -0xc(%ebp)
  800315:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800318:	3b 45 14             	cmp    0x14(%ebp),%eax
  80031b:	7f 2b                	jg     800348 <QSort+0x5a>
  80031d:	8b 45 10             	mov    0x10(%ebp),%eax
  800320:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800327:	8b 45 08             	mov    0x8(%ebp),%eax
  80032a:	01 d0                	add    %edx,%eax
  80032c:	8b 10                	mov    (%eax),%edx
  80032e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800331:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800338:	8b 45 08             	mov    0x8(%ebp),%eax
  80033b:	01 c8                	add    %ecx,%eax
  80033d:	8b 00                	mov    (%eax),%eax
  80033f:	39 c2                	cmp    %eax,%edx
  800341:	7d cf                	jge    800312 <QSort+0x24>
		while (j > startIndex && Elements[startIndex] <= Elements[j]) j--;
  800343:	eb 03                	jmp    800348 <QSort+0x5a>
  800345:	ff 4d f0             	decl   -0x10(%ebp)
  800348:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80034b:	3b 45 10             	cmp    0x10(%ebp),%eax
  80034e:	7e 26                	jle    800376 <QSort+0x88>
  800350:	8b 45 10             	mov    0x10(%ebp),%eax
  800353:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80035a:	8b 45 08             	mov    0x8(%ebp),%eax
  80035d:	01 d0                	add    %edx,%eax
  80035f:	8b 10                	mov    (%eax),%edx
  800361:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800364:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80036b:	8b 45 08             	mov    0x8(%ebp),%eax
  80036e:	01 c8                	add    %ecx,%eax
  800370:	8b 00                	mov    (%eax),%eax
  800372:	39 c2                	cmp    %eax,%edx
  800374:	7e cf                	jle    800345 <QSort+0x57>

		if (i <= j)
  800376:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800379:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80037c:	7f 14                	jg     800392 <QSort+0xa4>
		{
			Swap(Elements, i, j);
  80037e:	83 ec 04             	sub    $0x4,%esp
  800381:	ff 75 f0             	pushl  -0x10(%ebp)
  800384:	ff 75 f4             	pushl  -0xc(%ebp)
  800387:	ff 75 08             	pushl  0x8(%ebp)
  80038a:	e8 a9 00 00 00       	call   800438 <Swap>
  80038f:	83 c4 10             	add    $0x10,%esp
{
	if (startIndex >= finalIndex) return;

	int i = startIndex+1, j = finalIndex;

	while (i <= j)
  800392:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800395:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800398:	0f 8e 77 ff ff ff    	jle    800315 <QSort+0x27>
		{
			Swap(Elements, i, j);
		}
	}

	Swap( Elements, startIndex, j);
  80039e:	83 ec 04             	sub    $0x4,%esp
  8003a1:	ff 75 f0             	pushl  -0x10(%ebp)
  8003a4:	ff 75 10             	pushl  0x10(%ebp)
  8003a7:	ff 75 08             	pushl  0x8(%ebp)
  8003aa:	e8 89 00 00 00       	call   800438 <Swap>
  8003af:	83 c4 10             	add    $0x10,%esp

	QSort(Elements, NumOfElements, startIndex, j - 1);
  8003b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8003b5:	48                   	dec    %eax
  8003b6:	50                   	push   %eax
  8003b7:	ff 75 10             	pushl  0x10(%ebp)
  8003ba:	ff 75 0c             	pushl  0xc(%ebp)
  8003bd:	ff 75 08             	pushl  0x8(%ebp)
  8003c0:	e8 29 ff ff ff       	call   8002ee <QSort>
  8003c5:	83 c4 10             	add    $0x10,%esp
	QSort(Elements, NumOfElements, i, finalIndex);
  8003c8:	ff 75 14             	pushl  0x14(%ebp)
  8003cb:	ff 75 f4             	pushl  -0xc(%ebp)
  8003ce:	ff 75 0c             	pushl  0xc(%ebp)
  8003d1:	ff 75 08             	pushl  0x8(%ebp)
  8003d4:	e8 15 ff ff ff       	call   8002ee <QSort>
  8003d9:	83 c4 10             	add    $0x10,%esp
  8003dc:	eb 01                	jmp    8003df <QSort+0xf1>
}


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
	if (startIndex >= finalIndex) return;
  8003de:	90                   	nop
	QSort(Elements, NumOfElements, startIndex, j - 1);
	QSort(Elements, NumOfElements, i, finalIndex);

	//cprintf("qs,after sorting: start = %d, end = %d\n", startIndex, finalIndex);

}
  8003df:	c9                   	leave  
  8003e0:	c3                   	ret    

008003e1 <CheckSorted>:

uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8003e1:	55                   	push   %ebp
  8003e2:	89 e5                	mov    %esp,%ebp
  8003e4:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8003e7:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8003ee:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8003f5:	eb 33                	jmp    80042a <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8003f7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003fa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800401:	8b 45 08             	mov    0x8(%ebp),%eax
  800404:	01 d0                	add    %edx,%eax
  800406:	8b 10                	mov    (%eax),%edx
  800408:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80040b:	40                   	inc    %eax
  80040c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800413:	8b 45 08             	mov    0x8(%ebp),%eax
  800416:	01 c8                	add    %ecx,%eax
  800418:	8b 00                	mov    (%eax),%eax
  80041a:	39 c2                	cmp    %eax,%edx
  80041c:	7e 09                	jle    800427 <CheckSorted+0x46>
		{
			Sorted = 0 ;
  80041e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  800425:	eb 0c                	jmp    800433 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  800427:	ff 45 f8             	incl   -0x8(%ebp)
  80042a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80042d:	48                   	dec    %eax
  80042e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800431:	7f c4                	jg     8003f7 <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  800433:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800436:	c9                   	leave  
  800437:	c3                   	ret    

00800438 <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  800438:	55                   	push   %ebp
  800439:	89 e5                	mov    %esp,%ebp
  80043b:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  80043e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800441:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800448:	8b 45 08             	mov    0x8(%ebp),%eax
  80044b:	01 d0                	add    %edx,%eax
  80044d:	8b 00                	mov    (%eax),%eax
  80044f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800452:	8b 45 0c             	mov    0xc(%ebp),%eax
  800455:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80045c:	8b 45 08             	mov    0x8(%ebp),%eax
  80045f:	01 c2                	add    %eax,%edx
  800461:	8b 45 10             	mov    0x10(%ebp),%eax
  800464:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80046b:	8b 45 08             	mov    0x8(%ebp),%eax
  80046e:	01 c8                	add    %ecx,%eax
  800470:	8b 00                	mov    (%eax),%eax
  800472:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  800474:	8b 45 10             	mov    0x10(%ebp),%eax
  800477:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80047e:	8b 45 08             	mov    0x8(%ebp),%eax
  800481:	01 c2                	add    %eax,%edx
  800483:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800486:	89 02                	mov    %eax,(%edx)
}
  800488:	90                   	nop
  800489:	c9                   	leave  
  80048a:	c3                   	ret    

0080048b <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  80048b:	55                   	push   %ebp
  80048c:	89 e5                	mov    %esp,%ebp
  80048e:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800491:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800498:	eb 17                	jmp    8004b1 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  80049a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80049d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a7:	01 c2                	add    %eax,%edx
  8004a9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004ac:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004ae:	ff 45 fc             	incl   -0x4(%ebp)
  8004b1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004b4:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004b7:	7c e1                	jl     80049a <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  8004b9:	90                   	nop
  8004ba:	c9                   	leave  
  8004bb:	c3                   	ret    

008004bc <InitializeDescending>:

void InitializeDescending(int *Elements, int NumOfElements)
{
  8004bc:	55                   	push   %ebp
  8004bd:	89 e5                	mov    %esp,%ebp
  8004bf:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004c2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8004c9:	eb 1b                	jmp    8004e6 <InitializeDescending+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8004cb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004ce:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8004d8:	01 c2                	add    %eax,%edx
  8004da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004dd:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8004e0:	48                   	dec    %eax
  8004e1:	89 02                	mov    %eax,(%edx)
}

void InitializeDescending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004e3:	ff 45 fc             	incl   -0x4(%ebp)
  8004e6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004e9:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004ec:	7c dd                	jl     8004cb <InitializeDescending+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8004ee:	90                   	nop
  8004ef:	c9                   	leave  
  8004f0:	c3                   	ret    

008004f1 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8004f1:	55                   	push   %ebp
  8004f2:	89 e5                	mov    %esp,%ebp
  8004f4:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8004f7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8004fa:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8004ff:	f7 e9                	imul   %ecx
  800501:	c1 f9 1f             	sar    $0x1f,%ecx
  800504:	89 d0                	mov    %edx,%eax
  800506:	29 c8                	sub    %ecx,%eax
  800508:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  80050b:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  80050f:	75 07                	jne    800518 <InitializeSemiRandom+0x27>
		Repetition = 3;
  800511:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  800518:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80051f:	eb 1e                	jmp    80053f <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  800521:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800524:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80052b:	8b 45 08             	mov    0x8(%ebp),%eax
  80052e:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800531:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800534:	99                   	cltd   
  800535:	f7 7d f8             	idivl  -0x8(%ebp)
  800538:	89 d0                	mov    %edx,%eax
  80053a:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
		Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  80053c:	ff 45 fc             	incl   -0x4(%ebp)
  80053f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800542:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800545:	7c da                	jl     800521 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  800547:	90                   	nop
  800548:	c9                   	leave  
  800549:	c3                   	ret    

0080054a <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  80054a:	55                   	push   %ebp
  80054b:	89 e5                	mov    %esp,%ebp
  80054d:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800550:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800557:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80055e:	eb 42                	jmp    8005a2 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800560:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800563:	99                   	cltd   
  800564:	f7 7d f0             	idivl  -0x10(%ebp)
  800567:	89 d0                	mov    %edx,%eax
  800569:	85 c0                	test   %eax,%eax
  80056b:	75 10                	jne    80057d <PrintElements+0x33>
			cprintf("\n");
  80056d:	83 ec 0c             	sub    $0xc,%esp
  800570:	68 e0 38 80 00       	push   $0x8038e0
  800575:	e8 e2 05 00 00       	call   800b5c <cprintf>
  80057a:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  80057d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800580:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800587:	8b 45 08             	mov    0x8(%ebp),%eax
  80058a:	01 d0                	add    %edx,%eax
  80058c:	8b 00                	mov    (%eax),%eax
  80058e:	83 ec 08             	sub    $0x8,%esp
  800591:	50                   	push   %eax
  800592:	68 b8 3a 80 00       	push   $0x803ab8
  800597:	e8 c0 05 00 00       	call   800b5c <cprintf>
  80059c:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80059f:	ff 45 f4             	incl   -0xc(%ebp)
  8005a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005a5:	48                   	dec    %eax
  8005a6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8005a9:	7f b5                	jg     800560 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  8005ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005ae:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b8:	01 d0                	add    %edx,%eax
  8005ba:	8b 00                	mov    (%eax),%eax
  8005bc:	83 ec 08             	sub    $0x8,%esp
  8005bf:	50                   	push   %eax
  8005c0:	68 bd 3a 80 00       	push   $0x803abd
  8005c5:	e8 92 05 00 00       	call   800b5c <cprintf>
  8005ca:	83 c4 10             	add    $0x10,%esp

}
  8005cd:	90                   	nop
  8005ce:	c9                   	leave  
  8005cf:	c3                   	ret    

008005d0 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8005d0:	55                   	push   %ebp
  8005d1:	89 e5                	mov    %esp,%ebp
  8005d3:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8005d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d9:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8005dc:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8005e0:	83 ec 0c             	sub    $0xc,%esp
  8005e3:	50                   	push   %eax
  8005e4:	e8 74 24 00 00       	call   802a5d <sys_cputc>
  8005e9:	83 c4 10             	add    $0x10,%esp
}
  8005ec:	90                   	nop
  8005ed:	c9                   	leave  
  8005ee:	c3                   	ret    

008005ef <getchar>:


int
getchar(void)
{
  8005ef:	55                   	push   %ebp
  8005f0:	89 e5                	mov    %esp,%ebp
  8005f2:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8005f5:	e8 02 23 00 00       	call   8028fc <sys_cgetc>
  8005fa:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8005fd:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800601:	74 f2                	je     8005f5 <getchar+0x6>
	return c;
  800603:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800606:	c9                   	leave  
  800607:	c3                   	ret    

00800608 <iscons>:

int iscons(int fdnum)
{
  800608:	55                   	push   %ebp
  800609:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  80060b:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800610:	5d                   	pop    %ebp
  800611:	c3                   	ret    

00800612 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800612:	55                   	push   %ebp
  800613:	89 e5                	mov    %esp,%ebp
  800615:	57                   	push   %edi
  800616:	56                   	push   %esi
  800617:	53                   	push   %ebx
  800618:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80061e:	e8 6a 25 00 00       	call   802b8d <sys_getenvindex>
  800623:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800626:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800629:	89 d0                	mov    %edx,%eax
  80062b:	c1 e0 03             	shl    $0x3,%eax
  80062e:	01 d0                	add    %edx,%eax
  800630:	c1 e0 05             	shl    $0x5,%eax
  800633:	01 d0                	add    %edx,%eax
  800635:	c1 e0 04             	shl    $0x4,%eax
  800638:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80063d:	a3 24 50 80 00       	mov    %eax,0x805024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800642:	a1 24 50 80 00       	mov    0x805024,%eax
  800647:	8a 40 10             	mov    0x10(%eax),%al
  80064a:	84 c0                	test   %al,%al
  80064c:	74 0d                	je     80065b <libmain+0x49>
		binaryname = myEnv->prog_name;
  80064e:	a1 24 50 80 00       	mov    0x805024,%eax
  800653:	83 c0 10             	add    $0x10,%eax
  800656:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80065b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80065f:	7e 0a                	jle    80066b <libmain+0x59>
		binaryname = argv[0];
  800661:	8b 45 0c             	mov    0xc(%ebp),%eax
  800664:	8b 00                	mov    (%eax),%eax
  800666:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  80066b:	83 ec 08             	sub    $0x8,%esp
  80066e:	ff 75 0c             	pushl  0xc(%ebp)
  800671:	ff 75 08             	pushl  0x8(%ebp)
  800674:	e8 bf f9 ff ff       	call   800038 <_main>
  800679:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80067c:	a1 00 50 80 00       	mov    0x805000,%eax
  800681:	85 c0                	test   %eax,%eax
  800683:	0f 84 d3 01 00 00    	je     80085c <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800689:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80068f:	bb 3f 3c 80 00       	mov    $0x803c3f,%ebx
  800694:	ba 0e 00 00 00       	mov    $0xe,%edx
  800699:	89 c7                	mov    %eax,%edi
  80069b:	89 de                	mov    %ebx,%esi
  80069d:	89 d1                	mov    %edx,%ecx
  80069f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8006a1:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8006a7:	b9 56 00 00 00       	mov    $0x56,%ecx
  8006ac:	b0 00                	mov    $0x0,%al
  8006ae:	89 d7                	mov    %edx,%edi
  8006b0:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8006b2:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8006b9:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8006bc:	83 ec 08             	sub    $0x8,%esp
  8006bf:	50                   	push   %eax
  8006c0:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8006c6:	50                   	push   %eax
  8006c7:	e8 c1 26 00 00       	call   802d8d <sys_utilities>
  8006cc:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8006cf:	e8 41 22 00 00       	call   802915 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8006d4:	83 ec 0c             	sub    $0xc,%esp
  8006d7:	68 dc 3a 80 00       	push   $0x803adc
  8006dc:	e8 7b 04 00 00       	call   800b5c <cprintf>
  8006e1:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006e4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006e7:	85 c0                	test   %eax,%eax
  8006e9:	74 58                	je     800743 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006eb:	e8 bb 26 00 00       	call   802dab <sys_get_optimal_num_faults>
  8006f0:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006f3:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006f9:	bb a3 3c 80 00       	mov    $0x803ca3,%ebx
  8006fe:	ba 11 00 00 00       	mov    $0x11,%edx
  800703:	89 c7                	mov    %eax,%edi
  800705:	89 de                	mov    %ebx,%esi
  800707:	89 d1                	mov    %edx,%ecx
  800709:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80070b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80070e:	b9 53 00 00 00       	mov    $0x53,%ecx
  800713:	b0 00                	mov    $0x0,%al
  800715:	89 d7                	mov    %edx,%edi
  800717:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800719:	83 ec 08             	sub    $0x8,%esp
  80071c:	ff 75 dc             	pushl  -0x24(%ebp)
  80071f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800725:	50                   	push   %eax
  800726:	e8 62 26 00 00       	call   802d8d <sys_utilities>
  80072b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80072e:	83 ec 08             	sub    $0x8,%esp
  800731:	ff 75 dc             	pushl  -0x24(%ebp)
  800734:	68 04 3b 80 00       	push   $0x803b04
  800739:	e8 1e 04 00 00       	call   800b5c <cprintf>
  80073e:	83 c4 10             	add    $0x10,%esp
  800741:	eb 59                	jmp    80079c <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800743:	a1 24 50 80 00       	mov    0x805024,%eax
  800748:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  80074e:	a1 24 50 80 00       	mov    0x805024,%eax
  800753:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800759:	83 ec 04             	sub    $0x4,%esp
  80075c:	52                   	push   %edx
  80075d:	50                   	push   %eax
  80075e:	68 28 3b 80 00       	push   $0x803b28
  800763:	e8 f4 03 00 00       	call   800b5c <cprintf>
  800768:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80076b:	a1 24 50 80 00       	mov    0x805024,%eax
  800770:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800776:	a1 24 50 80 00       	mov    0x805024,%eax
  80077b:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800781:	a1 24 50 80 00       	mov    0x805024,%eax
  800786:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80078c:	51                   	push   %ecx
  80078d:	52                   	push   %edx
  80078e:	50                   	push   %eax
  80078f:	68 54 3b 80 00       	push   $0x803b54
  800794:	e8 c3 03 00 00       	call   800b5c <cprintf>
  800799:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80079c:	a1 24 50 80 00       	mov    0x805024,%eax
  8007a1:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8007a7:	83 ec 08             	sub    $0x8,%esp
  8007aa:	50                   	push   %eax
  8007ab:	68 b1 3b 80 00       	push   $0x803bb1
  8007b0:	e8 a7 03 00 00       	call   800b5c <cprintf>
  8007b5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8007b8:	83 ec 0c             	sub    $0xc,%esp
  8007bb:	68 ca 3b 80 00       	push   $0x803bca
  8007c0:	e8 97 03 00 00       	call   800b5c <cprintf>
  8007c5:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007c8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8007cf:	eb 28                	jmp    8007f9 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8007d1:	a1 24 50 80 00       	mov    0x805024,%eax
  8007d6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8007d9:	81 c2 74 04 00 00    	add    $0x474,%edx
  8007df:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8007e2:	83 ec 04             	sub    $0x4,%esp
  8007e5:	50                   	push   %eax
  8007e6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8007e9:	68 e6 3b 80 00       	push   $0x803be6
  8007ee:	e8 69 03 00 00       	call   800b5c <cprintf>
  8007f3:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007f6:	ff 45 e4             	incl   -0x1c(%ebp)
  8007f9:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8007fd:	7e d2                	jle    8007d1 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8007ff:	83 ec 0c             	sub    $0xc,%esp
  800802:	68 f5 3b 80 00       	push   $0x803bf5
  800807:	e8 50 03 00 00       	call   800b5c <cprintf>
  80080c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80080f:	a1 24 50 80 00       	mov    0x805024,%eax
  800814:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80081a:	83 ec 08             	sub    $0x8,%esp
  80081d:	50                   	push   %eax
  80081e:	68 fc 3b 80 00       	push   $0x803bfc
  800823:	e8 34 03 00 00       	call   800b5c <cprintf>
  800828:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80082b:	a1 24 50 80 00       	mov    0x805024,%eax
  800830:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800836:	83 ec 08             	sub    $0x8,%esp
  800839:	50                   	push   %eax
  80083a:	68 1c 3c 80 00       	push   $0x803c1c
  80083f:	e8 18 03 00 00       	call   800b5c <cprintf>
  800844:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800847:	83 ec 0c             	sub    $0xc,%esp
  80084a:	68 dc 3a 80 00       	push   $0x803adc
  80084f:	e8 08 03 00 00       	call   800b5c <cprintf>
  800854:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800857:	e8 d3 20 00 00       	call   80292f <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80085c:	e8 1f 00 00 00       	call   800880 <exit>
}
  800861:	90                   	nop
  800862:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800865:	5b                   	pop    %ebx
  800866:	5e                   	pop    %esi
  800867:	5f                   	pop    %edi
  800868:	5d                   	pop    %ebp
  800869:	c3                   	ret    

0080086a <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80086a:	55                   	push   %ebp
  80086b:	89 e5                	mov    %esp,%ebp
  80086d:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800870:	83 ec 0c             	sub    $0xc,%esp
  800873:	6a 00                	push   $0x0
  800875:	e8 df 22 00 00       	call   802b59 <sys_destroy_env>
  80087a:	83 c4 10             	add    $0x10,%esp
}
  80087d:	90                   	nop
  80087e:	c9                   	leave  
  80087f:	c3                   	ret    

00800880 <exit>:

void
exit(void)
{
  800880:	55                   	push   %ebp
  800881:	89 e5                	mov    %esp,%ebp
  800883:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800886:	e8 34 23 00 00       	call   802bbf <sys_exit_env>
}
  80088b:	90                   	nop
  80088c:	c9                   	leave  
  80088d:	c3                   	ret    

0080088e <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80088e:	55                   	push   %ebp
  80088f:	89 e5                	mov    %esp,%ebp
  800891:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800894:	8d 45 10             	lea    0x10(%ebp),%eax
  800897:	83 c0 04             	add    $0x4,%eax
  80089a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80089d:	a1 28 51 90 00       	mov    0x905128,%eax
  8008a2:	85 c0                	test   %eax,%eax
  8008a4:	74 16                	je     8008bc <_panic+0x2e>
		cprintf("%s: ", argv0);
  8008a6:	a1 28 51 90 00       	mov    0x905128,%eax
  8008ab:	83 ec 08             	sub    $0x8,%esp
  8008ae:	50                   	push   %eax
  8008af:	68 08 3d 80 00       	push   $0x803d08
  8008b4:	e8 a3 02 00 00       	call   800b5c <cprintf>
  8008b9:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8008bc:	a1 04 50 80 00       	mov    0x805004,%eax
  8008c1:	83 ec 0c             	sub    $0xc,%esp
  8008c4:	ff 75 0c             	pushl  0xc(%ebp)
  8008c7:	ff 75 08             	pushl  0x8(%ebp)
  8008ca:	50                   	push   %eax
  8008cb:	68 10 3d 80 00       	push   $0x803d10
  8008d0:	6a 74                	push   $0x74
  8008d2:	e8 b2 02 00 00       	call   800b89 <cprintf_colored>
  8008d7:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8008da:	8b 45 10             	mov    0x10(%ebp),%eax
  8008dd:	83 ec 08             	sub    $0x8,%esp
  8008e0:	ff 75 f4             	pushl  -0xc(%ebp)
  8008e3:	50                   	push   %eax
  8008e4:	e8 04 02 00 00       	call   800aed <vcprintf>
  8008e9:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008ec:	83 ec 08             	sub    $0x8,%esp
  8008ef:	6a 00                	push   $0x0
  8008f1:	68 38 3d 80 00       	push   $0x803d38
  8008f6:	e8 f2 01 00 00       	call   800aed <vcprintf>
  8008fb:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8008fe:	e8 7d ff ff ff       	call   800880 <exit>

	// should not return here
	while (1) ;
  800903:	eb fe                	jmp    800903 <_panic+0x75>

00800905 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800905:	55                   	push   %ebp
  800906:	89 e5                	mov    %esp,%ebp
  800908:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80090b:	a1 24 50 80 00       	mov    0x805024,%eax
  800910:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800916:	8b 45 0c             	mov    0xc(%ebp),%eax
  800919:	39 c2                	cmp    %eax,%edx
  80091b:	74 14                	je     800931 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80091d:	83 ec 04             	sub    $0x4,%esp
  800920:	68 3c 3d 80 00       	push   $0x803d3c
  800925:	6a 26                	push   $0x26
  800927:	68 88 3d 80 00       	push   $0x803d88
  80092c:	e8 5d ff ff ff       	call   80088e <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800931:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800938:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80093f:	e9 c5 00 00 00       	jmp    800a09 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800944:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800947:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80094e:	8b 45 08             	mov    0x8(%ebp),%eax
  800951:	01 d0                	add    %edx,%eax
  800953:	8b 00                	mov    (%eax),%eax
  800955:	85 c0                	test   %eax,%eax
  800957:	75 08                	jne    800961 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800959:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80095c:	e9 a5 00 00 00       	jmp    800a06 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800961:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800968:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80096f:	eb 69                	jmp    8009da <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800971:	a1 24 50 80 00       	mov    0x805024,%eax
  800976:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80097c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80097f:	89 d0                	mov    %edx,%eax
  800981:	01 c0                	add    %eax,%eax
  800983:	01 d0                	add    %edx,%eax
  800985:	c1 e0 03             	shl    $0x3,%eax
  800988:	01 c8                	add    %ecx,%eax
  80098a:	8a 40 04             	mov    0x4(%eax),%al
  80098d:	84 c0                	test   %al,%al
  80098f:	75 46                	jne    8009d7 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800991:	a1 24 50 80 00       	mov    0x805024,%eax
  800996:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80099c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80099f:	89 d0                	mov    %edx,%eax
  8009a1:	01 c0                	add    %eax,%eax
  8009a3:	01 d0                	add    %edx,%eax
  8009a5:	c1 e0 03             	shl    $0x3,%eax
  8009a8:	01 c8                	add    %ecx,%eax
  8009aa:	8b 00                	mov    (%eax),%eax
  8009ac:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8009af:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8009b2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8009b7:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8009b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009bc:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8009c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c6:	01 c8                	add    %ecx,%eax
  8009c8:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8009ca:	39 c2                	cmp    %eax,%edx
  8009cc:	75 09                	jne    8009d7 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8009ce:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8009d5:	eb 15                	jmp    8009ec <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009d7:	ff 45 e8             	incl   -0x18(%ebp)
  8009da:	a1 24 50 80 00       	mov    0x805024,%eax
  8009df:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8009e5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009e8:	39 c2                	cmp    %eax,%edx
  8009ea:	77 85                	ja     800971 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009ec:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009f0:	75 14                	jne    800a06 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009f2:	83 ec 04             	sub    $0x4,%esp
  8009f5:	68 94 3d 80 00       	push   $0x803d94
  8009fa:	6a 3a                	push   $0x3a
  8009fc:	68 88 3d 80 00       	push   $0x803d88
  800a01:	e8 88 fe ff ff       	call   80088e <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800a06:	ff 45 f0             	incl   -0x10(%ebp)
  800a09:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a0c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800a0f:	0f 8c 2f ff ff ff    	jl     800944 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800a15:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a1c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800a23:	eb 26                	jmp    800a4b <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800a25:	a1 24 50 80 00       	mov    0x805024,%eax
  800a2a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800a30:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a33:	89 d0                	mov    %edx,%eax
  800a35:	01 c0                	add    %eax,%eax
  800a37:	01 d0                	add    %edx,%eax
  800a39:	c1 e0 03             	shl    $0x3,%eax
  800a3c:	01 c8                	add    %ecx,%eax
  800a3e:	8a 40 04             	mov    0x4(%eax),%al
  800a41:	3c 01                	cmp    $0x1,%al
  800a43:	75 03                	jne    800a48 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800a45:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a48:	ff 45 e0             	incl   -0x20(%ebp)
  800a4b:	a1 24 50 80 00       	mov    0x805024,%eax
  800a50:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a56:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a59:	39 c2                	cmp    %eax,%edx
  800a5b:	77 c8                	ja     800a25 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a5d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a60:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a63:	74 14                	je     800a79 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a65:	83 ec 04             	sub    $0x4,%esp
  800a68:	68 e8 3d 80 00       	push   $0x803de8
  800a6d:	6a 44                	push   $0x44
  800a6f:	68 88 3d 80 00       	push   $0x803d88
  800a74:	e8 15 fe ff ff       	call   80088e <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a79:	90                   	nop
  800a7a:	c9                   	leave  
  800a7b:	c3                   	ret    

00800a7c <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a7c:	55                   	push   %ebp
  800a7d:	89 e5                	mov    %esp,%ebp
  800a7f:	53                   	push   %ebx
  800a80:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a83:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a86:	8b 00                	mov    (%eax),%eax
  800a88:	8d 48 01             	lea    0x1(%eax),%ecx
  800a8b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a8e:	89 0a                	mov    %ecx,(%edx)
  800a90:	8b 55 08             	mov    0x8(%ebp),%edx
  800a93:	88 d1                	mov    %dl,%cl
  800a95:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a98:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a9c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a9f:	8b 00                	mov    (%eax),%eax
  800aa1:	3d ff 00 00 00       	cmp    $0xff,%eax
  800aa6:	75 30                	jne    800ad8 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800aa8:	8b 15 2c 51 90 00    	mov    0x90512c,%edx
  800aae:	a0 40 50 90 00       	mov    0x905040,%al
  800ab3:	0f b6 c0             	movzbl %al,%eax
  800ab6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ab9:	8b 09                	mov    (%ecx),%ecx
  800abb:	89 cb                	mov    %ecx,%ebx
  800abd:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ac0:	83 c1 08             	add    $0x8,%ecx
  800ac3:	52                   	push   %edx
  800ac4:	50                   	push   %eax
  800ac5:	53                   	push   %ebx
  800ac6:	51                   	push   %ecx
  800ac7:	e8 05 1e 00 00       	call   8028d1 <sys_cputs>
  800acc:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800acf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ad2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800ad8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800adb:	8b 40 04             	mov    0x4(%eax),%eax
  800ade:	8d 50 01             	lea    0x1(%eax),%edx
  800ae1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ae4:	89 50 04             	mov    %edx,0x4(%eax)
}
  800ae7:	90                   	nop
  800ae8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800aeb:	c9                   	leave  
  800aec:	c3                   	ret    

00800aed <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800aed:	55                   	push   %ebp
  800aee:	89 e5                	mov    %esp,%ebp
  800af0:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800af6:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800afd:	00 00 00 
	b.cnt = 0;
  800b00:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800b07:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800b0a:	ff 75 0c             	pushl  0xc(%ebp)
  800b0d:	ff 75 08             	pushl  0x8(%ebp)
  800b10:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b16:	50                   	push   %eax
  800b17:	68 7c 0a 80 00       	push   $0x800a7c
  800b1c:	e8 5a 02 00 00       	call   800d7b <vprintfmt>
  800b21:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800b24:	8b 15 2c 51 90 00    	mov    0x90512c,%edx
  800b2a:	a0 40 50 90 00       	mov    0x905040,%al
  800b2f:	0f b6 c0             	movzbl %al,%eax
  800b32:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800b38:	52                   	push   %edx
  800b39:	50                   	push   %eax
  800b3a:	51                   	push   %ecx
  800b3b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b41:	83 c0 08             	add    $0x8,%eax
  800b44:	50                   	push   %eax
  800b45:	e8 87 1d 00 00       	call   8028d1 <sys_cputs>
  800b4a:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b4d:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
	return b.cnt;
  800b54:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b5a:	c9                   	leave  
  800b5b:	c3                   	ret    

00800b5c <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b5c:	55                   	push   %ebp
  800b5d:	89 e5                	mov    %esp,%ebp
  800b5f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b62:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	va_start(ap, fmt);
  800b69:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b6c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b72:	83 ec 08             	sub    $0x8,%esp
  800b75:	ff 75 f4             	pushl  -0xc(%ebp)
  800b78:	50                   	push   %eax
  800b79:	e8 6f ff ff ff       	call   800aed <vcprintf>
  800b7e:	83 c4 10             	add    $0x10,%esp
  800b81:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b84:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b87:	c9                   	leave  
  800b88:	c3                   	ret    

00800b89 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b89:	55                   	push   %ebp
  800b8a:	89 e5                	mov    %esp,%ebp
  800b8c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b8f:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b96:	8b 45 08             	mov    0x8(%ebp),%eax
  800b99:	c1 e0 08             	shl    $0x8,%eax
  800b9c:	a3 2c 51 90 00       	mov    %eax,0x90512c
	va_start(ap, fmt);
  800ba1:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ba4:	83 c0 04             	add    $0x4,%eax
  800ba7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800baa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bad:	83 ec 08             	sub    $0x8,%esp
  800bb0:	ff 75 f4             	pushl  -0xc(%ebp)
  800bb3:	50                   	push   %eax
  800bb4:	e8 34 ff ff ff       	call   800aed <vcprintf>
  800bb9:	83 c4 10             	add    $0x10,%esp
  800bbc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800bbf:	c7 05 2c 51 90 00 00 	movl   $0x700,0x90512c
  800bc6:	07 00 00 

	return cnt;
  800bc9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bcc:	c9                   	leave  
  800bcd:	c3                   	ret    

00800bce <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800bce:	55                   	push   %ebp
  800bcf:	89 e5                	mov    %esp,%ebp
  800bd1:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800bd4:	e8 3c 1d 00 00       	call   802915 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800bd9:	8d 45 0c             	lea    0xc(%ebp),%eax
  800bdc:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800bdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800be2:	83 ec 08             	sub    $0x8,%esp
  800be5:	ff 75 f4             	pushl  -0xc(%ebp)
  800be8:	50                   	push   %eax
  800be9:	e8 ff fe ff ff       	call   800aed <vcprintf>
  800bee:	83 c4 10             	add    $0x10,%esp
  800bf1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800bf4:	e8 36 1d 00 00       	call   80292f <sys_unlock_cons>
	return cnt;
  800bf9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bfc:	c9                   	leave  
  800bfd:	c3                   	ret    

00800bfe <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800bfe:	55                   	push   %ebp
  800bff:	89 e5                	mov    %esp,%ebp
  800c01:	53                   	push   %ebx
  800c02:	83 ec 14             	sub    $0x14,%esp
  800c05:	8b 45 10             	mov    0x10(%ebp),%eax
  800c08:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c0b:	8b 45 14             	mov    0x14(%ebp),%eax
  800c0e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800c11:	8b 45 18             	mov    0x18(%ebp),%eax
  800c14:	ba 00 00 00 00       	mov    $0x0,%edx
  800c19:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c1c:	77 55                	ja     800c73 <printnum+0x75>
  800c1e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c21:	72 05                	jb     800c28 <printnum+0x2a>
  800c23:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800c26:	77 4b                	ja     800c73 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800c28:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800c2b:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800c2e:	8b 45 18             	mov    0x18(%ebp),%eax
  800c31:	ba 00 00 00 00       	mov    $0x0,%edx
  800c36:	52                   	push   %edx
  800c37:	50                   	push   %eax
  800c38:	ff 75 f4             	pushl  -0xc(%ebp)
  800c3b:	ff 75 f0             	pushl  -0x10(%ebp)
  800c3e:	e8 35 2a 00 00       	call   803678 <__udivdi3>
  800c43:	83 c4 10             	add    $0x10,%esp
  800c46:	83 ec 04             	sub    $0x4,%esp
  800c49:	ff 75 20             	pushl  0x20(%ebp)
  800c4c:	53                   	push   %ebx
  800c4d:	ff 75 18             	pushl  0x18(%ebp)
  800c50:	52                   	push   %edx
  800c51:	50                   	push   %eax
  800c52:	ff 75 0c             	pushl  0xc(%ebp)
  800c55:	ff 75 08             	pushl  0x8(%ebp)
  800c58:	e8 a1 ff ff ff       	call   800bfe <printnum>
  800c5d:	83 c4 20             	add    $0x20,%esp
  800c60:	eb 1a                	jmp    800c7c <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c62:	83 ec 08             	sub    $0x8,%esp
  800c65:	ff 75 0c             	pushl  0xc(%ebp)
  800c68:	ff 75 20             	pushl  0x20(%ebp)
  800c6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6e:	ff d0                	call   *%eax
  800c70:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c73:	ff 4d 1c             	decl   0x1c(%ebp)
  800c76:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c7a:	7f e6                	jg     800c62 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c7c:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c7f:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c84:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c87:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c8a:	53                   	push   %ebx
  800c8b:	51                   	push   %ecx
  800c8c:	52                   	push   %edx
  800c8d:	50                   	push   %eax
  800c8e:	e8 f5 2a 00 00       	call   803788 <__umoddi3>
  800c93:	83 c4 10             	add    $0x10,%esp
  800c96:	05 54 40 80 00       	add    $0x804054,%eax
  800c9b:	8a 00                	mov    (%eax),%al
  800c9d:	0f be c0             	movsbl %al,%eax
  800ca0:	83 ec 08             	sub    $0x8,%esp
  800ca3:	ff 75 0c             	pushl  0xc(%ebp)
  800ca6:	50                   	push   %eax
  800ca7:	8b 45 08             	mov    0x8(%ebp),%eax
  800caa:	ff d0                	call   *%eax
  800cac:	83 c4 10             	add    $0x10,%esp
}
  800caf:	90                   	nop
  800cb0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800cb3:	c9                   	leave  
  800cb4:	c3                   	ret    

00800cb5 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800cb5:	55                   	push   %ebp
  800cb6:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800cb8:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800cbc:	7e 1c                	jle    800cda <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800cbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc1:	8b 00                	mov    (%eax),%eax
  800cc3:	8d 50 08             	lea    0x8(%eax),%edx
  800cc6:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc9:	89 10                	mov    %edx,(%eax)
  800ccb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cce:	8b 00                	mov    (%eax),%eax
  800cd0:	83 e8 08             	sub    $0x8,%eax
  800cd3:	8b 50 04             	mov    0x4(%eax),%edx
  800cd6:	8b 00                	mov    (%eax),%eax
  800cd8:	eb 40                	jmp    800d1a <getuint+0x65>
	else if (lflag)
  800cda:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cde:	74 1e                	je     800cfe <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800ce0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce3:	8b 00                	mov    (%eax),%eax
  800ce5:	8d 50 04             	lea    0x4(%eax),%edx
  800ce8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ceb:	89 10                	mov    %edx,(%eax)
  800ced:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf0:	8b 00                	mov    (%eax),%eax
  800cf2:	83 e8 04             	sub    $0x4,%eax
  800cf5:	8b 00                	mov    (%eax),%eax
  800cf7:	ba 00 00 00 00       	mov    $0x0,%edx
  800cfc:	eb 1c                	jmp    800d1a <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800cfe:	8b 45 08             	mov    0x8(%ebp),%eax
  800d01:	8b 00                	mov    (%eax),%eax
  800d03:	8d 50 04             	lea    0x4(%eax),%edx
  800d06:	8b 45 08             	mov    0x8(%ebp),%eax
  800d09:	89 10                	mov    %edx,(%eax)
  800d0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0e:	8b 00                	mov    (%eax),%eax
  800d10:	83 e8 04             	sub    $0x4,%eax
  800d13:	8b 00                	mov    (%eax),%eax
  800d15:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800d1a:	5d                   	pop    %ebp
  800d1b:	c3                   	ret    

00800d1c <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800d1c:	55                   	push   %ebp
  800d1d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800d1f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800d23:	7e 1c                	jle    800d41 <getint+0x25>
		return va_arg(*ap, long long);
  800d25:	8b 45 08             	mov    0x8(%ebp),%eax
  800d28:	8b 00                	mov    (%eax),%eax
  800d2a:	8d 50 08             	lea    0x8(%eax),%edx
  800d2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d30:	89 10                	mov    %edx,(%eax)
  800d32:	8b 45 08             	mov    0x8(%ebp),%eax
  800d35:	8b 00                	mov    (%eax),%eax
  800d37:	83 e8 08             	sub    $0x8,%eax
  800d3a:	8b 50 04             	mov    0x4(%eax),%edx
  800d3d:	8b 00                	mov    (%eax),%eax
  800d3f:	eb 38                	jmp    800d79 <getint+0x5d>
	else if (lflag)
  800d41:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d45:	74 1a                	je     800d61 <getint+0x45>
		return va_arg(*ap, long);
  800d47:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4a:	8b 00                	mov    (%eax),%eax
  800d4c:	8d 50 04             	lea    0x4(%eax),%edx
  800d4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d52:	89 10                	mov    %edx,(%eax)
  800d54:	8b 45 08             	mov    0x8(%ebp),%eax
  800d57:	8b 00                	mov    (%eax),%eax
  800d59:	83 e8 04             	sub    $0x4,%eax
  800d5c:	8b 00                	mov    (%eax),%eax
  800d5e:	99                   	cltd   
  800d5f:	eb 18                	jmp    800d79 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d61:	8b 45 08             	mov    0x8(%ebp),%eax
  800d64:	8b 00                	mov    (%eax),%eax
  800d66:	8d 50 04             	lea    0x4(%eax),%edx
  800d69:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6c:	89 10                	mov    %edx,(%eax)
  800d6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d71:	8b 00                	mov    (%eax),%eax
  800d73:	83 e8 04             	sub    $0x4,%eax
  800d76:	8b 00                	mov    (%eax),%eax
  800d78:	99                   	cltd   
}
  800d79:	5d                   	pop    %ebp
  800d7a:	c3                   	ret    

00800d7b <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d7b:	55                   	push   %ebp
  800d7c:	89 e5                	mov    %esp,%ebp
  800d7e:	56                   	push   %esi
  800d7f:	53                   	push   %ebx
  800d80:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d83:	eb 17                	jmp    800d9c <vprintfmt+0x21>
			if (ch == '\0')
  800d85:	85 db                	test   %ebx,%ebx
  800d87:	0f 84 c1 03 00 00    	je     80114e <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d8d:	83 ec 08             	sub    $0x8,%esp
  800d90:	ff 75 0c             	pushl  0xc(%ebp)
  800d93:	53                   	push   %ebx
  800d94:	8b 45 08             	mov    0x8(%ebp),%eax
  800d97:	ff d0                	call   *%eax
  800d99:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d9c:	8b 45 10             	mov    0x10(%ebp),%eax
  800d9f:	8d 50 01             	lea    0x1(%eax),%edx
  800da2:	89 55 10             	mov    %edx,0x10(%ebp)
  800da5:	8a 00                	mov    (%eax),%al
  800da7:	0f b6 d8             	movzbl %al,%ebx
  800daa:	83 fb 25             	cmp    $0x25,%ebx
  800dad:	75 d6                	jne    800d85 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800daf:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800db3:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800dba:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800dc1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800dc8:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800dcf:	8b 45 10             	mov    0x10(%ebp),%eax
  800dd2:	8d 50 01             	lea    0x1(%eax),%edx
  800dd5:	89 55 10             	mov    %edx,0x10(%ebp)
  800dd8:	8a 00                	mov    (%eax),%al
  800dda:	0f b6 d8             	movzbl %al,%ebx
  800ddd:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800de0:	83 f8 5b             	cmp    $0x5b,%eax
  800de3:	0f 87 3d 03 00 00    	ja     801126 <vprintfmt+0x3ab>
  800de9:	8b 04 85 78 40 80 00 	mov    0x804078(,%eax,4),%eax
  800df0:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800df2:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800df6:	eb d7                	jmp    800dcf <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800df8:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800dfc:	eb d1                	jmp    800dcf <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800dfe:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800e05:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800e08:	89 d0                	mov    %edx,%eax
  800e0a:	c1 e0 02             	shl    $0x2,%eax
  800e0d:	01 d0                	add    %edx,%eax
  800e0f:	01 c0                	add    %eax,%eax
  800e11:	01 d8                	add    %ebx,%eax
  800e13:	83 e8 30             	sub    $0x30,%eax
  800e16:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800e19:	8b 45 10             	mov    0x10(%ebp),%eax
  800e1c:	8a 00                	mov    (%eax),%al
  800e1e:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800e21:	83 fb 2f             	cmp    $0x2f,%ebx
  800e24:	7e 3e                	jle    800e64 <vprintfmt+0xe9>
  800e26:	83 fb 39             	cmp    $0x39,%ebx
  800e29:	7f 39                	jg     800e64 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800e2b:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800e2e:	eb d5                	jmp    800e05 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800e30:	8b 45 14             	mov    0x14(%ebp),%eax
  800e33:	83 c0 04             	add    $0x4,%eax
  800e36:	89 45 14             	mov    %eax,0x14(%ebp)
  800e39:	8b 45 14             	mov    0x14(%ebp),%eax
  800e3c:	83 e8 04             	sub    $0x4,%eax
  800e3f:	8b 00                	mov    (%eax),%eax
  800e41:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800e44:	eb 1f                	jmp    800e65 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800e46:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e4a:	79 83                	jns    800dcf <vprintfmt+0x54>
				width = 0;
  800e4c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800e53:	e9 77 ff ff ff       	jmp    800dcf <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e58:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e5f:	e9 6b ff ff ff       	jmp    800dcf <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e64:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e65:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e69:	0f 89 60 ff ff ff    	jns    800dcf <vprintfmt+0x54>
				width = precision, precision = -1;
  800e6f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e72:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e75:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e7c:	e9 4e ff ff ff       	jmp    800dcf <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e81:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e84:	e9 46 ff ff ff       	jmp    800dcf <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e89:	8b 45 14             	mov    0x14(%ebp),%eax
  800e8c:	83 c0 04             	add    $0x4,%eax
  800e8f:	89 45 14             	mov    %eax,0x14(%ebp)
  800e92:	8b 45 14             	mov    0x14(%ebp),%eax
  800e95:	83 e8 04             	sub    $0x4,%eax
  800e98:	8b 00                	mov    (%eax),%eax
  800e9a:	83 ec 08             	sub    $0x8,%esp
  800e9d:	ff 75 0c             	pushl  0xc(%ebp)
  800ea0:	50                   	push   %eax
  800ea1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea4:	ff d0                	call   *%eax
  800ea6:	83 c4 10             	add    $0x10,%esp
			break;
  800ea9:	e9 9b 02 00 00       	jmp    801149 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800eae:	8b 45 14             	mov    0x14(%ebp),%eax
  800eb1:	83 c0 04             	add    $0x4,%eax
  800eb4:	89 45 14             	mov    %eax,0x14(%ebp)
  800eb7:	8b 45 14             	mov    0x14(%ebp),%eax
  800eba:	83 e8 04             	sub    $0x4,%eax
  800ebd:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800ebf:	85 db                	test   %ebx,%ebx
  800ec1:	79 02                	jns    800ec5 <vprintfmt+0x14a>
				err = -err;
  800ec3:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800ec5:	83 fb 64             	cmp    $0x64,%ebx
  800ec8:	7f 0b                	jg     800ed5 <vprintfmt+0x15a>
  800eca:	8b 34 9d c0 3e 80 00 	mov    0x803ec0(,%ebx,4),%esi
  800ed1:	85 f6                	test   %esi,%esi
  800ed3:	75 19                	jne    800eee <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800ed5:	53                   	push   %ebx
  800ed6:	68 65 40 80 00       	push   $0x804065
  800edb:	ff 75 0c             	pushl  0xc(%ebp)
  800ede:	ff 75 08             	pushl  0x8(%ebp)
  800ee1:	e8 70 02 00 00       	call   801156 <printfmt>
  800ee6:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800ee9:	e9 5b 02 00 00       	jmp    801149 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800eee:	56                   	push   %esi
  800eef:	68 6e 40 80 00       	push   $0x80406e
  800ef4:	ff 75 0c             	pushl  0xc(%ebp)
  800ef7:	ff 75 08             	pushl  0x8(%ebp)
  800efa:	e8 57 02 00 00       	call   801156 <printfmt>
  800eff:	83 c4 10             	add    $0x10,%esp
			break;
  800f02:	e9 42 02 00 00       	jmp    801149 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800f07:	8b 45 14             	mov    0x14(%ebp),%eax
  800f0a:	83 c0 04             	add    $0x4,%eax
  800f0d:	89 45 14             	mov    %eax,0x14(%ebp)
  800f10:	8b 45 14             	mov    0x14(%ebp),%eax
  800f13:	83 e8 04             	sub    $0x4,%eax
  800f16:	8b 30                	mov    (%eax),%esi
  800f18:	85 f6                	test   %esi,%esi
  800f1a:	75 05                	jne    800f21 <vprintfmt+0x1a6>
				p = "(null)";
  800f1c:	be 71 40 80 00       	mov    $0x804071,%esi
			if (width > 0 && padc != '-')
  800f21:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f25:	7e 6d                	jle    800f94 <vprintfmt+0x219>
  800f27:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800f2b:	74 67                	je     800f94 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800f2d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f30:	83 ec 08             	sub    $0x8,%esp
  800f33:	50                   	push   %eax
  800f34:	56                   	push   %esi
  800f35:	e8 26 05 00 00       	call   801460 <strnlen>
  800f3a:	83 c4 10             	add    $0x10,%esp
  800f3d:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800f40:	eb 16                	jmp    800f58 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800f42:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800f46:	83 ec 08             	sub    $0x8,%esp
  800f49:	ff 75 0c             	pushl  0xc(%ebp)
  800f4c:	50                   	push   %eax
  800f4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f50:	ff d0                	call   *%eax
  800f52:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f55:	ff 4d e4             	decl   -0x1c(%ebp)
  800f58:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f5c:	7f e4                	jg     800f42 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f5e:	eb 34                	jmp    800f94 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f60:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f64:	74 1c                	je     800f82 <vprintfmt+0x207>
  800f66:	83 fb 1f             	cmp    $0x1f,%ebx
  800f69:	7e 05                	jle    800f70 <vprintfmt+0x1f5>
  800f6b:	83 fb 7e             	cmp    $0x7e,%ebx
  800f6e:	7e 12                	jle    800f82 <vprintfmt+0x207>
					putch('?', putdat);
  800f70:	83 ec 08             	sub    $0x8,%esp
  800f73:	ff 75 0c             	pushl  0xc(%ebp)
  800f76:	6a 3f                	push   $0x3f
  800f78:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7b:	ff d0                	call   *%eax
  800f7d:	83 c4 10             	add    $0x10,%esp
  800f80:	eb 0f                	jmp    800f91 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f82:	83 ec 08             	sub    $0x8,%esp
  800f85:	ff 75 0c             	pushl  0xc(%ebp)
  800f88:	53                   	push   %ebx
  800f89:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8c:	ff d0                	call   *%eax
  800f8e:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f91:	ff 4d e4             	decl   -0x1c(%ebp)
  800f94:	89 f0                	mov    %esi,%eax
  800f96:	8d 70 01             	lea    0x1(%eax),%esi
  800f99:	8a 00                	mov    (%eax),%al
  800f9b:	0f be d8             	movsbl %al,%ebx
  800f9e:	85 db                	test   %ebx,%ebx
  800fa0:	74 24                	je     800fc6 <vprintfmt+0x24b>
  800fa2:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800fa6:	78 b8                	js     800f60 <vprintfmt+0x1e5>
  800fa8:	ff 4d e0             	decl   -0x20(%ebp)
  800fab:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800faf:	79 af                	jns    800f60 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800fb1:	eb 13                	jmp    800fc6 <vprintfmt+0x24b>
				putch(' ', putdat);
  800fb3:	83 ec 08             	sub    $0x8,%esp
  800fb6:	ff 75 0c             	pushl  0xc(%ebp)
  800fb9:	6a 20                	push   $0x20
  800fbb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fbe:	ff d0                	call   *%eax
  800fc0:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800fc3:	ff 4d e4             	decl   -0x1c(%ebp)
  800fc6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fca:	7f e7                	jg     800fb3 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800fcc:	e9 78 01 00 00       	jmp    801149 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800fd1:	83 ec 08             	sub    $0x8,%esp
  800fd4:	ff 75 e8             	pushl  -0x18(%ebp)
  800fd7:	8d 45 14             	lea    0x14(%ebp),%eax
  800fda:	50                   	push   %eax
  800fdb:	e8 3c fd ff ff       	call   800d1c <getint>
  800fe0:	83 c4 10             	add    $0x10,%esp
  800fe3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fe6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800fe9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fec:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fef:	85 d2                	test   %edx,%edx
  800ff1:	79 23                	jns    801016 <vprintfmt+0x29b>
				putch('-', putdat);
  800ff3:	83 ec 08             	sub    $0x8,%esp
  800ff6:	ff 75 0c             	pushl  0xc(%ebp)
  800ff9:	6a 2d                	push   $0x2d
  800ffb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffe:	ff d0                	call   *%eax
  801000:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801003:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801006:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801009:	f7 d8                	neg    %eax
  80100b:	83 d2 00             	adc    $0x0,%edx
  80100e:	f7 da                	neg    %edx
  801010:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801013:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801016:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80101d:	e9 bc 00 00 00       	jmp    8010de <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801022:	83 ec 08             	sub    $0x8,%esp
  801025:	ff 75 e8             	pushl  -0x18(%ebp)
  801028:	8d 45 14             	lea    0x14(%ebp),%eax
  80102b:	50                   	push   %eax
  80102c:	e8 84 fc ff ff       	call   800cb5 <getuint>
  801031:	83 c4 10             	add    $0x10,%esp
  801034:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801037:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80103a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801041:	e9 98 00 00 00       	jmp    8010de <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801046:	83 ec 08             	sub    $0x8,%esp
  801049:	ff 75 0c             	pushl  0xc(%ebp)
  80104c:	6a 58                	push   $0x58
  80104e:	8b 45 08             	mov    0x8(%ebp),%eax
  801051:	ff d0                	call   *%eax
  801053:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801056:	83 ec 08             	sub    $0x8,%esp
  801059:	ff 75 0c             	pushl  0xc(%ebp)
  80105c:	6a 58                	push   $0x58
  80105e:	8b 45 08             	mov    0x8(%ebp),%eax
  801061:	ff d0                	call   *%eax
  801063:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801066:	83 ec 08             	sub    $0x8,%esp
  801069:	ff 75 0c             	pushl  0xc(%ebp)
  80106c:	6a 58                	push   $0x58
  80106e:	8b 45 08             	mov    0x8(%ebp),%eax
  801071:	ff d0                	call   *%eax
  801073:	83 c4 10             	add    $0x10,%esp
			break;
  801076:	e9 ce 00 00 00       	jmp    801149 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80107b:	83 ec 08             	sub    $0x8,%esp
  80107e:	ff 75 0c             	pushl  0xc(%ebp)
  801081:	6a 30                	push   $0x30
  801083:	8b 45 08             	mov    0x8(%ebp),%eax
  801086:	ff d0                	call   *%eax
  801088:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80108b:	83 ec 08             	sub    $0x8,%esp
  80108e:	ff 75 0c             	pushl  0xc(%ebp)
  801091:	6a 78                	push   $0x78
  801093:	8b 45 08             	mov    0x8(%ebp),%eax
  801096:	ff d0                	call   *%eax
  801098:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80109b:	8b 45 14             	mov    0x14(%ebp),%eax
  80109e:	83 c0 04             	add    $0x4,%eax
  8010a1:	89 45 14             	mov    %eax,0x14(%ebp)
  8010a4:	8b 45 14             	mov    0x14(%ebp),%eax
  8010a7:	83 e8 04             	sub    $0x4,%eax
  8010aa:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8010ac:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010af:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8010b6:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8010bd:	eb 1f                	jmp    8010de <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8010bf:	83 ec 08             	sub    $0x8,%esp
  8010c2:	ff 75 e8             	pushl  -0x18(%ebp)
  8010c5:	8d 45 14             	lea    0x14(%ebp),%eax
  8010c8:	50                   	push   %eax
  8010c9:	e8 e7 fb ff ff       	call   800cb5 <getuint>
  8010ce:	83 c4 10             	add    $0x10,%esp
  8010d1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010d4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8010d7:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8010de:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8010e2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8010e5:	83 ec 04             	sub    $0x4,%esp
  8010e8:	52                   	push   %edx
  8010e9:	ff 75 e4             	pushl  -0x1c(%ebp)
  8010ec:	50                   	push   %eax
  8010ed:	ff 75 f4             	pushl  -0xc(%ebp)
  8010f0:	ff 75 f0             	pushl  -0x10(%ebp)
  8010f3:	ff 75 0c             	pushl  0xc(%ebp)
  8010f6:	ff 75 08             	pushl  0x8(%ebp)
  8010f9:	e8 00 fb ff ff       	call   800bfe <printnum>
  8010fe:	83 c4 20             	add    $0x20,%esp
			break;
  801101:	eb 46                	jmp    801149 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801103:	83 ec 08             	sub    $0x8,%esp
  801106:	ff 75 0c             	pushl  0xc(%ebp)
  801109:	53                   	push   %ebx
  80110a:	8b 45 08             	mov    0x8(%ebp),%eax
  80110d:	ff d0                	call   *%eax
  80110f:	83 c4 10             	add    $0x10,%esp
			break;
  801112:	eb 35                	jmp    801149 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801114:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
			break;
  80111b:	eb 2c                	jmp    801149 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80111d:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
			break;
  801124:	eb 23                	jmp    801149 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801126:	83 ec 08             	sub    $0x8,%esp
  801129:	ff 75 0c             	pushl  0xc(%ebp)
  80112c:	6a 25                	push   $0x25
  80112e:	8b 45 08             	mov    0x8(%ebp),%eax
  801131:	ff d0                	call   *%eax
  801133:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801136:	ff 4d 10             	decl   0x10(%ebp)
  801139:	eb 03                	jmp    80113e <vprintfmt+0x3c3>
  80113b:	ff 4d 10             	decl   0x10(%ebp)
  80113e:	8b 45 10             	mov    0x10(%ebp),%eax
  801141:	48                   	dec    %eax
  801142:	8a 00                	mov    (%eax),%al
  801144:	3c 25                	cmp    $0x25,%al
  801146:	75 f3                	jne    80113b <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801148:	90                   	nop
		}
	}
  801149:	e9 35 fc ff ff       	jmp    800d83 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80114e:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80114f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801152:	5b                   	pop    %ebx
  801153:	5e                   	pop    %esi
  801154:	5d                   	pop    %ebp
  801155:	c3                   	ret    

00801156 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801156:	55                   	push   %ebp
  801157:	89 e5                	mov    %esp,%ebp
  801159:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80115c:	8d 45 10             	lea    0x10(%ebp),%eax
  80115f:	83 c0 04             	add    $0x4,%eax
  801162:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801165:	8b 45 10             	mov    0x10(%ebp),%eax
  801168:	ff 75 f4             	pushl  -0xc(%ebp)
  80116b:	50                   	push   %eax
  80116c:	ff 75 0c             	pushl  0xc(%ebp)
  80116f:	ff 75 08             	pushl  0x8(%ebp)
  801172:	e8 04 fc ff ff       	call   800d7b <vprintfmt>
  801177:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80117a:	90                   	nop
  80117b:	c9                   	leave  
  80117c:	c3                   	ret    

0080117d <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80117d:	55                   	push   %ebp
  80117e:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801180:	8b 45 0c             	mov    0xc(%ebp),%eax
  801183:	8b 40 08             	mov    0x8(%eax),%eax
  801186:	8d 50 01             	lea    0x1(%eax),%edx
  801189:	8b 45 0c             	mov    0xc(%ebp),%eax
  80118c:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80118f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801192:	8b 10                	mov    (%eax),%edx
  801194:	8b 45 0c             	mov    0xc(%ebp),%eax
  801197:	8b 40 04             	mov    0x4(%eax),%eax
  80119a:	39 c2                	cmp    %eax,%edx
  80119c:	73 12                	jae    8011b0 <sprintputch+0x33>
		*b->buf++ = ch;
  80119e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a1:	8b 00                	mov    (%eax),%eax
  8011a3:	8d 48 01             	lea    0x1(%eax),%ecx
  8011a6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8011a9:	89 0a                	mov    %ecx,(%edx)
  8011ab:	8b 55 08             	mov    0x8(%ebp),%edx
  8011ae:	88 10                	mov    %dl,(%eax)
}
  8011b0:	90                   	nop
  8011b1:	5d                   	pop    %ebp
  8011b2:	c3                   	ret    

008011b3 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8011b3:	55                   	push   %ebp
  8011b4:	89 e5                	mov    %esp,%ebp
  8011b6:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8011b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bc:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8011bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011c2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c8:	01 d0                	add    %edx,%eax
  8011ca:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011cd:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8011d4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8011d8:	74 06                	je     8011e0 <vsnprintf+0x2d>
  8011da:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011de:	7f 07                	jg     8011e7 <vsnprintf+0x34>
		return -E_INVAL;
  8011e0:	b8 03 00 00 00       	mov    $0x3,%eax
  8011e5:	eb 20                	jmp    801207 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8011e7:	ff 75 14             	pushl  0x14(%ebp)
  8011ea:	ff 75 10             	pushl  0x10(%ebp)
  8011ed:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8011f0:	50                   	push   %eax
  8011f1:	68 7d 11 80 00       	push   $0x80117d
  8011f6:	e8 80 fb ff ff       	call   800d7b <vprintfmt>
  8011fb:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8011fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801201:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801204:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801207:	c9                   	leave  
  801208:	c3                   	ret    

00801209 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801209:	55                   	push   %ebp
  80120a:	89 e5                	mov    %esp,%ebp
  80120c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80120f:	8d 45 10             	lea    0x10(%ebp),%eax
  801212:	83 c0 04             	add    $0x4,%eax
  801215:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801218:	8b 45 10             	mov    0x10(%ebp),%eax
  80121b:	ff 75 f4             	pushl  -0xc(%ebp)
  80121e:	50                   	push   %eax
  80121f:	ff 75 0c             	pushl  0xc(%ebp)
  801222:	ff 75 08             	pushl  0x8(%ebp)
  801225:	e8 89 ff ff ff       	call   8011b3 <vsnprintf>
  80122a:	83 c4 10             	add    $0x10,%esp
  80122d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801230:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801233:	c9                   	leave  
  801234:	c3                   	ret    

00801235 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  801235:	55                   	push   %ebp
  801236:	89 e5                	mov    %esp,%ebp
  801238:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  80123b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80123f:	74 13                	je     801254 <readline+0x1f>
		cprintf("%s", prompt);
  801241:	83 ec 08             	sub    $0x8,%esp
  801244:	ff 75 08             	pushl  0x8(%ebp)
  801247:	68 e8 41 80 00       	push   $0x8041e8
  80124c:	e8 0b f9 ff ff       	call   800b5c <cprintf>
  801251:	83 c4 10             	add    $0x10,%esp

	i = 0;
  801254:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  80125b:	83 ec 0c             	sub    $0xc,%esp
  80125e:	6a 00                	push   $0x0
  801260:	e8 a3 f3 ff ff       	call   800608 <iscons>
  801265:	83 c4 10             	add    $0x10,%esp
  801268:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  80126b:	e8 7f f3 ff ff       	call   8005ef <getchar>
  801270:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  801273:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801277:	79 22                	jns    80129b <readline+0x66>
			if (c != -E_EOF)
  801279:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  80127d:	0f 84 ad 00 00 00    	je     801330 <readline+0xfb>
				cprintf("read error: %e\n", c);
  801283:	83 ec 08             	sub    $0x8,%esp
  801286:	ff 75 ec             	pushl  -0x14(%ebp)
  801289:	68 eb 41 80 00       	push   $0x8041eb
  80128e:	e8 c9 f8 ff ff       	call   800b5c <cprintf>
  801293:	83 c4 10             	add    $0x10,%esp
			break;
  801296:	e9 95 00 00 00       	jmp    801330 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  80129b:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  80129f:	7e 34                	jle    8012d5 <readline+0xa0>
  8012a1:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8012a8:	7f 2b                	jg     8012d5 <readline+0xa0>
			if (echoing)
  8012aa:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8012ae:	74 0e                	je     8012be <readline+0x89>
				cputchar(c);
  8012b0:	83 ec 0c             	sub    $0xc,%esp
  8012b3:	ff 75 ec             	pushl  -0x14(%ebp)
  8012b6:	e8 15 f3 ff ff       	call   8005d0 <cputchar>
  8012bb:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  8012be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012c1:	8d 50 01             	lea    0x1(%eax),%edx
  8012c4:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8012c7:	89 c2                	mov    %eax,%edx
  8012c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cc:	01 d0                	add    %edx,%eax
  8012ce:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012d1:	88 10                	mov    %dl,(%eax)
  8012d3:	eb 56                	jmp    80132b <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  8012d5:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8012d9:	75 1f                	jne    8012fa <readline+0xc5>
  8012db:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8012df:	7e 19                	jle    8012fa <readline+0xc5>
			if (echoing)
  8012e1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8012e5:	74 0e                	je     8012f5 <readline+0xc0>
				cputchar(c);
  8012e7:	83 ec 0c             	sub    $0xc,%esp
  8012ea:	ff 75 ec             	pushl  -0x14(%ebp)
  8012ed:	e8 de f2 ff ff       	call   8005d0 <cputchar>
  8012f2:	83 c4 10             	add    $0x10,%esp

			i--;
  8012f5:	ff 4d f4             	decl   -0xc(%ebp)
  8012f8:	eb 31                	jmp    80132b <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  8012fa:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8012fe:	74 0a                	je     80130a <readline+0xd5>
  801300:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  801304:	0f 85 61 ff ff ff    	jne    80126b <readline+0x36>
			if (echoing)
  80130a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80130e:	74 0e                	je     80131e <readline+0xe9>
				cputchar(c);
  801310:	83 ec 0c             	sub    $0xc,%esp
  801313:	ff 75 ec             	pushl  -0x14(%ebp)
  801316:	e8 b5 f2 ff ff       	call   8005d0 <cputchar>
  80131b:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  80131e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801321:	8b 45 0c             	mov    0xc(%ebp),%eax
  801324:	01 d0                	add    %edx,%eax
  801326:	c6 00 00             	movb   $0x0,(%eax)
			break;
  801329:	eb 06                	jmp    801331 <readline+0xfc>
		}
	}
  80132b:	e9 3b ff ff ff       	jmp    80126b <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  801330:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  801331:	90                   	nop
  801332:	c9                   	leave  
  801333:	c3                   	ret    

00801334 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  801334:	55                   	push   %ebp
  801335:	89 e5                	mov    %esp,%ebp
  801337:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  80133a:	e8 d6 15 00 00       	call   802915 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  80133f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801343:	74 13                	je     801358 <atomic_readline+0x24>
			cprintf("%s", prompt);
  801345:	83 ec 08             	sub    $0x8,%esp
  801348:	ff 75 08             	pushl  0x8(%ebp)
  80134b:	68 e8 41 80 00       	push   $0x8041e8
  801350:	e8 07 f8 ff ff       	call   800b5c <cprintf>
  801355:	83 c4 10             	add    $0x10,%esp

		i = 0;
  801358:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  80135f:	83 ec 0c             	sub    $0xc,%esp
  801362:	6a 00                	push   $0x0
  801364:	e8 9f f2 ff ff       	call   800608 <iscons>
  801369:	83 c4 10             	add    $0x10,%esp
  80136c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  80136f:	e8 7b f2 ff ff       	call   8005ef <getchar>
  801374:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  801377:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80137b:	79 22                	jns    80139f <atomic_readline+0x6b>
				if (c != -E_EOF)
  80137d:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801381:	0f 84 ad 00 00 00    	je     801434 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  801387:	83 ec 08             	sub    $0x8,%esp
  80138a:	ff 75 ec             	pushl  -0x14(%ebp)
  80138d:	68 eb 41 80 00       	push   $0x8041eb
  801392:	e8 c5 f7 ff ff       	call   800b5c <cprintf>
  801397:	83 c4 10             	add    $0x10,%esp
				break;
  80139a:	e9 95 00 00 00       	jmp    801434 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  80139f:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  8013a3:	7e 34                	jle    8013d9 <atomic_readline+0xa5>
  8013a5:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8013ac:	7f 2b                	jg     8013d9 <atomic_readline+0xa5>
				if (echoing)
  8013ae:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013b2:	74 0e                	je     8013c2 <atomic_readline+0x8e>
					cputchar(c);
  8013b4:	83 ec 0c             	sub    $0xc,%esp
  8013b7:	ff 75 ec             	pushl  -0x14(%ebp)
  8013ba:	e8 11 f2 ff ff       	call   8005d0 <cputchar>
  8013bf:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  8013c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013c5:	8d 50 01             	lea    0x1(%eax),%edx
  8013c8:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8013cb:	89 c2                	mov    %eax,%edx
  8013cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d0:	01 d0                	add    %edx,%eax
  8013d2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8013d5:	88 10                	mov    %dl,(%eax)
  8013d7:	eb 56                	jmp    80142f <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  8013d9:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8013dd:	75 1f                	jne    8013fe <atomic_readline+0xca>
  8013df:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8013e3:	7e 19                	jle    8013fe <atomic_readline+0xca>
				if (echoing)
  8013e5:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013e9:	74 0e                	je     8013f9 <atomic_readline+0xc5>
					cputchar(c);
  8013eb:	83 ec 0c             	sub    $0xc,%esp
  8013ee:	ff 75 ec             	pushl  -0x14(%ebp)
  8013f1:	e8 da f1 ff ff       	call   8005d0 <cputchar>
  8013f6:	83 c4 10             	add    $0x10,%esp
				i--;
  8013f9:	ff 4d f4             	decl   -0xc(%ebp)
  8013fc:	eb 31                	jmp    80142f <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  8013fe:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  801402:	74 0a                	je     80140e <atomic_readline+0xda>
  801404:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  801408:	0f 85 61 ff ff ff    	jne    80136f <atomic_readline+0x3b>
				if (echoing)
  80140e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801412:	74 0e                	je     801422 <atomic_readline+0xee>
					cputchar(c);
  801414:	83 ec 0c             	sub    $0xc,%esp
  801417:	ff 75 ec             	pushl  -0x14(%ebp)
  80141a:	e8 b1 f1 ff ff       	call   8005d0 <cputchar>
  80141f:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  801422:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801425:	8b 45 0c             	mov    0xc(%ebp),%eax
  801428:	01 d0                	add    %edx,%eax
  80142a:	c6 00 00             	movb   $0x0,(%eax)
				break;
  80142d:	eb 06                	jmp    801435 <atomic_readline+0x101>
			}
		}
  80142f:	e9 3b ff ff ff       	jmp    80136f <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  801434:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  801435:	e8 f5 14 00 00       	call   80292f <sys_unlock_cons>
}
  80143a:	90                   	nop
  80143b:	c9                   	leave  
  80143c:	c3                   	ret    

0080143d <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80143d:	55                   	push   %ebp
  80143e:	89 e5                	mov    %esp,%ebp
  801440:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801443:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80144a:	eb 06                	jmp    801452 <strlen+0x15>
		n++;
  80144c:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80144f:	ff 45 08             	incl   0x8(%ebp)
  801452:	8b 45 08             	mov    0x8(%ebp),%eax
  801455:	8a 00                	mov    (%eax),%al
  801457:	84 c0                	test   %al,%al
  801459:	75 f1                	jne    80144c <strlen+0xf>
		n++;
	return n;
  80145b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80145e:	c9                   	leave  
  80145f:	c3                   	ret    

00801460 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801460:	55                   	push   %ebp
  801461:	89 e5                	mov    %esp,%ebp
  801463:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801466:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80146d:	eb 09                	jmp    801478 <strnlen+0x18>
		n++;
  80146f:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801472:	ff 45 08             	incl   0x8(%ebp)
  801475:	ff 4d 0c             	decl   0xc(%ebp)
  801478:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80147c:	74 09                	je     801487 <strnlen+0x27>
  80147e:	8b 45 08             	mov    0x8(%ebp),%eax
  801481:	8a 00                	mov    (%eax),%al
  801483:	84 c0                	test   %al,%al
  801485:	75 e8                	jne    80146f <strnlen+0xf>
		n++;
	return n;
  801487:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80148a:	c9                   	leave  
  80148b:	c3                   	ret    

0080148c <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80148c:	55                   	push   %ebp
  80148d:	89 e5                	mov    %esp,%ebp
  80148f:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801492:	8b 45 08             	mov    0x8(%ebp),%eax
  801495:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801498:	90                   	nop
  801499:	8b 45 08             	mov    0x8(%ebp),%eax
  80149c:	8d 50 01             	lea    0x1(%eax),%edx
  80149f:	89 55 08             	mov    %edx,0x8(%ebp)
  8014a2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014a5:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014a8:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8014ab:	8a 12                	mov    (%edx),%dl
  8014ad:	88 10                	mov    %dl,(%eax)
  8014af:	8a 00                	mov    (%eax),%al
  8014b1:	84 c0                	test   %al,%al
  8014b3:	75 e4                	jne    801499 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8014b5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8014b8:	c9                   	leave  
  8014b9:	c3                   	ret    

008014ba <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8014ba:	55                   	push   %ebp
  8014bb:	89 e5                	mov    %esp,%ebp
  8014bd:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8014c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8014c6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014cd:	eb 1f                	jmp    8014ee <strncpy+0x34>
		*dst++ = *src;
  8014cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d2:	8d 50 01             	lea    0x1(%eax),%edx
  8014d5:	89 55 08             	mov    %edx,0x8(%ebp)
  8014d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014db:	8a 12                	mov    (%edx),%dl
  8014dd:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8014df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e2:	8a 00                	mov    (%eax),%al
  8014e4:	84 c0                	test   %al,%al
  8014e6:	74 03                	je     8014eb <strncpy+0x31>
			src++;
  8014e8:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8014eb:	ff 45 fc             	incl   -0x4(%ebp)
  8014ee:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014f1:	3b 45 10             	cmp    0x10(%ebp),%eax
  8014f4:	72 d9                	jb     8014cf <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8014f6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014f9:	c9                   	leave  
  8014fa:	c3                   	ret    

008014fb <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8014fb:	55                   	push   %ebp
  8014fc:	89 e5                	mov    %esp,%ebp
  8014fe:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801501:	8b 45 08             	mov    0x8(%ebp),%eax
  801504:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801507:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80150b:	74 30                	je     80153d <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80150d:	eb 16                	jmp    801525 <strlcpy+0x2a>
			*dst++ = *src++;
  80150f:	8b 45 08             	mov    0x8(%ebp),%eax
  801512:	8d 50 01             	lea    0x1(%eax),%edx
  801515:	89 55 08             	mov    %edx,0x8(%ebp)
  801518:	8b 55 0c             	mov    0xc(%ebp),%edx
  80151b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80151e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801521:	8a 12                	mov    (%edx),%dl
  801523:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801525:	ff 4d 10             	decl   0x10(%ebp)
  801528:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80152c:	74 09                	je     801537 <strlcpy+0x3c>
  80152e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801531:	8a 00                	mov    (%eax),%al
  801533:	84 c0                	test   %al,%al
  801535:	75 d8                	jne    80150f <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801537:	8b 45 08             	mov    0x8(%ebp),%eax
  80153a:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80153d:	8b 55 08             	mov    0x8(%ebp),%edx
  801540:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801543:	29 c2                	sub    %eax,%edx
  801545:	89 d0                	mov    %edx,%eax
}
  801547:	c9                   	leave  
  801548:	c3                   	ret    

00801549 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801549:	55                   	push   %ebp
  80154a:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80154c:	eb 06                	jmp    801554 <strcmp+0xb>
		p++, q++;
  80154e:	ff 45 08             	incl   0x8(%ebp)
  801551:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801554:	8b 45 08             	mov    0x8(%ebp),%eax
  801557:	8a 00                	mov    (%eax),%al
  801559:	84 c0                	test   %al,%al
  80155b:	74 0e                	je     80156b <strcmp+0x22>
  80155d:	8b 45 08             	mov    0x8(%ebp),%eax
  801560:	8a 10                	mov    (%eax),%dl
  801562:	8b 45 0c             	mov    0xc(%ebp),%eax
  801565:	8a 00                	mov    (%eax),%al
  801567:	38 c2                	cmp    %al,%dl
  801569:	74 e3                	je     80154e <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80156b:	8b 45 08             	mov    0x8(%ebp),%eax
  80156e:	8a 00                	mov    (%eax),%al
  801570:	0f b6 d0             	movzbl %al,%edx
  801573:	8b 45 0c             	mov    0xc(%ebp),%eax
  801576:	8a 00                	mov    (%eax),%al
  801578:	0f b6 c0             	movzbl %al,%eax
  80157b:	29 c2                	sub    %eax,%edx
  80157d:	89 d0                	mov    %edx,%eax
}
  80157f:	5d                   	pop    %ebp
  801580:	c3                   	ret    

00801581 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801581:	55                   	push   %ebp
  801582:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801584:	eb 09                	jmp    80158f <strncmp+0xe>
		n--, p++, q++;
  801586:	ff 4d 10             	decl   0x10(%ebp)
  801589:	ff 45 08             	incl   0x8(%ebp)
  80158c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80158f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801593:	74 17                	je     8015ac <strncmp+0x2b>
  801595:	8b 45 08             	mov    0x8(%ebp),%eax
  801598:	8a 00                	mov    (%eax),%al
  80159a:	84 c0                	test   %al,%al
  80159c:	74 0e                	je     8015ac <strncmp+0x2b>
  80159e:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a1:	8a 10                	mov    (%eax),%dl
  8015a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015a6:	8a 00                	mov    (%eax),%al
  8015a8:	38 c2                	cmp    %al,%dl
  8015aa:	74 da                	je     801586 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8015ac:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015b0:	75 07                	jne    8015b9 <strncmp+0x38>
		return 0;
  8015b2:	b8 00 00 00 00       	mov    $0x0,%eax
  8015b7:	eb 14                	jmp    8015cd <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8015b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015bc:	8a 00                	mov    (%eax),%al
  8015be:	0f b6 d0             	movzbl %al,%edx
  8015c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015c4:	8a 00                	mov    (%eax),%al
  8015c6:	0f b6 c0             	movzbl %al,%eax
  8015c9:	29 c2                	sub    %eax,%edx
  8015cb:	89 d0                	mov    %edx,%eax
}
  8015cd:	5d                   	pop    %ebp
  8015ce:	c3                   	ret    

008015cf <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8015cf:	55                   	push   %ebp
  8015d0:	89 e5                	mov    %esp,%ebp
  8015d2:	83 ec 04             	sub    $0x4,%esp
  8015d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015d8:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015db:	eb 12                	jmp    8015ef <strchr+0x20>
		if (*s == c)
  8015dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e0:	8a 00                	mov    (%eax),%al
  8015e2:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8015e5:	75 05                	jne    8015ec <strchr+0x1d>
			return (char *) s;
  8015e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ea:	eb 11                	jmp    8015fd <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8015ec:	ff 45 08             	incl   0x8(%ebp)
  8015ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f2:	8a 00                	mov    (%eax),%al
  8015f4:	84 c0                	test   %al,%al
  8015f6:	75 e5                	jne    8015dd <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8015f8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015fd:	c9                   	leave  
  8015fe:	c3                   	ret    

008015ff <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8015ff:	55                   	push   %ebp
  801600:	89 e5                	mov    %esp,%ebp
  801602:	83 ec 04             	sub    $0x4,%esp
  801605:	8b 45 0c             	mov    0xc(%ebp),%eax
  801608:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80160b:	eb 0d                	jmp    80161a <strfind+0x1b>
		if (*s == c)
  80160d:	8b 45 08             	mov    0x8(%ebp),%eax
  801610:	8a 00                	mov    (%eax),%al
  801612:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801615:	74 0e                	je     801625 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801617:	ff 45 08             	incl   0x8(%ebp)
  80161a:	8b 45 08             	mov    0x8(%ebp),%eax
  80161d:	8a 00                	mov    (%eax),%al
  80161f:	84 c0                	test   %al,%al
  801621:	75 ea                	jne    80160d <strfind+0xe>
  801623:	eb 01                	jmp    801626 <strfind+0x27>
		if (*s == c)
			break;
  801625:	90                   	nop
	return (char *) s;
  801626:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801629:	c9                   	leave  
  80162a:	c3                   	ret    

0080162b <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80162b:	55                   	push   %ebp
  80162c:	89 e5                	mov    %esp,%ebp
  80162e:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801631:	8b 45 08             	mov    0x8(%ebp),%eax
  801634:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801637:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80163b:	76 63                	jbe    8016a0 <memset+0x75>
		uint64 data_block = c;
  80163d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801640:	99                   	cltd   
  801641:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801644:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801647:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80164a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80164d:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801651:	c1 e0 08             	shl    $0x8,%eax
  801654:	09 45 f0             	or     %eax,-0x10(%ebp)
  801657:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80165a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80165d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801660:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801664:	c1 e0 10             	shl    $0x10,%eax
  801667:	09 45 f0             	or     %eax,-0x10(%ebp)
  80166a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80166d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801670:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801673:	89 c2                	mov    %eax,%edx
  801675:	b8 00 00 00 00       	mov    $0x0,%eax
  80167a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80167d:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801680:	eb 18                	jmp    80169a <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801682:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801685:	8d 41 08             	lea    0x8(%ecx),%eax
  801688:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80168b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80168e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801691:	89 01                	mov    %eax,(%ecx)
  801693:	89 51 04             	mov    %edx,0x4(%ecx)
  801696:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80169a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80169e:	77 e2                	ja     801682 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8016a0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016a4:	74 23                	je     8016c9 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8016a6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016a9:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8016ac:	eb 0e                	jmp    8016bc <memset+0x91>
			*p8++ = (uint8)c;
  8016ae:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016b1:	8d 50 01             	lea    0x1(%eax),%edx
  8016b4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016b7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016ba:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8016bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8016bf:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016c2:	89 55 10             	mov    %edx,0x10(%ebp)
  8016c5:	85 c0                	test   %eax,%eax
  8016c7:	75 e5                	jne    8016ae <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8016c9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016cc:	c9                   	leave  
  8016cd:	c3                   	ret    

008016ce <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8016ce:	55                   	push   %ebp
  8016cf:	89 e5                	mov    %esp,%ebp
  8016d1:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8016d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8016da:	8b 45 08             	mov    0x8(%ebp),%eax
  8016dd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8016e0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016e4:	76 24                	jbe    80170a <memcpy+0x3c>
		while(n >= 8){
  8016e6:	eb 1c                	jmp    801704 <memcpy+0x36>
			*d64 = *s64;
  8016e8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016eb:	8b 50 04             	mov    0x4(%eax),%edx
  8016ee:	8b 00                	mov    (%eax),%eax
  8016f0:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8016f3:	89 01                	mov    %eax,(%ecx)
  8016f5:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8016f8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8016fc:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801700:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801704:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801708:	77 de                	ja     8016e8 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80170a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80170e:	74 31                	je     801741 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801710:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801713:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801716:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801719:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80171c:	eb 16                	jmp    801734 <memcpy+0x66>
			*d8++ = *s8++;
  80171e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801721:	8d 50 01             	lea    0x1(%eax),%edx
  801724:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801727:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80172a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80172d:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801730:	8a 12                	mov    (%edx),%dl
  801732:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801734:	8b 45 10             	mov    0x10(%ebp),%eax
  801737:	8d 50 ff             	lea    -0x1(%eax),%edx
  80173a:	89 55 10             	mov    %edx,0x10(%ebp)
  80173d:	85 c0                	test   %eax,%eax
  80173f:	75 dd                	jne    80171e <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801741:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801744:	c9                   	leave  
  801745:	c3                   	ret    

00801746 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801746:	55                   	push   %ebp
  801747:	89 e5                	mov    %esp,%ebp
  801749:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80174c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80174f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801752:	8b 45 08             	mov    0x8(%ebp),%eax
  801755:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801758:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80175b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80175e:	73 50                	jae    8017b0 <memmove+0x6a>
  801760:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801763:	8b 45 10             	mov    0x10(%ebp),%eax
  801766:	01 d0                	add    %edx,%eax
  801768:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80176b:	76 43                	jbe    8017b0 <memmove+0x6a>
		s += n;
  80176d:	8b 45 10             	mov    0x10(%ebp),%eax
  801770:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801773:	8b 45 10             	mov    0x10(%ebp),%eax
  801776:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801779:	eb 10                	jmp    80178b <memmove+0x45>
			*--d = *--s;
  80177b:	ff 4d f8             	decl   -0x8(%ebp)
  80177e:	ff 4d fc             	decl   -0x4(%ebp)
  801781:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801784:	8a 10                	mov    (%eax),%dl
  801786:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801789:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80178b:	8b 45 10             	mov    0x10(%ebp),%eax
  80178e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801791:	89 55 10             	mov    %edx,0x10(%ebp)
  801794:	85 c0                	test   %eax,%eax
  801796:	75 e3                	jne    80177b <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801798:	eb 23                	jmp    8017bd <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80179a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80179d:	8d 50 01             	lea    0x1(%eax),%edx
  8017a0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8017a3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8017a6:	8d 4a 01             	lea    0x1(%edx),%ecx
  8017a9:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8017ac:	8a 12                	mov    (%edx),%dl
  8017ae:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8017b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8017b3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017b6:	89 55 10             	mov    %edx,0x10(%ebp)
  8017b9:	85 c0                	test   %eax,%eax
  8017bb:	75 dd                	jne    80179a <memmove+0x54>
			*d++ = *s++;

	return dst;
  8017bd:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017c0:	c9                   	leave  
  8017c1:	c3                   	ret    

008017c2 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8017c2:	55                   	push   %ebp
  8017c3:	89 e5                	mov    %esp,%ebp
  8017c5:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8017c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8017ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017d1:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8017d4:	eb 2a                	jmp    801800 <memcmp+0x3e>
		if (*s1 != *s2)
  8017d6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017d9:	8a 10                	mov    (%eax),%dl
  8017db:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017de:	8a 00                	mov    (%eax),%al
  8017e0:	38 c2                	cmp    %al,%dl
  8017e2:	74 16                	je     8017fa <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8017e4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017e7:	8a 00                	mov    (%eax),%al
  8017e9:	0f b6 d0             	movzbl %al,%edx
  8017ec:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017ef:	8a 00                	mov    (%eax),%al
  8017f1:	0f b6 c0             	movzbl %al,%eax
  8017f4:	29 c2                	sub    %eax,%edx
  8017f6:	89 d0                	mov    %edx,%eax
  8017f8:	eb 18                	jmp    801812 <memcmp+0x50>
		s1++, s2++;
  8017fa:	ff 45 fc             	incl   -0x4(%ebp)
  8017fd:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801800:	8b 45 10             	mov    0x10(%ebp),%eax
  801803:	8d 50 ff             	lea    -0x1(%eax),%edx
  801806:	89 55 10             	mov    %edx,0x10(%ebp)
  801809:	85 c0                	test   %eax,%eax
  80180b:	75 c9                	jne    8017d6 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80180d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801812:	c9                   	leave  
  801813:	c3                   	ret    

00801814 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801814:	55                   	push   %ebp
  801815:	89 e5                	mov    %esp,%ebp
  801817:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80181a:	8b 55 08             	mov    0x8(%ebp),%edx
  80181d:	8b 45 10             	mov    0x10(%ebp),%eax
  801820:	01 d0                	add    %edx,%eax
  801822:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801825:	eb 15                	jmp    80183c <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801827:	8b 45 08             	mov    0x8(%ebp),%eax
  80182a:	8a 00                	mov    (%eax),%al
  80182c:	0f b6 d0             	movzbl %al,%edx
  80182f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801832:	0f b6 c0             	movzbl %al,%eax
  801835:	39 c2                	cmp    %eax,%edx
  801837:	74 0d                	je     801846 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801839:	ff 45 08             	incl   0x8(%ebp)
  80183c:	8b 45 08             	mov    0x8(%ebp),%eax
  80183f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801842:	72 e3                	jb     801827 <memfind+0x13>
  801844:	eb 01                	jmp    801847 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801846:	90                   	nop
	return (void *) s;
  801847:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80184a:	c9                   	leave  
  80184b:	c3                   	ret    

0080184c <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80184c:	55                   	push   %ebp
  80184d:	89 e5                	mov    %esp,%ebp
  80184f:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801852:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801859:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801860:	eb 03                	jmp    801865 <strtol+0x19>
		s++;
  801862:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801865:	8b 45 08             	mov    0x8(%ebp),%eax
  801868:	8a 00                	mov    (%eax),%al
  80186a:	3c 20                	cmp    $0x20,%al
  80186c:	74 f4                	je     801862 <strtol+0x16>
  80186e:	8b 45 08             	mov    0x8(%ebp),%eax
  801871:	8a 00                	mov    (%eax),%al
  801873:	3c 09                	cmp    $0x9,%al
  801875:	74 eb                	je     801862 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801877:	8b 45 08             	mov    0x8(%ebp),%eax
  80187a:	8a 00                	mov    (%eax),%al
  80187c:	3c 2b                	cmp    $0x2b,%al
  80187e:	75 05                	jne    801885 <strtol+0x39>
		s++;
  801880:	ff 45 08             	incl   0x8(%ebp)
  801883:	eb 13                	jmp    801898 <strtol+0x4c>
	else if (*s == '-')
  801885:	8b 45 08             	mov    0x8(%ebp),%eax
  801888:	8a 00                	mov    (%eax),%al
  80188a:	3c 2d                	cmp    $0x2d,%al
  80188c:	75 0a                	jne    801898 <strtol+0x4c>
		s++, neg = 1;
  80188e:	ff 45 08             	incl   0x8(%ebp)
  801891:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801898:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80189c:	74 06                	je     8018a4 <strtol+0x58>
  80189e:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8018a2:	75 20                	jne    8018c4 <strtol+0x78>
  8018a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a7:	8a 00                	mov    (%eax),%al
  8018a9:	3c 30                	cmp    $0x30,%al
  8018ab:	75 17                	jne    8018c4 <strtol+0x78>
  8018ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b0:	40                   	inc    %eax
  8018b1:	8a 00                	mov    (%eax),%al
  8018b3:	3c 78                	cmp    $0x78,%al
  8018b5:	75 0d                	jne    8018c4 <strtol+0x78>
		s += 2, base = 16;
  8018b7:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8018bb:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8018c2:	eb 28                	jmp    8018ec <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8018c4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018c8:	75 15                	jne    8018df <strtol+0x93>
  8018ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8018cd:	8a 00                	mov    (%eax),%al
  8018cf:	3c 30                	cmp    $0x30,%al
  8018d1:	75 0c                	jne    8018df <strtol+0x93>
		s++, base = 8;
  8018d3:	ff 45 08             	incl   0x8(%ebp)
  8018d6:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8018dd:	eb 0d                	jmp    8018ec <strtol+0xa0>
	else if (base == 0)
  8018df:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018e3:	75 07                	jne    8018ec <strtol+0xa0>
		base = 10;
  8018e5:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8018ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ef:	8a 00                	mov    (%eax),%al
  8018f1:	3c 2f                	cmp    $0x2f,%al
  8018f3:	7e 19                	jle    80190e <strtol+0xc2>
  8018f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f8:	8a 00                	mov    (%eax),%al
  8018fa:	3c 39                	cmp    $0x39,%al
  8018fc:	7f 10                	jg     80190e <strtol+0xc2>
			dig = *s - '0';
  8018fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801901:	8a 00                	mov    (%eax),%al
  801903:	0f be c0             	movsbl %al,%eax
  801906:	83 e8 30             	sub    $0x30,%eax
  801909:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80190c:	eb 42                	jmp    801950 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80190e:	8b 45 08             	mov    0x8(%ebp),%eax
  801911:	8a 00                	mov    (%eax),%al
  801913:	3c 60                	cmp    $0x60,%al
  801915:	7e 19                	jle    801930 <strtol+0xe4>
  801917:	8b 45 08             	mov    0x8(%ebp),%eax
  80191a:	8a 00                	mov    (%eax),%al
  80191c:	3c 7a                	cmp    $0x7a,%al
  80191e:	7f 10                	jg     801930 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801920:	8b 45 08             	mov    0x8(%ebp),%eax
  801923:	8a 00                	mov    (%eax),%al
  801925:	0f be c0             	movsbl %al,%eax
  801928:	83 e8 57             	sub    $0x57,%eax
  80192b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80192e:	eb 20                	jmp    801950 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801930:	8b 45 08             	mov    0x8(%ebp),%eax
  801933:	8a 00                	mov    (%eax),%al
  801935:	3c 40                	cmp    $0x40,%al
  801937:	7e 39                	jle    801972 <strtol+0x126>
  801939:	8b 45 08             	mov    0x8(%ebp),%eax
  80193c:	8a 00                	mov    (%eax),%al
  80193e:	3c 5a                	cmp    $0x5a,%al
  801940:	7f 30                	jg     801972 <strtol+0x126>
			dig = *s - 'A' + 10;
  801942:	8b 45 08             	mov    0x8(%ebp),%eax
  801945:	8a 00                	mov    (%eax),%al
  801947:	0f be c0             	movsbl %al,%eax
  80194a:	83 e8 37             	sub    $0x37,%eax
  80194d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801950:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801953:	3b 45 10             	cmp    0x10(%ebp),%eax
  801956:	7d 19                	jge    801971 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801958:	ff 45 08             	incl   0x8(%ebp)
  80195b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80195e:	0f af 45 10          	imul   0x10(%ebp),%eax
  801962:	89 c2                	mov    %eax,%edx
  801964:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801967:	01 d0                	add    %edx,%eax
  801969:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80196c:	e9 7b ff ff ff       	jmp    8018ec <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801971:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801972:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801976:	74 08                	je     801980 <strtol+0x134>
		*endptr = (char *) s;
  801978:	8b 45 0c             	mov    0xc(%ebp),%eax
  80197b:	8b 55 08             	mov    0x8(%ebp),%edx
  80197e:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801980:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801984:	74 07                	je     80198d <strtol+0x141>
  801986:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801989:	f7 d8                	neg    %eax
  80198b:	eb 03                	jmp    801990 <strtol+0x144>
  80198d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801990:	c9                   	leave  
  801991:	c3                   	ret    

00801992 <ltostr>:

void
ltostr(long value, char *str)
{
  801992:	55                   	push   %ebp
  801993:	89 e5                	mov    %esp,%ebp
  801995:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801998:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80199f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8019a6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8019aa:	79 13                	jns    8019bf <ltostr+0x2d>
	{
		neg = 1;
  8019ac:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8019b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b6:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8019b9:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8019bc:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8019bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c2:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8019c7:	99                   	cltd   
  8019c8:	f7 f9                	idiv   %ecx
  8019ca:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8019cd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019d0:	8d 50 01             	lea    0x1(%eax),%edx
  8019d3:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019d6:	89 c2                	mov    %eax,%edx
  8019d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019db:	01 d0                	add    %edx,%eax
  8019dd:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8019e0:	83 c2 30             	add    $0x30,%edx
  8019e3:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8019e5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8019e8:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8019ed:	f7 e9                	imul   %ecx
  8019ef:	c1 fa 02             	sar    $0x2,%edx
  8019f2:	89 c8                	mov    %ecx,%eax
  8019f4:	c1 f8 1f             	sar    $0x1f,%eax
  8019f7:	29 c2                	sub    %eax,%edx
  8019f9:	89 d0                	mov    %edx,%eax
  8019fb:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8019fe:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801a02:	75 bb                	jne    8019bf <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801a04:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801a0b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a0e:	48                   	dec    %eax
  801a0f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801a12:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801a16:	74 3d                	je     801a55 <ltostr+0xc3>
		start = 1 ;
  801a18:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801a1f:	eb 34                	jmp    801a55 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801a21:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a24:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a27:	01 d0                	add    %edx,%eax
  801a29:	8a 00                	mov    (%eax),%al
  801a2b:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801a2e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a31:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a34:	01 c2                	add    %eax,%edx
  801a36:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801a39:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a3c:	01 c8                	add    %ecx,%eax
  801a3e:	8a 00                	mov    (%eax),%al
  801a40:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801a42:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801a45:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a48:	01 c2                	add    %eax,%edx
  801a4a:	8a 45 eb             	mov    -0x15(%ebp),%al
  801a4d:	88 02                	mov    %al,(%edx)
		start++ ;
  801a4f:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801a52:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801a55:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a58:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a5b:	7c c4                	jl     801a21 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801a5d:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801a60:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a63:	01 d0                	add    %edx,%eax
  801a65:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801a68:	90                   	nop
  801a69:	c9                   	leave  
  801a6a:	c3                   	ret    

00801a6b <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801a6b:	55                   	push   %ebp
  801a6c:	89 e5                	mov    %esp,%ebp
  801a6e:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801a71:	ff 75 08             	pushl  0x8(%ebp)
  801a74:	e8 c4 f9 ff ff       	call   80143d <strlen>
  801a79:	83 c4 04             	add    $0x4,%esp
  801a7c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801a7f:	ff 75 0c             	pushl  0xc(%ebp)
  801a82:	e8 b6 f9 ff ff       	call   80143d <strlen>
  801a87:	83 c4 04             	add    $0x4,%esp
  801a8a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801a8d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801a94:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801a9b:	eb 17                	jmp    801ab4 <strcconcat+0x49>
		final[s] = str1[s] ;
  801a9d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801aa0:	8b 45 10             	mov    0x10(%ebp),%eax
  801aa3:	01 c2                	add    %eax,%edx
  801aa5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801aa8:	8b 45 08             	mov    0x8(%ebp),%eax
  801aab:	01 c8                	add    %ecx,%eax
  801aad:	8a 00                	mov    (%eax),%al
  801aaf:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801ab1:	ff 45 fc             	incl   -0x4(%ebp)
  801ab4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ab7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801aba:	7c e1                	jl     801a9d <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801abc:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801ac3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801aca:	eb 1f                	jmp    801aeb <strcconcat+0x80>
		final[s++] = str2[i] ;
  801acc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801acf:	8d 50 01             	lea    0x1(%eax),%edx
  801ad2:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801ad5:	89 c2                	mov    %eax,%edx
  801ad7:	8b 45 10             	mov    0x10(%ebp),%eax
  801ada:	01 c2                	add    %eax,%edx
  801adc:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801adf:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ae2:	01 c8                	add    %ecx,%eax
  801ae4:	8a 00                	mov    (%eax),%al
  801ae6:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801ae8:	ff 45 f8             	incl   -0x8(%ebp)
  801aeb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801aee:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801af1:	7c d9                	jl     801acc <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801af3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801af6:	8b 45 10             	mov    0x10(%ebp),%eax
  801af9:	01 d0                	add    %edx,%eax
  801afb:	c6 00 00             	movb   $0x0,(%eax)
}
  801afe:	90                   	nop
  801aff:	c9                   	leave  
  801b00:	c3                   	ret    

00801b01 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801b01:	55                   	push   %ebp
  801b02:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801b04:	8b 45 14             	mov    0x14(%ebp),%eax
  801b07:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801b0d:	8b 45 14             	mov    0x14(%ebp),%eax
  801b10:	8b 00                	mov    (%eax),%eax
  801b12:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b19:	8b 45 10             	mov    0x10(%ebp),%eax
  801b1c:	01 d0                	add    %edx,%eax
  801b1e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b24:	eb 0c                	jmp    801b32 <strsplit+0x31>
			*string++ = 0;
  801b26:	8b 45 08             	mov    0x8(%ebp),%eax
  801b29:	8d 50 01             	lea    0x1(%eax),%edx
  801b2c:	89 55 08             	mov    %edx,0x8(%ebp)
  801b2f:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b32:	8b 45 08             	mov    0x8(%ebp),%eax
  801b35:	8a 00                	mov    (%eax),%al
  801b37:	84 c0                	test   %al,%al
  801b39:	74 18                	je     801b53 <strsplit+0x52>
  801b3b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3e:	8a 00                	mov    (%eax),%al
  801b40:	0f be c0             	movsbl %al,%eax
  801b43:	50                   	push   %eax
  801b44:	ff 75 0c             	pushl  0xc(%ebp)
  801b47:	e8 83 fa ff ff       	call   8015cf <strchr>
  801b4c:	83 c4 08             	add    $0x8,%esp
  801b4f:	85 c0                	test   %eax,%eax
  801b51:	75 d3                	jne    801b26 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801b53:	8b 45 08             	mov    0x8(%ebp),%eax
  801b56:	8a 00                	mov    (%eax),%al
  801b58:	84 c0                	test   %al,%al
  801b5a:	74 5a                	je     801bb6 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801b5c:	8b 45 14             	mov    0x14(%ebp),%eax
  801b5f:	8b 00                	mov    (%eax),%eax
  801b61:	83 f8 0f             	cmp    $0xf,%eax
  801b64:	75 07                	jne    801b6d <strsplit+0x6c>
		{
			return 0;
  801b66:	b8 00 00 00 00       	mov    $0x0,%eax
  801b6b:	eb 66                	jmp    801bd3 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801b6d:	8b 45 14             	mov    0x14(%ebp),%eax
  801b70:	8b 00                	mov    (%eax),%eax
  801b72:	8d 48 01             	lea    0x1(%eax),%ecx
  801b75:	8b 55 14             	mov    0x14(%ebp),%edx
  801b78:	89 0a                	mov    %ecx,(%edx)
  801b7a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b81:	8b 45 10             	mov    0x10(%ebp),%eax
  801b84:	01 c2                	add    %eax,%edx
  801b86:	8b 45 08             	mov    0x8(%ebp),%eax
  801b89:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b8b:	eb 03                	jmp    801b90 <strsplit+0x8f>
			string++;
  801b8d:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b90:	8b 45 08             	mov    0x8(%ebp),%eax
  801b93:	8a 00                	mov    (%eax),%al
  801b95:	84 c0                	test   %al,%al
  801b97:	74 8b                	je     801b24 <strsplit+0x23>
  801b99:	8b 45 08             	mov    0x8(%ebp),%eax
  801b9c:	8a 00                	mov    (%eax),%al
  801b9e:	0f be c0             	movsbl %al,%eax
  801ba1:	50                   	push   %eax
  801ba2:	ff 75 0c             	pushl  0xc(%ebp)
  801ba5:	e8 25 fa ff ff       	call   8015cf <strchr>
  801baa:	83 c4 08             	add    $0x8,%esp
  801bad:	85 c0                	test   %eax,%eax
  801baf:	74 dc                	je     801b8d <strsplit+0x8c>
			string++;
	}
  801bb1:	e9 6e ff ff ff       	jmp    801b24 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801bb6:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801bb7:	8b 45 14             	mov    0x14(%ebp),%eax
  801bba:	8b 00                	mov    (%eax),%eax
  801bbc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bc3:	8b 45 10             	mov    0x10(%ebp),%eax
  801bc6:	01 d0                	add    %edx,%eax
  801bc8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801bce:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801bd3:	c9                   	leave  
  801bd4:	c3                   	ret    

00801bd5 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801bd5:	55                   	push   %ebp
  801bd6:	89 e5                	mov    %esp,%ebp
  801bd8:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801bdb:	8b 45 08             	mov    0x8(%ebp),%eax
  801bde:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801be1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801be8:	eb 4a                	jmp    801c34 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801bea:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bed:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf0:	01 c2                	add    %eax,%edx
  801bf2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801bf5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf8:	01 c8                	add    %ecx,%eax
  801bfa:	8a 00                	mov    (%eax),%al
  801bfc:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801bfe:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c01:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c04:	01 d0                	add    %edx,%eax
  801c06:	8a 00                	mov    (%eax),%al
  801c08:	3c 40                	cmp    $0x40,%al
  801c0a:	7e 25                	jle    801c31 <str2lower+0x5c>
  801c0c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c12:	01 d0                	add    %edx,%eax
  801c14:	8a 00                	mov    (%eax),%al
  801c16:	3c 5a                	cmp    $0x5a,%al
  801c18:	7f 17                	jg     801c31 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801c1a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c1d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c20:	01 d0                	add    %edx,%eax
  801c22:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c25:	8b 55 08             	mov    0x8(%ebp),%edx
  801c28:	01 ca                	add    %ecx,%edx
  801c2a:	8a 12                	mov    (%edx),%dl
  801c2c:	83 c2 20             	add    $0x20,%edx
  801c2f:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801c31:	ff 45 fc             	incl   -0x4(%ebp)
  801c34:	ff 75 0c             	pushl  0xc(%ebp)
  801c37:	e8 01 f8 ff ff       	call   80143d <strlen>
  801c3c:	83 c4 04             	add    $0x4,%esp
  801c3f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801c42:	7f a6                	jg     801bea <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801c44:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c47:	c9                   	leave  
  801c48:	c3                   	ret    

00801c49 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801c49:	55                   	push   %ebp
  801c4a:	89 e5                	mov    %esp,%ebp
  801c4c:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801c4f:	a1 08 50 80 00       	mov    0x805008,%eax
  801c54:	85 c0                	test   %eax,%eax
  801c56:	74 2d                	je     801c85 <uheap_init+0x3c>
	{
		buddy_init();
  801c58:	e8 bc 11 00 00       	call   802e19 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801c5d:	e8 66 10 00 00       	call   802cc8 <sys_get_uheap_strategy>
  801c62:	a3 48 50 90 00       	mov    %eax,0x905048
		uheapPageAllocStart = USER_HEAP_START;
  801c67:	c7 05 20 51 90 00 00 	movl   $0x80000000,0x905120
  801c6e:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801c71:	c7 05 4c 50 90 00 00 	movl   $0x80000000,0x90504c
  801c78:	00 00 80 
		__firstTimeFlag = 0;
  801c7b:	c7 05 08 50 80 00 00 	movl   $0x0,0x805008
  801c82:	00 00 00 
	}
}
  801c85:	90                   	nop
  801c86:	c9                   	leave  
  801c87:	c3                   	ret    

00801c88 <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  801c88:	55                   	push   %ebp
  801c89:	89 e5                	mov    %esp,%ebp
  801c8b:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  801c8e:	83 ec 0c             	sub    $0xc,%esp
  801c91:	68 00 10 00 00       	push   $0x1000
  801c96:	e8 67 00 00 00       	call   801d02 <malloc>
  801c9b:	83 c4 10             	add    $0x10,%esp
  801c9e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  801ca1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ca5:	75 07                	jne    801cae <create_buddy_space+0x26>
  801ca7:	b8 00 00 00 00       	mov    $0x0,%eax
  801cac:	eb 1f                	jmp    801ccd <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801cae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cb1:	05 00 00 00 80       	add    $0x80000000,%eax
  801cb6:	c1 e8 0c             	shr    $0xc,%eax
  801cb9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  801cbc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cbf:	c7 04 85 40 50 88 00 	movl   $0x3,0x885040(,%eax,4)
  801cc6:	03 00 00 00 
	return va;
  801cca:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801ccd:	c9                   	leave  
  801cce:	c3                   	ret    

00801ccf <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  801ccf:	55                   	push   %ebp
  801cd0:	89 e5                	mov    %esp,%ebp
  801cd2:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801cd5:	8b 45 08             	mov    0x8(%ebp),%eax
  801cd8:	05 00 00 00 80       	add    $0x80000000,%eax
  801cdd:	c1 e8 0c             	shr    $0xc,%eax
  801ce0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  801ce3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ce6:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801ced:	01 00 00 00 
	free(va);
  801cf1:	83 ec 0c             	sub    $0xc,%esp
  801cf4:	ff 75 08             	pushl  0x8(%ebp)
  801cf7:	e8 c2 01 00 00       	call   801ebe <free>
  801cfc:	83 c4 10             	add    $0x10,%esp

}
  801cff:	90                   	nop
  801d00:	c9                   	leave  
  801d01:	c3                   	ret    

00801d02 <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  801d02:	55                   	push   %ebp
  801d03:	89 e5                	mov    %esp,%ebp
  801d05:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d08:	e8 3c ff ff ff       	call   801c49 <uheap_init>
	if (size == 0) return NULL ;
  801d0d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d11:	75 0a                	jne    801d1d <malloc+0x1b>
  801d13:	b8 00 00 00 00       	mov    $0x0,%eax
  801d18:	e9 9f 01 00 00       	jmp    801ebc <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801d1d:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801d24:	77 13                	ja     801d39 <malloc+0x37>
  801d26:	83 ec 0c             	sub    $0xc,%esp
  801d29:	ff 75 08             	pushl  0x8(%ebp)
  801d2c:	e8 a3 11 00 00       	call   802ed4 <alloc_block>
  801d31:	83 c4 10             	add    $0x10,%esp
  801d34:	e9 83 01 00 00       	jmp    801ebc <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  801d39:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  801d40:	8b 55 08             	mov    0x8(%ebp),%edx
  801d43:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d46:	01 d0                	add    %edx,%eax
  801d48:	48                   	dec    %eax
  801d49:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801d4c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d4f:	ba 00 00 00 00       	mov    $0x0,%edx
  801d54:	f7 75 e4             	divl   -0x1c(%ebp)
  801d57:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d5a:	29 d0                	sub    %edx,%eax
  801d5c:	c1 e8 0c             	shr    $0xc,%eax
  801d5f:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  801d62:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801d67:	05 00 00 00 80       	add    $0x80000000,%eax
  801d6c:	c1 e8 0c             	shr    $0xc,%eax
  801d6f:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  801d72:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  801d79:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  801d80:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  801d87:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  801d8e:	eb 64                	jmp    801df4 <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  801d90:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d93:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801d9a:	83 f8 02             	cmp    $0x2,%eax
  801d9d:	75 48                	jne    801de7 <malloc+0xe5>
			if (areaSize[i] ==needed) {
  801d9f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801da2:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801da9:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801dac:	75 08                	jne    801db6 <malloc+0xb4>
				start=i;
  801dae:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801db1:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  801db4:	eb 46                	jmp    801dfc <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  801db6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801db9:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801dc0:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801dc3:	76 22                	jbe    801de7 <malloc+0xe5>
  801dc5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dc8:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801dcf:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801dd2:	76 13                	jbe    801de7 <malloc+0xe5>
				worstIndex = i;
  801dd4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dd7:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  801dda:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ddd:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801de4:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  801de7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dea:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801df1:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  801df4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801df7:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  801dfa:	72 94                	jb     801d90 <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  801dfc:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801e00:	75 36                	jne    801e38 <malloc+0x136>
  801e02:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801e06:	74 30                	je     801e38 <malloc+0x136>
		start = worstIndex;
  801e08:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e0b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  801e0e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e11:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e14:	01 c2                	add    %eax,%edx
  801e16:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e19:	2b 45 dc             	sub    -0x24(%ebp),%eax
  801e1c:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  801e23:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e26:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e29:	01 d0                	add    %edx,%eax
  801e2b:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801e32:	02 00 00 00 
  801e36:	eb 43                	jmp    801e7b <malloc+0x179>

	else if (start ==NO_AREA){
  801e38:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801e3c:	75 3d                	jne    801e7b <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  801e3e:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801e43:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801e48:	29 c2                	sub    %eax,%edx
  801e4a:	89 d0                	mov    %edx,%eax
  801e4c:	c1 e8 0c             	shr    $0xc,%eax
  801e4f:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  801e52:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e55:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801e58:	76 07                	jbe    801e61 <malloc+0x15f>
  801e5a:	b8 00 00 00 00       	mov    $0x0,%eax
  801e5f:	eb 5b                	jmp    801ebc <malloc+0x1ba>

		start=usedPages;
  801e61:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e64:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  801e67:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e6a:	c1 e0 0c             	shl    $0xc,%eax
  801e6d:	89 c2                	mov    %eax,%edx
  801e6f:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801e74:	01 d0                	add    %edx,%eax
  801e76:	a3 4c 50 90 00       	mov    %eax,0x90504c

	areaSize[start]= needed;
  801e7b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e7e:	8b 55 dc             	mov    -0x24(%ebp),%edx
  801e81:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[start]= AREA_USED;
  801e88:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e8b:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801e92:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  801e96:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e99:	05 00 00 08 00       	add    $0x80000,%eax
  801e9e:	c1 e0 0c             	shl    $0xc,%eax
  801ea1:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  801ea4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ea7:	c1 e0 0c             	shl    $0xc,%eax
  801eaa:	83 ec 08             	sub    $0x8,%esp
  801ead:	50                   	push   %eax
  801eae:	ff 75 d0             	pushl  -0x30(%ebp)
  801eb1:	e8 47 0f 00 00       	call   802dfd <sys_allocate_user_mem>
  801eb6:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  801eb9:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  801ebc:	c9                   	leave  
  801ebd:	c3                   	ret    

00801ebe <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  801ebe:	55                   	push   %ebp
  801ebf:	89 e5                	mov    %esp,%ebp
  801ec1:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801ec4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801ec8:	0f 84 ea 01 00 00    	je     8020b8 <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  801ece:	8b 45 08             	mov    0x8(%ebp),%eax
  801ed1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  801ed4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801ed7:	85 c0                	test   %eax,%eax
  801ed9:	79 0a                	jns    801ee5 <free+0x27>
  801edb:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801ee0:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801ee3:	72 17                	jb     801efc <free+0x3e>
  801ee5:	83 ec 04             	sub    $0x4,%esp
  801ee8:	68 fb 41 80 00       	push   $0x8041fb
  801eed:	68 86 00 00 00       	push   $0x86
  801ef2:	68 12 42 80 00       	push   $0x804212
  801ef7:	e8 92 e9 ff ff       	call   80088e <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  801efc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801eff:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801f02:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f05:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801f0a:	05 00 00 00 80       	add    $0x80000000,%eax
  801f0f:	c1 e8 0c             	shr    $0xc,%eax
  801f12:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  801f15:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f18:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801f1f:	83 f8 03             	cmp    $0x3,%eax
  801f22:	75 13                	jne    801f37 <free+0x79>
		free_block(virtual_address);
  801f24:	83 ec 0c             	sub    $0xc,%esp
  801f27:	ff 75 08             	pushl  0x8(%ebp)
  801f2a:	e8 0b 13 00 00       	call   80323a <free_block>
  801f2f:	83 c4 10             	add    $0x10,%esp
		return;}
  801f32:	e9 82 01 00 00       	jmp    8020b9 <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  801f37:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f3a:	25 ff 0f 00 00       	and    $0xfff,%eax
  801f3f:	85 c0                	test   %eax,%eax
  801f41:	75 0f                	jne    801f52 <free+0x94>
  801f43:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f46:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801f4d:	83 f8 01             	cmp    $0x1,%eax
  801f50:	74 17                	je     801f69 <free+0xab>
  801f52:	83 ec 04             	sub    $0x4,%esp
  801f55:	68 fb 41 80 00       	push   $0x8041fb
  801f5a:	68 8e 00 00 00       	push   $0x8e
  801f5f:	68 12 42 80 00       	push   $0x804212
  801f64:	e8 25 e9 ff ff       	call   80088e <_panic>

	uint32 n =areaSize[index];
  801f69:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f6c:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f73:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  801f76:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f79:	c1 e0 0c             	shl    $0xc,%eax
  801f7c:	83 ec 08             	sub    $0x8,%esp
  801f7f:	50                   	push   %eax
  801f80:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f83:	e8 59 0e 00 00       	call   802de1 <sys_free_user_mem>
  801f88:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  801f8b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f8e:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801f95:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  801f99:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801f9e:	05 00 00 00 80       	add    $0x80000000,%eax
  801fa3:	c1 e8 0c             	shr    $0xc,%eax
  801fa6:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  801fa9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801fac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801faf:	01 d0                	add    %edx,%eax
  801fb1:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  801fb4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fb7:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801fba:	73 45                	jae    802001 <free+0x143>
  801fbc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fbf:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801fc6:	83 f8 02             	cmp    $0x2,%eax
  801fc9:	75 36                	jne    802001 <free+0x143>
		n +=areaSize[next];
  801fcb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fce:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801fd5:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  801fd8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fdb:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801fe2:	00 00 00 00 
		areaState[next] =AREA_NONE;
  801fe6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fe9:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801ff0:	00 00 00 00 
		areaSize[index] =n;}
  801ff4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ff7:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801ffa:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)

	uint32 prev =NO_AREA;
  802001:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  802008:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  80200f:	eb 13                	jmp    802024 <free+0x166>
		prev =i;
  802011:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802014:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  802017:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80201a:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802021:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  802024:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802027:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80202a:	72 e5                	jb     802011 <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  80202c:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  802030:	74 4b                	je     80207d <free+0x1bf>
  802032:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802035:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80203c:	83 f8 02             	cmp    $0x2,%eax
  80203f:	75 3c                	jne    80207d <free+0x1bf>
		n +=areaSize[prev];
  802041:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802044:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80204b:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  80204e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802051:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802058:	00 00 00 00 
		areaState[index] =AREA_NONE;
  80205c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80205f:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802066:	00 00 00 00 
		areaSize[prev] =n;
  80206a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80206d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802070:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		index = prev;}
  802077:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80207a:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  80207d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802080:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802083:	01 d0                	add    %edx,%eax
  802085:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802088:	75 2f                	jne    8020b9 <free+0x1fb>
		areaSize[index] =0;
  80208a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80208d:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802094:	00 00 00 00 
		areaState[index] =AREA_NONE;
  802098:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80209b:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8020a2:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  8020a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020a9:	05 00 00 08 00       	add    $0x80000,%eax
  8020ae:	c1 e0 0c             	shl    $0xc,%eax
  8020b1:	a3 4c 50 90 00       	mov    %eax,0x90504c
  8020b6:	eb 01                	jmp    8020b9 <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  8020b8:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  8020b9:	c9                   	leave  
  8020ba:	c3                   	ret    

008020bb <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  8020bb:	55                   	push   %ebp
  8020bc:	89 e5                	mov    %esp,%ebp
  8020be:	83 ec 58             	sub    $0x58,%esp
  8020c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8020c4:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8020c7:	e8 7d fb ff ff       	call   801c49 <uheap_init>
	if (size == 0) return NULL ;
  8020cc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8020d0:	75 0a                	jne    8020dc <smalloc+0x21>
  8020d2:	b8 00 00 00 00       	mov    $0x0,%eax
  8020d7:	e9 e4 02 00 00       	jmp    8023c0 <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  8020dc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8020e0:	75 0a                	jne    8020ec <smalloc+0x31>
  8020e2:	b8 00 00 00 00       	mov    $0x0,%eax
  8020e7:	e9 d4 02 00 00       	jmp    8023c0 <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  8020ec:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  8020f3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020f6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020f9:	01 d0                	add    %edx,%eax
  8020fb:	48                   	dec    %eax
  8020fc:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  8020ff:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802102:	ba 00 00 00 00       	mov    $0x0,%edx
  802107:	f7 75 d8             	divl   -0x28(%ebp)
  80210a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80210d:	29 d0                	sub    %edx,%eax
  80210f:	c1 e8 0c             	shr    $0xc,%eax
  802112:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802115:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80211a:	05 00 00 00 80       	add    $0x80000000,%eax
  80211f:	c1 e8 0c             	shr    $0xc,%eax
  802122:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  802125:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  80212c:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  802133:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  80213a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  802141:	eb 64                	jmp    8021a7 <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  802143:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802146:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80214d:	83 f8 02             	cmp    $0x2,%eax
  802150:	75 48                	jne    80219a <smalloc+0xdf>
		if (areaSize[i] == need){
  802152:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802155:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80215c:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  80215f:	75 08                	jne    802169 <smalloc+0xae>
		 bgin = i;
  802161:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802164:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  802167:	eb 46                	jmp    8021af <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  802169:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80216c:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802173:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  802176:	76 22                	jbe    80219a <smalloc+0xdf>
  802178:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80217b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802182:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802185:	76 13                	jbe    80219a <smalloc+0xdf>
				gindex=i;
  802187:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80218a:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  80218d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802190:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802197:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  80219a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80219d:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8021a4:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  8021a7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021aa:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8021ad:	72 94                	jb     802143 <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  8021af:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8021b3:	75 36                	jne    8021eb <smalloc+0x130>
  8021b5:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8021b9:	74 30                	je     8021eb <smalloc+0x130>
		bgin = gindex;
  8021bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021be:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  8021c1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8021c4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8021c7:	01 c2                	add    %eax,%edx
  8021c9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021cc:	2b 45 d0             	sub    -0x30(%ebp),%eax
  8021cf:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  8021d6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8021d9:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8021dc:	01 d0                	add    %edx,%eax
  8021de:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8021e5:	02 00 00 00 
  8021e9:	eb 46                	jmp    802231 <smalloc+0x176>
	else if (bgin==NO_AREA) {
  8021eb:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8021ef:	75 40                	jne    802231 <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  8021f1:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8021f6:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8021fb:	29 c2                	sub    %eax,%edx
  8021fd:	89 d0                	mov    %edx,%eax
  8021ff:	c1 e8 0c             	shr    $0xc,%eax
  802202:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  802205:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802208:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80220b:	76 0a                	jbe    802217 <smalloc+0x15c>
  80220d:	b8 00 00 00 00       	mov    $0x0,%eax
  802212:	e9 a9 01 00 00       	jmp    8023c0 <smalloc+0x305>
	bgin = uPag;
  802217:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80221a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  80221d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802220:	c1 e0 0c             	shl    $0xc,%eax
  802223:	89 c2                	mov    %eax,%edx
  802225:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80222a:	01 d0                	add    %edx,%eax
  80222c:	a3 4c 50 90 00       	mov    %eax,0x90504c
}
	areaSize[bgin]=need;
  802231:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802234:	8b 55 d0             	mov    -0x30(%ebp),%edx
  802237:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin]=AREA_USED;
  80223e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802241:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  802248:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  80224c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80224f:	05 00 00 08 00       	add    $0x80000,%eax
  802254:	c1 e0 0c             	shl    $0xc,%eax
  802257:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  80225a:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80225d:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  802261:	52                   	push   %edx
  802262:	50                   	push   %eax
  802263:	ff 75 0c             	pushl  0xc(%ebp)
  802266:	ff 75 08             	pushl  0x8(%ebp)
  802269:	e8 2f 08 00 00       	call   802a9d <sys_create_shared_object>
  80226e:	83 c4 10             	add    $0x10,%esp
  802271:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  802274:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802278:	0f 89 3f 01 00 00    	jns    8023bd <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  80227e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802281:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802288:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  80228b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80228e:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802295:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802299:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80229e:	05 00 00 00 80       	add    $0x80000000,%eax
  8022a3:	c1 e8 0c             	shr    $0xc,%eax
  8022a6:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  8022a9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8022ac:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8022af:	01 d0                	add    %edx,%eax
  8022b1:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  8022b4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8022b7:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8022ba:	73 45                	jae    802301 <smalloc+0x246>
  8022bc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8022bf:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8022c6:	83 f8 02             	cmp    $0x2,%eax
  8022c9:	75 36                	jne    802301 <smalloc+0x246>
				n +=areaSize[next];
  8022cb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8022ce:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8022d5:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  8022d8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8022db:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8022e2:	00 00 00 00 
				areaState[next] = AREA_NONE;
  8022e6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8022e9:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8022f0:	00 00 00 00 
                areaSize[bgin] = n; }
  8022f4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022f7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8022fa:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			    uint32 pre = NO_AREA;
  802301:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  802308:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  80230f:	eb 13                	jmp    802324 <smalloc+0x269>
				pre = scann;
  802311:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802314:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  802317:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80231a:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802321:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  802324:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802327:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80232a:	72 e5                	jb     802311 <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  80232c:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  802330:	74 4b                	je     80237d <smalloc+0x2c2>
  802332:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802335:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80233c:	83 f8 02             	cmp    $0x2,%eax
  80233f:	75 3c                	jne    80237d <smalloc+0x2c2>
				n+=areaSize[pre];
  802341:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802344:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80234b:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  80234e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802351:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802358:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  80235c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80235f:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802366:	00 00 00 00 
				areaSize[pre] = n;
  80236a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80236d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802370:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
				bgin = pre;
  802377:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80237a:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  80237d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802380:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802383:	01 d0                	add    %edx,%eax
  802385:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802388:	75 2c                	jne    8023b6 <smalloc+0x2fb>
				areaSize[bgin]= 0;
  80238a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80238d:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802394:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  802398:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80239b:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8023a2:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  8023a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023a9:	05 00 00 08 00       	add    $0x80000,%eax
  8023ae:	c1 e0 0c             	shl    $0xc,%eax
  8023b1:	a3 4c 50 90 00       	mov    %eax,0x90504c
			return NULL; }
  8023b6:	b8 00 00 00 00       	mov    $0x0,%eax
  8023bb:	eb 03                	jmp    8023c0 <smalloc+0x305>
	return (void*)address;
  8023bd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  8023c0:	c9                   	leave  
  8023c1:	c3                   	ret    

008023c2 <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  8023c2:	55                   	push   %ebp
  8023c3:	89 e5                	mov    %esp,%ebp
  8023c5:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8023c8:	e8 7c f8 ff ff       	call   801c49 <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  8023cd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8023d1:	75 0a                	jne    8023dd <sget+0x1b>
  8023d3:	b8 00 00 00 00       	mov    $0x0,%eax
  8023d8:	e9 08 03 00 00       	jmp    8026e5 <sget+0x323>
	int size = 0;
  8023dd:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8023e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e7:	83 ec 04             	sub    $0x4,%esp
  8023ea:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  8023ed:	52                   	push   %edx
  8023ee:	ff 75 0c             	pushl  0xc(%ebp)
  8023f1:	50                   	push   %eax
  8023f2:	e8 d0 06 00 00       	call   802ac7 <sys_get_share_info>
  8023f7:	83 c4 10             	add    $0x10,%esp
  8023fa:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  8023fd:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  802401:	78 07                	js     80240a <sget+0x48>
  802403:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  802406:	85 c0                	test   %eax,%eax
  802408:	7f 0a                	jg     802414 <sget+0x52>
  80240a:	b8 00 00 00 00       	mov    $0x0,%eax
  80240f:	e9 d1 02 00 00       	jmp    8026e5 <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  802414:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  80241b:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  80241e:	89 c2                	mov    %eax,%edx
  802420:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802423:	01 d0                	add    %edx,%eax
  802425:	48                   	dec    %eax
  802426:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802429:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80242c:	ba 00 00 00 00       	mov    $0x0,%edx
  802431:	f7 75 d4             	divl   -0x2c(%ebp)
  802434:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802437:	29 d0                	sub    %edx,%eax
  802439:	c1 e8 0c             	shr    $0xc,%eax
  80243c:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  80243f:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802444:	05 00 00 00 80       	add    $0x80000000,%eax
  802449:	c1 e8 0c             	shr    $0xc,%eax
  80244c:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  80244f:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  802456:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  80245d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  802464:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  80246b:	eb 64                	jmp    8024d1 <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  80246d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802470:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802477:	83 f8 02             	cmp    $0x2,%eax
  80247a:	75 48                	jne    8024c4 <sget+0x102>
		if (areaSize[i]==need) {
  80247c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80247f:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802486:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802489:	75 08                	jne    802493 <sget+0xd1>
			bgin =i;
  80248b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80248e:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  802491:	eb 46                	jmp    8024d9 <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  802493:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802496:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80249d:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8024a0:	76 22                	jbe    8024c4 <sget+0x102>
  8024a2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024a5:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8024ac:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8024af:	76 13                	jbe    8024c4 <sget+0x102>
			gindex = i;
  8024b1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024b4:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  8024b7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024ba:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8024c1:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  8024c4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024c7:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8024ce:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  8024d1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024d4:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8024d7:	72 94                	jb     80246d <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  8024d9:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8024dd:	75 36                	jne    802515 <sget+0x153>
  8024df:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8024e3:	74 30                	je     802515 <sget+0x153>
	 bgin = gindex;
  8024e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024e8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  8024eb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8024ee:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024f1:	01 c2                	add    %eax,%edx
  8024f3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024f6:	2b 45 cc             	sub    -0x34(%ebp),%eax
  8024f9:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  802500:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802503:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802506:	01 d0                	add    %edx,%eax
  802508:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  80250f:	02 00 00 00 
  802513:	eb 46                	jmp    80255b <sget+0x199>
  802515:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802519:	75 40                	jne    80255b <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  80251b:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802520:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802525:	29 c2                	sub    %eax,%edx
  802527:	89 d0                	mov    %edx,%eax
  802529:	c1 e8 0c             	shr    $0xc,%eax
  80252c:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  80252f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802532:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  802535:	76 0a                	jbe    802541 <sget+0x17f>
  802537:	b8 00 00 00 00       	mov    $0x0,%eax
  80253c:	e9 a4 01 00 00       	jmp    8026e5 <sget+0x323>
		bgin = usPag;
  802541:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802544:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  802547:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80254a:	c1 e0 0c             	shl    $0xc,%eax
  80254d:	89 c2                	mov    %eax,%edx
  80254f:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802554:	01 d0                	add    %edx,%eax
  802556:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
	areaSize[bgin] = need;
  80255b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80255e:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802561:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin] = AREA_USED;
  802568:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80256b:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  802572:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  802576:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802579:	05 00 00 08 00       	add    $0x80000,%eax
  80257e:	c1 e0 0c             	shl    $0xc,%eax
  802581:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  802584:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802587:	83 ec 08             	sub    $0x8,%esp
  80258a:	50                   	push   %eax
  80258b:	ff 75 d8             	pushl  -0x28(%ebp)
  80258e:	e8 52 05 00 00       	call   802ae5 <sys_get_shared_object>
  802593:	83 c4 10             	add    $0x10,%esp
  802596:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  802599:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80259d:	0f 89 3f 01 00 00    	jns    8026e2 <sget+0x320>
		uint32 n = areaSize[bgin];
  8025a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025a6:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8025ad:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  8025b0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025b3:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8025ba:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8025be:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8025c3:	05 00 00 00 80       	add    $0x80000000,%eax
  8025c8:	c1 e8 0c             	shr    $0xc,%eax
  8025cb:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  8025ce:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8025d1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8025d4:	01 d0                	add    %edx,%eax
  8025d6:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  8025d9:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8025dc:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8025df:	73 45                	jae    802626 <sget+0x264>
  8025e1:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8025e4:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8025eb:	83 f8 02             	cmp    $0x2,%eax
  8025ee:	75 36                	jne    802626 <sget+0x264>
		n += areaSize[next];
  8025f0:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8025f3:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8025fa:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  8025fd:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802600:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802607:	00 00 00 00 
			areaState[next] = AREA_NONE;
  80260b:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80260e:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802615:	00 00 00 00 
			areaSize[bgin] = n;}
  802619:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80261c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80261f:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		uint32 pre = NO_AREA;
  802626:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  80262d:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  802634:	eb 13                	jmp    802649 <sget+0x287>
			 pre=scann;
  802636:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802639:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  80263c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80263f:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802646:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  802649:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80264c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80264f:	72 e5                	jb     802636 <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  802651:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  802655:	74 4b                	je     8026a2 <sget+0x2e0>
  802657:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80265a:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802661:	83 f8 02             	cmp    $0x2,%eax
  802664:	75 3c                	jne    8026a2 <sget+0x2e0>
			n += areaSize[pre];
  802666:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802669:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802670:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  802673:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802676:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  80267d:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  802681:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802684:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80268b:	00 00 00 00 
			areaSize[pre]=n;
  80268f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802692:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802695:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			bgin = pre;}
  80269c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80269f:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  8026a2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026a5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026a8:	01 d0                	add    %edx,%eax
  8026aa:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8026ad:	75 2c                	jne    8026db <sget+0x319>
			areaSize[bgin] = 0;
  8026af:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026b2:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8026b9:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  8026bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026c0:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8026c7:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  8026cb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026ce:	05 00 00 08 00       	add    $0x80000,%eax
  8026d3:	c1 e0 0c             	shl    $0xc,%eax
  8026d6:	a3 4c 50 90 00       	mov    %eax,0x90504c
		return NULL;
  8026db:	b8 00 00 00 00       	mov    $0x0,%eax
  8026e0:	eb 03                	jmp    8026e5 <sget+0x323>
	}
	    return (void*)address;
  8026e2:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  8026e5:	c9                   	leave  
  8026e6:	c3                   	ret    

008026e7 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8026e7:	55                   	push   %ebp
  8026e8:	89 e5                	mov    %esp,%ebp
  8026ea:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8026ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8026f0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  8026f3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026f6:	85 c0                	test   %eax,%eax
  8026f8:	79 16                	jns    802710 <sfree+0x29>
  8026fa:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8026ff:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  802702:	73 0c                	jae    802710 <sfree+0x29>
  802704:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802707:	25 ff 0f 00 00       	and    $0xfff,%eax
  80270c:	85 c0                	test   %eax,%eax
  80270e:	74 17                	je     802727 <sfree+0x40>
  802710:	83 ec 04             	sub    $0x4,%esp
  802713:	68 1e 42 80 00       	push   $0x80421e
  802718:	68 4e 01 00 00       	push   $0x14e
  80271d:	68 12 42 80 00       	push   $0x804212
  802722:	e8 67 e1 ff ff       	call   80088e <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  802727:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80272a:	05 00 00 00 80       	add    $0x80000000,%eax
  80272f:	c1 e8 0c             	shr    $0xc,%eax
  802732:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  802735:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802738:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80273f:	83 f8 01             	cmp    $0x1,%eax
  802742:	74 17                	je     80275b <sfree+0x74>
  802744:	83 ec 04             	sub    $0x4,%esp
  802747:	68 1e 42 80 00       	push   $0x80421e
  80274c:	68 50 01 00 00       	push   $0x150
  802751:	68 12 42 80 00       	push   $0x804212
  802756:	e8 33 e1 ff ff       	call   80088e <_panic>
	sys_delete_shared_object(0, virtual_address);
  80275b:	83 ec 08             	sub    $0x8,%esp
  80275e:	ff 75 08             	pushl  0x8(%ebp)
  802761:	6a 00                	push   $0x0
  802763:	e8 9a 03 00 00       	call   802b02 <sys_delete_shared_object>
  802768:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  80276b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80276e:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802775:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  802778:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80277b:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802782:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802786:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80278b:	05 00 00 00 80       	add    $0x80000000,%eax
  802790:	c1 e8 0c             	shr    $0xc,%eax
  802793:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  802796:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802799:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80279c:	01 d0                	add    %edx,%eax
  80279e:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  8027a1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8027a4:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8027a7:	73 45                	jae    8027ee <sfree+0x107>
  8027a9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8027ac:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8027b3:	83 f8 02             	cmp    $0x2,%eax
  8027b6:	75 36                	jne    8027ee <sfree+0x107>
			n += areaSize[next];
  8027b8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8027bb:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8027c2:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  8027c5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8027c8:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8027cf:	00 00 00 00 
			areaState[next] = AREA_NONE;
  8027d3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8027d6:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8027dd:	00 00 00 00 
			areaSize[start] = n;
  8027e1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027e4:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8027e7:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  8027ee:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  8027f5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  8027fc:	eb 13                	jmp    802811 <sfree+0x12a>
		prev = k;
  8027fe:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802801:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  802804:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802807:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80280e:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  802811:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802814:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802817:	72 e5                	jb     8027fe <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  802819:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  80281d:	74 4b                	je     80286a <sfree+0x183>
  80281f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802822:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802829:	83 f8 02             	cmp    $0x2,%eax
  80282c:	75 3c                	jne    80286a <sfree+0x183>
		n += areaSize[prev];
  80282e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802831:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802838:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  80283b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80283e:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802845:	00 00 00 00 
		areaState[start] = AREA_NONE;
  802849:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80284c:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802853:	00 00 00 00 
		areaSize[prev] = n;
  802857:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80285a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80285d:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		start = prev;
  802864:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802867:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  80286a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80286d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802870:	01 d0                	add    %edx,%eax
  802872:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802875:	75 2c                	jne    8028a3 <sfree+0x1bc>
		areaSize[start] = 0;
  802877:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80287a:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802881:	00 00 00 00 
		areaState[start] = AREA_NONE;
  802885:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802888:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80288f:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  802893:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802896:	05 00 00 08 00       	add    $0x80000,%eax
  80289b:	c1 e0 0c             	shl    $0xc,%eax
  80289e:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
}
  8028a3:	90                   	nop
  8028a4:	c9                   	leave  
  8028a5:	c3                   	ret    

008028a6 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8028a6:	55                   	push   %ebp
  8028a7:	89 e5                	mov    %esp,%ebp
  8028a9:	57                   	push   %edi
  8028aa:	56                   	push   %esi
  8028ab:	53                   	push   %ebx
  8028ac:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8028af:	8b 45 08             	mov    0x8(%ebp),%eax
  8028b2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028b5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8028b8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8028bb:	8b 7d 18             	mov    0x18(%ebp),%edi
  8028be:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8028c1:	cd 30                	int    $0x30
  8028c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8028c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8028c9:	83 c4 10             	add    $0x10,%esp
  8028cc:	5b                   	pop    %ebx
  8028cd:	5e                   	pop    %esi
  8028ce:	5f                   	pop    %edi
  8028cf:	5d                   	pop    %ebp
  8028d0:	c3                   	ret    

008028d1 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8028d1:	55                   	push   %ebp
  8028d2:	89 e5                	mov    %esp,%ebp
  8028d4:	83 ec 04             	sub    $0x4,%esp
  8028d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8028da:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8028dd:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8028e0:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8028e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e7:	6a 00                	push   $0x0
  8028e9:	51                   	push   %ecx
  8028ea:	52                   	push   %edx
  8028eb:	ff 75 0c             	pushl  0xc(%ebp)
  8028ee:	50                   	push   %eax
  8028ef:	6a 00                	push   $0x0
  8028f1:	e8 b0 ff ff ff       	call   8028a6 <syscall>
  8028f6:	83 c4 18             	add    $0x18,%esp
}
  8028f9:	90                   	nop
  8028fa:	c9                   	leave  
  8028fb:	c3                   	ret    

008028fc <sys_cgetc>:

int
sys_cgetc(void)
{
  8028fc:	55                   	push   %ebp
  8028fd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8028ff:	6a 00                	push   $0x0
  802901:	6a 00                	push   $0x0
  802903:	6a 00                	push   $0x0
  802905:	6a 00                	push   $0x0
  802907:	6a 00                	push   $0x0
  802909:	6a 02                	push   $0x2
  80290b:	e8 96 ff ff ff       	call   8028a6 <syscall>
  802910:	83 c4 18             	add    $0x18,%esp
}
  802913:	c9                   	leave  
  802914:	c3                   	ret    

00802915 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802915:	55                   	push   %ebp
  802916:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802918:	6a 00                	push   $0x0
  80291a:	6a 00                	push   $0x0
  80291c:	6a 00                	push   $0x0
  80291e:	6a 00                	push   $0x0
  802920:	6a 00                	push   $0x0
  802922:	6a 03                	push   $0x3
  802924:	e8 7d ff ff ff       	call   8028a6 <syscall>
  802929:	83 c4 18             	add    $0x18,%esp
}
  80292c:	90                   	nop
  80292d:	c9                   	leave  
  80292e:	c3                   	ret    

0080292f <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80292f:	55                   	push   %ebp
  802930:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802932:	6a 00                	push   $0x0
  802934:	6a 00                	push   $0x0
  802936:	6a 00                	push   $0x0
  802938:	6a 00                	push   $0x0
  80293a:	6a 00                	push   $0x0
  80293c:	6a 04                	push   $0x4
  80293e:	e8 63 ff ff ff       	call   8028a6 <syscall>
  802943:	83 c4 18             	add    $0x18,%esp
}
  802946:	90                   	nop
  802947:	c9                   	leave  
  802948:	c3                   	ret    

00802949 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802949:	55                   	push   %ebp
  80294a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80294c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80294f:	8b 45 08             	mov    0x8(%ebp),%eax
  802952:	6a 00                	push   $0x0
  802954:	6a 00                	push   $0x0
  802956:	6a 00                	push   $0x0
  802958:	52                   	push   %edx
  802959:	50                   	push   %eax
  80295a:	6a 08                	push   $0x8
  80295c:	e8 45 ff ff ff       	call   8028a6 <syscall>
  802961:	83 c4 18             	add    $0x18,%esp
}
  802964:	c9                   	leave  
  802965:	c3                   	ret    

00802966 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802966:	55                   	push   %ebp
  802967:	89 e5                	mov    %esp,%ebp
  802969:	56                   	push   %esi
  80296a:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80296b:	8b 75 18             	mov    0x18(%ebp),%esi
  80296e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802971:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802974:	8b 55 0c             	mov    0xc(%ebp),%edx
  802977:	8b 45 08             	mov    0x8(%ebp),%eax
  80297a:	56                   	push   %esi
  80297b:	53                   	push   %ebx
  80297c:	51                   	push   %ecx
  80297d:	52                   	push   %edx
  80297e:	50                   	push   %eax
  80297f:	6a 09                	push   $0x9
  802981:	e8 20 ff ff ff       	call   8028a6 <syscall>
  802986:	83 c4 18             	add    $0x18,%esp
}
  802989:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80298c:	5b                   	pop    %ebx
  80298d:	5e                   	pop    %esi
  80298e:	5d                   	pop    %ebp
  80298f:	c3                   	ret    

00802990 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802990:	55                   	push   %ebp
  802991:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802993:	6a 00                	push   $0x0
  802995:	6a 00                	push   $0x0
  802997:	6a 00                	push   $0x0
  802999:	6a 00                	push   $0x0
  80299b:	ff 75 08             	pushl  0x8(%ebp)
  80299e:	6a 0a                	push   $0xa
  8029a0:	e8 01 ff ff ff       	call   8028a6 <syscall>
  8029a5:	83 c4 18             	add    $0x18,%esp
}
  8029a8:	c9                   	leave  
  8029a9:	c3                   	ret    

008029aa <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8029aa:	55                   	push   %ebp
  8029ab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8029ad:	6a 00                	push   $0x0
  8029af:	6a 00                	push   $0x0
  8029b1:	6a 00                	push   $0x0
  8029b3:	ff 75 0c             	pushl  0xc(%ebp)
  8029b6:	ff 75 08             	pushl  0x8(%ebp)
  8029b9:	6a 0b                	push   $0xb
  8029bb:	e8 e6 fe ff ff       	call   8028a6 <syscall>
  8029c0:	83 c4 18             	add    $0x18,%esp
}
  8029c3:	c9                   	leave  
  8029c4:	c3                   	ret    

008029c5 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8029c5:	55                   	push   %ebp
  8029c6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8029c8:	6a 00                	push   $0x0
  8029ca:	6a 00                	push   $0x0
  8029cc:	6a 00                	push   $0x0
  8029ce:	6a 00                	push   $0x0
  8029d0:	6a 00                	push   $0x0
  8029d2:	6a 0c                	push   $0xc
  8029d4:	e8 cd fe ff ff       	call   8028a6 <syscall>
  8029d9:	83 c4 18             	add    $0x18,%esp
}
  8029dc:	c9                   	leave  
  8029dd:	c3                   	ret    

008029de <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8029de:	55                   	push   %ebp
  8029df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8029e1:	6a 00                	push   $0x0
  8029e3:	6a 00                	push   $0x0
  8029e5:	6a 00                	push   $0x0
  8029e7:	6a 00                	push   $0x0
  8029e9:	6a 00                	push   $0x0
  8029eb:	6a 0d                	push   $0xd
  8029ed:	e8 b4 fe ff ff       	call   8028a6 <syscall>
  8029f2:	83 c4 18             	add    $0x18,%esp
}
  8029f5:	c9                   	leave  
  8029f6:	c3                   	ret    

008029f7 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8029f7:	55                   	push   %ebp
  8029f8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8029fa:	6a 00                	push   $0x0
  8029fc:	6a 00                	push   $0x0
  8029fe:	6a 00                	push   $0x0
  802a00:	6a 00                	push   $0x0
  802a02:	6a 00                	push   $0x0
  802a04:	6a 0e                	push   $0xe
  802a06:	e8 9b fe ff ff       	call   8028a6 <syscall>
  802a0b:	83 c4 18             	add    $0x18,%esp
}
  802a0e:	c9                   	leave  
  802a0f:	c3                   	ret    

00802a10 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802a10:	55                   	push   %ebp
  802a11:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802a13:	6a 00                	push   $0x0
  802a15:	6a 00                	push   $0x0
  802a17:	6a 00                	push   $0x0
  802a19:	6a 00                	push   $0x0
  802a1b:	6a 00                	push   $0x0
  802a1d:	6a 0f                	push   $0xf
  802a1f:	e8 82 fe ff ff       	call   8028a6 <syscall>
  802a24:	83 c4 18             	add    $0x18,%esp
}
  802a27:	c9                   	leave  
  802a28:	c3                   	ret    

00802a29 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802a29:	55                   	push   %ebp
  802a2a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802a2c:	6a 00                	push   $0x0
  802a2e:	6a 00                	push   $0x0
  802a30:	6a 00                	push   $0x0
  802a32:	6a 00                	push   $0x0
  802a34:	ff 75 08             	pushl  0x8(%ebp)
  802a37:	6a 10                	push   $0x10
  802a39:	e8 68 fe ff ff       	call   8028a6 <syscall>
  802a3e:	83 c4 18             	add    $0x18,%esp
}
  802a41:	c9                   	leave  
  802a42:	c3                   	ret    

00802a43 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802a43:	55                   	push   %ebp
  802a44:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802a46:	6a 00                	push   $0x0
  802a48:	6a 00                	push   $0x0
  802a4a:	6a 00                	push   $0x0
  802a4c:	6a 00                	push   $0x0
  802a4e:	6a 00                	push   $0x0
  802a50:	6a 11                	push   $0x11
  802a52:	e8 4f fe ff ff       	call   8028a6 <syscall>
  802a57:	83 c4 18             	add    $0x18,%esp
}
  802a5a:	90                   	nop
  802a5b:	c9                   	leave  
  802a5c:	c3                   	ret    

00802a5d <sys_cputc>:

void
sys_cputc(const char c)
{
  802a5d:	55                   	push   %ebp
  802a5e:	89 e5                	mov    %esp,%ebp
  802a60:	83 ec 04             	sub    $0x4,%esp
  802a63:	8b 45 08             	mov    0x8(%ebp),%eax
  802a66:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802a69:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802a6d:	6a 00                	push   $0x0
  802a6f:	6a 00                	push   $0x0
  802a71:	6a 00                	push   $0x0
  802a73:	6a 00                	push   $0x0
  802a75:	50                   	push   %eax
  802a76:	6a 01                	push   $0x1
  802a78:	e8 29 fe ff ff       	call   8028a6 <syscall>
  802a7d:	83 c4 18             	add    $0x18,%esp
}
  802a80:	90                   	nop
  802a81:	c9                   	leave  
  802a82:	c3                   	ret    

00802a83 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802a83:	55                   	push   %ebp
  802a84:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802a86:	6a 00                	push   $0x0
  802a88:	6a 00                	push   $0x0
  802a8a:	6a 00                	push   $0x0
  802a8c:	6a 00                	push   $0x0
  802a8e:	6a 00                	push   $0x0
  802a90:	6a 14                	push   $0x14
  802a92:	e8 0f fe ff ff       	call   8028a6 <syscall>
  802a97:	83 c4 18             	add    $0x18,%esp
}
  802a9a:	90                   	nop
  802a9b:	c9                   	leave  
  802a9c:	c3                   	ret    

00802a9d <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802a9d:	55                   	push   %ebp
  802a9e:	89 e5                	mov    %esp,%ebp
  802aa0:	83 ec 04             	sub    $0x4,%esp
  802aa3:	8b 45 10             	mov    0x10(%ebp),%eax
  802aa6:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802aa9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802aac:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802ab0:	8b 45 08             	mov    0x8(%ebp),%eax
  802ab3:	6a 00                	push   $0x0
  802ab5:	51                   	push   %ecx
  802ab6:	52                   	push   %edx
  802ab7:	ff 75 0c             	pushl  0xc(%ebp)
  802aba:	50                   	push   %eax
  802abb:	6a 15                	push   $0x15
  802abd:	e8 e4 fd ff ff       	call   8028a6 <syscall>
  802ac2:	83 c4 18             	add    $0x18,%esp
}
  802ac5:	c9                   	leave  
  802ac6:	c3                   	ret    

00802ac7 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802ac7:	55                   	push   %ebp
  802ac8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802aca:	8b 55 10             	mov    0x10(%ebp),%edx
  802acd:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ad0:	6a 00                	push   $0x0
  802ad2:	6a 00                	push   $0x0
  802ad4:	52                   	push   %edx
  802ad5:	50                   	push   %eax
  802ad6:	ff 75 08             	pushl  0x8(%ebp)
  802ad9:	6a 16                	push   $0x16
  802adb:	e8 c6 fd ff ff       	call   8028a6 <syscall>
  802ae0:	83 c4 18             	add    $0x18,%esp
}
  802ae3:	c9                   	leave  
  802ae4:	c3                   	ret    

00802ae5 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802ae5:	55                   	push   %ebp
  802ae6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802ae8:	8b 55 0c             	mov    0xc(%ebp),%edx
  802aeb:	8b 45 08             	mov    0x8(%ebp),%eax
  802aee:	6a 00                	push   $0x0
  802af0:	6a 00                	push   $0x0
  802af2:	6a 00                	push   $0x0
  802af4:	52                   	push   %edx
  802af5:	50                   	push   %eax
  802af6:	6a 17                	push   $0x17
  802af8:	e8 a9 fd ff ff       	call   8028a6 <syscall>
  802afd:	83 c4 18             	add    $0x18,%esp
}
  802b00:	c9                   	leave  
  802b01:	c3                   	ret    

00802b02 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802b02:	55                   	push   %ebp
  802b03:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802b05:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b08:	8b 45 08             	mov    0x8(%ebp),%eax
  802b0b:	6a 00                	push   $0x0
  802b0d:	6a 00                	push   $0x0
  802b0f:	6a 00                	push   $0x0
  802b11:	52                   	push   %edx
  802b12:	50                   	push   %eax
  802b13:	6a 18                	push   $0x18
  802b15:	e8 8c fd ff ff       	call   8028a6 <syscall>
  802b1a:	83 c4 18             	add    $0x18,%esp
}
  802b1d:	c9                   	leave  
  802b1e:	c3                   	ret    

00802b1f <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802b1f:	55                   	push   %ebp
  802b20:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802b22:	8b 45 08             	mov    0x8(%ebp),%eax
  802b25:	6a 00                	push   $0x0
  802b27:	ff 75 14             	pushl  0x14(%ebp)
  802b2a:	ff 75 10             	pushl  0x10(%ebp)
  802b2d:	ff 75 0c             	pushl  0xc(%ebp)
  802b30:	50                   	push   %eax
  802b31:	6a 19                	push   $0x19
  802b33:	e8 6e fd ff ff       	call   8028a6 <syscall>
  802b38:	83 c4 18             	add    $0x18,%esp
}
  802b3b:	c9                   	leave  
  802b3c:	c3                   	ret    

00802b3d <sys_run_env>:

void sys_run_env(int32 envId)
{
  802b3d:	55                   	push   %ebp
  802b3e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802b40:	8b 45 08             	mov    0x8(%ebp),%eax
  802b43:	6a 00                	push   $0x0
  802b45:	6a 00                	push   $0x0
  802b47:	6a 00                	push   $0x0
  802b49:	6a 00                	push   $0x0
  802b4b:	50                   	push   %eax
  802b4c:	6a 1a                	push   $0x1a
  802b4e:	e8 53 fd ff ff       	call   8028a6 <syscall>
  802b53:	83 c4 18             	add    $0x18,%esp
}
  802b56:	90                   	nop
  802b57:	c9                   	leave  
  802b58:	c3                   	ret    

00802b59 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802b59:	55                   	push   %ebp
  802b5a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802b5c:	8b 45 08             	mov    0x8(%ebp),%eax
  802b5f:	6a 00                	push   $0x0
  802b61:	6a 00                	push   $0x0
  802b63:	6a 00                	push   $0x0
  802b65:	6a 00                	push   $0x0
  802b67:	50                   	push   %eax
  802b68:	6a 1b                	push   $0x1b
  802b6a:	e8 37 fd ff ff       	call   8028a6 <syscall>
  802b6f:	83 c4 18             	add    $0x18,%esp
}
  802b72:	c9                   	leave  
  802b73:	c3                   	ret    

00802b74 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802b74:	55                   	push   %ebp
  802b75:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802b77:	6a 00                	push   $0x0
  802b79:	6a 00                	push   $0x0
  802b7b:	6a 00                	push   $0x0
  802b7d:	6a 00                	push   $0x0
  802b7f:	6a 00                	push   $0x0
  802b81:	6a 05                	push   $0x5
  802b83:	e8 1e fd ff ff       	call   8028a6 <syscall>
  802b88:	83 c4 18             	add    $0x18,%esp
}
  802b8b:	c9                   	leave  
  802b8c:	c3                   	ret    

00802b8d <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802b8d:	55                   	push   %ebp
  802b8e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802b90:	6a 00                	push   $0x0
  802b92:	6a 00                	push   $0x0
  802b94:	6a 00                	push   $0x0
  802b96:	6a 00                	push   $0x0
  802b98:	6a 00                	push   $0x0
  802b9a:	6a 06                	push   $0x6
  802b9c:	e8 05 fd ff ff       	call   8028a6 <syscall>
  802ba1:	83 c4 18             	add    $0x18,%esp
}
  802ba4:	c9                   	leave  
  802ba5:	c3                   	ret    

00802ba6 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802ba6:	55                   	push   %ebp
  802ba7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802ba9:	6a 00                	push   $0x0
  802bab:	6a 00                	push   $0x0
  802bad:	6a 00                	push   $0x0
  802baf:	6a 00                	push   $0x0
  802bb1:	6a 00                	push   $0x0
  802bb3:	6a 07                	push   $0x7
  802bb5:	e8 ec fc ff ff       	call   8028a6 <syscall>
  802bba:	83 c4 18             	add    $0x18,%esp
}
  802bbd:	c9                   	leave  
  802bbe:	c3                   	ret    

00802bbf <sys_exit_env>:


void sys_exit_env(void)
{
  802bbf:	55                   	push   %ebp
  802bc0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802bc2:	6a 00                	push   $0x0
  802bc4:	6a 00                	push   $0x0
  802bc6:	6a 00                	push   $0x0
  802bc8:	6a 00                	push   $0x0
  802bca:	6a 00                	push   $0x0
  802bcc:	6a 1c                	push   $0x1c
  802bce:	e8 d3 fc ff ff       	call   8028a6 <syscall>
  802bd3:	83 c4 18             	add    $0x18,%esp
}
  802bd6:	90                   	nop
  802bd7:	c9                   	leave  
  802bd8:	c3                   	ret    

00802bd9 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802bd9:	55                   	push   %ebp
  802bda:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802bdc:	6a 00                	push   $0x0
  802bde:	6a 00                	push   $0x0
  802be0:	ff 75 10             	pushl  0x10(%ebp)
  802be3:	ff 75 0c             	pushl  0xc(%ebp)
  802be6:	ff 75 08             	pushl  0x8(%ebp)
  802be9:	6a 13                	push   $0x13
  802beb:	e8 b6 fc ff ff       	call   8028a6 <syscall>
  802bf0:	83 c4 18             	add    $0x18,%esp
	return ;
  802bf3:	90                   	nop
}
  802bf4:	c9                   	leave  
  802bf5:	c3                   	ret    

00802bf6 <sys_rcr2>:
uint32 sys_rcr2()
{
  802bf6:	55                   	push   %ebp
  802bf7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802bf9:	6a 00                	push   $0x0
  802bfb:	6a 00                	push   $0x0
  802bfd:	6a 00                	push   $0x0
  802bff:	6a 00                	push   $0x0
  802c01:	6a 00                	push   $0x0
  802c03:	6a 1e                	push   $0x1e
  802c05:	e8 9c fc ff ff       	call   8028a6 <syscall>
  802c0a:	83 c4 18             	add    $0x18,%esp
}
  802c0d:	c9                   	leave  
  802c0e:	c3                   	ret    

00802c0f <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802c0f:	55                   	push   %ebp
  802c10:	89 e5                	mov    %esp,%ebp
  802c12:	83 ec 04             	sub    $0x4,%esp
  802c15:	8b 45 08             	mov    0x8(%ebp),%eax
  802c18:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802c1b:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802c1f:	6a 00                	push   $0x0
  802c21:	6a 00                	push   $0x0
  802c23:	6a 00                	push   $0x0
  802c25:	6a 00                	push   $0x0
  802c27:	50                   	push   %eax
  802c28:	6a 1f                	push   $0x1f
  802c2a:	e8 77 fc ff ff       	call   8028a6 <syscall>
  802c2f:	83 c4 18             	add    $0x18,%esp
	return ;
  802c32:	90                   	nop
}
  802c33:	c9                   	leave  
  802c34:	c3                   	ret    

00802c35 <rsttst>:
void rsttst()
{
  802c35:	55                   	push   %ebp
  802c36:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802c38:	6a 00                	push   $0x0
  802c3a:	6a 00                	push   $0x0
  802c3c:	6a 00                	push   $0x0
  802c3e:	6a 00                	push   $0x0
  802c40:	6a 00                	push   $0x0
  802c42:	6a 21                	push   $0x21
  802c44:	e8 5d fc ff ff       	call   8028a6 <syscall>
  802c49:	83 c4 18             	add    $0x18,%esp
	return ;
  802c4c:	90                   	nop
}
  802c4d:	c9                   	leave  
  802c4e:	c3                   	ret    

00802c4f <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802c4f:	55                   	push   %ebp
  802c50:	89 e5                	mov    %esp,%ebp
  802c52:	83 ec 04             	sub    $0x4,%esp
  802c55:	8b 45 14             	mov    0x14(%ebp),%eax
  802c58:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802c5b:	8b 55 18             	mov    0x18(%ebp),%edx
  802c5e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802c62:	52                   	push   %edx
  802c63:	50                   	push   %eax
  802c64:	ff 75 10             	pushl  0x10(%ebp)
  802c67:	ff 75 0c             	pushl  0xc(%ebp)
  802c6a:	ff 75 08             	pushl  0x8(%ebp)
  802c6d:	6a 20                	push   $0x20
  802c6f:	e8 32 fc ff ff       	call   8028a6 <syscall>
  802c74:	83 c4 18             	add    $0x18,%esp
	return ;
  802c77:	90                   	nop
}
  802c78:	c9                   	leave  
  802c79:	c3                   	ret    

00802c7a <chktst>:
void chktst(uint32 n)
{
  802c7a:	55                   	push   %ebp
  802c7b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802c7d:	6a 00                	push   $0x0
  802c7f:	6a 00                	push   $0x0
  802c81:	6a 00                	push   $0x0
  802c83:	6a 00                	push   $0x0
  802c85:	ff 75 08             	pushl  0x8(%ebp)
  802c88:	6a 22                	push   $0x22
  802c8a:	e8 17 fc ff ff       	call   8028a6 <syscall>
  802c8f:	83 c4 18             	add    $0x18,%esp
	return ;
  802c92:	90                   	nop
}
  802c93:	c9                   	leave  
  802c94:	c3                   	ret    

00802c95 <inctst>:

void inctst()
{
  802c95:	55                   	push   %ebp
  802c96:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802c98:	6a 00                	push   $0x0
  802c9a:	6a 00                	push   $0x0
  802c9c:	6a 00                	push   $0x0
  802c9e:	6a 00                	push   $0x0
  802ca0:	6a 00                	push   $0x0
  802ca2:	6a 23                	push   $0x23
  802ca4:	e8 fd fb ff ff       	call   8028a6 <syscall>
  802ca9:	83 c4 18             	add    $0x18,%esp
	return ;
  802cac:	90                   	nop
}
  802cad:	c9                   	leave  
  802cae:	c3                   	ret    

00802caf <gettst>:
uint32 gettst()
{
  802caf:	55                   	push   %ebp
  802cb0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802cb2:	6a 00                	push   $0x0
  802cb4:	6a 00                	push   $0x0
  802cb6:	6a 00                	push   $0x0
  802cb8:	6a 00                	push   $0x0
  802cba:	6a 00                	push   $0x0
  802cbc:	6a 24                	push   $0x24
  802cbe:	e8 e3 fb ff ff       	call   8028a6 <syscall>
  802cc3:	83 c4 18             	add    $0x18,%esp
}
  802cc6:	c9                   	leave  
  802cc7:	c3                   	ret    

00802cc8 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802cc8:	55                   	push   %ebp
  802cc9:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802ccb:	6a 00                	push   $0x0
  802ccd:	6a 00                	push   $0x0
  802ccf:	6a 00                	push   $0x0
  802cd1:	6a 00                	push   $0x0
  802cd3:	6a 00                	push   $0x0
  802cd5:	6a 25                	push   $0x25
  802cd7:	e8 ca fb ff ff       	call   8028a6 <syscall>
  802cdc:	83 c4 18             	add    $0x18,%esp
  802cdf:	a3 48 50 90 00       	mov    %eax,0x905048
	return uheapPlaceStrategy ;
  802ce4:	a1 48 50 90 00       	mov    0x905048,%eax
}
  802ce9:	c9                   	leave  
  802cea:	c3                   	ret    

00802ceb <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802ceb:	55                   	push   %ebp
  802cec:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802cee:	8b 45 08             	mov    0x8(%ebp),%eax
  802cf1:	a3 48 50 90 00       	mov    %eax,0x905048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802cf6:	6a 00                	push   $0x0
  802cf8:	6a 00                	push   $0x0
  802cfa:	6a 00                	push   $0x0
  802cfc:	6a 00                	push   $0x0
  802cfe:	ff 75 08             	pushl  0x8(%ebp)
  802d01:	6a 26                	push   $0x26
  802d03:	e8 9e fb ff ff       	call   8028a6 <syscall>
  802d08:	83 c4 18             	add    $0x18,%esp
	return ;
  802d0b:	90                   	nop
}
  802d0c:	c9                   	leave  
  802d0d:	c3                   	ret    

00802d0e <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802d0e:	55                   	push   %ebp
  802d0f:	89 e5                	mov    %esp,%ebp
  802d11:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802d12:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802d15:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802d18:	8b 55 0c             	mov    0xc(%ebp),%edx
  802d1b:	8b 45 08             	mov    0x8(%ebp),%eax
  802d1e:	6a 00                	push   $0x0
  802d20:	53                   	push   %ebx
  802d21:	51                   	push   %ecx
  802d22:	52                   	push   %edx
  802d23:	50                   	push   %eax
  802d24:	6a 27                	push   $0x27
  802d26:	e8 7b fb ff ff       	call   8028a6 <syscall>
  802d2b:	83 c4 18             	add    $0x18,%esp
}
  802d2e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802d31:	c9                   	leave  
  802d32:	c3                   	ret    

00802d33 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802d33:	55                   	push   %ebp
  802d34:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802d36:	8b 55 0c             	mov    0xc(%ebp),%edx
  802d39:	8b 45 08             	mov    0x8(%ebp),%eax
  802d3c:	6a 00                	push   $0x0
  802d3e:	6a 00                	push   $0x0
  802d40:	6a 00                	push   $0x0
  802d42:	52                   	push   %edx
  802d43:	50                   	push   %eax
  802d44:	6a 28                	push   $0x28
  802d46:	e8 5b fb ff ff       	call   8028a6 <syscall>
  802d4b:	83 c4 18             	add    $0x18,%esp
}
  802d4e:	c9                   	leave  
  802d4f:	c3                   	ret    

00802d50 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802d50:	55                   	push   %ebp
  802d51:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802d53:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802d56:	8b 55 0c             	mov    0xc(%ebp),%edx
  802d59:	8b 45 08             	mov    0x8(%ebp),%eax
  802d5c:	6a 00                	push   $0x0
  802d5e:	51                   	push   %ecx
  802d5f:	ff 75 10             	pushl  0x10(%ebp)
  802d62:	52                   	push   %edx
  802d63:	50                   	push   %eax
  802d64:	6a 29                	push   $0x29
  802d66:	e8 3b fb ff ff       	call   8028a6 <syscall>
  802d6b:	83 c4 18             	add    $0x18,%esp
}
  802d6e:	c9                   	leave  
  802d6f:	c3                   	ret    

00802d70 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802d70:	55                   	push   %ebp
  802d71:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802d73:	6a 00                	push   $0x0
  802d75:	6a 00                	push   $0x0
  802d77:	ff 75 10             	pushl  0x10(%ebp)
  802d7a:	ff 75 0c             	pushl  0xc(%ebp)
  802d7d:	ff 75 08             	pushl  0x8(%ebp)
  802d80:	6a 12                	push   $0x12
  802d82:	e8 1f fb ff ff       	call   8028a6 <syscall>
  802d87:	83 c4 18             	add    $0x18,%esp
	return ;
  802d8a:	90                   	nop
}
  802d8b:	c9                   	leave  
  802d8c:	c3                   	ret    

00802d8d <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802d8d:	55                   	push   %ebp
  802d8e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802d90:	8b 55 0c             	mov    0xc(%ebp),%edx
  802d93:	8b 45 08             	mov    0x8(%ebp),%eax
  802d96:	6a 00                	push   $0x0
  802d98:	6a 00                	push   $0x0
  802d9a:	6a 00                	push   $0x0
  802d9c:	52                   	push   %edx
  802d9d:	50                   	push   %eax
  802d9e:	6a 2a                	push   $0x2a
  802da0:	e8 01 fb ff ff       	call   8028a6 <syscall>
  802da5:	83 c4 18             	add    $0x18,%esp
	return;
  802da8:	90                   	nop
}
  802da9:	c9                   	leave  
  802daa:	c3                   	ret    

00802dab <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802dab:	55                   	push   %ebp
  802dac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802dae:	6a 00                	push   $0x0
  802db0:	6a 00                	push   $0x0
  802db2:	6a 00                	push   $0x0
  802db4:	6a 00                	push   $0x0
  802db6:	6a 00                	push   $0x0
  802db8:	6a 2b                	push   $0x2b
  802dba:	e8 e7 fa ff ff       	call   8028a6 <syscall>
  802dbf:	83 c4 18             	add    $0x18,%esp
}
  802dc2:	c9                   	leave  
  802dc3:	c3                   	ret    

00802dc4 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802dc4:	55                   	push   %ebp
  802dc5:	89 e5                	mov    %esp,%ebp
  802dc7:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802dca:	83 ec 04             	sub    $0x4,%esp
  802dcd:	68 36 42 80 00       	push   $0x804236
  802dd2:	68 0a 01 00 00       	push   $0x10a
  802dd7:	68 46 42 80 00       	push   $0x804246
  802ddc:	e8 ad da ff ff       	call   80088e <_panic>

00802de1 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802de1:	55                   	push   %ebp
  802de2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802de4:	6a 00                	push   $0x0
  802de6:	6a 00                	push   $0x0
  802de8:	6a 00                	push   $0x0
  802dea:	ff 75 0c             	pushl  0xc(%ebp)
  802ded:	ff 75 08             	pushl  0x8(%ebp)
  802df0:	6a 33                	push   $0x33
  802df2:	e8 af fa ff ff       	call   8028a6 <syscall>
  802df7:	83 c4 18             	add    $0x18,%esp
	return;
  802dfa:	90                   	nop
}
  802dfb:	c9                   	leave  
  802dfc:	c3                   	ret    

00802dfd <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802dfd:	55                   	push   %ebp
  802dfe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802e00:	6a 00                	push   $0x0
  802e02:	6a 00                	push   $0x0
  802e04:	6a 00                	push   $0x0
  802e06:	ff 75 0c             	pushl  0xc(%ebp)
  802e09:	ff 75 08             	pushl  0x8(%ebp)
  802e0c:	6a 34                	push   $0x34
  802e0e:	e8 93 fa ff ff       	call   8028a6 <syscall>
  802e13:	83 c4 18             	add    $0x18,%esp
	return ;
  802e16:	90                   	nop
}
  802e17:	c9                   	leave  
  802e18:	c3                   	ret    

00802e19 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802e19:	55                   	push   %ebp
  802e1a:	89 e5                	mov    %esp,%ebp
  802e1c:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802e1f:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802e26:	eb 36                	jmp    802e5e <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802e28:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e2b:	c1 e0 04             	shl    $0x4,%eax
  802e2e:	05 60 50 90 00       	add    $0x905060,%eax
  802e33:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802e39:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e3c:	c1 e0 04             	shl    $0x4,%eax
  802e3f:	05 64 50 90 00       	add    $0x905064,%eax
  802e44:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802e4a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e4d:	c1 e0 04             	shl    $0x4,%eax
  802e50:	05 6c 50 90 00       	add    $0x90506c,%eax
  802e55:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802e5b:	ff 45 fc             	incl   -0x4(%ebp)
  802e5e:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802e62:	7e c4                	jle    802e28 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802e64:	90                   	nop
  802e65:	c9                   	leave  
  802e66:	c3                   	ret    

00802e67 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802e67:	55                   	push   %ebp
  802e68:	89 e5                	mov    %esp,%ebp
  802e6a:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802e6d:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802e74:	eb 24                	jmp    802e9a <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802e76:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e79:	c1 e0 04             	shl    $0x4,%eax
  802e7c:	05 6c 50 90 00       	add    $0x90506c,%eax
  802e81:	8b 00                	mov    (%eax),%eax
  802e83:	83 ec 04             	sub    $0x4,%esp
  802e86:	50                   	push   %eax
  802e87:	ff 75 f4             	pushl  -0xc(%ebp)
  802e8a:	68 54 42 80 00       	push   $0x804254
  802e8f:	e8 c8 dc ff ff       	call   800b5c <cprintf>
  802e94:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802e97:	ff 45 f4             	incl   -0xc(%ebp)
  802e9a:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802e9e:	7e d6                	jle    802e76 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802ea0:	90                   	nop
  802ea1:	c9                   	leave  
  802ea2:	c3                   	ret    

00802ea3 <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  802ea3:	55                   	push   %ebp
  802ea4:	89 e5                	mov    %esp,%ebp
  802ea6:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  802ea9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ead:	75 07                	jne    802eb6 <get_block_size+0x13>
  802eaf:	b8 00 00 00 00       	mov    $0x0,%eax
  802eb4:	eb 1c                	jmp    802ed2 <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802eb6:	8b 45 08             	mov    0x8(%ebp),%eax
  802eb9:	83 e8 0a             	sub    $0xa,%eax
  802ebc:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  802ebf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ec2:	8a 00                	mov    (%eax),%al
  802ec4:	0f b6 c0             	movzbl %al,%eax
  802ec7:	ba 01 00 00 00       	mov    $0x1,%edx
  802ecc:	88 c1                	mov    %al,%cl
  802ece:	d3 e2                	shl    %cl,%edx
  802ed0:	89 d0                	mov    %edx,%eax
}
  802ed2:	c9                   	leave  
  802ed3:	c3                   	ret    

00802ed4 <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  802ed4:	55                   	push   %ebp
  802ed5:	89 e5                	mov    %esp,%ebp
  802ed7:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  802eda:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ede:	74 09                	je     802ee9 <alloc_block+0x15>
  802ee0:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  802ee7:	76 0a                	jbe    802ef3 <alloc_block+0x1f>
  802ee9:	b8 00 00 00 00       	mov    $0x0,%eax
  802eee:	e9 45 03 00 00       	jmp    803238 <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  802ef3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ef6:	83 c0 0a             	add    $0xa,%eax
  802ef9:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802efc:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  802f00:	eb 1b                	jmp    802f1d <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802f02:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802f06:	ba 01 00 00 00       	mov    $0x1,%edx
  802f0b:	88 c1                	mov    %al,%cl
  802f0d:	d3 e2                	shl    %cl,%edx
  802f0f:	89 d0                	mov    %edx,%eax
  802f11:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802f14:	73 0f                	jae    802f25 <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802f16:	8a 45 f7             	mov    -0x9(%ebp),%al
  802f19:	40                   	inc    %eax
  802f1a:	88 45 f7             	mov    %al,-0x9(%ebp)
  802f1d:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802f21:	76 df                	jbe    802f02 <alloc_block+0x2e>
  802f23:	eb 01                	jmp    802f26 <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802f25:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  802f26:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802f2a:	76 0a                	jbe    802f36 <alloc_block+0x62>
  802f2c:	b8 00 00 00 00       	mov    $0x0,%eax
  802f31:	e9 02 03 00 00       	jmp    803238 <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802f36:	8a 45 f7             	mov    -0x9(%ebp),%al
  802f39:	88 45 f6             	mov    %al,-0xa(%ebp)
  802f3c:	eb 19                	jmp    802f57 <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802f3e:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802f42:	c1 e0 04             	shl    $0x4,%eax
  802f45:	05 60 50 90 00       	add    $0x905060,%eax
  802f4a:	8b 00                	mov    (%eax),%eax
  802f4c:	85 c0                	test   %eax,%eax
  802f4e:	75 0f                	jne    802f5f <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802f50:	8a 45 f6             	mov    -0xa(%ebp),%al
  802f53:	40                   	inc    %eax
  802f54:	88 45 f6             	mov    %al,-0xa(%ebp)
  802f57:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802f5b:	76 e1                	jbe    802f3e <alloc_block+0x6a>
  802f5d:	eb 01                	jmp    802f60 <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802f5f:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  802f60:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802f64:	0f 86 0b 01 00 00    	jbe    803075 <alloc_block+0x1a1>
		void *page =create_buddy_space();
  802f6a:	e8 19 ed ff ff       	call   801c88 <create_buddy_space>
  802f6f:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  802f72:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802f76:	75 0a                	jne    802f82 <alloc_block+0xae>
  802f78:	b8 00 00 00 00       	mov    $0x0,%eax
  802f7d:	e9 b6 02 00 00       	jmp    803238 <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  802f82:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f85:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  802f88:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f8b:	05 00 08 00 00       	add    $0x800,%eax
  802f90:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  802f93:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f96:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  802f99:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f9c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  802fa0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fa3:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  802fa6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fa9:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  802fad:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802fb1:	75 14                	jne    802fc7 <alloc_block+0xf3>
  802fb3:	83 ec 04             	sub    $0x4,%esp
  802fb6:	68 64 42 80 00       	push   $0x804264
  802fbb:	6a 55                	push   $0x55
  802fbd:	68 87 42 80 00       	push   $0x804287
  802fc2:	e8 c7 d8 ff ff       	call   80088e <_panic>
  802fc7:	8b 15 10 51 90 00    	mov    0x905110,%edx
  802fcd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fd0:	89 50 02             	mov    %edx,0x2(%eax)
  802fd3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fd6:	8b 40 02             	mov    0x2(%eax),%eax
  802fd9:	85 c0                	test   %eax,%eax
  802fdb:	74 0d                	je     802fea <alloc_block+0x116>
  802fdd:	a1 10 51 90 00       	mov    0x905110,%eax
  802fe2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802fe5:	89 50 06             	mov    %edx,0x6(%eax)
  802fe8:	eb 08                	jmp    802ff2 <alloc_block+0x11e>
  802fea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fed:	a3 14 51 90 00       	mov    %eax,0x905114
  802ff2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ff5:	a3 10 51 90 00       	mov    %eax,0x905110
  802ffa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ffd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803004:	a1 1c 51 90 00       	mov    0x90511c,%eax
  803009:	40                   	inc    %eax
  80300a:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  80300f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  803013:	75 14                	jne    803029 <alloc_block+0x155>
  803015:	83 ec 04             	sub    $0x4,%esp
  803018:	68 64 42 80 00       	push   $0x804264
  80301d:	6a 56                	push   $0x56
  80301f:	68 87 42 80 00       	push   $0x804287
  803024:	e8 65 d8 ff ff       	call   80088e <_panic>
  803029:	8b 15 10 51 90 00    	mov    0x905110,%edx
  80302f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803032:	89 50 02             	mov    %edx,0x2(%eax)
  803035:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803038:	8b 40 02             	mov    0x2(%eax),%eax
  80303b:	85 c0                	test   %eax,%eax
  80303d:	74 0d                	je     80304c <alloc_block+0x178>
  80303f:	a1 10 51 90 00       	mov    0x905110,%eax
  803044:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803047:	89 50 06             	mov    %edx,0x6(%eax)
  80304a:	eb 08                	jmp    803054 <alloc_block+0x180>
  80304c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80304f:	a3 14 51 90 00       	mov    %eax,0x905114
  803054:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803057:	a3 10 51 90 00       	mov    %eax,0x905110
  80305c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80305f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803066:	a1 1c 51 90 00       	mov    0x90511c,%eax
  80306b:	40                   	inc    %eax
  80306c:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  803071:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  803075:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803079:	c1 e0 04             	shl    $0x4,%eax
  80307c:	05 60 50 90 00       	add    $0x905060,%eax
  803081:	8b 00                	mov    (%eax),%eax
  803083:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  803086:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80308a:	75 14                	jne    8030a0 <alloc_block+0x1cc>
  80308c:	83 ec 04             	sub    $0x4,%esp
  80308f:	68 9f 42 80 00       	push   $0x80429f
  803094:	6a 5a                	push   $0x5a
  803096:	68 87 42 80 00       	push   $0x804287
  80309b:	e8 ee d7 ff ff       	call   80088e <_panic>
  8030a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030a3:	8b 40 02             	mov    0x2(%eax),%eax
  8030a6:	85 c0                	test   %eax,%eax
  8030a8:	74 11                	je     8030bb <alloc_block+0x1e7>
  8030aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030ad:	8b 40 02             	mov    0x2(%eax),%eax
  8030b0:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8030b3:	8b 52 06             	mov    0x6(%edx),%edx
  8030b6:	89 50 06             	mov    %edx,0x6(%eax)
  8030b9:	eb 15                	jmp    8030d0 <alloc_block+0x1fc>
  8030bb:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  8030bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c2:	8b 40 06             	mov    0x6(%eax),%eax
  8030c5:	c1 e2 04             	shl    $0x4,%edx
  8030c8:	81 c2 64 50 90 00    	add    $0x905064,%edx
  8030ce:	89 02                	mov    %eax,(%edx)
  8030d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030d3:	8b 40 06             	mov    0x6(%eax),%eax
  8030d6:	85 c0                	test   %eax,%eax
  8030d8:	74 11                	je     8030eb <alloc_block+0x217>
  8030da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030dd:	8b 40 06             	mov    0x6(%eax),%eax
  8030e0:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8030e3:	8b 52 02             	mov    0x2(%edx),%edx
  8030e6:	89 50 02             	mov    %edx,0x2(%eax)
  8030e9:	eb 15                	jmp    803100 <alloc_block+0x22c>
  8030eb:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  8030ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030f2:	8b 40 02             	mov    0x2(%eax),%eax
  8030f5:	c1 e2 04             	shl    $0x4,%edx
  8030f8:	81 c2 60 50 90 00    	add    $0x905060,%edx
  8030fe:	89 02                	mov    %eax,(%edx)
  803100:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803103:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80310a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80310d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803114:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803118:	89 c2                	mov    %eax,%edx
  80311a:	c1 e2 04             	shl    $0x4,%edx
  80311d:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803123:	8b 12                	mov    (%edx),%edx
  803125:	4a                   	dec    %edx
  803126:	c1 e0 04             	shl    $0x4,%eax
  803129:	05 6c 50 90 00       	add    $0x90506c,%eax
  80312e:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  803130:	e9 e2 00 00 00       	jmp    803217 <alloc_block+0x343>
		foundLevel--;
  803135:	8a 45 f6             	mov    -0xa(%ebp),%al
  803138:	48                   	dec    %eax
  803139:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  80313c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80313f:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  803142:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803146:	ba 01 00 00 00       	mov    $0x1,%edx
  80314b:	88 c1                	mov    %al,%cl
  80314d:	d3 e2                	shl    %cl,%edx
  80314f:	89 d0                	mov    %edx,%eax
  803151:	89 c2                	mov    %eax,%edx
  803153:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803156:	01 d0                	add    %edx,%eax
  803158:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  80315b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80315e:	8a 55 f6             	mov    -0xa(%ebp),%dl
  803161:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  803163:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803166:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  80316a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80316d:	8a 55 f6             	mov    -0xa(%ebp),%dl
  803170:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  803172:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803175:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  803179:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80317d:	75 14                	jne    803193 <alloc_block+0x2bf>
  80317f:	83 ec 04             	sub    $0x4,%esp
  803182:	68 64 42 80 00       	push   $0x804264
  803187:	6a 63                	push   $0x63
  803189:	68 87 42 80 00       	push   $0x804287
  80318e:	e8 fb d6 ff ff       	call   80088e <_panic>
  803193:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803197:	c1 e0 04             	shl    $0x4,%eax
  80319a:	05 60 50 90 00       	add    $0x905060,%eax
  80319f:	8b 10                	mov    (%eax),%edx
  8031a1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8031a4:	89 50 02             	mov    %edx,0x2(%eax)
  8031a7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8031aa:	8b 40 02             	mov    0x2(%eax),%eax
  8031ad:	85 c0                	test   %eax,%eax
  8031af:	74 16                	je     8031c7 <alloc_block+0x2f3>
  8031b1:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8031b5:	c1 e0 04             	shl    $0x4,%eax
  8031b8:	05 60 50 90 00       	add    $0x905060,%eax
  8031bd:	8b 00                	mov    (%eax),%eax
  8031bf:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8031c2:	89 50 06             	mov    %edx,0x6(%eax)
  8031c5:	eb 12                	jmp    8031d9 <alloc_block+0x305>
  8031c7:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8031cb:	c1 e0 04             	shl    $0x4,%eax
  8031ce:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  8031d4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8031d7:	89 02                	mov    %eax,(%edx)
  8031d9:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8031dd:	c1 e0 04             	shl    $0x4,%eax
  8031e0:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  8031e6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8031e9:	89 02                	mov    %eax,(%edx)
  8031eb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8031ee:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8031f5:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8031f9:	89 c2                	mov    %eax,%edx
  8031fb:	c1 e2 04             	shl    $0x4,%edx
  8031fe:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803204:	8b 12                	mov    (%edx),%edx
  803206:	42                   	inc    %edx
  803207:	c1 e0 04             	shl    $0x4,%eax
  80320a:	05 6c 50 90 00       	add    $0x90506c,%eax
  80320f:	89 10                	mov    %edx,(%eax)
	    block =left;
  803211:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803214:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  803217:	8a 45 f6             	mov    -0xa(%ebp),%al
  80321a:	3a 45 f7             	cmp    -0x9(%ebp),%al
  80321d:	0f 87 12 ff ff ff    	ja     803135 <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  803223:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803226:	8a 55 f7             	mov    -0x9(%ebp),%dl
  803229:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  80322b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80322e:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  803232:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803235:	83 c0 0a             	add    $0xa,%eax
}
  803238:	c9                   	leave  
  803239:	c3                   	ret    

0080323a <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  80323a:	55                   	push   %ebp
  80323b:	89 e5                	mov    %esp,%ebp
  80323d:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  803240:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803244:	0f 84 3c 02 00 00    	je     803486 <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  80324a:	8b 45 08             	mov    0x8(%ebp),%eax
  80324d:	83 e8 0a             	sub    $0xa,%eax
  803250:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  803253:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803256:	8a 40 01             	mov    0x1(%eax),%al
  803259:	3c 01                	cmp    $0x1,%al
  80325b:	0f 84 28 02 00 00    	je     803489 <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  803261:	e9 5b 01 00 00       	jmp    8033c1 <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  803266:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803269:	8a 00                	mov    (%eax),%al
  80326b:	0f b6 c0             	movzbl %al,%eax
  80326e:	ba 01 00 00 00       	mov    $0x1,%edx
  803273:	88 c1                	mov    %al,%cl
  803275:	d3 e2                	shl    %cl,%edx
  803277:	89 d0                	mov    %edx,%eax
  803279:	89 c2                	mov    %eax,%edx
  80327b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80327e:	31 d0                	xor    %edx,%eax
  803280:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  803283:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803286:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  803289:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80328c:	8a 40 01             	mov    0x1(%eax),%al
  80328f:	84 c0                	test   %al,%al
  803291:	0f 84 37 01 00 00    	je     8033ce <free_block+0x194>
  803297:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80329a:	8a 10                	mov    (%eax),%dl
  80329c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80329f:	8a 00                	mov    (%eax),%al
  8032a1:	38 c2                	cmp    %al,%dl
  8032a3:	0f 85 25 01 00 00    	jne    8033ce <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  8032a9:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8032ad:	75 14                	jne    8032c3 <free_block+0x89>
  8032af:	83 ec 04             	sub    $0x4,%esp
  8032b2:	68 9f 42 80 00       	push   $0x80429f
  8032b7:	6a 7a                	push   $0x7a
  8032b9:	68 87 42 80 00       	push   $0x804287
  8032be:	e8 cb d5 ff ff       	call   80088e <_panic>
  8032c3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032c6:	8b 40 02             	mov    0x2(%eax),%eax
  8032c9:	85 c0                	test   %eax,%eax
  8032cb:	74 11                	je     8032de <free_block+0xa4>
  8032cd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032d0:	8b 40 02             	mov    0x2(%eax),%eax
  8032d3:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8032d6:	8b 52 06             	mov    0x6(%edx),%edx
  8032d9:	89 50 06             	mov    %edx,0x6(%eax)
  8032dc:	eb 19                	jmp    8032f7 <free_block+0xbd>
  8032de:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032e1:	8a 00                	mov    (%eax),%al
  8032e3:	0f b6 d0             	movzbl %al,%edx
  8032e6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032e9:	8b 40 06             	mov    0x6(%eax),%eax
  8032ec:	c1 e2 04             	shl    $0x4,%edx
  8032ef:	81 c2 64 50 90 00    	add    $0x905064,%edx
  8032f5:	89 02                	mov    %eax,(%edx)
  8032f7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032fa:	8b 40 06             	mov    0x6(%eax),%eax
  8032fd:	85 c0                	test   %eax,%eax
  8032ff:	74 11                	je     803312 <free_block+0xd8>
  803301:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803304:	8b 40 06             	mov    0x6(%eax),%eax
  803307:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80330a:	8b 52 02             	mov    0x2(%edx),%edx
  80330d:	89 50 02             	mov    %edx,0x2(%eax)
  803310:	eb 19                	jmp    80332b <free_block+0xf1>
  803312:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803315:	8a 00                	mov    (%eax),%al
  803317:	0f b6 d0             	movzbl %al,%edx
  80331a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80331d:	8b 40 02             	mov    0x2(%eax),%eax
  803320:	c1 e2 04             	shl    $0x4,%edx
  803323:	81 c2 60 50 90 00    	add    $0x905060,%edx
  803329:	89 02                	mov    %eax,(%edx)
  80332b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80332e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803335:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803338:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80333f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803342:	8a 00                	mov    (%eax),%al
  803344:	0f b6 c0             	movzbl %al,%eax
  803347:	89 c2                	mov    %eax,%edx
  803349:	c1 e2 04             	shl    $0x4,%edx
  80334c:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803352:	8b 12                	mov    (%edx),%edx
  803354:	4a                   	dec    %edx
  803355:	c1 e0 04             	shl    $0x4,%eax
  803358:	05 6c 50 90 00       	add    $0x90506c,%eax
  80335d:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  80335f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803362:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803365:	39 c2                	cmp    %eax,%edx
  803367:	73 15                	jae    80337e <free_block+0x144>
			block->level =0;
  803369:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80336c:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  80336f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803372:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  803376:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803379:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80337c:	eb 0d                	jmp    80338b <free_block+0x151>
		} else {
			buddy->level =0;
  80337e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803381:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  803384:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803387:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  80338b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80338e:	8a 00                	mov    (%eax),%al
  803390:	3c 0b                	cmp    $0xb,%al
  803392:	75 20                	jne    8033b4 <free_block+0x17a>
			block->level =0;
  803394:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803397:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  80339a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80339d:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  8033a1:	83 ec 0c             	sub    $0xc,%esp
  8033a4:	ff 75 f4             	pushl  -0xc(%ebp)
  8033a7:	e8 23 e9 ff ff       	call   801ccf <delete_buddy_space>
  8033ac:	83 c4 10             	add    $0x10,%esp
			return;
  8033af:	e9 d6 00 00 00       	jmp    80348a <free_block+0x250>
		}
		block->level++;
  8033b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033b7:	8a 00                	mov    (%eax),%al
  8033b9:	8d 50 01             	lea    0x1(%eax),%edx
  8033bc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033bf:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  8033c1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033c4:	8a 00                	mov    (%eax),%al
  8033c6:	3c 0b                	cmp    $0xb,%al
  8033c8:	0f 86 98 fe ff ff    	jbe    803266 <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  8033ce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033d1:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  8033d5:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8033d9:	75 17                	jne    8033f2 <free_block+0x1b8>
  8033db:	83 ec 04             	sub    $0x4,%esp
  8033de:	68 c0 42 80 00       	push   $0x8042c0
  8033e3:	68 8c 00 00 00       	push   $0x8c
  8033e8:	68 87 42 80 00       	push   $0x804287
  8033ed:	e8 9c d4 ff ff       	call   80088e <_panic>
  8033f2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033f5:	8a 00                	mov    (%eax),%al
  8033f7:	0f b6 c0             	movzbl %al,%eax
  8033fa:	c1 e0 04             	shl    $0x4,%eax
  8033fd:	05 64 50 90 00       	add    $0x905064,%eax
  803402:	8b 10                	mov    (%eax),%edx
  803404:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803407:	89 50 06             	mov    %edx,0x6(%eax)
  80340a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80340d:	8b 40 06             	mov    0x6(%eax),%eax
  803410:	85 c0                	test   %eax,%eax
  803412:	74 1a                	je     80342e <free_block+0x1f4>
  803414:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803417:	8a 00                	mov    (%eax),%al
  803419:	0f b6 c0             	movzbl %al,%eax
  80341c:	c1 e0 04             	shl    $0x4,%eax
  80341f:	05 64 50 90 00       	add    $0x905064,%eax
  803424:	8b 00                	mov    (%eax),%eax
  803426:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803429:	89 50 02             	mov    %edx,0x2(%eax)
  80342c:	eb 16                	jmp    803444 <free_block+0x20a>
  80342e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803431:	8a 00                	mov    (%eax),%al
  803433:	0f b6 c0             	movzbl %al,%eax
  803436:	c1 e0 04             	shl    $0x4,%eax
  803439:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  80343f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803442:	89 02                	mov    %eax,(%edx)
  803444:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803447:	8a 00                	mov    (%eax),%al
  803449:	0f b6 c0             	movzbl %al,%eax
  80344c:	c1 e0 04             	shl    $0x4,%eax
  80344f:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  803455:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803458:	89 02                	mov    %eax,(%edx)
  80345a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80345d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803464:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803467:	8a 00                	mov    (%eax),%al
  803469:	0f b6 c0             	movzbl %al,%eax
  80346c:	89 c2                	mov    %eax,%edx
  80346e:	c1 e2 04             	shl    $0x4,%edx
  803471:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803477:	8b 12                	mov    (%edx),%edx
  803479:	42                   	inc    %edx
  80347a:	c1 e0 04             	shl    $0x4,%eax
  80347d:	05 6c 50 90 00       	add    $0x90506c,%eax
  803482:	89 10                	mov    %edx,(%eax)
  803484:	eb 04                	jmp    80348a <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  803486:	90                   	nop
  803487:	eb 01                	jmp    80348a <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  803489:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  80348a:	c9                   	leave  
  80348b:	c3                   	ret    

0080348c <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  80348c:	55                   	push   %ebp
  80348d:	89 e5                	mov    %esp,%ebp
  80348f:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  803492:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803496:	75 13                	jne    8034ab <realloc_block+0x1f>
  803498:	83 ec 0c             	sub    $0xc,%esp
  80349b:	ff 75 0c             	pushl  0xc(%ebp)
  80349e:	e8 31 fa ff ff       	call   802ed4 <alloc_block>
  8034a3:	83 c4 10             	add    $0x10,%esp
  8034a6:	e9 cb 01 00 00       	jmp    803676 <realloc_block+0x1ea>
	if (newSize == 0) {
  8034ab:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8034af:	75 18                	jne    8034c9 <realloc_block+0x3d>
		free_block(va);
  8034b1:	83 ec 0c             	sub    $0xc,%esp
  8034b4:	ff 75 08             	pushl  0x8(%ebp)
  8034b7:	e8 7e fd ff ff       	call   80323a <free_block>
  8034bc:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8034bf:	b8 00 00 00 00       	mov    $0x0,%eax
  8034c4:	e9 ad 01 00 00       	jmp    803676 <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  8034c9:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  8034d0:	76 0a                	jbe    8034dc <realloc_block+0x50>
  8034d2:	b8 00 00 00 00       	mov    $0x0,%eax
  8034d7:	e9 9a 01 00 00       	jmp    803676 <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  8034dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8034df:	83 e8 0a             	sub    $0xa,%eax
  8034e2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  8034e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8034e8:	83 c0 0a             	add    $0xa,%eax
  8034eb:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  8034ee:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  8034f2:	eb 07                	jmp    8034fb <realloc_block+0x6f>
  8034f4:	8a 45 f7             	mov    -0x9(%ebp),%al
  8034f7:	40                   	inc    %eax
  8034f8:	88 45 f7             	mov    %al,-0x9(%ebp)
  8034fb:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  8034ff:	ba 01 00 00 00       	mov    $0x1,%edx
  803504:	88 c1                	mov    %al,%cl
  803506:	d3 e2                	shl    %cl,%edx
  803508:	89 d0                	mov    %edx,%eax
  80350a:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80350d:	72 e5                	jb     8034f4 <realloc_block+0x68>
	if (newLevel <= block->level) {
  80350f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803512:	8a 00                	mov    (%eax),%al
  803514:	3a 45 f7             	cmp    -0x9(%ebp),%al
  803517:	0f 82 02 01 00 00    	jb     80361f <realloc_block+0x193>
		while (block->level > newLevel) {
  80351d:	e9 ea 00 00 00       	jmp    80360c <realloc_block+0x180>
			block->level--;
  803522:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803525:	8a 00                	mov    (%eax),%al
  803527:	8d 50 ff             	lea    -0x1(%eax),%edx
  80352a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80352d:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  80352f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803532:	8a 00                	mov    (%eax),%al
  803534:	0f b6 c0             	movzbl %al,%eax
  803537:	ba 01 00 00 00       	mov    $0x1,%edx
  80353c:	88 c1                	mov    %al,%cl
  80353e:	d3 e2                	shl    %cl,%edx
  803540:	89 d0                	mov    %edx,%eax
  803542:	89 c2                	mov    %eax,%edx
  803544:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803547:	01 d0                	add    %edx,%eax
  803549:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  80354c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80354f:	8a 10                	mov    (%eax),%dl
  803551:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803554:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  803556:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803559:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  80355d:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803561:	75 17                	jne    80357a <realloc_block+0xee>
  803563:	83 ec 04             	sub    $0x4,%esp
  803566:	68 64 42 80 00       	push   $0x804264
  80356b:	68 ab 00 00 00       	push   $0xab
  803570:	68 87 42 80 00       	push   $0x804287
  803575:	e8 14 d3 ff ff       	call   80088e <_panic>
  80357a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80357d:	8a 00                	mov    (%eax),%al
  80357f:	0f b6 c0             	movzbl %al,%eax
  803582:	c1 e0 04             	shl    $0x4,%eax
  803585:	05 60 50 90 00       	add    $0x905060,%eax
  80358a:	8b 10                	mov    (%eax),%edx
  80358c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80358f:	89 50 02             	mov    %edx,0x2(%eax)
  803592:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803595:	8b 40 02             	mov    0x2(%eax),%eax
  803598:	85 c0                	test   %eax,%eax
  80359a:	74 1a                	je     8035b6 <realloc_block+0x12a>
  80359c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80359f:	8a 00                	mov    (%eax),%al
  8035a1:	0f b6 c0             	movzbl %al,%eax
  8035a4:	c1 e0 04             	shl    $0x4,%eax
  8035a7:	05 60 50 90 00       	add    $0x905060,%eax
  8035ac:	8b 00                	mov    (%eax),%eax
  8035ae:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8035b1:	89 50 06             	mov    %edx,0x6(%eax)
  8035b4:	eb 16                	jmp    8035cc <realloc_block+0x140>
  8035b6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035b9:	8a 00                	mov    (%eax),%al
  8035bb:	0f b6 c0             	movzbl %al,%eax
  8035be:	c1 e0 04             	shl    $0x4,%eax
  8035c1:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  8035c7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035ca:	89 02                	mov    %eax,(%edx)
  8035cc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035cf:	8a 00                	mov    (%eax),%al
  8035d1:	0f b6 c0             	movzbl %al,%eax
  8035d4:	c1 e0 04             	shl    $0x4,%eax
  8035d7:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  8035dd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035e0:	89 02                	mov    %eax,(%edx)
  8035e2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035e5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8035ec:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035ef:	8a 00                	mov    (%eax),%al
  8035f1:	0f b6 c0             	movzbl %al,%eax
  8035f4:	89 c2                	mov    %eax,%edx
  8035f6:	c1 e2 04             	shl    $0x4,%edx
  8035f9:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  8035ff:	8b 12                	mov    (%edx),%edx
  803601:	42                   	inc    %edx
  803602:	c1 e0 04             	shl    $0x4,%eax
  803605:	05 6c 50 90 00       	add    $0x90506c,%eax
  80360a:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  80360c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80360f:	8a 00                	mov    (%eax),%al
  803611:	3a 45 f7             	cmp    -0x9(%ebp),%al
  803614:	0f 87 08 ff ff ff    	ja     803522 <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  80361a:	8b 45 08             	mov    0x8(%ebp),%eax
  80361d:	eb 57                	jmp    803676 <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  80361f:	83 ec 0c             	sub    $0xc,%esp
  803622:	ff 75 0c             	pushl  0xc(%ebp)
  803625:	e8 aa f8 ff ff       	call   802ed4 <alloc_block>
  80362a:	83 c4 10             	add    $0x10,%esp
  80362d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  803630:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803634:	75 07                	jne    80363d <realloc_block+0x1b1>
  803636:	b8 00 00 00 00       	mov    $0x0,%eax
  80363b:	eb 39                	jmp    803676 <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  80363d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803640:	8a 00                	mov    (%eax),%al
  803642:	0f b6 c0             	movzbl %al,%eax
  803645:	ba 01 00 00 00       	mov    $0x1,%edx
  80364a:	88 c1                	mov    %al,%cl
  80364c:	d3 e2                	shl    %cl,%edx
  80364e:	89 d0                	mov    %edx,%eax
  803650:	83 e8 0a             	sub    $0xa,%eax
  803653:	83 ec 04             	sub    $0x4,%esp
  803656:	50                   	push   %eax
  803657:	ff 75 08             	pushl  0x8(%ebp)
  80365a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80365d:	e8 6c e0 ff ff       	call   8016ce <memcpy>
  803662:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  803665:	83 ec 0c             	sub    $0xc,%esp
  803668:	ff 75 08             	pushl  0x8(%ebp)
  80366b:	e8 ca fb ff ff       	call   80323a <free_block>
  803670:	83 c4 10             	add    $0x10,%esp
	return newVA;
  803673:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  803676:	c9                   	leave  
  803677:	c3                   	ret    

00803678 <__udivdi3>:
  803678:	55                   	push   %ebp
  803679:	57                   	push   %edi
  80367a:	56                   	push   %esi
  80367b:	53                   	push   %ebx
  80367c:	83 ec 1c             	sub    $0x1c,%esp
  80367f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803683:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803687:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80368b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80368f:	89 ca                	mov    %ecx,%edx
  803691:	89 f8                	mov    %edi,%eax
  803693:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803697:	85 f6                	test   %esi,%esi
  803699:	75 2d                	jne    8036c8 <__udivdi3+0x50>
  80369b:	39 cf                	cmp    %ecx,%edi
  80369d:	77 65                	ja     803704 <__udivdi3+0x8c>
  80369f:	89 fd                	mov    %edi,%ebp
  8036a1:	85 ff                	test   %edi,%edi
  8036a3:	75 0b                	jne    8036b0 <__udivdi3+0x38>
  8036a5:	b8 01 00 00 00       	mov    $0x1,%eax
  8036aa:	31 d2                	xor    %edx,%edx
  8036ac:	f7 f7                	div    %edi
  8036ae:	89 c5                	mov    %eax,%ebp
  8036b0:	31 d2                	xor    %edx,%edx
  8036b2:	89 c8                	mov    %ecx,%eax
  8036b4:	f7 f5                	div    %ebp
  8036b6:	89 c1                	mov    %eax,%ecx
  8036b8:	89 d8                	mov    %ebx,%eax
  8036ba:	f7 f5                	div    %ebp
  8036bc:	89 cf                	mov    %ecx,%edi
  8036be:	89 fa                	mov    %edi,%edx
  8036c0:	83 c4 1c             	add    $0x1c,%esp
  8036c3:	5b                   	pop    %ebx
  8036c4:	5e                   	pop    %esi
  8036c5:	5f                   	pop    %edi
  8036c6:	5d                   	pop    %ebp
  8036c7:	c3                   	ret    
  8036c8:	39 ce                	cmp    %ecx,%esi
  8036ca:	77 28                	ja     8036f4 <__udivdi3+0x7c>
  8036cc:	0f bd fe             	bsr    %esi,%edi
  8036cf:	83 f7 1f             	xor    $0x1f,%edi
  8036d2:	75 40                	jne    803714 <__udivdi3+0x9c>
  8036d4:	39 ce                	cmp    %ecx,%esi
  8036d6:	72 0a                	jb     8036e2 <__udivdi3+0x6a>
  8036d8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8036dc:	0f 87 9e 00 00 00    	ja     803780 <__udivdi3+0x108>
  8036e2:	b8 01 00 00 00       	mov    $0x1,%eax
  8036e7:	89 fa                	mov    %edi,%edx
  8036e9:	83 c4 1c             	add    $0x1c,%esp
  8036ec:	5b                   	pop    %ebx
  8036ed:	5e                   	pop    %esi
  8036ee:	5f                   	pop    %edi
  8036ef:	5d                   	pop    %ebp
  8036f0:	c3                   	ret    
  8036f1:	8d 76 00             	lea    0x0(%esi),%esi
  8036f4:	31 ff                	xor    %edi,%edi
  8036f6:	31 c0                	xor    %eax,%eax
  8036f8:	89 fa                	mov    %edi,%edx
  8036fa:	83 c4 1c             	add    $0x1c,%esp
  8036fd:	5b                   	pop    %ebx
  8036fe:	5e                   	pop    %esi
  8036ff:	5f                   	pop    %edi
  803700:	5d                   	pop    %ebp
  803701:	c3                   	ret    
  803702:	66 90                	xchg   %ax,%ax
  803704:	89 d8                	mov    %ebx,%eax
  803706:	f7 f7                	div    %edi
  803708:	31 ff                	xor    %edi,%edi
  80370a:	89 fa                	mov    %edi,%edx
  80370c:	83 c4 1c             	add    $0x1c,%esp
  80370f:	5b                   	pop    %ebx
  803710:	5e                   	pop    %esi
  803711:	5f                   	pop    %edi
  803712:	5d                   	pop    %ebp
  803713:	c3                   	ret    
  803714:	bd 20 00 00 00       	mov    $0x20,%ebp
  803719:	89 eb                	mov    %ebp,%ebx
  80371b:	29 fb                	sub    %edi,%ebx
  80371d:	89 f9                	mov    %edi,%ecx
  80371f:	d3 e6                	shl    %cl,%esi
  803721:	89 c5                	mov    %eax,%ebp
  803723:	88 d9                	mov    %bl,%cl
  803725:	d3 ed                	shr    %cl,%ebp
  803727:	89 e9                	mov    %ebp,%ecx
  803729:	09 f1                	or     %esi,%ecx
  80372b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80372f:	89 f9                	mov    %edi,%ecx
  803731:	d3 e0                	shl    %cl,%eax
  803733:	89 c5                	mov    %eax,%ebp
  803735:	89 d6                	mov    %edx,%esi
  803737:	88 d9                	mov    %bl,%cl
  803739:	d3 ee                	shr    %cl,%esi
  80373b:	89 f9                	mov    %edi,%ecx
  80373d:	d3 e2                	shl    %cl,%edx
  80373f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803743:	88 d9                	mov    %bl,%cl
  803745:	d3 e8                	shr    %cl,%eax
  803747:	09 c2                	or     %eax,%edx
  803749:	89 d0                	mov    %edx,%eax
  80374b:	89 f2                	mov    %esi,%edx
  80374d:	f7 74 24 0c          	divl   0xc(%esp)
  803751:	89 d6                	mov    %edx,%esi
  803753:	89 c3                	mov    %eax,%ebx
  803755:	f7 e5                	mul    %ebp
  803757:	39 d6                	cmp    %edx,%esi
  803759:	72 19                	jb     803774 <__udivdi3+0xfc>
  80375b:	74 0b                	je     803768 <__udivdi3+0xf0>
  80375d:	89 d8                	mov    %ebx,%eax
  80375f:	31 ff                	xor    %edi,%edi
  803761:	e9 58 ff ff ff       	jmp    8036be <__udivdi3+0x46>
  803766:	66 90                	xchg   %ax,%ax
  803768:	8b 54 24 08          	mov    0x8(%esp),%edx
  80376c:	89 f9                	mov    %edi,%ecx
  80376e:	d3 e2                	shl    %cl,%edx
  803770:	39 c2                	cmp    %eax,%edx
  803772:	73 e9                	jae    80375d <__udivdi3+0xe5>
  803774:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803777:	31 ff                	xor    %edi,%edi
  803779:	e9 40 ff ff ff       	jmp    8036be <__udivdi3+0x46>
  80377e:	66 90                	xchg   %ax,%ax
  803780:	31 c0                	xor    %eax,%eax
  803782:	e9 37 ff ff ff       	jmp    8036be <__udivdi3+0x46>
  803787:	90                   	nop

00803788 <__umoddi3>:
  803788:	55                   	push   %ebp
  803789:	57                   	push   %edi
  80378a:	56                   	push   %esi
  80378b:	53                   	push   %ebx
  80378c:	83 ec 1c             	sub    $0x1c,%esp
  80378f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803793:	8b 74 24 34          	mov    0x34(%esp),%esi
  803797:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80379b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80379f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8037a3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8037a7:	89 f3                	mov    %esi,%ebx
  8037a9:	89 fa                	mov    %edi,%edx
  8037ab:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8037af:	89 34 24             	mov    %esi,(%esp)
  8037b2:	85 c0                	test   %eax,%eax
  8037b4:	75 1a                	jne    8037d0 <__umoddi3+0x48>
  8037b6:	39 f7                	cmp    %esi,%edi
  8037b8:	0f 86 a2 00 00 00    	jbe    803860 <__umoddi3+0xd8>
  8037be:	89 c8                	mov    %ecx,%eax
  8037c0:	89 f2                	mov    %esi,%edx
  8037c2:	f7 f7                	div    %edi
  8037c4:	89 d0                	mov    %edx,%eax
  8037c6:	31 d2                	xor    %edx,%edx
  8037c8:	83 c4 1c             	add    $0x1c,%esp
  8037cb:	5b                   	pop    %ebx
  8037cc:	5e                   	pop    %esi
  8037cd:	5f                   	pop    %edi
  8037ce:	5d                   	pop    %ebp
  8037cf:	c3                   	ret    
  8037d0:	39 f0                	cmp    %esi,%eax
  8037d2:	0f 87 ac 00 00 00    	ja     803884 <__umoddi3+0xfc>
  8037d8:	0f bd e8             	bsr    %eax,%ebp
  8037db:	83 f5 1f             	xor    $0x1f,%ebp
  8037de:	0f 84 ac 00 00 00    	je     803890 <__umoddi3+0x108>
  8037e4:	bf 20 00 00 00       	mov    $0x20,%edi
  8037e9:	29 ef                	sub    %ebp,%edi
  8037eb:	89 fe                	mov    %edi,%esi
  8037ed:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8037f1:	89 e9                	mov    %ebp,%ecx
  8037f3:	d3 e0                	shl    %cl,%eax
  8037f5:	89 d7                	mov    %edx,%edi
  8037f7:	89 f1                	mov    %esi,%ecx
  8037f9:	d3 ef                	shr    %cl,%edi
  8037fb:	09 c7                	or     %eax,%edi
  8037fd:	89 e9                	mov    %ebp,%ecx
  8037ff:	d3 e2                	shl    %cl,%edx
  803801:	89 14 24             	mov    %edx,(%esp)
  803804:	89 d8                	mov    %ebx,%eax
  803806:	d3 e0                	shl    %cl,%eax
  803808:	89 c2                	mov    %eax,%edx
  80380a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80380e:	d3 e0                	shl    %cl,%eax
  803810:	89 44 24 04          	mov    %eax,0x4(%esp)
  803814:	8b 44 24 08          	mov    0x8(%esp),%eax
  803818:	89 f1                	mov    %esi,%ecx
  80381a:	d3 e8                	shr    %cl,%eax
  80381c:	09 d0                	or     %edx,%eax
  80381e:	d3 eb                	shr    %cl,%ebx
  803820:	89 da                	mov    %ebx,%edx
  803822:	f7 f7                	div    %edi
  803824:	89 d3                	mov    %edx,%ebx
  803826:	f7 24 24             	mull   (%esp)
  803829:	89 c6                	mov    %eax,%esi
  80382b:	89 d1                	mov    %edx,%ecx
  80382d:	39 d3                	cmp    %edx,%ebx
  80382f:	0f 82 87 00 00 00    	jb     8038bc <__umoddi3+0x134>
  803835:	0f 84 91 00 00 00    	je     8038cc <__umoddi3+0x144>
  80383b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80383f:	29 f2                	sub    %esi,%edx
  803841:	19 cb                	sbb    %ecx,%ebx
  803843:	89 d8                	mov    %ebx,%eax
  803845:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803849:	d3 e0                	shl    %cl,%eax
  80384b:	89 e9                	mov    %ebp,%ecx
  80384d:	d3 ea                	shr    %cl,%edx
  80384f:	09 d0                	or     %edx,%eax
  803851:	89 e9                	mov    %ebp,%ecx
  803853:	d3 eb                	shr    %cl,%ebx
  803855:	89 da                	mov    %ebx,%edx
  803857:	83 c4 1c             	add    $0x1c,%esp
  80385a:	5b                   	pop    %ebx
  80385b:	5e                   	pop    %esi
  80385c:	5f                   	pop    %edi
  80385d:	5d                   	pop    %ebp
  80385e:	c3                   	ret    
  80385f:	90                   	nop
  803860:	89 fd                	mov    %edi,%ebp
  803862:	85 ff                	test   %edi,%edi
  803864:	75 0b                	jne    803871 <__umoddi3+0xe9>
  803866:	b8 01 00 00 00       	mov    $0x1,%eax
  80386b:	31 d2                	xor    %edx,%edx
  80386d:	f7 f7                	div    %edi
  80386f:	89 c5                	mov    %eax,%ebp
  803871:	89 f0                	mov    %esi,%eax
  803873:	31 d2                	xor    %edx,%edx
  803875:	f7 f5                	div    %ebp
  803877:	89 c8                	mov    %ecx,%eax
  803879:	f7 f5                	div    %ebp
  80387b:	89 d0                	mov    %edx,%eax
  80387d:	e9 44 ff ff ff       	jmp    8037c6 <__umoddi3+0x3e>
  803882:	66 90                	xchg   %ax,%ax
  803884:	89 c8                	mov    %ecx,%eax
  803886:	89 f2                	mov    %esi,%edx
  803888:	83 c4 1c             	add    $0x1c,%esp
  80388b:	5b                   	pop    %ebx
  80388c:	5e                   	pop    %esi
  80388d:	5f                   	pop    %edi
  80388e:	5d                   	pop    %ebp
  80388f:	c3                   	ret    
  803890:	3b 04 24             	cmp    (%esp),%eax
  803893:	72 06                	jb     80389b <__umoddi3+0x113>
  803895:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803899:	77 0f                	ja     8038aa <__umoddi3+0x122>
  80389b:	89 f2                	mov    %esi,%edx
  80389d:	29 f9                	sub    %edi,%ecx
  80389f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8038a3:	89 14 24             	mov    %edx,(%esp)
  8038a6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8038aa:	8b 44 24 04          	mov    0x4(%esp),%eax
  8038ae:	8b 14 24             	mov    (%esp),%edx
  8038b1:	83 c4 1c             	add    $0x1c,%esp
  8038b4:	5b                   	pop    %ebx
  8038b5:	5e                   	pop    %esi
  8038b6:	5f                   	pop    %edi
  8038b7:	5d                   	pop    %ebp
  8038b8:	c3                   	ret    
  8038b9:	8d 76 00             	lea    0x0(%esi),%esi
  8038bc:	2b 04 24             	sub    (%esp),%eax
  8038bf:	19 fa                	sbb    %edi,%edx
  8038c1:	89 d1                	mov    %edx,%ecx
  8038c3:	89 c6                	mov    %eax,%esi
  8038c5:	e9 71 ff ff ff       	jmp    80383b <__umoddi3+0xb3>
  8038ca:	66 90                	xchg   %ax,%ax
  8038cc:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8038d0:	72 ea                	jb     8038bc <__umoddi3+0x134>
  8038d2:	89 d9                	mov    %ebx,%ecx
  8038d4:	e9 62 ff ff ff       	jmp    80383b <__umoddi3+0xb3>
