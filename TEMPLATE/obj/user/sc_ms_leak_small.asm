
obj/user/sc_ms_leak_small:     file format elf32-i386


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
  800031:	e8 fb 06 00 00       	call   800731 <libmain>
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
		int NumOfElements ;
		//2012: lock the interrupt
		sys_lock_cons();
  80004b:	e8 dc 27 00 00       	call   80282c <sys_lock_cons>
		{
			cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 00 38 80 00       	push   $0x803800
  800058:	e8 1e 0c 00 00       	call   800c7b <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 02 38 80 00       	push   $0x803802
  800068:	e8 0e 0c 00 00       	call   800c7b <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 18 38 80 00       	push   $0x803818
  800078:	e8 fe 0b 00 00       	call   800c7b <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 02 38 80 00       	push   $0x803802
  800088:	e8 ee 0b 00 00       	call   800c7b <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 00 38 80 00       	push   $0x803800
  800098:	e8 de 0b 00 00       	call   800c7b <cprintf>
  80009d:	83 c4 10             	add    $0x10,%esp
			if (numOfRep == 1)
  8000a0:	83 7d f0 01          	cmpl   $0x1,-0x10(%ebp)
  8000a4:	75 09                	jne    8000af <_main+0x77>
				NumOfElements = 4000;
  8000a6:	c7 45 ec a0 0f 00 00 	movl   $0xfa0,-0x14(%ebp)
  8000ad:	eb 0d                	jmp    8000bc <_main+0x84>
			else if (numOfRep == 2)
  8000af:	83 7d f0 02          	cmpl   $0x2,-0x10(%ebp)
  8000b3:	75 07                	jne    8000bc <_main+0x84>
				NumOfElements = 1000;
  8000b5:	c7 45 ec e8 03 00 00 	movl   $0x3e8,-0x14(%ebp)
			cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  8000bc:	83 ec 08             	sub    $0x8,%esp
  8000bf:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c2:	68 30 38 80 00       	push   $0x803830
  8000c7:	e8 af 0b 00 00       	call   800c7b <cprintf>
  8000cc:	83 c4 10             	add    $0x10,%esp
			//		cprintf("a) Ascending\n") ;
			//		cprintf("b) Descending\n") ;
			//		cprintf("c) Semi random\n");
			do
			{
				cprintf("Select: ") ;
  8000cf:	83 ec 0c             	sub    $0xc,%esp
  8000d2:	68 52 38 80 00       	push   $0x803852
  8000d7:	e8 9f 0b 00 00       	call   800c7b <cprintf>
  8000dc:	83 c4 10             	add    $0x10,%esp
				if (numOfRep == 1)
  8000df:	83 7d f0 01          	cmpl   $0x1,-0x10(%ebp)
  8000e3:	75 16                	jne    8000fb <_main+0xc3>
				{
					Chose = 'a' ;
  8000e5:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
					cprintf("a) Ascending\n");
  8000e9:	83 ec 0c             	sub    $0xc,%esp
  8000ec:	68 5b 38 80 00       	push   $0x80385b
  8000f1:	e8 85 0b 00 00       	call   800c7b <cprintf>
  8000f6:	83 c4 10             	add    $0x10,%esp
  8000f9:	eb 1a                	jmp    800115 <_main+0xdd>
				}
				else if (numOfRep == 2)
  8000fb:	83 7d f0 02          	cmpl   $0x2,-0x10(%ebp)
  8000ff:	75 14                	jne    800115 <_main+0xdd>
				{
					Chose = 'c' ;
  800101:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
					cprintf("c) Semi random\n");
  800105:	83 ec 0c             	sub    $0xc,%esp
  800108:	68 69 38 80 00       	push   $0x803869
  80010d:	e8 69 0b 00 00       	call   800c7b <cprintf>
  800112:	83 c4 10             	add    $0x10,%esp
				}
				//			cputchar(Chose);
				//			cputchar('\n');
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800115:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  800119:	74 0c                	je     800127 <_main+0xef>
  80011b:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  80011f:	74 06                	je     800127 <_main+0xef>
  800121:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  800125:	75 a8                	jne    8000cf <_main+0x97>

		}
		sys_unlock_cons();
  800127:	e8 1a 27 00 00       	call   802846 <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  80012c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80012f:	c1 e0 02             	shl    $0x2,%eax
  800132:	83 ec 0c             	sub    $0xc,%esp
  800135:	50                   	push   %eax
  800136:	e8 de 1a 00 00       	call   801c19 <malloc>
  80013b:	83 c4 10             	add    $0x10,%esp
  80013e:	89 45 e8             	mov    %eax,-0x18(%ebp)

		int  i ;
		switch (Chose)
  800141:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800145:	83 f8 62             	cmp    $0x62,%eax
  800148:	74 1d                	je     800167 <_main+0x12f>
  80014a:	83 f8 63             	cmp    $0x63,%eax
  80014d:	74 2b                	je     80017a <_main+0x142>
  80014f:	83 f8 61             	cmp    $0x61,%eax
  800152:	75 39                	jne    80018d <_main+0x155>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  800154:	83 ec 08             	sub    $0x8,%esp
  800157:	ff 75 ec             	pushl  -0x14(%ebp)
  80015a:	ff 75 e8             	pushl  -0x18(%ebp)
  80015d:	e8 f3 01 00 00       	call   800355 <InitializeAscending>
  800162:	83 c4 10             	add    $0x10,%esp
			break ;
  800165:	eb 37                	jmp    80019e <_main+0x166>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  800167:	83 ec 08             	sub    $0x8,%esp
  80016a:	ff 75 ec             	pushl  -0x14(%ebp)
  80016d:	ff 75 e8             	pushl  -0x18(%ebp)
  800170:	e8 11 02 00 00       	call   800386 <InitializeIdentical>
  800175:	83 c4 10             	add    $0x10,%esp
			break ;
  800178:	eb 24                	jmp    80019e <_main+0x166>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  80017a:	83 ec 08             	sub    $0x8,%esp
  80017d:	ff 75 ec             	pushl  -0x14(%ebp)
  800180:	ff 75 e8             	pushl  -0x18(%ebp)
  800183:	e8 33 02 00 00       	call   8003bb <InitializeSemiRandom>
  800188:	83 c4 10             	add    $0x10,%esp
			break ;
  80018b:	eb 11                	jmp    80019e <_main+0x166>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  80018d:	83 ec 08             	sub    $0x8,%esp
  800190:	ff 75 ec             	pushl  -0x14(%ebp)
  800193:	ff 75 e8             	pushl  -0x18(%ebp)
  800196:	e8 20 02 00 00       	call   8003bb <InitializeSemiRandom>
  80019b:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  80019e:	83 ec 04             	sub    $0x4,%esp
  8001a1:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a4:	6a 01                	push   $0x1
  8001a6:	ff 75 e8             	pushl  -0x18(%ebp)
  8001a9:	e8 ec 02 00 00       	call   80049a <MSort>
  8001ae:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001b1:	e8 76 26 00 00       	call   80282c <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001b6:	83 ec 0c             	sub    $0xc,%esp
  8001b9:	68 7c 38 80 00       	push   $0x80387c
  8001be:	e8 b8 0a 00 00       	call   800c7b <cprintf>
  8001c3:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8001c6:	e8 7b 26 00 00       	call   802846 <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001cb:	83 ec 08             	sub    $0x8,%esp
  8001ce:	ff 75 ec             	pushl  -0x14(%ebp)
  8001d1:	ff 75 e8             	pushl  -0x18(%ebp)
  8001d4:	e8 d2 00 00 00       	call   8002ab <CheckSorted>
  8001d9:	83 c4 10             	add    $0x10,%esp
  8001dc:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001df:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8001e3:	75 14                	jne    8001f9 <_main+0x1c1>
  8001e5:	83 ec 04             	sub    $0x4,%esp
  8001e8:	68 b0 38 80 00       	push   $0x8038b0
  8001ed:	6a 5c                	push   $0x5c
  8001ef:	68 d2 38 80 00       	push   $0x8038d2
  8001f4:	e8 b4 07 00 00       	call   8009ad <_panic>
		else
		{
			sys_lock_cons();
  8001f9:	e8 2e 26 00 00       	call   80282c <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  8001fe:	83 ec 0c             	sub    $0xc,%esp
  800201:	68 ec 38 80 00       	push   $0x8038ec
  800206:	e8 70 0a 00 00       	call   800c7b <cprintf>
  80020b:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  80020e:	83 ec 0c             	sub    $0xc,%esp
  800211:	68 20 39 80 00       	push   $0x803920
  800216:	e8 60 0a 00 00       	call   800c7b <cprintf>
  80021b:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  80021e:	83 ec 0c             	sub    $0xc,%esp
  800221:	68 54 39 80 00       	push   $0x803954
  800226:	e8 50 0a 00 00       	call   800c7b <cprintf>
  80022b:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  80022e:	e8 13 26 00 00       	call   802846 <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  800233:	e8 f4 25 00 00       	call   80282c <sys_lock_cons>
		{
			Chose = 0 ;
  800238:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  80023c:	eb 4a                	jmp    800288 <_main+0x250>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  80023e:	83 ec 0c             	sub    $0xc,%esp
  800241:	68 86 39 80 00       	push   $0x803986
  800246:	e8 30 0a 00 00       	call   800c7b <cprintf>
  80024b:	83 c4 10             	add    $0x10,%esp
				if (numOfRep == 1)
  80024e:	83 7d f0 01          	cmpl   $0x1,-0x10(%ebp)
  800252:	75 06                	jne    80025a <_main+0x222>
					Chose = 'y' ;
  800254:	c6 45 f7 79          	movb   $0x79,-0x9(%ebp)
  800258:	eb 04                	jmp    80025e <_main+0x226>
				else
					Chose = 'n' ;
  80025a:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
				cputchar(Chose);
  80025e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800262:	83 ec 0c             	sub    $0xc,%esp
  800265:	50                   	push   %eax
  800266:	e8 84 04 00 00       	call   8006ef <cputchar>
  80026b:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80026e:	83 ec 0c             	sub    $0xc,%esp
  800271:	6a 0a                	push   $0xa
  800273:	e8 77 04 00 00       	call   8006ef <cputchar>
  800278:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80027b:	83 ec 0c             	sub    $0xc,%esp
  80027e:	6a 0a                	push   $0xa
  800280:	e8 6a 04 00 00       	call   8006ef <cputchar>
  800285:	83 c4 10             	add    $0x10,%esp
		//free(Elements) ;

		sys_lock_cons();
		{
			Chose = 0 ;
			while (Chose != 'y' && Chose != 'n')
  800288:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  80028c:	74 06                	je     800294 <_main+0x25c>
  80028e:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  800292:	75 aa                	jne    80023e <_main+0x206>
				cputchar(Chose);
				cputchar('\n');
				cputchar('\n');
			}
		}
		sys_unlock_cons();
  800294:	e8 ad 25 00 00       	call   802846 <sys_unlock_cons>

	} while (Chose == 'y');
  800299:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  80029d:	0f 84 a5 fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  8002a3:	e8 04 29 00 00       	call   802bac <inctst>

}
  8002a8:	90                   	nop
  8002a9:	c9                   	leave  
  8002aa:	c3                   	ret    

008002ab <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8002ab:	55                   	push   %ebp
  8002ac:	89 e5                	mov    %esp,%ebp
  8002ae:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8002b1:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002b8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8002bf:	eb 33                	jmp    8002f4 <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8002c1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002c4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8002ce:	01 d0                	add    %edx,%eax
  8002d0:	8b 10                	mov    (%eax),%edx
  8002d2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002d5:	40                   	inc    %eax
  8002d6:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8002e0:	01 c8                	add    %ecx,%eax
  8002e2:	8b 00                	mov    (%eax),%eax
  8002e4:	39 c2                	cmp    %eax,%edx
  8002e6:	7e 09                	jle    8002f1 <CheckSorted+0x46>
		{
			Sorted = 0 ;
  8002e8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  8002ef:	eb 0c                	jmp    8002fd <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002f1:	ff 45 f8             	incl   -0x8(%ebp)
  8002f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f7:	48                   	dec    %eax
  8002f8:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8002fb:	7f c4                	jg     8002c1 <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  8002fd:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800300:	c9                   	leave  
  800301:	c3                   	ret    

00800302 <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  800302:	55                   	push   %ebp
  800303:	89 e5                	mov    %esp,%ebp
  800305:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800308:	8b 45 0c             	mov    0xc(%ebp),%eax
  80030b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800312:	8b 45 08             	mov    0x8(%ebp),%eax
  800315:	01 d0                	add    %edx,%eax
  800317:	8b 00                	mov    (%eax),%eax
  800319:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  80031c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80031f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800326:	8b 45 08             	mov    0x8(%ebp),%eax
  800329:	01 c2                	add    %eax,%edx
  80032b:	8b 45 10             	mov    0x10(%ebp),%eax
  80032e:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800335:	8b 45 08             	mov    0x8(%ebp),%eax
  800338:	01 c8                	add    %ecx,%eax
  80033a:	8b 00                	mov    (%eax),%eax
  80033c:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  80033e:	8b 45 10             	mov    0x10(%ebp),%eax
  800341:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800348:	8b 45 08             	mov    0x8(%ebp),%eax
  80034b:	01 c2                	add    %eax,%edx
  80034d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800350:	89 02                	mov    %eax,(%edx)
}
  800352:	90                   	nop
  800353:	c9                   	leave  
  800354:	c3                   	ret    

00800355 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  800355:	55                   	push   %ebp
  800356:	89 e5                	mov    %esp,%ebp
  800358:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  80035b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800362:	eb 17                	jmp    80037b <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  800364:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800367:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80036e:	8b 45 08             	mov    0x8(%ebp),%eax
  800371:	01 c2                	add    %eax,%edx
  800373:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800376:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800378:	ff 45 fc             	incl   -0x4(%ebp)
  80037b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80037e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800381:	7c e1                	jl     800364 <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  800383:	90                   	nop
  800384:	c9                   	leave  
  800385:	c3                   	ret    

00800386 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  800386:	55                   	push   %ebp
  800387:	89 e5                	mov    %esp,%ebp
  800389:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  80038c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800393:	eb 1b                	jmp    8003b0 <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  800395:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800398:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80039f:	8b 45 08             	mov    0x8(%ebp),%eax
  8003a2:	01 c2                	add    %eax,%edx
  8003a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003a7:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8003aa:	48                   	dec    %eax
  8003ab:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003ad:	ff 45 fc             	incl   -0x4(%ebp)
  8003b0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003b3:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8003b6:	7c dd                	jl     800395 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8003b8:	90                   	nop
  8003b9:	c9                   	leave  
  8003ba:	c3                   	ret    

008003bb <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8003bb:	55                   	push   %ebp
  8003bc:	89 e5                	mov    %esp,%ebp
  8003be:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8003c1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003c4:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8003c9:	f7 e9                	imul   %ecx
  8003cb:	c1 f9 1f             	sar    $0x1f,%ecx
  8003ce:	89 d0                	mov    %edx,%eax
  8003d0:	29 c8                	sub    %ecx,%eax
  8003d2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8003d5:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8003d9:	75 07                	jne    8003e2 <InitializeSemiRandom+0x27>
		Repetition = 3;
  8003db:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8003e2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003e9:	eb 1e                	jmp    800409 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  8003eb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003ee:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8003f8:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8003fb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003fe:	99                   	cltd   
  8003ff:	f7 7d f8             	idivl  -0x8(%ebp)
  800402:	89 d0                	mov    %edx,%eax
  800404:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
		Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800406:	ff 45 fc             	incl   -0x4(%ebp)
  800409:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80040c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80040f:	7c da                	jl     8003eb <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  800411:	90                   	nop
  800412:	c9                   	leave  
  800413:	c3                   	ret    

00800414 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800414:	55                   	push   %ebp
  800415:	89 e5                	mov    %esp,%ebp
  800417:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  80041a:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800421:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800428:	eb 42                	jmp    80046c <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  80042a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80042d:	99                   	cltd   
  80042e:	f7 7d f0             	idivl  -0x10(%ebp)
  800431:	89 d0                	mov    %edx,%eax
  800433:	85 c0                	test   %eax,%eax
  800435:	75 10                	jne    800447 <PrintElements+0x33>
			cprintf("\n");
  800437:	83 ec 0c             	sub    $0xc,%esp
  80043a:	68 00 38 80 00       	push   $0x803800
  80043f:	e8 37 08 00 00       	call   800c7b <cprintf>
  800444:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800447:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80044a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800451:	8b 45 08             	mov    0x8(%ebp),%eax
  800454:	01 d0                	add    %edx,%eax
  800456:	8b 00                	mov    (%eax),%eax
  800458:	83 ec 08             	sub    $0x8,%esp
  80045b:	50                   	push   %eax
  80045c:	68 a4 39 80 00       	push   $0x8039a4
  800461:	e8 15 08 00 00       	call   800c7b <cprintf>
  800466:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800469:	ff 45 f4             	incl   -0xc(%ebp)
  80046c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80046f:	48                   	dec    %eax
  800470:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  800473:	7f b5                	jg     80042a <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800475:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800478:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80047f:	8b 45 08             	mov    0x8(%ebp),%eax
  800482:	01 d0                	add    %edx,%eax
  800484:	8b 00                	mov    (%eax),%eax
  800486:	83 ec 08             	sub    $0x8,%esp
  800489:	50                   	push   %eax
  80048a:	68 a9 39 80 00       	push   $0x8039a9
  80048f:	e8 e7 07 00 00       	call   800c7b <cprintf>
  800494:	83 c4 10             	add    $0x10,%esp

}
  800497:	90                   	nop
  800498:	c9                   	leave  
  800499:	c3                   	ret    

0080049a <MSort>:


