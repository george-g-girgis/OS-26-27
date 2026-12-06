
obj/user/mergesort_leakage:     file format elf32-i386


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
  800031:	e8 07 07 00 00       	call   80073d <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
void Merge(int* A, int p, int q, int r);

uint32 CheckSorted(int *Elements, int NumOfElements);

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	{
		//2012: lock the interrupt
//		sys_lock_cons();
		int NumOfElements;
		int *Elements;
		sys_lock_cons();
  800041:	e8 fa 29 00 00       	call   802a40 <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 20 3a 80 00       	push   $0x803a20
  80004e:	e8 34 0c 00 00       	call   800c87 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 22 3a 80 00       	push   $0x803a22
  80005e:	e8 24 0c 00 00       	call   800c87 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!! MERGE SORT !!!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 38 3a 80 00       	push   $0x803a38
  80006e:	e8 14 0c 00 00       	call   800c87 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 22 3a 80 00       	push   $0x803a22
  80007e:	e8 04 0c 00 00       	call   800c87 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 20 3a 80 00       	push   $0x803a20
  80008e:	e8 f4 0b 00 00       	call   800c87 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp
			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 50 3a 80 00       	push   $0x803a50
  8000a5:	e8 b6 12 00 00       	call   801360 <readline>
  8000aa:	83 c4 10             	add    $0x10,%esp
			NumOfElements = strtol(Line, NULL, 10) ;
  8000ad:	83 ec 04             	sub    $0x4,%esp
  8000b0:	6a 0a                	push   $0xa
  8000b2:	6a 00                	push   $0x0
  8000b4:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  8000ba:	50                   	push   %eax
  8000bb:	e8 b7 18 00 00       	call   801977 <strtol>
  8000c0:	83 c4 10             	add    $0x10,%esp
  8000c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
			Elements = malloc(sizeof(int) * NumOfElements) ;
  8000c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000c9:	c1 e0 02             	shl    $0x2,%eax
  8000cc:	83 ec 0c             	sub    $0xc,%esp
  8000cf:	50                   	push   %eax
  8000d0:	e8 58 1d 00 00       	call   801e2d <malloc>
  8000d5:	83 c4 10             	add    $0x10,%esp
  8000d8:	89 45 ec             	mov    %eax,-0x14(%ebp)
			cprintf("Chose the initialization method:\n") ;
  8000db:	83 ec 0c             	sub    $0xc,%esp
  8000de:	68 70 3a 80 00       	push   $0x803a70
  8000e3:	e8 9f 0b 00 00       	call   800c87 <cprintf>
  8000e8:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000eb:	83 ec 0c             	sub    $0xc,%esp
  8000ee:	68 92 3a 80 00       	push   $0x803a92
  8000f3:	e8 8f 0b 00 00       	call   800c87 <cprintf>
  8000f8:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000fb:	83 ec 0c             	sub    $0xc,%esp
  8000fe:	68 a0 3a 80 00       	push   $0x803aa0
  800103:	e8 7f 0b 00 00       	call   800c87 <cprintf>
  800108:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  80010b:	83 ec 0c             	sub    $0xc,%esp
  80010e:	68 af 3a 80 00       	push   $0x803aaf
  800113:	e8 6f 0b 00 00       	call   800c87 <cprintf>
  800118:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  80011b:	83 ec 0c             	sub    $0xc,%esp
  80011e:	68 bf 3a 80 00       	push   $0x803abf
  800123:	e8 5f 0b 00 00       	call   800c87 <cprintf>
  800128:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  80012b:	e8 ea 05 00 00       	call   80071a <getchar>
  800130:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  800133:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800137:	83 ec 0c             	sub    $0xc,%esp
  80013a:	50                   	push   %eax
  80013b:	e8 bb 05 00 00       	call   8006fb <cputchar>
  800140:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800143:	83 ec 0c             	sub    $0xc,%esp
  800146:	6a 0a                	push   $0xa
  800148:	e8 ae 05 00 00       	call   8006fb <cputchar>
  80014d:	83 c4 10             	add    $0x10,%esp
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800150:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  800154:	74 0c                	je     800162 <_main+0x12a>
  800156:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  80015a:	74 06                	je     800162 <_main+0x12a>
  80015c:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  800160:	75 b9                	jne    80011b <_main+0xe3>
		}
		sys_unlock_cons();
  800162:	e8 f3 28 00 00       	call   802a5a <sys_unlock_cons>
//		sys_unlock_cons();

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
  800183:	e8 e6 01 00 00       	call   80036e <InitializeAscending>
  800188:	83 c4 10             	add    $0x10,%esp
			break ;
  80018b:	eb 37                	jmp    8001c4 <_main+0x18c>
		case 'b':
			InitializeDescending(Elements, NumOfElements);
  80018d:	83 ec 08             	sub    $0x8,%esp
  800190:	ff 75 f0             	pushl  -0x10(%ebp)
  800193:	ff 75 ec             	pushl  -0x14(%ebp)
  800196:	e8 04 02 00 00       	call   80039f <InitializeDescending>
  80019b:	83 c4 10             	add    $0x10,%esp
			break ;
  80019e:	eb 24                	jmp    8001c4 <_main+0x18c>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  8001a0:	83 ec 08             	sub    $0x8,%esp
  8001a3:	ff 75 f0             	pushl  -0x10(%ebp)
  8001a6:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a9:	e8 26 02 00 00       	call   8003d4 <InitializeSemiRandom>
  8001ae:	83 c4 10             	add    $0x10,%esp
			break ;
  8001b1:	eb 11                	jmp    8001c4 <_main+0x18c>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  8001b3:	83 ec 08             	sub    $0x8,%esp
  8001b6:	ff 75 f0             	pushl  -0x10(%ebp)
  8001b9:	ff 75 ec             	pushl  -0x14(%ebp)
  8001bc:	e8 13 02 00 00       	call   8003d4 <InitializeSemiRandom>
  8001c1:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  8001c4:	83 ec 04             	sub    $0x4,%esp
  8001c7:	ff 75 f0             	pushl  -0x10(%ebp)
  8001ca:	6a 01                	push   $0x1
  8001cc:	ff 75 ec             	pushl  -0x14(%ebp)
  8001cf:	e8 d2 02 00 00       	call   8004a6 <MSort>
  8001d4:	83 c4 10             	add    $0x10,%esp

//		sys_lock_cons();
		sys_lock_cons();
  8001d7:	e8 64 28 00 00       	call   802a40 <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001dc:	83 ec 0c             	sub    $0xc,%esp
  8001df:	68 c8 3a 80 00       	push   $0x803ac8
  8001e4:	e8 9e 0a 00 00       	call   800c87 <cprintf>
  8001e9:	83 c4 10             	add    $0x10,%esp
			//PrintElements(Elements, NumOfElements);
		}
		sys_unlock_cons();
  8001ec:	e8 69 28 00 00       	call   802a5a <sys_unlock_cons>
//		sys_unlock_cons();

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001f1:	83 ec 08             	sub    $0x8,%esp
  8001f4:	ff 75 f0             	pushl  -0x10(%ebp)
  8001f7:	ff 75 ec             	pushl  -0x14(%ebp)
  8001fa:	e8 c5 00 00 00       	call   8002c4 <CheckSorted>
  8001ff:	83 c4 10             	add    $0x10,%esp
  800202:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  800205:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800209:	75 14                	jne    80021f <_main+0x1e7>
  80020b:	83 ec 04             	sub    $0x4,%esp
  80020e:	68 fc 3a 80 00       	push   $0x803afc
  800213:	6a 51                	push   $0x51
  800215:	68 1e 3b 80 00       	push   $0x803b1e
  80021a:	e8 9a 07 00 00       	call   8009b9 <_panic>
		else
		{
//			sys_lock_cons();
			sys_lock_cons();
  80021f:	e8 1c 28 00 00       	call   802a40 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800224:	83 ec 0c             	sub    $0xc,%esp
  800227:	68 38 3b 80 00       	push   $0x803b38
  80022c:	e8 56 0a 00 00       	call   800c87 <cprintf>
  800231:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800234:	83 ec 0c             	sub    $0xc,%esp
  800237:	68 6c 3b 80 00       	push   $0x803b6c
  80023c:	e8 46 0a 00 00       	call   800c87 <cprintf>
  800241:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800244:	83 ec 0c             	sub    $0xc,%esp
  800247:	68 a0 3b 80 00       	push   $0x803ba0
  80024c:	e8 36 0a 00 00       	call   800c87 <cprintf>
  800251:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800254:	e8 01 28 00 00       	call   802a5a <sys_unlock_cons>
		}

		//free(Elements) ;

//		sys_lock_cons();
		sys_lock_cons();
  800259:	e8 e2 27 00 00       	call   802a40 <sys_lock_cons>
		{
			Chose = 0 ;
  80025e:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800262:	eb 42                	jmp    8002a6 <_main+0x26e>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800264:	83 ec 0c             	sub    $0xc,%esp
  800267:	68 d2 3b 80 00       	push   $0x803bd2
  80026c:	e8 16 0a 00 00       	call   800c87 <cprintf>
  800271:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  800274:	e8 a1 04 00 00       	call   80071a <getchar>
  800279:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  80027c:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800280:	83 ec 0c             	sub    $0xc,%esp
  800283:	50                   	push   %eax
  800284:	e8 72 04 00 00       	call   8006fb <cputchar>
  800289:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80028c:	83 ec 0c             	sub    $0xc,%esp
  80028f:	6a 0a                	push   $0xa
  800291:	e8 65 04 00 00       	call   8006fb <cputchar>
  800296:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800299:	83 ec 0c             	sub    $0xc,%esp
  80029c:	6a 0a                	push   $0xa
  80029e:	e8 58 04 00 00       	call   8006fb <cputchar>
  8002a3:	83 c4 10             	add    $0x10,%esp

//		sys_lock_cons();
		sys_lock_cons();
		{
			Chose = 0 ;
			while (Chose != 'y' && Chose != 'n')
  8002a6:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002aa:	74 06                	je     8002b2 <_main+0x27a>
  8002ac:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  8002b0:	75 b2                	jne    800264 <_main+0x22c>
				cputchar(Chose);
				cputchar('\n');
				cputchar('\n');
			}
		}
		sys_unlock_cons();
  8002b2:	e8 a3 27 00 00       	call   802a5a <sys_unlock_cons>
//		sys_unlock_cons();

	} while (Chose == 'y');
  8002b7:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002bb:	0f 84 80 fd ff ff    	je     800041 <_main+0x9>

}
  8002c1:	90                   	nop
  8002c2:	c9                   	leave  
  8002c3:	c3                   	ret    

008002c4 <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8002c4:	55                   	push   %ebp
  8002c5:	89 e5                	mov    %esp,%ebp
  8002c7:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8002ca:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002d1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8002d8:	eb 33                	jmp    80030d <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8002da:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002dd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8002e7:	01 d0                	add    %edx,%eax
  8002e9:	8b 10                	mov    (%eax),%edx
  8002eb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002ee:	40                   	inc    %eax
  8002ef:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8002f9:	01 c8                	add    %ecx,%eax
  8002fb:	8b 00                	mov    (%eax),%eax
  8002fd:	39 c2                	cmp    %eax,%edx
  8002ff:	7e 09                	jle    80030a <CheckSorted+0x46>
		{
			Sorted = 0 ;
  800301:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  800308:	eb 0c                	jmp    800316 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  80030a:	ff 45 f8             	incl   -0x8(%ebp)
  80030d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800310:	48                   	dec    %eax
  800311:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800314:	7f c4                	jg     8002da <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  800316:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800319:	c9                   	leave  
  80031a:	c3                   	ret    

0080031b <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  80031b:	55                   	push   %ebp
  80031c:	89 e5                	mov    %esp,%ebp
  80031e:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800321:	8b 45 0c             	mov    0xc(%ebp),%eax
  800324:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80032b:	8b 45 08             	mov    0x8(%ebp),%eax
  80032e:	01 d0                	add    %edx,%eax
  800330:	8b 00                	mov    (%eax),%eax
  800332:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800335:	8b 45 0c             	mov    0xc(%ebp),%eax
  800338:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80033f:	8b 45 08             	mov    0x8(%ebp),%eax
  800342:	01 c2                	add    %eax,%edx
  800344:	8b 45 10             	mov    0x10(%ebp),%eax
  800347:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80034e:	8b 45 08             	mov    0x8(%ebp),%eax
  800351:	01 c8                	add    %ecx,%eax
  800353:	8b 00                	mov    (%eax),%eax
  800355:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  800357:	8b 45 10             	mov    0x10(%ebp),%eax
  80035a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800361:	8b 45 08             	mov    0x8(%ebp),%eax
  800364:	01 c2                	add    %eax,%edx
  800366:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800369:	89 02                	mov    %eax,(%edx)
}
  80036b:	90                   	nop
  80036c:	c9                   	leave  
  80036d:	c3                   	ret    

0080036e <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  80036e:	55                   	push   %ebp
  80036f:	89 e5                	mov    %esp,%ebp
  800371:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800374:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80037b:	eb 17                	jmp    800394 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  80037d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800380:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800387:	8b 45 08             	mov    0x8(%ebp),%eax
  80038a:	01 c2                	add    %eax,%edx
  80038c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80038f:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800391:	ff 45 fc             	incl   -0x4(%ebp)
  800394:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800397:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80039a:	7c e1                	jl     80037d <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  80039c:	90                   	nop
  80039d:	c9                   	leave  
  80039e:	c3                   	ret    

0080039f <InitializeDescending>:

void InitializeDescending(int *Elements, int NumOfElements)
{
  80039f:	55                   	push   %ebp
  8003a0:	89 e5                	mov    %esp,%ebp
  8003a2:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003a5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003ac:	eb 1b                	jmp    8003c9 <InitializeDescending+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8003ae:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003b1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8003bb:	01 c2                	add    %eax,%edx
  8003bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003c0:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8003c3:	48                   	dec    %eax
  8003c4:	89 02                	mov    %eax,(%edx)
}

void InitializeDescending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003c6:	ff 45 fc             	incl   -0x4(%ebp)
  8003c9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003cc:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8003cf:	7c dd                	jl     8003ae <InitializeDescending+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8003d1:	90                   	nop
  8003d2:	c9                   	leave  
  8003d3:	c3                   	ret    

008003d4 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8003d4:	55                   	push   %ebp
  8003d5:	89 e5                	mov    %esp,%ebp
  8003d7:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8003da:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003dd:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8003e2:	f7 e9                	imul   %ecx
  8003e4:	c1 f9 1f             	sar    $0x1f,%ecx
  8003e7:	89 d0                	mov    %edx,%eax
  8003e9:	29 c8                	sub    %ecx,%eax
  8003eb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8003ee:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003f5:	eb 1e                	jmp    800415 <InitializeSemiRandom+0x41>
	{
		Elements[i] = i % Repetition ;
  8003f7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003fa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800401:	8b 45 08             	mov    0x8(%ebp),%eax
  800404:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800407:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80040a:	99                   	cltd   
  80040b:	f7 7d f8             	idivl  -0x8(%ebp)
  80040e:	89 d0                	mov    %edx,%eax
  800410:	89 01                	mov    %eax,(%ecx)

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	for (i = 0 ; i < NumOfElements ; i++)
  800412:	ff 45 fc             	incl   -0x4(%ebp)
  800415:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800418:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80041b:	7c da                	jl     8003f7 <InitializeSemiRandom+0x23>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  80041d:	90                   	nop
  80041e:	c9                   	leave  
  80041f:	c3                   	ret    

00800420 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800420:	55                   	push   %ebp
  800421:	89 e5                	mov    %esp,%ebp
  800423:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800426:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80042d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800434:	eb 42                	jmp    800478 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800436:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800439:	99                   	cltd   
  80043a:	f7 7d f0             	idivl  -0x10(%ebp)
  80043d:	89 d0                	mov    %edx,%eax
  80043f:	85 c0                	test   %eax,%eax
  800441:	75 10                	jne    800453 <PrintElements+0x33>
			cprintf("\n");
  800443:	83 ec 0c             	sub    $0xc,%esp
  800446:	68 20 3a 80 00       	push   $0x803a20
  80044b:	e8 37 08 00 00       	call   800c87 <cprintf>
  800450:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800453:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800456:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80045d:	8b 45 08             	mov    0x8(%ebp),%eax
  800460:	01 d0                	add    %edx,%eax
  800462:	8b 00                	mov    (%eax),%eax
  800464:	83 ec 08             	sub    $0x8,%esp
  800467:	50                   	push   %eax
  800468:	68 f0 3b 80 00       	push   $0x803bf0
  80046d:	e8 15 08 00 00       	call   800c87 <cprintf>
  800472:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800475:	ff 45 f4             	incl   -0xc(%ebp)
  800478:	8b 45 0c             	mov    0xc(%ebp),%eax
  80047b:	48                   	dec    %eax
  80047c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80047f:	7f b5                	jg     800436 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800481:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800484:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80048b:	8b 45 08             	mov    0x8(%ebp),%eax
  80048e:	01 d0                	add    %edx,%eax
  800490:	8b 00                	mov    (%eax),%eax
  800492:	83 ec 08             	sub    $0x8,%esp
  800495:	50                   	push   %eax
  800496:	68 f5 3b 80 00       	push   $0x803bf5
  80049b:	e8 e7 07 00 00       	call   800c87 <cprintf>
  8004a0:	83 c4 10             	add    $0x10,%esp

}
  8004a3:	90                   	nop
  8004a4:	c9                   	leave  
  8004a5:	c3                   	ret    

008004a6 <MSort>:


