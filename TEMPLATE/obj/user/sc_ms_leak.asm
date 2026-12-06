
obj/user/sc_ms_leak:     file format elf32-i386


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
  800031:	e8 05 07 00 00       	call   80073b <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
void Merge(int* A, int p, int q, int r);

uint32 CheckSorted(int *Elements, int NumOfElements);

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 28 01 00 00    	sub    $0x128,%esp
	char Line[255] ;
	char Chose ;
	int numOfRep = 0;
  800041:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	do
	{
		numOfRep++ ;
  800048:	ff 45 f0             	incl   -0x10(%ebp)
		//2012: lock the interrupt
		sys_lock_cons();
  80004b:	e8 e6 27 00 00       	call   802836 <sys_lock_cons>

		cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 00 38 80 00       	push   $0x803800
  800058:	e8 28 0c 00 00       	call   800c85 <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 02 38 80 00       	push   $0x803802
  800068:	e8 18 0c 00 00       	call   800c85 <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 18 38 80 00       	push   $0x803818
  800078:	e8 08 0c 00 00       	call   800c85 <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 02 38 80 00       	push   $0x803802
  800088:	e8 f8 0b 00 00       	call   800c85 <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 00 38 80 00       	push   $0x803800
  800098:	e8 e8 0b 00 00       	call   800c85 <cprintf>
  80009d:	83 c4 10             	add    $0x10,%esp
		int NumOfElements = 100000;
  8000a0:	c7 45 ec a0 86 01 00 	movl   $0x186a0,-0x14(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  8000a7:	83 ec 08             	sub    $0x8,%esp
  8000aa:	ff 75 ec             	pushl  -0x14(%ebp)
  8000ad:	68 30 38 80 00       	push   $0x803830
  8000b2:	e8 ce 0b 00 00       	call   800c85 <cprintf>
  8000b7:	83 c4 10             	add    $0x10,%esp

		cprintf("Chose the initialization method:\n") ;
  8000ba:	83 ec 0c             	sub    $0xc,%esp
  8000bd:	68 54 38 80 00       	push   $0x803854
  8000c2:	e8 be 0b 00 00       	call   800c85 <cprintf>
  8000c7:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000ca:	83 ec 0c             	sub    $0xc,%esp
  8000cd:	68 76 38 80 00       	push   $0x803876
  8000d2:	e8 ae 0b 00 00       	call   800c85 <cprintf>
  8000d7:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000da:	83 ec 0c             	sub    $0xc,%esp
  8000dd:	68 84 38 80 00       	push   $0x803884
  8000e2:	e8 9e 0b 00 00       	call   800c85 <cprintf>
  8000e7:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000ea:	83 ec 0c             	sub    $0xc,%esp
  8000ed:	68 93 38 80 00       	push   $0x803893
  8000f2:	e8 8e 0b 00 00       	call   800c85 <cprintf>
  8000f7:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000fa:	83 ec 0c             	sub    $0xc,%esp
  8000fd:	68 a3 38 80 00       	push   $0x8038a3
  800102:	e8 7e 0b 00 00       	call   800c85 <cprintf>
  800107:	83 c4 10             	add    $0x10,%esp
			Chose = 'c' ;
  80010a:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
			cputchar(Chose);
  80010e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800112:	83 ec 0c             	sub    $0xc,%esp
  800115:	50                   	push   %eax
  800116:	e8 de 05 00 00       	call   8006f9 <cputchar>
  80011b:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  80011e:	83 ec 0c             	sub    $0xc,%esp
  800121:	6a 0a                	push   $0xa
  800123:	e8 d1 05 00 00       	call   8006f9 <cputchar>
  800128:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  80012b:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  80012f:	74 0c                	je     80013d <_main+0x105>
  800131:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800135:	74 06                	je     80013d <_main+0x105>
  800137:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  80013b:	75 bd                	jne    8000fa <_main+0xc2>

		//2012: lock the interrupt
		sys_unlock_cons();
  80013d:	e8 0e 27 00 00       	call   802850 <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800142:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800145:	c1 e0 02             	shl    $0x2,%eax
  800148:	83 ec 0c             	sub    $0xc,%esp
  80014b:	50                   	push   %eax
  80014c:	e8 d2 1a 00 00       	call   801c23 <malloc>
  800151:	83 c4 10             	add    $0x10,%esp
  800154:	89 45 e8             	mov    %eax,-0x18(%ebp)

		int  i ;
		switch (Chose)
  800157:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80015b:	83 f8 62             	cmp    $0x62,%eax
  80015e:	74 1d                	je     80017d <_main+0x145>
  800160:	83 f8 63             	cmp    $0x63,%eax
  800163:	74 2b                	je     800190 <_main+0x158>
  800165:	83 f8 61             	cmp    $0x61,%eax
  800168:	75 39                	jne    8001a3 <_main+0x16b>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  80016a:	83 ec 08             	sub    $0x8,%esp
  80016d:	ff 75 ec             	pushl  -0x14(%ebp)
  800170:	ff 75 e8             	pushl  -0x18(%ebp)
  800173:	e8 e7 01 00 00       	call   80035f <InitializeAscending>
  800178:	83 c4 10             	add    $0x10,%esp
			break ;
  80017b:	eb 37                	jmp    8001b4 <_main+0x17c>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  80017d:	83 ec 08             	sub    $0x8,%esp
  800180:	ff 75 ec             	pushl  -0x14(%ebp)
  800183:	ff 75 e8             	pushl  -0x18(%ebp)
  800186:	e8 05 02 00 00       	call   800390 <InitializeIdentical>
  80018b:	83 c4 10             	add    $0x10,%esp
			break ;
  80018e:	eb 24                	jmp    8001b4 <_main+0x17c>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  800190:	83 ec 08             	sub    $0x8,%esp
  800193:	ff 75 ec             	pushl  -0x14(%ebp)
  800196:	ff 75 e8             	pushl  -0x18(%ebp)
  800199:	e8 27 02 00 00       	call   8003c5 <InitializeSemiRandom>
  80019e:	83 c4 10             	add    $0x10,%esp
			break ;
  8001a1:	eb 11                	jmp    8001b4 <_main+0x17c>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  8001a3:	83 ec 08             	sub    $0x8,%esp
  8001a6:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a9:	ff 75 e8             	pushl  -0x18(%ebp)
  8001ac:	e8 14 02 00 00       	call   8003c5 <InitializeSemiRandom>
  8001b1:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  8001b4:	83 ec 04             	sub    $0x4,%esp
  8001b7:	ff 75 ec             	pushl  -0x14(%ebp)
  8001ba:	6a 01                	push   $0x1
  8001bc:	ff 75 e8             	pushl  -0x18(%ebp)
  8001bf:	e8 e0 02 00 00       	call   8004a4 <MSort>
  8001c4:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001c7:	e8 6a 26 00 00       	call   802836 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001cc:	83 ec 0c             	sub    $0xc,%esp
  8001cf:	68 ac 38 80 00       	push   $0x8038ac
  8001d4:	e8 ac 0a 00 00       	call   800c85 <cprintf>
  8001d9:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001dc:	e8 6f 26 00 00       	call   802850 <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001e1:	83 ec 08             	sub    $0x8,%esp
  8001e4:	ff 75 ec             	pushl  -0x14(%ebp)
  8001e7:	ff 75 e8             	pushl  -0x18(%ebp)
  8001ea:	e8 c6 00 00 00       	call   8002b5 <CheckSorted>
  8001ef:	83 c4 10             	add    $0x10,%esp
  8001f2:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001f5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8001f9:	75 14                	jne    80020f <_main+0x1d7>
  8001fb:	83 ec 04             	sub    $0x4,%esp
  8001fe:	68 e0 38 80 00       	push   $0x8038e0
  800203:	6a 4e                	push   $0x4e
  800205:	68 02 39 80 00       	push   $0x803902
  80020a:	e8 a8 07 00 00       	call   8009b7 <_panic>
		else
		{
			sys_lock_cons();
  80020f:	e8 22 26 00 00       	call   802836 <sys_lock_cons>
			cprintf("===============================================\n") ;
  800214:	83 ec 0c             	sub    $0xc,%esp
  800217:	68 14 39 80 00       	push   $0x803914
  80021c:	e8 64 0a 00 00       	call   800c85 <cprintf>
  800221:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  800224:	83 ec 0c             	sub    $0xc,%esp
  800227:	68 48 39 80 00       	push   $0x803948
  80022c:	e8 54 0a 00 00       	call   800c85 <cprintf>
  800231:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  800234:	83 ec 0c             	sub    $0xc,%esp
  800237:	68 7c 39 80 00       	push   $0x80397c
  80023c:	e8 44 0a 00 00       	call   800c85 <cprintf>
  800241:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  800244:	e8 07 26 00 00       	call   802850 <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  800249:	e8 e8 25 00 00       	call   802836 <sys_lock_cons>
		Chose = 0 ;
  80024e:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
		while (Chose != 'y' && Chose != 'n')
  800252:	eb 3e                	jmp    800292 <_main+0x25a>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  800254:	83 ec 0c             	sub    $0xc,%esp
  800257:	68 ae 39 80 00       	push   $0x8039ae
  80025c:	e8 24 0a 00 00       	call   800c85 <cprintf>
  800261:	83 c4 10             	add    $0x10,%esp
			Chose = 'n' ;
  800264:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
			cputchar(Chose);
  800268:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80026c:	83 ec 0c             	sub    $0xc,%esp
  80026f:	50                   	push   %eax
  800270:	e8 84 04 00 00       	call   8006f9 <cputchar>
  800275:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800278:	83 ec 0c             	sub    $0xc,%esp
  80027b:	6a 0a                	push   $0xa
  80027d:	e8 77 04 00 00       	call   8006f9 <cputchar>
  800282:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800285:	83 ec 0c             	sub    $0xc,%esp
  800288:	6a 0a                	push   $0xa
  80028a:	e8 6a 04 00 00       	call   8006f9 <cputchar>
  80028f:	83 c4 10             	add    $0x10,%esp

		//free(Elements) ;

		sys_lock_cons();
		Chose = 0 ;
		while (Chose != 'y' && Chose != 'n')
  800292:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  800296:	74 06                	je     80029e <_main+0x266>
  800298:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  80029c:	75 b6                	jne    800254 <_main+0x21c>
			Chose = 'n' ;
			cputchar(Chose);
			cputchar('\n');
			cputchar('\n');
		}
		sys_unlock_cons();
  80029e:	e8 ad 25 00 00       	call   802850 <sys_unlock_cons>

	} while (Chose == 'y');
  8002a3:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002a7:	0f 84 9b fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  8002ad:	e8 04 29 00 00       	call   802bb6 <inctst>

}
  8002b2:	90                   	nop
  8002b3:	c9                   	leave  
  8002b4:	c3                   	ret    

008002b5 <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8002b5:	55                   	push   %ebp
  8002b6:	89 e5                	mov    %esp,%ebp
  8002b8:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8002bb:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002c2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8002c9:	eb 33                	jmp    8002fe <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8002cb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002ce:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8002d8:	01 d0                	add    %edx,%eax
  8002da:	8b 10                	mov    (%eax),%edx
  8002dc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002df:	40                   	inc    %eax
  8002e0:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8002ea:	01 c8                	add    %ecx,%eax
  8002ec:	8b 00                	mov    (%eax),%eax
  8002ee:	39 c2                	cmp    %eax,%edx
  8002f0:	7e 09                	jle    8002fb <CheckSorted+0x46>
		{
			Sorted = 0 ;
  8002f2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  8002f9:	eb 0c                	jmp    800307 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002fb:	ff 45 f8             	incl   -0x8(%ebp)
  8002fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800301:	48                   	dec    %eax
  800302:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800305:	7f c4                	jg     8002cb <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  800307:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80030a:	c9                   	leave  
  80030b:	c3                   	ret    

0080030c <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  80030c:	55                   	push   %ebp
  80030d:	89 e5                	mov    %esp,%ebp
  80030f:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800312:	8b 45 0c             	mov    0xc(%ebp),%eax
  800315:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80031c:	8b 45 08             	mov    0x8(%ebp),%eax
  80031f:	01 d0                	add    %edx,%eax
  800321:	8b 00                	mov    (%eax),%eax
  800323:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800326:	8b 45 0c             	mov    0xc(%ebp),%eax
  800329:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800330:	8b 45 08             	mov    0x8(%ebp),%eax
  800333:	01 c2                	add    %eax,%edx
  800335:	8b 45 10             	mov    0x10(%ebp),%eax
  800338:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80033f:	8b 45 08             	mov    0x8(%ebp),%eax
  800342:	01 c8                	add    %ecx,%eax
  800344:	8b 00                	mov    (%eax),%eax
  800346:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  800348:	8b 45 10             	mov    0x10(%ebp),%eax
  80034b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800352:	8b 45 08             	mov    0x8(%ebp),%eax
  800355:	01 c2                	add    %eax,%edx
  800357:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80035a:	89 02                	mov    %eax,(%edx)
}
  80035c:	90                   	nop
  80035d:	c9                   	leave  
  80035e:	c3                   	ret    

0080035f <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  80035f:	55                   	push   %ebp
  800360:	89 e5                	mov    %esp,%ebp
  800362:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800365:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80036c:	eb 17                	jmp    800385 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  80036e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800371:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800378:	8b 45 08             	mov    0x8(%ebp),%eax
  80037b:	01 c2                	add    %eax,%edx
  80037d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800380:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800382:	ff 45 fc             	incl   -0x4(%ebp)
  800385:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800388:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80038b:	7c e1                	jl     80036e <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  80038d:	90                   	nop
  80038e:	c9                   	leave  
  80038f:	c3                   	ret    

00800390 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  800390:	55                   	push   %ebp
  800391:	89 e5                	mov    %esp,%ebp
  800393:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800396:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80039d:	eb 1b                	jmp    8003ba <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  80039f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003a2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8003ac:	01 c2                	add    %eax,%edx
  8003ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003b1:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8003b4:	48                   	dec    %eax
  8003b5:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003b7:	ff 45 fc             	incl   -0x4(%ebp)
  8003ba:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003bd:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8003c0:	7c dd                	jl     80039f <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8003c2:	90                   	nop
  8003c3:	c9                   	leave  
  8003c4:	c3                   	ret    

008003c5 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8003c5:	55                   	push   %ebp
  8003c6:	89 e5                	mov    %esp,%ebp
  8003c8:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8003cb:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003ce:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8003d3:	f7 e9                	imul   %ecx
  8003d5:	c1 f9 1f             	sar    $0x1f,%ecx
  8003d8:	89 d0                	mov    %edx,%eax
  8003da:	29 c8                	sub    %ecx,%eax
  8003dc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8003df:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8003e3:	75 07                	jne    8003ec <InitializeSemiRandom+0x27>
			Repetition = 3;
  8003e5:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8003ec:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003f3:	eb 1e                	jmp    800413 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  8003f5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003f8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800402:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800405:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800408:	99                   	cltd   
  800409:	f7 7d f8             	idivl  -0x8(%ebp)
  80040c:	89 d0                	mov    %edx,%eax
  80040e:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
			Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800410:	ff 45 fc             	incl   -0x4(%ebp)
  800413:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800416:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800419:	7c da                	jl     8003f5 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  80041b:	90                   	nop
  80041c:	c9                   	leave  
  80041d:	c3                   	ret    

0080041e <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  80041e:	55                   	push   %ebp
  80041f:	89 e5                	mov    %esp,%ebp
  800421:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800424:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80042b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800432:	eb 42                	jmp    800476 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800434:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800437:	99                   	cltd   
  800438:	f7 7d f0             	idivl  -0x10(%ebp)
  80043b:	89 d0                	mov    %edx,%eax
  80043d:	85 c0                	test   %eax,%eax
  80043f:	75 10                	jne    800451 <PrintElements+0x33>
			cprintf("\n");
  800441:	83 ec 0c             	sub    $0xc,%esp
  800444:	68 00 38 80 00       	push   $0x803800
  800449:	e8 37 08 00 00       	call   800c85 <cprintf>
  80044e:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800451:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800454:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80045b:	8b 45 08             	mov    0x8(%ebp),%eax
  80045e:	01 d0                	add    %edx,%eax
  800460:	8b 00                	mov    (%eax),%eax
  800462:	83 ec 08             	sub    $0x8,%esp
  800465:	50                   	push   %eax
  800466:	68 cc 39 80 00       	push   $0x8039cc
  80046b:	e8 15 08 00 00       	call   800c85 <cprintf>
  800470:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800473:	ff 45 f4             	incl   -0xc(%ebp)
  800476:	8b 45 0c             	mov    0xc(%ebp),%eax
  800479:	48                   	dec    %eax
  80047a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80047d:	7f b5                	jg     800434 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  80047f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800482:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800489:	8b 45 08             	mov    0x8(%ebp),%eax
  80048c:	01 d0                	add    %edx,%eax
  80048e:	8b 00                	mov    (%eax),%eax
  800490:	83 ec 08             	sub    $0x8,%esp
  800493:	50                   	push   %eax
  800494:	68 d1 39 80 00       	push   $0x8039d1
  800499:	e8 e7 07 00 00       	call   800c85 <cprintf>
  80049e:	83 c4 10             	add    $0x10,%esp

}
  8004a1:	90                   	nop
  8004a2:	c9                   	leave  
  8004a3:	c3                   	ret    

008004a4 <MSort>:


