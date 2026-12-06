
obj/user/ef_mergesort_leakage:     file format elf32-i386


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
  800031:	e8 4e 07 00 00       	call   800784 <libmain>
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
  80004b:	e8 2f 28 00 00       	call   80287f <sys_lock_cons>

		cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 60 38 80 00       	push   $0x803860
  800058:	e8 71 0c 00 00       	call   800cce <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 62 38 80 00       	push   $0x803862
  800068:	e8 61 0c 00 00       	call   800cce <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 78 38 80 00       	push   $0x803878
  800078:	e8 51 0c 00 00       	call   800cce <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 62 38 80 00       	push   $0x803862
  800088:	e8 41 0c 00 00       	call   800cce <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 60 38 80 00       	push   $0x803860
  800098:	e8 31 0c 00 00       	call   800cce <cprintf>
  80009d:	83 c4 10             	add    $0x10,%esp
		cprintf("Enter the number of elements: ");
  8000a0:	83 ec 0c             	sub    $0xc,%esp
  8000a3:	68 90 38 80 00       	push   $0x803890
  8000a8:	e8 21 0c 00 00       	call   800cce <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp

		int NumOfElements ;

		if (numOfRep == 1)
  8000b0:	83 7d f0 01          	cmpl   $0x1,-0x10(%ebp)
  8000b4:	75 09                	jne    8000bf <_main+0x87>
			NumOfElements = 32;
  8000b6:	c7 45 ec 20 00 00 00 	movl   $0x20,-0x14(%ebp)
  8000bd:	eb 0d                	jmp    8000cc <_main+0x94>
		else if (numOfRep == 2)
  8000bf:	83 7d f0 02          	cmpl   $0x2,-0x10(%ebp)
  8000c3:	75 07                	jne    8000cc <_main+0x94>
			NumOfElements = 32;
  8000c5:	c7 45 ec 20 00 00 00 	movl   $0x20,-0x14(%ebp)

		cprintf("%d\n", NumOfElements) ;
  8000cc:	83 ec 08             	sub    $0x8,%esp
  8000cf:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d2:	68 af 38 80 00       	push   $0x8038af
  8000d7:	e8 f2 0b 00 00       	call   800cce <cprintf>
  8000dc:	83 c4 10             	add    $0x10,%esp

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  8000df:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000e2:	c1 e0 02             	shl    $0x2,%eax
  8000e5:	83 ec 0c             	sub    $0xc,%esp
  8000e8:	50                   	push   %eax
  8000e9:	e8 7e 1b 00 00       	call   801c6c <malloc>
  8000ee:	83 c4 10             	add    $0x10,%esp
  8000f1:	89 45 e8             	mov    %eax,-0x18(%ebp)
		cprintf("Chose the initialization method:\n") ;
  8000f4:	83 ec 0c             	sub    $0xc,%esp
  8000f7:	68 b4 38 80 00       	push   $0x8038b4
  8000fc:	e8 cd 0b 00 00       	call   800cce <cprintf>
  800101:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  800104:	83 ec 0c             	sub    $0xc,%esp
  800107:	68 d6 38 80 00       	push   $0x8038d6
  80010c:	e8 bd 0b 00 00       	call   800cce <cprintf>
  800111:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  800114:	83 ec 0c             	sub    $0xc,%esp
  800117:	68 e4 38 80 00       	push   $0x8038e4
  80011c:	e8 ad 0b 00 00       	call   800cce <cprintf>
  800121:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  800124:	83 ec 0c             	sub    $0xc,%esp
  800127:	68 f3 38 80 00       	push   $0x8038f3
  80012c:	e8 9d 0b 00 00       	call   800cce <cprintf>
  800131:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800134:	83 ec 0c             	sub    $0xc,%esp
  800137:	68 03 39 80 00       	push   $0x803903
  80013c:	e8 8d 0b 00 00       	call   800cce <cprintf>
  800141:	83 c4 10             	add    $0x10,%esp
			if (numOfRep == 1)
  800144:	83 7d f0 01          	cmpl   $0x1,-0x10(%ebp)
  800148:	75 06                	jne    800150 <_main+0x118>
				Chose = 'a' ;
  80014a:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
  80014e:	eb 0a                	jmp    80015a <_main+0x122>
			else if (numOfRep == 2)
  800150:	83 7d f0 02          	cmpl   $0x2,-0x10(%ebp)
  800154:	75 04                	jne    80015a <_main+0x122>
				Chose = 'c' ;
  800156:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
			cputchar(Chose);
  80015a:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80015e:	83 ec 0c             	sub    $0xc,%esp
  800161:	50                   	push   %eax
  800162:	e8 db 05 00 00       	call   800742 <cputchar>
  800167:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  80016a:	83 ec 0c             	sub    $0xc,%esp
  80016d:	6a 0a                	push   $0xa
  80016f:	e8 ce 05 00 00       	call   800742 <cputchar>
  800174:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800177:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  80017b:	74 0c                	je     800189 <_main+0x151>
  80017d:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800181:	74 06                	je     800189 <_main+0x151>
  800183:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  800187:	75 ab                	jne    800134 <_main+0xfc>

		//2012: lock the interrupt
		sys_unlock_cons();
  800189:	e8 0b 27 00 00       	call   802899 <sys_unlock_cons>

		int  i ;
		switch (Chose)
  80018e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800192:	83 f8 62             	cmp    $0x62,%eax
  800195:	74 1d                	je     8001b4 <_main+0x17c>
  800197:	83 f8 63             	cmp    $0x63,%eax
  80019a:	74 2b                	je     8001c7 <_main+0x18f>
  80019c:	83 f8 61             	cmp    $0x61,%eax
  80019f:	75 39                	jne    8001da <_main+0x1a2>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  8001a1:	83 ec 08             	sub    $0x8,%esp
  8001a4:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a7:	ff 75 e8             	pushl  -0x18(%ebp)
  8001aa:	e8 f9 01 00 00       	call   8003a8 <InitializeAscending>
  8001af:	83 c4 10             	add    $0x10,%esp
			break ;
  8001b2:	eb 37                	jmp    8001eb <_main+0x1b3>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  8001b4:	83 ec 08             	sub    $0x8,%esp
  8001b7:	ff 75 ec             	pushl  -0x14(%ebp)
  8001ba:	ff 75 e8             	pushl  -0x18(%ebp)
  8001bd:	e8 17 02 00 00       	call   8003d9 <InitializeIdentical>
  8001c2:	83 c4 10             	add    $0x10,%esp
			break ;
  8001c5:	eb 24                	jmp    8001eb <_main+0x1b3>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  8001c7:	83 ec 08             	sub    $0x8,%esp
  8001ca:	ff 75 ec             	pushl  -0x14(%ebp)
  8001cd:	ff 75 e8             	pushl  -0x18(%ebp)
  8001d0:	e8 39 02 00 00       	call   80040e <InitializeSemiRandom>
  8001d5:	83 c4 10             	add    $0x10,%esp
			break ;
  8001d8:	eb 11                	jmp    8001eb <_main+0x1b3>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  8001da:	83 ec 08             	sub    $0x8,%esp
  8001dd:	ff 75 ec             	pushl  -0x14(%ebp)
  8001e0:	ff 75 e8             	pushl  -0x18(%ebp)
  8001e3:	e8 26 02 00 00       	call   80040e <InitializeSemiRandom>
  8001e8:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  8001eb:	83 ec 04             	sub    $0x4,%esp
  8001ee:	ff 75 ec             	pushl  -0x14(%ebp)
  8001f1:	6a 01                	push   $0x1
  8001f3:	ff 75 e8             	pushl  -0x18(%ebp)
  8001f6:	e8 f2 02 00 00       	call   8004ed <MSort>
  8001fb:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001fe:	e8 7c 26 00 00       	call   80287f <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  800203:	83 ec 0c             	sub    $0xc,%esp
  800206:	68 0c 39 80 00       	push   $0x80390c
  80020b:	e8 be 0a 00 00       	call   800cce <cprintf>
  800210:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  800213:	e8 81 26 00 00       	call   802899 <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  800218:	83 ec 08             	sub    $0x8,%esp
  80021b:	ff 75 ec             	pushl  -0x14(%ebp)
  80021e:	ff 75 e8             	pushl  -0x18(%ebp)
  800221:	e8 d8 00 00 00       	call   8002fe <CheckSorted>
  800226:	83 c4 10             	add    $0x10,%esp
  800229:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  80022c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800230:	75 14                	jne    800246 <_main+0x20e>
  800232:	83 ec 04             	sub    $0x4,%esp
  800235:	68 40 39 80 00       	push   $0x803940
  80023a:	6a 58                	push   $0x58
  80023c:	68 62 39 80 00       	push   $0x803962
  800241:	e8 ba 07 00 00       	call   800a00 <_panic>
		else
		{
			sys_lock_cons();
  800246:	e8 34 26 00 00       	call   80287f <sys_lock_cons>
			cprintf("===============================================\n") ;
  80024b:	83 ec 0c             	sub    $0xc,%esp
  80024e:	68 80 39 80 00       	push   $0x803980
  800253:	e8 76 0a 00 00       	call   800cce <cprintf>
  800258:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  80025b:	83 ec 0c             	sub    $0xc,%esp
  80025e:	68 b4 39 80 00       	push   $0x8039b4
  800263:	e8 66 0a 00 00       	call   800cce <cprintf>
  800268:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  80026b:	83 ec 0c             	sub    $0xc,%esp
  80026e:	68 e8 39 80 00       	push   $0x8039e8
  800273:	e8 56 0a 00 00       	call   800cce <cprintf>
  800278:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  80027b:	e8 19 26 00 00       	call   802899 <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  800280:	e8 fa 25 00 00       	call   80287f <sys_lock_cons>
		Chose = 0 ;
  800285:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
		while (Chose != 'y' && Chose != 'n')
  800289:	eb 50                	jmp    8002db <_main+0x2a3>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  80028b:	83 ec 0c             	sub    $0xc,%esp
  80028e:	68 1a 3a 80 00       	push   $0x803a1a
  800293:	e8 36 0a 00 00       	call   800cce <cprintf>
  800298:	83 c4 10             	add    $0x10,%esp
			if (numOfRep == 1)
  80029b:	83 7d f0 01          	cmpl   $0x1,-0x10(%ebp)
  80029f:	75 06                	jne    8002a7 <_main+0x26f>
				Chose = 'y' ;
  8002a1:	c6 45 f7 79          	movb   $0x79,-0x9(%ebp)
  8002a5:	eb 0a                	jmp    8002b1 <_main+0x279>
			else if (numOfRep == 2)
  8002a7:	83 7d f0 02          	cmpl   $0x2,-0x10(%ebp)
  8002ab:	75 04                	jne    8002b1 <_main+0x279>
				Chose = 'n' ;
  8002ad:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
			cputchar(Chose);
  8002b1:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8002b5:	83 ec 0c             	sub    $0xc,%esp
  8002b8:	50                   	push   %eax
  8002b9:	e8 84 04 00 00       	call   800742 <cputchar>
  8002be:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  8002c1:	83 ec 0c             	sub    $0xc,%esp
  8002c4:	6a 0a                	push   $0xa
  8002c6:	e8 77 04 00 00       	call   800742 <cputchar>
  8002cb:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  8002ce:	83 ec 0c             	sub    $0xc,%esp
  8002d1:	6a 0a                	push   $0xa
  8002d3:	e8 6a 04 00 00       	call   800742 <cputchar>
  8002d8:	83 c4 10             	add    $0x10,%esp

		//free(Elements) ;

		sys_lock_cons();
		Chose = 0 ;
		while (Chose != 'y' && Chose != 'n')
  8002db:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002df:	74 06                	je     8002e7 <_main+0x2af>
  8002e1:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  8002e5:	75 a4                	jne    80028b <_main+0x253>
				Chose = 'n' ;
			cputchar(Chose);
			cputchar('\n');
			cputchar('\n');
		}
		sys_unlock_cons();
  8002e7:	e8 ad 25 00 00       	call   802899 <sys_unlock_cons>

	} while (Chose == 'y');
  8002ec:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002f0:	0f 84 52 fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  8002f6:	e8 04 29 00 00       	call   802bff <inctst>

}
  8002fb:	90                   	nop
  8002fc:	c9                   	leave  
  8002fd:	c3                   	ret    

008002fe <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8002fe:	55                   	push   %ebp
  8002ff:	89 e5                	mov    %esp,%ebp
  800301:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  800304:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  80030b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  800312:	eb 33                	jmp    800347 <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  800314:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800317:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80031e:	8b 45 08             	mov    0x8(%ebp),%eax
  800321:	01 d0                	add    %edx,%eax
  800323:	8b 10                	mov    (%eax),%edx
  800325:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800328:	40                   	inc    %eax
  800329:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800330:	8b 45 08             	mov    0x8(%ebp),%eax
  800333:	01 c8                	add    %ecx,%eax
  800335:	8b 00                	mov    (%eax),%eax
  800337:	39 c2                	cmp    %eax,%edx
  800339:	7e 09                	jle    800344 <CheckSorted+0x46>
		{
			Sorted = 0 ;
  80033b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  800342:	eb 0c                	jmp    800350 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  800344:	ff 45 f8             	incl   -0x8(%ebp)
  800347:	8b 45 0c             	mov    0xc(%ebp),%eax
  80034a:	48                   	dec    %eax
  80034b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80034e:	7f c4                	jg     800314 <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  800350:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800353:	c9                   	leave  
  800354:	c3                   	ret    

00800355 <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  800355:	55                   	push   %ebp
  800356:	89 e5                	mov    %esp,%ebp
  800358:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  80035b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80035e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800365:	8b 45 08             	mov    0x8(%ebp),%eax
  800368:	01 d0                	add    %edx,%eax
  80036a:	8b 00                	mov    (%eax),%eax
  80036c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  80036f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800372:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800379:	8b 45 08             	mov    0x8(%ebp),%eax
  80037c:	01 c2                	add    %eax,%edx
  80037e:	8b 45 10             	mov    0x10(%ebp),%eax
  800381:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800388:	8b 45 08             	mov    0x8(%ebp),%eax
  80038b:	01 c8                	add    %ecx,%eax
  80038d:	8b 00                	mov    (%eax),%eax
  80038f:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  800391:	8b 45 10             	mov    0x10(%ebp),%eax
  800394:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80039b:	8b 45 08             	mov    0x8(%ebp),%eax
  80039e:	01 c2                	add    %eax,%edx
  8003a0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003a3:	89 02                	mov    %eax,(%edx)
}
  8003a5:	90                   	nop
  8003a6:	c9                   	leave  
  8003a7:	c3                   	ret    

008003a8 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  8003a8:	55                   	push   %ebp
  8003a9:	89 e5                	mov    %esp,%ebp
  8003ab:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003ae:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003b5:	eb 17                	jmp    8003ce <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  8003b7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003ba:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8003c4:	01 c2                	add    %eax,%edx
  8003c6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003c9:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003cb:	ff 45 fc             	incl   -0x4(%ebp)
  8003ce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003d1:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8003d4:	7c e1                	jl     8003b7 <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  8003d6:	90                   	nop
  8003d7:	c9                   	leave  
  8003d8:	c3                   	ret    

008003d9 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  8003d9:	55                   	push   %ebp
  8003da:	89 e5                	mov    %esp,%ebp
  8003dc:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003df:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003e6:	eb 1b                	jmp    800403 <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8003e8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003eb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8003f5:	01 c2                	add    %eax,%edx
  8003f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003fa:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8003fd:	48                   	dec    %eax
  8003fe:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800400:	ff 45 fc             	incl   -0x4(%ebp)
  800403:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800406:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800409:	7c dd                	jl     8003e8 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  80040b:	90                   	nop
  80040c:	c9                   	leave  
  80040d:	c3                   	ret    

0080040e <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  80040e:	55                   	push   %ebp
  80040f:	89 e5                	mov    %esp,%ebp
  800411:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  800414:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800417:	b8 56 55 55 55       	mov    $0x55555556,%eax
  80041c:	f7 e9                	imul   %ecx
  80041e:	c1 f9 1f             	sar    $0x1f,%ecx
  800421:	89 d0                	mov    %edx,%eax
  800423:	29 c8                	sub    %ecx,%eax
  800425:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  800428:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  80042c:	75 07                	jne    800435 <InitializeSemiRandom+0x27>
			Repetition = 3;
  80042e:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  800435:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80043c:	eb 1e                	jmp    80045c <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  80043e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800441:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800448:	8b 45 08             	mov    0x8(%ebp),%eax
  80044b:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80044e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800451:	99                   	cltd   
  800452:	f7 7d f8             	idivl  -0x8(%ebp)
  800455:	89 d0                	mov    %edx,%eax
  800457:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
			Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800459:	ff 45 fc             	incl   -0x4(%ebp)
  80045c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80045f:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800462:	7c da                	jl     80043e <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  800464:	90                   	nop
  800465:	c9                   	leave  
  800466:	c3                   	ret    

00800467 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800467:	55                   	push   %ebp
  800468:	89 e5                	mov    %esp,%ebp
  80046a:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  80046d:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800474:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80047b:	eb 42                	jmp    8004bf <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  80047d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800480:	99                   	cltd   
  800481:	f7 7d f0             	idivl  -0x10(%ebp)
  800484:	89 d0                	mov    %edx,%eax
  800486:	85 c0                	test   %eax,%eax
  800488:	75 10                	jne    80049a <PrintElements+0x33>
			cprintf("\n");
  80048a:	83 ec 0c             	sub    $0xc,%esp
  80048d:	68 60 38 80 00       	push   $0x803860
  800492:	e8 37 08 00 00       	call   800cce <cprintf>
  800497:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  80049a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80049d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a7:	01 d0                	add    %edx,%eax
  8004a9:	8b 00                	mov    (%eax),%eax
  8004ab:	83 ec 08             	sub    $0x8,%esp
  8004ae:	50                   	push   %eax
  8004af:	68 38 3a 80 00       	push   $0x803a38
  8004b4:	e8 15 08 00 00       	call   800cce <cprintf>
  8004b9:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  8004bc:	ff 45 f4             	incl   -0xc(%ebp)
  8004bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004c2:	48                   	dec    %eax
  8004c3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8004c6:	7f b5                	jg     80047d <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  8004c8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004cb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8004d5:	01 d0                	add    %edx,%eax
  8004d7:	8b 00                	mov    (%eax),%eax
  8004d9:	83 ec 08             	sub    $0x8,%esp
  8004dc:	50                   	push   %eax
  8004dd:	68 af 38 80 00       	push   $0x8038af
  8004e2:	e8 e7 07 00 00       	call   800cce <cprintf>
  8004e7:	83 c4 10             	add    $0x10,%esp

}
  8004ea:	90                   	nop
  8004eb:	c9                   	leave  
  8004ec:	c3                   	ret    

008004ed <MSort>:


void MSort(int* A, int p, int r)
{
  8004ed:	55                   	push   %ebp
  8004ee:	89 e5                	mov    %esp,%ebp
  8004f0:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  8004f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004f6:	3b 45 10             	cmp    0x10(%ebp),%eax
  8004f9:	7d 54                	jge    80054f <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  8004fb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004fe:	8b 45 10             	mov    0x10(%ebp),%eax
  800501:	01 d0                	add    %edx,%eax
  800503:	89 c2                	mov    %eax,%edx
  800505:	c1 ea 1f             	shr    $0x1f,%edx
  800508:	01 d0                	add    %edx,%eax
  80050a:	d1 f8                	sar    %eax
  80050c:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  80050f:	83 ec 04             	sub    $0x4,%esp
  800512:	ff 75 f4             	pushl  -0xc(%ebp)
  800515:	ff 75 0c             	pushl  0xc(%ebp)
  800518:	ff 75 08             	pushl  0x8(%ebp)
  80051b:	e8 cd ff ff ff       	call   8004ed <MSort>
  800520:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  800523:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800526:	40                   	inc    %eax
  800527:	83 ec 04             	sub    $0x4,%esp
  80052a:	ff 75 10             	pushl  0x10(%ebp)
  80052d:	50                   	push   %eax
  80052e:	ff 75 08             	pushl  0x8(%ebp)
  800531:	e8 b7 ff ff ff       	call   8004ed <MSort>
  800536:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  800539:	ff 75 10             	pushl  0x10(%ebp)
  80053c:	ff 75 f4             	pushl  -0xc(%ebp)
  80053f:	ff 75 0c             	pushl  0xc(%ebp)
  800542:	ff 75 08             	pushl  0x8(%ebp)
  800545:	e8 08 00 00 00       	call   800552 <Merge>
  80054a:	83 c4 10             	add    $0x10,%esp
  80054d:	eb 01                	jmp    800550 <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  80054f:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  800550:	c9                   	leave  
  800551:	c3                   	ret    

00800552 <Merge>:

void Merge(int* A, int p, int q, int r)
{
  800552:	55                   	push   %ebp
  800553:	89 e5                	mov    %esp,%ebp
  800555:	83 ec 38             	sub    $0x38,%esp
	int leftCapacity = q - p + 1;
  800558:	8b 45 10             	mov    0x10(%ebp),%eax
  80055b:	2b 45 0c             	sub    0xc(%ebp),%eax
  80055e:	40                   	inc    %eax
  80055f:	89 45 e0             	mov    %eax,-0x20(%ebp)

	int rightCapacity = r - q;
  800562:	8b 45 14             	mov    0x14(%ebp),%eax
  800565:	2b 45 10             	sub    0x10(%ebp),%eax
  800568:	89 45 dc             	mov    %eax,-0x24(%ebp)

	int leftIndex = 0;
  80056b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	int rightIndex = 0;
  800572:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	int* Left = malloc(sizeof(int) * leftCapacity);
  800579:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80057c:	c1 e0 02             	shl    $0x2,%eax
  80057f:	83 ec 0c             	sub    $0xc,%esp
  800582:	50                   	push   %eax
  800583:	e8 e4 16 00 00       	call   801c6c <malloc>
  800588:	83 c4 10             	add    $0x10,%esp
  80058b:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  80058e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800591:	c1 e0 02             	shl    $0x2,%eax
  800594:	83 ec 0c             	sub    $0xc,%esp
  800597:	50                   	push   %eax
  800598:	e8 cf 16 00 00       	call   801c6c <malloc>
  80059d:	83 c4 10             	add    $0x10,%esp
  8005a0:	89 45 d4             	mov    %eax,-0x2c(%ebp)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  8005a3:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  8005aa:	eb 2f                	jmp    8005db <Merge+0x89>
	{
		Left[i] = A[p + i - 1];
  8005ac:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8005af:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005b6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8005b9:	01 c2                	add    %eax,%edx
  8005bb:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005be:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8005c1:	01 c8                	add    %ecx,%eax
  8005c3:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8005c8:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d2:	01 c8                	add    %ecx,%eax
  8005d4:	8b 00                	mov    (%eax),%eax
  8005d6:	89 02                	mov    %eax,(%edx)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  8005d8:	ff 45 ec             	incl   -0x14(%ebp)
  8005db:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8005de:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8005e1:	7c c9                	jl     8005ac <Merge+0x5a>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005e3:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005ea:	eb 2a                	jmp    800616 <Merge+0xc4>
	{
		Right[j] = A[q + j];
  8005ec:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005ef:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005f6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005f9:	01 c2                	add    %eax,%edx
  8005fb:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8005fe:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800601:	01 c8                	add    %ecx,%eax
  800603:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80060a:	8b 45 08             	mov    0x8(%ebp),%eax
  80060d:	01 c8                	add    %ecx,%eax
  80060f:	8b 00                	mov    (%eax),%eax
  800611:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  800613:	ff 45 e8             	incl   -0x18(%ebp)
  800616:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800619:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80061c:	7c ce                	jl     8005ec <Merge+0x9a>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  80061e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800621:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800624:	e9 0a 01 00 00       	jmp    800733 <Merge+0x1e1>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  800629:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80062c:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80062f:	0f 8d 95 00 00 00    	jge    8006ca <Merge+0x178>
  800635:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800638:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80063b:	0f 8d 89 00 00 00    	jge    8006ca <Merge+0x178>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800641:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800644:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80064b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80064e:	01 d0                	add    %edx,%eax
  800650:	8b 10                	mov    (%eax),%edx
  800652:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800655:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80065c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80065f:	01 c8                	add    %ecx,%eax
  800661:	8b 00                	mov    (%eax),%eax
  800663:	39 c2                	cmp    %eax,%edx
  800665:	7d 33                	jge    80069a <Merge+0x148>
			{
				A[k - 1] = Left[leftIndex++];
  800667:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80066a:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80066f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800676:	8b 45 08             	mov    0x8(%ebp),%eax
  800679:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80067c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80067f:	8d 50 01             	lea    0x1(%eax),%edx
  800682:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800685:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80068c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80068f:	01 d0                	add    %edx,%eax
  800691:	8b 00                	mov    (%eax),%eax
  800693:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800695:	e9 96 00 00 00       	jmp    800730 <Merge+0x1de>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  80069a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80069d:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006a2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ac:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006b2:	8d 50 01             	lea    0x1(%eax),%edx
  8006b5:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8006b8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006bf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8006c2:	01 d0                	add    %edx,%eax
  8006c4:	8b 00                	mov    (%eax),%eax
  8006c6:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  8006c8:	eb 66                	jmp    800730 <Merge+0x1de>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  8006ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006cd:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8006d0:	7d 30                	jge    800702 <Merge+0x1b0>
		{
			A[k - 1] = Left[leftIndex++];
  8006d2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006d5:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006da:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e4:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006ea:	8d 50 01             	lea    0x1(%eax),%edx
  8006ed:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8006f0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006f7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006fa:	01 d0                	add    %edx,%eax
  8006fc:	8b 00                	mov    (%eax),%eax
  8006fe:	89 01                	mov    %eax,(%ecx)
  800700:	eb 2e                	jmp    800730 <Merge+0x1de>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  800702:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800705:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80070a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800711:	8b 45 08             	mov    0x8(%ebp),%eax
  800714:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800717:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80071a:	8d 50 01             	lea    0x1(%eax),%edx
  80071d:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800720:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800727:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80072a:	01 d0                	add    %edx,%eax
  80072c:	8b 00                	mov    (%eax),%eax
  80072e:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  800730:	ff 45 e4             	incl   -0x1c(%ebp)
  800733:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800736:	3b 45 14             	cmp    0x14(%ebp),%eax
  800739:	0f 8e ea fe ff ff    	jle    800629 <Merge+0xd7>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

}
  80073f:	90                   	nop
  800740:	c9                   	leave  
  800741:	c3                   	ret    

00800742 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  800742:	55                   	push   %ebp
  800743:	89 e5                	mov    %esp,%ebp
  800745:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  800748:	8b 45 08             	mov    0x8(%ebp),%eax
  80074b:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  80074e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800752:	83 ec 0c             	sub    $0xc,%esp
  800755:	50                   	push   %eax
  800756:	e8 6c 22 00 00       	call   8029c7 <sys_cputc>
  80075b:	83 c4 10             	add    $0x10,%esp
}
  80075e:	90                   	nop
  80075f:	c9                   	leave  
  800760:	c3                   	ret    

00800761 <getchar>:


int
getchar(void)
{
  800761:	55                   	push   %ebp
  800762:	89 e5                	mov    %esp,%ebp
  800764:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  800767:	e8 fa 20 00 00       	call   802866 <sys_cgetc>
  80076c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80076f:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800773:	74 f2                	je     800767 <getchar+0x6>
	return c;
  800775:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800778:	c9                   	leave  
  800779:	c3                   	ret    

0080077a <iscons>:

int iscons(int fdnum)
{
  80077a:	55                   	push   %ebp
  80077b:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  80077d:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800782:	5d                   	pop    %ebp
  800783:	c3                   	ret    

00800784 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800784:	55                   	push   %ebp
  800785:	89 e5                	mov    %esp,%ebp
  800787:	57                   	push   %edi
  800788:	56                   	push   %esi
  800789:	53                   	push   %ebx
  80078a:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800790:	e8 62 23 00 00       	call   802af7 <sys_getenvindex>
  800795:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800798:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80079b:	89 d0                	mov    %edx,%eax
  80079d:	c1 e0 03             	shl    $0x3,%eax
  8007a0:	01 d0                	add    %edx,%eax
  8007a2:	c1 e0 05             	shl    $0x5,%eax
  8007a5:	01 d0                	add    %edx,%eax
  8007a7:	c1 e0 04             	shl    $0x4,%eax
  8007aa:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8007af:	a3 24 50 80 00       	mov    %eax,0x805024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8007b4:	a1 24 50 80 00       	mov    0x805024,%eax
  8007b9:	8a 40 10             	mov    0x10(%eax),%al
  8007bc:	84 c0                	test   %al,%al
  8007be:	74 0d                	je     8007cd <libmain+0x49>
		binaryname = myEnv->prog_name;
  8007c0:	a1 24 50 80 00       	mov    0x805024,%eax
  8007c5:	83 c0 10             	add    $0x10,%eax
  8007c8:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8007cd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8007d1:	7e 0a                	jle    8007dd <libmain+0x59>
		binaryname = argv[0];
  8007d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007d6:	8b 00                	mov    (%eax),%eax
  8007d8:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  8007dd:	83 ec 08             	sub    $0x8,%esp
  8007e0:	ff 75 0c             	pushl  0xc(%ebp)
  8007e3:	ff 75 08             	pushl  0x8(%ebp)
  8007e6:	e8 4d f8 ff ff       	call   800038 <_main>
  8007eb:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8007ee:	a1 00 50 80 00       	mov    0x805000,%eax
  8007f3:	85 c0                	test   %eax,%eax
  8007f5:	0f 84 d3 01 00 00    	je     8009ce <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007fb:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800801:	bb bb 3b 80 00       	mov    $0x803bbb,%ebx
  800806:	ba 0e 00 00 00       	mov    $0xe,%edx
  80080b:	89 c7                	mov    %eax,%edi
  80080d:	89 de                	mov    %ebx,%esi
  80080f:	89 d1                	mov    %edx,%ecx
  800811:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800813:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800819:	b9 56 00 00 00       	mov    $0x56,%ecx
  80081e:	b0 00                	mov    $0x0,%al
  800820:	89 d7                	mov    %edx,%edi
  800822:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800824:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80082b:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80082e:	83 ec 08             	sub    $0x8,%esp
  800831:	50                   	push   %eax
  800832:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800838:	50                   	push   %eax
  800839:	e8 b9 24 00 00       	call   802cf7 <sys_utilities>
  80083e:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800841:	e8 39 20 00 00       	call   80287f <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800846:	83 ec 0c             	sub    $0xc,%esp
  800849:	68 58 3a 80 00       	push   $0x803a58
  80084e:	e8 7b 04 00 00       	call   800cce <cprintf>
  800853:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800856:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800859:	85 c0                	test   %eax,%eax
  80085b:	74 58                	je     8008b5 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80085d:	e8 b3 24 00 00       	call   802d15 <sys_get_optimal_num_faults>
  800862:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800865:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80086b:	bb 1f 3c 80 00       	mov    $0x803c1f,%ebx
  800870:	ba 11 00 00 00       	mov    $0x11,%edx
  800875:	89 c7                	mov    %eax,%edi
  800877:	89 de                	mov    %ebx,%esi
  800879:	89 d1                	mov    %edx,%ecx
  80087b:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80087d:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800880:	b9 53 00 00 00       	mov    $0x53,%ecx
  800885:	b0 00                	mov    $0x0,%al
  800887:	89 d7                	mov    %edx,%edi
  800889:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80088b:	83 ec 08             	sub    $0x8,%esp
  80088e:	ff 75 dc             	pushl  -0x24(%ebp)
  800891:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800897:	50                   	push   %eax
  800898:	e8 5a 24 00 00       	call   802cf7 <sys_utilities>
  80089d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8008a0:	83 ec 08             	sub    $0x8,%esp
  8008a3:	ff 75 dc             	pushl  -0x24(%ebp)
  8008a6:	68 80 3a 80 00       	push   $0x803a80
  8008ab:	e8 1e 04 00 00       	call   800cce <cprintf>
  8008b0:	83 c4 10             	add    $0x10,%esp
  8008b3:	eb 59                	jmp    80090e <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8008b5:	a1 24 50 80 00       	mov    0x805024,%eax
  8008ba:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8008c0:	a1 24 50 80 00       	mov    0x805024,%eax
  8008c5:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8008cb:	83 ec 04             	sub    $0x4,%esp
  8008ce:	52                   	push   %edx
  8008cf:	50                   	push   %eax
  8008d0:	68 a4 3a 80 00       	push   $0x803aa4
  8008d5:	e8 f4 03 00 00       	call   800cce <cprintf>
  8008da:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8008dd:	a1 24 50 80 00       	mov    0x805024,%eax
  8008e2:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8008e8:	a1 24 50 80 00       	mov    0x805024,%eax
  8008ed:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8008f3:	a1 24 50 80 00       	mov    0x805024,%eax
  8008f8:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8008fe:	51                   	push   %ecx
  8008ff:	52                   	push   %edx
  800900:	50                   	push   %eax
  800901:	68 d0 3a 80 00       	push   $0x803ad0
  800906:	e8 c3 03 00 00       	call   800cce <cprintf>
  80090b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80090e:	a1 24 50 80 00       	mov    0x805024,%eax
  800913:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800919:	83 ec 08             	sub    $0x8,%esp
  80091c:	50                   	push   %eax
  80091d:	68 2d 3b 80 00       	push   $0x803b2d
  800922:	e8 a7 03 00 00       	call   800cce <cprintf>
  800927:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80092a:	83 ec 0c             	sub    $0xc,%esp
  80092d:	68 46 3b 80 00       	push   $0x803b46
  800932:	e8 97 03 00 00       	call   800cce <cprintf>
  800937:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80093a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800941:	eb 28                	jmp    80096b <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800943:	a1 24 50 80 00       	mov    0x805024,%eax
  800948:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80094b:	81 c2 74 04 00 00    	add    $0x474,%edx
  800951:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800954:	83 ec 04             	sub    $0x4,%esp
  800957:	50                   	push   %eax
  800958:	ff 75 e4             	pushl  -0x1c(%ebp)
  80095b:	68 62 3b 80 00       	push   $0x803b62
  800960:	e8 69 03 00 00       	call   800cce <cprintf>
  800965:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800968:	ff 45 e4             	incl   -0x1c(%ebp)
  80096b:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80096f:	7e d2                	jle    800943 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800971:	83 ec 0c             	sub    $0xc,%esp
  800974:	68 71 3b 80 00       	push   $0x803b71
  800979:	e8 50 03 00 00       	call   800cce <cprintf>
  80097e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800981:	a1 24 50 80 00       	mov    0x805024,%eax
  800986:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80098c:	83 ec 08             	sub    $0x8,%esp
  80098f:	50                   	push   %eax
  800990:	68 78 3b 80 00       	push   $0x803b78
  800995:	e8 34 03 00 00       	call   800cce <cprintf>
  80099a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80099d:	a1 24 50 80 00       	mov    0x805024,%eax
  8009a2:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8009a8:	83 ec 08             	sub    $0x8,%esp
  8009ab:	50                   	push   %eax
  8009ac:	68 98 3b 80 00       	push   $0x803b98
  8009b1:	e8 18 03 00 00       	call   800cce <cprintf>
  8009b6:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8009b9:	83 ec 0c             	sub    $0xc,%esp
  8009bc:	68 58 3a 80 00       	push   $0x803a58
  8009c1:	e8 08 03 00 00       	call   800cce <cprintf>
  8009c6:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8009c9:	e8 cb 1e 00 00       	call   802899 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8009ce:	e8 1f 00 00 00       	call   8009f2 <exit>
}
  8009d3:	90                   	nop
  8009d4:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8009d7:	5b                   	pop    %ebx
  8009d8:	5e                   	pop    %esi
  8009d9:	5f                   	pop    %edi
  8009da:	5d                   	pop    %ebp
  8009db:	c3                   	ret    

008009dc <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8009dc:	55                   	push   %ebp
  8009dd:	89 e5                	mov    %esp,%ebp
  8009df:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8009e2:	83 ec 0c             	sub    $0xc,%esp
  8009e5:	6a 00                	push   $0x0
  8009e7:	e8 d7 20 00 00       	call   802ac3 <sys_destroy_env>
  8009ec:	83 c4 10             	add    $0x10,%esp
}
  8009ef:	90                   	nop
  8009f0:	c9                   	leave  
  8009f1:	c3                   	ret    

008009f2 <exit>:

void
exit(void)
{
  8009f2:	55                   	push   %ebp
  8009f3:	89 e5                	mov    %esp,%ebp
  8009f5:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009f8:	e8 2c 21 00 00       	call   802b29 <sys_exit_env>
}
  8009fd:	90                   	nop
  8009fe:	c9                   	leave  
  8009ff:	c3                   	ret    

00800a00 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800a00:	55                   	push   %ebp
  800a01:	89 e5                	mov    %esp,%ebp
  800a03:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800a06:	8d 45 10             	lea    0x10(%ebp),%eax
  800a09:	83 c0 04             	add    $0x4,%eax
  800a0c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800a0f:	a1 28 51 90 00       	mov    0x905128,%eax
  800a14:	85 c0                	test   %eax,%eax
  800a16:	74 16                	je     800a2e <_panic+0x2e>
		cprintf("%s: ", argv0);
  800a18:	a1 28 51 90 00       	mov    0x905128,%eax
  800a1d:	83 ec 08             	sub    $0x8,%esp
  800a20:	50                   	push   %eax
  800a21:	68 84 3c 80 00       	push   $0x803c84
  800a26:	e8 a3 02 00 00       	call   800cce <cprintf>
  800a2b:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800a2e:	a1 04 50 80 00       	mov    0x805004,%eax
  800a33:	83 ec 0c             	sub    $0xc,%esp
  800a36:	ff 75 0c             	pushl  0xc(%ebp)
  800a39:	ff 75 08             	pushl  0x8(%ebp)
  800a3c:	50                   	push   %eax
  800a3d:	68 8c 3c 80 00       	push   $0x803c8c
  800a42:	6a 74                	push   $0x74
  800a44:	e8 b2 02 00 00       	call   800cfb <cprintf_colored>
  800a49:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a4c:	8b 45 10             	mov    0x10(%ebp),%eax
  800a4f:	83 ec 08             	sub    $0x8,%esp
  800a52:	ff 75 f4             	pushl  -0xc(%ebp)
  800a55:	50                   	push   %eax
  800a56:	e8 04 02 00 00       	call   800c5f <vcprintf>
  800a5b:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a5e:	83 ec 08             	sub    $0x8,%esp
  800a61:	6a 00                	push   $0x0
  800a63:	68 b4 3c 80 00       	push   $0x803cb4
  800a68:	e8 f2 01 00 00       	call   800c5f <vcprintf>
  800a6d:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a70:	e8 7d ff ff ff       	call   8009f2 <exit>

	// should not return here
	while (1) ;
  800a75:	eb fe                	jmp    800a75 <_panic+0x75>

00800a77 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a77:	55                   	push   %ebp
  800a78:	89 e5                	mov    %esp,%ebp
  800a7a:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a7d:	a1 24 50 80 00       	mov    0x805024,%eax
  800a82:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a88:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a8b:	39 c2                	cmp    %eax,%edx
  800a8d:	74 14                	je     800aa3 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a8f:	83 ec 04             	sub    $0x4,%esp
  800a92:	68 b8 3c 80 00       	push   $0x803cb8
  800a97:	6a 26                	push   $0x26
  800a99:	68 04 3d 80 00       	push   $0x803d04
  800a9e:	e8 5d ff ff ff       	call   800a00 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800aa3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800aaa:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800ab1:	e9 c5 00 00 00       	jmp    800b7b <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800ab6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ab9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800ac0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac3:	01 d0                	add    %edx,%eax
  800ac5:	8b 00                	mov    (%eax),%eax
  800ac7:	85 c0                	test   %eax,%eax
  800ac9:	75 08                	jne    800ad3 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800acb:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800ace:	e9 a5 00 00 00       	jmp    800b78 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800ad3:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ada:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800ae1:	eb 69                	jmp    800b4c <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800ae3:	a1 24 50 80 00       	mov    0x805024,%eax
  800ae8:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800aee:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800af1:	89 d0                	mov    %edx,%eax
  800af3:	01 c0                	add    %eax,%eax
  800af5:	01 d0                	add    %edx,%eax
  800af7:	c1 e0 03             	shl    $0x3,%eax
  800afa:	01 c8                	add    %ecx,%eax
  800afc:	8a 40 04             	mov    0x4(%eax),%al
  800aff:	84 c0                	test   %al,%al
  800b01:	75 46                	jne    800b49 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b03:	a1 24 50 80 00       	mov    0x805024,%eax
  800b08:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800b0e:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800b11:	89 d0                	mov    %edx,%eax
  800b13:	01 c0                	add    %eax,%eax
  800b15:	01 d0                	add    %edx,%eax
  800b17:	c1 e0 03             	shl    $0x3,%eax
  800b1a:	01 c8                	add    %ecx,%eax
  800b1c:	8b 00                	mov    (%eax),%eax
  800b1e:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800b21:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800b24:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800b29:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800b2b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b2e:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800b35:	8b 45 08             	mov    0x8(%ebp),%eax
  800b38:	01 c8                	add    %ecx,%eax
  800b3a:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b3c:	39 c2                	cmp    %eax,%edx
  800b3e:	75 09                	jne    800b49 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800b40:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800b47:	eb 15                	jmp    800b5e <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b49:	ff 45 e8             	incl   -0x18(%ebp)
  800b4c:	a1 24 50 80 00       	mov    0x805024,%eax
  800b51:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b57:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b5a:	39 c2                	cmp    %eax,%edx
  800b5c:	77 85                	ja     800ae3 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b5e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b62:	75 14                	jne    800b78 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b64:	83 ec 04             	sub    $0x4,%esp
  800b67:	68 10 3d 80 00       	push   $0x803d10
  800b6c:	6a 3a                	push   $0x3a
  800b6e:	68 04 3d 80 00       	push   $0x803d04
  800b73:	e8 88 fe ff ff       	call   800a00 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b78:	ff 45 f0             	incl   -0x10(%ebp)
  800b7b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b7e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b81:	0f 8c 2f ff ff ff    	jl     800ab6 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b87:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b8e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b95:	eb 26                	jmp    800bbd <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b97:	a1 24 50 80 00       	mov    0x805024,%eax
  800b9c:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800ba2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800ba5:	89 d0                	mov    %edx,%eax
  800ba7:	01 c0                	add    %eax,%eax
  800ba9:	01 d0                	add    %edx,%eax
  800bab:	c1 e0 03             	shl    $0x3,%eax
  800bae:	01 c8                	add    %ecx,%eax
  800bb0:	8a 40 04             	mov    0x4(%eax),%al
  800bb3:	3c 01                	cmp    $0x1,%al
  800bb5:	75 03                	jne    800bba <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800bb7:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800bba:	ff 45 e0             	incl   -0x20(%ebp)
  800bbd:	a1 24 50 80 00       	mov    0x805024,%eax
  800bc2:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800bc8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bcb:	39 c2                	cmp    %eax,%edx
  800bcd:	77 c8                	ja     800b97 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800bcf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800bd2:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800bd5:	74 14                	je     800beb <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800bd7:	83 ec 04             	sub    $0x4,%esp
  800bda:	68 64 3d 80 00       	push   $0x803d64
  800bdf:	6a 44                	push   $0x44
  800be1:	68 04 3d 80 00       	push   $0x803d04
  800be6:	e8 15 fe ff ff       	call   800a00 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800beb:	90                   	nop
  800bec:	c9                   	leave  
  800bed:	c3                   	ret    

00800bee <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800bee:	55                   	push   %ebp
  800bef:	89 e5                	mov    %esp,%ebp
  800bf1:	53                   	push   %ebx
  800bf2:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800bf5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf8:	8b 00                	mov    (%eax),%eax
  800bfa:	8d 48 01             	lea    0x1(%eax),%ecx
  800bfd:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c00:	89 0a                	mov    %ecx,(%edx)
  800c02:	8b 55 08             	mov    0x8(%ebp),%edx
  800c05:	88 d1                	mov    %dl,%cl
  800c07:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c0a:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800c0e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c11:	8b 00                	mov    (%eax),%eax
  800c13:	3d ff 00 00 00       	cmp    $0xff,%eax
  800c18:	75 30                	jne    800c4a <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800c1a:	8b 15 2c 51 90 00    	mov    0x90512c,%edx
  800c20:	a0 40 50 90 00       	mov    0x905040,%al
  800c25:	0f b6 c0             	movzbl %al,%eax
  800c28:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c2b:	8b 09                	mov    (%ecx),%ecx
  800c2d:	89 cb                	mov    %ecx,%ebx
  800c2f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c32:	83 c1 08             	add    $0x8,%ecx
  800c35:	52                   	push   %edx
  800c36:	50                   	push   %eax
  800c37:	53                   	push   %ebx
  800c38:	51                   	push   %ecx
  800c39:	e8 fd 1b 00 00       	call   80283b <sys_cputs>
  800c3e:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800c41:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c44:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c4a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c4d:	8b 40 04             	mov    0x4(%eax),%eax
  800c50:	8d 50 01             	lea    0x1(%eax),%edx
  800c53:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c56:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c59:	90                   	nop
  800c5a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c5d:	c9                   	leave  
  800c5e:	c3                   	ret    

00800c5f <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c5f:	55                   	push   %ebp
  800c60:	89 e5                	mov    %esp,%ebp
  800c62:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c68:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c6f:	00 00 00 
	b.cnt = 0;
  800c72:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c79:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c7c:	ff 75 0c             	pushl  0xc(%ebp)
  800c7f:	ff 75 08             	pushl  0x8(%ebp)
  800c82:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c88:	50                   	push   %eax
  800c89:	68 ee 0b 80 00       	push   $0x800bee
  800c8e:	e8 5a 02 00 00       	call   800eed <vprintfmt>
  800c93:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c96:	8b 15 2c 51 90 00    	mov    0x90512c,%edx
  800c9c:	a0 40 50 90 00       	mov    0x905040,%al
  800ca1:	0f b6 c0             	movzbl %al,%eax
  800ca4:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800caa:	52                   	push   %edx
  800cab:	50                   	push   %eax
  800cac:	51                   	push   %ecx
  800cad:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800cb3:	83 c0 08             	add    $0x8,%eax
  800cb6:	50                   	push   %eax
  800cb7:	e8 7f 1b 00 00       	call   80283b <sys_cputs>
  800cbc:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800cbf:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
	return b.cnt;
  800cc6:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800ccc:	c9                   	leave  
  800ccd:	c3                   	ret    

00800cce <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800cce:	55                   	push   %ebp
  800ccf:	89 e5                	mov    %esp,%ebp
  800cd1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cd4:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	va_start(ap, fmt);
  800cdb:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cde:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800ce1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce4:	83 ec 08             	sub    $0x8,%esp
  800ce7:	ff 75 f4             	pushl  -0xc(%ebp)
  800cea:	50                   	push   %eax
  800ceb:	e8 6f ff ff ff       	call   800c5f <vcprintf>
  800cf0:	83 c4 10             	add    $0x10,%esp
  800cf3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800cf6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cf9:	c9                   	leave  
  800cfa:	c3                   	ret    

00800cfb <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800cfb:	55                   	push   %ebp
  800cfc:	89 e5                	mov    %esp,%ebp
  800cfe:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d01:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800d08:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0b:	c1 e0 08             	shl    $0x8,%eax
  800d0e:	a3 2c 51 90 00       	mov    %eax,0x90512c
	va_start(ap, fmt);
  800d13:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d16:	83 c0 04             	add    $0x4,%eax
  800d19:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d1c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d1f:	83 ec 08             	sub    $0x8,%esp
  800d22:	ff 75 f4             	pushl  -0xc(%ebp)
  800d25:	50                   	push   %eax
  800d26:	e8 34 ff ff ff       	call   800c5f <vcprintf>
  800d2b:	83 c4 10             	add    $0x10,%esp
  800d2e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800d31:	c7 05 2c 51 90 00 00 	movl   $0x700,0x90512c
  800d38:	07 00 00 

	return cnt;
  800d3b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d3e:	c9                   	leave  
  800d3f:	c3                   	ret    

00800d40 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800d40:	55                   	push   %ebp
  800d41:	89 e5                	mov    %esp,%ebp
  800d43:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800d46:	e8 34 1b 00 00       	call   80287f <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d4b:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d4e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d51:	8b 45 08             	mov    0x8(%ebp),%eax
  800d54:	83 ec 08             	sub    $0x8,%esp
  800d57:	ff 75 f4             	pushl  -0xc(%ebp)
  800d5a:	50                   	push   %eax
  800d5b:	e8 ff fe ff ff       	call   800c5f <vcprintf>
  800d60:	83 c4 10             	add    $0x10,%esp
  800d63:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d66:	e8 2e 1b 00 00       	call   802899 <sys_unlock_cons>
	return cnt;
  800d6b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d6e:	c9                   	leave  
  800d6f:	c3                   	ret    

00800d70 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d70:	55                   	push   %ebp
  800d71:	89 e5                	mov    %esp,%ebp
  800d73:	53                   	push   %ebx
  800d74:	83 ec 14             	sub    $0x14,%esp
  800d77:	8b 45 10             	mov    0x10(%ebp),%eax
  800d7a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d7d:	8b 45 14             	mov    0x14(%ebp),%eax
  800d80:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d83:	8b 45 18             	mov    0x18(%ebp),%eax
  800d86:	ba 00 00 00 00       	mov    $0x0,%edx
  800d8b:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d8e:	77 55                	ja     800de5 <printnum+0x75>
  800d90:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d93:	72 05                	jb     800d9a <printnum+0x2a>
  800d95:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d98:	77 4b                	ja     800de5 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d9a:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d9d:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800da0:	8b 45 18             	mov    0x18(%ebp),%eax
  800da3:	ba 00 00 00 00       	mov    $0x0,%edx
  800da8:	52                   	push   %edx
  800da9:	50                   	push   %eax
  800daa:	ff 75 f4             	pushl  -0xc(%ebp)
  800dad:	ff 75 f0             	pushl  -0x10(%ebp)
  800db0:	e8 2f 28 00 00       	call   8035e4 <__udivdi3>
  800db5:	83 c4 10             	add    $0x10,%esp
  800db8:	83 ec 04             	sub    $0x4,%esp
  800dbb:	ff 75 20             	pushl  0x20(%ebp)
  800dbe:	53                   	push   %ebx
  800dbf:	ff 75 18             	pushl  0x18(%ebp)
  800dc2:	52                   	push   %edx
  800dc3:	50                   	push   %eax
  800dc4:	ff 75 0c             	pushl  0xc(%ebp)
  800dc7:	ff 75 08             	pushl  0x8(%ebp)
  800dca:	e8 a1 ff ff ff       	call   800d70 <printnum>
  800dcf:	83 c4 20             	add    $0x20,%esp
  800dd2:	eb 1a                	jmp    800dee <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800dd4:	83 ec 08             	sub    $0x8,%esp
  800dd7:	ff 75 0c             	pushl  0xc(%ebp)
  800dda:	ff 75 20             	pushl  0x20(%ebp)
  800ddd:	8b 45 08             	mov    0x8(%ebp),%eax
  800de0:	ff d0                	call   *%eax
  800de2:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800de5:	ff 4d 1c             	decl   0x1c(%ebp)
  800de8:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800dec:	7f e6                	jg     800dd4 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800dee:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800df1:	bb 00 00 00 00       	mov    $0x0,%ebx
  800df6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800df9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dfc:	53                   	push   %ebx
  800dfd:	51                   	push   %ecx
  800dfe:	52                   	push   %edx
  800dff:	50                   	push   %eax
  800e00:	e8 ef 28 00 00       	call   8036f4 <__umoddi3>
  800e05:	83 c4 10             	add    $0x10,%esp
  800e08:	05 d4 3f 80 00       	add    $0x803fd4,%eax
  800e0d:	8a 00                	mov    (%eax),%al
  800e0f:	0f be c0             	movsbl %al,%eax
  800e12:	83 ec 08             	sub    $0x8,%esp
  800e15:	ff 75 0c             	pushl  0xc(%ebp)
  800e18:	50                   	push   %eax
  800e19:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1c:	ff d0                	call   *%eax
  800e1e:	83 c4 10             	add    $0x10,%esp
}
  800e21:	90                   	nop
  800e22:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800e25:	c9                   	leave  
  800e26:	c3                   	ret    

00800e27 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800e27:	55                   	push   %ebp
  800e28:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e2a:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e2e:	7e 1c                	jle    800e4c <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800e30:	8b 45 08             	mov    0x8(%ebp),%eax
  800e33:	8b 00                	mov    (%eax),%eax
  800e35:	8d 50 08             	lea    0x8(%eax),%edx
  800e38:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3b:	89 10                	mov    %edx,(%eax)
  800e3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e40:	8b 00                	mov    (%eax),%eax
  800e42:	83 e8 08             	sub    $0x8,%eax
  800e45:	8b 50 04             	mov    0x4(%eax),%edx
  800e48:	8b 00                	mov    (%eax),%eax
  800e4a:	eb 40                	jmp    800e8c <getuint+0x65>
	else if (lflag)
  800e4c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e50:	74 1e                	je     800e70 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e52:	8b 45 08             	mov    0x8(%ebp),%eax
  800e55:	8b 00                	mov    (%eax),%eax
  800e57:	8d 50 04             	lea    0x4(%eax),%edx
  800e5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5d:	89 10                	mov    %edx,(%eax)
  800e5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e62:	8b 00                	mov    (%eax),%eax
  800e64:	83 e8 04             	sub    $0x4,%eax
  800e67:	8b 00                	mov    (%eax),%eax
  800e69:	ba 00 00 00 00       	mov    $0x0,%edx
  800e6e:	eb 1c                	jmp    800e8c <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e70:	8b 45 08             	mov    0x8(%ebp),%eax
  800e73:	8b 00                	mov    (%eax),%eax
  800e75:	8d 50 04             	lea    0x4(%eax),%edx
  800e78:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7b:	89 10                	mov    %edx,(%eax)
  800e7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e80:	8b 00                	mov    (%eax),%eax
  800e82:	83 e8 04             	sub    $0x4,%eax
  800e85:	8b 00                	mov    (%eax),%eax
  800e87:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e8c:	5d                   	pop    %ebp
  800e8d:	c3                   	ret    

00800e8e <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e8e:	55                   	push   %ebp
  800e8f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e91:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e95:	7e 1c                	jle    800eb3 <getint+0x25>
		return va_arg(*ap, long long);
  800e97:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9a:	8b 00                	mov    (%eax),%eax
  800e9c:	8d 50 08             	lea    0x8(%eax),%edx
  800e9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea2:	89 10                	mov    %edx,(%eax)
  800ea4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea7:	8b 00                	mov    (%eax),%eax
  800ea9:	83 e8 08             	sub    $0x8,%eax
  800eac:	8b 50 04             	mov    0x4(%eax),%edx
  800eaf:	8b 00                	mov    (%eax),%eax
  800eb1:	eb 38                	jmp    800eeb <getint+0x5d>
	else if (lflag)
  800eb3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800eb7:	74 1a                	je     800ed3 <getint+0x45>
		return va_arg(*ap, long);
  800eb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebc:	8b 00                	mov    (%eax),%eax
  800ebe:	8d 50 04             	lea    0x4(%eax),%edx
  800ec1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec4:	89 10                	mov    %edx,(%eax)
  800ec6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec9:	8b 00                	mov    (%eax),%eax
  800ecb:	83 e8 04             	sub    $0x4,%eax
  800ece:	8b 00                	mov    (%eax),%eax
  800ed0:	99                   	cltd   
  800ed1:	eb 18                	jmp    800eeb <getint+0x5d>
	else
		return va_arg(*ap, int);
  800ed3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed6:	8b 00                	mov    (%eax),%eax
  800ed8:	8d 50 04             	lea    0x4(%eax),%edx
  800edb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ede:	89 10                	mov    %edx,(%eax)
  800ee0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee3:	8b 00                	mov    (%eax),%eax
  800ee5:	83 e8 04             	sub    $0x4,%eax
  800ee8:	8b 00                	mov    (%eax),%eax
  800eea:	99                   	cltd   
}
  800eeb:	5d                   	pop    %ebp
  800eec:	c3                   	ret    

00800eed <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800eed:	55                   	push   %ebp
  800eee:	89 e5                	mov    %esp,%ebp
  800ef0:	56                   	push   %esi
  800ef1:	53                   	push   %ebx
  800ef2:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ef5:	eb 17                	jmp    800f0e <vprintfmt+0x21>
			if (ch == '\0')
  800ef7:	85 db                	test   %ebx,%ebx
  800ef9:	0f 84 c1 03 00 00    	je     8012c0 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800eff:	83 ec 08             	sub    $0x8,%esp
  800f02:	ff 75 0c             	pushl  0xc(%ebp)
  800f05:	53                   	push   %ebx
  800f06:	8b 45 08             	mov    0x8(%ebp),%eax
  800f09:	ff d0                	call   *%eax
  800f0b:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800f0e:	8b 45 10             	mov    0x10(%ebp),%eax
  800f11:	8d 50 01             	lea    0x1(%eax),%edx
  800f14:	89 55 10             	mov    %edx,0x10(%ebp)
  800f17:	8a 00                	mov    (%eax),%al
  800f19:	0f b6 d8             	movzbl %al,%ebx
  800f1c:	83 fb 25             	cmp    $0x25,%ebx
  800f1f:	75 d6                	jne    800ef7 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800f21:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800f25:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800f2c:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800f33:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800f3a:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800f41:	8b 45 10             	mov    0x10(%ebp),%eax
  800f44:	8d 50 01             	lea    0x1(%eax),%edx
  800f47:	89 55 10             	mov    %edx,0x10(%ebp)
  800f4a:	8a 00                	mov    (%eax),%al
  800f4c:	0f b6 d8             	movzbl %al,%ebx
  800f4f:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f52:	83 f8 5b             	cmp    $0x5b,%eax
  800f55:	0f 87 3d 03 00 00    	ja     801298 <vprintfmt+0x3ab>
  800f5b:	8b 04 85 f8 3f 80 00 	mov    0x803ff8(,%eax,4),%eax
  800f62:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f64:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f68:	eb d7                	jmp    800f41 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f6a:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f6e:	eb d1                	jmp    800f41 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f70:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f77:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f7a:	89 d0                	mov    %edx,%eax
  800f7c:	c1 e0 02             	shl    $0x2,%eax
  800f7f:	01 d0                	add    %edx,%eax
  800f81:	01 c0                	add    %eax,%eax
  800f83:	01 d8                	add    %ebx,%eax
  800f85:	83 e8 30             	sub    $0x30,%eax
  800f88:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f8b:	8b 45 10             	mov    0x10(%ebp),%eax
  800f8e:	8a 00                	mov    (%eax),%al
  800f90:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f93:	83 fb 2f             	cmp    $0x2f,%ebx
  800f96:	7e 3e                	jle    800fd6 <vprintfmt+0xe9>
  800f98:	83 fb 39             	cmp    $0x39,%ebx
  800f9b:	7f 39                	jg     800fd6 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f9d:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800fa0:	eb d5                	jmp    800f77 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800fa2:	8b 45 14             	mov    0x14(%ebp),%eax
  800fa5:	83 c0 04             	add    $0x4,%eax
  800fa8:	89 45 14             	mov    %eax,0x14(%ebp)
  800fab:	8b 45 14             	mov    0x14(%ebp),%eax
  800fae:	83 e8 04             	sub    $0x4,%eax
  800fb1:	8b 00                	mov    (%eax),%eax
  800fb3:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800fb6:	eb 1f                	jmp    800fd7 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800fb8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fbc:	79 83                	jns    800f41 <vprintfmt+0x54>
				width = 0;
  800fbe:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800fc5:	e9 77 ff ff ff       	jmp    800f41 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800fca:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800fd1:	e9 6b ff ff ff       	jmp    800f41 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800fd6:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800fd7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fdb:	0f 89 60 ff ff ff    	jns    800f41 <vprintfmt+0x54>
				width = precision, precision = -1;
  800fe1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800fe4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800fe7:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800fee:	e9 4e ff ff ff       	jmp    800f41 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800ff3:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800ff6:	e9 46 ff ff ff       	jmp    800f41 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800ffb:	8b 45 14             	mov    0x14(%ebp),%eax
  800ffe:	83 c0 04             	add    $0x4,%eax
  801001:	89 45 14             	mov    %eax,0x14(%ebp)
  801004:	8b 45 14             	mov    0x14(%ebp),%eax
  801007:	83 e8 04             	sub    $0x4,%eax
  80100a:	8b 00                	mov    (%eax),%eax
  80100c:	83 ec 08             	sub    $0x8,%esp
  80100f:	ff 75 0c             	pushl  0xc(%ebp)
  801012:	50                   	push   %eax
  801013:	8b 45 08             	mov    0x8(%ebp),%eax
  801016:	ff d0                	call   *%eax
  801018:	83 c4 10             	add    $0x10,%esp
			break;
  80101b:	e9 9b 02 00 00       	jmp    8012bb <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  801020:	8b 45 14             	mov    0x14(%ebp),%eax
  801023:	83 c0 04             	add    $0x4,%eax
  801026:	89 45 14             	mov    %eax,0x14(%ebp)
  801029:	8b 45 14             	mov    0x14(%ebp),%eax
  80102c:	83 e8 04             	sub    $0x4,%eax
  80102f:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  801031:	85 db                	test   %ebx,%ebx
  801033:	79 02                	jns    801037 <vprintfmt+0x14a>
				err = -err;
  801035:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  801037:	83 fb 64             	cmp    $0x64,%ebx
  80103a:	7f 0b                	jg     801047 <vprintfmt+0x15a>
  80103c:	8b 34 9d 40 3e 80 00 	mov    0x803e40(,%ebx,4),%esi
  801043:	85 f6                	test   %esi,%esi
  801045:	75 19                	jne    801060 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  801047:	53                   	push   %ebx
  801048:	68 e5 3f 80 00       	push   $0x803fe5
  80104d:	ff 75 0c             	pushl  0xc(%ebp)
  801050:	ff 75 08             	pushl  0x8(%ebp)
  801053:	e8 70 02 00 00       	call   8012c8 <printfmt>
  801058:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80105b:	e9 5b 02 00 00       	jmp    8012bb <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801060:	56                   	push   %esi
  801061:	68 ee 3f 80 00       	push   $0x803fee
  801066:	ff 75 0c             	pushl  0xc(%ebp)
  801069:	ff 75 08             	pushl  0x8(%ebp)
  80106c:	e8 57 02 00 00       	call   8012c8 <printfmt>
  801071:	83 c4 10             	add    $0x10,%esp
			break;
  801074:	e9 42 02 00 00       	jmp    8012bb <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801079:	8b 45 14             	mov    0x14(%ebp),%eax
  80107c:	83 c0 04             	add    $0x4,%eax
  80107f:	89 45 14             	mov    %eax,0x14(%ebp)
  801082:	8b 45 14             	mov    0x14(%ebp),%eax
  801085:	83 e8 04             	sub    $0x4,%eax
  801088:	8b 30                	mov    (%eax),%esi
  80108a:	85 f6                	test   %esi,%esi
  80108c:	75 05                	jne    801093 <vprintfmt+0x1a6>
				p = "(null)";
  80108e:	be f1 3f 80 00       	mov    $0x803ff1,%esi
			if (width > 0 && padc != '-')
  801093:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801097:	7e 6d                	jle    801106 <vprintfmt+0x219>
  801099:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80109d:	74 67                	je     801106 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80109f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8010a2:	83 ec 08             	sub    $0x8,%esp
  8010a5:	50                   	push   %eax
  8010a6:	56                   	push   %esi
  8010a7:	e8 1e 03 00 00       	call   8013ca <strnlen>
  8010ac:	83 c4 10             	add    $0x10,%esp
  8010af:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8010b2:	eb 16                	jmp    8010ca <vprintfmt+0x1dd>
					putch(padc, putdat);
  8010b4:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8010b8:	83 ec 08             	sub    $0x8,%esp
  8010bb:	ff 75 0c             	pushl  0xc(%ebp)
  8010be:	50                   	push   %eax
  8010bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c2:	ff d0                	call   *%eax
  8010c4:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8010c7:	ff 4d e4             	decl   -0x1c(%ebp)
  8010ca:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010ce:	7f e4                	jg     8010b4 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010d0:	eb 34                	jmp    801106 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8010d2:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8010d6:	74 1c                	je     8010f4 <vprintfmt+0x207>
  8010d8:	83 fb 1f             	cmp    $0x1f,%ebx
  8010db:	7e 05                	jle    8010e2 <vprintfmt+0x1f5>
  8010dd:	83 fb 7e             	cmp    $0x7e,%ebx
  8010e0:	7e 12                	jle    8010f4 <vprintfmt+0x207>
					putch('?', putdat);
  8010e2:	83 ec 08             	sub    $0x8,%esp
  8010e5:	ff 75 0c             	pushl  0xc(%ebp)
  8010e8:	6a 3f                	push   $0x3f
  8010ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ed:	ff d0                	call   *%eax
  8010ef:	83 c4 10             	add    $0x10,%esp
  8010f2:	eb 0f                	jmp    801103 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010f4:	83 ec 08             	sub    $0x8,%esp
  8010f7:	ff 75 0c             	pushl  0xc(%ebp)
  8010fa:	53                   	push   %ebx
  8010fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8010fe:	ff d0                	call   *%eax
  801100:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801103:	ff 4d e4             	decl   -0x1c(%ebp)
  801106:	89 f0                	mov    %esi,%eax
  801108:	8d 70 01             	lea    0x1(%eax),%esi
  80110b:	8a 00                	mov    (%eax),%al
  80110d:	0f be d8             	movsbl %al,%ebx
  801110:	85 db                	test   %ebx,%ebx
  801112:	74 24                	je     801138 <vprintfmt+0x24b>
  801114:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801118:	78 b8                	js     8010d2 <vprintfmt+0x1e5>
  80111a:	ff 4d e0             	decl   -0x20(%ebp)
  80111d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801121:	79 af                	jns    8010d2 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801123:	eb 13                	jmp    801138 <vprintfmt+0x24b>
				putch(' ', putdat);
  801125:	83 ec 08             	sub    $0x8,%esp
  801128:	ff 75 0c             	pushl  0xc(%ebp)
  80112b:	6a 20                	push   $0x20
  80112d:	8b 45 08             	mov    0x8(%ebp),%eax
  801130:	ff d0                	call   *%eax
  801132:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801135:	ff 4d e4             	decl   -0x1c(%ebp)
  801138:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80113c:	7f e7                	jg     801125 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80113e:	e9 78 01 00 00       	jmp    8012bb <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  801143:	83 ec 08             	sub    $0x8,%esp
  801146:	ff 75 e8             	pushl  -0x18(%ebp)
  801149:	8d 45 14             	lea    0x14(%ebp),%eax
  80114c:	50                   	push   %eax
  80114d:	e8 3c fd ff ff       	call   800e8e <getint>
  801152:	83 c4 10             	add    $0x10,%esp
  801155:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801158:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80115b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80115e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801161:	85 d2                	test   %edx,%edx
  801163:	79 23                	jns    801188 <vprintfmt+0x29b>
				putch('-', putdat);
  801165:	83 ec 08             	sub    $0x8,%esp
  801168:	ff 75 0c             	pushl  0xc(%ebp)
  80116b:	6a 2d                	push   $0x2d
  80116d:	8b 45 08             	mov    0x8(%ebp),%eax
  801170:	ff d0                	call   *%eax
  801172:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801175:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801178:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80117b:	f7 d8                	neg    %eax
  80117d:	83 d2 00             	adc    $0x0,%edx
  801180:	f7 da                	neg    %edx
  801182:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801185:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801188:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80118f:	e9 bc 00 00 00       	jmp    801250 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801194:	83 ec 08             	sub    $0x8,%esp
  801197:	ff 75 e8             	pushl  -0x18(%ebp)
  80119a:	8d 45 14             	lea    0x14(%ebp),%eax
  80119d:	50                   	push   %eax
  80119e:	e8 84 fc ff ff       	call   800e27 <getuint>
  8011a3:	83 c4 10             	add    $0x10,%esp
  8011a6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011a9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8011ac:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8011b3:	e9 98 00 00 00       	jmp    801250 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8011b8:	83 ec 08             	sub    $0x8,%esp
  8011bb:	ff 75 0c             	pushl  0xc(%ebp)
  8011be:	6a 58                	push   $0x58
  8011c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c3:	ff d0                	call   *%eax
  8011c5:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8011c8:	83 ec 08             	sub    $0x8,%esp
  8011cb:	ff 75 0c             	pushl  0xc(%ebp)
  8011ce:	6a 58                	push   $0x58
  8011d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d3:	ff d0                	call   *%eax
  8011d5:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8011d8:	83 ec 08             	sub    $0x8,%esp
  8011db:	ff 75 0c             	pushl  0xc(%ebp)
  8011de:	6a 58                	push   $0x58
  8011e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e3:	ff d0                	call   *%eax
  8011e5:	83 c4 10             	add    $0x10,%esp
			break;
  8011e8:	e9 ce 00 00 00       	jmp    8012bb <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8011ed:	83 ec 08             	sub    $0x8,%esp
  8011f0:	ff 75 0c             	pushl  0xc(%ebp)
  8011f3:	6a 30                	push   $0x30
  8011f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f8:	ff d0                	call   *%eax
  8011fa:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011fd:	83 ec 08             	sub    $0x8,%esp
  801200:	ff 75 0c             	pushl  0xc(%ebp)
  801203:	6a 78                	push   $0x78
  801205:	8b 45 08             	mov    0x8(%ebp),%eax
  801208:	ff d0                	call   *%eax
  80120a:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80120d:	8b 45 14             	mov    0x14(%ebp),%eax
  801210:	83 c0 04             	add    $0x4,%eax
  801213:	89 45 14             	mov    %eax,0x14(%ebp)
  801216:	8b 45 14             	mov    0x14(%ebp),%eax
  801219:	83 e8 04             	sub    $0x4,%eax
  80121c:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80121e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801221:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  801228:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80122f:	eb 1f                	jmp    801250 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801231:	83 ec 08             	sub    $0x8,%esp
  801234:	ff 75 e8             	pushl  -0x18(%ebp)
  801237:	8d 45 14             	lea    0x14(%ebp),%eax
  80123a:	50                   	push   %eax
  80123b:	e8 e7 fb ff ff       	call   800e27 <getuint>
  801240:	83 c4 10             	add    $0x10,%esp
  801243:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801246:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801249:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801250:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  801254:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801257:	83 ec 04             	sub    $0x4,%esp
  80125a:	52                   	push   %edx
  80125b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80125e:	50                   	push   %eax
  80125f:	ff 75 f4             	pushl  -0xc(%ebp)
  801262:	ff 75 f0             	pushl  -0x10(%ebp)
  801265:	ff 75 0c             	pushl  0xc(%ebp)
  801268:	ff 75 08             	pushl  0x8(%ebp)
  80126b:	e8 00 fb ff ff       	call   800d70 <printnum>
  801270:	83 c4 20             	add    $0x20,%esp
			break;
  801273:	eb 46                	jmp    8012bb <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801275:	83 ec 08             	sub    $0x8,%esp
  801278:	ff 75 0c             	pushl  0xc(%ebp)
  80127b:	53                   	push   %ebx
  80127c:	8b 45 08             	mov    0x8(%ebp),%eax
  80127f:	ff d0                	call   *%eax
  801281:	83 c4 10             	add    $0x10,%esp
			break;
  801284:	eb 35                	jmp    8012bb <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801286:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
			break;
  80128d:	eb 2c                	jmp    8012bb <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80128f:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
			break;
  801296:	eb 23                	jmp    8012bb <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801298:	83 ec 08             	sub    $0x8,%esp
  80129b:	ff 75 0c             	pushl  0xc(%ebp)
  80129e:	6a 25                	push   $0x25
  8012a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a3:	ff d0                	call   *%eax
  8012a5:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8012a8:	ff 4d 10             	decl   0x10(%ebp)
  8012ab:	eb 03                	jmp    8012b0 <vprintfmt+0x3c3>
  8012ad:	ff 4d 10             	decl   0x10(%ebp)
  8012b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8012b3:	48                   	dec    %eax
  8012b4:	8a 00                	mov    (%eax),%al
  8012b6:	3c 25                	cmp    $0x25,%al
  8012b8:	75 f3                	jne    8012ad <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8012ba:	90                   	nop
		}
	}
  8012bb:	e9 35 fc ff ff       	jmp    800ef5 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8012c0:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8012c1:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8012c4:	5b                   	pop    %ebx
  8012c5:	5e                   	pop    %esi
  8012c6:	5d                   	pop    %ebp
  8012c7:	c3                   	ret    

