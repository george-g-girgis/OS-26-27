
obj/user/quicksort_leakage:     file format elf32-i386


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
  800031:	e8 ce 05 00 00       	call   800604 <libmain>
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
  800041:	e8 c1 28 00 00       	call   802907 <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 e0 38 80 00       	push   $0x8038e0
  80004e:	e8 fb 0a 00 00       	call   800b4e <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 e2 38 80 00       	push   $0x8038e2
  80005e:	e8 eb 0a 00 00       	call   800b4e <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   QUICK SORT    !!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 fb 38 80 00       	push   $0x8038fb
  80006e:	e8 db 0a 00 00       	call   800b4e <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 e2 38 80 00       	push   $0x8038e2
  80007e:	e8 cb 0a 00 00       	call   800b4e <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 e0 38 80 00       	push   $0x8038e0
  80008e:	e8 bb 0a 00 00       	call   800b4e <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp

			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 14 39 80 00       	push   $0x803914
  8000a5:	e8 7d 11 00 00       	call   801227 <readline>
  8000aa:	83 c4 10             	add    $0x10,%esp
			NumOfElements = strtol(Line, NULL, 10) ;
  8000ad:	83 ec 04             	sub    $0x4,%esp
  8000b0:	6a 0a                	push   $0xa
  8000b2:	6a 00                	push   $0x0
  8000b4:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  8000ba:	50                   	push   %eax
  8000bb:	e8 7e 17 00 00       	call   80183e <strtol>
  8000c0:	83 c4 10             	add    $0x10,%esp
  8000c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cprintf("Chose the initialization method:\n") ;
  8000c6:	83 ec 0c             	sub    $0xc,%esp
  8000c9:	68 34 39 80 00       	push   $0x803934
  8000ce:	e8 7b 0a 00 00       	call   800b4e <cprintf>
  8000d3:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000d6:	83 ec 0c             	sub    $0xc,%esp
  8000d9:	68 56 39 80 00       	push   $0x803956
  8000de:	e8 6b 0a 00 00       	call   800b4e <cprintf>
  8000e3:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	68 64 39 80 00       	push   $0x803964
  8000ee:	e8 5b 0a 00 00       	call   800b4e <cprintf>
  8000f3:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000f6:	83 ec 0c             	sub    $0xc,%esp
  8000f9:	68 73 39 80 00       	push   $0x803973
  8000fe:	e8 4b 0a 00 00       	call   800b4e <cprintf>
  800103:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  800106:	83 ec 0c             	sub    $0xc,%esp
  800109:	68 83 39 80 00       	push   $0x803983
  80010e:	e8 3b 0a 00 00       	call   800b4e <cprintf>
  800113:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  800116:	e8 c6 04 00 00       	call   8005e1 <getchar>
  80011b:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  80011e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800122:	83 ec 0c             	sub    $0xc,%esp
  800125:	50                   	push   %eax
  800126:	e8 97 04 00 00       	call   8005c2 <cputchar>
  80012b:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80012e:	83 ec 0c             	sub    $0xc,%esp
  800131:	6a 0a                	push   $0xa
  800133:	e8 8a 04 00 00       	call   8005c2 <cputchar>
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
  80014d:	e8 cf 27 00 00       	call   802921 <sys_unlock_cons>

		Elements = malloc(sizeof(int) * NumOfElements) ;
  800152:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800155:	c1 e0 02             	shl    $0x2,%eax
  800158:	83 ec 0c             	sub    $0xc,%esp
  80015b:	50                   	push   %eax
  80015c:	e8 93 1b 00 00       	call   801cf4 <malloc>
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
  800183:	e8 f5 02 00 00       	call   80047d <InitializeAscending>
  800188:	83 c4 10             	add    $0x10,%esp
			break ;
  80018b:	eb 37                	jmp    8001c4 <_main+0x18c>
		case 'b':
			InitializeDescending(Elements, NumOfElements);
  80018d:	83 ec 08             	sub    $0x8,%esp
  800190:	ff 75 f0             	pushl  -0x10(%ebp)
  800193:	ff 75 ec             	pushl  -0x14(%ebp)
  800196:	e8 13 03 00 00       	call   8004ae <InitializeDescending>
  80019b:	83 c4 10             	add    $0x10,%esp
			break ;
  80019e:	eb 24                	jmp    8001c4 <_main+0x18c>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  8001a0:	83 ec 08             	sub    $0x8,%esp
  8001a3:	ff 75 f0             	pushl  -0x10(%ebp)
  8001a6:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a9:	e8 35 03 00 00       	call   8004e3 <InitializeSemiRandom>
  8001ae:	83 c4 10             	add    $0x10,%esp
			break ;
  8001b1:	eb 11                	jmp    8001c4 <_main+0x18c>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  8001b3:	83 ec 08             	sub    $0x8,%esp
  8001b6:	ff 75 f0             	pushl  -0x10(%ebp)
  8001b9:	ff 75 ec             	pushl  -0x14(%ebp)
  8001bc:	e8 22 03 00 00       	call   8004e3 <InitializeSemiRandom>
  8001c1:	83 c4 10             	add    $0x10,%esp
		}

		QuickSort(Elements, NumOfElements);
  8001c4:	83 ec 08             	sub    $0x8,%esp
  8001c7:	ff 75 f0             	pushl  -0x10(%ebp)
  8001ca:	ff 75 ec             	pushl  -0x14(%ebp)
  8001cd:	e8 f0 00 00 00       	call   8002c2 <QuickSort>
  8001d2:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001d5:	e8 2d 27 00 00       	call   802907 <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001da:	83 ec 0c             	sub    $0xc,%esp
  8001dd:	68 8c 39 80 00       	push   $0x80398c
  8001e2:	e8 67 09 00 00       	call   800b4e <cprintf>
  8001e7:	83 c4 10             	add    $0x10,%esp
			//		PrintElements(Elements, NumOfElements);
		}
		sys_unlock_cons();
  8001ea:	e8 32 27 00 00       	call   802921 <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001ef:	83 ec 08             	sub    $0x8,%esp
  8001f2:	ff 75 f0             	pushl  -0x10(%ebp)
  8001f5:	ff 75 ec             	pushl  -0x14(%ebp)
  8001f8:	e8 d6 01 00 00       	call   8003d3 <CheckSorted>
  8001fd:	83 c4 10             	add    $0x10,%esp
  800200:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  800203:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800207:	75 14                	jne    80021d <_main+0x1e5>
  800209:	83 ec 04             	sub    $0x4,%esp
  80020c:	68 c0 39 80 00       	push   $0x8039c0
  800211:	6a 51                	push   $0x51
  800213:	68 e2 39 80 00       	push   $0x8039e2
  800218:	e8 63 06 00 00       	call   800880 <_panic>
		else
		{
			sys_lock_cons();
  80021d:	e8 e5 26 00 00       	call   802907 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800222:	83 ec 0c             	sub    $0xc,%esp
  800225:	68 fc 39 80 00       	push   $0x8039fc
  80022a:	e8 1f 09 00 00       	call   800b4e <cprintf>
  80022f:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800232:	83 ec 0c             	sub    $0xc,%esp
  800235:	68 30 3a 80 00       	push   $0x803a30
  80023a:	e8 0f 09 00 00       	call   800b4e <cprintf>
  80023f:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800242:	83 ec 0c             	sub    $0xc,%esp
  800245:	68 64 3a 80 00       	push   $0x803a64
  80024a:	e8 ff 08 00 00       	call   800b4e <cprintf>
  80024f:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800252:	e8 ca 26 00 00       	call   802921 <sys_unlock_cons>
		}

		sys_lock_cons();
  800257:	e8 ab 26 00 00       	call   802907 <sys_lock_cons>
		{
			Chose = 0 ;
  80025c:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800260:	eb 42                	jmp    8002a4 <_main+0x26c>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800262:	83 ec 0c             	sub    $0xc,%esp
  800265:	68 96 3a 80 00       	push   $0x803a96
  80026a:	e8 df 08 00 00       	call   800b4e <cprintf>
  80026f:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  800272:	e8 6a 03 00 00       	call   8005e1 <getchar>
  800277:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  80027a:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80027e:	83 ec 0c             	sub    $0xc,%esp
  800281:	50                   	push   %eax
  800282:	e8 3b 03 00 00       	call   8005c2 <cputchar>
  800287:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80028a:	83 ec 0c             	sub    $0xc,%esp
  80028d:	6a 0a                	push   $0xa
  80028f:	e8 2e 03 00 00       	call   8005c2 <cputchar>
  800294:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800297:	83 ec 0c             	sub    $0xc,%esp
  80029a:	6a 0a                	push   $0xa
  80029c:	e8 21 03 00 00       	call   8005c2 <cputchar>
  8002a1:	83 c4 10             	add    $0x10,%esp
		}

		sys_lock_cons();
		{
			Chose = 0 ;
			while (Chose != 'y' && Chose != 'n')
  8002a4:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002a8:	74 06                	je     8002b0 <_main+0x278>
  8002aa:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  8002ae:	75 b2                	jne    800262 <_main+0x22a>
				cputchar(Chose);
				cputchar('\n');
				cputchar('\n');
			}
		}
		sys_unlock_cons();
  8002b0:	e8 6c 26 00 00       	call   802921 <sys_unlock_cons>

	} while (Chose == 'y');
  8002b5:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002b9:	0f 84 82 fd ff ff    	je     800041 <_main+0x9>

}
  8002bf:	90                   	nop
  8002c0:	c9                   	leave  
  8002c1:	c3                   	ret    

008002c2 <QuickSort>:

///Quick sort
void QuickSort(int *Elements, int NumOfElements)
{
  8002c2:	55                   	push   %ebp
  8002c3:	89 e5                	mov    %esp,%ebp
  8002c5:	83 ec 08             	sub    $0x8,%esp
	QSort(Elements, NumOfElements, 0, NumOfElements-1) ;
  8002c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002cb:	48                   	dec    %eax
  8002cc:	50                   	push   %eax
  8002cd:	6a 00                	push   $0x0
  8002cf:	ff 75 0c             	pushl  0xc(%ebp)
  8002d2:	ff 75 08             	pushl  0x8(%ebp)
  8002d5:	e8 06 00 00 00       	call   8002e0 <QSort>
  8002da:	83 c4 10             	add    $0x10,%esp
}
  8002dd:	90                   	nop
  8002de:	c9                   	leave  
  8002df:	c3                   	ret    

008002e0 <QSort>:


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
  8002e0:	55                   	push   %ebp
  8002e1:	89 e5                	mov    %esp,%ebp
  8002e3:	83 ec 18             	sub    $0x18,%esp
	if (startIndex >= finalIndex) return;
  8002e6:	8b 45 10             	mov    0x10(%ebp),%eax
  8002e9:	3b 45 14             	cmp    0x14(%ebp),%eax
  8002ec:	0f 8d de 00 00 00    	jge    8003d0 <QSort+0xf0>

	int i = startIndex+1, j = finalIndex;
  8002f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8002f5:	40                   	inc    %eax
  8002f6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8002f9:	8b 45 14             	mov    0x14(%ebp),%eax
  8002fc:	89 45 f0             	mov    %eax,-0x10(%ebp)

	while (i <= j)
  8002ff:	e9 80 00 00 00       	jmp    800384 <QSort+0xa4>
	{
		while (i <= finalIndex && Elements[startIndex] >= Elements[i]) i++;
  800304:	ff 45 f4             	incl   -0xc(%ebp)
  800307:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80030a:	3b 45 14             	cmp    0x14(%ebp),%eax
  80030d:	7f 2b                	jg     80033a <QSort+0x5a>
  80030f:	8b 45 10             	mov    0x10(%ebp),%eax
  800312:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800319:	8b 45 08             	mov    0x8(%ebp),%eax
  80031c:	01 d0                	add    %edx,%eax
  80031e:	8b 10                	mov    (%eax),%edx
  800320:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800323:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80032a:	8b 45 08             	mov    0x8(%ebp),%eax
  80032d:	01 c8                	add    %ecx,%eax
  80032f:	8b 00                	mov    (%eax),%eax
  800331:	39 c2                	cmp    %eax,%edx
  800333:	7d cf                	jge    800304 <QSort+0x24>
		while (j > startIndex && Elements[startIndex] <= Elements[j]) j--;
  800335:	eb 03                	jmp    80033a <QSort+0x5a>
  800337:	ff 4d f0             	decl   -0x10(%ebp)
  80033a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80033d:	3b 45 10             	cmp    0x10(%ebp),%eax
  800340:	7e 26                	jle    800368 <QSort+0x88>
  800342:	8b 45 10             	mov    0x10(%ebp),%eax
  800345:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80034c:	8b 45 08             	mov    0x8(%ebp),%eax
  80034f:	01 d0                	add    %edx,%eax
  800351:	8b 10                	mov    (%eax),%edx
  800353:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800356:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80035d:	8b 45 08             	mov    0x8(%ebp),%eax
  800360:	01 c8                	add    %ecx,%eax
  800362:	8b 00                	mov    (%eax),%eax
  800364:	39 c2                	cmp    %eax,%edx
  800366:	7e cf                	jle    800337 <QSort+0x57>

		if (i <= j)
  800368:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80036b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80036e:	7f 14                	jg     800384 <QSort+0xa4>
		{
			Swap(Elements, i, j);
  800370:	83 ec 04             	sub    $0x4,%esp
  800373:	ff 75 f0             	pushl  -0x10(%ebp)
  800376:	ff 75 f4             	pushl  -0xc(%ebp)
  800379:	ff 75 08             	pushl  0x8(%ebp)
  80037c:	e8 a9 00 00 00       	call   80042a <Swap>
  800381:	83 c4 10             	add    $0x10,%esp
{
	if (startIndex >= finalIndex) return;

	int i = startIndex+1, j = finalIndex;

	while (i <= j)
  800384:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800387:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80038a:	0f 8e 77 ff ff ff    	jle    800307 <QSort+0x27>
		{
			Swap(Elements, i, j);
		}
	}

	Swap( Elements, startIndex, j);
  800390:	83 ec 04             	sub    $0x4,%esp
  800393:	ff 75 f0             	pushl  -0x10(%ebp)
  800396:	ff 75 10             	pushl  0x10(%ebp)
  800399:	ff 75 08             	pushl  0x8(%ebp)
  80039c:	e8 89 00 00 00       	call   80042a <Swap>
  8003a1:	83 c4 10             	add    $0x10,%esp

	QSort(Elements, NumOfElements, startIndex, j - 1);
  8003a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8003a7:	48                   	dec    %eax
  8003a8:	50                   	push   %eax
  8003a9:	ff 75 10             	pushl  0x10(%ebp)
  8003ac:	ff 75 0c             	pushl  0xc(%ebp)
  8003af:	ff 75 08             	pushl  0x8(%ebp)
  8003b2:	e8 29 ff ff ff       	call   8002e0 <QSort>
  8003b7:	83 c4 10             	add    $0x10,%esp
	QSort(Elements, NumOfElements, i, finalIndex);
  8003ba:	ff 75 14             	pushl  0x14(%ebp)
  8003bd:	ff 75 f4             	pushl  -0xc(%ebp)
  8003c0:	ff 75 0c             	pushl  0xc(%ebp)
  8003c3:	ff 75 08             	pushl  0x8(%ebp)
  8003c6:	e8 15 ff ff ff       	call   8002e0 <QSort>
  8003cb:	83 c4 10             	add    $0x10,%esp
  8003ce:	eb 01                	jmp    8003d1 <QSort+0xf1>
}


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
	if (startIndex >= finalIndex) return;
  8003d0:	90                   	nop
	QSort(Elements, NumOfElements, startIndex, j - 1);
	QSort(Elements, NumOfElements, i, finalIndex);

	//cprintf("qs,after sorting: start = %d, end = %d\n", startIndex, finalIndex);

}
  8003d1:	c9                   	leave  
  8003d2:	c3                   	ret    

008003d3 <CheckSorted>:

uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8003d3:	55                   	push   %ebp
  8003d4:	89 e5                	mov    %esp,%ebp
  8003d6:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8003d9:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8003e0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8003e7:	eb 33                	jmp    80041c <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8003e9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003ec:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8003f6:	01 d0                	add    %edx,%eax
  8003f8:	8b 10                	mov    (%eax),%edx
  8003fa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003fd:	40                   	inc    %eax
  8003fe:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800405:	8b 45 08             	mov    0x8(%ebp),%eax
  800408:	01 c8                	add    %ecx,%eax
  80040a:	8b 00                	mov    (%eax),%eax
  80040c:	39 c2                	cmp    %eax,%edx
  80040e:	7e 09                	jle    800419 <CheckSorted+0x46>
		{
			Sorted = 0 ;
  800410:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  800417:	eb 0c                	jmp    800425 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  800419:	ff 45 f8             	incl   -0x8(%ebp)
  80041c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80041f:	48                   	dec    %eax
  800420:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800423:	7f c4                	jg     8003e9 <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  800425:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800428:	c9                   	leave  
  800429:	c3                   	ret    

0080042a <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  80042a:	55                   	push   %ebp
  80042b:	89 e5                	mov    %esp,%ebp
  80042d:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800430:	8b 45 0c             	mov    0xc(%ebp),%eax
  800433:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80043a:	8b 45 08             	mov    0x8(%ebp),%eax
  80043d:	01 d0                	add    %edx,%eax
  80043f:	8b 00                	mov    (%eax),%eax
  800441:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800444:	8b 45 0c             	mov    0xc(%ebp),%eax
  800447:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80044e:	8b 45 08             	mov    0x8(%ebp),%eax
  800451:	01 c2                	add    %eax,%edx
  800453:	8b 45 10             	mov    0x10(%ebp),%eax
  800456:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80045d:	8b 45 08             	mov    0x8(%ebp),%eax
  800460:	01 c8                	add    %ecx,%eax
  800462:	8b 00                	mov    (%eax),%eax
  800464:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  800466:	8b 45 10             	mov    0x10(%ebp),%eax
  800469:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800470:	8b 45 08             	mov    0x8(%ebp),%eax
  800473:	01 c2                	add    %eax,%edx
  800475:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800478:	89 02                	mov    %eax,(%edx)
}
  80047a:	90                   	nop
  80047b:	c9                   	leave  
  80047c:	c3                   	ret    

0080047d <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  80047d:	55                   	push   %ebp
  80047e:	89 e5                	mov    %esp,%ebp
  800480:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800483:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80048a:	eb 17                	jmp    8004a3 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  80048c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80048f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800496:	8b 45 08             	mov    0x8(%ebp),%eax
  800499:	01 c2                	add    %eax,%edx
  80049b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80049e:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004a0:	ff 45 fc             	incl   -0x4(%ebp)
  8004a3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004a6:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004a9:	7c e1                	jl     80048c <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  8004ab:	90                   	nop
  8004ac:	c9                   	leave  
  8004ad:	c3                   	ret    

008004ae <InitializeDescending>:

void InitializeDescending(int *Elements, int NumOfElements)
{
  8004ae:	55                   	push   %ebp
  8004af:	89 e5                	mov    %esp,%ebp
  8004b1:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004b4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8004bb:	eb 1b                	jmp    8004d8 <InitializeDescending+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8004bd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004c0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ca:	01 c2                	add    %eax,%edx
  8004cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004cf:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8004d2:	48                   	dec    %eax
  8004d3:	89 02                	mov    %eax,(%edx)
}

void InitializeDescending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004d5:	ff 45 fc             	incl   -0x4(%ebp)
  8004d8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004db:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004de:	7c dd                	jl     8004bd <InitializeDescending+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8004e0:	90                   	nop
  8004e1:	c9                   	leave  
  8004e2:	c3                   	ret    

008004e3 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8004e3:	55                   	push   %ebp
  8004e4:	89 e5                	mov    %esp,%ebp
  8004e6:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8004e9:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8004ec:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8004f1:	f7 e9                	imul   %ecx
  8004f3:	c1 f9 1f             	sar    $0x1f,%ecx
  8004f6:	89 d0                	mov    %edx,%eax
  8004f8:	29 c8                	sub    %ecx,%eax
  8004fa:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8004fd:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  800501:	75 07                	jne    80050a <InitializeSemiRandom+0x27>
			Repetition = 3;
  800503:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  80050a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800511:	eb 1e                	jmp    800531 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  800513:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800516:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80051d:	8b 45 08             	mov    0x8(%ebp),%eax
  800520:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800523:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800526:	99                   	cltd   
  800527:	f7 7d f8             	idivl  -0x8(%ebp)
  80052a:	89 d0                	mov    %edx,%eax
  80052c:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
			Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  80052e:	ff 45 fc             	incl   -0x4(%ebp)
  800531:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800534:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800537:	7c da                	jl     800513 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  800539:	90                   	nop
  80053a:	c9                   	leave  
  80053b:	c3                   	ret    

0080053c <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  80053c:	55                   	push   %ebp
  80053d:	89 e5                	mov    %esp,%ebp
  80053f:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800542:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800549:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800550:	eb 42                	jmp    800594 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800552:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800555:	99                   	cltd   
  800556:	f7 7d f0             	idivl  -0x10(%ebp)
  800559:	89 d0                	mov    %edx,%eax
  80055b:	85 c0                	test   %eax,%eax
  80055d:	75 10                	jne    80056f <PrintElements+0x33>
			cprintf("\n");
  80055f:	83 ec 0c             	sub    $0xc,%esp
  800562:	68 e0 38 80 00       	push   $0x8038e0
  800567:	e8 e2 05 00 00       	call   800b4e <cprintf>
  80056c:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  80056f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800572:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800579:	8b 45 08             	mov    0x8(%ebp),%eax
  80057c:	01 d0                	add    %edx,%eax
  80057e:	8b 00                	mov    (%eax),%eax
  800580:	83 ec 08             	sub    $0x8,%esp
  800583:	50                   	push   %eax
  800584:	68 b4 3a 80 00       	push   $0x803ab4
  800589:	e8 c0 05 00 00       	call   800b4e <cprintf>
  80058e:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800591:	ff 45 f4             	incl   -0xc(%ebp)
  800594:	8b 45 0c             	mov    0xc(%ebp),%eax
  800597:	48                   	dec    %eax
  800598:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80059b:	7f b5                	jg     800552 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  80059d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005a0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005aa:	01 d0                	add    %edx,%eax
  8005ac:	8b 00                	mov    (%eax),%eax
  8005ae:	83 ec 08             	sub    $0x8,%esp
  8005b1:	50                   	push   %eax
  8005b2:	68 b9 3a 80 00       	push   $0x803ab9
  8005b7:	e8 92 05 00 00       	call   800b4e <cprintf>
  8005bc:	83 c4 10             	add    $0x10,%esp

}
  8005bf:	90                   	nop
  8005c0:	c9                   	leave  
  8005c1:	c3                   	ret    

008005c2 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8005c2:	55                   	push   %ebp
  8005c3:	89 e5                	mov    %esp,%ebp
  8005c5:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8005c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005cb:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8005ce:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8005d2:	83 ec 0c             	sub    $0xc,%esp
  8005d5:	50                   	push   %eax
  8005d6:	e8 74 24 00 00       	call   802a4f <sys_cputc>
  8005db:	83 c4 10             	add    $0x10,%esp
}
  8005de:	90                   	nop
  8005df:	c9                   	leave  
  8005e0:	c3                   	ret    

008005e1 <getchar>:


int
getchar(void)
{
  8005e1:	55                   	push   %ebp
  8005e2:	89 e5                	mov    %esp,%ebp
  8005e4:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8005e7:	e8 02 23 00 00       	call   8028ee <sys_cgetc>
  8005ec:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8005ef:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8005f3:	74 f2                	je     8005e7 <getchar+0x6>
	return c;
  8005f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8005f8:	c9                   	leave  
  8005f9:	c3                   	ret    

008005fa <iscons>:

int iscons(int fdnum)
{
  8005fa:	55                   	push   %ebp
  8005fb:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  8005fd:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800602:	5d                   	pop    %ebp
  800603:	c3                   	ret    

00800604 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800604:	55                   	push   %ebp
  800605:	89 e5                	mov    %esp,%ebp
  800607:	57                   	push   %edi
  800608:	56                   	push   %esi
  800609:	53                   	push   %ebx
  80060a:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800610:	e8 6a 25 00 00       	call   802b7f <sys_getenvindex>
  800615:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800618:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80061b:	89 d0                	mov    %edx,%eax
  80061d:	c1 e0 03             	shl    $0x3,%eax
  800620:	01 d0                	add    %edx,%eax
  800622:	c1 e0 05             	shl    $0x5,%eax
  800625:	01 d0                	add    %edx,%eax
  800627:	c1 e0 04             	shl    $0x4,%eax
  80062a:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80062f:	a3 24 50 80 00       	mov    %eax,0x805024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800634:	a1 24 50 80 00       	mov    0x805024,%eax
  800639:	8a 40 10             	mov    0x10(%eax),%al
  80063c:	84 c0                	test   %al,%al
  80063e:	74 0d                	je     80064d <libmain+0x49>
		binaryname = myEnv->prog_name;
  800640:	a1 24 50 80 00       	mov    0x805024,%eax
  800645:	83 c0 10             	add    $0x10,%eax
  800648:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80064d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800651:	7e 0a                	jle    80065d <libmain+0x59>
		binaryname = argv[0];
  800653:	8b 45 0c             	mov    0xc(%ebp),%eax
  800656:	8b 00                	mov    (%eax),%eax
  800658:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  80065d:	83 ec 08             	sub    $0x8,%esp
  800660:	ff 75 0c             	pushl  0xc(%ebp)
  800663:	ff 75 08             	pushl  0x8(%ebp)
  800666:	e8 cd f9 ff ff       	call   800038 <_main>
  80066b:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80066e:	a1 00 50 80 00       	mov    0x805000,%eax
  800673:	85 c0                	test   %eax,%eax
  800675:	0f 84 d3 01 00 00    	je     80084e <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80067b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800681:	bb 3b 3c 80 00       	mov    $0x803c3b,%ebx
  800686:	ba 0e 00 00 00       	mov    $0xe,%edx
  80068b:	89 c7                	mov    %eax,%edi
  80068d:	89 de                	mov    %ebx,%esi
  80068f:	89 d1                	mov    %edx,%ecx
  800691:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800693:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800699:	b9 56 00 00 00       	mov    $0x56,%ecx
  80069e:	b0 00                	mov    $0x0,%al
  8006a0:	89 d7                	mov    %edx,%edi
  8006a2:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8006a4:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8006ab:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8006ae:	83 ec 08             	sub    $0x8,%esp
  8006b1:	50                   	push   %eax
  8006b2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8006b8:	50                   	push   %eax
  8006b9:	e8 c1 26 00 00       	call   802d7f <sys_utilities>
  8006be:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8006c1:	e8 41 22 00 00       	call   802907 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8006c6:	83 ec 0c             	sub    $0xc,%esp
  8006c9:	68 d8 3a 80 00       	push   $0x803ad8
  8006ce:	e8 7b 04 00 00       	call   800b4e <cprintf>
  8006d3:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006d6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006d9:	85 c0                	test   %eax,%eax
  8006db:	74 58                	je     800735 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006dd:	e8 bb 26 00 00       	call   802d9d <sys_get_optimal_num_faults>
  8006e2:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006e5:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006eb:	bb 9f 3c 80 00       	mov    $0x803c9f,%ebx
  8006f0:	ba 11 00 00 00       	mov    $0x11,%edx
  8006f5:	89 c7                	mov    %eax,%edi
  8006f7:	89 de                	mov    %ebx,%esi
  8006f9:	89 d1                	mov    %edx,%ecx
  8006fb:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8006fd:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800700:	b9 53 00 00 00       	mov    $0x53,%ecx
  800705:	b0 00                	mov    $0x0,%al
  800707:	89 d7                	mov    %edx,%edi
  800709:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80070b:	83 ec 08             	sub    $0x8,%esp
  80070e:	ff 75 dc             	pushl  -0x24(%ebp)
  800711:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800717:	50                   	push   %eax
  800718:	e8 62 26 00 00       	call   802d7f <sys_utilities>
  80071d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800720:	83 ec 08             	sub    $0x8,%esp
  800723:	ff 75 dc             	pushl  -0x24(%ebp)
  800726:	68 00 3b 80 00       	push   $0x803b00
  80072b:	e8 1e 04 00 00       	call   800b4e <cprintf>
  800730:	83 c4 10             	add    $0x10,%esp
  800733:	eb 59                	jmp    80078e <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800735:	a1 24 50 80 00       	mov    0x805024,%eax
  80073a:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800740:	a1 24 50 80 00       	mov    0x805024,%eax
  800745:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80074b:	83 ec 04             	sub    $0x4,%esp
  80074e:	52                   	push   %edx
  80074f:	50                   	push   %eax
  800750:	68 24 3b 80 00       	push   $0x803b24
  800755:	e8 f4 03 00 00       	call   800b4e <cprintf>
  80075a:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80075d:	a1 24 50 80 00       	mov    0x805024,%eax
  800762:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800768:	a1 24 50 80 00       	mov    0x805024,%eax
  80076d:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800773:	a1 24 50 80 00       	mov    0x805024,%eax
  800778:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80077e:	51                   	push   %ecx
  80077f:	52                   	push   %edx
  800780:	50                   	push   %eax
  800781:	68 50 3b 80 00       	push   $0x803b50
  800786:	e8 c3 03 00 00       	call   800b4e <cprintf>
  80078b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80078e:	a1 24 50 80 00       	mov    0x805024,%eax
  800793:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800799:	83 ec 08             	sub    $0x8,%esp
  80079c:	50                   	push   %eax
  80079d:	68 ad 3b 80 00       	push   $0x803bad
  8007a2:	e8 a7 03 00 00       	call   800b4e <cprintf>
  8007a7:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8007aa:	83 ec 0c             	sub    $0xc,%esp
  8007ad:	68 c6 3b 80 00       	push   $0x803bc6
  8007b2:	e8 97 03 00 00       	call   800b4e <cprintf>
  8007b7:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007ba:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8007c1:	eb 28                	jmp    8007eb <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8007c3:	a1 24 50 80 00       	mov    0x805024,%eax
  8007c8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8007cb:	81 c2 74 04 00 00    	add    $0x474,%edx
  8007d1:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8007d4:	83 ec 04             	sub    $0x4,%esp
  8007d7:	50                   	push   %eax
  8007d8:	ff 75 e4             	pushl  -0x1c(%ebp)
  8007db:	68 e2 3b 80 00       	push   $0x803be2
  8007e0:	e8 69 03 00 00       	call   800b4e <cprintf>
  8007e5:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007e8:	ff 45 e4             	incl   -0x1c(%ebp)
  8007eb:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8007ef:	7e d2                	jle    8007c3 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8007f1:	83 ec 0c             	sub    $0xc,%esp
  8007f4:	68 f1 3b 80 00       	push   $0x803bf1
  8007f9:	e8 50 03 00 00       	call   800b4e <cprintf>
  8007fe:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800801:	a1 24 50 80 00       	mov    0x805024,%eax
  800806:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80080c:	83 ec 08             	sub    $0x8,%esp
  80080f:	50                   	push   %eax
  800810:	68 f8 3b 80 00       	push   $0x803bf8
  800815:	e8 34 03 00 00       	call   800b4e <cprintf>
  80081a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80081d:	a1 24 50 80 00       	mov    0x805024,%eax
  800822:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800828:	83 ec 08             	sub    $0x8,%esp
  80082b:	50                   	push   %eax
  80082c:	68 18 3c 80 00       	push   $0x803c18
  800831:	e8 18 03 00 00       	call   800b4e <cprintf>
  800836:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800839:	83 ec 0c             	sub    $0xc,%esp
  80083c:	68 d8 3a 80 00       	push   $0x803ad8
  800841:	e8 08 03 00 00       	call   800b4e <cprintf>
  800846:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800849:	e8 d3 20 00 00       	call   802921 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80084e:	e8 1f 00 00 00       	call   800872 <exit>
}
  800853:	90                   	nop
  800854:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800857:	5b                   	pop    %ebx
  800858:	5e                   	pop    %esi
  800859:	5f                   	pop    %edi
  80085a:	5d                   	pop    %ebp
  80085b:	c3                   	ret    

0080085c <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80085c:	55                   	push   %ebp
  80085d:	89 e5                	mov    %esp,%ebp
  80085f:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800862:	83 ec 0c             	sub    $0xc,%esp
  800865:	6a 00                	push   $0x0
  800867:	e8 df 22 00 00       	call   802b4b <sys_destroy_env>
  80086c:	83 c4 10             	add    $0x10,%esp
}
  80086f:	90                   	nop
  800870:	c9                   	leave  
  800871:	c3                   	ret    