void MSort(int* A, int p, int r)
{
  8004a4:	55                   	push   %ebp
  8004a5:	89 e5                	mov    %esp,%ebp
  8004a7:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  8004aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004ad:	3b 45 10             	cmp    0x10(%ebp),%eax
  8004b0:	7d 54                	jge    800506 <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  8004b2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8004b8:	01 d0                	add    %edx,%eax
  8004ba:	89 c2                	mov    %eax,%edx
  8004bc:	c1 ea 1f             	shr    $0x1f,%edx
  8004bf:	01 d0                	add    %edx,%eax
  8004c1:	d1 f8                	sar    %eax
  8004c3:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  8004c6:	83 ec 04             	sub    $0x4,%esp
  8004c9:	ff 75 f4             	pushl  -0xc(%ebp)
  8004cc:	ff 75 0c             	pushl  0xc(%ebp)
  8004cf:	ff 75 08             	pushl  0x8(%ebp)
  8004d2:	e8 cd ff ff ff       	call   8004a4 <MSort>
  8004d7:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  8004da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004dd:	40                   	inc    %eax
  8004de:	83 ec 04             	sub    $0x4,%esp
  8004e1:	ff 75 10             	pushl  0x10(%ebp)
  8004e4:	50                   	push   %eax
  8004e5:	ff 75 08             	pushl  0x8(%ebp)
  8004e8:	e8 b7 ff ff ff       	call   8004a4 <MSort>
  8004ed:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  8004f0:	ff 75 10             	pushl  0x10(%ebp)
  8004f3:	ff 75 f4             	pushl  -0xc(%ebp)
  8004f6:	ff 75 0c             	pushl  0xc(%ebp)
  8004f9:	ff 75 08             	pushl  0x8(%ebp)
  8004fc:	e8 08 00 00 00       	call   800509 <Merge>
  800501:	83 c4 10             	add    $0x10,%esp
  800504:	eb 01                	jmp    800507 <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  800506:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  800507:	c9                   	leave  
  800508:	c3                   	ret    

00800509 <Merge>:

void Merge(int* A, int p, int q, int r)
{
  800509:	55                   	push   %ebp
  80050a:	89 e5                	mov    %esp,%ebp
  80050c:	83 ec 38             	sub    $0x38,%esp
	int leftCapacity = q - p + 1;
  80050f:	8b 45 10             	mov    0x10(%ebp),%eax
  800512:	2b 45 0c             	sub    0xc(%ebp),%eax
  800515:	40                   	inc    %eax
  800516:	89 45 e0             	mov    %eax,-0x20(%ebp)

	int rightCapacity = r - q;
  800519:	8b 45 14             	mov    0x14(%ebp),%eax
  80051c:	2b 45 10             	sub    0x10(%ebp),%eax
  80051f:	89 45 dc             	mov    %eax,-0x24(%ebp)

	int leftIndex = 0;
  800522:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	int rightIndex = 0;
  800529:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	int* Left = malloc(sizeof(int) * leftCapacity);
  800530:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800533:	c1 e0 02             	shl    $0x2,%eax
  800536:	83 ec 0c             	sub    $0xc,%esp
  800539:	50                   	push   %eax
  80053a:	e8 e4 16 00 00       	call   801c23 <malloc>
  80053f:	83 c4 10             	add    $0x10,%esp
  800542:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800545:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800548:	c1 e0 02             	shl    $0x2,%eax
  80054b:	83 ec 0c             	sub    $0xc,%esp
  80054e:	50                   	push   %eax
  80054f:	e8 cf 16 00 00       	call   801c23 <malloc>
  800554:	83 c4 10             	add    $0x10,%esp
  800557:	89 45 d4             	mov    %eax,-0x2c(%ebp)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  80055a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800561:	eb 2f                	jmp    800592 <Merge+0x89>
	{
		Left[i] = A[p + i - 1];
  800563:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800566:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80056d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800570:	01 c2                	add    %eax,%edx
  800572:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800575:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800578:	01 c8                	add    %ecx,%eax
  80057a:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80057f:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800586:	8b 45 08             	mov    0x8(%ebp),%eax
  800589:	01 c8                	add    %ecx,%eax
  80058b:	8b 00                	mov    (%eax),%eax
  80058d:	89 02                	mov    %eax,(%edx)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  80058f:	ff 45 ec             	incl   -0x14(%ebp)
  800592:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800595:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  800598:	7c c9                	jl     800563 <Merge+0x5a>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  80059a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005a1:	eb 2a                	jmp    8005cd <Merge+0xc4>
	{
		Right[j] = A[q + j];
  8005a3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005a6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005ad:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005b0:	01 c2                	add    %eax,%edx
  8005b2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8005b5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005b8:	01 c8                	add    %ecx,%eax
  8005ba:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c4:	01 c8                	add    %ecx,%eax
  8005c6:	8b 00                	mov    (%eax),%eax
  8005c8:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005ca:	ff 45 e8             	incl   -0x18(%ebp)
  8005cd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005d0:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005d3:	7c ce                	jl     8005a3 <Merge+0x9a>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8005d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005d8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8005db:	e9 0a 01 00 00       	jmp    8006ea <Merge+0x1e1>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  8005e0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005e3:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8005e6:	0f 8d 95 00 00 00    	jge    800681 <Merge+0x178>
  8005ec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005ef:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005f2:	0f 8d 89 00 00 00    	jge    800681 <Merge+0x178>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  8005f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005fb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800602:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800605:	01 d0                	add    %edx,%eax
  800607:	8b 10                	mov    (%eax),%edx
  800609:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80060c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800613:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800616:	01 c8                	add    %ecx,%eax
  800618:	8b 00                	mov    (%eax),%eax
  80061a:	39 c2                	cmp    %eax,%edx
  80061c:	7d 33                	jge    800651 <Merge+0x148>
			{
				A[k - 1] = Left[leftIndex++];
  80061e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800621:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800626:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80062d:	8b 45 08             	mov    0x8(%ebp),%eax
  800630:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800633:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800636:	8d 50 01             	lea    0x1(%eax),%edx
  800639:	89 55 f4             	mov    %edx,-0xc(%ebp)
  80063c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800643:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800646:	01 d0                	add    %edx,%eax
  800648:	8b 00                	mov    (%eax),%eax
  80064a:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  80064c:	e9 96 00 00 00       	jmp    8006e7 <Merge+0x1de>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  800651:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800654:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800659:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800660:	8b 45 08             	mov    0x8(%ebp),%eax
  800663:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800666:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800669:	8d 50 01             	lea    0x1(%eax),%edx
  80066c:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80066f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800676:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800679:	01 d0                	add    %edx,%eax
  80067b:	8b 00                	mov    (%eax),%eax
  80067d:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  80067f:	eb 66                	jmp    8006e7 <Merge+0x1de>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  800681:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800684:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  800687:	7d 30                	jge    8006b9 <Merge+0x1b0>
		{
			A[k - 1] = Left[leftIndex++];
  800689:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80068c:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800691:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800698:	8b 45 08             	mov    0x8(%ebp),%eax
  80069b:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80069e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006a1:	8d 50 01             	lea    0x1(%eax),%edx
  8006a4:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8006a7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006ae:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006b1:	01 d0                	add    %edx,%eax
  8006b3:	8b 00                	mov    (%eax),%eax
  8006b5:	89 01                	mov    %eax,(%ecx)
  8006b7:	eb 2e                	jmp    8006e7 <Merge+0x1de>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  8006b9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006bc:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006c1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8006cb:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006d1:	8d 50 01             	lea    0x1(%eax),%edx
  8006d4:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8006d7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006de:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8006e1:	01 d0                	add    %edx,%eax
  8006e3:	8b 00                	mov    (%eax),%eax
  8006e5:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8006e7:	ff 45 e4             	incl   -0x1c(%ebp)
  8006ea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006ed:	3b 45 14             	cmp    0x14(%ebp),%eax
  8006f0:	0f 8e ea fe ff ff    	jle    8005e0 <Merge+0xd7>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

}
  8006f6:	90                   	nop
  8006f7:	c9                   	leave  
  8006f8:	c3                   	ret    

008006f9 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8006f9:	55                   	push   %ebp
  8006fa:	89 e5                	mov    %esp,%ebp
  8006fc:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8006ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800702:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  800705:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800709:	83 ec 0c             	sub    $0xc,%esp
  80070c:	50                   	push   %eax
  80070d:	e8 6c 22 00 00       	call   80297e <sys_cputc>
  800712:	83 c4 10             	add    $0x10,%esp
}
  800715:	90                   	nop
  800716:	c9                   	leave  
  800717:	c3                   	ret    

00800718 <getchar>:


int
getchar(void)
{
  800718:	55                   	push   %ebp
  800719:	89 e5                	mov    %esp,%ebp
  80071b:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  80071e:	e8 fa 20 00 00       	call   80281d <sys_cgetc>
  800723:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800726:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80072a:	74 f2                	je     80071e <getchar+0x6>
	return c;
  80072c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80072f:	c9                   	leave  
  800730:	c3                   	ret    

00800731 <iscons>:

int iscons(int fdnum)
{
  800731:	55                   	push   %ebp
  800732:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800734:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800739:	5d                   	pop    %ebp
  80073a:	c3                   	ret    

0080073b <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80073b:	55                   	push   %ebp
  80073c:	89 e5                	mov    %esp,%ebp
  80073e:	57                   	push   %edi
  80073f:	56                   	push   %esi
  800740:	53                   	push   %ebx
  800741:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800747:	e8 62 23 00 00       	call   802aae <sys_getenvindex>
  80074c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80074f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800752:	89 d0                	mov    %edx,%eax
  800754:	c1 e0 03             	shl    $0x3,%eax
  800757:	01 d0                	add    %edx,%eax
  800759:	c1 e0 05             	shl    $0x5,%eax
  80075c:	01 d0                	add    %edx,%eax
  80075e:	c1 e0 04             	shl    $0x4,%eax
  800761:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800766:	a3 24 50 80 00       	mov    %eax,0x805024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80076b:	a1 24 50 80 00       	mov    0x805024,%eax
  800770:	8a 40 10             	mov    0x10(%eax),%al
  800773:	84 c0                	test   %al,%al
  800775:	74 0d                	je     800784 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800777:	a1 24 50 80 00       	mov    0x805024,%eax
  80077c:	83 c0 10             	add    $0x10,%eax
  80077f:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800784:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800788:	7e 0a                	jle    800794 <libmain+0x59>
		binaryname = argv[0];
  80078a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80078d:	8b 00                	mov    (%eax),%eax
  80078f:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  800794:	83 ec 08             	sub    $0x8,%esp
  800797:	ff 75 0c             	pushl  0xc(%ebp)
  80079a:	ff 75 08             	pushl  0x8(%ebp)
  80079d:	e8 96 f8 ff ff       	call   800038 <_main>
  8007a2:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8007a5:	a1 00 50 80 00       	mov    0x805000,%eax
  8007aa:	85 c0                	test   %eax,%eax
  8007ac:	0f 84 d3 01 00 00    	je     800985 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007b2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007b8:	bb 53 3b 80 00       	mov    $0x803b53,%ebx
  8007bd:	ba 0e 00 00 00       	mov    $0xe,%edx
  8007c2:	89 c7                	mov    %eax,%edi
  8007c4:	89 de                	mov    %ebx,%esi
  8007c6:	89 d1                	mov    %edx,%ecx
  8007c8:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8007ca:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8007d0:	b9 56 00 00 00       	mov    $0x56,%ecx
  8007d5:	b0 00                	mov    $0x0,%al
  8007d7:	89 d7                	mov    %edx,%edi
  8007d9:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8007db:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8007e2:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8007e5:	83 ec 08             	sub    $0x8,%esp
  8007e8:	50                   	push   %eax
  8007e9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007ef:	50                   	push   %eax
  8007f0:	e8 b9 24 00 00       	call   802cae <sys_utilities>
  8007f5:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8007f8:	e8 39 20 00 00       	call   802836 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8007fd:	83 ec 0c             	sub    $0xc,%esp
  800800:	68 f0 39 80 00       	push   $0x8039f0
  800805:	e8 7b 04 00 00       	call   800c85 <cprintf>
  80080a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80080d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800810:	85 c0                	test   %eax,%eax
  800812:	74 58                	je     80086c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800814:	e8 b3 24 00 00       	call   802ccc <sys_get_optimal_num_faults>
  800819:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80081c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800822:	bb b7 3b 80 00       	mov    $0x803bb7,%ebx
  800827:	ba 11 00 00 00       	mov    $0x11,%edx
  80082c:	89 c7                	mov    %eax,%edi
  80082e:	89 de                	mov    %ebx,%esi
  800830:	89 d1                	mov    %edx,%ecx
  800832:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800834:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800837:	b9 53 00 00 00       	mov    $0x53,%ecx
  80083c:	b0 00                	mov    $0x0,%al
  80083e:	89 d7                	mov    %edx,%edi
  800840:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800842:	83 ec 08             	sub    $0x8,%esp
  800845:	ff 75 dc             	pushl  -0x24(%ebp)
  800848:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80084e:	50                   	push   %eax
  80084f:	e8 5a 24 00 00       	call   802cae <sys_utilities>
  800854:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800857:	83 ec 08             	sub    $0x8,%esp
  80085a:	ff 75 dc             	pushl  -0x24(%ebp)
  80085d:	68 18 3a 80 00       	push   $0x803a18
  800862:	e8 1e 04 00 00       	call   800c85 <cprintf>
  800867:	83 c4 10             	add    $0x10,%esp
  80086a:	eb 59                	jmp    8008c5 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80086c:	a1 24 50 80 00       	mov    0x805024,%eax
  800871:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800877:	a1 24 50 80 00       	mov    0x805024,%eax
  80087c:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800882:	83 ec 04             	sub    $0x4,%esp
  800885:	52                   	push   %edx
  800886:	50                   	push   %eax
  800887:	68 3c 3a 80 00       	push   $0x803a3c
  80088c:	e8 f4 03 00 00       	call   800c85 <cprintf>
  800891:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800894:	a1 24 50 80 00       	mov    0x805024,%eax
  800899:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80089f:	a1 24 50 80 00       	mov    0x805024,%eax
  8008a4:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8008aa:	a1 24 50 80 00       	mov    0x805024,%eax
  8008af:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8008b5:	51                   	push   %ecx
  8008b6:	52                   	push   %edx
  8008b7:	50                   	push   %eax
  8008b8:	68 68 3a 80 00       	push   $0x803a68
  8008bd:	e8 c3 03 00 00       	call   800c85 <cprintf>
  8008c2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8008c5:	a1 24 50 80 00       	mov    0x805024,%eax
  8008ca:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8008d0:	83 ec 08             	sub    $0x8,%esp
  8008d3:	50                   	push   %eax
  8008d4:	68 c5 3a 80 00       	push   $0x803ac5
  8008d9:	e8 a7 03 00 00       	call   800c85 <cprintf>
  8008de:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8008e1:	83 ec 0c             	sub    $0xc,%esp
  8008e4:	68 de 3a 80 00       	push   $0x803ade
  8008e9:	e8 97 03 00 00       	call   800c85 <cprintf>
  8008ee:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8008f1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8008f8:	eb 28                	jmp    800922 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8008fa:	a1 24 50 80 00       	mov    0x805024,%eax
  8008ff:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800902:	81 c2 74 04 00 00    	add    $0x474,%edx
  800908:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80090b:	83 ec 04             	sub    $0x4,%esp
  80090e:	50                   	push   %eax
  80090f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800912:	68 fa 3a 80 00       	push   $0x803afa
  800917:	e8 69 03 00 00       	call   800c85 <cprintf>
  80091c:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80091f:	ff 45 e4             	incl   -0x1c(%ebp)
  800922:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800926:	7e d2                	jle    8008fa <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800928:	83 ec 0c             	sub    $0xc,%esp
  80092b:	68 09 3b 80 00       	push   $0x803b09
  800930:	e8 50 03 00 00       	call   800c85 <cprintf>
  800935:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800938:	a1 24 50 80 00       	mov    0x805024,%eax
  80093d:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800943:	83 ec 08             	sub    $0x8,%esp
  800946:	50                   	push   %eax
  800947:	68 10 3b 80 00       	push   $0x803b10
  80094c:	e8 34 03 00 00       	call   800c85 <cprintf>
  800951:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800954:	a1 24 50 80 00       	mov    0x805024,%eax
  800959:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80095f:	83 ec 08             	sub    $0x8,%esp
  800962:	50                   	push   %eax
  800963:	68 30 3b 80 00       	push   $0x803b30
  800968:	e8 18 03 00 00       	call   800c85 <cprintf>
  80096d:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800970:	83 ec 0c             	sub    $0xc,%esp
  800973:	68 f0 39 80 00       	push   $0x8039f0
  800978:	e8 08 03 00 00       	call   800c85 <cprintf>
  80097d:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800980:	e8 cb 1e 00 00       	call   802850 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800985:	e8 1f 00 00 00       	call   8009a9 <exit>
}
  80098a:	90                   	nop
  80098b:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80098e:	5b                   	pop    %ebx
  80098f:	5e                   	pop    %esi
  800990:	5f                   	pop    %edi
  800991:	5d                   	pop    %ebp
  800992:	c3                   	ret    

00800993 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800993:	55                   	push   %ebp
  800994:	89 e5                	mov    %esp,%ebp
  800996:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800999:	83 ec 0c             	sub    $0xc,%esp
  80099c:	6a 00                	push   $0x0
  80099e:	e8 d7 20 00 00       	call   802a7a <sys_destroy_env>
  8009a3:	83 c4 10             	add    $0x10,%esp
}
  8009a6:	90                   	nop
  8009a7:	c9                   	leave  
  8009a8:	c3                   	ret    

008009a9 <exit>:

void
exit(void)
{
  8009a9:	55                   	push   %ebp
  8009aa:	89 e5                	mov    %esp,%ebp
  8009ac:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009af:	e8 2c 21 00 00       	call   802ae0 <sys_exit_env>
}
  8009b4:	90                   	nop
  8009b5:	c9                   	leave  
  8009b6:	c3                   	ret    

008009b7 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8009b7:	55                   	push   %ebp
  8009b8:	89 e5                	mov    %esp,%ebp
  8009ba:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009bd:	8d 45 10             	lea    0x10(%ebp),%eax
  8009c0:	83 c0 04             	add    $0x4,%eax
  8009c3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009c6:	a1 28 51 90 00       	mov    0x905128,%eax
  8009cb:	85 c0                	test   %eax,%eax
  8009cd:	74 16                	je     8009e5 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009cf:	a1 28 51 90 00       	mov    0x905128,%eax
  8009d4:	83 ec 08             	sub    $0x8,%esp
  8009d7:	50                   	push   %eax
  8009d8:	68 1c 3c 80 00       	push   $0x803c1c
  8009dd:	e8 a3 02 00 00       	call   800c85 <cprintf>
  8009e2:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009e5:	a1 04 50 80 00       	mov    0x805004,%eax
  8009ea:	83 ec 0c             	sub    $0xc,%esp
  8009ed:	ff 75 0c             	pushl  0xc(%ebp)
  8009f0:	ff 75 08             	pushl  0x8(%ebp)
  8009f3:	50                   	push   %eax
  8009f4:	68 24 3c 80 00       	push   $0x803c24
  8009f9:	6a 74                	push   $0x74
  8009fb:	e8 b2 02 00 00       	call   800cb2 <cprintf_colored>
  800a00:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a03:	8b 45 10             	mov    0x10(%ebp),%eax
  800a06:	83 ec 08             	sub    $0x8,%esp
  800a09:	ff 75 f4             	pushl  -0xc(%ebp)
  800a0c:	50                   	push   %eax
  800a0d:	e8 04 02 00 00       	call   800c16 <vcprintf>
  800a12:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a15:	83 ec 08             	sub    $0x8,%esp
  800a18:	6a 00                	push   $0x0
  800a1a:	68 4c 3c 80 00       	push   $0x803c4c
  800a1f:	e8 f2 01 00 00       	call   800c16 <vcprintf>
  800a24:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a27:	e8 7d ff ff ff       	call   8009a9 <exit>

	// should not return here
	while (1) ;
  800a2c:	eb fe                	jmp    800a2c <_panic+0x75>

00800a2e <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a2e:	55                   	push   %ebp
  800a2f:	89 e5                	mov    %esp,%ebp
  800a31:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a34:	a1 24 50 80 00       	mov    0x805024,%eax
  800a39:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a42:	39 c2                	cmp    %eax,%edx
  800a44:	74 14                	je     800a5a <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a46:	83 ec 04             	sub    $0x4,%esp
  800a49:	68 50 3c 80 00       	push   $0x803c50
  800a4e:	6a 26                	push   $0x26
  800a50:	68 9c 3c 80 00       	push   $0x803c9c
  800a55:	e8 5d ff ff ff       	call   8009b7 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a5a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a61:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a68:	e9 c5 00 00 00       	jmp    800b32 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a6d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a70:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a77:	8b 45 08             	mov    0x8(%ebp),%eax
  800a7a:	01 d0                	add    %edx,%eax
  800a7c:	8b 00                	mov    (%eax),%eax
  800a7e:	85 c0                	test   %eax,%eax
  800a80:	75 08                	jne    800a8a <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800a82:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800a85:	e9 a5 00 00 00       	jmp    800b2f <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800a8a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a91:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800a98:	eb 69                	jmp    800b03 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800a9a:	a1 24 50 80 00       	mov    0x805024,%eax
  800a9f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800aa5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800aa8:	89 d0                	mov    %edx,%eax
  800aaa:	01 c0                	add    %eax,%eax
  800aac:	01 d0                	add    %edx,%eax
  800aae:	c1 e0 03             	shl    $0x3,%eax
  800ab1:	01 c8                	add    %ecx,%eax
  800ab3:	8a 40 04             	mov    0x4(%eax),%al
  800ab6:	84 c0                	test   %al,%al
  800ab8:	75 46                	jne    800b00 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800aba:	a1 24 50 80 00       	mov    0x805024,%eax
  800abf:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800ac5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800ac8:	89 d0                	mov    %edx,%eax
  800aca:	01 c0                	add    %eax,%eax
  800acc:	01 d0                	add    %edx,%eax
  800ace:	c1 e0 03             	shl    $0x3,%eax
  800ad1:	01 c8                	add    %ecx,%eax
  800ad3:	8b 00                	mov    (%eax),%eax
  800ad5:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800ad8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800adb:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800ae0:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800ae2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ae5:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800aec:	8b 45 08             	mov    0x8(%ebp),%eax
  800aef:	01 c8                	add    %ecx,%eax
  800af1:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800af3:	39 c2                	cmp    %eax,%edx
  800af5:	75 09                	jne    800b00 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800af7:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800afe:	eb 15                	jmp    800b15 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b00:	ff 45 e8             	incl   -0x18(%ebp)
  800b03:	a1 24 50 80 00       	mov    0x805024,%eax
  800b08:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b0e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b11:	39 c2                	cmp    %eax,%edx
  800b13:	77 85                	ja     800a9a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b15:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b19:	75 14                	jne    800b2f <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b1b:	83 ec 04             	sub    $0x4,%esp
  800b1e:	68 a8 3c 80 00       	push   $0x803ca8
  800b23:	6a 3a                	push   $0x3a
  800b25:	68 9c 3c 80 00       	push   $0x803c9c
  800b2a:	e8 88 fe ff ff       	call   8009b7 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b2f:	ff 45 f0             	incl   -0x10(%ebp)
  800b32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b35:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b38:	0f 8c 2f ff ff ff    	jl     800a6d <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b3e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b45:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b4c:	eb 26                	jmp    800b74 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b4e:	a1 24 50 80 00       	mov    0x805024,%eax
  800b53:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800b59:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b5c:	89 d0                	mov    %edx,%eax
  800b5e:	01 c0                	add    %eax,%eax
  800b60:	01 d0                	add    %edx,%eax
  800b62:	c1 e0 03             	shl    $0x3,%eax
  800b65:	01 c8                	add    %ecx,%eax
  800b67:	8a 40 04             	mov    0x4(%eax),%al
  800b6a:	3c 01                	cmp    $0x1,%al
  800b6c:	75 03                	jne    800b71 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b6e:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b71:	ff 45 e0             	incl   -0x20(%ebp)
  800b74:	a1 24 50 80 00       	mov    0x805024,%eax
  800b79:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b7f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b82:	39 c2                	cmp    %eax,%edx
  800b84:	77 c8                	ja     800b4e <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800b86:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b89:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800b8c:	74 14                	je     800ba2 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800b8e:	83 ec 04             	sub    $0x4,%esp
  800b91:	68 fc 3c 80 00       	push   $0x803cfc
  800b96:	6a 44                	push   $0x44
  800b98:	68 9c 3c 80 00       	push   $0x803c9c
  800b9d:	e8 15 fe ff ff       	call   8009b7 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800ba2:	90                   	nop
  800ba3:	c9                   	leave  
  800ba4:	c3                   	ret    

00800ba5 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800ba5:	55                   	push   %ebp
  800ba6:	89 e5                	mov    %esp,%ebp
  800ba8:	53                   	push   %ebx
  800ba9:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800bac:	8b 45 0c             	mov    0xc(%ebp),%eax
  800baf:	8b 00                	mov    (%eax),%eax
  800bb1:	8d 48 01             	lea    0x1(%eax),%ecx
  800bb4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bb7:	89 0a                	mov    %ecx,(%edx)
  800bb9:	8b 55 08             	mov    0x8(%ebp),%edx
  800bbc:	88 d1                	mov    %dl,%cl
  800bbe:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bc1:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800bc5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc8:	8b 00                	mov    (%eax),%eax
  800bca:	3d ff 00 00 00       	cmp    $0xff,%eax
  800bcf:	75 30                	jne    800c01 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800bd1:	8b 15 2c 51 90 00    	mov    0x90512c,%edx
  800bd7:	a0 40 50 90 00       	mov    0x905040,%al
  800bdc:	0f b6 c0             	movzbl %al,%eax
  800bdf:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800be2:	8b 09                	mov    (%ecx),%ecx
  800be4:	89 cb                	mov    %ecx,%ebx
  800be6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800be9:	83 c1 08             	add    $0x8,%ecx
  800bec:	52                   	push   %edx
  800bed:	50                   	push   %eax
  800bee:	53                   	push   %ebx
  800bef:	51                   	push   %ecx
  800bf0:	e8 fd 1b 00 00       	call   8027f2 <sys_cputs>
  800bf5:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800bf8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bfb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c01:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c04:	8b 40 04             	mov    0x4(%eax),%eax
  800c07:	8d 50 01             	lea    0x1(%eax),%edx
  800c0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c0d:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c10:	90                   	nop
  800c11:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c14:	c9                   	leave  
  800c15:	c3                   	ret    

00800c16 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c16:	55                   	push   %ebp
  800c17:	89 e5                	mov    %esp,%ebp
  800c19:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c1f:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c26:	00 00 00 
	b.cnt = 0;
  800c29:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c30:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c33:	ff 75 0c             	pushl  0xc(%ebp)
  800c36:	ff 75 08             	pushl  0x8(%ebp)
  800c39:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c3f:	50                   	push   %eax
  800c40:	68 a5 0b 80 00       	push   $0x800ba5
  800c45:	e8 5a 02 00 00       	call   800ea4 <vprintfmt>
  800c4a:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c4d:	8b 15 2c 51 90 00    	mov    0x90512c,%edx
  800c53:	a0 40 50 90 00       	mov    0x905040,%al
  800c58:	0f b6 c0             	movzbl %al,%eax
  800c5b:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c61:	52                   	push   %edx
  800c62:	50                   	push   %eax
  800c63:	51                   	push   %ecx
  800c64:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c6a:	83 c0 08             	add    $0x8,%eax
  800c6d:	50                   	push   %eax
  800c6e:	e8 7f 1b 00 00       	call   8027f2 <sys_cputs>
  800c73:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c76:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
	return b.cnt;
  800c7d:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800c83:	c9                   	leave  
  800c84:	c3                   	ret    

00800c85 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800c85:	55                   	push   %ebp
  800c86:	89 e5                	mov    %esp,%ebp
  800c88:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c8b:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	va_start(ap, fmt);
  800c92:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c95:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800c98:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9b:	83 ec 08             	sub    $0x8,%esp
  800c9e:	ff 75 f4             	pushl  -0xc(%ebp)
  800ca1:	50                   	push   %eax
  800ca2:	e8 6f ff ff ff       	call   800c16 <vcprintf>
  800ca7:	83 c4 10             	add    $0x10,%esp
  800caa:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800cad:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cb0:	c9                   	leave  
  800cb1:	c3                   	ret    

00800cb2 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800cb2:	55                   	push   %ebp
  800cb3:	89 e5                	mov    %esp,%ebp
  800cb5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cb8:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800cbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc2:	c1 e0 08             	shl    $0x8,%eax
  800cc5:	a3 2c 51 90 00       	mov    %eax,0x90512c
	va_start(ap, fmt);
  800cca:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ccd:	83 c0 04             	add    $0x4,%eax
  800cd0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cd3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd6:	83 ec 08             	sub    $0x8,%esp
  800cd9:	ff 75 f4             	pushl  -0xc(%ebp)
  800cdc:	50                   	push   %eax
  800cdd:	e8 34 ff ff ff       	call   800c16 <vcprintf>
  800ce2:	83 c4 10             	add    $0x10,%esp
  800ce5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800ce8:	c7 05 2c 51 90 00 00 	movl   $0x700,0x90512c
  800cef:	07 00 00 

	return cnt;
  800cf2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cf5:	c9                   	leave  
  800cf6:	c3                   	ret    

00800cf7 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800cf7:	55                   	push   %ebp
  800cf8:	89 e5                	mov    %esp,%ebp
  800cfa:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800cfd:	e8 34 1b 00 00       	call   802836 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d02:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d05:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d08:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0b:	83 ec 08             	sub    $0x8,%esp
  800d0e:	ff 75 f4             	pushl  -0xc(%ebp)
  800d11:	50                   	push   %eax
  800d12:	e8 ff fe ff ff       	call   800c16 <vcprintf>
  800d17:	83 c4 10             	add    $0x10,%esp
  800d1a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d1d:	e8 2e 1b 00 00       	call   802850 <sys_unlock_cons>
	return cnt;
  800d22:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d25:	c9                   	leave  
  800d26:	c3                   	ret    

00800d27 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d27:	55                   	push   %ebp
  800d28:	89 e5                	mov    %esp,%ebp
  800d2a:	53                   	push   %ebx
  800d2b:	83 ec 14             	sub    $0x14,%esp
  800d2e:	8b 45 10             	mov    0x10(%ebp),%eax
  800d31:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d34:	8b 45 14             	mov    0x14(%ebp),%eax
  800d37:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d3a:	8b 45 18             	mov    0x18(%ebp),%eax
  800d3d:	ba 00 00 00 00       	mov    $0x0,%edx
  800d42:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d45:	77 55                	ja     800d9c <printnum+0x75>
  800d47:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d4a:	72 05                	jb     800d51 <printnum+0x2a>
  800d4c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d4f:	77 4b                	ja     800d9c <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d51:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d54:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d57:	8b 45 18             	mov    0x18(%ebp),%eax
  800d5a:	ba 00 00 00 00       	mov    $0x0,%edx
  800d5f:	52                   	push   %edx
  800d60:	50                   	push   %eax
  800d61:	ff 75 f4             	pushl  -0xc(%ebp)
  800d64:	ff 75 f0             	pushl  -0x10(%ebp)
  800d67:	e8 30 28 00 00       	call   80359c <__udivdi3>
  800d6c:	83 c4 10             	add    $0x10,%esp
  800d6f:	83 ec 04             	sub    $0x4,%esp
  800d72:	ff 75 20             	pushl  0x20(%ebp)
  800d75:	53                   	push   %ebx
  800d76:	ff 75 18             	pushl  0x18(%ebp)
  800d79:	52                   	push   %edx
  800d7a:	50                   	push   %eax
  800d7b:	ff 75 0c             	pushl  0xc(%ebp)
  800d7e:	ff 75 08             	pushl  0x8(%ebp)
  800d81:	e8 a1 ff ff ff       	call   800d27 <printnum>
  800d86:	83 c4 20             	add    $0x20,%esp
  800d89:	eb 1a                	jmp    800da5 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800d8b:	83 ec 08             	sub    $0x8,%esp
  800d8e:	ff 75 0c             	pushl  0xc(%ebp)
  800d91:	ff 75 20             	pushl  0x20(%ebp)
  800d94:	8b 45 08             	mov    0x8(%ebp),%eax
  800d97:	ff d0                	call   *%eax
  800d99:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800d9c:	ff 4d 1c             	decl   0x1c(%ebp)
  800d9f:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800da3:	7f e6                	jg     800d8b <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800da5:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800da8:	bb 00 00 00 00       	mov    $0x0,%ebx
  800dad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800db0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800db3:	53                   	push   %ebx
  800db4:	51                   	push   %ecx
  800db5:	52                   	push   %edx
  800db6:	50                   	push   %eax
  800db7:	e8 f0 28 00 00       	call   8036ac <__umoddi3>
  800dbc:	83 c4 10             	add    $0x10,%esp
  800dbf:	05 74 3f 80 00       	add    $0x803f74,%eax
  800dc4:	8a 00                	mov    (%eax),%al
  800dc6:	0f be c0             	movsbl %al,%eax
  800dc9:	83 ec 08             	sub    $0x8,%esp
  800dcc:	ff 75 0c             	pushl  0xc(%ebp)
  800dcf:	50                   	push   %eax
  800dd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd3:	ff d0                	call   *%eax
  800dd5:	83 c4 10             	add    $0x10,%esp
}
  800dd8:	90                   	nop
  800dd9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ddc:	c9                   	leave  
  800ddd:	c3                   	ret    

00800dde <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800dde:	55                   	push   %ebp
  800ddf:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800de1:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800de5:	7e 1c                	jle    800e03 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800de7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dea:	8b 00                	mov    (%eax),%eax
  800dec:	8d 50 08             	lea    0x8(%eax),%edx
  800def:	8b 45 08             	mov    0x8(%ebp),%eax
  800df2:	89 10                	mov    %edx,(%eax)
  800df4:	8b 45 08             	mov    0x8(%ebp),%eax
  800df7:	8b 00                	mov    (%eax),%eax
  800df9:	83 e8 08             	sub    $0x8,%eax
  800dfc:	8b 50 04             	mov    0x4(%eax),%edx
  800dff:	8b 00                	mov    (%eax),%eax
  800e01:	eb 40                	jmp    800e43 <getuint+0x65>
	else if (lflag)
  800e03:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e07:	74 1e                	je     800e27 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e09:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0c:	8b 00                	mov    (%eax),%eax
  800e0e:	8d 50 04             	lea    0x4(%eax),%edx
  800e11:	8b 45 08             	mov    0x8(%ebp),%eax
  800e14:	89 10                	mov    %edx,(%eax)
  800e16:	8b 45 08             	mov    0x8(%ebp),%eax
  800e19:	8b 00                	mov    (%eax),%eax
  800e1b:	83 e8 04             	sub    $0x4,%eax
  800e1e:	8b 00                	mov    (%eax),%eax
  800e20:	ba 00 00 00 00       	mov    $0x0,%edx
  800e25:	eb 1c                	jmp    800e43 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e27:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2a:	8b 00                	mov    (%eax),%eax
  800e2c:	8d 50 04             	lea    0x4(%eax),%edx
  800e2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e32:	89 10                	mov    %edx,(%eax)
  800e34:	8b 45 08             	mov    0x8(%ebp),%eax
  800e37:	8b 00                	mov    (%eax),%eax
  800e39:	83 e8 04             	sub    $0x4,%eax
  800e3c:	8b 00                	mov    (%eax),%eax
  800e3e:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e43:	5d                   	pop    %ebp
  800e44:	c3                   	ret    

00800e45 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e45:	55                   	push   %ebp
  800e46:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e48:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e4c:	7e 1c                	jle    800e6a <getint+0x25>
		return va_arg(*ap, long long);
  800e4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e51:	8b 00                	mov    (%eax),%eax
  800e53:	8d 50 08             	lea    0x8(%eax),%edx
  800e56:	8b 45 08             	mov    0x8(%ebp),%eax
  800e59:	89 10                	mov    %edx,(%eax)
  800e5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5e:	8b 00                	mov    (%eax),%eax
  800e60:	83 e8 08             	sub    $0x8,%eax
  800e63:	8b 50 04             	mov    0x4(%eax),%edx
  800e66:	8b 00                	mov    (%eax),%eax
  800e68:	eb 38                	jmp    800ea2 <getint+0x5d>
	else if (lflag)
  800e6a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e6e:	74 1a                	je     800e8a <getint+0x45>
		return va_arg(*ap, long);
  800e70:	8b 45 08             	mov    0x8(%ebp),%eax
  800e73:	8b 00                	mov    (%eax),%eax
  800e75:	8d 50 04             	lea    0x4(%eax),%edx
  800e78:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7b:	89 10                	mov    %edx,(%eax)
  800e7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e80:	8b 00                	mov    (%eax),%eax
  800e82:	83 e8 04             	sub    $0x4,%eax
  800e85:	8b 00                	mov    (%eax),%eax
  800e87:	99                   	cltd   
  800e88:	eb 18                	jmp    800ea2 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800e8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8d:	8b 00                	mov    (%eax),%eax
  800e8f:	8d 50 04             	lea    0x4(%eax),%edx
  800e92:	8b 45 08             	mov    0x8(%ebp),%eax
  800e95:	89 10                	mov    %edx,(%eax)
  800e97:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9a:	8b 00                	mov    (%eax),%eax
  800e9c:	83 e8 04             	sub    $0x4,%eax
  800e9f:	8b 00                	mov    (%eax),%eax
  800ea1:	99                   	cltd   
}
  800ea2:	5d                   	pop    %ebp
  800ea3:	c3                   	ret    

00800ea4 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800ea4:	55                   	push   %ebp
  800ea5:	89 e5                	mov    %esp,%ebp
  800ea7:	56                   	push   %esi
  800ea8:	53                   	push   %ebx
  800ea9:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800eac:	eb 17                	jmp    800ec5 <vprintfmt+0x21>
			if (ch == '\0')
  800eae:	85 db                	test   %ebx,%ebx
  800eb0:	0f 84 c1 03 00 00    	je     801277 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800eb6:	83 ec 08             	sub    $0x8,%esp
  800eb9:	ff 75 0c             	pushl  0xc(%ebp)
  800ebc:	53                   	push   %ebx
  800ebd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec0:	ff d0                	call   *%eax
  800ec2:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ec5:	8b 45 10             	mov    0x10(%ebp),%eax
  800ec8:	8d 50 01             	lea    0x1(%eax),%edx
  800ecb:	89 55 10             	mov    %edx,0x10(%ebp)
  800ece:	8a 00                	mov    (%eax),%al
  800ed0:	0f b6 d8             	movzbl %al,%ebx
  800ed3:	83 fb 25             	cmp    $0x25,%ebx
  800ed6:	75 d6                	jne    800eae <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800ed8:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800edc:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800ee3:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800eea:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800ef1:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800ef8:	8b 45 10             	mov    0x10(%ebp),%eax
  800efb:	8d 50 01             	lea    0x1(%eax),%edx
  800efe:	89 55 10             	mov    %edx,0x10(%ebp)
  800f01:	8a 00                	mov    (%eax),%al
  800f03:	0f b6 d8             	movzbl %al,%ebx
  800f06:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f09:	83 f8 5b             	cmp    $0x5b,%eax
  800f0c:	0f 87 3d 03 00 00    	ja     80124f <vprintfmt+0x3ab>
  800f12:	8b 04 85 98 3f 80 00 	mov    0x803f98(,%eax,4),%eax
  800f19:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f1b:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f1f:	eb d7                	jmp    800ef8 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f21:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f25:	eb d1                	jmp    800ef8 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f27:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f2e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f31:	89 d0                	mov    %edx,%eax
  800f33:	c1 e0 02             	shl    $0x2,%eax
  800f36:	01 d0                	add    %edx,%eax
  800f38:	01 c0                	add    %eax,%eax
  800f3a:	01 d8                	add    %ebx,%eax
  800f3c:	83 e8 30             	sub    $0x30,%eax
  800f3f:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f42:	8b 45 10             	mov    0x10(%ebp),%eax
  800f45:	8a 00                	mov    (%eax),%al
  800f47:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f4a:	83 fb 2f             	cmp    $0x2f,%ebx
  800f4d:	7e 3e                	jle    800f8d <vprintfmt+0xe9>
  800f4f:	83 fb 39             	cmp    $0x39,%ebx
  800f52:	7f 39                	jg     800f8d <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f54:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f57:	eb d5                	jmp    800f2e <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f59:	8b 45 14             	mov    0x14(%ebp),%eax
  800f5c:	83 c0 04             	add    $0x4,%eax
  800f5f:	89 45 14             	mov    %eax,0x14(%ebp)
  800f62:	8b 45 14             	mov    0x14(%ebp),%eax
  800f65:	83 e8 04             	sub    $0x4,%eax
  800f68:	8b 00                	mov    (%eax),%eax
  800f6a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f6d:	eb 1f                	jmp    800f8e <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f6f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f73:	79 83                	jns    800ef8 <vprintfmt+0x54>
				width = 0;
  800f75:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f7c:	e9 77 ff ff ff       	jmp    800ef8 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800f81:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800f88:	e9 6b ff ff ff       	jmp    800ef8 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800f8d:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800f8e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f92:	0f 89 60 ff ff ff    	jns    800ef8 <vprintfmt+0x54>
				width = precision, precision = -1;
  800f98:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f9b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800f9e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800fa5:	e9 4e ff ff ff       	jmp    800ef8 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800faa:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800fad:	e9 46 ff ff ff       	jmp    800ef8 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800fb2:	8b 45 14             	mov    0x14(%ebp),%eax
  800fb5:	83 c0 04             	add    $0x4,%eax
  800fb8:	89 45 14             	mov    %eax,0x14(%ebp)
  800fbb:	8b 45 14             	mov    0x14(%ebp),%eax
  800fbe:	83 e8 04             	sub    $0x4,%eax
  800fc1:	8b 00                	mov    (%eax),%eax
  800fc3:	83 ec 08             	sub    $0x8,%esp
  800fc6:	ff 75 0c             	pushl  0xc(%ebp)
  800fc9:	50                   	push   %eax
  800fca:	8b 45 08             	mov    0x8(%ebp),%eax
  800fcd:	ff d0                	call   *%eax
  800fcf:	83 c4 10             	add    $0x10,%esp
			break;
  800fd2:	e9 9b 02 00 00       	jmp    801272 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800fd7:	8b 45 14             	mov    0x14(%ebp),%eax
  800fda:	83 c0 04             	add    $0x4,%eax
  800fdd:	89 45 14             	mov    %eax,0x14(%ebp)
  800fe0:	8b 45 14             	mov    0x14(%ebp),%eax
  800fe3:	83 e8 04             	sub    $0x4,%eax
  800fe6:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800fe8:	85 db                	test   %ebx,%ebx
  800fea:	79 02                	jns    800fee <vprintfmt+0x14a>
				err = -err;
  800fec:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800fee:	83 fb 64             	cmp    $0x64,%ebx
  800ff1:	7f 0b                	jg     800ffe <vprintfmt+0x15a>
  800ff3:	8b 34 9d e0 3d 80 00 	mov    0x803de0(,%ebx,4),%esi
  800ffa:	85 f6                	test   %esi,%esi
  800ffc:	75 19                	jne    801017 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800ffe:	53                   	push   %ebx
  800fff:	68 85 3f 80 00       	push   $0x803f85
  801004:	ff 75 0c             	pushl  0xc(%ebp)
  801007:	ff 75 08             	pushl  0x8(%ebp)
  80100a:	e8 70 02 00 00       	call   80127f <printfmt>
  80100f:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801012:	e9 5b 02 00 00       	jmp    801272 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801017:	56                   	push   %esi
  801018:	68 8e 3f 80 00       	push   $0x803f8e
  80101d:	ff 75 0c             	pushl  0xc(%ebp)
  801020:	ff 75 08             	pushl  0x8(%ebp)
  801023:	e8 57 02 00 00       	call   80127f <printfmt>
  801028:	83 c4 10             	add    $0x10,%esp
			break;
  80102b:	e9 42 02 00 00       	jmp    801272 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801030:	8b 45 14             	mov    0x14(%ebp),%eax
  801033:	83 c0 04             	add    $0x4,%eax
  801036:	89 45 14             	mov    %eax,0x14(%ebp)
  801039:	8b 45 14             	mov    0x14(%ebp),%eax
  80103c:	83 e8 04             	sub    $0x4,%eax
  80103f:	8b 30                	mov    (%eax),%esi
  801041:	85 f6                	test   %esi,%esi
  801043:	75 05                	jne    80104a <vprintfmt+0x1a6>
				p = "(null)";
  801045:	be 91 3f 80 00       	mov    $0x803f91,%esi
			if (width > 0 && padc != '-')
  80104a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80104e:	7e 6d                	jle    8010bd <vprintfmt+0x219>
  801050:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801054:	74 67                	je     8010bd <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801056:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801059:	83 ec 08             	sub    $0x8,%esp
  80105c:	50                   	push   %eax
  80105d:	56                   	push   %esi
  80105e:	e8 1e 03 00 00       	call   801381 <strnlen>
  801063:	83 c4 10             	add    $0x10,%esp
  801066:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  801069:	eb 16                	jmp    801081 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80106b:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80106f:	83 ec 08             	sub    $0x8,%esp
  801072:	ff 75 0c             	pushl  0xc(%ebp)
  801075:	50                   	push   %eax
  801076:	8b 45 08             	mov    0x8(%ebp),%eax
  801079:	ff d0                	call   *%eax
  80107b:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80107e:	ff 4d e4             	decl   -0x1c(%ebp)
  801081:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801085:	7f e4                	jg     80106b <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801087:	eb 34                	jmp    8010bd <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  801089:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80108d:	74 1c                	je     8010ab <vprintfmt+0x207>
  80108f:	83 fb 1f             	cmp    $0x1f,%ebx
  801092:	7e 05                	jle    801099 <vprintfmt+0x1f5>
  801094:	83 fb 7e             	cmp    $0x7e,%ebx
  801097:	7e 12                	jle    8010ab <vprintfmt+0x207>
					putch('?', putdat);
  801099:	83 ec 08             	sub    $0x8,%esp
  80109c:	ff 75 0c             	pushl  0xc(%ebp)
  80109f:	6a 3f                	push   $0x3f
  8010a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a4:	ff d0                	call   *%eax
  8010a6:	83 c4 10             	add    $0x10,%esp
  8010a9:	eb 0f                	jmp    8010ba <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010ab:	83 ec 08             	sub    $0x8,%esp
  8010ae:	ff 75 0c             	pushl  0xc(%ebp)
  8010b1:	53                   	push   %ebx
  8010b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b5:	ff d0                	call   *%eax
  8010b7:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010ba:	ff 4d e4             	decl   -0x1c(%ebp)
  8010bd:	89 f0                	mov    %esi,%eax
  8010bf:	8d 70 01             	lea    0x1(%eax),%esi
  8010c2:	8a 00                	mov    (%eax),%al
  8010c4:	0f be d8             	movsbl %al,%ebx
  8010c7:	85 db                	test   %ebx,%ebx
  8010c9:	74 24                	je     8010ef <vprintfmt+0x24b>
  8010cb:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010cf:	78 b8                	js     801089 <vprintfmt+0x1e5>
  8010d1:	ff 4d e0             	decl   -0x20(%ebp)
  8010d4:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010d8:	79 af                	jns    801089 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010da:	eb 13                	jmp    8010ef <vprintfmt+0x24b>
				putch(' ', putdat);
  8010dc:	83 ec 08             	sub    $0x8,%esp
  8010df:	ff 75 0c             	pushl  0xc(%ebp)
  8010e2:	6a 20                	push   $0x20
  8010e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e7:	ff d0                	call   *%eax
  8010e9:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010ec:	ff 4d e4             	decl   -0x1c(%ebp)
  8010ef:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010f3:	7f e7                	jg     8010dc <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8010f5:	e9 78 01 00 00       	jmp    801272 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8010fa:	83 ec 08             	sub    $0x8,%esp
  8010fd:	ff 75 e8             	pushl  -0x18(%ebp)
  801100:	8d 45 14             	lea    0x14(%ebp),%eax
  801103:	50                   	push   %eax
  801104:	e8 3c fd ff ff       	call   800e45 <getint>
  801109:	83 c4 10             	add    $0x10,%esp
  80110c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80110f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801112:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801115:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801118:	85 d2                	test   %edx,%edx
  80111a:	79 23                	jns    80113f <vprintfmt+0x29b>
				putch('-', putdat);
  80111c:	83 ec 08             	sub    $0x8,%esp
  80111f:	ff 75 0c             	pushl  0xc(%ebp)
  801122:	6a 2d                	push   $0x2d
  801124:	8b 45 08             	mov    0x8(%ebp),%eax
  801127:	ff d0                	call   *%eax
  801129:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80112c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80112f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801132:	f7 d8                	neg    %eax
  801134:	83 d2 00             	adc    $0x0,%edx
  801137:	f7 da                	neg    %edx
  801139:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80113c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80113f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801146:	e9 bc 00 00 00       	jmp    801207 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80114b:	83 ec 08             	sub    $0x8,%esp
  80114e:	ff 75 e8             	pushl  -0x18(%ebp)
  801151:	8d 45 14             	lea    0x14(%ebp),%eax
  801154:	50                   	push   %eax
  801155:	e8 84 fc ff ff       	call   800dde <getuint>
  80115a:	83 c4 10             	add    $0x10,%esp
  80115d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801160:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801163:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80116a:	e9 98 00 00 00       	jmp    801207 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80116f:	83 ec 08             	sub    $0x8,%esp
  801172:	ff 75 0c             	pushl  0xc(%ebp)
  801175:	6a 58                	push   $0x58
  801177:	8b 45 08             	mov    0x8(%ebp),%eax
  80117a:	ff d0                	call   *%eax
  80117c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80117f:	83 ec 08             	sub    $0x8,%esp
  801182:	ff 75 0c             	pushl  0xc(%ebp)
  801185:	6a 58                	push   $0x58
  801187:	8b 45 08             	mov    0x8(%ebp),%eax
  80118a:	ff d0                	call   *%eax
  80118c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80118f:	83 ec 08             	sub    $0x8,%esp
  801192:	ff 75 0c             	pushl  0xc(%ebp)
  801195:	6a 58                	push   $0x58
  801197:	8b 45 08             	mov    0x8(%ebp),%eax
  80119a:	ff d0                	call   *%eax
  80119c:	83 c4 10             	add    $0x10,%esp
			break;
  80119f:	e9 ce 00 00 00       	jmp    801272 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8011a4:	83 ec 08             	sub    $0x8,%esp
  8011a7:	ff 75 0c             	pushl  0xc(%ebp)
  8011aa:	6a 30                	push   $0x30
  8011ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8011af:	ff d0                	call   *%eax
  8011b1:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011b4:	83 ec 08             	sub    $0x8,%esp
  8011b7:	ff 75 0c             	pushl  0xc(%ebp)
  8011ba:	6a 78                	push   $0x78
  8011bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bf:	ff d0                	call   *%eax
  8011c1:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011c4:	8b 45 14             	mov    0x14(%ebp),%eax
  8011c7:	83 c0 04             	add    $0x4,%eax
  8011ca:	89 45 14             	mov    %eax,0x14(%ebp)
  8011cd:	8b 45 14             	mov    0x14(%ebp),%eax
  8011d0:	83 e8 04             	sub    $0x4,%eax
  8011d3:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011d5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011d8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8011df:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8011e6:	eb 1f                	jmp    801207 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8011e8:	83 ec 08             	sub    $0x8,%esp
  8011eb:	ff 75 e8             	pushl  -0x18(%ebp)
  8011ee:	8d 45 14             	lea    0x14(%ebp),%eax
  8011f1:	50                   	push   %eax
  8011f2:	e8 e7 fb ff ff       	call   800dde <getuint>
  8011f7:	83 c4 10             	add    $0x10,%esp
  8011fa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011fd:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801200:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801207:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80120b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80120e:	83 ec 04             	sub    $0x4,%esp
  801211:	52                   	push   %edx
  801212:	ff 75 e4             	pushl  -0x1c(%ebp)
  801215:	50                   	push   %eax
  801216:	ff 75 f4             	pushl  -0xc(%ebp)
  801219:	ff 75 f0             	pushl  -0x10(%ebp)
  80121c:	ff 75 0c             	pushl  0xc(%ebp)
  80121f:	ff 75 08             	pushl  0x8(%ebp)
  801222:	e8 00 fb ff ff       	call   800d27 <printnum>
  801227:	83 c4 20             	add    $0x20,%esp
			break;
  80122a:	eb 46                	jmp    801272 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80122c:	83 ec 08             	sub    $0x8,%esp
  80122f:	ff 75 0c             	pushl  0xc(%ebp)
  801232:	53                   	push   %ebx
  801233:	8b 45 08             	mov    0x8(%ebp),%eax
  801236:	ff d0                	call   *%eax
  801238:	83 c4 10             	add    $0x10,%esp
			break;
  80123b:	eb 35                	jmp    801272 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80123d:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
			break;
  801244:	eb 2c                	jmp    801272 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801246:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
			break;
  80124d:	eb 23                	jmp    801272 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80124f:	83 ec 08             	sub    $0x8,%esp
  801252:	ff 75 0c             	pushl  0xc(%ebp)
  801255:	6a 25                	push   $0x25
  801257:	8b 45 08             	mov    0x8(%ebp),%eax
  80125a:	ff d0                	call   *%eax
  80125c:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80125f:	ff 4d 10             	decl   0x10(%ebp)
  801262:	eb 03                	jmp    801267 <vprintfmt+0x3c3>
  801264:	ff 4d 10             	decl   0x10(%ebp)
  801267:	8b 45 10             	mov    0x10(%ebp),%eax
  80126a:	48                   	dec    %eax
  80126b:	8a 00                	mov    (%eax),%al
  80126d:	3c 25                	cmp    $0x25,%al
  80126f:	75 f3                	jne    801264 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801271:	90                   	nop
		}
	}
  801272:	e9 35 fc ff ff       	jmp    800eac <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801277:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801278:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80127b:	5b                   	pop    %ebx
  80127c:	5e                   	pop    %esi
  80127d:	5d                   	pop    %ebp
  80127e:	c3                   	ret    