008012c8 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8012c8:	55                   	push   %ebp
  8012c9:	89 e5                	mov    %esp,%ebp
  8012cb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8012ce:	8d 45 10             	lea    0x10(%ebp),%eax
  8012d1:	83 c0 04             	add    $0x4,%eax
  8012d4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8012d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8012da:	ff 75 f4             	pushl  -0xc(%ebp)
  8012dd:	50                   	push   %eax
  8012de:	ff 75 0c             	pushl  0xc(%ebp)
  8012e1:	ff 75 08             	pushl  0x8(%ebp)
  8012e4:	e8 04 fc ff ff       	call   800eed <vprintfmt>
  8012e9:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8012ec:	90                   	nop
  8012ed:	c9                   	leave  
  8012ee:	c3                   	ret    

008012ef <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8012ef:	55                   	push   %ebp
  8012f0:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8012f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f5:	8b 40 08             	mov    0x8(%eax),%eax
  8012f8:	8d 50 01             	lea    0x1(%eax),%edx
  8012fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012fe:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801301:	8b 45 0c             	mov    0xc(%ebp),%eax
  801304:	8b 10                	mov    (%eax),%edx
  801306:	8b 45 0c             	mov    0xc(%ebp),%eax
  801309:	8b 40 04             	mov    0x4(%eax),%eax
  80130c:	39 c2                	cmp    %eax,%edx
  80130e:	73 12                	jae    801322 <sprintputch+0x33>
		*b->buf++ = ch;
  801310:	8b 45 0c             	mov    0xc(%ebp),%eax
  801313:	8b 00                	mov    (%eax),%eax
  801315:	8d 48 01             	lea    0x1(%eax),%ecx
  801318:	8b 55 0c             	mov    0xc(%ebp),%edx
  80131b:	89 0a                	mov    %ecx,(%edx)
  80131d:	8b 55 08             	mov    0x8(%ebp),%edx
  801320:	88 10                	mov    %dl,(%eax)
}
  801322:	90                   	nop
  801323:	5d                   	pop    %ebp
  801324:	c3                   	ret    

00801325 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  801325:	55                   	push   %ebp
  801326:	89 e5                	mov    %esp,%ebp
  801328:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80132b:	8b 45 08             	mov    0x8(%ebp),%eax
  80132e:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801331:	8b 45 0c             	mov    0xc(%ebp),%eax
  801334:	8d 50 ff             	lea    -0x1(%eax),%edx
  801337:	8b 45 08             	mov    0x8(%ebp),%eax
  80133a:	01 d0                	add    %edx,%eax
  80133c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80133f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  801346:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80134a:	74 06                	je     801352 <vsnprintf+0x2d>
  80134c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801350:	7f 07                	jg     801359 <vsnprintf+0x34>
		return -E_INVAL;
  801352:	b8 03 00 00 00       	mov    $0x3,%eax
  801357:	eb 20                	jmp    801379 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801359:	ff 75 14             	pushl  0x14(%ebp)
  80135c:	ff 75 10             	pushl  0x10(%ebp)
  80135f:	8d 45 ec             	lea    -0x14(%ebp),%eax
  801362:	50                   	push   %eax
  801363:	68 ef 12 80 00       	push   $0x8012ef
  801368:	e8 80 fb ff ff       	call   800eed <vprintfmt>
  80136d:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801370:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801373:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801376:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801379:	c9                   	leave  
  80137a:	c3                   	ret    

0080137b <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80137b:	55                   	push   %ebp
  80137c:	89 e5                	mov    %esp,%ebp
  80137e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801381:	8d 45 10             	lea    0x10(%ebp),%eax
  801384:	83 c0 04             	add    $0x4,%eax
  801387:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80138a:	8b 45 10             	mov    0x10(%ebp),%eax
  80138d:	ff 75 f4             	pushl  -0xc(%ebp)
  801390:	50                   	push   %eax
  801391:	ff 75 0c             	pushl  0xc(%ebp)
  801394:	ff 75 08             	pushl  0x8(%ebp)
  801397:	e8 89 ff ff ff       	call   801325 <vsnprintf>
  80139c:	83 c4 10             	add    $0x10,%esp
  80139f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8013a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8013a5:	c9                   	leave  
  8013a6:	c3                   	ret    

008013a7 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8013a7:	55                   	push   %ebp
  8013a8:	89 e5                	mov    %esp,%ebp
  8013aa:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8013ad:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013b4:	eb 06                	jmp    8013bc <strlen+0x15>
		n++;
  8013b6:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8013b9:	ff 45 08             	incl   0x8(%ebp)
  8013bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bf:	8a 00                	mov    (%eax),%al
  8013c1:	84 c0                	test   %al,%al
  8013c3:	75 f1                	jne    8013b6 <strlen+0xf>
		n++;
	return n;
  8013c5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013c8:	c9                   	leave  
  8013c9:	c3                   	ret    

008013ca <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8013ca:	55                   	push   %ebp
  8013cb:	89 e5                	mov    %esp,%ebp
  8013cd:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013d0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013d7:	eb 09                	jmp    8013e2 <strnlen+0x18>
		n++;
  8013d9:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013dc:	ff 45 08             	incl   0x8(%ebp)
  8013df:	ff 4d 0c             	decl   0xc(%ebp)
  8013e2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013e6:	74 09                	je     8013f1 <strnlen+0x27>
  8013e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013eb:	8a 00                	mov    (%eax),%al
  8013ed:	84 c0                	test   %al,%al
  8013ef:	75 e8                	jne    8013d9 <strnlen+0xf>
		n++;
	return n;
  8013f1:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013f4:	c9                   	leave  
  8013f5:	c3                   	ret    

008013f6 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8013f6:	55                   	push   %ebp
  8013f7:	89 e5                	mov    %esp,%ebp
  8013f9:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8013fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ff:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801402:	90                   	nop
  801403:	8b 45 08             	mov    0x8(%ebp),%eax
  801406:	8d 50 01             	lea    0x1(%eax),%edx
  801409:	89 55 08             	mov    %edx,0x8(%ebp)
  80140c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80140f:	8d 4a 01             	lea    0x1(%edx),%ecx
  801412:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801415:	8a 12                	mov    (%edx),%dl
  801417:	88 10                	mov    %dl,(%eax)
  801419:	8a 00                	mov    (%eax),%al
  80141b:	84 c0                	test   %al,%al
  80141d:	75 e4                	jne    801403 <strcpy+0xd>
		/* do nothing */;
	return ret;
  80141f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801422:	c9                   	leave  
  801423:	c3                   	ret    

00801424 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  801424:	55                   	push   %ebp
  801425:	89 e5                	mov    %esp,%ebp
  801427:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80142a:	8b 45 08             	mov    0x8(%ebp),%eax
  80142d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801430:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801437:	eb 1f                	jmp    801458 <strncpy+0x34>
		*dst++ = *src;
  801439:	8b 45 08             	mov    0x8(%ebp),%eax
  80143c:	8d 50 01             	lea    0x1(%eax),%edx
  80143f:	89 55 08             	mov    %edx,0x8(%ebp)
  801442:	8b 55 0c             	mov    0xc(%ebp),%edx
  801445:	8a 12                	mov    (%edx),%dl
  801447:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801449:	8b 45 0c             	mov    0xc(%ebp),%eax
  80144c:	8a 00                	mov    (%eax),%al
  80144e:	84 c0                	test   %al,%al
  801450:	74 03                	je     801455 <strncpy+0x31>
			src++;
  801452:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801455:	ff 45 fc             	incl   -0x4(%ebp)
  801458:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80145b:	3b 45 10             	cmp    0x10(%ebp),%eax
  80145e:	72 d9                	jb     801439 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801460:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801463:	c9                   	leave  
  801464:	c3                   	ret    

00801465 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801465:	55                   	push   %ebp
  801466:	89 e5                	mov    %esp,%ebp
  801468:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80146b:	8b 45 08             	mov    0x8(%ebp),%eax
  80146e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801471:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801475:	74 30                	je     8014a7 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801477:	eb 16                	jmp    80148f <strlcpy+0x2a>
			*dst++ = *src++;
  801479:	8b 45 08             	mov    0x8(%ebp),%eax
  80147c:	8d 50 01             	lea    0x1(%eax),%edx
  80147f:	89 55 08             	mov    %edx,0x8(%ebp)
  801482:	8b 55 0c             	mov    0xc(%ebp),%edx
  801485:	8d 4a 01             	lea    0x1(%edx),%ecx
  801488:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80148b:	8a 12                	mov    (%edx),%dl
  80148d:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80148f:	ff 4d 10             	decl   0x10(%ebp)
  801492:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801496:	74 09                	je     8014a1 <strlcpy+0x3c>
  801498:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149b:	8a 00                	mov    (%eax),%al
  80149d:	84 c0                	test   %al,%al
  80149f:	75 d8                	jne    801479 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8014a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a4:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8014a7:	8b 55 08             	mov    0x8(%ebp),%edx
  8014aa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014ad:	29 c2                	sub    %eax,%edx
  8014af:	89 d0                	mov    %edx,%eax
}
  8014b1:	c9                   	leave  
  8014b2:	c3                   	ret    