00800872 <exit>:

void
exit(void)
{
  800872:	55                   	push   %ebp
  800873:	89 e5                	mov    %esp,%ebp
  800875:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800878:	e8 34 23 00 00       	call   802bb1 <sys_exit_env>
}
  80087d:	90                   	nop
  80087e:	c9                   	leave  
  80087f:	c3                   	ret    

00800880 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800880:	55                   	push   %ebp
  800881:	89 e5                	mov    %esp,%ebp
  800883:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800886:	8d 45 10             	lea    0x10(%ebp),%eax
  800889:	83 c0 04             	add    $0x4,%eax
  80088c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80088f:	a1 28 51 90 00       	mov    0x905128,%eax
  800894:	85 c0                	test   %eax,%eax
  800896:	74 16                	je     8008ae <_panic+0x2e>
		cprintf("%s: ", argv0);
  800898:	a1 28 51 90 00       	mov    0x905128,%eax
  80089d:	83 ec 08             	sub    $0x8,%esp
  8008a0:	50                   	push   %eax
  8008a1:	68 04 3d 80 00       	push   $0x803d04
  8008a6:	e8 a3 02 00 00       	call   800b4e <cprintf>
  8008ab:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8008ae:	a1 04 50 80 00       	mov    0x805004,%eax
  8008b3:	83 ec 0c             	sub    $0xc,%esp
  8008b6:	ff 75 0c             	pushl  0xc(%ebp)
  8008b9:	ff 75 08             	pushl  0x8(%ebp)
  8008bc:	50                   	push   %eax
  8008bd:	68 0c 3d 80 00       	push   $0x803d0c
  8008c2:	6a 74                	push   $0x74
  8008c4:	e8 b2 02 00 00       	call   800b7b <cprintf_colored>
  8008c9:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8008cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8008cf:	83 ec 08             	sub    $0x8,%esp
  8008d2:	ff 75 f4             	pushl  -0xc(%ebp)
  8008d5:	50                   	push   %eax
  8008d6:	e8 04 02 00 00       	call   800adf <vcprintf>
  8008db:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008de:	83 ec 08             	sub    $0x8,%esp
  8008e1:	6a 00                	push   $0x0
  8008e3:	68 34 3d 80 00       	push   $0x803d34
  8008e8:	e8 f2 01 00 00       	call   800adf <vcprintf>
  8008ed:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8008f0:	e8 7d ff ff ff       	call   800872 <exit>

	// should not return here
	while (1) ;
  8008f5:	eb fe                	jmp    8008f5 <_panic+0x75>

008008f7 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8008f7:	55                   	push   %ebp
  8008f8:	89 e5                	mov    %esp,%ebp
  8008fa:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8008fd:	a1 24 50 80 00       	mov    0x805024,%eax
  800902:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800908:	8b 45 0c             	mov    0xc(%ebp),%eax
  80090b:	39 c2                	cmp    %eax,%edx
  80090d:	74 14                	je     800923 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80090f:	83 ec 04             	sub    $0x4,%esp
  800912:	68 38 3d 80 00       	push   $0x803d38
  800917:	6a 26                	push   $0x26
  800919:	68 84 3d 80 00       	push   $0x803d84
  80091e:	e8 5d ff ff ff       	call   800880 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800923:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80092a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800931:	e9 c5 00 00 00       	jmp    8009fb <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800936:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800939:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800940:	8b 45 08             	mov    0x8(%ebp),%eax
  800943:	01 d0                	add    %edx,%eax
  800945:	8b 00                	mov    (%eax),%eax
  800947:	85 c0                	test   %eax,%eax
  800949:	75 08                	jne    800953 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80094b:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80094e:	e9 a5 00 00 00       	jmp    8009f8 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800953:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80095a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800961:	eb 69                	jmp    8009cc <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800963:	a1 24 50 80 00       	mov    0x805024,%eax
  800968:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80096e:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800971:	89 d0                	mov    %edx,%eax
  800973:	01 c0                	add    %eax,%eax
  800975:	01 d0                	add    %edx,%eax
  800977:	c1 e0 03             	shl    $0x3,%eax
  80097a:	01 c8                	add    %ecx,%eax
  80097c:	8a 40 04             	mov    0x4(%eax),%al
  80097f:	84 c0                	test   %al,%al
  800981:	75 46                	jne    8009c9 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800983:	a1 24 50 80 00       	mov    0x805024,%eax
  800988:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80098e:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800991:	89 d0                	mov    %edx,%eax
  800993:	01 c0                	add    %eax,%eax
  800995:	01 d0                	add    %edx,%eax
  800997:	c1 e0 03             	shl    $0x3,%eax
  80099a:	01 c8                	add    %ecx,%eax
  80099c:	8b 00                	mov    (%eax),%eax
  80099e:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8009a1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8009a4:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8009a9:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8009ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009ae:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8009b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b8:	01 c8                	add    %ecx,%eax
  8009ba:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8009bc:	39 c2                	cmp    %eax,%edx
  8009be:	75 09                	jne    8009c9 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8009c0:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8009c7:	eb 15                	jmp    8009de <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009c9:	ff 45 e8             	incl   -0x18(%ebp)
  8009cc:	a1 24 50 80 00       	mov    0x805024,%eax
  8009d1:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8009d7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009da:	39 c2                	cmp    %eax,%edx
  8009dc:	77 85                	ja     800963 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009de:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009e2:	75 14                	jne    8009f8 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009e4:	83 ec 04             	sub    $0x4,%esp
  8009e7:	68 90 3d 80 00       	push   $0x803d90
  8009ec:	6a 3a                	push   $0x3a
  8009ee:	68 84 3d 80 00       	push   $0x803d84
  8009f3:	e8 88 fe ff ff       	call   800880 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8009f8:	ff 45 f0             	incl   -0x10(%ebp)
  8009fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009fe:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800a01:	0f 8c 2f ff ff ff    	jl     800936 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800a07:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a0e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800a15:	eb 26                	jmp    800a3d <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800a17:	a1 24 50 80 00       	mov    0x805024,%eax
  800a1c:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800a22:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a25:	89 d0                	mov    %edx,%eax
  800a27:	01 c0                	add    %eax,%eax
  800a29:	01 d0                	add    %edx,%eax
  800a2b:	c1 e0 03             	shl    $0x3,%eax
  800a2e:	01 c8                	add    %ecx,%eax
  800a30:	8a 40 04             	mov    0x4(%eax),%al
  800a33:	3c 01                	cmp    $0x1,%al
  800a35:	75 03                	jne    800a3a <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800a37:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a3a:	ff 45 e0             	incl   -0x20(%ebp)
  800a3d:	a1 24 50 80 00       	mov    0x805024,%eax
  800a42:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a48:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a4b:	39 c2                	cmp    %eax,%edx
  800a4d:	77 c8                	ja     800a17 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a4f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a52:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a55:	74 14                	je     800a6b <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a57:	83 ec 04             	sub    $0x4,%esp
  800a5a:	68 e4 3d 80 00       	push   $0x803de4
  800a5f:	6a 44                	push   $0x44
  800a61:	68 84 3d 80 00       	push   $0x803d84
  800a66:	e8 15 fe ff ff       	call   800880 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a6b:	90                   	nop
  800a6c:	c9                   	leave  
  800a6d:	c3                   	ret    

00800a6e <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a6e:	55                   	push   %ebp
  800a6f:	89 e5                	mov    %esp,%ebp
  800a71:	53                   	push   %ebx
  800a72:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a75:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a78:	8b 00                	mov    (%eax),%eax
  800a7a:	8d 48 01             	lea    0x1(%eax),%ecx
  800a7d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a80:	89 0a                	mov    %ecx,(%edx)
  800a82:	8b 55 08             	mov    0x8(%ebp),%edx
  800a85:	88 d1                	mov    %dl,%cl
  800a87:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a8a:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a8e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a91:	8b 00                	mov    (%eax),%eax
  800a93:	3d ff 00 00 00       	cmp    $0xff,%eax
  800a98:	75 30                	jne    800aca <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800a9a:	8b 15 2c 51 90 00    	mov    0x90512c,%edx
  800aa0:	a0 40 50 90 00       	mov    0x905040,%al
  800aa5:	0f b6 c0             	movzbl %al,%eax
  800aa8:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800aab:	8b 09                	mov    (%ecx),%ecx
  800aad:	89 cb                	mov    %ecx,%ebx
  800aaf:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ab2:	83 c1 08             	add    $0x8,%ecx
  800ab5:	52                   	push   %edx
  800ab6:	50                   	push   %eax
  800ab7:	53                   	push   %ebx
  800ab8:	51                   	push   %ecx
  800ab9:	e8 05 1e 00 00       	call   8028c3 <sys_cputs>
  800abe:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800ac1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ac4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800aca:	8b 45 0c             	mov    0xc(%ebp),%eax
  800acd:	8b 40 04             	mov    0x4(%eax),%eax
  800ad0:	8d 50 01             	lea    0x1(%eax),%edx
  800ad3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ad6:	89 50 04             	mov    %edx,0x4(%eax)
}
  800ad9:	90                   	nop
  800ada:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800add:	c9                   	leave  
  800ade:	c3                   	ret    

00800adf <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800adf:	55                   	push   %ebp
  800ae0:	89 e5                	mov    %esp,%ebp
  800ae2:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800ae8:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800aef:	00 00 00 
	b.cnt = 0;
  800af2:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800af9:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800afc:	ff 75 0c             	pushl  0xc(%ebp)
  800aff:	ff 75 08             	pushl  0x8(%ebp)
  800b02:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b08:	50                   	push   %eax
  800b09:	68 6e 0a 80 00       	push   $0x800a6e
  800b0e:	e8 5a 02 00 00       	call   800d6d <vprintfmt>
  800b13:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800b16:	8b 15 2c 51 90 00    	mov    0x90512c,%edx
  800b1c:	a0 40 50 90 00       	mov    0x905040,%al
  800b21:	0f b6 c0             	movzbl %al,%eax
  800b24:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800b2a:	52                   	push   %edx
  800b2b:	50                   	push   %eax
  800b2c:	51                   	push   %ecx
  800b2d:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b33:	83 c0 08             	add    $0x8,%eax
  800b36:	50                   	push   %eax
  800b37:	e8 87 1d 00 00       	call   8028c3 <sys_cputs>
  800b3c:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b3f:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
	return b.cnt;
  800b46:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b4c:	c9                   	leave  
  800b4d:	c3                   	ret    

00800b4e <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b4e:	55                   	push   %ebp
  800b4f:	89 e5                	mov    %esp,%ebp
  800b51:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b54:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	va_start(ap, fmt);
  800b5b:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b5e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b61:	8b 45 08             	mov    0x8(%ebp),%eax
  800b64:	83 ec 08             	sub    $0x8,%esp
  800b67:	ff 75 f4             	pushl  -0xc(%ebp)
  800b6a:	50                   	push   %eax
  800b6b:	e8 6f ff ff ff       	call   800adf <vcprintf>
  800b70:	83 c4 10             	add    $0x10,%esp
  800b73:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b76:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b79:	c9                   	leave  
  800b7a:	c3                   	ret    

00800b7b <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b7b:	55                   	push   %ebp
  800b7c:	89 e5                	mov    %esp,%ebp
  800b7e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b81:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b88:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8b:	c1 e0 08             	shl    $0x8,%eax
  800b8e:	a3 2c 51 90 00       	mov    %eax,0x90512c
	va_start(ap, fmt);
  800b93:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b96:	83 c0 04             	add    $0x4,%eax
  800b99:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b9c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b9f:	83 ec 08             	sub    $0x8,%esp
  800ba2:	ff 75 f4             	pushl  -0xc(%ebp)
  800ba5:	50                   	push   %eax
  800ba6:	e8 34 ff ff ff       	call   800adf <vcprintf>
  800bab:	83 c4 10             	add    $0x10,%esp
  800bae:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800bb1:	c7 05 2c 51 90 00 00 	movl   $0x700,0x90512c
  800bb8:	07 00 00 

	return cnt;
  800bbb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bbe:	c9                   	leave  
  800bbf:	c3                   	ret    

00800bc0 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800bc0:	55                   	push   %ebp
  800bc1:	89 e5                	mov    %esp,%ebp
  800bc3:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800bc6:	e8 3c 1d 00 00       	call   802907 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800bcb:	8d 45 0c             	lea    0xc(%ebp),%eax
  800bce:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800bd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd4:	83 ec 08             	sub    $0x8,%esp
  800bd7:	ff 75 f4             	pushl  -0xc(%ebp)
  800bda:	50                   	push   %eax
  800bdb:	e8 ff fe ff ff       	call   800adf <vcprintf>
  800be0:	83 c4 10             	add    $0x10,%esp
  800be3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800be6:	e8 36 1d 00 00       	call   802921 <sys_unlock_cons>
	return cnt;
  800beb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bee:	c9                   	leave  
  800bef:	c3                   	ret    

00800bf0 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800bf0:	55                   	push   %ebp
  800bf1:	89 e5                	mov    %esp,%ebp
  800bf3:	53                   	push   %ebx
  800bf4:	83 ec 14             	sub    $0x14,%esp
  800bf7:	8b 45 10             	mov    0x10(%ebp),%eax
  800bfa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bfd:	8b 45 14             	mov    0x14(%ebp),%eax
  800c00:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800c03:	8b 45 18             	mov    0x18(%ebp),%eax
  800c06:	ba 00 00 00 00       	mov    $0x0,%edx
  800c0b:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c0e:	77 55                	ja     800c65 <printnum+0x75>
  800c10:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c13:	72 05                	jb     800c1a <printnum+0x2a>
  800c15:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800c18:	77 4b                	ja     800c65 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800c1a:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800c1d:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800c20:	8b 45 18             	mov    0x18(%ebp),%eax
  800c23:	ba 00 00 00 00       	mov    $0x0,%edx
  800c28:	52                   	push   %edx
  800c29:	50                   	push   %eax
  800c2a:	ff 75 f4             	pushl  -0xc(%ebp)
  800c2d:	ff 75 f0             	pushl  -0x10(%ebp)
  800c30:	e8 37 2a 00 00       	call   80366c <__udivdi3>
  800c35:	83 c4 10             	add    $0x10,%esp
  800c38:	83 ec 04             	sub    $0x4,%esp
  800c3b:	ff 75 20             	pushl  0x20(%ebp)
  800c3e:	53                   	push   %ebx
  800c3f:	ff 75 18             	pushl  0x18(%ebp)
  800c42:	52                   	push   %edx
  800c43:	50                   	push   %eax
  800c44:	ff 75 0c             	pushl  0xc(%ebp)
  800c47:	ff 75 08             	pushl  0x8(%ebp)
  800c4a:	e8 a1 ff ff ff       	call   800bf0 <printnum>
  800c4f:	83 c4 20             	add    $0x20,%esp
  800c52:	eb 1a                	jmp    800c6e <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c54:	83 ec 08             	sub    $0x8,%esp
  800c57:	ff 75 0c             	pushl  0xc(%ebp)
  800c5a:	ff 75 20             	pushl  0x20(%ebp)
  800c5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c60:	ff d0                	call   *%eax
  800c62:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c65:	ff 4d 1c             	decl   0x1c(%ebp)
  800c68:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c6c:	7f e6                	jg     800c54 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c6e:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c71:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c76:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c79:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c7c:	53                   	push   %ebx
  800c7d:	51                   	push   %ecx
  800c7e:	52                   	push   %edx
  800c7f:	50                   	push   %eax
  800c80:	e8 f7 2a 00 00       	call   80377c <__umoddi3>
  800c85:	83 c4 10             	add    $0x10,%esp
  800c88:	05 54 40 80 00       	add    $0x804054,%eax
  800c8d:	8a 00                	mov    (%eax),%al
  800c8f:	0f be c0             	movsbl %al,%eax
  800c92:	83 ec 08             	sub    $0x8,%esp
  800c95:	ff 75 0c             	pushl  0xc(%ebp)
  800c98:	50                   	push   %eax
  800c99:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9c:	ff d0                	call   *%eax
  800c9e:	83 c4 10             	add    $0x10,%esp
}
  800ca1:	90                   	nop
  800ca2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ca5:	c9                   	leave  
  800ca6:	c3                   	ret    

00800ca7 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800ca7:	55                   	push   %ebp
  800ca8:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800caa:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800cae:	7e 1c                	jle    800ccc <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800cb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb3:	8b 00                	mov    (%eax),%eax
  800cb5:	8d 50 08             	lea    0x8(%eax),%edx
  800cb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800cbb:	89 10                	mov    %edx,(%eax)
  800cbd:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc0:	8b 00                	mov    (%eax),%eax
  800cc2:	83 e8 08             	sub    $0x8,%eax
  800cc5:	8b 50 04             	mov    0x4(%eax),%edx
  800cc8:	8b 00                	mov    (%eax),%eax
  800cca:	eb 40                	jmp    800d0c <getuint+0x65>
	else if (lflag)
  800ccc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cd0:	74 1e                	je     800cf0 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800cd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd5:	8b 00                	mov    (%eax),%eax
  800cd7:	8d 50 04             	lea    0x4(%eax),%edx
  800cda:	8b 45 08             	mov    0x8(%ebp),%eax
  800cdd:	89 10                	mov    %edx,(%eax)
  800cdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce2:	8b 00                	mov    (%eax),%eax
  800ce4:	83 e8 04             	sub    $0x4,%eax
  800ce7:	8b 00                	mov    (%eax),%eax
  800ce9:	ba 00 00 00 00       	mov    $0x0,%edx
  800cee:	eb 1c                	jmp    800d0c <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800cf0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf3:	8b 00                	mov    (%eax),%eax
  800cf5:	8d 50 04             	lea    0x4(%eax),%edx
  800cf8:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfb:	89 10                	mov    %edx,(%eax)
  800cfd:	8b 45 08             	mov    0x8(%ebp),%eax
  800d00:	8b 00                	mov    (%eax),%eax
  800d02:	83 e8 04             	sub    $0x4,%eax
  800d05:	8b 00                	mov    (%eax),%eax
  800d07:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800d0c:	5d                   	pop    %ebp
  800d0d:	c3                   	ret    

00800d0e <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800d0e:	55                   	push   %ebp
  800d0f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800d11:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800d15:	7e 1c                	jle    800d33 <getint+0x25>
		return va_arg(*ap, long long);
  800d17:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1a:	8b 00                	mov    (%eax),%eax
  800d1c:	8d 50 08             	lea    0x8(%eax),%edx
  800d1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d22:	89 10                	mov    %edx,(%eax)
  800d24:	8b 45 08             	mov    0x8(%ebp),%eax
  800d27:	8b 00                	mov    (%eax),%eax
  800d29:	83 e8 08             	sub    $0x8,%eax
  800d2c:	8b 50 04             	mov    0x4(%eax),%edx
  800d2f:	8b 00                	mov    (%eax),%eax
  800d31:	eb 38                	jmp    800d6b <getint+0x5d>
	else if (lflag)
  800d33:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d37:	74 1a                	je     800d53 <getint+0x45>
		return va_arg(*ap, long);
  800d39:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3c:	8b 00                	mov    (%eax),%eax
  800d3e:	8d 50 04             	lea    0x4(%eax),%edx
  800d41:	8b 45 08             	mov    0x8(%ebp),%eax
  800d44:	89 10                	mov    %edx,(%eax)
  800d46:	8b 45 08             	mov    0x8(%ebp),%eax
  800d49:	8b 00                	mov    (%eax),%eax
  800d4b:	83 e8 04             	sub    $0x4,%eax
  800d4e:	8b 00                	mov    (%eax),%eax
  800d50:	99                   	cltd   
  800d51:	eb 18                	jmp    800d6b <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d53:	8b 45 08             	mov    0x8(%ebp),%eax
  800d56:	8b 00                	mov    (%eax),%eax
  800d58:	8d 50 04             	lea    0x4(%eax),%edx
  800d5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5e:	89 10                	mov    %edx,(%eax)
  800d60:	8b 45 08             	mov    0x8(%ebp),%eax
  800d63:	8b 00                	mov    (%eax),%eax
  800d65:	83 e8 04             	sub    $0x4,%eax
  800d68:	8b 00                	mov    (%eax),%eax
  800d6a:	99                   	cltd   
}
  800d6b:	5d                   	pop    %ebp
  800d6c:	c3                   	ret    