0080127f <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80127f:	55                   	push   %ebp
  801280:	89 e5                	mov    %esp,%ebp
  801282:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801285:	8d 45 10             	lea    0x10(%ebp),%eax
  801288:	83 c0 04             	add    $0x4,%eax
  80128b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80128e:	8b 45 10             	mov    0x10(%ebp),%eax
  801291:	ff 75 f4             	pushl  -0xc(%ebp)
  801294:	50                   	push   %eax
  801295:	ff 75 0c             	pushl  0xc(%ebp)
  801298:	ff 75 08             	pushl  0x8(%ebp)
  80129b:	e8 04 fc ff ff       	call   800ea4 <vprintfmt>
  8012a0:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8012a3:	90                   	nop
  8012a4:	c9                   	leave  
  8012a5:	c3                   	ret    

008012a6 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8012a6:	55                   	push   %ebp
  8012a7:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8012a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ac:	8b 40 08             	mov    0x8(%eax),%eax
  8012af:	8d 50 01             	lea    0x1(%eax),%edx
  8012b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b5:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8012b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012bb:	8b 10                	mov    (%eax),%edx
  8012bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c0:	8b 40 04             	mov    0x4(%eax),%eax
  8012c3:	39 c2                	cmp    %eax,%edx
  8012c5:	73 12                	jae    8012d9 <sprintputch+0x33>
		*b->buf++ = ch;
  8012c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ca:	8b 00                	mov    (%eax),%eax
  8012cc:	8d 48 01             	lea    0x1(%eax),%ecx
  8012cf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012d2:	89 0a                	mov    %ecx,(%edx)
  8012d4:	8b 55 08             	mov    0x8(%ebp),%edx
  8012d7:	88 10                	mov    %dl,(%eax)
}
  8012d9:	90                   	nop
  8012da:	5d                   	pop    %ebp
  8012db:	c3                   	ret    

008012dc <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012dc:	55                   	push   %ebp
  8012dd:	89 e5                	mov    %esp,%ebp
  8012df:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8012e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e5:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8012e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012eb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f1:	01 d0                	add    %edx,%eax
  8012f3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012f6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8012fd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801301:	74 06                	je     801309 <vsnprintf+0x2d>
  801303:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801307:	7f 07                	jg     801310 <vsnprintf+0x34>
		return -E_INVAL;
  801309:	b8 03 00 00 00       	mov    $0x3,%eax
  80130e:	eb 20                	jmp    801330 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801310:	ff 75 14             	pushl  0x14(%ebp)
  801313:	ff 75 10             	pushl  0x10(%ebp)
  801316:	8d 45 ec             	lea    -0x14(%ebp),%eax
  801319:	50                   	push   %eax
  80131a:	68 a6 12 80 00       	push   $0x8012a6
  80131f:	e8 80 fb ff ff       	call   800ea4 <vprintfmt>
  801324:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801327:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80132a:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80132d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801330:	c9                   	leave  
  801331:	c3                   	ret    

00801332 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801332:	55                   	push   %ebp
  801333:	89 e5                	mov    %esp,%ebp
  801335:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801338:	8d 45 10             	lea    0x10(%ebp),%eax
  80133b:	83 c0 04             	add    $0x4,%eax
  80133e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801341:	8b 45 10             	mov    0x10(%ebp),%eax
  801344:	ff 75 f4             	pushl  -0xc(%ebp)
  801347:	50                   	push   %eax
  801348:	ff 75 0c             	pushl  0xc(%ebp)
  80134b:	ff 75 08             	pushl  0x8(%ebp)
  80134e:	e8 89 ff ff ff       	call   8012dc <vsnprintf>
  801353:	83 c4 10             	add    $0x10,%esp
  801356:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801359:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80135c:	c9                   	leave  
  80135d:	c3                   	ret    

0080135e <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80135e:	55                   	push   %ebp
  80135f:	89 e5                	mov    %esp,%ebp
  801361:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801364:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80136b:	eb 06                	jmp    801373 <strlen+0x15>
		n++;
  80136d:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801370:	ff 45 08             	incl   0x8(%ebp)
  801373:	8b 45 08             	mov    0x8(%ebp),%eax
  801376:	8a 00                	mov    (%eax),%al
  801378:	84 c0                	test   %al,%al
  80137a:	75 f1                	jne    80136d <strlen+0xf>
		n++;
	return n;
  80137c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80137f:	c9                   	leave  
  801380:	c3                   	ret    

00801381 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801381:	55                   	push   %ebp
  801382:	89 e5                	mov    %esp,%ebp
  801384:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801387:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80138e:	eb 09                	jmp    801399 <strnlen+0x18>
		n++;
  801390:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801393:	ff 45 08             	incl   0x8(%ebp)
  801396:	ff 4d 0c             	decl   0xc(%ebp)
  801399:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80139d:	74 09                	je     8013a8 <strnlen+0x27>
  80139f:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a2:	8a 00                	mov    (%eax),%al
  8013a4:	84 c0                	test   %al,%al
  8013a6:	75 e8                	jne    801390 <strnlen+0xf>
		n++;
	return n;
  8013a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013ab:	c9                   	leave  
  8013ac:	c3                   	ret    

008013ad <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8013ad:	55                   	push   %ebp
  8013ae:	89 e5                	mov    %esp,%ebp
  8013b0:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8013b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8013b9:	90                   	nop
  8013ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bd:	8d 50 01             	lea    0x1(%eax),%edx
  8013c0:	89 55 08             	mov    %edx,0x8(%ebp)
  8013c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013c6:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013c9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013cc:	8a 12                	mov    (%edx),%dl
  8013ce:	88 10                	mov    %dl,(%eax)
  8013d0:	8a 00                	mov    (%eax),%al
  8013d2:	84 c0                	test   %al,%al
  8013d4:	75 e4                	jne    8013ba <strcpy+0xd>
		/* do nothing */;
	return ret;
  8013d6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013d9:	c9                   	leave  
  8013da:	c3                   	ret    

008013db <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8013db:	55                   	push   %ebp
  8013dc:	89 e5                	mov    %esp,%ebp
  8013de:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8013e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8013e7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013ee:	eb 1f                	jmp    80140f <strncpy+0x34>
		*dst++ = *src;
  8013f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f3:	8d 50 01             	lea    0x1(%eax),%edx
  8013f6:	89 55 08             	mov    %edx,0x8(%ebp)
  8013f9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013fc:	8a 12                	mov    (%edx),%dl
  8013fe:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801400:	8b 45 0c             	mov    0xc(%ebp),%eax
  801403:	8a 00                	mov    (%eax),%al
  801405:	84 c0                	test   %al,%al
  801407:	74 03                	je     80140c <strncpy+0x31>
			src++;
  801409:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80140c:	ff 45 fc             	incl   -0x4(%ebp)
  80140f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801412:	3b 45 10             	cmp    0x10(%ebp),%eax
  801415:	72 d9                	jb     8013f0 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801417:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80141a:	c9                   	leave  
  80141b:	c3                   	ret    

0080141c <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80141c:	55                   	push   %ebp
  80141d:	89 e5                	mov    %esp,%ebp
  80141f:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801422:	8b 45 08             	mov    0x8(%ebp),%eax
  801425:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801428:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80142c:	74 30                	je     80145e <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80142e:	eb 16                	jmp    801446 <strlcpy+0x2a>
			*dst++ = *src++;
  801430:	8b 45 08             	mov    0x8(%ebp),%eax
  801433:	8d 50 01             	lea    0x1(%eax),%edx
  801436:	89 55 08             	mov    %edx,0x8(%ebp)
  801439:	8b 55 0c             	mov    0xc(%ebp),%edx
  80143c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80143f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801442:	8a 12                	mov    (%edx),%dl
  801444:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801446:	ff 4d 10             	decl   0x10(%ebp)
  801449:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80144d:	74 09                	je     801458 <strlcpy+0x3c>
  80144f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801452:	8a 00                	mov    (%eax),%al
  801454:	84 c0                	test   %al,%al
  801456:	75 d8                	jne    801430 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801458:	8b 45 08             	mov    0x8(%ebp),%eax
  80145b:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80145e:	8b 55 08             	mov    0x8(%ebp),%edx
  801461:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801464:	29 c2                	sub    %eax,%edx
  801466:	89 d0                	mov    %edx,%eax
}
  801468:	c9                   	leave  
  801469:	c3                   	ret    

0080146a <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80146a:	55                   	push   %ebp
  80146b:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80146d:	eb 06                	jmp    801475 <strcmp+0xb>
		p++, q++;
  80146f:	ff 45 08             	incl   0x8(%ebp)
  801472:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801475:	8b 45 08             	mov    0x8(%ebp),%eax
  801478:	8a 00                	mov    (%eax),%al
  80147a:	84 c0                	test   %al,%al
  80147c:	74 0e                	je     80148c <strcmp+0x22>
  80147e:	8b 45 08             	mov    0x8(%ebp),%eax
  801481:	8a 10                	mov    (%eax),%dl
  801483:	8b 45 0c             	mov    0xc(%ebp),%eax
  801486:	8a 00                	mov    (%eax),%al
  801488:	38 c2                	cmp    %al,%dl
  80148a:	74 e3                	je     80146f <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80148c:	8b 45 08             	mov    0x8(%ebp),%eax
  80148f:	8a 00                	mov    (%eax),%al
  801491:	0f b6 d0             	movzbl %al,%edx
  801494:	8b 45 0c             	mov    0xc(%ebp),%eax
  801497:	8a 00                	mov    (%eax),%al
  801499:	0f b6 c0             	movzbl %al,%eax
  80149c:	29 c2                	sub    %eax,%edx
  80149e:	89 d0                	mov    %edx,%eax
}
  8014a0:	5d                   	pop    %ebp
  8014a1:	c3                   	ret    