void MSort(int* A, int p, int r)
{
  8004a6:	55                   	push   %ebp
  8004a7:	89 e5                	mov    %esp,%ebp
  8004a9:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  8004ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004af:	3b 45 10             	cmp    0x10(%ebp),%eax
  8004b2:	7d 54                	jge    800508 <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  8004b4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8004ba:	01 d0                	add    %edx,%eax
  8004bc:	89 c2                	mov    %eax,%edx
  8004be:	c1 ea 1f             	shr    $0x1f,%edx
  8004c1:	01 d0                	add    %edx,%eax
  8004c3:	d1 f8                	sar    %eax
  8004c5:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  8004c8:	83 ec 04             	sub    $0x4,%esp
  8004cb:	ff 75 f4             	pushl  -0xc(%ebp)
  8004ce:	ff 75 0c             	pushl  0xc(%ebp)
  8004d1:	ff 75 08             	pushl  0x8(%ebp)
  8004d4:	e8 cd ff ff ff       	call   8004a6 <MSort>
  8004d9:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  8004dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004df:	40                   	inc    %eax
  8004e0:	83 ec 04             	sub    $0x4,%esp
  8004e3:	ff 75 10             	pushl  0x10(%ebp)
  8004e6:	50                   	push   %eax
  8004e7:	ff 75 08             	pushl  0x8(%ebp)
  8004ea:	e8 b7 ff ff ff       	call   8004a6 <MSort>
  8004ef:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  8004f2:	ff 75 10             	pushl  0x10(%ebp)
  8004f5:	ff 75 f4             	pushl  -0xc(%ebp)
  8004f8:	ff 75 0c             	pushl  0xc(%ebp)
  8004fb:	ff 75 08             	pushl  0x8(%ebp)
  8004fe:	e8 08 00 00 00       	call   80050b <Merge>
  800503:	83 c4 10             	add    $0x10,%esp
  800506:	eb 01                	jmp    800509 <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  800508:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  800509:	c9                   	leave  
  80050a:	c3                   	ret    

0080050b <Merge>:

void Merge(int* A, int p, int q, int r)
{
  80050b:	55                   	push   %ebp
  80050c:	89 e5                	mov    %esp,%ebp
  80050e:	83 ec 38             	sub    $0x38,%esp
	int leftCapacity = q - p + 1;
  800511:	8b 45 10             	mov    0x10(%ebp),%eax
  800514:	2b 45 0c             	sub    0xc(%ebp),%eax
  800517:	40                   	inc    %eax
  800518:	89 45 e0             	mov    %eax,-0x20(%ebp)

	int rightCapacity = r - q;
  80051b:	8b 45 14             	mov    0x14(%ebp),%eax
  80051e:	2b 45 10             	sub    0x10(%ebp),%eax
  800521:	89 45 dc             	mov    %eax,-0x24(%ebp)

	int leftIndex = 0;
  800524:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	int rightIndex = 0;
  80052b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	int* Left = malloc(sizeof(int) * leftCapacity);
  800532:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800535:	c1 e0 02             	shl    $0x2,%eax
  800538:	83 ec 0c             	sub    $0xc,%esp
  80053b:	50                   	push   %eax
  80053c:	e8 ec 18 00 00       	call   801e2d <malloc>
  800541:	83 c4 10             	add    $0x10,%esp
  800544:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800547:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80054a:	c1 e0 02             	shl    $0x2,%eax
  80054d:	83 ec 0c             	sub    $0xc,%esp
  800550:	50                   	push   %eax
  800551:	e8 d7 18 00 00       	call   801e2d <malloc>
  800556:	83 c4 10             	add    $0x10,%esp
  800559:	89 45 d4             	mov    %eax,-0x2c(%ebp)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  80055c:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800563:	eb 2f                	jmp    800594 <Merge+0x89>
	{
		Left[i] = A[p + i - 1];
  800565:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800568:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80056f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800572:	01 c2                	add    %eax,%edx
  800574:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800577:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80057a:	01 c8                	add    %ecx,%eax
  80057c:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800581:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800588:	8b 45 08             	mov    0x8(%ebp),%eax
  80058b:	01 c8                	add    %ecx,%eax
  80058d:	8b 00                	mov    (%eax),%eax
  80058f:	89 02                	mov    %eax,(%edx)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  800591:	ff 45 ec             	incl   -0x14(%ebp)
  800594:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800597:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80059a:	7c c9                	jl     800565 <Merge+0x5a>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  80059c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005a3:	eb 2a                	jmp    8005cf <Merge+0xc4>
	{
		Right[j] = A[q + j];
  8005a5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005a8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005af:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005b2:	01 c2                	add    %eax,%edx
  8005b4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8005b7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005ba:	01 c8                	add    %ecx,%eax
  8005bc:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c6:	01 c8                	add    %ecx,%eax
  8005c8:	8b 00                	mov    (%eax),%eax
  8005ca:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005cc:	ff 45 e8             	incl   -0x18(%ebp)
  8005cf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005d2:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005d5:	7c ce                	jl     8005a5 <Merge+0x9a>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8005d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005da:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8005dd:	e9 0a 01 00 00       	jmp    8006ec <Merge+0x1e1>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  8005e2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005e5:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8005e8:	0f 8d 95 00 00 00    	jge    800683 <Merge+0x178>
  8005ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005f1:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005f4:	0f 8d 89 00 00 00    	jge    800683 <Merge+0x178>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  8005fa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005fd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800604:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800607:	01 d0                	add    %edx,%eax
  800609:	8b 10                	mov    (%eax),%edx
  80060b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80060e:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800615:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800618:	01 c8                	add    %ecx,%eax
  80061a:	8b 00                	mov    (%eax),%eax
  80061c:	39 c2                	cmp    %eax,%edx
  80061e:	7d 33                	jge    800653 <Merge+0x148>
			{
				A[k - 1] = Left[leftIndex++];
  800620:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800623:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800628:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80062f:	8b 45 08             	mov    0x8(%ebp),%eax
  800632:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800635:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800638:	8d 50 01             	lea    0x1(%eax),%edx
  80063b:	89 55 f4             	mov    %edx,-0xc(%ebp)
  80063e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800645:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800648:	01 d0                	add    %edx,%eax
  80064a:	8b 00                	mov    (%eax),%eax
  80064c:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  80064e:	e9 96 00 00 00       	jmp    8006e9 <Merge+0x1de>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  800653:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800656:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80065b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800662:	8b 45 08             	mov    0x8(%ebp),%eax
  800665:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800668:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80066b:	8d 50 01             	lea    0x1(%eax),%edx
  80066e:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800671:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800678:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80067b:	01 d0                	add    %edx,%eax
  80067d:	8b 00                	mov    (%eax),%eax
  80067f:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800681:	eb 66                	jmp    8006e9 <Merge+0x1de>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  800683:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800686:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  800689:	7d 30                	jge    8006bb <Merge+0x1b0>
		{
			A[k - 1] = Left[leftIndex++];
  80068b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80068e:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800693:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80069a:	8b 45 08             	mov    0x8(%ebp),%eax
  80069d:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006a0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006a3:	8d 50 01             	lea    0x1(%eax),%edx
  8006a6:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8006a9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006b0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006b3:	01 d0                	add    %edx,%eax
  8006b5:	8b 00                	mov    (%eax),%eax
  8006b7:	89 01                	mov    %eax,(%ecx)
  8006b9:	eb 2e                	jmp    8006e9 <Merge+0x1de>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  8006bb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006be:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006c3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8006cd:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006d3:	8d 50 01             	lea    0x1(%eax),%edx
  8006d6:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8006d9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006e0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8006e3:	01 d0                	add    %edx,%eax
  8006e5:	8b 00                	mov    (%eax),%eax
  8006e7:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8006e9:	ff 45 e4             	incl   -0x1c(%ebp)
  8006ec:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006ef:	3b 45 14             	cmp    0x14(%ebp),%eax
  8006f2:	0f 8e ea fe ff ff    	jle    8005e2 <Merge+0xd7>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

}
  8006f8:	90                   	nop
  8006f9:	c9                   	leave  
  8006fa:	c3                   	ret    

008006fb <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8006fb:	55                   	push   %ebp
  8006fc:	89 e5                	mov    %esp,%ebp
  8006fe:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  800701:	8b 45 08             	mov    0x8(%ebp),%eax
  800704:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  800707:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80070b:	83 ec 0c             	sub    $0xc,%esp
  80070e:	50                   	push   %eax
  80070f:	e8 74 24 00 00       	call   802b88 <sys_cputc>
  800714:	83 c4 10             	add    $0x10,%esp
}
  800717:	90                   	nop
  800718:	c9                   	leave  
  800719:	c3                   	ret    

0080071a <getchar>:


int
getchar(void)
{
  80071a:	55                   	push   %ebp
  80071b:	89 e5                	mov    %esp,%ebp
  80071d:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  800720:	e8 02 23 00 00       	call   802a27 <sys_cgetc>
  800725:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800728:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80072c:	74 f2                	je     800720 <getchar+0x6>
	return c;
  80072e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800731:	c9                   	leave  
  800732:	c3                   	ret    

00800733 <iscons>:

int iscons(int fdnum)
{
  800733:	55                   	push   %ebp
  800734:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800736:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80073b:	5d                   	pop    %ebp
  80073c:	c3                   	ret    

0080073d <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80073d:	55                   	push   %ebp
  80073e:	89 e5                	mov    %esp,%ebp
  800740:	57                   	push   %edi
  800741:	56                   	push   %esi
  800742:	53                   	push   %ebx
  800743:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800749:	e8 6a 25 00 00       	call   802cb8 <sys_getenvindex>
  80074e:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800751:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800754:	89 d0                	mov    %edx,%eax
  800756:	c1 e0 03             	shl    $0x3,%eax
  800759:	01 d0                	add    %edx,%eax
  80075b:	c1 e0 05             	shl    $0x5,%eax
  80075e:	01 d0                	add    %edx,%eax
  800760:	c1 e0 04             	shl    $0x4,%eax
  800763:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800768:	a3 24 50 80 00       	mov    %eax,0x805024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80076d:	a1 24 50 80 00       	mov    0x805024,%eax
  800772:	8a 40 10             	mov    0x10(%eax),%al
  800775:	84 c0                	test   %al,%al
  800777:	74 0d                	je     800786 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800779:	a1 24 50 80 00       	mov    0x805024,%eax
  80077e:	83 c0 10             	add    $0x10,%eax
  800781:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800786:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80078a:	7e 0a                	jle    800796 <libmain+0x59>
		binaryname = argv[0];
  80078c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80078f:	8b 00                	mov    (%eax),%eax
  800791:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  800796:	83 ec 08             	sub    $0x8,%esp
  800799:	ff 75 0c             	pushl  0xc(%ebp)
  80079c:	ff 75 08             	pushl  0x8(%ebp)
  80079f:	e8 94 f8 ff ff       	call   800038 <_main>
  8007a4:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8007a7:	a1 00 50 80 00       	mov    0x805000,%eax
  8007ac:	85 c0                	test   %eax,%eax
  8007ae:	0f 84 d3 01 00 00    	je     800987 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007b4:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007ba:	bb 77 3d 80 00       	mov    $0x803d77,%ebx
  8007bf:	ba 0e 00 00 00       	mov    $0xe,%edx
  8007c4:	89 c7                	mov    %eax,%edi
  8007c6:	89 de                	mov    %ebx,%esi
  8007c8:	89 d1                	mov    %edx,%ecx
  8007ca:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8007cc:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8007d2:	b9 56 00 00 00       	mov    $0x56,%ecx
  8007d7:	b0 00                	mov    $0x0,%al
  8007d9:	89 d7                	mov    %edx,%edi
  8007db:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8007dd:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8007e4:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8007e7:	83 ec 08             	sub    $0x8,%esp
  8007ea:	50                   	push   %eax
  8007eb:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007f1:	50                   	push   %eax
  8007f2:	e8 c1 26 00 00       	call   802eb8 <sys_utilities>
  8007f7:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8007fa:	e8 41 22 00 00       	call   802a40 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8007ff:	83 ec 0c             	sub    $0xc,%esp
  800802:	68 14 3c 80 00       	push   $0x803c14
  800807:	e8 7b 04 00 00       	call   800c87 <cprintf>
  80080c:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80080f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800812:	85 c0                	test   %eax,%eax
  800814:	74 58                	je     80086e <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800816:	e8 bb 26 00 00       	call   802ed6 <sys_get_optimal_num_faults>
  80081b:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80081e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800824:	bb db 3d 80 00       	mov    $0x803ddb,%ebx
  800829:	ba 11 00 00 00       	mov    $0x11,%edx
  80082e:	89 c7                	mov    %eax,%edi
  800830:	89 de                	mov    %ebx,%esi
  800832:	89 d1                	mov    %edx,%ecx
  800834:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800836:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800839:	b9 53 00 00 00       	mov    $0x53,%ecx
  80083e:	b0 00                	mov    $0x0,%al
  800840:	89 d7                	mov    %edx,%edi
  800842:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800844:	83 ec 08             	sub    $0x8,%esp
  800847:	ff 75 dc             	pushl  -0x24(%ebp)
  80084a:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800850:	50                   	push   %eax
  800851:	e8 62 26 00 00       	call   802eb8 <sys_utilities>
  800856:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800859:	83 ec 08             	sub    $0x8,%esp
  80085c:	ff 75 dc             	pushl  -0x24(%ebp)
  80085f:	68 3c 3c 80 00       	push   $0x803c3c
  800864:	e8 1e 04 00 00       	call   800c87 <cprintf>
  800869:	83 c4 10             	add    $0x10,%esp
  80086c:	eb 59                	jmp    8008c7 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80086e:	a1 24 50 80 00       	mov    0x805024,%eax
  800873:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800879:	a1 24 50 80 00       	mov    0x805024,%eax
  80087e:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800884:	83 ec 04             	sub    $0x4,%esp
  800887:	52                   	push   %edx
  800888:	50                   	push   %eax
  800889:	68 60 3c 80 00       	push   $0x803c60
  80088e:	e8 f4 03 00 00       	call   800c87 <cprintf>
  800893:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800896:	a1 24 50 80 00       	mov    0x805024,%eax
  80089b:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8008a1:	a1 24 50 80 00       	mov    0x805024,%eax
  8008a6:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8008ac:	a1 24 50 80 00       	mov    0x805024,%eax
  8008b1:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8008b7:	51                   	push   %ecx
  8008b8:	52                   	push   %edx
  8008b9:	50                   	push   %eax
  8008ba:	68 8c 3c 80 00       	push   $0x803c8c
  8008bf:	e8 c3 03 00 00       	call   800c87 <cprintf>
  8008c4:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8008c7:	a1 24 50 80 00       	mov    0x805024,%eax
  8008cc:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8008d2:	83 ec 08             	sub    $0x8,%esp
  8008d5:	50                   	push   %eax
  8008d6:	68 e9 3c 80 00       	push   $0x803ce9
  8008db:	e8 a7 03 00 00       	call   800c87 <cprintf>
  8008e0:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8008e3:	83 ec 0c             	sub    $0xc,%esp
  8008e6:	68 02 3d 80 00       	push   $0x803d02
  8008eb:	e8 97 03 00 00       	call   800c87 <cprintf>
  8008f0:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8008f3:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8008fa:	eb 28                	jmp    800924 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8008fc:	a1 24 50 80 00       	mov    0x805024,%eax
  800901:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800904:	81 c2 74 04 00 00    	add    $0x474,%edx
  80090a:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80090d:	83 ec 04             	sub    $0x4,%esp
  800910:	50                   	push   %eax
  800911:	ff 75 e4             	pushl  -0x1c(%ebp)
  800914:	68 1e 3d 80 00       	push   $0x803d1e
  800919:	e8 69 03 00 00       	call   800c87 <cprintf>
  80091e:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800921:	ff 45 e4             	incl   -0x1c(%ebp)
  800924:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800928:	7e d2                	jle    8008fc <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80092a:	83 ec 0c             	sub    $0xc,%esp
  80092d:	68 2d 3d 80 00       	push   $0x803d2d
  800932:	e8 50 03 00 00       	call   800c87 <cprintf>
  800937:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80093a:	a1 24 50 80 00       	mov    0x805024,%eax
  80093f:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800945:	83 ec 08             	sub    $0x8,%esp
  800948:	50                   	push   %eax
  800949:	68 34 3d 80 00       	push   $0x803d34
  80094e:	e8 34 03 00 00       	call   800c87 <cprintf>
  800953:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800956:	a1 24 50 80 00       	mov    0x805024,%eax
  80095b:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800961:	83 ec 08             	sub    $0x8,%esp
  800964:	50                   	push   %eax
  800965:	68 54 3d 80 00       	push   $0x803d54
  80096a:	e8 18 03 00 00       	call   800c87 <cprintf>
  80096f:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800972:	83 ec 0c             	sub    $0xc,%esp
  800975:	68 14 3c 80 00       	push   $0x803c14
  80097a:	e8 08 03 00 00       	call   800c87 <cprintf>
  80097f:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800982:	e8 d3 20 00 00       	call   802a5a <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800987:	e8 1f 00 00 00       	call   8009ab <exit>
}
  80098c:	90                   	nop
  80098d:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800990:	5b                   	pop    %ebx
  800991:	5e                   	pop    %esi
  800992:	5f                   	pop    %edi
  800993:	5d                   	pop    %ebp
  800994:	c3                   	ret    

00800995 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800995:	55                   	push   %ebp
  800996:	89 e5                	mov    %esp,%ebp
  800998:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80099b:	83 ec 0c             	sub    $0xc,%esp
  80099e:	6a 00                	push   $0x0
  8009a0:	e8 df 22 00 00       	call   802c84 <sys_destroy_env>
  8009a5:	83 c4 10             	add    $0x10,%esp
}
  8009a8:	90                   	nop
  8009a9:	c9                   	leave  
  8009aa:	c3                   	ret    

008009ab <exit>:

void
exit(void)
{
  8009ab:	55                   	push   %ebp
  8009ac:	89 e5                	mov    %esp,%ebp
  8009ae:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009b1:	e8 34 23 00 00       	call   802cea <sys_exit_env>
}
  8009b6:	90                   	nop
  8009b7:	c9                   	leave  
  8009b8:	c3                   	ret    

008009b9 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8009b9:	55                   	push   %ebp
  8009ba:	89 e5                	mov    %esp,%ebp
  8009bc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009bf:	8d 45 10             	lea    0x10(%ebp),%eax
  8009c2:	83 c0 04             	add    $0x4,%eax
  8009c5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009c8:	a1 28 51 90 00       	mov    0x905128,%eax
  8009cd:	85 c0                	test   %eax,%eax
  8009cf:	74 16                	je     8009e7 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009d1:	a1 28 51 90 00       	mov    0x905128,%eax
  8009d6:	83 ec 08             	sub    $0x8,%esp
  8009d9:	50                   	push   %eax
  8009da:	68 40 3e 80 00       	push   $0x803e40
  8009df:	e8 a3 02 00 00       	call   800c87 <cprintf>
  8009e4:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009e7:	a1 04 50 80 00       	mov    0x805004,%eax
  8009ec:	83 ec 0c             	sub    $0xc,%esp
  8009ef:	ff 75 0c             	pushl  0xc(%ebp)
  8009f2:	ff 75 08             	pushl  0x8(%ebp)
  8009f5:	50                   	push   %eax
  8009f6:	68 48 3e 80 00       	push   $0x803e48
  8009fb:	6a 74                	push   $0x74
  8009fd:	e8 b2 02 00 00       	call   800cb4 <cprintf_colored>
  800a02:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a05:	8b 45 10             	mov    0x10(%ebp),%eax
  800a08:	83 ec 08             	sub    $0x8,%esp
  800a0b:	ff 75 f4             	pushl  -0xc(%ebp)
  800a0e:	50                   	push   %eax
  800a0f:	e8 04 02 00 00       	call   800c18 <vcprintf>
  800a14:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a17:	83 ec 08             	sub    $0x8,%esp
  800a1a:	6a 00                	push   $0x0
  800a1c:	68 70 3e 80 00       	push   $0x803e70
  800a21:	e8 f2 01 00 00       	call   800c18 <vcprintf>
  800a26:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a29:	e8 7d ff ff ff       	call   8009ab <exit>

	// should not return here
	while (1) ;
  800a2e:	eb fe                	jmp    800a2e <_panic+0x75>

00800a30 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a30:	55                   	push   %ebp
  800a31:	89 e5                	mov    %esp,%ebp
  800a33:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a36:	a1 24 50 80 00       	mov    0x805024,%eax
  800a3b:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a41:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a44:	39 c2                	cmp    %eax,%edx
  800a46:	74 14                	je     800a5c <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a48:	83 ec 04             	sub    $0x4,%esp
  800a4b:	68 74 3e 80 00       	push   $0x803e74
  800a50:	6a 26                	push   $0x26
  800a52:	68 c0 3e 80 00       	push   $0x803ec0
  800a57:	e8 5d ff ff ff       	call   8009b9 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a5c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a63:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a6a:	e9 c5 00 00 00       	jmp    800b34 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a72:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a79:	8b 45 08             	mov    0x8(%ebp),%eax
  800a7c:	01 d0                	add    %edx,%eax
  800a7e:	8b 00                	mov    (%eax),%eax
  800a80:	85 c0                	test   %eax,%eax
  800a82:	75 08                	jne    800a8c <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800a84:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800a87:	e9 a5 00 00 00       	jmp    800b31 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800a8c:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a93:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800a9a:	eb 69                	jmp    800b05 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800a9c:	a1 24 50 80 00       	mov    0x805024,%eax
  800aa1:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800aa7:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800aaa:	89 d0                	mov    %edx,%eax
  800aac:	01 c0                	add    %eax,%eax
  800aae:	01 d0                	add    %edx,%eax
  800ab0:	c1 e0 03             	shl    $0x3,%eax
  800ab3:	01 c8                	add    %ecx,%eax
  800ab5:	8a 40 04             	mov    0x4(%eax),%al
  800ab8:	84 c0                	test   %al,%al
  800aba:	75 46                	jne    800b02 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800abc:	a1 24 50 80 00       	mov    0x805024,%eax
  800ac1:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800ac7:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800aca:	89 d0                	mov    %edx,%eax
  800acc:	01 c0                	add    %eax,%eax
  800ace:	01 d0                	add    %edx,%eax
  800ad0:	c1 e0 03             	shl    $0x3,%eax
  800ad3:	01 c8                	add    %ecx,%eax
  800ad5:	8b 00                	mov    (%eax),%eax
  800ad7:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800ada:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800add:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800ae2:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800ae4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ae7:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800aee:	8b 45 08             	mov    0x8(%ebp),%eax
  800af1:	01 c8                	add    %ecx,%eax
  800af3:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800af5:	39 c2                	cmp    %eax,%edx
  800af7:	75 09                	jne    800b02 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800af9:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800b00:	eb 15                	jmp    800b17 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b02:	ff 45 e8             	incl   -0x18(%ebp)
  800b05:	a1 24 50 80 00       	mov    0x805024,%eax
  800b0a:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b10:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b13:	39 c2                	cmp    %eax,%edx
  800b15:	77 85                	ja     800a9c <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b17:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b1b:	75 14                	jne    800b31 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b1d:	83 ec 04             	sub    $0x4,%esp
  800b20:	68 cc 3e 80 00       	push   $0x803ecc
  800b25:	6a 3a                	push   $0x3a
  800b27:	68 c0 3e 80 00       	push   $0x803ec0
  800b2c:	e8 88 fe ff ff       	call   8009b9 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b31:	ff 45 f0             	incl   -0x10(%ebp)
  800b34:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b37:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b3a:	0f 8c 2f ff ff ff    	jl     800a6f <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b40:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b47:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b4e:	eb 26                	jmp    800b76 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b50:	a1 24 50 80 00       	mov    0x805024,%eax
  800b55:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800b5b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b5e:	89 d0                	mov    %edx,%eax
  800b60:	01 c0                	add    %eax,%eax
  800b62:	01 d0                	add    %edx,%eax
  800b64:	c1 e0 03             	shl    $0x3,%eax
  800b67:	01 c8                	add    %ecx,%eax
  800b69:	8a 40 04             	mov    0x4(%eax),%al
  800b6c:	3c 01                	cmp    $0x1,%al
  800b6e:	75 03                	jne    800b73 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b70:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b73:	ff 45 e0             	incl   -0x20(%ebp)
  800b76:	a1 24 50 80 00       	mov    0x805024,%eax
  800b7b:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b81:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b84:	39 c2                	cmp    %eax,%edx
  800b86:	77 c8                	ja     800b50 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800b88:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b8b:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800b8e:	74 14                	je     800ba4 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800b90:	83 ec 04             	sub    $0x4,%esp
  800b93:	68 20 3f 80 00       	push   $0x803f20
  800b98:	6a 44                	push   $0x44
  800b9a:	68 c0 3e 80 00       	push   $0x803ec0
  800b9f:	e8 15 fe ff ff       	call   8009b9 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800ba4:	90                   	nop
  800ba5:	c9                   	leave  
  800ba6:	c3                   	ret    

00800ba7 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800ba7:	55                   	push   %ebp
  800ba8:	89 e5                	mov    %esp,%ebp
  800baa:	53                   	push   %ebx
  800bab:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800bae:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bb1:	8b 00                	mov    (%eax),%eax
  800bb3:	8d 48 01             	lea    0x1(%eax),%ecx
  800bb6:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bb9:	89 0a                	mov    %ecx,(%edx)
  800bbb:	8b 55 08             	mov    0x8(%ebp),%edx
  800bbe:	88 d1                	mov    %dl,%cl
  800bc0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bc3:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800bc7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bca:	8b 00                	mov    (%eax),%eax
  800bcc:	3d ff 00 00 00       	cmp    $0xff,%eax
  800bd1:	75 30                	jne    800c03 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800bd3:	8b 15 2c 51 90 00    	mov    0x90512c,%edx
  800bd9:	a0 40 50 90 00       	mov    0x905040,%al
  800bde:	0f b6 c0             	movzbl %al,%eax
  800be1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800be4:	8b 09                	mov    (%ecx),%ecx
  800be6:	89 cb                	mov    %ecx,%ebx
  800be8:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800beb:	83 c1 08             	add    $0x8,%ecx
  800bee:	52                   	push   %edx
  800bef:	50                   	push   %eax
  800bf0:	53                   	push   %ebx
  800bf1:	51                   	push   %ecx
  800bf2:	e8 05 1e 00 00       	call   8029fc <sys_cputs>
  800bf7:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800bfa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bfd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c03:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c06:	8b 40 04             	mov    0x4(%eax),%eax
  800c09:	8d 50 01             	lea    0x1(%eax),%edx
  800c0c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c0f:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c12:	90                   	nop
  800c13:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c16:	c9                   	leave  
  800c17:	c3                   	ret    

00800c18 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c18:	55                   	push   %ebp
  800c19:	89 e5                	mov    %esp,%ebp
  800c1b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c21:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c28:	00 00 00 
	b.cnt = 0;
  800c2b:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c32:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c35:	ff 75 0c             	pushl  0xc(%ebp)
  800c38:	ff 75 08             	pushl  0x8(%ebp)
  800c3b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c41:	50                   	push   %eax
  800c42:	68 a7 0b 80 00       	push   $0x800ba7
  800c47:	e8 5a 02 00 00       	call   800ea6 <vprintfmt>
  800c4c:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c4f:	8b 15 2c 51 90 00    	mov    0x90512c,%edx
  800c55:	a0 40 50 90 00       	mov    0x905040,%al
  800c5a:	0f b6 c0             	movzbl %al,%eax
  800c5d:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c63:	52                   	push   %edx
  800c64:	50                   	push   %eax
  800c65:	51                   	push   %ecx
  800c66:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c6c:	83 c0 08             	add    $0x8,%eax
  800c6f:	50                   	push   %eax
  800c70:	e8 87 1d 00 00       	call   8029fc <sys_cputs>
  800c75:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c78:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
	return b.cnt;
  800c7f:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800c85:	c9                   	leave  
  800c86:	c3                   	ret    

00800c87 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800c87:	55                   	push   %ebp
  800c88:	89 e5                	mov    %esp,%ebp
  800c8a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c8d:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	va_start(ap, fmt);
  800c94:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c97:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800c9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9d:	83 ec 08             	sub    $0x8,%esp
  800ca0:	ff 75 f4             	pushl  -0xc(%ebp)
  800ca3:	50                   	push   %eax
  800ca4:	e8 6f ff ff ff       	call   800c18 <vcprintf>
  800ca9:	83 c4 10             	add    $0x10,%esp
  800cac:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800caf:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cb2:	c9                   	leave  
  800cb3:	c3                   	ret    

00800cb4 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800cb4:	55                   	push   %ebp
  800cb5:	89 e5                	mov    %esp,%ebp
  800cb7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cba:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800cc1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc4:	c1 e0 08             	shl    $0x8,%eax
  800cc7:	a3 2c 51 90 00       	mov    %eax,0x90512c
	va_start(ap, fmt);
  800ccc:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ccf:	83 c0 04             	add    $0x4,%eax
  800cd2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cd5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd8:	83 ec 08             	sub    $0x8,%esp
  800cdb:	ff 75 f4             	pushl  -0xc(%ebp)
  800cde:	50                   	push   %eax
  800cdf:	e8 34 ff ff ff       	call   800c18 <vcprintf>
  800ce4:	83 c4 10             	add    $0x10,%esp
  800ce7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800cea:	c7 05 2c 51 90 00 00 	movl   $0x700,0x90512c
  800cf1:	07 00 00 

	return cnt;
  800cf4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cf7:	c9                   	leave  
  800cf8:	c3                   	ret    

00800cf9 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800cf9:	55                   	push   %ebp
  800cfa:	89 e5                	mov    %esp,%ebp
  800cfc:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800cff:	e8 3c 1d 00 00       	call   802a40 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d04:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d07:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0d:	83 ec 08             	sub    $0x8,%esp
  800d10:	ff 75 f4             	pushl  -0xc(%ebp)
  800d13:	50                   	push   %eax
  800d14:	e8 ff fe ff ff       	call   800c18 <vcprintf>
  800d19:	83 c4 10             	add    $0x10,%esp
  800d1c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d1f:	e8 36 1d 00 00       	call   802a5a <sys_unlock_cons>
	return cnt;
  800d24:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d27:	c9                   	leave  
  800d28:	c3                   	ret    

00800d29 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d29:	55                   	push   %ebp
  800d2a:	89 e5                	mov    %esp,%ebp
  800d2c:	53                   	push   %ebx
  800d2d:	83 ec 14             	sub    $0x14,%esp
  800d30:	8b 45 10             	mov    0x10(%ebp),%eax
  800d33:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d36:	8b 45 14             	mov    0x14(%ebp),%eax
  800d39:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d3c:	8b 45 18             	mov    0x18(%ebp),%eax
  800d3f:	ba 00 00 00 00       	mov    $0x0,%edx
  800d44:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d47:	77 55                	ja     800d9e <printnum+0x75>
  800d49:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d4c:	72 05                	jb     800d53 <printnum+0x2a>
  800d4e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d51:	77 4b                	ja     800d9e <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d53:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d56:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d59:	8b 45 18             	mov    0x18(%ebp),%eax
  800d5c:	ba 00 00 00 00       	mov    $0x0,%edx
  800d61:	52                   	push   %edx
  800d62:	50                   	push   %eax
  800d63:	ff 75 f4             	pushl  -0xc(%ebp)
  800d66:	ff 75 f0             	pushl  -0x10(%ebp)
  800d69:	e8 36 2a 00 00       	call   8037a4 <__udivdi3>
  800d6e:	83 c4 10             	add    $0x10,%esp
  800d71:	83 ec 04             	sub    $0x4,%esp
  800d74:	ff 75 20             	pushl  0x20(%ebp)
  800d77:	53                   	push   %ebx
  800d78:	ff 75 18             	pushl  0x18(%ebp)
  800d7b:	52                   	push   %edx
  800d7c:	50                   	push   %eax
  800d7d:	ff 75 0c             	pushl  0xc(%ebp)
  800d80:	ff 75 08             	pushl  0x8(%ebp)
  800d83:	e8 a1 ff ff ff       	call   800d29 <printnum>
  800d88:	83 c4 20             	add    $0x20,%esp
  800d8b:	eb 1a                	jmp    800da7 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800d8d:	83 ec 08             	sub    $0x8,%esp
  800d90:	ff 75 0c             	pushl  0xc(%ebp)
  800d93:	ff 75 20             	pushl  0x20(%ebp)
  800d96:	8b 45 08             	mov    0x8(%ebp),%eax
  800d99:	ff d0                	call   *%eax
  800d9b:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800d9e:	ff 4d 1c             	decl   0x1c(%ebp)
  800da1:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800da5:	7f e6                	jg     800d8d <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800da7:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800daa:	bb 00 00 00 00       	mov    $0x0,%ebx
  800daf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800db2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800db5:	53                   	push   %ebx
  800db6:	51                   	push   %ecx
  800db7:	52                   	push   %edx
  800db8:	50                   	push   %eax
  800db9:	e8 f6 2a 00 00       	call   8038b4 <__umoddi3>
  800dbe:	83 c4 10             	add    $0x10,%esp
  800dc1:	05 94 41 80 00       	add    $0x804194,%eax
  800dc6:	8a 00                	mov    (%eax),%al
  800dc8:	0f be c0             	movsbl %al,%eax
  800dcb:	83 ec 08             	sub    $0x8,%esp
  800dce:	ff 75 0c             	pushl  0xc(%ebp)
  800dd1:	50                   	push   %eax
  800dd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd5:	ff d0                	call   *%eax
  800dd7:	83 c4 10             	add    $0x10,%esp
}
  800dda:	90                   	nop
  800ddb:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800dde:	c9                   	leave  
  800ddf:	c3                   	ret    

00800de0 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800de0:	55                   	push   %ebp
  800de1:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800de3:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800de7:	7e 1c                	jle    800e05 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800de9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dec:	8b 00                	mov    (%eax),%eax
  800dee:	8d 50 08             	lea    0x8(%eax),%edx
  800df1:	8b 45 08             	mov    0x8(%ebp),%eax
  800df4:	89 10                	mov    %edx,(%eax)
  800df6:	8b 45 08             	mov    0x8(%ebp),%eax
  800df9:	8b 00                	mov    (%eax),%eax
  800dfb:	83 e8 08             	sub    $0x8,%eax
  800dfe:	8b 50 04             	mov    0x4(%eax),%edx
  800e01:	8b 00                	mov    (%eax),%eax
  800e03:	eb 40                	jmp    800e45 <getuint+0x65>
	else if (lflag)
  800e05:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e09:	74 1e                	je     800e29 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0e:	8b 00                	mov    (%eax),%eax
  800e10:	8d 50 04             	lea    0x4(%eax),%edx
  800e13:	8b 45 08             	mov    0x8(%ebp),%eax
  800e16:	89 10                	mov    %edx,(%eax)
  800e18:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1b:	8b 00                	mov    (%eax),%eax
  800e1d:	83 e8 04             	sub    $0x4,%eax
  800e20:	8b 00                	mov    (%eax),%eax
  800e22:	ba 00 00 00 00       	mov    $0x0,%edx
  800e27:	eb 1c                	jmp    800e45 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e29:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2c:	8b 00                	mov    (%eax),%eax
  800e2e:	8d 50 04             	lea    0x4(%eax),%edx
  800e31:	8b 45 08             	mov    0x8(%ebp),%eax
  800e34:	89 10                	mov    %edx,(%eax)
  800e36:	8b 45 08             	mov    0x8(%ebp),%eax
  800e39:	8b 00                	mov    (%eax),%eax
  800e3b:	83 e8 04             	sub    $0x4,%eax
  800e3e:	8b 00                	mov    (%eax),%eax
  800e40:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e45:	5d                   	pop    %ebp
  800e46:	c3                   	ret    

00800e47 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e47:	55                   	push   %ebp
  800e48:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e4a:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e4e:	7e 1c                	jle    800e6c <getint+0x25>
		return va_arg(*ap, long long);
  800e50:	8b 45 08             	mov    0x8(%ebp),%eax
  800e53:	8b 00                	mov    (%eax),%eax
  800e55:	8d 50 08             	lea    0x8(%eax),%edx
  800e58:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5b:	89 10                	mov    %edx,(%eax)
  800e5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e60:	8b 00                	mov    (%eax),%eax
  800e62:	83 e8 08             	sub    $0x8,%eax
  800e65:	8b 50 04             	mov    0x4(%eax),%edx
  800e68:	8b 00                	mov    (%eax),%eax
  800e6a:	eb 38                	jmp    800ea4 <getint+0x5d>
	else if (lflag)
  800e6c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e70:	74 1a                	je     800e8c <getint+0x45>
		return va_arg(*ap, long);
  800e72:	8b 45 08             	mov    0x8(%ebp),%eax
  800e75:	8b 00                	mov    (%eax),%eax
  800e77:	8d 50 04             	lea    0x4(%eax),%edx
  800e7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7d:	89 10                	mov    %edx,(%eax)
  800e7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e82:	8b 00                	mov    (%eax),%eax
  800e84:	83 e8 04             	sub    $0x4,%eax
  800e87:	8b 00                	mov    (%eax),%eax
  800e89:	99                   	cltd   
  800e8a:	eb 18                	jmp    800ea4 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800e8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8f:	8b 00                	mov    (%eax),%eax
  800e91:	8d 50 04             	lea    0x4(%eax),%edx
  800e94:	8b 45 08             	mov    0x8(%ebp),%eax
  800e97:	89 10                	mov    %edx,(%eax)
  800e99:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9c:	8b 00                	mov    (%eax),%eax
  800e9e:	83 e8 04             	sub    $0x4,%eax
  800ea1:	8b 00                	mov    (%eax),%eax
  800ea3:	99                   	cltd   
}
  800ea4:	5d                   	pop    %ebp
  800ea5:	c3                   	ret    

00800ea6 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800ea6:	55                   	push   %ebp
  800ea7:	89 e5                	mov    %esp,%ebp
  800ea9:	56                   	push   %esi
  800eaa:	53                   	push   %ebx
  800eab:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800eae:	eb 17                	jmp    800ec7 <vprintfmt+0x21>
			if (ch == '\0')
  800eb0:	85 db                	test   %ebx,%ebx
  800eb2:	0f 84 c1 03 00 00    	je     801279 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800eb8:	83 ec 08             	sub    $0x8,%esp
  800ebb:	ff 75 0c             	pushl  0xc(%ebp)
  800ebe:	53                   	push   %ebx
  800ebf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec2:	ff d0                	call   *%eax
  800ec4:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ec7:	8b 45 10             	mov    0x10(%ebp),%eax
  800eca:	8d 50 01             	lea    0x1(%eax),%edx
  800ecd:	89 55 10             	mov    %edx,0x10(%ebp)
  800ed0:	8a 00                	mov    (%eax),%al
  800ed2:	0f b6 d8             	movzbl %al,%ebx
  800ed5:	83 fb 25             	cmp    $0x25,%ebx
  800ed8:	75 d6                	jne    800eb0 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800eda:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800ede:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800ee5:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800eec:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800ef3:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800efa:	8b 45 10             	mov    0x10(%ebp),%eax
  800efd:	8d 50 01             	lea    0x1(%eax),%edx
  800f00:	89 55 10             	mov    %edx,0x10(%ebp)
  800f03:	8a 00                	mov    (%eax),%al
  800f05:	0f b6 d8             	movzbl %al,%ebx
  800f08:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f0b:	83 f8 5b             	cmp    $0x5b,%eax
  800f0e:	0f 87 3d 03 00 00    	ja     801251 <vprintfmt+0x3ab>
  800f14:	8b 04 85 b8 41 80 00 	mov    0x8041b8(,%eax,4),%eax
  800f1b:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f1d:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f21:	eb d7                	jmp    800efa <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f23:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f27:	eb d1                	jmp    800efa <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f29:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f30:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f33:	89 d0                	mov    %edx,%eax
  800f35:	c1 e0 02             	shl    $0x2,%eax
  800f38:	01 d0                	add    %edx,%eax
  800f3a:	01 c0                	add    %eax,%eax
  800f3c:	01 d8                	add    %ebx,%eax
  800f3e:	83 e8 30             	sub    $0x30,%eax
  800f41:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f44:	8b 45 10             	mov    0x10(%ebp),%eax
  800f47:	8a 00                	mov    (%eax),%al
  800f49:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f4c:	83 fb 2f             	cmp    $0x2f,%ebx
  800f4f:	7e 3e                	jle    800f8f <vprintfmt+0xe9>
  800f51:	83 fb 39             	cmp    $0x39,%ebx
  800f54:	7f 39                	jg     800f8f <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f56:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f59:	eb d5                	jmp    800f30 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f5b:	8b 45 14             	mov    0x14(%ebp),%eax
  800f5e:	83 c0 04             	add    $0x4,%eax
  800f61:	89 45 14             	mov    %eax,0x14(%ebp)
  800f64:	8b 45 14             	mov    0x14(%ebp),%eax
  800f67:	83 e8 04             	sub    $0x4,%eax
  800f6a:	8b 00                	mov    (%eax),%eax
  800f6c:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f6f:	eb 1f                	jmp    800f90 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f71:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f75:	79 83                	jns    800efa <vprintfmt+0x54>
				width = 0;
  800f77:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f7e:	e9 77 ff ff ff       	jmp    800efa <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800f83:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800f8a:	e9 6b ff ff ff       	jmp    800efa <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800f8f:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800f90:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f94:	0f 89 60 ff ff ff    	jns    800efa <vprintfmt+0x54>
				width = precision, precision = -1;
  800f9a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f9d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800fa0:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800fa7:	e9 4e ff ff ff       	jmp    800efa <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800fac:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800faf:	e9 46 ff ff ff       	jmp    800efa <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800fb4:	8b 45 14             	mov    0x14(%ebp),%eax
  800fb7:	83 c0 04             	add    $0x4,%eax
  800fba:	89 45 14             	mov    %eax,0x14(%ebp)
  800fbd:	8b 45 14             	mov    0x14(%ebp),%eax
  800fc0:	83 e8 04             	sub    $0x4,%eax
  800fc3:	8b 00                	mov    (%eax),%eax
  800fc5:	83 ec 08             	sub    $0x8,%esp
  800fc8:	ff 75 0c             	pushl  0xc(%ebp)
  800fcb:	50                   	push   %eax
  800fcc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fcf:	ff d0                	call   *%eax
  800fd1:	83 c4 10             	add    $0x10,%esp
			break;
  800fd4:	e9 9b 02 00 00       	jmp    801274 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800fd9:	8b 45 14             	mov    0x14(%ebp),%eax
  800fdc:	83 c0 04             	add    $0x4,%eax
  800fdf:	89 45 14             	mov    %eax,0x14(%ebp)
  800fe2:	8b 45 14             	mov    0x14(%ebp),%eax
  800fe5:	83 e8 04             	sub    $0x4,%eax
  800fe8:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800fea:	85 db                	test   %ebx,%ebx
  800fec:	79 02                	jns    800ff0 <vprintfmt+0x14a>
				err = -err;
  800fee:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800ff0:	83 fb 64             	cmp    $0x64,%ebx
  800ff3:	7f 0b                	jg     801000 <vprintfmt+0x15a>
  800ff5:	8b 34 9d 00 40 80 00 	mov    0x804000(,%ebx,4),%esi
  800ffc:	85 f6                	test   %esi,%esi
  800ffe:	75 19                	jne    801019 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  801000:	53                   	push   %ebx
  801001:	68 a5 41 80 00       	push   $0x8041a5
  801006:	ff 75 0c             	pushl  0xc(%ebp)
  801009:	ff 75 08             	pushl  0x8(%ebp)
  80100c:	e8 70 02 00 00       	call   801281 <printfmt>
  801011:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801014:	e9 5b 02 00 00       	jmp    801274 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801019:	56                   	push   %esi
  80101a:	68 ae 41 80 00       	push   $0x8041ae
  80101f:	ff 75 0c             	pushl  0xc(%ebp)
  801022:	ff 75 08             	pushl  0x8(%ebp)
  801025:	e8 57 02 00 00       	call   801281 <printfmt>
  80102a:	83 c4 10             	add    $0x10,%esp
			break;
  80102d:	e9 42 02 00 00       	jmp    801274 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801032:	8b 45 14             	mov    0x14(%ebp),%eax
  801035:	83 c0 04             	add    $0x4,%eax
  801038:	89 45 14             	mov    %eax,0x14(%ebp)
  80103b:	8b 45 14             	mov    0x14(%ebp),%eax
  80103e:	83 e8 04             	sub    $0x4,%eax
  801041:	8b 30                	mov    (%eax),%esi
  801043:	85 f6                	test   %esi,%esi
  801045:	75 05                	jne    80104c <vprintfmt+0x1a6>
				p = "(null)";
  801047:	be b1 41 80 00       	mov    $0x8041b1,%esi
			if (width > 0 && padc != '-')
  80104c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801050:	7e 6d                	jle    8010bf <vprintfmt+0x219>
  801052:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801056:	74 67                	je     8010bf <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801058:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80105b:	83 ec 08             	sub    $0x8,%esp
  80105e:	50                   	push   %eax
  80105f:	56                   	push   %esi
  801060:	e8 26 05 00 00       	call   80158b <strnlen>
  801065:	83 c4 10             	add    $0x10,%esp
  801068:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80106b:	eb 16                	jmp    801083 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80106d:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801071:	83 ec 08             	sub    $0x8,%esp
  801074:	ff 75 0c             	pushl  0xc(%ebp)
  801077:	50                   	push   %eax
  801078:	8b 45 08             	mov    0x8(%ebp),%eax
  80107b:	ff d0                	call   *%eax
  80107d:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801080:	ff 4d e4             	decl   -0x1c(%ebp)
  801083:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801087:	7f e4                	jg     80106d <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801089:	eb 34                	jmp    8010bf <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80108b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80108f:	74 1c                	je     8010ad <vprintfmt+0x207>
  801091:	83 fb 1f             	cmp    $0x1f,%ebx
  801094:	7e 05                	jle    80109b <vprintfmt+0x1f5>
  801096:	83 fb 7e             	cmp    $0x7e,%ebx
  801099:	7e 12                	jle    8010ad <vprintfmt+0x207>
					putch('?', putdat);
  80109b:	83 ec 08             	sub    $0x8,%esp
  80109e:	ff 75 0c             	pushl  0xc(%ebp)
  8010a1:	6a 3f                	push   $0x3f
  8010a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a6:	ff d0                	call   *%eax
  8010a8:	83 c4 10             	add    $0x10,%esp
  8010ab:	eb 0f                	jmp    8010bc <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010ad:	83 ec 08             	sub    $0x8,%esp
  8010b0:	ff 75 0c             	pushl  0xc(%ebp)
  8010b3:	53                   	push   %ebx
  8010b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b7:	ff d0                	call   *%eax
  8010b9:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010bc:	ff 4d e4             	decl   -0x1c(%ebp)
  8010bf:	89 f0                	mov    %esi,%eax
  8010c1:	8d 70 01             	lea    0x1(%eax),%esi
  8010c4:	8a 00                	mov    (%eax),%al
  8010c6:	0f be d8             	movsbl %al,%ebx
  8010c9:	85 db                	test   %ebx,%ebx
  8010cb:	74 24                	je     8010f1 <vprintfmt+0x24b>
  8010cd:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010d1:	78 b8                	js     80108b <vprintfmt+0x1e5>
  8010d3:	ff 4d e0             	decl   -0x20(%ebp)
  8010d6:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010da:	79 af                	jns    80108b <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010dc:	eb 13                	jmp    8010f1 <vprintfmt+0x24b>
				putch(' ', putdat);
  8010de:	83 ec 08             	sub    $0x8,%esp
  8010e1:	ff 75 0c             	pushl  0xc(%ebp)
  8010e4:	6a 20                	push   $0x20
  8010e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e9:	ff d0                	call   *%eax
  8010eb:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010ee:	ff 4d e4             	decl   -0x1c(%ebp)
  8010f1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010f5:	7f e7                	jg     8010de <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8010f7:	e9 78 01 00 00       	jmp    801274 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8010fc:	83 ec 08             	sub    $0x8,%esp
  8010ff:	ff 75 e8             	pushl  -0x18(%ebp)
  801102:	8d 45 14             	lea    0x14(%ebp),%eax
  801105:	50                   	push   %eax
  801106:	e8 3c fd ff ff       	call   800e47 <getint>
  80110b:	83 c4 10             	add    $0x10,%esp
  80110e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801111:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801114:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801117:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80111a:	85 d2                	test   %edx,%edx
  80111c:	79 23                	jns    801141 <vprintfmt+0x29b>
				putch('-', putdat);
  80111e:	83 ec 08             	sub    $0x8,%esp
  801121:	ff 75 0c             	pushl  0xc(%ebp)
  801124:	6a 2d                	push   $0x2d
  801126:	8b 45 08             	mov    0x8(%ebp),%eax
  801129:	ff d0                	call   *%eax
  80112b:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80112e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801131:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801134:	f7 d8                	neg    %eax
  801136:	83 d2 00             	adc    $0x0,%edx
  801139:	f7 da                	neg    %edx
  80113b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80113e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801141:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801148:	e9 bc 00 00 00       	jmp    801209 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80114d:	83 ec 08             	sub    $0x8,%esp
  801150:	ff 75 e8             	pushl  -0x18(%ebp)
  801153:	8d 45 14             	lea    0x14(%ebp),%eax
  801156:	50                   	push   %eax
  801157:	e8 84 fc ff ff       	call   800de0 <getuint>
  80115c:	83 c4 10             	add    $0x10,%esp
  80115f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801162:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801165:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80116c:	e9 98 00 00 00       	jmp    801209 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801171:	83 ec 08             	sub    $0x8,%esp
  801174:	ff 75 0c             	pushl  0xc(%ebp)
  801177:	6a 58                	push   $0x58
  801179:	8b 45 08             	mov    0x8(%ebp),%eax
  80117c:	ff d0                	call   *%eax
  80117e:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801181:	83 ec 08             	sub    $0x8,%esp
  801184:	ff 75 0c             	pushl  0xc(%ebp)
  801187:	6a 58                	push   $0x58
  801189:	8b 45 08             	mov    0x8(%ebp),%eax
  80118c:	ff d0                	call   *%eax
  80118e:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801191:	83 ec 08             	sub    $0x8,%esp
  801194:	ff 75 0c             	pushl  0xc(%ebp)
  801197:	6a 58                	push   $0x58
  801199:	8b 45 08             	mov    0x8(%ebp),%eax
  80119c:	ff d0                	call   *%eax
  80119e:	83 c4 10             	add    $0x10,%esp
			break;
  8011a1:	e9 ce 00 00 00       	jmp    801274 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8011a6:	83 ec 08             	sub    $0x8,%esp
  8011a9:	ff 75 0c             	pushl  0xc(%ebp)
  8011ac:	6a 30                	push   $0x30
  8011ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b1:	ff d0                	call   *%eax
  8011b3:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011b6:	83 ec 08             	sub    $0x8,%esp
  8011b9:	ff 75 0c             	pushl  0xc(%ebp)
  8011bc:	6a 78                	push   $0x78
  8011be:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c1:	ff d0                	call   *%eax
  8011c3:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011c6:	8b 45 14             	mov    0x14(%ebp),%eax
  8011c9:	83 c0 04             	add    $0x4,%eax
  8011cc:	89 45 14             	mov    %eax,0x14(%ebp)
  8011cf:	8b 45 14             	mov    0x14(%ebp),%eax
  8011d2:	83 e8 04             	sub    $0x4,%eax
  8011d5:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011d7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011da:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8011e1:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8011e8:	eb 1f                	jmp    801209 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8011ea:	83 ec 08             	sub    $0x8,%esp
  8011ed:	ff 75 e8             	pushl  -0x18(%ebp)
  8011f0:	8d 45 14             	lea    0x14(%ebp),%eax
  8011f3:	50                   	push   %eax
  8011f4:	e8 e7 fb ff ff       	call   800de0 <getuint>
  8011f9:	83 c4 10             	add    $0x10,%esp
  8011fc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011ff:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801202:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801209:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80120d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801210:	83 ec 04             	sub    $0x4,%esp
  801213:	52                   	push   %edx
  801214:	ff 75 e4             	pushl  -0x1c(%ebp)
  801217:	50                   	push   %eax
  801218:	ff 75 f4             	pushl  -0xc(%ebp)
  80121b:	ff 75 f0             	pushl  -0x10(%ebp)
  80121e:	ff 75 0c             	pushl  0xc(%ebp)
  801221:	ff 75 08             	pushl  0x8(%ebp)
  801224:	e8 00 fb ff ff       	call   800d29 <printnum>
  801229:	83 c4 20             	add    $0x20,%esp
			break;
  80122c:	eb 46                	jmp    801274 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80122e:	83 ec 08             	sub    $0x8,%esp
  801231:	ff 75 0c             	pushl  0xc(%ebp)
  801234:	53                   	push   %ebx
  801235:	8b 45 08             	mov    0x8(%ebp),%eax
  801238:	ff d0                	call   *%eax
  80123a:	83 c4 10             	add    $0x10,%esp
			break;
  80123d:	eb 35                	jmp    801274 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80123f:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
			break;
  801246:	eb 2c                	jmp    801274 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801248:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
			break;
  80124f:	eb 23                	jmp    801274 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801251:	83 ec 08             	sub    $0x8,%esp
  801254:	ff 75 0c             	pushl  0xc(%ebp)
  801257:	6a 25                	push   $0x25
  801259:	8b 45 08             	mov    0x8(%ebp),%eax
  80125c:	ff d0                	call   *%eax
  80125e:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801261:	ff 4d 10             	decl   0x10(%ebp)
  801264:	eb 03                	jmp    801269 <vprintfmt+0x3c3>
  801266:	ff 4d 10             	decl   0x10(%ebp)
  801269:	8b 45 10             	mov    0x10(%ebp),%eax
  80126c:	48                   	dec    %eax
  80126d:	8a 00                	mov    (%eax),%al
  80126f:	3c 25                	cmp    $0x25,%al
  801271:	75 f3                	jne    801266 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801273:	90                   	nop
		}
	}
  801274:	e9 35 fc ff ff       	jmp    800eae <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801279:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80127a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80127d:	5b                   	pop    %ebx
  80127e:	5e                   	pop    %esi
  80127f:	5d                   	pop    %ebp
  801280:	c3                   	ret    