00800d6d <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d6d:	55                   	push   %ebp
  800d6e:	89 e5                	mov    %esp,%ebp
  800d70:	56                   	push   %esi
  800d71:	53                   	push   %ebx
  800d72:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d75:	eb 17                	jmp    800d8e <vprintfmt+0x21>
			if (ch == '\0')
  800d77:	85 db                	test   %ebx,%ebx
  800d79:	0f 84 c1 03 00 00    	je     801140 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d7f:	83 ec 08             	sub    $0x8,%esp
  800d82:	ff 75 0c             	pushl  0xc(%ebp)
  800d85:	53                   	push   %ebx
  800d86:	8b 45 08             	mov    0x8(%ebp),%eax
  800d89:	ff d0                	call   *%eax
  800d8b:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d8e:	8b 45 10             	mov    0x10(%ebp),%eax
  800d91:	8d 50 01             	lea    0x1(%eax),%edx
  800d94:	89 55 10             	mov    %edx,0x10(%ebp)
  800d97:	8a 00                	mov    (%eax),%al
  800d99:	0f b6 d8             	movzbl %al,%ebx
  800d9c:	83 fb 25             	cmp    $0x25,%ebx
  800d9f:	75 d6                	jne    800d77 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800da1:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800da5:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800dac:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800db3:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800dba:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800dc1:	8b 45 10             	mov    0x10(%ebp),%eax
  800dc4:	8d 50 01             	lea    0x1(%eax),%edx
  800dc7:	89 55 10             	mov    %edx,0x10(%ebp)
  800dca:	8a 00                	mov    (%eax),%al
  800dcc:	0f b6 d8             	movzbl %al,%ebx
  800dcf:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800dd2:	83 f8 5b             	cmp    $0x5b,%eax
  800dd5:	0f 87 3d 03 00 00    	ja     801118 <vprintfmt+0x3ab>
  800ddb:	8b 04 85 78 40 80 00 	mov    0x804078(,%eax,4),%eax
  800de2:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800de4:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800de8:	eb d7                	jmp    800dc1 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800dea:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800dee:	eb d1                	jmp    800dc1 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800df0:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800df7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800dfa:	89 d0                	mov    %edx,%eax
  800dfc:	c1 e0 02             	shl    $0x2,%eax
  800dff:	01 d0                	add    %edx,%eax
  800e01:	01 c0                	add    %eax,%eax
  800e03:	01 d8                	add    %ebx,%eax
  800e05:	83 e8 30             	sub    $0x30,%eax
  800e08:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800e0b:	8b 45 10             	mov    0x10(%ebp),%eax
  800e0e:	8a 00                	mov    (%eax),%al
  800e10:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800e13:	83 fb 2f             	cmp    $0x2f,%ebx
  800e16:	7e 3e                	jle    800e56 <vprintfmt+0xe9>
  800e18:	83 fb 39             	cmp    $0x39,%ebx
  800e1b:	7f 39                	jg     800e56 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800e1d:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800e20:	eb d5                	jmp    800df7 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800e22:	8b 45 14             	mov    0x14(%ebp),%eax
  800e25:	83 c0 04             	add    $0x4,%eax
  800e28:	89 45 14             	mov    %eax,0x14(%ebp)
  800e2b:	8b 45 14             	mov    0x14(%ebp),%eax
  800e2e:	83 e8 04             	sub    $0x4,%eax
  800e31:	8b 00                	mov    (%eax),%eax
  800e33:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800e36:	eb 1f                	jmp    800e57 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800e38:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e3c:	79 83                	jns    800dc1 <vprintfmt+0x54>
				width = 0;
  800e3e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800e45:	e9 77 ff ff ff       	jmp    800dc1 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e4a:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e51:	e9 6b ff ff ff       	jmp    800dc1 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e56:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e57:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e5b:	0f 89 60 ff ff ff    	jns    800dc1 <vprintfmt+0x54>
				width = precision, precision = -1;
  800e61:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e64:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e67:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e6e:	e9 4e ff ff ff       	jmp    800dc1 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e73:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e76:	e9 46 ff ff ff       	jmp    800dc1 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e7b:	8b 45 14             	mov    0x14(%ebp),%eax
  800e7e:	83 c0 04             	add    $0x4,%eax
  800e81:	89 45 14             	mov    %eax,0x14(%ebp)
  800e84:	8b 45 14             	mov    0x14(%ebp),%eax
  800e87:	83 e8 04             	sub    $0x4,%eax
  800e8a:	8b 00                	mov    (%eax),%eax
  800e8c:	83 ec 08             	sub    $0x8,%esp
  800e8f:	ff 75 0c             	pushl  0xc(%ebp)
  800e92:	50                   	push   %eax
  800e93:	8b 45 08             	mov    0x8(%ebp),%eax
  800e96:	ff d0                	call   *%eax
  800e98:	83 c4 10             	add    $0x10,%esp
			break;
  800e9b:	e9 9b 02 00 00       	jmp    80113b <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800ea0:	8b 45 14             	mov    0x14(%ebp),%eax
  800ea3:	83 c0 04             	add    $0x4,%eax
  800ea6:	89 45 14             	mov    %eax,0x14(%ebp)
  800ea9:	8b 45 14             	mov    0x14(%ebp),%eax
  800eac:	83 e8 04             	sub    $0x4,%eax
  800eaf:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800eb1:	85 db                	test   %ebx,%ebx
  800eb3:	79 02                	jns    800eb7 <vprintfmt+0x14a>
				err = -err;
  800eb5:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800eb7:	83 fb 64             	cmp    $0x64,%ebx
  800eba:	7f 0b                	jg     800ec7 <vprintfmt+0x15a>
  800ebc:	8b 34 9d c0 3e 80 00 	mov    0x803ec0(,%ebx,4),%esi
  800ec3:	85 f6                	test   %esi,%esi
  800ec5:	75 19                	jne    800ee0 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800ec7:	53                   	push   %ebx
  800ec8:	68 65 40 80 00       	push   $0x804065
  800ecd:	ff 75 0c             	pushl  0xc(%ebp)
  800ed0:	ff 75 08             	pushl  0x8(%ebp)
  800ed3:	e8 70 02 00 00       	call   801148 <printfmt>
  800ed8:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800edb:	e9 5b 02 00 00       	jmp    80113b <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ee0:	56                   	push   %esi
  800ee1:	68 6e 40 80 00       	push   $0x80406e
  800ee6:	ff 75 0c             	pushl  0xc(%ebp)
  800ee9:	ff 75 08             	pushl  0x8(%ebp)
  800eec:	e8 57 02 00 00       	call   801148 <printfmt>
  800ef1:	83 c4 10             	add    $0x10,%esp
			break;
  800ef4:	e9 42 02 00 00       	jmp    80113b <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800ef9:	8b 45 14             	mov    0x14(%ebp),%eax
  800efc:	83 c0 04             	add    $0x4,%eax
  800eff:	89 45 14             	mov    %eax,0x14(%ebp)
  800f02:	8b 45 14             	mov    0x14(%ebp),%eax
  800f05:	83 e8 04             	sub    $0x4,%eax
  800f08:	8b 30                	mov    (%eax),%esi
  800f0a:	85 f6                	test   %esi,%esi
  800f0c:	75 05                	jne    800f13 <vprintfmt+0x1a6>
				p = "(null)";
  800f0e:	be 71 40 80 00       	mov    $0x804071,%esi
			if (width > 0 && padc != '-')
  800f13:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f17:	7e 6d                	jle    800f86 <vprintfmt+0x219>
  800f19:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800f1d:	74 67                	je     800f86 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800f1f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f22:	83 ec 08             	sub    $0x8,%esp
  800f25:	50                   	push   %eax
  800f26:	56                   	push   %esi
  800f27:	e8 26 05 00 00       	call   801452 <strnlen>
  800f2c:	83 c4 10             	add    $0x10,%esp
  800f2f:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800f32:	eb 16                	jmp    800f4a <vprintfmt+0x1dd>
					putch(padc, putdat);
  800f34:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800f38:	83 ec 08             	sub    $0x8,%esp
  800f3b:	ff 75 0c             	pushl  0xc(%ebp)
  800f3e:	50                   	push   %eax
  800f3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f42:	ff d0                	call   *%eax
  800f44:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f47:	ff 4d e4             	decl   -0x1c(%ebp)
  800f4a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f4e:	7f e4                	jg     800f34 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f50:	eb 34                	jmp    800f86 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f52:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f56:	74 1c                	je     800f74 <vprintfmt+0x207>
  800f58:	83 fb 1f             	cmp    $0x1f,%ebx
  800f5b:	7e 05                	jle    800f62 <vprintfmt+0x1f5>
  800f5d:	83 fb 7e             	cmp    $0x7e,%ebx
  800f60:	7e 12                	jle    800f74 <vprintfmt+0x207>
					putch('?', putdat);
  800f62:	83 ec 08             	sub    $0x8,%esp
  800f65:	ff 75 0c             	pushl  0xc(%ebp)
  800f68:	6a 3f                	push   $0x3f
  800f6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6d:	ff d0                	call   *%eax
  800f6f:	83 c4 10             	add    $0x10,%esp
  800f72:	eb 0f                	jmp    800f83 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f74:	83 ec 08             	sub    $0x8,%esp
  800f77:	ff 75 0c             	pushl  0xc(%ebp)
  800f7a:	53                   	push   %ebx
  800f7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7e:	ff d0                	call   *%eax
  800f80:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f83:	ff 4d e4             	decl   -0x1c(%ebp)
  800f86:	89 f0                	mov    %esi,%eax
  800f88:	8d 70 01             	lea    0x1(%eax),%esi
  800f8b:	8a 00                	mov    (%eax),%al
  800f8d:	0f be d8             	movsbl %al,%ebx
  800f90:	85 db                	test   %ebx,%ebx
  800f92:	74 24                	je     800fb8 <vprintfmt+0x24b>
  800f94:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f98:	78 b8                	js     800f52 <vprintfmt+0x1e5>
  800f9a:	ff 4d e0             	decl   -0x20(%ebp)
  800f9d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800fa1:	79 af                	jns    800f52 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800fa3:	eb 13                	jmp    800fb8 <vprintfmt+0x24b>
				putch(' ', putdat);
  800fa5:	83 ec 08             	sub    $0x8,%esp
  800fa8:	ff 75 0c             	pushl  0xc(%ebp)
  800fab:	6a 20                	push   $0x20
  800fad:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb0:	ff d0                	call   *%eax
  800fb2:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800fb5:	ff 4d e4             	decl   -0x1c(%ebp)
  800fb8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fbc:	7f e7                	jg     800fa5 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800fbe:	e9 78 01 00 00       	jmp    80113b <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800fc3:	83 ec 08             	sub    $0x8,%esp
  800fc6:	ff 75 e8             	pushl  -0x18(%ebp)
  800fc9:	8d 45 14             	lea    0x14(%ebp),%eax
  800fcc:	50                   	push   %eax
  800fcd:	e8 3c fd ff ff       	call   800d0e <getint>
  800fd2:	83 c4 10             	add    $0x10,%esp
  800fd5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fd8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800fdb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fde:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fe1:	85 d2                	test   %edx,%edx
  800fe3:	79 23                	jns    801008 <vprintfmt+0x29b>
				putch('-', putdat);
  800fe5:	83 ec 08             	sub    $0x8,%esp
  800fe8:	ff 75 0c             	pushl  0xc(%ebp)
  800feb:	6a 2d                	push   $0x2d
  800fed:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff0:	ff d0                	call   *%eax
  800ff2:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800ff5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ff8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ffb:	f7 d8                	neg    %eax
  800ffd:	83 d2 00             	adc    $0x0,%edx
  801000:	f7 da                	neg    %edx
  801002:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801005:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801008:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80100f:	e9 bc 00 00 00       	jmp    8010d0 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801014:	83 ec 08             	sub    $0x8,%esp
  801017:	ff 75 e8             	pushl  -0x18(%ebp)
  80101a:	8d 45 14             	lea    0x14(%ebp),%eax
  80101d:	50                   	push   %eax
  80101e:	e8 84 fc ff ff       	call   800ca7 <getuint>
  801023:	83 c4 10             	add    $0x10,%esp
  801026:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801029:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80102c:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801033:	e9 98 00 00 00       	jmp    8010d0 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801038:	83 ec 08             	sub    $0x8,%esp
  80103b:	ff 75 0c             	pushl  0xc(%ebp)
  80103e:	6a 58                	push   $0x58
  801040:	8b 45 08             	mov    0x8(%ebp),%eax
  801043:	ff d0                	call   *%eax
  801045:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801048:	83 ec 08             	sub    $0x8,%esp
  80104b:	ff 75 0c             	pushl  0xc(%ebp)
  80104e:	6a 58                	push   $0x58
  801050:	8b 45 08             	mov    0x8(%ebp),%eax
  801053:	ff d0                	call   *%eax
  801055:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801058:	83 ec 08             	sub    $0x8,%esp
  80105b:	ff 75 0c             	pushl  0xc(%ebp)
  80105e:	6a 58                	push   $0x58
  801060:	8b 45 08             	mov    0x8(%ebp),%eax
  801063:	ff d0                	call   *%eax
  801065:	83 c4 10             	add    $0x10,%esp
			break;
  801068:	e9 ce 00 00 00       	jmp    80113b <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80106d:	83 ec 08             	sub    $0x8,%esp
  801070:	ff 75 0c             	pushl  0xc(%ebp)
  801073:	6a 30                	push   $0x30
  801075:	8b 45 08             	mov    0x8(%ebp),%eax
  801078:	ff d0                	call   *%eax
  80107a:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80107d:	83 ec 08             	sub    $0x8,%esp
  801080:	ff 75 0c             	pushl  0xc(%ebp)
  801083:	6a 78                	push   $0x78
  801085:	8b 45 08             	mov    0x8(%ebp),%eax
  801088:	ff d0                	call   *%eax
  80108a:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80108d:	8b 45 14             	mov    0x14(%ebp),%eax
  801090:	83 c0 04             	add    $0x4,%eax
  801093:	89 45 14             	mov    %eax,0x14(%ebp)
  801096:	8b 45 14             	mov    0x14(%ebp),%eax
  801099:	83 e8 04             	sub    $0x4,%eax
  80109c:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80109e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010a1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8010a8:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8010af:	eb 1f                	jmp    8010d0 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8010b1:	83 ec 08             	sub    $0x8,%esp
  8010b4:	ff 75 e8             	pushl  -0x18(%ebp)
  8010b7:	8d 45 14             	lea    0x14(%ebp),%eax
  8010ba:	50                   	push   %eax
  8010bb:	e8 e7 fb ff ff       	call   800ca7 <getuint>
  8010c0:	83 c4 10             	add    $0x10,%esp
  8010c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010c6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8010c9:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8010d0:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8010d4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8010d7:	83 ec 04             	sub    $0x4,%esp
  8010da:	52                   	push   %edx
  8010db:	ff 75 e4             	pushl  -0x1c(%ebp)
  8010de:	50                   	push   %eax
  8010df:	ff 75 f4             	pushl  -0xc(%ebp)
  8010e2:	ff 75 f0             	pushl  -0x10(%ebp)
  8010e5:	ff 75 0c             	pushl  0xc(%ebp)
  8010e8:	ff 75 08             	pushl  0x8(%ebp)
  8010eb:	e8 00 fb ff ff       	call   800bf0 <printnum>
  8010f0:	83 c4 20             	add    $0x20,%esp
			break;
  8010f3:	eb 46                	jmp    80113b <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8010f5:	83 ec 08             	sub    $0x8,%esp
  8010f8:	ff 75 0c             	pushl  0xc(%ebp)
  8010fb:	53                   	push   %ebx
  8010fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ff:	ff d0                	call   *%eax
  801101:	83 c4 10             	add    $0x10,%esp
			break;
  801104:	eb 35                	jmp    80113b <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801106:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
			break;
  80110d:	eb 2c                	jmp    80113b <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80110f:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
			break;
  801116:	eb 23                	jmp    80113b <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801118:	83 ec 08             	sub    $0x8,%esp
  80111b:	ff 75 0c             	pushl  0xc(%ebp)
  80111e:	6a 25                	push   $0x25
  801120:	8b 45 08             	mov    0x8(%ebp),%eax
  801123:	ff d0                	call   *%eax
  801125:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801128:	ff 4d 10             	decl   0x10(%ebp)
  80112b:	eb 03                	jmp    801130 <vprintfmt+0x3c3>
  80112d:	ff 4d 10             	decl   0x10(%ebp)
  801130:	8b 45 10             	mov    0x10(%ebp),%eax
  801133:	48                   	dec    %eax
  801134:	8a 00                	mov    (%eax),%al
  801136:	3c 25                	cmp    $0x25,%al
  801138:	75 f3                	jne    80112d <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80113a:	90                   	nop
		}
	}
  80113b:	e9 35 fc ff ff       	jmp    800d75 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801140:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801141:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801144:	5b                   	pop    %ebx
  801145:	5e                   	pop    %esi
  801146:	5d                   	pop    %ebp
  801147:	c3                   	ret    

00801148 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801148:	55                   	push   %ebp
  801149:	89 e5                	mov    %esp,%ebp
  80114b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80114e:	8d 45 10             	lea    0x10(%ebp),%eax
  801151:	83 c0 04             	add    $0x4,%eax
  801154:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801157:	8b 45 10             	mov    0x10(%ebp),%eax
  80115a:	ff 75 f4             	pushl  -0xc(%ebp)
  80115d:	50                   	push   %eax
  80115e:	ff 75 0c             	pushl  0xc(%ebp)
  801161:	ff 75 08             	pushl  0x8(%ebp)
  801164:	e8 04 fc ff ff       	call   800d6d <vprintfmt>
  801169:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80116c:	90                   	nop
  80116d:	c9                   	leave  
  80116e:	c3                   	ret    

0080116f <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80116f:	55                   	push   %ebp
  801170:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801172:	8b 45 0c             	mov    0xc(%ebp),%eax
  801175:	8b 40 08             	mov    0x8(%eax),%eax
  801178:	8d 50 01             	lea    0x1(%eax),%edx
  80117b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80117e:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801181:	8b 45 0c             	mov    0xc(%ebp),%eax
  801184:	8b 10                	mov    (%eax),%edx
  801186:	8b 45 0c             	mov    0xc(%ebp),%eax
  801189:	8b 40 04             	mov    0x4(%eax),%eax
  80118c:	39 c2                	cmp    %eax,%edx
  80118e:	73 12                	jae    8011a2 <sprintputch+0x33>
		*b->buf++ = ch;
  801190:	8b 45 0c             	mov    0xc(%ebp),%eax
  801193:	8b 00                	mov    (%eax),%eax
  801195:	8d 48 01             	lea    0x1(%eax),%ecx
  801198:	8b 55 0c             	mov    0xc(%ebp),%edx
  80119b:	89 0a                	mov    %ecx,(%edx)
  80119d:	8b 55 08             	mov    0x8(%ebp),%edx
  8011a0:	88 10                	mov    %dl,(%eax)
}
  8011a2:	90                   	nop
  8011a3:	5d                   	pop    %ebp
  8011a4:	c3                   	ret    

008011a5 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8011a5:	55                   	push   %ebp
  8011a6:	89 e5                	mov    %esp,%ebp
  8011a8:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8011ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ae:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8011b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011b4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ba:	01 d0                	add    %edx,%eax
  8011bc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011bf:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8011c6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8011ca:	74 06                	je     8011d2 <vsnprintf+0x2d>
  8011cc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011d0:	7f 07                	jg     8011d9 <vsnprintf+0x34>
		return -E_INVAL;
  8011d2:	b8 03 00 00 00       	mov    $0x3,%eax
  8011d7:	eb 20                	jmp    8011f9 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8011d9:	ff 75 14             	pushl  0x14(%ebp)
  8011dc:	ff 75 10             	pushl  0x10(%ebp)
  8011df:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8011e2:	50                   	push   %eax
  8011e3:	68 6f 11 80 00       	push   $0x80116f
  8011e8:	e8 80 fb ff ff       	call   800d6d <vprintfmt>
  8011ed:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8011f0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011f3:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8011f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8011f9:	c9                   	leave  
  8011fa:	c3                   	ret    

008011fb <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8011fb:	55                   	push   %ebp
  8011fc:	89 e5                	mov    %esp,%ebp
  8011fe:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801201:	8d 45 10             	lea    0x10(%ebp),%eax
  801204:	83 c0 04             	add    $0x4,%eax
  801207:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80120a:	8b 45 10             	mov    0x10(%ebp),%eax
  80120d:	ff 75 f4             	pushl  -0xc(%ebp)
  801210:	50                   	push   %eax
  801211:	ff 75 0c             	pushl  0xc(%ebp)
  801214:	ff 75 08             	pushl  0x8(%ebp)
  801217:	e8 89 ff ff ff       	call   8011a5 <vsnprintf>
  80121c:	83 c4 10             	add    $0x10,%esp
  80121f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801222:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801225:	c9                   	leave  
  801226:	c3                   	ret    

00801227 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  801227:	55                   	push   %ebp
  801228:	89 e5                	mov    %esp,%ebp
  80122a:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  80122d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801231:	74 13                	je     801246 <readline+0x1f>
		cprintf("%s", prompt);
  801233:	83 ec 08             	sub    $0x8,%esp
  801236:	ff 75 08             	pushl  0x8(%ebp)
  801239:	68 e8 41 80 00       	push   $0x8041e8
  80123e:	e8 0b f9 ff ff       	call   800b4e <cprintf>
  801243:	83 c4 10             	add    $0x10,%esp

	i = 0;
  801246:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  80124d:	83 ec 0c             	sub    $0xc,%esp
  801250:	6a 00                	push   $0x0
  801252:	e8 a3 f3 ff ff       	call   8005fa <iscons>
  801257:	83 c4 10             	add    $0x10,%esp
  80125a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  80125d:	e8 7f f3 ff ff       	call   8005e1 <getchar>
  801262:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  801265:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801269:	79 22                	jns    80128d <readline+0x66>
			if (c != -E_EOF)
  80126b:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  80126f:	0f 84 ad 00 00 00    	je     801322 <readline+0xfb>
				cprintf("read error: %e\n", c);
  801275:	83 ec 08             	sub    $0x8,%esp
  801278:	ff 75 ec             	pushl  -0x14(%ebp)
  80127b:	68 eb 41 80 00       	push   $0x8041eb
  801280:	e8 c9 f8 ff ff       	call   800b4e <cprintf>
  801285:	83 c4 10             	add    $0x10,%esp
			break;
  801288:	e9 95 00 00 00       	jmp    801322 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  80128d:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801291:	7e 34                	jle    8012c7 <readline+0xa0>
  801293:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  80129a:	7f 2b                	jg     8012c7 <readline+0xa0>
			if (echoing)
  80129c:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8012a0:	74 0e                	je     8012b0 <readline+0x89>
				cputchar(c);
  8012a2:	83 ec 0c             	sub    $0xc,%esp
  8012a5:	ff 75 ec             	pushl  -0x14(%ebp)
  8012a8:	e8 15 f3 ff ff       	call   8005c2 <cputchar>
  8012ad:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  8012b0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012b3:	8d 50 01             	lea    0x1(%eax),%edx
  8012b6:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8012b9:	89 c2                	mov    %eax,%edx
  8012bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012be:	01 d0                	add    %edx,%eax
  8012c0:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012c3:	88 10                	mov    %dl,(%eax)
  8012c5:	eb 56                	jmp    80131d <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  8012c7:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8012cb:	75 1f                	jne    8012ec <readline+0xc5>
  8012cd:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8012d1:	7e 19                	jle    8012ec <readline+0xc5>
			if (echoing)
  8012d3:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8012d7:	74 0e                	je     8012e7 <readline+0xc0>
				cputchar(c);
  8012d9:	83 ec 0c             	sub    $0xc,%esp
  8012dc:	ff 75 ec             	pushl  -0x14(%ebp)
  8012df:	e8 de f2 ff ff       	call   8005c2 <cputchar>
  8012e4:	83 c4 10             	add    $0x10,%esp

			i--;
  8012e7:	ff 4d f4             	decl   -0xc(%ebp)
  8012ea:	eb 31                	jmp    80131d <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  8012ec:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8012f0:	74 0a                	je     8012fc <readline+0xd5>
  8012f2:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8012f6:	0f 85 61 ff ff ff    	jne    80125d <readline+0x36>
			if (echoing)
  8012fc:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801300:	74 0e                	je     801310 <readline+0xe9>
				cputchar(c);
  801302:	83 ec 0c             	sub    $0xc,%esp
  801305:	ff 75 ec             	pushl  -0x14(%ebp)
  801308:	e8 b5 f2 ff ff       	call   8005c2 <cputchar>
  80130d:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  801310:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801313:	8b 45 0c             	mov    0xc(%ebp),%eax
  801316:	01 d0                	add    %edx,%eax
  801318:	c6 00 00             	movb   $0x0,(%eax)
			break;
  80131b:	eb 06                	jmp    801323 <readline+0xfc>
		}
	}
  80131d:	e9 3b ff ff ff       	jmp    80125d <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  801322:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  801323:	90                   	nop
  801324:	c9                   	leave  
  801325:	c3                   	ret    

00801326 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  801326:	55                   	push   %ebp
  801327:	89 e5                	mov    %esp,%ebp
  801329:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  80132c:	e8 d6 15 00 00       	call   802907 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  801331:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801335:	74 13                	je     80134a <atomic_readline+0x24>
			cprintf("%s", prompt);
  801337:	83 ec 08             	sub    $0x8,%esp
  80133a:	ff 75 08             	pushl  0x8(%ebp)
  80133d:	68 e8 41 80 00       	push   $0x8041e8
  801342:	e8 07 f8 ff ff       	call   800b4e <cprintf>
  801347:	83 c4 10             	add    $0x10,%esp

		i = 0;
  80134a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  801351:	83 ec 0c             	sub    $0xc,%esp
  801354:	6a 00                	push   $0x0
  801356:	e8 9f f2 ff ff       	call   8005fa <iscons>
  80135b:	83 c4 10             	add    $0x10,%esp
  80135e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  801361:	e8 7b f2 ff ff       	call   8005e1 <getchar>
  801366:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  801369:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80136d:	79 22                	jns    801391 <atomic_readline+0x6b>
				if (c != -E_EOF)
  80136f:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801373:	0f 84 ad 00 00 00    	je     801426 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  801379:	83 ec 08             	sub    $0x8,%esp
  80137c:	ff 75 ec             	pushl  -0x14(%ebp)
  80137f:	68 eb 41 80 00       	push   $0x8041eb
  801384:	e8 c5 f7 ff ff       	call   800b4e <cprintf>
  801389:	83 c4 10             	add    $0x10,%esp
				break;
  80138c:	e9 95 00 00 00       	jmp    801426 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  801391:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801395:	7e 34                	jle    8013cb <atomic_readline+0xa5>
  801397:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  80139e:	7f 2b                	jg     8013cb <atomic_readline+0xa5>
				if (echoing)
  8013a0:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013a4:	74 0e                	je     8013b4 <atomic_readline+0x8e>
					cputchar(c);
  8013a6:	83 ec 0c             	sub    $0xc,%esp
  8013a9:	ff 75 ec             	pushl  -0x14(%ebp)
  8013ac:	e8 11 f2 ff ff       	call   8005c2 <cputchar>
  8013b1:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  8013b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013b7:	8d 50 01             	lea    0x1(%eax),%edx
  8013ba:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8013bd:	89 c2                	mov    %eax,%edx
  8013bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c2:	01 d0                	add    %edx,%eax
  8013c4:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8013c7:	88 10                	mov    %dl,(%eax)
  8013c9:	eb 56                	jmp    801421 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  8013cb:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8013cf:	75 1f                	jne    8013f0 <atomic_readline+0xca>
  8013d1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8013d5:	7e 19                	jle    8013f0 <atomic_readline+0xca>
				if (echoing)
  8013d7:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013db:	74 0e                	je     8013eb <atomic_readline+0xc5>
					cputchar(c);
  8013dd:	83 ec 0c             	sub    $0xc,%esp
  8013e0:	ff 75 ec             	pushl  -0x14(%ebp)
  8013e3:	e8 da f1 ff ff       	call   8005c2 <cputchar>
  8013e8:	83 c4 10             	add    $0x10,%esp
				i--;
  8013eb:	ff 4d f4             	decl   -0xc(%ebp)
  8013ee:	eb 31                	jmp    801421 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  8013f0:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8013f4:	74 0a                	je     801400 <atomic_readline+0xda>
  8013f6:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8013fa:	0f 85 61 ff ff ff    	jne    801361 <atomic_readline+0x3b>
				if (echoing)
  801400:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801404:	74 0e                	je     801414 <atomic_readline+0xee>
					cputchar(c);
  801406:	83 ec 0c             	sub    $0xc,%esp
  801409:	ff 75 ec             	pushl  -0x14(%ebp)
  80140c:	e8 b1 f1 ff ff       	call   8005c2 <cputchar>
  801411:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  801414:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801417:	8b 45 0c             	mov    0xc(%ebp),%eax
  80141a:	01 d0                	add    %edx,%eax
  80141c:	c6 00 00             	movb   $0x0,(%eax)
				break;
  80141f:	eb 06                	jmp    801427 <atomic_readline+0x101>
			}
		}
  801421:	e9 3b ff ff ff       	jmp    801361 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  801426:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  801427:	e8 f5 14 00 00       	call   802921 <sys_unlock_cons>
}
  80142c:	90                   	nop
  80142d:	c9                   	leave  
  80142e:	c3                   	ret    

0080142f <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80142f:	55                   	push   %ebp
  801430:	89 e5                	mov    %esp,%ebp
  801432:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801435:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80143c:	eb 06                	jmp    801444 <strlen+0x15>
		n++;
  80143e:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801441:	ff 45 08             	incl   0x8(%ebp)
  801444:	8b 45 08             	mov    0x8(%ebp),%eax
  801447:	8a 00                	mov    (%eax),%al
  801449:	84 c0                	test   %al,%al
  80144b:	75 f1                	jne    80143e <strlen+0xf>
		n++;
	return n;
  80144d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801450:	c9                   	leave  
  801451:	c3                   	ret    

00801452 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801452:	55                   	push   %ebp
  801453:	89 e5                	mov    %esp,%ebp
  801455:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801458:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80145f:	eb 09                	jmp    80146a <strnlen+0x18>
		n++;
  801461:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801464:	ff 45 08             	incl   0x8(%ebp)
  801467:	ff 4d 0c             	decl   0xc(%ebp)
  80146a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80146e:	74 09                	je     801479 <strnlen+0x27>
  801470:	8b 45 08             	mov    0x8(%ebp),%eax
  801473:	8a 00                	mov    (%eax),%al
  801475:	84 c0                	test   %al,%al
  801477:	75 e8                	jne    801461 <strnlen+0xf>
		n++;
	return n;
  801479:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80147c:	c9                   	leave  
  80147d:	c3                   	ret    

0080147e <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80147e:	55                   	push   %ebp
  80147f:	89 e5                	mov    %esp,%ebp
  801481:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801484:	8b 45 08             	mov    0x8(%ebp),%eax
  801487:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80148a:	90                   	nop
  80148b:	8b 45 08             	mov    0x8(%ebp),%eax
  80148e:	8d 50 01             	lea    0x1(%eax),%edx
  801491:	89 55 08             	mov    %edx,0x8(%ebp)
  801494:	8b 55 0c             	mov    0xc(%ebp),%edx
  801497:	8d 4a 01             	lea    0x1(%edx),%ecx
  80149a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80149d:	8a 12                	mov    (%edx),%dl
  80149f:	88 10                	mov    %dl,(%eax)
  8014a1:	8a 00                	mov    (%eax),%al
  8014a3:	84 c0                	test   %al,%al
  8014a5:	75 e4                	jne    80148b <strcpy+0xd>
		/* do nothing */;
	return ret;
  8014a7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8014aa:	c9                   	leave  
  8014ab:	c3                   	ret    