008014a2 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8014a2:	55                   	push   %ebp
  8014a3:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8014a5:	eb 09                	jmp    8014b0 <strncmp+0xe>
		n--, p++, q++;
  8014a7:	ff 4d 10             	decl   0x10(%ebp)
  8014aa:	ff 45 08             	incl   0x8(%ebp)
  8014ad:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8014b0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014b4:	74 17                	je     8014cd <strncmp+0x2b>
  8014b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b9:	8a 00                	mov    (%eax),%al
  8014bb:	84 c0                	test   %al,%al
  8014bd:	74 0e                	je     8014cd <strncmp+0x2b>
  8014bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c2:	8a 10                	mov    (%eax),%dl
  8014c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c7:	8a 00                	mov    (%eax),%al
  8014c9:	38 c2                	cmp    %al,%dl
  8014cb:	74 da                	je     8014a7 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014cd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014d1:	75 07                	jne    8014da <strncmp+0x38>
		return 0;
  8014d3:	b8 00 00 00 00       	mov    $0x0,%eax
  8014d8:	eb 14                	jmp    8014ee <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8014da:	8b 45 08             	mov    0x8(%ebp),%eax
  8014dd:	8a 00                	mov    (%eax),%al
  8014df:	0f b6 d0             	movzbl %al,%edx
  8014e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e5:	8a 00                	mov    (%eax),%al
  8014e7:	0f b6 c0             	movzbl %al,%eax
  8014ea:	29 c2                	sub    %eax,%edx
  8014ec:	89 d0                	mov    %edx,%eax
}
  8014ee:	5d                   	pop    %ebp
  8014ef:	c3                   	ret    

008014f0 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8014f0:	55                   	push   %ebp
  8014f1:	89 e5                	mov    %esp,%ebp
  8014f3:	83 ec 04             	sub    $0x4,%esp
  8014f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f9:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8014fc:	eb 12                	jmp    801510 <strchr+0x20>
		if (*s == c)
  8014fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801501:	8a 00                	mov    (%eax),%al
  801503:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801506:	75 05                	jne    80150d <strchr+0x1d>
			return (char *) s;
  801508:	8b 45 08             	mov    0x8(%ebp),%eax
  80150b:	eb 11                	jmp    80151e <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80150d:	ff 45 08             	incl   0x8(%ebp)
  801510:	8b 45 08             	mov    0x8(%ebp),%eax
  801513:	8a 00                	mov    (%eax),%al
  801515:	84 c0                	test   %al,%al
  801517:	75 e5                	jne    8014fe <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801519:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80151e:	c9                   	leave  
  80151f:	c3                   	ret    

00801520 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801520:	55                   	push   %ebp
  801521:	89 e5                	mov    %esp,%ebp
  801523:	83 ec 04             	sub    $0x4,%esp
  801526:	8b 45 0c             	mov    0xc(%ebp),%eax
  801529:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80152c:	eb 0d                	jmp    80153b <strfind+0x1b>
		if (*s == c)
  80152e:	8b 45 08             	mov    0x8(%ebp),%eax
  801531:	8a 00                	mov    (%eax),%al
  801533:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801536:	74 0e                	je     801546 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801538:	ff 45 08             	incl   0x8(%ebp)
  80153b:	8b 45 08             	mov    0x8(%ebp),%eax
  80153e:	8a 00                	mov    (%eax),%al
  801540:	84 c0                	test   %al,%al
  801542:	75 ea                	jne    80152e <strfind+0xe>
  801544:	eb 01                	jmp    801547 <strfind+0x27>
		if (*s == c)
			break;
  801546:	90                   	nop
	return (char *) s;
  801547:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80154a:	c9                   	leave  
  80154b:	c3                   	ret    

0080154c <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80154c:	55                   	push   %ebp
  80154d:	89 e5                	mov    %esp,%ebp
  80154f:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801552:	8b 45 08             	mov    0x8(%ebp),%eax
  801555:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801558:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80155c:	76 63                	jbe    8015c1 <memset+0x75>
		uint64 data_block = c;
  80155e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801561:	99                   	cltd   
  801562:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801565:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801568:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80156b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80156e:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801572:	c1 e0 08             	shl    $0x8,%eax
  801575:	09 45 f0             	or     %eax,-0x10(%ebp)
  801578:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80157b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80157e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801581:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801585:	c1 e0 10             	shl    $0x10,%eax
  801588:	09 45 f0             	or     %eax,-0x10(%ebp)
  80158b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80158e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801591:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801594:	89 c2                	mov    %eax,%edx
  801596:	b8 00 00 00 00       	mov    $0x0,%eax
  80159b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80159e:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8015a1:	eb 18                	jmp    8015bb <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8015a3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015a6:	8d 41 08             	lea    0x8(%ecx),%eax
  8015a9:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8015ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015af:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015b2:	89 01                	mov    %eax,(%ecx)
  8015b4:	89 51 04             	mov    %edx,0x4(%ecx)
  8015b7:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8015bb:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015bf:	77 e2                	ja     8015a3 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8015c1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015c5:	74 23                	je     8015ea <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8015c7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015ca:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015cd:	eb 0e                	jmp    8015dd <memset+0x91>
			*p8++ = (uint8)c;
  8015cf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015d2:	8d 50 01             	lea    0x1(%eax),%edx
  8015d5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8015d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015db:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8015dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8015e0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015e3:	89 55 10             	mov    %edx,0x10(%ebp)
  8015e6:	85 c0                	test   %eax,%eax
  8015e8:	75 e5                	jne    8015cf <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8015ea:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015ed:	c9                   	leave  
  8015ee:	c3                   	ret    

008015ef <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8015ef:	55                   	push   %ebp
  8015f0:	89 e5                	mov    %esp,%ebp
  8015f2:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8015f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015f8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8015fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8015fe:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801601:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801605:	76 24                	jbe    80162b <memcpy+0x3c>
		while(n >= 8){
  801607:	eb 1c                	jmp    801625 <memcpy+0x36>
			*d64 = *s64;
  801609:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80160c:	8b 50 04             	mov    0x4(%eax),%edx
  80160f:	8b 00                	mov    (%eax),%eax
  801611:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801614:	89 01                	mov    %eax,(%ecx)
  801616:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801619:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80161d:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801621:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801625:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801629:	77 de                	ja     801609 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80162b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80162f:	74 31                	je     801662 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801631:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801634:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801637:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80163a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80163d:	eb 16                	jmp    801655 <memcpy+0x66>
			*d8++ = *s8++;
  80163f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801642:	8d 50 01             	lea    0x1(%eax),%edx
  801645:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801648:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80164b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80164e:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801651:	8a 12                	mov    (%edx),%dl
  801653:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801655:	8b 45 10             	mov    0x10(%ebp),%eax
  801658:	8d 50 ff             	lea    -0x1(%eax),%edx
  80165b:	89 55 10             	mov    %edx,0x10(%ebp)
  80165e:	85 c0                	test   %eax,%eax
  801660:	75 dd                	jne    80163f <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801662:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801665:	c9                   	leave  
  801666:	c3                   	ret    

00801667 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801667:	55                   	push   %ebp
  801668:	89 e5                	mov    %esp,%ebp
  80166a:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80166d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801670:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801673:	8b 45 08             	mov    0x8(%ebp),%eax
  801676:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801679:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80167c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80167f:	73 50                	jae    8016d1 <memmove+0x6a>
  801681:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801684:	8b 45 10             	mov    0x10(%ebp),%eax
  801687:	01 d0                	add    %edx,%eax
  801689:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80168c:	76 43                	jbe    8016d1 <memmove+0x6a>
		s += n;
  80168e:	8b 45 10             	mov    0x10(%ebp),%eax
  801691:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801694:	8b 45 10             	mov    0x10(%ebp),%eax
  801697:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80169a:	eb 10                	jmp    8016ac <memmove+0x45>
			*--d = *--s;
  80169c:	ff 4d f8             	decl   -0x8(%ebp)
  80169f:	ff 4d fc             	decl   -0x4(%ebp)
  8016a2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016a5:	8a 10                	mov    (%eax),%dl
  8016a7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016aa:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8016ac:	8b 45 10             	mov    0x10(%ebp),%eax
  8016af:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016b2:	89 55 10             	mov    %edx,0x10(%ebp)
  8016b5:	85 c0                	test   %eax,%eax
  8016b7:	75 e3                	jne    80169c <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8016b9:	eb 23                	jmp    8016de <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8016bb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016be:	8d 50 01             	lea    0x1(%eax),%edx
  8016c1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016c4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016c7:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016ca:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016cd:	8a 12                	mov    (%edx),%dl
  8016cf:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8016d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8016d4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016d7:	89 55 10             	mov    %edx,0x10(%ebp)
  8016da:	85 c0                	test   %eax,%eax
  8016dc:	75 dd                	jne    8016bb <memmove+0x54>
			*d++ = *s++;

	return dst;
  8016de:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016e1:	c9                   	leave  
  8016e2:	c3                   	ret    

008016e3 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8016e3:	55                   	push   %ebp
  8016e4:	89 e5                	mov    %esp,%ebp
  8016e6:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8016e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ec:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8016ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016f2:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8016f5:	eb 2a                	jmp    801721 <memcmp+0x3e>
		if (*s1 != *s2)
  8016f7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016fa:	8a 10                	mov    (%eax),%dl
  8016fc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016ff:	8a 00                	mov    (%eax),%al
  801701:	38 c2                	cmp    %al,%dl
  801703:	74 16                	je     80171b <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801705:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801708:	8a 00                	mov    (%eax),%al
  80170a:	0f b6 d0             	movzbl %al,%edx
  80170d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801710:	8a 00                	mov    (%eax),%al
  801712:	0f b6 c0             	movzbl %al,%eax
  801715:	29 c2                	sub    %eax,%edx
  801717:	89 d0                	mov    %edx,%eax
  801719:	eb 18                	jmp    801733 <memcmp+0x50>
		s1++, s2++;
  80171b:	ff 45 fc             	incl   -0x4(%ebp)
  80171e:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801721:	8b 45 10             	mov    0x10(%ebp),%eax
  801724:	8d 50 ff             	lea    -0x1(%eax),%edx
  801727:	89 55 10             	mov    %edx,0x10(%ebp)
  80172a:	85 c0                	test   %eax,%eax
  80172c:	75 c9                	jne    8016f7 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80172e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801733:	c9                   	leave  
  801734:	c3                   	ret    

00801735 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801735:	55                   	push   %ebp
  801736:	89 e5                	mov    %esp,%ebp
  801738:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80173b:	8b 55 08             	mov    0x8(%ebp),%edx
  80173e:	8b 45 10             	mov    0x10(%ebp),%eax
  801741:	01 d0                	add    %edx,%eax
  801743:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801746:	eb 15                	jmp    80175d <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801748:	8b 45 08             	mov    0x8(%ebp),%eax
  80174b:	8a 00                	mov    (%eax),%al
  80174d:	0f b6 d0             	movzbl %al,%edx
  801750:	8b 45 0c             	mov    0xc(%ebp),%eax
  801753:	0f b6 c0             	movzbl %al,%eax
  801756:	39 c2                	cmp    %eax,%edx
  801758:	74 0d                	je     801767 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80175a:	ff 45 08             	incl   0x8(%ebp)
  80175d:	8b 45 08             	mov    0x8(%ebp),%eax
  801760:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801763:	72 e3                	jb     801748 <memfind+0x13>
  801765:	eb 01                	jmp    801768 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801767:	90                   	nop
	return (void *) s;
  801768:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80176b:	c9                   	leave  
  80176c:	c3                   	ret    

0080176d <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80176d:	55                   	push   %ebp
  80176e:	89 e5                	mov    %esp,%ebp
  801770:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801773:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80177a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801781:	eb 03                	jmp    801786 <strtol+0x19>
		s++;
  801783:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801786:	8b 45 08             	mov    0x8(%ebp),%eax
  801789:	8a 00                	mov    (%eax),%al
  80178b:	3c 20                	cmp    $0x20,%al
  80178d:	74 f4                	je     801783 <strtol+0x16>
  80178f:	8b 45 08             	mov    0x8(%ebp),%eax
  801792:	8a 00                	mov    (%eax),%al
  801794:	3c 09                	cmp    $0x9,%al
  801796:	74 eb                	je     801783 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801798:	8b 45 08             	mov    0x8(%ebp),%eax
  80179b:	8a 00                	mov    (%eax),%al
  80179d:	3c 2b                	cmp    $0x2b,%al
  80179f:	75 05                	jne    8017a6 <strtol+0x39>
		s++;
  8017a1:	ff 45 08             	incl   0x8(%ebp)
  8017a4:	eb 13                	jmp    8017b9 <strtol+0x4c>
	else if (*s == '-')
  8017a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a9:	8a 00                	mov    (%eax),%al
  8017ab:	3c 2d                	cmp    $0x2d,%al
  8017ad:	75 0a                	jne    8017b9 <strtol+0x4c>
		s++, neg = 1;
  8017af:	ff 45 08             	incl   0x8(%ebp)
  8017b2:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8017b9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017bd:	74 06                	je     8017c5 <strtol+0x58>
  8017bf:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8017c3:	75 20                	jne    8017e5 <strtol+0x78>
  8017c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c8:	8a 00                	mov    (%eax),%al
  8017ca:	3c 30                	cmp    $0x30,%al
  8017cc:	75 17                	jne    8017e5 <strtol+0x78>
  8017ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d1:	40                   	inc    %eax
  8017d2:	8a 00                	mov    (%eax),%al
  8017d4:	3c 78                	cmp    $0x78,%al
  8017d6:	75 0d                	jne    8017e5 <strtol+0x78>
		s += 2, base = 16;
  8017d8:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8017dc:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8017e3:	eb 28                	jmp    80180d <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8017e5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017e9:	75 15                	jne    801800 <strtol+0x93>
  8017eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ee:	8a 00                	mov    (%eax),%al
  8017f0:	3c 30                	cmp    $0x30,%al
  8017f2:	75 0c                	jne    801800 <strtol+0x93>
		s++, base = 8;
  8017f4:	ff 45 08             	incl   0x8(%ebp)
  8017f7:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8017fe:	eb 0d                	jmp    80180d <strtol+0xa0>
	else if (base == 0)
  801800:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801804:	75 07                	jne    80180d <strtol+0xa0>
		base = 10;
  801806:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80180d:	8b 45 08             	mov    0x8(%ebp),%eax
  801810:	8a 00                	mov    (%eax),%al
  801812:	3c 2f                	cmp    $0x2f,%al
  801814:	7e 19                	jle    80182f <strtol+0xc2>
  801816:	8b 45 08             	mov    0x8(%ebp),%eax
  801819:	8a 00                	mov    (%eax),%al
  80181b:	3c 39                	cmp    $0x39,%al
  80181d:	7f 10                	jg     80182f <strtol+0xc2>
			dig = *s - '0';
  80181f:	8b 45 08             	mov    0x8(%ebp),%eax
  801822:	8a 00                	mov    (%eax),%al
  801824:	0f be c0             	movsbl %al,%eax
  801827:	83 e8 30             	sub    $0x30,%eax
  80182a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80182d:	eb 42                	jmp    801871 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80182f:	8b 45 08             	mov    0x8(%ebp),%eax
  801832:	8a 00                	mov    (%eax),%al
  801834:	3c 60                	cmp    $0x60,%al
  801836:	7e 19                	jle    801851 <strtol+0xe4>
  801838:	8b 45 08             	mov    0x8(%ebp),%eax
  80183b:	8a 00                	mov    (%eax),%al
  80183d:	3c 7a                	cmp    $0x7a,%al
  80183f:	7f 10                	jg     801851 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801841:	8b 45 08             	mov    0x8(%ebp),%eax
  801844:	8a 00                	mov    (%eax),%al
  801846:	0f be c0             	movsbl %al,%eax
  801849:	83 e8 57             	sub    $0x57,%eax
  80184c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80184f:	eb 20                	jmp    801871 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801851:	8b 45 08             	mov    0x8(%ebp),%eax
  801854:	8a 00                	mov    (%eax),%al
  801856:	3c 40                	cmp    $0x40,%al
  801858:	7e 39                	jle    801893 <strtol+0x126>
  80185a:	8b 45 08             	mov    0x8(%ebp),%eax
  80185d:	8a 00                	mov    (%eax),%al
  80185f:	3c 5a                	cmp    $0x5a,%al
  801861:	7f 30                	jg     801893 <strtol+0x126>
			dig = *s - 'A' + 10;
  801863:	8b 45 08             	mov    0x8(%ebp),%eax
  801866:	8a 00                	mov    (%eax),%al
  801868:	0f be c0             	movsbl %al,%eax
  80186b:	83 e8 37             	sub    $0x37,%eax
  80186e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801871:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801874:	3b 45 10             	cmp    0x10(%ebp),%eax
  801877:	7d 19                	jge    801892 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801879:	ff 45 08             	incl   0x8(%ebp)
  80187c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80187f:	0f af 45 10          	imul   0x10(%ebp),%eax
  801883:	89 c2                	mov    %eax,%edx
  801885:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801888:	01 d0                	add    %edx,%eax
  80188a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80188d:	e9 7b ff ff ff       	jmp    80180d <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801892:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801893:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801897:	74 08                	je     8018a1 <strtol+0x134>
		*endptr = (char *) s;
  801899:	8b 45 0c             	mov    0xc(%ebp),%eax
  80189c:	8b 55 08             	mov    0x8(%ebp),%edx
  80189f:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8018a1:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8018a5:	74 07                	je     8018ae <strtol+0x141>
  8018a7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018aa:	f7 d8                	neg    %eax
  8018ac:	eb 03                	jmp    8018b1 <strtol+0x144>
  8018ae:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8018b1:	c9                   	leave  
  8018b2:	c3                   	ret    

008018b3 <ltostr>:

void
ltostr(long value, char *str)
{
  8018b3:	55                   	push   %ebp
  8018b4:	89 e5                	mov    %esp,%ebp
  8018b6:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8018b9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8018c0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8018c7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018cb:	79 13                	jns    8018e0 <ltostr+0x2d>
	{
		neg = 1;
  8018cd:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8018d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018d7:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8018da:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8018dd:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8018e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e3:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8018e8:	99                   	cltd   
  8018e9:	f7 f9                	idiv   %ecx
  8018eb:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8018ee:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018f1:	8d 50 01             	lea    0x1(%eax),%edx
  8018f4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018f7:	89 c2                	mov    %eax,%edx
  8018f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018fc:	01 d0                	add    %edx,%eax
  8018fe:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801901:	83 c2 30             	add    $0x30,%edx
  801904:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801906:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801909:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80190e:	f7 e9                	imul   %ecx
  801910:	c1 fa 02             	sar    $0x2,%edx
  801913:	89 c8                	mov    %ecx,%eax
  801915:	c1 f8 1f             	sar    $0x1f,%eax
  801918:	29 c2                	sub    %eax,%edx
  80191a:	89 d0                	mov    %edx,%eax
  80191c:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80191f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801923:	75 bb                	jne    8018e0 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801925:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80192c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80192f:	48                   	dec    %eax
  801930:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801933:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801937:	74 3d                	je     801976 <ltostr+0xc3>
		start = 1 ;
  801939:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801940:	eb 34                	jmp    801976 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801942:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801945:	8b 45 0c             	mov    0xc(%ebp),%eax
  801948:	01 d0                	add    %edx,%eax
  80194a:	8a 00                	mov    (%eax),%al
  80194c:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80194f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801952:	8b 45 0c             	mov    0xc(%ebp),%eax
  801955:	01 c2                	add    %eax,%edx
  801957:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80195a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80195d:	01 c8                	add    %ecx,%eax
  80195f:	8a 00                	mov    (%eax),%al
  801961:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801963:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801966:	8b 45 0c             	mov    0xc(%ebp),%eax
  801969:	01 c2                	add    %eax,%edx
  80196b:	8a 45 eb             	mov    -0x15(%ebp),%al
  80196e:	88 02                	mov    %al,(%edx)
		start++ ;
  801970:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801973:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801976:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801979:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80197c:	7c c4                	jl     801942 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80197e:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801981:	8b 45 0c             	mov    0xc(%ebp),%eax
  801984:	01 d0                	add    %edx,%eax
  801986:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801989:	90                   	nop
  80198a:	c9                   	leave  
  80198b:	c3                   	ret    

0080198c <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80198c:	55                   	push   %ebp
  80198d:	89 e5                	mov    %esp,%ebp
  80198f:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801992:	ff 75 08             	pushl  0x8(%ebp)
  801995:	e8 c4 f9 ff ff       	call   80135e <strlen>
  80199a:	83 c4 04             	add    $0x4,%esp
  80199d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8019a0:	ff 75 0c             	pushl  0xc(%ebp)
  8019a3:	e8 b6 f9 ff ff       	call   80135e <strlen>
  8019a8:	83 c4 04             	add    $0x4,%esp
  8019ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8019ae:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8019b5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019bc:	eb 17                	jmp    8019d5 <strcconcat+0x49>
		final[s] = str1[s] ;
  8019be:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8019c4:	01 c2                	add    %eax,%edx
  8019c6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8019cc:	01 c8                	add    %ecx,%eax
  8019ce:	8a 00                	mov    (%eax),%al
  8019d0:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8019d2:	ff 45 fc             	incl   -0x4(%ebp)
  8019d5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019d8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8019db:	7c e1                	jl     8019be <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8019dd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8019e4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8019eb:	eb 1f                	jmp    801a0c <strcconcat+0x80>
		final[s++] = str2[i] ;
  8019ed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019f0:	8d 50 01             	lea    0x1(%eax),%edx
  8019f3:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8019f6:	89 c2                	mov    %eax,%edx
  8019f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8019fb:	01 c2                	add    %eax,%edx
  8019fd:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801a00:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a03:	01 c8                	add    %ecx,%eax
  801a05:	8a 00                	mov    (%eax),%al
  801a07:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801a09:	ff 45 f8             	incl   -0x8(%ebp)
  801a0c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a0f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a12:	7c d9                	jl     8019ed <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801a14:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a17:	8b 45 10             	mov    0x10(%ebp),%eax
  801a1a:	01 d0                	add    %edx,%eax
  801a1c:	c6 00 00             	movb   $0x0,(%eax)
}
  801a1f:	90                   	nop
  801a20:	c9                   	leave  
  801a21:	c3                   	ret    

00801a22 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a22:	55                   	push   %ebp
  801a23:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a25:	8b 45 14             	mov    0x14(%ebp),%eax
  801a28:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a2e:	8b 45 14             	mov    0x14(%ebp),%eax
  801a31:	8b 00                	mov    (%eax),%eax
  801a33:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a3a:	8b 45 10             	mov    0x10(%ebp),%eax
  801a3d:	01 d0                	add    %edx,%eax
  801a3f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a45:	eb 0c                	jmp    801a53 <strsplit+0x31>
			*string++ = 0;
  801a47:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4a:	8d 50 01             	lea    0x1(%eax),%edx
  801a4d:	89 55 08             	mov    %edx,0x8(%ebp)
  801a50:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a53:	8b 45 08             	mov    0x8(%ebp),%eax
  801a56:	8a 00                	mov    (%eax),%al
  801a58:	84 c0                	test   %al,%al
  801a5a:	74 18                	je     801a74 <strsplit+0x52>
  801a5c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5f:	8a 00                	mov    (%eax),%al
  801a61:	0f be c0             	movsbl %al,%eax
  801a64:	50                   	push   %eax
  801a65:	ff 75 0c             	pushl  0xc(%ebp)
  801a68:	e8 83 fa ff ff       	call   8014f0 <strchr>
  801a6d:	83 c4 08             	add    $0x8,%esp
  801a70:	85 c0                	test   %eax,%eax
  801a72:	75 d3                	jne    801a47 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801a74:	8b 45 08             	mov    0x8(%ebp),%eax
  801a77:	8a 00                	mov    (%eax),%al
  801a79:	84 c0                	test   %al,%al
  801a7b:	74 5a                	je     801ad7 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801a7d:	8b 45 14             	mov    0x14(%ebp),%eax
  801a80:	8b 00                	mov    (%eax),%eax
  801a82:	83 f8 0f             	cmp    $0xf,%eax
  801a85:	75 07                	jne    801a8e <strsplit+0x6c>
		{
			return 0;
  801a87:	b8 00 00 00 00       	mov    $0x0,%eax
  801a8c:	eb 66                	jmp    801af4 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801a8e:	8b 45 14             	mov    0x14(%ebp),%eax
  801a91:	8b 00                	mov    (%eax),%eax
  801a93:	8d 48 01             	lea    0x1(%eax),%ecx
  801a96:	8b 55 14             	mov    0x14(%ebp),%edx
  801a99:	89 0a                	mov    %ecx,(%edx)
  801a9b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801aa2:	8b 45 10             	mov    0x10(%ebp),%eax
  801aa5:	01 c2                	add    %eax,%edx
  801aa7:	8b 45 08             	mov    0x8(%ebp),%eax
  801aaa:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801aac:	eb 03                	jmp    801ab1 <strsplit+0x8f>
			string++;
  801aae:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ab1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab4:	8a 00                	mov    (%eax),%al
  801ab6:	84 c0                	test   %al,%al
  801ab8:	74 8b                	je     801a45 <strsplit+0x23>
  801aba:	8b 45 08             	mov    0x8(%ebp),%eax
  801abd:	8a 00                	mov    (%eax),%al
  801abf:	0f be c0             	movsbl %al,%eax
  801ac2:	50                   	push   %eax
  801ac3:	ff 75 0c             	pushl  0xc(%ebp)
  801ac6:	e8 25 fa ff ff       	call   8014f0 <strchr>
  801acb:	83 c4 08             	add    $0x8,%esp
  801ace:	85 c0                	test   %eax,%eax
  801ad0:	74 dc                	je     801aae <strsplit+0x8c>
			string++;
	}
  801ad2:	e9 6e ff ff ff       	jmp    801a45 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801ad7:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801ad8:	8b 45 14             	mov    0x14(%ebp),%eax
  801adb:	8b 00                	mov    (%eax),%eax
  801add:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ae4:	8b 45 10             	mov    0x10(%ebp),%eax
  801ae7:	01 d0                	add    %edx,%eax
  801ae9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801aef:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801af4:	c9                   	leave  
  801af5:	c3                   	ret    

00801af6 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801af6:	55                   	push   %ebp
  801af7:	89 e5                	mov    %esp,%ebp
  801af9:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801afc:	8b 45 08             	mov    0x8(%ebp),%eax
  801aff:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801b02:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b09:	eb 4a                	jmp    801b55 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801b0b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b0e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b11:	01 c2                	add    %eax,%edx
  801b13:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b16:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b19:	01 c8                	add    %ecx,%eax
  801b1b:	8a 00                	mov    (%eax),%al
  801b1d:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b1f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b22:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b25:	01 d0                	add    %edx,%eax
  801b27:	8a 00                	mov    (%eax),%al
  801b29:	3c 40                	cmp    $0x40,%al
  801b2b:	7e 25                	jle    801b52 <str2lower+0x5c>
  801b2d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b30:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b33:	01 d0                	add    %edx,%eax
  801b35:	8a 00                	mov    (%eax),%al
  801b37:	3c 5a                	cmp    $0x5a,%al
  801b39:	7f 17                	jg     801b52 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b3b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b41:	01 d0                	add    %edx,%eax
  801b43:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b46:	8b 55 08             	mov    0x8(%ebp),%edx
  801b49:	01 ca                	add    %ecx,%edx
  801b4b:	8a 12                	mov    (%edx),%dl
  801b4d:	83 c2 20             	add    $0x20,%edx
  801b50:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b52:	ff 45 fc             	incl   -0x4(%ebp)
  801b55:	ff 75 0c             	pushl  0xc(%ebp)
  801b58:	e8 01 f8 ff ff       	call   80135e <strlen>
  801b5d:	83 c4 04             	add    $0x4,%esp
  801b60:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b63:	7f a6                	jg     801b0b <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b65:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b68:	c9                   	leave  
  801b69:	c3                   	ret    

00801b6a <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801b6a:	55                   	push   %ebp
  801b6b:	89 e5                	mov    %esp,%ebp
  801b6d:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801b70:	a1 08 50 80 00       	mov    0x805008,%eax
  801b75:	85 c0                	test   %eax,%eax
  801b77:	74 2d                	je     801ba6 <uheap_init+0x3c>
	{
		buddy_init();
  801b79:	e8 bc 11 00 00       	call   802d3a <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801b7e:	e8 66 10 00 00       	call   802be9 <sys_get_uheap_strategy>
  801b83:	a3 48 50 90 00       	mov    %eax,0x905048
		uheapPageAllocStart = USER_HEAP_START;
  801b88:	c7 05 20 51 90 00 00 	movl   $0x80000000,0x905120
  801b8f:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801b92:	c7 05 4c 50 90 00 00 	movl   $0x80000000,0x90504c
  801b99:	00 00 80 
		__firstTimeFlag = 0;
  801b9c:	c7 05 08 50 80 00 00 	movl   $0x0,0x805008
  801ba3:	00 00 00 
	}
}
  801ba6:	90                   	nop
  801ba7:	c9                   	leave  
  801ba8:	c3                   	ret    

00801ba9 <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  801ba9:	55                   	push   %ebp
  801baa:	89 e5                	mov    %esp,%ebp
  801bac:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  801baf:	83 ec 0c             	sub    $0xc,%esp
  801bb2:	68 00 10 00 00       	push   $0x1000
  801bb7:	e8 67 00 00 00       	call   801c23 <malloc>
  801bbc:	83 c4 10             	add    $0x10,%esp
  801bbf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  801bc2:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801bc6:	75 07                	jne    801bcf <create_buddy_space+0x26>
  801bc8:	b8 00 00 00 00       	mov    $0x0,%eax
  801bcd:	eb 1f                	jmp    801bee <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801bcf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bd2:	05 00 00 00 80       	add    $0x80000000,%eax
  801bd7:	c1 e8 0c             	shr    $0xc,%eax
  801bda:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  801bdd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801be0:	c7 04 85 40 50 88 00 	movl   $0x3,0x885040(,%eax,4)
  801be7:	03 00 00 00 
	return va;
  801beb:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801bee:	c9                   	leave  
  801bef:	c3                   	ret    

00801bf0 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  801bf0:	55                   	push   %ebp
  801bf1:	89 e5                	mov    %esp,%ebp
  801bf3:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801bf6:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf9:	05 00 00 00 80       	add    $0x80000000,%eax
  801bfe:	c1 e8 0c             	shr    $0xc,%eax
  801c01:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  801c04:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c07:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801c0e:	01 00 00 00 
	free(va);
  801c12:	83 ec 0c             	sub    $0xc,%esp
  801c15:	ff 75 08             	pushl  0x8(%ebp)
  801c18:	e8 c2 01 00 00       	call   801ddf <free>
  801c1d:	83 c4 10             	add    $0x10,%esp

}
  801c20:	90                   	nop
  801c21:	c9                   	leave  
  801c22:	c3                   	ret    