void MSort(int* A, int p, int r)
{
  80049a:	55                   	push   %ebp
  80049b:	89 e5                	mov    %esp,%ebp
  80049d:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  8004a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004a3:	3b 45 10             	cmp    0x10(%ebp),%eax
  8004a6:	7d 54                	jge    8004fc <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  8004a8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8004ae:	01 d0                	add    %edx,%eax
  8004b0:	89 c2                	mov    %eax,%edx
  8004b2:	c1 ea 1f             	shr    $0x1f,%edx
  8004b5:	01 d0                	add    %edx,%eax
  8004b7:	d1 f8                	sar    %eax
  8004b9:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  8004bc:	83 ec 04             	sub    $0x4,%esp
  8004bf:	ff 75 f4             	pushl  -0xc(%ebp)
  8004c2:	ff 75 0c             	pushl  0xc(%ebp)
  8004c5:	ff 75 08             	pushl  0x8(%ebp)
  8004c8:	e8 cd ff ff ff       	call   80049a <MSort>
  8004cd:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  8004d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004d3:	40                   	inc    %eax
  8004d4:	83 ec 04             	sub    $0x4,%esp
  8004d7:	ff 75 10             	pushl  0x10(%ebp)
  8004da:	50                   	push   %eax
  8004db:	ff 75 08             	pushl  0x8(%ebp)
  8004de:	e8 b7 ff ff ff       	call   80049a <MSort>
  8004e3:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  8004e6:	ff 75 10             	pushl  0x10(%ebp)
  8004e9:	ff 75 f4             	pushl  -0xc(%ebp)
  8004ec:	ff 75 0c             	pushl  0xc(%ebp)
  8004ef:	ff 75 08             	pushl  0x8(%ebp)
  8004f2:	e8 08 00 00 00       	call   8004ff <Merge>
  8004f7:	83 c4 10             	add    $0x10,%esp
  8004fa:	eb 01                	jmp    8004fd <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  8004fc:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  8004fd:	c9                   	leave  
  8004fe:	c3                   	ret    

008004ff <Merge>:

void Merge(int* A, int p, int q, int r)
{
  8004ff:	55                   	push   %ebp
  800500:	89 e5                	mov    %esp,%ebp
  800502:	83 ec 38             	sub    $0x38,%esp
	int leftCapacity = q - p + 1;
  800505:	8b 45 10             	mov    0x10(%ebp),%eax
  800508:	2b 45 0c             	sub    0xc(%ebp),%eax
  80050b:	40                   	inc    %eax
  80050c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	int rightCapacity = r - q;
  80050f:	8b 45 14             	mov    0x14(%ebp),%eax
  800512:	2b 45 10             	sub    0x10(%ebp),%eax
  800515:	89 45 dc             	mov    %eax,-0x24(%ebp)

	int leftIndex = 0;
  800518:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	int rightIndex = 0;
  80051f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	int* Left = malloc(sizeof(int) * leftCapacity);
  800526:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800529:	c1 e0 02             	shl    $0x2,%eax
  80052c:	83 ec 0c             	sub    $0xc,%esp
  80052f:	50                   	push   %eax
  800530:	e8 e4 16 00 00       	call   801c19 <malloc>
  800535:	83 c4 10             	add    $0x10,%esp
  800538:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  80053b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80053e:	c1 e0 02             	shl    $0x2,%eax
  800541:	83 ec 0c             	sub    $0xc,%esp
  800544:	50                   	push   %eax
  800545:	e8 cf 16 00 00       	call   801c19 <malloc>
  80054a:	83 c4 10             	add    $0x10,%esp
  80054d:	89 45 d4             	mov    %eax,-0x2c(%ebp)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  800550:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800557:	eb 2f                	jmp    800588 <Merge+0x89>
	{
		Left[i] = A[p + i - 1];
  800559:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80055c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800563:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800566:	01 c2                	add    %eax,%edx
  800568:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80056b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80056e:	01 c8                	add    %ecx,%eax
  800570:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800575:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80057c:	8b 45 08             	mov    0x8(%ebp),%eax
  80057f:	01 c8                	add    %ecx,%eax
  800581:	8b 00                	mov    (%eax),%eax
  800583:	89 02                	mov    %eax,(%edx)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  800585:	ff 45 ec             	incl   -0x14(%ebp)
  800588:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80058b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80058e:	7c c9                	jl     800559 <Merge+0x5a>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  800590:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800597:	eb 2a                	jmp    8005c3 <Merge+0xc4>
	{
		Right[j] = A[q + j];
  800599:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80059c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005a3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005a6:	01 c2                	add    %eax,%edx
  8005a8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8005ab:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005ae:	01 c8                	add    %ecx,%eax
  8005b0:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ba:	01 c8                	add    %ecx,%eax
  8005bc:	8b 00                	mov    (%eax),%eax
  8005be:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005c0:	ff 45 e8             	incl   -0x18(%ebp)
  8005c3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005c6:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005c9:	7c ce                	jl     800599 <Merge+0x9a>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8005cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ce:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8005d1:	e9 0a 01 00 00       	jmp    8006e0 <Merge+0x1e1>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  8005d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005d9:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8005dc:	0f 8d 95 00 00 00    	jge    800677 <Merge+0x178>
  8005e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005e5:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005e8:	0f 8d 89 00 00 00    	jge    800677 <Merge+0x178>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  8005ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005f1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005f8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8005fb:	01 d0                	add    %edx,%eax
  8005fd:	8b 10                	mov    (%eax),%edx
  8005ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800602:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800609:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80060c:	01 c8                	add    %ecx,%eax
  80060e:	8b 00                	mov    (%eax),%eax
  800610:	39 c2                	cmp    %eax,%edx
  800612:	7d 33                	jge    800647 <Merge+0x148>
			{
				A[k - 1] = Left[leftIndex++];
  800614:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800617:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80061c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800623:	8b 45 08             	mov    0x8(%ebp),%eax
  800626:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800629:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80062c:	8d 50 01             	lea    0x1(%eax),%edx
  80062f:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800632:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800639:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80063c:	01 d0                	add    %edx,%eax
  80063e:	8b 00                	mov    (%eax),%eax
  800640:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800642:	e9 96 00 00 00       	jmp    8006dd <Merge+0x1de>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  800647:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80064a:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80064f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800656:	8b 45 08             	mov    0x8(%ebp),%eax
  800659:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80065c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80065f:	8d 50 01             	lea    0x1(%eax),%edx
  800662:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800665:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80066c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80066f:	01 d0                	add    %edx,%eax
  800671:	8b 00                	mov    (%eax),%eax
  800673:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800675:	eb 66                	jmp    8006dd <Merge+0x1de>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  800677:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80067a:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80067d:	7d 30                	jge    8006af <Merge+0x1b0>
		{
			A[k - 1] = Left[leftIndex++];
  80067f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800682:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800687:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80068e:	8b 45 08             	mov    0x8(%ebp),%eax
  800691:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800694:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800697:	8d 50 01             	lea    0x1(%eax),%edx
  80069a:	89 55 f4             	mov    %edx,-0xc(%ebp)
  80069d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006a4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006a7:	01 d0                	add    %edx,%eax
  8006a9:	8b 00                	mov    (%eax),%eax
  8006ab:	89 01                	mov    %eax,(%ecx)
  8006ad:	eb 2e                	jmp    8006dd <Merge+0x1de>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  8006af:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006b2:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006b7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006be:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c1:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006c7:	8d 50 01             	lea    0x1(%eax),%edx
  8006ca:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8006cd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006d4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8006d7:	01 d0                	add    %edx,%eax
  8006d9:	8b 00                	mov    (%eax),%eax
  8006db:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8006dd:	ff 45 e4             	incl   -0x1c(%ebp)
  8006e0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006e3:	3b 45 14             	cmp    0x14(%ebp),%eax
  8006e6:	0f 8e ea fe ff ff    	jle    8005d6 <Merge+0xd7>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

}
  8006ec:	90                   	nop
  8006ed:	c9                   	leave  
  8006ee:	c3                   	ret    

008006ef <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8006ef:	55                   	push   %ebp
  8006f0:	89 e5                	mov    %esp,%ebp
  8006f2:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8006f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f8:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8006fb:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8006ff:	83 ec 0c             	sub    $0xc,%esp
  800702:	50                   	push   %eax
  800703:	e8 6c 22 00 00       	call   802974 <sys_cputc>
  800708:	83 c4 10             	add    $0x10,%esp
}
  80070b:	90                   	nop
  80070c:	c9                   	leave  
  80070d:	c3                   	ret    

0080070e <getchar>:


int
getchar(void)
{
  80070e:	55                   	push   %ebp
  80070f:	89 e5                	mov    %esp,%ebp
  800711:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  800714:	e8 fa 20 00 00       	call   802813 <sys_cgetc>
  800719:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80071c:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800720:	74 f2                	je     800714 <getchar+0x6>
	return c;
  800722:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800725:	c9                   	leave  
  800726:	c3                   	ret    

00800727 <iscons>:

int iscons(int fdnum)
{
  800727:	55                   	push   %ebp
  800728:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  80072a:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80072f:	5d                   	pop    %ebp
  800730:	c3                   	ret    

00800731 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800731:	55                   	push   %ebp
  800732:	89 e5                	mov    %esp,%ebp
  800734:	57                   	push   %edi
  800735:	56                   	push   %esi
  800736:	53                   	push   %ebx
  800737:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80073d:	e8 62 23 00 00       	call   802aa4 <sys_getenvindex>
  800742:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800745:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800748:	89 d0                	mov    %edx,%eax
  80074a:	c1 e0 03             	shl    $0x3,%eax
  80074d:	01 d0                	add    %edx,%eax
  80074f:	c1 e0 05             	shl    $0x5,%eax
  800752:	01 d0                	add    %edx,%eax
  800754:	c1 e0 04             	shl    $0x4,%eax
  800757:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80075c:	a3 24 50 80 00       	mov    %eax,0x805024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800761:	a1 24 50 80 00       	mov    0x805024,%eax
  800766:	8a 40 10             	mov    0x10(%eax),%al
  800769:	84 c0                	test   %al,%al
  80076b:	74 0d                	je     80077a <libmain+0x49>
		binaryname = myEnv->prog_name;
  80076d:	a1 24 50 80 00       	mov    0x805024,%eax
  800772:	83 c0 10             	add    $0x10,%eax
  800775:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80077a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80077e:	7e 0a                	jle    80078a <libmain+0x59>
		binaryname = argv[0];
  800780:	8b 45 0c             	mov    0xc(%ebp),%eax
  800783:	8b 00                	mov    (%eax),%eax
  800785:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  80078a:	83 ec 08             	sub    $0x8,%esp
  80078d:	ff 75 0c             	pushl  0xc(%ebp)
  800790:	ff 75 08             	pushl  0x8(%ebp)
  800793:	e8 a0 f8 ff ff       	call   800038 <_main>
  800798:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80079b:	a1 00 50 80 00       	mov    0x805000,%eax
  8007a0:	85 c0                	test   %eax,%eax
  8007a2:	0f 84 d3 01 00 00    	je     80097b <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007a8:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007ae:	bb 2b 3b 80 00       	mov    $0x803b2b,%ebx
  8007b3:	ba 0e 00 00 00       	mov    $0xe,%edx
  8007b8:	89 c7                	mov    %eax,%edi
  8007ba:	89 de                	mov    %ebx,%esi
  8007bc:	89 d1                	mov    %edx,%ecx
  8007be:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8007c0:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8007c6:	b9 56 00 00 00       	mov    $0x56,%ecx
  8007cb:	b0 00                	mov    $0x0,%al
  8007cd:	89 d7                	mov    %edx,%edi
  8007cf:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8007d1:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8007d8:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8007db:	83 ec 08             	sub    $0x8,%esp
  8007de:	50                   	push   %eax
  8007df:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007e5:	50                   	push   %eax
  8007e6:	e8 b9 24 00 00       	call   802ca4 <sys_utilities>
  8007eb:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8007ee:	e8 39 20 00 00       	call   80282c <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8007f3:	83 ec 0c             	sub    $0xc,%esp
  8007f6:	68 c8 39 80 00       	push   $0x8039c8
  8007fb:	e8 7b 04 00 00       	call   800c7b <cprintf>
  800800:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800803:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800806:	85 c0                	test   %eax,%eax
  800808:	74 58                	je     800862 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80080a:	e8 b3 24 00 00       	call   802cc2 <sys_get_optimal_num_faults>
  80080f:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800812:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800818:	bb 8f 3b 80 00       	mov    $0x803b8f,%ebx
  80081d:	ba 11 00 00 00       	mov    $0x11,%edx
  800822:	89 c7                	mov    %eax,%edi
  800824:	89 de                	mov    %ebx,%esi
  800826:	89 d1                	mov    %edx,%ecx
  800828:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80082a:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80082d:	b9 53 00 00 00       	mov    $0x53,%ecx
  800832:	b0 00                	mov    $0x0,%al
  800834:	89 d7                	mov    %edx,%edi
  800836:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800838:	83 ec 08             	sub    $0x8,%esp
  80083b:	ff 75 dc             	pushl  -0x24(%ebp)
  80083e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800844:	50                   	push   %eax
  800845:	e8 5a 24 00 00       	call   802ca4 <sys_utilities>
  80084a:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80084d:	83 ec 08             	sub    $0x8,%esp
  800850:	ff 75 dc             	pushl  -0x24(%ebp)
  800853:	68 f0 39 80 00       	push   $0x8039f0
  800858:	e8 1e 04 00 00       	call   800c7b <cprintf>
  80085d:	83 c4 10             	add    $0x10,%esp
  800860:	eb 59                	jmp    8008bb <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800862:	a1 24 50 80 00       	mov    0x805024,%eax
  800867:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  80086d:	a1 24 50 80 00       	mov    0x805024,%eax
  800872:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800878:	83 ec 04             	sub    $0x4,%esp
  80087b:	52                   	push   %edx
  80087c:	50                   	push   %eax
  80087d:	68 14 3a 80 00       	push   $0x803a14
  800882:	e8 f4 03 00 00       	call   800c7b <cprintf>
  800887:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80088a:	a1 24 50 80 00       	mov    0x805024,%eax
  80088f:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800895:	a1 24 50 80 00       	mov    0x805024,%eax
  80089a:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8008a0:	a1 24 50 80 00       	mov    0x805024,%eax
  8008a5:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8008ab:	51                   	push   %ecx
  8008ac:	52                   	push   %edx
  8008ad:	50                   	push   %eax
  8008ae:	68 40 3a 80 00       	push   $0x803a40
  8008b3:	e8 c3 03 00 00       	call   800c7b <cprintf>
  8008b8:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8008bb:	a1 24 50 80 00       	mov    0x805024,%eax
  8008c0:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8008c6:	83 ec 08             	sub    $0x8,%esp
  8008c9:	50                   	push   %eax
  8008ca:	68 9d 3a 80 00       	push   $0x803a9d
  8008cf:	e8 a7 03 00 00       	call   800c7b <cprintf>
  8008d4:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8008d7:	83 ec 0c             	sub    $0xc,%esp
  8008da:	68 b6 3a 80 00       	push   $0x803ab6
  8008df:	e8 97 03 00 00       	call   800c7b <cprintf>
  8008e4:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8008e7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8008ee:	eb 28                	jmp    800918 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8008f0:	a1 24 50 80 00       	mov    0x805024,%eax
  8008f5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8008f8:	81 c2 74 04 00 00    	add    $0x474,%edx
  8008fe:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800901:	83 ec 04             	sub    $0x4,%esp
  800904:	50                   	push   %eax
  800905:	ff 75 e4             	pushl  -0x1c(%ebp)
  800908:	68 d2 3a 80 00       	push   $0x803ad2
  80090d:	e8 69 03 00 00       	call   800c7b <cprintf>
  800912:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800915:	ff 45 e4             	incl   -0x1c(%ebp)
  800918:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80091c:	7e d2                	jle    8008f0 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80091e:	83 ec 0c             	sub    $0xc,%esp
  800921:	68 e1 3a 80 00       	push   $0x803ae1
  800926:	e8 50 03 00 00       	call   800c7b <cprintf>
  80092b:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80092e:	a1 24 50 80 00       	mov    0x805024,%eax
  800933:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800939:	83 ec 08             	sub    $0x8,%esp
  80093c:	50                   	push   %eax
  80093d:	68 e8 3a 80 00       	push   $0x803ae8
  800942:	e8 34 03 00 00       	call   800c7b <cprintf>
  800947:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80094a:	a1 24 50 80 00       	mov    0x805024,%eax
  80094f:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800955:	83 ec 08             	sub    $0x8,%esp
  800958:	50                   	push   %eax
  800959:	68 08 3b 80 00       	push   $0x803b08
  80095e:	e8 18 03 00 00       	call   800c7b <cprintf>
  800963:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800966:	83 ec 0c             	sub    $0xc,%esp
  800969:	68 c8 39 80 00       	push   $0x8039c8
  80096e:	e8 08 03 00 00       	call   800c7b <cprintf>
  800973:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800976:	e8 cb 1e 00 00       	call   802846 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80097b:	e8 1f 00 00 00       	call   80099f <exit>
}
  800980:	90                   	nop
  800981:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800984:	5b                   	pop    %ebx
  800985:	5e                   	pop    %esi
  800986:	5f                   	pop    %edi
  800987:	5d                   	pop    %ebp
  800988:	c3                   	ret    

00800989 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800989:	55                   	push   %ebp
  80098a:	89 e5                	mov    %esp,%ebp
  80098c:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80098f:	83 ec 0c             	sub    $0xc,%esp
  800992:	6a 00                	push   $0x0
  800994:	e8 d7 20 00 00       	call   802a70 <sys_destroy_env>
  800999:	83 c4 10             	add    $0x10,%esp
}
  80099c:	90                   	nop
  80099d:	c9                   	leave  
  80099e:	c3                   	ret    

0080099f <exit>:

void
exit(void)
{
  80099f:	55                   	push   %ebp
  8009a0:	89 e5                	mov    %esp,%ebp
  8009a2:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009a5:	e8 2c 21 00 00       	call   802ad6 <sys_exit_env>
}
  8009aa:	90                   	nop
  8009ab:	c9                   	leave  
  8009ac:	c3                   	ret    

008009ad <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8009ad:	55                   	push   %ebp
  8009ae:	89 e5                	mov    %esp,%ebp
  8009b0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009b3:	8d 45 10             	lea    0x10(%ebp),%eax
  8009b6:	83 c0 04             	add    $0x4,%eax
  8009b9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009bc:	a1 28 51 90 00       	mov    0x905128,%eax
  8009c1:	85 c0                	test   %eax,%eax
  8009c3:	74 16                	je     8009db <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009c5:	a1 28 51 90 00       	mov    0x905128,%eax
  8009ca:	83 ec 08             	sub    $0x8,%esp
  8009cd:	50                   	push   %eax
  8009ce:	68 f4 3b 80 00       	push   $0x803bf4
  8009d3:	e8 a3 02 00 00       	call   800c7b <cprintf>
  8009d8:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009db:	a1 04 50 80 00       	mov    0x805004,%eax
  8009e0:	83 ec 0c             	sub    $0xc,%esp
  8009e3:	ff 75 0c             	pushl  0xc(%ebp)
  8009e6:	ff 75 08             	pushl  0x8(%ebp)
  8009e9:	50                   	push   %eax
  8009ea:	68 fc 3b 80 00       	push   $0x803bfc
  8009ef:	6a 74                	push   $0x74
  8009f1:	e8 b2 02 00 00       	call   800ca8 <cprintf_colored>
  8009f6:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8009f9:	8b 45 10             	mov    0x10(%ebp),%eax
  8009fc:	83 ec 08             	sub    $0x8,%esp
  8009ff:	ff 75 f4             	pushl  -0xc(%ebp)
  800a02:	50                   	push   %eax
  800a03:	e8 04 02 00 00       	call   800c0c <vcprintf>
  800a08:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a0b:	83 ec 08             	sub    $0x8,%esp
  800a0e:	6a 00                	push   $0x0
  800a10:	68 24 3c 80 00       	push   $0x803c24
  800a15:	e8 f2 01 00 00       	call   800c0c <vcprintf>
  800a1a:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a1d:	e8 7d ff ff ff       	call   80099f <exit>

	// should not return here
	while (1) ;
  800a22:	eb fe                	jmp    800a22 <_panic+0x75>

00800a24 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a24:	55                   	push   %ebp
  800a25:	89 e5                	mov    %esp,%ebp
  800a27:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a2a:	a1 24 50 80 00       	mov    0x805024,%eax
  800a2f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a35:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a38:	39 c2                	cmp    %eax,%edx
  800a3a:	74 14                	je     800a50 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a3c:	83 ec 04             	sub    $0x4,%esp
  800a3f:	68 28 3c 80 00       	push   $0x803c28
  800a44:	6a 26                	push   $0x26
  800a46:	68 74 3c 80 00       	push   $0x803c74
  800a4b:	e8 5d ff ff ff       	call   8009ad <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a50:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a57:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a5e:	e9 c5 00 00 00       	jmp    800b28 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a63:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a66:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a70:	01 d0                	add    %edx,%eax
  800a72:	8b 00                	mov    (%eax),%eax
  800a74:	85 c0                	test   %eax,%eax
  800a76:	75 08                	jne    800a80 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800a78:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800a7b:	e9 a5 00 00 00       	jmp    800b25 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800a80:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a87:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800a8e:	eb 69                	jmp    800af9 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800a90:	a1 24 50 80 00       	mov    0x805024,%eax
  800a95:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800a9b:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800a9e:	89 d0                	mov    %edx,%eax
  800aa0:	01 c0                	add    %eax,%eax
  800aa2:	01 d0                	add    %edx,%eax
  800aa4:	c1 e0 03             	shl    $0x3,%eax
  800aa7:	01 c8                	add    %ecx,%eax
  800aa9:	8a 40 04             	mov    0x4(%eax),%al
  800aac:	84 c0                	test   %al,%al
  800aae:	75 46                	jne    800af6 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800ab0:	a1 24 50 80 00       	mov    0x805024,%eax
  800ab5:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800abb:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800abe:	89 d0                	mov    %edx,%eax
  800ac0:	01 c0                	add    %eax,%eax
  800ac2:	01 d0                	add    %edx,%eax
  800ac4:	c1 e0 03             	shl    $0x3,%eax
  800ac7:	01 c8                	add    %ecx,%eax
  800ac9:	8b 00                	mov    (%eax),%eax
  800acb:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800ace:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800ad1:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800ad6:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800ad8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800adb:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800ae2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae5:	01 c8                	add    %ecx,%eax
  800ae7:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800ae9:	39 c2                	cmp    %eax,%edx
  800aeb:	75 09                	jne    800af6 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800aed:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800af4:	eb 15                	jmp    800b0b <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800af6:	ff 45 e8             	incl   -0x18(%ebp)
  800af9:	a1 24 50 80 00       	mov    0x805024,%eax
  800afe:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b04:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b07:	39 c2                	cmp    %eax,%edx
  800b09:	77 85                	ja     800a90 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b0b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b0f:	75 14                	jne    800b25 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b11:	83 ec 04             	sub    $0x4,%esp
  800b14:	68 80 3c 80 00       	push   $0x803c80
  800b19:	6a 3a                	push   $0x3a
  800b1b:	68 74 3c 80 00       	push   $0x803c74
  800b20:	e8 88 fe ff ff       	call   8009ad <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b25:	ff 45 f0             	incl   -0x10(%ebp)
  800b28:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b2b:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b2e:	0f 8c 2f ff ff ff    	jl     800a63 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b34:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b3b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b42:	eb 26                	jmp    800b6a <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b44:	a1 24 50 80 00       	mov    0x805024,%eax
  800b49:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800b4f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b52:	89 d0                	mov    %edx,%eax
  800b54:	01 c0                	add    %eax,%eax
  800b56:	01 d0                	add    %edx,%eax
  800b58:	c1 e0 03             	shl    $0x3,%eax
  800b5b:	01 c8                	add    %ecx,%eax
  800b5d:	8a 40 04             	mov    0x4(%eax),%al
  800b60:	3c 01                	cmp    $0x1,%al
  800b62:	75 03                	jne    800b67 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b64:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b67:	ff 45 e0             	incl   -0x20(%ebp)
  800b6a:	a1 24 50 80 00       	mov    0x805024,%eax
  800b6f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b75:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b78:	39 c2                	cmp    %eax,%edx
  800b7a:	77 c8                	ja     800b44 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800b7c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b7f:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800b82:	74 14                	je     800b98 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800b84:	83 ec 04             	sub    $0x4,%esp
  800b87:	68 d4 3c 80 00       	push   $0x803cd4
  800b8c:	6a 44                	push   $0x44
  800b8e:	68 74 3c 80 00       	push   $0x803c74
  800b93:	e8 15 fe ff ff       	call   8009ad <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800b98:	90                   	nop
  800b99:	c9                   	leave  
  800b9a:	c3                   	ret    

00800b9b <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800b9b:	55                   	push   %ebp
  800b9c:	89 e5                	mov    %esp,%ebp
  800b9e:	53                   	push   %ebx
  800b9f:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800ba2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ba5:	8b 00                	mov    (%eax),%eax
  800ba7:	8d 48 01             	lea    0x1(%eax),%ecx
  800baa:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bad:	89 0a                	mov    %ecx,(%edx)
  800baf:	8b 55 08             	mov    0x8(%ebp),%edx
  800bb2:	88 d1                	mov    %dl,%cl
  800bb4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bb7:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800bbb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bbe:	8b 00                	mov    (%eax),%eax
  800bc0:	3d ff 00 00 00       	cmp    $0xff,%eax
  800bc5:	75 30                	jne    800bf7 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800bc7:	8b 15 2c 51 90 00    	mov    0x90512c,%edx
  800bcd:	a0 40 50 90 00       	mov    0x905040,%al
  800bd2:	0f b6 c0             	movzbl %al,%eax
  800bd5:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bd8:	8b 09                	mov    (%ecx),%ecx
  800bda:	89 cb                	mov    %ecx,%ebx
  800bdc:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bdf:	83 c1 08             	add    $0x8,%ecx
  800be2:	52                   	push   %edx
  800be3:	50                   	push   %eax
  800be4:	53                   	push   %ebx
  800be5:	51                   	push   %ecx
  800be6:	e8 fd 1b 00 00       	call   8027e8 <sys_cputs>
  800beb:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800bee:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800bf7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bfa:	8b 40 04             	mov    0x4(%eax),%eax
  800bfd:	8d 50 01             	lea    0x1(%eax),%edx
  800c00:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c03:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c06:	90                   	nop
  800c07:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c0a:	c9                   	leave  
  800c0b:	c3                   	ret    

00800c0c <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c0c:	55                   	push   %ebp
  800c0d:	89 e5                	mov    %esp,%ebp
  800c0f:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c15:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c1c:	00 00 00 
	b.cnt = 0;
  800c1f:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c26:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c29:	ff 75 0c             	pushl  0xc(%ebp)
  800c2c:	ff 75 08             	pushl  0x8(%ebp)
  800c2f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c35:	50                   	push   %eax
  800c36:	68 9b 0b 80 00       	push   $0x800b9b
  800c3b:	e8 5a 02 00 00       	call   800e9a <vprintfmt>
  800c40:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c43:	8b 15 2c 51 90 00    	mov    0x90512c,%edx
  800c49:	a0 40 50 90 00       	mov    0x905040,%al
  800c4e:	0f b6 c0             	movzbl %al,%eax
  800c51:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c57:	52                   	push   %edx
  800c58:	50                   	push   %eax
  800c59:	51                   	push   %ecx
  800c5a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c60:	83 c0 08             	add    $0x8,%eax
  800c63:	50                   	push   %eax
  800c64:	e8 7f 1b 00 00       	call   8027e8 <sys_cputs>
  800c69:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c6c:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
	return b.cnt;
  800c73:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800c79:	c9                   	leave  
  800c7a:	c3                   	ret    

00800c7b <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800c7b:	55                   	push   %ebp
  800c7c:	89 e5                	mov    %esp,%ebp
  800c7e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c81:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	va_start(ap, fmt);
  800c88:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c8b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800c8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c91:	83 ec 08             	sub    $0x8,%esp
  800c94:	ff 75 f4             	pushl  -0xc(%ebp)
  800c97:	50                   	push   %eax
  800c98:	e8 6f ff ff ff       	call   800c0c <vcprintf>
  800c9d:	83 c4 10             	add    $0x10,%esp
  800ca0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800ca3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ca6:	c9                   	leave  
  800ca7:	c3                   	ret    

00800ca8 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800ca8:	55                   	push   %ebp
  800ca9:	89 e5                	mov    %esp,%ebp
  800cab:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cae:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800cb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb8:	c1 e0 08             	shl    $0x8,%eax
  800cbb:	a3 2c 51 90 00       	mov    %eax,0x90512c
	va_start(ap, fmt);
  800cc0:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cc3:	83 c0 04             	add    $0x4,%eax
  800cc6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ccc:	83 ec 08             	sub    $0x8,%esp
  800ccf:	ff 75 f4             	pushl  -0xc(%ebp)
  800cd2:	50                   	push   %eax
  800cd3:	e8 34 ff ff ff       	call   800c0c <vcprintf>
  800cd8:	83 c4 10             	add    $0x10,%esp
  800cdb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800cde:	c7 05 2c 51 90 00 00 	movl   $0x700,0x90512c
  800ce5:	07 00 00 

	return cnt;
  800ce8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ceb:	c9                   	leave  
  800cec:	c3                   	ret    

00800ced <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800ced:	55                   	push   %ebp
  800cee:	89 e5                	mov    %esp,%ebp
  800cf0:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800cf3:	e8 34 1b 00 00       	call   80282c <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800cf8:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cfb:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800cfe:	8b 45 08             	mov    0x8(%ebp),%eax
  800d01:	83 ec 08             	sub    $0x8,%esp
  800d04:	ff 75 f4             	pushl  -0xc(%ebp)
  800d07:	50                   	push   %eax
  800d08:	e8 ff fe ff ff       	call   800c0c <vcprintf>
  800d0d:	83 c4 10             	add    $0x10,%esp
  800d10:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d13:	e8 2e 1b 00 00       	call   802846 <sys_unlock_cons>
	return cnt;
  800d18:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d1b:	c9                   	leave  
  800d1c:	c3                   	ret    

00800d1d <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d1d:	55                   	push   %ebp
  800d1e:	89 e5                	mov    %esp,%ebp
  800d20:	53                   	push   %ebx
  800d21:	83 ec 14             	sub    $0x14,%esp
  800d24:	8b 45 10             	mov    0x10(%ebp),%eax
  800d27:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d2a:	8b 45 14             	mov    0x14(%ebp),%eax
  800d2d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d30:	8b 45 18             	mov    0x18(%ebp),%eax
  800d33:	ba 00 00 00 00       	mov    $0x0,%edx
  800d38:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d3b:	77 55                	ja     800d92 <printnum+0x75>
  800d3d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d40:	72 05                	jb     800d47 <printnum+0x2a>
  800d42:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d45:	77 4b                	ja     800d92 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d47:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d4a:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d4d:	8b 45 18             	mov    0x18(%ebp),%eax
  800d50:	ba 00 00 00 00       	mov    $0x0,%edx
  800d55:	52                   	push   %edx
  800d56:	50                   	push   %eax
  800d57:	ff 75 f4             	pushl  -0xc(%ebp)
  800d5a:	ff 75 f0             	pushl  -0x10(%ebp)
  800d5d:	e8 2e 28 00 00       	call   803590 <__udivdi3>
  800d62:	83 c4 10             	add    $0x10,%esp
  800d65:	83 ec 04             	sub    $0x4,%esp
  800d68:	ff 75 20             	pushl  0x20(%ebp)
  800d6b:	53                   	push   %ebx
  800d6c:	ff 75 18             	pushl  0x18(%ebp)
  800d6f:	52                   	push   %edx
  800d70:	50                   	push   %eax
  800d71:	ff 75 0c             	pushl  0xc(%ebp)
  800d74:	ff 75 08             	pushl  0x8(%ebp)
  800d77:	e8 a1 ff ff ff       	call   800d1d <printnum>
  800d7c:	83 c4 20             	add    $0x20,%esp
  800d7f:	eb 1a                	jmp    800d9b <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800d81:	83 ec 08             	sub    $0x8,%esp
  800d84:	ff 75 0c             	pushl  0xc(%ebp)
  800d87:	ff 75 20             	pushl  0x20(%ebp)
  800d8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8d:	ff d0                	call   *%eax
  800d8f:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800d92:	ff 4d 1c             	decl   0x1c(%ebp)
  800d95:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800d99:	7f e6                	jg     800d81 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800d9b:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800d9e:	bb 00 00 00 00       	mov    $0x0,%ebx
  800da3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800da6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800da9:	53                   	push   %ebx
  800daa:	51                   	push   %ecx
  800dab:	52                   	push   %edx
  800dac:	50                   	push   %eax
  800dad:	e8 ee 28 00 00       	call   8036a0 <__umoddi3>
  800db2:	83 c4 10             	add    $0x10,%esp
  800db5:	05 34 3f 80 00       	add    $0x803f34,%eax
  800dba:	8a 00                	mov    (%eax),%al
  800dbc:	0f be c0             	movsbl %al,%eax
  800dbf:	83 ec 08             	sub    $0x8,%esp
  800dc2:	ff 75 0c             	pushl  0xc(%ebp)
  800dc5:	50                   	push   %eax
  800dc6:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc9:	ff d0                	call   *%eax
  800dcb:	83 c4 10             	add    $0x10,%esp
}
  800dce:	90                   	nop
  800dcf:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800dd2:	c9                   	leave  
  800dd3:	c3                   	ret    

00800dd4 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800dd4:	55                   	push   %ebp
  800dd5:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800dd7:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800ddb:	7e 1c                	jle    800df9 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800ddd:	8b 45 08             	mov    0x8(%ebp),%eax
  800de0:	8b 00                	mov    (%eax),%eax
  800de2:	8d 50 08             	lea    0x8(%eax),%edx
  800de5:	8b 45 08             	mov    0x8(%ebp),%eax
  800de8:	89 10                	mov    %edx,(%eax)
  800dea:	8b 45 08             	mov    0x8(%ebp),%eax
  800ded:	8b 00                	mov    (%eax),%eax
  800def:	83 e8 08             	sub    $0x8,%eax
  800df2:	8b 50 04             	mov    0x4(%eax),%edx
  800df5:	8b 00                	mov    (%eax),%eax
  800df7:	eb 40                	jmp    800e39 <getuint+0x65>
	else if (lflag)
  800df9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800dfd:	74 1e                	je     800e1d <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800dff:	8b 45 08             	mov    0x8(%ebp),%eax
  800e02:	8b 00                	mov    (%eax),%eax
  800e04:	8d 50 04             	lea    0x4(%eax),%edx
  800e07:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0a:	89 10                	mov    %edx,(%eax)
  800e0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0f:	8b 00                	mov    (%eax),%eax
  800e11:	83 e8 04             	sub    $0x4,%eax
  800e14:	8b 00                	mov    (%eax),%eax
  800e16:	ba 00 00 00 00       	mov    $0x0,%edx
  800e1b:	eb 1c                	jmp    800e39 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e20:	8b 00                	mov    (%eax),%eax
  800e22:	8d 50 04             	lea    0x4(%eax),%edx
  800e25:	8b 45 08             	mov    0x8(%ebp),%eax
  800e28:	89 10                	mov    %edx,(%eax)
  800e2a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2d:	8b 00                	mov    (%eax),%eax
  800e2f:	83 e8 04             	sub    $0x4,%eax
  800e32:	8b 00                	mov    (%eax),%eax
  800e34:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e39:	5d                   	pop    %ebp
  800e3a:	c3                   	ret    

00800e3b <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e3b:	55                   	push   %ebp
  800e3c:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e3e:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e42:	7e 1c                	jle    800e60 <getint+0x25>
		return va_arg(*ap, long long);
  800e44:	8b 45 08             	mov    0x8(%ebp),%eax
  800e47:	8b 00                	mov    (%eax),%eax
  800e49:	8d 50 08             	lea    0x8(%eax),%edx
  800e4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4f:	89 10                	mov    %edx,(%eax)
  800e51:	8b 45 08             	mov    0x8(%ebp),%eax
  800e54:	8b 00                	mov    (%eax),%eax
  800e56:	83 e8 08             	sub    $0x8,%eax
  800e59:	8b 50 04             	mov    0x4(%eax),%edx
  800e5c:	8b 00                	mov    (%eax),%eax
  800e5e:	eb 38                	jmp    800e98 <getint+0x5d>
	else if (lflag)
  800e60:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e64:	74 1a                	je     800e80 <getint+0x45>
		return va_arg(*ap, long);
  800e66:	8b 45 08             	mov    0x8(%ebp),%eax
  800e69:	8b 00                	mov    (%eax),%eax
  800e6b:	8d 50 04             	lea    0x4(%eax),%edx
  800e6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e71:	89 10                	mov    %edx,(%eax)
  800e73:	8b 45 08             	mov    0x8(%ebp),%eax
  800e76:	8b 00                	mov    (%eax),%eax
  800e78:	83 e8 04             	sub    $0x4,%eax
  800e7b:	8b 00                	mov    (%eax),%eax
  800e7d:	99                   	cltd   
  800e7e:	eb 18                	jmp    800e98 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800e80:	8b 45 08             	mov    0x8(%ebp),%eax
  800e83:	8b 00                	mov    (%eax),%eax
  800e85:	8d 50 04             	lea    0x4(%eax),%edx
  800e88:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8b:	89 10                	mov    %edx,(%eax)
  800e8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e90:	8b 00                	mov    (%eax),%eax
  800e92:	83 e8 04             	sub    $0x4,%eax
  800e95:	8b 00                	mov    (%eax),%eax
  800e97:	99                   	cltd   
}
  800e98:	5d                   	pop    %ebp
  800e99:	c3                   	ret    

00800e9a <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800e9a:	55                   	push   %ebp
  800e9b:	89 e5                	mov    %esp,%ebp
  800e9d:	56                   	push   %esi
  800e9e:	53                   	push   %ebx
  800e9f:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ea2:	eb 17                	jmp    800ebb <vprintfmt+0x21>
			if (ch == '\0')
  800ea4:	85 db                	test   %ebx,%ebx
  800ea6:	0f 84 c1 03 00 00    	je     80126d <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800eac:	83 ec 08             	sub    $0x8,%esp
  800eaf:	ff 75 0c             	pushl  0xc(%ebp)
  800eb2:	53                   	push   %ebx
  800eb3:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb6:	ff d0                	call   *%eax
  800eb8:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ebb:	8b 45 10             	mov    0x10(%ebp),%eax
  800ebe:	8d 50 01             	lea    0x1(%eax),%edx
  800ec1:	89 55 10             	mov    %edx,0x10(%ebp)
  800ec4:	8a 00                	mov    (%eax),%al
  800ec6:	0f b6 d8             	movzbl %al,%ebx
  800ec9:	83 fb 25             	cmp    $0x25,%ebx
  800ecc:	75 d6                	jne    800ea4 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800ece:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800ed2:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800ed9:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800ee0:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800ee7:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800eee:	8b 45 10             	mov    0x10(%ebp),%eax
  800ef1:	8d 50 01             	lea    0x1(%eax),%edx
  800ef4:	89 55 10             	mov    %edx,0x10(%ebp)
  800ef7:	8a 00                	mov    (%eax),%al
  800ef9:	0f b6 d8             	movzbl %al,%ebx
  800efc:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800eff:	83 f8 5b             	cmp    $0x5b,%eax
  800f02:	0f 87 3d 03 00 00    	ja     801245 <vprintfmt+0x3ab>
  800f08:	8b 04 85 58 3f 80 00 	mov    0x803f58(,%eax,4),%eax
  800f0f:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f11:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f15:	eb d7                	jmp    800eee <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f17:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f1b:	eb d1                	jmp    800eee <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f1d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f24:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f27:	89 d0                	mov    %edx,%eax
  800f29:	c1 e0 02             	shl    $0x2,%eax
  800f2c:	01 d0                	add    %edx,%eax
  800f2e:	01 c0                	add    %eax,%eax
  800f30:	01 d8                	add    %ebx,%eax
  800f32:	83 e8 30             	sub    $0x30,%eax
  800f35:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f38:	8b 45 10             	mov    0x10(%ebp),%eax
  800f3b:	8a 00                	mov    (%eax),%al
  800f3d:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f40:	83 fb 2f             	cmp    $0x2f,%ebx
  800f43:	7e 3e                	jle    800f83 <vprintfmt+0xe9>
  800f45:	83 fb 39             	cmp    $0x39,%ebx
  800f48:	7f 39                	jg     800f83 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f4a:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f4d:	eb d5                	jmp    800f24 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f4f:	8b 45 14             	mov    0x14(%ebp),%eax
  800f52:	83 c0 04             	add    $0x4,%eax
  800f55:	89 45 14             	mov    %eax,0x14(%ebp)
  800f58:	8b 45 14             	mov    0x14(%ebp),%eax
  800f5b:	83 e8 04             	sub    $0x4,%eax
  800f5e:	8b 00                	mov    (%eax),%eax
  800f60:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f63:	eb 1f                	jmp    800f84 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f65:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f69:	79 83                	jns    800eee <vprintfmt+0x54>
				width = 0;
  800f6b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f72:	e9 77 ff ff ff       	jmp    800eee <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800f77:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800f7e:	e9 6b ff ff ff       	jmp    800eee <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800f83:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800f84:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f88:	0f 89 60 ff ff ff    	jns    800eee <vprintfmt+0x54>
				width = precision, precision = -1;
  800f8e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f91:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800f94:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800f9b:	e9 4e ff ff ff       	jmp    800eee <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800fa0:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800fa3:	e9 46 ff ff ff       	jmp    800eee <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800fa8:	8b 45 14             	mov    0x14(%ebp),%eax
  800fab:	83 c0 04             	add    $0x4,%eax
  800fae:	89 45 14             	mov    %eax,0x14(%ebp)
  800fb1:	8b 45 14             	mov    0x14(%ebp),%eax
  800fb4:	83 e8 04             	sub    $0x4,%eax
  800fb7:	8b 00                	mov    (%eax),%eax
  800fb9:	83 ec 08             	sub    $0x8,%esp
  800fbc:	ff 75 0c             	pushl  0xc(%ebp)
  800fbf:	50                   	push   %eax
  800fc0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc3:	ff d0                	call   *%eax
  800fc5:	83 c4 10             	add    $0x10,%esp
			break;
  800fc8:	e9 9b 02 00 00       	jmp    801268 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800fcd:	8b 45 14             	mov    0x14(%ebp),%eax
  800fd0:	83 c0 04             	add    $0x4,%eax
  800fd3:	89 45 14             	mov    %eax,0x14(%ebp)
  800fd6:	8b 45 14             	mov    0x14(%ebp),%eax
  800fd9:	83 e8 04             	sub    $0x4,%eax
  800fdc:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800fde:	85 db                	test   %ebx,%ebx
  800fe0:	79 02                	jns    800fe4 <vprintfmt+0x14a>
				err = -err;
  800fe2:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800fe4:	83 fb 64             	cmp    $0x64,%ebx
  800fe7:	7f 0b                	jg     800ff4 <vprintfmt+0x15a>
  800fe9:	8b 34 9d a0 3d 80 00 	mov    0x803da0(,%ebx,4),%esi
  800ff0:	85 f6                	test   %esi,%esi
  800ff2:	75 19                	jne    80100d <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800ff4:	53                   	push   %ebx
  800ff5:	68 45 3f 80 00       	push   $0x803f45
  800ffa:	ff 75 0c             	pushl  0xc(%ebp)
  800ffd:	ff 75 08             	pushl  0x8(%ebp)
  801000:	e8 70 02 00 00       	call   801275 <printfmt>
  801005:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801008:	e9 5b 02 00 00       	jmp    801268 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80100d:	56                   	push   %esi
  80100e:	68 4e 3f 80 00       	push   $0x803f4e
  801013:	ff 75 0c             	pushl  0xc(%ebp)
  801016:	ff 75 08             	pushl  0x8(%ebp)
  801019:	e8 57 02 00 00       	call   801275 <printfmt>
  80101e:	83 c4 10             	add    $0x10,%esp
			break;
  801021:	e9 42 02 00 00       	jmp    801268 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801026:	8b 45 14             	mov    0x14(%ebp),%eax
  801029:	83 c0 04             	add    $0x4,%eax
  80102c:	89 45 14             	mov    %eax,0x14(%ebp)
  80102f:	8b 45 14             	mov    0x14(%ebp),%eax
  801032:	83 e8 04             	sub    $0x4,%eax
  801035:	8b 30                	mov    (%eax),%esi
  801037:	85 f6                	test   %esi,%esi
  801039:	75 05                	jne    801040 <vprintfmt+0x1a6>
				p = "(null)";
  80103b:	be 51 3f 80 00       	mov    $0x803f51,%esi
			if (width > 0 && padc != '-')
  801040:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801044:	7e 6d                	jle    8010b3 <vprintfmt+0x219>
  801046:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80104a:	74 67                	je     8010b3 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80104c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80104f:	83 ec 08             	sub    $0x8,%esp
  801052:	50                   	push   %eax
  801053:	56                   	push   %esi
  801054:	e8 1e 03 00 00       	call   801377 <strnlen>
  801059:	83 c4 10             	add    $0x10,%esp
  80105c:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80105f:	eb 16                	jmp    801077 <vprintfmt+0x1dd>
					putch(padc, putdat);
  801061:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801065:	83 ec 08             	sub    $0x8,%esp
  801068:	ff 75 0c             	pushl  0xc(%ebp)
  80106b:	50                   	push   %eax
  80106c:	8b 45 08             	mov    0x8(%ebp),%eax
  80106f:	ff d0                	call   *%eax
  801071:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801074:	ff 4d e4             	decl   -0x1c(%ebp)
  801077:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80107b:	7f e4                	jg     801061 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80107d:	eb 34                	jmp    8010b3 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80107f:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801083:	74 1c                	je     8010a1 <vprintfmt+0x207>
  801085:	83 fb 1f             	cmp    $0x1f,%ebx
  801088:	7e 05                	jle    80108f <vprintfmt+0x1f5>
  80108a:	83 fb 7e             	cmp    $0x7e,%ebx
  80108d:	7e 12                	jle    8010a1 <vprintfmt+0x207>
					putch('?', putdat);
  80108f:	83 ec 08             	sub    $0x8,%esp
  801092:	ff 75 0c             	pushl  0xc(%ebp)
  801095:	6a 3f                	push   $0x3f
  801097:	8b 45 08             	mov    0x8(%ebp),%eax
  80109a:	ff d0                	call   *%eax
  80109c:	83 c4 10             	add    $0x10,%esp
  80109f:	eb 0f                	jmp    8010b0 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010a1:	83 ec 08             	sub    $0x8,%esp
  8010a4:	ff 75 0c             	pushl  0xc(%ebp)
  8010a7:	53                   	push   %ebx
  8010a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ab:	ff d0                	call   *%eax
  8010ad:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010b0:	ff 4d e4             	decl   -0x1c(%ebp)
  8010b3:	89 f0                	mov    %esi,%eax
  8010b5:	8d 70 01             	lea    0x1(%eax),%esi
  8010b8:	8a 00                	mov    (%eax),%al
  8010ba:	0f be d8             	movsbl %al,%ebx
  8010bd:	85 db                	test   %ebx,%ebx
  8010bf:	74 24                	je     8010e5 <vprintfmt+0x24b>
  8010c1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010c5:	78 b8                	js     80107f <vprintfmt+0x1e5>
  8010c7:	ff 4d e0             	decl   -0x20(%ebp)
  8010ca:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010ce:	79 af                	jns    80107f <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010d0:	eb 13                	jmp    8010e5 <vprintfmt+0x24b>
				putch(' ', putdat);
  8010d2:	83 ec 08             	sub    $0x8,%esp
  8010d5:	ff 75 0c             	pushl  0xc(%ebp)
  8010d8:	6a 20                	push   $0x20
  8010da:	8b 45 08             	mov    0x8(%ebp),%eax
  8010dd:	ff d0                	call   *%eax
  8010df:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010e2:	ff 4d e4             	decl   -0x1c(%ebp)
  8010e5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010e9:	7f e7                	jg     8010d2 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8010eb:	e9 78 01 00 00       	jmp    801268 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8010f0:	83 ec 08             	sub    $0x8,%esp
  8010f3:	ff 75 e8             	pushl  -0x18(%ebp)
  8010f6:	8d 45 14             	lea    0x14(%ebp),%eax
  8010f9:	50                   	push   %eax
  8010fa:	e8 3c fd ff ff       	call   800e3b <getint>
  8010ff:	83 c4 10             	add    $0x10,%esp
  801102:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801105:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801108:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80110b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80110e:	85 d2                	test   %edx,%edx
  801110:	79 23                	jns    801135 <vprintfmt+0x29b>
				putch('-', putdat);
  801112:	83 ec 08             	sub    $0x8,%esp
  801115:	ff 75 0c             	pushl  0xc(%ebp)
  801118:	6a 2d                	push   $0x2d
  80111a:	8b 45 08             	mov    0x8(%ebp),%eax
  80111d:	ff d0                	call   *%eax
  80111f:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801122:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801125:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801128:	f7 d8                	neg    %eax
  80112a:	83 d2 00             	adc    $0x0,%edx
  80112d:	f7 da                	neg    %edx
  80112f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801132:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801135:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80113c:	e9 bc 00 00 00       	jmp    8011fd <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801141:	83 ec 08             	sub    $0x8,%esp
  801144:	ff 75 e8             	pushl  -0x18(%ebp)
  801147:	8d 45 14             	lea    0x14(%ebp),%eax
  80114a:	50                   	push   %eax
  80114b:	e8 84 fc ff ff       	call   800dd4 <getuint>
  801150:	83 c4 10             	add    $0x10,%esp
  801153:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801156:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801159:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801160:	e9 98 00 00 00       	jmp    8011fd <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801165:	83 ec 08             	sub    $0x8,%esp
  801168:	ff 75 0c             	pushl  0xc(%ebp)
  80116b:	6a 58                	push   $0x58
  80116d:	8b 45 08             	mov    0x8(%ebp),%eax
  801170:	ff d0                	call   *%eax
  801172:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801175:	83 ec 08             	sub    $0x8,%esp
  801178:	ff 75 0c             	pushl  0xc(%ebp)
  80117b:	6a 58                	push   $0x58
  80117d:	8b 45 08             	mov    0x8(%ebp),%eax
  801180:	ff d0                	call   *%eax
  801182:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801185:	83 ec 08             	sub    $0x8,%esp
  801188:	ff 75 0c             	pushl  0xc(%ebp)
  80118b:	6a 58                	push   $0x58
  80118d:	8b 45 08             	mov    0x8(%ebp),%eax
  801190:	ff d0                	call   *%eax
  801192:	83 c4 10             	add    $0x10,%esp
			break;
  801195:	e9 ce 00 00 00       	jmp    801268 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80119a:	83 ec 08             	sub    $0x8,%esp
  80119d:	ff 75 0c             	pushl  0xc(%ebp)
  8011a0:	6a 30                	push   $0x30
  8011a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a5:	ff d0                	call   *%eax
  8011a7:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011aa:	83 ec 08             	sub    $0x8,%esp
  8011ad:	ff 75 0c             	pushl  0xc(%ebp)
  8011b0:	6a 78                	push   $0x78
  8011b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b5:	ff d0                	call   *%eax
  8011b7:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011ba:	8b 45 14             	mov    0x14(%ebp),%eax
  8011bd:	83 c0 04             	add    $0x4,%eax
  8011c0:	89 45 14             	mov    %eax,0x14(%ebp)
  8011c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8011c6:	83 e8 04             	sub    $0x4,%eax
  8011c9:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011cb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011ce:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8011d5:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8011dc:	eb 1f                	jmp    8011fd <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8011de:	83 ec 08             	sub    $0x8,%esp
  8011e1:	ff 75 e8             	pushl  -0x18(%ebp)
  8011e4:	8d 45 14             	lea    0x14(%ebp),%eax
  8011e7:	50                   	push   %eax
  8011e8:	e8 e7 fb ff ff       	call   800dd4 <getuint>
  8011ed:	83 c4 10             	add    $0x10,%esp
  8011f0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011f3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8011f6:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8011fd:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  801201:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801204:	83 ec 04             	sub    $0x4,%esp
  801207:	52                   	push   %edx
  801208:	ff 75 e4             	pushl  -0x1c(%ebp)
  80120b:	50                   	push   %eax
  80120c:	ff 75 f4             	pushl  -0xc(%ebp)
  80120f:	ff 75 f0             	pushl  -0x10(%ebp)
  801212:	ff 75 0c             	pushl  0xc(%ebp)
  801215:	ff 75 08             	pushl  0x8(%ebp)
  801218:	e8 00 fb ff ff       	call   800d1d <printnum>
  80121d:	83 c4 20             	add    $0x20,%esp
			break;
  801220:	eb 46                	jmp    801268 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801222:	83 ec 08             	sub    $0x8,%esp
  801225:	ff 75 0c             	pushl  0xc(%ebp)
  801228:	53                   	push   %ebx
  801229:	8b 45 08             	mov    0x8(%ebp),%eax
  80122c:	ff d0                	call   *%eax
  80122e:	83 c4 10             	add    $0x10,%esp
			break;
  801231:	eb 35                	jmp    801268 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801233:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
			break;
  80123a:	eb 2c                	jmp    801268 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80123c:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
			break;
  801243:	eb 23                	jmp    801268 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801245:	83 ec 08             	sub    $0x8,%esp
  801248:	ff 75 0c             	pushl  0xc(%ebp)
  80124b:	6a 25                	push   $0x25
  80124d:	8b 45 08             	mov    0x8(%ebp),%eax
  801250:	ff d0                	call   *%eax
  801252:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801255:	ff 4d 10             	decl   0x10(%ebp)
  801258:	eb 03                	jmp    80125d <vprintfmt+0x3c3>
  80125a:	ff 4d 10             	decl   0x10(%ebp)
  80125d:	8b 45 10             	mov    0x10(%ebp),%eax
  801260:	48                   	dec    %eax
  801261:	8a 00                	mov    (%eax),%al
  801263:	3c 25                	cmp    $0x25,%al
  801265:	75 f3                	jne    80125a <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801267:	90                   	nop
		}
	}
  801268:	e9 35 fc ff ff       	jmp    800ea2 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80126d:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80126e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801271:	5b                   	pop    %ebx
  801272:	5e                   	pop    %esi
  801273:	5d                   	pop    %ebp
  801274:	c3                   	ret    