00801281 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801281:	55                   	push   %ebp
  801282:	89 e5                	mov    %esp,%ebp
  801284:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801287:	8d 45 10             	lea    0x10(%ebp),%eax
  80128a:	83 c0 04             	add    $0x4,%eax
  80128d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801290:	8b 45 10             	mov    0x10(%ebp),%eax
  801293:	ff 75 f4             	pushl  -0xc(%ebp)
  801296:	50                   	push   %eax
  801297:	ff 75 0c             	pushl  0xc(%ebp)
  80129a:	ff 75 08             	pushl  0x8(%ebp)
  80129d:	e8 04 fc ff ff       	call   800ea6 <vprintfmt>
  8012a2:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8012a5:	90                   	nop
  8012a6:	c9                   	leave  
  8012a7:	c3                   	ret    

008012a8 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8012a8:	55                   	push   %ebp
  8012a9:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8012ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ae:	8b 40 08             	mov    0x8(%eax),%eax
  8012b1:	8d 50 01             	lea    0x1(%eax),%edx
  8012b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b7:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8012ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012bd:	8b 10                	mov    (%eax),%edx
  8012bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c2:	8b 40 04             	mov    0x4(%eax),%eax
  8012c5:	39 c2                	cmp    %eax,%edx
  8012c7:	73 12                	jae    8012db <sprintputch+0x33>
		*b->buf++ = ch;
  8012c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cc:	8b 00                	mov    (%eax),%eax
  8012ce:	8d 48 01             	lea    0x1(%eax),%ecx
  8012d1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012d4:	89 0a                	mov    %ecx,(%edx)
  8012d6:	8b 55 08             	mov    0x8(%ebp),%edx
  8012d9:	88 10                	mov    %dl,(%eax)
}
  8012db:	90                   	nop
  8012dc:	5d                   	pop    %ebp
  8012dd:	c3                   	ret    

008012de <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012de:	55                   	push   %ebp
  8012df:	89 e5                	mov    %esp,%ebp
  8012e1:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8012e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e7:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8012ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ed:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f3:	01 d0                	add    %edx,%eax
  8012f5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012f8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8012ff:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801303:	74 06                	je     80130b <vsnprintf+0x2d>
  801305:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801309:	7f 07                	jg     801312 <vsnprintf+0x34>
		return -E_INVAL;
  80130b:	b8 03 00 00 00       	mov    $0x3,%eax
  801310:	eb 20                	jmp    801332 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801312:	ff 75 14             	pushl  0x14(%ebp)
  801315:	ff 75 10             	pushl  0x10(%ebp)
  801318:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80131b:	50                   	push   %eax
  80131c:	68 a8 12 80 00       	push   $0x8012a8
  801321:	e8 80 fb ff ff       	call   800ea6 <vprintfmt>
  801326:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801329:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80132c:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80132f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801332:	c9                   	leave  
  801333:	c3                   	ret    

00801334 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801334:	55                   	push   %ebp
  801335:	89 e5                	mov    %esp,%ebp
  801337:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80133a:	8d 45 10             	lea    0x10(%ebp),%eax
  80133d:	83 c0 04             	add    $0x4,%eax
  801340:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801343:	8b 45 10             	mov    0x10(%ebp),%eax
  801346:	ff 75 f4             	pushl  -0xc(%ebp)
  801349:	50                   	push   %eax
  80134a:	ff 75 0c             	pushl  0xc(%ebp)
  80134d:	ff 75 08             	pushl  0x8(%ebp)
  801350:	e8 89 ff ff ff       	call   8012de <vsnprintf>
  801355:	83 c4 10             	add    $0x10,%esp
  801358:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80135b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80135e:	c9                   	leave  
  80135f:	c3                   	ret    

00801360 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  801360:	55                   	push   %ebp
  801361:	89 e5                	mov    %esp,%ebp
  801363:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  801366:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80136a:	74 13                	je     80137f <readline+0x1f>
		cprintf("%s", prompt);
  80136c:	83 ec 08             	sub    $0x8,%esp
  80136f:	ff 75 08             	pushl  0x8(%ebp)
  801372:	68 28 43 80 00       	push   $0x804328
  801377:	e8 0b f9 ff ff       	call   800c87 <cprintf>
  80137c:	83 c4 10             	add    $0x10,%esp

	i = 0;
  80137f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  801386:	83 ec 0c             	sub    $0xc,%esp
  801389:	6a 00                	push   $0x0
  80138b:	e8 a3 f3 ff ff       	call   800733 <iscons>
  801390:	83 c4 10             	add    $0x10,%esp
  801393:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  801396:	e8 7f f3 ff ff       	call   80071a <getchar>
  80139b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  80139e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8013a2:	79 22                	jns    8013c6 <readline+0x66>
			if (c != -E_EOF)
  8013a4:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  8013a8:	0f 84 ad 00 00 00    	je     80145b <readline+0xfb>
				cprintf("read error: %e\n", c);
  8013ae:	83 ec 08             	sub    $0x8,%esp
  8013b1:	ff 75 ec             	pushl  -0x14(%ebp)
  8013b4:	68 2b 43 80 00       	push   $0x80432b
  8013b9:	e8 c9 f8 ff ff       	call   800c87 <cprintf>
  8013be:	83 c4 10             	add    $0x10,%esp
			break;
  8013c1:	e9 95 00 00 00       	jmp    80145b <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  8013c6:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  8013ca:	7e 34                	jle    801400 <readline+0xa0>
  8013cc:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8013d3:	7f 2b                	jg     801400 <readline+0xa0>
			if (echoing)
  8013d5:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013d9:	74 0e                	je     8013e9 <readline+0x89>
				cputchar(c);
  8013db:	83 ec 0c             	sub    $0xc,%esp
  8013de:	ff 75 ec             	pushl  -0x14(%ebp)
  8013e1:	e8 15 f3 ff ff       	call   8006fb <cputchar>
  8013e6:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  8013e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013ec:	8d 50 01             	lea    0x1(%eax),%edx
  8013ef:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8013f2:	89 c2                	mov    %eax,%edx
  8013f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013f7:	01 d0                	add    %edx,%eax
  8013f9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8013fc:	88 10                	mov    %dl,(%eax)
  8013fe:	eb 56                	jmp    801456 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  801400:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  801404:	75 1f                	jne    801425 <readline+0xc5>
  801406:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80140a:	7e 19                	jle    801425 <readline+0xc5>
			if (echoing)
  80140c:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801410:	74 0e                	je     801420 <readline+0xc0>
				cputchar(c);
  801412:	83 ec 0c             	sub    $0xc,%esp
  801415:	ff 75 ec             	pushl  -0x14(%ebp)
  801418:	e8 de f2 ff ff       	call   8006fb <cputchar>
  80141d:	83 c4 10             	add    $0x10,%esp

			i--;
  801420:	ff 4d f4             	decl   -0xc(%ebp)
  801423:	eb 31                	jmp    801456 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  801425:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  801429:	74 0a                	je     801435 <readline+0xd5>
  80142b:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  80142f:	0f 85 61 ff ff ff    	jne    801396 <readline+0x36>
			if (echoing)
  801435:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801439:	74 0e                	je     801449 <readline+0xe9>
				cputchar(c);
  80143b:	83 ec 0c             	sub    $0xc,%esp
  80143e:	ff 75 ec             	pushl  -0x14(%ebp)
  801441:	e8 b5 f2 ff ff       	call   8006fb <cputchar>
  801446:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  801449:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80144c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80144f:	01 d0                	add    %edx,%eax
  801451:	c6 00 00             	movb   $0x0,(%eax)
			break;
  801454:	eb 06                	jmp    80145c <readline+0xfc>
		}
	}
  801456:	e9 3b ff ff ff       	jmp    801396 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  80145b:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  80145c:	90                   	nop
  80145d:	c9                   	leave  
  80145e:	c3                   	ret    

0080145f <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  80145f:	55                   	push   %ebp
  801460:	89 e5                	mov    %esp,%ebp
  801462:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  801465:	e8 d6 15 00 00       	call   802a40 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  80146a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80146e:	74 13                	je     801483 <atomic_readline+0x24>
			cprintf("%s", prompt);
  801470:	83 ec 08             	sub    $0x8,%esp
  801473:	ff 75 08             	pushl  0x8(%ebp)
  801476:	68 28 43 80 00       	push   $0x804328
  80147b:	e8 07 f8 ff ff       	call   800c87 <cprintf>
  801480:	83 c4 10             	add    $0x10,%esp

		i = 0;
  801483:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  80148a:	83 ec 0c             	sub    $0xc,%esp
  80148d:	6a 00                	push   $0x0
  80148f:	e8 9f f2 ff ff       	call   800733 <iscons>
  801494:	83 c4 10             	add    $0x10,%esp
  801497:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  80149a:	e8 7b f2 ff ff       	call   80071a <getchar>
  80149f:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  8014a2:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8014a6:	79 22                	jns    8014ca <atomic_readline+0x6b>
				if (c != -E_EOF)
  8014a8:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  8014ac:	0f 84 ad 00 00 00    	je     80155f <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  8014b2:	83 ec 08             	sub    $0x8,%esp
  8014b5:	ff 75 ec             	pushl  -0x14(%ebp)
  8014b8:	68 2b 43 80 00       	push   $0x80432b
  8014bd:	e8 c5 f7 ff ff       	call   800c87 <cprintf>
  8014c2:	83 c4 10             	add    $0x10,%esp
				break;
  8014c5:	e9 95 00 00 00       	jmp    80155f <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  8014ca:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  8014ce:	7e 34                	jle    801504 <atomic_readline+0xa5>
  8014d0:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8014d7:	7f 2b                	jg     801504 <atomic_readline+0xa5>
				if (echoing)
  8014d9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8014dd:	74 0e                	je     8014ed <atomic_readline+0x8e>
					cputchar(c);
  8014df:	83 ec 0c             	sub    $0xc,%esp
  8014e2:	ff 75 ec             	pushl  -0x14(%ebp)
  8014e5:	e8 11 f2 ff ff       	call   8006fb <cputchar>
  8014ea:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  8014ed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014f0:	8d 50 01             	lea    0x1(%eax),%edx
  8014f3:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8014f6:	89 c2                	mov    %eax,%edx
  8014f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014fb:	01 d0                	add    %edx,%eax
  8014fd:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801500:	88 10                	mov    %dl,(%eax)
  801502:	eb 56                	jmp    80155a <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  801504:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  801508:	75 1f                	jne    801529 <atomic_readline+0xca>
  80150a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80150e:	7e 19                	jle    801529 <atomic_readline+0xca>
				if (echoing)
  801510:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801514:	74 0e                	je     801524 <atomic_readline+0xc5>
					cputchar(c);
  801516:	83 ec 0c             	sub    $0xc,%esp
  801519:	ff 75 ec             	pushl  -0x14(%ebp)
  80151c:	e8 da f1 ff ff       	call   8006fb <cputchar>
  801521:	83 c4 10             	add    $0x10,%esp
				i--;
  801524:	ff 4d f4             	decl   -0xc(%ebp)
  801527:	eb 31                	jmp    80155a <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  801529:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  80152d:	74 0a                	je     801539 <atomic_readline+0xda>
  80152f:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  801533:	0f 85 61 ff ff ff    	jne    80149a <atomic_readline+0x3b>
				if (echoing)
  801539:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80153d:	74 0e                	je     80154d <atomic_readline+0xee>
					cputchar(c);
  80153f:	83 ec 0c             	sub    $0xc,%esp
  801542:	ff 75 ec             	pushl  -0x14(%ebp)
  801545:	e8 b1 f1 ff ff       	call   8006fb <cputchar>
  80154a:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  80154d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801550:	8b 45 0c             	mov    0xc(%ebp),%eax
  801553:	01 d0                	add    %edx,%eax
  801555:	c6 00 00             	movb   $0x0,(%eax)
				break;
  801558:	eb 06                	jmp    801560 <atomic_readline+0x101>
			}
		}
  80155a:	e9 3b ff ff ff       	jmp    80149a <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  80155f:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  801560:	e8 f5 14 00 00       	call   802a5a <sys_unlock_cons>
}
  801565:	90                   	nop
  801566:	c9                   	leave  
  801567:	c3                   	ret    

00801568 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801568:	55                   	push   %ebp
  801569:	89 e5                	mov    %esp,%ebp
  80156b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80156e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801575:	eb 06                	jmp    80157d <strlen+0x15>
		n++;
  801577:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80157a:	ff 45 08             	incl   0x8(%ebp)
  80157d:	8b 45 08             	mov    0x8(%ebp),%eax
  801580:	8a 00                	mov    (%eax),%al
  801582:	84 c0                	test   %al,%al
  801584:	75 f1                	jne    801577 <strlen+0xf>
		n++;
	return n;
  801586:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801589:	c9                   	leave  
  80158a:	c3                   	ret    

0080158b <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80158b:	55                   	push   %ebp
  80158c:	89 e5                	mov    %esp,%ebp
  80158e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801591:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801598:	eb 09                	jmp    8015a3 <strnlen+0x18>
		n++;
  80159a:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80159d:	ff 45 08             	incl   0x8(%ebp)
  8015a0:	ff 4d 0c             	decl   0xc(%ebp)
  8015a3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8015a7:	74 09                	je     8015b2 <strnlen+0x27>
  8015a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ac:	8a 00                	mov    (%eax),%al
  8015ae:	84 c0                	test   %al,%al
  8015b0:	75 e8                	jne    80159a <strnlen+0xf>
		n++;
	return n;
  8015b2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8015b5:	c9                   	leave  
  8015b6:	c3                   	ret    