008014b3 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8014b3:	55                   	push   %ebp
  8014b4:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8014b6:	eb 06                	jmp    8014be <strcmp+0xb>
		p++, q++;
  8014b8:	ff 45 08             	incl   0x8(%ebp)
  8014bb:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8014be:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c1:	8a 00                	mov    (%eax),%al
  8014c3:	84 c0                	test   %al,%al
  8014c5:	74 0e                	je     8014d5 <strcmp+0x22>
  8014c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ca:	8a 10                	mov    (%eax),%dl
  8014cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014cf:	8a 00                	mov    (%eax),%al
  8014d1:	38 c2                	cmp    %al,%dl
  8014d3:	74 e3                	je     8014b8 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8014d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d8:	8a 00                	mov    (%eax),%al
  8014da:	0f b6 d0             	movzbl %al,%edx
  8014dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e0:	8a 00                	mov    (%eax),%al
  8014e2:	0f b6 c0             	movzbl %al,%eax
  8014e5:	29 c2                	sub    %eax,%edx
  8014e7:	89 d0                	mov    %edx,%eax
}
  8014e9:	5d                   	pop    %ebp
  8014ea:	c3                   	ret    

008014eb <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8014eb:	55                   	push   %ebp
  8014ec:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8014ee:	eb 09                	jmp    8014f9 <strncmp+0xe>
		n--, p++, q++;
  8014f0:	ff 4d 10             	decl   0x10(%ebp)
  8014f3:	ff 45 08             	incl   0x8(%ebp)
  8014f6:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8014f9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014fd:	74 17                	je     801516 <strncmp+0x2b>
  8014ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801502:	8a 00                	mov    (%eax),%al
  801504:	84 c0                	test   %al,%al
  801506:	74 0e                	je     801516 <strncmp+0x2b>
  801508:	8b 45 08             	mov    0x8(%ebp),%eax
  80150b:	8a 10                	mov    (%eax),%dl
  80150d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801510:	8a 00                	mov    (%eax),%al
  801512:	38 c2                	cmp    %al,%dl
  801514:	74 da                	je     8014f0 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801516:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80151a:	75 07                	jne    801523 <strncmp+0x38>
		return 0;
  80151c:	b8 00 00 00 00       	mov    $0x0,%eax
  801521:	eb 14                	jmp    801537 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801523:	8b 45 08             	mov    0x8(%ebp),%eax
  801526:	8a 00                	mov    (%eax),%al
  801528:	0f b6 d0             	movzbl %al,%edx
  80152b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80152e:	8a 00                	mov    (%eax),%al
  801530:	0f b6 c0             	movzbl %al,%eax
  801533:	29 c2                	sub    %eax,%edx
  801535:	89 d0                	mov    %edx,%eax
}
  801537:	5d                   	pop    %ebp
  801538:	c3                   	ret    

00801539 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801539:	55                   	push   %ebp
  80153a:	89 e5                	mov    %esp,%ebp
  80153c:	83 ec 04             	sub    $0x4,%esp
  80153f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801542:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801545:	eb 12                	jmp    801559 <strchr+0x20>
		if (*s == c)
  801547:	8b 45 08             	mov    0x8(%ebp),%eax
  80154a:	8a 00                	mov    (%eax),%al
  80154c:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80154f:	75 05                	jne    801556 <strchr+0x1d>
			return (char *) s;
  801551:	8b 45 08             	mov    0x8(%ebp),%eax
  801554:	eb 11                	jmp    801567 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801556:	ff 45 08             	incl   0x8(%ebp)
  801559:	8b 45 08             	mov    0x8(%ebp),%eax
  80155c:	8a 00                	mov    (%eax),%al
  80155e:	84 c0                	test   %al,%al
  801560:	75 e5                	jne    801547 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801562:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801567:	c9                   	leave  
  801568:	c3                   	ret    

00801569 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801569:	55                   	push   %ebp
  80156a:	89 e5                	mov    %esp,%ebp
  80156c:	83 ec 04             	sub    $0x4,%esp
  80156f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801572:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801575:	eb 0d                	jmp    801584 <strfind+0x1b>
		if (*s == c)
  801577:	8b 45 08             	mov    0x8(%ebp),%eax
  80157a:	8a 00                	mov    (%eax),%al
  80157c:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80157f:	74 0e                	je     80158f <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801581:	ff 45 08             	incl   0x8(%ebp)
  801584:	8b 45 08             	mov    0x8(%ebp),%eax
  801587:	8a 00                	mov    (%eax),%al
  801589:	84 c0                	test   %al,%al
  80158b:	75 ea                	jne    801577 <strfind+0xe>
  80158d:	eb 01                	jmp    801590 <strfind+0x27>
		if (*s == c)
			break;
  80158f:	90                   	nop
	return (char *) s;
  801590:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801593:	c9                   	leave  
  801594:	c3                   	ret    

00801595 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801595:	55                   	push   %ebp
  801596:	89 e5                	mov    %esp,%ebp
  801598:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80159b:	8b 45 08             	mov    0x8(%ebp),%eax
  80159e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8015a1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015a5:	76 63                	jbe    80160a <memset+0x75>
		uint64 data_block = c;
  8015a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015aa:	99                   	cltd   
  8015ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8015ae:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8015b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015b4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015b7:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8015bb:	c1 e0 08             	shl    $0x8,%eax
  8015be:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015c1:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8015c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015c7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015ca:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8015ce:	c1 e0 10             	shl    $0x10,%eax
  8015d1:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015d4:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8015d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015da:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015dd:	89 c2                	mov    %eax,%edx
  8015df:	b8 00 00 00 00       	mov    $0x0,%eax
  8015e4:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015e7:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8015ea:	eb 18                	jmp    801604 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8015ec:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015ef:	8d 41 08             	lea    0x8(%ecx),%eax
  8015f2:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8015f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015f8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015fb:	89 01                	mov    %eax,(%ecx)
  8015fd:	89 51 04             	mov    %edx,0x4(%ecx)
  801600:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801604:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801608:	77 e2                	ja     8015ec <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80160a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80160e:	74 23                	je     801633 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801610:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801613:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801616:	eb 0e                	jmp    801626 <memset+0x91>
			*p8++ = (uint8)c;
  801618:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80161b:	8d 50 01             	lea    0x1(%eax),%edx
  80161e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801621:	8b 55 0c             	mov    0xc(%ebp),%edx
  801624:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801626:	8b 45 10             	mov    0x10(%ebp),%eax
  801629:	8d 50 ff             	lea    -0x1(%eax),%edx
  80162c:	89 55 10             	mov    %edx,0x10(%ebp)
  80162f:	85 c0                	test   %eax,%eax
  801631:	75 e5                	jne    801618 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801633:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801636:	c9                   	leave  
  801637:	c3                   	ret    

00801638 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801638:	55                   	push   %ebp
  801639:	89 e5                	mov    %esp,%ebp
  80163b:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80163e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801641:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801644:	8b 45 08             	mov    0x8(%ebp),%eax
  801647:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80164a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80164e:	76 24                	jbe    801674 <memcpy+0x3c>
		while(n >= 8){
  801650:	eb 1c                	jmp    80166e <memcpy+0x36>
			*d64 = *s64;
  801652:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801655:	8b 50 04             	mov    0x4(%eax),%edx
  801658:	8b 00                	mov    (%eax),%eax
  80165a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80165d:	89 01                	mov    %eax,(%ecx)
  80165f:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801662:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801666:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80166a:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80166e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801672:	77 de                	ja     801652 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801674:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801678:	74 31                	je     8016ab <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80167a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80167d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801680:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801683:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801686:	eb 16                	jmp    80169e <memcpy+0x66>
			*d8++ = *s8++;
  801688:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80168b:	8d 50 01             	lea    0x1(%eax),%edx
  80168e:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801691:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801694:	8d 4a 01             	lea    0x1(%edx),%ecx
  801697:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80169a:	8a 12                	mov    (%edx),%dl
  80169c:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80169e:	8b 45 10             	mov    0x10(%ebp),%eax
  8016a1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016a4:	89 55 10             	mov    %edx,0x10(%ebp)
  8016a7:	85 c0                	test   %eax,%eax
  8016a9:	75 dd                	jne    801688 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8016ab:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016ae:	c9                   	leave  
  8016af:	c3                   	ret    

008016b0 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8016b0:	55                   	push   %ebp
  8016b1:	89 e5                	mov    %esp,%ebp
  8016b3:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8016b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016b9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8016bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8016bf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8016c2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016c5:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016c8:	73 50                	jae    80171a <memmove+0x6a>
  8016ca:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016cd:	8b 45 10             	mov    0x10(%ebp),%eax
  8016d0:	01 d0                	add    %edx,%eax
  8016d2:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016d5:	76 43                	jbe    80171a <memmove+0x6a>
		s += n;
  8016d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8016da:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8016dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8016e0:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8016e3:	eb 10                	jmp    8016f5 <memmove+0x45>
			*--d = *--s;
  8016e5:	ff 4d f8             	decl   -0x8(%ebp)
  8016e8:	ff 4d fc             	decl   -0x4(%ebp)
  8016eb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016ee:	8a 10                	mov    (%eax),%dl
  8016f0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016f3:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8016f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8016f8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016fb:	89 55 10             	mov    %edx,0x10(%ebp)
  8016fe:	85 c0                	test   %eax,%eax
  801700:	75 e3                	jne    8016e5 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801702:	eb 23                	jmp    801727 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801704:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801707:	8d 50 01             	lea    0x1(%eax),%edx
  80170a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80170d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801710:	8d 4a 01             	lea    0x1(%edx),%ecx
  801713:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801716:	8a 12                	mov    (%edx),%dl
  801718:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80171a:	8b 45 10             	mov    0x10(%ebp),%eax
  80171d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801720:	89 55 10             	mov    %edx,0x10(%ebp)
  801723:	85 c0                	test   %eax,%eax
  801725:	75 dd                	jne    801704 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801727:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80172a:	c9                   	leave  
  80172b:	c3                   	ret    

0080172c <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80172c:	55                   	push   %ebp
  80172d:	89 e5                	mov    %esp,%ebp
  80172f:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801732:	8b 45 08             	mov    0x8(%ebp),%eax
  801735:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801738:	8b 45 0c             	mov    0xc(%ebp),%eax
  80173b:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80173e:	eb 2a                	jmp    80176a <memcmp+0x3e>
		if (*s1 != *s2)
  801740:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801743:	8a 10                	mov    (%eax),%dl
  801745:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801748:	8a 00                	mov    (%eax),%al
  80174a:	38 c2                	cmp    %al,%dl
  80174c:	74 16                	je     801764 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80174e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801751:	8a 00                	mov    (%eax),%al
  801753:	0f b6 d0             	movzbl %al,%edx
  801756:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801759:	8a 00                	mov    (%eax),%al
  80175b:	0f b6 c0             	movzbl %al,%eax
  80175e:	29 c2                	sub    %eax,%edx
  801760:	89 d0                	mov    %edx,%eax
  801762:	eb 18                	jmp    80177c <memcmp+0x50>
		s1++, s2++;
  801764:	ff 45 fc             	incl   -0x4(%ebp)
  801767:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80176a:	8b 45 10             	mov    0x10(%ebp),%eax
  80176d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801770:	89 55 10             	mov    %edx,0x10(%ebp)
  801773:	85 c0                	test   %eax,%eax
  801775:	75 c9                	jne    801740 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801777:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80177c:	c9                   	leave  
  80177d:	c3                   	ret    

0080177e <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80177e:	55                   	push   %ebp
  80177f:	89 e5                	mov    %esp,%ebp
  801781:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801784:	8b 55 08             	mov    0x8(%ebp),%edx
  801787:	8b 45 10             	mov    0x10(%ebp),%eax
  80178a:	01 d0                	add    %edx,%eax
  80178c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80178f:	eb 15                	jmp    8017a6 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801791:	8b 45 08             	mov    0x8(%ebp),%eax
  801794:	8a 00                	mov    (%eax),%al
  801796:	0f b6 d0             	movzbl %al,%edx
  801799:	8b 45 0c             	mov    0xc(%ebp),%eax
  80179c:	0f b6 c0             	movzbl %al,%eax
  80179f:	39 c2                	cmp    %eax,%edx
  8017a1:	74 0d                	je     8017b0 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8017a3:	ff 45 08             	incl   0x8(%ebp)
  8017a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a9:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8017ac:	72 e3                	jb     801791 <memfind+0x13>
  8017ae:	eb 01                	jmp    8017b1 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8017b0:	90                   	nop
	return (void *) s;
  8017b1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017b4:	c9                   	leave  
  8017b5:	c3                   	ret    

008017b6 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8017b6:	55                   	push   %ebp
  8017b7:	89 e5                	mov    %esp,%ebp
  8017b9:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8017bc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8017c3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017ca:	eb 03                	jmp    8017cf <strtol+0x19>
		s++;
  8017cc:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d2:	8a 00                	mov    (%eax),%al
  8017d4:	3c 20                	cmp    $0x20,%al
  8017d6:	74 f4                	je     8017cc <strtol+0x16>
  8017d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017db:	8a 00                	mov    (%eax),%al
  8017dd:	3c 09                	cmp    $0x9,%al
  8017df:	74 eb                	je     8017cc <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8017e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e4:	8a 00                	mov    (%eax),%al
  8017e6:	3c 2b                	cmp    $0x2b,%al
  8017e8:	75 05                	jne    8017ef <strtol+0x39>
		s++;
  8017ea:	ff 45 08             	incl   0x8(%ebp)
  8017ed:	eb 13                	jmp    801802 <strtol+0x4c>
	else if (*s == '-')
  8017ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f2:	8a 00                	mov    (%eax),%al
  8017f4:	3c 2d                	cmp    $0x2d,%al
  8017f6:	75 0a                	jne    801802 <strtol+0x4c>
		s++, neg = 1;
  8017f8:	ff 45 08             	incl   0x8(%ebp)
  8017fb:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801802:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801806:	74 06                	je     80180e <strtol+0x58>
  801808:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80180c:	75 20                	jne    80182e <strtol+0x78>
  80180e:	8b 45 08             	mov    0x8(%ebp),%eax
  801811:	8a 00                	mov    (%eax),%al
  801813:	3c 30                	cmp    $0x30,%al
  801815:	75 17                	jne    80182e <strtol+0x78>
  801817:	8b 45 08             	mov    0x8(%ebp),%eax
  80181a:	40                   	inc    %eax
  80181b:	8a 00                	mov    (%eax),%al
  80181d:	3c 78                	cmp    $0x78,%al
  80181f:	75 0d                	jne    80182e <strtol+0x78>
		s += 2, base = 16;
  801821:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801825:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80182c:	eb 28                	jmp    801856 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80182e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801832:	75 15                	jne    801849 <strtol+0x93>
  801834:	8b 45 08             	mov    0x8(%ebp),%eax
  801837:	8a 00                	mov    (%eax),%al
  801839:	3c 30                	cmp    $0x30,%al
  80183b:	75 0c                	jne    801849 <strtol+0x93>
		s++, base = 8;
  80183d:	ff 45 08             	incl   0x8(%ebp)
  801840:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801847:	eb 0d                	jmp    801856 <strtol+0xa0>
	else if (base == 0)
  801849:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80184d:	75 07                	jne    801856 <strtol+0xa0>
		base = 10;
  80184f:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801856:	8b 45 08             	mov    0x8(%ebp),%eax
  801859:	8a 00                	mov    (%eax),%al
  80185b:	3c 2f                	cmp    $0x2f,%al
  80185d:	7e 19                	jle    801878 <strtol+0xc2>
  80185f:	8b 45 08             	mov    0x8(%ebp),%eax
  801862:	8a 00                	mov    (%eax),%al
  801864:	3c 39                	cmp    $0x39,%al
  801866:	7f 10                	jg     801878 <strtol+0xc2>
			dig = *s - '0';
  801868:	8b 45 08             	mov    0x8(%ebp),%eax
  80186b:	8a 00                	mov    (%eax),%al
  80186d:	0f be c0             	movsbl %al,%eax
  801870:	83 e8 30             	sub    $0x30,%eax
  801873:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801876:	eb 42                	jmp    8018ba <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801878:	8b 45 08             	mov    0x8(%ebp),%eax
  80187b:	8a 00                	mov    (%eax),%al
  80187d:	3c 60                	cmp    $0x60,%al
  80187f:	7e 19                	jle    80189a <strtol+0xe4>
  801881:	8b 45 08             	mov    0x8(%ebp),%eax
  801884:	8a 00                	mov    (%eax),%al
  801886:	3c 7a                	cmp    $0x7a,%al
  801888:	7f 10                	jg     80189a <strtol+0xe4>
			dig = *s - 'a' + 10;
  80188a:	8b 45 08             	mov    0x8(%ebp),%eax
  80188d:	8a 00                	mov    (%eax),%al
  80188f:	0f be c0             	movsbl %al,%eax
  801892:	83 e8 57             	sub    $0x57,%eax
  801895:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801898:	eb 20                	jmp    8018ba <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80189a:	8b 45 08             	mov    0x8(%ebp),%eax
  80189d:	8a 00                	mov    (%eax),%al
  80189f:	3c 40                	cmp    $0x40,%al
  8018a1:	7e 39                	jle    8018dc <strtol+0x126>
  8018a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a6:	8a 00                	mov    (%eax),%al
  8018a8:	3c 5a                	cmp    $0x5a,%al
  8018aa:	7f 30                	jg     8018dc <strtol+0x126>
			dig = *s - 'A' + 10;
  8018ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8018af:	8a 00                	mov    (%eax),%al
  8018b1:	0f be c0             	movsbl %al,%eax
  8018b4:	83 e8 37             	sub    $0x37,%eax
  8018b7:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8018ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018bd:	3b 45 10             	cmp    0x10(%ebp),%eax
  8018c0:	7d 19                	jge    8018db <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8018c2:	ff 45 08             	incl   0x8(%ebp)
  8018c5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018c8:	0f af 45 10          	imul   0x10(%ebp),%eax
  8018cc:	89 c2                	mov    %eax,%edx
  8018ce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018d1:	01 d0                	add    %edx,%eax
  8018d3:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8018d6:	e9 7b ff ff ff       	jmp    801856 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8018db:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8018dc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8018e0:	74 08                	je     8018ea <strtol+0x134>
		*endptr = (char *) s;
  8018e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018e5:	8b 55 08             	mov    0x8(%ebp),%edx
  8018e8:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8018ea:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8018ee:	74 07                	je     8018f7 <strtol+0x141>
  8018f0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018f3:	f7 d8                	neg    %eax
  8018f5:	eb 03                	jmp    8018fa <strtol+0x144>
  8018f7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8018fa:	c9                   	leave  
  8018fb:	c3                   	ret    

008018fc <ltostr>:

void
ltostr(long value, char *str)
{
  8018fc:	55                   	push   %ebp
  8018fd:	89 e5                	mov    %esp,%ebp
  8018ff:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801902:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801909:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801910:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801914:	79 13                	jns    801929 <ltostr+0x2d>
	{
		neg = 1;
  801916:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80191d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801920:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801923:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801926:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801929:	8b 45 08             	mov    0x8(%ebp),%eax
  80192c:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801931:	99                   	cltd   
  801932:	f7 f9                	idiv   %ecx
  801934:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801937:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80193a:	8d 50 01             	lea    0x1(%eax),%edx
  80193d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801940:	89 c2                	mov    %eax,%edx
  801942:	8b 45 0c             	mov    0xc(%ebp),%eax
  801945:	01 d0                	add    %edx,%eax
  801947:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80194a:	83 c2 30             	add    $0x30,%edx
  80194d:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80194f:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801952:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801957:	f7 e9                	imul   %ecx
  801959:	c1 fa 02             	sar    $0x2,%edx
  80195c:	89 c8                	mov    %ecx,%eax
  80195e:	c1 f8 1f             	sar    $0x1f,%eax
  801961:	29 c2                	sub    %eax,%edx
  801963:	89 d0                	mov    %edx,%eax
  801965:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801968:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80196c:	75 bb                	jne    801929 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80196e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801975:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801978:	48                   	dec    %eax
  801979:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80197c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801980:	74 3d                	je     8019bf <ltostr+0xc3>
		start = 1 ;
  801982:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801989:	eb 34                	jmp    8019bf <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80198b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80198e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801991:	01 d0                	add    %edx,%eax
  801993:	8a 00                	mov    (%eax),%al
  801995:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801998:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80199b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80199e:	01 c2                	add    %eax,%edx
  8019a0:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8019a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019a6:	01 c8                	add    %ecx,%eax
  8019a8:	8a 00                	mov    (%eax),%al
  8019aa:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8019ac:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8019af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b2:	01 c2                	add    %eax,%edx
  8019b4:	8a 45 eb             	mov    -0x15(%ebp),%al
  8019b7:	88 02                	mov    %al,(%edx)
		start++ ;
  8019b9:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8019bc:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8019bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019c2:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8019c5:	7c c4                	jl     80198b <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8019c7:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8019ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019cd:	01 d0                	add    %edx,%eax
  8019cf:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8019d2:	90                   	nop
  8019d3:	c9                   	leave  
  8019d4:	c3                   	ret    

008019d5 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8019d5:	55                   	push   %ebp
  8019d6:	89 e5                	mov    %esp,%ebp
  8019d8:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8019db:	ff 75 08             	pushl  0x8(%ebp)
  8019de:	e8 c4 f9 ff ff       	call   8013a7 <strlen>
  8019e3:	83 c4 04             	add    $0x4,%esp
  8019e6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8019e9:	ff 75 0c             	pushl  0xc(%ebp)
  8019ec:	e8 b6 f9 ff ff       	call   8013a7 <strlen>
  8019f1:	83 c4 04             	add    $0x4,%esp
  8019f4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8019f7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8019fe:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801a05:	eb 17                	jmp    801a1e <strcconcat+0x49>
		final[s] = str1[s] ;
  801a07:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a0a:	8b 45 10             	mov    0x10(%ebp),%eax
  801a0d:	01 c2                	add    %eax,%edx
  801a0f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801a12:	8b 45 08             	mov    0x8(%ebp),%eax
  801a15:	01 c8                	add    %ecx,%eax
  801a17:	8a 00                	mov    (%eax),%al
  801a19:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801a1b:	ff 45 fc             	incl   -0x4(%ebp)
  801a1e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a21:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801a24:	7c e1                	jl     801a07 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801a26:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801a2d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801a34:	eb 1f                	jmp    801a55 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801a36:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a39:	8d 50 01             	lea    0x1(%eax),%edx
  801a3c:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801a3f:	89 c2                	mov    %eax,%edx
  801a41:	8b 45 10             	mov    0x10(%ebp),%eax
  801a44:	01 c2                	add    %eax,%edx
  801a46:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801a49:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a4c:	01 c8                	add    %ecx,%eax
  801a4e:	8a 00                	mov    (%eax),%al
  801a50:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801a52:	ff 45 f8             	incl   -0x8(%ebp)
  801a55:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a58:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a5b:	7c d9                	jl     801a36 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801a5d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a60:	8b 45 10             	mov    0x10(%ebp),%eax
  801a63:	01 d0                	add    %edx,%eax
  801a65:	c6 00 00             	movb   $0x0,(%eax)
}
  801a68:	90                   	nop
  801a69:	c9                   	leave  
  801a6a:	c3                   	ret    

00801a6b <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a6b:	55                   	push   %ebp
  801a6c:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a6e:	8b 45 14             	mov    0x14(%ebp),%eax
  801a71:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a77:	8b 45 14             	mov    0x14(%ebp),%eax
  801a7a:	8b 00                	mov    (%eax),%eax
  801a7c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a83:	8b 45 10             	mov    0x10(%ebp),%eax
  801a86:	01 d0                	add    %edx,%eax
  801a88:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a8e:	eb 0c                	jmp    801a9c <strsplit+0x31>
			*string++ = 0;
  801a90:	8b 45 08             	mov    0x8(%ebp),%eax
  801a93:	8d 50 01             	lea    0x1(%eax),%edx
  801a96:	89 55 08             	mov    %edx,0x8(%ebp)
  801a99:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a9c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a9f:	8a 00                	mov    (%eax),%al
  801aa1:	84 c0                	test   %al,%al
  801aa3:	74 18                	je     801abd <strsplit+0x52>
  801aa5:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa8:	8a 00                	mov    (%eax),%al
  801aaa:	0f be c0             	movsbl %al,%eax
  801aad:	50                   	push   %eax
  801aae:	ff 75 0c             	pushl  0xc(%ebp)
  801ab1:	e8 83 fa ff ff       	call   801539 <strchr>
  801ab6:	83 c4 08             	add    $0x8,%esp
  801ab9:	85 c0                	test   %eax,%eax
  801abb:	75 d3                	jne    801a90 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801abd:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac0:	8a 00                	mov    (%eax),%al
  801ac2:	84 c0                	test   %al,%al
  801ac4:	74 5a                	je     801b20 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801ac6:	8b 45 14             	mov    0x14(%ebp),%eax
  801ac9:	8b 00                	mov    (%eax),%eax
  801acb:	83 f8 0f             	cmp    $0xf,%eax
  801ace:	75 07                	jne    801ad7 <strsplit+0x6c>
		{
			return 0;
  801ad0:	b8 00 00 00 00       	mov    $0x0,%eax
  801ad5:	eb 66                	jmp    801b3d <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801ad7:	8b 45 14             	mov    0x14(%ebp),%eax
  801ada:	8b 00                	mov    (%eax),%eax
  801adc:	8d 48 01             	lea    0x1(%eax),%ecx
  801adf:	8b 55 14             	mov    0x14(%ebp),%edx
  801ae2:	89 0a                	mov    %ecx,(%edx)
  801ae4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801aeb:	8b 45 10             	mov    0x10(%ebp),%eax
  801aee:	01 c2                	add    %eax,%edx
  801af0:	8b 45 08             	mov    0x8(%ebp),%eax
  801af3:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801af5:	eb 03                	jmp    801afa <strsplit+0x8f>
			string++;
  801af7:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801afa:	8b 45 08             	mov    0x8(%ebp),%eax
  801afd:	8a 00                	mov    (%eax),%al
  801aff:	84 c0                	test   %al,%al
  801b01:	74 8b                	je     801a8e <strsplit+0x23>
  801b03:	8b 45 08             	mov    0x8(%ebp),%eax
  801b06:	8a 00                	mov    (%eax),%al
  801b08:	0f be c0             	movsbl %al,%eax
  801b0b:	50                   	push   %eax
  801b0c:	ff 75 0c             	pushl  0xc(%ebp)
  801b0f:	e8 25 fa ff ff       	call   801539 <strchr>
  801b14:	83 c4 08             	add    $0x8,%esp
  801b17:	85 c0                	test   %eax,%eax
  801b19:	74 dc                	je     801af7 <strsplit+0x8c>
			string++;
	}
  801b1b:	e9 6e ff ff ff       	jmp    801a8e <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801b20:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801b21:	8b 45 14             	mov    0x14(%ebp),%eax
  801b24:	8b 00                	mov    (%eax),%eax
  801b26:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b2d:	8b 45 10             	mov    0x10(%ebp),%eax
  801b30:	01 d0                	add    %edx,%eax
  801b32:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801b38:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801b3d:	c9                   	leave  
  801b3e:	c3                   	ret    

00801b3f <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801b3f:	55                   	push   %ebp
  801b40:	89 e5                	mov    %esp,%ebp
  801b42:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801b45:	8b 45 08             	mov    0x8(%ebp),%eax
  801b48:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801b4b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b52:	eb 4a                	jmp    801b9e <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801b54:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b57:	8b 45 08             	mov    0x8(%ebp),%eax
  801b5a:	01 c2                	add    %eax,%edx
  801b5c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b5f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b62:	01 c8                	add    %ecx,%eax
  801b64:	8a 00                	mov    (%eax),%al
  801b66:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b68:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b6b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b6e:	01 d0                	add    %edx,%eax
  801b70:	8a 00                	mov    (%eax),%al
  801b72:	3c 40                	cmp    $0x40,%al
  801b74:	7e 25                	jle    801b9b <str2lower+0x5c>
  801b76:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b79:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b7c:	01 d0                	add    %edx,%eax
  801b7e:	8a 00                	mov    (%eax),%al
  801b80:	3c 5a                	cmp    $0x5a,%al
  801b82:	7f 17                	jg     801b9b <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b84:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b87:	8b 45 08             	mov    0x8(%ebp),%eax
  801b8a:	01 d0                	add    %edx,%eax
  801b8c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b8f:	8b 55 08             	mov    0x8(%ebp),%edx
  801b92:	01 ca                	add    %ecx,%edx
  801b94:	8a 12                	mov    (%edx),%dl
  801b96:	83 c2 20             	add    $0x20,%edx
  801b99:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b9b:	ff 45 fc             	incl   -0x4(%ebp)
  801b9e:	ff 75 0c             	pushl  0xc(%ebp)
  801ba1:	e8 01 f8 ff ff       	call   8013a7 <strlen>
  801ba6:	83 c4 04             	add    $0x4,%esp
  801ba9:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801bac:	7f a6                	jg     801b54 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801bae:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801bb1:	c9                   	leave  
  801bb2:	c3                   	ret    

00801bb3 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801bb3:	55                   	push   %ebp
  801bb4:	89 e5                	mov    %esp,%ebp
  801bb6:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801bb9:	a1 08 50 80 00       	mov    0x805008,%eax
  801bbe:	85 c0                	test   %eax,%eax
  801bc0:	74 2d                	je     801bef <uheap_init+0x3c>
	{
		buddy_init();
  801bc2:	e8 bc 11 00 00       	call   802d83 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801bc7:	e8 66 10 00 00       	call   802c32 <sys_get_uheap_strategy>
  801bcc:	a3 48 50 90 00       	mov    %eax,0x905048
		uheapPageAllocStart = USER_HEAP_START;
  801bd1:	c7 05 20 51 90 00 00 	movl   $0x80000000,0x905120
  801bd8:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801bdb:	c7 05 4c 50 90 00 00 	movl   $0x80000000,0x90504c
  801be2:	00 00 80 
		__firstTimeFlag = 0;
  801be5:	c7 05 08 50 80 00 00 	movl   $0x0,0x805008
  801bec:	00 00 00 
	}
}
  801bef:	90                   	nop
  801bf0:	c9                   	leave  
  801bf1:	c3                   	ret    

00801bf2 <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  801bf2:	55                   	push   %ebp
  801bf3:	89 e5                	mov    %esp,%ebp
  801bf5:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  801bf8:	83 ec 0c             	sub    $0xc,%esp
  801bfb:	68 00 10 00 00       	push   $0x1000
  801c00:	e8 67 00 00 00       	call   801c6c <malloc>
  801c05:	83 c4 10             	add    $0x10,%esp
  801c08:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  801c0b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801c0f:	75 07                	jne    801c18 <create_buddy_space+0x26>
  801c11:	b8 00 00 00 00       	mov    $0x0,%eax
  801c16:	eb 1f                	jmp    801c37 <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801c18:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c1b:	05 00 00 00 80       	add    $0x80000000,%eax
  801c20:	c1 e8 0c             	shr    $0xc,%eax
  801c23:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  801c26:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c29:	c7 04 85 40 50 88 00 	movl   $0x3,0x885040(,%eax,4)
  801c30:	03 00 00 00 
	return va;
  801c34:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801c37:	c9                   	leave  
  801c38:	c3                   	ret    

00801c39 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  801c39:	55                   	push   %ebp
  801c3a:	89 e5                	mov    %esp,%ebp
  801c3c:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801c3f:	8b 45 08             	mov    0x8(%ebp),%eax
  801c42:	05 00 00 00 80       	add    $0x80000000,%eax
  801c47:	c1 e8 0c             	shr    $0xc,%eax
  801c4a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  801c4d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c50:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801c57:	01 00 00 00 
	free(va);
  801c5b:	83 ec 0c             	sub    $0xc,%esp
  801c5e:	ff 75 08             	pushl  0x8(%ebp)
  801c61:	e8 c2 01 00 00       	call   801e28 <free>
  801c66:	83 c4 10             	add    $0x10,%esp

}
  801c69:	90                   	nop
  801c6a:	c9                   	leave  
  801c6b:	c3                   	ret    