00801275 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801275:	55                   	push   %ebp
  801276:	89 e5                	mov    %esp,%ebp
  801278:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80127b:	8d 45 10             	lea    0x10(%ebp),%eax
  80127e:	83 c0 04             	add    $0x4,%eax
  801281:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801284:	8b 45 10             	mov    0x10(%ebp),%eax
  801287:	ff 75 f4             	pushl  -0xc(%ebp)
  80128a:	50                   	push   %eax
  80128b:	ff 75 0c             	pushl  0xc(%ebp)
  80128e:	ff 75 08             	pushl  0x8(%ebp)
  801291:	e8 04 fc ff ff       	call   800e9a <vprintfmt>
  801296:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801299:	90                   	nop
  80129a:	c9                   	leave  
  80129b:	c3                   	ret    

0080129c <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80129c:	55                   	push   %ebp
  80129d:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80129f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a2:	8b 40 08             	mov    0x8(%eax),%eax
  8012a5:	8d 50 01             	lea    0x1(%eax),%edx
  8012a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ab:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8012ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b1:	8b 10                	mov    (%eax),%edx
  8012b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b6:	8b 40 04             	mov    0x4(%eax),%eax
  8012b9:	39 c2                	cmp    %eax,%edx
  8012bb:	73 12                	jae    8012cf <sprintputch+0x33>
		*b->buf++ = ch;
  8012bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c0:	8b 00                	mov    (%eax),%eax
  8012c2:	8d 48 01             	lea    0x1(%eax),%ecx
  8012c5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012c8:	89 0a                	mov    %ecx,(%edx)
  8012ca:	8b 55 08             	mov    0x8(%ebp),%edx
  8012cd:	88 10                	mov    %dl,(%eax)
}
  8012cf:	90                   	nop
  8012d0:	5d                   	pop    %ebp
  8012d1:	c3                   	ret    

008012d2 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012d2:	55                   	push   %ebp
  8012d3:	89 e5                	mov    %esp,%ebp
  8012d5:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8012d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012db:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8012de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e7:	01 d0                	add    %edx,%eax
  8012e9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012ec:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8012f3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012f7:	74 06                	je     8012ff <vsnprintf+0x2d>
  8012f9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012fd:	7f 07                	jg     801306 <vsnprintf+0x34>
		return -E_INVAL;
  8012ff:	b8 03 00 00 00       	mov    $0x3,%eax
  801304:	eb 20                	jmp    801326 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801306:	ff 75 14             	pushl  0x14(%ebp)
  801309:	ff 75 10             	pushl  0x10(%ebp)
  80130c:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80130f:	50                   	push   %eax
  801310:	68 9c 12 80 00       	push   $0x80129c
  801315:	e8 80 fb ff ff       	call   800e9a <vprintfmt>
  80131a:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80131d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801320:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801323:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801326:	c9                   	leave  
  801327:	c3                   	ret    

00801328 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801328:	55                   	push   %ebp
  801329:	89 e5                	mov    %esp,%ebp
  80132b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80132e:	8d 45 10             	lea    0x10(%ebp),%eax
  801331:	83 c0 04             	add    $0x4,%eax
  801334:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801337:	8b 45 10             	mov    0x10(%ebp),%eax
  80133a:	ff 75 f4             	pushl  -0xc(%ebp)
  80133d:	50                   	push   %eax
  80133e:	ff 75 0c             	pushl  0xc(%ebp)
  801341:	ff 75 08             	pushl  0x8(%ebp)
  801344:	e8 89 ff ff ff       	call   8012d2 <vsnprintf>
  801349:	83 c4 10             	add    $0x10,%esp
  80134c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80134f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801352:	c9                   	leave  
  801353:	c3                   	ret    

00801354 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801354:	55                   	push   %ebp
  801355:	89 e5                	mov    %esp,%ebp
  801357:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80135a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801361:	eb 06                	jmp    801369 <strlen+0x15>
		n++;
  801363:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801366:	ff 45 08             	incl   0x8(%ebp)
  801369:	8b 45 08             	mov    0x8(%ebp),%eax
  80136c:	8a 00                	mov    (%eax),%al
  80136e:	84 c0                	test   %al,%al
  801370:	75 f1                	jne    801363 <strlen+0xf>
		n++;
	return n;
  801372:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801375:	c9                   	leave  
  801376:	c3                   	ret    

00801377 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801377:	55                   	push   %ebp
  801378:	89 e5                	mov    %esp,%ebp
  80137a:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80137d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801384:	eb 09                	jmp    80138f <strnlen+0x18>
		n++;
  801386:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801389:	ff 45 08             	incl   0x8(%ebp)
  80138c:	ff 4d 0c             	decl   0xc(%ebp)
  80138f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801393:	74 09                	je     80139e <strnlen+0x27>
  801395:	8b 45 08             	mov    0x8(%ebp),%eax
  801398:	8a 00                	mov    (%eax),%al
  80139a:	84 c0                	test   %al,%al
  80139c:	75 e8                	jne    801386 <strnlen+0xf>
		n++;
	return n;
  80139e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013a1:	c9                   	leave  
  8013a2:	c3                   	ret    

008013a3 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8013a3:	55                   	push   %ebp
  8013a4:	89 e5                	mov    %esp,%ebp
  8013a6:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8013a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ac:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8013af:	90                   	nop
  8013b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b3:	8d 50 01             	lea    0x1(%eax),%edx
  8013b6:	89 55 08             	mov    %edx,0x8(%ebp)
  8013b9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013bc:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013bf:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013c2:	8a 12                	mov    (%edx),%dl
  8013c4:	88 10                	mov    %dl,(%eax)
  8013c6:	8a 00                	mov    (%eax),%al
  8013c8:	84 c0                	test   %al,%al
  8013ca:	75 e4                	jne    8013b0 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8013cc:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013cf:	c9                   	leave  
  8013d0:	c3                   	ret    

008013d1 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8013d1:	55                   	push   %ebp
  8013d2:	89 e5                	mov    %esp,%ebp
  8013d4:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8013d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013da:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8013dd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013e4:	eb 1f                	jmp    801405 <strncpy+0x34>
		*dst++ = *src;
  8013e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e9:	8d 50 01             	lea    0x1(%eax),%edx
  8013ec:	89 55 08             	mov    %edx,0x8(%ebp)
  8013ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013f2:	8a 12                	mov    (%edx),%dl
  8013f4:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8013f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013f9:	8a 00                	mov    (%eax),%al
  8013fb:	84 c0                	test   %al,%al
  8013fd:	74 03                	je     801402 <strncpy+0x31>
			src++;
  8013ff:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801402:	ff 45 fc             	incl   -0x4(%ebp)
  801405:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801408:	3b 45 10             	cmp    0x10(%ebp),%eax
  80140b:	72 d9                	jb     8013e6 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80140d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801410:	c9                   	leave  
  801411:	c3                   	ret    

00801412 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801412:	55                   	push   %ebp
  801413:	89 e5                	mov    %esp,%ebp
  801415:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801418:	8b 45 08             	mov    0x8(%ebp),%eax
  80141b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80141e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801422:	74 30                	je     801454 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801424:	eb 16                	jmp    80143c <strlcpy+0x2a>
			*dst++ = *src++;
  801426:	8b 45 08             	mov    0x8(%ebp),%eax
  801429:	8d 50 01             	lea    0x1(%eax),%edx
  80142c:	89 55 08             	mov    %edx,0x8(%ebp)
  80142f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801432:	8d 4a 01             	lea    0x1(%edx),%ecx
  801435:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801438:	8a 12                	mov    (%edx),%dl
  80143a:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80143c:	ff 4d 10             	decl   0x10(%ebp)
  80143f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801443:	74 09                	je     80144e <strlcpy+0x3c>
  801445:	8b 45 0c             	mov    0xc(%ebp),%eax
  801448:	8a 00                	mov    (%eax),%al
  80144a:	84 c0                	test   %al,%al
  80144c:	75 d8                	jne    801426 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80144e:	8b 45 08             	mov    0x8(%ebp),%eax
  801451:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801454:	8b 55 08             	mov    0x8(%ebp),%edx
  801457:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80145a:	29 c2                	sub    %eax,%edx
  80145c:	89 d0                	mov    %edx,%eax
}
  80145e:	c9                   	leave  
  80145f:	c3                   	ret    

00801460 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801460:	55                   	push   %ebp
  801461:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801463:	eb 06                	jmp    80146b <strcmp+0xb>
		p++, q++;
  801465:	ff 45 08             	incl   0x8(%ebp)
  801468:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80146b:	8b 45 08             	mov    0x8(%ebp),%eax
  80146e:	8a 00                	mov    (%eax),%al
  801470:	84 c0                	test   %al,%al
  801472:	74 0e                	je     801482 <strcmp+0x22>
  801474:	8b 45 08             	mov    0x8(%ebp),%eax
  801477:	8a 10                	mov    (%eax),%dl
  801479:	8b 45 0c             	mov    0xc(%ebp),%eax
  80147c:	8a 00                	mov    (%eax),%al
  80147e:	38 c2                	cmp    %al,%dl
  801480:	74 e3                	je     801465 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801482:	8b 45 08             	mov    0x8(%ebp),%eax
  801485:	8a 00                	mov    (%eax),%al
  801487:	0f b6 d0             	movzbl %al,%edx
  80148a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80148d:	8a 00                	mov    (%eax),%al
  80148f:	0f b6 c0             	movzbl %al,%eax
  801492:	29 c2                	sub    %eax,%edx
  801494:	89 d0                	mov    %edx,%eax
}
  801496:	5d                   	pop    %ebp
  801497:	c3                   	ret    