008015b7 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8015b7:	55                   	push   %ebp
  8015b8:	89 e5                	mov    %esp,%ebp
  8015ba:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8015bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8015c3:	90                   	nop
  8015c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c7:	8d 50 01             	lea    0x1(%eax),%edx
  8015ca:	89 55 08             	mov    %edx,0x8(%ebp)
  8015cd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015d0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8015d3:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8015d6:	8a 12                	mov    (%edx),%dl
  8015d8:	88 10                	mov    %dl,(%eax)
  8015da:	8a 00                	mov    (%eax),%al
  8015dc:	84 c0                	test   %al,%al
  8015de:	75 e4                	jne    8015c4 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8015e0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8015e3:	c9                   	leave  
  8015e4:	c3                   	ret    

008015e5 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8015e5:	55                   	push   %ebp
  8015e6:	89 e5                	mov    %esp,%ebp
  8015e8:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8015eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ee:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8015f1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8015f8:	eb 1f                	jmp    801619 <strncpy+0x34>
		*dst++ = *src;
  8015fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8015fd:	8d 50 01             	lea    0x1(%eax),%edx
  801600:	89 55 08             	mov    %edx,0x8(%ebp)
  801603:	8b 55 0c             	mov    0xc(%ebp),%edx
  801606:	8a 12                	mov    (%edx),%dl
  801608:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80160a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80160d:	8a 00                	mov    (%eax),%al
  80160f:	84 c0                	test   %al,%al
  801611:	74 03                	je     801616 <strncpy+0x31>
			src++;
  801613:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801616:	ff 45 fc             	incl   -0x4(%ebp)
  801619:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80161c:	3b 45 10             	cmp    0x10(%ebp),%eax
  80161f:	72 d9                	jb     8015fa <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801621:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801624:	c9                   	leave  
  801625:	c3                   	ret    

00801626 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801626:	55                   	push   %ebp
  801627:	89 e5                	mov    %esp,%ebp
  801629:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80162c:	8b 45 08             	mov    0x8(%ebp),%eax
  80162f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801632:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801636:	74 30                	je     801668 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801638:	eb 16                	jmp    801650 <strlcpy+0x2a>
			*dst++ = *src++;
  80163a:	8b 45 08             	mov    0x8(%ebp),%eax
  80163d:	8d 50 01             	lea    0x1(%eax),%edx
  801640:	89 55 08             	mov    %edx,0x8(%ebp)
  801643:	8b 55 0c             	mov    0xc(%ebp),%edx
  801646:	8d 4a 01             	lea    0x1(%edx),%ecx
  801649:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80164c:	8a 12                	mov    (%edx),%dl
  80164e:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801650:	ff 4d 10             	decl   0x10(%ebp)
  801653:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801657:	74 09                	je     801662 <strlcpy+0x3c>
  801659:	8b 45 0c             	mov    0xc(%ebp),%eax
  80165c:	8a 00                	mov    (%eax),%al
  80165e:	84 c0                	test   %al,%al
  801660:	75 d8                	jne    80163a <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801662:	8b 45 08             	mov    0x8(%ebp),%eax
  801665:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801668:	8b 55 08             	mov    0x8(%ebp),%edx
  80166b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80166e:	29 c2                	sub    %eax,%edx
  801670:	89 d0                	mov    %edx,%eax
}
  801672:	c9                   	leave  
  801673:	c3                   	ret    

00801674 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801674:	55                   	push   %ebp
  801675:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801677:	eb 06                	jmp    80167f <strcmp+0xb>
		p++, q++;
  801679:	ff 45 08             	incl   0x8(%ebp)
  80167c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80167f:	8b 45 08             	mov    0x8(%ebp),%eax
  801682:	8a 00                	mov    (%eax),%al
  801684:	84 c0                	test   %al,%al
  801686:	74 0e                	je     801696 <strcmp+0x22>
  801688:	8b 45 08             	mov    0x8(%ebp),%eax
  80168b:	8a 10                	mov    (%eax),%dl
  80168d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801690:	8a 00                	mov    (%eax),%al
  801692:	38 c2                	cmp    %al,%dl
  801694:	74 e3                	je     801679 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801696:	8b 45 08             	mov    0x8(%ebp),%eax
  801699:	8a 00                	mov    (%eax),%al
  80169b:	0f b6 d0             	movzbl %al,%edx
  80169e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016a1:	8a 00                	mov    (%eax),%al
  8016a3:	0f b6 c0             	movzbl %al,%eax
  8016a6:	29 c2                	sub    %eax,%edx
  8016a8:	89 d0                	mov    %edx,%eax
}
  8016aa:	5d                   	pop    %ebp
  8016ab:	c3                   	ret    

008016ac <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8016ac:	55                   	push   %ebp
  8016ad:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8016af:	eb 09                	jmp    8016ba <strncmp+0xe>
		n--, p++, q++;
  8016b1:	ff 4d 10             	decl   0x10(%ebp)
  8016b4:	ff 45 08             	incl   0x8(%ebp)
  8016b7:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8016ba:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016be:	74 17                	je     8016d7 <strncmp+0x2b>
  8016c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c3:	8a 00                	mov    (%eax),%al
  8016c5:	84 c0                	test   %al,%al
  8016c7:	74 0e                	je     8016d7 <strncmp+0x2b>
  8016c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016cc:	8a 10                	mov    (%eax),%dl
  8016ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d1:	8a 00                	mov    (%eax),%al
  8016d3:	38 c2                	cmp    %al,%dl
  8016d5:	74 da                	je     8016b1 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8016d7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016db:	75 07                	jne    8016e4 <strncmp+0x38>
		return 0;
  8016dd:	b8 00 00 00 00       	mov    $0x0,%eax
  8016e2:	eb 14                	jmp    8016f8 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8016e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e7:	8a 00                	mov    (%eax),%al
  8016e9:	0f b6 d0             	movzbl %al,%edx
  8016ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ef:	8a 00                	mov    (%eax),%al
  8016f1:	0f b6 c0             	movzbl %al,%eax
  8016f4:	29 c2                	sub    %eax,%edx
  8016f6:	89 d0                	mov    %edx,%eax
}
  8016f8:	5d                   	pop    %ebp
  8016f9:	c3                   	ret    

008016fa <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8016fa:	55                   	push   %ebp
  8016fb:	89 e5                	mov    %esp,%ebp
  8016fd:	83 ec 04             	sub    $0x4,%esp
  801700:	8b 45 0c             	mov    0xc(%ebp),%eax
  801703:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801706:	eb 12                	jmp    80171a <strchr+0x20>
		if (*s == c)
  801708:	8b 45 08             	mov    0x8(%ebp),%eax
  80170b:	8a 00                	mov    (%eax),%al
  80170d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801710:	75 05                	jne    801717 <strchr+0x1d>
			return (char *) s;
  801712:	8b 45 08             	mov    0x8(%ebp),%eax
  801715:	eb 11                	jmp    801728 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801717:	ff 45 08             	incl   0x8(%ebp)
  80171a:	8b 45 08             	mov    0x8(%ebp),%eax
  80171d:	8a 00                	mov    (%eax),%al
  80171f:	84 c0                	test   %al,%al
  801721:	75 e5                	jne    801708 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801723:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801728:	c9                   	leave  
  801729:	c3                   	ret    

0080172a <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80172a:	55                   	push   %ebp
  80172b:	89 e5                	mov    %esp,%ebp
  80172d:	83 ec 04             	sub    $0x4,%esp
  801730:	8b 45 0c             	mov    0xc(%ebp),%eax
  801733:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801736:	eb 0d                	jmp    801745 <strfind+0x1b>
		if (*s == c)
  801738:	8b 45 08             	mov    0x8(%ebp),%eax
  80173b:	8a 00                	mov    (%eax),%al
  80173d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801740:	74 0e                	je     801750 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801742:	ff 45 08             	incl   0x8(%ebp)
  801745:	8b 45 08             	mov    0x8(%ebp),%eax
  801748:	8a 00                	mov    (%eax),%al
  80174a:	84 c0                	test   %al,%al
  80174c:	75 ea                	jne    801738 <strfind+0xe>
  80174e:	eb 01                	jmp    801751 <strfind+0x27>
		if (*s == c)
			break;
  801750:	90                   	nop
	return (char *) s;
  801751:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801754:	c9                   	leave  
  801755:	c3                   	ret    

00801756 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801756:	55                   	push   %ebp
  801757:	89 e5                	mov    %esp,%ebp
  801759:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80175c:	8b 45 08             	mov    0x8(%ebp),%eax
  80175f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801762:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801766:	76 63                	jbe    8017cb <memset+0x75>
		uint64 data_block = c;
  801768:	8b 45 0c             	mov    0xc(%ebp),%eax
  80176b:	99                   	cltd   
  80176c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80176f:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801772:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801775:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801778:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80177c:	c1 e0 08             	shl    $0x8,%eax
  80177f:	09 45 f0             	or     %eax,-0x10(%ebp)
  801782:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801785:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801788:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80178b:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80178f:	c1 e0 10             	shl    $0x10,%eax
  801792:	09 45 f0             	or     %eax,-0x10(%ebp)
  801795:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801798:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80179b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80179e:	89 c2                	mov    %eax,%edx
  8017a0:	b8 00 00 00 00       	mov    $0x0,%eax
  8017a5:	09 45 f0             	or     %eax,-0x10(%ebp)
  8017a8:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8017ab:	eb 18                	jmp    8017c5 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8017ad:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8017b0:	8d 41 08             	lea    0x8(%ecx),%eax
  8017b3:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8017b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017b9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017bc:	89 01                	mov    %eax,(%ecx)
  8017be:	89 51 04             	mov    %edx,0x4(%ecx)
  8017c1:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8017c5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8017c9:	77 e2                	ja     8017ad <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8017cb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017cf:	74 23                	je     8017f4 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8017d1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017d4:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8017d7:	eb 0e                	jmp    8017e7 <memset+0x91>
			*p8++ = (uint8)c;
  8017d9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017dc:	8d 50 01             	lea    0x1(%eax),%edx
  8017df:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8017e2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017e5:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8017e7:	8b 45 10             	mov    0x10(%ebp),%eax
  8017ea:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017ed:	89 55 10             	mov    %edx,0x10(%ebp)
  8017f0:	85 c0                	test   %eax,%eax
  8017f2:	75 e5                	jne    8017d9 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8017f4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017f7:	c9                   	leave  
  8017f8:	c3                   	ret    

008017f9 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8017f9:	55                   	push   %ebp
  8017fa:	89 e5                	mov    %esp,%ebp
  8017fc:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8017ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801802:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801805:	8b 45 08             	mov    0x8(%ebp),%eax
  801808:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80180b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80180f:	76 24                	jbe    801835 <memcpy+0x3c>
		while(n >= 8){
  801811:	eb 1c                	jmp    80182f <memcpy+0x36>
			*d64 = *s64;
  801813:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801816:	8b 50 04             	mov    0x4(%eax),%edx
  801819:	8b 00                	mov    (%eax),%eax
  80181b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80181e:	89 01                	mov    %eax,(%ecx)
  801820:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801823:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801827:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80182b:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80182f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801833:	77 de                	ja     801813 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801835:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801839:	74 31                	je     80186c <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80183b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80183e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801841:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801844:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801847:	eb 16                	jmp    80185f <memcpy+0x66>
			*d8++ = *s8++;
  801849:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80184c:	8d 50 01             	lea    0x1(%eax),%edx
  80184f:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801852:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801855:	8d 4a 01             	lea    0x1(%edx),%ecx
  801858:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80185b:	8a 12                	mov    (%edx),%dl
  80185d:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80185f:	8b 45 10             	mov    0x10(%ebp),%eax
  801862:	8d 50 ff             	lea    -0x1(%eax),%edx
  801865:	89 55 10             	mov    %edx,0x10(%ebp)
  801868:	85 c0                	test   %eax,%eax
  80186a:	75 dd                	jne    801849 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80186c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80186f:	c9                   	leave  
  801870:	c3                   	ret    

00801871 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801871:	55                   	push   %ebp
  801872:	89 e5                	mov    %esp,%ebp
  801874:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801877:	8b 45 0c             	mov    0xc(%ebp),%eax
  80187a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80187d:	8b 45 08             	mov    0x8(%ebp),%eax
  801880:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801883:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801886:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801889:	73 50                	jae    8018db <memmove+0x6a>
  80188b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80188e:	8b 45 10             	mov    0x10(%ebp),%eax
  801891:	01 d0                	add    %edx,%eax
  801893:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801896:	76 43                	jbe    8018db <memmove+0x6a>
		s += n;
  801898:	8b 45 10             	mov    0x10(%ebp),%eax
  80189b:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80189e:	8b 45 10             	mov    0x10(%ebp),%eax
  8018a1:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8018a4:	eb 10                	jmp    8018b6 <memmove+0x45>
			*--d = *--s;
  8018a6:	ff 4d f8             	decl   -0x8(%ebp)
  8018a9:	ff 4d fc             	decl   -0x4(%ebp)
  8018ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018af:	8a 10                	mov    (%eax),%dl
  8018b1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018b4:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8018b6:	8b 45 10             	mov    0x10(%ebp),%eax
  8018b9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8018bc:	89 55 10             	mov    %edx,0x10(%ebp)
  8018bf:	85 c0                	test   %eax,%eax
  8018c1:	75 e3                	jne    8018a6 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8018c3:	eb 23                	jmp    8018e8 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8018c5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018c8:	8d 50 01             	lea    0x1(%eax),%edx
  8018cb:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018ce:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8018d1:	8d 4a 01             	lea    0x1(%edx),%ecx
  8018d4:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8018d7:	8a 12                	mov    (%edx),%dl
  8018d9:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8018db:	8b 45 10             	mov    0x10(%ebp),%eax
  8018de:	8d 50 ff             	lea    -0x1(%eax),%edx
  8018e1:	89 55 10             	mov    %edx,0x10(%ebp)
  8018e4:	85 c0                	test   %eax,%eax
  8018e6:	75 dd                	jne    8018c5 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8018e8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8018eb:	c9                   	leave  
  8018ec:	c3                   	ret    

008018ed <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8018ed:	55                   	push   %ebp
  8018ee:	89 e5                	mov    %esp,%ebp
  8018f0:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8018f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8018f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018fc:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8018ff:	eb 2a                	jmp    80192b <memcmp+0x3e>
		if (*s1 != *s2)
  801901:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801904:	8a 10                	mov    (%eax),%dl
  801906:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801909:	8a 00                	mov    (%eax),%al
  80190b:	38 c2                	cmp    %al,%dl
  80190d:	74 16                	je     801925 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80190f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801912:	8a 00                	mov    (%eax),%al
  801914:	0f b6 d0             	movzbl %al,%edx
  801917:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80191a:	8a 00                	mov    (%eax),%al
  80191c:	0f b6 c0             	movzbl %al,%eax
  80191f:	29 c2                	sub    %eax,%edx
  801921:	89 d0                	mov    %edx,%eax
  801923:	eb 18                	jmp    80193d <memcmp+0x50>
		s1++, s2++;
  801925:	ff 45 fc             	incl   -0x4(%ebp)
  801928:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80192b:	8b 45 10             	mov    0x10(%ebp),%eax
  80192e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801931:	89 55 10             	mov    %edx,0x10(%ebp)
  801934:	85 c0                	test   %eax,%eax
  801936:	75 c9                	jne    801901 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801938:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80193d:	c9                   	leave  
  80193e:	c3                   	ret    

0080193f <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80193f:	55                   	push   %ebp
  801940:	89 e5                	mov    %esp,%ebp
  801942:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801945:	8b 55 08             	mov    0x8(%ebp),%edx
  801948:	8b 45 10             	mov    0x10(%ebp),%eax
  80194b:	01 d0                	add    %edx,%eax
  80194d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801950:	eb 15                	jmp    801967 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801952:	8b 45 08             	mov    0x8(%ebp),%eax
  801955:	8a 00                	mov    (%eax),%al
  801957:	0f b6 d0             	movzbl %al,%edx
  80195a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80195d:	0f b6 c0             	movzbl %al,%eax
  801960:	39 c2                	cmp    %eax,%edx
  801962:	74 0d                	je     801971 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801964:	ff 45 08             	incl   0x8(%ebp)
  801967:	8b 45 08             	mov    0x8(%ebp),%eax
  80196a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80196d:	72 e3                	jb     801952 <memfind+0x13>
  80196f:	eb 01                	jmp    801972 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801971:	90                   	nop
	return (void *) s;
  801972:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801975:	c9                   	leave  
  801976:	c3                   	ret    

00801977 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801977:	55                   	push   %ebp
  801978:	89 e5                	mov    %esp,%ebp
  80197a:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80197d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801984:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80198b:	eb 03                	jmp    801990 <strtol+0x19>
		s++;
  80198d:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801990:	8b 45 08             	mov    0x8(%ebp),%eax
  801993:	8a 00                	mov    (%eax),%al
  801995:	3c 20                	cmp    $0x20,%al
  801997:	74 f4                	je     80198d <strtol+0x16>
  801999:	8b 45 08             	mov    0x8(%ebp),%eax
  80199c:	8a 00                	mov    (%eax),%al
  80199e:	3c 09                	cmp    $0x9,%al
  8019a0:	74 eb                	je     80198d <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8019a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a5:	8a 00                	mov    (%eax),%al
  8019a7:	3c 2b                	cmp    $0x2b,%al
  8019a9:	75 05                	jne    8019b0 <strtol+0x39>
		s++;
  8019ab:	ff 45 08             	incl   0x8(%ebp)
  8019ae:	eb 13                	jmp    8019c3 <strtol+0x4c>
	else if (*s == '-')
  8019b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b3:	8a 00                	mov    (%eax),%al
  8019b5:	3c 2d                	cmp    $0x2d,%al
  8019b7:	75 0a                	jne    8019c3 <strtol+0x4c>
		s++, neg = 1;
  8019b9:	ff 45 08             	incl   0x8(%ebp)
  8019bc:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8019c3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8019c7:	74 06                	je     8019cf <strtol+0x58>
  8019c9:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8019cd:	75 20                	jne    8019ef <strtol+0x78>
  8019cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d2:	8a 00                	mov    (%eax),%al
  8019d4:	3c 30                	cmp    $0x30,%al
  8019d6:	75 17                	jne    8019ef <strtol+0x78>
  8019d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019db:	40                   	inc    %eax
  8019dc:	8a 00                	mov    (%eax),%al
  8019de:	3c 78                	cmp    $0x78,%al
  8019e0:	75 0d                	jne    8019ef <strtol+0x78>
		s += 2, base = 16;
  8019e2:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8019e6:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8019ed:	eb 28                	jmp    801a17 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8019ef:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8019f3:	75 15                	jne    801a0a <strtol+0x93>
  8019f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f8:	8a 00                	mov    (%eax),%al
  8019fa:	3c 30                	cmp    $0x30,%al
  8019fc:	75 0c                	jne    801a0a <strtol+0x93>
		s++, base = 8;
  8019fe:	ff 45 08             	incl   0x8(%ebp)
  801a01:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801a08:	eb 0d                	jmp    801a17 <strtol+0xa0>
	else if (base == 0)
  801a0a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a0e:	75 07                	jne    801a17 <strtol+0xa0>
		base = 10;
  801a10:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801a17:	8b 45 08             	mov    0x8(%ebp),%eax
  801a1a:	8a 00                	mov    (%eax),%al
  801a1c:	3c 2f                	cmp    $0x2f,%al
  801a1e:	7e 19                	jle    801a39 <strtol+0xc2>
  801a20:	8b 45 08             	mov    0x8(%ebp),%eax
  801a23:	8a 00                	mov    (%eax),%al
  801a25:	3c 39                	cmp    $0x39,%al
  801a27:	7f 10                	jg     801a39 <strtol+0xc2>
			dig = *s - '0';
  801a29:	8b 45 08             	mov    0x8(%ebp),%eax
  801a2c:	8a 00                	mov    (%eax),%al
  801a2e:	0f be c0             	movsbl %al,%eax
  801a31:	83 e8 30             	sub    $0x30,%eax
  801a34:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a37:	eb 42                	jmp    801a7b <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801a39:	8b 45 08             	mov    0x8(%ebp),%eax
  801a3c:	8a 00                	mov    (%eax),%al
  801a3e:	3c 60                	cmp    $0x60,%al
  801a40:	7e 19                	jle    801a5b <strtol+0xe4>
  801a42:	8b 45 08             	mov    0x8(%ebp),%eax
  801a45:	8a 00                	mov    (%eax),%al
  801a47:	3c 7a                	cmp    $0x7a,%al
  801a49:	7f 10                	jg     801a5b <strtol+0xe4>
			dig = *s - 'a' + 10;
  801a4b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4e:	8a 00                	mov    (%eax),%al
  801a50:	0f be c0             	movsbl %al,%eax
  801a53:	83 e8 57             	sub    $0x57,%eax
  801a56:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a59:	eb 20                	jmp    801a7b <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801a5b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5e:	8a 00                	mov    (%eax),%al
  801a60:	3c 40                	cmp    $0x40,%al
  801a62:	7e 39                	jle    801a9d <strtol+0x126>
  801a64:	8b 45 08             	mov    0x8(%ebp),%eax
  801a67:	8a 00                	mov    (%eax),%al
  801a69:	3c 5a                	cmp    $0x5a,%al
  801a6b:	7f 30                	jg     801a9d <strtol+0x126>
			dig = *s - 'A' + 10;
  801a6d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a70:	8a 00                	mov    (%eax),%al
  801a72:	0f be c0             	movsbl %al,%eax
  801a75:	83 e8 37             	sub    $0x37,%eax
  801a78:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801a7b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a7e:	3b 45 10             	cmp    0x10(%ebp),%eax
  801a81:	7d 19                	jge    801a9c <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801a83:	ff 45 08             	incl   0x8(%ebp)
  801a86:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a89:	0f af 45 10          	imul   0x10(%ebp),%eax
  801a8d:	89 c2                	mov    %eax,%edx
  801a8f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a92:	01 d0                	add    %edx,%eax
  801a94:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801a97:	e9 7b ff ff ff       	jmp    801a17 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801a9c:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801a9d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801aa1:	74 08                	je     801aab <strtol+0x134>
		*endptr = (char *) s;
  801aa3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801aa6:	8b 55 08             	mov    0x8(%ebp),%edx
  801aa9:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801aab:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801aaf:	74 07                	je     801ab8 <strtol+0x141>
  801ab1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801ab4:	f7 d8                	neg    %eax
  801ab6:	eb 03                	jmp    801abb <strtol+0x144>
  801ab8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801abb:	c9                   	leave  
  801abc:	c3                   	ret    

00801abd <ltostr>:

void
ltostr(long value, char *str)
{
  801abd:	55                   	push   %ebp
  801abe:	89 e5                	mov    %esp,%ebp
  801ac0:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801ac3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801aca:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801ad1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801ad5:	79 13                	jns    801aea <ltostr+0x2d>
	{
		neg = 1;
  801ad7:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801ade:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ae1:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801ae4:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801ae7:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801aea:	8b 45 08             	mov    0x8(%ebp),%eax
  801aed:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801af2:	99                   	cltd   
  801af3:	f7 f9                	idiv   %ecx
  801af5:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801af8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801afb:	8d 50 01             	lea    0x1(%eax),%edx
  801afe:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801b01:	89 c2                	mov    %eax,%edx
  801b03:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b06:	01 d0                	add    %edx,%eax
  801b08:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801b0b:	83 c2 30             	add    $0x30,%edx
  801b0e:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801b10:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801b13:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801b18:	f7 e9                	imul   %ecx
  801b1a:	c1 fa 02             	sar    $0x2,%edx
  801b1d:	89 c8                	mov    %ecx,%eax
  801b1f:	c1 f8 1f             	sar    $0x1f,%eax
  801b22:	29 c2                	sub    %eax,%edx
  801b24:	89 d0                	mov    %edx,%eax
  801b26:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801b29:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801b2d:	75 bb                	jne    801aea <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801b2f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801b36:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b39:	48                   	dec    %eax
  801b3a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801b3d:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801b41:	74 3d                	je     801b80 <ltostr+0xc3>
		start = 1 ;
  801b43:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801b4a:	eb 34                	jmp    801b80 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801b4c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b4f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b52:	01 d0                	add    %edx,%eax
  801b54:	8a 00                	mov    (%eax),%al
  801b56:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801b59:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b5f:	01 c2                	add    %eax,%edx
  801b61:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801b64:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b67:	01 c8                	add    %ecx,%eax
  801b69:	8a 00                	mov    (%eax),%al
  801b6b:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801b6d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801b70:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b73:	01 c2                	add    %eax,%edx
  801b75:	8a 45 eb             	mov    -0x15(%ebp),%al
  801b78:	88 02                	mov    %al,(%edx)
		start++ ;
  801b7a:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801b7d:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801b80:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b83:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801b86:	7c c4                	jl     801b4c <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801b88:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801b8b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b8e:	01 d0                	add    %edx,%eax
  801b90:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801b93:	90                   	nop
  801b94:	c9                   	leave  
  801b95:	c3                   	ret    

00801b96 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801b96:	55                   	push   %ebp
  801b97:	89 e5                	mov    %esp,%ebp
  801b99:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801b9c:	ff 75 08             	pushl  0x8(%ebp)
  801b9f:	e8 c4 f9 ff ff       	call   801568 <strlen>
  801ba4:	83 c4 04             	add    $0x4,%esp
  801ba7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801baa:	ff 75 0c             	pushl  0xc(%ebp)
  801bad:	e8 b6 f9 ff ff       	call   801568 <strlen>
  801bb2:	83 c4 04             	add    $0x4,%esp
  801bb5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801bb8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801bbf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801bc6:	eb 17                	jmp    801bdf <strcconcat+0x49>
		final[s] = str1[s] ;
  801bc8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bcb:	8b 45 10             	mov    0x10(%ebp),%eax
  801bce:	01 c2                	add    %eax,%edx
  801bd0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801bd3:	8b 45 08             	mov    0x8(%ebp),%eax
  801bd6:	01 c8                	add    %ecx,%eax
  801bd8:	8a 00                	mov    (%eax),%al
  801bda:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801bdc:	ff 45 fc             	incl   -0x4(%ebp)
  801bdf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801be2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801be5:	7c e1                	jl     801bc8 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801be7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801bee:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801bf5:	eb 1f                	jmp    801c16 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801bf7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801bfa:	8d 50 01             	lea    0x1(%eax),%edx
  801bfd:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801c00:	89 c2                	mov    %eax,%edx
  801c02:	8b 45 10             	mov    0x10(%ebp),%eax
  801c05:	01 c2                	add    %eax,%edx
  801c07:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801c0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c0d:	01 c8                	add    %ecx,%eax
  801c0f:	8a 00                	mov    (%eax),%al
  801c11:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801c13:	ff 45 f8             	incl   -0x8(%ebp)
  801c16:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801c19:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801c1c:	7c d9                	jl     801bf7 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801c1e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c21:	8b 45 10             	mov    0x10(%ebp),%eax
  801c24:	01 d0                	add    %edx,%eax
  801c26:	c6 00 00             	movb   $0x0,(%eax)
}
  801c29:	90                   	nop
  801c2a:	c9                   	leave  
  801c2b:	c3                   	ret    

00801c2c <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801c2c:	55                   	push   %ebp
  801c2d:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801c2f:	8b 45 14             	mov    0x14(%ebp),%eax
  801c32:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801c38:	8b 45 14             	mov    0x14(%ebp),%eax
  801c3b:	8b 00                	mov    (%eax),%eax
  801c3d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c44:	8b 45 10             	mov    0x10(%ebp),%eax
  801c47:	01 d0                	add    %edx,%eax
  801c49:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801c4f:	eb 0c                	jmp    801c5d <strsplit+0x31>
			*string++ = 0;
  801c51:	8b 45 08             	mov    0x8(%ebp),%eax
  801c54:	8d 50 01             	lea    0x1(%eax),%edx
  801c57:	89 55 08             	mov    %edx,0x8(%ebp)
  801c5a:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801c5d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c60:	8a 00                	mov    (%eax),%al
  801c62:	84 c0                	test   %al,%al
  801c64:	74 18                	je     801c7e <strsplit+0x52>
  801c66:	8b 45 08             	mov    0x8(%ebp),%eax
  801c69:	8a 00                	mov    (%eax),%al
  801c6b:	0f be c0             	movsbl %al,%eax
  801c6e:	50                   	push   %eax
  801c6f:	ff 75 0c             	pushl  0xc(%ebp)
  801c72:	e8 83 fa ff ff       	call   8016fa <strchr>
  801c77:	83 c4 08             	add    $0x8,%esp
  801c7a:	85 c0                	test   %eax,%eax
  801c7c:	75 d3                	jne    801c51 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801c7e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c81:	8a 00                	mov    (%eax),%al
  801c83:	84 c0                	test   %al,%al
  801c85:	74 5a                	je     801ce1 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801c87:	8b 45 14             	mov    0x14(%ebp),%eax
  801c8a:	8b 00                	mov    (%eax),%eax
  801c8c:	83 f8 0f             	cmp    $0xf,%eax
  801c8f:	75 07                	jne    801c98 <strsplit+0x6c>
		{
			return 0;
  801c91:	b8 00 00 00 00       	mov    $0x0,%eax
  801c96:	eb 66                	jmp    801cfe <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801c98:	8b 45 14             	mov    0x14(%ebp),%eax
  801c9b:	8b 00                	mov    (%eax),%eax
  801c9d:	8d 48 01             	lea    0x1(%eax),%ecx
  801ca0:	8b 55 14             	mov    0x14(%ebp),%edx
  801ca3:	89 0a                	mov    %ecx,(%edx)
  801ca5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801cac:	8b 45 10             	mov    0x10(%ebp),%eax
  801caf:	01 c2                	add    %eax,%edx
  801cb1:	8b 45 08             	mov    0x8(%ebp),%eax
  801cb4:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801cb6:	eb 03                	jmp    801cbb <strsplit+0x8f>
			string++;
  801cb8:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801cbb:	8b 45 08             	mov    0x8(%ebp),%eax
  801cbe:	8a 00                	mov    (%eax),%al
  801cc0:	84 c0                	test   %al,%al
  801cc2:	74 8b                	je     801c4f <strsplit+0x23>
  801cc4:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc7:	8a 00                	mov    (%eax),%al
  801cc9:	0f be c0             	movsbl %al,%eax
  801ccc:	50                   	push   %eax
  801ccd:	ff 75 0c             	pushl  0xc(%ebp)
  801cd0:	e8 25 fa ff ff       	call   8016fa <strchr>
  801cd5:	83 c4 08             	add    $0x8,%esp
  801cd8:	85 c0                	test   %eax,%eax
  801cda:	74 dc                	je     801cb8 <strsplit+0x8c>
			string++;
	}
  801cdc:	e9 6e ff ff ff       	jmp    801c4f <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801ce1:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801ce2:	8b 45 14             	mov    0x14(%ebp),%eax
  801ce5:	8b 00                	mov    (%eax),%eax
  801ce7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801cee:	8b 45 10             	mov    0x10(%ebp),%eax
  801cf1:	01 d0                	add    %edx,%eax
  801cf3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801cf9:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801cfe:	c9                   	leave  
  801cff:	c3                   	ret    

00801d00 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801d00:	55                   	push   %ebp
  801d01:	89 e5                	mov    %esp,%ebp
  801d03:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801d06:	8b 45 08             	mov    0x8(%ebp),%eax
  801d09:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801d0c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801d13:	eb 4a                	jmp    801d5f <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801d15:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d18:	8b 45 08             	mov    0x8(%ebp),%eax
  801d1b:	01 c2                	add    %eax,%edx
  801d1d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801d20:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d23:	01 c8                	add    %ecx,%eax
  801d25:	8a 00                	mov    (%eax),%al
  801d27:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801d29:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d2c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d2f:	01 d0                	add    %edx,%eax
  801d31:	8a 00                	mov    (%eax),%al
  801d33:	3c 40                	cmp    $0x40,%al
  801d35:	7e 25                	jle    801d5c <str2lower+0x5c>
  801d37:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d3d:	01 d0                	add    %edx,%eax
  801d3f:	8a 00                	mov    (%eax),%al
  801d41:	3c 5a                	cmp    $0x5a,%al
  801d43:	7f 17                	jg     801d5c <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801d45:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d48:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4b:	01 d0                	add    %edx,%eax
  801d4d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801d50:	8b 55 08             	mov    0x8(%ebp),%edx
  801d53:	01 ca                	add    %ecx,%edx
  801d55:	8a 12                	mov    (%edx),%dl
  801d57:	83 c2 20             	add    $0x20,%edx
  801d5a:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801d5c:	ff 45 fc             	incl   -0x4(%ebp)
  801d5f:	ff 75 0c             	pushl  0xc(%ebp)
  801d62:	e8 01 f8 ff ff       	call   801568 <strlen>
  801d67:	83 c4 04             	add    $0x4,%esp
  801d6a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801d6d:	7f a6                	jg     801d15 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801d6f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801d72:	c9                   	leave  
  801d73:	c3                   	ret    

00801d74 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801d74:	55                   	push   %ebp
  801d75:	89 e5                	mov    %esp,%ebp
  801d77:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801d7a:	a1 08 50 80 00       	mov    0x805008,%eax
  801d7f:	85 c0                	test   %eax,%eax
  801d81:	74 2d                	je     801db0 <uheap_init+0x3c>
	{
		buddy_init();
  801d83:	e8 bc 11 00 00       	call   802f44 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801d88:	e8 66 10 00 00       	call   802df3 <sys_get_uheap_strategy>
  801d8d:	a3 48 50 90 00       	mov    %eax,0x905048
		uheapPageAllocStart = USER_HEAP_START;
  801d92:	c7 05 20 51 90 00 00 	movl   $0x80000000,0x905120
  801d99:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801d9c:	c7 05 4c 50 90 00 00 	movl   $0x80000000,0x90504c
  801da3:	00 00 80 
		__firstTimeFlag = 0;
  801da6:	c7 05 08 50 80 00 00 	movl   $0x0,0x805008
  801dad:	00 00 00 
	}
}
  801db0:	90                   	nop
  801db1:	c9                   	leave  
  801db2:	c3                   	ret    

00801db3 <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  801db3:	55                   	push   %ebp
  801db4:	89 e5                	mov    %esp,%ebp
  801db6:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  801db9:	83 ec 0c             	sub    $0xc,%esp
  801dbc:	68 00 10 00 00       	push   $0x1000
  801dc1:	e8 67 00 00 00       	call   801e2d <malloc>
  801dc6:	83 c4 10             	add    $0x10,%esp
  801dc9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  801dcc:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801dd0:	75 07                	jne    801dd9 <create_buddy_space+0x26>
  801dd2:	b8 00 00 00 00       	mov    $0x0,%eax
  801dd7:	eb 1f                	jmp    801df8 <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801dd9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ddc:	05 00 00 00 80       	add    $0x80000000,%eax
  801de1:	c1 e8 0c             	shr    $0xc,%eax
  801de4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  801de7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dea:	c7 04 85 40 50 88 00 	movl   $0x3,0x885040(,%eax,4)
  801df1:	03 00 00 00 
	return va;
  801df5:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801df8:	c9                   	leave  
  801df9:	c3                   	ret    

00801dfa <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  801dfa:	55                   	push   %ebp
  801dfb:	89 e5                	mov    %esp,%ebp
  801dfd:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801e00:	8b 45 08             	mov    0x8(%ebp),%eax
  801e03:	05 00 00 00 80       	add    $0x80000000,%eax
  801e08:	c1 e8 0c             	shr    $0xc,%eax
  801e0b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  801e0e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e11:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801e18:	01 00 00 00 
	free(va);
  801e1c:	83 ec 0c             	sub    $0xc,%esp
  801e1f:	ff 75 08             	pushl  0x8(%ebp)
  801e22:	e8 c2 01 00 00       	call   801fe9 <free>
  801e27:	83 c4 10             	add    $0x10,%esp

}
  801e2a:	90                   	nop
  801e2b:	c9                   	leave  
  801e2c:	c3                   	ret    