00801c23 <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  801c23:	55                   	push   %ebp
  801c24:	89 e5                	mov    %esp,%ebp
  801c26:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c29:	e8 3c ff ff ff       	call   801b6a <uheap_init>
	if (size == 0) return NULL ;
  801c2e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c32:	75 0a                	jne    801c3e <malloc+0x1b>
  801c34:	b8 00 00 00 00       	mov    $0x0,%eax
  801c39:	e9 9f 01 00 00       	jmp    801ddd <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801c3e:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801c45:	77 13                	ja     801c5a <malloc+0x37>
  801c47:	83 ec 0c             	sub    $0xc,%esp
  801c4a:	ff 75 08             	pushl  0x8(%ebp)
  801c4d:	e8 a3 11 00 00       	call   802df5 <alloc_block>
  801c52:	83 c4 10             	add    $0x10,%esp
  801c55:	e9 83 01 00 00       	jmp    801ddd <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  801c5a:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  801c61:	8b 55 08             	mov    0x8(%ebp),%edx
  801c64:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801c67:	01 d0                	add    %edx,%eax
  801c69:	48                   	dec    %eax
  801c6a:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801c6d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c70:	ba 00 00 00 00       	mov    $0x0,%edx
  801c75:	f7 75 e4             	divl   -0x1c(%ebp)
  801c78:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c7b:	29 d0                	sub    %edx,%eax
  801c7d:	c1 e8 0c             	shr    $0xc,%eax
  801c80:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  801c83:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801c88:	05 00 00 00 80       	add    $0x80000000,%eax
  801c8d:	c1 e8 0c             	shr    $0xc,%eax
  801c90:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  801c93:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  801c9a:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  801ca1:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  801ca8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  801caf:	eb 64                	jmp    801d15 <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  801cb1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cb4:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801cbb:	83 f8 02             	cmp    $0x2,%eax
  801cbe:	75 48                	jne    801d08 <malloc+0xe5>
			if (areaSize[i] ==needed) {
  801cc0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cc3:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801cca:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801ccd:	75 08                	jne    801cd7 <malloc+0xb4>
				start=i;
  801ccf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cd2:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  801cd5:	eb 46                	jmp    801d1d <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  801cd7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cda:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801ce1:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801ce4:	76 22                	jbe    801d08 <malloc+0xe5>
  801ce6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ce9:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801cf0:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801cf3:	76 13                	jbe    801d08 <malloc+0xe5>
				worstIndex = i;
  801cf5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cf8:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  801cfb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cfe:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801d05:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  801d08:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d0b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801d12:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  801d15:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d18:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  801d1b:	72 94                	jb     801cb1 <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  801d1d:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801d21:	75 36                	jne    801d59 <malloc+0x136>
  801d23:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801d27:	74 30                	je     801d59 <malloc+0x136>
		start = worstIndex;
  801d29:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d2c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  801d2f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d32:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d35:	01 c2                	add    %eax,%edx
  801d37:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d3a:	2b 45 dc             	sub    -0x24(%ebp),%eax
  801d3d:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  801d44:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d47:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d4a:	01 d0                	add    %edx,%eax
  801d4c:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801d53:	02 00 00 00 
  801d57:	eb 43                	jmp    801d9c <malloc+0x179>

	else if (start ==NO_AREA){
  801d59:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801d5d:	75 3d                	jne    801d9c <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  801d5f:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801d64:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801d69:	29 c2                	sub    %eax,%edx
  801d6b:	89 d0                	mov    %edx,%eax
  801d6d:	c1 e8 0c             	shr    $0xc,%eax
  801d70:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  801d73:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d76:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801d79:	76 07                	jbe    801d82 <malloc+0x15f>
  801d7b:	b8 00 00 00 00       	mov    $0x0,%eax
  801d80:	eb 5b                	jmp    801ddd <malloc+0x1ba>

		start=usedPages;
  801d82:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801d85:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  801d88:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d8b:	c1 e0 0c             	shl    $0xc,%eax
  801d8e:	89 c2                	mov    %eax,%edx
  801d90:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801d95:	01 d0                	add    %edx,%eax
  801d97:	a3 4c 50 90 00       	mov    %eax,0x90504c

	areaSize[start]= needed;
  801d9c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d9f:	8b 55 dc             	mov    -0x24(%ebp),%edx
  801da2:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[start]= AREA_USED;
  801da9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dac:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801db3:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  801db7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dba:	05 00 00 08 00       	add    $0x80000,%eax
  801dbf:	c1 e0 0c             	shl    $0xc,%eax
  801dc2:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  801dc5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801dc8:	c1 e0 0c             	shl    $0xc,%eax
  801dcb:	83 ec 08             	sub    $0x8,%esp
  801dce:	50                   	push   %eax
  801dcf:	ff 75 d0             	pushl  -0x30(%ebp)
  801dd2:	e8 47 0f 00 00       	call   802d1e <sys_allocate_user_mem>
  801dd7:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  801dda:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  801ddd:	c9                   	leave  
  801dde:	c3                   	ret    

00801ddf <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  801ddf:	55                   	push   %ebp
  801de0:	89 e5                	mov    %esp,%ebp
  801de2:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801de5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801de9:	0f 84 ea 01 00 00    	je     801fd9 <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  801def:	8b 45 08             	mov    0x8(%ebp),%eax
  801df2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  801df5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801df8:	85 c0                	test   %eax,%eax
  801dfa:	79 0a                	jns    801e06 <free+0x27>
  801dfc:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801e01:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801e04:	72 17                	jb     801e1d <free+0x3e>
  801e06:	83 ec 04             	sub    $0x4,%esp
  801e09:	68 08 41 80 00       	push   $0x804108
  801e0e:	68 86 00 00 00       	push   $0x86
  801e13:	68 1f 41 80 00       	push   $0x80411f
  801e18:	e8 9a eb ff ff       	call   8009b7 <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  801e1d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e20:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801e23:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e26:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801e2b:	05 00 00 00 80       	add    $0x80000000,%eax
  801e30:	c1 e8 0c             	shr    $0xc,%eax
  801e33:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  801e36:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e39:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801e40:	83 f8 03             	cmp    $0x3,%eax
  801e43:	75 13                	jne    801e58 <free+0x79>
		free_block(virtual_address);
  801e45:	83 ec 0c             	sub    $0xc,%esp
  801e48:	ff 75 08             	pushl  0x8(%ebp)
  801e4b:	e8 0b 13 00 00       	call   80315b <free_block>
  801e50:	83 c4 10             	add    $0x10,%esp
		return;}
  801e53:	e9 82 01 00 00       	jmp    801fda <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  801e58:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e5b:	25 ff 0f 00 00       	and    $0xfff,%eax
  801e60:	85 c0                	test   %eax,%eax
  801e62:	75 0f                	jne    801e73 <free+0x94>
  801e64:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e67:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801e6e:	83 f8 01             	cmp    $0x1,%eax
  801e71:	74 17                	je     801e8a <free+0xab>
  801e73:	83 ec 04             	sub    $0x4,%esp
  801e76:	68 08 41 80 00       	push   $0x804108
  801e7b:	68 8e 00 00 00       	push   $0x8e
  801e80:	68 1f 41 80 00       	push   $0x80411f
  801e85:	e8 2d eb ff ff       	call   8009b7 <_panic>

	uint32 n =areaSize[index];
  801e8a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e8d:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801e94:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  801e97:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e9a:	c1 e0 0c             	shl    $0xc,%eax
  801e9d:	83 ec 08             	sub    $0x8,%esp
  801ea0:	50                   	push   %eax
  801ea1:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ea4:	e8 59 0e 00 00       	call   802d02 <sys_free_user_mem>
  801ea9:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  801eac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eaf:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801eb6:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  801eba:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801ebf:	05 00 00 00 80       	add    $0x80000000,%eax
  801ec4:	c1 e8 0c             	shr    $0xc,%eax
  801ec7:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  801eca:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801ecd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ed0:	01 d0                	add    %edx,%eax
  801ed2:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  801ed5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ed8:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801edb:	73 45                	jae    801f22 <free+0x143>
  801edd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ee0:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801ee7:	83 f8 02             	cmp    $0x2,%eax
  801eea:	75 36                	jne    801f22 <free+0x143>
		n +=areaSize[next];
  801eec:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801eef:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801ef6:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  801ef9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801efc:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801f03:	00 00 00 00 
		areaState[next] =AREA_NONE;
  801f07:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f0a:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801f11:	00 00 00 00 
		areaSize[index] =n;}
  801f15:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f18:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801f1b:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)

	uint32 prev =NO_AREA;
  801f22:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  801f29:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  801f30:	eb 13                	jmp    801f45 <free+0x166>
		prev =i;
  801f32:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f35:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  801f38:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f3b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f42:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  801f45:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f48:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801f4b:	72 e5                	jb     801f32 <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  801f4d:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  801f51:	74 4b                	je     801f9e <free+0x1bf>
  801f53:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f56:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801f5d:	83 f8 02             	cmp    $0x2,%eax
  801f60:	75 3c                	jne    801f9e <free+0x1bf>
		n +=areaSize[prev];
  801f62:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f65:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f6c:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  801f6f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f72:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801f79:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801f7d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f80:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801f87:	00 00 00 00 
		areaSize[prev] =n;
  801f8b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f8e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801f91:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		index = prev;}
  801f98:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f9b:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  801f9e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801fa1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fa4:	01 d0                	add    %edx,%eax
  801fa6:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801fa9:	75 2f                	jne    801fda <free+0x1fb>
		areaSize[index] =0;
  801fab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fae:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801fb5:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801fb9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fbc:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801fc3:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  801fc7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fca:	05 00 00 08 00       	add    $0x80000,%eax
  801fcf:	c1 e0 0c             	shl    $0xc,%eax
  801fd2:	a3 4c 50 90 00       	mov    %eax,0x90504c
  801fd7:	eb 01                	jmp    801fda <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801fd9:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  801fda:	c9                   	leave  
  801fdb:	c3                   	ret    

00801fdc <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  801fdc:	55                   	push   %ebp
  801fdd:	89 e5                	mov    %esp,%ebp
  801fdf:	83 ec 58             	sub    $0x58,%esp
  801fe2:	8b 45 10             	mov    0x10(%ebp),%eax
  801fe5:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801fe8:	e8 7d fb ff ff       	call   801b6a <uheap_init>
	if (size == 0) return NULL ;
  801fed:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801ff1:	75 0a                	jne    801ffd <smalloc+0x21>
  801ff3:	b8 00 00 00 00       	mov    $0x0,%eax
  801ff8:	e9 e4 02 00 00       	jmp    8022e1 <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801ffd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802001:	75 0a                	jne    80200d <smalloc+0x31>
  802003:	b8 00 00 00 00       	mov    $0x0,%eax
  802008:	e9 d4 02 00 00       	jmp    8022e1 <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  80200d:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  802014:	8b 55 0c             	mov    0xc(%ebp),%edx
  802017:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80201a:	01 d0                	add    %edx,%eax
  80201c:	48                   	dec    %eax
  80201d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  802020:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802023:	ba 00 00 00 00       	mov    $0x0,%edx
  802028:	f7 75 d8             	divl   -0x28(%ebp)
  80202b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80202e:	29 d0                	sub    %edx,%eax
  802030:	c1 e8 0c             	shr    $0xc,%eax
  802033:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802036:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80203b:	05 00 00 00 80       	add    $0x80000000,%eax
  802040:	c1 e8 0c             	shr    $0xc,%eax
  802043:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  802046:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  80204d:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  802054:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  80205b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  802062:	eb 64                	jmp    8020c8 <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  802064:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802067:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80206e:	83 f8 02             	cmp    $0x2,%eax
  802071:	75 48                	jne    8020bb <smalloc+0xdf>
		if (areaSize[i] == need){
  802073:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802076:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80207d:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  802080:	75 08                	jne    80208a <smalloc+0xae>
		 bgin = i;
  802082:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802085:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  802088:	eb 46                	jmp    8020d0 <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  80208a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80208d:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802094:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  802097:	76 22                	jbe    8020bb <smalloc+0xdf>
  802099:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80209c:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8020a3:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8020a6:	76 13                	jbe    8020bb <smalloc+0xdf>
				gindex=i;
  8020a8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  8020ae:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020b1:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8020b8:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  8020bb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020be:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8020c5:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  8020c8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020cb:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8020ce:	72 94                	jb     802064 <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  8020d0:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8020d4:	75 36                	jne    80210c <smalloc+0x130>
  8020d6:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8020da:	74 30                	je     80210c <smalloc+0x130>
		bgin = gindex;
  8020dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020df:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  8020e2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8020e5:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8020e8:	01 c2                	add    %eax,%edx
  8020ea:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020ed:	2b 45 d0             	sub    -0x30(%ebp),%eax
  8020f0:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  8020f7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8020fa:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8020fd:	01 d0                	add    %edx,%eax
  8020ff:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802106:	02 00 00 00 
  80210a:	eb 46                	jmp    802152 <smalloc+0x176>
	else if (bgin==NO_AREA) {
  80210c:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802110:	75 40                	jne    802152 <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  802112:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802117:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80211c:	29 c2                	sub    %eax,%edx
  80211e:	89 d0                	mov    %edx,%eax
  802120:	c1 e8 0c             	shr    $0xc,%eax
  802123:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  802126:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802129:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80212c:	76 0a                	jbe    802138 <smalloc+0x15c>
  80212e:	b8 00 00 00 00       	mov    $0x0,%eax
  802133:	e9 a9 01 00 00       	jmp    8022e1 <smalloc+0x305>
	bgin = uPag;
  802138:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80213b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  80213e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802141:	c1 e0 0c             	shl    $0xc,%eax
  802144:	89 c2                	mov    %eax,%edx
  802146:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80214b:	01 d0                	add    %edx,%eax
  80214d:	a3 4c 50 90 00       	mov    %eax,0x90504c
}
	areaSize[bgin]=need;
  802152:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802155:	8b 55 d0             	mov    -0x30(%ebp),%edx
  802158:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin]=AREA_USED;
  80215f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802162:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  802169:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  80216d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802170:	05 00 00 08 00       	add    $0x80000,%eax
  802175:	c1 e0 0c             	shl    $0xc,%eax
  802178:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  80217b:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80217e:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  802182:	52                   	push   %edx
  802183:	50                   	push   %eax
  802184:	ff 75 0c             	pushl  0xc(%ebp)
  802187:	ff 75 08             	pushl  0x8(%ebp)
  80218a:	e8 2f 08 00 00       	call   8029be <sys_create_shared_object>
  80218f:	83 c4 10             	add    $0x10,%esp
  802192:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  802195:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802199:	0f 89 3f 01 00 00    	jns    8022de <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  80219f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021a2:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8021a9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  8021ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021af:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8021b6:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8021ba:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8021bf:	05 00 00 00 80       	add    $0x80000000,%eax
  8021c4:	c1 e8 0c             	shr    $0xc,%eax
  8021c7:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  8021ca:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8021cd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021d0:	01 d0                	add    %edx,%eax
  8021d2:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  8021d5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8021d8:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8021db:	73 45                	jae    802222 <smalloc+0x246>
  8021dd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8021e0:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8021e7:	83 f8 02             	cmp    $0x2,%eax
  8021ea:	75 36                	jne    802222 <smalloc+0x246>
				n +=areaSize[next];
  8021ec:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8021ef:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8021f6:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  8021f9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8021fc:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802203:	00 00 00 00 
				areaState[next] = AREA_NONE;
  802207:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80220a:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802211:	00 00 00 00 
                areaSize[bgin] = n; }
  802215:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802218:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80221b:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			    uint32 pre = NO_AREA;
  802222:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  802229:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  802230:	eb 13                	jmp    802245 <smalloc+0x269>
				pre = scann;
  802232:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802235:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  802238:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80223b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802242:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  802245:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802248:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80224b:	72 e5                	jb     802232 <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  80224d:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  802251:	74 4b                	je     80229e <smalloc+0x2c2>
  802253:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802256:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80225d:	83 f8 02             	cmp    $0x2,%eax
  802260:	75 3c                	jne    80229e <smalloc+0x2c2>
				n+=areaSize[pre];
  802262:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802265:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80226c:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  80226f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802272:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802279:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  80227d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802280:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802287:	00 00 00 00 
				areaSize[pre] = n;
  80228b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80228e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802291:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
				bgin = pre;
  802298:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80229b:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  80229e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8022a1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8022a4:	01 d0                	add    %edx,%eax
  8022a6:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8022a9:	75 2c                	jne    8022d7 <smalloc+0x2fb>
				areaSize[bgin]= 0;
  8022ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022ae:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8022b5:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  8022b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022bc:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8022c3:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  8022c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022ca:	05 00 00 08 00       	add    $0x80000,%eax
  8022cf:	c1 e0 0c             	shl    $0xc,%eax
  8022d2:	a3 4c 50 90 00       	mov    %eax,0x90504c
			return NULL; }
  8022d7:	b8 00 00 00 00       	mov    $0x0,%eax
  8022dc:	eb 03                	jmp    8022e1 <smalloc+0x305>
	return (void*)address;
  8022de:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  8022e1:	c9                   	leave  
  8022e2:	c3                   	ret    

008022e3 <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  8022e3:	55                   	push   %ebp
  8022e4:	89 e5                	mov    %esp,%ebp
  8022e6:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022e9:	e8 7c f8 ff ff       	call   801b6a <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  8022ee:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022f2:	75 0a                	jne    8022fe <sget+0x1b>
  8022f4:	b8 00 00 00 00       	mov    $0x0,%eax
  8022f9:	e9 08 03 00 00       	jmp    802606 <sget+0x323>
	int size = 0;
  8022fe:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802305:	8b 45 08             	mov    0x8(%ebp),%eax
  802308:	83 ec 04             	sub    $0x4,%esp
  80230b:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  80230e:	52                   	push   %edx
  80230f:	ff 75 0c             	pushl  0xc(%ebp)
  802312:	50                   	push   %eax
  802313:	e8 d0 06 00 00       	call   8029e8 <sys_get_share_info>
  802318:	83 c4 10             	add    $0x10,%esp
  80231b:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  80231e:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  802322:	78 07                	js     80232b <sget+0x48>
  802324:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  802327:	85 c0                	test   %eax,%eax
  802329:	7f 0a                	jg     802335 <sget+0x52>
  80232b:	b8 00 00 00 00       	mov    $0x0,%eax
  802330:	e9 d1 02 00 00       	jmp    802606 <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  802335:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  80233c:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  80233f:	89 c2                	mov    %eax,%edx
  802341:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802344:	01 d0                	add    %edx,%eax
  802346:	48                   	dec    %eax
  802347:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80234a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80234d:	ba 00 00 00 00       	mov    $0x0,%edx
  802352:	f7 75 d4             	divl   -0x2c(%ebp)
  802355:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802358:	29 d0                	sub    %edx,%eax
  80235a:	c1 e8 0c             	shr    $0xc,%eax
  80235d:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802360:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802365:	05 00 00 00 80       	add    $0x80000000,%eax
  80236a:	c1 e8 0c             	shr    $0xc,%eax
  80236d:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  802370:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  802377:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  80237e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  802385:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  80238c:	eb 64                	jmp    8023f2 <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  80238e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802391:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802398:	83 f8 02             	cmp    $0x2,%eax
  80239b:	75 48                	jne    8023e5 <sget+0x102>
		if (areaSize[i]==need) {
  80239d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023a0:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8023a7:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8023aa:	75 08                	jne    8023b4 <sget+0xd1>
			bgin =i;
  8023ac:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023af:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  8023b2:	eb 46                	jmp    8023fa <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  8023b4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023b7:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8023be:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8023c1:	76 22                	jbe    8023e5 <sget+0x102>
  8023c3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023c6:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8023cd:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8023d0:	76 13                	jbe    8023e5 <sget+0x102>
			gindex = i;
  8023d2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023d5:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  8023d8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023db:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8023e2:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  8023e5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023e8:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8023ef:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  8023f2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023f5:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8023f8:	72 94                	jb     80238e <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  8023fa:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8023fe:	75 36                	jne    802436 <sget+0x153>
  802400:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  802404:	74 30                	je     802436 <sget+0x153>
	 bgin = gindex;
  802406:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802409:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  80240c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80240f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802412:	01 c2                	add    %eax,%edx
  802414:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802417:	2b 45 cc             	sub    -0x34(%ebp),%eax
  80241a:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  802421:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802424:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802427:	01 d0                	add    %edx,%eax
  802429:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802430:	02 00 00 00 
  802434:	eb 46                	jmp    80247c <sget+0x199>
  802436:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80243a:	75 40                	jne    80247c <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  80243c:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802441:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802446:	29 c2                	sub    %eax,%edx
  802448:	89 d0                	mov    %edx,%eax
  80244a:	c1 e8 0c             	shr    $0xc,%eax
  80244d:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  802450:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802453:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  802456:	76 0a                	jbe    802462 <sget+0x17f>
  802458:	b8 00 00 00 00       	mov    $0x0,%eax
  80245d:	e9 a4 01 00 00       	jmp    802606 <sget+0x323>
		bgin = usPag;
  802462:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802465:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  802468:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80246b:	c1 e0 0c             	shl    $0xc,%eax
  80246e:	89 c2                	mov    %eax,%edx
  802470:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802475:	01 d0                	add    %edx,%eax
  802477:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
	areaSize[bgin] = need;
  80247c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80247f:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802482:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin] = AREA_USED;
  802489:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80248c:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  802493:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  802497:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80249a:	05 00 00 08 00       	add    $0x80000,%eax
  80249f:	c1 e0 0c             	shl    $0xc,%eax
  8024a2:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  8024a5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8024a8:	83 ec 08             	sub    $0x8,%esp
  8024ab:	50                   	push   %eax
  8024ac:	ff 75 d8             	pushl  -0x28(%ebp)
  8024af:	e8 52 05 00 00       	call   802a06 <sys_get_shared_object>
  8024b4:	83 c4 10             	add    $0x10,%esp
  8024b7:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  8024ba:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8024be:	0f 89 3f 01 00 00    	jns    802603 <sget+0x320>
		uint32 n = areaSize[bgin];
  8024c4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024c7:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8024ce:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  8024d1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024d4:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8024db:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8024df:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8024e4:	05 00 00 00 80       	add    $0x80000000,%eax
  8024e9:	c1 e8 0c             	shr    $0xc,%eax
  8024ec:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  8024ef:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8024f2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024f5:	01 d0                	add    %edx,%eax
  8024f7:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  8024fa:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8024fd:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802500:	73 45                	jae    802547 <sget+0x264>
  802502:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802505:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80250c:	83 f8 02             	cmp    $0x2,%eax
  80250f:	75 36                	jne    802547 <sget+0x264>
		n += areaSize[next];
  802511:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802514:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80251b:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  80251e:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802521:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802528:	00 00 00 00 
			areaState[next] = AREA_NONE;
  80252c:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80252f:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802536:	00 00 00 00 
			areaSize[bgin] = n;}
  80253a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80253d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802540:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		uint32 pre = NO_AREA;
  802547:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  80254e:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  802555:	eb 13                	jmp    80256a <sget+0x287>
			 pre=scann;
  802557:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80255a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  80255d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802560:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802567:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  80256a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80256d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802570:	72 e5                	jb     802557 <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  802572:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  802576:	74 4b                	je     8025c3 <sget+0x2e0>
  802578:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80257b:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802582:	83 f8 02             	cmp    $0x2,%eax
  802585:	75 3c                	jne    8025c3 <sget+0x2e0>
			n += areaSize[pre];
  802587:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80258a:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802591:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  802594:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802597:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  80259e:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  8025a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025a5:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8025ac:	00 00 00 00 
			areaSize[pre]=n;
  8025b0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025b3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8025b6:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			bgin = pre;}
  8025bd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025c0:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  8025c3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8025c6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8025c9:	01 d0                	add    %edx,%eax
  8025cb:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8025ce:	75 2c                	jne    8025fc <sget+0x319>
			areaSize[bgin] = 0;
  8025d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025d3:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8025da:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  8025de:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025e1:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8025e8:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  8025ec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025ef:	05 00 00 08 00       	add    $0x80000,%eax
  8025f4:	c1 e0 0c             	shl    $0xc,%eax
  8025f7:	a3 4c 50 90 00       	mov    %eax,0x90504c
		return NULL;
  8025fc:	b8 00 00 00 00       	mov    $0x0,%eax
  802601:	eb 03                	jmp    802606 <sget+0x323>
	}
	    return (void*)address;
  802603:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  802606:	c9                   	leave  
  802607:	c3                   	ret    