00801498 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801498:	55                   	push   %ebp
  801499:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80149b:	eb 09                	jmp    8014a6 <strncmp+0xe>
		n--, p++, q++;
  80149d:	ff 4d 10             	decl   0x10(%ebp)
  8014a0:	ff 45 08             	incl   0x8(%ebp)
  8014a3:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8014a6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014aa:	74 17                	je     8014c3 <strncmp+0x2b>
  8014ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8014af:	8a 00                	mov    (%eax),%al
  8014b1:	84 c0                	test   %al,%al
  8014b3:	74 0e                	je     8014c3 <strncmp+0x2b>
  8014b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b8:	8a 10                	mov    (%eax),%dl
  8014ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014bd:	8a 00                	mov    (%eax),%al
  8014bf:	38 c2                	cmp    %al,%dl
  8014c1:	74 da                	je     80149d <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014c3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014c7:	75 07                	jne    8014d0 <strncmp+0x38>
		return 0;
  8014c9:	b8 00 00 00 00       	mov    $0x0,%eax
  8014ce:	eb 14                	jmp    8014e4 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8014d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d3:	8a 00                	mov    (%eax),%al
  8014d5:	0f b6 d0             	movzbl %al,%edx
  8014d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014db:	8a 00                	mov    (%eax),%al
  8014dd:	0f b6 c0             	movzbl %al,%eax
  8014e0:	29 c2                	sub    %eax,%edx
  8014e2:	89 d0                	mov    %edx,%eax
}
  8014e4:	5d                   	pop    %ebp
  8014e5:	c3                   	ret    

008014e6 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8014e6:	55                   	push   %ebp
  8014e7:	89 e5                	mov    %esp,%ebp
  8014e9:	83 ec 04             	sub    $0x4,%esp
  8014ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ef:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8014f2:	eb 12                	jmp    801506 <strchr+0x20>
		if (*s == c)
  8014f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f7:	8a 00                	mov    (%eax),%al
  8014f9:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8014fc:	75 05                	jne    801503 <strchr+0x1d>
			return (char *) s;
  8014fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801501:	eb 11                	jmp    801514 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801503:	ff 45 08             	incl   0x8(%ebp)
  801506:	8b 45 08             	mov    0x8(%ebp),%eax
  801509:	8a 00                	mov    (%eax),%al
  80150b:	84 c0                	test   %al,%al
  80150d:	75 e5                	jne    8014f4 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80150f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801514:	c9                   	leave  
  801515:	c3                   	ret    

00801516 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801516:	55                   	push   %ebp
  801517:	89 e5                	mov    %esp,%ebp
  801519:	83 ec 04             	sub    $0x4,%esp
  80151c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80151f:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801522:	eb 0d                	jmp    801531 <strfind+0x1b>
		if (*s == c)
  801524:	8b 45 08             	mov    0x8(%ebp),%eax
  801527:	8a 00                	mov    (%eax),%al
  801529:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80152c:	74 0e                	je     80153c <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80152e:	ff 45 08             	incl   0x8(%ebp)
  801531:	8b 45 08             	mov    0x8(%ebp),%eax
  801534:	8a 00                	mov    (%eax),%al
  801536:	84 c0                	test   %al,%al
  801538:	75 ea                	jne    801524 <strfind+0xe>
  80153a:	eb 01                	jmp    80153d <strfind+0x27>
		if (*s == c)
			break;
  80153c:	90                   	nop
	return (char *) s;
  80153d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801540:	c9                   	leave  
  801541:	c3                   	ret    

00801542 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801542:	55                   	push   %ebp
  801543:	89 e5                	mov    %esp,%ebp
  801545:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801548:	8b 45 08             	mov    0x8(%ebp),%eax
  80154b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80154e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801552:	76 63                	jbe    8015b7 <memset+0x75>
		uint64 data_block = c;
  801554:	8b 45 0c             	mov    0xc(%ebp),%eax
  801557:	99                   	cltd   
  801558:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80155b:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80155e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801561:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801564:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801568:	c1 e0 08             	shl    $0x8,%eax
  80156b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80156e:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801571:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801574:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801577:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80157b:	c1 e0 10             	shl    $0x10,%eax
  80157e:	09 45 f0             	or     %eax,-0x10(%ebp)
  801581:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801584:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801587:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80158a:	89 c2                	mov    %eax,%edx
  80158c:	b8 00 00 00 00       	mov    $0x0,%eax
  801591:	09 45 f0             	or     %eax,-0x10(%ebp)
  801594:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801597:	eb 18                	jmp    8015b1 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801599:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80159c:	8d 41 08             	lea    0x8(%ecx),%eax
  80159f:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8015a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015a5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015a8:	89 01                	mov    %eax,(%ecx)
  8015aa:	89 51 04             	mov    %edx,0x4(%ecx)
  8015ad:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8015b1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015b5:	77 e2                	ja     801599 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8015b7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015bb:	74 23                	je     8015e0 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8015bd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015c0:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015c3:	eb 0e                	jmp    8015d3 <memset+0x91>
			*p8++ = (uint8)c;
  8015c5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015c8:	8d 50 01             	lea    0x1(%eax),%edx
  8015cb:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8015ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015d1:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8015d3:	8b 45 10             	mov    0x10(%ebp),%eax
  8015d6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015d9:	89 55 10             	mov    %edx,0x10(%ebp)
  8015dc:	85 c0                	test   %eax,%eax
  8015de:	75 e5                	jne    8015c5 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8015e0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015e3:	c9                   	leave  
  8015e4:	c3                   	ret    

008015e5 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8015e5:	55                   	push   %ebp
  8015e6:	89 e5                	mov    %esp,%ebp
  8015e8:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8015eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ee:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8015f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8015f7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015fb:	76 24                	jbe    801621 <memcpy+0x3c>
		while(n >= 8){
  8015fd:	eb 1c                	jmp    80161b <memcpy+0x36>
			*d64 = *s64;
  8015ff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801602:	8b 50 04             	mov    0x4(%eax),%edx
  801605:	8b 00                	mov    (%eax),%eax
  801607:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80160a:	89 01                	mov    %eax,(%ecx)
  80160c:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80160f:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801613:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801617:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80161b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80161f:	77 de                	ja     8015ff <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801621:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801625:	74 31                	je     801658 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801627:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80162a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80162d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801630:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801633:	eb 16                	jmp    80164b <memcpy+0x66>
			*d8++ = *s8++;
  801635:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801638:	8d 50 01             	lea    0x1(%eax),%edx
  80163b:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80163e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801641:	8d 4a 01             	lea    0x1(%edx),%ecx
  801644:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801647:	8a 12                	mov    (%edx),%dl
  801649:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80164b:	8b 45 10             	mov    0x10(%ebp),%eax
  80164e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801651:	89 55 10             	mov    %edx,0x10(%ebp)
  801654:	85 c0                	test   %eax,%eax
  801656:	75 dd                	jne    801635 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801658:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80165b:	c9                   	leave  
  80165c:	c3                   	ret    

0080165d <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80165d:	55                   	push   %ebp
  80165e:	89 e5                	mov    %esp,%ebp
  801660:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801663:	8b 45 0c             	mov    0xc(%ebp),%eax
  801666:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801669:	8b 45 08             	mov    0x8(%ebp),%eax
  80166c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80166f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801672:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801675:	73 50                	jae    8016c7 <memmove+0x6a>
  801677:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80167a:	8b 45 10             	mov    0x10(%ebp),%eax
  80167d:	01 d0                	add    %edx,%eax
  80167f:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801682:	76 43                	jbe    8016c7 <memmove+0x6a>
		s += n;
  801684:	8b 45 10             	mov    0x10(%ebp),%eax
  801687:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80168a:	8b 45 10             	mov    0x10(%ebp),%eax
  80168d:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801690:	eb 10                	jmp    8016a2 <memmove+0x45>
			*--d = *--s;
  801692:	ff 4d f8             	decl   -0x8(%ebp)
  801695:	ff 4d fc             	decl   -0x4(%ebp)
  801698:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80169b:	8a 10                	mov    (%eax),%dl
  80169d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016a0:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8016a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8016a5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016a8:	89 55 10             	mov    %edx,0x10(%ebp)
  8016ab:	85 c0                	test   %eax,%eax
  8016ad:	75 e3                	jne    801692 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8016af:	eb 23                	jmp    8016d4 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8016b1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016b4:	8d 50 01             	lea    0x1(%eax),%edx
  8016b7:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016ba:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016bd:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016c0:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016c3:	8a 12                	mov    (%edx),%dl
  8016c5:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8016c7:	8b 45 10             	mov    0x10(%ebp),%eax
  8016ca:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016cd:	89 55 10             	mov    %edx,0x10(%ebp)
  8016d0:	85 c0                	test   %eax,%eax
  8016d2:	75 dd                	jne    8016b1 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8016d4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016d7:	c9                   	leave  
  8016d8:	c3                   	ret    

008016d9 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8016d9:	55                   	push   %ebp
  8016da:	89 e5                	mov    %esp,%ebp
  8016dc:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8016df:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8016e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e8:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8016eb:	eb 2a                	jmp    801717 <memcmp+0x3e>
		if (*s1 != *s2)
  8016ed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016f0:	8a 10                	mov    (%eax),%dl
  8016f2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016f5:	8a 00                	mov    (%eax),%al
  8016f7:	38 c2                	cmp    %al,%dl
  8016f9:	74 16                	je     801711 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8016fb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016fe:	8a 00                	mov    (%eax),%al
  801700:	0f b6 d0             	movzbl %al,%edx
  801703:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801706:	8a 00                	mov    (%eax),%al
  801708:	0f b6 c0             	movzbl %al,%eax
  80170b:	29 c2                	sub    %eax,%edx
  80170d:	89 d0                	mov    %edx,%eax
  80170f:	eb 18                	jmp    801729 <memcmp+0x50>
		s1++, s2++;
  801711:	ff 45 fc             	incl   -0x4(%ebp)
  801714:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801717:	8b 45 10             	mov    0x10(%ebp),%eax
  80171a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80171d:	89 55 10             	mov    %edx,0x10(%ebp)
  801720:	85 c0                	test   %eax,%eax
  801722:	75 c9                	jne    8016ed <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801724:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801729:	c9                   	leave  
  80172a:	c3                   	ret    

0080172b <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80172b:	55                   	push   %ebp
  80172c:	89 e5                	mov    %esp,%ebp
  80172e:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801731:	8b 55 08             	mov    0x8(%ebp),%edx
  801734:	8b 45 10             	mov    0x10(%ebp),%eax
  801737:	01 d0                	add    %edx,%eax
  801739:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80173c:	eb 15                	jmp    801753 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80173e:	8b 45 08             	mov    0x8(%ebp),%eax
  801741:	8a 00                	mov    (%eax),%al
  801743:	0f b6 d0             	movzbl %al,%edx
  801746:	8b 45 0c             	mov    0xc(%ebp),%eax
  801749:	0f b6 c0             	movzbl %al,%eax
  80174c:	39 c2                	cmp    %eax,%edx
  80174e:	74 0d                	je     80175d <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801750:	ff 45 08             	incl   0x8(%ebp)
  801753:	8b 45 08             	mov    0x8(%ebp),%eax
  801756:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801759:	72 e3                	jb     80173e <memfind+0x13>
  80175b:	eb 01                	jmp    80175e <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80175d:	90                   	nop
	return (void *) s;
  80175e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801761:	c9                   	leave  
  801762:	c3                   	ret    

00801763 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801763:	55                   	push   %ebp
  801764:	89 e5                	mov    %esp,%ebp
  801766:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801769:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801770:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801777:	eb 03                	jmp    80177c <strtol+0x19>
		s++;
  801779:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80177c:	8b 45 08             	mov    0x8(%ebp),%eax
  80177f:	8a 00                	mov    (%eax),%al
  801781:	3c 20                	cmp    $0x20,%al
  801783:	74 f4                	je     801779 <strtol+0x16>
  801785:	8b 45 08             	mov    0x8(%ebp),%eax
  801788:	8a 00                	mov    (%eax),%al
  80178a:	3c 09                	cmp    $0x9,%al
  80178c:	74 eb                	je     801779 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80178e:	8b 45 08             	mov    0x8(%ebp),%eax
  801791:	8a 00                	mov    (%eax),%al
  801793:	3c 2b                	cmp    $0x2b,%al
  801795:	75 05                	jne    80179c <strtol+0x39>
		s++;
  801797:	ff 45 08             	incl   0x8(%ebp)
  80179a:	eb 13                	jmp    8017af <strtol+0x4c>
	else if (*s == '-')
  80179c:	8b 45 08             	mov    0x8(%ebp),%eax
  80179f:	8a 00                	mov    (%eax),%al
  8017a1:	3c 2d                	cmp    $0x2d,%al
  8017a3:	75 0a                	jne    8017af <strtol+0x4c>
		s++, neg = 1;
  8017a5:	ff 45 08             	incl   0x8(%ebp)
  8017a8:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8017af:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017b3:	74 06                	je     8017bb <strtol+0x58>
  8017b5:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8017b9:	75 20                	jne    8017db <strtol+0x78>
  8017bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8017be:	8a 00                	mov    (%eax),%al
  8017c0:	3c 30                	cmp    $0x30,%al
  8017c2:	75 17                	jne    8017db <strtol+0x78>
  8017c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c7:	40                   	inc    %eax
  8017c8:	8a 00                	mov    (%eax),%al
  8017ca:	3c 78                	cmp    $0x78,%al
  8017cc:	75 0d                	jne    8017db <strtol+0x78>
		s += 2, base = 16;
  8017ce:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8017d2:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8017d9:	eb 28                	jmp    801803 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8017db:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017df:	75 15                	jne    8017f6 <strtol+0x93>
  8017e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e4:	8a 00                	mov    (%eax),%al
  8017e6:	3c 30                	cmp    $0x30,%al
  8017e8:	75 0c                	jne    8017f6 <strtol+0x93>
		s++, base = 8;
  8017ea:	ff 45 08             	incl   0x8(%ebp)
  8017ed:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8017f4:	eb 0d                	jmp    801803 <strtol+0xa0>
	else if (base == 0)
  8017f6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017fa:	75 07                	jne    801803 <strtol+0xa0>
		base = 10;
  8017fc:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801803:	8b 45 08             	mov    0x8(%ebp),%eax
  801806:	8a 00                	mov    (%eax),%al
  801808:	3c 2f                	cmp    $0x2f,%al
  80180a:	7e 19                	jle    801825 <strtol+0xc2>
  80180c:	8b 45 08             	mov    0x8(%ebp),%eax
  80180f:	8a 00                	mov    (%eax),%al
  801811:	3c 39                	cmp    $0x39,%al
  801813:	7f 10                	jg     801825 <strtol+0xc2>
			dig = *s - '0';
  801815:	8b 45 08             	mov    0x8(%ebp),%eax
  801818:	8a 00                	mov    (%eax),%al
  80181a:	0f be c0             	movsbl %al,%eax
  80181d:	83 e8 30             	sub    $0x30,%eax
  801820:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801823:	eb 42                	jmp    801867 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801825:	8b 45 08             	mov    0x8(%ebp),%eax
  801828:	8a 00                	mov    (%eax),%al
  80182a:	3c 60                	cmp    $0x60,%al
  80182c:	7e 19                	jle    801847 <strtol+0xe4>
  80182e:	8b 45 08             	mov    0x8(%ebp),%eax
  801831:	8a 00                	mov    (%eax),%al
  801833:	3c 7a                	cmp    $0x7a,%al
  801835:	7f 10                	jg     801847 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801837:	8b 45 08             	mov    0x8(%ebp),%eax
  80183a:	8a 00                	mov    (%eax),%al
  80183c:	0f be c0             	movsbl %al,%eax
  80183f:	83 e8 57             	sub    $0x57,%eax
  801842:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801845:	eb 20                	jmp    801867 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801847:	8b 45 08             	mov    0x8(%ebp),%eax
  80184a:	8a 00                	mov    (%eax),%al
  80184c:	3c 40                	cmp    $0x40,%al
  80184e:	7e 39                	jle    801889 <strtol+0x126>
  801850:	8b 45 08             	mov    0x8(%ebp),%eax
  801853:	8a 00                	mov    (%eax),%al
  801855:	3c 5a                	cmp    $0x5a,%al
  801857:	7f 30                	jg     801889 <strtol+0x126>
			dig = *s - 'A' + 10;
  801859:	8b 45 08             	mov    0x8(%ebp),%eax
  80185c:	8a 00                	mov    (%eax),%al
  80185e:	0f be c0             	movsbl %al,%eax
  801861:	83 e8 37             	sub    $0x37,%eax
  801864:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801867:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80186a:	3b 45 10             	cmp    0x10(%ebp),%eax
  80186d:	7d 19                	jge    801888 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80186f:	ff 45 08             	incl   0x8(%ebp)
  801872:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801875:	0f af 45 10          	imul   0x10(%ebp),%eax
  801879:	89 c2                	mov    %eax,%edx
  80187b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80187e:	01 d0                	add    %edx,%eax
  801880:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801883:	e9 7b ff ff ff       	jmp    801803 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801888:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801889:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80188d:	74 08                	je     801897 <strtol+0x134>
		*endptr = (char *) s;
  80188f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801892:	8b 55 08             	mov    0x8(%ebp),%edx
  801895:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801897:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80189b:	74 07                	je     8018a4 <strtol+0x141>
  80189d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018a0:	f7 d8                	neg    %eax
  8018a2:	eb 03                	jmp    8018a7 <strtol+0x144>
  8018a4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8018a7:	c9                   	leave  
  8018a8:	c3                   	ret    

008018a9 <ltostr>:

void
ltostr(long value, char *str)
{
  8018a9:	55                   	push   %ebp
  8018aa:	89 e5                	mov    %esp,%ebp
  8018ac:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8018af:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8018b6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8018bd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018c1:	79 13                	jns    8018d6 <ltostr+0x2d>
	{
		neg = 1;
  8018c3:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8018ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018cd:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8018d0:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8018d3:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8018d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d9:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8018de:	99                   	cltd   
  8018df:	f7 f9                	idiv   %ecx
  8018e1:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8018e4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018e7:	8d 50 01             	lea    0x1(%eax),%edx
  8018ea:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018ed:	89 c2                	mov    %eax,%edx
  8018ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018f2:	01 d0                	add    %edx,%eax
  8018f4:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8018f7:	83 c2 30             	add    $0x30,%edx
  8018fa:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8018fc:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8018ff:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801904:	f7 e9                	imul   %ecx
  801906:	c1 fa 02             	sar    $0x2,%edx
  801909:	89 c8                	mov    %ecx,%eax
  80190b:	c1 f8 1f             	sar    $0x1f,%eax
  80190e:	29 c2                	sub    %eax,%edx
  801910:	89 d0                	mov    %edx,%eax
  801912:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801915:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801919:	75 bb                	jne    8018d6 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80191b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801922:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801925:	48                   	dec    %eax
  801926:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801929:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80192d:	74 3d                	je     80196c <ltostr+0xc3>
		start = 1 ;
  80192f:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801936:	eb 34                	jmp    80196c <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801938:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80193b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80193e:	01 d0                	add    %edx,%eax
  801940:	8a 00                	mov    (%eax),%al
  801942:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801945:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801948:	8b 45 0c             	mov    0xc(%ebp),%eax
  80194b:	01 c2                	add    %eax,%edx
  80194d:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801950:	8b 45 0c             	mov    0xc(%ebp),%eax
  801953:	01 c8                	add    %ecx,%eax
  801955:	8a 00                	mov    (%eax),%al
  801957:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801959:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80195c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80195f:	01 c2                	add    %eax,%edx
  801961:	8a 45 eb             	mov    -0x15(%ebp),%al
  801964:	88 02                	mov    %al,(%edx)
		start++ ;
  801966:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801969:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80196c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80196f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801972:	7c c4                	jl     801938 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801974:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801977:	8b 45 0c             	mov    0xc(%ebp),%eax
  80197a:	01 d0                	add    %edx,%eax
  80197c:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80197f:	90                   	nop
  801980:	c9                   	leave  
  801981:	c3                   	ret    

00801982 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801982:	55                   	push   %ebp
  801983:	89 e5                	mov    %esp,%ebp
  801985:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801988:	ff 75 08             	pushl  0x8(%ebp)
  80198b:	e8 c4 f9 ff ff       	call   801354 <strlen>
  801990:	83 c4 04             	add    $0x4,%esp
  801993:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801996:	ff 75 0c             	pushl  0xc(%ebp)
  801999:	e8 b6 f9 ff ff       	call   801354 <strlen>
  80199e:	83 c4 04             	add    $0x4,%esp
  8019a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8019a4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8019ab:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019b2:	eb 17                	jmp    8019cb <strcconcat+0x49>
		final[s] = str1[s] ;
  8019b4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8019ba:	01 c2                	add    %eax,%edx
  8019bc:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c2:	01 c8                	add    %ecx,%eax
  8019c4:	8a 00                	mov    (%eax),%al
  8019c6:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8019c8:	ff 45 fc             	incl   -0x4(%ebp)
  8019cb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019ce:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8019d1:	7c e1                	jl     8019b4 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8019d3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8019da:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8019e1:	eb 1f                	jmp    801a02 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8019e3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019e6:	8d 50 01             	lea    0x1(%eax),%edx
  8019e9:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8019ec:	89 c2                	mov    %eax,%edx
  8019ee:	8b 45 10             	mov    0x10(%ebp),%eax
  8019f1:	01 c2                	add    %eax,%edx
  8019f3:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8019f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019f9:	01 c8                	add    %ecx,%eax
  8019fb:	8a 00                	mov    (%eax),%al
  8019fd:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8019ff:	ff 45 f8             	incl   -0x8(%ebp)
  801a02:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a05:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a08:	7c d9                	jl     8019e3 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801a0a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a0d:	8b 45 10             	mov    0x10(%ebp),%eax
  801a10:	01 d0                	add    %edx,%eax
  801a12:	c6 00 00             	movb   $0x0,(%eax)
}
  801a15:	90                   	nop
  801a16:	c9                   	leave  
  801a17:	c3                   	ret    

00801a18 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a18:	55                   	push   %ebp
  801a19:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a1b:	8b 45 14             	mov    0x14(%ebp),%eax
  801a1e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a24:	8b 45 14             	mov    0x14(%ebp),%eax
  801a27:	8b 00                	mov    (%eax),%eax
  801a29:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a30:	8b 45 10             	mov    0x10(%ebp),%eax
  801a33:	01 d0                	add    %edx,%eax
  801a35:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a3b:	eb 0c                	jmp    801a49 <strsplit+0x31>
			*string++ = 0;
  801a3d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a40:	8d 50 01             	lea    0x1(%eax),%edx
  801a43:	89 55 08             	mov    %edx,0x8(%ebp)
  801a46:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a49:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4c:	8a 00                	mov    (%eax),%al
  801a4e:	84 c0                	test   %al,%al
  801a50:	74 18                	je     801a6a <strsplit+0x52>
  801a52:	8b 45 08             	mov    0x8(%ebp),%eax
  801a55:	8a 00                	mov    (%eax),%al
  801a57:	0f be c0             	movsbl %al,%eax
  801a5a:	50                   	push   %eax
  801a5b:	ff 75 0c             	pushl  0xc(%ebp)
  801a5e:	e8 83 fa ff ff       	call   8014e6 <strchr>
  801a63:	83 c4 08             	add    $0x8,%esp
  801a66:	85 c0                	test   %eax,%eax
  801a68:	75 d3                	jne    801a3d <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801a6a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a6d:	8a 00                	mov    (%eax),%al
  801a6f:	84 c0                	test   %al,%al
  801a71:	74 5a                	je     801acd <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801a73:	8b 45 14             	mov    0x14(%ebp),%eax
  801a76:	8b 00                	mov    (%eax),%eax
  801a78:	83 f8 0f             	cmp    $0xf,%eax
  801a7b:	75 07                	jne    801a84 <strsplit+0x6c>
		{
			return 0;
  801a7d:	b8 00 00 00 00       	mov    $0x0,%eax
  801a82:	eb 66                	jmp    801aea <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801a84:	8b 45 14             	mov    0x14(%ebp),%eax
  801a87:	8b 00                	mov    (%eax),%eax
  801a89:	8d 48 01             	lea    0x1(%eax),%ecx
  801a8c:	8b 55 14             	mov    0x14(%ebp),%edx
  801a8f:	89 0a                	mov    %ecx,(%edx)
  801a91:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a98:	8b 45 10             	mov    0x10(%ebp),%eax
  801a9b:	01 c2                	add    %eax,%edx
  801a9d:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa0:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801aa2:	eb 03                	jmp    801aa7 <strsplit+0x8f>
			string++;
  801aa4:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801aa7:	8b 45 08             	mov    0x8(%ebp),%eax
  801aaa:	8a 00                	mov    (%eax),%al
  801aac:	84 c0                	test   %al,%al
  801aae:	74 8b                	je     801a3b <strsplit+0x23>
  801ab0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab3:	8a 00                	mov    (%eax),%al
  801ab5:	0f be c0             	movsbl %al,%eax
  801ab8:	50                   	push   %eax
  801ab9:	ff 75 0c             	pushl  0xc(%ebp)
  801abc:	e8 25 fa ff ff       	call   8014e6 <strchr>
  801ac1:	83 c4 08             	add    $0x8,%esp
  801ac4:	85 c0                	test   %eax,%eax
  801ac6:	74 dc                	je     801aa4 <strsplit+0x8c>
			string++;
	}
  801ac8:	e9 6e ff ff ff       	jmp    801a3b <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801acd:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801ace:	8b 45 14             	mov    0x14(%ebp),%eax
  801ad1:	8b 00                	mov    (%eax),%eax
  801ad3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ada:	8b 45 10             	mov    0x10(%ebp),%eax
  801add:	01 d0                	add    %edx,%eax
  801adf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801ae5:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801aea:	c9                   	leave  
  801aeb:	c3                   	ret    

00801aec <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801aec:	55                   	push   %ebp
  801aed:	89 e5                	mov    %esp,%ebp
  801aef:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801af2:	8b 45 08             	mov    0x8(%ebp),%eax
  801af5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801af8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801aff:	eb 4a                	jmp    801b4b <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801b01:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b04:	8b 45 08             	mov    0x8(%ebp),%eax
  801b07:	01 c2                	add    %eax,%edx
  801b09:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b0c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b0f:	01 c8                	add    %ecx,%eax
  801b11:	8a 00                	mov    (%eax),%al
  801b13:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b15:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b18:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b1b:	01 d0                	add    %edx,%eax
  801b1d:	8a 00                	mov    (%eax),%al
  801b1f:	3c 40                	cmp    $0x40,%al
  801b21:	7e 25                	jle    801b48 <str2lower+0x5c>
  801b23:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b26:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b29:	01 d0                	add    %edx,%eax
  801b2b:	8a 00                	mov    (%eax),%al
  801b2d:	3c 5a                	cmp    $0x5a,%al
  801b2f:	7f 17                	jg     801b48 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b31:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b34:	8b 45 08             	mov    0x8(%ebp),%eax
  801b37:	01 d0                	add    %edx,%eax
  801b39:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b3c:	8b 55 08             	mov    0x8(%ebp),%edx
  801b3f:	01 ca                	add    %ecx,%edx
  801b41:	8a 12                	mov    (%edx),%dl
  801b43:	83 c2 20             	add    $0x20,%edx
  801b46:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b48:	ff 45 fc             	incl   -0x4(%ebp)
  801b4b:	ff 75 0c             	pushl  0xc(%ebp)
  801b4e:	e8 01 f8 ff ff       	call   801354 <strlen>
  801b53:	83 c4 04             	add    $0x4,%esp
  801b56:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b59:	7f a6                	jg     801b01 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b5b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b5e:	c9                   	leave  
  801b5f:	c3                   	ret    

00801b60 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801b60:	55                   	push   %ebp
  801b61:	89 e5                	mov    %esp,%ebp
  801b63:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801b66:	a1 08 50 80 00       	mov    0x805008,%eax
  801b6b:	85 c0                	test   %eax,%eax
  801b6d:	74 2d                	je     801b9c <uheap_init+0x3c>
	{
		buddy_init();
  801b6f:	e8 bc 11 00 00       	call   802d30 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801b74:	e8 66 10 00 00       	call   802bdf <sys_get_uheap_strategy>
  801b79:	a3 48 50 90 00       	mov    %eax,0x905048
		uheapPageAllocStart = USER_HEAP_START;
  801b7e:	c7 05 20 51 90 00 00 	movl   $0x80000000,0x905120
  801b85:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801b88:	c7 05 4c 50 90 00 00 	movl   $0x80000000,0x90504c
  801b8f:	00 00 80 
		__firstTimeFlag = 0;
  801b92:	c7 05 08 50 80 00 00 	movl   $0x0,0x805008
  801b99:	00 00 00 
	}
}
  801b9c:	90                   	nop
  801b9d:	c9                   	leave  
  801b9e:	c3                   	ret    

00801b9f <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  801b9f:	55                   	push   %ebp
  801ba0:	89 e5                	mov    %esp,%ebp
  801ba2:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  801ba5:	83 ec 0c             	sub    $0xc,%esp
  801ba8:	68 00 10 00 00       	push   $0x1000
  801bad:	e8 67 00 00 00       	call   801c19 <malloc>
  801bb2:	83 c4 10             	add    $0x10,%esp
  801bb5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  801bb8:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801bbc:	75 07                	jne    801bc5 <create_buddy_space+0x26>
  801bbe:	b8 00 00 00 00       	mov    $0x0,%eax
  801bc3:	eb 1f                	jmp    801be4 <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801bc5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bc8:	05 00 00 00 80       	add    $0x80000000,%eax
  801bcd:	c1 e8 0c             	shr    $0xc,%eax
  801bd0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  801bd3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bd6:	c7 04 85 40 50 88 00 	movl   $0x3,0x885040(,%eax,4)
  801bdd:	03 00 00 00 
	return va;
  801be1:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801be4:	c9                   	leave  
  801be5:	c3                   	ret    

00801be6 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  801be6:	55                   	push   %ebp
  801be7:	89 e5                	mov    %esp,%ebp
  801be9:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801bec:	8b 45 08             	mov    0x8(%ebp),%eax
  801bef:	05 00 00 00 80       	add    $0x80000000,%eax
  801bf4:	c1 e8 0c             	shr    $0xc,%eax
  801bf7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  801bfa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bfd:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801c04:	01 00 00 00 
	free(va);
  801c08:	83 ec 0c             	sub    $0xc,%esp
  801c0b:	ff 75 08             	pushl  0x8(%ebp)
  801c0e:	e8 c2 01 00 00       	call   801dd5 <free>
  801c13:	83 c4 10             	add    $0x10,%esp

}
  801c16:	90                   	nop
  801c17:	c9                   	leave  
  801c18:	c3                   	ret    