00801e2d <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  801e2d:	55                   	push   %ebp
  801e2e:	89 e5                	mov    %esp,%ebp
  801e30:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801e33:	e8 3c ff ff ff       	call   801d74 <uheap_init>
	if (size == 0) return NULL ;
  801e38:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801e3c:	75 0a                	jne    801e48 <malloc+0x1b>
  801e3e:	b8 00 00 00 00       	mov    $0x0,%eax
  801e43:	e9 9f 01 00 00       	jmp    801fe7 <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801e48:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801e4f:	77 13                	ja     801e64 <malloc+0x37>
  801e51:	83 ec 0c             	sub    $0xc,%esp
  801e54:	ff 75 08             	pushl  0x8(%ebp)
  801e57:	e8 a3 11 00 00       	call   802fff <alloc_block>
  801e5c:	83 c4 10             	add    $0x10,%esp
  801e5f:	e9 83 01 00 00       	jmp    801fe7 <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  801e64:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  801e6b:	8b 55 08             	mov    0x8(%ebp),%edx
  801e6e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e71:	01 d0                	add    %edx,%eax
  801e73:	48                   	dec    %eax
  801e74:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801e77:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e7a:	ba 00 00 00 00       	mov    $0x0,%edx
  801e7f:	f7 75 e4             	divl   -0x1c(%ebp)
  801e82:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e85:	29 d0                	sub    %edx,%eax
  801e87:	c1 e8 0c             	shr    $0xc,%eax
  801e8a:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  801e8d:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801e92:	05 00 00 00 80       	add    $0x80000000,%eax
  801e97:	c1 e8 0c             	shr    $0xc,%eax
  801e9a:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  801e9d:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  801ea4:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  801eab:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  801eb2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  801eb9:	eb 64                	jmp    801f1f <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  801ebb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ebe:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801ec5:	83 f8 02             	cmp    $0x2,%eax
  801ec8:	75 48                	jne    801f12 <malloc+0xe5>
			if (areaSize[i] ==needed) {
  801eca:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ecd:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801ed4:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801ed7:	75 08                	jne    801ee1 <malloc+0xb4>
				start=i;
  801ed9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801edc:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  801edf:	eb 46                	jmp    801f27 <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  801ee1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ee4:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801eeb:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801eee:	76 22                	jbe    801f12 <malloc+0xe5>
  801ef0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ef3:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801efa:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801efd:	76 13                	jbe    801f12 <malloc+0xe5>
				worstIndex = i;
  801eff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f02:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  801f05:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f08:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f0f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  801f12:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f15:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f1c:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  801f1f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f22:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  801f25:	72 94                	jb     801ebb <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  801f27:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801f2b:	75 36                	jne    801f63 <malloc+0x136>
  801f2d:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801f31:	74 30                	je     801f63 <malloc+0x136>
		start = worstIndex;
  801f33:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f36:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  801f39:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801f3c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f3f:	01 c2                	add    %eax,%edx
  801f41:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f44:	2b 45 dc             	sub    -0x24(%ebp),%eax
  801f47:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  801f4e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801f51:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f54:	01 d0                	add    %edx,%eax
  801f56:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801f5d:	02 00 00 00 
  801f61:	eb 43                	jmp    801fa6 <malloc+0x179>

	else if (start ==NO_AREA){
  801f63:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801f67:	75 3d                	jne    801fa6 <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  801f69:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801f6e:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801f73:	29 c2                	sub    %eax,%edx
  801f75:	89 d0                	mov    %edx,%eax
  801f77:	c1 e8 0c             	shr    $0xc,%eax
  801f7a:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  801f7d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f80:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801f83:	76 07                	jbe    801f8c <malloc+0x15f>
  801f85:	b8 00 00 00 00       	mov    $0x0,%eax
  801f8a:	eb 5b                	jmp    801fe7 <malloc+0x1ba>

		start=usedPages;
  801f8c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f8f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  801f92:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f95:	c1 e0 0c             	shl    $0xc,%eax
  801f98:	89 c2                	mov    %eax,%edx
  801f9a:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801f9f:	01 d0                	add    %edx,%eax
  801fa1:	a3 4c 50 90 00       	mov    %eax,0x90504c

	areaSize[start]= needed;
  801fa6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fa9:	8b 55 dc             	mov    -0x24(%ebp),%edx
  801fac:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[start]= AREA_USED;
  801fb3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fb6:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801fbd:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  801fc1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fc4:	05 00 00 08 00       	add    $0x80000,%eax
  801fc9:	c1 e0 0c             	shl    $0xc,%eax
  801fcc:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  801fcf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801fd2:	c1 e0 0c             	shl    $0xc,%eax
  801fd5:	83 ec 08             	sub    $0x8,%esp
  801fd8:	50                   	push   %eax
  801fd9:	ff 75 d0             	pushl  -0x30(%ebp)
  801fdc:	e8 47 0f 00 00       	call   802f28 <sys_allocate_user_mem>
  801fe1:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  801fe4:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  801fe7:	c9                   	leave  
  801fe8:	c3                   	ret    

00801fe9 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  801fe9:	55                   	push   %ebp
  801fea:	89 e5                	mov    %esp,%ebp
  801fec:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801fef:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801ff3:	0f 84 ea 01 00 00    	je     8021e3 <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  801ff9:	8b 45 08             	mov    0x8(%ebp),%eax
  801ffc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  801fff:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802002:	85 c0                	test   %eax,%eax
  802004:	79 0a                	jns    802010 <free+0x27>
  802006:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80200b:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  80200e:	72 17                	jb     802027 <free+0x3e>
  802010:	83 ec 04             	sub    $0x4,%esp
  802013:	68 3b 43 80 00       	push   $0x80433b
  802018:	68 86 00 00 00       	push   $0x86
  80201d:	68 52 43 80 00       	push   $0x804352
  802022:	e8 92 e9 ff ff       	call   8009b9 <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  802027:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80202a:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80202d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802030:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802035:	05 00 00 00 80       	add    $0x80000000,%eax
  80203a:	c1 e8 0c             	shr    $0xc,%eax
  80203d:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  802040:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802043:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80204a:	83 f8 03             	cmp    $0x3,%eax
  80204d:	75 13                	jne    802062 <free+0x79>
		free_block(virtual_address);
  80204f:	83 ec 0c             	sub    $0xc,%esp
  802052:	ff 75 08             	pushl  0x8(%ebp)
  802055:	e8 0b 13 00 00       	call   803365 <free_block>
  80205a:	83 c4 10             	add    $0x10,%esp
		return;}
  80205d:	e9 82 01 00 00       	jmp    8021e4 <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  802062:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802065:	25 ff 0f 00 00       	and    $0xfff,%eax
  80206a:	85 c0                	test   %eax,%eax
  80206c:	75 0f                	jne    80207d <free+0x94>
  80206e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802071:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802078:	83 f8 01             	cmp    $0x1,%eax
  80207b:	74 17                	je     802094 <free+0xab>
  80207d:	83 ec 04             	sub    $0x4,%esp
  802080:	68 3b 43 80 00       	push   $0x80433b
  802085:	68 8e 00 00 00       	push   $0x8e
  80208a:	68 52 43 80 00       	push   $0x804352
  80208f:	e8 25 e9 ff ff       	call   8009b9 <_panic>

	uint32 n =areaSize[index];
  802094:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802097:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80209e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  8020a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020a4:	c1 e0 0c             	shl    $0xc,%eax
  8020a7:	83 ec 08             	sub    $0x8,%esp
  8020aa:	50                   	push   %eax
  8020ab:	ff 75 e4             	pushl  -0x1c(%ebp)
  8020ae:	e8 59 0e 00 00       	call   802f0c <sys_free_user_mem>
  8020b3:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  8020b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020b9:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8020c0:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  8020c4:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8020c9:	05 00 00 00 80       	add    $0x80000000,%eax
  8020ce:	c1 e8 0c             	shr    $0xc,%eax
  8020d1:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  8020d4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8020d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020da:	01 d0                	add    %edx,%eax
  8020dc:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  8020df:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020e2:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8020e5:	73 45                	jae    80212c <free+0x143>
  8020e7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020ea:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8020f1:	83 f8 02             	cmp    $0x2,%eax
  8020f4:	75 36                	jne    80212c <free+0x143>
		n +=areaSize[next];
  8020f6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020f9:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802100:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  802103:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802106:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  80210d:	00 00 00 00 
		areaState[next] =AREA_NONE;
  802111:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802114:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80211b:	00 00 00 00 
		areaSize[index] =n;}
  80211f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802122:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802125:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)

	uint32 prev =NO_AREA;
  80212c:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  802133:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  80213a:	eb 13                	jmp    80214f <free+0x166>
		prev =i;
  80213c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80213f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  802142:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802145:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80214c:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  80214f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802152:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802155:	72 e5                	jb     80213c <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  802157:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  80215b:	74 4b                	je     8021a8 <free+0x1bf>
  80215d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802160:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802167:	83 f8 02             	cmp    $0x2,%eax
  80216a:	75 3c                	jne    8021a8 <free+0x1bf>
		n +=areaSize[prev];
  80216c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80216f:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802176:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  802179:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80217c:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802183:	00 00 00 00 
		areaState[index] =AREA_NONE;
  802187:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80218a:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802191:	00 00 00 00 
		areaSize[prev] =n;
  802195:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802198:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80219b:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		index = prev;}
  8021a2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021a5:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  8021a8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8021ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021ae:	01 d0                	add    %edx,%eax
  8021b0:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8021b3:	75 2f                	jne    8021e4 <free+0x1fb>
		areaSize[index] =0;
  8021b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021b8:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8021bf:	00 00 00 00 
		areaState[index] =AREA_NONE;
  8021c3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021c6:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8021cd:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  8021d1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021d4:	05 00 00 08 00       	add    $0x80000,%eax
  8021d9:	c1 e0 0c             	shl    $0xc,%eax
  8021dc:	a3 4c 50 90 00       	mov    %eax,0x90504c
  8021e1:	eb 01                	jmp    8021e4 <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  8021e3:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  8021e4:	c9                   	leave  
  8021e5:	c3                   	ret    

008021e6 <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  8021e6:	55                   	push   %ebp
  8021e7:	89 e5                	mov    %esp,%ebp
  8021e9:	83 ec 58             	sub    $0x58,%esp
  8021ec:	8b 45 10             	mov    0x10(%ebp),%eax
  8021ef:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8021f2:	e8 7d fb ff ff       	call   801d74 <uheap_init>
	if (size == 0) return NULL ;
  8021f7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8021fb:	75 0a                	jne    802207 <smalloc+0x21>
  8021fd:	b8 00 00 00 00       	mov    $0x0,%eax
  802202:	e9 e4 02 00 00       	jmp    8024eb <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  802207:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80220b:	75 0a                	jne    802217 <smalloc+0x31>
  80220d:	b8 00 00 00 00       	mov    $0x0,%eax
  802212:	e9 d4 02 00 00       	jmp    8024eb <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  802217:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  80221e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802221:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802224:	01 d0                	add    %edx,%eax
  802226:	48                   	dec    %eax
  802227:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  80222a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80222d:	ba 00 00 00 00       	mov    $0x0,%edx
  802232:	f7 75 d8             	divl   -0x28(%ebp)
  802235:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802238:	29 d0                	sub    %edx,%eax
  80223a:	c1 e8 0c             	shr    $0xc,%eax
  80223d:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802240:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802245:	05 00 00 00 80       	add    $0x80000000,%eax
  80224a:	c1 e8 0c             	shr    $0xc,%eax
  80224d:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  802250:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  802257:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  80225e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  802265:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  80226c:	eb 64                	jmp    8022d2 <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  80226e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802271:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802278:	83 f8 02             	cmp    $0x2,%eax
  80227b:	75 48                	jne    8022c5 <smalloc+0xdf>
		if (areaSize[i] == need){
  80227d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802280:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802287:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  80228a:	75 08                	jne    802294 <smalloc+0xae>
		 bgin = i;
  80228c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80228f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  802292:	eb 46                	jmp    8022da <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  802294:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802297:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80229e:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8022a1:	76 22                	jbe    8022c5 <smalloc+0xdf>
  8022a3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022a6:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8022ad:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8022b0:	76 13                	jbe    8022c5 <smalloc+0xdf>
				gindex=i;
  8022b2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022b5:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  8022b8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022bb:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8022c2:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  8022c5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022c8:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8022cf:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  8022d2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022d5:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8022d8:	72 94                	jb     80226e <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  8022da:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8022de:	75 36                	jne    802316 <smalloc+0x130>
  8022e0:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8022e4:	74 30                	je     802316 <smalloc+0x130>
		bgin = gindex;
  8022e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022e9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  8022ec:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8022ef:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8022f2:	01 c2                	add    %eax,%edx
  8022f4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022f7:	2b 45 d0             	sub    -0x30(%ebp),%eax
  8022fa:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  802301:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802304:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802307:	01 d0                	add    %edx,%eax
  802309:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802310:	02 00 00 00 
  802314:	eb 46                	jmp    80235c <smalloc+0x176>
	else if (bgin==NO_AREA) {
  802316:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80231a:	75 40                	jne    80235c <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  80231c:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802321:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802326:	29 c2                	sub    %eax,%edx
  802328:	89 d0                	mov    %edx,%eax
  80232a:	c1 e8 0c             	shr    $0xc,%eax
  80232d:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  802330:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802333:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802336:	76 0a                	jbe    802342 <smalloc+0x15c>
  802338:	b8 00 00 00 00       	mov    $0x0,%eax
  80233d:	e9 a9 01 00 00       	jmp    8024eb <smalloc+0x305>
	bgin = uPag;
  802342:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802345:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  802348:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80234b:	c1 e0 0c             	shl    $0xc,%eax
  80234e:	89 c2                	mov    %eax,%edx
  802350:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802355:	01 d0                	add    %edx,%eax
  802357:	a3 4c 50 90 00       	mov    %eax,0x90504c
}
	areaSize[bgin]=need;
  80235c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80235f:	8b 55 d0             	mov    -0x30(%ebp),%edx
  802362:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin]=AREA_USED;
  802369:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80236c:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  802373:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  802377:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80237a:	05 00 00 08 00       	add    $0x80000,%eax
  80237f:	c1 e0 0c             	shl    $0xc,%eax
  802382:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  802385:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802388:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  80238c:	52                   	push   %edx
  80238d:	50                   	push   %eax
  80238e:	ff 75 0c             	pushl  0xc(%ebp)
  802391:	ff 75 08             	pushl  0x8(%ebp)
  802394:	e8 2f 08 00 00       	call   802bc8 <sys_create_shared_object>
  802399:	83 c4 10             	add    $0x10,%esp
  80239c:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  80239f:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8023a3:	0f 89 3f 01 00 00    	jns    8024e8 <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  8023a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023ac:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8023b3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  8023b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023b9:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8023c0:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8023c4:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8023c9:	05 00 00 00 80       	add    $0x80000000,%eax
  8023ce:	c1 e8 0c             	shr    $0xc,%eax
  8023d1:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  8023d4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8023d7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023da:	01 d0                	add    %edx,%eax
  8023dc:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  8023df:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8023e2:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8023e5:	73 45                	jae    80242c <smalloc+0x246>
  8023e7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8023ea:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8023f1:	83 f8 02             	cmp    $0x2,%eax
  8023f4:	75 36                	jne    80242c <smalloc+0x246>
				n +=areaSize[next];
  8023f6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8023f9:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802400:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  802403:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802406:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  80240d:	00 00 00 00 
				areaState[next] = AREA_NONE;
  802411:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802414:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80241b:	00 00 00 00 
                areaSize[bgin] = n; }
  80241f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802422:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802425:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			    uint32 pre = NO_AREA;
  80242c:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  802433:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  80243a:	eb 13                	jmp    80244f <smalloc+0x269>
				pre = scann;
  80243c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80243f:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  802442:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802445:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80244c:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  80244f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802452:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802455:	72 e5                	jb     80243c <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  802457:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  80245b:	74 4b                	je     8024a8 <smalloc+0x2c2>
  80245d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802460:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802467:	83 f8 02             	cmp    $0x2,%eax
  80246a:	75 3c                	jne    8024a8 <smalloc+0x2c2>
				n+=areaSize[pre];
  80246c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80246f:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802476:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  802479:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80247c:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802483:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  802487:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80248a:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802491:	00 00 00 00 
				areaSize[pre] = n;
  802495:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802498:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80249b:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
				bgin = pre;
  8024a2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  8024a8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8024ab:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024ae:	01 d0                	add    %edx,%eax
  8024b0:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8024b3:	75 2c                	jne    8024e1 <smalloc+0x2fb>
				areaSize[bgin]= 0;
  8024b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024b8:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8024bf:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  8024c3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024c6:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8024cd:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  8024d1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024d4:	05 00 00 08 00       	add    $0x80000,%eax
  8024d9:	c1 e0 0c             	shl    $0xc,%eax
  8024dc:	a3 4c 50 90 00       	mov    %eax,0x90504c
			return NULL; }
  8024e1:	b8 00 00 00 00       	mov    $0x0,%eax
  8024e6:	eb 03                	jmp    8024eb <smalloc+0x305>
	return (void*)address;
  8024e8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  8024eb:	c9                   	leave  
  8024ec:	c3                   	ret    

008024ed <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  8024ed:	55                   	push   %ebp
  8024ee:	89 e5                	mov    %esp,%ebp
  8024f0:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8024f3:	e8 7c f8 ff ff       	call   801d74 <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  8024f8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8024fc:	75 0a                	jne    802508 <sget+0x1b>
  8024fe:	b8 00 00 00 00       	mov    $0x0,%eax
  802503:	e9 08 03 00 00       	jmp    802810 <sget+0x323>
	int size = 0;
  802508:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  80250f:	8b 45 08             	mov    0x8(%ebp),%eax
  802512:	83 ec 04             	sub    $0x4,%esp
  802515:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  802518:	52                   	push   %edx
  802519:	ff 75 0c             	pushl  0xc(%ebp)
  80251c:	50                   	push   %eax
  80251d:	e8 d0 06 00 00       	call   802bf2 <sys_get_share_info>
  802522:	83 c4 10             	add    $0x10,%esp
  802525:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  802528:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80252c:	78 07                	js     802535 <sget+0x48>
  80252e:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  802531:	85 c0                	test   %eax,%eax
  802533:	7f 0a                	jg     80253f <sget+0x52>
  802535:	b8 00 00 00 00       	mov    $0x0,%eax
  80253a:	e9 d1 02 00 00       	jmp    802810 <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  80253f:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  802546:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  802549:	89 c2                	mov    %eax,%edx
  80254b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80254e:	01 d0                	add    %edx,%eax
  802550:	48                   	dec    %eax
  802551:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802554:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802557:	ba 00 00 00 00       	mov    $0x0,%edx
  80255c:	f7 75 d4             	divl   -0x2c(%ebp)
  80255f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802562:	29 d0                	sub    %edx,%eax
  802564:	c1 e8 0c             	shr    $0xc,%eax
  802567:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  80256a:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80256f:	05 00 00 00 80       	add    $0x80000000,%eax
  802574:	c1 e8 0c             	shr    $0xc,%eax
  802577:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  80257a:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  802581:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  802588:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  80258f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  802596:	eb 64                	jmp    8025fc <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  802598:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80259b:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8025a2:	83 f8 02             	cmp    $0x2,%eax
  8025a5:	75 48                	jne    8025ef <sget+0x102>
		if (areaSize[i]==need) {
  8025a7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025aa:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8025b1:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8025b4:	75 08                	jne    8025be <sget+0xd1>
			bgin =i;
  8025b6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025b9:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  8025bc:	eb 46                	jmp    802604 <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  8025be:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025c1:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8025c8:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8025cb:	76 22                	jbe    8025ef <sget+0x102>
  8025cd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025d0:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8025d7:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8025da:	76 13                	jbe    8025ef <sget+0x102>
			gindex = i;
  8025dc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025df:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  8025e2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025e5:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8025ec:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  8025ef:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025f2:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8025f9:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  8025fc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025ff:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802602:	72 94                	jb     802598 <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  802604:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802608:	75 36                	jne    802640 <sget+0x153>
  80260a:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  80260e:	74 30                	je     802640 <sget+0x153>
	 bgin = gindex;
  802610:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802613:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  802616:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802619:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80261c:	01 c2                	add    %eax,%edx
  80261e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802621:	2b 45 cc             	sub    -0x34(%ebp),%eax
  802624:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  80262b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80262e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802631:	01 d0                	add    %edx,%eax
  802633:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  80263a:	02 00 00 00 
  80263e:	eb 46                	jmp    802686 <sget+0x199>
  802640:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802644:	75 40                	jne    802686 <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  802646:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80264b:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802650:	29 c2                	sub    %eax,%edx
  802652:	89 d0                	mov    %edx,%eax
  802654:	c1 e8 0c             	shr    $0xc,%eax
  802657:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  80265a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80265d:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  802660:	76 0a                	jbe    80266c <sget+0x17f>
  802662:	b8 00 00 00 00       	mov    $0x0,%eax
  802667:	e9 a4 01 00 00       	jmp    802810 <sget+0x323>
		bgin = usPag;
  80266c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80266f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  802672:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802675:	c1 e0 0c             	shl    $0xc,%eax
  802678:	89 c2                	mov    %eax,%edx
  80267a:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80267f:	01 d0                	add    %edx,%eax
  802681:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
	areaSize[bgin] = need;
  802686:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802689:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80268c:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin] = AREA_USED;
  802693:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802696:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  80269d:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  8026a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026a4:	05 00 00 08 00       	add    $0x80000,%eax
  8026a9:	c1 e0 0c             	shl    $0xc,%eax
  8026ac:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  8026af:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026b2:	83 ec 08             	sub    $0x8,%esp
  8026b5:	50                   	push   %eax
  8026b6:	ff 75 d8             	pushl  -0x28(%ebp)
  8026b9:	e8 52 05 00 00       	call   802c10 <sys_get_shared_object>
  8026be:	83 c4 10             	add    $0x10,%esp
  8026c1:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  8026c4:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8026c8:	0f 89 3f 01 00 00    	jns    80280d <sget+0x320>
		uint32 n = areaSize[bgin];
  8026ce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026d1:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8026d8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  8026db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026de:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8026e5:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8026e9:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8026ee:	05 00 00 00 80       	add    $0x80000000,%eax
  8026f3:	c1 e8 0c             	shr    $0xc,%eax
  8026f6:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  8026f9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026fc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026ff:	01 d0                	add    %edx,%eax
  802701:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  802704:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802707:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80270a:	73 45                	jae    802751 <sget+0x264>
  80270c:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80270f:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802716:	83 f8 02             	cmp    $0x2,%eax
  802719:	75 36                	jne    802751 <sget+0x264>
		n += areaSize[next];
  80271b:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80271e:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802725:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  802728:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80272b:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802732:	00 00 00 00 
			areaState[next] = AREA_NONE;
  802736:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802739:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802740:	00 00 00 00 
			areaSize[bgin] = n;}
  802744:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802747:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80274a:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		uint32 pre = NO_AREA;
  802751:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  802758:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  80275f:	eb 13                	jmp    802774 <sget+0x287>
			 pre=scann;
  802761:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802764:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  802767:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80276a:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802771:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  802774:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802777:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80277a:	72 e5                	jb     802761 <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  80277c:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  802780:	74 4b                	je     8027cd <sget+0x2e0>
  802782:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802785:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80278c:	83 f8 02             	cmp    $0x2,%eax
  80278f:	75 3c                	jne    8027cd <sget+0x2e0>
			n += areaSize[pre];
  802791:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802794:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80279b:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  80279e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027a1:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8027a8:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  8027ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027af:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8027b6:	00 00 00 00 
			areaSize[pre]=n;
  8027ba:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8027bd:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8027c0:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			bgin = pre;}
  8027c7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8027ca:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  8027cd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027d0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027d3:	01 d0                	add    %edx,%eax
  8027d5:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8027d8:	75 2c                	jne    802806 <sget+0x319>
			areaSize[bgin] = 0;
  8027da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027dd:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8027e4:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  8027e8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027eb:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8027f2:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  8027f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027f9:	05 00 00 08 00       	add    $0x80000,%eax
  8027fe:	c1 e0 0c             	shl    $0xc,%eax
  802801:	a3 4c 50 90 00       	mov    %eax,0x90504c
		return NULL;
  802806:	b8 00 00 00 00       	mov    $0x0,%eax
  80280b:	eb 03                	jmp    802810 <sget+0x323>
	}
	    return (void*)address;
  80280d:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  802810:	c9                   	leave  
  802811:	c3                   	ret    