00802608 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802608:	55                   	push   %ebp
  802609:	89 e5                	mov    %esp,%ebp
  80260b:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  80260e:	8b 45 08             	mov    0x8(%ebp),%eax
  802611:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  802614:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802617:	85 c0                	test   %eax,%eax
  802619:	79 16                	jns    802631 <sfree+0x29>
  80261b:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802620:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  802623:	73 0c                	jae    802631 <sfree+0x29>
  802625:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802628:	25 ff 0f 00 00       	and    $0xfff,%eax
  80262d:	85 c0                	test   %eax,%eax
  80262f:	74 17                	je     802648 <sfree+0x40>
  802631:	83 ec 04             	sub    $0x4,%esp
  802634:	68 2b 41 80 00       	push   $0x80412b
  802639:	68 4e 01 00 00       	push   $0x14e
  80263e:	68 1f 41 80 00       	push   $0x80411f
  802643:	e8 6f e3 ff ff       	call   8009b7 <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  802648:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80264b:	05 00 00 00 80       	add    $0x80000000,%eax
  802650:	c1 e8 0c             	shr    $0xc,%eax
  802653:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  802656:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802659:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802660:	83 f8 01             	cmp    $0x1,%eax
  802663:	74 17                	je     80267c <sfree+0x74>
  802665:	83 ec 04             	sub    $0x4,%esp
  802668:	68 2b 41 80 00       	push   $0x80412b
  80266d:	68 50 01 00 00       	push   $0x150
  802672:	68 1f 41 80 00       	push   $0x80411f
  802677:	e8 3b e3 ff ff       	call   8009b7 <_panic>
	sys_delete_shared_object(0, virtual_address);
  80267c:	83 ec 08             	sub    $0x8,%esp
  80267f:	ff 75 08             	pushl  0x8(%ebp)
  802682:	6a 00                	push   $0x0
  802684:	e8 9a 03 00 00       	call   802a23 <sys_delete_shared_object>
  802689:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  80268c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80268f:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802696:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  802699:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80269c:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8026a3:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8026a7:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8026ac:	05 00 00 00 80       	add    $0x80000000,%eax
  8026b1:	c1 e8 0c             	shr    $0xc,%eax
  8026b4:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  8026b7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026bd:	01 d0                	add    %edx,%eax
  8026bf:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  8026c2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8026c5:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8026c8:	73 45                	jae    80270f <sfree+0x107>
  8026ca:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8026cd:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8026d4:	83 f8 02             	cmp    $0x2,%eax
  8026d7:	75 36                	jne    80270f <sfree+0x107>
			n += areaSize[next];
  8026d9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8026dc:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8026e3:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  8026e6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8026e9:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8026f0:	00 00 00 00 
			areaState[next] = AREA_NONE;
  8026f4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8026f7:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8026fe:	00 00 00 00 
			areaSize[start] = n;
  802702:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802705:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802708:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  80270f:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  802716:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  80271d:	eb 13                	jmp    802732 <sfree+0x12a>
		prev = k;
  80271f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802722:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  802725:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802728:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80272f:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  802732:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802735:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802738:	72 e5                	jb     80271f <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  80273a:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  80273e:	74 4b                	je     80278b <sfree+0x183>
  802740:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802743:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80274a:	83 f8 02             	cmp    $0x2,%eax
  80274d:	75 3c                	jne    80278b <sfree+0x183>
		n += areaSize[prev];
  80274f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802752:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802759:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  80275c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80275f:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802766:	00 00 00 00 
		areaState[start] = AREA_NONE;
  80276a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80276d:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802774:	00 00 00 00 
		areaSize[prev] = n;
  802778:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80277b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80277e:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		start = prev;
  802785:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802788:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  80278b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80278e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802791:	01 d0                	add    %edx,%eax
  802793:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802796:	75 2c                	jne    8027c4 <sfree+0x1bc>
		areaSize[start] = 0;
  802798:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80279b:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8027a2:	00 00 00 00 
		areaState[start] = AREA_NONE;
  8027a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027a9:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8027b0:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  8027b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027b7:	05 00 00 08 00       	add    $0x80000,%eax
  8027bc:	c1 e0 0c             	shl    $0xc,%eax
  8027bf:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
}
  8027c4:	90                   	nop
  8027c5:	c9                   	leave  
  8027c6:	c3                   	ret    

008027c7 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8027c7:	55                   	push   %ebp
  8027c8:	89 e5                	mov    %esp,%ebp
  8027ca:	57                   	push   %edi
  8027cb:	56                   	push   %esi
  8027cc:	53                   	push   %ebx
  8027cd:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8027d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8027d3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027d6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8027d9:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8027dc:	8b 7d 18             	mov    0x18(%ebp),%edi
  8027df:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8027e2:	cd 30                	int    $0x30
  8027e4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8027e7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8027ea:	83 c4 10             	add    $0x10,%esp
  8027ed:	5b                   	pop    %ebx
  8027ee:	5e                   	pop    %esi
  8027ef:	5f                   	pop    %edi
  8027f0:	5d                   	pop    %ebp
  8027f1:	c3                   	ret    

008027f2 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8027f2:	55                   	push   %ebp
  8027f3:	89 e5                	mov    %esp,%ebp
  8027f5:	83 ec 04             	sub    $0x4,%esp
  8027f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8027fb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8027fe:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802801:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802805:	8b 45 08             	mov    0x8(%ebp),%eax
  802808:	6a 00                	push   $0x0
  80280a:	51                   	push   %ecx
  80280b:	52                   	push   %edx
  80280c:	ff 75 0c             	pushl  0xc(%ebp)
  80280f:	50                   	push   %eax
  802810:	6a 00                	push   $0x0
  802812:	e8 b0 ff ff ff       	call   8027c7 <syscall>
  802817:	83 c4 18             	add    $0x18,%esp
}
  80281a:	90                   	nop
  80281b:	c9                   	leave  
  80281c:	c3                   	ret    

0080281d <sys_cgetc>:

int
sys_cgetc(void)
{
  80281d:	55                   	push   %ebp
  80281e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802820:	6a 00                	push   $0x0
  802822:	6a 00                	push   $0x0
  802824:	6a 00                	push   $0x0
  802826:	6a 00                	push   $0x0
  802828:	6a 00                	push   $0x0
  80282a:	6a 02                	push   $0x2
  80282c:	e8 96 ff ff ff       	call   8027c7 <syscall>
  802831:	83 c4 18             	add    $0x18,%esp
}
  802834:	c9                   	leave  
  802835:	c3                   	ret    

00802836 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802836:	55                   	push   %ebp
  802837:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802839:	6a 00                	push   $0x0
  80283b:	6a 00                	push   $0x0
  80283d:	6a 00                	push   $0x0
  80283f:	6a 00                	push   $0x0
  802841:	6a 00                	push   $0x0
  802843:	6a 03                	push   $0x3
  802845:	e8 7d ff ff ff       	call   8027c7 <syscall>
  80284a:	83 c4 18             	add    $0x18,%esp
}
  80284d:	90                   	nop
  80284e:	c9                   	leave  
  80284f:	c3                   	ret    

00802850 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802850:	55                   	push   %ebp
  802851:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802853:	6a 00                	push   $0x0
  802855:	6a 00                	push   $0x0
  802857:	6a 00                	push   $0x0
  802859:	6a 00                	push   $0x0
  80285b:	6a 00                	push   $0x0
  80285d:	6a 04                	push   $0x4
  80285f:	e8 63 ff ff ff       	call   8027c7 <syscall>
  802864:	83 c4 18             	add    $0x18,%esp
}
  802867:	90                   	nop
  802868:	c9                   	leave  
  802869:	c3                   	ret    

0080286a <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80286a:	55                   	push   %ebp
  80286b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80286d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802870:	8b 45 08             	mov    0x8(%ebp),%eax
  802873:	6a 00                	push   $0x0
  802875:	6a 00                	push   $0x0
  802877:	6a 00                	push   $0x0
  802879:	52                   	push   %edx
  80287a:	50                   	push   %eax
  80287b:	6a 08                	push   $0x8
  80287d:	e8 45 ff ff ff       	call   8027c7 <syscall>
  802882:	83 c4 18             	add    $0x18,%esp
}
  802885:	c9                   	leave  
  802886:	c3                   	ret    

00802887 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802887:	55                   	push   %ebp
  802888:	89 e5                	mov    %esp,%ebp
  80288a:	56                   	push   %esi
  80288b:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80288c:	8b 75 18             	mov    0x18(%ebp),%esi
  80288f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802892:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802895:	8b 55 0c             	mov    0xc(%ebp),%edx
  802898:	8b 45 08             	mov    0x8(%ebp),%eax
  80289b:	56                   	push   %esi
  80289c:	53                   	push   %ebx
  80289d:	51                   	push   %ecx
  80289e:	52                   	push   %edx
  80289f:	50                   	push   %eax
  8028a0:	6a 09                	push   $0x9
  8028a2:	e8 20 ff ff ff       	call   8027c7 <syscall>
  8028a7:	83 c4 18             	add    $0x18,%esp
}
  8028aa:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8028ad:	5b                   	pop    %ebx
  8028ae:	5e                   	pop    %esi
  8028af:	5d                   	pop    %ebp
  8028b0:	c3                   	ret    

008028b1 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8028b1:	55                   	push   %ebp
  8028b2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8028b4:	6a 00                	push   $0x0
  8028b6:	6a 00                	push   $0x0
  8028b8:	6a 00                	push   $0x0
  8028ba:	6a 00                	push   $0x0
  8028bc:	ff 75 08             	pushl  0x8(%ebp)
  8028bf:	6a 0a                	push   $0xa
  8028c1:	e8 01 ff ff ff       	call   8027c7 <syscall>
  8028c6:	83 c4 18             	add    $0x18,%esp
}
  8028c9:	c9                   	leave  
  8028ca:	c3                   	ret    

008028cb <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8028cb:	55                   	push   %ebp
  8028cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8028ce:	6a 00                	push   $0x0
  8028d0:	6a 00                	push   $0x0
  8028d2:	6a 00                	push   $0x0
  8028d4:	ff 75 0c             	pushl  0xc(%ebp)
  8028d7:	ff 75 08             	pushl  0x8(%ebp)
  8028da:	6a 0b                	push   $0xb
  8028dc:	e8 e6 fe ff ff       	call   8027c7 <syscall>
  8028e1:	83 c4 18             	add    $0x18,%esp
}
  8028e4:	c9                   	leave  
  8028e5:	c3                   	ret    

008028e6 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8028e6:	55                   	push   %ebp
  8028e7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8028e9:	6a 00                	push   $0x0
  8028eb:	6a 00                	push   $0x0
  8028ed:	6a 00                	push   $0x0
  8028ef:	6a 00                	push   $0x0
  8028f1:	6a 00                	push   $0x0
  8028f3:	6a 0c                	push   $0xc
  8028f5:	e8 cd fe ff ff       	call   8027c7 <syscall>
  8028fa:	83 c4 18             	add    $0x18,%esp
}
  8028fd:	c9                   	leave  
  8028fe:	c3                   	ret    

008028ff <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8028ff:	55                   	push   %ebp
  802900:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802902:	6a 00                	push   $0x0
  802904:	6a 00                	push   $0x0
  802906:	6a 00                	push   $0x0
  802908:	6a 00                	push   $0x0
  80290a:	6a 00                	push   $0x0
  80290c:	6a 0d                	push   $0xd
  80290e:	e8 b4 fe ff ff       	call   8027c7 <syscall>
  802913:	83 c4 18             	add    $0x18,%esp
}
  802916:	c9                   	leave  
  802917:	c3                   	ret    

00802918 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802918:	55                   	push   %ebp
  802919:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80291b:	6a 00                	push   $0x0
  80291d:	6a 00                	push   $0x0
  80291f:	6a 00                	push   $0x0
  802921:	6a 00                	push   $0x0
  802923:	6a 00                	push   $0x0
  802925:	6a 0e                	push   $0xe
  802927:	e8 9b fe ff ff       	call   8027c7 <syscall>
  80292c:	83 c4 18             	add    $0x18,%esp
}
  80292f:	c9                   	leave  
  802930:	c3                   	ret    

00802931 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802931:	55                   	push   %ebp
  802932:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802934:	6a 00                	push   $0x0
  802936:	6a 00                	push   $0x0
  802938:	6a 00                	push   $0x0
  80293a:	6a 00                	push   $0x0
  80293c:	6a 00                	push   $0x0
  80293e:	6a 0f                	push   $0xf
  802940:	e8 82 fe ff ff       	call   8027c7 <syscall>
  802945:	83 c4 18             	add    $0x18,%esp
}
  802948:	c9                   	leave  
  802949:	c3                   	ret    

0080294a <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80294a:	55                   	push   %ebp
  80294b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80294d:	6a 00                	push   $0x0
  80294f:	6a 00                	push   $0x0
  802951:	6a 00                	push   $0x0
  802953:	6a 00                	push   $0x0
  802955:	ff 75 08             	pushl  0x8(%ebp)
  802958:	6a 10                	push   $0x10
  80295a:	e8 68 fe ff ff       	call   8027c7 <syscall>
  80295f:	83 c4 18             	add    $0x18,%esp
}
  802962:	c9                   	leave  
  802963:	c3                   	ret    

00802964 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802964:	55                   	push   %ebp
  802965:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802967:	6a 00                	push   $0x0
  802969:	6a 00                	push   $0x0
  80296b:	6a 00                	push   $0x0
  80296d:	6a 00                	push   $0x0
  80296f:	6a 00                	push   $0x0
  802971:	6a 11                	push   $0x11
  802973:	e8 4f fe ff ff       	call   8027c7 <syscall>
  802978:	83 c4 18             	add    $0x18,%esp
}
  80297b:	90                   	nop
  80297c:	c9                   	leave  
  80297d:	c3                   	ret    

0080297e <sys_cputc>:

void
sys_cputc(const char c)
{
  80297e:	55                   	push   %ebp
  80297f:	89 e5                	mov    %esp,%ebp
  802981:	83 ec 04             	sub    $0x4,%esp
  802984:	8b 45 08             	mov    0x8(%ebp),%eax
  802987:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80298a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80298e:	6a 00                	push   $0x0
  802990:	6a 00                	push   $0x0
  802992:	6a 00                	push   $0x0
  802994:	6a 00                	push   $0x0
  802996:	50                   	push   %eax
  802997:	6a 01                	push   $0x1
  802999:	e8 29 fe ff ff       	call   8027c7 <syscall>
  80299e:	83 c4 18             	add    $0x18,%esp
}
  8029a1:	90                   	nop
  8029a2:	c9                   	leave  
  8029a3:	c3                   	ret    

008029a4 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8029a4:	55                   	push   %ebp
  8029a5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8029a7:	6a 00                	push   $0x0
  8029a9:	6a 00                	push   $0x0
  8029ab:	6a 00                	push   $0x0
  8029ad:	6a 00                	push   $0x0
  8029af:	6a 00                	push   $0x0
  8029b1:	6a 14                	push   $0x14
  8029b3:	e8 0f fe ff ff       	call   8027c7 <syscall>
  8029b8:	83 c4 18             	add    $0x18,%esp
}
  8029bb:	90                   	nop
  8029bc:	c9                   	leave  
  8029bd:	c3                   	ret    

008029be <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8029be:	55                   	push   %ebp
  8029bf:	89 e5                	mov    %esp,%ebp
  8029c1:	83 ec 04             	sub    $0x4,%esp
  8029c4:	8b 45 10             	mov    0x10(%ebp),%eax
  8029c7:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8029ca:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8029cd:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8029d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8029d4:	6a 00                	push   $0x0
  8029d6:	51                   	push   %ecx
  8029d7:	52                   	push   %edx
  8029d8:	ff 75 0c             	pushl  0xc(%ebp)
  8029db:	50                   	push   %eax
  8029dc:	6a 15                	push   $0x15
  8029de:	e8 e4 fd ff ff       	call   8027c7 <syscall>
  8029e3:	83 c4 18             	add    $0x18,%esp
}
  8029e6:	c9                   	leave  
  8029e7:	c3                   	ret    

008029e8 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8029e8:	55                   	push   %ebp
  8029e9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8029eb:	8b 55 10             	mov    0x10(%ebp),%edx
  8029ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029f1:	6a 00                	push   $0x0
  8029f3:	6a 00                	push   $0x0
  8029f5:	52                   	push   %edx
  8029f6:	50                   	push   %eax
  8029f7:	ff 75 08             	pushl  0x8(%ebp)
  8029fa:	6a 16                	push   $0x16
  8029fc:	e8 c6 fd ff ff       	call   8027c7 <syscall>
  802a01:	83 c4 18             	add    $0x18,%esp
}
  802a04:	c9                   	leave  
  802a05:	c3                   	ret    

00802a06 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802a06:	55                   	push   %ebp
  802a07:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802a09:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a0c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a0f:	6a 00                	push   $0x0
  802a11:	6a 00                	push   $0x0
  802a13:	6a 00                	push   $0x0
  802a15:	52                   	push   %edx
  802a16:	50                   	push   %eax
  802a17:	6a 17                	push   $0x17
  802a19:	e8 a9 fd ff ff       	call   8027c7 <syscall>
  802a1e:	83 c4 18             	add    $0x18,%esp
}
  802a21:	c9                   	leave  
  802a22:	c3                   	ret    

00802a23 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802a23:	55                   	push   %ebp
  802a24:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802a26:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a29:	8b 45 08             	mov    0x8(%ebp),%eax
  802a2c:	6a 00                	push   $0x0
  802a2e:	6a 00                	push   $0x0
  802a30:	6a 00                	push   $0x0
  802a32:	52                   	push   %edx
  802a33:	50                   	push   %eax
  802a34:	6a 18                	push   $0x18
  802a36:	e8 8c fd ff ff       	call   8027c7 <syscall>
  802a3b:	83 c4 18             	add    $0x18,%esp
}
  802a3e:	c9                   	leave  
  802a3f:	c3                   	ret    

00802a40 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802a40:	55                   	push   %ebp
  802a41:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802a43:	8b 45 08             	mov    0x8(%ebp),%eax
  802a46:	6a 00                	push   $0x0
  802a48:	ff 75 14             	pushl  0x14(%ebp)
  802a4b:	ff 75 10             	pushl  0x10(%ebp)
  802a4e:	ff 75 0c             	pushl  0xc(%ebp)
  802a51:	50                   	push   %eax
  802a52:	6a 19                	push   $0x19
  802a54:	e8 6e fd ff ff       	call   8027c7 <syscall>
  802a59:	83 c4 18             	add    $0x18,%esp
}
  802a5c:	c9                   	leave  
  802a5d:	c3                   	ret    

00802a5e <sys_run_env>:

void sys_run_env(int32 envId)
{
  802a5e:	55                   	push   %ebp
  802a5f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802a61:	8b 45 08             	mov    0x8(%ebp),%eax
  802a64:	6a 00                	push   $0x0
  802a66:	6a 00                	push   $0x0
  802a68:	6a 00                	push   $0x0
  802a6a:	6a 00                	push   $0x0
  802a6c:	50                   	push   %eax
  802a6d:	6a 1a                	push   $0x1a
  802a6f:	e8 53 fd ff ff       	call   8027c7 <syscall>
  802a74:	83 c4 18             	add    $0x18,%esp
}
  802a77:	90                   	nop
  802a78:	c9                   	leave  
  802a79:	c3                   	ret    

00802a7a <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802a7a:	55                   	push   %ebp
  802a7b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802a7d:	8b 45 08             	mov    0x8(%ebp),%eax
  802a80:	6a 00                	push   $0x0
  802a82:	6a 00                	push   $0x0
  802a84:	6a 00                	push   $0x0
  802a86:	6a 00                	push   $0x0
  802a88:	50                   	push   %eax
  802a89:	6a 1b                	push   $0x1b
  802a8b:	e8 37 fd ff ff       	call   8027c7 <syscall>
  802a90:	83 c4 18             	add    $0x18,%esp
}
  802a93:	c9                   	leave  
  802a94:	c3                   	ret    

00802a95 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802a95:	55                   	push   %ebp
  802a96:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802a98:	6a 00                	push   $0x0
  802a9a:	6a 00                	push   $0x0
  802a9c:	6a 00                	push   $0x0
  802a9e:	6a 00                	push   $0x0
  802aa0:	6a 00                	push   $0x0
  802aa2:	6a 05                	push   $0x5
  802aa4:	e8 1e fd ff ff       	call   8027c7 <syscall>
  802aa9:	83 c4 18             	add    $0x18,%esp
}
  802aac:	c9                   	leave  
  802aad:	c3                   	ret    

00802aae <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802aae:	55                   	push   %ebp
  802aaf:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802ab1:	6a 00                	push   $0x0
  802ab3:	6a 00                	push   $0x0
  802ab5:	6a 00                	push   $0x0
  802ab7:	6a 00                	push   $0x0
  802ab9:	6a 00                	push   $0x0
  802abb:	6a 06                	push   $0x6
  802abd:	e8 05 fd ff ff       	call   8027c7 <syscall>
  802ac2:	83 c4 18             	add    $0x18,%esp
}
  802ac5:	c9                   	leave  
  802ac6:	c3                   	ret    

00802ac7 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802ac7:	55                   	push   %ebp
  802ac8:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802aca:	6a 00                	push   $0x0
  802acc:	6a 00                	push   $0x0
  802ace:	6a 00                	push   $0x0
  802ad0:	6a 00                	push   $0x0
  802ad2:	6a 00                	push   $0x0
  802ad4:	6a 07                	push   $0x7
  802ad6:	e8 ec fc ff ff       	call   8027c7 <syscall>
  802adb:	83 c4 18             	add    $0x18,%esp
}
  802ade:	c9                   	leave  
  802adf:	c3                   	ret    

00802ae0 <sys_exit_env>:


void sys_exit_env(void)
{
  802ae0:	55                   	push   %ebp
  802ae1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802ae3:	6a 00                	push   $0x0
  802ae5:	6a 00                	push   $0x0
  802ae7:	6a 00                	push   $0x0
  802ae9:	6a 00                	push   $0x0
  802aeb:	6a 00                	push   $0x0
  802aed:	6a 1c                	push   $0x1c
  802aef:	e8 d3 fc ff ff       	call   8027c7 <syscall>
  802af4:	83 c4 18             	add    $0x18,%esp
}
  802af7:	90                   	nop
  802af8:	c9                   	leave  
  802af9:	c3                   	ret    

00802afa <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802afa:	55                   	push   %ebp
  802afb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802afd:	6a 00                	push   $0x0
  802aff:	6a 00                	push   $0x0
  802b01:	ff 75 10             	pushl  0x10(%ebp)
  802b04:	ff 75 0c             	pushl  0xc(%ebp)
  802b07:	ff 75 08             	pushl  0x8(%ebp)
  802b0a:	6a 13                	push   $0x13
  802b0c:	e8 b6 fc ff ff       	call   8027c7 <syscall>
  802b11:	83 c4 18             	add    $0x18,%esp
	return ;
  802b14:	90                   	nop
}
  802b15:	c9                   	leave  
  802b16:	c3                   	ret    

00802b17 <sys_rcr2>:
uint32 sys_rcr2()
{
  802b17:	55                   	push   %ebp
  802b18:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802b1a:	6a 00                	push   $0x0
  802b1c:	6a 00                	push   $0x0
  802b1e:	6a 00                	push   $0x0
  802b20:	6a 00                	push   $0x0
  802b22:	6a 00                	push   $0x0
  802b24:	6a 1e                	push   $0x1e
  802b26:	e8 9c fc ff ff       	call   8027c7 <syscall>
  802b2b:	83 c4 18             	add    $0x18,%esp
}
  802b2e:	c9                   	leave  
  802b2f:	c3                   	ret    

00802b30 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802b30:	55                   	push   %ebp
  802b31:	89 e5                	mov    %esp,%ebp
  802b33:	83 ec 04             	sub    $0x4,%esp
  802b36:	8b 45 08             	mov    0x8(%ebp),%eax
  802b39:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802b3c:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802b40:	6a 00                	push   $0x0
  802b42:	6a 00                	push   $0x0
  802b44:	6a 00                	push   $0x0
  802b46:	6a 00                	push   $0x0
  802b48:	50                   	push   %eax
  802b49:	6a 1f                	push   $0x1f
  802b4b:	e8 77 fc ff ff       	call   8027c7 <syscall>
  802b50:	83 c4 18             	add    $0x18,%esp
	return ;
  802b53:	90                   	nop
}
  802b54:	c9                   	leave  
  802b55:	c3                   	ret    

00802b56 <rsttst>:
void rsttst()
{
  802b56:	55                   	push   %ebp
  802b57:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802b59:	6a 00                	push   $0x0
  802b5b:	6a 00                	push   $0x0
  802b5d:	6a 00                	push   $0x0
  802b5f:	6a 00                	push   $0x0
  802b61:	6a 00                	push   $0x0
  802b63:	6a 21                	push   $0x21
  802b65:	e8 5d fc ff ff       	call   8027c7 <syscall>
  802b6a:	83 c4 18             	add    $0x18,%esp
	return ;
  802b6d:	90                   	nop
}
  802b6e:	c9                   	leave  
  802b6f:	c3                   	ret    

00802b70 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802b70:	55                   	push   %ebp
  802b71:	89 e5                	mov    %esp,%ebp
  802b73:	83 ec 04             	sub    $0x4,%esp
  802b76:	8b 45 14             	mov    0x14(%ebp),%eax
  802b79:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802b7c:	8b 55 18             	mov    0x18(%ebp),%edx
  802b7f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802b83:	52                   	push   %edx
  802b84:	50                   	push   %eax
  802b85:	ff 75 10             	pushl  0x10(%ebp)
  802b88:	ff 75 0c             	pushl  0xc(%ebp)
  802b8b:	ff 75 08             	pushl  0x8(%ebp)
  802b8e:	6a 20                	push   $0x20
  802b90:	e8 32 fc ff ff       	call   8027c7 <syscall>
  802b95:	83 c4 18             	add    $0x18,%esp
	return ;
  802b98:	90                   	nop
}
  802b99:	c9                   	leave  
  802b9a:	c3                   	ret    

00802b9b <chktst>:
void chktst(uint32 n)
{
  802b9b:	55                   	push   %ebp
  802b9c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802b9e:	6a 00                	push   $0x0
  802ba0:	6a 00                	push   $0x0
  802ba2:	6a 00                	push   $0x0
  802ba4:	6a 00                	push   $0x0
  802ba6:	ff 75 08             	pushl  0x8(%ebp)
  802ba9:	6a 22                	push   $0x22
  802bab:	e8 17 fc ff ff       	call   8027c7 <syscall>
  802bb0:	83 c4 18             	add    $0x18,%esp
	return ;
  802bb3:	90                   	nop
}
  802bb4:	c9                   	leave  
  802bb5:	c3                   	ret    

00802bb6 <inctst>:

void inctst()
{
  802bb6:	55                   	push   %ebp
  802bb7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802bb9:	6a 00                	push   $0x0
  802bbb:	6a 00                	push   $0x0
  802bbd:	6a 00                	push   $0x0
  802bbf:	6a 00                	push   $0x0
  802bc1:	6a 00                	push   $0x0
  802bc3:	6a 23                	push   $0x23
  802bc5:	e8 fd fb ff ff       	call   8027c7 <syscall>
  802bca:	83 c4 18             	add    $0x18,%esp
	return ;
  802bcd:	90                   	nop
}
  802bce:	c9                   	leave  
  802bcf:	c3                   	ret    