00801c6c <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  801c6c:	55                   	push   %ebp
  801c6d:	89 e5                	mov    %esp,%ebp
  801c6f:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c72:	e8 3c ff ff ff       	call   801bb3 <uheap_init>
	if (size == 0) return NULL ;
  801c77:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c7b:	75 0a                	jne    801c87 <malloc+0x1b>
  801c7d:	b8 00 00 00 00       	mov    $0x0,%eax
  801c82:	e9 9f 01 00 00       	jmp    801e26 <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801c87:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801c8e:	77 13                	ja     801ca3 <malloc+0x37>
  801c90:	83 ec 0c             	sub    $0xc,%esp
  801c93:	ff 75 08             	pushl  0x8(%ebp)
  801c96:	e8 a3 11 00 00       	call   802e3e <alloc_block>
  801c9b:	83 c4 10             	add    $0x10,%esp
  801c9e:	e9 83 01 00 00       	jmp    801e26 <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  801ca3:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  801caa:	8b 55 08             	mov    0x8(%ebp),%edx
  801cad:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801cb0:	01 d0                	add    %edx,%eax
  801cb2:	48                   	dec    %eax
  801cb3:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801cb6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cb9:	ba 00 00 00 00       	mov    $0x0,%edx
  801cbe:	f7 75 e4             	divl   -0x1c(%ebp)
  801cc1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cc4:	29 d0                	sub    %edx,%eax
  801cc6:	c1 e8 0c             	shr    $0xc,%eax
  801cc9:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  801ccc:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801cd1:	05 00 00 00 80       	add    $0x80000000,%eax
  801cd6:	c1 e8 0c             	shr    $0xc,%eax
  801cd9:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  801cdc:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  801ce3:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  801cea:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  801cf1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  801cf8:	eb 64                	jmp    801d5e <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  801cfa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cfd:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801d04:	83 f8 02             	cmp    $0x2,%eax
  801d07:	75 48                	jne    801d51 <malloc+0xe5>
			if (areaSize[i] ==needed) {
  801d09:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d0c:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801d13:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801d16:	75 08                	jne    801d20 <malloc+0xb4>
				start=i;
  801d18:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d1b:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  801d1e:	eb 46                	jmp    801d66 <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  801d20:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d23:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801d2a:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801d2d:	76 22                	jbe    801d51 <malloc+0xe5>
  801d2f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d32:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801d39:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801d3c:	76 13                	jbe    801d51 <malloc+0xe5>
				worstIndex = i;
  801d3e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d41:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  801d44:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d47:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801d4e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  801d51:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d54:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801d5b:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  801d5e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d61:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  801d64:	72 94                	jb     801cfa <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  801d66:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801d6a:	75 36                	jne    801da2 <malloc+0x136>
  801d6c:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801d70:	74 30                	je     801da2 <malloc+0x136>
		start = worstIndex;
  801d72:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d75:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  801d78:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d7b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d7e:	01 c2                	add    %eax,%edx
  801d80:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d83:	2b 45 dc             	sub    -0x24(%ebp),%eax
  801d86:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  801d8d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d90:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d93:	01 d0                	add    %edx,%eax
  801d95:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801d9c:	02 00 00 00 
  801da0:	eb 43                	jmp    801de5 <malloc+0x179>

	else if (start ==NO_AREA){
  801da2:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801da6:	75 3d                	jne    801de5 <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  801da8:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801dad:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801db2:	29 c2                	sub    %eax,%edx
  801db4:	89 d0                	mov    %edx,%eax
  801db6:	c1 e8 0c             	shr    $0xc,%eax
  801db9:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  801dbc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801dbf:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801dc2:	76 07                	jbe    801dcb <malloc+0x15f>
  801dc4:	b8 00 00 00 00       	mov    $0x0,%eax
  801dc9:	eb 5b                	jmp    801e26 <malloc+0x1ba>

		start=usedPages;
  801dcb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801dce:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  801dd1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801dd4:	c1 e0 0c             	shl    $0xc,%eax
  801dd7:	89 c2                	mov    %eax,%edx
  801dd9:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801dde:	01 d0                	add    %edx,%eax
  801de0:	a3 4c 50 90 00       	mov    %eax,0x90504c

	areaSize[start]= needed;
  801de5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801de8:	8b 55 dc             	mov    -0x24(%ebp),%edx
  801deb:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[start]= AREA_USED;
  801df2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801df5:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801dfc:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  801e00:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e03:	05 00 00 08 00       	add    $0x80000,%eax
  801e08:	c1 e0 0c             	shl    $0xc,%eax
  801e0b:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  801e0e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e11:	c1 e0 0c             	shl    $0xc,%eax
  801e14:	83 ec 08             	sub    $0x8,%esp
  801e17:	50                   	push   %eax
  801e18:	ff 75 d0             	pushl  -0x30(%ebp)
  801e1b:	e8 47 0f 00 00       	call   802d67 <sys_allocate_user_mem>
  801e20:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  801e23:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  801e26:	c9                   	leave  
  801e27:	c3                   	ret    

00801e28 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  801e28:	55                   	push   %ebp
  801e29:	89 e5                	mov    %esp,%ebp
  801e2b:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801e2e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801e32:	0f 84 ea 01 00 00    	je     802022 <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  801e38:	8b 45 08             	mov    0x8(%ebp),%eax
  801e3b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  801e3e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e41:	85 c0                	test   %eax,%eax
  801e43:	79 0a                	jns    801e4f <free+0x27>
  801e45:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801e4a:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801e4d:	72 17                	jb     801e66 <free+0x3e>
  801e4f:	83 ec 04             	sub    $0x4,%esp
  801e52:	68 68 41 80 00       	push   $0x804168
  801e57:	68 86 00 00 00       	push   $0x86
  801e5c:	68 7f 41 80 00       	push   $0x80417f
  801e61:	e8 9a eb ff ff       	call   800a00 <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  801e66:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e69:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801e6c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e6f:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801e74:	05 00 00 00 80       	add    $0x80000000,%eax
  801e79:	c1 e8 0c             	shr    $0xc,%eax
  801e7c:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  801e7f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e82:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801e89:	83 f8 03             	cmp    $0x3,%eax
  801e8c:	75 13                	jne    801ea1 <free+0x79>
		free_block(virtual_address);
  801e8e:	83 ec 0c             	sub    $0xc,%esp
  801e91:	ff 75 08             	pushl  0x8(%ebp)
  801e94:	e8 0b 13 00 00       	call   8031a4 <free_block>
  801e99:	83 c4 10             	add    $0x10,%esp
		return;}
  801e9c:	e9 82 01 00 00       	jmp    802023 <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  801ea1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801ea4:	25 ff 0f 00 00       	and    $0xfff,%eax
  801ea9:	85 c0                	test   %eax,%eax
  801eab:	75 0f                	jne    801ebc <free+0x94>
  801ead:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eb0:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801eb7:	83 f8 01             	cmp    $0x1,%eax
  801eba:	74 17                	je     801ed3 <free+0xab>
  801ebc:	83 ec 04             	sub    $0x4,%esp
  801ebf:	68 68 41 80 00       	push   $0x804168
  801ec4:	68 8e 00 00 00       	push   $0x8e
  801ec9:	68 7f 41 80 00       	push   $0x80417f
  801ece:	e8 2d eb ff ff       	call   800a00 <_panic>

	uint32 n =areaSize[index];
  801ed3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ed6:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801edd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  801ee0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ee3:	c1 e0 0c             	shl    $0xc,%eax
  801ee6:	83 ec 08             	sub    $0x8,%esp
  801ee9:	50                   	push   %eax
  801eea:	ff 75 e4             	pushl  -0x1c(%ebp)
  801eed:	e8 59 0e 00 00       	call   802d4b <sys_free_user_mem>
  801ef2:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  801ef5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ef8:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801eff:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  801f03:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801f08:	05 00 00 00 80       	add    $0x80000000,%eax
  801f0d:	c1 e8 0c             	shr    $0xc,%eax
  801f10:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  801f13:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801f16:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f19:	01 d0                	add    %edx,%eax
  801f1b:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  801f1e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f21:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801f24:	73 45                	jae    801f6b <free+0x143>
  801f26:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f29:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801f30:	83 f8 02             	cmp    $0x2,%eax
  801f33:	75 36                	jne    801f6b <free+0x143>
		n +=areaSize[next];
  801f35:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f38:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f3f:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  801f42:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f45:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801f4c:	00 00 00 00 
		areaState[next] =AREA_NONE;
  801f50:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f53:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801f5a:	00 00 00 00 
		areaSize[index] =n;}
  801f5e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f61:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801f64:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)

	uint32 prev =NO_AREA;
  801f6b:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  801f72:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  801f79:	eb 13                	jmp    801f8e <free+0x166>
		prev =i;
  801f7b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f7e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  801f81:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f84:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f8b:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  801f8e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f91:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801f94:	72 e5                	jb     801f7b <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  801f96:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  801f9a:	74 4b                	je     801fe7 <free+0x1bf>
  801f9c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f9f:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801fa6:	83 f8 02             	cmp    $0x2,%eax
  801fa9:	75 3c                	jne    801fe7 <free+0x1bf>
		n +=areaSize[prev];
  801fab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fae:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801fb5:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  801fb8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fbb:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801fc2:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801fc6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fc9:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801fd0:	00 00 00 00 
		areaSize[prev] =n;
  801fd4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fd7:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801fda:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		index = prev;}
  801fe1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fe4:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  801fe7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801fea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fed:	01 d0                	add    %edx,%eax
  801fef:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801ff2:	75 2f                	jne    802023 <free+0x1fb>
		areaSize[index] =0;
  801ff4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ff7:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801ffe:	00 00 00 00 
		areaState[index] =AREA_NONE;
  802002:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802005:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80200c:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  802010:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802013:	05 00 00 08 00       	add    $0x80000,%eax
  802018:	c1 e0 0c             	shl    $0xc,%eax
  80201b:	a3 4c 50 90 00       	mov    %eax,0x90504c
  802020:	eb 01                	jmp    802023 <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  802022:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  802023:	c9                   	leave  
  802024:	c3                   	ret    

00802025 <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  802025:	55                   	push   %ebp
  802026:	89 e5                	mov    %esp,%ebp
  802028:	83 ec 58             	sub    $0x58,%esp
  80202b:	8b 45 10             	mov    0x10(%ebp),%eax
  80202e:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802031:	e8 7d fb ff ff       	call   801bb3 <uheap_init>
	if (size == 0) return NULL ;
  802036:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80203a:	75 0a                	jne    802046 <smalloc+0x21>
  80203c:	b8 00 00 00 00       	mov    $0x0,%eax
  802041:	e9 e4 02 00 00       	jmp    80232a <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  802046:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80204a:	75 0a                	jne    802056 <smalloc+0x31>
  80204c:	b8 00 00 00 00       	mov    $0x0,%eax
  802051:	e9 d4 02 00 00       	jmp    80232a <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  802056:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  80205d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802060:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802063:	01 d0                	add    %edx,%eax
  802065:	48                   	dec    %eax
  802066:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  802069:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80206c:	ba 00 00 00 00       	mov    $0x0,%edx
  802071:	f7 75 d8             	divl   -0x28(%ebp)
  802074:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802077:	29 d0                	sub    %edx,%eax
  802079:	c1 e8 0c             	shr    $0xc,%eax
  80207c:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  80207f:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802084:	05 00 00 00 80       	add    $0x80000000,%eax
  802089:	c1 e8 0c             	shr    $0xc,%eax
  80208c:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  80208f:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  802096:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  80209d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  8020a4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  8020ab:	eb 64                	jmp    802111 <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  8020ad:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020b0:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8020b7:	83 f8 02             	cmp    $0x2,%eax
  8020ba:	75 48                	jne    802104 <smalloc+0xdf>
		if (areaSize[i] == need){
  8020bc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020bf:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8020c6:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8020c9:	75 08                	jne    8020d3 <smalloc+0xae>
		 bgin = i;
  8020cb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020ce:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  8020d1:	eb 46                	jmp    802119 <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  8020d3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020d6:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8020dd:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8020e0:	76 22                	jbe    802104 <smalloc+0xdf>
  8020e2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020e5:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8020ec:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8020ef:	76 13                	jbe    802104 <smalloc+0xdf>
				gindex=i;
  8020f1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020f4:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  8020f7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020fa:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802101:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  802104:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802107:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80210e:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  802111:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802114:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802117:	72 94                	jb     8020ad <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  802119:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80211d:	75 36                	jne    802155 <smalloc+0x130>
  80211f:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  802123:	74 30                	je     802155 <smalloc+0x130>
		bgin = gindex;
  802125:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802128:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  80212b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80212e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802131:	01 c2                	add    %eax,%edx
  802133:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802136:	2b 45 d0             	sub    -0x30(%ebp),%eax
  802139:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  802140:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802143:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802146:	01 d0                	add    %edx,%eax
  802148:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  80214f:	02 00 00 00 
  802153:	eb 46                	jmp    80219b <smalloc+0x176>
	else if (bgin==NO_AREA) {
  802155:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802159:	75 40                	jne    80219b <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  80215b:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802160:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802165:	29 c2                	sub    %eax,%edx
  802167:	89 d0                	mov    %edx,%eax
  802169:	c1 e8 0c             	shr    $0xc,%eax
  80216c:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  80216f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802172:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802175:	76 0a                	jbe    802181 <smalloc+0x15c>
  802177:	b8 00 00 00 00       	mov    $0x0,%eax
  80217c:	e9 a9 01 00 00       	jmp    80232a <smalloc+0x305>
	bgin = uPag;
  802181:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802184:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  802187:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80218a:	c1 e0 0c             	shl    $0xc,%eax
  80218d:	89 c2                	mov    %eax,%edx
  80218f:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802194:	01 d0                	add    %edx,%eax
  802196:	a3 4c 50 90 00       	mov    %eax,0x90504c
}
	areaSize[bgin]=need;
  80219b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80219e:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8021a1:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin]=AREA_USED;
  8021a8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021ab:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  8021b2:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  8021b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021b9:	05 00 00 08 00       	add    $0x80000,%eax
  8021be:	c1 e0 0c             	shl    $0xc,%eax
  8021c1:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  8021c4:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8021c7:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  8021cb:	52                   	push   %edx
  8021cc:	50                   	push   %eax
  8021cd:	ff 75 0c             	pushl  0xc(%ebp)
  8021d0:	ff 75 08             	pushl  0x8(%ebp)
  8021d3:	e8 2f 08 00 00       	call   802a07 <sys_create_shared_object>
  8021d8:	83 c4 10             	add    $0x10,%esp
  8021db:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  8021de:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8021e2:	0f 89 3f 01 00 00    	jns    802327 <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  8021e8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021eb:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8021f2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  8021f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021f8:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8021ff:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802203:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802208:	05 00 00 00 80       	add    $0x80000000,%eax
  80220d:	c1 e8 0c             	shr    $0xc,%eax
  802210:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  802213:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802216:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802219:	01 d0                	add    %edx,%eax
  80221b:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  80221e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802221:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802224:	73 45                	jae    80226b <smalloc+0x246>
  802226:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802229:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802230:	83 f8 02             	cmp    $0x2,%eax
  802233:	75 36                	jne    80226b <smalloc+0x246>
				n +=areaSize[next];
  802235:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802238:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80223f:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  802242:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802245:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  80224c:	00 00 00 00 
				areaState[next] = AREA_NONE;
  802250:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802253:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80225a:	00 00 00 00 
                areaSize[bgin] = n; }
  80225e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802261:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802264:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			    uint32 pre = NO_AREA;
  80226b:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  802272:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  802279:	eb 13                	jmp    80228e <smalloc+0x269>
				pre = scann;
  80227b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80227e:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  802281:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802284:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80228b:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  80228e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802291:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802294:	72 e5                	jb     80227b <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  802296:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  80229a:	74 4b                	je     8022e7 <smalloc+0x2c2>
  80229c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80229f:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8022a6:	83 f8 02             	cmp    $0x2,%eax
  8022a9:	75 3c                	jne    8022e7 <smalloc+0x2c2>
				n+=areaSize[pre];
  8022ab:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022ae:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8022b5:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  8022b8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022bb:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8022c2:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  8022c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022c9:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8022d0:	00 00 00 00 
				areaSize[pre] = n;
  8022d4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022d7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8022da:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
				bgin = pre;
  8022e1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022e4:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  8022e7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8022ea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8022ed:	01 d0                	add    %edx,%eax
  8022ef:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8022f2:	75 2c                	jne    802320 <smalloc+0x2fb>
				areaSize[bgin]= 0;
  8022f4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022f7:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8022fe:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  802302:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802305:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80230c:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  802310:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802313:	05 00 00 08 00       	add    $0x80000,%eax
  802318:	c1 e0 0c             	shl    $0xc,%eax
  80231b:	a3 4c 50 90 00       	mov    %eax,0x90504c
			return NULL; }
  802320:	b8 00 00 00 00       	mov    $0x0,%eax
  802325:	eb 03                	jmp    80232a <smalloc+0x305>
	return (void*)address;
  802327:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  80232a:	c9                   	leave  
  80232b:	c3                   	ret    

0080232c <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  80232c:	55                   	push   %ebp
  80232d:	89 e5                	mov    %esp,%ebp
  80232f:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802332:	e8 7c f8 ff ff       	call   801bb3 <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  802337:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80233b:	75 0a                	jne    802347 <sget+0x1b>
  80233d:	b8 00 00 00 00       	mov    $0x0,%eax
  802342:	e9 08 03 00 00       	jmp    80264f <sget+0x323>
	int size = 0;
  802347:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  80234e:	8b 45 08             	mov    0x8(%ebp),%eax
  802351:	83 ec 04             	sub    $0x4,%esp
  802354:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  802357:	52                   	push   %edx
  802358:	ff 75 0c             	pushl  0xc(%ebp)
  80235b:	50                   	push   %eax
  80235c:	e8 d0 06 00 00       	call   802a31 <sys_get_share_info>
  802361:	83 c4 10             	add    $0x10,%esp
  802364:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  802367:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80236b:	78 07                	js     802374 <sget+0x48>
  80236d:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  802370:	85 c0                	test   %eax,%eax
  802372:	7f 0a                	jg     80237e <sget+0x52>
  802374:	b8 00 00 00 00       	mov    $0x0,%eax
  802379:	e9 d1 02 00 00       	jmp    80264f <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  80237e:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  802385:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  802388:	89 c2                	mov    %eax,%edx
  80238a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80238d:	01 d0                	add    %edx,%eax
  80238f:	48                   	dec    %eax
  802390:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802393:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802396:	ba 00 00 00 00       	mov    $0x0,%edx
  80239b:	f7 75 d4             	divl   -0x2c(%ebp)
  80239e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8023a1:	29 d0                	sub    %edx,%eax
  8023a3:	c1 e8 0c             	shr    $0xc,%eax
  8023a6:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8023a9:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8023ae:	05 00 00 00 80       	add    $0x80000000,%eax
  8023b3:	c1 e8 0c             	shr    $0xc,%eax
  8023b6:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  8023b9:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  8023c0:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  8023c7:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  8023ce:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  8023d5:	eb 64                	jmp    80243b <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  8023d7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023da:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8023e1:	83 f8 02             	cmp    $0x2,%eax
  8023e4:	75 48                	jne    80242e <sget+0x102>
		if (areaSize[i]==need) {
  8023e6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023e9:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8023f0:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8023f3:	75 08                	jne    8023fd <sget+0xd1>
			bgin =i;
  8023f5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023f8:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  8023fb:	eb 46                	jmp    802443 <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  8023fd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802400:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802407:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80240a:	76 22                	jbe    80242e <sget+0x102>
  80240c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80240f:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802416:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802419:	76 13                	jbe    80242e <sget+0x102>
			gindex = i;
  80241b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80241e:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  802421:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802424:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80242b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  80242e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802431:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802438:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  80243b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80243e:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802441:	72 94                	jb     8023d7 <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  802443:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802447:	75 36                	jne    80247f <sget+0x153>
  802449:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  80244d:	74 30                	je     80247f <sget+0x153>
	 bgin = gindex;
  80244f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802452:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  802455:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802458:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80245b:	01 c2                	add    %eax,%edx
  80245d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802460:	2b 45 cc             	sub    -0x34(%ebp),%eax
  802463:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  80246a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80246d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802470:	01 d0                	add    %edx,%eax
  802472:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802479:	02 00 00 00 
  80247d:	eb 46                	jmp    8024c5 <sget+0x199>
  80247f:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802483:	75 40                	jne    8024c5 <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  802485:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80248a:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80248f:	29 c2                	sub    %eax,%edx
  802491:	89 d0                	mov    %edx,%eax
  802493:	c1 e8 0c             	shr    $0xc,%eax
  802496:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  802499:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80249c:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  80249f:	76 0a                	jbe    8024ab <sget+0x17f>
  8024a1:	b8 00 00 00 00       	mov    $0x0,%eax
  8024a6:	e9 a4 01 00 00       	jmp    80264f <sget+0x323>
		bgin = usPag;
  8024ab:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024ae:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  8024b1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024b4:	c1 e0 0c             	shl    $0xc,%eax
  8024b7:	89 c2                	mov    %eax,%edx
  8024b9:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8024be:	01 d0                	add    %edx,%eax
  8024c0:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
	areaSize[bgin] = need;
  8024c5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024c8:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8024cb:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin] = AREA_USED;
  8024d2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024d5:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  8024dc:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  8024e0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024e3:	05 00 00 08 00       	add    $0x80000,%eax
  8024e8:	c1 e0 0c             	shl    $0xc,%eax
  8024eb:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  8024ee:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8024f1:	83 ec 08             	sub    $0x8,%esp
  8024f4:	50                   	push   %eax
  8024f5:	ff 75 d8             	pushl  -0x28(%ebp)
  8024f8:	e8 52 05 00 00       	call   802a4f <sys_get_shared_object>
  8024fd:	83 c4 10             	add    $0x10,%esp
  802500:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  802503:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802507:	0f 89 3f 01 00 00    	jns    80264c <sget+0x320>
		uint32 n = areaSize[bgin];
  80250d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802510:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802517:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  80251a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80251d:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802524:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802528:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80252d:	05 00 00 00 80       	add    $0x80000000,%eax
  802532:	c1 e8 0c             	shr    $0xc,%eax
  802535:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  802538:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80253b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80253e:	01 d0                	add    %edx,%eax
  802540:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  802543:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802546:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802549:	73 45                	jae    802590 <sget+0x264>
  80254b:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80254e:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802555:	83 f8 02             	cmp    $0x2,%eax
  802558:	75 36                	jne    802590 <sget+0x264>
		n += areaSize[next];
  80255a:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80255d:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802564:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  802567:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80256a:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802571:	00 00 00 00 
			areaState[next] = AREA_NONE;
  802575:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802578:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80257f:	00 00 00 00 
			areaSize[bgin] = n;}
  802583:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802586:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802589:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		uint32 pre = NO_AREA;
  802590:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  802597:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  80259e:	eb 13                	jmp    8025b3 <sget+0x287>
			 pre=scann;
  8025a0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8025a3:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  8025a6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8025a9:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8025b0:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  8025b3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8025b6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8025b9:	72 e5                	jb     8025a0 <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  8025bb:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  8025bf:	74 4b                	je     80260c <sget+0x2e0>
  8025c1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025c4:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8025cb:	83 f8 02             	cmp    $0x2,%eax
  8025ce:	75 3c                	jne    80260c <sget+0x2e0>
			n += areaSize[pre];
  8025d0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025d3:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8025da:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  8025dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025e0:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8025e7:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  8025eb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025ee:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8025f5:	00 00 00 00 
			areaSize[pre]=n;
  8025f9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025fc:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8025ff:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			bgin = pre;}
  802606:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802609:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  80260c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80260f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802612:	01 d0                	add    %edx,%eax
  802614:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802617:	75 2c                	jne    802645 <sget+0x319>
			areaSize[bgin] = 0;
  802619:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80261c:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802623:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  802627:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80262a:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802631:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  802635:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802638:	05 00 00 08 00       	add    $0x80000,%eax
  80263d:	c1 e0 0c             	shl    $0xc,%eax
  802640:	a3 4c 50 90 00       	mov    %eax,0x90504c
		return NULL;
  802645:	b8 00 00 00 00       	mov    $0x0,%eax
  80264a:	eb 03                	jmp    80264f <sget+0x323>
	}
	    return (void*)address;
  80264c:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  80264f:	c9                   	leave  
  802650:	c3                   	ret    