008014ac <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8014ac:	55                   	push   %ebp
  8014ad:	89 e5                	mov    %esp,%ebp
  8014af:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8014b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8014b8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014bf:	eb 1f                	jmp    8014e0 <strncpy+0x34>
		*dst++ = *src;
  8014c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c4:	8d 50 01             	lea    0x1(%eax),%edx
  8014c7:	89 55 08             	mov    %edx,0x8(%ebp)
  8014ca:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014cd:	8a 12                	mov    (%edx),%dl
  8014cf:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8014d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d4:	8a 00                	mov    (%eax),%al
  8014d6:	84 c0                	test   %al,%al
  8014d8:	74 03                	je     8014dd <strncpy+0x31>
			src++;
  8014da:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8014dd:	ff 45 fc             	incl   -0x4(%ebp)
  8014e0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014e3:	3b 45 10             	cmp    0x10(%ebp),%eax
  8014e6:	72 d9                	jb     8014c1 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8014e8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014eb:	c9                   	leave  
  8014ec:	c3                   	ret    

008014ed <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8014ed:	55                   	push   %ebp
  8014ee:	89 e5                	mov    %esp,%ebp
  8014f0:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8014f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8014f9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014fd:	74 30                	je     80152f <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8014ff:	eb 16                	jmp    801517 <strlcpy+0x2a>
			*dst++ = *src++;
  801501:	8b 45 08             	mov    0x8(%ebp),%eax
  801504:	8d 50 01             	lea    0x1(%eax),%edx
  801507:	89 55 08             	mov    %edx,0x8(%ebp)
  80150a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80150d:	8d 4a 01             	lea    0x1(%edx),%ecx
  801510:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801513:	8a 12                	mov    (%edx),%dl
  801515:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801517:	ff 4d 10             	decl   0x10(%ebp)
  80151a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80151e:	74 09                	je     801529 <strlcpy+0x3c>
  801520:	8b 45 0c             	mov    0xc(%ebp),%eax
  801523:	8a 00                	mov    (%eax),%al
  801525:	84 c0                	test   %al,%al
  801527:	75 d8                	jne    801501 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801529:	8b 45 08             	mov    0x8(%ebp),%eax
  80152c:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80152f:	8b 55 08             	mov    0x8(%ebp),%edx
  801532:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801535:	29 c2                	sub    %eax,%edx
  801537:	89 d0                	mov    %edx,%eax
}
  801539:	c9                   	leave  
  80153a:	c3                   	ret    

0080153b <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80153b:	55                   	push   %ebp
  80153c:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80153e:	eb 06                	jmp    801546 <strcmp+0xb>
		p++, q++;
  801540:	ff 45 08             	incl   0x8(%ebp)
  801543:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801546:	8b 45 08             	mov    0x8(%ebp),%eax
  801549:	8a 00                	mov    (%eax),%al
  80154b:	84 c0                	test   %al,%al
  80154d:	74 0e                	je     80155d <strcmp+0x22>
  80154f:	8b 45 08             	mov    0x8(%ebp),%eax
  801552:	8a 10                	mov    (%eax),%dl
  801554:	8b 45 0c             	mov    0xc(%ebp),%eax
  801557:	8a 00                	mov    (%eax),%al
  801559:	38 c2                	cmp    %al,%dl
  80155b:	74 e3                	je     801540 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80155d:	8b 45 08             	mov    0x8(%ebp),%eax
  801560:	8a 00                	mov    (%eax),%al
  801562:	0f b6 d0             	movzbl %al,%edx
  801565:	8b 45 0c             	mov    0xc(%ebp),%eax
  801568:	8a 00                	mov    (%eax),%al
  80156a:	0f b6 c0             	movzbl %al,%eax
  80156d:	29 c2                	sub    %eax,%edx
  80156f:	89 d0                	mov    %edx,%eax
}
  801571:	5d                   	pop    %ebp
  801572:	c3                   	ret    

00801573 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801573:	55                   	push   %ebp
  801574:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801576:	eb 09                	jmp    801581 <strncmp+0xe>
		n--, p++, q++;
  801578:	ff 4d 10             	decl   0x10(%ebp)
  80157b:	ff 45 08             	incl   0x8(%ebp)
  80157e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801581:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801585:	74 17                	je     80159e <strncmp+0x2b>
  801587:	8b 45 08             	mov    0x8(%ebp),%eax
  80158a:	8a 00                	mov    (%eax),%al
  80158c:	84 c0                	test   %al,%al
  80158e:	74 0e                	je     80159e <strncmp+0x2b>
  801590:	8b 45 08             	mov    0x8(%ebp),%eax
  801593:	8a 10                	mov    (%eax),%dl
  801595:	8b 45 0c             	mov    0xc(%ebp),%eax
  801598:	8a 00                	mov    (%eax),%al
  80159a:	38 c2                	cmp    %al,%dl
  80159c:	74 da                	je     801578 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80159e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015a2:	75 07                	jne    8015ab <strncmp+0x38>
		return 0;
  8015a4:	b8 00 00 00 00       	mov    $0x0,%eax
  8015a9:	eb 14                	jmp    8015bf <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8015ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ae:	8a 00                	mov    (%eax),%al
  8015b0:	0f b6 d0             	movzbl %al,%edx
  8015b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015b6:	8a 00                	mov    (%eax),%al
  8015b8:	0f b6 c0             	movzbl %al,%eax
  8015bb:	29 c2                	sub    %eax,%edx
  8015bd:	89 d0                	mov    %edx,%eax
}
  8015bf:	5d                   	pop    %ebp
  8015c0:	c3                   	ret    

008015c1 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8015c1:	55                   	push   %ebp
  8015c2:	89 e5                	mov    %esp,%ebp
  8015c4:	83 ec 04             	sub    $0x4,%esp
  8015c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ca:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015cd:	eb 12                	jmp    8015e1 <strchr+0x20>
		if (*s == c)
  8015cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d2:	8a 00                	mov    (%eax),%al
  8015d4:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8015d7:	75 05                	jne    8015de <strchr+0x1d>
			return (char *) s;
  8015d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015dc:	eb 11                	jmp    8015ef <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8015de:	ff 45 08             	incl   0x8(%ebp)
  8015e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e4:	8a 00                	mov    (%eax),%al
  8015e6:	84 c0                	test   %al,%al
  8015e8:	75 e5                	jne    8015cf <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8015ea:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015ef:	c9                   	leave  
  8015f0:	c3                   	ret    

008015f1 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8015f1:	55                   	push   %ebp
  8015f2:	89 e5                	mov    %esp,%ebp
  8015f4:	83 ec 04             	sub    $0x4,%esp
  8015f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015fa:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015fd:	eb 0d                	jmp    80160c <strfind+0x1b>
		if (*s == c)
  8015ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801602:	8a 00                	mov    (%eax),%al
  801604:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801607:	74 0e                	je     801617 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801609:	ff 45 08             	incl   0x8(%ebp)
  80160c:	8b 45 08             	mov    0x8(%ebp),%eax
  80160f:	8a 00                	mov    (%eax),%al
  801611:	84 c0                	test   %al,%al
  801613:	75 ea                	jne    8015ff <strfind+0xe>
  801615:	eb 01                	jmp    801618 <strfind+0x27>
		if (*s == c)
			break;
  801617:	90                   	nop
	return (char *) s;
  801618:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80161b:	c9                   	leave  
  80161c:	c3                   	ret    

0080161d <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80161d:	55                   	push   %ebp
  80161e:	89 e5                	mov    %esp,%ebp
  801620:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801623:	8b 45 08             	mov    0x8(%ebp),%eax
  801626:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801629:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80162d:	76 63                	jbe    801692 <memset+0x75>
		uint64 data_block = c;
  80162f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801632:	99                   	cltd   
  801633:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801636:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801639:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80163c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80163f:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801643:	c1 e0 08             	shl    $0x8,%eax
  801646:	09 45 f0             	or     %eax,-0x10(%ebp)
  801649:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80164c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80164f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801652:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801656:	c1 e0 10             	shl    $0x10,%eax
  801659:	09 45 f0             	or     %eax,-0x10(%ebp)
  80165c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80165f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801662:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801665:	89 c2                	mov    %eax,%edx
  801667:	b8 00 00 00 00       	mov    $0x0,%eax
  80166c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80166f:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801672:	eb 18                	jmp    80168c <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801674:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801677:	8d 41 08             	lea    0x8(%ecx),%eax
  80167a:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80167d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801680:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801683:	89 01                	mov    %eax,(%ecx)
  801685:	89 51 04             	mov    %edx,0x4(%ecx)
  801688:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80168c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801690:	77 e2                	ja     801674 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801692:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801696:	74 23                	je     8016bb <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801698:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80169b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80169e:	eb 0e                	jmp    8016ae <memset+0x91>
			*p8++ = (uint8)c;
  8016a0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016a3:	8d 50 01             	lea    0x1(%eax),%edx
  8016a6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016a9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016ac:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8016ae:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016b4:	89 55 10             	mov    %edx,0x10(%ebp)
  8016b7:	85 c0                	test   %eax,%eax
  8016b9:	75 e5                	jne    8016a0 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8016bb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016be:	c9                   	leave  
  8016bf:	c3                   	ret    

008016c0 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8016c0:	55                   	push   %ebp
  8016c1:	89 e5                	mov    %esp,%ebp
  8016c3:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8016c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016c9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8016cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8016cf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8016d2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016d6:	76 24                	jbe    8016fc <memcpy+0x3c>
		while(n >= 8){
  8016d8:	eb 1c                	jmp    8016f6 <memcpy+0x36>
			*d64 = *s64;
  8016da:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016dd:	8b 50 04             	mov    0x4(%eax),%edx
  8016e0:	8b 00                	mov    (%eax),%eax
  8016e2:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8016e5:	89 01                	mov    %eax,(%ecx)
  8016e7:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8016ea:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8016ee:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8016f2:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8016f6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016fa:	77 de                	ja     8016da <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8016fc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801700:	74 31                	je     801733 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801702:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801705:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801708:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80170b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80170e:	eb 16                	jmp    801726 <memcpy+0x66>
			*d8++ = *s8++;
  801710:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801713:	8d 50 01             	lea    0x1(%eax),%edx
  801716:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801719:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80171c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80171f:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801722:	8a 12                	mov    (%edx),%dl
  801724:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801726:	8b 45 10             	mov    0x10(%ebp),%eax
  801729:	8d 50 ff             	lea    -0x1(%eax),%edx
  80172c:	89 55 10             	mov    %edx,0x10(%ebp)
  80172f:	85 c0                	test   %eax,%eax
  801731:	75 dd                	jne    801710 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801733:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801736:	c9                   	leave  
  801737:	c3                   	ret    

00801738 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801738:	55                   	push   %ebp
  801739:	89 e5                	mov    %esp,%ebp
  80173b:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80173e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801741:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801744:	8b 45 08             	mov    0x8(%ebp),%eax
  801747:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80174a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80174d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801750:	73 50                	jae    8017a2 <memmove+0x6a>
  801752:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801755:	8b 45 10             	mov    0x10(%ebp),%eax
  801758:	01 d0                	add    %edx,%eax
  80175a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80175d:	76 43                	jbe    8017a2 <memmove+0x6a>
		s += n;
  80175f:	8b 45 10             	mov    0x10(%ebp),%eax
  801762:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801765:	8b 45 10             	mov    0x10(%ebp),%eax
  801768:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80176b:	eb 10                	jmp    80177d <memmove+0x45>
			*--d = *--s;
  80176d:	ff 4d f8             	decl   -0x8(%ebp)
  801770:	ff 4d fc             	decl   -0x4(%ebp)
  801773:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801776:	8a 10                	mov    (%eax),%dl
  801778:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80177b:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80177d:	8b 45 10             	mov    0x10(%ebp),%eax
  801780:	8d 50 ff             	lea    -0x1(%eax),%edx
  801783:	89 55 10             	mov    %edx,0x10(%ebp)
  801786:	85 c0                	test   %eax,%eax
  801788:	75 e3                	jne    80176d <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80178a:	eb 23                	jmp    8017af <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80178c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80178f:	8d 50 01             	lea    0x1(%eax),%edx
  801792:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801795:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801798:	8d 4a 01             	lea    0x1(%edx),%ecx
  80179b:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80179e:	8a 12                	mov    (%edx),%dl
  8017a0:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8017a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8017a5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017a8:	89 55 10             	mov    %edx,0x10(%ebp)
  8017ab:	85 c0                	test   %eax,%eax
  8017ad:	75 dd                	jne    80178c <memmove+0x54>
			*d++ = *s++;

	return dst;
  8017af:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017b2:	c9                   	leave  
  8017b3:	c3                   	ret    

008017b4 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8017b4:	55                   	push   %ebp
  8017b5:	89 e5                	mov    %esp,%ebp
  8017b7:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8017ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8017c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017c3:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8017c6:	eb 2a                	jmp    8017f2 <memcmp+0x3e>
		if (*s1 != *s2)
  8017c8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017cb:	8a 10                	mov    (%eax),%dl
  8017cd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017d0:	8a 00                	mov    (%eax),%al
  8017d2:	38 c2                	cmp    %al,%dl
  8017d4:	74 16                	je     8017ec <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8017d6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017d9:	8a 00                	mov    (%eax),%al
  8017db:	0f b6 d0             	movzbl %al,%edx
  8017de:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017e1:	8a 00                	mov    (%eax),%al
  8017e3:	0f b6 c0             	movzbl %al,%eax
  8017e6:	29 c2                	sub    %eax,%edx
  8017e8:	89 d0                	mov    %edx,%eax
  8017ea:	eb 18                	jmp    801804 <memcmp+0x50>
		s1++, s2++;
  8017ec:	ff 45 fc             	incl   -0x4(%ebp)
  8017ef:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8017f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8017f5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017f8:	89 55 10             	mov    %edx,0x10(%ebp)
  8017fb:	85 c0                	test   %eax,%eax
  8017fd:	75 c9                	jne    8017c8 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8017ff:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801804:	c9                   	leave  
  801805:	c3                   	ret    

00801806 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801806:	55                   	push   %ebp
  801807:	89 e5                	mov    %esp,%ebp
  801809:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80180c:	8b 55 08             	mov    0x8(%ebp),%edx
  80180f:	8b 45 10             	mov    0x10(%ebp),%eax
  801812:	01 d0                	add    %edx,%eax
  801814:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801817:	eb 15                	jmp    80182e <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801819:	8b 45 08             	mov    0x8(%ebp),%eax
  80181c:	8a 00                	mov    (%eax),%al
  80181e:	0f b6 d0             	movzbl %al,%edx
  801821:	8b 45 0c             	mov    0xc(%ebp),%eax
  801824:	0f b6 c0             	movzbl %al,%eax
  801827:	39 c2                	cmp    %eax,%edx
  801829:	74 0d                	je     801838 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80182b:	ff 45 08             	incl   0x8(%ebp)
  80182e:	8b 45 08             	mov    0x8(%ebp),%eax
  801831:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801834:	72 e3                	jb     801819 <memfind+0x13>
  801836:	eb 01                	jmp    801839 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801838:	90                   	nop
	return (void *) s;
  801839:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80183c:	c9                   	leave  
  80183d:	c3                   	ret    

0080183e <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80183e:	55                   	push   %ebp
  80183f:	89 e5                	mov    %esp,%ebp
  801841:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801844:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80184b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801852:	eb 03                	jmp    801857 <strtol+0x19>
		s++;
  801854:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801857:	8b 45 08             	mov    0x8(%ebp),%eax
  80185a:	8a 00                	mov    (%eax),%al
  80185c:	3c 20                	cmp    $0x20,%al
  80185e:	74 f4                	je     801854 <strtol+0x16>
  801860:	8b 45 08             	mov    0x8(%ebp),%eax
  801863:	8a 00                	mov    (%eax),%al
  801865:	3c 09                	cmp    $0x9,%al
  801867:	74 eb                	je     801854 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801869:	8b 45 08             	mov    0x8(%ebp),%eax
  80186c:	8a 00                	mov    (%eax),%al
  80186e:	3c 2b                	cmp    $0x2b,%al
  801870:	75 05                	jne    801877 <strtol+0x39>
		s++;
  801872:	ff 45 08             	incl   0x8(%ebp)
  801875:	eb 13                	jmp    80188a <strtol+0x4c>
	else if (*s == '-')
  801877:	8b 45 08             	mov    0x8(%ebp),%eax
  80187a:	8a 00                	mov    (%eax),%al
  80187c:	3c 2d                	cmp    $0x2d,%al
  80187e:	75 0a                	jne    80188a <strtol+0x4c>
		s++, neg = 1;
  801880:	ff 45 08             	incl   0x8(%ebp)
  801883:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80188a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80188e:	74 06                	je     801896 <strtol+0x58>
  801890:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801894:	75 20                	jne    8018b6 <strtol+0x78>
  801896:	8b 45 08             	mov    0x8(%ebp),%eax
  801899:	8a 00                	mov    (%eax),%al
  80189b:	3c 30                	cmp    $0x30,%al
  80189d:	75 17                	jne    8018b6 <strtol+0x78>
  80189f:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a2:	40                   	inc    %eax
  8018a3:	8a 00                	mov    (%eax),%al
  8018a5:	3c 78                	cmp    $0x78,%al
  8018a7:	75 0d                	jne    8018b6 <strtol+0x78>
		s += 2, base = 16;
  8018a9:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8018ad:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8018b4:	eb 28                	jmp    8018de <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8018b6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018ba:	75 15                	jne    8018d1 <strtol+0x93>
  8018bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8018bf:	8a 00                	mov    (%eax),%al
  8018c1:	3c 30                	cmp    $0x30,%al
  8018c3:	75 0c                	jne    8018d1 <strtol+0x93>
		s++, base = 8;
  8018c5:	ff 45 08             	incl   0x8(%ebp)
  8018c8:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8018cf:	eb 0d                	jmp    8018de <strtol+0xa0>
	else if (base == 0)
  8018d1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018d5:	75 07                	jne    8018de <strtol+0xa0>
		base = 10;
  8018d7:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8018de:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e1:	8a 00                	mov    (%eax),%al
  8018e3:	3c 2f                	cmp    $0x2f,%al
  8018e5:	7e 19                	jle    801900 <strtol+0xc2>
  8018e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ea:	8a 00                	mov    (%eax),%al
  8018ec:	3c 39                	cmp    $0x39,%al
  8018ee:	7f 10                	jg     801900 <strtol+0xc2>
			dig = *s - '0';
  8018f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f3:	8a 00                	mov    (%eax),%al
  8018f5:	0f be c0             	movsbl %al,%eax
  8018f8:	83 e8 30             	sub    $0x30,%eax
  8018fb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018fe:	eb 42                	jmp    801942 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801900:	8b 45 08             	mov    0x8(%ebp),%eax
  801903:	8a 00                	mov    (%eax),%al
  801905:	3c 60                	cmp    $0x60,%al
  801907:	7e 19                	jle    801922 <strtol+0xe4>
  801909:	8b 45 08             	mov    0x8(%ebp),%eax
  80190c:	8a 00                	mov    (%eax),%al
  80190e:	3c 7a                	cmp    $0x7a,%al
  801910:	7f 10                	jg     801922 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801912:	8b 45 08             	mov    0x8(%ebp),%eax
  801915:	8a 00                	mov    (%eax),%al
  801917:	0f be c0             	movsbl %al,%eax
  80191a:	83 e8 57             	sub    $0x57,%eax
  80191d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801920:	eb 20                	jmp    801942 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801922:	8b 45 08             	mov    0x8(%ebp),%eax
  801925:	8a 00                	mov    (%eax),%al
  801927:	3c 40                	cmp    $0x40,%al
  801929:	7e 39                	jle    801964 <strtol+0x126>
  80192b:	8b 45 08             	mov    0x8(%ebp),%eax
  80192e:	8a 00                	mov    (%eax),%al
  801930:	3c 5a                	cmp    $0x5a,%al
  801932:	7f 30                	jg     801964 <strtol+0x126>
			dig = *s - 'A' + 10;
  801934:	8b 45 08             	mov    0x8(%ebp),%eax
  801937:	8a 00                	mov    (%eax),%al
  801939:	0f be c0             	movsbl %al,%eax
  80193c:	83 e8 37             	sub    $0x37,%eax
  80193f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801942:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801945:	3b 45 10             	cmp    0x10(%ebp),%eax
  801948:	7d 19                	jge    801963 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80194a:	ff 45 08             	incl   0x8(%ebp)
  80194d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801950:	0f af 45 10          	imul   0x10(%ebp),%eax
  801954:	89 c2                	mov    %eax,%edx
  801956:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801959:	01 d0                	add    %edx,%eax
  80195b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80195e:	e9 7b ff ff ff       	jmp    8018de <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801963:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801964:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801968:	74 08                	je     801972 <strtol+0x134>
		*endptr = (char *) s;
  80196a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80196d:	8b 55 08             	mov    0x8(%ebp),%edx
  801970:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801972:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801976:	74 07                	je     80197f <strtol+0x141>
  801978:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80197b:	f7 d8                	neg    %eax
  80197d:	eb 03                	jmp    801982 <strtol+0x144>
  80197f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801982:	c9                   	leave  
  801983:	c3                   	ret    

00801984 <ltostr>:

void
ltostr(long value, char *str)
{
  801984:	55                   	push   %ebp
  801985:	89 e5                	mov    %esp,%ebp
  801987:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80198a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801991:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801998:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80199c:	79 13                	jns    8019b1 <ltostr+0x2d>
	{
		neg = 1;
  80199e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8019a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019a8:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8019ab:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8019ae:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8019b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b4:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8019b9:	99                   	cltd   
  8019ba:	f7 f9                	idiv   %ecx
  8019bc:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8019bf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019c2:	8d 50 01             	lea    0x1(%eax),%edx
  8019c5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019c8:	89 c2                	mov    %eax,%edx
  8019ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019cd:	01 d0                	add    %edx,%eax
  8019cf:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8019d2:	83 c2 30             	add    $0x30,%edx
  8019d5:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8019d7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8019da:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8019df:	f7 e9                	imul   %ecx
  8019e1:	c1 fa 02             	sar    $0x2,%edx
  8019e4:	89 c8                	mov    %ecx,%eax
  8019e6:	c1 f8 1f             	sar    $0x1f,%eax
  8019e9:	29 c2                	sub    %eax,%edx
  8019eb:	89 d0                	mov    %edx,%eax
  8019ed:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8019f0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8019f4:	75 bb                	jne    8019b1 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8019f6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8019fd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a00:	48                   	dec    %eax
  801a01:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801a04:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801a08:	74 3d                	je     801a47 <ltostr+0xc3>
		start = 1 ;
  801a0a:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801a11:	eb 34                	jmp    801a47 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801a13:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a16:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a19:	01 d0                	add    %edx,%eax
  801a1b:	8a 00                	mov    (%eax),%al
  801a1d:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801a20:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a23:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a26:	01 c2                	add    %eax,%edx
  801a28:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801a2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a2e:	01 c8                	add    %ecx,%eax
  801a30:	8a 00                	mov    (%eax),%al
  801a32:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801a34:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801a37:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a3a:	01 c2                	add    %eax,%edx
  801a3c:	8a 45 eb             	mov    -0x15(%ebp),%al
  801a3f:	88 02                	mov    %al,(%edx)
		start++ ;
  801a41:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801a44:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801a47:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a4a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a4d:	7c c4                	jl     801a13 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801a4f:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801a52:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a55:	01 d0                	add    %edx,%eax
  801a57:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801a5a:	90                   	nop
  801a5b:	c9                   	leave  
  801a5c:	c3                   	ret    

00801a5d <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801a5d:	55                   	push   %ebp
  801a5e:	89 e5                	mov    %esp,%ebp
  801a60:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801a63:	ff 75 08             	pushl  0x8(%ebp)
  801a66:	e8 c4 f9 ff ff       	call   80142f <strlen>
  801a6b:	83 c4 04             	add    $0x4,%esp
  801a6e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801a71:	ff 75 0c             	pushl  0xc(%ebp)
  801a74:	e8 b6 f9 ff ff       	call   80142f <strlen>
  801a79:	83 c4 04             	add    $0x4,%esp
  801a7c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801a7f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801a86:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801a8d:	eb 17                	jmp    801aa6 <strcconcat+0x49>
		final[s] = str1[s] ;
  801a8f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a92:	8b 45 10             	mov    0x10(%ebp),%eax
  801a95:	01 c2                	add    %eax,%edx
  801a97:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801a9a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a9d:	01 c8                	add    %ecx,%eax
  801a9f:	8a 00                	mov    (%eax),%al
  801aa1:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801aa3:	ff 45 fc             	incl   -0x4(%ebp)
  801aa6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801aa9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801aac:	7c e1                	jl     801a8f <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801aae:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801ab5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801abc:	eb 1f                	jmp    801add <strcconcat+0x80>
		final[s++] = str2[i] ;
  801abe:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ac1:	8d 50 01             	lea    0x1(%eax),%edx
  801ac4:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801ac7:	89 c2                	mov    %eax,%edx
  801ac9:	8b 45 10             	mov    0x10(%ebp),%eax
  801acc:	01 c2                	add    %eax,%edx
  801ace:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801ad1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ad4:	01 c8                	add    %ecx,%eax
  801ad6:	8a 00                	mov    (%eax),%al
  801ad8:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801ada:	ff 45 f8             	incl   -0x8(%ebp)
  801add:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801ae0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801ae3:	7c d9                	jl     801abe <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801ae5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ae8:	8b 45 10             	mov    0x10(%ebp),%eax
  801aeb:	01 d0                	add    %edx,%eax
  801aed:	c6 00 00             	movb   $0x0,(%eax)
}
  801af0:	90                   	nop
  801af1:	c9                   	leave  
  801af2:	c3                   	ret    

00801af3 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801af3:	55                   	push   %ebp
  801af4:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801af6:	8b 45 14             	mov    0x14(%ebp),%eax
  801af9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801aff:	8b 45 14             	mov    0x14(%ebp),%eax
  801b02:	8b 00                	mov    (%eax),%eax
  801b04:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b0b:	8b 45 10             	mov    0x10(%ebp),%eax
  801b0e:	01 d0                	add    %edx,%eax
  801b10:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b16:	eb 0c                	jmp    801b24 <strsplit+0x31>
			*string++ = 0;
  801b18:	8b 45 08             	mov    0x8(%ebp),%eax
  801b1b:	8d 50 01             	lea    0x1(%eax),%edx
  801b1e:	89 55 08             	mov    %edx,0x8(%ebp)
  801b21:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b24:	8b 45 08             	mov    0x8(%ebp),%eax
  801b27:	8a 00                	mov    (%eax),%al
  801b29:	84 c0                	test   %al,%al
  801b2b:	74 18                	je     801b45 <strsplit+0x52>
  801b2d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b30:	8a 00                	mov    (%eax),%al
  801b32:	0f be c0             	movsbl %al,%eax
  801b35:	50                   	push   %eax
  801b36:	ff 75 0c             	pushl  0xc(%ebp)
  801b39:	e8 83 fa ff ff       	call   8015c1 <strchr>
  801b3e:	83 c4 08             	add    $0x8,%esp
  801b41:	85 c0                	test   %eax,%eax
  801b43:	75 d3                	jne    801b18 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801b45:	8b 45 08             	mov    0x8(%ebp),%eax
  801b48:	8a 00                	mov    (%eax),%al
  801b4a:	84 c0                	test   %al,%al
  801b4c:	74 5a                	je     801ba8 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801b4e:	8b 45 14             	mov    0x14(%ebp),%eax
  801b51:	8b 00                	mov    (%eax),%eax
  801b53:	83 f8 0f             	cmp    $0xf,%eax
  801b56:	75 07                	jne    801b5f <strsplit+0x6c>
		{
			return 0;
  801b58:	b8 00 00 00 00       	mov    $0x0,%eax
  801b5d:	eb 66                	jmp    801bc5 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801b5f:	8b 45 14             	mov    0x14(%ebp),%eax
  801b62:	8b 00                	mov    (%eax),%eax
  801b64:	8d 48 01             	lea    0x1(%eax),%ecx
  801b67:	8b 55 14             	mov    0x14(%ebp),%edx
  801b6a:	89 0a                	mov    %ecx,(%edx)
  801b6c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b73:	8b 45 10             	mov    0x10(%ebp),%eax
  801b76:	01 c2                	add    %eax,%edx
  801b78:	8b 45 08             	mov    0x8(%ebp),%eax
  801b7b:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b7d:	eb 03                	jmp    801b82 <strsplit+0x8f>
			string++;
  801b7f:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b82:	8b 45 08             	mov    0x8(%ebp),%eax
  801b85:	8a 00                	mov    (%eax),%al
  801b87:	84 c0                	test   %al,%al
  801b89:	74 8b                	je     801b16 <strsplit+0x23>
  801b8b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b8e:	8a 00                	mov    (%eax),%al
  801b90:	0f be c0             	movsbl %al,%eax
  801b93:	50                   	push   %eax
  801b94:	ff 75 0c             	pushl  0xc(%ebp)
  801b97:	e8 25 fa ff ff       	call   8015c1 <strchr>
  801b9c:	83 c4 08             	add    $0x8,%esp
  801b9f:	85 c0                	test   %eax,%eax
  801ba1:	74 dc                	je     801b7f <strsplit+0x8c>
			string++;
	}
  801ba3:	e9 6e ff ff ff       	jmp    801b16 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801ba8:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801ba9:	8b 45 14             	mov    0x14(%ebp),%eax
  801bac:	8b 00                	mov    (%eax),%eax
  801bae:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bb5:	8b 45 10             	mov    0x10(%ebp),%eax
  801bb8:	01 d0                	add    %edx,%eax
  801bba:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801bc0:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801bc5:	c9                   	leave  
  801bc6:	c3                   	ret    

00801bc7 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801bc7:	55                   	push   %ebp
  801bc8:	89 e5                	mov    %esp,%ebp
  801bca:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801bcd:	8b 45 08             	mov    0x8(%ebp),%eax
  801bd0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801bd3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801bda:	eb 4a                	jmp    801c26 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801bdc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bdf:	8b 45 08             	mov    0x8(%ebp),%eax
  801be2:	01 c2                	add    %eax,%edx
  801be4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801be7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bea:	01 c8                	add    %ecx,%eax
  801bec:	8a 00                	mov    (%eax),%al
  801bee:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801bf0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bf3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf6:	01 d0                	add    %edx,%eax
  801bf8:	8a 00                	mov    (%eax),%al
  801bfa:	3c 40                	cmp    $0x40,%al
  801bfc:	7e 25                	jle    801c23 <str2lower+0x5c>
  801bfe:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c01:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c04:	01 d0                	add    %edx,%eax
  801c06:	8a 00                	mov    (%eax),%al
  801c08:	3c 5a                	cmp    $0x5a,%al
  801c0a:	7f 17                	jg     801c23 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801c0c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c0f:	8b 45 08             	mov    0x8(%ebp),%eax
  801c12:	01 d0                	add    %edx,%eax
  801c14:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c17:	8b 55 08             	mov    0x8(%ebp),%edx
  801c1a:	01 ca                	add    %ecx,%edx
  801c1c:	8a 12                	mov    (%edx),%dl
  801c1e:	83 c2 20             	add    $0x20,%edx
  801c21:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801c23:	ff 45 fc             	incl   -0x4(%ebp)
  801c26:	ff 75 0c             	pushl  0xc(%ebp)
  801c29:	e8 01 f8 ff ff       	call   80142f <strlen>
  801c2e:	83 c4 04             	add    $0x4,%esp
  801c31:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801c34:	7f a6                	jg     801bdc <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801c36:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c39:	c9                   	leave  
  801c3a:	c3                   	ret    

00801c3b <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801c3b:	55                   	push   %ebp
  801c3c:	89 e5                	mov    %esp,%ebp
  801c3e:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801c41:	a1 08 50 80 00       	mov    0x805008,%eax
  801c46:	85 c0                	test   %eax,%eax
  801c48:	74 2d                	je     801c77 <uheap_init+0x3c>
	{
		buddy_init();
  801c4a:	e8 bc 11 00 00       	call   802e0b <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801c4f:	e8 66 10 00 00       	call   802cba <sys_get_uheap_strategy>
  801c54:	a3 48 50 90 00       	mov    %eax,0x905048
		uheapPageAllocStart = USER_HEAP_START;
  801c59:	c7 05 20 51 90 00 00 	movl   $0x80000000,0x905120
  801c60:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801c63:	c7 05 4c 50 90 00 00 	movl   $0x80000000,0x90504c
  801c6a:	00 00 80 
		__firstTimeFlag = 0;
  801c6d:	c7 05 08 50 80 00 00 	movl   $0x0,0x805008
  801c74:	00 00 00 
	}
}
  801c77:	90                   	nop
  801c78:	c9                   	leave  
  801c79:	c3                   	ret    

00801c7a <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  801c7a:	55                   	push   %ebp
  801c7b:	89 e5                	mov    %esp,%ebp
  801c7d:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  801c80:	83 ec 0c             	sub    $0xc,%esp
  801c83:	68 00 10 00 00       	push   $0x1000
  801c88:	e8 67 00 00 00       	call   801cf4 <malloc>
  801c8d:	83 c4 10             	add    $0x10,%esp
  801c90:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  801c93:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801c97:	75 07                	jne    801ca0 <create_buddy_space+0x26>
  801c99:	b8 00 00 00 00       	mov    $0x0,%eax
  801c9e:	eb 1f                	jmp    801cbf <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801ca0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ca3:	05 00 00 00 80       	add    $0x80000000,%eax
  801ca8:	c1 e8 0c             	shr    $0xc,%eax
  801cab:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  801cae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cb1:	c7 04 85 40 50 88 00 	movl   $0x3,0x885040(,%eax,4)
  801cb8:	03 00 00 00 
	return va;
  801cbc:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801cbf:	c9                   	leave  
  801cc0:	c3                   	ret    

00801cc1 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  801cc1:	55                   	push   %ebp
  801cc2:	89 e5                	mov    %esp,%ebp
  801cc4:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801cc7:	8b 45 08             	mov    0x8(%ebp),%eax
  801cca:	05 00 00 00 80       	add    $0x80000000,%eax
  801ccf:	c1 e8 0c             	shr    $0xc,%eax
  801cd2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  801cd5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cd8:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801cdf:	01 00 00 00 
	free(va);
  801ce3:	83 ec 0c             	sub    $0xc,%esp
  801ce6:	ff 75 08             	pushl  0x8(%ebp)
  801ce9:	e8 c2 01 00 00       	call   801eb0 <free>
  801cee:	83 c4 10             	add    $0x10,%esp

}
  801cf1:	90                   	nop
  801cf2:	c9                   	leave  
  801cf3:	c3                   	ret    