00801c19 <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  801c19:	55                   	push   %ebp
  801c1a:	89 e5                	mov    %esp,%ebp
  801c1c:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c1f:	e8 3c ff ff ff       	call   801b60 <uheap_init>
	if (size == 0) return NULL ;
  801c24:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c28:	75 0a                	jne    801c34 <malloc+0x1b>
  801c2a:	b8 00 00 00 00       	mov    $0x0,%eax
  801c2f:	e9 9f 01 00 00       	jmp    801dd3 <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801c34:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801c3b:	77 13                	ja     801c50 <malloc+0x37>
  801c3d:	83 ec 0c             	sub    $0xc,%esp
  801c40:	ff 75 08             	pushl  0x8(%ebp)
  801c43:	e8 a3 11 00 00       	call   802deb <alloc_block>
  801c48:	83 c4 10             	add    $0x10,%esp
  801c4b:	e9 83 01 00 00       	jmp    801dd3 <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  801c50:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  801c57:	8b 55 08             	mov    0x8(%ebp),%edx
  801c5a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801c5d:	01 d0                	add    %edx,%eax
  801c5f:	48                   	dec    %eax
  801c60:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801c63:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c66:	ba 00 00 00 00       	mov    $0x0,%edx
  801c6b:	f7 75 e4             	divl   -0x1c(%ebp)
  801c6e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c71:	29 d0                	sub    %edx,%eax
  801c73:	c1 e8 0c             	shr    $0xc,%eax
  801c76:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  801c79:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801c7e:	05 00 00 00 80       	add    $0x80000000,%eax
  801c83:	c1 e8 0c             	shr    $0xc,%eax
  801c86:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  801c89:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  801c90:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  801c97:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  801c9e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  801ca5:	eb 64                	jmp    801d0b <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  801ca7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801caa:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801cb1:	83 f8 02             	cmp    $0x2,%eax
  801cb4:	75 48                	jne    801cfe <malloc+0xe5>
			if (areaSize[i] ==needed) {
  801cb6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cb9:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801cc0:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801cc3:	75 08                	jne    801ccd <malloc+0xb4>
				start=i;
  801cc5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cc8:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  801ccb:	eb 46                	jmp    801d13 <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  801ccd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cd0:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801cd7:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801cda:	76 22                	jbe    801cfe <malloc+0xe5>
  801cdc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cdf:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801ce6:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801ce9:	76 13                	jbe    801cfe <malloc+0xe5>
				worstIndex = i;
  801ceb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cee:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  801cf1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cf4:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801cfb:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  801cfe:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d01:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801d08:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  801d0b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d0e:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  801d11:	72 94                	jb     801ca7 <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  801d13:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801d17:	75 36                	jne    801d4f <malloc+0x136>
  801d19:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801d1d:	74 30                	je     801d4f <malloc+0x136>
		start = worstIndex;
  801d1f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d22:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  801d25:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d28:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d2b:	01 c2                	add    %eax,%edx
  801d2d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d30:	2b 45 dc             	sub    -0x24(%ebp),%eax
  801d33:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  801d3a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d3d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d40:	01 d0                	add    %edx,%eax
  801d42:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801d49:	02 00 00 00 
  801d4d:	eb 43                	jmp    801d92 <malloc+0x179>

	else if (start ==NO_AREA){
  801d4f:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801d53:	75 3d                	jne    801d92 <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  801d55:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801d5a:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801d5f:	29 c2                	sub    %eax,%edx
  801d61:	89 d0                	mov    %edx,%eax
  801d63:	c1 e8 0c             	shr    $0xc,%eax
  801d66:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  801d69:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d6c:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801d6f:	76 07                	jbe    801d78 <malloc+0x15f>
  801d71:	b8 00 00 00 00       	mov    $0x0,%eax
  801d76:	eb 5b                	jmp    801dd3 <malloc+0x1ba>

		start=usedPages;
  801d78:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801d7b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  801d7e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d81:	c1 e0 0c             	shl    $0xc,%eax
  801d84:	89 c2                	mov    %eax,%edx
  801d86:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801d8b:	01 d0                	add    %edx,%eax
  801d8d:	a3 4c 50 90 00       	mov    %eax,0x90504c

	areaSize[start]= needed;
  801d92:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d95:	8b 55 dc             	mov    -0x24(%ebp),%edx
  801d98:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[start]= AREA_USED;
  801d9f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801da2:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801da9:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  801dad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801db0:	05 00 00 08 00       	add    $0x80000,%eax
  801db5:	c1 e0 0c             	shl    $0xc,%eax
  801db8:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  801dbb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801dbe:	c1 e0 0c             	shl    $0xc,%eax
  801dc1:	83 ec 08             	sub    $0x8,%esp
  801dc4:	50                   	push   %eax
  801dc5:	ff 75 d0             	pushl  -0x30(%ebp)
  801dc8:	e8 47 0f 00 00       	call   802d14 <sys_allocate_user_mem>
  801dcd:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  801dd0:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  801dd3:	c9                   	leave  
  801dd4:	c3                   	ret    

00801dd5 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  801dd5:	55                   	push   %ebp
  801dd6:	89 e5                	mov    %esp,%ebp
  801dd8:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801ddb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801ddf:	0f 84 ea 01 00 00    	je     801fcf <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  801de5:	8b 45 08             	mov    0x8(%ebp),%eax
  801de8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  801deb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801dee:	85 c0                	test   %eax,%eax
  801df0:	79 0a                	jns    801dfc <free+0x27>
  801df2:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801df7:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801dfa:	72 17                	jb     801e13 <free+0x3e>
  801dfc:	83 ec 04             	sub    $0x4,%esp
  801dff:	68 c8 40 80 00       	push   $0x8040c8
  801e04:	68 86 00 00 00       	push   $0x86
  801e09:	68 df 40 80 00       	push   $0x8040df
  801e0e:	e8 9a eb ff ff       	call   8009ad <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  801e13:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e16:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801e19:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e1c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801e21:	05 00 00 00 80       	add    $0x80000000,%eax
  801e26:	c1 e8 0c             	shr    $0xc,%eax
  801e29:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  801e2c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e2f:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801e36:	83 f8 03             	cmp    $0x3,%eax
  801e39:	75 13                	jne    801e4e <free+0x79>
		free_block(virtual_address);
  801e3b:	83 ec 0c             	sub    $0xc,%esp
  801e3e:	ff 75 08             	pushl  0x8(%ebp)
  801e41:	e8 0b 13 00 00       	call   803151 <free_block>
  801e46:	83 c4 10             	add    $0x10,%esp
		return;}
  801e49:	e9 82 01 00 00       	jmp    801fd0 <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  801e4e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e51:	25 ff 0f 00 00       	and    $0xfff,%eax
  801e56:	85 c0                	test   %eax,%eax
  801e58:	75 0f                	jne    801e69 <free+0x94>
  801e5a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e5d:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801e64:	83 f8 01             	cmp    $0x1,%eax
  801e67:	74 17                	je     801e80 <free+0xab>
  801e69:	83 ec 04             	sub    $0x4,%esp
  801e6c:	68 c8 40 80 00       	push   $0x8040c8
  801e71:	68 8e 00 00 00       	push   $0x8e
  801e76:	68 df 40 80 00       	push   $0x8040df
  801e7b:	e8 2d eb ff ff       	call   8009ad <_panic>

	uint32 n =areaSize[index];
  801e80:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e83:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801e8a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  801e8d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e90:	c1 e0 0c             	shl    $0xc,%eax
  801e93:	83 ec 08             	sub    $0x8,%esp
  801e96:	50                   	push   %eax
  801e97:	ff 75 e4             	pushl  -0x1c(%ebp)
  801e9a:	e8 59 0e 00 00       	call   802cf8 <sys_free_user_mem>
  801e9f:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  801ea2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ea5:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801eac:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  801eb0:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801eb5:	05 00 00 00 80       	add    $0x80000000,%eax
  801eba:	c1 e8 0c             	shr    $0xc,%eax
  801ebd:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  801ec0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801ec3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ec6:	01 d0                	add    %edx,%eax
  801ec8:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  801ecb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ece:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801ed1:	73 45                	jae    801f18 <free+0x143>
  801ed3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ed6:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801edd:	83 f8 02             	cmp    $0x2,%eax
  801ee0:	75 36                	jne    801f18 <free+0x143>
		n +=areaSize[next];
  801ee2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ee5:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801eec:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  801eef:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ef2:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801ef9:	00 00 00 00 
		areaState[next] =AREA_NONE;
  801efd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f00:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801f07:	00 00 00 00 
		areaSize[index] =n;}
  801f0b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f0e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801f11:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)

	uint32 prev =NO_AREA;
  801f18:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  801f1f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  801f26:	eb 13                	jmp    801f3b <free+0x166>
		prev =i;
  801f28:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f2b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  801f2e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f31:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f38:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  801f3b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f3e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801f41:	72 e5                	jb     801f28 <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  801f43:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  801f47:	74 4b                	je     801f94 <free+0x1bf>
  801f49:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f4c:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801f53:	83 f8 02             	cmp    $0x2,%eax
  801f56:	75 3c                	jne    801f94 <free+0x1bf>
		n +=areaSize[prev];
  801f58:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f5b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f62:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  801f65:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f68:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801f6f:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801f73:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f76:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801f7d:	00 00 00 00 
		areaSize[prev] =n;
  801f81:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f84:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801f87:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		index = prev;}
  801f8e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f91:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  801f94:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801f97:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f9a:	01 d0                	add    %edx,%eax
  801f9c:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801f9f:	75 2f                	jne    801fd0 <free+0x1fb>
		areaSize[index] =0;
  801fa1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fa4:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801fab:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801faf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fb2:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801fb9:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  801fbd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fc0:	05 00 00 08 00       	add    $0x80000,%eax
  801fc5:	c1 e0 0c             	shl    $0xc,%eax
  801fc8:	a3 4c 50 90 00       	mov    %eax,0x90504c
  801fcd:	eb 01                	jmp    801fd0 <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801fcf:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  801fd0:	c9                   	leave  
  801fd1:	c3                   	ret    

00801fd2 <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  801fd2:	55                   	push   %ebp
  801fd3:	89 e5                	mov    %esp,%ebp
  801fd5:	83 ec 58             	sub    $0x58,%esp
  801fd8:	8b 45 10             	mov    0x10(%ebp),%eax
  801fdb:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801fde:	e8 7d fb ff ff       	call   801b60 <uheap_init>
	if (size == 0) return NULL ;
  801fe3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801fe7:	75 0a                	jne    801ff3 <smalloc+0x21>
  801fe9:	b8 00 00 00 00       	mov    $0x0,%eax
  801fee:	e9 e4 02 00 00       	jmp    8022d7 <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801ff3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801ff7:	75 0a                	jne    802003 <smalloc+0x31>
  801ff9:	b8 00 00 00 00       	mov    $0x0,%eax
  801ffe:	e9 d4 02 00 00       	jmp    8022d7 <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  802003:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  80200a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80200d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802010:	01 d0                	add    %edx,%eax
  802012:	48                   	dec    %eax
  802013:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  802016:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802019:	ba 00 00 00 00       	mov    $0x0,%edx
  80201e:	f7 75 d8             	divl   -0x28(%ebp)
  802021:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802024:	29 d0                	sub    %edx,%eax
  802026:	c1 e8 0c             	shr    $0xc,%eax
  802029:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  80202c:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802031:	05 00 00 00 80       	add    $0x80000000,%eax
  802036:	c1 e8 0c             	shr    $0xc,%eax
  802039:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  80203c:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  802043:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  80204a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  802051:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  802058:	eb 64                	jmp    8020be <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  80205a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80205d:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802064:	83 f8 02             	cmp    $0x2,%eax
  802067:	75 48                	jne    8020b1 <smalloc+0xdf>
		if (areaSize[i] == need){
  802069:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80206c:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802073:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  802076:	75 08                	jne    802080 <smalloc+0xae>
		 bgin = i;
  802078:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80207b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  80207e:	eb 46                	jmp    8020c6 <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  802080:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802083:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80208a:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  80208d:	76 22                	jbe    8020b1 <smalloc+0xdf>
  80208f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802092:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802099:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80209c:	76 13                	jbe    8020b1 <smalloc+0xdf>
				gindex=i;
  80209e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  8020a4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020a7:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8020ae:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  8020b1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020b4:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8020bb:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  8020be:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020c1:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8020c4:	72 94                	jb     80205a <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  8020c6:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8020ca:	75 36                	jne    802102 <smalloc+0x130>
  8020cc:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8020d0:	74 30                	je     802102 <smalloc+0x130>
		bgin = gindex;
  8020d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020d5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  8020d8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8020db:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8020de:	01 c2                	add    %eax,%edx
  8020e0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020e3:	2b 45 d0             	sub    -0x30(%ebp),%eax
  8020e6:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  8020ed:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8020f0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8020f3:	01 d0                	add    %edx,%eax
  8020f5:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8020fc:	02 00 00 00 
  802100:	eb 46                	jmp    802148 <smalloc+0x176>
	else if (bgin==NO_AREA) {
  802102:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802106:	75 40                	jne    802148 <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  802108:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80210d:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802112:	29 c2                	sub    %eax,%edx
  802114:	89 d0                	mov    %edx,%eax
  802116:	c1 e8 0c             	shr    $0xc,%eax
  802119:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  80211c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80211f:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802122:	76 0a                	jbe    80212e <smalloc+0x15c>
  802124:	b8 00 00 00 00       	mov    $0x0,%eax
  802129:	e9 a9 01 00 00       	jmp    8022d7 <smalloc+0x305>
	bgin = uPag;
  80212e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802131:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  802134:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802137:	c1 e0 0c             	shl    $0xc,%eax
  80213a:	89 c2                	mov    %eax,%edx
  80213c:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802141:	01 d0                	add    %edx,%eax
  802143:	a3 4c 50 90 00       	mov    %eax,0x90504c
}
	areaSize[bgin]=need;
  802148:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80214b:	8b 55 d0             	mov    -0x30(%ebp),%edx
  80214e:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin]=AREA_USED;
  802155:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802158:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  80215f:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  802163:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802166:	05 00 00 08 00       	add    $0x80000,%eax
  80216b:	c1 e0 0c             	shl    $0xc,%eax
  80216e:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  802171:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802174:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  802178:	52                   	push   %edx
  802179:	50                   	push   %eax
  80217a:	ff 75 0c             	pushl  0xc(%ebp)
  80217d:	ff 75 08             	pushl  0x8(%ebp)
  802180:	e8 2f 08 00 00       	call   8029b4 <sys_create_shared_object>
  802185:	83 c4 10             	add    $0x10,%esp
  802188:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  80218b:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  80218f:	0f 89 3f 01 00 00    	jns    8022d4 <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  802195:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802198:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80219f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  8021a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021a5:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8021ac:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8021b0:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8021b5:	05 00 00 00 80       	add    $0x80000000,%eax
  8021ba:	c1 e8 0c             	shr    $0xc,%eax
  8021bd:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  8021c0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8021c3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021c6:	01 d0                	add    %edx,%eax
  8021c8:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  8021cb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8021ce:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8021d1:	73 45                	jae    802218 <smalloc+0x246>
  8021d3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8021d6:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8021dd:	83 f8 02             	cmp    $0x2,%eax
  8021e0:	75 36                	jne    802218 <smalloc+0x246>
				n +=areaSize[next];
  8021e2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8021e5:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8021ec:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  8021ef:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8021f2:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8021f9:	00 00 00 00 
				areaState[next] = AREA_NONE;
  8021fd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802200:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802207:	00 00 00 00 
                areaSize[bgin] = n; }
  80220b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80220e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802211:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			    uint32 pre = NO_AREA;
  802218:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  80221f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  802226:	eb 13                	jmp    80223b <smalloc+0x269>
				pre = scann;
  802228:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80222b:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  80222e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802231:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802238:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  80223b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80223e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802241:	72 e5                	jb     802228 <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  802243:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  802247:	74 4b                	je     802294 <smalloc+0x2c2>
  802249:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80224c:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802253:	83 f8 02             	cmp    $0x2,%eax
  802256:	75 3c                	jne    802294 <smalloc+0x2c2>
				n+=areaSize[pre];
  802258:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80225b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802262:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  802265:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802268:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  80226f:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  802273:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802276:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80227d:	00 00 00 00 
				areaSize[pre] = n;
  802281:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802284:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802287:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
				bgin = pre;
  80228e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802291:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  802294:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802297:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80229a:	01 d0                	add    %edx,%eax
  80229c:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80229f:	75 2c                	jne    8022cd <smalloc+0x2fb>
				areaSize[bgin]= 0;
  8022a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022a4:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8022ab:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  8022af:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022b2:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8022b9:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  8022bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022c0:	05 00 00 08 00       	add    $0x80000,%eax
  8022c5:	c1 e0 0c             	shl    $0xc,%eax
  8022c8:	a3 4c 50 90 00       	mov    %eax,0x90504c
			return NULL; }
  8022cd:	b8 00 00 00 00       	mov    $0x0,%eax
  8022d2:	eb 03                	jmp    8022d7 <smalloc+0x305>
	return (void*)address;
  8022d4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  8022d7:	c9                   	leave  
  8022d8:	c3                   	ret    

008022d9 <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  8022d9:	55                   	push   %ebp
  8022da:	89 e5                	mov    %esp,%ebp
  8022dc:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022df:	e8 7c f8 ff ff       	call   801b60 <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  8022e4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022e8:	75 0a                	jne    8022f4 <sget+0x1b>
  8022ea:	b8 00 00 00 00       	mov    $0x0,%eax
  8022ef:	e9 08 03 00 00       	jmp    8025fc <sget+0x323>
	int size = 0;
  8022f4:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8022fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8022fe:	83 ec 04             	sub    $0x4,%esp
  802301:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  802304:	52                   	push   %edx
  802305:	ff 75 0c             	pushl  0xc(%ebp)
  802308:	50                   	push   %eax
  802309:	e8 d0 06 00 00       	call   8029de <sys_get_share_info>
  80230e:	83 c4 10             	add    $0x10,%esp
  802311:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  802314:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  802318:	78 07                	js     802321 <sget+0x48>
  80231a:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  80231d:	85 c0                	test   %eax,%eax
  80231f:	7f 0a                	jg     80232b <sget+0x52>
  802321:	b8 00 00 00 00       	mov    $0x0,%eax
  802326:	e9 d1 02 00 00       	jmp    8025fc <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  80232b:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  802332:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  802335:	89 c2                	mov    %eax,%edx
  802337:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80233a:	01 d0                	add    %edx,%eax
  80233c:	48                   	dec    %eax
  80233d:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802340:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802343:	ba 00 00 00 00       	mov    $0x0,%edx
  802348:	f7 75 d4             	divl   -0x2c(%ebp)
  80234b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80234e:	29 d0                	sub    %edx,%eax
  802350:	c1 e8 0c             	shr    $0xc,%eax
  802353:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802356:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80235b:	05 00 00 00 80       	add    $0x80000000,%eax
  802360:	c1 e8 0c             	shr    $0xc,%eax
  802363:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  802366:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  80236d:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  802374:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  80237b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  802382:	eb 64                	jmp    8023e8 <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  802384:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802387:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80238e:	83 f8 02             	cmp    $0x2,%eax
  802391:	75 48                	jne    8023db <sget+0x102>
		if (areaSize[i]==need) {
  802393:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802396:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80239d:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8023a0:	75 08                	jne    8023aa <sget+0xd1>
			bgin =i;
  8023a2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  8023a8:	eb 46                	jmp    8023f0 <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  8023aa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023ad:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8023b4:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8023b7:	76 22                	jbe    8023db <sget+0x102>
  8023b9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023bc:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8023c3:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8023c6:	76 13                	jbe    8023db <sget+0x102>
			gindex = i;
  8023c8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023cb:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  8023ce:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023d1:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8023d8:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  8023db:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023de:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8023e5:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  8023e8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023eb:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8023ee:	72 94                	jb     802384 <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  8023f0:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8023f4:	75 36                	jne    80242c <sget+0x153>
  8023f6:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8023fa:	74 30                	je     80242c <sget+0x153>
	 bgin = gindex;
  8023fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023ff:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  802402:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802405:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802408:	01 c2                	add    %eax,%edx
  80240a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80240d:	2b 45 cc             	sub    -0x34(%ebp),%eax
  802410:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  802417:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80241a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80241d:	01 d0                	add    %edx,%eax
  80241f:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802426:	02 00 00 00 
  80242a:	eb 46                	jmp    802472 <sget+0x199>
  80242c:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802430:	75 40                	jne    802472 <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  802432:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802437:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80243c:	29 c2                	sub    %eax,%edx
  80243e:	89 d0                	mov    %edx,%eax
  802440:	c1 e8 0c             	shr    $0xc,%eax
  802443:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  802446:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802449:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  80244c:	76 0a                	jbe    802458 <sget+0x17f>
  80244e:	b8 00 00 00 00       	mov    $0x0,%eax
  802453:	e9 a4 01 00 00       	jmp    8025fc <sget+0x323>
		bgin = usPag;
  802458:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80245b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  80245e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802461:	c1 e0 0c             	shl    $0xc,%eax
  802464:	89 c2                	mov    %eax,%edx
  802466:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80246b:	01 d0                	add    %edx,%eax
  80246d:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
	areaSize[bgin] = need;
  802472:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802475:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802478:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin] = AREA_USED;
  80247f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802482:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  802489:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  80248d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802490:	05 00 00 08 00       	add    $0x80000,%eax
  802495:	c1 e0 0c             	shl    $0xc,%eax
  802498:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  80249b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80249e:	83 ec 08             	sub    $0x8,%esp
  8024a1:	50                   	push   %eax
  8024a2:	ff 75 d8             	pushl  -0x28(%ebp)
  8024a5:	e8 52 05 00 00       	call   8029fc <sys_get_shared_object>
  8024aa:	83 c4 10             	add    $0x10,%esp
  8024ad:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  8024b0:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8024b4:	0f 89 3f 01 00 00    	jns    8025f9 <sget+0x320>
		uint32 n = areaSize[bgin];
  8024ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024bd:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8024c4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  8024c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024ca:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8024d1:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8024d5:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8024da:	05 00 00 00 80       	add    $0x80000000,%eax
  8024df:	c1 e8 0c             	shr    $0xc,%eax
  8024e2:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  8024e5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8024e8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024eb:	01 d0                	add    %edx,%eax
  8024ed:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  8024f0:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8024f3:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8024f6:	73 45                	jae    80253d <sget+0x264>
  8024f8:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8024fb:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802502:	83 f8 02             	cmp    $0x2,%eax
  802505:	75 36                	jne    80253d <sget+0x264>
		n += areaSize[next];
  802507:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80250a:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802511:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  802514:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802517:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  80251e:	00 00 00 00 
			areaState[next] = AREA_NONE;
  802522:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802525:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80252c:	00 00 00 00 
			areaSize[bgin] = n;}
  802530:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802533:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802536:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		uint32 pre = NO_AREA;
  80253d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  802544:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  80254b:	eb 13                	jmp    802560 <sget+0x287>
			 pre=scann;
  80254d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802550:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  802553:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802556:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80255d:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  802560:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802563:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802566:	72 e5                	jb     80254d <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  802568:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  80256c:	74 4b                	je     8025b9 <sget+0x2e0>
  80256e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802571:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802578:	83 f8 02             	cmp    $0x2,%eax
  80257b:	75 3c                	jne    8025b9 <sget+0x2e0>
			n += areaSize[pre];
  80257d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802580:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802587:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  80258a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80258d:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802594:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  802598:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80259b:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8025a2:	00 00 00 00 
			areaSize[pre]=n;
  8025a6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025a9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8025ac:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			bgin = pre;}
  8025b3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025b6:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  8025b9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8025bc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8025bf:	01 d0                	add    %edx,%eax
  8025c1:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8025c4:	75 2c                	jne    8025f2 <sget+0x319>
			areaSize[bgin] = 0;
  8025c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025c9:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8025d0:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  8025d4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025d7:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8025de:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  8025e2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025e5:	05 00 00 08 00       	add    $0x80000,%eax
  8025ea:	c1 e0 0c             	shl    $0xc,%eax
  8025ed:	a3 4c 50 90 00       	mov    %eax,0x90504c
		return NULL;
  8025f2:	b8 00 00 00 00       	mov    $0x0,%eax
  8025f7:	eb 03                	jmp    8025fc <sget+0x323>
	}
	    return (void*)address;
  8025f9:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  8025fc:	c9                   	leave  
  8025fd:	c3                   	ret    