00802651 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802651:	55                   	push   %ebp
  802652:	89 e5                	mov    %esp,%ebp
  802654:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  802657:	8b 45 08             	mov    0x8(%ebp),%eax
  80265a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  80265d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802660:	85 c0                	test   %eax,%eax
  802662:	79 16                	jns    80267a <sfree+0x29>
  802664:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802669:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  80266c:	73 0c                	jae    80267a <sfree+0x29>
  80266e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802671:	25 ff 0f 00 00       	and    $0xfff,%eax
  802676:	85 c0                	test   %eax,%eax
  802678:	74 17                	je     802691 <sfree+0x40>
  80267a:	83 ec 04             	sub    $0x4,%esp
  80267d:	68 8b 41 80 00       	push   $0x80418b
  802682:	68 4e 01 00 00       	push   $0x14e
  802687:	68 7f 41 80 00       	push   $0x80417f
  80268c:	e8 6f e3 ff ff       	call   800a00 <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  802691:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802694:	05 00 00 00 80       	add    $0x80000000,%eax
  802699:	c1 e8 0c             	shr    $0xc,%eax
  80269c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  80269f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026a2:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8026a9:	83 f8 01             	cmp    $0x1,%eax
  8026ac:	74 17                	je     8026c5 <sfree+0x74>
  8026ae:	83 ec 04             	sub    $0x4,%esp
  8026b1:	68 8b 41 80 00       	push   $0x80418b
  8026b6:	68 50 01 00 00       	push   $0x150
  8026bb:	68 7f 41 80 00       	push   $0x80417f
  8026c0:	e8 3b e3 ff ff       	call   800a00 <_panic>
	sys_delete_shared_object(0, virtual_address);
  8026c5:	83 ec 08             	sub    $0x8,%esp
  8026c8:	ff 75 08             	pushl  0x8(%ebp)
  8026cb:	6a 00                	push   $0x0
  8026cd:	e8 9a 03 00 00       	call   802a6c <sys_delete_shared_object>
  8026d2:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  8026d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026d8:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8026df:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  8026e2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026e5:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8026ec:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8026f0:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8026f5:	05 00 00 00 80       	add    $0x80000000,%eax
  8026fa:	c1 e8 0c             	shr    $0xc,%eax
  8026fd:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  802700:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802703:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802706:	01 d0                	add    %edx,%eax
  802708:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  80270b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80270e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802711:	73 45                	jae    802758 <sfree+0x107>
  802713:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802716:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80271d:	83 f8 02             	cmp    $0x2,%eax
  802720:	75 36                	jne    802758 <sfree+0x107>
			n += areaSize[next];
  802722:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802725:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80272c:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  80272f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802732:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802739:	00 00 00 00 
			areaState[next] = AREA_NONE;
  80273d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802740:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802747:	00 00 00 00 
			areaSize[start] = n;
  80274b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80274e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802751:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  802758:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  80275f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  802766:	eb 13                	jmp    80277b <sfree+0x12a>
		prev = k;
  802768:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80276b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  80276e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802771:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802778:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  80277b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80277e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802781:	72 e5                	jb     802768 <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  802783:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  802787:	74 4b                	je     8027d4 <sfree+0x183>
  802789:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80278c:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802793:	83 f8 02             	cmp    $0x2,%eax
  802796:	75 3c                	jne    8027d4 <sfree+0x183>
		n += areaSize[prev];
  802798:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80279b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8027a2:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  8027a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027a8:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8027af:	00 00 00 00 
		areaState[start] = AREA_NONE;
  8027b3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027b6:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8027bd:	00 00 00 00 
		areaSize[prev] = n;
  8027c1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027c4:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8027c7:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		start = prev;
  8027ce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027d1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  8027d4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027da:	01 d0                	add    %edx,%eax
  8027dc:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8027df:	75 2c                	jne    80280d <sfree+0x1bc>
		areaSize[start] = 0;
  8027e1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027e4:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8027eb:	00 00 00 00 
		areaState[start] = AREA_NONE;
  8027ef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027f2:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8027f9:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  8027fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802800:	05 00 00 08 00       	add    $0x80000,%eax
  802805:	c1 e0 0c             	shl    $0xc,%eax
  802808:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
}
  80280d:	90                   	nop
  80280e:	c9                   	leave  
  80280f:	c3                   	ret    

00802810 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802810:	55                   	push   %ebp
  802811:	89 e5                	mov    %esp,%ebp
  802813:	57                   	push   %edi
  802814:	56                   	push   %esi
  802815:	53                   	push   %ebx
  802816:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802819:	8b 45 08             	mov    0x8(%ebp),%eax
  80281c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80281f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802822:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802825:	8b 7d 18             	mov    0x18(%ebp),%edi
  802828:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80282b:	cd 30                	int    $0x30
  80282d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802830:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802833:	83 c4 10             	add    $0x10,%esp
  802836:	5b                   	pop    %ebx
  802837:	5e                   	pop    %esi
  802838:	5f                   	pop    %edi
  802839:	5d                   	pop    %ebp
  80283a:	c3                   	ret    

0080283b <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80283b:	55                   	push   %ebp
  80283c:	89 e5                	mov    %esp,%ebp
  80283e:	83 ec 04             	sub    $0x4,%esp
  802841:	8b 45 10             	mov    0x10(%ebp),%eax
  802844:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802847:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80284a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80284e:	8b 45 08             	mov    0x8(%ebp),%eax
  802851:	6a 00                	push   $0x0
  802853:	51                   	push   %ecx
  802854:	52                   	push   %edx
  802855:	ff 75 0c             	pushl  0xc(%ebp)
  802858:	50                   	push   %eax
  802859:	6a 00                	push   $0x0
  80285b:	e8 b0 ff ff ff       	call   802810 <syscall>
  802860:	83 c4 18             	add    $0x18,%esp
}
  802863:	90                   	nop
  802864:	c9                   	leave  
  802865:	c3                   	ret    

00802866 <sys_cgetc>:

int
sys_cgetc(void)
{
  802866:	55                   	push   %ebp
  802867:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802869:	6a 00                	push   $0x0
  80286b:	6a 00                	push   $0x0
  80286d:	6a 00                	push   $0x0
  80286f:	6a 00                	push   $0x0
  802871:	6a 00                	push   $0x0
  802873:	6a 02                	push   $0x2
  802875:	e8 96 ff ff ff       	call   802810 <syscall>
  80287a:	83 c4 18             	add    $0x18,%esp
}
  80287d:	c9                   	leave  
  80287e:	c3                   	ret    

0080287f <sys_lock_cons>:

void sys_lock_cons(void)
{
  80287f:	55                   	push   %ebp
  802880:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802882:	6a 00                	push   $0x0
  802884:	6a 00                	push   $0x0
  802886:	6a 00                	push   $0x0
  802888:	6a 00                	push   $0x0
  80288a:	6a 00                	push   $0x0
  80288c:	6a 03                	push   $0x3
  80288e:	e8 7d ff ff ff       	call   802810 <syscall>
  802893:	83 c4 18             	add    $0x18,%esp
}
  802896:	90                   	nop
  802897:	c9                   	leave  
  802898:	c3                   	ret    

00802899 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802899:	55                   	push   %ebp
  80289a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80289c:	6a 00                	push   $0x0
  80289e:	6a 00                	push   $0x0
  8028a0:	6a 00                	push   $0x0
  8028a2:	6a 00                	push   $0x0
  8028a4:	6a 00                	push   $0x0
  8028a6:	6a 04                	push   $0x4
  8028a8:	e8 63 ff ff ff       	call   802810 <syscall>
  8028ad:	83 c4 18             	add    $0x18,%esp
}
  8028b0:	90                   	nop
  8028b1:	c9                   	leave  
  8028b2:	c3                   	ret    

008028b3 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8028b3:	55                   	push   %ebp
  8028b4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8028b6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8028bc:	6a 00                	push   $0x0
  8028be:	6a 00                	push   $0x0
  8028c0:	6a 00                	push   $0x0
  8028c2:	52                   	push   %edx
  8028c3:	50                   	push   %eax
  8028c4:	6a 08                	push   $0x8
  8028c6:	e8 45 ff ff ff       	call   802810 <syscall>
  8028cb:	83 c4 18             	add    $0x18,%esp
}
  8028ce:	c9                   	leave  
  8028cf:	c3                   	ret    

008028d0 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8028d0:	55                   	push   %ebp
  8028d1:	89 e5                	mov    %esp,%ebp
  8028d3:	56                   	push   %esi
  8028d4:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8028d5:	8b 75 18             	mov    0x18(%ebp),%esi
  8028d8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8028db:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8028de:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e4:	56                   	push   %esi
  8028e5:	53                   	push   %ebx
  8028e6:	51                   	push   %ecx
  8028e7:	52                   	push   %edx
  8028e8:	50                   	push   %eax
  8028e9:	6a 09                	push   $0x9
  8028eb:	e8 20 ff ff ff       	call   802810 <syscall>
  8028f0:	83 c4 18             	add    $0x18,%esp
}
  8028f3:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8028f6:	5b                   	pop    %ebx
  8028f7:	5e                   	pop    %esi
  8028f8:	5d                   	pop    %ebp
  8028f9:	c3                   	ret    

008028fa <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8028fa:	55                   	push   %ebp
  8028fb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8028fd:	6a 00                	push   $0x0
  8028ff:	6a 00                	push   $0x0
  802901:	6a 00                	push   $0x0
  802903:	6a 00                	push   $0x0
  802905:	ff 75 08             	pushl  0x8(%ebp)
  802908:	6a 0a                	push   $0xa
  80290a:	e8 01 ff ff ff       	call   802810 <syscall>
  80290f:	83 c4 18             	add    $0x18,%esp
}
  802912:	c9                   	leave  
  802913:	c3                   	ret    

00802914 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802914:	55                   	push   %ebp
  802915:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802917:	6a 00                	push   $0x0
  802919:	6a 00                	push   $0x0
  80291b:	6a 00                	push   $0x0
  80291d:	ff 75 0c             	pushl  0xc(%ebp)
  802920:	ff 75 08             	pushl  0x8(%ebp)
  802923:	6a 0b                	push   $0xb
  802925:	e8 e6 fe ff ff       	call   802810 <syscall>
  80292a:	83 c4 18             	add    $0x18,%esp
}
  80292d:	c9                   	leave  
  80292e:	c3                   	ret    

0080292f <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80292f:	55                   	push   %ebp
  802930:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802932:	6a 00                	push   $0x0
  802934:	6a 00                	push   $0x0
  802936:	6a 00                	push   $0x0
  802938:	6a 00                	push   $0x0
  80293a:	6a 00                	push   $0x0
  80293c:	6a 0c                	push   $0xc
  80293e:	e8 cd fe ff ff       	call   802810 <syscall>
  802943:	83 c4 18             	add    $0x18,%esp
}
  802946:	c9                   	leave  
  802947:	c3                   	ret    

00802948 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802948:	55                   	push   %ebp
  802949:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80294b:	6a 00                	push   $0x0
  80294d:	6a 00                	push   $0x0
  80294f:	6a 00                	push   $0x0
  802951:	6a 00                	push   $0x0
  802953:	6a 00                	push   $0x0
  802955:	6a 0d                	push   $0xd
  802957:	e8 b4 fe ff ff       	call   802810 <syscall>
  80295c:	83 c4 18             	add    $0x18,%esp
}
  80295f:	c9                   	leave  
  802960:	c3                   	ret    

00802961 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802961:	55                   	push   %ebp
  802962:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802964:	6a 00                	push   $0x0
  802966:	6a 00                	push   $0x0
  802968:	6a 00                	push   $0x0
  80296a:	6a 00                	push   $0x0
  80296c:	6a 00                	push   $0x0
  80296e:	6a 0e                	push   $0xe
  802970:	e8 9b fe ff ff       	call   802810 <syscall>
  802975:	83 c4 18             	add    $0x18,%esp
}
  802978:	c9                   	leave  
  802979:	c3                   	ret    

0080297a <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80297a:	55                   	push   %ebp
  80297b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80297d:	6a 00                	push   $0x0
  80297f:	6a 00                	push   $0x0
  802981:	6a 00                	push   $0x0
  802983:	6a 00                	push   $0x0
  802985:	6a 00                	push   $0x0
  802987:	6a 0f                	push   $0xf
  802989:	e8 82 fe ff ff       	call   802810 <syscall>
  80298e:	83 c4 18             	add    $0x18,%esp
}
  802991:	c9                   	leave  
  802992:	c3                   	ret    

00802993 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802993:	55                   	push   %ebp
  802994:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802996:	6a 00                	push   $0x0
  802998:	6a 00                	push   $0x0
  80299a:	6a 00                	push   $0x0
  80299c:	6a 00                	push   $0x0
  80299e:	ff 75 08             	pushl  0x8(%ebp)
  8029a1:	6a 10                	push   $0x10
  8029a3:	e8 68 fe ff ff       	call   802810 <syscall>
  8029a8:	83 c4 18             	add    $0x18,%esp
}
  8029ab:	c9                   	leave  
  8029ac:	c3                   	ret    

008029ad <sys_scarce_memory>:

void sys_scarce_memory()
{
  8029ad:	55                   	push   %ebp
  8029ae:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8029b0:	6a 00                	push   $0x0
  8029b2:	6a 00                	push   $0x0
  8029b4:	6a 00                	push   $0x0
  8029b6:	6a 00                	push   $0x0
  8029b8:	6a 00                	push   $0x0
  8029ba:	6a 11                	push   $0x11
  8029bc:	e8 4f fe ff ff       	call   802810 <syscall>
  8029c1:	83 c4 18             	add    $0x18,%esp
}
  8029c4:	90                   	nop
  8029c5:	c9                   	leave  
  8029c6:	c3                   	ret    

008029c7 <sys_cputc>:

void
sys_cputc(const char c)
{
  8029c7:	55                   	push   %ebp
  8029c8:	89 e5                	mov    %esp,%ebp
  8029ca:	83 ec 04             	sub    $0x4,%esp
  8029cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8029d0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8029d3:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8029d7:	6a 00                	push   $0x0
  8029d9:	6a 00                	push   $0x0
  8029db:	6a 00                	push   $0x0
  8029dd:	6a 00                	push   $0x0
  8029df:	50                   	push   %eax
  8029e0:	6a 01                	push   $0x1
  8029e2:	e8 29 fe ff ff       	call   802810 <syscall>
  8029e7:	83 c4 18             	add    $0x18,%esp
}
  8029ea:	90                   	nop
  8029eb:	c9                   	leave  
  8029ec:	c3                   	ret    

008029ed <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8029ed:	55                   	push   %ebp
  8029ee:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8029f0:	6a 00                	push   $0x0
  8029f2:	6a 00                	push   $0x0
  8029f4:	6a 00                	push   $0x0
  8029f6:	6a 00                	push   $0x0
  8029f8:	6a 00                	push   $0x0
  8029fa:	6a 14                	push   $0x14
  8029fc:	e8 0f fe ff ff       	call   802810 <syscall>
  802a01:	83 c4 18             	add    $0x18,%esp
}
  802a04:	90                   	nop
  802a05:	c9                   	leave  
  802a06:	c3                   	ret    

00802a07 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802a07:	55                   	push   %ebp
  802a08:	89 e5                	mov    %esp,%ebp
  802a0a:	83 ec 04             	sub    $0x4,%esp
  802a0d:	8b 45 10             	mov    0x10(%ebp),%eax
  802a10:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802a13:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802a16:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802a1a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a1d:	6a 00                	push   $0x0
  802a1f:	51                   	push   %ecx
  802a20:	52                   	push   %edx
  802a21:	ff 75 0c             	pushl  0xc(%ebp)
  802a24:	50                   	push   %eax
  802a25:	6a 15                	push   $0x15
  802a27:	e8 e4 fd ff ff       	call   802810 <syscall>
  802a2c:	83 c4 18             	add    $0x18,%esp
}
  802a2f:	c9                   	leave  
  802a30:	c3                   	ret    

00802a31 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802a31:	55                   	push   %ebp
  802a32:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802a34:	8b 55 10             	mov    0x10(%ebp),%edx
  802a37:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a3a:	6a 00                	push   $0x0
  802a3c:	6a 00                	push   $0x0
  802a3e:	52                   	push   %edx
  802a3f:	50                   	push   %eax
  802a40:	ff 75 08             	pushl  0x8(%ebp)
  802a43:	6a 16                	push   $0x16
  802a45:	e8 c6 fd ff ff       	call   802810 <syscall>
  802a4a:	83 c4 18             	add    $0x18,%esp
}
  802a4d:	c9                   	leave  
  802a4e:	c3                   	ret    

00802a4f <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802a4f:	55                   	push   %ebp
  802a50:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802a52:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a55:	8b 45 08             	mov    0x8(%ebp),%eax
  802a58:	6a 00                	push   $0x0
  802a5a:	6a 00                	push   $0x0
  802a5c:	6a 00                	push   $0x0
  802a5e:	52                   	push   %edx
  802a5f:	50                   	push   %eax
  802a60:	6a 17                	push   $0x17
  802a62:	e8 a9 fd ff ff       	call   802810 <syscall>
  802a67:	83 c4 18             	add    $0x18,%esp
}
  802a6a:	c9                   	leave  
  802a6b:	c3                   	ret    

00802a6c <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802a6c:	55                   	push   %ebp
  802a6d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802a6f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a72:	8b 45 08             	mov    0x8(%ebp),%eax
  802a75:	6a 00                	push   $0x0
  802a77:	6a 00                	push   $0x0
  802a79:	6a 00                	push   $0x0
  802a7b:	52                   	push   %edx
  802a7c:	50                   	push   %eax
  802a7d:	6a 18                	push   $0x18
  802a7f:	e8 8c fd ff ff       	call   802810 <syscall>
  802a84:	83 c4 18             	add    $0x18,%esp
}
  802a87:	c9                   	leave  
  802a88:	c3                   	ret    

00802a89 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802a89:	55                   	push   %ebp
  802a8a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802a8c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a8f:	6a 00                	push   $0x0
  802a91:	ff 75 14             	pushl  0x14(%ebp)
  802a94:	ff 75 10             	pushl  0x10(%ebp)
  802a97:	ff 75 0c             	pushl  0xc(%ebp)
  802a9a:	50                   	push   %eax
  802a9b:	6a 19                	push   $0x19
  802a9d:	e8 6e fd ff ff       	call   802810 <syscall>
  802aa2:	83 c4 18             	add    $0x18,%esp
}
  802aa5:	c9                   	leave  
  802aa6:	c3                   	ret    

00802aa7 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802aa7:	55                   	push   %ebp
  802aa8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802aaa:	8b 45 08             	mov    0x8(%ebp),%eax
  802aad:	6a 00                	push   $0x0
  802aaf:	6a 00                	push   $0x0
  802ab1:	6a 00                	push   $0x0
  802ab3:	6a 00                	push   $0x0
  802ab5:	50                   	push   %eax
  802ab6:	6a 1a                	push   $0x1a
  802ab8:	e8 53 fd ff ff       	call   802810 <syscall>
  802abd:	83 c4 18             	add    $0x18,%esp
}
  802ac0:	90                   	nop
  802ac1:	c9                   	leave  
  802ac2:	c3                   	ret    

00802ac3 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802ac3:	55                   	push   %ebp
  802ac4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802ac6:	8b 45 08             	mov    0x8(%ebp),%eax
  802ac9:	6a 00                	push   $0x0
  802acb:	6a 00                	push   $0x0
  802acd:	6a 00                	push   $0x0
  802acf:	6a 00                	push   $0x0
  802ad1:	50                   	push   %eax
  802ad2:	6a 1b                	push   $0x1b
  802ad4:	e8 37 fd ff ff       	call   802810 <syscall>
  802ad9:	83 c4 18             	add    $0x18,%esp
}
  802adc:	c9                   	leave  
  802add:	c3                   	ret    

00802ade <sys_getenvid>:

int32 sys_getenvid(void)
{
  802ade:	55                   	push   %ebp
  802adf:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802ae1:	6a 00                	push   $0x0
  802ae3:	6a 00                	push   $0x0
  802ae5:	6a 00                	push   $0x0
  802ae7:	6a 00                	push   $0x0
  802ae9:	6a 00                	push   $0x0
  802aeb:	6a 05                	push   $0x5
  802aed:	e8 1e fd ff ff       	call   802810 <syscall>
  802af2:	83 c4 18             	add    $0x18,%esp
}
  802af5:	c9                   	leave  
  802af6:	c3                   	ret    

00802af7 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802af7:	55                   	push   %ebp
  802af8:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802afa:	6a 00                	push   $0x0
  802afc:	6a 00                	push   $0x0
  802afe:	6a 00                	push   $0x0
  802b00:	6a 00                	push   $0x0
  802b02:	6a 00                	push   $0x0
  802b04:	6a 06                	push   $0x6
  802b06:	e8 05 fd ff ff       	call   802810 <syscall>
  802b0b:	83 c4 18             	add    $0x18,%esp
}
  802b0e:	c9                   	leave  
  802b0f:	c3                   	ret    

00802b10 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802b10:	55                   	push   %ebp
  802b11:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802b13:	6a 00                	push   $0x0
  802b15:	6a 00                	push   $0x0
  802b17:	6a 00                	push   $0x0
  802b19:	6a 00                	push   $0x0
  802b1b:	6a 00                	push   $0x0
  802b1d:	6a 07                	push   $0x7
  802b1f:	e8 ec fc ff ff       	call   802810 <syscall>
  802b24:	83 c4 18             	add    $0x18,%esp
}
  802b27:	c9                   	leave  
  802b28:	c3                   	ret    

00802b29 <sys_exit_env>:


void sys_exit_env(void)
{
  802b29:	55                   	push   %ebp
  802b2a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802b2c:	6a 00                	push   $0x0
  802b2e:	6a 00                	push   $0x0
  802b30:	6a 00                	push   $0x0
  802b32:	6a 00                	push   $0x0
  802b34:	6a 00                	push   $0x0
  802b36:	6a 1c                	push   $0x1c
  802b38:	e8 d3 fc ff ff       	call   802810 <syscall>
  802b3d:	83 c4 18             	add    $0x18,%esp
}
  802b40:	90                   	nop
  802b41:	c9                   	leave  
  802b42:	c3                   	ret    

00802b43 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802b43:	55                   	push   %ebp
  802b44:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802b46:	6a 00                	push   $0x0
  802b48:	6a 00                	push   $0x0
  802b4a:	ff 75 10             	pushl  0x10(%ebp)
  802b4d:	ff 75 0c             	pushl  0xc(%ebp)
  802b50:	ff 75 08             	pushl  0x8(%ebp)
  802b53:	6a 13                	push   $0x13
  802b55:	e8 b6 fc ff ff       	call   802810 <syscall>
  802b5a:	83 c4 18             	add    $0x18,%esp
	return ;
  802b5d:	90                   	nop
}
  802b5e:	c9                   	leave  
  802b5f:	c3                   	ret    

00802b60 <sys_rcr2>:
uint32 sys_rcr2()
{
  802b60:	55                   	push   %ebp
  802b61:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802b63:	6a 00                	push   $0x0
  802b65:	6a 00                	push   $0x0
  802b67:	6a 00                	push   $0x0
  802b69:	6a 00                	push   $0x0
  802b6b:	6a 00                	push   $0x0
  802b6d:	6a 1e                	push   $0x1e
  802b6f:	e8 9c fc ff ff       	call   802810 <syscall>
  802b74:	83 c4 18             	add    $0x18,%esp
}
  802b77:	c9                   	leave  
  802b78:	c3                   	ret    

00802b79 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802b79:	55                   	push   %ebp
  802b7a:	89 e5                	mov    %esp,%ebp
  802b7c:	83 ec 04             	sub    $0x4,%esp
  802b7f:	8b 45 08             	mov    0x8(%ebp),%eax
  802b82:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802b85:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802b89:	6a 00                	push   $0x0
  802b8b:	6a 00                	push   $0x0
  802b8d:	6a 00                	push   $0x0
  802b8f:	6a 00                	push   $0x0
  802b91:	50                   	push   %eax
  802b92:	6a 1f                	push   $0x1f
  802b94:	e8 77 fc ff ff       	call   802810 <syscall>
  802b99:	83 c4 18             	add    $0x18,%esp
	return ;
  802b9c:	90                   	nop
}
  802b9d:	c9                   	leave  
  802b9e:	c3                   	ret    

00802b9f <rsttst>:
void rsttst()
{
  802b9f:	55                   	push   %ebp
  802ba0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802ba2:	6a 00                	push   $0x0
  802ba4:	6a 00                	push   $0x0
  802ba6:	6a 00                	push   $0x0
  802ba8:	6a 00                	push   $0x0
  802baa:	6a 00                	push   $0x0
  802bac:	6a 21                	push   $0x21
  802bae:	e8 5d fc ff ff       	call   802810 <syscall>
  802bb3:	83 c4 18             	add    $0x18,%esp
	return ;
  802bb6:	90                   	nop
}
  802bb7:	c9                   	leave  
  802bb8:	c3                   	ret    

00802bb9 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802bb9:	55                   	push   %ebp
  802bba:	89 e5                	mov    %esp,%ebp
  802bbc:	83 ec 04             	sub    $0x4,%esp
  802bbf:	8b 45 14             	mov    0x14(%ebp),%eax
  802bc2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802bc5:	8b 55 18             	mov    0x18(%ebp),%edx
  802bc8:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802bcc:	52                   	push   %edx
  802bcd:	50                   	push   %eax
  802bce:	ff 75 10             	pushl  0x10(%ebp)
  802bd1:	ff 75 0c             	pushl  0xc(%ebp)
  802bd4:	ff 75 08             	pushl  0x8(%ebp)
  802bd7:	6a 20                	push   $0x20
  802bd9:	e8 32 fc ff ff       	call   802810 <syscall>
  802bde:	83 c4 18             	add    $0x18,%esp
	return ;
  802be1:	90                   	nop
}
  802be2:	c9                   	leave  
  802be3:	c3                   	ret    

00802be4 <chktst>:
void chktst(uint32 n)
{
  802be4:	55                   	push   %ebp
  802be5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802be7:	6a 00                	push   $0x0
  802be9:	6a 00                	push   $0x0
  802beb:	6a 00                	push   $0x0
  802bed:	6a 00                	push   $0x0
  802bef:	ff 75 08             	pushl  0x8(%ebp)
  802bf2:	6a 22                	push   $0x22
  802bf4:	e8 17 fc ff ff       	call   802810 <syscall>
  802bf9:	83 c4 18             	add    $0x18,%esp
	return ;
  802bfc:	90                   	nop
}
  802bfd:	c9                   	leave  
  802bfe:	c3                   	ret    