00801cf4 <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  801cf4:	55                   	push   %ebp
  801cf5:	89 e5                	mov    %esp,%ebp
  801cf7:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cfa:	e8 3c ff ff ff       	call   801c3b <uheap_init>
	if (size == 0) return NULL ;
  801cff:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d03:	75 0a                	jne    801d0f <malloc+0x1b>
  801d05:	b8 00 00 00 00       	mov    $0x0,%eax
  801d0a:	e9 9f 01 00 00       	jmp    801eae <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801d0f:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801d16:	77 13                	ja     801d2b <malloc+0x37>
  801d18:	83 ec 0c             	sub    $0xc,%esp
  801d1b:	ff 75 08             	pushl  0x8(%ebp)
  801d1e:	e8 a3 11 00 00       	call   802ec6 <alloc_block>
  801d23:	83 c4 10             	add    $0x10,%esp
  801d26:	e9 83 01 00 00       	jmp    801eae <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  801d2b:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  801d32:	8b 55 08             	mov    0x8(%ebp),%edx
  801d35:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d38:	01 d0                	add    %edx,%eax
  801d3a:	48                   	dec    %eax
  801d3b:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801d3e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d41:	ba 00 00 00 00       	mov    $0x0,%edx
  801d46:	f7 75 e4             	divl   -0x1c(%ebp)
  801d49:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d4c:	29 d0                	sub    %edx,%eax
  801d4e:	c1 e8 0c             	shr    $0xc,%eax
  801d51:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  801d54:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801d59:	05 00 00 00 80       	add    $0x80000000,%eax
  801d5e:	c1 e8 0c             	shr    $0xc,%eax
  801d61:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  801d64:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  801d6b:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  801d72:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  801d79:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  801d80:	eb 64                	jmp    801de6 <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  801d82:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d85:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801d8c:	83 f8 02             	cmp    $0x2,%eax
  801d8f:	75 48                	jne    801dd9 <malloc+0xe5>
			if (areaSize[i] ==needed) {
  801d91:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d94:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801d9b:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801d9e:	75 08                	jne    801da8 <malloc+0xb4>
				start=i;
  801da0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801da3:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  801da6:	eb 46                	jmp    801dee <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  801da8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dab:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801db2:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801db5:	76 22                	jbe    801dd9 <malloc+0xe5>
  801db7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dba:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801dc1:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801dc4:	76 13                	jbe    801dd9 <malloc+0xe5>
				worstIndex = i;
  801dc6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dc9:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  801dcc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dcf:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801dd6:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  801dd9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ddc:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801de3:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  801de6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801de9:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  801dec:	72 94                	jb     801d82 <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  801dee:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801df2:	75 36                	jne    801e2a <malloc+0x136>
  801df4:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801df8:	74 30                	je     801e2a <malloc+0x136>
		start = worstIndex;
  801dfa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dfd:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  801e00:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e03:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e06:	01 c2                	add    %eax,%edx
  801e08:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e0b:	2b 45 dc             	sub    -0x24(%ebp),%eax
  801e0e:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  801e15:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e18:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e1b:	01 d0                	add    %edx,%eax
  801e1d:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801e24:	02 00 00 00 
  801e28:	eb 43                	jmp    801e6d <malloc+0x179>

	else if (start ==NO_AREA){
  801e2a:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801e2e:	75 3d                	jne    801e6d <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  801e30:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801e35:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801e3a:	29 c2                	sub    %eax,%edx
  801e3c:	89 d0                	mov    %edx,%eax
  801e3e:	c1 e8 0c             	shr    $0xc,%eax
  801e41:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  801e44:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e47:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801e4a:	76 07                	jbe    801e53 <malloc+0x15f>
  801e4c:	b8 00 00 00 00       	mov    $0x0,%eax
  801e51:	eb 5b                	jmp    801eae <malloc+0x1ba>

		start=usedPages;
  801e53:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e56:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  801e59:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e5c:	c1 e0 0c             	shl    $0xc,%eax
  801e5f:	89 c2                	mov    %eax,%edx
  801e61:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801e66:	01 d0                	add    %edx,%eax
  801e68:	a3 4c 50 90 00       	mov    %eax,0x90504c

	areaSize[start]= needed;
  801e6d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e70:	8b 55 dc             	mov    -0x24(%ebp),%edx
  801e73:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[start]= AREA_USED;
  801e7a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e7d:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801e84:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  801e88:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e8b:	05 00 00 08 00       	add    $0x80000,%eax
  801e90:	c1 e0 0c             	shl    $0xc,%eax
  801e93:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  801e96:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e99:	c1 e0 0c             	shl    $0xc,%eax
  801e9c:	83 ec 08             	sub    $0x8,%esp
  801e9f:	50                   	push   %eax
  801ea0:	ff 75 d0             	pushl  -0x30(%ebp)
  801ea3:	e8 47 0f 00 00       	call   802def <sys_allocate_user_mem>
  801ea8:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  801eab:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  801eae:	c9                   	leave  
  801eaf:	c3                   	ret    

00801eb0 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  801eb0:	55                   	push   %ebp
  801eb1:	89 e5                	mov    %esp,%ebp
  801eb3:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801eb6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801eba:	0f 84 ea 01 00 00    	je     8020aa <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  801ec0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ec3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  801ec6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801ec9:	85 c0                	test   %eax,%eax
  801ecb:	79 0a                	jns    801ed7 <free+0x27>
  801ecd:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801ed2:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801ed5:	72 17                	jb     801eee <free+0x3e>
  801ed7:	83 ec 04             	sub    $0x4,%esp
  801eda:	68 fb 41 80 00       	push   $0x8041fb
  801edf:	68 86 00 00 00       	push   $0x86
  801ee4:	68 12 42 80 00       	push   $0x804212
  801ee9:	e8 92 e9 ff ff       	call   800880 <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  801eee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801ef1:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801ef4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ef7:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801efc:	05 00 00 00 80       	add    $0x80000000,%eax
  801f01:	c1 e8 0c             	shr    $0xc,%eax
  801f04:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  801f07:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f0a:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801f11:	83 f8 03             	cmp    $0x3,%eax
  801f14:	75 13                	jne    801f29 <free+0x79>
		free_block(virtual_address);
  801f16:	83 ec 0c             	sub    $0xc,%esp
  801f19:	ff 75 08             	pushl  0x8(%ebp)
  801f1c:	e8 0b 13 00 00       	call   80322c <free_block>
  801f21:	83 c4 10             	add    $0x10,%esp
		return;}
  801f24:	e9 82 01 00 00       	jmp    8020ab <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  801f29:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f2c:	25 ff 0f 00 00       	and    $0xfff,%eax
  801f31:	85 c0                	test   %eax,%eax
  801f33:	75 0f                	jne    801f44 <free+0x94>
  801f35:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f38:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801f3f:	83 f8 01             	cmp    $0x1,%eax
  801f42:	74 17                	je     801f5b <free+0xab>
  801f44:	83 ec 04             	sub    $0x4,%esp
  801f47:	68 fb 41 80 00       	push   $0x8041fb
  801f4c:	68 8e 00 00 00       	push   $0x8e
  801f51:	68 12 42 80 00       	push   $0x804212
  801f56:	e8 25 e9 ff ff       	call   800880 <_panic>

	uint32 n =areaSize[index];
  801f5b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f5e:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f65:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  801f68:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f6b:	c1 e0 0c             	shl    $0xc,%eax
  801f6e:	83 ec 08             	sub    $0x8,%esp
  801f71:	50                   	push   %eax
  801f72:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f75:	e8 59 0e 00 00       	call   802dd3 <sys_free_user_mem>
  801f7a:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  801f7d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f80:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801f87:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  801f8b:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801f90:	05 00 00 00 80       	add    $0x80000000,%eax
  801f95:	c1 e8 0c             	shr    $0xc,%eax
  801f98:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  801f9b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801f9e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fa1:	01 d0                	add    %edx,%eax
  801fa3:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  801fa6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fa9:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801fac:	73 45                	jae    801ff3 <free+0x143>
  801fae:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fb1:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801fb8:	83 f8 02             	cmp    $0x2,%eax
  801fbb:	75 36                	jne    801ff3 <free+0x143>
		n +=areaSize[next];
  801fbd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fc0:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801fc7:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  801fca:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fcd:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801fd4:	00 00 00 00 
		areaState[next] =AREA_NONE;
  801fd8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fdb:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801fe2:	00 00 00 00 
		areaSize[index] =n;}
  801fe6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fe9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801fec:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)

	uint32 prev =NO_AREA;
  801ff3:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  801ffa:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  802001:	eb 13                	jmp    802016 <free+0x166>
		prev =i;
  802003:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802006:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  802009:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80200c:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802013:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  802016:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802019:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80201c:	72 e5                	jb     802003 <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  80201e:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  802022:	74 4b                	je     80206f <free+0x1bf>
  802024:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802027:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80202e:	83 f8 02             	cmp    $0x2,%eax
  802031:	75 3c                	jne    80206f <free+0x1bf>
		n +=areaSize[prev];
  802033:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802036:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80203d:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  802040:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802043:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  80204a:	00 00 00 00 
		areaState[index] =AREA_NONE;
  80204e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802051:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802058:	00 00 00 00 
		areaSize[prev] =n;
  80205c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80205f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802062:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		index = prev;}
  802069:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80206c:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  80206f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802072:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802075:	01 d0                	add    %edx,%eax
  802077:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80207a:	75 2f                	jne    8020ab <free+0x1fb>
		areaSize[index] =0;
  80207c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80207f:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802086:	00 00 00 00 
		areaState[index] =AREA_NONE;
  80208a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80208d:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802094:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  802098:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80209b:	05 00 00 08 00       	add    $0x80000,%eax
  8020a0:	c1 e0 0c             	shl    $0xc,%eax
  8020a3:	a3 4c 50 90 00       	mov    %eax,0x90504c
  8020a8:	eb 01                	jmp    8020ab <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  8020aa:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  8020ab:	c9                   	leave  
  8020ac:	c3                   	ret    

008020ad <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  8020ad:	55                   	push   %ebp
  8020ae:	89 e5                	mov    %esp,%ebp
  8020b0:	83 ec 58             	sub    $0x58,%esp
  8020b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8020b6:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8020b9:	e8 7d fb ff ff       	call   801c3b <uheap_init>
	if (size == 0) return NULL ;
  8020be:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8020c2:	75 0a                	jne    8020ce <smalloc+0x21>
  8020c4:	b8 00 00 00 00       	mov    $0x0,%eax
  8020c9:	e9 e4 02 00 00       	jmp    8023b2 <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  8020ce:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8020d2:	75 0a                	jne    8020de <smalloc+0x31>
  8020d4:	b8 00 00 00 00       	mov    $0x0,%eax
  8020d9:	e9 d4 02 00 00       	jmp    8023b2 <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  8020de:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  8020e5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020e8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020eb:	01 d0                	add    %edx,%eax
  8020ed:	48                   	dec    %eax
  8020ee:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  8020f1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020f4:	ba 00 00 00 00       	mov    $0x0,%edx
  8020f9:	f7 75 d8             	divl   -0x28(%ebp)
  8020fc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020ff:	29 d0                	sub    %edx,%eax
  802101:	c1 e8 0c             	shr    $0xc,%eax
  802104:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802107:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80210c:	05 00 00 00 80       	add    $0x80000000,%eax
  802111:	c1 e8 0c             	shr    $0xc,%eax
  802114:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  802117:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  80211e:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  802125:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  80212c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  802133:	eb 64                	jmp    802199 <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  802135:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802138:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80213f:	83 f8 02             	cmp    $0x2,%eax
  802142:	75 48                	jne    80218c <smalloc+0xdf>
		if (areaSize[i] == need){
  802144:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802147:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80214e:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  802151:	75 08                	jne    80215b <smalloc+0xae>
		 bgin = i;
  802153:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802156:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  802159:	eb 46                	jmp    8021a1 <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  80215b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80215e:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802165:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  802168:	76 22                	jbe    80218c <smalloc+0xdf>
  80216a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80216d:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802174:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802177:	76 13                	jbe    80218c <smalloc+0xdf>
				gindex=i;
  802179:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80217c:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  80217f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802182:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802189:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  80218c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80218f:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802196:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  802199:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80219c:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80219f:	72 94                	jb     802135 <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  8021a1:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8021a5:	75 36                	jne    8021dd <smalloc+0x130>
  8021a7:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8021ab:	74 30                	je     8021dd <smalloc+0x130>
		bgin = gindex;
  8021ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021b0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  8021b3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8021b6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8021b9:	01 c2                	add    %eax,%edx
  8021bb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021be:	2b 45 d0             	sub    -0x30(%ebp),%eax
  8021c1:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  8021c8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8021cb:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8021ce:	01 d0                	add    %edx,%eax
  8021d0:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8021d7:	02 00 00 00 
  8021db:	eb 46                	jmp    802223 <smalloc+0x176>
	else if (bgin==NO_AREA) {
  8021dd:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8021e1:	75 40                	jne    802223 <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  8021e3:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8021e8:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8021ed:	29 c2                	sub    %eax,%edx
  8021ef:	89 d0                	mov    %edx,%eax
  8021f1:	c1 e8 0c             	shr    $0xc,%eax
  8021f4:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  8021f7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8021fa:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8021fd:	76 0a                	jbe    802209 <smalloc+0x15c>
  8021ff:	b8 00 00 00 00       	mov    $0x0,%eax
  802204:	e9 a9 01 00 00       	jmp    8023b2 <smalloc+0x305>
	bgin = uPag;
  802209:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80220c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  80220f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802212:	c1 e0 0c             	shl    $0xc,%eax
  802215:	89 c2                	mov    %eax,%edx
  802217:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80221c:	01 d0                	add    %edx,%eax
  80221e:	a3 4c 50 90 00       	mov    %eax,0x90504c
}
	areaSize[bgin]=need;
  802223:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802226:	8b 55 d0             	mov    -0x30(%ebp),%edx
  802229:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin]=AREA_USED;
  802230:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802233:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  80223a:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  80223e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802241:	05 00 00 08 00       	add    $0x80000,%eax
  802246:	c1 e0 0c             	shl    $0xc,%eax
  802249:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  80224c:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80224f:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  802253:	52                   	push   %edx
  802254:	50                   	push   %eax
  802255:	ff 75 0c             	pushl  0xc(%ebp)
  802258:	ff 75 08             	pushl  0x8(%ebp)
  80225b:	e8 2f 08 00 00       	call   802a8f <sys_create_shared_object>
  802260:	83 c4 10             	add    $0x10,%esp
  802263:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  802266:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  80226a:	0f 89 3f 01 00 00    	jns    8023af <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  802270:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802273:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80227a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  80227d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802280:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802287:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  80228b:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802290:	05 00 00 00 80       	add    $0x80000000,%eax
  802295:	c1 e8 0c             	shr    $0xc,%eax
  802298:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  80229b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80229e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8022a1:	01 d0                	add    %edx,%eax
  8022a3:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  8022a6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8022a9:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8022ac:	73 45                	jae    8022f3 <smalloc+0x246>
  8022ae:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8022b1:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8022b8:	83 f8 02             	cmp    $0x2,%eax
  8022bb:	75 36                	jne    8022f3 <smalloc+0x246>
				n +=areaSize[next];
  8022bd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8022c0:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8022c7:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  8022ca:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8022cd:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8022d4:	00 00 00 00 
				areaState[next] = AREA_NONE;
  8022d8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8022db:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8022e2:	00 00 00 00 
                areaSize[bgin] = n; }
  8022e6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022e9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8022ec:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			    uint32 pre = NO_AREA;
  8022f3:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  8022fa:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  802301:	eb 13                	jmp    802316 <smalloc+0x269>
				pre = scann;
  802303:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802306:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  802309:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80230c:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802313:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  802316:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802319:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80231c:	72 e5                	jb     802303 <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  80231e:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  802322:	74 4b                	je     80236f <smalloc+0x2c2>
  802324:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802327:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80232e:	83 f8 02             	cmp    $0x2,%eax
  802331:	75 3c                	jne    80236f <smalloc+0x2c2>
				n+=areaSize[pre];
  802333:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802336:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80233d:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  802340:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802343:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  80234a:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  80234e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802351:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802358:	00 00 00 00 
				areaSize[pre] = n;
  80235c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80235f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802362:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
				bgin = pre;
  802369:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80236c:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  80236f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802372:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802375:	01 d0                	add    %edx,%eax
  802377:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80237a:	75 2c                	jne    8023a8 <smalloc+0x2fb>
				areaSize[bgin]= 0;
  80237c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80237f:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802386:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  80238a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80238d:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802394:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  802398:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80239b:	05 00 00 08 00       	add    $0x80000,%eax
  8023a0:	c1 e0 0c             	shl    $0xc,%eax
  8023a3:	a3 4c 50 90 00       	mov    %eax,0x90504c
			return NULL; }
  8023a8:	b8 00 00 00 00       	mov    $0x0,%eax
  8023ad:	eb 03                	jmp    8023b2 <smalloc+0x305>
	return (void*)address;
  8023af:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  8023b2:	c9                   	leave  
  8023b3:	c3                   	ret    

008023b4 <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  8023b4:	55                   	push   %ebp
  8023b5:	89 e5                	mov    %esp,%ebp
  8023b7:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8023ba:	e8 7c f8 ff ff       	call   801c3b <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  8023bf:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8023c3:	75 0a                	jne    8023cf <sget+0x1b>
  8023c5:	b8 00 00 00 00       	mov    $0x0,%eax
  8023ca:	e9 08 03 00 00       	jmp    8026d7 <sget+0x323>
	int size = 0;
  8023cf:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8023d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8023d9:	83 ec 04             	sub    $0x4,%esp
  8023dc:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  8023df:	52                   	push   %edx
  8023e0:	ff 75 0c             	pushl  0xc(%ebp)
  8023e3:	50                   	push   %eax
  8023e4:	e8 d0 06 00 00       	call   802ab9 <sys_get_share_info>
  8023e9:	83 c4 10             	add    $0x10,%esp
  8023ec:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  8023ef:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  8023f3:	78 07                	js     8023fc <sget+0x48>
  8023f5:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  8023f8:	85 c0                	test   %eax,%eax
  8023fa:	7f 0a                	jg     802406 <sget+0x52>
  8023fc:	b8 00 00 00 00       	mov    $0x0,%eax
  802401:	e9 d1 02 00 00       	jmp    8026d7 <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  802406:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  80240d:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  802410:	89 c2                	mov    %eax,%edx
  802412:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802415:	01 d0                	add    %edx,%eax
  802417:	48                   	dec    %eax
  802418:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80241b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80241e:	ba 00 00 00 00       	mov    $0x0,%edx
  802423:	f7 75 d4             	divl   -0x2c(%ebp)
  802426:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802429:	29 d0                	sub    %edx,%eax
  80242b:	c1 e8 0c             	shr    $0xc,%eax
  80242e:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802431:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802436:	05 00 00 00 80       	add    $0x80000000,%eax
  80243b:	c1 e8 0c             	shr    $0xc,%eax
  80243e:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  802441:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  802448:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  80244f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  802456:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  80245d:	eb 64                	jmp    8024c3 <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  80245f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802462:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802469:	83 f8 02             	cmp    $0x2,%eax
  80246c:	75 48                	jne    8024b6 <sget+0x102>
		if (areaSize[i]==need) {
  80246e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802471:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802478:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80247b:	75 08                	jne    802485 <sget+0xd1>
			bgin =i;
  80247d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802480:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  802483:	eb 46                	jmp    8024cb <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  802485:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802488:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80248f:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802492:	76 22                	jbe    8024b6 <sget+0x102>
  802494:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802497:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80249e:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8024a1:	76 13                	jbe    8024b6 <sget+0x102>
			gindex = i;
  8024a3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024a6:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  8024a9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024ac:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8024b3:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  8024b6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024b9:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8024c0:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  8024c3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024c6:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8024c9:	72 94                	jb     80245f <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  8024cb:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8024cf:	75 36                	jne    802507 <sget+0x153>
  8024d1:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8024d5:	74 30                	je     802507 <sget+0x153>
	 bgin = gindex;
  8024d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024da:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  8024dd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8024e0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024e3:	01 c2                	add    %eax,%edx
  8024e5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024e8:	2b 45 cc             	sub    -0x34(%ebp),%eax
  8024eb:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  8024f2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8024f5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024f8:	01 d0                	add    %edx,%eax
  8024fa:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802501:	02 00 00 00 
  802505:	eb 46                	jmp    80254d <sget+0x199>
  802507:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80250b:	75 40                	jne    80254d <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  80250d:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802512:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802517:	29 c2                	sub    %eax,%edx
  802519:	89 d0                	mov    %edx,%eax
  80251b:	c1 e8 0c             	shr    $0xc,%eax
  80251e:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  802521:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802524:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  802527:	76 0a                	jbe    802533 <sget+0x17f>
  802529:	b8 00 00 00 00       	mov    $0x0,%eax
  80252e:	e9 a4 01 00 00       	jmp    8026d7 <sget+0x323>
		bgin = usPag;
  802533:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802536:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  802539:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80253c:	c1 e0 0c             	shl    $0xc,%eax
  80253f:	89 c2                	mov    %eax,%edx
  802541:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802546:	01 d0                	add    %edx,%eax
  802548:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
	areaSize[bgin] = need;
  80254d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802550:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802553:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin] = AREA_USED;
  80255a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80255d:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  802564:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  802568:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80256b:	05 00 00 08 00       	add    $0x80000,%eax
  802570:	c1 e0 0c             	shl    $0xc,%eax
  802573:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  802576:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802579:	83 ec 08             	sub    $0x8,%esp
  80257c:	50                   	push   %eax
  80257d:	ff 75 d8             	pushl  -0x28(%ebp)
  802580:	e8 52 05 00 00       	call   802ad7 <sys_get_shared_object>
  802585:	83 c4 10             	add    $0x10,%esp
  802588:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  80258b:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80258f:	0f 89 3f 01 00 00    	jns    8026d4 <sget+0x320>
		uint32 n = areaSize[bgin];
  802595:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802598:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80259f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  8025a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025a5:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8025ac:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8025b0:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8025b5:	05 00 00 00 80       	add    $0x80000000,%eax
  8025ba:	c1 e8 0c             	shr    $0xc,%eax
  8025bd:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  8025c0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8025c3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8025c6:	01 d0                	add    %edx,%eax
  8025c8:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  8025cb:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8025ce:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8025d1:	73 45                	jae    802618 <sget+0x264>
  8025d3:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8025d6:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8025dd:	83 f8 02             	cmp    $0x2,%eax
  8025e0:	75 36                	jne    802618 <sget+0x264>
		n += areaSize[next];
  8025e2:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8025e5:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8025ec:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  8025ef:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8025f2:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8025f9:	00 00 00 00 
			areaState[next] = AREA_NONE;
  8025fd:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802600:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802607:	00 00 00 00 
			areaSize[bgin] = n;}
  80260b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80260e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802611:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		uint32 pre = NO_AREA;
  802618:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  80261f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  802626:	eb 13                	jmp    80263b <sget+0x287>
			 pre=scann;
  802628:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80262b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  80262e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802631:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802638:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  80263b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80263e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802641:	72 e5                	jb     802628 <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  802643:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  802647:	74 4b                	je     802694 <sget+0x2e0>
  802649:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80264c:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802653:	83 f8 02             	cmp    $0x2,%eax
  802656:	75 3c                	jne    802694 <sget+0x2e0>
			n += areaSize[pre];
  802658:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80265b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802662:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  802665:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802668:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  80266f:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  802673:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802676:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80267d:	00 00 00 00 
			areaSize[pre]=n;
  802681:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802684:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802687:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			bgin = pre;}
  80268e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802691:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  802694:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802697:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80269a:	01 d0                	add    %edx,%eax
  80269c:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80269f:	75 2c                	jne    8026cd <sget+0x319>
			areaSize[bgin] = 0;
  8026a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026a4:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8026ab:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  8026af:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026b2:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8026b9:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  8026bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026c0:	05 00 00 08 00       	add    $0x80000,%eax
  8026c5:	c1 e0 0c             	shl    $0xc,%eax
  8026c8:	a3 4c 50 90 00       	mov    %eax,0x90504c
		return NULL;
  8026cd:	b8 00 00 00 00       	mov    $0x0,%eax
  8026d2:	eb 03                	jmp    8026d7 <sget+0x323>
	}
	    return (void*)address;
  8026d4:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  8026d7:	c9                   	leave  
  8026d8:	c3                   	ret    