00802812 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802812:	55                   	push   %ebp
  802813:	89 e5                	mov    %esp,%ebp
  802815:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  802818:	8b 45 08             	mov    0x8(%ebp),%eax
  80281b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  80281e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802821:	85 c0                	test   %eax,%eax
  802823:	79 16                	jns    80283b <sfree+0x29>
  802825:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80282a:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  80282d:	73 0c                	jae    80283b <sfree+0x29>
  80282f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802832:	25 ff 0f 00 00       	and    $0xfff,%eax
  802837:	85 c0                	test   %eax,%eax
  802839:	74 17                	je     802852 <sfree+0x40>
  80283b:	83 ec 04             	sub    $0x4,%esp
  80283e:	68 5e 43 80 00       	push   $0x80435e
  802843:	68 4e 01 00 00       	push   $0x14e
  802848:	68 52 43 80 00       	push   $0x804352
  80284d:	e8 67 e1 ff ff       	call   8009b9 <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  802852:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802855:	05 00 00 00 80       	add    $0x80000000,%eax
  80285a:	c1 e8 0c             	shr    $0xc,%eax
  80285d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  802860:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802863:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80286a:	83 f8 01             	cmp    $0x1,%eax
  80286d:	74 17                	je     802886 <sfree+0x74>
  80286f:	83 ec 04             	sub    $0x4,%esp
  802872:	68 5e 43 80 00       	push   $0x80435e
  802877:	68 50 01 00 00       	push   $0x150
  80287c:	68 52 43 80 00       	push   $0x804352
  802881:	e8 33 e1 ff ff       	call   8009b9 <_panic>
	sys_delete_shared_object(0, virtual_address);
  802886:	83 ec 08             	sub    $0x8,%esp
  802889:	ff 75 08             	pushl  0x8(%ebp)
  80288c:	6a 00                	push   $0x0
  80288e:	e8 9a 03 00 00       	call   802c2d <sys_delete_shared_object>
  802893:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  802896:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802899:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8028a0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  8028a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028a6:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8028ad:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8028b1:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8028b6:	05 00 00 00 80       	add    $0x80000000,%eax
  8028bb:	c1 e8 0c             	shr    $0xc,%eax
  8028be:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  8028c1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028c7:	01 d0                	add    %edx,%eax
  8028c9:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  8028cc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8028cf:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8028d2:	73 45                	jae    802919 <sfree+0x107>
  8028d4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8028d7:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8028de:	83 f8 02             	cmp    $0x2,%eax
  8028e1:	75 36                	jne    802919 <sfree+0x107>
			n += areaSize[next];
  8028e3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8028e6:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8028ed:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  8028f0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8028f3:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8028fa:	00 00 00 00 
			areaState[next] = AREA_NONE;
  8028fe:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802901:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802908:	00 00 00 00 
			areaSize[start] = n;
  80290c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80290f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802912:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  802919:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  802920:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  802927:	eb 13                	jmp    80293c <sfree+0x12a>
		prev = k;
  802929:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80292c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  80292f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802932:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802939:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  80293c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80293f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802942:	72 e5                	jb     802929 <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  802944:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  802948:	74 4b                	je     802995 <sfree+0x183>
  80294a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80294d:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802954:	83 f8 02             	cmp    $0x2,%eax
  802957:	75 3c                	jne    802995 <sfree+0x183>
		n += areaSize[prev];
  802959:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80295c:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802963:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  802966:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802969:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802970:	00 00 00 00 
		areaState[start] = AREA_NONE;
  802974:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802977:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80297e:	00 00 00 00 
		areaSize[prev] = n;
  802982:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802985:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802988:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		start = prev;
  80298f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802992:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  802995:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802998:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80299b:	01 d0                	add    %edx,%eax
  80299d:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8029a0:	75 2c                	jne    8029ce <sfree+0x1bc>
		areaSize[start] = 0;
  8029a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029a5:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8029ac:	00 00 00 00 
		areaState[start] = AREA_NONE;
  8029b0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029b3:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8029ba:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  8029be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029c1:	05 00 00 08 00       	add    $0x80000,%eax
  8029c6:	c1 e0 0c             	shl    $0xc,%eax
  8029c9:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
}
  8029ce:	90                   	nop
  8029cf:	c9                   	leave  
  8029d0:	c3                   	ret    

008029d1 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8029d1:	55                   	push   %ebp
  8029d2:	89 e5                	mov    %esp,%ebp
  8029d4:	57                   	push   %edi
  8029d5:	56                   	push   %esi
  8029d6:	53                   	push   %ebx
  8029d7:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8029da:	8b 45 08             	mov    0x8(%ebp),%eax
  8029dd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029e0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8029e3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8029e6:	8b 7d 18             	mov    0x18(%ebp),%edi
  8029e9:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8029ec:	cd 30                	int    $0x30
  8029ee:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8029f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8029f4:	83 c4 10             	add    $0x10,%esp
  8029f7:	5b                   	pop    %ebx
  8029f8:	5e                   	pop    %esi
  8029f9:	5f                   	pop    %edi
  8029fa:	5d                   	pop    %ebp
  8029fb:	c3                   	ret    

008029fc <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8029fc:	55                   	push   %ebp
  8029fd:	89 e5                	mov    %esp,%ebp
  8029ff:	83 ec 04             	sub    $0x4,%esp
  802a02:	8b 45 10             	mov    0x10(%ebp),%eax
  802a05:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802a08:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802a0b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802a0f:	8b 45 08             	mov    0x8(%ebp),%eax
  802a12:	6a 00                	push   $0x0
  802a14:	51                   	push   %ecx
  802a15:	52                   	push   %edx
  802a16:	ff 75 0c             	pushl  0xc(%ebp)
  802a19:	50                   	push   %eax
  802a1a:	6a 00                	push   $0x0
  802a1c:	e8 b0 ff ff ff       	call   8029d1 <syscall>
  802a21:	83 c4 18             	add    $0x18,%esp
}
  802a24:	90                   	nop
  802a25:	c9                   	leave  
  802a26:	c3                   	ret    

00802a27 <sys_cgetc>:

int
sys_cgetc(void)
{
  802a27:	55                   	push   %ebp
  802a28:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802a2a:	6a 00                	push   $0x0
  802a2c:	6a 00                	push   $0x0
  802a2e:	6a 00                	push   $0x0
  802a30:	6a 00                	push   $0x0
  802a32:	6a 00                	push   $0x0
  802a34:	6a 02                	push   $0x2
  802a36:	e8 96 ff ff ff       	call   8029d1 <syscall>
  802a3b:	83 c4 18             	add    $0x18,%esp
}
  802a3e:	c9                   	leave  
  802a3f:	c3                   	ret    

00802a40 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802a40:	55                   	push   %ebp
  802a41:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802a43:	6a 00                	push   $0x0
  802a45:	6a 00                	push   $0x0
  802a47:	6a 00                	push   $0x0
  802a49:	6a 00                	push   $0x0
  802a4b:	6a 00                	push   $0x0
  802a4d:	6a 03                	push   $0x3
  802a4f:	e8 7d ff ff ff       	call   8029d1 <syscall>
  802a54:	83 c4 18             	add    $0x18,%esp
}
  802a57:	90                   	nop
  802a58:	c9                   	leave  
  802a59:	c3                   	ret    

00802a5a <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802a5a:	55                   	push   %ebp
  802a5b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802a5d:	6a 00                	push   $0x0
  802a5f:	6a 00                	push   $0x0
  802a61:	6a 00                	push   $0x0
  802a63:	6a 00                	push   $0x0
  802a65:	6a 00                	push   $0x0
  802a67:	6a 04                	push   $0x4
  802a69:	e8 63 ff ff ff       	call   8029d1 <syscall>
  802a6e:	83 c4 18             	add    $0x18,%esp
}
  802a71:	90                   	nop
  802a72:	c9                   	leave  
  802a73:	c3                   	ret    

00802a74 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802a74:	55                   	push   %ebp
  802a75:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802a77:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a7a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a7d:	6a 00                	push   $0x0
  802a7f:	6a 00                	push   $0x0
  802a81:	6a 00                	push   $0x0
  802a83:	52                   	push   %edx
  802a84:	50                   	push   %eax
  802a85:	6a 08                	push   $0x8
  802a87:	e8 45 ff ff ff       	call   8029d1 <syscall>
  802a8c:	83 c4 18             	add    $0x18,%esp
}
  802a8f:	c9                   	leave  
  802a90:	c3                   	ret    

00802a91 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802a91:	55                   	push   %ebp
  802a92:	89 e5                	mov    %esp,%ebp
  802a94:	56                   	push   %esi
  802a95:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802a96:	8b 75 18             	mov    0x18(%ebp),%esi
  802a99:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802a9c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802a9f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802aa2:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa5:	56                   	push   %esi
  802aa6:	53                   	push   %ebx
  802aa7:	51                   	push   %ecx
  802aa8:	52                   	push   %edx
  802aa9:	50                   	push   %eax
  802aaa:	6a 09                	push   $0x9
  802aac:	e8 20 ff ff ff       	call   8029d1 <syscall>
  802ab1:	83 c4 18             	add    $0x18,%esp
}
  802ab4:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802ab7:	5b                   	pop    %ebx
  802ab8:	5e                   	pop    %esi
  802ab9:	5d                   	pop    %ebp
  802aba:	c3                   	ret    

00802abb <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802abb:	55                   	push   %ebp
  802abc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802abe:	6a 00                	push   $0x0
  802ac0:	6a 00                	push   $0x0
  802ac2:	6a 00                	push   $0x0
  802ac4:	6a 00                	push   $0x0
  802ac6:	ff 75 08             	pushl  0x8(%ebp)
  802ac9:	6a 0a                	push   $0xa
  802acb:	e8 01 ff ff ff       	call   8029d1 <syscall>
  802ad0:	83 c4 18             	add    $0x18,%esp
}
  802ad3:	c9                   	leave  
  802ad4:	c3                   	ret    

00802ad5 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802ad5:	55                   	push   %ebp
  802ad6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802ad8:	6a 00                	push   $0x0
  802ada:	6a 00                	push   $0x0
  802adc:	6a 00                	push   $0x0
  802ade:	ff 75 0c             	pushl  0xc(%ebp)
  802ae1:	ff 75 08             	pushl  0x8(%ebp)
  802ae4:	6a 0b                	push   $0xb
  802ae6:	e8 e6 fe ff ff       	call   8029d1 <syscall>
  802aeb:	83 c4 18             	add    $0x18,%esp
}
  802aee:	c9                   	leave  
  802aef:	c3                   	ret    

00802af0 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802af0:	55                   	push   %ebp
  802af1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802af3:	6a 00                	push   $0x0
  802af5:	6a 00                	push   $0x0
  802af7:	6a 00                	push   $0x0
  802af9:	6a 00                	push   $0x0
  802afb:	6a 00                	push   $0x0
  802afd:	6a 0c                	push   $0xc
  802aff:	e8 cd fe ff ff       	call   8029d1 <syscall>
  802b04:	83 c4 18             	add    $0x18,%esp
}
  802b07:	c9                   	leave  
  802b08:	c3                   	ret    

00802b09 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802b09:	55                   	push   %ebp
  802b0a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802b0c:	6a 00                	push   $0x0
  802b0e:	6a 00                	push   $0x0
  802b10:	6a 00                	push   $0x0
  802b12:	6a 00                	push   $0x0
  802b14:	6a 00                	push   $0x0
  802b16:	6a 0d                	push   $0xd
  802b18:	e8 b4 fe ff ff       	call   8029d1 <syscall>
  802b1d:	83 c4 18             	add    $0x18,%esp
}
  802b20:	c9                   	leave  
  802b21:	c3                   	ret    

00802b22 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802b22:	55                   	push   %ebp
  802b23:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802b25:	6a 00                	push   $0x0
  802b27:	6a 00                	push   $0x0
  802b29:	6a 00                	push   $0x0
  802b2b:	6a 00                	push   $0x0
  802b2d:	6a 00                	push   $0x0
  802b2f:	6a 0e                	push   $0xe
  802b31:	e8 9b fe ff ff       	call   8029d1 <syscall>
  802b36:	83 c4 18             	add    $0x18,%esp
}
  802b39:	c9                   	leave  
  802b3a:	c3                   	ret    

00802b3b <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802b3b:	55                   	push   %ebp
  802b3c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802b3e:	6a 00                	push   $0x0
  802b40:	6a 00                	push   $0x0
  802b42:	6a 00                	push   $0x0
  802b44:	6a 00                	push   $0x0
  802b46:	6a 00                	push   $0x0
  802b48:	6a 0f                	push   $0xf
  802b4a:	e8 82 fe ff ff       	call   8029d1 <syscall>
  802b4f:	83 c4 18             	add    $0x18,%esp
}
  802b52:	c9                   	leave  
  802b53:	c3                   	ret    

00802b54 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802b54:	55                   	push   %ebp
  802b55:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802b57:	6a 00                	push   $0x0
  802b59:	6a 00                	push   $0x0
  802b5b:	6a 00                	push   $0x0
  802b5d:	6a 00                	push   $0x0
  802b5f:	ff 75 08             	pushl  0x8(%ebp)
  802b62:	6a 10                	push   $0x10
  802b64:	e8 68 fe ff ff       	call   8029d1 <syscall>
  802b69:	83 c4 18             	add    $0x18,%esp
}
  802b6c:	c9                   	leave  
  802b6d:	c3                   	ret    

00802b6e <sys_scarce_memory>:

void sys_scarce_memory()
{
  802b6e:	55                   	push   %ebp
  802b6f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802b71:	6a 00                	push   $0x0
  802b73:	6a 00                	push   $0x0
  802b75:	6a 00                	push   $0x0
  802b77:	6a 00                	push   $0x0
  802b79:	6a 00                	push   $0x0
  802b7b:	6a 11                	push   $0x11
  802b7d:	e8 4f fe ff ff       	call   8029d1 <syscall>
  802b82:	83 c4 18             	add    $0x18,%esp
}
  802b85:	90                   	nop
  802b86:	c9                   	leave  
  802b87:	c3                   	ret    

00802b88 <sys_cputc>:

void
sys_cputc(const char c)
{
  802b88:	55                   	push   %ebp
  802b89:	89 e5                	mov    %esp,%ebp
  802b8b:	83 ec 04             	sub    $0x4,%esp
  802b8e:	8b 45 08             	mov    0x8(%ebp),%eax
  802b91:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802b94:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802b98:	6a 00                	push   $0x0
  802b9a:	6a 00                	push   $0x0
  802b9c:	6a 00                	push   $0x0
  802b9e:	6a 00                	push   $0x0
  802ba0:	50                   	push   %eax
  802ba1:	6a 01                	push   $0x1
  802ba3:	e8 29 fe ff ff       	call   8029d1 <syscall>
  802ba8:	83 c4 18             	add    $0x18,%esp
}
  802bab:	90                   	nop
  802bac:	c9                   	leave  
  802bad:	c3                   	ret    

00802bae <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802bae:	55                   	push   %ebp
  802baf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802bb1:	6a 00                	push   $0x0
  802bb3:	6a 00                	push   $0x0
  802bb5:	6a 00                	push   $0x0
  802bb7:	6a 00                	push   $0x0
  802bb9:	6a 00                	push   $0x0
  802bbb:	6a 14                	push   $0x14
  802bbd:	e8 0f fe ff ff       	call   8029d1 <syscall>
  802bc2:	83 c4 18             	add    $0x18,%esp
}
  802bc5:	90                   	nop
  802bc6:	c9                   	leave  
  802bc7:	c3                   	ret    

00802bc8 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802bc8:	55                   	push   %ebp
  802bc9:	89 e5                	mov    %esp,%ebp
  802bcb:	83 ec 04             	sub    $0x4,%esp
  802bce:	8b 45 10             	mov    0x10(%ebp),%eax
  802bd1:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802bd4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802bd7:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802bdb:	8b 45 08             	mov    0x8(%ebp),%eax
  802bde:	6a 00                	push   $0x0
  802be0:	51                   	push   %ecx
  802be1:	52                   	push   %edx
  802be2:	ff 75 0c             	pushl  0xc(%ebp)
  802be5:	50                   	push   %eax
  802be6:	6a 15                	push   $0x15
  802be8:	e8 e4 fd ff ff       	call   8029d1 <syscall>
  802bed:	83 c4 18             	add    $0x18,%esp
}
  802bf0:	c9                   	leave  
  802bf1:	c3                   	ret    

00802bf2 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802bf2:	55                   	push   %ebp
  802bf3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802bf5:	8b 55 10             	mov    0x10(%ebp),%edx
  802bf8:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bfb:	6a 00                	push   $0x0
  802bfd:	6a 00                	push   $0x0
  802bff:	52                   	push   %edx
  802c00:	50                   	push   %eax
  802c01:	ff 75 08             	pushl  0x8(%ebp)
  802c04:	6a 16                	push   $0x16
  802c06:	e8 c6 fd ff ff       	call   8029d1 <syscall>
  802c0b:	83 c4 18             	add    $0x18,%esp
}
  802c0e:	c9                   	leave  
  802c0f:	c3                   	ret    

00802c10 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802c10:	55                   	push   %ebp
  802c11:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802c13:	8b 55 0c             	mov    0xc(%ebp),%edx
  802c16:	8b 45 08             	mov    0x8(%ebp),%eax
  802c19:	6a 00                	push   $0x0
  802c1b:	6a 00                	push   $0x0
  802c1d:	6a 00                	push   $0x0
  802c1f:	52                   	push   %edx
  802c20:	50                   	push   %eax
  802c21:	6a 17                	push   $0x17
  802c23:	e8 a9 fd ff ff       	call   8029d1 <syscall>
  802c28:	83 c4 18             	add    $0x18,%esp
}
  802c2b:	c9                   	leave  
  802c2c:	c3                   	ret    

00802c2d <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802c2d:	55                   	push   %ebp
  802c2e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802c30:	8b 55 0c             	mov    0xc(%ebp),%edx
  802c33:	8b 45 08             	mov    0x8(%ebp),%eax
  802c36:	6a 00                	push   $0x0
  802c38:	6a 00                	push   $0x0
  802c3a:	6a 00                	push   $0x0
  802c3c:	52                   	push   %edx
  802c3d:	50                   	push   %eax
  802c3e:	6a 18                	push   $0x18
  802c40:	e8 8c fd ff ff       	call   8029d1 <syscall>
  802c45:	83 c4 18             	add    $0x18,%esp
}
  802c48:	c9                   	leave  
  802c49:	c3                   	ret    

00802c4a <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802c4a:	55                   	push   %ebp
  802c4b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802c4d:	8b 45 08             	mov    0x8(%ebp),%eax
  802c50:	6a 00                	push   $0x0
  802c52:	ff 75 14             	pushl  0x14(%ebp)
  802c55:	ff 75 10             	pushl  0x10(%ebp)
  802c58:	ff 75 0c             	pushl  0xc(%ebp)
  802c5b:	50                   	push   %eax
  802c5c:	6a 19                	push   $0x19
  802c5e:	e8 6e fd ff ff       	call   8029d1 <syscall>
  802c63:	83 c4 18             	add    $0x18,%esp
}
  802c66:	c9                   	leave  
  802c67:	c3                   	ret    

00802c68 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802c68:	55                   	push   %ebp
  802c69:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802c6b:	8b 45 08             	mov    0x8(%ebp),%eax
  802c6e:	6a 00                	push   $0x0
  802c70:	6a 00                	push   $0x0
  802c72:	6a 00                	push   $0x0
  802c74:	6a 00                	push   $0x0
  802c76:	50                   	push   %eax
  802c77:	6a 1a                	push   $0x1a
  802c79:	e8 53 fd ff ff       	call   8029d1 <syscall>
  802c7e:	83 c4 18             	add    $0x18,%esp
}
  802c81:	90                   	nop
  802c82:	c9                   	leave  
  802c83:	c3                   	ret    

00802c84 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802c84:	55                   	push   %ebp
  802c85:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802c87:	8b 45 08             	mov    0x8(%ebp),%eax
  802c8a:	6a 00                	push   $0x0
  802c8c:	6a 00                	push   $0x0
  802c8e:	6a 00                	push   $0x0
  802c90:	6a 00                	push   $0x0
  802c92:	50                   	push   %eax
  802c93:	6a 1b                	push   $0x1b
  802c95:	e8 37 fd ff ff       	call   8029d1 <syscall>
  802c9a:	83 c4 18             	add    $0x18,%esp
}
  802c9d:	c9                   	leave  
  802c9e:	c3                   	ret    

00802c9f <sys_getenvid>:

int32 sys_getenvid(void)
{
  802c9f:	55                   	push   %ebp
  802ca0:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802ca2:	6a 00                	push   $0x0
  802ca4:	6a 00                	push   $0x0
  802ca6:	6a 00                	push   $0x0
  802ca8:	6a 00                	push   $0x0
  802caa:	6a 00                	push   $0x0
  802cac:	6a 05                	push   $0x5
  802cae:	e8 1e fd ff ff       	call   8029d1 <syscall>
  802cb3:	83 c4 18             	add    $0x18,%esp
}
  802cb6:	c9                   	leave  
  802cb7:	c3                   	ret    

00802cb8 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802cb8:	55                   	push   %ebp
  802cb9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802cbb:	6a 00                	push   $0x0
  802cbd:	6a 00                	push   $0x0
  802cbf:	6a 00                	push   $0x0
  802cc1:	6a 00                	push   $0x0
  802cc3:	6a 00                	push   $0x0
  802cc5:	6a 06                	push   $0x6
  802cc7:	e8 05 fd ff ff       	call   8029d1 <syscall>
  802ccc:	83 c4 18             	add    $0x18,%esp
}
  802ccf:	c9                   	leave  
  802cd0:	c3                   	ret    

00802cd1 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802cd1:	55                   	push   %ebp
  802cd2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802cd4:	6a 00                	push   $0x0
  802cd6:	6a 00                	push   $0x0
  802cd8:	6a 00                	push   $0x0
  802cda:	6a 00                	push   $0x0
  802cdc:	6a 00                	push   $0x0
  802cde:	6a 07                	push   $0x7
  802ce0:	e8 ec fc ff ff       	call   8029d1 <syscall>
  802ce5:	83 c4 18             	add    $0x18,%esp
}
  802ce8:	c9                   	leave  
  802ce9:	c3                   	ret    

00802cea <sys_exit_env>:


void sys_exit_env(void)
{
  802cea:	55                   	push   %ebp
  802ceb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802ced:	6a 00                	push   $0x0
  802cef:	6a 00                	push   $0x0
  802cf1:	6a 00                	push   $0x0
  802cf3:	6a 00                	push   $0x0
  802cf5:	6a 00                	push   $0x0
  802cf7:	6a 1c                	push   $0x1c
  802cf9:	e8 d3 fc ff ff       	call   8029d1 <syscall>
  802cfe:	83 c4 18             	add    $0x18,%esp
}
  802d01:	90                   	nop
  802d02:	c9                   	leave  
  802d03:	c3                   	ret    

00802d04 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802d04:	55                   	push   %ebp
  802d05:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802d07:	6a 00                	push   $0x0
  802d09:	6a 00                	push   $0x0
  802d0b:	ff 75 10             	pushl  0x10(%ebp)
  802d0e:	ff 75 0c             	pushl  0xc(%ebp)
  802d11:	ff 75 08             	pushl  0x8(%ebp)
  802d14:	6a 13                	push   $0x13
  802d16:	e8 b6 fc ff ff       	call   8029d1 <syscall>
  802d1b:	83 c4 18             	add    $0x18,%esp
	return ;
  802d1e:	90                   	nop
}
  802d1f:	c9                   	leave  
  802d20:	c3                   	ret    

00802d21 <sys_rcr2>:
uint32 sys_rcr2()
{
  802d21:	55                   	push   %ebp
  802d22:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802d24:	6a 00                	push   $0x0
  802d26:	6a 00                	push   $0x0
  802d28:	6a 00                	push   $0x0
  802d2a:	6a 00                	push   $0x0
  802d2c:	6a 00                	push   $0x0
  802d2e:	6a 1e                	push   $0x1e
  802d30:	e8 9c fc ff ff       	call   8029d1 <syscall>
  802d35:	83 c4 18             	add    $0x18,%esp
}
  802d38:	c9                   	leave  
  802d39:	c3                   	ret    

00802d3a <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802d3a:	55                   	push   %ebp
  802d3b:	89 e5                	mov    %esp,%ebp
  802d3d:	83 ec 04             	sub    $0x4,%esp
  802d40:	8b 45 08             	mov    0x8(%ebp),%eax
  802d43:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802d46:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802d4a:	6a 00                	push   $0x0
  802d4c:	6a 00                	push   $0x0
  802d4e:	6a 00                	push   $0x0
  802d50:	6a 00                	push   $0x0
  802d52:	50                   	push   %eax
  802d53:	6a 1f                	push   $0x1f
  802d55:	e8 77 fc ff ff       	call   8029d1 <syscall>
  802d5a:	83 c4 18             	add    $0x18,%esp
	return ;
  802d5d:	90                   	nop
}
  802d5e:	c9                   	leave  
  802d5f:	c3                   	ret    