00802bff <inctst>:

void inctst()
{
  802bff:	55                   	push   %ebp
  802c00:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802c02:	6a 00                	push   $0x0
  802c04:	6a 00                	push   $0x0
  802c06:	6a 00                	push   $0x0
  802c08:	6a 00                	push   $0x0
  802c0a:	6a 00                	push   $0x0
  802c0c:	6a 23                	push   $0x23
  802c0e:	e8 fd fb ff ff       	call   802810 <syscall>
  802c13:	83 c4 18             	add    $0x18,%esp
	return ;
  802c16:	90                   	nop
}
  802c17:	c9                   	leave  
  802c18:	c3                   	ret    

00802c19 <gettst>:
uint32 gettst()
{
  802c19:	55                   	push   %ebp
  802c1a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802c1c:	6a 00                	push   $0x0
  802c1e:	6a 00                	push   $0x0
  802c20:	6a 00                	push   $0x0
  802c22:	6a 00                	push   $0x0
  802c24:	6a 00                	push   $0x0
  802c26:	6a 24                	push   $0x24
  802c28:	e8 e3 fb ff ff       	call   802810 <syscall>
  802c2d:	83 c4 18             	add    $0x18,%esp
}
  802c30:	c9                   	leave  
  802c31:	c3                   	ret    

00802c32 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802c32:	55                   	push   %ebp
  802c33:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802c35:	6a 00                	push   $0x0
  802c37:	6a 00                	push   $0x0
  802c39:	6a 00                	push   $0x0
  802c3b:	6a 00                	push   $0x0
  802c3d:	6a 00                	push   $0x0
  802c3f:	6a 25                	push   $0x25
  802c41:	e8 ca fb ff ff       	call   802810 <syscall>
  802c46:	83 c4 18             	add    $0x18,%esp
  802c49:	a3 48 50 90 00       	mov    %eax,0x905048
	return uheapPlaceStrategy ;
  802c4e:	a1 48 50 90 00       	mov    0x905048,%eax
}
  802c53:	c9                   	leave  
  802c54:	c3                   	ret    

00802c55 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802c55:	55                   	push   %ebp
  802c56:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802c58:	8b 45 08             	mov    0x8(%ebp),%eax
  802c5b:	a3 48 50 90 00       	mov    %eax,0x905048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802c60:	6a 00                	push   $0x0
  802c62:	6a 00                	push   $0x0
  802c64:	6a 00                	push   $0x0
  802c66:	6a 00                	push   $0x0
  802c68:	ff 75 08             	pushl  0x8(%ebp)
  802c6b:	6a 26                	push   $0x26
  802c6d:	e8 9e fb ff ff       	call   802810 <syscall>
  802c72:	83 c4 18             	add    $0x18,%esp
	return ;
  802c75:	90                   	nop
}
  802c76:	c9                   	leave  
  802c77:	c3                   	ret    

00802c78 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802c78:	55                   	push   %ebp
  802c79:	89 e5                	mov    %esp,%ebp
  802c7b:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802c7c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802c7f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802c82:	8b 55 0c             	mov    0xc(%ebp),%edx
  802c85:	8b 45 08             	mov    0x8(%ebp),%eax
  802c88:	6a 00                	push   $0x0
  802c8a:	53                   	push   %ebx
  802c8b:	51                   	push   %ecx
  802c8c:	52                   	push   %edx
  802c8d:	50                   	push   %eax
  802c8e:	6a 27                	push   $0x27
  802c90:	e8 7b fb ff ff       	call   802810 <syscall>
  802c95:	83 c4 18             	add    $0x18,%esp
}
  802c98:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802c9b:	c9                   	leave  
  802c9c:	c3                   	ret    

00802c9d <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802c9d:	55                   	push   %ebp
  802c9e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802ca0:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ca3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ca6:	6a 00                	push   $0x0
  802ca8:	6a 00                	push   $0x0
  802caa:	6a 00                	push   $0x0
  802cac:	52                   	push   %edx
  802cad:	50                   	push   %eax
  802cae:	6a 28                	push   $0x28
  802cb0:	e8 5b fb ff ff       	call   802810 <syscall>
  802cb5:	83 c4 18             	add    $0x18,%esp
}
  802cb8:	c9                   	leave  
  802cb9:	c3                   	ret    

00802cba <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802cba:	55                   	push   %ebp
  802cbb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802cbd:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802cc0:	8b 55 0c             	mov    0xc(%ebp),%edx
  802cc3:	8b 45 08             	mov    0x8(%ebp),%eax
  802cc6:	6a 00                	push   $0x0
  802cc8:	51                   	push   %ecx
  802cc9:	ff 75 10             	pushl  0x10(%ebp)
  802ccc:	52                   	push   %edx
  802ccd:	50                   	push   %eax
  802cce:	6a 29                	push   $0x29
  802cd0:	e8 3b fb ff ff       	call   802810 <syscall>
  802cd5:	83 c4 18             	add    $0x18,%esp
}
  802cd8:	c9                   	leave  
  802cd9:	c3                   	ret    

00802cda <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802cda:	55                   	push   %ebp
  802cdb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802cdd:	6a 00                	push   $0x0
  802cdf:	6a 00                	push   $0x0
  802ce1:	ff 75 10             	pushl  0x10(%ebp)
  802ce4:	ff 75 0c             	pushl  0xc(%ebp)
  802ce7:	ff 75 08             	pushl  0x8(%ebp)
  802cea:	6a 12                	push   $0x12
  802cec:	e8 1f fb ff ff       	call   802810 <syscall>
  802cf1:	83 c4 18             	add    $0x18,%esp
	return ;
  802cf4:	90                   	nop
}
  802cf5:	c9                   	leave  
  802cf6:	c3                   	ret    

00802cf7 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802cf7:	55                   	push   %ebp
  802cf8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802cfa:	8b 55 0c             	mov    0xc(%ebp),%edx
  802cfd:	8b 45 08             	mov    0x8(%ebp),%eax
  802d00:	6a 00                	push   $0x0
  802d02:	6a 00                	push   $0x0
  802d04:	6a 00                	push   $0x0
  802d06:	52                   	push   %edx
  802d07:	50                   	push   %eax
  802d08:	6a 2a                	push   $0x2a
  802d0a:	e8 01 fb ff ff       	call   802810 <syscall>
  802d0f:	83 c4 18             	add    $0x18,%esp
	return;
  802d12:	90                   	nop
}
  802d13:	c9                   	leave  
  802d14:	c3                   	ret    

00802d15 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802d15:	55                   	push   %ebp
  802d16:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802d18:	6a 00                	push   $0x0
  802d1a:	6a 00                	push   $0x0
  802d1c:	6a 00                	push   $0x0
  802d1e:	6a 00                	push   $0x0
  802d20:	6a 00                	push   $0x0
  802d22:	6a 2b                	push   $0x2b
  802d24:	e8 e7 fa ff ff       	call   802810 <syscall>
  802d29:	83 c4 18             	add    $0x18,%esp
}
  802d2c:	c9                   	leave  
  802d2d:	c3                   	ret    

00802d2e <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802d2e:	55                   	push   %ebp
  802d2f:	89 e5                	mov    %esp,%ebp
  802d31:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802d34:	83 ec 04             	sub    $0x4,%esp
  802d37:	68 a3 41 80 00       	push   $0x8041a3
  802d3c:	68 0a 01 00 00       	push   $0x10a
  802d41:	68 b3 41 80 00       	push   $0x8041b3
  802d46:	e8 b5 dc ff ff       	call   800a00 <_panic>

00802d4b <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802d4b:	55                   	push   %ebp
  802d4c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802d4e:	6a 00                	push   $0x0
  802d50:	6a 00                	push   $0x0
  802d52:	6a 00                	push   $0x0
  802d54:	ff 75 0c             	pushl  0xc(%ebp)
  802d57:	ff 75 08             	pushl  0x8(%ebp)
  802d5a:	6a 33                	push   $0x33
  802d5c:	e8 af fa ff ff       	call   802810 <syscall>
  802d61:	83 c4 18             	add    $0x18,%esp
	return;
  802d64:	90                   	nop
}
  802d65:	c9                   	leave  
  802d66:	c3                   	ret    

00802d67 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802d67:	55                   	push   %ebp
  802d68:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802d6a:	6a 00                	push   $0x0
  802d6c:	6a 00                	push   $0x0
  802d6e:	6a 00                	push   $0x0
  802d70:	ff 75 0c             	pushl  0xc(%ebp)
  802d73:	ff 75 08             	pushl  0x8(%ebp)
  802d76:	6a 34                	push   $0x34
  802d78:	e8 93 fa ff ff       	call   802810 <syscall>
  802d7d:	83 c4 18             	add    $0x18,%esp
	return ;
  802d80:	90                   	nop
}
  802d81:	c9                   	leave  
  802d82:	c3                   	ret    

00802d83 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802d83:	55                   	push   %ebp
  802d84:	89 e5                	mov    %esp,%ebp
  802d86:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802d89:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802d90:	eb 36                	jmp    802dc8 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802d92:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d95:	c1 e0 04             	shl    $0x4,%eax
  802d98:	05 60 50 90 00       	add    $0x905060,%eax
  802d9d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802da3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802da6:	c1 e0 04             	shl    $0x4,%eax
  802da9:	05 64 50 90 00       	add    $0x905064,%eax
  802dae:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802db4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802db7:	c1 e0 04             	shl    $0x4,%eax
  802dba:	05 6c 50 90 00       	add    $0x90506c,%eax
  802dbf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802dc5:	ff 45 fc             	incl   -0x4(%ebp)
  802dc8:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802dcc:	7e c4                	jle    802d92 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802dce:	90                   	nop
  802dcf:	c9                   	leave  
  802dd0:	c3                   	ret    

00802dd1 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802dd1:	55                   	push   %ebp
  802dd2:	89 e5                	mov    %esp,%ebp
  802dd4:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802dd7:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802dde:	eb 24                	jmp    802e04 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802de0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802de3:	c1 e0 04             	shl    $0x4,%eax
  802de6:	05 6c 50 90 00       	add    $0x90506c,%eax
  802deb:	8b 00                	mov    (%eax),%eax
  802ded:	83 ec 04             	sub    $0x4,%esp
  802df0:	50                   	push   %eax
  802df1:	ff 75 f4             	pushl  -0xc(%ebp)
  802df4:	68 c4 41 80 00       	push   $0x8041c4
  802df9:	e8 d0 de ff ff       	call   800cce <cprintf>
  802dfe:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802e01:	ff 45 f4             	incl   -0xc(%ebp)
  802e04:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802e08:	7e d6                	jle    802de0 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802e0a:	90                   	nop
  802e0b:	c9                   	leave  
  802e0c:	c3                   	ret    

00802e0d <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  802e0d:	55                   	push   %ebp
  802e0e:	89 e5                	mov    %esp,%ebp
  802e10:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  802e13:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802e17:	75 07                	jne    802e20 <get_block_size+0x13>
  802e19:	b8 00 00 00 00       	mov    $0x0,%eax
  802e1e:	eb 1c                	jmp    802e3c <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802e20:	8b 45 08             	mov    0x8(%ebp),%eax
  802e23:	83 e8 0a             	sub    $0xa,%eax
  802e26:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  802e29:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e2c:	8a 00                	mov    (%eax),%al
  802e2e:	0f b6 c0             	movzbl %al,%eax
  802e31:	ba 01 00 00 00       	mov    $0x1,%edx
  802e36:	88 c1                	mov    %al,%cl
  802e38:	d3 e2                	shl    %cl,%edx
  802e3a:	89 d0                	mov    %edx,%eax
}
  802e3c:	c9                   	leave  
  802e3d:	c3                   	ret    

00802e3e <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  802e3e:	55                   	push   %ebp
  802e3f:	89 e5                	mov    %esp,%ebp
  802e41:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  802e44:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802e48:	74 09                	je     802e53 <alloc_block+0x15>
  802e4a:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  802e51:	76 0a                	jbe    802e5d <alloc_block+0x1f>
  802e53:	b8 00 00 00 00       	mov    $0x0,%eax
  802e58:	e9 45 03 00 00       	jmp    8031a2 <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  802e5d:	8b 45 08             	mov    0x8(%ebp),%eax
  802e60:	83 c0 0a             	add    $0xa,%eax
  802e63:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802e66:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  802e6a:	eb 1b                	jmp    802e87 <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802e6c:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802e70:	ba 01 00 00 00       	mov    $0x1,%edx
  802e75:	88 c1                	mov    %al,%cl
  802e77:	d3 e2                	shl    %cl,%edx
  802e79:	89 d0                	mov    %edx,%eax
  802e7b:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802e7e:	73 0f                	jae    802e8f <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802e80:	8a 45 f7             	mov    -0x9(%ebp),%al
  802e83:	40                   	inc    %eax
  802e84:	88 45 f7             	mov    %al,-0x9(%ebp)
  802e87:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802e8b:	76 df                	jbe    802e6c <alloc_block+0x2e>
  802e8d:	eb 01                	jmp    802e90 <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802e8f:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  802e90:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802e94:	76 0a                	jbe    802ea0 <alloc_block+0x62>
  802e96:	b8 00 00 00 00       	mov    $0x0,%eax
  802e9b:	e9 02 03 00 00       	jmp    8031a2 <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802ea0:	8a 45 f7             	mov    -0x9(%ebp),%al
  802ea3:	88 45 f6             	mov    %al,-0xa(%ebp)
  802ea6:	eb 19                	jmp    802ec1 <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802ea8:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802eac:	c1 e0 04             	shl    $0x4,%eax
  802eaf:	05 60 50 90 00       	add    $0x905060,%eax
  802eb4:	8b 00                	mov    (%eax),%eax
  802eb6:	85 c0                	test   %eax,%eax
  802eb8:	75 0f                	jne    802ec9 <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802eba:	8a 45 f6             	mov    -0xa(%ebp),%al
  802ebd:	40                   	inc    %eax
  802ebe:	88 45 f6             	mov    %al,-0xa(%ebp)
  802ec1:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802ec5:	76 e1                	jbe    802ea8 <alloc_block+0x6a>
  802ec7:	eb 01                	jmp    802eca <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802ec9:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  802eca:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802ece:	0f 86 0b 01 00 00    	jbe    802fdf <alloc_block+0x1a1>
		void *page =create_buddy_space();
  802ed4:	e8 19 ed ff ff       	call   801bf2 <create_buddy_space>
  802ed9:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  802edc:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802ee0:	75 0a                	jne    802eec <alloc_block+0xae>
  802ee2:	b8 00 00 00 00       	mov    $0x0,%eax
  802ee7:	e9 b6 02 00 00       	jmp    8031a2 <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  802eec:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802eef:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  802ef2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ef5:	05 00 08 00 00       	add    $0x800,%eax
  802efa:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  802efd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f00:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  802f03:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f06:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  802f0a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f0d:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  802f10:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f13:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  802f17:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802f1b:	75 14                	jne    802f31 <alloc_block+0xf3>
  802f1d:	83 ec 04             	sub    $0x4,%esp
  802f20:	68 d4 41 80 00       	push   $0x8041d4
  802f25:	6a 55                	push   $0x55
  802f27:	68 f7 41 80 00       	push   $0x8041f7
  802f2c:	e8 cf da ff ff       	call   800a00 <_panic>
  802f31:	8b 15 10 51 90 00    	mov    0x905110,%edx
  802f37:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f3a:	89 50 02             	mov    %edx,0x2(%eax)
  802f3d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f40:	8b 40 02             	mov    0x2(%eax),%eax
  802f43:	85 c0                	test   %eax,%eax
  802f45:	74 0d                	je     802f54 <alloc_block+0x116>
  802f47:	a1 10 51 90 00       	mov    0x905110,%eax
  802f4c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f4f:	89 50 06             	mov    %edx,0x6(%eax)
  802f52:	eb 08                	jmp    802f5c <alloc_block+0x11e>
  802f54:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f57:	a3 14 51 90 00       	mov    %eax,0x905114
  802f5c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f5f:	a3 10 51 90 00       	mov    %eax,0x905110
  802f64:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f67:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f6e:	a1 1c 51 90 00       	mov    0x90511c,%eax
  802f73:	40                   	inc    %eax
  802f74:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  802f79:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802f7d:	75 14                	jne    802f93 <alloc_block+0x155>
  802f7f:	83 ec 04             	sub    $0x4,%esp
  802f82:	68 d4 41 80 00       	push   $0x8041d4
  802f87:	6a 56                	push   $0x56
  802f89:	68 f7 41 80 00       	push   $0x8041f7
  802f8e:	e8 6d da ff ff       	call   800a00 <_panic>
  802f93:	8b 15 10 51 90 00    	mov    0x905110,%edx
  802f99:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f9c:	89 50 02             	mov    %edx,0x2(%eax)
  802f9f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fa2:	8b 40 02             	mov    0x2(%eax),%eax
  802fa5:	85 c0                	test   %eax,%eax
  802fa7:	74 0d                	je     802fb6 <alloc_block+0x178>
  802fa9:	a1 10 51 90 00       	mov    0x905110,%eax
  802fae:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802fb1:	89 50 06             	mov    %edx,0x6(%eax)
  802fb4:	eb 08                	jmp    802fbe <alloc_block+0x180>
  802fb6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fb9:	a3 14 51 90 00       	mov    %eax,0x905114
  802fbe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fc1:	a3 10 51 90 00       	mov    %eax,0x905110
  802fc6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fc9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fd0:	a1 1c 51 90 00       	mov    0x90511c,%eax
  802fd5:	40                   	inc    %eax
  802fd6:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  802fdb:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  802fdf:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802fe3:	c1 e0 04             	shl    $0x4,%eax
  802fe6:	05 60 50 90 00       	add    $0x905060,%eax
  802feb:	8b 00                	mov    (%eax),%eax
  802fed:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  802ff0:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802ff4:	75 14                	jne    80300a <alloc_block+0x1cc>
  802ff6:	83 ec 04             	sub    $0x4,%esp
  802ff9:	68 0f 42 80 00       	push   $0x80420f
  802ffe:	6a 5a                	push   $0x5a
  803000:	68 f7 41 80 00       	push   $0x8041f7
  803005:	e8 f6 d9 ff ff       	call   800a00 <_panic>
  80300a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80300d:	8b 40 02             	mov    0x2(%eax),%eax
  803010:	85 c0                	test   %eax,%eax
  803012:	74 11                	je     803025 <alloc_block+0x1e7>
  803014:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803017:	8b 40 02             	mov    0x2(%eax),%eax
  80301a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80301d:	8b 52 06             	mov    0x6(%edx),%edx
  803020:	89 50 06             	mov    %edx,0x6(%eax)
  803023:	eb 15                	jmp    80303a <alloc_block+0x1fc>
  803025:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  803029:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80302c:	8b 40 06             	mov    0x6(%eax),%eax
  80302f:	c1 e2 04             	shl    $0x4,%edx
  803032:	81 c2 64 50 90 00    	add    $0x905064,%edx
  803038:	89 02                	mov    %eax,(%edx)
  80303a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80303d:	8b 40 06             	mov    0x6(%eax),%eax
  803040:	85 c0                	test   %eax,%eax
  803042:	74 11                	je     803055 <alloc_block+0x217>
  803044:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803047:	8b 40 06             	mov    0x6(%eax),%eax
  80304a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80304d:	8b 52 02             	mov    0x2(%edx),%edx
  803050:	89 50 02             	mov    %edx,0x2(%eax)
  803053:	eb 15                	jmp    80306a <alloc_block+0x22c>
  803055:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  803059:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80305c:	8b 40 02             	mov    0x2(%eax),%eax
  80305f:	c1 e2 04             	shl    $0x4,%edx
  803062:	81 c2 60 50 90 00    	add    $0x905060,%edx
  803068:	89 02                	mov    %eax,(%edx)
  80306a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80306d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803074:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803077:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80307e:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803082:	89 c2                	mov    %eax,%edx
  803084:	c1 e2 04             	shl    $0x4,%edx
  803087:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  80308d:	8b 12                	mov    (%edx),%edx
  80308f:	4a                   	dec    %edx
  803090:	c1 e0 04             	shl    $0x4,%eax
  803093:	05 6c 50 90 00       	add    $0x90506c,%eax
  803098:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  80309a:	e9 e2 00 00 00       	jmp    803181 <alloc_block+0x343>
		foundLevel--;
  80309f:	8a 45 f6             	mov    -0xa(%ebp),%al
  8030a2:	48                   	dec    %eax
  8030a3:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  8030a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030a9:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  8030ac:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8030b0:	ba 01 00 00 00       	mov    $0x1,%edx
  8030b5:	88 c1                	mov    %al,%cl
  8030b7:	d3 e2                	shl    %cl,%edx
  8030b9:	89 d0                	mov    %edx,%eax
  8030bb:	89 c2                	mov    %eax,%edx
  8030bd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c0:	01 d0                	add    %edx,%eax
  8030c2:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  8030c5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8030c8:	8a 55 f6             	mov    -0xa(%ebp),%dl
  8030cb:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  8030cd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8030d0:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  8030d4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030d7:	8a 55 f6             	mov    -0xa(%ebp),%dl
  8030da:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  8030dc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030df:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  8030e3:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  8030e7:	75 14                	jne    8030fd <alloc_block+0x2bf>
  8030e9:	83 ec 04             	sub    $0x4,%esp
  8030ec:	68 d4 41 80 00       	push   $0x8041d4
  8030f1:	6a 63                	push   $0x63
  8030f3:	68 f7 41 80 00       	push   $0x8041f7
  8030f8:	e8 03 d9 ff ff       	call   800a00 <_panic>
  8030fd:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803101:	c1 e0 04             	shl    $0x4,%eax
  803104:	05 60 50 90 00       	add    $0x905060,%eax
  803109:	8b 10                	mov    (%eax),%edx
  80310b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80310e:	89 50 02             	mov    %edx,0x2(%eax)
  803111:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803114:	8b 40 02             	mov    0x2(%eax),%eax
  803117:	85 c0                	test   %eax,%eax
  803119:	74 16                	je     803131 <alloc_block+0x2f3>
  80311b:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80311f:	c1 e0 04             	shl    $0x4,%eax
  803122:	05 60 50 90 00       	add    $0x905060,%eax
  803127:	8b 00                	mov    (%eax),%eax
  803129:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80312c:	89 50 06             	mov    %edx,0x6(%eax)
  80312f:	eb 12                	jmp    803143 <alloc_block+0x305>
  803131:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803135:	c1 e0 04             	shl    $0x4,%eax
  803138:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  80313e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803141:	89 02                	mov    %eax,(%edx)
  803143:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803147:	c1 e0 04             	shl    $0x4,%eax
  80314a:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  803150:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803153:	89 02                	mov    %eax,(%edx)
  803155:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803158:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80315f:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803163:	89 c2                	mov    %eax,%edx
  803165:	c1 e2 04             	shl    $0x4,%edx
  803168:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  80316e:	8b 12                	mov    (%edx),%edx
  803170:	42                   	inc    %edx
  803171:	c1 e0 04             	shl    $0x4,%eax
  803174:	05 6c 50 90 00       	add    $0x90506c,%eax
  803179:	89 10                	mov    %edx,(%eax)
	    block =left;
  80317b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80317e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  803181:	8a 45 f6             	mov    -0xa(%ebp),%al
  803184:	3a 45 f7             	cmp    -0x9(%ebp),%al
  803187:	0f 87 12 ff ff ff    	ja     80309f <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  80318d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803190:	8a 55 f7             	mov    -0x9(%ebp),%dl
  803193:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  803195:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803198:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  80319c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80319f:	83 c0 0a             	add    $0xa,%eax
}
  8031a2:	c9                   	leave  
  8031a3:	c3                   	ret    