008026d9 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8026d9:	55                   	push   %ebp
  8026da:	89 e5                	mov    %esp,%ebp
  8026dc:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8026df:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  8026e5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026e8:	85 c0                	test   %eax,%eax
  8026ea:	79 16                	jns    802702 <sfree+0x29>
  8026ec:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8026f1:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  8026f4:	73 0c                	jae    802702 <sfree+0x29>
  8026f6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026f9:	25 ff 0f 00 00       	and    $0xfff,%eax
  8026fe:	85 c0                	test   %eax,%eax
  802700:	74 17                	je     802719 <sfree+0x40>
  802702:	83 ec 04             	sub    $0x4,%esp
  802705:	68 1e 42 80 00       	push   $0x80421e
  80270a:	68 4e 01 00 00       	push   $0x14e
  80270f:	68 12 42 80 00       	push   $0x804212
  802714:	e8 67 e1 ff ff       	call   800880 <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  802719:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80271c:	05 00 00 00 80       	add    $0x80000000,%eax
  802721:	c1 e8 0c             	shr    $0xc,%eax
  802724:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  802727:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80272a:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802731:	83 f8 01             	cmp    $0x1,%eax
  802734:	74 17                	je     80274d <sfree+0x74>
  802736:	83 ec 04             	sub    $0x4,%esp
  802739:	68 1e 42 80 00       	push   $0x80421e
  80273e:	68 50 01 00 00       	push   $0x150
  802743:	68 12 42 80 00       	push   $0x804212
  802748:	e8 33 e1 ff ff       	call   800880 <_panic>
	sys_delete_shared_object(0, virtual_address);
  80274d:	83 ec 08             	sub    $0x8,%esp
  802750:	ff 75 08             	pushl  0x8(%ebp)
  802753:	6a 00                	push   $0x0
  802755:	e8 9a 03 00 00       	call   802af4 <sys_delete_shared_object>
  80275a:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  80275d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802760:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802767:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  80276a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80276d:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802774:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802778:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80277d:	05 00 00 00 80       	add    $0x80000000,%eax
  802782:	c1 e8 0c             	shr    $0xc,%eax
  802785:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  802788:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80278b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80278e:	01 d0                	add    %edx,%eax
  802790:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  802793:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802796:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802799:	73 45                	jae    8027e0 <sfree+0x107>
  80279b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80279e:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8027a5:	83 f8 02             	cmp    $0x2,%eax
  8027a8:	75 36                	jne    8027e0 <sfree+0x107>
			n += areaSize[next];
  8027aa:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8027ad:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8027b4:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  8027b7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8027ba:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8027c1:	00 00 00 00 
			areaState[next] = AREA_NONE;
  8027c5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8027c8:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8027cf:	00 00 00 00 
			areaSize[start] = n;
  8027d3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027d6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8027d9:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  8027e0:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  8027e7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  8027ee:	eb 13                	jmp    802803 <sfree+0x12a>
		prev = k;
  8027f0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8027f3:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  8027f6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8027f9:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802800:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  802803:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802806:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802809:	72 e5                	jb     8027f0 <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  80280b:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  80280f:	74 4b                	je     80285c <sfree+0x183>
  802811:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802814:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80281b:	83 f8 02             	cmp    $0x2,%eax
  80281e:	75 3c                	jne    80285c <sfree+0x183>
		n += areaSize[prev];
  802820:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802823:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80282a:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  80282d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802830:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802837:	00 00 00 00 
		areaState[start] = AREA_NONE;
  80283b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80283e:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802845:	00 00 00 00 
		areaSize[prev] = n;
  802849:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80284c:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80284f:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		start = prev;
  802856:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802859:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  80285c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80285f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802862:	01 d0                	add    %edx,%eax
  802864:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802867:	75 2c                	jne    802895 <sfree+0x1bc>
		areaSize[start] = 0;
  802869:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80286c:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802873:	00 00 00 00 
		areaState[start] = AREA_NONE;
  802877:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80287a:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802881:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  802885:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802888:	05 00 00 08 00       	add    $0x80000,%eax
  80288d:	c1 e0 0c             	shl    $0xc,%eax
  802890:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
}
  802895:	90                   	nop
  802896:	c9                   	leave  
  802897:	c3                   	ret    

00802898 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802898:	55                   	push   %ebp
  802899:	89 e5                	mov    %esp,%ebp
  80289b:	57                   	push   %edi
  80289c:	56                   	push   %esi
  80289d:	53                   	push   %ebx
  80289e:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8028a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028a7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8028aa:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8028ad:	8b 7d 18             	mov    0x18(%ebp),%edi
  8028b0:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8028b3:	cd 30                	int    $0x30
  8028b5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8028b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8028bb:	83 c4 10             	add    $0x10,%esp
  8028be:	5b                   	pop    %ebx
  8028bf:	5e                   	pop    %esi
  8028c0:	5f                   	pop    %edi
  8028c1:	5d                   	pop    %ebp
  8028c2:	c3                   	ret    

008028c3 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8028c3:	55                   	push   %ebp
  8028c4:	89 e5                	mov    %esp,%ebp
  8028c6:	83 ec 04             	sub    $0x4,%esp
  8028c9:	8b 45 10             	mov    0x10(%ebp),%eax
  8028cc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8028cf:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8028d2:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8028d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8028d9:	6a 00                	push   $0x0
  8028db:	51                   	push   %ecx
  8028dc:	52                   	push   %edx
  8028dd:	ff 75 0c             	pushl  0xc(%ebp)
  8028e0:	50                   	push   %eax
  8028e1:	6a 00                	push   $0x0
  8028e3:	e8 b0 ff ff ff       	call   802898 <syscall>
  8028e8:	83 c4 18             	add    $0x18,%esp
}
  8028eb:	90                   	nop
  8028ec:	c9                   	leave  
  8028ed:	c3                   	ret    

008028ee <sys_cgetc>:

int
sys_cgetc(void)
{
  8028ee:	55                   	push   %ebp
  8028ef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8028f1:	6a 00                	push   $0x0
  8028f3:	6a 00                	push   $0x0
  8028f5:	6a 00                	push   $0x0
  8028f7:	6a 00                	push   $0x0
  8028f9:	6a 00                	push   $0x0
  8028fb:	6a 02                	push   $0x2
  8028fd:	e8 96 ff ff ff       	call   802898 <syscall>
  802902:	83 c4 18             	add    $0x18,%esp
}
  802905:	c9                   	leave  
  802906:	c3                   	ret    

00802907 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802907:	55                   	push   %ebp
  802908:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80290a:	6a 00                	push   $0x0
  80290c:	6a 00                	push   $0x0
  80290e:	6a 00                	push   $0x0
  802910:	6a 00                	push   $0x0
  802912:	6a 00                	push   $0x0
  802914:	6a 03                	push   $0x3
  802916:	e8 7d ff ff ff       	call   802898 <syscall>
  80291b:	83 c4 18             	add    $0x18,%esp
}
  80291e:	90                   	nop
  80291f:	c9                   	leave  
  802920:	c3                   	ret    

00802921 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802921:	55                   	push   %ebp
  802922:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802924:	6a 00                	push   $0x0
  802926:	6a 00                	push   $0x0
  802928:	6a 00                	push   $0x0
  80292a:	6a 00                	push   $0x0
  80292c:	6a 00                	push   $0x0
  80292e:	6a 04                	push   $0x4
  802930:	e8 63 ff ff ff       	call   802898 <syscall>
  802935:	83 c4 18             	add    $0x18,%esp
}
  802938:	90                   	nop
  802939:	c9                   	leave  
  80293a:	c3                   	ret    

0080293b <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80293b:	55                   	push   %ebp
  80293c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80293e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802941:	8b 45 08             	mov    0x8(%ebp),%eax
  802944:	6a 00                	push   $0x0
  802946:	6a 00                	push   $0x0
  802948:	6a 00                	push   $0x0
  80294a:	52                   	push   %edx
  80294b:	50                   	push   %eax
  80294c:	6a 08                	push   $0x8
  80294e:	e8 45 ff ff ff       	call   802898 <syscall>
  802953:	83 c4 18             	add    $0x18,%esp
}
  802956:	c9                   	leave  
  802957:	c3                   	ret    

00802958 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802958:	55                   	push   %ebp
  802959:	89 e5                	mov    %esp,%ebp
  80295b:	56                   	push   %esi
  80295c:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80295d:	8b 75 18             	mov    0x18(%ebp),%esi
  802960:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802963:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802966:	8b 55 0c             	mov    0xc(%ebp),%edx
  802969:	8b 45 08             	mov    0x8(%ebp),%eax
  80296c:	56                   	push   %esi
  80296d:	53                   	push   %ebx
  80296e:	51                   	push   %ecx
  80296f:	52                   	push   %edx
  802970:	50                   	push   %eax
  802971:	6a 09                	push   $0x9
  802973:	e8 20 ff ff ff       	call   802898 <syscall>
  802978:	83 c4 18             	add    $0x18,%esp
}
  80297b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80297e:	5b                   	pop    %ebx
  80297f:	5e                   	pop    %esi
  802980:	5d                   	pop    %ebp
  802981:	c3                   	ret    

00802982 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802982:	55                   	push   %ebp
  802983:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802985:	6a 00                	push   $0x0
  802987:	6a 00                	push   $0x0
  802989:	6a 00                	push   $0x0
  80298b:	6a 00                	push   $0x0
  80298d:	ff 75 08             	pushl  0x8(%ebp)
  802990:	6a 0a                	push   $0xa
  802992:	e8 01 ff ff ff       	call   802898 <syscall>
  802997:	83 c4 18             	add    $0x18,%esp
}
  80299a:	c9                   	leave  
  80299b:	c3                   	ret    

0080299c <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80299c:	55                   	push   %ebp
  80299d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80299f:	6a 00                	push   $0x0
  8029a1:	6a 00                	push   $0x0
  8029a3:	6a 00                	push   $0x0
  8029a5:	ff 75 0c             	pushl  0xc(%ebp)
  8029a8:	ff 75 08             	pushl  0x8(%ebp)
  8029ab:	6a 0b                	push   $0xb
  8029ad:	e8 e6 fe ff ff       	call   802898 <syscall>
  8029b2:	83 c4 18             	add    $0x18,%esp
}
  8029b5:	c9                   	leave  
  8029b6:	c3                   	ret    

008029b7 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8029b7:	55                   	push   %ebp
  8029b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8029ba:	6a 00                	push   $0x0
  8029bc:	6a 00                	push   $0x0
  8029be:	6a 00                	push   $0x0
  8029c0:	6a 00                	push   $0x0
  8029c2:	6a 00                	push   $0x0
  8029c4:	6a 0c                	push   $0xc
  8029c6:	e8 cd fe ff ff       	call   802898 <syscall>
  8029cb:	83 c4 18             	add    $0x18,%esp
}
  8029ce:	c9                   	leave  
  8029cf:	c3                   	ret    

008029d0 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8029d0:	55                   	push   %ebp
  8029d1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8029d3:	6a 00                	push   $0x0
  8029d5:	6a 00                	push   $0x0
  8029d7:	6a 00                	push   $0x0
  8029d9:	6a 00                	push   $0x0
  8029db:	6a 00                	push   $0x0
  8029dd:	6a 0d                	push   $0xd
  8029df:	e8 b4 fe ff ff       	call   802898 <syscall>
  8029e4:	83 c4 18             	add    $0x18,%esp
}
  8029e7:	c9                   	leave  
  8029e8:	c3                   	ret    

008029e9 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8029e9:	55                   	push   %ebp
  8029ea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8029ec:	6a 00                	push   $0x0
  8029ee:	6a 00                	push   $0x0
  8029f0:	6a 00                	push   $0x0
  8029f2:	6a 00                	push   $0x0
  8029f4:	6a 00                	push   $0x0
  8029f6:	6a 0e                	push   $0xe
  8029f8:	e8 9b fe ff ff       	call   802898 <syscall>
  8029fd:	83 c4 18             	add    $0x18,%esp
}
  802a00:	c9                   	leave  
  802a01:	c3                   	ret    

00802a02 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802a02:	55                   	push   %ebp
  802a03:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802a05:	6a 00                	push   $0x0
  802a07:	6a 00                	push   $0x0
  802a09:	6a 00                	push   $0x0
  802a0b:	6a 00                	push   $0x0
  802a0d:	6a 00                	push   $0x0
  802a0f:	6a 0f                	push   $0xf
  802a11:	e8 82 fe ff ff       	call   802898 <syscall>
  802a16:	83 c4 18             	add    $0x18,%esp
}
  802a19:	c9                   	leave  
  802a1a:	c3                   	ret    

00802a1b <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802a1b:	55                   	push   %ebp
  802a1c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802a1e:	6a 00                	push   $0x0
  802a20:	6a 00                	push   $0x0
  802a22:	6a 00                	push   $0x0
  802a24:	6a 00                	push   $0x0
  802a26:	ff 75 08             	pushl  0x8(%ebp)
  802a29:	6a 10                	push   $0x10
  802a2b:	e8 68 fe ff ff       	call   802898 <syscall>
  802a30:	83 c4 18             	add    $0x18,%esp
}
  802a33:	c9                   	leave  
  802a34:	c3                   	ret    

00802a35 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802a35:	55                   	push   %ebp
  802a36:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802a38:	6a 00                	push   $0x0
  802a3a:	6a 00                	push   $0x0
  802a3c:	6a 00                	push   $0x0
  802a3e:	6a 00                	push   $0x0
  802a40:	6a 00                	push   $0x0
  802a42:	6a 11                	push   $0x11
  802a44:	e8 4f fe ff ff       	call   802898 <syscall>
  802a49:	83 c4 18             	add    $0x18,%esp
}
  802a4c:	90                   	nop
  802a4d:	c9                   	leave  
  802a4e:	c3                   	ret    

00802a4f <sys_cputc>:

void
sys_cputc(const char c)
{
  802a4f:	55                   	push   %ebp
  802a50:	89 e5                	mov    %esp,%ebp
  802a52:	83 ec 04             	sub    $0x4,%esp
  802a55:	8b 45 08             	mov    0x8(%ebp),%eax
  802a58:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802a5b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802a5f:	6a 00                	push   $0x0
  802a61:	6a 00                	push   $0x0
  802a63:	6a 00                	push   $0x0
  802a65:	6a 00                	push   $0x0
  802a67:	50                   	push   %eax
  802a68:	6a 01                	push   $0x1
  802a6a:	e8 29 fe ff ff       	call   802898 <syscall>
  802a6f:	83 c4 18             	add    $0x18,%esp
}
  802a72:	90                   	nop
  802a73:	c9                   	leave  
  802a74:	c3                   	ret    

00802a75 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802a75:	55                   	push   %ebp
  802a76:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802a78:	6a 00                	push   $0x0
  802a7a:	6a 00                	push   $0x0
  802a7c:	6a 00                	push   $0x0
  802a7e:	6a 00                	push   $0x0
  802a80:	6a 00                	push   $0x0
  802a82:	6a 14                	push   $0x14
  802a84:	e8 0f fe ff ff       	call   802898 <syscall>
  802a89:	83 c4 18             	add    $0x18,%esp
}
  802a8c:	90                   	nop
  802a8d:	c9                   	leave  
  802a8e:	c3                   	ret    

00802a8f <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802a8f:	55                   	push   %ebp
  802a90:	89 e5                	mov    %esp,%ebp
  802a92:	83 ec 04             	sub    $0x4,%esp
  802a95:	8b 45 10             	mov    0x10(%ebp),%eax
  802a98:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802a9b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802a9e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802aa2:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa5:	6a 00                	push   $0x0
  802aa7:	51                   	push   %ecx
  802aa8:	52                   	push   %edx
  802aa9:	ff 75 0c             	pushl  0xc(%ebp)
  802aac:	50                   	push   %eax
  802aad:	6a 15                	push   $0x15
  802aaf:	e8 e4 fd ff ff       	call   802898 <syscall>
  802ab4:	83 c4 18             	add    $0x18,%esp
}
  802ab7:	c9                   	leave  
  802ab8:	c3                   	ret    

00802ab9 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802ab9:	55                   	push   %ebp
  802aba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802abc:	8b 55 10             	mov    0x10(%ebp),%edx
  802abf:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ac2:	6a 00                	push   $0x0
  802ac4:	6a 00                	push   $0x0
  802ac6:	52                   	push   %edx
  802ac7:	50                   	push   %eax
  802ac8:	ff 75 08             	pushl  0x8(%ebp)
  802acb:	6a 16                	push   $0x16
  802acd:	e8 c6 fd ff ff       	call   802898 <syscall>
  802ad2:	83 c4 18             	add    $0x18,%esp
}
  802ad5:	c9                   	leave  
  802ad6:	c3                   	ret    

00802ad7 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802ad7:	55                   	push   %ebp
  802ad8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802ada:	8b 55 0c             	mov    0xc(%ebp),%edx
  802add:	8b 45 08             	mov    0x8(%ebp),%eax
  802ae0:	6a 00                	push   $0x0
  802ae2:	6a 00                	push   $0x0
  802ae4:	6a 00                	push   $0x0
  802ae6:	52                   	push   %edx
  802ae7:	50                   	push   %eax
  802ae8:	6a 17                	push   $0x17
  802aea:	e8 a9 fd ff ff       	call   802898 <syscall>
  802aef:	83 c4 18             	add    $0x18,%esp
}
  802af2:	c9                   	leave  
  802af3:	c3                   	ret    

00802af4 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802af4:	55                   	push   %ebp
  802af5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802af7:	8b 55 0c             	mov    0xc(%ebp),%edx
  802afa:	8b 45 08             	mov    0x8(%ebp),%eax
  802afd:	6a 00                	push   $0x0
  802aff:	6a 00                	push   $0x0
  802b01:	6a 00                	push   $0x0
  802b03:	52                   	push   %edx
  802b04:	50                   	push   %eax
  802b05:	6a 18                	push   $0x18
  802b07:	e8 8c fd ff ff       	call   802898 <syscall>
  802b0c:	83 c4 18             	add    $0x18,%esp
}
  802b0f:	c9                   	leave  
  802b10:	c3                   	ret    

00802b11 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802b11:	55                   	push   %ebp
  802b12:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802b14:	8b 45 08             	mov    0x8(%ebp),%eax
  802b17:	6a 00                	push   $0x0
  802b19:	ff 75 14             	pushl  0x14(%ebp)
  802b1c:	ff 75 10             	pushl  0x10(%ebp)
  802b1f:	ff 75 0c             	pushl  0xc(%ebp)
  802b22:	50                   	push   %eax
  802b23:	6a 19                	push   $0x19
  802b25:	e8 6e fd ff ff       	call   802898 <syscall>
  802b2a:	83 c4 18             	add    $0x18,%esp
}
  802b2d:	c9                   	leave  
  802b2e:	c3                   	ret    

00802b2f <sys_run_env>:

void sys_run_env(int32 envId)
{
  802b2f:	55                   	push   %ebp
  802b30:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802b32:	8b 45 08             	mov    0x8(%ebp),%eax
  802b35:	6a 00                	push   $0x0
  802b37:	6a 00                	push   $0x0
  802b39:	6a 00                	push   $0x0
  802b3b:	6a 00                	push   $0x0
  802b3d:	50                   	push   %eax
  802b3e:	6a 1a                	push   $0x1a
  802b40:	e8 53 fd ff ff       	call   802898 <syscall>
  802b45:	83 c4 18             	add    $0x18,%esp
}
  802b48:	90                   	nop
  802b49:	c9                   	leave  
  802b4a:	c3                   	ret    

00802b4b <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802b4b:	55                   	push   %ebp
  802b4c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802b4e:	8b 45 08             	mov    0x8(%ebp),%eax
  802b51:	6a 00                	push   $0x0
  802b53:	6a 00                	push   $0x0
  802b55:	6a 00                	push   $0x0
  802b57:	6a 00                	push   $0x0
  802b59:	50                   	push   %eax
  802b5a:	6a 1b                	push   $0x1b
  802b5c:	e8 37 fd ff ff       	call   802898 <syscall>
  802b61:	83 c4 18             	add    $0x18,%esp
}
  802b64:	c9                   	leave  
  802b65:	c3                   	ret    

00802b66 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802b66:	55                   	push   %ebp
  802b67:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802b69:	6a 00                	push   $0x0
  802b6b:	6a 00                	push   $0x0
  802b6d:	6a 00                	push   $0x0
  802b6f:	6a 00                	push   $0x0
  802b71:	6a 00                	push   $0x0
  802b73:	6a 05                	push   $0x5
  802b75:	e8 1e fd ff ff       	call   802898 <syscall>
  802b7a:	83 c4 18             	add    $0x18,%esp
}
  802b7d:	c9                   	leave  
  802b7e:	c3                   	ret    

00802b7f <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802b7f:	55                   	push   %ebp
  802b80:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802b82:	6a 00                	push   $0x0
  802b84:	6a 00                	push   $0x0
  802b86:	6a 00                	push   $0x0
  802b88:	6a 00                	push   $0x0
  802b8a:	6a 00                	push   $0x0
  802b8c:	6a 06                	push   $0x6
  802b8e:	e8 05 fd ff ff       	call   802898 <syscall>
  802b93:	83 c4 18             	add    $0x18,%esp
}
  802b96:	c9                   	leave  
  802b97:	c3                   	ret    

00802b98 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802b98:	55                   	push   %ebp
  802b99:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802b9b:	6a 00                	push   $0x0
  802b9d:	6a 00                	push   $0x0
  802b9f:	6a 00                	push   $0x0
  802ba1:	6a 00                	push   $0x0
  802ba3:	6a 00                	push   $0x0
  802ba5:	6a 07                	push   $0x7
  802ba7:	e8 ec fc ff ff       	call   802898 <syscall>
  802bac:	83 c4 18             	add    $0x18,%esp
}
  802baf:	c9                   	leave  
  802bb0:	c3                   	ret    

00802bb1 <sys_exit_env>:


void sys_exit_env(void)
{
  802bb1:	55                   	push   %ebp
  802bb2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802bb4:	6a 00                	push   $0x0
  802bb6:	6a 00                	push   $0x0
  802bb8:	6a 00                	push   $0x0
  802bba:	6a 00                	push   $0x0
  802bbc:	6a 00                	push   $0x0
  802bbe:	6a 1c                	push   $0x1c
  802bc0:	e8 d3 fc ff ff       	call   802898 <syscall>
  802bc5:	83 c4 18             	add    $0x18,%esp
}
  802bc8:	90                   	nop
  802bc9:	c9                   	leave  
  802bca:	c3                   	ret    

00802bcb <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802bcb:	55                   	push   %ebp
  802bcc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802bce:	6a 00                	push   $0x0
  802bd0:	6a 00                	push   $0x0
  802bd2:	ff 75 10             	pushl  0x10(%ebp)
  802bd5:	ff 75 0c             	pushl  0xc(%ebp)
  802bd8:	ff 75 08             	pushl  0x8(%ebp)
  802bdb:	6a 13                	push   $0x13
  802bdd:	e8 b6 fc ff ff       	call   802898 <syscall>
  802be2:	83 c4 18             	add    $0x18,%esp
	return ;
  802be5:	90                   	nop
}
  802be6:	c9                   	leave  
  802be7:	c3                   	ret    

00802be8 <sys_rcr2>:
uint32 sys_rcr2()
{
  802be8:	55                   	push   %ebp
  802be9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802beb:	6a 00                	push   $0x0
  802bed:	6a 00                	push   $0x0
  802bef:	6a 00                	push   $0x0
  802bf1:	6a 00                	push   $0x0
  802bf3:	6a 00                	push   $0x0
  802bf5:	6a 1e                	push   $0x1e
  802bf7:	e8 9c fc ff ff       	call   802898 <syscall>
  802bfc:	83 c4 18             	add    $0x18,%esp
}
  802bff:	c9                   	leave  
  802c00:	c3                   	ret    

00802c01 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802c01:	55                   	push   %ebp
  802c02:	89 e5                	mov    %esp,%ebp
  802c04:	83 ec 04             	sub    $0x4,%esp
  802c07:	8b 45 08             	mov    0x8(%ebp),%eax
  802c0a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802c0d:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802c11:	6a 00                	push   $0x0
  802c13:	6a 00                	push   $0x0
  802c15:	6a 00                	push   $0x0
  802c17:	6a 00                	push   $0x0
  802c19:	50                   	push   %eax
  802c1a:	6a 1f                	push   $0x1f
  802c1c:	e8 77 fc ff ff       	call   802898 <syscall>
  802c21:	83 c4 18             	add    $0x18,%esp
	return ;
  802c24:	90                   	nop
}
  802c25:	c9                   	leave  
  802c26:	c3                   	ret    

00802c27 <rsttst>:
void rsttst()
{
  802c27:	55                   	push   %ebp
  802c28:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802c2a:	6a 00                	push   $0x0
  802c2c:	6a 00                	push   $0x0
  802c2e:	6a 00                	push   $0x0
  802c30:	6a 00                	push   $0x0
  802c32:	6a 00                	push   $0x0
  802c34:	6a 21                	push   $0x21
  802c36:	e8 5d fc ff ff       	call   802898 <syscall>
  802c3b:	83 c4 18             	add    $0x18,%esp
	return ;
  802c3e:	90                   	nop
}
  802c3f:	c9                   	leave  
  802c40:	c3                   	ret    