008025fe <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8025fe:	55                   	push   %ebp
  8025ff:	89 e5                	mov    %esp,%ebp
  802601:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  802604:	8b 45 08             	mov    0x8(%ebp),%eax
  802607:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  80260a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80260d:	85 c0                	test   %eax,%eax
  80260f:	79 16                	jns    802627 <sfree+0x29>
  802611:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802616:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  802619:	73 0c                	jae    802627 <sfree+0x29>
  80261b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80261e:	25 ff 0f 00 00       	and    $0xfff,%eax
  802623:	85 c0                	test   %eax,%eax
  802625:	74 17                	je     80263e <sfree+0x40>
  802627:	83 ec 04             	sub    $0x4,%esp
  80262a:	68 eb 40 80 00       	push   $0x8040eb
  80262f:	68 4e 01 00 00       	push   $0x14e
  802634:	68 df 40 80 00       	push   $0x8040df
  802639:	e8 6f e3 ff ff       	call   8009ad <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  80263e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802641:	05 00 00 00 80       	add    $0x80000000,%eax
  802646:	c1 e8 0c             	shr    $0xc,%eax
  802649:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  80264c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80264f:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802656:	83 f8 01             	cmp    $0x1,%eax
  802659:	74 17                	je     802672 <sfree+0x74>
  80265b:	83 ec 04             	sub    $0x4,%esp
  80265e:	68 eb 40 80 00       	push   $0x8040eb
  802663:	68 50 01 00 00       	push   $0x150
  802668:	68 df 40 80 00       	push   $0x8040df
  80266d:	e8 3b e3 ff ff       	call   8009ad <_panic>
	sys_delete_shared_object(0, virtual_address);
  802672:	83 ec 08             	sub    $0x8,%esp
  802675:	ff 75 08             	pushl  0x8(%ebp)
  802678:	6a 00                	push   $0x0
  80267a:	e8 9a 03 00 00       	call   802a19 <sys_delete_shared_object>
  80267f:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  802682:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802685:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80268c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  80268f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802692:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802699:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  80269d:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8026a2:	05 00 00 00 80       	add    $0x80000000,%eax
  8026a7:	c1 e8 0c             	shr    $0xc,%eax
  8026aa:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  8026ad:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026b3:	01 d0                	add    %edx,%eax
  8026b5:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  8026b8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8026bb:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8026be:	73 45                	jae    802705 <sfree+0x107>
  8026c0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8026c3:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8026ca:	83 f8 02             	cmp    $0x2,%eax
  8026cd:	75 36                	jne    802705 <sfree+0x107>
			n += areaSize[next];
  8026cf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8026d2:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8026d9:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  8026dc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8026df:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8026e6:	00 00 00 00 
			areaState[next] = AREA_NONE;
  8026ea:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8026ed:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8026f4:	00 00 00 00 
			areaSize[start] = n;
  8026f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026fb:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8026fe:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  802705:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  80270c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  802713:	eb 13                	jmp    802728 <sfree+0x12a>
		prev = k;
  802715:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802718:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  80271b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80271e:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802725:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  802728:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80272b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80272e:	72 e5                	jb     802715 <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  802730:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  802734:	74 4b                	je     802781 <sfree+0x183>
  802736:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802739:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802740:	83 f8 02             	cmp    $0x2,%eax
  802743:	75 3c                	jne    802781 <sfree+0x183>
		n += areaSize[prev];
  802745:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802748:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80274f:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  802752:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802755:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  80275c:	00 00 00 00 
		areaState[start] = AREA_NONE;
  802760:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802763:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80276a:	00 00 00 00 
		areaSize[prev] = n;
  80276e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802771:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802774:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		start = prev;
  80277b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80277e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  802781:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802784:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802787:	01 d0                	add    %edx,%eax
  802789:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80278c:	75 2c                	jne    8027ba <sfree+0x1bc>
		areaSize[start] = 0;
  80278e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802791:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802798:	00 00 00 00 
		areaState[start] = AREA_NONE;
  80279c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80279f:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8027a6:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  8027aa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027ad:	05 00 00 08 00       	add    $0x80000,%eax
  8027b2:	c1 e0 0c             	shl    $0xc,%eax
  8027b5:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
}
  8027ba:	90                   	nop
  8027bb:	c9                   	leave  
  8027bc:	c3                   	ret    

008027bd <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8027bd:	55                   	push   %ebp
  8027be:	89 e5                	mov    %esp,%ebp
  8027c0:	57                   	push   %edi
  8027c1:	56                   	push   %esi
  8027c2:	53                   	push   %ebx
  8027c3:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8027c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027cc:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8027cf:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8027d2:	8b 7d 18             	mov    0x18(%ebp),%edi
  8027d5:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8027d8:	cd 30                	int    $0x30
  8027da:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8027dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8027e0:	83 c4 10             	add    $0x10,%esp
  8027e3:	5b                   	pop    %ebx
  8027e4:	5e                   	pop    %esi
  8027e5:	5f                   	pop    %edi
  8027e6:	5d                   	pop    %ebp
  8027e7:	c3                   	ret    

008027e8 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8027e8:	55                   	push   %ebp
  8027e9:	89 e5                	mov    %esp,%ebp
  8027eb:	83 ec 04             	sub    $0x4,%esp
  8027ee:	8b 45 10             	mov    0x10(%ebp),%eax
  8027f1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8027f4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8027f7:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8027fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8027fe:	6a 00                	push   $0x0
  802800:	51                   	push   %ecx
  802801:	52                   	push   %edx
  802802:	ff 75 0c             	pushl  0xc(%ebp)
  802805:	50                   	push   %eax
  802806:	6a 00                	push   $0x0
  802808:	e8 b0 ff ff ff       	call   8027bd <syscall>
  80280d:	83 c4 18             	add    $0x18,%esp
}
  802810:	90                   	nop
  802811:	c9                   	leave  
  802812:	c3                   	ret    

00802813 <sys_cgetc>:

int
sys_cgetc(void)
{
  802813:	55                   	push   %ebp
  802814:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802816:	6a 00                	push   $0x0
  802818:	6a 00                	push   $0x0
  80281a:	6a 00                	push   $0x0
  80281c:	6a 00                	push   $0x0
  80281e:	6a 00                	push   $0x0
  802820:	6a 02                	push   $0x2
  802822:	e8 96 ff ff ff       	call   8027bd <syscall>
  802827:	83 c4 18             	add    $0x18,%esp
}
  80282a:	c9                   	leave  
  80282b:	c3                   	ret    

0080282c <sys_lock_cons>:

void sys_lock_cons(void)
{
  80282c:	55                   	push   %ebp
  80282d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80282f:	6a 00                	push   $0x0
  802831:	6a 00                	push   $0x0
  802833:	6a 00                	push   $0x0
  802835:	6a 00                	push   $0x0
  802837:	6a 00                	push   $0x0
  802839:	6a 03                	push   $0x3
  80283b:	e8 7d ff ff ff       	call   8027bd <syscall>
  802840:	83 c4 18             	add    $0x18,%esp
}
  802843:	90                   	nop
  802844:	c9                   	leave  
  802845:	c3                   	ret    

00802846 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802846:	55                   	push   %ebp
  802847:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802849:	6a 00                	push   $0x0
  80284b:	6a 00                	push   $0x0
  80284d:	6a 00                	push   $0x0
  80284f:	6a 00                	push   $0x0
  802851:	6a 00                	push   $0x0
  802853:	6a 04                	push   $0x4
  802855:	e8 63 ff ff ff       	call   8027bd <syscall>
  80285a:	83 c4 18             	add    $0x18,%esp
}
  80285d:	90                   	nop
  80285e:	c9                   	leave  
  80285f:	c3                   	ret    

00802860 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802860:	55                   	push   %ebp
  802861:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802863:	8b 55 0c             	mov    0xc(%ebp),%edx
  802866:	8b 45 08             	mov    0x8(%ebp),%eax
  802869:	6a 00                	push   $0x0
  80286b:	6a 00                	push   $0x0
  80286d:	6a 00                	push   $0x0
  80286f:	52                   	push   %edx
  802870:	50                   	push   %eax
  802871:	6a 08                	push   $0x8
  802873:	e8 45 ff ff ff       	call   8027bd <syscall>
  802878:	83 c4 18             	add    $0x18,%esp
}
  80287b:	c9                   	leave  
  80287c:	c3                   	ret    

0080287d <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80287d:	55                   	push   %ebp
  80287e:	89 e5                	mov    %esp,%ebp
  802880:	56                   	push   %esi
  802881:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802882:	8b 75 18             	mov    0x18(%ebp),%esi
  802885:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802888:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80288b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80288e:	8b 45 08             	mov    0x8(%ebp),%eax
  802891:	56                   	push   %esi
  802892:	53                   	push   %ebx
  802893:	51                   	push   %ecx
  802894:	52                   	push   %edx
  802895:	50                   	push   %eax
  802896:	6a 09                	push   $0x9
  802898:	e8 20 ff ff ff       	call   8027bd <syscall>
  80289d:	83 c4 18             	add    $0x18,%esp
}
  8028a0:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8028a3:	5b                   	pop    %ebx
  8028a4:	5e                   	pop    %esi
  8028a5:	5d                   	pop    %ebp
  8028a6:	c3                   	ret    

008028a7 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8028a7:	55                   	push   %ebp
  8028a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8028aa:	6a 00                	push   $0x0
  8028ac:	6a 00                	push   $0x0
  8028ae:	6a 00                	push   $0x0
  8028b0:	6a 00                	push   $0x0
  8028b2:	ff 75 08             	pushl  0x8(%ebp)
  8028b5:	6a 0a                	push   $0xa
  8028b7:	e8 01 ff ff ff       	call   8027bd <syscall>
  8028bc:	83 c4 18             	add    $0x18,%esp
}
  8028bf:	c9                   	leave  
  8028c0:	c3                   	ret    

008028c1 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8028c1:	55                   	push   %ebp
  8028c2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8028c4:	6a 00                	push   $0x0
  8028c6:	6a 00                	push   $0x0
  8028c8:	6a 00                	push   $0x0
  8028ca:	ff 75 0c             	pushl  0xc(%ebp)
  8028cd:	ff 75 08             	pushl  0x8(%ebp)
  8028d0:	6a 0b                	push   $0xb
  8028d2:	e8 e6 fe ff ff       	call   8027bd <syscall>
  8028d7:	83 c4 18             	add    $0x18,%esp
}
  8028da:	c9                   	leave  
  8028db:	c3                   	ret    

008028dc <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8028dc:	55                   	push   %ebp
  8028dd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8028df:	6a 00                	push   $0x0
  8028e1:	6a 00                	push   $0x0
  8028e3:	6a 00                	push   $0x0
  8028e5:	6a 00                	push   $0x0
  8028e7:	6a 00                	push   $0x0
  8028e9:	6a 0c                	push   $0xc
  8028eb:	e8 cd fe ff ff       	call   8027bd <syscall>
  8028f0:	83 c4 18             	add    $0x18,%esp
}
  8028f3:	c9                   	leave  
  8028f4:	c3                   	ret    

008028f5 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8028f5:	55                   	push   %ebp
  8028f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8028f8:	6a 00                	push   $0x0
  8028fa:	6a 00                	push   $0x0
  8028fc:	6a 00                	push   $0x0
  8028fe:	6a 00                	push   $0x0
  802900:	6a 00                	push   $0x0
  802902:	6a 0d                	push   $0xd
  802904:	e8 b4 fe ff ff       	call   8027bd <syscall>
  802909:	83 c4 18             	add    $0x18,%esp
}
  80290c:	c9                   	leave  
  80290d:	c3                   	ret    

0080290e <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80290e:	55                   	push   %ebp
  80290f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802911:	6a 00                	push   $0x0
  802913:	6a 00                	push   $0x0
  802915:	6a 00                	push   $0x0
  802917:	6a 00                	push   $0x0
  802919:	6a 00                	push   $0x0
  80291b:	6a 0e                	push   $0xe
  80291d:	e8 9b fe ff ff       	call   8027bd <syscall>
  802922:	83 c4 18             	add    $0x18,%esp
}
  802925:	c9                   	leave  
  802926:	c3                   	ret    

00802927 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802927:	55                   	push   %ebp
  802928:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80292a:	6a 00                	push   $0x0
  80292c:	6a 00                	push   $0x0
  80292e:	6a 00                	push   $0x0
  802930:	6a 00                	push   $0x0
  802932:	6a 00                	push   $0x0
  802934:	6a 0f                	push   $0xf
  802936:	e8 82 fe ff ff       	call   8027bd <syscall>
  80293b:	83 c4 18             	add    $0x18,%esp
}
  80293e:	c9                   	leave  
  80293f:	c3                   	ret    

00802940 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802940:	55                   	push   %ebp
  802941:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802943:	6a 00                	push   $0x0
  802945:	6a 00                	push   $0x0
  802947:	6a 00                	push   $0x0
  802949:	6a 00                	push   $0x0
  80294b:	ff 75 08             	pushl  0x8(%ebp)
  80294e:	6a 10                	push   $0x10
  802950:	e8 68 fe ff ff       	call   8027bd <syscall>
  802955:	83 c4 18             	add    $0x18,%esp
}
  802958:	c9                   	leave  
  802959:	c3                   	ret    

0080295a <sys_scarce_memory>:

void sys_scarce_memory()
{
  80295a:	55                   	push   %ebp
  80295b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80295d:	6a 00                	push   $0x0
  80295f:	6a 00                	push   $0x0
  802961:	6a 00                	push   $0x0
  802963:	6a 00                	push   $0x0
  802965:	6a 00                	push   $0x0
  802967:	6a 11                	push   $0x11
  802969:	e8 4f fe ff ff       	call   8027bd <syscall>
  80296e:	83 c4 18             	add    $0x18,%esp
}
  802971:	90                   	nop
  802972:	c9                   	leave  
  802973:	c3                   	ret    

00802974 <sys_cputc>:

void
sys_cputc(const char c)
{
  802974:	55                   	push   %ebp
  802975:	89 e5                	mov    %esp,%ebp
  802977:	83 ec 04             	sub    $0x4,%esp
  80297a:	8b 45 08             	mov    0x8(%ebp),%eax
  80297d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802980:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802984:	6a 00                	push   $0x0
  802986:	6a 00                	push   $0x0
  802988:	6a 00                	push   $0x0
  80298a:	6a 00                	push   $0x0
  80298c:	50                   	push   %eax
  80298d:	6a 01                	push   $0x1
  80298f:	e8 29 fe ff ff       	call   8027bd <syscall>
  802994:	83 c4 18             	add    $0x18,%esp
}
  802997:	90                   	nop
  802998:	c9                   	leave  
  802999:	c3                   	ret    

0080299a <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80299a:	55                   	push   %ebp
  80299b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80299d:	6a 00                	push   $0x0
  80299f:	6a 00                	push   $0x0
  8029a1:	6a 00                	push   $0x0
  8029a3:	6a 00                	push   $0x0
  8029a5:	6a 00                	push   $0x0
  8029a7:	6a 14                	push   $0x14
  8029a9:	e8 0f fe ff ff       	call   8027bd <syscall>
  8029ae:	83 c4 18             	add    $0x18,%esp
}
  8029b1:	90                   	nop
  8029b2:	c9                   	leave  
  8029b3:	c3                   	ret    

008029b4 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8029b4:	55                   	push   %ebp
  8029b5:	89 e5                	mov    %esp,%ebp
  8029b7:	83 ec 04             	sub    $0x4,%esp
  8029ba:	8b 45 10             	mov    0x10(%ebp),%eax
  8029bd:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8029c0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8029c3:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8029c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8029ca:	6a 00                	push   $0x0
  8029cc:	51                   	push   %ecx
  8029cd:	52                   	push   %edx
  8029ce:	ff 75 0c             	pushl  0xc(%ebp)
  8029d1:	50                   	push   %eax
  8029d2:	6a 15                	push   $0x15
  8029d4:	e8 e4 fd ff ff       	call   8027bd <syscall>
  8029d9:	83 c4 18             	add    $0x18,%esp
}
  8029dc:	c9                   	leave  
  8029dd:	c3                   	ret    

008029de <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8029de:	55                   	push   %ebp
  8029df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8029e1:	8b 55 10             	mov    0x10(%ebp),%edx
  8029e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029e7:	6a 00                	push   $0x0
  8029e9:	6a 00                	push   $0x0
  8029eb:	52                   	push   %edx
  8029ec:	50                   	push   %eax
  8029ed:	ff 75 08             	pushl  0x8(%ebp)
  8029f0:	6a 16                	push   $0x16
  8029f2:	e8 c6 fd ff ff       	call   8027bd <syscall>
  8029f7:	83 c4 18             	add    $0x18,%esp
}
  8029fa:	c9                   	leave  
  8029fb:	c3                   	ret    

008029fc <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8029fc:	55                   	push   %ebp
  8029fd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8029ff:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a02:	8b 45 08             	mov    0x8(%ebp),%eax
  802a05:	6a 00                	push   $0x0
  802a07:	6a 00                	push   $0x0
  802a09:	6a 00                	push   $0x0
  802a0b:	52                   	push   %edx
  802a0c:	50                   	push   %eax
  802a0d:	6a 17                	push   $0x17
  802a0f:	e8 a9 fd ff ff       	call   8027bd <syscall>
  802a14:	83 c4 18             	add    $0x18,%esp
}
  802a17:	c9                   	leave  
  802a18:	c3                   	ret    

00802a19 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802a19:	55                   	push   %ebp
  802a1a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802a1c:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a1f:	8b 45 08             	mov    0x8(%ebp),%eax
  802a22:	6a 00                	push   $0x0
  802a24:	6a 00                	push   $0x0
  802a26:	6a 00                	push   $0x0
  802a28:	52                   	push   %edx
  802a29:	50                   	push   %eax
  802a2a:	6a 18                	push   $0x18
  802a2c:	e8 8c fd ff ff       	call   8027bd <syscall>
  802a31:	83 c4 18             	add    $0x18,%esp
}
  802a34:	c9                   	leave  
  802a35:	c3                   	ret    

00802a36 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802a36:	55                   	push   %ebp
  802a37:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802a39:	8b 45 08             	mov    0x8(%ebp),%eax
  802a3c:	6a 00                	push   $0x0
  802a3e:	ff 75 14             	pushl  0x14(%ebp)
  802a41:	ff 75 10             	pushl  0x10(%ebp)
  802a44:	ff 75 0c             	pushl  0xc(%ebp)
  802a47:	50                   	push   %eax
  802a48:	6a 19                	push   $0x19
  802a4a:	e8 6e fd ff ff       	call   8027bd <syscall>
  802a4f:	83 c4 18             	add    $0x18,%esp
}
  802a52:	c9                   	leave  
  802a53:	c3                   	ret    

00802a54 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802a54:	55                   	push   %ebp
  802a55:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802a57:	8b 45 08             	mov    0x8(%ebp),%eax
  802a5a:	6a 00                	push   $0x0
  802a5c:	6a 00                	push   $0x0
  802a5e:	6a 00                	push   $0x0
  802a60:	6a 00                	push   $0x0
  802a62:	50                   	push   %eax
  802a63:	6a 1a                	push   $0x1a
  802a65:	e8 53 fd ff ff       	call   8027bd <syscall>
  802a6a:	83 c4 18             	add    $0x18,%esp
}
  802a6d:	90                   	nop
  802a6e:	c9                   	leave  
  802a6f:	c3                   	ret    

00802a70 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802a70:	55                   	push   %ebp
  802a71:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802a73:	8b 45 08             	mov    0x8(%ebp),%eax
  802a76:	6a 00                	push   $0x0
  802a78:	6a 00                	push   $0x0
  802a7a:	6a 00                	push   $0x0
  802a7c:	6a 00                	push   $0x0
  802a7e:	50                   	push   %eax
  802a7f:	6a 1b                	push   $0x1b
  802a81:	e8 37 fd ff ff       	call   8027bd <syscall>
  802a86:	83 c4 18             	add    $0x18,%esp
}
  802a89:	c9                   	leave  
  802a8a:	c3                   	ret    

00802a8b <sys_getenvid>:

int32 sys_getenvid(void)
{
  802a8b:	55                   	push   %ebp
  802a8c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802a8e:	6a 00                	push   $0x0
  802a90:	6a 00                	push   $0x0
  802a92:	6a 00                	push   $0x0
  802a94:	6a 00                	push   $0x0
  802a96:	6a 00                	push   $0x0
  802a98:	6a 05                	push   $0x5
  802a9a:	e8 1e fd ff ff       	call   8027bd <syscall>
  802a9f:	83 c4 18             	add    $0x18,%esp
}
  802aa2:	c9                   	leave  
  802aa3:	c3                   	ret    

00802aa4 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802aa4:	55                   	push   %ebp
  802aa5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802aa7:	6a 00                	push   $0x0
  802aa9:	6a 00                	push   $0x0
  802aab:	6a 00                	push   $0x0
  802aad:	6a 00                	push   $0x0
  802aaf:	6a 00                	push   $0x0
  802ab1:	6a 06                	push   $0x6
  802ab3:	e8 05 fd ff ff       	call   8027bd <syscall>
  802ab8:	83 c4 18             	add    $0x18,%esp
}
  802abb:	c9                   	leave  
  802abc:	c3                   	ret    

00802abd <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802abd:	55                   	push   %ebp
  802abe:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802ac0:	6a 00                	push   $0x0
  802ac2:	6a 00                	push   $0x0
  802ac4:	6a 00                	push   $0x0
  802ac6:	6a 00                	push   $0x0
  802ac8:	6a 00                	push   $0x0
  802aca:	6a 07                	push   $0x7
  802acc:	e8 ec fc ff ff       	call   8027bd <syscall>
  802ad1:	83 c4 18             	add    $0x18,%esp
}
  802ad4:	c9                   	leave  
  802ad5:	c3                   	ret    

00802ad6 <sys_exit_env>:


void sys_exit_env(void)
{
  802ad6:	55                   	push   %ebp
  802ad7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802ad9:	6a 00                	push   $0x0
  802adb:	6a 00                	push   $0x0
  802add:	6a 00                	push   $0x0
  802adf:	6a 00                	push   $0x0
  802ae1:	6a 00                	push   $0x0
  802ae3:	6a 1c                	push   $0x1c
  802ae5:	e8 d3 fc ff ff       	call   8027bd <syscall>
  802aea:	83 c4 18             	add    $0x18,%esp
}
  802aed:	90                   	nop
  802aee:	c9                   	leave  
  802aef:	c3                   	ret    

00802af0 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802af0:	55                   	push   %ebp
  802af1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802af3:	6a 00                	push   $0x0
  802af5:	6a 00                	push   $0x0
  802af7:	ff 75 10             	pushl  0x10(%ebp)
  802afa:	ff 75 0c             	pushl  0xc(%ebp)
  802afd:	ff 75 08             	pushl  0x8(%ebp)
  802b00:	6a 13                	push   $0x13
  802b02:	e8 b6 fc ff ff       	call   8027bd <syscall>
  802b07:	83 c4 18             	add    $0x18,%esp
	return ;
  802b0a:	90                   	nop
}
  802b0b:	c9                   	leave  
  802b0c:	c3                   	ret    

00802b0d <sys_rcr2>:
uint32 sys_rcr2()
{
  802b0d:	55                   	push   %ebp
  802b0e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802b10:	6a 00                	push   $0x0
  802b12:	6a 00                	push   $0x0
  802b14:	6a 00                	push   $0x0
  802b16:	6a 00                	push   $0x0
  802b18:	6a 00                	push   $0x0
  802b1a:	6a 1e                	push   $0x1e
  802b1c:	e8 9c fc ff ff       	call   8027bd <syscall>
  802b21:	83 c4 18             	add    $0x18,%esp
}
  802b24:	c9                   	leave  
  802b25:	c3                   	ret    

00802b26 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802b26:	55                   	push   %ebp
  802b27:	89 e5                	mov    %esp,%ebp
  802b29:	83 ec 04             	sub    $0x4,%esp
  802b2c:	8b 45 08             	mov    0x8(%ebp),%eax
  802b2f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802b32:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802b36:	6a 00                	push   $0x0
  802b38:	6a 00                	push   $0x0
  802b3a:	6a 00                	push   $0x0
  802b3c:	6a 00                	push   $0x0
  802b3e:	50                   	push   %eax
  802b3f:	6a 1f                	push   $0x1f
  802b41:	e8 77 fc ff ff       	call   8027bd <syscall>
  802b46:	83 c4 18             	add    $0x18,%esp
	return ;
  802b49:	90                   	nop
}
  802b4a:	c9                   	leave  
  802b4b:	c3                   	ret    

00802b4c <rsttst>:
void rsttst()
{
  802b4c:	55                   	push   %ebp
  802b4d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802b4f:	6a 00                	push   $0x0
  802b51:	6a 00                	push   $0x0
  802b53:	6a 00                	push   $0x0
  802b55:	6a 00                	push   $0x0
  802b57:	6a 00                	push   $0x0
  802b59:	6a 21                	push   $0x21
  802b5b:	e8 5d fc ff ff       	call   8027bd <syscall>
  802b60:	83 c4 18             	add    $0x18,%esp
	return ;
  802b63:	90                   	nop
}
  802b64:	c9                   	leave  
  802b65:	c3                   	ret    

00802b66 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802b66:	55                   	push   %ebp
  802b67:	89 e5                	mov    %esp,%ebp
  802b69:	83 ec 04             	sub    $0x4,%esp
  802b6c:	8b 45 14             	mov    0x14(%ebp),%eax
  802b6f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802b72:	8b 55 18             	mov    0x18(%ebp),%edx
  802b75:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802b79:	52                   	push   %edx
  802b7a:	50                   	push   %eax
  802b7b:	ff 75 10             	pushl  0x10(%ebp)
  802b7e:	ff 75 0c             	pushl  0xc(%ebp)
  802b81:	ff 75 08             	pushl  0x8(%ebp)
  802b84:	6a 20                	push   $0x20
  802b86:	e8 32 fc ff ff       	call   8027bd <syscall>
  802b8b:	83 c4 18             	add    $0x18,%esp
	return ;
  802b8e:	90                   	nop
}
  802b8f:	c9                   	leave  
  802b90:	c3                   	ret    

00802b91 <chktst>:
void chktst(uint32 n)
{
  802b91:	55                   	push   %ebp
  802b92:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802b94:	6a 00                	push   $0x0
  802b96:	6a 00                	push   $0x0
  802b98:	6a 00                	push   $0x0
  802b9a:	6a 00                	push   $0x0
  802b9c:	ff 75 08             	pushl  0x8(%ebp)
  802b9f:	6a 22                	push   $0x22
  802ba1:	e8 17 fc ff ff       	call   8027bd <syscall>
  802ba6:	83 c4 18             	add    $0x18,%esp
	return ;
  802ba9:	90                   	nop
}
  802baa:	c9                   	leave  
  802bab:	c3                   	ret    

00802bac <inctst>:

void inctst()
{
  802bac:	55                   	push   %ebp
  802bad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802baf:	6a 00                	push   $0x0
  802bb1:	6a 00                	push   $0x0
  802bb3:	6a 00                	push   $0x0
  802bb5:	6a 00                	push   $0x0
  802bb7:	6a 00                	push   $0x0
  802bb9:	6a 23                	push   $0x23
  802bbb:	e8 fd fb ff ff       	call   8027bd <syscall>
  802bc0:	83 c4 18             	add    $0x18,%esp
	return ;
  802bc3:	90                   	nop
}
  802bc4:	c9                   	leave  
  802bc5:	c3                   	ret    

00802bc6 <gettst>:
uint32 gettst()
{
  802bc6:	55                   	push   %ebp
  802bc7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802bc9:	6a 00                	push   $0x0
  802bcb:	6a 00                	push   $0x0
  802bcd:	6a 00                	push   $0x0
  802bcf:	6a 00                	push   $0x0
  802bd1:	6a 00                	push   $0x0
  802bd3:	6a 24                	push   $0x24
  802bd5:	e8 e3 fb ff ff       	call   8027bd <syscall>
  802bda:	83 c4 18             	add    $0x18,%esp
}
  802bdd:	c9                   	leave  
  802bde:	c3                   	ret    

00802bdf <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802bdf:	55                   	push   %ebp
  802be0:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802be2:	6a 00                	push   $0x0
  802be4:	6a 00                	push   $0x0
  802be6:	6a 00                	push   $0x0
  802be8:	6a 00                	push   $0x0
  802bea:	6a 00                	push   $0x0
  802bec:	6a 25                	push   $0x25
  802bee:	e8 ca fb ff ff       	call   8027bd <syscall>
  802bf3:	83 c4 18             	add    $0x18,%esp
  802bf6:	a3 48 50 90 00       	mov    %eax,0x905048
	return uheapPlaceStrategy ;
  802bfb:	a1 48 50 90 00       	mov    0x905048,%eax
}
  802c00:	c9                   	leave  
  802c01:	c3                   	ret    

00802c02 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802c02:	55                   	push   %ebp
  802c03:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802c05:	8b 45 08             	mov    0x8(%ebp),%eax
  802c08:	a3 48 50 90 00       	mov    %eax,0x905048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802c0d:	6a 00                	push   $0x0
  802c0f:	6a 00                	push   $0x0
  802c11:	6a 00                	push   $0x0
  802c13:	6a 00                	push   $0x0
  802c15:	ff 75 08             	pushl  0x8(%ebp)
  802c18:	6a 26                	push   $0x26
  802c1a:	e8 9e fb ff ff       	call   8027bd <syscall>
  802c1f:	83 c4 18             	add    $0x18,%esp
	return ;
  802c22:	90                   	nop
}
  802c23:	c9                   	leave  
  802c24:	c3                   	ret    

00802c25 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802c25:	55                   	push   %ebp
  802c26:	89 e5                	mov    %esp,%ebp
  802c28:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802c29:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802c2c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802c2f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802c32:	8b 45 08             	mov    0x8(%ebp),%eax
  802c35:	6a 00                	push   $0x0
  802c37:	53                   	push   %ebx
  802c38:	51                   	push   %ecx
  802c39:	52                   	push   %edx
  802c3a:	50                   	push   %eax
  802c3b:	6a 27                	push   $0x27
  802c3d:	e8 7b fb ff ff       	call   8027bd <syscall>
  802c42:	83 c4 18             	add    $0x18,%esp
}
  802c45:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802c48:	c9                   	leave  
  802c49:	c3                   	ret    

00802c4a <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802c4a:	55                   	push   %ebp
  802c4b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802c4d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802c50:	8b 45 08             	mov    0x8(%ebp),%eax
  802c53:	6a 00                	push   $0x0
  802c55:	6a 00                	push   $0x0
  802c57:	6a 00                	push   $0x0
  802c59:	52                   	push   %edx
  802c5a:	50                   	push   %eax
  802c5b:	6a 28                	push   $0x28
  802c5d:	e8 5b fb ff ff       	call   8027bd <syscall>
  802c62:	83 c4 18             	add    $0x18,%esp
}
  802c65:	c9                   	leave  
  802c66:	c3                   	ret    

00802c67 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802c67:	55                   	push   %ebp
  802c68:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802c6a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802c6d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802c70:	8b 45 08             	mov    0x8(%ebp),%eax
  802c73:	6a 00                	push   $0x0
  802c75:	51                   	push   %ecx
  802c76:	ff 75 10             	pushl  0x10(%ebp)
  802c79:	52                   	push   %edx
  802c7a:	50                   	push   %eax
  802c7b:	6a 29                	push   $0x29
  802c7d:	e8 3b fb ff ff       	call   8027bd <syscall>
  802c82:	83 c4 18             	add    $0x18,%esp
}
  802c85:	c9                   	leave  
  802c86:	c3                   	ret    

00802c87 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802c87:	55                   	push   %ebp
  802c88:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802c8a:	6a 00                	push   $0x0
  802c8c:	6a 00                	push   $0x0
  802c8e:	ff 75 10             	pushl  0x10(%ebp)
  802c91:	ff 75 0c             	pushl  0xc(%ebp)
  802c94:	ff 75 08             	pushl  0x8(%ebp)
  802c97:	6a 12                	push   $0x12
  802c99:	e8 1f fb ff ff       	call   8027bd <syscall>
  802c9e:	83 c4 18             	add    $0x18,%esp
	return ;
  802ca1:	90                   	nop
}
  802ca2:	c9                   	leave  
  802ca3:	c3                   	ret    

00802ca4 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802ca4:	55                   	push   %ebp
  802ca5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802ca7:	8b 55 0c             	mov    0xc(%ebp),%edx
  802caa:	8b 45 08             	mov    0x8(%ebp),%eax
  802cad:	6a 00                	push   $0x0
  802caf:	6a 00                	push   $0x0
  802cb1:	6a 00                	push   $0x0
  802cb3:	52                   	push   %edx
  802cb4:	50                   	push   %eax
  802cb5:	6a 2a                	push   $0x2a
  802cb7:	e8 01 fb ff ff       	call   8027bd <syscall>
  802cbc:	83 c4 18             	add    $0x18,%esp
	return;
  802cbf:	90                   	nop
}
  802cc0:	c9                   	leave  
  802cc1:	c3                   	ret    

00802cc2 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802cc2:	55                   	push   %ebp
  802cc3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802cc5:	6a 00                	push   $0x0
  802cc7:	6a 00                	push   $0x0
  802cc9:	6a 00                	push   $0x0
  802ccb:	6a 00                	push   $0x0
  802ccd:	6a 00                	push   $0x0
  802ccf:	6a 2b                	push   $0x2b
  802cd1:	e8 e7 fa ff ff       	call   8027bd <syscall>
  802cd6:	83 c4 18             	add    $0x18,%esp
}
  802cd9:	c9                   	leave  
  802cda:	c3                   	ret    

00802cdb <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802cdb:	55                   	push   %ebp
  802cdc:	89 e5                	mov    %esp,%ebp
  802cde:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802ce1:	83 ec 04             	sub    $0x4,%esp
  802ce4:	68 03 41 80 00       	push   $0x804103
  802ce9:	68 0a 01 00 00       	push   $0x10a
  802cee:	68 13 41 80 00       	push   $0x804113
  802cf3:	e8 b5 dc ff ff       	call   8009ad <_panic>

00802cf8 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802cf8:	55                   	push   %ebp
  802cf9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802cfb:	6a 00                	push   $0x0
  802cfd:	6a 00                	push   $0x0
  802cff:	6a 00                	push   $0x0
  802d01:	ff 75 0c             	pushl  0xc(%ebp)
  802d04:	ff 75 08             	pushl  0x8(%ebp)
  802d07:	6a 33                	push   $0x33
  802d09:	e8 af fa ff ff       	call   8027bd <syscall>
  802d0e:	83 c4 18             	add    $0x18,%esp
	return;
  802d11:	90                   	nop
}
  802d12:	c9                   	leave  
  802d13:	c3                   	ret    

00802d14 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802d14:	55                   	push   %ebp
  802d15:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802d17:	6a 00                	push   $0x0
  802d19:	6a 00                	push   $0x0
  802d1b:	6a 00                	push   $0x0
  802d1d:	ff 75 0c             	pushl  0xc(%ebp)
  802d20:	ff 75 08             	pushl  0x8(%ebp)
  802d23:	6a 34                	push   $0x34
  802d25:	e8 93 fa ff ff       	call   8027bd <syscall>
  802d2a:	83 c4 18             	add    $0x18,%esp
	return ;
  802d2d:	90                   	nop
}
  802d2e:	c9                   	leave  
  802d2f:	c3                   	ret    

00802d30 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802d30:	55                   	push   %ebp
  802d31:	89 e5                	mov    %esp,%ebp
  802d33:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802d36:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802d3d:	eb 36                	jmp    802d75 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802d3f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d42:	c1 e0 04             	shl    $0x4,%eax
  802d45:	05 60 50 90 00       	add    $0x905060,%eax
  802d4a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802d50:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d53:	c1 e0 04             	shl    $0x4,%eax
  802d56:	05 64 50 90 00       	add    $0x905064,%eax
  802d5b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802d61:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d64:	c1 e0 04             	shl    $0x4,%eax
  802d67:	05 6c 50 90 00       	add    $0x90506c,%eax
  802d6c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802d72:	ff 45 fc             	incl   -0x4(%ebp)
  802d75:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802d79:	7e c4                	jle    802d3f <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802d7b:	90                   	nop
  802d7c:	c9                   	leave  
  802d7d:	c3                   	ret    

00802d7e <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802d7e:	55                   	push   %ebp
  802d7f:	89 e5                	mov    %esp,%ebp
  802d81:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802d84:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802d8b:	eb 24                	jmp    802db1 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802d8d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d90:	c1 e0 04             	shl    $0x4,%eax
  802d93:	05 6c 50 90 00       	add    $0x90506c,%eax
  802d98:	8b 00                	mov    (%eax),%eax
  802d9a:	83 ec 04             	sub    $0x4,%esp
  802d9d:	50                   	push   %eax
  802d9e:	ff 75 f4             	pushl  -0xc(%ebp)
  802da1:	68 24 41 80 00       	push   $0x804124
  802da6:	e8 d0 de ff ff       	call   800c7b <cprintf>
  802dab:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802dae:	ff 45 f4             	incl   -0xc(%ebp)
  802db1:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802db5:	7e d6                	jle    802d8d <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802db7:	90                   	nop
  802db8:	c9                   	leave  
  802db9:	c3                   	ret    

00802dba <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  802dba:	55                   	push   %ebp
  802dbb:	89 e5                	mov    %esp,%ebp
  802dbd:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  802dc0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802dc4:	75 07                	jne    802dcd <get_block_size+0x13>
  802dc6:	b8 00 00 00 00       	mov    $0x0,%eax
  802dcb:	eb 1c                	jmp    802de9 <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802dcd:	8b 45 08             	mov    0x8(%ebp),%eax
  802dd0:	83 e8 0a             	sub    $0xa,%eax
  802dd3:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  802dd6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802dd9:	8a 00                	mov    (%eax),%al
  802ddb:	0f b6 c0             	movzbl %al,%eax
  802dde:	ba 01 00 00 00       	mov    $0x1,%edx
  802de3:	88 c1                	mov    %al,%cl
  802de5:	d3 e2                	shl    %cl,%edx
  802de7:	89 d0                	mov    %edx,%eax
}
  802de9:	c9                   	leave  
  802dea:	c3                   	ret    

00802deb <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  802deb:	55                   	push   %ebp
  802dec:	89 e5                	mov    %esp,%ebp
  802dee:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  802df1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802df5:	74 09                	je     802e00 <alloc_block+0x15>
  802df7:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  802dfe:	76 0a                	jbe    802e0a <alloc_block+0x1f>
  802e00:	b8 00 00 00 00       	mov    $0x0,%eax
  802e05:	e9 45 03 00 00       	jmp    80314f <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  802e0a:	8b 45 08             	mov    0x8(%ebp),%eax
  802e0d:	83 c0 0a             	add    $0xa,%eax
  802e10:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802e13:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  802e17:	eb 1b                	jmp    802e34 <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802e19:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802e1d:	ba 01 00 00 00       	mov    $0x1,%edx
  802e22:	88 c1                	mov    %al,%cl
  802e24:	d3 e2                	shl    %cl,%edx
  802e26:	89 d0                	mov    %edx,%eax
  802e28:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802e2b:	73 0f                	jae    802e3c <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802e2d:	8a 45 f7             	mov    -0x9(%ebp),%al
  802e30:	40                   	inc    %eax
  802e31:	88 45 f7             	mov    %al,-0x9(%ebp)
  802e34:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802e38:	76 df                	jbe    802e19 <alloc_block+0x2e>
  802e3a:	eb 01                	jmp    802e3d <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802e3c:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  802e3d:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802e41:	76 0a                	jbe    802e4d <alloc_block+0x62>
  802e43:	b8 00 00 00 00       	mov    $0x0,%eax
  802e48:	e9 02 03 00 00       	jmp    80314f <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802e4d:	8a 45 f7             	mov    -0x9(%ebp),%al
  802e50:	88 45 f6             	mov    %al,-0xa(%ebp)
  802e53:	eb 19                	jmp    802e6e <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802e55:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802e59:	c1 e0 04             	shl    $0x4,%eax
  802e5c:	05 60 50 90 00       	add    $0x905060,%eax
  802e61:	8b 00                	mov    (%eax),%eax
  802e63:	85 c0                	test   %eax,%eax
  802e65:	75 0f                	jne    802e76 <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802e67:	8a 45 f6             	mov    -0xa(%ebp),%al
  802e6a:	40                   	inc    %eax
  802e6b:	88 45 f6             	mov    %al,-0xa(%ebp)
  802e6e:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802e72:	76 e1                	jbe    802e55 <alloc_block+0x6a>
  802e74:	eb 01                	jmp    802e77 <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802e76:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  802e77:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802e7b:	0f 86 0b 01 00 00    	jbe    802f8c <alloc_block+0x1a1>
		void *page =create_buddy_space();
  802e81:	e8 19 ed ff ff       	call   801b9f <create_buddy_space>
  802e86:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  802e89:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802e8d:	75 0a                	jne    802e99 <alloc_block+0xae>
  802e8f:	b8 00 00 00 00       	mov    $0x0,%eax
  802e94:	e9 b6 02 00 00       	jmp    80314f <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  802e99:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e9c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  802e9f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ea2:	05 00 08 00 00       	add    $0x800,%eax
  802ea7:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  802eaa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ead:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  802eb0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802eb3:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  802eb7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802eba:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  802ebd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ec0:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  802ec4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802ec8:	75 14                	jne    802ede <alloc_block+0xf3>
  802eca:	83 ec 04             	sub    $0x4,%esp
  802ecd:	68 34 41 80 00       	push   $0x804134
  802ed2:	6a 55                	push   $0x55
  802ed4:	68 57 41 80 00       	push   $0x804157
  802ed9:	e8 cf da ff ff       	call   8009ad <_panic>
  802ede:	8b 15 10 51 90 00    	mov    0x905110,%edx
  802ee4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ee7:	89 50 02             	mov    %edx,0x2(%eax)
  802eea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802eed:	8b 40 02             	mov    0x2(%eax),%eax
  802ef0:	85 c0                	test   %eax,%eax
  802ef2:	74 0d                	je     802f01 <alloc_block+0x116>
  802ef4:	a1 10 51 90 00       	mov    0x905110,%eax
  802ef9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802efc:	89 50 06             	mov    %edx,0x6(%eax)
  802eff:	eb 08                	jmp    802f09 <alloc_block+0x11e>
  802f01:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f04:	a3 14 51 90 00       	mov    %eax,0x905114
  802f09:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f0c:	a3 10 51 90 00       	mov    %eax,0x905110
  802f11:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f14:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f1b:	a1 1c 51 90 00       	mov    0x90511c,%eax
  802f20:	40                   	inc    %eax
  802f21:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  802f26:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802f2a:	75 14                	jne    802f40 <alloc_block+0x155>
  802f2c:	83 ec 04             	sub    $0x4,%esp
  802f2f:	68 34 41 80 00       	push   $0x804134
  802f34:	6a 56                	push   $0x56
  802f36:	68 57 41 80 00       	push   $0x804157
  802f3b:	e8 6d da ff ff       	call   8009ad <_panic>
  802f40:	8b 15 10 51 90 00    	mov    0x905110,%edx
  802f46:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f49:	89 50 02             	mov    %edx,0x2(%eax)
  802f4c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f4f:	8b 40 02             	mov    0x2(%eax),%eax
  802f52:	85 c0                	test   %eax,%eax
  802f54:	74 0d                	je     802f63 <alloc_block+0x178>
  802f56:	a1 10 51 90 00       	mov    0x905110,%eax
  802f5b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802f5e:	89 50 06             	mov    %edx,0x6(%eax)
  802f61:	eb 08                	jmp    802f6b <alloc_block+0x180>
  802f63:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f66:	a3 14 51 90 00       	mov    %eax,0x905114
  802f6b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f6e:	a3 10 51 90 00       	mov    %eax,0x905110
  802f73:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f76:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f7d:	a1 1c 51 90 00       	mov    0x90511c,%eax
  802f82:	40                   	inc    %eax
  802f83:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  802f88:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  802f8c:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802f90:	c1 e0 04             	shl    $0x4,%eax
  802f93:	05 60 50 90 00       	add    $0x905060,%eax
  802f98:	8b 00                	mov    (%eax),%eax
  802f9a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  802f9d:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802fa1:	75 14                	jne    802fb7 <alloc_block+0x1cc>
  802fa3:	83 ec 04             	sub    $0x4,%esp
  802fa6:	68 6f 41 80 00       	push   $0x80416f
  802fab:	6a 5a                	push   $0x5a
  802fad:	68 57 41 80 00       	push   $0x804157
  802fb2:	e8 f6 d9 ff ff       	call   8009ad <_panic>
  802fb7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fba:	8b 40 02             	mov    0x2(%eax),%eax
  802fbd:	85 c0                	test   %eax,%eax
  802fbf:	74 11                	je     802fd2 <alloc_block+0x1e7>
  802fc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fc4:	8b 40 02             	mov    0x2(%eax),%eax
  802fc7:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802fca:	8b 52 06             	mov    0x6(%edx),%edx
  802fcd:	89 50 06             	mov    %edx,0x6(%eax)
  802fd0:	eb 15                	jmp    802fe7 <alloc_block+0x1fc>
  802fd2:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802fd6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fd9:	8b 40 06             	mov    0x6(%eax),%eax
  802fdc:	c1 e2 04             	shl    $0x4,%edx
  802fdf:	81 c2 64 50 90 00    	add    $0x905064,%edx
  802fe5:	89 02                	mov    %eax,(%edx)
  802fe7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fea:	8b 40 06             	mov    0x6(%eax),%eax
  802fed:	85 c0                	test   %eax,%eax
  802fef:	74 11                	je     803002 <alloc_block+0x217>
  802ff1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ff4:	8b 40 06             	mov    0x6(%eax),%eax
  802ff7:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802ffa:	8b 52 02             	mov    0x2(%edx),%edx
  802ffd:	89 50 02             	mov    %edx,0x2(%eax)
  803000:	eb 15                	jmp    803017 <alloc_block+0x22c>
  803002:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  803006:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803009:	8b 40 02             	mov    0x2(%eax),%eax
  80300c:	c1 e2 04             	shl    $0x4,%edx
  80300f:	81 c2 60 50 90 00    	add    $0x905060,%edx
  803015:	89 02                	mov    %eax,(%edx)
  803017:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80301a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803021:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803024:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80302b:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80302f:	89 c2                	mov    %eax,%edx
  803031:	c1 e2 04             	shl    $0x4,%edx
  803034:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  80303a:	8b 12                	mov    (%edx),%edx
  80303c:	4a                   	dec    %edx
  80303d:	c1 e0 04             	shl    $0x4,%eax
  803040:	05 6c 50 90 00       	add    $0x90506c,%eax
  803045:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  803047:	e9 e2 00 00 00       	jmp    80312e <alloc_block+0x343>
		foundLevel--;
  80304c:	8a 45 f6             	mov    -0xa(%ebp),%al
  80304f:	48                   	dec    %eax
  803050:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  803053:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803056:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  803059:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80305d:	ba 01 00 00 00       	mov    $0x1,%edx
  803062:	88 c1                	mov    %al,%cl
  803064:	d3 e2                	shl    %cl,%edx
  803066:	89 d0                	mov    %edx,%eax
  803068:	89 c2                	mov    %eax,%edx
  80306a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80306d:	01 d0                	add    %edx,%eax
  80306f:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  803072:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803075:	8a 55 f6             	mov    -0xa(%ebp),%dl
  803078:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  80307a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80307d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  803081:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803084:	8a 55 f6             	mov    -0xa(%ebp),%dl
  803087:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  803089:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80308c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  803090:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  803094:	75 14                	jne    8030aa <alloc_block+0x2bf>
  803096:	83 ec 04             	sub    $0x4,%esp
  803099:	68 34 41 80 00       	push   $0x804134
  80309e:	6a 63                	push   $0x63
  8030a0:	68 57 41 80 00       	push   $0x804157
  8030a5:	e8 03 d9 ff ff       	call   8009ad <_panic>
  8030aa:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8030ae:	c1 e0 04             	shl    $0x4,%eax
  8030b1:	05 60 50 90 00       	add    $0x905060,%eax
  8030b6:	8b 10                	mov    (%eax),%edx
  8030b8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030bb:	89 50 02             	mov    %edx,0x2(%eax)
  8030be:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030c1:	8b 40 02             	mov    0x2(%eax),%eax
  8030c4:	85 c0                	test   %eax,%eax
  8030c6:	74 16                	je     8030de <alloc_block+0x2f3>
  8030c8:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8030cc:	c1 e0 04             	shl    $0x4,%eax
  8030cf:	05 60 50 90 00       	add    $0x905060,%eax
  8030d4:	8b 00                	mov    (%eax),%eax
  8030d6:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8030d9:	89 50 06             	mov    %edx,0x6(%eax)
  8030dc:	eb 12                	jmp    8030f0 <alloc_block+0x305>
  8030de:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8030e2:	c1 e0 04             	shl    $0x4,%eax
  8030e5:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  8030eb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030ee:	89 02                	mov    %eax,(%edx)
  8030f0:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8030f4:	c1 e0 04             	shl    $0x4,%eax
  8030f7:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  8030fd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803100:	89 02                	mov    %eax,(%edx)
  803102:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803105:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80310c:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803110:	89 c2                	mov    %eax,%edx
  803112:	c1 e2 04             	shl    $0x4,%edx
  803115:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  80311b:	8b 12                	mov    (%edx),%edx
  80311d:	42                   	inc    %edx
  80311e:	c1 e0 04             	shl    $0x4,%eax
  803121:	05 6c 50 90 00       	add    $0x90506c,%eax
  803126:	89 10                	mov    %edx,(%eax)
	    block =left;
  803128:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80312b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  80312e:	8a 45 f6             	mov    -0xa(%ebp),%al
  803131:	3a 45 f7             	cmp    -0x9(%ebp),%al
  803134:	0f 87 12 ff ff ff    	ja     80304c <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  80313a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80313d:	8a 55 f7             	mov    -0x9(%ebp),%dl
  803140:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  803142:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803145:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  803149:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80314c:	83 c0 0a             	add    $0xa,%eax
}
  80314f:	c9                   	leave  
  803150:	c3                   	ret    