008031a4 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  8031a4:	55                   	push   %ebp
  8031a5:	89 e5                	mov    %esp,%ebp
  8031a7:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  8031aa:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8031ae:	0f 84 3c 02 00 00    	je     8033f0 <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  8031b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8031b7:	83 e8 0a             	sub    $0xa,%eax
  8031ba:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  8031bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031c0:	8a 40 01             	mov    0x1(%eax),%al
  8031c3:	3c 01                	cmp    $0x1,%al
  8031c5:	0f 84 28 02 00 00    	je     8033f3 <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  8031cb:	e9 5b 01 00 00       	jmp    80332b <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  8031d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031d3:	8a 00                	mov    (%eax),%al
  8031d5:	0f b6 c0             	movzbl %al,%eax
  8031d8:	ba 01 00 00 00       	mov    $0x1,%edx
  8031dd:	88 c1                	mov    %al,%cl
  8031df:	d3 e2                	shl    %cl,%edx
  8031e1:	89 d0                	mov    %edx,%eax
  8031e3:	89 c2                	mov    %eax,%edx
  8031e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031e8:	31 d0                	xor    %edx,%eax
  8031ea:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  8031ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031f0:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  8031f3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031f6:	8a 40 01             	mov    0x1(%eax),%al
  8031f9:	84 c0                	test   %al,%al
  8031fb:	0f 84 37 01 00 00    	je     803338 <free_block+0x194>
  803201:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803204:	8a 10                	mov    (%eax),%dl
  803206:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803209:	8a 00                	mov    (%eax),%al
  80320b:	38 c2                	cmp    %al,%dl
  80320d:	0f 85 25 01 00 00    	jne    803338 <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  803213:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803217:	75 14                	jne    80322d <free_block+0x89>
  803219:	83 ec 04             	sub    $0x4,%esp
  80321c:	68 0f 42 80 00       	push   $0x80420f
  803221:	6a 7a                	push   $0x7a
  803223:	68 f7 41 80 00       	push   $0x8041f7
  803228:	e8 d3 d7 ff ff       	call   800a00 <_panic>
  80322d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803230:	8b 40 02             	mov    0x2(%eax),%eax
  803233:	85 c0                	test   %eax,%eax
  803235:	74 11                	je     803248 <free_block+0xa4>
  803237:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80323a:	8b 40 02             	mov    0x2(%eax),%eax
  80323d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803240:	8b 52 06             	mov    0x6(%edx),%edx
  803243:	89 50 06             	mov    %edx,0x6(%eax)
  803246:	eb 19                	jmp    803261 <free_block+0xbd>
  803248:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80324b:	8a 00                	mov    (%eax),%al
  80324d:	0f b6 d0             	movzbl %al,%edx
  803250:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803253:	8b 40 06             	mov    0x6(%eax),%eax
  803256:	c1 e2 04             	shl    $0x4,%edx
  803259:	81 c2 64 50 90 00    	add    $0x905064,%edx
  80325f:	89 02                	mov    %eax,(%edx)
  803261:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803264:	8b 40 06             	mov    0x6(%eax),%eax
  803267:	85 c0                	test   %eax,%eax
  803269:	74 11                	je     80327c <free_block+0xd8>
  80326b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80326e:	8b 40 06             	mov    0x6(%eax),%eax
  803271:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803274:	8b 52 02             	mov    0x2(%edx),%edx
  803277:	89 50 02             	mov    %edx,0x2(%eax)
  80327a:	eb 19                	jmp    803295 <free_block+0xf1>
  80327c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80327f:	8a 00                	mov    (%eax),%al
  803281:	0f b6 d0             	movzbl %al,%edx
  803284:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803287:	8b 40 02             	mov    0x2(%eax),%eax
  80328a:	c1 e2 04             	shl    $0x4,%edx
  80328d:	81 c2 60 50 90 00    	add    $0x905060,%edx
  803293:	89 02                	mov    %eax,(%edx)
  803295:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803298:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80329f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032a2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8032a9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032ac:	8a 00                	mov    (%eax),%al
  8032ae:	0f b6 c0             	movzbl %al,%eax
  8032b1:	89 c2                	mov    %eax,%edx
  8032b3:	c1 e2 04             	shl    $0x4,%edx
  8032b6:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  8032bc:	8b 12                	mov    (%edx),%edx
  8032be:	4a                   	dec    %edx
  8032bf:	c1 e0 04             	shl    $0x4,%eax
  8032c2:	05 6c 50 90 00       	add    $0x90506c,%eax
  8032c7:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  8032c9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8032cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032cf:	39 c2                	cmp    %eax,%edx
  8032d1:	73 15                	jae    8032e8 <free_block+0x144>
			block->level =0;
  8032d3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032d6:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  8032d9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032dc:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  8032e0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032e3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8032e6:	eb 0d                	jmp    8032f5 <free_block+0x151>
		} else {
			buddy->level =0;
  8032e8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032eb:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  8032ee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032f1:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  8032f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032f8:	8a 00                	mov    (%eax),%al
  8032fa:	3c 0b                	cmp    $0xb,%al
  8032fc:	75 20                	jne    80331e <free_block+0x17a>
			block->level =0;
  8032fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803301:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  803304:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803307:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  80330b:	83 ec 0c             	sub    $0xc,%esp
  80330e:	ff 75 f4             	pushl  -0xc(%ebp)
  803311:	e8 23 e9 ff ff       	call   801c39 <delete_buddy_space>
  803316:	83 c4 10             	add    $0x10,%esp
			return;
  803319:	e9 d6 00 00 00       	jmp    8033f4 <free_block+0x250>
		}
		block->level++;
  80331e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803321:	8a 00                	mov    (%eax),%al
  803323:	8d 50 01             	lea    0x1(%eax),%edx
  803326:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803329:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  80332b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80332e:	8a 00                	mov    (%eax),%al
  803330:	3c 0b                	cmp    $0xb,%al
  803332:	0f 86 98 fe ff ff    	jbe    8031d0 <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  803338:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80333b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  80333f:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803343:	75 17                	jne    80335c <free_block+0x1b8>
  803345:	83 ec 04             	sub    $0x4,%esp
  803348:	68 30 42 80 00       	push   $0x804230
  80334d:	68 8c 00 00 00       	push   $0x8c
  803352:	68 f7 41 80 00       	push   $0x8041f7
  803357:	e8 a4 d6 ff ff       	call   800a00 <_panic>
  80335c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80335f:	8a 00                	mov    (%eax),%al
  803361:	0f b6 c0             	movzbl %al,%eax
  803364:	c1 e0 04             	shl    $0x4,%eax
  803367:	05 64 50 90 00       	add    $0x905064,%eax
  80336c:	8b 10                	mov    (%eax),%edx
  80336e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803371:	89 50 06             	mov    %edx,0x6(%eax)
  803374:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803377:	8b 40 06             	mov    0x6(%eax),%eax
  80337a:	85 c0                	test   %eax,%eax
  80337c:	74 1a                	je     803398 <free_block+0x1f4>
  80337e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803381:	8a 00                	mov    (%eax),%al
  803383:	0f b6 c0             	movzbl %al,%eax
  803386:	c1 e0 04             	shl    $0x4,%eax
  803389:	05 64 50 90 00       	add    $0x905064,%eax
  80338e:	8b 00                	mov    (%eax),%eax
  803390:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803393:	89 50 02             	mov    %edx,0x2(%eax)
  803396:	eb 16                	jmp    8033ae <free_block+0x20a>
  803398:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80339b:	8a 00                	mov    (%eax),%al
  80339d:	0f b6 c0             	movzbl %al,%eax
  8033a0:	c1 e0 04             	shl    $0x4,%eax
  8033a3:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  8033a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033ac:	89 02                	mov    %eax,(%edx)
  8033ae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033b1:	8a 00                	mov    (%eax),%al
  8033b3:	0f b6 c0             	movzbl %al,%eax
  8033b6:	c1 e0 04             	shl    $0x4,%eax
  8033b9:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  8033bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033c2:	89 02                	mov    %eax,(%edx)
  8033c4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033c7:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8033ce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033d1:	8a 00                	mov    (%eax),%al
  8033d3:	0f b6 c0             	movzbl %al,%eax
  8033d6:	89 c2                	mov    %eax,%edx
  8033d8:	c1 e2 04             	shl    $0x4,%edx
  8033db:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  8033e1:	8b 12                	mov    (%edx),%edx
  8033e3:	42                   	inc    %edx
  8033e4:	c1 e0 04             	shl    $0x4,%eax
  8033e7:	05 6c 50 90 00       	add    $0x90506c,%eax
  8033ec:	89 10                	mov    %edx,(%eax)
  8033ee:	eb 04                	jmp    8033f4 <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  8033f0:	90                   	nop
  8033f1:	eb 01                	jmp    8033f4 <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  8033f3:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  8033f4:	c9                   	leave  
  8033f5:	c3                   	ret    

008033f6 <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  8033f6:	55                   	push   %ebp
  8033f7:	89 e5                	mov    %esp,%ebp
  8033f9:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  8033fc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803400:	75 13                	jne    803415 <realloc_block+0x1f>
  803402:	83 ec 0c             	sub    $0xc,%esp
  803405:	ff 75 0c             	pushl  0xc(%ebp)
  803408:	e8 31 fa ff ff       	call   802e3e <alloc_block>
  80340d:	83 c4 10             	add    $0x10,%esp
  803410:	e9 cb 01 00 00       	jmp    8035e0 <realloc_block+0x1ea>
	if (newSize == 0) {
  803415:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803419:	75 18                	jne    803433 <realloc_block+0x3d>
		free_block(va);
  80341b:	83 ec 0c             	sub    $0xc,%esp
  80341e:	ff 75 08             	pushl  0x8(%ebp)
  803421:	e8 7e fd ff ff       	call   8031a4 <free_block>
  803426:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803429:	b8 00 00 00 00       	mov    $0x0,%eax
  80342e:	e9 ad 01 00 00       	jmp    8035e0 <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  803433:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  80343a:	76 0a                	jbe    803446 <realloc_block+0x50>
  80343c:	b8 00 00 00 00       	mov    $0x0,%eax
  803441:	e9 9a 01 00 00       	jmp    8035e0 <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  803446:	8b 45 08             	mov    0x8(%ebp),%eax
  803449:	83 e8 0a             	sub    $0xa,%eax
  80344c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  80344f:	8b 45 0c             	mov    0xc(%ebp),%eax
  803452:	83 c0 0a             	add    $0xa,%eax
  803455:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  803458:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  80345c:	eb 07                	jmp    803465 <realloc_block+0x6f>
  80345e:	8a 45 f7             	mov    -0x9(%ebp),%al
  803461:	40                   	inc    %eax
  803462:	88 45 f7             	mov    %al,-0x9(%ebp)
  803465:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  803469:	ba 01 00 00 00       	mov    $0x1,%edx
  80346e:	88 c1                	mov    %al,%cl
  803470:	d3 e2                	shl    %cl,%edx
  803472:	89 d0                	mov    %edx,%eax
  803474:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803477:	72 e5                	jb     80345e <realloc_block+0x68>
	if (newLevel <= block->level) {
  803479:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80347c:	8a 00                	mov    (%eax),%al
  80347e:	3a 45 f7             	cmp    -0x9(%ebp),%al
  803481:	0f 82 02 01 00 00    	jb     803589 <realloc_block+0x193>
		while (block->level > newLevel) {
  803487:	e9 ea 00 00 00       	jmp    803576 <realloc_block+0x180>
			block->level--;
  80348c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80348f:	8a 00                	mov    (%eax),%al
  803491:	8d 50 ff             	lea    -0x1(%eax),%edx
  803494:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803497:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  803499:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80349c:	8a 00                	mov    (%eax),%al
  80349e:	0f b6 c0             	movzbl %al,%eax
  8034a1:	ba 01 00 00 00       	mov    $0x1,%edx
  8034a6:	88 c1                	mov    %al,%cl
  8034a8:	d3 e2                	shl    %cl,%edx
  8034aa:	89 d0                	mov    %edx,%eax
  8034ac:	89 c2                	mov    %eax,%edx
  8034ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034b1:	01 d0                	add    %edx,%eax
  8034b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  8034b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034b9:	8a 10                	mov    (%eax),%dl
  8034bb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034be:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  8034c0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034c3:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  8034c7:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8034cb:	75 17                	jne    8034e4 <realloc_block+0xee>
  8034cd:	83 ec 04             	sub    $0x4,%esp
  8034d0:	68 d4 41 80 00       	push   $0x8041d4
  8034d5:	68 ab 00 00 00       	push   $0xab
  8034da:	68 f7 41 80 00       	push   $0x8041f7
  8034df:	e8 1c d5 ff ff       	call   800a00 <_panic>
  8034e4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034e7:	8a 00                	mov    (%eax),%al
  8034e9:	0f b6 c0             	movzbl %al,%eax
  8034ec:	c1 e0 04             	shl    $0x4,%eax
  8034ef:	05 60 50 90 00       	add    $0x905060,%eax
  8034f4:	8b 10                	mov    (%eax),%edx
  8034f6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034f9:	89 50 02             	mov    %edx,0x2(%eax)
  8034fc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034ff:	8b 40 02             	mov    0x2(%eax),%eax
  803502:	85 c0                	test   %eax,%eax
  803504:	74 1a                	je     803520 <realloc_block+0x12a>
  803506:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803509:	8a 00                	mov    (%eax),%al
  80350b:	0f b6 c0             	movzbl %al,%eax
  80350e:	c1 e0 04             	shl    $0x4,%eax
  803511:	05 60 50 90 00       	add    $0x905060,%eax
  803516:	8b 00                	mov    (%eax),%eax
  803518:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80351b:	89 50 06             	mov    %edx,0x6(%eax)
  80351e:	eb 16                	jmp    803536 <realloc_block+0x140>
  803520:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803523:	8a 00                	mov    (%eax),%al
  803525:	0f b6 c0             	movzbl %al,%eax
  803528:	c1 e0 04             	shl    $0x4,%eax
  80352b:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  803531:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803534:	89 02                	mov    %eax,(%edx)
  803536:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803539:	8a 00                	mov    (%eax),%al
  80353b:	0f b6 c0             	movzbl %al,%eax
  80353e:	c1 e0 04             	shl    $0x4,%eax
  803541:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  803547:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80354a:	89 02                	mov    %eax,(%edx)
  80354c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80354f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803556:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803559:	8a 00                	mov    (%eax),%al
  80355b:	0f b6 c0             	movzbl %al,%eax
  80355e:	89 c2                	mov    %eax,%edx
  803560:	c1 e2 04             	shl    $0x4,%edx
  803563:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803569:	8b 12                	mov    (%edx),%edx
  80356b:	42                   	inc    %edx
  80356c:	c1 e0 04             	shl    $0x4,%eax
  80356f:	05 6c 50 90 00       	add    $0x90506c,%eax
  803574:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  803576:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803579:	8a 00                	mov    (%eax),%al
  80357b:	3a 45 f7             	cmp    -0x9(%ebp),%al
  80357e:	0f 87 08 ff ff ff    	ja     80348c <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  803584:	8b 45 08             	mov    0x8(%ebp),%eax
  803587:	eb 57                	jmp    8035e0 <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  803589:	83 ec 0c             	sub    $0xc,%esp
  80358c:	ff 75 0c             	pushl  0xc(%ebp)
  80358f:	e8 aa f8 ff ff       	call   802e3e <alloc_block>
  803594:	83 c4 10             	add    $0x10,%esp
  803597:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  80359a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80359e:	75 07                	jne    8035a7 <realloc_block+0x1b1>
  8035a0:	b8 00 00 00 00       	mov    $0x0,%eax
  8035a5:	eb 39                	jmp    8035e0 <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  8035a7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8035aa:	8a 00                	mov    (%eax),%al
  8035ac:	0f b6 c0             	movzbl %al,%eax
  8035af:	ba 01 00 00 00       	mov    $0x1,%edx
  8035b4:	88 c1                	mov    %al,%cl
  8035b6:	d3 e2                	shl    %cl,%edx
  8035b8:	89 d0                	mov    %edx,%eax
  8035ba:	83 e8 0a             	sub    $0xa,%eax
  8035bd:	83 ec 04             	sub    $0x4,%esp
  8035c0:	50                   	push   %eax
  8035c1:	ff 75 08             	pushl  0x8(%ebp)
  8035c4:	ff 75 e4             	pushl  -0x1c(%ebp)
  8035c7:	e8 6c e0 ff ff       	call   801638 <memcpy>
  8035cc:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  8035cf:	83 ec 0c             	sub    $0xc,%esp
  8035d2:	ff 75 08             	pushl  0x8(%ebp)
  8035d5:	e8 ca fb ff ff       	call   8031a4 <free_block>
  8035da:	83 c4 10             	add    $0x10,%esp
	return newVA;
  8035dd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  8035e0:	c9                   	leave  
  8035e1:	c3                   	ret    
  8035e2:	66 90                	xchg   %ax,%ax

008035e4 <__udivdi3>:
  8035e4:	55                   	push   %ebp
  8035e5:	57                   	push   %edi
  8035e6:	56                   	push   %esi
  8035e7:	53                   	push   %ebx
  8035e8:	83 ec 1c             	sub    $0x1c,%esp
  8035eb:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8035ef:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8035f3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8035f7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8035fb:	89 ca                	mov    %ecx,%edx
  8035fd:	89 f8                	mov    %edi,%eax
  8035ff:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803603:	85 f6                	test   %esi,%esi
  803605:	75 2d                	jne    803634 <__udivdi3+0x50>
  803607:	39 cf                	cmp    %ecx,%edi
  803609:	77 65                	ja     803670 <__udivdi3+0x8c>
  80360b:	89 fd                	mov    %edi,%ebp
  80360d:	85 ff                	test   %edi,%edi
  80360f:	75 0b                	jne    80361c <__udivdi3+0x38>
  803611:	b8 01 00 00 00       	mov    $0x1,%eax
  803616:	31 d2                	xor    %edx,%edx
  803618:	f7 f7                	div    %edi
  80361a:	89 c5                	mov    %eax,%ebp
  80361c:	31 d2                	xor    %edx,%edx
  80361e:	89 c8                	mov    %ecx,%eax
  803620:	f7 f5                	div    %ebp
  803622:	89 c1                	mov    %eax,%ecx
  803624:	89 d8                	mov    %ebx,%eax
  803626:	f7 f5                	div    %ebp
  803628:	89 cf                	mov    %ecx,%edi
  80362a:	89 fa                	mov    %edi,%edx
  80362c:	83 c4 1c             	add    $0x1c,%esp
  80362f:	5b                   	pop    %ebx
  803630:	5e                   	pop    %esi
  803631:	5f                   	pop    %edi
  803632:	5d                   	pop    %ebp
  803633:	c3                   	ret    
  803634:	39 ce                	cmp    %ecx,%esi
  803636:	77 28                	ja     803660 <__udivdi3+0x7c>
  803638:	0f bd fe             	bsr    %esi,%edi
  80363b:	83 f7 1f             	xor    $0x1f,%edi
  80363e:	75 40                	jne    803680 <__udivdi3+0x9c>
  803640:	39 ce                	cmp    %ecx,%esi
  803642:	72 0a                	jb     80364e <__udivdi3+0x6a>
  803644:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803648:	0f 87 9e 00 00 00    	ja     8036ec <__udivdi3+0x108>
  80364e:	b8 01 00 00 00       	mov    $0x1,%eax
  803653:	89 fa                	mov    %edi,%edx
  803655:	83 c4 1c             	add    $0x1c,%esp
  803658:	5b                   	pop    %ebx
  803659:	5e                   	pop    %esi
  80365a:	5f                   	pop    %edi
  80365b:	5d                   	pop    %ebp
  80365c:	c3                   	ret    
  80365d:	8d 76 00             	lea    0x0(%esi),%esi
  803660:	31 ff                	xor    %edi,%edi
  803662:	31 c0                	xor    %eax,%eax
  803664:	89 fa                	mov    %edi,%edx
  803666:	83 c4 1c             	add    $0x1c,%esp
  803669:	5b                   	pop    %ebx
  80366a:	5e                   	pop    %esi
  80366b:	5f                   	pop    %edi
  80366c:	5d                   	pop    %ebp
  80366d:	c3                   	ret    
  80366e:	66 90                	xchg   %ax,%ax
  803670:	89 d8                	mov    %ebx,%eax
  803672:	f7 f7                	div    %edi
  803674:	31 ff                	xor    %edi,%edi
  803676:	89 fa                	mov    %edi,%edx
  803678:	83 c4 1c             	add    $0x1c,%esp
  80367b:	5b                   	pop    %ebx
  80367c:	5e                   	pop    %esi
  80367d:	5f                   	pop    %edi
  80367e:	5d                   	pop    %ebp
  80367f:	c3                   	ret    
  803680:	bd 20 00 00 00       	mov    $0x20,%ebp
  803685:	89 eb                	mov    %ebp,%ebx
  803687:	29 fb                	sub    %edi,%ebx
  803689:	89 f9                	mov    %edi,%ecx
  80368b:	d3 e6                	shl    %cl,%esi
  80368d:	89 c5                	mov    %eax,%ebp
  80368f:	88 d9                	mov    %bl,%cl
  803691:	d3 ed                	shr    %cl,%ebp
  803693:	89 e9                	mov    %ebp,%ecx
  803695:	09 f1                	or     %esi,%ecx
  803697:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80369b:	89 f9                	mov    %edi,%ecx
  80369d:	d3 e0                	shl    %cl,%eax
  80369f:	89 c5                	mov    %eax,%ebp
  8036a1:	89 d6                	mov    %edx,%esi
  8036a3:	88 d9                	mov    %bl,%cl
  8036a5:	d3 ee                	shr    %cl,%esi
  8036a7:	89 f9                	mov    %edi,%ecx
  8036a9:	d3 e2                	shl    %cl,%edx
  8036ab:	8b 44 24 08          	mov    0x8(%esp),%eax
  8036af:	88 d9                	mov    %bl,%cl
  8036b1:	d3 e8                	shr    %cl,%eax
  8036b3:	09 c2                	or     %eax,%edx
  8036b5:	89 d0                	mov    %edx,%eax
  8036b7:	89 f2                	mov    %esi,%edx
  8036b9:	f7 74 24 0c          	divl   0xc(%esp)
  8036bd:	89 d6                	mov    %edx,%esi
  8036bf:	89 c3                	mov    %eax,%ebx
  8036c1:	f7 e5                	mul    %ebp
  8036c3:	39 d6                	cmp    %edx,%esi
  8036c5:	72 19                	jb     8036e0 <__udivdi3+0xfc>
  8036c7:	74 0b                	je     8036d4 <__udivdi3+0xf0>
  8036c9:	89 d8                	mov    %ebx,%eax
  8036cb:	31 ff                	xor    %edi,%edi
  8036cd:	e9 58 ff ff ff       	jmp    80362a <__udivdi3+0x46>
  8036d2:	66 90                	xchg   %ax,%ax
  8036d4:	8b 54 24 08          	mov    0x8(%esp),%edx
  8036d8:	89 f9                	mov    %edi,%ecx
  8036da:	d3 e2                	shl    %cl,%edx
  8036dc:	39 c2                	cmp    %eax,%edx
  8036de:	73 e9                	jae    8036c9 <__udivdi3+0xe5>
  8036e0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8036e3:	31 ff                	xor    %edi,%edi
  8036e5:	e9 40 ff ff ff       	jmp    80362a <__udivdi3+0x46>
  8036ea:	66 90                	xchg   %ax,%ax
  8036ec:	31 c0                	xor    %eax,%eax
  8036ee:	e9 37 ff ff ff       	jmp    80362a <__udivdi3+0x46>
  8036f3:	90                   	nop

008036f4 <__umoddi3>:
  8036f4:	55                   	push   %ebp
  8036f5:	57                   	push   %edi
  8036f6:	56                   	push   %esi
  8036f7:	53                   	push   %ebx
  8036f8:	83 ec 1c             	sub    $0x1c,%esp
  8036fb:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8036ff:	8b 74 24 34          	mov    0x34(%esp),%esi
  803703:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803707:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80370b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80370f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803713:	89 f3                	mov    %esi,%ebx
  803715:	89 fa                	mov    %edi,%edx
  803717:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80371b:	89 34 24             	mov    %esi,(%esp)
  80371e:	85 c0                	test   %eax,%eax
  803720:	75 1a                	jne    80373c <__umoddi3+0x48>
  803722:	39 f7                	cmp    %esi,%edi
  803724:	0f 86 a2 00 00 00    	jbe    8037cc <__umoddi3+0xd8>
  80372a:	89 c8                	mov    %ecx,%eax
  80372c:	89 f2                	mov    %esi,%edx
  80372e:	f7 f7                	div    %edi
  803730:	89 d0                	mov    %edx,%eax
  803732:	31 d2                	xor    %edx,%edx
  803734:	83 c4 1c             	add    $0x1c,%esp
  803737:	5b                   	pop    %ebx
  803738:	5e                   	pop    %esi
  803739:	5f                   	pop    %edi
  80373a:	5d                   	pop    %ebp
  80373b:	c3                   	ret    
  80373c:	39 f0                	cmp    %esi,%eax
  80373e:	0f 87 ac 00 00 00    	ja     8037f0 <__umoddi3+0xfc>
  803744:	0f bd e8             	bsr    %eax,%ebp
  803747:	83 f5 1f             	xor    $0x1f,%ebp
  80374a:	0f 84 ac 00 00 00    	je     8037fc <__umoddi3+0x108>
  803750:	bf 20 00 00 00       	mov    $0x20,%edi
  803755:	29 ef                	sub    %ebp,%edi
  803757:	89 fe                	mov    %edi,%esi
  803759:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80375d:	89 e9                	mov    %ebp,%ecx
  80375f:	d3 e0                	shl    %cl,%eax
  803761:	89 d7                	mov    %edx,%edi
  803763:	89 f1                	mov    %esi,%ecx
  803765:	d3 ef                	shr    %cl,%edi
  803767:	09 c7                	or     %eax,%edi
  803769:	89 e9                	mov    %ebp,%ecx
  80376b:	d3 e2                	shl    %cl,%edx
  80376d:	89 14 24             	mov    %edx,(%esp)
  803770:	89 d8                	mov    %ebx,%eax
  803772:	d3 e0                	shl    %cl,%eax
  803774:	89 c2                	mov    %eax,%edx
  803776:	8b 44 24 08          	mov    0x8(%esp),%eax
  80377a:	d3 e0                	shl    %cl,%eax
  80377c:	89 44 24 04          	mov    %eax,0x4(%esp)
  803780:	8b 44 24 08          	mov    0x8(%esp),%eax
  803784:	89 f1                	mov    %esi,%ecx
  803786:	d3 e8                	shr    %cl,%eax
  803788:	09 d0                	or     %edx,%eax
  80378a:	d3 eb                	shr    %cl,%ebx
  80378c:	89 da                	mov    %ebx,%edx
  80378e:	f7 f7                	div    %edi
  803790:	89 d3                	mov    %edx,%ebx
  803792:	f7 24 24             	mull   (%esp)
  803795:	89 c6                	mov    %eax,%esi
  803797:	89 d1                	mov    %edx,%ecx
  803799:	39 d3                	cmp    %edx,%ebx
  80379b:	0f 82 87 00 00 00    	jb     803828 <__umoddi3+0x134>
  8037a1:	0f 84 91 00 00 00    	je     803838 <__umoddi3+0x144>
  8037a7:	8b 54 24 04          	mov    0x4(%esp),%edx
  8037ab:	29 f2                	sub    %esi,%edx
  8037ad:	19 cb                	sbb    %ecx,%ebx
  8037af:	89 d8                	mov    %ebx,%eax
  8037b1:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8037b5:	d3 e0                	shl    %cl,%eax
  8037b7:	89 e9                	mov    %ebp,%ecx
  8037b9:	d3 ea                	shr    %cl,%edx
  8037bb:	09 d0                	or     %edx,%eax
  8037bd:	89 e9                	mov    %ebp,%ecx
  8037bf:	d3 eb                	shr    %cl,%ebx
  8037c1:	89 da                	mov    %ebx,%edx
  8037c3:	83 c4 1c             	add    $0x1c,%esp
  8037c6:	5b                   	pop    %ebx
  8037c7:	5e                   	pop    %esi
  8037c8:	5f                   	pop    %edi
  8037c9:	5d                   	pop    %ebp
  8037ca:	c3                   	ret    
  8037cb:	90                   	nop
  8037cc:	89 fd                	mov    %edi,%ebp
  8037ce:	85 ff                	test   %edi,%edi
  8037d0:	75 0b                	jne    8037dd <__umoddi3+0xe9>
  8037d2:	b8 01 00 00 00       	mov    $0x1,%eax
  8037d7:	31 d2                	xor    %edx,%edx
  8037d9:	f7 f7                	div    %edi
  8037db:	89 c5                	mov    %eax,%ebp
  8037dd:	89 f0                	mov    %esi,%eax
  8037df:	31 d2                	xor    %edx,%edx
  8037e1:	f7 f5                	div    %ebp
  8037e3:	89 c8                	mov    %ecx,%eax
  8037e5:	f7 f5                	div    %ebp
  8037e7:	89 d0                	mov    %edx,%eax
  8037e9:	e9 44 ff ff ff       	jmp    803732 <__umoddi3+0x3e>
  8037ee:	66 90                	xchg   %ax,%ax
  8037f0:	89 c8                	mov    %ecx,%eax
  8037f2:	89 f2                	mov    %esi,%edx
  8037f4:	83 c4 1c             	add    $0x1c,%esp
  8037f7:	5b                   	pop    %ebx
  8037f8:	5e                   	pop    %esi
  8037f9:	5f                   	pop    %edi
  8037fa:	5d                   	pop    %ebp
  8037fb:	c3                   	ret    
  8037fc:	3b 04 24             	cmp    (%esp),%eax
  8037ff:	72 06                	jb     803807 <__umoddi3+0x113>
  803801:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803805:	77 0f                	ja     803816 <__umoddi3+0x122>
  803807:	89 f2                	mov    %esi,%edx
  803809:	29 f9                	sub    %edi,%ecx
  80380b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80380f:	89 14 24             	mov    %edx,(%esp)
  803812:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803816:	8b 44 24 04          	mov    0x4(%esp),%eax
  80381a:	8b 14 24             	mov    (%esp),%edx
  80381d:	83 c4 1c             	add    $0x1c,%esp
  803820:	5b                   	pop    %ebx
  803821:	5e                   	pop    %esi
  803822:	5f                   	pop    %edi
  803823:	5d                   	pop    %ebp
  803824:	c3                   	ret    
  803825:	8d 76 00             	lea    0x0(%esi),%esi
  803828:	2b 04 24             	sub    (%esp),%eax
  80382b:	19 fa                	sbb    %edi,%edx
  80382d:	89 d1                	mov    %edx,%ecx
  80382f:	89 c6                	mov    %eax,%esi
  803831:	e9 71 ff ff ff       	jmp    8037a7 <__umoddi3+0xb3>
  803836:	66 90                	xchg   %ax,%ax
  803838:	39 44 24 04          	cmp    %eax,0x4(%esp)
  80383c:	72 ea                	jb     803828 <__umoddi3+0x134>
  80383e:	89 d9                	mov    %ebx,%ecx
  803840:	e9 62 ff ff ff       	jmp    8037a7 <__umoddi3+0xb3>