00802c41 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802c41:	55                   	push   %ebp
  802c42:	89 e5                	mov    %esp,%ebp
  802c44:	83 ec 04             	sub    $0x4,%esp
  802c47:	8b 45 14             	mov    0x14(%ebp),%eax
  802c4a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802c4d:	8b 55 18             	mov    0x18(%ebp),%edx
  802c50:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802c54:	52                   	push   %edx
  802c55:	50                   	push   %eax
  802c56:	ff 75 10             	pushl  0x10(%ebp)
  802c59:	ff 75 0c             	pushl  0xc(%ebp)
  802c5c:	ff 75 08             	pushl  0x8(%ebp)
  802c5f:	6a 20                	push   $0x20
  802c61:	e8 32 fc ff ff       	call   802898 <syscall>
  802c66:	83 c4 18             	add    $0x18,%esp
	return ;
  802c69:	90                   	nop
}
  802c6a:	c9                   	leave  
  802c6b:	c3                   	ret    

00802c6c <chktst>:
void chktst(uint32 n)
{
  802c6c:	55                   	push   %ebp
  802c6d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802c6f:	6a 00                	push   $0x0
  802c71:	6a 00                	push   $0x0
  802c73:	6a 00                	push   $0x0
  802c75:	6a 00                	push   $0x0
  802c77:	ff 75 08             	pushl  0x8(%ebp)
  802c7a:	6a 22                	push   $0x22
  802c7c:	e8 17 fc ff ff       	call   802898 <syscall>
  802c81:	83 c4 18             	add    $0x18,%esp
	return ;
  802c84:	90                   	nop
}
  802c85:	c9                   	leave  
  802c86:	c3                   	ret    

00802c87 <inctst>:

void inctst()
{
  802c87:	55                   	push   %ebp
  802c88:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802c8a:	6a 00                	push   $0x0
  802c8c:	6a 00                	push   $0x0
  802c8e:	6a 00                	push   $0x0
  802c90:	6a 00                	push   $0x0
  802c92:	6a 00                	push   $0x0
  802c94:	6a 23                	push   $0x23
  802c96:	e8 fd fb ff ff       	call   802898 <syscall>
  802c9b:	83 c4 18             	add    $0x18,%esp
	return ;
  802c9e:	90                   	nop
}
  802c9f:	c9                   	leave  
  802ca0:	c3                   	ret    

00802ca1 <gettst>:
uint32 gettst()
{
  802ca1:	55                   	push   %ebp
  802ca2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802ca4:	6a 00                	push   $0x0
  802ca6:	6a 00                	push   $0x0
  802ca8:	6a 00                	push   $0x0
  802caa:	6a 00                	push   $0x0
  802cac:	6a 00                	push   $0x0
  802cae:	6a 24                	push   $0x24
  802cb0:	e8 e3 fb ff ff       	call   802898 <syscall>
  802cb5:	83 c4 18             	add    $0x18,%esp
}
  802cb8:	c9                   	leave  
  802cb9:	c3                   	ret    

00802cba <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802cba:	55                   	push   %ebp
  802cbb:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802cbd:	6a 00                	push   $0x0
  802cbf:	6a 00                	push   $0x0
  802cc1:	6a 00                	push   $0x0
  802cc3:	6a 00                	push   $0x0
  802cc5:	6a 00                	push   $0x0
  802cc7:	6a 25                	push   $0x25
  802cc9:	e8 ca fb ff ff       	call   802898 <syscall>
  802cce:	83 c4 18             	add    $0x18,%esp
  802cd1:	a3 48 50 90 00       	mov    %eax,0x905048
	return uheapPlaceStrategy ;
  802cd6:	a1 48 50 90 00       	mov    0x905048,%eax
}
  802cdb:	c9                   	leave  
  802cdc:	c3                   	ret    

00802cdd <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802cdd:	55                   	push   %ebp
  802cde:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802ce0:	8b 45 08             	mov    0x8(%ebp),%eax
  802ce3:	a3 48 50 90 00       	mov    %eax,0x905048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802ce8:	6a 00                	push   $0x0
  802cea:	6a 00                	push   $0x0
  802cec:	6a 00                	push   $0x0
  802cee:	6a 00                	push   $0x0
  802cf0:	ff 75 08             	pushl  0x8(%ebp)
  802cf3:	6a 26                	push   $0x26
  802cf5:	e8 9e fb ff ff       	call   802898 <syscall>
  802cfa:	83 c4 18             	add    $0x18,%esp
	return ;
  802cfd:	90                   	nop
}
  802cfe:	c9                   	leave  
  802cff:	c3                   	ret    

00802d00 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802d00:	55                   	push   %ebp
  802d01:	89 e5                	mov    %esp,%ebp
  802d03:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802d04:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802d07:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802d0a:	8b 55 0c             	mov    0xc(%ebp),%edx
  802d0d:	8b 45 08             	mov    0x8(%ebp),%eax
  802d10:	6a 00                	push   $0x0
  802d12:	53                   	push   %ebx
  802d13:	51                   	push   %ecx
  802d14:	52                   	push   %edx
  802d15:	50                   	push   %eax
  802d16:	6a 27                	push   $0x27
  802d18:	e8 7b fb ff ff       	call   802898 <syscall>
  802d1d:	83 c4 18             	add    $0x18,%esp
}
  802d20:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802d23:	c9                   	leave  
  802d24:	c3                   	ret    

00802d25 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802d25:	55                   	push   %ebp
  802d26:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802d28:	8b 55 0c             	mov    0xc(%ebp),%edx
  802d2b:	8b 45 08             	mov    0x8(%ebp),%eax
  802d2e:	6a 00                	push   $0x0
  802d30:	6a 00                	push   $0x0
  802d32:	6a 00                	push   $0x0
  802d34:	52                   	push   %edx
  802d35:	50                   	push   %eax
  802d36:	6a 28                	push   $0x28
  802d38:	e8 5b fb ff ff       	call   802898 <syscall>
  802d3d:	83 c4 18             	add    $0x18,%esp
}
  802d40:	c9                   	leave  
  802d41:	c3                   	ret    

00802d42 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802d42:	55                   	push   %ebp
  802d43:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802d45:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802d48:	8b 55 0c             	mov    0xc(%ebp),%edx
  802d4b:	8b 45 08             	mov    0x8(%ebp),%eax
  802d4e:	6a 00                	push   $0x0
  802d50:	51                   	push   %ecx
  802d51:	ff 75 10             	pushl  0x10(%ebp)
  802d54:	52                   	push   %edx
  802d55:	50                   	push   %eax
  802d56:	6a 29                	push   $0x29
  802d58:	e8 3b fb ff ff       	call   802898 <syscall>
  802d5d:	83 c4 18             	add    $0x18,%esp
}
  802d60:	c9                   	leave  
  802d61:	c3                   	ret    

00802d62 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802d62:	55                   	push   %ebp
  802d63:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802d65:	6a 00                	push   $0x0
  802d67:	6a 00                	push   $0x0
  802d69:	ff 75 10             	pushl  0x10(%ebp)
  802d6c:	ff 75 0c             	pushl  0xc(%ebp)
  802d6f:	ff 75 08             	pushl  0x8(%ebp)
  802d72:	6a 12                	push   $0x12
  802d74:	e8 1f fb ff ff       	call   802898 <syscall>
  802d79:	83 c4 18             	add    $0x18,%esp
	return ;
  802d7c:	90                   	nop
}
  802d7d:	c9                   	leave  
  802d7e:	c3                   	ret    

00802d7f <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802d7f:	55                   	push   %ebp
  802d80:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802d82:	8b 55 0c             	mov    0xc(%ebp),%edx
  802d85:	8b 45 08             	mov    0x8(%ebp),%eax
  802d88:	6a 00                	push   $0x0
  802d8a:	6a 00                	push   $0x0
  802d8c:	6a 00                	push   $0x0
  802d8e:	52                   	push   %edx
  802d8f:	50                   	push   %eax
  802d90:	6a 2a                	push   $0x2a
  802d92:	e8 01 fb ff ff       	call   802898 <syscall>
  802d97:	83 c4 18             	add    $0x18,%esp
	return;
  802d9a:	90                   	nop
}
  802d9b:	c9                   	leave  
  802d9c:	c3                   	ret    

00802d9d <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802d9d:	55                   	push   %ebp
  802d9e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802da0:	6a 00                	push   $0x0
  802da2:	6a 00                	push   $0x0
  802da4:	6a 00                	push   $0x0
  802da6:	6a 00                	push   $0x0
  802da8:	6a 00                	push   $0x0
  802daa:	6a 2b                	push   $0x2b
  802dac:	e8 e7 fa ff ff       	call   802898 <syscall>
  802db1:	83 c4 18             	add    $0x18,%esp
}
  802db4:	c9                   	leave  
  802db5:	c3                   	ret    

00802db6 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802db6:	55                   	push   %ebp
  802db7:	89 e5                	mov    %esp,%ebp
  802db9:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802dbc:	83 ec 04             	sub    $0x4,%esp
  802dbf:	68 36 42 80 00       	push   $0x804236
  802dc4:	68 0a 01 00 00       	push   $0x10a
  802dc9:	68 46 42 80 00       	push   $0x804246
  802dce:	e8 ad da ff ff       	call   800880 <_panic>

00802dd3 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802dd3:	55                   	push   %ebp
  802dd4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802dd6:	6a 00                	push   $0x0
  802dd8:	6a 00                	push   $0x0
  802dda:	6a 00                	push   $0x0
  802ddc:	ff 75 0c             	pushl  0xc(%ebp)
  802ddf:	ff 75 08             	pushl  0x8(%ebp)
  802de2:	6a 33                	push   $0x33
  802de4:	e8 af fa ff ff       	call   802898 <syscall>
  802de9:	83 c4 18             	add    $0x18,%esp
	return;
  802dec:	90                   	nop
}
  802ded:	c9                   	leave  
  802dee:	c3                   	ret    

00802def <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802def:	55                   	push   %ebp
  802df0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802df2:	6a 00                	push   $0x0
  802df4:	6a 00                	push   $0x0
  802df6:	6a 00                	push   $0x0
  802df8:	ff 75 0c             	pushl  0xc(%ebp)
  802dfb:	ff 75 08             	pushl  0x8(%ebp)
  802dfe:	6a 34                	push   $0x34
  802e00:	e8 93 fa ff ff       	call   802898 <syscall>
  802e05:	83 c4 18             	add    $0x18,%esp
	return ;
  802e08:	90                   	nop
}
  802e09:	c9                   	leave  
  802e0a:	c3                   	ret    

00802e0b <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802e0b:	55                   	push   %ebp
  802e0c:	89 e5                	mov    %esp,%ebp
  802e0e:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802e11:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802e18:	eb 36                	jmp    802e50 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802e1a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e1d:	c1 e0 04             	shl    $0x4,%eax
  802e20:	05 60 50 90 00       	add    $0x905060,%eax
  802e25:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802e2b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e2e:	c1 e0 04             	shl    $0x4,%eax
  802e31:	05 64 50 90 00       	add    $0x905064,%eax
  802e36:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802e3c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e3f:	c1 e0 04             	shl    $0x4,%eax
  802e42:	05 6c 50 90 00       	add    $0x90506c,%eax
  802e47:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802e4d:	ff 45 fc             	incl   -0x4(%ebp)
  802e50:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802e54:	7e c4                	jle    802e1a <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802e56:	90                   	nop
  802e57:	c9                   	leave  
  802e58:	c3                   	ret    

00802e59 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802e59:	55                   	push   %ebp
  802e5a:	89 e5                	mov    %esp,%ebp
  802e5c:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802e5f:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802e66:	eb 24                	jmp    802e8c <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802e68:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e6b:	c1 e0 04             	shl    $0x4,%eax
  802e6e:	05 6c 50 90 00       	add    $0x90506c,%eax
  802e73:	8b 00                	mov    (%eax),%eax
  802e75:	83 ec 04             	sub    $0x4,%esp
  802e78:	50                   	push   %eax
  802e79:	ff 75 f4             	pushl  -0xc(%ebp)
  802e7c:	68 54 42 80 00       	push   $0x804254
  802e81:	e8 c8 dc ff ff       	call   800b4e <cprintf>
  802e86:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802e89:	ff 45 f4             	incl   -0xc(%ebp)
  802e8c:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802e90:	7e d6                	jle    802e68 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802e92:	90                   	nop
  802e93:	c9                   	leave  
  802e94:	c3                   	ret    

00802e95 <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  802e95:	55                   	push   %ebp
  802e96:	89 e5                	mov    %esp,%ebp
  802e98:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  802e9b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802e9f:	75 07                	jne    802ea8 <get_block_size+0x13>
  802ea1:	b8 00 00 00 00       	mov    $0x0,%eax
  802ea6:	eb 1c                	jmp    802ec4 <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802ea8:	8b 45 08             	mov    0x8(%ebp),%eax
  802eab:	83 e8 0a             	sub    $0xa,%eax
  802eae:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  802eb1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802eb4:	8a 00                	mov    (%eax),%al
  802eb6:	0f b6 c0             	movzbl %al,%eax
  802eb9:	ba 01 00 00 00       	mov    $0x1,%edx
  802ebe:	88 c1                	mov    %al,%cl
  802ec0:	d3 e2                	shl    %cl,%edx
  802ec2:	89 d0                	mov    %edx,%eax
}
  802ec4:	c9                   	leave  
  802ec5:	c3                   	ret    

00802ec6 <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  802ec6:	55                   	push   %ebp
  802ec7:	89 e5                	mov    %esp,%ebp
  802ec9:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  802ecc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ed0:	74 09                	je     802edb <alloc_block+0x15>
  802ed2:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  802ed9:	76 0a                	jbe    802ee5 <alloc_block+0x1f>
  802edb:	b8 00 00 00 00       	mov    $0x0,%eax
  802ee0:	e9 45 03 00 00       	jmp    80322a <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  802ee5:	8b 45 08             	mov    0x8(%ebp),%eax
  802ee8:	83 c0 0a             	add    $0xa,%eax
  802eeb:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802eee:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  802ef2:	eb 1b                	jmp    802f0f <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802ef4:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802ef8:	ba 01 00 00 00       	mov    $0x1,%edx
  802efd:	88 c1                	mov    %al,%cl
  802eff:	d3 e2                	shl    %cl,%edx
  802f01:	89 d0                	mov    %edx,%eax
  802f03:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802f06:	73 0f                	jae    802f17 <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802f08:	8a 45 f7             	mov    -0x9(%ebp),%al
  802f0b:	40                   	inc    %eax
  802f0c:	88 45 f7             	mov    %al,-0x9(%ebp)
  802f0f:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802f13:	76 df                	jbe    802ef4 <alloc_block+0x2e>
  802f15:	eb 01                	jmp    802f18 <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802f17:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  802f18:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802f1c:	76 0a                	jbe    802f28 <alloc_block+0x62>
  802f1e:	b8 00 00 00 00       	mov    $0x0,%eax
  802f23:	e9 02 03 00 00       	jmp    80322a <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802f28:	8a 45 f7             	mov    -0x9(%ebp),%al
  802f2b:	88 45 f6             	mov    %al,-0xa(%ebp)
  802f2e:	eb 19                	jmp    802f49 <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802f30:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802f34:	c1 e0 04             	shl    $0x4,%eax
  802f37:	05 60 50 90 00       	add    $0x905060,%eax
  802f3c:	8b 00                	mov    (%eax),%eax
  802f3e:	85 c0                	test   %eax,%eax
  802f40:	75 0f                	jne    802f51 <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802f42:	8a 45 f6             	mov    -0xa(%ebp),%al
  802f45:	40                   	inc    %eax
  802f46:	88 45 f6             	mov    %al,-0xa(%ebp)
  802f49:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802f4d:	76 e1                	jbe    802f30 <alloc_block+0x6a>
  802f4f:	eb 01                	jmp    802f52 <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802f51:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  802f52:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802f56:	0f 86 0b 01 00 00    	jbe    803067 <alloc_block+0x1a1>
		void *page =create_buddy_space();
  802f5c:	e8 19 ed ff ff       	call   801c7a <create_buddy_space>
  802f61:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  802f64:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802f68:	75 0a                	jne    802f74 <alloc_block+0xae>
  802f6a:	b8 00 00 00 00       	mov    $0x0,%eax
  802f6f:	e9 b6 02 00 00       	jmp    80322a <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  802f74:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f77:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  802f7a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f7d:	05 00 08 00 00       	add    $0x800,%eax
  802f82:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  802f85:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f88:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  802f8b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f8e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  802f92:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f95:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  802f98:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f9b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  802f9f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802fa3:	75 14                	jne    802fb9 <alloc_block+0xf3>
  802fa5:	83 ec 04             	sub    $0x4,%esp
  802fa8:	68 64 42 80 00       	push   $0x804264
  802fad:	6a 55                	push   $0x55
  802faf:	68 87 42 80 00       	push   $0x804287
  802fb4:	e8 c7 d8 ff ff       	call   800880 <_panic>
  802fb9:	8b 15 10 51 90 00    	mov    0x905110,%edx
  802fbf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fc2:	89 50 02             	mov    %edx,0x2(%eax)
  802fc5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fc8:	8b 40 02             	mov    0x2(%eax),%eax
  802fcb:	85 c0                	test   %eax,%eax
  802fcd:	74 0d                	je     802fdc <alloc_block+0x116>
  802fcf:	a1 10 51 90 00       	mov    0x905110,%eax
  802fd4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802fd7:	89 50 06             	mov    %edx,0x6(%eax)
  802fda:	eb 08                	jmp    802fe4 <alloc_block+0x11e>
  802fdc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fdf:	a3 14 51 90 00       	mov    %eax,0x905114
  802fe4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fe7:	a3 10 51 90 00       	mov    %eax,0x905110
  802fec:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fef:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ff6:	a1 1c 51 90 00       	mov    0x90511c,%eax
  802ffb:	40                   	inc    %eax
  802ffc:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  803001:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  803005:	75 14                	jne    80301b <alloc_block+0x155>
  803007:	83 ec 04             	sub    $0x4,%esp
  80300a:	68 64 42 80 00       	push   $0x804264
  80300f:	6a 56                	push   $0x56
  803011:	68 87 42 80 00       	push   $0x804287
  803016:	e8 65 d8 ff ff       	call   800880 <_panic>
  80301b:	8b 15 10 51 90 00    	mov    0x905110,%edx
  803021:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803024:	89 50 02             	mov    %edx,0x2(%eax)
  803027:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80302a:	8b 40 02             	mov    0x2(%eax),%eax
  80302d:	85 c0                	test   %eax,%eax
  80302f:	74 0d                	je     80303e <alloc_block+0x178>
  803031:	a1 10 51 90 00       	mov    0x905110,%eax
  803036:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803039:	89 50 06             	mov    %edx,0x6(%eax)
  80303c:	eb 08                	jmp    803046 <alloc_block+0x180>
  80303e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803041:	a3 14 51 90 00       	mov    %eax,0x905114
  803046:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803049:	a3 10 51 90 00       	mov    %eax,0x905110
  80304e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803051:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803058:	a1 1c 51 90 00       	mov    0x90511c,%eax
  80305d:	40                   	inc    %eax
  80305e:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  803063:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  803067:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80306b:	c1 e0 04             	shl    $0x4,%eax
  80306e:	05 60 50 90 00       	add    $0x905060,%eax
  803073:	8b 00                	mov    (%eax),%eax
  803075:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  803078:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80307c:	75 14                	jne    803092 <alloc_block+0x1cc>
  80307e:	83 ec 04             	sub    $0x4,%esp
  803081:	68 9f 42 80 00       	push   $0x80429f
  803086:	6a 5a                	push   $0x5a
  803088:	68 87 42 80 00       	push   $0x804287
  80308d:	e8 ee d7 ff ff       	call   800880 <_panic>
  803092:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803095:	8b 40 02             	mov    0x2(%eax),%eax
  803098:	85 c0                	test   %eax,%eax
  80309a:	74 11                	je     8030ad <alloc_block+0x1e7>
  80309c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80309f:	8b 40 02             	mov    0x2(%eax),%eax
  8030a2:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8030a5:	8b 52 06             	mov    0x6(%edx),%edx
  8030a8:	89 50 06             	mov    %edx,0x6(%eax)
  8030ab:	eb 15                	jmp    8030c2 <alloc_block+0x1fc>
  8030ad:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  8030b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030b4:	8b 40 06             	mov    0x6(%eax),%eax
  8030b7:	c1 e2 04             	shl    $0x4,%edx
  8030ba:	81 c2 64 50 90 00    	add    $0x905064,%edx
  8030c0:	89 02                	mov    %eax,(%edx)
  8030c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c5:	8b 40 06             	mov    0x6(%eax),%eax
  8030c8:	85 c0                	test   %eax,%eax
  8030ca:	74 11                	je     8030dd <alloc_block+0x217>
  8030cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030cf:	8b 40 06             	mov    0x6(%eax),%eax
  8030d2:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8030d5:	8b 52 02             	mov    0x2(%edx),%edx
  8030d8:	89 50 02             	mov    %edx,0x2(%eax)
  8030db:	eb 15                	jmp    8030f2 <alloc_block+0x22c>
  8030dd:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  8030e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030e4:	8b 40 02             	mov    0x2(%eax),%eax
  8030e7:	c1 e2 04             	shl    $0x4,%edx
  8030ea:	81 c2 60 50 90 00    	add    $0x905060,%edx
  8030f0:	89 02                	mov    %eax,(%edx)
  8030f2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030f5:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8030fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030ff:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803106:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80310a:	89 c2                	mov    %eax,%edx
  80310c:	c1 e2 04             	shl    $0x4,%edx
  80310f:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803115:	8b 12                	mov    (%edx),%edx
  803117:	4a                   	dec    %edx
  803118:	c1 e0 04             	shl    $0x4,%eax
  80311b:	05 6c 50 90 00       	add    $0x90506c,%eax
  803120:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  803122:	e9 e2 00 00 00       	jmp    803209 <alloc_block+0x343>
		foundLevel--;
  803127:	8a 45 f6             	mov    -0xa(%ebp),%al
  80312a:	48                   	dec    %eax
  80312b:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  80312e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803131:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  803134:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803138:	ba 01 00 00 00       	mov    $0x1,%edx
  80313d:	88 c1                	mov    %al,%cl
  80313f:	d3 e2                	shl    %cl,%edx
  803141:	89 d0                	mov    %edx,%eax
  803143:	89 c2                	mov    %eax,%edx
  803145:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803148:	01 d0                	add    %edx,%eax
  80314a:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  80314d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803150:	8a 55 f6             	mov    -0xa(%ebp),%dl
  803153:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  803155:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803158:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  80315c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80315f:	8a 55 f6             	mov    -0xa(%ebp),%dl
  803162:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  803164:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803167:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  80316b:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80316f:	75 14                	jne    803185 <alloc_block+0x2bf>
  803171:	83 ec 04             	sub    $0x4,%esp
  803174:	68 64 42 80 00       	push   $0x804264
  803179:	6a 63                	push   $0x63
  80317b:	68 87 42 80 00       	push   $0x804287
  803180:	e8 fb d6 ff ff       	call   800880 <_panic>
  803185:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803189:	c1 e0 04             	shl    $0x4,%eax
  80318c:	05 60 50 90 00       	add    $0x905060,%eax
  803191:	8b 10                	mov    (%eax),%edx
  803193:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803196:	89 50 02             	mov    %edx,0x2(%eax)
  803199:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80319c:	8b 40 02             	mov    0x2(%eax),%eax
  80319f:	85 c0                	test   %eax,%eax
  8031a1:	74 16                	je     8031b9 <alloc_block+0x2f3>
  8031a3:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8031a7:	c1 e0 04             	shl    $0x4,%eax
  8031aa:	05 60 50 90 00       	add    $0x905060,%eax
  8031af:	8b 00                	mov    (%eax),%eax
  8031b1:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8031b4:	89 50 06             	mov    %edx,0x6(%eax)
  8031b7:	eb 12                	jmp    8031cb <alloc_block+0x305>
  8031b9:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8031bd:	c1 e0 04             	shl    $0x4,%eax
  8031c0:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  8031c6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8031c9:	89 02                	mov    %eax,(%edx)
  8031cb:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8031cf:	c1 e0 04             	shl    $0x4,%eax
  8031d2:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  8031d8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8031db:	89 02                	mov    %eax,(%edx)
  8031dd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8031e0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8031e7:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8031eb:	89 c2                	mov    %eax,%edx
  8031ed:	c1 e2 04             	shl    $0x4,%edx
  8031f0:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  8031f6:	8b 12                	mov    (%edx),%edx
  8031f8:	42                   	inc    %edx
  8031f9:	c1 e0 04             	shl    $0x4,%eax
  8031fc:	05 6c 50 90 00       	add    $0x90506c,%eax
  803201:	89 10                	mov    %edx,(%eax)
	    block =left;
  803203:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803206:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  803209:	8a 45 f6             	mov    -0xa(%ebp),%al
  80320c:	3a 45 f7             	cmp    -0x9(%ebp),%al
  80320f:	0f 87 12 ff ff ff    	ja     803127 <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  803215:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803218:	8a 55 f7             	mov    -0x9(%ebp),%dl
  80321b:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  80321d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803220:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  803224:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803227:	83 c0 0a             	add    $0xa,%eax
}
  80322a:	c9                   	leave  
  80322b:	c3                   	ret    