00802bd0 <gettst>:
uint32 gettst()
{
  802bd0:	55                   	push   %ebp
  802bd1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802bd3:	6a 00                	push   $0x0
  802bd5:	6a 00                	push   $0x0
  802bd7:	6a 00                	push   $0x0
  802bd9:	6a 00                	push   $0x0
  802bdb:	6a 00                	push   $0x0
  802bdd:	6a 24                	push   $0x24
  802bdf:	e8 e3 fb ff ff       	call   8027c7 <syscall>
  802be4:	83 c4 18             	add    $0x18,%esp
}
  802be7:	c9                   	leave  
  802be8:	c3                   	ret    

00802be9 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802be9:	55                   	push   %ebp
  802bea:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802bec:	6a 00                	push   $0x0
  802bee:	6a 00                	push   $0x0
  802bf0:	6a 00                	push   $0x0
  802bf2:	6a 00                	push   $0x0
  802bf4:	6a 00                	push   $0x0
  802bf6:	6a 25                	push   $0x25
  802bf8:	e8 ca fb ff ff       	call   8027c7 <syscall>
  802bfd:	83 c4 18             	add    $0x18,%esp
  802c00:	a3 48 50 90 00       	mov    %eax,0x905048
	return uheapPlaceStrategy ;
  802c05:	a1 48 50 90 00       	mov    0x905048,%eax
}
  802c0a:	c9                   	leave  
  802c0b:	c3                   	ret    

00802c0c <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802c0c:	55                   	push   %ebp
  802c0d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802c0f:	8b 45 08             	mov    0x8(%ebp),%eax
  802c12:	a3 48 50 90 00       	mov    %eax,0x905048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802c17:	6a 00                	push   $0x0
  802c19:	6a 00                	push   $0x0
  802c1b:	6a 00                	push   $0x0
  802c1d:	6a 00                	push   $0x0
  802c1f:	ff 75 08             	pushl  0x8(%ebp)
  802c22:	6a 26                	push   $0x26
  802c24:	e8 9e fb ff ff       	call   8027c7 <syscall>
  802c29:	83 c4 18             	add    $0x18,%esp
	return ;
  802c2c:	90                   	nop
}
  802c2d:	c9                   	leave  
  802c2e:	c3                   	ret    

00802c2f <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802c2f:	55                   	push   %ebp
  802c30:	89 e5                	mov    %esp,%ebp
  802c32:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802c33:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802c36:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802c39:	8b 55 0c             	mov    0xc(%ebp),%edx
  802c3c:	8b 45 08             	mov    0x8(%ebp),%eax
  802c3f:	6a 00                	push   $0x0
  802c41:	53                   	push   %ebx
  802c42:	51                   	push   %ecx
  802c43:	52                   	push   %edx
  802c44:	50                   	push   %eax
  802c45:	6a 27                	push   $0x27
  802c47:	e8 7b fb ff ff       	call   8027c7 <syscall>
  802c4c:	83 c4 18             	add    $0x18,%esp
}
  802c4f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802c52:	c9                   	leave  
  802c53:	c3                   	ret    

00802c54 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802c54:	55                   	push   %ebp
  802c55:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802c57:	8b 55 0c             	mov    0xc(%ebp),%edx
  802c5a:	8b 45 08             	mov    0x8(%ebp),%eax
  802c5d:	6a 00                	push   $0x0
  802c5f:	6a 00                	push   $0x0
  802c61:	6a 00                	push   $0x0
  802c63:	52                   	push   %edx
  802c64:	50                   	push   %eax
  802c65:	6a 28                	push   $0x28
  802c67:	e8 5b fb ff ff       	call   8027c7 <syscall>
  802c6c:	83 c4 18             	add    $0x18,%esp
}
  802c6f:	c9                   	leave  
  802c70:	c3                   	ret    

00802c71 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802c71:	55                   	push   %ebp
  802c72:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802c74:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802c77:	8b 55 0c             	mov    0xc(%ebp),%edx
  802c7a:	8b 45 08             	mov    0x8(%ebp),%eax
  802c7d:	6a 00                	push   $0x0
  802c7f:	51                   	push   %ecx
  802c80:	ff 75 10             	pushl  0x10(%ebp)
  802c83:	52                   	push   %edx
  802c84:	50                   	push   %eax
  802c85:	6a 29                	push   $0x29
  802c87:	e8 3b fb ff ff       	call   8027c7 <syscall>
  802c8c:	83 c4 18             	add    $0x18,%esp
}
  802c8f:	c9                   	leave  
  802c90:	c3                   	ret    

00802c91 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802c91:	55                   	push   %ebp
  802c92:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802c94:	6a 00                	push   $0x0
  802c96:	6a 00                	push   $0x0
  802c98:	ff 75 10             	pushl  0x10(%ebp)
  802c9b:	ff 75 0c             	pushl  0xc(%ebp)
  802c9e:	ff 75 08             	pushl  0x8(%ebp)
  802ca1:	6a 12                	push   $0x12
  802ca3:	e8 1f fb ff ff       	call   8027c7 <syscall>
  802ca8:	83 c4 18             	add    $0x18,%esp
	return ;
  802cab:	90                   	nop
}
  802cac:	c9                   	leave  
  802cad:	c3                   	ret    

00802cae <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802cae:	55                   	push   %ebp
  802caf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802cb1:	8b 55 0c             	mov    0xc(%ebp),%edx
  802cb4:	8b 45 08             	mov    0x8(%ebp),%eax
  802cb7:	6a 00                	push   $0x0
  802cb9:	6a 00                	push   $0x0
  802cbb:	6a 00                	push   $0x0
  802cbd:	52                   	push   %edx
  802cbe:	50                   	push   %eax
  802cbf:	6a 2a                	push   $0x2a
  802cc1:	e8 01 fb ff ff       	call   8027c7 <syscall>
  802cc6:	83 c4 18             	add    $0x18,%esp
	return;
  802cc9:	90                   	nop
}
  802cca:	c9                   	leave  
  802ccb:	c3                   	ret    

00802ccc <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802ccc:	55                   	push   %ebp
  802ccd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802ccf:	6a 00                	push   $0x0
  802cd1:	6a 00                	push   $0x0
  802cd3:	6a 00                	push   $0x0
  802cd5:	6a 00                	push   $0x0
  802cd7:	6a 00                	push   $0x0
  802cd9:	6a 2b                	push   $0x2b
  802cdb:	e8 e7 fa ff ff       	call   8027c7 <syscall>
  802ce0:	83 c4 18             	add    $0x18,%esp
}
  802ce3:	c9                   	leave  
  802ce4:	c3                   	ret    

00802ce5 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802ce5:	55                   	push   %ebp
  802ce6:	89 e5                	mov    %esp,%ebp
  802ce8:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802ceb:	83 ec 04             	sub    $0x4,%esp
  802cee:	68 43 41 80 00       	push   $0x804143
  802cf3:	68 0a 01 00 00       	push   $0x10a
  802cf8:	68 53 41 80 00       	push   $0x804153
  802cfd:	e8 b5 dc ff ff       	call   8009b7 <_panic>

00802d02 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802d02:	55                   	push   %ebp
  802d03:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802d05:	6a 00                	push   $0x0
  802d07:	6a 00                	push   $0x0
  802d09:	6a 00                	push   $0x0
  802d0b:	ff 75 0c             	pushl  0xc(%ebp)
  802d0e:	ff 75 08             	pushl  0x8(%ebp)
  802d11:	6a 33                	push   $0x33
  802d13:	e8 af fa ff ff       	call   8027c7 <syscall>
  802d18:	83 c4 18             	add    $0x18,%esp
	return;
  802d1b:	90                   	nop
}
  802d1c:	c9                   	leave  
  802d1d:	c3                   	ret    

00802d1e <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802d1e:	55                   	push   %ebp
  802d1f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802d21:	6a 00                	push   $0x0
  802d23:	6a 00                	push   $0x0
  802d25:	6a 00                	push   $0x0
  802d27:	ff 75 0c             	pushl  0xc(%ebp)
  802d2a:	ff 75 08             	pushl  0x8(%ebp)
  802d2d:	6a 34                	push   $0x34
  802d2f:	e8 93 fa ff ff       	call   8027c7 <syscall>
  802d34:	83 c4 18             	add    $0x18,%esp
	return ;
  802d37:	90                   	nop
}
  802d38:	c9                   	leave  
  802d39:	c3                   	ret    

00802d3a <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802d3a:	55                   	push   %ebp
  802d3b:	89 e5                	mov    %esp,%ebp
  802d3d:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802d40:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802d47:	eb 36                	jmp    802d7f <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802d49:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d4c:	c1 e0 04             	shl    $0x4,%eax
  802d4f:	05 60 50 90 00       	add    $0x905060,%eax
  802d54:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802d5a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d5d:	c1 e0 04             	shl    $0x4,%eax
  802d60:	05 64 50 90 00       	add    $0x905064,%eax
  802d65:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802d6b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d6e:	c1 e0 04             	shl    $0x4,%eax
  802d71:	05 6c 50 90 00       	add    $0x90506c,%eax
  802d76:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802d7c:	ff 45 fc             	incl   -0x4(%ebp)
  802d7f:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802d83:	7e c4                	jle    802d49 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802d85:	90                   	nop
  802d86:	c9                   	leave  
  802d87:	c3                   	ret    

00802d88 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802d88:	55                   	push   %ebp
  802d89:	89 e5                	mov    %esp,%ebp
  802d8b:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802d8e:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802d95:	eb 24                	jmp    802dbb <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802d97:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d9a:	c1 e0 04             	shl    $0x4,%eax
  802d9d:	05 6c 50 90 00       	add    $0x90506c,%eax
  802da2:	8b 00                	mov    (%eax),%eax
  802da4:	83 ec 04             	sub    $0x4,%esp
  802da7:	50                   	push   %eax
  802da8:	ff 75 f4             	pushl  -0xc(%ebp)
  802dab:	68 64 41 80 00       	push   $0x804164
  802db0:	e8 d0 de ff ff       	call   800c85 <cprintf>
  802db5:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802db8:	ff 45 f4             	incl   -0xc(%ebp)
  802dbb:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802dbf:	7e d6                	jle    802d97 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802dc1:	90                   	nop
  802dc2:	c9                   	leave  
  802dc3:	c3                   	ret    

00802dc4 <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  802dc4:	55                   	push   %ebp
  802dc5:	89 e5                	mov    %esp,%ebp
  802dc7:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  802dca:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802dce:	75 07                	jne    802dd7 <get_block_size+0x13>
  802dd0:	b8 00 00 00 00       	mov    $0x0,%eax
  802dd5:	eb 1c                	jmp    802df3 <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802dd7:	8b 45 08             	mov    0x8(%ebp),%eax
  802dda:	83 e8 0a             	sub    $0xa,%eax
  802ddd:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  802de0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802de3:	8a 00                	mov    (%eax),%al
  802de5:	0f b6 c0             	movzbl %al,%eax
  802de8:	ba 01 00 00 00       	mov    $0x1,%edx
  802ded:	88 c1                	mov    %al,%cl
  802def:	d3 e2                	shl    %cl,%edx
  802df1:	89 d0                	mov    %edx,%eax
}
  802df3:	c9                   	leave  
  802df4:	c3                   	ret    

00802df5 <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  802df5:	55                   	push   %ebp
  802df6:	89 e5                	mov    %esp,%ebp
  802df8:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  802dfb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802dff:	74 09                	je     802e0a <alloc_block+0x15>
  802e01:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  802e08:	76 0a                	jbe    802e14 <alloc_block+0x1f>
  802e0a:	b8 00 00 00 00       	mov    $0x0,%eax
  802e0f:	e9 45 03 00 00       	jmp    803159 <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  802e14:	8b 45 08             	mov    0x8(%ebp),%eax
  802e17:	83 c0 0a             	add    $0xa,%eax
  802e1a:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802e1d:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  802e21:	eb 1b                	jmp    802e3e <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802e23:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802e27:	ba 01 00 00 00       	mov    $0x1,%edx
  802e2c:	88 c1                	mov    %al,%cl
  802e2e:	d3 e2                	shl    %cl,%edx
  802e30:	89 d0                	mov    %edx,%eax
  802e32:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802e35:	73 0f                	jae    802e46 <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802e37:	8a 45 f7             	mov    -0x9(%ebp),%al
  802e3a:	40                   	inc    %eax
  802e3b:	88 45 f7             	mov    %al,-0x9(%ebp)
  802e3e:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802e42:	76 df                	jbe    802e23 <alloc_block+0x2e>
  802e44:	eb 01                	jmp    802e47 <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802e46:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  802e47:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802e4b:	76 0a                	jbe    802e57 <alloc_block+0x62>
  802e4d:	b8 00 00 00 00       	mov    $0x0,%eax
  802e52:	e9 02 03 00 00       	jmp    803159 <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802e57:	8a 45 f7             	mov    -0x9(%ebp),%al
  802e5a:	88 45 f6             	mov    %al,-0xa(%ebp)
  802e5d:	eb 19                	jmp    802e78 <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802e5f:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802e63:	c1 e0 04             	shl    $0x4,%eax
  802e66:	05 60 50 90 00       	add    $0x905060,%eax
  802e6b:	8b 00                	mov    (%eax),%eax
  802e6d:	85 c0                	test   %eax,%eax
  802e6f:	75 0f                	jne    802e80 <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802e71:	8a 45 f6             	mov    -0xa(%ebp),%al
  802e74:	40                   	inc    %eax
  802e75:	88 45 f6             	mov    %al,-0xa(%ebp)
  802e78:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802e7c:	76 e1                	jbe    802e5f <alloc_block+0x6a>
  802e7e:	eb 01                	jmp    802e81 <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802e80:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  802e81:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802e85:	0f 86 0b 01 00 00    	jbe    802f96 <alloc_block+0x1a1>
		void *page =create_buddy_space();
  802e8b:	e8 19 ed ff ff       	call   801ba9 <create_buddy_space>
  802e90:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  802e93:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802e97:	75 0a                	jne    802ea3 <alloc_block+0xae>
  802e99:	b8 00 00 00 00       	mov    $0x0,%eax
  802e9e:	e9 b6 02 00 00       	jmp    803159 <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  802ea3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ea6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  802ea9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802eac:	05 00 08 00 00       	add    $0x800,%eax
  802eb1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  802eb4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802eb7:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  802eba:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ebd:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  802ec1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ec4:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  802ec7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802eca:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  802ece:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802ed2:	75 14                	jne    802ee8 <alloc_block+0xf3>
  802ed4:	83 ec 04             	sub    $0x4,%esp
  802ed7:	68 74 41 80 00       	push   $0x804174
  802edc:	6a 55                	push   $0x55
  802ede:	68 97 41 80 00       	push   $0x804197
  802ee3:	e8 cf da ff ff       	call   8009b7 <_panic>
  802ee8:	8b 15 10 51 90 00    	mov    0x905110,%edx
  802eee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ef1:	89 50 02             	mov    %edx,0x2(%eax)
  802ef4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ef7:	8b 40 02             	mov    0x2(%eax),%eax
  802efa:	85 c0                	test   %eax,%eax
  802efc:	74 0d                	je     802f0b <alloc_block+0x116>
  802efe:	a1 10 51 90 00       	mov    0x905110,%eax
  802f03:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f06:	89 50 06             	mov    %edx,0x6(%eax)
  802f09:	eb 08                	jmp    802f13 <alloc_block+0x11e>
  802f0b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f0e:	a3 14 51 90 00       	mov    %eax,0x905114
  802f13:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f16:	a3 10 51 90 00       	mov    %eax,0x905110
  802f1b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f1e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f25:	a1 1c 51 90 00       	mov    0x90511c,%eax
  802f2a:	40                   	inc    %eax
  802f2b:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  802f30:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802f34:	75 14                	jne    802f4a <alloc_block+0x155>
  802f36:	83 ec 04             	sub    $0x4,%esp
  802f39:	68 74 41 80 00       	push   $0x804174
  802f3e:	6a 56                	push   $0x56
  802f40:	68 97 41 80 00       	push   $0x804197
  802f45:	e8 6d da ff ff       	call   8009b7 <_panic>
  802f4a:	8b 15 10 51 90 00    	mov    0x905110,%edx
  802f50:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f53:	89 50 02             	mov    %edx,0x2(%eax)
  802f56:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f59:	8b 40 02             	mov    0x2(%eax),%eax
  802f5c:	85 c0                	test   %eax,%eax
  802f5e:	74 0d                	je     802f6d <alloc_block+0x178>
  802f60:	a1 10 51 90 00       	mov    0x905110,%eax
  802f65:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802f68:	89 50 06             	mov    %edx,0x6(%eax)
  802f6b:	eb 08                	jmp    802f75 <alloc_block+0x180>
  802f6d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f70:	a3 14 51 90 00       	mov    %eax,0x905114
  802f75:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f78:	a3 10 51 90 00       	mov    %eax,0x905110
  802f7d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f80:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f87:	a1 1c 51 90 00       	mov    0x90511c,%eax
  802f8c:	40                   	inc    %eax
  802f8d:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  802f92:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  802f96:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802f9a:	c1 e0 04             	shl    $0x4,%eax
  802f9d:	05 60 50 90 00       	add    $0x905060,%eax
  802fa2:	8b 00                	mov    (%eax),%eax
  802fa4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  802fa7:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802fab:	75 14                	jne    802fc1 <alloc_block+0x1cc>
  802fad:	83 ec 04             	sub    $0x4,%esp
  802fb0:	68 af 41 80 00       	push   $0x8041af
  802fb5:	6a 5a                	push   $0x5a
  802fb7:	68 97 41 80 00       	push   $0x804197
  802fbc:	e8 f6 d9 ff ff       	call   8009b7 <_panic>
  802fc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fc4:	8b 40 02             	mov    0x2(%eax),%eax
  802fc7:	85 c0                	test   %eax,%eax
  802fc9:	74 11                	je     802fdc <alloc_block+0x1e7>
  802fcb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fce:	8b 40 02             	mov    0x2(%eax),%eax
  802fd1:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802fd4:	8b 52 06             	mov    0x6(%edx),%edx
  802fd7:	89 50 06             	mov    %edx,0x6(%eax)
  802fda:	eb 15                	jmp    802ff1 <alloc_block+0x1fc>
  802fdc:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802fe0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fe3:	8b 40 06             	mov    0x6(%eax),%eax
  802fe6:	c1 e2 04             	shl    $0x4,%edx
  802fe9:	81 c2 64 50 90 00    	add    $0x905064,%edx
  802fef:	89 02                	mov    %eax,(%edx)
  802ff1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ff4:	8b 40 06             	mov    0x6(%eax),%eax
  802ff7:	85 c0                	test   %eax,%eax
  802ff9:	74 11                	je     80300c <alloc_block+0x217>
  802ffb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ffe:	8b 40 06             	mov    0x6(%eax),%eax
  803001:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803004:	8b 52 02             	mov    0x2(%edx),%edx
  803007:	89 50 02             	mov    %edx,0x2(%eax)
  80300a:	eb 15                	jmp    803021 <alloc_block+0x22c>
  80300c:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  803010:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803013:	8b 40 02             	mov    0x2(%eax),%eax
  803016:	c1 e2 04             	shl    $0x4,%edx
  803019:	81 c2 60 50 90 00    	add    $0x905060,%edx
  80301f:	89 02                	mov    %eax,(%edx)
  803021:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803024:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80302b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80302e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803035:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803039:	89 c2                	mov    %eax,%edx
  80303b:	c1 e2 04             	shl    $0x4,%edx
  80303e:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803044:	8b 12                	mov    (%edx),%edx
  803046:	4a                   	dec    %edx
  803047:	c1 e0 04             	shl    $0x4,%eax
  80304a:	05 6c 50 90 00       	add    $0x90506c,%eax
  80304f:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  803051:	e9 e2 00 00 00       	jmp    803138 <alloc_block+0x343>
		foundLevel--;
  803056:	8a 45 f6             	mov    -0xa(%ebp),%al
  803059:	48                   	dec    %eax
  80305a:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  80305d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803060:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  803063:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803067:	ba 01 00 00 00       	mov    $0x1,%edx
  80306c:	88 c1                	mov    %al,%cl
  80306e:	d3 e2                	shl    %cl,%edx
  803070:	89 d0                	mov    %edx,%eax
  803072:	89 c2                	mov    %eax,%edx
  803074:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803077:	01 d0                	add    %edx,%eax
  803079:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  80307c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80307f:	8a 55 f6             	mov    -0xa(%ebp),%dl
  803082:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  803084:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803087:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  80308b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80308e:	8a 55 f6             	mov    -0xa(%ebp),%dl
  803091:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  803093:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803096:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  80309a:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80309e:	75 14                	jne    8030b4 <alloc_block+0x2bf>
  8030a0:	83 ec 04             	sub    $0x4,%esp
  8030a3:	68 74 41 80 00       	push   $0x804174
  8030a8:	6a 63                	push   $0x63
  8030aa:	68 97 41 80 00       	push   $0x804197
  8030af:	e8 03 d9 ff ff       	call   8009b7 <_panic>
  8030b4:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8030b8:	c1 e0 04             	shl    $0x4,%eax
  8030bb:	05 60 50 90 00       	add    $0x905060,%eax
  8030c0:	8b 10                	mov    (%eax),%edx
  8030c2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030c5:	89 50 02             	mov    %edx,0x2(%eax)
  8030c8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030cb:	8b 40 02             	mov    0x2(%eax),%eax
  8030ce:	85 c0                	test   %eax,%eax
  8030d0:	74 16                	je     8030e8 <alloc_block+0x2f3>
  8030d2:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8030d6:	c1 e0 04             	shl    $0x4,%eax
  8030d9:	05 60 50 90 00       	add    $0x905060,%eax
  8030de:	8b 00                	mov    (%eax),%eax
  8030e0:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8030e3:	89 50 06             	mov    %edx,0x6(%eax)
  8030e6:	eb 12                	jmp    8030fa <alloc_block+0x305>
  8030e8:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8030ec:	c1 e0 04             	shl    $0x4,%eax
  8030ef:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  8030f5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030f8:	89 02                	mov    %eax,(%edx)
  8030fa:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8030fe:	c1 e0 04             	shl    $0x4,%eax
  803101:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  803107:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80310a:	89 02                	mov    %eax,(%edx)
  80310c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80310f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803116:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80311a:	89 c2                	mov    %eax,%edx
  80311c:	c1 e2 04             	shl    $0x4,%edx
  80311f:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803125:	8b 12                	mov    (%edx),%edx
  803127:	42                   	inc    %edx
  803128:	c1 e0 04             	shl    $0x4,%eax
  80312b:	05 6c 50 90 00       	add    $0x90506c,%eax
  803130:	89 10                	mov    %edx,(%eax)
	    block =left;
  803132:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803135:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  803138:	8a 45 f6             	mov    -0xa(%ebp),%al
  80313b:	3a 45 f7             	cmp    -0x9(%ebp),%al
  80313e:	0f 87 12 ff ff ff    	ja     803056 <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  803144:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803147:	8a 55 f7             	mov    -0x9(%ebp),%dl
  80314a:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  80314c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80314f:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  803153:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803156:	83 c0 0a             	add    $0xa,%eax
}
  803159:	c9                   	leave  
  80315a:	c3                   	ret    