00802d60 <rsttst>:
void rsttst()
{
  802d60:	55                   	push   %ebp
  802d61:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802d63:	6a 00                	push   $0x0
  802d65:	6a 00                	push   $0x0
  802d67:	6a 00                	push   $0x0
  802d69:	6a 00                	push   $0x0
  802d6b:	6a 00                	push   $0x0
  802d6d:	6a 21                	push   $0x21
  802d6f:	e8 5d fc ff ff       	call   8029d1 <syscall>
  802d74:	83 c4 18             	add    $0x18,%esp
	return ;
  802d77:	90                   	nop
}
  802d78:	c9                   	leave  
  802d79:	c3                   	ret    

00802d7a <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802d7a:	55                   	push   %ebp
  802d7b:	89 e5                	mov    %esp,%ebp
  802d7d:	83 ec 04             	sub    $0x4,%esp
  802d80:	8b 45 14             	mov    0x14(%ebp),%eax
  802d83:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802d86:	8b 55 18             	mov    0x18(%ebp),%edx
  802d89:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802d8d:	52                   	push   %edx
  802d8e:	50                   	push   %eax
  802d8f:	ff 75 10             	pushl  0x10(%ebp)
  802d92:	ff 75 0c             	pushl  0xc(%ebp)
  802d95:	ff 75 08             	pushl  0x8(%ebp)
  802d98:	6a 20                	push   $0x20
  802d9a:	e8 32 fc ff ff       	call   8029d1 <syscall>
  802d9f:	83 c4 18             	add    $0x18,%esp
	return ;
  802da2:	90                   	nop
}
  802da3:	c9                   	leave  
  802da4:	c3                   	ret    

00802da5 <chktst>:
void chktst(uint32 n)
{
  802da5:	55                   	push   %ebp
  802da6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802da8:	6a 00                	push   $0x0
  802daa:	6a 00                	push   $0x0
  802dac:	6a 00                	push   $0x0
  802dae:	6a 00                	push   $0x0
  802db0:	ff 75 08             	pushl  0x8(%ebp)
  802db3:	6a 22                	push   $0x22
  802db5:	e8 17 fc ff ff       	call   8029d1 <syscall>
  802dba:	83 c4 18             	add    $0x18,%esp
	return ;
  802dbd:	90                   	nop
}
  802dbe:	c9                   	leave  
  802dbf:	c3                   	ret    

00802dc0 <inctst>:

void inctst()
{
  802dc0:	55                   	push   %ebp
  802dc1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802dc3:	6a 00                	push   $0x0
  802dc5:	6a 00                	push   $0x0
  802dc7:	6a 00                	push   $0x0
  802dc9:	6a 00                	push   $0x0
  802dcb:	6a 00                	push   $0x0
  802dcd:	6a 23                	push   $0x23
  802dcf:	e8 fd fb ff ff       	call   8029d1 <syscall>
  802dd4:	83 c4 18             	add    $0x18,%esp
	return ;
  802dd7:	90                   	nop
}
  802dd8:	c9                   	leave  
  802dd9:	c3                   	ret    

00802dda <gettst>:
uint32 gettst()
{
  802dda:	55                   	push   %ebp
  802ddb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802ddd:	6a 00                	push   $0x0
  802ddf:	6a 00                	push   $0x0
  802de1:	6a 00                	push   $0x0
  802de3:	6a 00                	push   $0x0
  802de5:	6a 00                	push   $0x0
  802de7:	6a 24                	push   $0x24
  802de9:	e8 e3 fb ff ff       	call   8029d1 <syscall>
  802dee:	83 c4 18             	add    $0x18,%esp
}
  802df1:	c9                   	leave  
  802df2:	c3                   	ret    

00802df3 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802df3:	55                   	push   %ebp
  802df4:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802df6:	6a 00                	push   $0x0
  802df8:	6a 00                	push   $0x0
  802dfa:	6a 00                	push   $0x0
  802dfc:	6a 00                	push   $0x0
  802dfe:	6a 00                	push   $0x0
  802e00:	6a 25                	push   $0x25
  802e02:	e8 ca fb ff ff       	call   8029d1 <syscall>
  802e07:	83 c4 18             	add    $0x18,%esp
  802e0a:	a3 48 50 90 00       	mov    %eax,0x905048
	return uheapPlaceStrategy ;
  802e0f:	a1 48 50 90 00       	mov    0x905048,%eax
}
  802e14:	c9                   	leave  
  802e15:	c3                   	ret    

00802e16 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802e16:	55                   	push   %ebp
  802e17:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802e19:	8b 45 08             	mov    0x8(%ebp),%eax
  802e1c:	a3 48 50 90 00       	mov    %eax,0x905048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802e21:	6a 00                	push   $0x0
  802e23:	6a 00                	push   $0x0
  802e25:	6a 00                	push   $0x0
  802e27:	6a 00                	push   $0x0
  802e29:	ff 75 08             	pushl  0x8(%ebp)
  802e2c:	6a 26                	push   $0x26
  802e2e:	e8 9e fb ff ff       	call   8029d1 <syscall>
  802e33:	83 c4 18             	add    $0x18,%esp
	return ;
  802e36:	90                   	nop
}
  802e37:	c9                   	leave  
  802e38:	c3                   	ret    

00802e39 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802e39:	55                   	push   %ebp
  802e3a:	89 e5                	mov    %esp,%ebp
  802e3c:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802e3d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802e40:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802e43:	8b 55 0c             	mov    0xc(%ebp),%edx
  802e46:	8b 45 08             	mov    0x8(%ebp),%eax
  802e49:	6a 00                	push   $0x0
  802e4b:	53                   	push   %ebx
  802e4c:	51                   	push   %ecx
  802e4d:	52                   	push   %edx
  802e4e:	50                   	push   %eax
  802e4f:	6a 27                	push   $0x27
  802e51:	e8 7b fb ff ff       	call   8029d1 <syscall>
  802e56:	83 c4 18             	add    $0x18,%esp
}
  802e59:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802e5c:	c9                   	leave  
  802e5d:	c3                   	ret    

00802e5e <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802e5e:	55                   	push   %ebp
  802e5f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802e61:	8b 55 0c             	mov    0xc(%ebp),%edx
  802e64:	8b 45 08             	mov    0x8(%ebp),%eax
  802e67:	6a 00                	push   $0x0
  802e69:	6a 00                	push   $0x0
  802e6b:	6a 00                	push   $0x0
  802e6d:	52                   	push   %edx
  802e6e:	50                   	push   %eax
  802e6f:	6a 28                	push   $0x28
  802e71:	e8 5b fb ff ff       	call   8029d1 <syscall>
  802e76:	83 c4 18             	add    $0x18,%esp
}
  802e79:	c9                   	leave  
  802e7a:	c3                   	ret    

00802e7b <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802e7b:	55                   	push   %ebp
  802e7c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802e7e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802e81:	8b 55 0c             	mov    0xc(%ebp),%edx
  802e84:	8b 45 08             	mov    0x8(%ebp),%eax
  802e87:	6a 00                	push   $0x0
  802e89:	51                   	push   %ecx
  802e8a:	ff 75 10             	pushl  0x10(%ebp)
  802e8d:	52                   	push   %edx
  802e8e:	50                   	push   %eax
  802e8f:	6a 29                	push   $0x29
  802e91:	e8 3b fb ff ff       	call   8029d1 <syscall>
  802e96:	83 c4 18             	add    $0x18,%esp
}
  802e99:	c9                   	leave  
  802e9a:	c3                   	ret    

00802e9b <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802e9b:	55                   	push   %ebp
  802e9c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802e9e:	6a 00                	push   $0x0
  802ea0:	6a 00                	push   $0x0
  802ea2:	ff 75 10             	pushl  0x10(%ebp)
  802ea5:	ff 75 0c             	pushl  0xc(%ebp)
  802ea8:	ff 75 08             	pushl  0x8(%ebp)
  802eab:	6a 12                	push   $0x12
  802ead:	e8 1f fb ff ff       	call   8029d1 <syscall>
  802eb2:	83 c4 18             	add    $0x18,%esp
	return ;
  802eb5:	90                   	nop
}
  802eb6:	c9                   	leave  
  802eb7:	c3                   	ret    

00802eb8 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802eb8:	55                   	push   %ebp
  802eb9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802ebb:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ebe:	8b 45 08             	mov    0x8(%ebp),%eax
  802ec1:	6a 00                	push   $0x0
  802ec3:	6a 00                	push   $0x0
  802ec5:	6a 00                	push   $0x0
  802ec7:	52                   	push   %edx
  802ec8:	50                   	push   %eax
  802ec9:	6a 2a                	push   $0x2a
  802ecb:	e8 01 fb ff ff       	call   8029d1 <syscall>
  802ed0:	83 c4 18             	add    $0x18,%esp
	return;
  802ed3:	90                   	nop
}
  802ed4:	c9                   	leave  
  802ed5:	c3                   	ret    

00802ed6 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802ed6:	55                   	push   %ebp
  802ed7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802ed9:	6a 00                	push   $0x0
  802edb:	6a 00                	push   $0x0
  802edd:	6a 00                	push   $0x0
  802edf:	6a 00                	push   $0x0
  802ee1:	6a 00                	push   $0x0
  802ee3:	6a 2b                	push   $0x2b
  802ee5:	e8 e7 fa ff ff       	call   8029d1 <syscall>
  802eea:	83 c4 18             	add    $0x18,%esp
}
  802eed:	c9                   	leave  
  802eee:	c3                   	ret    

00802eef <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802eef:	55                   	push   %ebp
  802ef0:	89 e5                	mov    %esp,%ebp
  802ef2:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802ef5:	83 ec 04             	sub    $0x4,%esp
  802ef8:	68 76 43 80 00       	push   $0x804376
  802efd:	68 0a 01 00 00       	push   $0x10a
  802f02:	68 86 43 80 00       	push   $0x804386
  802f07:	e8 ad da ff ff       	call   8009b9 <_panic>

00802f0c <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802f0c:	55                   	push   %ebp
  802f0d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802f0f:	6a 00                	push   $0x0
  802f11:	6a 00                	push   $0x0
  802f13:	6a 00                	push   $0x0
  802f15:	ff 75 0c             	pushl  0xc(%ebp)
  802f18:	ff 75 08             	pushl  0x8(%ebp)
  802f1b:	6a 33                	push   $0x33
  802f1d:	e8 af fa ff ff       	call   8029d1 <syscall>
  802f22:	83 c4 18             	add    $0x18,%esp
	return;
  802f25:	90                   	nop
}
  802f26:	c9                   	leave  
  802f27:	c3                   	ret    

00802f28 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802f28:	55                   	push   %ebp
  802f29:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802f2b:	6a 00                	push   $0x0
  802f2d:	6a 00                	push   $0x0
  802f2f:	6a 00                	push   $0x0
  802f31:	ff 75 0c             	pushl  0xc(%ebp)
  802f34:	ff 75 08             	pushl  0x8(%ebp)
  802f37:	6a 34                	push   $0x34
  802f39:	e8 93 fa ff ff       	call   8029d1 <syscall>
  802f3e:	83 c4 18             	add    $0x18,%esp
	return ;
  802f41:	90                   	nop
}
  802f42:	c9                   	leave  
  802f43:	c3                   	ret    

00802f44 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802f44:	55                   	push   %ebp
  802f45:	89 e5                	mov    %esp,%ebp
  802f47:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802f4a:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802f51:	eb 36                	jmp    802f89 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802f53:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f56:	c1 e0 04             	shl    $0x4,%eax
  802f59:	05 60 50 90 00       	add    $0x905060,%eax
  802f5e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802f64:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f67:	c1 e0 04             	shl    $0x4,%eax
  802f6a:	05 64 50 90 00       	add    $0x905064,%eax
  802f6f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802f75:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f78:	c1 e0 04             	shl    $0x4,%eax
  802f7b:	05 6c 50 90 00       	add    $0x90506c,%eax
  802f80:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802f86:	ff 45 fc             	incl   -0x4(%ebp)
  802f89:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802f8d:	7e c4                	jle    802f53 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802f8f:	90                   	nop
  802f90:	c9                   	leave  
  802f91:	c3                   	ret    

00802f92 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802f92:	55                   	push   %ebp
  802f93:	89 e5                	mov    %esp,%ebp
  802f95:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802f98:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802f9f:	eb 24                	jmp    802fc5 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802fa1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fa4:	c1 e0 04             	shl    $0x4,%eax
  802fa7:	05 6c 50 90 00       	add    $0x90506c,%eax
  802fac:	8b 00                	mov    (%eax),%eax
  802fae:	83 ec 04             	sub    $0x4,%esp
  802fb1:	50                   	push   %eax
  802fb2:	ff 75 f4             	pushl  -0xc(%ebp)
  802fb5:	68 94 43 80 00       	push   $0x804394
  802fba:	e8 c8 dc ff ff       	call   800c87 <cprintf>
  802fbf:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802fc2:	ff 45 f4             	incl   -0xc(%ebp)
  802fc5:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802fc9:	7e d6                	jle    802fa1 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802fcb:	90                   	nop
  802fcc:	c9                   	leave  
  802fcd:	c3                   	ret    

00802fce <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  802fce:	55                   	push   %ebp
  802fcf:	89 e5                	mov    %esp,%ebp
  802fd1:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  802fd4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802fd8:	75 07                	jne    802fe1 <get_block_size+0x13>
  802fda:	b8 00 00 00 00       	mov    $0x0,%eax
  802fdf:	eb 1c                	jmp    802ffd <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802fe1:	8b 45 08             	mov    0x8(%ebp),%eax
  802fe4:	83 e8 0a             	sub    $0xa,%eax
  802fe7:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  802fea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802fed:	8a 00                	mov    (%eax),%al
  802fef:	0f b6 c0             	movzbl %al,%eax
  802ff2:	ba 01 00 00 00       	mov    $0x1,%edx
  802ff7:	88 c1                	mov    %al,%cl
  802ff9:	d3 e2                	shl    %cl,%edx
  802ffb:	89 d0                	mov    %edx,%eax
}
  802ffd:	c9                   	leave  
  802ffe:	c3                   	ret    

00802fff <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  802fff:	55                   	push   %ebp
  803000:	89 e5                	mov    %esp,%ebp
  803002:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  803005:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803009:	74 09                	je     803014 <alloc_block+0x15>
  80300b:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  803012:	76 0a                	jbe    80301e <alloc_block+0x1f>
  803014:	b8 00 00 00 00       	mov    $0x0,%eax
  803019:	e9 45 03 00 00       	jmp    803363 <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  80301e:	8b 45 08             	mov    0x8(%ebp),%eax
  803021:	83 c0 0a             	add    $0xa,%eax
  803024:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  803027:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  80302b:	eb 1b                	jmp    803048 <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  80302d:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  803031:	ba 01 00 00 00       	mov    $0x1,%edx
  803036:	88 c1                	mov    %al,%cl
  803038:	d3 e2                	shl    %cl,%edx
  80303a:	89 d0                	mov    %edx,%eax
  80303c:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80303f:	73 0f                	jae    803050 <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  803041:	8a 45 f7             	mov    -0x9(%ebp),%al
  803044:	40                   	inc    %eax
  803045:	88 45 f7             	mov    %al,-0x9(%ebp)
  803048:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  80304c:	76 df                	jbe    80302d <alloc_block+0x2e>
  80304e:	eb 01                	jmp    803051 <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  803050:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  803051:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  803055:	76 0a                	jbe    803061 <alloc_block+0x62>
  803057:	b8 00 00 00 00       	mov    $0x0,%eax
  80305c:	e9 02 03 00 00       	jmp    803363 <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  803061:	8a 45 f7             	mov    -0x9(%ebp),%al
  803064:	88 45 f6             	mov    %al,-0xa(%ebp)
  803067:	eb 19                	jmp    803082 <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  803069:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80306d:	c1 e0 04             	shl    $0x4,%eax
  803070:	05 60 50 90 00       	add    $0x905060,%eax
  803075:	8b 00                	mov    (%eax),%eax
  803077:	85 c0                	test   %eax,%eax
  803079:	75 0f                	jne    80308a <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  80307b:	8a 45 f6             	mov    -0xa(%ebp),%al
  80307e:	40                   	inc    %eax
  80307f:	88 45 f6             	mov    %al,-0xa(%ebp)
  803082:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  803086:	76 e1                	jbe    803069 <alloc_block+0x6a>
  803088:	eb 01                	jmp    80308b <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  80308a:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  80308b:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  80308f:	0f 86 0b 01 00 00    	jbe    8031a0 <alloc_block+0x1a1>
		void *page =create_buddy_space();
  803095:	e8 19 ed ff ff       	call   801db3 <create_buddy_space>
  80309a:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  80309d:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8030a1:	75 0a                	jne    8030ad <alloc_block+0xae>
  8030a3:	b8 00 00 00 00       	mov    $0x0,%eax
  8030a8:	e9 b6 02 00 00       	jmp    803363 <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  8030ad:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8030b0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  8030b3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8030b6:	05 00 08 00 00       	add    $0x800,%eax
  8030bb:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  8030be:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030c1:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  8030c4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030c7:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  8030cb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8030ce:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  8030d1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8030d4:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  8030d8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8030dc:	75 14                	jne    8030f2 <alloc_block+0xf3>
  8030de:	83 ec 04             	sub    $0x4,%esp
  8030e1:	68 a4 43 80 00       	push   $0x8043a4
  8030e6:	6a 55                	push   $0x55
  8030e8:	68 c7 43 80 00       	push   $0x8043c7
  8030ed:	e8 c7 d8 ff ff       	call   8009b9 <_panic>
  8030f2:	8b 15 10 51 90 00    	mov    0x905110,%edx
  8030f8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030fb:	89 50 02             	mov    %edx,0x2(%eax)
  8030fe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803101:	8b 40 02             	mov    0x2(%eax),%eax
  803104:	85 c0                	test   %eax,%eax
  803106:	74 0d                	je     803115 <alloc_block+0x116>
  803108:	a1 10 51 90 00       	mov    0x905110,%eax
  80310d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803110:	89 50 06             	mov    %edx,0x6(%eax)
  803113:	eb 08                	jmp    80311d <alloc_block+0x11e>
  803115:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803118:	a3 14 51 90 00       	mov    %eax,0x905114
  80311d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803120:	a3 10 51 90 00       	mov    %eax,0x905110
  803125:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803128:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80312f:	a1 1c 51 90 00       	mov    0x90511c,%eax
  803134:	40                   	inc    %eax
  803135:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  80313a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80313e:	75 14                	jne    803154 <alloc_block+0x155>
  803140:	83 ec 04             	sub    $0x4,%esp
  803143:	68 a4 43 80 00       	push   $0x8043a4
  803148:	6a 56                	push   $0x56
  80314a:	68 c7 43 80 00       	push   $0x8043c7
  80314f:	e8 65 d8 ff ff       	call   8009b9 <_panic>
  803154:	8b 15 10 51 90 00    	mov    0x905110,%edx
  80315a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80315d:	89 50 02             	mov    %edx,0x2(%eax)
  803160:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803163:	8b 40 02             	mov    0x2(%eax),%eax
  803166:	85 c0                	test   %eax,%eax
  803168:	74 0d                	je     803177 <alloc_block+0x178>
  80316a:	a1 10 51 90 00       	mov    0x905110,%eax
  80316f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803172:	89 50 06             	mov    %edx,0x6(%eax)
  803175:	eb 08                	jmp    80317f <alloc_block+0x180>
  803177:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80317a:	a3 14 51 90 00       	mov    %eax,0x905114
  80317f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803182:	a3 10 51 90 00       	mov    %eax,0x905110
  803187:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80318a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803191:	a1 1c 51 90 00       	mov    0x90511c,%eax
  803196:	40                   	inc    %eax
  803197:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  80319c:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  8031a0:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8031a4:	c1 e0 04             	shl    $0x4,%eax
  8031a7:	05 60 50 90 00       	add    $0x905060,%eax
  8031ac:	8b 00                	mov    (%eax),%eax
  8031ae:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  8031b1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8031b5:	75 14                	jne    8031cb <alloc_block+0x1cc>
  8031b7:	83 ec 04             	sub    $0x4,%esp
  8031ba:	68 df 43 80 00       	push   $0x8043df
  8031bf:	6a 5a                	push   $0x5a
  8031c1:	68 c7 43 80 00       	push   $0x8043c7
  8031c6:	e8 ee d7 ff ff       	call   8009b9 <_panic>
  8031cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031ce:	8b 40 02             	mov    0x2(%eax),%eax
  8031d1:	85 c0                	test   %eax,%eax
  8031d3:	74 11                	je     8031e6 <alloc_block+0x1e7>
  8031d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031d8:	8b 40 02             	mov    0x2(%eax),%eax
  8031db:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8031de:	8b 52 06             	mov    0x6(%edx),%edx
  8031e1:	89 50 06             	mov    %edx,0x6(%eax)
  8031e4:	eb 15                	jmp    8031fb <alloc_block+0x1fc>
  8031e6:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  8031ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031ed:	8b 40 06             	mov    0x6(%eax),%eax
  8031f0:	c1 e2 04             	shl    $0x4,%edx
  8031f3:	81 c2 64 50 90 00    	add    $0x905064,%edx
  8031f9:	89 02                	mov    %eax,(%edx)
  8031fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031fe:	8b 40 06             	mov    0x6(%eax),%eax
  803201:	85 c0                	test   %eax,%eax
  803203:	74 11                	je     803216 <alloc_block+0x217>
  803205:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803208:	8b 40 06             	mov    0x6(%eax),%eax
  80320b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80320e:	8b 52 02             	mov    0x2(%edx),%edx
  803211:	89 50 02             	mov    %edx,0x2(%eax)
  803214:	eb 15                	jmp    80322b <alloc_block+0x22c>
  803216:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  80321a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80321d:	8b 40 02             	mov    0x2(%eax),%eax
  803220:	c1 e2 04             	shl    $0x4,%edx
  803223:	81 c2 60 50 90 00    	add    $0x905060,%edx
  803229:	89 02                	mov    %eax,(%edx)
  80322b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80322e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803235:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803238:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80323f:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803243:	89 c2                	mov    %eax,%edx
  803245:	c1 e2 04             	shl    $0x4,%edx
  803248:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  80324e:	8b 12                	mov    (%edx),%edx
  803250:	4a                   	dec    %edx
  803251:	c1 e0 04             	shl    $0x4,%eax
  803254:	05 6c 50 90 00       	add    $0x90506c,%eax
  803259:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  80325b:	e9 e2 00 00 00       	jmp    803342 <alloc_block+0x343>
		foundLevel--;
  803260:	8a 45 f6             	mov    -0xa(%ebp),%al
  803263:	48                   	dec    %eax
  803264:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  803267:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80326a:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  80326d:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803271:	ba 01 00 00 00       	mov    $0x1,%edx
  803276:	88 c1                	mov    %al,%cl
  803278:	d3 e2                	shl    %cl,%edx
  80327a:	89 d0                	mov    %edx,%eax
  80327c:	89 c2                	mov    %eax,%edx
  80327e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803281:	01 d0                	add    %edx,%eax
  803283:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  803286:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803289:	8a 55 f6             	mov    -0xa(%ebp),%dl
  80328c:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  80328e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803291:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  803295:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803298:	8a 55 f6             	mov    -0xa(%ebp),%dl
  80329b:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  80329d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8032a0:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  8032a4:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  8032a8:	75 14                	jne    8032be <alloc_block+0x2bf>
  8032aa:	83 ec 04             	sub    $0x4,%esp
  8032ad:	68 a4 43 80 00       	push   $0x8043a4
  8032b2:	6a 63                	push   $0x63
  8032b4:	68 c7 43 80 00       	push   $0x8043c7
  8032b9:	e8 fb d6 ff ff       	call   8009b9 <_panic>
  8032be:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8032c2:	c1 e0 04             	shl    $0x4,%eax
  8032c5:	05 60 50 90 00       	add    $0x905060,%eax
  8032ca:	8b 10                	mov    (%eax),%edx
  8032cc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8032cf:	89 50 02             	mov    %edx,0x2(%eax)
  8032d2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8032d5:	8b 40 02             	mov    0x2(%eax),%eax
  8032d8:	85 c0                	test   %eax,%eax
  8032da:	74 16                	je     8032f2 <alloc_block+0x2f3>
  8032dc:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8032e0:	c1 e0 04             	shl    $0x4,%eax
  8032e3:	05 60 50 90 00       	add    $0x905060,%eax
  8032e8:	8b 00                	mov    (%eax),%eax
  8032ea:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8032ed:	89 50 06             	mov    %edx,0x6(%eax)
  8032f0:	eb 12                	jmp    803304 <alloc_block+0x305>
  8032f2:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8032f6:	c1 e0 04             	shl    $0x4,%eax
  8032f9:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  8032ff:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803302:	89 02                	mov    %eax,(%edx)
  803304:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803308:	c1 e0 04             	shl    $0x4,%eax
  80330b:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  803311:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803314:	89 02                	mov    %eax,(%edx)
  803316:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803319:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803320:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803324:	89 c2                	mov    %eax,%edx
  803326:	c1 e2 04             	shl    $0x4,%edx
  803329:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  80332f:	8b 12                	mov    (%edx),%edx
  803331:	42                   	inc    %edx
  803332:	c1 e0 04             	shl    $0x4,%eax
  803335:	05 6c 50 90 00       	add    $0x90506c,%eax
  80333a:	89 10                	mov    %edx,(%eax)
	    block =left;
  80333c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80333f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  803342:	8a 45 f6             	mov    -0xa(%ebp),%al
  803345:	3a 45 f7             	cmp    -0x9(%ebp),%al
  803348:	0f 87 12 ff ff ff    	ja     803260 <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  80334e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803351:	8a 55 f7             	mov    -0x9(%ebp),%dl
  803354:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  803356:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803359:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  80335d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803360:	83 c0 0a             	add    $0xa,%eax
}
  803363:	c9                   	leave  
  803364:	c3                   	ret    