0080322c <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  80322c:	55                   	push   %ebp
  80322d:	89 e5                	mov    %esp,%ebp
  80322f:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  803232:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803236:	0f 84 3c 02 00 00    	je     803478 <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  80323c:	8b 45 08             	mov    0x8(%ebp),%eax
  80323f:	83 e8 0a             	sub    $0xa,%eax
  803242:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  803245:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803248:	8a 40 01             	mov    0x1(%eax),%al
  80324b:	3c 01                	cmp    $0x1,%al
  80324d:	0f 84 28 02 00 00    	je     80347b <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  803253:	e9 5b 01 00 00       	jmp    8033b3 <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  803258:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80325b:	8a 00                	mov    (%eax),%al
  80325d:	0f b6 c0             	movzbl %al,%eax
  803260:	ba 01 00 00 00       	mov    $0x1,%edx
  803265:	88 c1                	mov    %al,%cl
  803267:	d3 e2                	shl    %cl,%edx
  803269:	89 d0                	mov    %edx,%eax
  80326b:	89 c2                	mov    %eax,%edx
  80326d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803270:	31 d0                	xor    %edx,%eax
  803272:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  803275:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803278:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  80327b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80327e:	8a 40 01             	mov    0x1(%eax),%al
  803281:	84 c0                	test   %al,%al
  803283:	0f 84 37 01 00 00    	je     8033c0 <free_block+0x194>
  803289:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80328c:	8a 10                	mov    (%eax),%dl
  80328e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803291:	8a 00                	mov    (%eax),%al
  803293:	38 c2                	cmp    %al,%dl
  803295:	0f 85 25 01 00 00    	jne    8033c0 <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  80329b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80329f:	75 14                	jne    8032b5 <free_block+0x89>
  8032a1:	83 ec 04             	sub    $0x4,%esp
  8032a4:	68 9f 42 80 00       	push   $0x80429f
  8032a9:	6a 7a                	push   $0x7a
  8032ab:	68 87 42 80 00       	push   $0x804287
  8032b0:	e8 cb d5 ff ff       	call   800880 <_panic>
  8032b5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032b8:	8b 40 02             	mov    0x2(%eax),%eax
  8032bb:	85 c0                	test   %eax,%eax
  8032bd:	74 11                	je     8032d0 <free_block+0xa4>
  8032bf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032c2:	8b 40 02             	mov    0x2(%eax),%eax
  8032c5:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8032c8:	8b 52 06             	mov    0x6(%edx),%edx
  8032cb:	89 50 06             	mov    %edx,0x6(%eax)
  8032ce:	eb 19                	jmp    8032e9 <free_block+0xbd>
  8032d0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032d3:	8a 00                	mov    (%eax),%al
  8032d5:	0f b6 d0             	movzbl %al,%edx
  8032d8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032db:	8b 40 06             	mov    0x6(%eax),%eax
  8032de:	c1 e2 04             	shl    $0x4,%edx
  8032e1:	81 c2 64 50 90 00    	add    $0x905064,%edx
  8032e7:	89 02                	mov    %eax,(%edx)
  8032e9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032ec:	8b 40 06             	mov    0x6(%eax),%eax
  8032ef:	85 c0                	test   %eax,%eax
  8032f1:	74 11                	je     803304 <free_block+0xd8>
  8032f3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032f6:	8b 40 06             	mov    0x6(%eax),%eax
  8032f9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8032fc:	8b 52 02             	mov    0x2(%edx),%edx
  8032ff:	89 50 02             	mov    %edx,0x2(%eax)
  803302:	eb 19                	jmp    80331d <free_block+0xf1>
  803304:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803307:	8a 00                	mov    (%eax),%al
  803309:	0f b6 d0             	movzbl %al,%edx
  80330c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80330f:	8b 40 02             	mov    0x2(%eax),%eax
  803312:	c1 e2 04             	shl    $0x4,%edx
  803315:	81 c2 60 50 90 00    	add    $0x905060,%edx
  80331b:	89 02                	mov    %eax,(%edx)
  80331d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803320:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803327:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80332a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803331:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803334:	8a 00                	mov    (%eax),%al
  803336:	0f b6 c0             	movzbl %al,%eax
  803339:	89 c2                	mov    %eax,%edx
  80333b:	c1 e2 04             	shl    $0x4,%edx
  80333e:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803344:	8b 12                	mov    (%edx),%edx
  803346:	4a                   	dec    %edx
  803347:	c1 e0 04             	shl    $0x4,%eax
  80334a:	05 6c 50 90 00       	add    $0x90506c,%eax
  80334f:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  803351:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803354:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803357:	39 c2                	cmp    %eax,%edx
  803359:	73 15                	jae    803370 <free_block+0x144>
			block->level =0;
  80335b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80335e:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  803361:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803364:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  803368:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80336b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80336e:	eb 0d                	jmp    80337d <free_block+0x151>
		} else {
			buddy->level =0;
  803370:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803373:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  803376:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803379:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  80337d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803380:	8a 00                	mov    (%eax),%al
  803382:	3c 0b                	cmp    $0xb,%al
  803384:	75 20                	jne    8033a6 <free_block+0x17a>
			block->level =0;
  803386:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803389:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  80338c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80338f:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  803393:	83 ec 0c             	sub    $0xc,%esp
  803396:	ff 75 f4             	pushl  -0xc(%ebp)
  803399:	e8 23 e9 ff ff       	call   801cc1 <delete_buddy_space>
  80339e:	83 c4 10             	add    $0x10,%esp
			return;
  8033a1:	e9 d6 00 00 00       	jmp    80347c <free_block+0x250>
		}
		block->level++;
  8033a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033a9:	8a 00                	mov    (%eax),%al
  8033ab:	8d 50 01             	lea    0x1(%eax),%edx
  8033ae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033b1:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  8033b3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033b6:	8a 00                	mov    (%eax),%al
  8033b8:	3c 0b                	cmp    $0xb,%al
  8033ba:	0f 86 98 fe ff ff    	jbe    803258 <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  8033c0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033c3:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  8033c7:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8033cb:	75 17                	jne    8033e4 <free_block+0x1b8>
  8033cd:	83 ec 04             	sub    $0x4,%esp
  8033d0:	68 c0 42 80 00       	push   $0x8042c0
  8033d5:	68 8c 00 00 00       	push   $0x8c
  8033da:	68 87 42 80 00       	push   $0x804287
  8033df:	e8 9c d4 ff ff       	call   800880 <_panic>
  8033e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033e7:	8a 00                	mov    (%eax),%al
  8033e9:	0f b6 c0             	movzbl %al,%eax
  8033ec:	c1 e0 04             	shl    $0x4,%eax
  8033ef:	05 64 50 90 00       	add    $0x905064,%eax
  8033f4:	8b 10                	mov    (%eax),%edx
  8033f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033f9:	89 50 06             	mov    %edx,0x6(%eax)
  8033fc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033ff:	8b 40 06             	mov    0x6(%eax),%eax
  803402:	85 c0                	test   %eax,%eax
  803404:	74 1a                	je     803420 <free_block+0x1f4>
  803406:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803409:	8a 00                	mov    (%eax),%al
  80340b:	0f b6 c0             	movzbl %al,%eax
  80340e:	c1 e0 04             	shl    $0x4,%eax
  803411:	05 64 50 90 00       	add    $0x905064,%eax
  803416:	8b 00                	mov    (%eax),%eax
  803418:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80341b:	89 50 02             	mov    %edx,0x2(%eax)
  80341e:	eb 16                	jmp    803436 <free_block+0x20a>
  803420:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803423:	8a 00                	mov    (%eax),%al
  803425:	0f b6 c0             	movzbl %al,%eax
  803428:	c1 e0 04             	shl    $0x4,%eax
  80342b:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  803431:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803434:	89 02                	mov    %eax,(%edx)
  803436:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803439:	8a 00                	mov    (%eax),%al
  80343b:	0f b6 c0             	movzbl %al,%eax
  80343e:	c1 e0 04             	shl    $0x4,%eax
  803441:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  803447:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80344a:	89 02                	mov    %eax,(%edx)
  80344c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80344f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803456:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803459:	8a 00                	mov    (%eax),%al
  80345b:	0f b6 c0             	movzbl %al,%eax
  80345e:	89 c2                	mov    %eax,%edx
  803460:	c1 e2 04             	shl    $0x4,%edx
  803463:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803469:	8b 12                	mov    (%edx),%edx
  80346b:	42                   	inc    %edx
  80346c:	c1 e0 04             	shl    $0x4,%eax
  80346f:	05 6c 50 90 00       	add    $0x90506c,%eax
  803474:	89 10                	mov    %edx,(%eax)
  803476:	eb 04                	jmp    80347c <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  803478:	90                   	nop
  803479:	eb 01                	jmp    80347c <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  80347b:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  80347c:	c9                   	leave  
  80347d:	c3                   	ret    

0080347e <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  80347e:	55                   	push   %ebp
  80347f:	89 e5                	mov    %esp,%ebp
  803481:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  803484:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803488:	75 13                	jne    80349d <realloc_block+0x1f>
  80348a:	83 ec 0c             	sub    $0xc,%esp
  80348d:	ff 75 0c             	pushl  0xc(%ebp)
  803490:	e8 31 fa ff ff       	call   802ec6 <alloc_block>
  803495:	83 c4 10             	add    $0x10,%esp
  803498:	e9 cb 01 00 00       	jmp    803668 <realloc_block+0x1ea>
	if (newSize == 0) {
  80349d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8034a1:	75 18                	jne    8034bb <realloc_block+0x3d>
		free_block(va);
  8034a3:	83 ec 0c             	sub    $0xc,%esp
  8034a6:	ff 75 08             	pushl  0x8(%ebp)
  8034a9:	e8 7e fd ff ff       	call   80322c <free_block>
  8034ae:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8034b1:	b8 00 00 00 00       	mov    $0x0,%eax
  8034b6:	e9 ad 01 00 00       	jmp    803668 <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  8034bb:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  8034c2:	76 0a                	jbe    8034ce <realloc_block+0x50>
  8034c4:	b8 00 00 00 00       	mov    $0x0,%eax
  8034c9:	e9 9a 01 00 00       	jmp    803668 <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  8034ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8034d1:	83 e8 0a             	sub    $0xa,%eax
  8034d4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  8034d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8034da:	83 c0 0a             	add    $0xa,%eax
  8034dd:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  8034e0:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  8034e4:	eb 07                	jmp    8034ed <realloc_block+0x6f>
  8034e6:	8a 45 f7             	mov    -0x9(%ebp),%al
  8034e9:	40                   	inc    %eax
  8034ea:	88 45 f7             	mov    %al,-0x9(%ebp)
  8034ed:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  8034f1:	ba 01 00 00 00       	mov    $0x1,%edx
  8034f6:	88 c1                	mov    %al,%cl
  8034f8:	d3 e2                	shl    %cl,%edx
  8034fa:	89 d0                	mov    %edx,%eax
  8034fc:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8034ff:	72 e5                	jb     8034e6 <realloc_block+0x68>
	if (newLevel <= block->level) {
  803501:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803504:	8a 00                	mov    (%eax),%al
  803506:	3a 45 f7             	cmp    -0x9(%ebp),%al
  803509:	0f 82 02 01 00 00    	jb     803611 <realloc_block+0x193>
		while (block->level > newLevel) {
  80350f:	e9 ea 00 00 00       	jmp    8035fe <realloc_block+0x180>
			block->level--;
  803514:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803517:	8a 00                	mov    (%eax),%al
  803519:	8d 50 ff             	lea    -0x1(%eax),%edx
  80351c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80351f:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  803521:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803524:	8a 00                	mov    (%eax),%al
  803526:	0f b6 c0             	movzbl %al,%eax
  803529:	ba 01 00 00 00       	mov    $0x1,%edx
  80352e:	88 c1                	mov    %al,%cl
  803530:	d3 e2                	shl    %cl,%edx
  803532:	89 d0                	mov    %edx,%eax
  803534:	89 c2                	mov    %eax,%edx
  803536:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803539:	01 d0                	add    %edx,%eax
  80353b:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  80353e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803541:	8a 10                	mov    (%eax),%dl
  803543:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803546:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  803548:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80354b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  80354f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803553:	75 17                	jne    80356c <realloc_block+0xee>
  803555:	83 ec 04             	sub    $0x4,%esp
  803558:	68 64 42 80 00       	push   $0x804264
  80355d:	68 ab 00 00 00       	push   $0xab
  803562:	68 87 42 80 00       	push   $0x804287
  803567:	e8 14 d3 ff ff       	call   800880 <_panic>
  80356c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80356f:	8a 00                	mov    (%eax),%al
  803571:	0f b6 c0             	movzbl %al,%eax
  803574:	c1 e0 04             	shl    $0x4,%eax
  803577:	05 60 50 90 00       	add    $0x905060,%eax
  80357c:	8b 10                	mov    (%eax),%edx
  80357e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803581:	89 50 02             	mov    %edx,0x2(%eax)
  803584:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803587:	8b 40 02             	mov    0x2(%eax),%eax
  80358a:	85 c0                	test   %eax,%eax
  80358c:	74 1a                	je     8035a8 <realloc_block+0x12a>
  80358e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803591:	8a 00                	mov    (%eax),%al
  803593:	0f b6 c0             	movzbl %al,%eax
  803596:	c1 e0 04             	shl    $0x4,%eax
  803599:	05 60 50 90 00       	add    $0x905060,%eax
  80359e:	8b 00                	mov    (%eax),%eax
  8035a0:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8035a3:	89 50 06             	mov    %edx,0x6(%eax)
  8035a6:	eb 16                	jmp    8035be <realloc_block+0x140>
  8035a8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035ab:	8a 00                	mov    (%eax),%al
  8035ad:	0f b6 c0             	movzbl %al,%eax
  8035b0:	c1 e0 04             	shl    $0x4,%eax
  8035b3:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  8035b9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035bc:	89 02                	mov    %eax,(%edx)
  8035be:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035c1:	8a 00                	mov    (%eax),%al
  8035c3:	0f b6 c0             	movzbl %al,%eax
  8035c6:	c1 e0 04             	shl    $0x4,%eax
  8035c9:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  8035cf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035d2:	89 02                	mov    %eax,(%edx)
  8035d4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035d7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8035de:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035e1:	8a 00                	mov    (%eax),%al
  8035e3:	0f b6 c0             	movzbl %al,%eax
  8035e6:	89 c2                	mov    %eax,%edx
  8035e8:	c1 e2 04             	shl    $0x4,%edx
  8035eb:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  8035f1:	8b 12                	mov    (%edx),%edx
  8035f3:	42                   	inc    %edx
  8035f4:	c1 e0 04             	shl    $0x4,%eax
  8035f7:	05 6c 50 90 00       	add    $0x90506c,%eax
  8035fc:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  8035fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803601:	8a 00                	mov    (%eax),%al
  803603:	3a 45 f7             	cmp    -0x9(%ebp),%al
  803606:	0f 87 08 ff ff ff    	ja     803514 <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  80360c:	8b 45 08             	mov    0x8(%ebp),%eax
  80360f:	eb 57                	jmp    803668 <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  803611:	83 ec 0c             	sub    $0xc,%esp
  803614:	ff 75 0c             	pushl  0xc(%ebp)
  803617:	e8 aa f8 ff ff       	call   802ec6 <alloc_block>
  80361c:	83 c4 10             	add    $0x10,%esp
  80361f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  803622:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803626:	75 07                	jne    80362f <realloc_block+0x1b1>
  803628:	b8 00 00 00 00       	mov    $0x0,%eax
  80362d:	eb 39                	jmp    803668 <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  80362f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803632:	8a 00                	mov    (%eax),%al
  803634:	0f b6 c0             	movzbl %al,%eax
  803637:	ba 01 00 00 00       	mov    $0x1,%edx
  80363c:	88 c1                	mov    %al,%cl
  80363e:	d3 e2                	shl    %cl,%edx
  803640:	89 d0                	mov    %edx,%eax
  803642:	83 e8 0a             	sub    $0xa,%eax
  803645:	83 ec 04             	sub    $0x4,%esp
  803648:	50                   	push   %eax
  803649:	ff 75 08             	pushl  0x8(%ebp)
  80364c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80364f:	e8 6c e0 ff ff       	call   8016c0 <memcpy>
  803654:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  803657:	83 ec 0c             	sub    $0xc,%esp
  80365a:	ff 75 08             	pushl  0x8(%ebp)
  80365d:	e8 ca fb ff ff       	call   80322c <free_block>
  803662:	83 c4 10             	add    $0x10,%esp
	return newVA;
  803665:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  803668:	c9                   	leave  
  803669:	c3                   	ret    
  80366a:	66 90                	xchg   %ax,%ax

0080366c <__udivdi3>:
  80366c:	55                   	push   %ebp
  80366d:	57                   	push   %edi
  80366e:	56                   	push   %esi
  80366f:	53                   	push   %ebx
  803670:	83 ec 1c             	sub    $0x1c,%esp
  803673:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803677:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80367b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80367f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803683:	89 ca                	mov    %ecx,%edx
  803685:	89 f8                	mov    %edi,%eax
  803687:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80368b:	85 f6                	test   %esi,%esi
  80368d:	75 2d                	jne    8036bc <__udivdi3+0x50>
  80368f:	39 cf                	cmp    %ecx,%edi
  803691:	77 65                	ja     8036f8 <__udivdi3+0x8c>
  803693:	89 fd                	mov    %edi,%ebp
  803695:	85 ff                	test   %edi,%edi
  803697:	75 0b                	jne    8036a4 <__udivdi3+0x38>
  803699:	b8 01 00 00 00       	mov    $0x1,%eax
  80369e:	31 d2                	xor    %edx,%edx
  8036a0:	f7 f7                	div    %edi
  8036a2:	89 c5                	mov    %eax,%ebp
  8036a4:	31 d2                	xor    %edx,%edx
  8036a6:	89 c8                	mov    %ecx,%eax
  8036a8:	f7 f5                	div    %ebp
  8036aa:	89 c1                	mov    %eax,%ecx
  8036ac:	89 d8                	mov    %ebx,%eax
  8036ae:	f7 f5                	div    %ebp
  8036b0:	89 cf                	mov    %ecx,%edi
  8036b2:	89 fa                	mov    %edi,%edx
  8036b4:	83 c4 1c             	add    $0x1c,%esp
  8036b7:	5b                   	pop    %ebx
  8036b8:	5e                   	pop    %esi
  8036b9:	5f                   	pop    %edi
  8036ba:	5d                   	pop    %ebp
  8036bb:	c3                   	ret    
  8036bc:	39 ce                	cmp    %ecx,%esi
  8036be:	77 28                	ja     8036e8 <__udivdi3+0x7c>
  8036c0:	0f bd fe             	bsr    %esi,%edi
  8036c3:	83 f7 1f             	xor    $0x1f,%edi
  8036c6:	75 40                	jne    803708 <__udivdi3+0x9c>
  8036c8:	39 ce                	cmp    %ecx,%esi
  8036ca:	72 0a                	jb     8036d6 <__udivdi3+0x6a>
  8036cc:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8036d0:	0f 87 9e 00 00 00    	ja     803774 <__udivdi3+0x108>
  8036d6:	b8 01 00 00 00       	mov    $0x1,%eax
  8036db:	89 fa                	mov    %edi,%edx
  8036dd:	83 c4 1c             	add    $0x1c,%esp
  8036e0:	5b                   	pop    %ebx
  8036e1:	5e                   	pop    %esi
  8036e2:	5f                   	pop    %edi
  8036e3:	5d                   	pop    %ebp
  8036e4:	c3                   	ret    
  8036e5:	8d 76 00             	lea    0x0(%esi),%esi
  8036e8:	31 ff                	xor    %edi,%edi
  8036ea:	31 c0                	xor    %eax,%eax
  8036ec:	89 fa                	mov    %edi,%edx
  8036ee:	83 c4 1c             	add    $0x1c,%esp
  8036f1:	5b                   	pop    %ebx
  8036f2:	5e                   	pop    %esi
  8036f3:	5f                   	pop    %edi
  8036f4:	5d                   	pop    %ebp
  8036f5:	c3                   	ret    
  8036f6:	66 90                	xchg   %ax,%ax
  8036f8:	89 d8                	mov    %ebx,%eax
  8036fa:	f7 f7                	div    %edi
  8036fc:	31 ff                	xor    %edi,%edi
  8036fe:	89 fa                	mov    %edi,%edx
  803700:	83 c4 1c             	add    $0x1c,%esp
  803703:	5b                   	pop    %ebx
  803704:	5e                   	pop    %esi
  803705:	5f                   	pop    %edi
  803706:	5d                   	pop    %ebp
  803707:	c3                   	ret    
  803708:	bd 20 00 00 00       	mov    $0x20,%ebp
  80370d:	89 eb                	mov    %ebp,%ebx
  80370f:	29 fb                	sub    %edi,%ebx
  803711:	89 f9                	mov    %edi,%ecx
  803713:	d3 e6                	shl    %cl,%esi
  803715:	89 c5                	mov    %eax,%ebp
  803717:	88 d9                	mov    %bl,%cl
  803719:	d3 ed                	shr    %cl,%ebp
  80371b:	89 e9                	mov    %ebp,%ecx
  80371d:	09 f1                	or     %esi,%ecx
  80371f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803723:	89 f9                	mov    %edi,%ecx
  803725:	d3 e0                	shl    %cl,%eax
  803727:	89 c5                	mov    %eax,%ebp
  803729:	89 d6                	mov    %edx,%esi
  80372b:	88 d9                	mov    %bl,%cl
  80372d:	d3 ee                	shr    %cl,%esi
  80372f:	89 f9                	mov    %edi,%ecx
  803731:	d3 e2                	shl    %cl,%edx
  803733:	8b 44 24 08          	mov    0x8(%esp),%eax
  803737:	88 d9                	mov    %bl,%cl
  803739:	d3 e8                	shr    %cl,%eax
  80373b:	09 c2                	or     %eax,%edx
  80373d:	89 d0                	mov    %edx,%eax
  80373f:	89 f2                	mov    %esi,%edx
  803741:	f7 74 24 0c          	divl   0xc(%esp)
  803745:	89 d6                	mov    %edx,%esi
  803747:	89 c3                	mov    %eax,%ebx
  803749:	f7 e5                	mul    %ebp
  80374b:	39 d6                	cmp    %edx,%esi
  80374d:	72 19                	jb     803768 <__udivdi3+0xfc>
  80374f:	74 0b                	je     80375c <__udivdi3+0xf0>
  803751:	89 d8                	mov    %ebx,%eax
  803753:	31 ff                	xor    %edi,%edi
  803755:	e9 58 ff ff ff       	jmp    8036b2 <__udivdi3+0x46>
  80375a:	66 90                	xchg   %ax,%ax
  80375c:	8b 54 24 08          	mov    0x8(%esp),%edx
  803760:	89 f9                	mov    %edi,%ecx
  803762:	d3 e2                	shl    %cl,%edx
  803764:	39 c2                	cmp    %eax,%edx
  803766:	73 e9                	jae    803751 <__udivdi3+0xe5>
  803768:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80376b:	31 ff                	xor    %edi,%edi
  80376d:	e9 40 ff ff ff       	jmp    8036b2 <__udivdi3+0x46>
  803772:	66 90                	xchg   %ax,%ax
  803774:	31 c0                	xor    %eax,%eax
  803776:	e9 37 ff ff ff       	jmp    8036b2 <__udivdi3+0x46>
  80377b:	90                   	nop

0080377c <__umoddi3>:
  80377c:	55                   	push   %ebp
  80377d:	57                   	push   %edi
  80377e:	56                   	push   %esi
  80377f:	53                   	push   %ebx
  803780:	83 ec 1c             	sub    $0x1c,%esp
  803783:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803787:	8b 74 24 34          	mov    0x34(%esp),%esi
  80378b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80378f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803793:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803797:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80379b:	89 f3                	mov    %esi,%ebx
  80379d:	89 fa                	mov    %edi,%edx
  80379f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8037a3:	89 34 24             	mov    %esi,(%esp)
  8037a6:	85 c0                	test   %eax,%eax
  8037a8:	75 1a                	jne    8037c4 <__umoddi3+0x48>
  8037aa:	39 f7                	cmp    %esi,%edi
  8037ac:	0f 86 a2 00 00 00    	jbe    803854 <__umoddi3+0xd8>
  8037b2:	89 c8                	mov    %ecx,%eax
  8037b4:	89 f2                	mov    %esi,%edx
  8037b6:	f7 f7                	div    %edi
  8037b8:	89 d0                	mov    %edx,%eax
  8037ba:	31 d2                	xor    %edx,%edx
  8037bc:	83 c4 1c             	add    $0x1c,%esp
  8037bf:	5b                   	pop    %ebx
  8037c0:	5e                   	pop    %esi
  8037c1:	5f                   	pop    %edi
  8037c2:	5d                   	pop    %ebp
  8037c3:	c3                   	ret    
  8037c4:	39 f0                	cmp    %esi,%eax
  8037c6:	0f 87 ac 00 00 00    	ja     803878 <__umoddi3+0xfc>
  8037cc:	0f bd e8             	bsr    %eax,%ebp
  8037cf:	83 f5 1f             	xor    $0x1f,%ebp
  8037d2:	0f 84 ac 00 00 00    	je     803884 <__umoddi3+0x108>
  8037d8:	bf 20 00 00 00       	mov    $0x20,%edi
  8037dd:	29 ef                	sub    %ebp,%edi
  8037df:	89 fe                	mov    %edi,%esi
  8037e1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8037e5:	89 e9                	mov    %ebp,%ecx
  8037e7:	d3 e0                	shl    %cl,%eax
  8037e9:	89 d7                	mov    %edx,%edi
  8037eb:	89 f1                	mov    %esi,%ecx
  8037ed:	d3 ef                	shr    %cl,%edi
  8037ef:	09 c7                	or     %eax,%edi
  8037f1:	89 e9                	mov    %ebp,%ecx
  8037f3:	d3 e2                	shl    %cl,%edx
  8037f5:	89 14 24             	mov    %edx,(%esp)
  8037f8:	89 d8                	mov    %ebx,%eax
  8037fa:	d3 e0                	shl    %cl,%eax
  8037fc:	89 c2                	mov    %eax,%edx
  8037fe:	8b 44 24 08          	mov    0x8(%esp),%eax
  803802:	d3 e0                	shl    %cl,%eax
  803804:	89 44 24 04          	mov    %eax,0x4(%esp)
  803808:	8b 44 24 08          	mov    0x8(%esp),%eax
  80380c:	89 f1                	mov    %esi,%ecx
  80380e:	d3 e8                	shr    %cl,%eax
  803810:	09 d0                	or     %edx,%eax
  803812:	d3 eb                	shr    %cl,%ebx
  803814:	89 da                	mov    %ebx,%edx
  803816:	f7 f7                	div    %edi
  803818:	89 d3                	mov    %edx,%ebx
  80381a:	f7 24 24             	mull   (%esp)
  80381d:	89 c6                	mov    %eax,%esi
  80381f:	89 d1                	mov    %edx,%ecx
  803821:	39 d3                	cmp    %edx,%ebx
  803823:	0f 82 87 00 00 00    	jb     8038b0 <__umoddi3+0x134>
  803829:	0f 84 91 00 00 00    	je     8038c0 <__umoddi3+0x144>
  80382f:	8b 54 24 04          	mov    0x4(%esp),%edx
  803833:	29 f2                	sub    %esi,%edx
  803835:	19 cb                	sbb    %ecx,%ebx
  803837:	89 d8                	mov    %ebx,%eax
  803839:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  80383d:	d3 e0                	shl    %cl,%eax
  80383f:	89 e9                	mov    %ebp,%ecx
  803841:	d3 ea                	shr    %cl,%edx
  803843:	09 d0                	or     %edx,%eax
  803845:	89 e9                	mov    %ebp,%ecx
  803847:	d3 eb                	shr    %cl,%ebx
  803849:	89 da                	mov    %ebx,%edx
  80384b:	83 c4 1c             	add    $0x1c,%esp
  80384e:	5b                   	pop    %ebx
  80384f:	5e                   	pop    %esi
  803850:	5f                   	pop    %edi
  803851:	5d                   	pop    %ebp
  803852:	c3                   	ret    
  803853:	90                   	nop
  803854:	89 fd                	mov    %edi,%ebp
  803856:	85 ff                	test   %edi,%edi
  803858:	75 0b                	jne    803865 <__umoddi3+0xe9>
  80385a:	b8 01 00 00 00       	mov    $0x1,%eax
  80385f:	31 d2                	xor    %edx,%edx
  803861:	f7 f7                	div    %edi
  803863:	89 c5                	mov    %eax,%ebp
  803865:	89 f0                	mov    %esi,%eax
  803867:	31 d2                	xor    %edx,%edx
  803869:	f7 f5                	div    %ebp
  80386b:	89 c8                	mov    %ecx,%eax
  80386d:	f7 f5                	div    %ebp
  80386f:	89 d0                	mov    %edx,%eax
  803871:	e9 44 ff ff ff       	jmp    8037ba <__umoddi3+0x3e>
  803876:	66 90                	xchg   %ax,%ax
  803878:	89 c8                	mov    %ecx,%eax
  80387a:	89 f2                	mov    %esi,%edx
  80387c:	83 c4 1c             	add    $0x1c,%esp
  80387f:	5b                   	pop    %ebx
  803880:	5e                   	pop    %esi
  803881:	5f                   	pop    %edi
  803882:	5d                   	pop    %ebp
  803883:	c3                   	ret    
  803884:	3b 04 24             	cmp    (%esp),%eax
  803887:	72 06                	jb     80388f <__umoddi3+0x113>
  803889:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  80388d:	77 0f                	ja     80389e <__umoddi3+0x122>
  80388f:	89 f2                	mov    %esi,%edx
  803891:	29 f9                	sub    %edi,%ecx
  803893:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803897:	89 14 24             	mov    %edx,(%esp)
  80389a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80389e:	8b 44 24 04          	mov    0x4(%esp),%eax
  8038a2:	8b 14 24             	mov    (%esp),%edx
  8038a5:	83 c4 1c             	add    $0x1c,%esp
  8038a8:	5b                   	pop    %ebx
  8038a9:	5e                   	pop    %esi
  8038aa:	5f                   	pop    %edi
  8038ab:	5d                   	pop    %ebp
  8038ac:	c3                   	ret    
  8038ad:	8d 76 00             	lea    0x0(%esi),%esi
  8038b0:	2b 04 24             	sub    (%esp),%eax
  8038b3:	19 fa                	sbb    %edi,%edx
  8038b5:	89 d1                	mov    %edx,%ecx
  8038b7:	89 c6                	mov    %eax,%esi
  8038b9:	e9 71 ff ff ff       	jmp    80382f <__umoddi3+0xb3>
  8038be:	66 90                	xchg   %ax,%ax
  8038c0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8038c4:	72 ea                	jb     8038b0 <__umoddi3+0x134>
  8038c6:	89 d9                	mov    %ebx,%ecx
  8038c8:	e9 62 ff ff ff       	jmp    80382f <__umoddi3+0xb3>