0080315b <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  80315b:	55                   	push   %ebp
  80315c:	89 e5                	mov    %esp,%ebp
  80315e:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  803161:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803165:	0f 84 3c 02 00 00    	je     8033a7 <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  80316b:	8b 45 08             	mov    0x8(%ebp),%eax
  80316e:	83 e8 0a             	sub    $0xa,%eax
  803171:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  803174:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803177:	8a 40 01             	mov    0x1(%eax),%al
  80317a:	3c 01                	cmp    $0x1,%al
  80317c:	0f 84 28 02 00 00    	je     8033aa <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  803182:	e9 5b 01 00 00       	jmp    8032e2 <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  803187:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80318a:	8a 00                	mov    (%eax),%al
  80318c:	0f b6 c0             	movzbl %al,%eax
  80318f:	ba 01 00 00 00       	mov    $0x1,%edx
  803194:	88 c1                	mov    %al,%cl
  803196:	d3 e2                	shl    %cl,%edx
  803198:	89 d0                	mov    %edx,%eax
  80319a:	89 c2                	mov    %eax,%edx
  80319c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80319f:	31 d0                	xor    %edx,%eax
  8031a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  8031a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031a7:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  8031aa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031ad:	8a 40 01             	mov    0x1(%eax),%al
  8031b0:	84 c0                	test   %al,%al
  8031b2:	0f 84 37 01 00 00    	je     8032ef <free_block+0x194>
  8031b8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031bb:	8a 10                	mov    (%eax),%dl
  8031bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031c0:	8a 00                	mov    (%eax),%al
  8031c2:	38 c2                	cmp    %al,%dl
  8031c4:	0f 85 25 01 00 00    	jne    8032ef <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  8031ca:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8031ce:	75 14                	jne    8031e4 <free_block+0x89>
  8031d0:	83 ec 04             	sub    $0x4,%esp
  8031d3:	68 af 41 80 00       	push   $0x8041af
  8031d8:	6a 7a                	push   $0x7a
  8031da:	68 97 41 80 00       	push   $0x804197
  8031df:	e8 d3 d7 ff ff       	call   8009b7 <_panic>
  8031e4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031e7:	8b 40 02             	mov    0x2(%eax),%eax
  8031ea:	85 c0                	test   %eax,%eax
  8031ec:	74 11                	je     8031ff <free_block+0xa4>
  8031ee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031f1:	8b 40 02             	mov    0x2(%eax),%eax
  8031f4:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8031f7:	8b 52 06             	mov    0x6(%edx),%edx
  8031fa:	89 50 06             	mov    %edx,0x6(%eax)
  8031fd:	eb 19                	jmp    803218 <free_block+0xbd>
  8031ff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803202:	8a 00                	mov    (%eax),%al
  803204:	0f b6 d0             	movzbl %al,%edx
  803207:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80320a:	8b 40 06             	mov    0x6(%eax),%eax
  80320d:	c1 e2 04             	shl    $0x4,%edx
  803210:	81 c2 64 50 90 00    	add    $0x905064,%edx
  803216:	89 02                	mov    %eax,(%edx)
  803218:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80321b:	8b 40 06             	mov    0x6(%eax),%eax
  80321e:	85 c0                	test   %eax,%eax
  803220:	74 11                	je     803233 <free_block+0xd8>
  803222:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803225:	8b 40 06             	mov    0x6(%eax),%eax
  803228:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80322b:	8b 52 02             	mov    0x2(%edx),%edx
  80322e:	89 50 02             	mov    %edx,0x2(%eax)
  803231:	eb 19                	jmp    80324c <free_block+0xf1>
  803233:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803236:	8a 00                	mov    (%eax),%al
  803238:	0f b6 d0             	movzbl %al,%edx
  80323b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80323e:	8b 40 02             	mov    0x2(%eax),%eax
  803241:	c1 e2 04             	shl    $0x4,%edx
  803244:	81 c2 60 50 90 00    	add    $0x905060,%edx
  80324a:	89 02                	mov    %eax,(%edx)
  80324c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80324f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803256:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803259:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803260:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803263:	8a 00                	mov    (%eax),%al
  803265:	0f b6 c0             	movzbl %al,%eax
  803268:	89 c2                	mov    %eax,%edx
  80326a:	c1 e2 04             	shl    $0x4,%edx
  80326d:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803273:	8b 12                	mov    (%edx),%edx
  803275:	4a                   	dec    %edx
  803276:	c1 e0 04             	shl    $0x4,%eax
  803279:	05 6c 50 90 00       	add    $0x90506c,%eax
  80327e:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  803280:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803283:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803286:	39 c2                	cmp    %eax,%edx
  803288:	73 15                	jae    80329f <free_block+0x144>
			block->level =0;
  80328a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80328d:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  803290:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803293:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  803297:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80329a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80329d:	eb 0d                	jmp    8032ac <free_block+0x151>
		} else {
			buddy->level =0;
  80329f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032a2:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  8032a5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032a8:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  8032ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032af:	8a 00                	mov    (%eax),%al
  8032b1:	3c 0b                	cmp    $0xb,%al
  8032b3:	75 20                	jne    8032d5 <free_block+0x17a>
			block->level =0;
  8032b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032b8:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  8032bb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032be:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  8032c2:	83 ec 0c             	sub    $0xc,%esp
  8032c5:	ff 75 f4             	pushl  -0xc(%ebp)
  8032c8:	e8 23 e9 ff ff       	call   801bf0 <delete_buddy_space>
  8032cd:	83 c4 10             	add    $0x10,%esp
			return;
  8032d0:	e9 d6 00 00 00       	jmp    8033ab <free_block+0x250>
		}
		block->level++;
  8032d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032d8:	8a 00                	mov    (%eax),%al
  8032da:	8d 50 01             	lea    0x1(%eax),%edx
  8032dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032e0:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  8032e2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032e5:	8a 00                	mov    (%eax),%al
  8032e7:	3c 0b                	cmp    $0xb,%al
  8032e9:	0f 86 98 fe ff ff    	jbe    803187 <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  8032ef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032f2:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  8032f6:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8032fa:	75 17                	jne    803313 <free_block+0x1b8>
  8032fc:	83 ec 04             	sub    $0x4,%esp
  8032ff:	68 d0 41 80 00       	push   $0x8041d0
  803304:	68 8c 00 00 00       	push   $0x8c
  803309:	68 97 41 80 00       	push   $0x804197
  80330e:	e8 a4 d6 ff ff       	call   8009b7 <_panic>
  803313:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803316:	8a 00                	mov    (%eax),%al
  803318:	0f b6 c0             	movzbl %al,%eax
  80331b:	c1 e0 04             	shl    $0x4,%eax
  80331e:	05 64 50 90 00       	add    $0x905064,%eax
  803323:	8b 10                	mov    (%eax),%edx
  803325:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803328:	89 50 06             	mov    %edx,0x6(%eax)
  80332b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80332e:	8b 40 06             	mov    0x6(%eax),%eax
  803331:	85 c0                	test   %eax,%eax
  803333:	74 1a                	je     80334f <free_block+0x1f4>
  803335:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803338:	8a 00                	mov    (%eax),%al
  80333a:	0f b6 c0             	movzbl %al,%eax
  80333d:	c1 e0 04             	shl    $0x4,%eax
  803340:	05 64 50 90 00       	add    $0x905064,%eax
  803345:	8b 00                	mov    (%eax),%eax
  803347:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80334a:	89 50 02             	mov    %edx,0x2(%eax)
  80334d:	eb 16                	jmp    803365 <free_block+0x20a>
  80334f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803352:	8a 00                	mov    (%eax),%al
  803354:	0f b6 c0             	movzbl %al,%eax
  803357:	c1 e0 04             	shl    $0x4,%eax
  80335a:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  803360:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803363:	89 02                	mov    %eax,(%edx)
  803365:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803368:	8a 00                	mov    (%eax),%al
  80336a:	0f b6 c0             	movzbl %al,%eax
  80336d:	c1 e0 04             	shl    $0x4,%eax
  803370:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  803376:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803379:	89 02                	mov    %eax,(%edx)
  80337b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80337e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803385:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803388:	8a 00                	mov    (%eax),%al
  80338a:	0f b6 c0             	movzbl %al,%eax
  80338d:	89 c2                	mov    %eax,%edx
  80338f:	c1 e2 04             	shl    $0x4,%edx
  803392:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803398:	8b 12                	mov    (%edx),%edx
  80339a:	42                   	inc    %edx
  80339b:	c1 e0 04             	shl    $0x4,%eax
  80339e:	05 6c 50 90 00       	add    $0x90506c,%eax
  8033a3:	89 10                	mov    %edx,(%eax)
  8033a5:	eb 04                	jmp    8033ab <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  8033a7:	90                   	nop
  8033a8:	eb 01                	jmp    8033ab <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  8033aa:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  8033ab:	c9                   	leave  
  8033ac:	c3                   	ret    

008033ad <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  8033ad:	55                   	push   %ebp
  8033ae:	89 e5                	mov    %esp,%ebp
  8033b0:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  8033b3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8033b7:	75 13                	jne    8033cc <realloc_block+0x1f>
  8033b9:	83 ec 0c             	sub    $0xc,%esp
  8033bc:	ff 75 0c             	pushl  0xc(%ebp)
  8033bf:	e8 31 fa ff ff       	call   802df5 <alloc_block>
  8033c4:	83 c4 10             	add    $0x10,%esp
  8033c7:	e9 cb 01 00 00       	jmp    803597 <realloc_block+0x1ea>
	if (newSize == 0) {
  8033cc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8033d0:	75 18                	jne    8033ea <realloc_block+0x3d>
		free_block(va);
  8033d2:	83 ec 0c             	sub    $0xc,%esp
  8033d5:	ff 75 08             	pushl  0x8(%ebp)
  8033d8:	e8 7e fd ff ff       	call   80315b <free_block>
  8033dd:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8033e0:	b8 00 00 00 00       	mov    $0x0,%eax
  8033e5:	e9 ad 01 00 00       	jmp    803597 <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  8033ea:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  8033f1:	76 0a                	jbe    8033fd <realloc_block+0x50>
  8033f3:	b8 00 00 00 00       	mov    $0x0,%eax
  8033f8:	e9 9a 01 00 00       	jmp    803597 <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  8033fd:	8b 45 08             	mov    0x8(%ebp),%eax
  803400:	83 e8 0a             	sub    $0xa,%eax
  803403:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  803406:	8b 45 0c             	mov    0xc(%ebp),%eax
  803409:	83 c0 0a             	add    $0xa,%eax
  80340c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  80340f:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  803413:	eb 07                	jmp    80341c <realloc_block+0x6f>
  803415:	8a 45 f7             	mov    -0x9(%ebp),%al
  803418:	40                   	inc    %eax
  803419:	88 45 f7             	mov    %al,-0x9(%ebp)
  80341c:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  803420:	ba 01 00 00 00       	mov    $0x1,%edx
  803425:	88 c1                	mov    %al,%cl
  803427:	d3 e2                	shl    %cl,%edx
  803429:	89 d0                	mov    %edx,%eax
  80342b:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80342e:	72 e5                	jb     803415 <realloc_block+0x68>
	if (newLevel <= block->level) {
  803430:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803433:	8a 00                	mov    (%eax),%al
  803435:	3a 45 f7             	cmp    -0x9(%ebp),%al
  803438:	0f 82 02 01 00 00    	jb     803540 <realloc_block+0x193>
		while (block->level > newLevel) {
  80343e:	e9 ea 00 00 00       	jmp    80352d <realloc_block+0x180>
			block->level--;
  803443:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803446:	8a 00                	mov    (%eax),%al
  803448:	8d 50 ff             	lea    -0x1(%eax),%edx
  80344b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80344e:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  803450:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803453:	8a 00                	mov    (%eax),%al
  803455:	0f b6 c0             	movzbl %al,%eax
  803458:	ba 01 00 00 00       	mov    $0x1,%edx
  80345d:	88 c1                	mov    %al,%cl
  80345f:	d3 e2                	shl    %cl,%edx
  803461:	89 d0                	mov    %edx,%eax
  803463:	89 c2                	mov    %eax,%edx
  803465:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803468:	01 d0                	add    %edx,%eax
  80346a:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  80346d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803470:	8a 10                	mov    (%eax),%dl
  803472:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803475:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  803477:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80347a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  80347e:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803482:	75 17                	jne    80349b <realloc_block+0xee>
  803484:	83 ec 04             	sub    $0x4,%esp
  803487:	68 74 41 80 00       	push   $0x804174
  80348c:	68 ab 00 00 00       	push   $0xab
  803491:	68 97 41 80 00       	push   $0x804197
  803496:	e8 1c d5 ff ff       	call   8009b7 <_panic>
  80349b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80349e:	8a 00                	mov    (%eax),%al
  8034a0:	0f b6 c0             	movzbl %al,%eax
  8034a3:	c1 e0 04             	shl    $0x4,%eax
  8034a6:	05 60 50 90 00       	add    $0x905060,%eax
  8034ab:	8b 10                	mov    (%eax),%edx
  8034ad:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034b0:	89 50 02             	mov    %edx,0x2(%eax)
  8034b3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034b6:	8b 40 02             	mov    0x2(%eax),%eax
  8034b9:	85 c0                	test   %eax,%eax
  8034bb:	74 1a                	je     8034d7 <realloc_block+0x12a>
  8034bd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034c0:	8a 00                	mov    (%eax),%al
  8034c2:	0f b6 c0             	movzbl %al,%eax
  8034c5:	c1 e0 04             	shl    $0x4,%eax
  8034c8:	05 60 50 90 00       	add    $0x905060,%eax
  8034cd:	8b 00                	mov    (%eax),%eax
  8034cf:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8034d2:	89 50 06             	mov    %edx,0x6(%eax)
  8034d5:	eb 16                	jmp    8034ed <realloc_block+0x140>
  8034d7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034da:	8a 00                	mov    (%eax),%al
  8034dc:	0f b6 c0             	movzbl %al,%eax
  8034df:	c1 e0 04             	shl    $0x4,%eax
  8034e2:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  8034e8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034eb:	89 02                	mov    %eax,(%edx)
  8034ed:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034f0:	8a 00                	mov    (%eax),%al
  8034f2:	0f b6 c0             	movzbl %al,%eax
  8034f5:	c1 e0 04             	shl    $0x4,%eax
  8034f8:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  8034fe:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803501:	89 02                	mov    %eax,(%edx)
  803503:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803506:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80350d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803510:	8a 00                	mov    (%eax),%al
  803512:	0f b6 c0             	movzbl %al,%eax
  803515:	89 c2                	mov    %eax,%edx
  803517:	c1 e2 04             	shl    $0x4,%edx
  80351a:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803520:	8b 12                	mov    (%edx),%edx
  803522:	42                   	inc    %edx
  803523:	c1 e0 04             	shl    $0x4,%eax
  803526:	05 6c 50 90 00       	add    $0x90506c,%eax
  80352b:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  80352d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803530:	8a 00                	mov    (%eax),%al
  803532:	3a 45 f7             	cmp    -0x9(%ebp),%al
  803535:	0f 87 08 ff ff ff    	ja     803443 <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  80353b:	8b 45 08             	mov    0x8(%ebp),%eax
  80353e:	eb 57                	jmp    803597 <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  803540:	83 ec 0c             	sub    $0xc,%esp
  803543:	ff 75 0c             	pushl  0xc(%ebp)
  803546:	e8 aa f8 ff ff       	call   802df5 <alloc_block>
  80354b:	83 c4 10             	add    $0x10,%esp
  80354e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  803551:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803555:	75 07                	jne    80355e <realloc_block+0x1b1>
  803557:	b8 00 00 00 00       	mov    $0x0,%eax
  80355c:	eb 39                	jmp    803597 <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  80355e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803561:	8a 00                	mov    (%eax),%al
  803563:	0f b6 c0             	movzbl %al,%eax
  803566:	ba 01 00 00 00       	mov    $0x1,%edx
  80356b:	88 c1                	mov    %al,%cl
  80356d:	d3 e2                	shl    %cl,%edx
  80356f:	89 d0                	mov    %edx,%eax
  803571:	83 e8 0a             	sub    $0xa,%eax
  803574:	83 ec 04             	sub    $0x4,%esp
  803577:	50                   	push   %eax
  803578:	ff 75 08             	pushl  0x8(%ebp)
  80357b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80357e:	e8 6c e0 ff ff       	call   8015ef <memcpy>
  803583:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  803586:	83 ec 0c             	sub    $0xc,%esp
  803589:	ff 75 08             	pushl  0x8(%ebp)
  80358c:	e8 ca fb ff ff       	call   80315b <free_block>
  803591:	83 c4 10             	add    $0x10,%esp
	return newVA;
  803594:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  803597:	c9                   	leave  
  803598:	c3                   	ret    
  803599:	66 90                	xchg   %ax,%ax
  80359b:	90                   	nop

0080359c <__udivdi3>:
  80359c:	55                   	push   %ebp
  80359d:	57                   	push   %edi
  80359e:	56                   	push   %esi
  80359f:	53                   	push   %ebx
  8035a0:	83 ec 1c             	sub    $0x1c,%esp
  8035a3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8035a7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8035ab:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8035af:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8035b3:	89 ca                	mov    %ecx,%edx
  8035b5:	89 f8                	mov    %edi,%eax
  8035b7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8035bb:	85 f6                	test   %esi,%esi
  8035bd:	75 2d                	jne    8035ec <__udivdi3+0x50>
  8035bf:	39 cf                	cmp    %ecx,%edi
  8035c1:	77 65                	ja     803628 <__udivdi3+0x8c>
  8035c3:	89 fd                	mov    %edi,%ebp
  8035c5:	85 ff                	test   %edi,%edi
  8035c7:	75 0b                	jne    8035d4 <__udivdi3+0x38>
  8035c9:	b8 01 00 00 00       	mov    $0x1,%eax
  8035ce:	31 d2                	xor    %edx,%edx
  8035d0:	f7 f7                	div    %edi
  8035d2:	89 c5                	mov    %eax,%ebp
  8035d4:	31 d2                	xor    %edx,%edx
  8035d6:	89 c8                	mov    %ecx,%eax
  8035d8:	f7 f5                	div    %ebp
  8035da:	89 c1                	mov    %eax,%ecx
  8035dc:	89 d8                	mov    %ebx,%eax
  8035de:	f7 f5                	div    %ebp
  8035e0:	89 cf                	mov    %ecx,%edi
  8035e2:	89 fa                	mov    %edi,%edx
  8035e4:	83 c4 1c             	add    $0x1c,%esp
  8035e7:	5b                   	pop    %ebx
  8035e8:	5e                   	pop    %esi
  8035e9:	5f                   	pop    %edi
  8035ea:	5d                   	pop    %ebp
  8035eb:	c3                   	ret    
  8035ec:	39 ce                	cmp    %ecx,%esi
  8035ee:	77 28                	ja     803618 <__udivdi3+0x7c>
  8035f0:	0f bd fe             	bsr    %esi,%edi
  8035f3:	83 f7 1f             	xor    $0x1f,%edi
  8035f6:	75 40                	jne    803638 <__udivdi3+0x9c>
  8035f8:	39 ce                	cmp    %ecx,%esi
  8035fa:	72 0a                	jb     803606 <__udivdi3+0x6a>
  8035fc:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803600:	0f 87 9e 00 00 00    	ja     8036a4 <__udivdi3+0x108>
  803606:	b8 01 00 00 00       	mov    $0x1,%eax
  80360b:	89 fa                	mov    %edi,%edx
  80360d:	83 c4 1c             	add    $0x1c,%esp
  803610:	5b                   	pop    %ebx
  803611:	5e                   	pop    %esi
  803612:	5f                   	pop    %edi
  803613:	5d                   	pop    %ebp
  803614:	c3                   	ret    
  803615:	8d 76 00             	lea    0x0(%esi),%esi
  803618:	31 ff                	xor    %edi,%edi
  80361a:	31 c0                	xor    %eax,%eax
  80361c:	89 fa                	mov    %edi,%edx
  80361e:	83 c4 1c             	add    $0x1c,%esp
  803621:	5b                   	pop    %ebx
  803622:	5e                   	pop    %esi
  803623:	5f                   	pop    %edi
  803624:	5d                   	pop    %ebp
  803625:	c3                   	ret    
  803626:	66 90                	xchg   %ax,%ax
  803628:	89 d8                	mov    %ebx,%eax
  80362a:	f7 f7                	div    %edi
  80362c:	31 ff                	xor    %edi,%edi
  80362e:	89 fa                	mov    %edi,%edx
  803630:	83 c4 1c             	add    $0x1c,%esp
  803633:	5b                   	pop    %ebx
  803634:	5e                   	pop    %esi
  803635:	5f                   	pop    %edi
  803636:	5d                   	pop    %ebp
  803637:	c3                   	ret    
  803638:	bd 20 00 00 00       	mov    $0x20,%ebp
  80363d:	89 eb                	mov    %ebp,%ebx
  80363f:	29 fb                	sub    %edi,%ebx
  803641:	89 f9                	mov    %edi,%ecx
  803643:	d3 e6                	shl    %cl,%esi
  803645:	89 c5                	mov    %eax,%ebp
  803647:	88 d9                	mov    %bl,%cl
  803649:	d3 ed                	shr    %cl,%ebp
  80364b:	89 e9                	mov    %ebp,%ecx
  80364d:	09 f1                	or     %esi,%ecx
  80364f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803653:	89 f9                	mov    %edi,%ecx
  803655:	d3 e0                	shl    %cl,%eax
  803657:	89 c5                	mov    %eax,%ebp
  803659:	89 d6                	mov    %edx,%esi
  80365b:	88 d9                	mov    %bl,%cl
  80365d:	d3 ee                	shr    %cl,%esi
  80365f:	89 f9                	mov    %edi,%ecx
  803661:	d3 e2                	shl    %cl,%edx
  803663:	8b 44 24 08          	mov    0x8(%esp),%eax
  803667:	88 d9                	mov    %bl,%cl
  803669:	d3 e8                	shr    %cl,%eax
  80366b:	09 c2                	or     %eax,%edx
  80366d:	89 d0                	mov    %edx,%eax
  80366f:	89 f2                	mov    %esi,%edx
  803671:	f7 74 24 0c          	divl   0xc(%esp)
  803675:	89 d6                	mov    %edx,%esi
  803677:	89 c3                	mov    %eax,%ebx
  803679:	f7 e5                	mul    %ebp
  80367b:	39 d6                	cmp    %edx,%esi
  80367d:	72 19                	jb     803698 <__udivdi3+0xfc>
  80367f:	74 0b                	je     80368c <__udivdi3+0xf0>
  803681:	89 d8                	mov    %ebx,%eax
  803683:	31 ff                	xor    %edi,%edi
  803685:	e9 58 ff ff ff       	jmp    8035e2 <__udivdi3+0x46>
  80368a:	66 90                	xchg   %ax,%ax
  80368c:	8b 54 24 08          	mov    0x8(%esp),%edx
  803690:	89 f9                	mov    %edi,%ecx
  803692:	d3 e2                	shl    %cl,%edx
  803694:	39 c2                	cmp    %eax,%edx
  803696:	73 e9                	jae    803681 <__udivdi3+0xe5>
  803698:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80369b:	31 ff                	xor    %edi,%edi
  80369d:	e9 40 ff ff ff       	jmp    8035e2 <__udivdi3+0x46>
  8036a2:	66 90                	xchg   %ax,%ax
  8036a4:	31 c0                	xor    %eax,%eax
  8036a6:	e9 37 ff ff ff       	jmp    8035e2 <__udivdi3+0x46>
  8036ab:	90                   	nop

008036ac <__umoddi3>:
  8036ac:	55                   	push   %ebp
  8036ad:	57                   	push   %edi
  8036ae:	56                   	push   %esi
  8036af:	53                   	push   %ebx
  8036b0:	83 ec 1c             	sub    $0x1c,%esp
  8036b3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8036b7:	8b 74 24 34          	mov    0x34(%esp),%esi
  8036bb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8036bf:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8036c3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8036c7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8036cb:	89 f3                	mov    %esi,%ebx
  8036cd:	89 fa                	mov    %edi,%edx
  8036cf:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8036d3:	89 34 24             	mov    %esi,(%esp)
  8036d6:	85 c0                	test   %eax,%eax
  8036d8:	75 1a                	jne    8036f4 <__umoddi3+0x48>
  8036da:	39 f7                	cmp    %esi,%edi
  8036dc:	0f 86 a2 00 00 00    	jbe    803784 <__umoddi3+0xd8>
  8036e2:	89 c8                	mov    %ecx,%eax
  8036e4:	89 f2                	mov    %esi,%edx
  8036e6:	f7 f7                	div    %edi
  8036e8:	89 d0                	mov    %edx,%eax
  8036ea:	31 d2                	xor    %edx,%edx
  8036ec:	83 c4 1c             	add    $0x1c,%esp
  8036ef:	5b                   	pop    %ebx
  8036f0:	5e                   	pop    %esi
  8036f1:	5f                   	pop    %edi
  8036f2:	5d                   	pop    %ebp
  8036f3:	c3                   	ret    
  8036f4:	39 f0                	cmp    %esi,%eax
  8036f6:	0f 87 ac 00 00 00    	ja     8037a8 <__umoddi3+0xfc>
  8036fc:	0f bd e8             	bsr    %eax,%ebp
  8036ff:	83 f5 1f             	xor    $0x1f,%ebp
  803702:	0f 84 ac 00 00 00    	je     8037b4 <__umoddi3+0x108>
  803708:	bf 20 00 00 00       	mov    $0x20,%edi
  80370d:	29 ef                	sub    %ebp,%edi
  80370f:	89 fe                	mov    %edi,%esi
  803711:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803715:	89 e9                	mov    %ebp,%ecx
  803717:	d3 e0                	shl    %cl,%eax
  803719:	89 d7                	mov    %edx,%edi
  80371b:	89 f1                	mov    %esi,%ecx
  80371d:	d3 ef                	shr    %cl,%edi
  80371f:	09 c7                	or     %eax,%edi
  803721:	89 e9                	mov    %ebp,%ecx
  803723:	d3 e2                	shl    %cl,%edx
  803725:	89 14 24             	mov    %edx,(%esp)
  803728:	89 d8                	mov    %ebx,%eax
  80372a:	d3 e0                	shl    %cl,%eax
  80372c:	89 c2                	mov    %eax,%edx
  80372e:	8b 44 24 08          	mov    0x8(%esp),%eax
  803732:	d3 e0                	shl    %cl,%eax
  803734:	89 44 24 04          	mov    %eax,0x4(%esp)
  803738:	8b 44 24 08          	mov    0x8(%esp),%eax
  80373c:	89 f1                	mov    %esi,%ecx
  80373e:	d3 e8                	shr    %cl,%eax
  803740:	09 d0                	or     %edx,%eax
  803742:	d3 eb                	shr    %cl,%ebx
  803744:	89 da                	mov    %ebx,%edx
  803746:	f7 f7                	div    %edi
  803748:	89 d3                	mov    %edx,%ebx
  80374a:	f7 24 24             	mull   (%esp)
  80374d:	89 c6                	mov    %eax,%esi
  80374f:	89 d1                	mov    %edx,%ecx
  803751:	39 d3                	cmp    %edx,%ebx
  803753:	0f 82 87 00 00 00    	jb     8037e0 <__umoddi3+0x134>
  803759:	0f 84 91 00 00 00    	je     8037f0 <__umoddi3+0x144>
  80375f:	8b 54 24 04          	mov    0x4(%esp),%edx
  803763:	29 f2                	sub    %esi,%edx
  803765:	19 cb                	sbb    %ecx,%ebx
  803767:	89 d8                	mov    %ebx,%eax
  803769:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  80376d:	d3 e0                	shl    %cl,%eax
  80376f:	89 e9                	mov    %ebp,%ecx
  803771:	d3 ea                	shr    %cl,%edx
  803773:	09 d0                	or     %edx,%eax
  803775:	89 e9                	mov    %ebp,%ecx
  803777:	d3 eb                	shr    %cl,%ebx
  803779:	89 da                	mov    %ebx,%edx
  80377b:	83 c4 1c             	add    $0x1c,%esp
  80377e:	5b                   	pop    %ebx
  80377f:	5e                   	pop    %esi
  803780:	5f                   	pop    %edi
  803781:	5d                   	pop    %ebp
  803782:	c3                   	ret    
  803783:	90                   	nop
  803784:	89 fd                	mov    %edi,%ebp
  803786:	85 ff                	test   %edi,%edi
  803788:	75 0b                	jne    803795 <__umoddi3+0xe9>
  80378a:	b8 01 00 00 00       	mov    $0x1,%eax
  80378f:	31 d2                	xor    %edx,%edx
  803791:	f7 f7                	div    %edi
  803793:	89 c5                	mov    %eax,%ebp
  803795:	89 f0                	mov    %esi,%eax
  803797:	31 d2                	xor    %edx,%edx
  803799:	f7 f5                	div    %ebp
  80379b:	89 c8                	mov    %ecx,%eax
  80379d:	f7 f5                	div    %ebp
  80379f:	89 d0                	mov    %edx,%eax
  8037a1:	e9 44 ff ff ff       	jmp    8036ea <__umoddi3+0x3e>
  8037a6:	66 90                	xchg   %ax,%ax
  8037a8:	89 c8                	mov    %ecx,%eax
  8037aa:	89 f2                	mov    %esi,%edx
  8037ac:	83 c4 1c             	add    $0x1c,%esp
  8037af:	5b                   	pop    %ebx
  8037b0:	5e                   	pop    %esi
  8037b1:	5f                   	pop    %edi
  8037b2:	5d                   	pop    %ebp
  8037b3:	c3                   	ret    
  8037b4:	3b 04 24             	cmp    (%esp),%eax
  8037b7:	72 06                	jb     8037bf <__umoddi3+0x113>
  8037b9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8037bd:	77 0f                	ja     8037ce <__umoddi3+0x122>
  8037bf:	89 f2                	mov    %esi,%edx
  8037c1:	29 f9                	sub    %edi,%ecx
  8037c3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8037c7:	89 14 24             	mov    %edx,(%esp)
  8037ca:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8037ce:	8b 44 24 04          	mov    0x4(%esp),%eax
  8037d2:	8b 14 24             	mov    (%esp),%edx
  8037d5:	83 c4 1c             	add    $0x1c,%esp
  8037d8:	5b                   	pop    %ebx
  8037d9:	5e                   	pop    %esi
  8037da:	5f                   	pop    %edi
  8037db:	5d                   	pop    %ebp
  8037dc:	c3                   	ret    
  8037dd:	8d 76 00             	lea    0x0(%esi),%esi
  8037e0:	2b 04 24             	sub    (%esp),%eax
  8037e3:	19 fa                	sbb    %edi,%edx
  8037e5:	89 d1                	mov    %edx,%ecx
  8037e7:	89 c6                	mov    %eax,%esi
  8037e9:	e9 71 ff ff ff       	jmp    80375f <__umoddi3+0xb3>
  8037ee:	66 90                	xchg   %ax,%ax
  8037f0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8037f4:	72 ea                	jb     8037e0 <__umoddi3+0x134>
  8037f6:	89 d9                	mov    %ebx,%ecx
  8037f8:	e9 62 ff ff ff       	jmp    80375f <__umoddi3+0xb3>