00803151 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  803151:	55                   	push   %ebp
  803152:	89 e5                	mov    %esp,%ebp
  803154:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  803157:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80315b:	0f 84 3c 02 00 00    	je     80339d <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  803161:	8b 45 08             	mov    0x8(%ebp),%eax
  803164:	83 e8 0a             	sub    $0xa,%eax
  803167:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  80316a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80316d:	8a 40 01             	mov    0x1(%eax),%al
  803170:	3c 01                	cmp    $0x1,%al
  803172:	0f 84 28 02 00 00    	je     8033a0 <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  803178:	e9 5b 01 00 00       	jmp    8032d8 <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  80317d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803180:	8a 00                	mov    (%eax),%al
  803182:	0f b6 c0             	movzbl %al,%eax
  803185:	ba 01 00 00 00       	mov    $0x1,%edx
  80318a:	88 c1                	mov    %al,%cl
  80318c:	d3 e2                	shl    %cl,%edx
  80318e:	89 d0                	mov    %edx,%eax
  803190:	89 c2                	mov    %eax,%edx
  803192:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803195:	31 d0                	xor    %edx,%eax
  803197:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  80319a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80319d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  8031a0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031a3:	8a 40 01             	mov    0x1(%eax),%al
  8031a6:	84 c0                	test   %al,%al
  8031a8:	0f 84 37 01 00 00    	je     8032e5 <free_block+0x194>
  8031ae:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031b1:	8a 10                	mov    (%eax),%dl
  8031b3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031b6:	8a 00                	mov    (%eax),%al
  8031b8:	38 c2                	cmp    %al,%dl
  8031ba:	0f 85 25 01 00 00    	jne    8032e5 <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  8031c0:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8031c4:	75 14                	jne    8031da <free_block+0x89>
  8031c6:	83 ec 04             	sub    $0x4,%esp
  8031c9:	68 6f 41 80 00       	push   $0x80416f
  8031ce:	6a 7a                	push   $0x7a
  8031d0:	68 57 41 80 00       	push   $0x804157
  8031d5:	e8 d3 d7 ff ff       	call   8009ad <_panic>
  8031da:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031dd:	8b 40 02             	mov    0x2(%eax),%eax
  8031e0:	85 c0                	test   %eax,%eax
  8031e2:	74 11                	je     8031f5 <free_block+0xa4>
  8031e4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031e7:	8b 40 02             	mov    0x2(%eax),%eax
  8031ea:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8031ed:	8b 52 06             	mov    0x6(%edx),%edx
  8031f0:	89 50 06             	mov    %edx,0x6(%eax)
  8031f3:	eb 19                	jmp    80320e <free_block+0xbd>
  8031f5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031f8:	8a 00                	mov    (%eax),%al
  8031fa:	0f b6 d0             	movzbl %al,%edx
  8031fd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803200:	8b 40 06             	mov    0x6(%eax),%eax
  803203:	c1 e2 04             	shl    $0x4,%edx
  803206:	81 c2 64 50 90 00    	add    $0x905064,%edx
  80320c:	89 02                	mov    %eax,(%edx)
  80320e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803211:	8b 40 06             	mov    0x6(%eax),%eax
  803214:	85 c0                	test   %eax,%eax
  803216:	74 11                	je     803229 <free_block+0xd8>
  803218:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80321b:	8b 40 06             	mov    0x6(%eax),%eax
  80321e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803221:	8b 52 02             	mov    0x2(%edx),%edx
  803224:	89 50 02             	mov    %edx,0x2(%eax)
  803227:	eb 19                	jmp    803242 <free_block+0xf1>
  803229:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80322c:	8a 00                	mov    (%eax),%al
  80322e:	0f b6 d0             	movzbl %al,%edx
  803231:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803234:	8b 40 02             	mov    0x2(%eax),%eax
  803237:	c1 e2 04             	shl    $0x4,%edx
  80323a:	81 c2 60 50 90 00    	add    $0x905060,%edx
  803240:	89 02                	mov    %eax,(%edx)
  803242:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803245:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80324c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80324f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803256:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803259:	8a 00                	mov    (%eax),%al
  80325b:	0f b6 c0             	movzbl %al,%eax
  80325e:	89 c2                	mov    %eax,%edx
  803260:	c1 e2 04             	shl    $0x4,%edx
  803263:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803269:	8b 12                	mov    (%edx),%edx
  80326b:	4a                   	dec    %edx
  80326c:	c1 e0 04             	shl    $0x4,%eax
  80326f:	05 6c 50 90 00       	add    $0x90506c,%eax
  803274:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  803276:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803279:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80327c:	39 c2                	cmp    %eax,%edx
  80327e:	73 15                	jae    803295 <free_block+0x144>
			block->level =0;
  803280:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803283:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  803286:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803289:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  80328d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803290:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803293:	eb 0d                	jmp    8032a2 <free_block+0x151>
		} else {
			buddy->level =0;
  803295:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803298:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  80329b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80329e:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  8032a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032a5:	8a 00                	mov    (%eax),%al
  8032a7:	3c 0b                	cmp    $0xb,%al
  8032a9:	75 20                	jne    8032cb <free_block+0x17a>
			block->level =0;
  8032ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032ae:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  8032b1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032b4:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  8032b8:	83 ec 0c             	sub    $0xc,%esp
  8032bb:	ff 75 f4             	pushl  -0xc(%ebp)
  8032be:	e8 23 e9 ff ff       	call   801be6 <delete_buddy_space>
  8032c3:	83 c4 10             	add    $0x10,%esp
			return;
  8032c6:	e9 d6 00 00 00       	jmp    8033a1 <free_block+0x250>
		}
		block->level++;
  8032cb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032ce:	8a 00                	mov    (%eax),%al
  8032d0:	8d 50 01             	lea    0x1(%eax),%edx
  8032d3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032d6:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  8032d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032db:	8a 00                	mov    (%eax),%al
  8032dd:	3c 0b                	cmp    $0xb,%al
  8032df:	0f 86 98 fe ff ff    	jbe    80317d <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  8032e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032e8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  8032ec:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8032f0:	75 17                	jne    803309 <free_block+0x1b8>
  8032f2:	83 ec 04             	sub    $0x4,%esp
  8032f5:	68 90 41 80 00       	push   $0x804190
  8032fa:	68 8c 00 00 00       	push   $0x8c
  8032ff:	68 57 41 80 00       	push   $0x804157
  803304:	e8 a4 d6 ff ff       	call   8009ad <_panic>
  803309:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80330c:	8a 00                	mov    (%eax),%al
  80330e:	0f b6 c0             	movzbl %al,%eax
  803311:	c1 e0 04             	shl    $0x4,%eax
  803314:	05 64 50 90 00       	add    $0x905064,%eax
  803319:	8b 10                	mov    (%eax),%edx
  80331b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80331e:	89 50 06             	mov    %edx,0x6(%eax)
  803321:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803324:	8b 40 06             	mov    0x6(%eax),%eax
  803327:	85 c0                	test   %eax,%eax
  803329:	74 1a                	je     803345 <free_block+0x1f4>
  80332b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80332e:	8a 00                	mov    (%eax),%al
  803330:	0f b6 c0             	movzbl %al,%eax
  803333:	c1 e0 04             	shl    $0x4,%eax
  803336:	05 64 50 90 00       	add    $0x905064,%eax
  80333b:	8b 00                	mov    (%eax),%eax
  80333d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803340:	89 50 02             	mov    %edx,0x2(%eax)
  803343:	eb 16                	jmp    80335b <free_block+0x20a>
  803345:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803348:	8a 00                	mov    (%eax),%al
  80334a:	0f b6 c0             	movzbl %al,%eax
  80334d:	c1 e0 04             	shl    $0x4,%eax
  803350:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  803356:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803359:	89 02                	mov    %eax,(%edx)
  80335b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80335e:	8a 00                	mov    (%eax),%al
  803360:	0f b6 c0             	movzbl %al,%eax
  803363:	c1 e0 04             	shl    $0x4,%eax
  803366:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  80336c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80336f:	89 02                	mov    %eax,(%edx)
  803371:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803374:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80337b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80337e:	8a 00                	mov    (%eax),%al
  803380:	0f b6 c0             	movzbl %al,%eax
  803383:	89 c2                	mov    %eax,%edx
  803385:	c1 e2 04             	shl    $0x4,%edx
  803388:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  80338e:	8b 12                	mov    (%edx),%edx
  803390:	42                   	inc    %edx
  803391:	c1 e0 04             	shl    $0x4,%eax
  803394:	05 6c 50 90 00       	add    $0x90506c,%eax
  803399:	89 10                	mov    %edx,(%eax)
  80339b:	eb 04                	jmp    8033a1 <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  80339d:	90                   	nop
  80339e:	eb 01                	jmp    8033a1 <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  8033a0:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  8033a1:	c9                   	leave  
  8033a2:	c3                   	ret    

008033a3 <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  8033a3:	55                   	push   %ebp
  8033a4:	89 e5                	mov    %esp,%ebp
  8033a6:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  8033a9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8033ad:	75 13                	jne    8033c2 <realloc_block+0x1f>
  8033af:	83 ec 0c             	sub    $0xc,%esp
  8033b2:	ff 75 0c             	pushl  0xc(%ebp)
  8033b5:	e8 31 fa ff ff       	call   802deb <alloc_block>
  8033ba:	83 c4 10             	add    $0x10,%esp
  8033bd:	e9 cb 01 00 00       	jmp    80358d <realloc_block+0x1ea>
	if (newSize == 0) {
  8033c2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8033c6:	75 18                	jne    8033e0 <realloc_block+0x3d>
		free_block(va);
  8033c8:	83 ec 0c             	sub    $0xc,%esp
  8033cb:	ff 75 08             	pushl  0x8(%ebp)
  8033ce:	e8 7e fd ff ff       	call   803151 <free_block>
  8033d3:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8033d6:	b8 00 00 00 00       	mov    $0x0,%eax
  8033db:	e9 ad 01 00 00       	jmp    80358d <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  8033e0:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  8033e7:	76 0a                	jbe    8033f3 <realloc_block+0x50>
  8033e9:	b8 00 00 00 00       	mov    $0x0,%eax
  8033ee:	e9 9a 01 00 00       	jmp    80358d <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  8033f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8033f6:	83 e8 0a             	sub    $0xa,%eax
  8033f9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  8033fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8033ff:	83 c0 0a             	add    $0xa,%eax
  803402:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  803405:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  803409:	eb 07                	jmp    803412 <realloc_block+0x6f>
  80340b:	8a 45 f7             	mov    -0x9(%ebp),%al
  80340e:	40                   	inc    %eax
  80340f:	88 45 f7             	mov    %al,-0x9(%ebp)
  803412:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  803416:	ba 01 00 00 00       	mov    $0x1,%edx
  80341b:	88 c1                	mov    %al,%cl
  80341d:	d3 e2                	shl    %cl,%edx
  80341f:	89 d0                	mov    %edx,%eax
  803421:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803424:	72 e5                	jb     80340b <realloc_block+0x68>
	if (newLevel <= block->level) {
  803426:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803429:	8a 00                	mov    (%eax),%al
  80342b:	3a 45 f7             	cmp    -0x9(%ebp),%al
  80342e:	0f 82 02 01 00 00    	jb     803536 <realloc_block+0x193>
		while (block->level > newLevel) {
  803434:	e9 ea 00 00 00       	jmp    803523 <realloc_block+0x180>
			block->level--;
  803439:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80343c:	8a 00                	mov    (%eax),%al
  80343e:	8d 50 ff             	lea    -0x1(%eax),%edx
  803441:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803444:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  803446:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803449:	8a 00                	mov    (%eax),%al
  80344b:	0f b6 c0             	movzbl %al,%eax
  80344e:	ba 01 00 00 00       	mov    $0x1,%edx
  803453:	88 c1                	mov    %al,%cl
  803455:	d3 e2                	shl    %cl,%edx
  803457:	89 d0                	mov    %edx,%eax
  803459:	89 c2                	mov    %eax,%edx
  80345b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80345e:	01 d0                	add    %edx,%eax
  803460:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  803463:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803466:	8a 10                	mov    (%eax),%dl
  803468:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80346b:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  80346d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803470:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  803474:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803478:	75 17                	jne    803491 <realloc_block+0xee>
  80347a:	83 ec 04             	sub    $0x4,%esp
  80347d:	68 34 41 80 00       	push   $0x804134
  803482:	68 ab 00 00 00       	push   $0xab
  803487:	68 57 41 80 00       	push   $0x804157
  80348c:	e8 1c d5 ff ff       	call   8009ad <_panic>
  803491:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803494:	8a 00                	mov    (%eax),%al
  803496:	0f b6 c0             	movzbl %al,%eax
  803499:	c1 e0 04             	shl    $0x4,%eax
  80349c:	05 60 50 90 00       	add    $0x905060,%eax
  8034a1:	8b 10                	mov    (%eax),%edx
  8034a3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034a6:	89 50 02             	mov    %edx,0x2(%eax)
  8034a9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034ac:	8b 40 02             	mov    0x2(%eax),%eax
  8034af:	85 c0                	test   %eax,%eax
  8034b1:	74 1a                	je     8034cd <realloc_block+0x12a>
  8034b3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034b6:	8a 00                	mov    (%eax),%al
  8034b8:	0f b6 c0             	movzbl %al,%eax
  8034bb:	c1 e0 04             	shl    $0x4,%eax
  8034be:	05 60 50 90 00       	add    $0x905060,%eax
  8034c3:	8b 00                	mov    (%eax),%eax
  8034c5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8034c8:	89 50 06             	mov    %edx,0x6(%eax)
  8034cb:	eb 16                	jmp    8034e3 <realloc_block+0x140>
  8034cd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034d0:	8a 00                	mov    (%eax),%al
  8034d2:	0f b6 c0             	movzbl %al,%eax
  8034d5:	c1 e0 04             	shl    $0x4,%eax
  8034d8:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  8034de:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034e1:	89 02                	mov    %eax,(%edx)
  8034e3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034e6:	8a 00                	mov    (%eax),%al
  8034e8:	0f b6 c0             	movzbl %al,%eax
  8034eb:	c1 e0 04             	shl    $0x4,%eax
  8034ee:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  8034f4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034f7:	89 02                	mov    %eax,(%edx)
  8034f9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034fc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803503:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803506:	8a 00                	mov    (%eax),%al
  803508:	0f b6 c0             	movzbl %al,%eax
  80350b:	89 c2                	mov    %eax,%edx
  80350d:	c1 e2 04             	shl    $0x4,%edx
  803510:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803516:	8b 12                	mov    (%edx),%edx
  803518:	42                   	inc    %edx
  803519:	c1 e0 04             	shl    $0x4,%eax
  80351c:	05 6c 50 90 00       	add    $0x90506c,%eax
  803521:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  803523:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803526:	8a 00                	mov    (%eax),%al
  803528:	3a 45 f7             	cmp    -0x9(%ebp),%al
  80352b:	0f 87 08 ff ff ff    	ja     803439 <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  803531:	8b 45 08             	mov    0x8(%ebp),%eax
  803534:	eb 57                	jmp    80358d <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  803536:	83 ec 0c             	sub    $0xc,%esp
  803539:	ff 75 0c             	pushl  0xc(%ebp)
  80353c:	e8 aa f8 ff ff       	call   802deb <alloc_block>
  803541:	83 c4 10             	add    $0x10,%esp
  803544:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  803547:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80354b:	75 07                	jne    803554 <realloc_block+0x1b1>
  80354d:	b8 00 00 00 00       	mov    $0x0,%eax
  803552:	eb 39                	jmp    80358d <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  803554:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803557:	8a 00                	mov    (%eax),%al
  803559:	0f b6 c0             	movzbl %al,%eax
  80355c:	ba 01 00 00 00       	mov    $0x1,%edx
  803561:	88 c1                	mov    %al,%cl
  803563:	d3 e2                	shl    %cl,%edx
  803565:	89 d0                	mov    %edx,%eax
  803567:	83 e8 0a             	sub    $0xa,%eax
  80356a:	83 ec 04             	sub    $0x4,%esp
  80356d:	50                   	push   %eax
  80356e:	ff 75 08             	pushl  0x8(%ebp)
  803571:	ff 75 e4             	pushl  -0x1c(%ebp)
  803574:	e8 6c e0 ff ff       	call   8015e5 <memcpy>
  803579:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  80357c:	83 ec 0c             	sub    $0xc,%esp
  80357f:	ff 75 08             	pushl  0x8(%ebp)
  803582:	e8 ca fb ff ff       	call   803151 <free_block>
  803587:	83 c4 10             	add    $0x10,%esp
	return newVA;
  80358a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  80358d:	c9                   	leave  
  80358e:	c3                   	ret    
  80358f:	90                   	nop

00803590 <__udivdi3>:
  803590:	55                   	push   %ebp
  803591:	57                   	push   %edi
  803592:	56                   	push   %esi
  803593:	53                   	push   %ebx
  803594:	83 ec 1c             	sub    $0x1c,%esp
  803597:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80359b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80359f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8035a3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8035a7:	89 ca                	mov    %ecx,%edx
  8035a9:	89 f8                	mov    %edi,%eax
  8035ab:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8035af:	85 f6                	test   %esi,%esi
  8035b1:	75 2d                	jne    8035e0 <__udivdi3+0x50>
  8035b3:	39 cf                	cmp    %ecx,%edi
  8035b5:	77 65                	ja     80361c <__udivdi3+0x8c>
  8035b7:	89 fd                	mov    %edi,%ebp
  8035b9:	85 ff                	test   %edi,%edi
  8035bb:	75 0b                	jne    8035c8 <__udivdi3+0x38>
  8035bd:	b8 01 00 00 00       	mov    $0x1,%eax
  8035c2:	31 d2                	xor    %edx,%edx
  8035c4:	f7 f7                	div    %edi
  8035c6:	89 c5                	mov    %eax,%ebp
  8035c8:	31 d2                	xor    %edx,%edx
  8035ca:	89 c8                	mov    %ecx,%eax
  8035cc:	f7 f5                	div    %ebp
  8035ce:	89 c1                	mov    %eax,%ecx
  8035d0:	89 d8                	mov    %ebx,%eax
  8035d2:	f7 f5                	div    %ebp
  8035d4:	89 cf                	mov    %ecx,%edi
  8035d6:	89 fa                	mov    %edi,%edx
  8035d8:	83 c4 1c             	add    $0x1c,%esp
  8035db:	5b                   	pop    %ebx
  8035dc:	5e                   	pop    %esi
  8035dd:	5f                   	pop    %edi
  8035de:	5d                   	pop    %ebp
  8035df:	c3                   	ret    
  8035e0:	39 ce                	cmp    %ecx,%esi
  8035e2:	77 28                	ja     80360c <__udivdi3+0x7c>
  8035e4:	0f bd fe             	bsr    %esi,%edi
  8035e7:	83 f7 1f             	xor    $0x1f,%edi
  8035ea:	75 40                	jne    80362c <__udivdi3+0x9c>
  8035ec:	39 ce                	cmp    %ecx,%esi
  8035ee:	72 0a                	jb     8035fa <__udivdi3+0x6a>
  8035f0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8035f4:	0f 87 9e 00 00 00    	ja     803698 <__udivdi3+0x108>
  8035fa:	b8 01 00 00 00       	mov    $0x1,%eax
  8035ff:	89 fa                	mov    %edi,%edx
  803601:	83 c4 1c             	add    $0x1c,%esp
  803604:	5b                   	pop    %ebx
  803605:	5e                   	pop    %esi
  803606:	5f                   	pop    %edi
  803607:	5d                   	pop    %ebp
  803608:	c3                   	ret    
  803609:	8d 76 00             	lea    0x0(%esi),%esi
  80360c:	31 ff                	xor    %edi,%edi
  80360e:	31 c0                	xor    %eax,%eax
  803610:	89 fa                	mov    %edi,%edx
  803612:	83 c4 1c             	add    $0x1c,%esp
  803615:	5b                   	pop    %ebx
  803616:	5e                   	pop    %esi
  803617:	5f                   	pop    %edi
  803618:	5d                   	pop    %ebp
  803619:	c3                   	ret    
  80361a:	66 90                	xchg   %ax,%ax
  80361c:	89 d8                	mov    %ebx,%eax
  80361e:	f7 f7                	div    %edi
  803620:	31 ff                	xor    %edi,%edi
  803622:	89 fa                	mov    %edi,%edx
  803624:	83 c4 1c             	add    $0x1c,%esp
  803627:	5b                   	pop    %ebx
  803628:	5e                   	pop    %esi
  803629:	5f                   	pop    %edi
  80362a:	5d                   	pop    %ebp
  80362b:	c3                   	ret    
  80362c:	bd 20 00 00 00       	mov    $0x20,%ebp
  803631:	89 eb                	mov    %ebp,%ebx
  803633:	29 fb                	sub    %edi,%ebx
  803635:	89 f9                	mov    %edi,%ecx
  803637:	d3 e6                	shl    %cl,%esi
  803639:	89 c5                	mov    %eax,%ebp
  80363b:	88 d9                	mov    %bl,%cl
  80363d:	d3 ed                	shr    %cl,%ebp
  80363f:	89 e9                	mov    %ebp,%ecx
  803641:	09 f1                	or     %esi,%ecx
  803643:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803647:	89 f9                	mov    %edi,%ecx
  803649:	d3 e0                	shl    %cl,%eax
  80364b:	89 c5                	mov    %eax,%ebp
  80364d:	89 d6                	mov    %edx,%esi
  80364f:	88 d9                	mov    %bl,%cl
  803651:	d3 ee                	shr    %cl,%esi
  803653:	89 f9                	mov    %edi,%ecx
  803655:	d3 e2                	shl    %cl,%edx
  803657:	8b 44 24 08          	mov    0x8(%esp),%eax
  80365b:	88 d9                	mov    %bl,%cl
  80365d:	d3 e8                	shr    %cl,%eax
  80365f:	09 c2                	or     %eax,%edx
  803661:	89 d0                	mov    %edx,%eax
  803663:	89 f2                	mov    %esi,%edx
  803665:	f7 74 24 0c          	divl   0xc(%esp)
  803669:	89 d6                	mov    %edx,%esi
  80366b:	89 c3                	mov    %eax,%ebx
  80366d:	f7 e5                	mul    %ebp
  80366f:	39 d6                	cmp    %edx,%esi
  803671:	72 19                	jb     80368c <__udivdi3+0xfc>
  803673:	74 0b                	je     803680 <__udivdi3+0xf0>
  803675:	89 d8                	mov    %ebx,%eax
  803677:	31 ff                	xor    %edi,%edi
  803679:	e9 58 ff ff ff       	jmp    8035d6 <__udivdi3+0x46>
  80367e:	66 90                	xchg   %ax,%ax
  803680:	8b 54 24 08          	mov    0x8(%esp),%edx
  803684:	89 f9                	mov    %edi,%ecx
  803686:	d3 e2                	shl    %cl,%edx
  803688:	39 c2                	cmp    %eax,%edx
  80368a:	73 e9                	jae    803675 <__udivdi3+0xe5>
  80368c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80368f:	31 ff                	xor    %edi,%edi
  803691:	e9 40 ff ff ff       	jmp    8035d6 <__udivdi3+0x46>
  803696:	66 90                	xchg   %ax,%ax
  803698:	31 c0                	xor    %eax,%eax
  80369a:	e9 37 ff ff ff       	jmp    8035d6 <__udivdi3+0x46>
  80369f:	90                   	nop

008036a0 <__umoddi3>:
  8036a0:	55                   	push   %ebp
  8036a1:	57                   	push   %edi
  8036a2:	56                   	push   %esi
  8036a3:	53                   	push   %ebx
  8036a4:	83 ec 1c             	sub    $0x1c,%esp
  8036a7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8036ab:	8b 74 24 34          	mov    0x34(%esp),%esi
  8036af:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8036b3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8036b7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8036bb:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8036bf:	89 f3                	mov    %esi,%ebx
  8036c1:	89 fa                	mov    %edi,%edx
  8036c3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8036c7:	89 34 24             	mov    %esi,(%esp)
  8036ca:	85 c0                	test   %eax,%eax
  8036cc:	75 1a                	jne    8036e8 <__umoddi3+0x48>
  8036ce:	39 f7                	cmp    %esi,%edi
  8036d0:	0f 86 a2 00 00 00    	jbe    803778 <__umoddi3+0xd8>
  8036d6:	89 c8                	mov    %ecx,%eax
  8036d8:	89 f2                	mov    %esi,%edx
  8036da:	f7 f7                	div    %edi
  8036dc:	89 d0                	mov    %edx,%eax
  8036de:	31 d2                	xor    %edx,%edx
  8036e0:	83 c4 1c             	add    $0x1c,%esp
  8036e3:	5b                   	pop    %ebx
  8036e4:	5e                   	pop    %esi
  8036e5:	5f                   	pop    %edi
  8036e6:	5d                   	pop    %ebp
  8036e7:	c3                   	ret    
  8036e8:	39 f0                	cmp    %esi,%eax
  8036ea:	0f 87 ac 00 00 00    	ja     80379c <__umoddi3+0xfc>
  8036f0:	0f bd e8             	bsr    %eax,%ebp
  8036f3:	83 f5 1f             	xor    $0x1f,%ebp
  8036f6:	0f 84 ac 00 00 00    	je     8037a8 <__umoddi3+0x108>
  8036fc:	bf 20 00 00 00       	mov    $0x20,%edi
  803701:	29 ef                	sub    %ebp,%edi
  803703:	89 fe                	mov    %edi,%esi
  803705:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803709:	89 e9                	mov    %ebp,%ecx
  80370b:	d3 e0                	shl    %cl,%eax
  80370d:	89 d7                	mov    %edx,%edi
  80370f:	89 f1                	mov    %esi,%ecx
  803711:	d3 ef                	shr    %cl,%edi
  803713:	09 c7                	or     %eax,%edi
  803715:	89 e9                	mov    %ebp,%ecx
  803717:	d3 e2                	shl    %cl,%edx
  803719:	89 14 24             	mov    %edx,(%esp)
  80371c:	89 d8                	mov    %ebx,%eax
  80371e:	d3 e0                	shl    %cl,%eax
  803720:	89 c2                	mov    %eax,%edx
  803722:	8b 44 24 08          	mov    0x8(%esp),%eax
  803726:	d3 e0                	shl    %cl,%eax
  803728:	89 44 24 04          	mov    %eax,0x4(%esp)
  80372c:	8b 44 24 08          	mov    0x8(%esp),%eax
  803730:	89 f1                	mov    %esi,%ecx
  803732:	d3 e8                	shr    %cl,%eax
  803734:	09 d0                	or     %edx,%eax
  803736:	d3 eb                	shr    %cl,%ebx
  803738:	89 da                	mov    %ebx,%edx
  80373a:	f7 f7                	div    %edi
  80373c:	89 d3                	mov    %edx,%ebx
  80373e:	f7 24 24             	mull   (%esp)
  803741:	89 c6                	mov    %eax,%esi
  803743:	89 d1                	mov    %edx,%ecx
  803745:	39 d3                	cmp    %edx,%ebx
  803747:	0f 82 87 00 00 00    	jb     8037d4 <__umoddi3+0x134>
  80374d:	0f 84 91 00 00 00    	je     8037e4 <__umoddi3+0x144>
  803753:	8b 54 24 04          	mov    0x4(%esp),%edx
  803757:	29 f2                	sub    %esi,%edx
  803759:	19 cb                	sbb    %ecx,%ebx
  80375b:	89 d8                	mov    %ebx,%eax
  80375d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803761:	d3 e0                	shl    %cl,%eax
  803763:	89 e9                	mov    %ebp,%ecx
  803765:	d3 ea                	shr    %cl,%edx
  803767:	09 d0                	or     %edx,%eax
  803769:	89 e9                	mov    %ebp,%ecx
  80376b:	d3 eb                	shr    %cl,%ebx
  80376d:	89 da                	mov    %ebx,%edx
  80376f:	83 c4 1c             	add    $0x1c,%esp
  803772:	5b                   	pop    %ebx
  803773:	5e                   	pop    %esi
  803774:	5f                   	pop    %edi
  803775:	5d                   	pop    %ebp
  803776:	c3                   	ret    
  803777:	90                   	nop
  803778:	89 fd                	mov    %edi,%ebp
  80377a:	85 ff                	test   %edi,%edi
  80377c:	75 0b                	jne    803789 <__umoddi3+0xe9>
  80377e:	b8 01 00 00 00       	mov    $0x1,%eax
  803783:	31 d2                	xor    %edx,%edx
  803785:	f7 f7                	div    %edi
  803787:	89 c5                	mov    %eax,%ebp
  803789:	89 f0                	mov    %esi,%eax
  80378b:	31 d2                	xor    %edx,%edx
  80378d:	f7 f5                	div    %ebp
  80378f:	89 c8                	mov    %ecx,%eax
  803791:	f7 f5                	div    %ebp
  803793:	89 d0                	mov    %edx,%eax
  803795:	e9 44 ff ff ff       	jmp    8036de <__umoddi3+0x3e>
  80379a:	66 90                	xchg   %ax,%ax
  80379c:	89 c8                	mov    %ecx,%eax
  80379e:	89 f2                	mov    %esi,%edx
  8037a0:	83 c4 1c             	add    $0x1c,%esp
  8037a3:	5b                   	pop    %ebx
  8037a4:	5e                   	pop    %esi
  8037a5:	5f                   	pop    %edi
  8037a6:	5d                   	pop    %ebp
  8037a7:	c3                   	ret    
  8037a8:	3b 04 24             	cmp    (%esp),%eax
  8037ab:	72 06                	jb     8037b3 <__umoddi3+0x113>
  8037ad:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8037b1:	77 0f                	ja     8037c2 <__umoddi3+0x122>
  8037b3:	89 f2                	mov    %esi,%edx
  8037b5:	29 f9                	sub    %edi,%ecx
  8037b7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8037bb:	89 14 24             	mov    %edx,(%esp)
  8037be:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8037c2:	8b 44 24 04          	mov    0x4(%esp),%eax
  8037c6:	8b 14 24             	mov    (%esp),%edx
  8037c9:	83 c4 1c             	add    $0x1c,%esp
  8037cc:	5b                   	pop    %ebx
  8037cd:	5e                   	pop    %esi
  8037ce:	5f                   	pop    %edi
  8037cf:	5d                   	pop    %ebp
  8037d0:	c3                   	ret    
  8037d1:	8d 76 00             	lea    0x0(%esi),%esi
  8037d4:	2b 04 24             	sub    (%esp),%eax
  8037d7:	19 fa                	sbb    %edi,%edx
  8037d9:	89 d1                	mov    %edx,%ecx
  8037db:	89 c6                	mov    %eax,%esi
  8037dd:	e9 71 ff ff ff       	jmp    803753 <__umoddi3+0xb3>
  8037e2:	66 90                	xchg   %ax,%ax
  8037e4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8037e8:	72 ea                	jb     8037d4 <__umoddi3+0x134>
  8037ea:	89 d9                	mov    %ebx,%ecx
  8037ec:	e9 62 ff ff ff       	jmp    803753 <__umoddi3+0xb3>