00803365 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  803365:	55                   	push   %ebp
  803366:	89 e5                	mov    %esp,%ebp
  803368:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  80336b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80336f:	0f 84 3c 02 00 00    	je     8035b1 <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  803375:	8b 45 08             	mov    0x8(%ebp),%eax
  803378:	83 e8 0a             	sub    $0xa,%eax
  80337b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  80337e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803381:	8a 40 01             	mov    0x1(%eax),%al
  803384:	3c 01                	cmp    $0x1,%al
  803386:	0f 84 28 02 00 00    	je     8035b4 <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  80338c:	e9 5b 01 00 00       	jmp    8034ec <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  803391:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803394:	8a 00                	mov    (%eax),%al
  803396:	0f b6 c0             	movzbl %al,%eax
  803399:	ba 01 00 00 00       	mov    $0x1,%edx
  80339e:	88 c1                	mov    %al,%cl
  8033a0:	d3 e2                	shl    %cl,%edx
  8033a2:	89 d0                	mov    %edx,%eax
  8033a4:	89 c2                	mov    %eax,%edx
  8033a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033a9:	31 d0                	xor    %edx,%eax
  8033ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  8033ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033b1:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  8033b4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033b7:	8a 40 01             	mov    0x1(%eax),%al
  8033ba:	84 c0                	test   %al,%al
  8033bc:	0f 84 37 01 00 00    	je     8034f9 <free_block+0x194>
  8033c2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033c5:	8a 10                	mov    (%eax),%dl
  8033c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033ca:	8a 00                	mov    (%eax),%al
  8033cc:	38 c2                	cmp    %al,%dl
  8033ce:	0f 85 25 01 00 00    	jne    8034f9 <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  8033d4:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8033d8:	75 14                	jne    8033ee <free_block+0x89>
  8033da:	83 ec 04             	sub    $0x4,%esp
  8033dd:	68 df 43 80 00       	push   $0x8043df
  8033e2:	6a 7a                	push   $0x7a
  8033e4:	68 c7 43 80 00       	push   $0x8043c7
  8033e9:	e8 cb d5 ff ff       	call   8009b9 <_panic>
  8033ee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033f1:	8b 40 02             	mov    0x2(%eax),%eax
  8033f4:	85 c0                	test   %eax,%eax
  8033f6:	74 11                	je     803409 <free_block+0xa4>
  8033f8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033fb:	8b 40 02             	mov    0x2(%eax),%eax
  8033fe:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803401:	8b 52 06             	mov    0x6(%edx),%edx
  803404:	89 50 06             	mov    %edx,0x6(%eax)
  803407:	eb 19                	jmp    803422 <free_block+0xbd>
  803409:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80340c:	8a 00                	mov    (%eax),%al
  80340e:	0f b6 d0             	movzbl %al,%edx
  803411:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803414:	8b 40 06             	mov    0x6(%eax),%eax
  803417:	c1 e2 04             	shl    $0x4,%edx
  80341a:	81 c2 64 50 90 00    	add    $0x905064,%edx
  803420:	89 02                	mov    %eax,(%edx)
  803422:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803425:	8b 40 06             	mov    0x6(%eax),%eax
  803428:	85 c0                	test   %eax,%eax
  80342a:	74 11                	je     80343d <free_block+0xd8>
  80342c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80342f:	8b 40 06             	mov    0x6(%eax),%eax
  803432:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803435:	8b 52 02             	mov    0x2(%edx),%edx
  803438:	89 50 02             	mov    %edx,0x2(%eax)
  80343b:	eb 19                	jmp    803456 <free_block+0xf1>
  80343d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803440:	8a 00                	mov    (%eax),%al
  803442:	0f b6 d0             	movzbl %al,%edx
  803445:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803448:	8b 40 02             	mov    0x2(%eax),%eax
  80344b:	c1 e2 04             	shl    $0x4,%edx
  80344e:	81 c2 60 50 90 00    	add    $0x905060,%edx
  803454:	89 02                	mov    %eax,(%edx)
  803456:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803459:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803460:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803463:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80346a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80346d:	8a 00                	mov    (%eax),%al
  80346f:	0f b6 c0             	movzbl %al,%eax
  803472:	89 c2                	mov    %eax,%edx
  803474:	c1 e2 04             	shl    $0x4,%edx
  803477:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  80347d:	8b 12                	mov    (%edx),%edx
  80347f:	4a                   	dec    %edx
  803480:	c1 e0 04             	shl    $0x4,%eax
  803483:	05 6c 50 90 00       	add    $0x90506c,%eax
  803488:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  80348a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80348d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803490:	39 c2                	cmp    %eax,%edx
  803492:	73 15                	jae    8034a9 <free_block+0x144>
			block->level =0;
  803494:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803497:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  80349a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80349d:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  8034a1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8034a4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8034a7:	eb 0d                	jmp    8034b6 <free_block+0x151>
		} else {
			buddy->level =0;
  8034a9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8034ac:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  8034af:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8034b2:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  8034b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034b9:	8a 00                	mov    (%eax),%al
  8034bb:	3c 0b                	cmp    $0xb,%al
  8034bd:	75 20                	jne    8034df <free_block+0x17a>
			block->level =0;
  8034bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034c2:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  8034c5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034c8:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  8034cc:	83 ec 0c             	sub    $0xc,%esp
  8034cf:	ff 75 f4             	pushl  -0xc(%ebp)
  8034d2:	e8 23 e9 ff ff       	call   801dfa <delete_buddy_space>
  8034d7:	83 c4 10             	add    $0x10,%esp
			return;
  8034da:	e9 d6 00 00 00       	jmp    8035b5 <free_block+0x250>
		}
		block->level++;
  8034df:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034e2:	8a 00                	mov    (%eax),%al
  8034e4:	8d 50 01             	lea    0x1(%eax),%edx
  8034e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034ea:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  8034ec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034ef:	8a 00                	mov    (%eax),%al
  8034f1:	3c 0b                	cmp    $0xb,%al
  8034f3:	0f 86 98 fe ff ff    	jbe    803391 <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  8034f9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034fc:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  803500:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803504:	75 17                	jne    80351d <free_block+0x1b8>
  803506:	83 ec 04             	sub    $0x4,%esp
  803509:	68 00 44 80 00       	push   $0x804400
  80350e:	68 8c 00 00 00       	push   $0x8c
  803513:	68 c7 43 80 00       	push   $0x8043c7
  803518:	e8 9c d4 ff ff       	call   8009b9 <_panic>
  80351d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803520:	8a 00                	mov    (%eax),%al
  803522:	0f b6 c0             	movzbl %al,%eax
  803525:	c1 e0 04             	shl    $0x4,%eax
  803528:	05 64 50 90 00       	add    $0x905064,%eax
  80352d:	8b 10                	mov    (%eax),%edx
  80352f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803532:	89 50 06             	mov    %edx,0x6(%eax)
  803535:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803538:	8b 40 06             	mov    0x6(%eax),%eax
  80353b:	85 c0                	test   %eax,%eax
  80353d:	74 1a                	je     803559 <free_block+0x1f4>
  80353f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803542:	8a 00                	mov    (%eax),%al
  803544:	0f b6 c0             	movzbl %al,%eax
  803547:	c1 e0 04             	shl    $0x4,%eax
  80354a:	05 64 50 90 00       	add    $0x905064,%eax
  80354f:	8b 00                	mov    (%eax),%eax
  803551:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803554:	89 50 02             	mov    %edx,0x2(%eax)
  803557:	eb 16                	jmp    80356f <free_block+0x20a>
  803559:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80355c:	8a 00                	mov    (%eax),%al
  80355e:	0f b6 c0             	movzbl %al,%eax
  803561:	c1 e0 04             	shl    $0x4,%eax
  803564:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  80356a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80356d:	89 02                	mov    %eax,(%edx)
  80356f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803572:	8a 00                	mov    (%eax),%al
  803574:	0f b6 c0             	movzbl %al,%eax
  803577:	c1 e0 04             	shl    $0x4,%eax
  80357a:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  803580:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803583:	89 02                	mov    %eax,(%edx)
  803585:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803588:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80358f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803592:	8a 00                	mov    (%eax),%al
  803594:	0f b6 c0             	movzbl %al,%eax
  803597:	89 c2                	mov    %eax,%edx
  803599:	c1 e2 04             	shl    $0x4,%edx
  80359c:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  8035a2:	8b 12                	mov    (%edx),%edx
  8035a4:	42                   	inc    %edx
  8035a5:	c1 e0 04             	shl    $0x4,%eax
  8035a8:	05 6c 50 90 00       	add    $0x90506c,%eax
  8035ad:	89 10                	mov    %edx,(%eax)
  8035af:	eb 04                	jmp    8035b5 <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  8035b1:	90                   	nop
  8035b2:	eb 01                	jmp    8035b5 <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  8035b4:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  8035b5:	c9                   	leave  
  8035b6:	c3                   	ret    

008035b7 <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  8035b7:	55                   	push   %ebp
  8035b8:	89 e5                	mov    %esp,%ebp
  8035ba:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  8035bd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8035c1:	75 13                	jne    8035d6 <realloc_block+0x1f>
  8035c3:	83 ec 0c             	sub    $0xc,%esp
  8035c6:	ff 75 0c             	pushl  0xc(%ebp)
  8035c9:	e8 31 fa ff ff       	call   802fff <alloc_block>
  8035ce:	83 c4 10             	add    $0x10,%esp
  8035d1:	e9 cb 01 00 00       	jmp    8037a1 <realloc_block+0x1ea>
	if (newSize == 0) {
  8035d6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8035da:	75 18                	jne    8035f4 <realloc_block+0x3d>
		free_block(va);
  8035dc:	83 ec 0c             	sub    $0xc,%esp
  8035df:	ff 75 08             	pushl  0x8(%ebp)
  8035e2:	e8 7e fd ff ff       	call   803365 <free_block>
  8035e7:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8035ea:	b8 00 00 00 00       	mov    $0x0,%eax
  8035ef:	e9 ad 01 00 00       	jmp    8037a1 <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  8035f4:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  8035fb:	76 0a                	jbe    803607 <realloc_block+0x50>
  8035fd:	b8 00 00 00 00       	mov    $0x0,%eax
  803602:	e9 9a 01 00 00       	jmp    8037a1 <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  803607:	8b 45 08             	mov    0x8(%ebp),%eax
  80360a:	83 e8 0a             	sub    $0xa,%eax
  80360d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  803610:	8b 45 0c             	mov    0xc(%ebp),%eax
  803613:	83 c0 0a             	add    $0xa,%eax
  803616:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  803619:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  80361d:	eb 07                	jmp    803626 <realloc_block+0x6f>
  80361f:	8a 45 f7             	mov    -0x9(%ebp),%al
  803622:	40                   	inc    %eax
  803623:	88 45 f7             	mov    %al,-0x9(%ebp)
  803626:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  80362a:	ba 01 00 00 00       	mov    $0x1,%edx
  80362f:	88 c1                	mov    %al,%cl
  803631:	d3 e2                	shl    %cl,%edx
  803633:	89 d0                	mov    %edx,%eax
  803635:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803638:	72 e5                	jb     80361f <realloc_block+0x68>
	if (newLevel <= block->level) {
  80363a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80363d:	8a 00                	mov    (%eax),%al
  80363f:	3a 45 f7             	cmp    -0x9(%ebp),%al
  803642:	0f 82 02 01 00 00    	jb     80374a <realloc_block+0x193>
		while (block->level > newLevel) {
  803648:	e9 ea 00 00 00       	jmp    803737 <realloc_block+0x180>
			block->level--;
  80364d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803650:	8a 00                	mov    (%eax),%al
  803652:	8d 50 ff             	lea    -0x1(%eax),%edx
  803655:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803658:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  80365a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80365d:	8a 00                	mov    (%eax),%al
  80365f:	0f b6 c0             	movzbl %al,%eax
  803662:	ba 01 00 00 00       	mov    $0x1,%edx
  803667:	88 c1                	mov    %al,%cl
  803669:	d3 e2                	shl    %cl,%edx
  80366b:	89 d0                	mov    %edx,%eax
  80366d:	89 c2                	mov    %eax,%edx
  80366f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803672:	01 d0                	add    %edx,%eax
  803674:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  803677:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80367a:	8a 10                	mov    (%eax),%dl
  80367c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80367f:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  803681:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803684:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  803688:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80368c:	75 17                	jne    8036a5 <realloc_block+0xee>
  80368e:	83 ec 04             	sub    $0x4,%esp
  803691:	68 a4 43 80 00       	push   $0x8043a4
  803696:	68 ab 00 00 00       	push   $0xab
  80369b:	68 c7 43 80 00       	push   $0x8043c7
  8036a0:	e8 14 d3 ff ff       	call   8009b9 <_panic>
  8036a5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036a8:	8a 00                	mov    (%eax),%al
  8036aa:	0f b6 c0             	movzbl %al,%eax
  8036ad:	c1 e0 04             	shl    $0x4,%eax
  8036b0:	05 60 50 90 00       	add    $0x905060,%eax
  8036b5:	8b 10                	mov    (%eax),%edx
  8036b7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036ba:	89 50 02             	mov    %edx,0x2(%eax)
  8036bd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036c0:	8b 40 02             	mov    0x2(%eax),%eax
  8036c3:	85 c0                	test   %eax,%eax
  8036c5:	74 1a                	je     8036e1 <realloc_block+0x12a>
  8036c7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036ca:	8a 00                	mov    (%eax),%al
  8036cc:	0f b6 c0             	movzbl %al,%eax
  8036cf:	c1 e0 04             	shl    $0x4,%eax
  8036d2:	05 60 50 90 00       	add    $0x905060,%eax
  8036d7:	8b 00                	mov    (%eax),%eax
  8036d9:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8036dc:	89 50 06             	mov    %edx,0x6(%eax)
  8036df:	eb 16                	jmp    8036f7 <realloc_block+0x140>
  8036e1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036e4:	8a 00                	mov    (%eax),%al
  8036e6:	0f b6 c0             	movzbl %al,%eax
  8036e9:	c1 e0 04             	shl    $0x4,%eax
  8036ec:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  8036f2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036f5:	89 02                	mov    %eax,(%edx)
  8036f7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036fa:	8a 00                	mov    (%eax),%al
  8036fc:	0f b6 c0             	movzbl %al,%eax
  8036ff:	c1 e0 04             	shl    $0x4,%eax
  803702:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  803708:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80370b:	89 02                	mov    %eax,(%edx)
  80370d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803710:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803717:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80371a:	8a 00                	mov    (%eax),%al
  80371c:	0f b6 c0             	movzbl %al,%eax
  80371f:	89 c2                	mov    %eax,%edx
  803721:	c1 e2 04             	shl    $0x4,%edx
  803724:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  80372a:	8b 12                	mov    (%edx),%edx
  80372c:	42                   	inc    %edx
  80372d:	c1 e0 04             	shl    $0x4,%eax
  803730:	05 6c 50 90 00       	add    $0x90506c,%eax
  803735:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  803737:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80373a:	8a 00                	mov    (%eax),%al
  80373c:	3a 45 f7             	cmp    -0x9(%ebp),%al
  80373f:	0f 87 08 ff ff ff    	ja     80364d <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  803745:	8b 45 08             	mov    0x8(%ebp),%eax
  803748:	eb 57                	jmp    8037a1 <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  80374a:	83 ec 0c             	sub    $0xc,%esp
  80374d:	ff 75 0c             	pushl  0xc(%ebp)
  803750:	e8 aa f8 ff ff       	call   802fff <alloc_block>
  803755:	83 c4 10             	add    $0x10,%esp
  803758:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  80375b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80375f:	75 07                	jne    803768 <realloc_block+0x1b1>
  803761:	b8 00 00 00 00       	mov    $0x0,%eax
  803766:	eb 39                	jmp    8037a1 <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  803768:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80376b:	8a 00                	mov    (%eax),%al
  80376d:	0f b6 c0             	movzbl %al,%eax
  803770:	ba 01 00 00 00       	mov    $0x1,%edx
  803775:	88 c1                	mov    %al,%cl
  803777:	d3 e2                	shl    %cl,%edx
  803779:	89 d0                	mov    %edx,%eax
  80377b:	83 e8 0a             	sub    $0xa,%eax
  80377e:	83 ec 04             	sub    $0x4,%esp
  803781:	50                   	push   %eax
  803782:	ff 75 08             	pushl  0x8(%ebp)
  803785:	ff 75 e4             	pushl  -0x1c(%ebp)
  803788:	e8 6c e0 ff ff       	call   8017f9 <memcpy>
  80378d:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  803790:	83 ec 0c             	sub    $0xc,%esp
  803793:	ff 75 08             	pushl  0x8(%ebp)
  803796:	e8 ca fb ff ff       	call   803365 <free_block>
  80379b:	83 c4 10             	add    $0x10,%esp
	return newVA;
  80379e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  8037a1:	c9                   	leave  
  8037a2:	c3                   	ret    
  8037a3:	90                   	nop

008037a4 <__udivdi3>:
  8037a4:	55                   	push   %ebp
  8037a5:	57                   	push   %edi
  8037a6:	56                   	push   %esi
  8037a7:	53                   	push   %ebx
  8037a8:	83 ec 1c             	sub    $0x1c,%esp
  8037ab:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8037af:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8037b3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8037b7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8037bb:	89 ca                	mov    %ecx,%edx
  8037bd:	89 f8                	mov    %edi,%eax
  8037bf:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8037c3:	85 f6                	test   %esi,%esi
  8037c5:	75 2d                	jne    8037f4 <__udivdi3+0x50>
  8037c7:	39 cf                	cmp    %ecx,%edi
  8037c9:	77 65                	ja     803830 <__udivdi3+0x8c>
  8037cb:	89 fd                	mov    %edi,%ebp
  8037cd:	85 ff                	test   %edi,%edi
  8037cf:	75 0b                	jne    8037dc <__udivdi3+0x38>
  8037d1:	b8 01 00 00 00       	mov    $0x1,%eax
  8037d6:	31 d2                	xor    %edx,%edx
  8037d8:	f7 f7                	div    %edi
  8037da:	89 c5                	mov    %eax,%ebp
  8037dc:	31 d2                	xor    %edx,%edx
  8037de:	89 c8                	mov    %ecx,%eax
  8037e0:	f7 f5                	div    %ebp
  8037e2:	89 c1                	mov    %eax,%ecx
  8037e4:	89 d8                	mov    %ebx,%eax
  8037e6:	f7 f5                	div    %ebp
  8037e8:	89 cf                	mov    %ecx,%edi
  8037ea:	89 fa                	mov    %edi,%edx
  8037ec:	83 c4 1c             	add    $0x1c,%esp
  8037ef:	5b                   	pop    %ebx
  8037f0:	5e                   	pop    %esi
  8037f1:	5f                   	pop    %edi
  8037f2:	5d                   	pop    %ebp
  8037f3:	c3                   	ret    
  8037f4:	39 ce                	cmp    %ecx,%esi
  8037f6:	77 28                	ja     803820 <__udivdi3+0x7c>
  8037f8:	0f bd fe             	bsr    %esi,%edi
  8037fb:	83 f7 1f             	xor    $0x1f,%edi
  8037fe:	75 40                	jne    803840 <__udivdi3+0x9c>
  803800:	39 ce                	cmp    %ecx,%esi
  803802:	72 0a                	jb     80380e <__udivdi3+0x6a>
  803804:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803808:	0f 87 9e 00 00 00    	ja     8038ac <__udivdi3+0x108>
  80380e:	b8 01 00 00 00       	mov    $0x1,%eax
  803813:	89 fa                	mov    %edi,%edx
  803815:	83 c4 1c             	add    $0x1c,%esp
  803818:	5b                   	pop    %ebx
  803819:	5e                   	pop    %esi
  80381a:	5f                   	pop    %edi
  80381b:	5d                   	pop    %ebp
  80381c:	c3                   	ret    
  80381d:	8d 76 00             	lea    0x0(%esi),%esi
  803820:	31 ff                	xor    %edi,%edi
  803822:	31 c0                	xor    %eax,%eax
  803824:	89 fa                	mov    %edi,%edx
  803826:	83 c4 1c             	add    $0x1c,%esp
  803829:	5b                   	pop    %ebx
  80382a:	5e                   	pop    %esi
  80382b:	5f                   	pop    %edi
  80382c:	5d                   	pop    %ebp
  80382d:	c3                   	ret    
  80382e:	66 90                	xchg   %ax,%ax
  803830:	89 d8                	mov    %ebx,%eax
  803832:	f7 f7                	div    %edi
  803834:	31 ff                	xor    %edi,%edi
  803836:	89 fa                	mov    %edi,%edx
  803838:	83 c4 1c             	add    $0x1c,%esp
  80383b:	5b                   	pop    %ebx
  80383c:	5e                   	pop    %esi
  80383d:	5f                   	pop    %edi
  80383e:	5d                   	pop    %ebp
  80383f:	c3                   	ret    
  803840:	bd 20 00 00 00       	mov    $0x20,%ebp
  803845:	89 eb                	mov    %ebp,%ebx
  803847:	29 fb                	sub    %edi,%ebx
  803849:	89 f9                	mov    %edi,%ecx
  80384b:	d3 e6                	shl    %cl,%esi
  80384d:	89 c5                	mov    %eax,%ebp
  80384f:	88 d9                	mov    %bl,%cl
  803851:	d3 ed                	shr    %cl,%ebp
  803853:	89 e9                	mov    %ebp,%ecx
  803855:	09 f1                	or     %esi,%ecx
  803857:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80385b:	89 f9                	mov    %edi,%ecx
  80385d:	d3 e0                	shl    %cl,%eax
  80385f:	89 c5                	mov    %eax,%ebp
  803861:	89 d6                	mov    %edx,%esi
  803863:	88 d9                	mov    %bl,%cl
  803865:	d3 ee                	shr    %cl,%esi
  803867:	89 f9                	mov    %edi,%ecx
  803869:	d3 e2                	shl    %cl,%edx
  80386b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80386f:	88 d9                	mov    %bl,%cl
  803871:	d3 e8                	shr    %cl,%eax
  803873:	09 c2                	or     %eax,%edx
  803875:	89 d0                	mov    %edx,%eax
  803877:	89 f2                	mov    %esi,%edx
  803879:	f7 74 24 0c          	divl   0xc(%esp)
  80387d:	89 d6                	mov    %edx,%esi
  80387f:	89 c3                	mov    %eax,%ebx
  803881:	f7 e5                	mul    %ebp
  803883:	39 d6                	cmp    %edx,%esi
  803885:	72 19                	jb     8038a0 <__udivdi3+0xfc>
  803887:	74 0b                	je     803894 <__udivdi3+0xf0>
  803889:	89 d8                	mov    %ebx,%eax
  80388b:	31 ff                	xor    %edi,%edi
  80388d:	e9 58 ff ff ff       	jmp    8037ea <__udivdi3+0x46>
  803892:	66 90                	xchg   %ax,%ax
  803894:	8b 54 24 08          	mov    0x8(%esp),%edx
  803898:	89 f9                	mov    %edi,%ecx
  80389a:	d3 e2                	shl    %cl,%edx
  80389c:	39 c2                	cmp    %eax,%edx
  80389e:	73 e9                	jae    803889 <__udivdi3+0xe5>
  8038a0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8038a3:	31 ff                	xor    %edi,%edi
  8038a5:	e9 40 ff ff ff       	jmp    8037ea <__udivdi3+0x46>
  8038aa:	66 90                	xchg   %ax,%ax
  8038ac:	31 c0                	xor    %eax,%eax
  8038ae:	e9 37 ff ff ff       	jmp    8037ea <__udivdi3+0x46>
  8038b3:	90                   	nop

008038b4 <__umoddi3>:
  8038b4:	55                   	push   %ebp
  8038b5:	57                   	push   %edi
  8038b6:	56                   	push   %esi
  8038b7:	53                   	push   %ebx
  8038b8:	83 ec 1c             	sub    $0x1c,%esp
  8038bb:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8038bf:	8b 74 24 34          	mov    0x34(%esp),%esi
  8038c3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8038c7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8038cb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8038cf:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8038d3:	89 f3                	mov    %esi,%ebx
  8038d5:	89 fa                	mov    %edi,%edx
  8038d7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8038db:	89 34 24             	mov    %esi,(%esp)
  8038de:	85 c0                	test   %eax,%eax
  8038e0:	75 1a                	jne    8038fc <__umoddi3+0x48>
  8038e2:	39 f7                	cmp    %esi,%edi
  8038e4:	0f 86 a2 00 00 00    	jbe    80398c <__umoddi3+0xd8>
  8038ea:	89 c8                	mov    %ecx,%eax
  8038ec:	89 f2                	mov    %esi,%edx
  8038ee:	f7 f7                	div    %edi
  8038f0:	89 d0                	mov    %edx,%eax
  8038f2:	31 d2                	xor    %edx,%edx
  8038f4:	83 c4 1c             	add    $0x1c,%esp
  8038f7:	5b                   	pop    %ebx
  8038f8:	5e                   	pop    %esi
  8038f9:	5f                   	pop    %edi
  8038fa:	5d                   	pop    %ebp
  8038fb:	c3                   	ret    
  8038fc:	39 f0                	cmp    %esi,%eax
  8038fe:	0f 87 ac 00 00 00    	ja     8039b0 <__umoddi3+0xfc>
  803904:	0f bd e8             	bsr    %eax,%ebp
  803907:	83 f5 1f             	xor    $0x1f,%ebp
  80390a:	0f 84 ac 00 00 00    	je     8039bc <__umoddi3+0x108>
  803910:	bf 20 00 00 00       	mov    $0x20,%edi
  803915:	29 ef                	sub    %ebp,%edi
  803917:	89 fe                	mov    %edi,%esi
  803919:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80391d:	89 e9                	mov    %ebp,%ecx
  80391f:	d3 e0                	shl    %cl,%eax
  803921:	89 d7                	mov    %edx,%edi
  803923:	89 f1                	mov    %esi,%ecx
  803925:	d3 ef                	shr    %cl,%edi
  803927:	09 c7                	or     %eax,%edi
  803929:	89 e9                	mov    %ebp,%ecx
  80392b:	d3 e2                	shl    %cl,%edx
  80392d:	89 14 24             	mov    %edx,(%esp)
  803930:	89 d8                	mov    %ebx,%eax
  803932:	d3 e0                	shl    %cl,%eax
  803934:	89 c2                	mov    %eax,%edx
  803936:	8b 44 24 08          	mov    0x8(%esp),%eax
  80393a:	d3 e0                	shl    %cl,%eax
  80393c:	89 44 24 04          	mov    %eax,0x4(%esp)
  803940:	8b 44 24 08          	mov    0x8(%esp),%eax
  803944:	89 f1                	mov    %esi,%ecx
  803946:	d3 e8                	shr    %cl,%eax
  803948:	09 d0                	or     %edx,%eax
  80394a:	d3 eb                	shr    %cl,%ebx
  80394c:	89 da                	mov    %ebx,%edx
  80394e:	f7 f7                	div    %edi
  803950:	89 d3                	mov    %edx,%ebx
  803952:	f7 24 24             	mull   (%esp)
  803955:	89 c6                	mov    %eax,%esi
  803957:	89 d1                	mov    %edx,%ecx
  803959:	39 d3                	cmp    %edx,%ebx
  80395b:	0f 82 87 00 00 00    	jb     8039e8 <__umoddi3+0x134>
  803961:	0f 84 91 00 00 00    	je     8039f8 <__umoddi3+0x144>
  803967:	8b 54 24 04          	mov    0x4(%esp),%edx
  80396b:	29 f2                	sub    %esi,%edx
  80396d:	19 cb                	sbb    %ecx,%ebx
  80396f:	89 d8                	mov    %ebx,%eax
  803971:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803975:	d3 e0                	shl    %cl,%eax
  803977:	89 e9                	mov    %ebp,%ecx
  803979:	d3 ea                	shr    %cl,%edx
  80397b:	09 d0                	or     %edx,%eax
  80397d:	89 e9                	mov    %ebp,%ecx
  80397f:	d3 eb                	shr    %cl,%ebx
  803981:	89 da                	mov    %ebx,%edx
  803983:	83 c4 1c             	add    $0x1c,%esp
  803986:	5b                   	pop    %ebx
  803987:	5e                   	pop    %esi
  803988:	5f                   	pop    %edi
  803989:	5d                   	pop    %ebp
  80398a:	c3                   	ret    
  80398b:	90                   	nop
  80398c:	89 fd                	mov    %edi,%ebp
  80398e:	85 ff                	test   %edi,%edi
  803990:	75 0b                	jne    80399d <__umoddi3+0xe9>
  803992:	b8 01 00 00 00       	mov    $0x1,%eax
  803997:	31 d2                	xor    %edx,%edx
  803999:	f7 f7                	div    %edi
  80399b:	89 c5                	mov    %eax,%ebp
  80399d:	89 f0                	mov    %esi,%eax
  80399f:	31 d2                	xor    %edx,%edx
  8039a1:	f7 f5                	div    %ebp
  8039a3:	89 c8                	mov    %ecx,%eax
  8039a5:	f7 f5                	div    %ebp
  8039a7:	89 d0                	mov    %edx,%eax
  8039a9:	e9 44 ff ff ff       	jmp    8038f2 <__umoddi3+0x3e>
  8039ae:	66 90                	xchg   %ax,%ax
  8039b0:	89 c8                	mov    %ecx,%eax
  8039b2:	89 f2                	mov    %esi,%edx
  8039b4:	83 c4 1c             	add    $0x1c,%esp
  8039b7:	5b                   	pop    %ebx
  8039b8:	5e                   	pop    %esi
  8039b9:	5f                   	pop    %edi
  8039ba:	5d                   	pop    %ebp
  8039bb:	c3                   	ret    
  8039bc:	3b 04 24             	cmp    (%esp),%eax
  8039bf:	72 06                	jb     8039c7 <__umoddi3+0x113>
  8039c1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8039c5:	77 0f                	ja     8039d6 <__umoddi3+0x122>
  8039c7:	89 f2                	mov    %esi,%edx
  8039c9:	29 f9                	sub    %edi,%ecx
  8039cb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8039cf:	89 14 24             	mov    %edx,(%esp)
  8039d2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8039d6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8039da:	8b 14 24             	mov    (%esp),%edx
  8039dd:	83 c4 1c             	add    $0x1c,%esp
  8039e0:	5b                   	pop    %ebx
  8039e1:	5e                   	pop    %esi
  8039e2:	5f                   	pop    %edi
  8039e3:	5d                   	pop    %ebp
  8039e4:	c3                   	ret    
  8039e5:	8d 76 00             	lea    0x0(%esi),%esi
  8039e8:	2b 04 24             	sub    (%esp),%eax
  8039eb:	19 fa                	sbb    %edi,%edx
  8039ed:	89 d1                	mov    %edx,%ecx
  8039ef:	89 c6                	mov    %eax,%esi
  8039f1:	e9 71 ff ff ff       	jmp    803967 <__umoddi3+0xb3>
  8039f6:	66 90                	xchg   %ax,%ax
  8039f8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8039fc:	72 ea                	jb     8039e8 <__umoddi3+0x134>
  8039fe:	89 d9                	mov    %ebx,%ecx
  803a00:	e9 62 ff ff ff       	jmp    803967 <__umoddi3+0xb3>
