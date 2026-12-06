
obj/user/ef_mergesort_noleakage:     file format elf32-i386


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
  800031:	e8 35 07 00 00       	call   80076b <libmain>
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
	char Line[255] ;
	char Chose ;
	do
	{
		//2012: lock the interrupt
		sys_lock_cons();
  800041:	e8 20 28 00 00       	call   802866 <sys_lock_cons>

		cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 40 38 80 00       	push   $0x803840
  80004e:	e8 62 0c 00 00       	call   800cb5 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 42 38 80 00       	push   $0x803842
  80005e:	e8 52 0c 00 00       	call   800cb5 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 58 38 80 00       	push   $0x803858
  80006e:	e8 42 0c 00 00       	call   800cb5 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 42 38 80 00       	push   $0x803842
  80007e:	e8 32 0c 00 00       	call   800cb5 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 40 38 80 00       	push   $0x803840
  80008e:	e8 22 0c 00 00       	call   800cb5 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp
		//readline("Enter the number of elements: ", Line);
		cprintf("Enter the number of elements: ");
  800096:	83 ec 0c             	sub    $0xc,%esp
  800099:	68 70 38 80 00       	push   $0x803870
  80009e:	e8 12 0c 00 00       	call   800cb5 <cprintf>
  8000a3:	83 c4 10             	add    $0x10,%esp
		int NumOfElements = 2000 ;
  8000a6:	c7 45 f0 d0 07 00 00 	movl   $0x7d0,-0x10(%ebp)
		cprintf("%d\n", NumOfElements) ;
  8000ad:	83 ec 08             	sub    $0x8,%esp
  8000b0:	ff 75 f0             	pushl  -0x10(%ebp)
  8000b3:	68 8f 38 80 00       	push   $0x80388f
  8000b8:	e8 f8 0b 00 00       	call   800cb5 <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  8000c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000c3:	c1 e0 02             	shl    $0x2,%eax
  8000c6:	83 ec 0c             	sub    $0xc,%esp
  8000c9:	50                   	push   %eax
  8000ca:	e8 84 1b 00 00       	call   801c53 <malloc>
  8000cf:	83 c4 10             	add    $0x10,%esp
  8000d2:	89 45 ec             	mov    %eax,-0x14(%ebp)
		cprintf("Chose the initialization method:\n") ;
  8000d5:	83 ec 0c             	sub    $0xc,%esp
  8000d8:	68 94 38 80 00       	push   $0x803894
  8000dd:	e8 d3 0b 00 00       	call   800cb5 <cprintf>
  8000e2:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000e5:	83 ec 0c             	sub    $0xc,%esp
  8000e8:	68 b6 38 80 00       	push   $0x8038b6
  8000ed:	e8 c3 0b 00 00       	call   800cb5 <cprintf>
  8000f2:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000f5:	83 ec 0c             	sub    $0xc,%esp
  8000f8:	68 c4 38 80 00       	push   $0x8038c4
  8000fd:	e8 b3 0b 00 00       	call   800cb5 <cprintf>
  800102:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  800105:	83 ec 0c             	sub    $0xc,%esp
  800108:	68 d3 38 80 00       	push   $0x8038d3
  80010d:	e8 a3 0b 00 00       	call   800cb5 <cprintf>
  800112:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800115:	83 ec 0c             	sub    $0xc,%esp
  800118:	68 e3 38 80 00       	push   $0x8038e3
  80011d:	e8 93 0b 00 00       	call   800cb5 <cprintf>
  800122:	83 c4 10             	add    $0x10,%esp
			//Chose = getchar() ;
			Chose = 'a';
  800125:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
			cputchar(Chose);
  800129:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80012d:	83 ec 0c             	sub    $0xc,%esp
  800130:	50                   	push   %eax
  800131:	e8 f3 05 00 00       	call   800729 <cputchar>
  800136:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800139:	83 ec 0c             	sub    $0xc,%esp
  80013c:	6a 0a                	push   $0xa
  80013e:	e8 e6 05 00 00       	call   800729 <cputchar>
  800143:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800146:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  80014a:	74 0c                	je     800158 <_main+0x120>
  80014c:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800150:	74 06                	je     800158 <_main+0x120>
  800152:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  800156:	75 bd                	jne    800115 <_main+0xdd>

		//2012: lock the interrupt
		sys_unlock_cons();
  800158:	e8 23 27 00 00       	call   802880 <sys_unlock_cons>

		int  i ;
		switch (Chose)
  80015d:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800161:	83 f8 62             	cmp    $0x62,%eax
  800164:	74 1d                	je     800183 <_main+0x14b>
  800166:	83 f8 63             	cmp    $0x63,%eax
  800169:	74 2b                	je     800196 <_main+0x15e>
  80016b:	83 f8 61             	cmp    $0x61,%eax
  80016e:	75 39                	jne    8001a9 <_main+0x171>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  800170:	83 ec 08             	sub    $0x8,%esp
  800173:	ff 75 f0             	pushl  -0x10(%ebp)
  800176:	ff 75 ec             	pushl  -0x14(%ebp)
  800179:	e8 f5 01 00 00       	call   800373 <InitializeAscending>
  80017e:	83 c4 10             	add    $0x10,%esp
			break ;
  800181:	eb 37                	jmp    8001ba <_main+0x182>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  800183:	83 ec 08             	sub    $0x8,%esp
  800186:	ff 75 f0             	pushl  -0x10(%ebp)
  800189:	ff 75 ec             	pushl  -0x14(%ebp)
  80018c:	e8 13 02 00 00       	call   8003a4 <InitializeIdentical>
  800191:	83 c4 10             	add    $0x10,%esp
			break ;
  800194:	eb 24                	jmp    8001ba <_main+0x182>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  800196:	83 ec 08             	sub    $0x8,%esp
  800199:	ff 75 f0             	pushl  -0x10(%ebp)
  80019c:	ff 75 ec             	pushl  -0x14(%ebp)
  80019f:	e8 35 02 00 00       	call   8003d9 <InitializeSemiRandom>
  8001a4:	83 c4 10             	add    $0x10,%esp
			break ;
  8001a7:	eb 11                	jmp    8001ba <_main+0x182>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  8001a9:	83 ec 08             	sub    $0x8,%esp
  8001ac:	ff 75 f0             	pushl  -0x10(%ebp)
  8001af:	ff 75 ec             	pushl  -0x14(%ebp)
  8001b2:	e8 22 02 00 00       	call   8003d9 <InitializeSemiRandom>
  8001b7:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  8001ba:	83 ec 04             	sub    $0x4,%esp
  8001bd:	ff 75 f0             	pushl  -0x10(%ebp)
  8001c0:	6a 01                	push   $0x1
  8001c2:	ff 75 ec             	pushl  -0x14(%ebp)
  8001c5:	e8 ee 02 00 00       	call   8004b8 <MSort>
  8001ca:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001cd:	e8 94 26 00 00       	call   802866 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001d2:	83 ec 0c             	sub    $0xc,%esp
  8001d5:	68 ec 38 80 00       	push   $0x8038ec
  8001da:	e8 d6 0a 00 00       	call   800cb5 <cprintf>
  8001df:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001e2:	e8 99 26 00 00       	call   802880 <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001e7:	83 ec 08             	sub    $0x8,%esp
  8001ea:	ff 75 f0             	pushl  -0x10(%ebp)
  8001ed:	ff 75 ec             	pushl  -0x14(%ebp)
  8001f0:	e8 d4 00 00 00       	call   8002c9 <CheckSorted>
  8001f5:	83 c4 10             	add    $0x10,%esp
  8001f8:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001fb:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8001ff:	75 14                	jne    800215 <_main+0x1dd>
  800201:	83 ec 04             	sub    $0x4,%esp
  800204:	68 20 39 80 00       	push   $0x803920
  800209:	6a 4e                	push   $0x4e
  80020b:	68 42 39 80 00       	push   $0x803942
  800210:	e8 d2 07 00 00       	call   8009e7 <_panic>
		else
		{
			sys_lock_cons();
  800215:	e8 4c 26 00 00       	call   802866 <sys_lock_cons>
			cprintf("===============================================\n") ;
  80021a:	83 ec 0c             	sub    $0xc,%esp
  80021d:	68 60 39 80 00       	push   $0x803960
  800222:	e8 8e 0a 00 00       	call   800cb5 <cprintf>
  800227:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  80022a:	83 ec 0c             	sub    $0xc,%esp
  80022d:	68 94 39 80 00       	push   $0x803994
  800232:	e8 7e 0a 00 00       	call   800cb5 <cprintf>
  800237:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  80023a:	83 ec 0c             	sub    $0xc,%esp
  80023d:	68 c8 39 80 00       	push   $0x8039c8
  800242:	e8 6e 0a 00 00       	call   800cb5 <cprintf>
  800247:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  80024a:	e8 31 26 00 00       	call   802880 <sys_unlock_cons>
		}

		free(Elements) ;
  80024f:	83 ec 0c             	sub    $0xc,%esp
  800252:	ff 75 ec             	pushl  -0x14(%ebp)
  800255:	e8 b5 1b 00 00       	call   801e0f <free>
  80025a:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80025d:	e8 04 26 00 00       	call   802866 <sys_lock_cons>
			Chose = 0 ;
  800262:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800266:	eb 3e                	jmp    8002a6 <_main+0x26e>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800268:	83 ec 0c             	sub    $0xc,%esp
  80026b:	68 fa 39 80 00       	push   $0x8039fa
  800270:	e8 40 0a 00 00       	call   800cb5 <cprintf>
  800275:	83 c4 10             	add    $0x10,%esp
				Chose = 'n' ;
  800278:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
				cputchar(Chose);
  80027c:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800280:	83 ec 0c             	sub    $0xc,%esp
  800283:	50                   	push   %eax
  800284:	e8 a0 04 00 00       	call   800729 <cputchar>
  800289:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80028c:	83 ec 0c             	sub    $0xc,%esp
  80028f:	6a 0a                	push   $0xa
  800291:	e8 93 04 00 00       	call   800729 <cputchar>
  800296:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800299:	83 ec 0c             	sub    $0xc,%esp
  80029c:	6a 0a                	push   $0xa
  80029e:	e8 86 04 00 00       	call   800729 <cputchar>
  8002a3:	83 c4 10             	add    $0x10,%esp

		free(Elements) ;

		sys_lock_cons();
			Chose = 0 ;
			while (Chose != 'y' && Chose != 'n')
  8002a6:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002aa:	74 06                	je     8002b2 <_main+0x27a>
  8002ac:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  8002b0:	75 b6                	jne    800268 <_main+0x230>
				Chose = 'n' ;
				cputchar(Chose);
				cputchar('\n');
				cputchar('\n');
			}
		sys_unlock_cons();
  8002b2:	e8 c9 25 00 00       	call   802880 <sys_unlock_cons>

	} while (Chose == 'y');
  8002b7:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002bb:	0f 84 80 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  8002c1:	e8 20 29 00 00       	call   802be6 <inctst>

}
  8002c6:	90                   	nop
  8002c7:	c9                   	leave  
  8002c8:	c3                   	ret    

008002c9 <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8002c9:	55                   	push   %ebp
  8002ca:	89 e5                	mov    %esp,%ebp
  8002cc:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8002cf:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002d6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8002dd:	eb 33                	jmp    800312 <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8002df:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002e2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8002ec:	01 d0                	add    %edx,%eax
  8002ee:	8b 10                	mov    (%eax),%edx
  8002f0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002f3:	40                   	inc    %eax
  8002f4:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8002fe:	01 c8                	add    %ecx,%eax
  800300:	8b 00                	mov    (%eax),%eax
  800302:	39 c2                	cmp    %eax,%edx
  800304:	7e 09                	jle    80030f <CheckSorted+0x46>
		{
			Sorted = 0 ;
  800306:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  80030d:	eb 0c                	jmp    80031b <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  80030f:	ff 45 f8             	incl   -0x8(%ebp)
  800312:	8b 45 0c             	mov    0xc(%ebp),%eax
  800315:	48                   	dec    %eax
  800316:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800319:	7f c4                	jg     8002df <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  80031b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80031e:	c9                   	leave  
  80031f:	c3                   	ret    

00800320 <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  800320:	55                   	push   %ebp
  800321:	89 e5                	mov    %esp,%ebp
  800323:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800326:	8b 45 0c             	mov    0xc(%ebp),%eax
  800329:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800330:	8b 45 08             	mov    0x8(%ebp),%eax
  800333:	01 d0                	add    %edx,%eax
  800335:	8b 00                	mov    (%eax),%eax
  800337:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  80033a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80033d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800344:	8b 45 08             	mov    0x8(%ebp),%eax
  800347:	01 c2                	add    %eax,%edx
  800349:	8b 45 10             	mov    0x10(%ebp),%eax
  80034c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800353:	8b 45 08             	mov    0x8(%ebp),%eax
  800356:	01 c8                	add    %ecx,%eax
  800358:	8b 00                	mov    (%eax),%eax
  80035a:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  80035c:	8b 45 10             	mov    0x10(%ebp),%eax
  80035f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800366:	8b 45 08             	mov    0x8(%ebp),%eax
  800369:	01 c2                	add    %eax,%edx
  80036b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80036e:	89 02                	mov    %eax,(%edx)
}
  800370:	90                   	nop
  800371:	c9                   	leave  
  800372:	c3                   	ret    

00800373 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  800373:	55                   	push   %ebp
  800374:	89 e5                	mov    %esp,%ebp
  800376:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800379:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800380:	eb 17                	jmp    800399 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  800382:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800385:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80038c:	8b 45 08             	mov    0x8(%ebp),%eax
  80038f:	01 c2                	add    %eax,%edx
  800391:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800394:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800396:	ff 45 fc             	incl   -0x4(%ebp)
  800399:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80039c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80039f:	7c e1                	jl     800382 <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  8003a1:	90                   	nop
  8003a2:	c9                   	leave  
  8003a3:	c3                   	ret    

008003a4 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  8003a4:	55                   	push   %ebp
  8003a5:	89 e5                	mov    %esp,%ebp
  8003a7:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003aa:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003b1:	eb 1b                	jmp    8003ce <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8003b3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003b6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8003c0:	01 c2                	add    %eax,%edx
  8003c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003c5:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8003c8:	48                   	dec    %eax
  8003c9:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003cb:	ff 45 fc             	incl   -0x4(%ebp)
  8003ce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003d1:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8003d4:	7c dd                	jl     8003b3 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8003d6:	90                   	nop
  8003d7:	c9                   	leave  
  8003d8:	c3                   	ret    

008003d9 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8003d9:	55                   	push   %ebp
  8003da:	89 e5                	mov    %esp,%ebp
  8003dc:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8003df:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003e2:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8003e7:	f7 e9                	imul   %ecx
  8003e9:	c1 f9 1f             	sar    $0x1f,%ecx
  8003ec:	89 d0                	mov    %edx,%eax
  8003ee:	29 c8                	sub    %ecx,%eax
  8003f0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8003f3:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8003f7:	75 07                	jne    800400 <InitializeSemiRandom+0x27>
			Repetition = 3;
  8003f9:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  800400:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800407:	eb 1e                	jmp    800427 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  800409:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80040c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800413:	8b 45 08             	mov    0x8(%ebp),%eax
  800416:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800419:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80041c:	99                   	cltd   
  80041d:	f7 7d f8             	idivl  -0x8(%ebp)
  800420:	89 d0                	mov    %edx,%eax
  800422:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
			Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800424:	ff 45 fc             	incl   -0x4(%ebp)
  800427:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80042a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80042d:	7c da                	jl     800409 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  80042f:	90                   	nop
  800430:	c9                   	leave  
  800431:	c3                   	ret    

00800432 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800432:	55                   	push   %ebp
  800433:	89 e5                	mov    %esp,%ebp
  800435:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800438:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80043f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800446:	eb 42                	jmp    80048a <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800448:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80044b:	99                   	cltd   
  80044c:	f7 7d f0             	idivl  -0x10(%ebp)
  80044f:	89 d0                	mov    %edx,%eax
  800451:	85 c0                	test   %eax,%eax
  800453:	75 10                	jne    800465 <PrintElements+0x33>
			cprintf("\n");
  800455:	83 ec 0c             	sub    $0xc,%esp
  800458:	68 40 38 80 00       	push   $0x803840
  80045d:	e8 53 08 00 00       	call   800cb5 <cprintf>
  800462:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800465:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800468:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80046f:	8b 45 08             	mov    0x8(%ebp),%eax
  800472:	01 d0                	add    %edx,%eax
  800474:	8b 00                	mov    (%eax),%eax
  800476:	83 ec 08             	sub    $0x8,%esp
  800479:	50                   	push   %eax
  80047a:	68 18 3a 80 00       	push   $0x803a18
  80047f:	e8 31 08 00 00       	call   800cb5 <cprintf>
  800484:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800487:	ff 45 f4             	incl   -0xc(%ebp)
  80048a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80048d:	48                   	dec    %eax
  80048e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  800491:	7f b5                	jg     800448 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800493:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800496:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80049d:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a0:	01 d0                	add    %edx,%eax
  8004a2:	8b 00                	mov    (%eax),%eax
  8004a4:	83 ec 08             	sub    $0x8,%esp
  8004a7:	50                   	push   %eax
  8004a8:	68 8f 38 80 00       	push   $0x80388f
  8004ad:	e8 03 08 00 00       	call   800cb5 <cprintf>
  8004b2:	83 c4 10             	add    $0x10,%esp

}
  8004b5:	90                   	nop
  8004b6:	c9                   	leave  
  8004b7:	c3                   	ret    

008004b8 <MSort>:


void MSort(int* A, int p, int r)
{
  8004b8:	55                   	push   %ebp
  8004b9:	89 e5                	mov    %esp,%ebp
  8004bb:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  8004be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004c1:	3b 45 10             	cmp    0x10(%ebp),%eax
  8004c4:	7d 54                	jge    80051a <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  8004c6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004c9:	8b 45 10             	mov    0x10(%ebp),%eax
  8004cc:	01 d0                	add    %edx,%eax
  8004ce:	89 c2                	mov    %eax,%edx
  8004d0:	c1 ea 1f             	shr    $0x1f,%edx
  8004d3:	01 d0                	add    %edx,%eax
  8004d5:	d1 f8                	sar    %eax
  8004d7:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  8004da:	83 ec 04             	sub    $0x4,%esp
  8004dd:	ff 75 f4             	pushl  -0xc(%ebp)
  8004e0:	ff 75 0c             	pushl  0xc(%ebp)
  8004e3:	ff 75 08             	pushl  0x8(%ebp)
  8004e6:	e8 cd ff ff ff       	call   8004b8 <MSort>
  8004eb:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  8004ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004f1:	40                   	inc    %eax
  8004f2:	83 ec 04             	sub    $0x4,%esp
  8004f5:	ff 75 10             	pushl  0x10(%ebp)
  8004f8:	50                   	push   %eax
  8004f9:	ff 75 08             	pushl  0x8(%ebp)
  8004fc:	e8 b7 ff ff ff       	call   8004b8 <MSort>
  800501:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  800504:	ff 75 10             	pushl  0x10(%ebp)
  800507:	ff 75 f4             	pushl  -0xc(%ebp)
  80050a:	ff 75 0c             	pushl  0xc(%ebp)
  80050d:	ff 75 08             	pushl  0x8(%ebp)
  800510:	e8 08 00 00 00       	call   80051d <Merge>
  800515:	83 c4 10             	add    $0x10,%esp
  800518:	eb 01                	jmp    80051b <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  80051a:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  80051b:	c9                   	leave  
  80051c:	c3                   	ret    

0080051d <Merge>:

void Merge(int* A, int p, int q, int r)
{
  80051d:	55                   	push   %ebp
  80051e:	89 e5                	mov    %esp,%ebp
  800520:	83 ec 38             	sub    $0x38,%esp
	int leftCapacity = q - p + 1;
  800523:	8b 45 10             	mov    0x10(%ebp),%eax
  800526:	2b 45 0c             	sub    0xc(%ebp),%eax
  800529:	40                   	inc    %eax
  80052a:	89 45 e0             	mov    %eax,-0x20(%ebp)

	int rightCapacity = r - q;
  80052d:	8b 45 14             	mov    0x14(%ebp),%eax
  800530:	2b 45 10             	sub    0x10(%ebp),%eax
  800533:	89 45 dc             	mov    %eax,-0x24(%ebp)

	int leftIndex = 0;
  800536:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	int rightIndex = 0;
  80053d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	int* Left = malloc(sizeof(int) * leftCapacity);
  800544:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800547:	c1 e0 02             	shl    $0x2,%eax
  80054a:	83 ec 0c             	sub    $0xc,%esp
  80054d:	50                   	push   %eax
  80054e:	e8 00 17 00 00       	call   801c53 <malloc>
  800553:	83 c4 10             	add    $0x10,%esp
  800556:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800559:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80055c:	c1 e0 02             	shl    $0x2,%eax
  80055f:	83 ec 0c             	sub    $0xc,%esp
  800562:	50                   	push   %eax
  800563:	e8 eb 16 00 00       	call   801c53 <malloc>
  800568:	83 c4 10             	add    $0x10,%esp
  80056b:	89 45 d4             	mov    %eax,-0x2c(%ebp)

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  80056e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800575:	eb 2f                	jmp    8005a6 <Merge+0x89>
	{
		Left[i] = A[p + i - 1];
  800577:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80057a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800581:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800584:	01 c2                	add    %eax,%edx
  800586:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800589:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80058c:	01 c8                	add    %ecx,%eax
  80058e:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800593:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80059a:	8b 45 08             	mov    0x8(%ebp),%eax
  80059d:	01 c8                	add    %ecx,%eax
  80059f:	8b 00                	mov    (%eax),%eax
  8005a1:	89 02                	mov    %eax,(%edx)
	int* Left = malloc(sizeof(int) * leftCapacity);

	int* Right = malloc(sizeof(int) * rightCapacity);

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  8005a3:	ff 45 ec             	incl   -0x14(%ebp)
  8005a6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8005a9:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8005ac:	7c c9                	jl     800577 <Merge+0x5a>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005ae:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005b5:	eb 2a                	jmp    8005e1 <Merge+0xc4>
	{
		Right[j] = A[q + j];
  8005b7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005ba:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005c1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005c4:	01 c2                	add    %eax,%edx
  8005c6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8005c9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005cc:	01 c8                	add    %ecx,%eax
  8005ce:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d8:	01 c8                	add    %ecx,%eax
  8005da:	8b 00                	mov    (%eax),%eax
  8005dc:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005de:	ff 45 e8             	incl   -0x18(%ebp)
  8005e1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005e4:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005e7:	7c ce                	jl     8005b7 <Merge+0x9a>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8005e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ec:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8005ef:	e9 0a 01 00 00       	jmp    8006fe <Merge+0x1e1>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  8005f4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005f7:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8005fa:	0f 8d 95 00 00 00    	jge    800695 <Merge+0x178>
  800600:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800603:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  800606:	0f 8d 89 00 00 00    	jge    800695 <Merge+0x178>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  80060c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80060f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800616:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800619:	01 d0                	add    %edx,%eax
  80061b:	8b 10                	mov    (%eax),%edx
  80061d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800620:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800627:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80062a:	01 c8                	add    %ecx,%eax
  80062c:	8b 00                	mov    (%eax),%eax
  80062e:	39 c2                	cmp    %eax,%edx
  800630:	7d 33                	jge    800665 <Merge+0x148>
			{
				A[k - 1] = Left[leftIndex++];
  800632:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800635:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80063a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800641:	8b 45 08             	mov    0x8(%ebp),%eax
  800644:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800647:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80064a:	8d 50 01             	lea    0x1(%eax),%edx
  80064d:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800650:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800657:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80065a:	01 d0                	add    %edx,%eax
  80065c:	8b 00                	mov    (%eax),%eax
  80065e:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800660:	e9 96 00 00 00       	jmp    8006fb <Merge+0x1de>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  800665:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800668:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80066d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800674:	8b 45 08             	mov    0x8(%ebp),%eax
  800677:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80067a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80067d:	8d 50 01             	lea    0x1(%eax),%edx
  800680:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800683:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80068a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80068d:	01 d0                	add    %edx,%eax
  80068f:	8b 00                	mov    (%eax),%eax
  800691:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800693:	eb 66                	jmp    8006fb <Merge+0x1de>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  800695:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800698:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80069b:	7d 30                	jge    8006cd <Merge+0x1b0>
		{
			A[k - 1] = Left[leftIndex++];
  80069d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006a0:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006a5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8006af:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006b2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006b5:	8d 50 01             	lea    0x1(%eax),%edx
  8006b8:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8006bb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006c2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006c5:	01 d0                	add    %edx,%eax
  8006c7:	8b 00                	mov    (%eax),%eax
  8006c9:	89 01                	mov    %eax,(%ecx)
  8006cb:	eb 2e                	jmp    8006fb <Merge+0x1de>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  8006cd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006d0:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006d5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8006df:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006e5:	8d 50 01             	lea    0x1(%eax),%edx
  8006e8:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8006eb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006f2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8006f5:	01 d0                	add    %edx,%eax
  8006f7:	8b 00                	mov    (%eax),%eax
  8006f9:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8006fb:	ff 45 e4             	incl   -0x1c(%ebp)
  8006fe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800701:	3b 45 14             	cmp    0x14(%ebp),%eax
  800704:	0f 8e ea fe ff ff    	jle    8005f4 <Merge+0xd7>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

	free(Left);
  80070a:	83 ec 0c             	sub    $0xc,%esp
  80070d:	ff 75 d8             	pushl  -0x28(%ebp)
  800710:	e8 fa 16 00 00       	call   801e0f <free>
  800715:	83 c4 10             	add    $0x10,%esp
	free(Right);
  800718:	83 ec 0c             	sub    $0xc,%esp
  80071b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80071e:	e8 ec 16 00 00       	call   801e0f <free>
  800723:	83 c4 10             	add    $0x10,%esp

}
  800726:	90                   	nop
  800727:	c9                   	leave  
  800728:	c3                   	ret    

00800729 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  800729:	55                   	push   %ebp
  80072a:	89 e5                	mov    %esp,%ebp
  80072c:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  80072f:	8b 45 08             	mov    0x8(%ebp),%eax
  800732:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  800735:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800739:	83 ec 0c             	sub    $0xc,%esp
  80073c:	50                   	push   %eax
  80073d:	e8 6c 22 00 00       	call   8029ae <sys_cputc>
  800742:	83 c4 10             	add    $0x10,%esp
}
  800745:	90                   	nop
  800746:	c9                   	leave  
  800747:	c3                   	ret    

00800748 <getchar>:


int
getchar(void)
{
  800748:	55                   	push   %ebp
  800749:	89 e5                	mov    %esp,%ebp
  80074b:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  80074e:	e8 fa 20 00 00       	call   80284d <sys_cgetc>
  800753:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800756:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80075a:	74 f2                	je     80074e <getchar+0x6>
	return c;
  80075c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80075f:	c9                   	leave  
  800760:	c3                   	ret    

00800761 <iscons>:

int iscons(int fdnum)
{
  800761:	55                   	push   %ebp
  800762:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800764:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800769:	5d                   	pop    %ebp
  80076a:	c3                   	ret    

0080076b <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80076b:	55                   	push   %ebp
  80076c:	89 e5                	mov    %esp,%ebp
  80076e:	57                   	push   %edi
  80076f:	56                   	push   %esi
  800770:	53                   	push   %ebx
  800771:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800777:	e8 62 23 00 00       	call   802ade <sys_getenvindex>
  80077c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80077f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800782:	89 d0                	mov    %edx,%eax
  800784:	c1 e0 03             	shl    $0x3,%eax
  800787:	01 d0                	add    %edx,%eax
  800789:	c1 e0 05             	shl    $0x5,%eax
  80078c:	01 d0                	add    %edx,%eax
  80078e:	c1 e0 04             	shl    $0x4,%eax
  800791:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800796:	a3 24 50 80 00       	mov    %eax,0x805024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80079b:	a1 24 50 80 00       	mov    0x805024,%eax
  8007a0:	8a 40 10             	mov    0x10(%eax),%al
  8007a3:	84 c0                	test   %al,%al
  8007a5:	74 0d                	je     8007b4 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8007a7:	a1 24 50 80 00       	mov    0x805024,%eax
  8007ac:	83 c0 10             	add    $0x10,%eax
  8007af:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8007b4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8007b8:	7e 0a                	jle    8007c4 <libmain+0x59>
		binaryname = argv[0];
  8007ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007bd:	8b 00                	mov    (%eax),%eax
  8007bf:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  8007c4:	83 ec 08             	sub    $0x8,%esp
  8007c7:	ff 75 0c             	pushl  0xc(%ebp)
  8007ca:	ff 75 08             	pushl  0x8(%ebp)
  8007cd:	e8 66 f8 ff ff       	call   800038 <_main>
  8007d2:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8007d5:	a1 00 50 80 00       	mov    0x805000,%eax
  8007da:	85 c0                	test   %eax,%eax
  8007dc:	0f 84 d3 01 00 00    	je     8009b5 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007e2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007e8:	bb 9b 3b 80 00       	mov    $0x803b9b,%ebx
  8007ed:	ba 0e 00 00 00       	mov    $0xe,%edx
  8007f2:	89 c7                	mov    %eax,%edi
  8007f4:	89 de                	mov    %ebx,%esi
  8007f6:	89 d1                	mov    %edx,%ecx
  8007f8:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8007fa:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800800:	b9 56 00 00 00       	mov    $0x56,%ecx
  800805:	b0 00                	mov    $0x0,%al
  800807:	89 d7                	mov    %edx,%edi
  800809:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80080b:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800812:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800815:	83 ec 08             	sub    $0x8,%esp
  800818:	50                   	push   %eax
  800819:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80081f:	50                   	push   %eax
  800820:	e8 b9 24 00 00       	call   802cde <sys_utilities>
  800825:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800828:	e8 39 20 00 00       	call   802866 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80082d:	83 ec 0c             	sub    $0xc,%esp
  800830:	68 38 3a 80 00       	push   $0x803a38
  800835:	e8 7b 04 00 00       	call   800cb5 <cprintf>
  80083a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80083d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800840:	85 c0                	test   %eax,%eax
  800842:	74 58                	je     80089c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800844:	e8 b3 24 00 00       	call   802cfc <sys_get_optimal_num_faults>
  800849:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80084c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800852:	bb ff 3b 80 00       	mov    $0x803bff,%ebx
  800857:	ba 11 00 00 00       	mov    $0x11,%edx
  80085c:	89 c7                	mov    %eax,%edi
  80085e:	89 de                	mov    %ebx,%esi
  800860:	89 d1                	mov    %edx,%ecx
  800862:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800864:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800867:	b9 53 00 00 00       	mov    $0x53,%ecx
  80086c:	b0 00                	mov    $0x0,%al
  80086e:	89 d7                	mov    %edx,%edi
  800870:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800872:	83 ec 08             	sub    $0x8,%esp
  800875:	ff 75 dc             	pushl  -0x24(%ebp)
  800878:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80087e:	50                   	push   %eax
  80087f:	e8 5a 24 00 00       	call   802cde <sys_utilities>
  800884:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800887:	83 ec 08             	sub    $0x8,%esp
  80088a:	ff 75 dc             	pushl  -0x24(%ebp)
  80088d:	68 60 3a 80 00       	push   $0x803a60
  800892:	e8 1e 04 00 00       	call   800cb5 <cprintf>
  800897:	83 c4 10             	add    $0x10,%esp
  80089a:	eb 59                	jmp    8008f5 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80089c:	a1 24 50 80 00       	mov    0x805024,%eax
  8008a1:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8008a7:	a1 24 50 80 00       	mov    0x805024,%eax
  8008ac:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8008b2:	83 ec 04             	sub    $0x4,%esp
  8008b5:	52                   	push   %edx
  8008b6:	50                   	push   %eax
  8008b7:	68 84 3a 80 00       	push   $0x803a84
  8008bc:	e8 f4 03 00 00       	call   800cb5 <cprintf>
  8008c1:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8008c4:	a1 24 50 80 00       	mov    0x805024,%eax
  8008c9:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8008cf:	a1 24 50 80 00       	mov    0x805024,%eax
  8008d4:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8008da:	a1 24 50 80 00       	mov    0x805024,%eax
  8008df:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8008e5:	51                   	push   %ecx
  8008e6:	52                   	push   %edx
  8008e7:	50                   	push   %eax
  8008e8:	68 b0 3a 80 00       	push   $0x803ab0
  8008ed:	e8 c3 03 00 00       	call   800cb5 <cprintf>
  8008f2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8008f5:	a1 24 50 80 00       	mov    0x805024,%eax
  8008fa:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800900:	83 ec 08             	sub    $0x8,%esp
  800903:	50                   	push   %eax
  800904:	68 0d 3b 80 00       	push   $0x803b0d
  800909:	e8 a7 03 00 00       	call   800cb5 <cprintf>
  80090e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800911:	83 ec 0c             	sub    $0xc,%esp
  800914:	68 26 3b 80 00       	push   $0x803b26
  800919:	e8 97 03 00 00       	call   800cb5 <cprintf>
  80091e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800921:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800928:	eb 28                	jmp    800952 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80092a:	a1 24 50 80 00       	mov    0x805024,%eax
  80092f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800932:	81 c2 74 04 00 00    	add    $0x474,%edx
  800938:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80093b:	83 ec 04             	sub    $0x4,%esp
  80093e:	50                   	push   %eax
  80093f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800942:	68 42 3b 80 00       	push   $0x803b42
  800947:	e8 69 03 00 00       	call   800cb5 <cprintf>
  80094c:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80094f:	ff 45 e4             	incl   -0x1c(%ebp)
  800952:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800956:	7e d2                	jle    80092a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800958:	83 ec 0c             	sub    $0xc,%esp
  80095b:	68 51 3b 80 00       	push   $0x803b51
  800960:	e8 50 03 00 00       	call   800cb5 <cprintf>
  800965:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800968:	a1 24 50 80 00       	mov    0x805024,%eax
  80096d:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800973:	83 ec 08             	sub    $0x8,%esp
  800976:	50                   	push   %eax
  800977:	68 58 3b 80 00       	push   $0x803b58
  80097c:	e8 34 03 00 00       	call   800cb5 <cprintf>
  800981:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800984:	a1 24 50 80 00       	mov    0x805024,%eax
  800989:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80098f:	83 ec 08             	sub    $0x8,%esp
  800992:	50                   	push   %eax
  800993:	68 78 3b 80 00       	push   $0x803b78
  800998:	e8 18 03 00 00       	call   800cb5 <cprintf>
  80099d:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8009a0:	83 ec 0c             	sub    $0xc,%esp
  8009a3:	68 38 3a 80 00       	push   $0x803a38
  8009a8:	e8 08 03 00 00       	call   800cb5 <cprintf>
  8009ad:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8009b0:	e8 cb 1e 00 00       	call   802880 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8009b5:	e8 1f 00 00 00       	call   8009d9 <exit>
}
  8009ba:	90                   	nop
  8009bb:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8009be:	5b                   	pop    %ebx
  8009bf:	5e                   	pop    %esi
  8009c0:	5f                   	pop    %edi
  8009c1:	5d                   	pop    %ebp
  8009c2:	c3                   	ret    

008009c3 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8009c3:	55                   	push   %ebp
  8009c4:	89 e5                	mov    %esp,%ebp
  8009c6:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8009c9:	83 ec 0c             	sub    $0xc,%esp
  8009cc:	6a 00                	push   $0x0
  8009ce:	e8 d7 20 00 00       	call   802aaa <sys_destroy_env>
  8009d3:	83 c4 10             	add    $0x10,%esp
}
  8009d6:	90                   	nop
  8009d7:	c9                   	leave  
  8009d8:	c3                   	ret    

008009d9 <exit>:

void
exit(void)
{
  8009d9:	55                   	push   %ebp
  8009da:	89 e5                	mov    %esp,%ebp
  8009dc:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009df:	e8 2c 21 00 00       	call   802b10 <sys_exit_env>
}
  8009e4:	90                   	nop
  8009e5:	c9                   	leave  
  8009e6:	c3                   	ret    

008009e7 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8009e7:	55                   	push   %ebp
  8009e8:	89 e5                	mov    %esp,%ebp
  8009ea:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009ed:	8d 45 10             	lea    0x10(%ebp),%eax
  8009f0:	83 c0 04             	add    $0x4,%eax
  8009f3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009f6:	a1 28 51 90 00       	mov    0x905128,%eax
  8009fb:	85 c0                	test   %eax,%eax
  8009fd:	74 16                	je     800a15 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009ff:	a1 28 51 90 00       	mov    0x905128,%eax
  800a04:	83 ec 08             	sub    $0x8,%esp
  800a07:	50                   	push   %eax
  800a08:	68 64 3c 80 00       	push   $0x803c64
  800a0d:	e8 a3 02 00 00       	call   800cb5 <cprintf>
  800a12:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800a15:	a1 04 50 80 00       	mov    0x805004,%eax
  800a1a:	83 ec 0c             	sub    $0xc,%esp
  800a1d:	ff 75 0c             	pushl  0xc(%ebp)
  800a20:	ff 75 08             	pushl  0x8(%ebp)
  800a23:	50                   	push   %eax
  800a24:	68 6c 3c 80 00       	push   $0x803c6c
  800a29:	6a 74                	push   $0x74
  800a2b:	e8 b2 02 00 00       	call   800ce2 <cprintf_colored>
  800a30:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a33:	8b 45 10             	mov    0x10(%ebp),%eax
  800a36:	83 ec 08             	sub    $0x8,%esp
  800a39:	ff 75 f4             	pushl  -0xc(%ebp)
  800a3c:	50                   	push   %eax
  800a3d:	e8 04 02 00 00       	call   800c46 <vcprintf>
  800a42:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a45:	83 ec 08             	sub    $0x8,%esp
  800a48:	6a 00                	push   $0x0
  800a4a:	68 94 3c 80 00       	push   $0x803c94
  800a4f:	e8 f2 01 00 00       	call   800c46 <vcprintf>
  800a54:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a57:	e8 7d ff ff ff       	call   8009d9 <exit>

	// should not return here
	while (1) ;
  800a5c:	eb fe                	jmp    800a5c <_panic+0x75>

00800a5e <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a5e:	55                   	push   %ebp
  800a5f:	89 e5                	mov    %esp,%ebp
  800a61:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a64:	a1 24 50 80 00       	mov    0x805024,%eax
  800a69:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a6f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a72:	39 c2                	cmp    %eax,%edx
  800a74:	74 14                	je     800a8a <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a76:	83 ec 04             	sub    $0x4,%esp
  800a79:	68 98 3c 80 00       	push   $0x803c98
  800a7e:	6a 26                	push   $0x26
  800a80:	68 e4 3c 80 00       	push   $0x803ce4
  800a85:	e8 5d ff ff ff       	call   8009e7 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a8a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a91:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a98:	e9 c5 00 00 00       	jmp    800b62 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800aa0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800aa7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aaa:	01 d0                	add    %edx,%eax
  800aac:	8b 00                	mov    (%eax),%eax
  800aae:	85 c0                	test   %eax,%eax
  800ab0:	75 08                	jne    800aba <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800ab2:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800ab5:	e9 a5 00 00 00       	jmp    800b5f <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800aba:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ac1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800ac8:	eb 69                	jmp    800b33 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800aca:	a1 24 50 80 00       	mov    0x805024,%eax
  800acf:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800ad5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800ad8:	89 d0                	mov    %edx,%eax
  800ada:	01 c0                	add    %eax,%eax
  800adc:	01 d0                	add    %edx,%eax
  800ade:	c1 e0 03             	shl    $0x3,%eax
  800ae1:	01 c8                	add    %ecx,%eax
  800ae3:	8a 40 04             	mov    0x4(%eax),%al
  800ae6:	84 c0                	test   %al,%al
  800ae8:	75 46                	jne    800b30 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800aea:	a1 24 50 80 00       	mov    0x805024,%eax
  800aef:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800af5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800af8:	89 d0                	mov    %edx,%eax
  800afa:	01 c0                	add    %eax,%eax
  800afc:	01 d0                	add    %edx,%eax
  800afe:	c1 e0 03             	shl    $0x3,%eax
  800b01:	01 c8                	add    %ecx,%eax
  800b03:	8b 00                	mov    (%eax),%eax
  800b05:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800b08:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800b0b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800b10:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800b12:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b15:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800b1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1f:	01 c8                	add    %ecx,%eax
  800b21:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b23:	39 c2                	cmp    %eax,%edx
  800b25:	75 09                	jne    800b30 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800b27:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800b2e:	eb 15                	jmp    800b45 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b30:	ff 45 e8             	incl   -0x18(%ebp)
  800b33:	a1 24 50 80 00       	mov    0x805024,%eax
  800b38:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b3e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b41:	39 c2                	cmp    %eax,%edx
  800b43:	77 85                	ja     800aca <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b45:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b49:	75 14                	jne    800b5f <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b4b:	83 ec 04             	sub    $0x4,%esp
  800b4e:	68 f0 3c 80 00       	push   $0x803cf0
  800b53:	6a 3a                	push   $0x3a
  800b55:	68 e4 3c 80 00       	push   $0x803ce4
  800b5a:	e8 88 fe ff ff       	call   8009e7 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b5f:	ff 45 f0             	incl   -0x10(%ebp)
  800b62:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b65:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b68:	0f 8c 2f ff ff ff    	jl     800a9d <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b6e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b75:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b7c:	eb 26                	jmp    800ba4 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b7e:	a1 24 50 80 00       	mov    0x805024,%eax
  800b83:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800b89:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b8c:	89 d0                	mov    %edx,%eax
  800b8e:	01 c0                	add    %eax,%eax
  800b90:	01 d0                	add    %edx,%eax
  800b92:	c1 e0 03             	shl    $0x3,%eax
  800b95:	01 c8                	add    %ecx,%eax
  800b97:	8a 40 04             	mov    0x4(%eax),%al
  800b9a:	3c 01                	cmp    $0x1,%al
  800b9c:	75 03                	jne    800ba1 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b9e:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ba1:	ff 45 e0             	incl   -0x20(%ebp)
  800ba4:	a1 24 50 80 00       	mov    0x805024,%eax
  800ba9:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800baf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bb2:	39 c2                	cmp    %eax,%edx
  800bb4:	77 c8                	ja     800b7e <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800bb6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800bb9:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800bbc:	74 14                	je     800bd2 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800bbe:	83 ec 04             	sub    $0x4,%esp
  800bc1:	68 44 3d 80 00       	push   $0x803d44
  800bc6:	6a 44                	push   $0x44
  800bc8:	68 e4 3c 80 00       	push   $0x803ce4
  800bcd:	e8 15 fe ff ff       	call   8009e7 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800bd2:	90                   	nop
  800bd3:	c9                   	leave  
  800bd4:	c3                   	ret    

00800bd5 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800bd5:	55                   	push   %ebp
  800bd6:	89 e5                	mov    %esp,%ebp
  800bd8:	53                   	push   %ebx
  800bd9:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800bdc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bdf:	8b 00                	mov    (%eax),%eax
  800be1:	8d 48 01             	lea    0x1(%eax),%ecx
  800be4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800be7:	89 0a                	mov    %ecx,(%edx)
  800be9:	8b 55 08             	mov    0x8(%ebp),%edx
  800bec:	88 d1                	mov    %dl,%cl
  800bee:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bf1:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800bf5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf8:	8b 00                	mov    (%eax),%eax
  800bfa:	3d ff 00 00 00       	cmp    $0xff,%eax
  800bff:	75 30                	jne    800c31 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800c01:	8b 15 2c 51 90 00    	mov    0x90512c,%edx
  800c07:	a0 40 50 90 00       	mov    0x905040,%al
  800c0c:	0f b6 c0             	movzbl %al,%eax
  800c0f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c12:	8b 09                	mov    (%ecx),%ecx
  800c14:	89 cb                	mov    %ecx,%ebx
  800c16:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c19:	83 c1 08             	add    $0x8,%ecx
  800c1c:	52                   	push   %edx
  800c1d:	50                   	push   %eax
  800c1e:	53                   	push   %ebx
  800c1f:	51                   	push   %ecx
  800c20:	e8 fd 1b 00 00       	call   802822 <sys_cputs>
  800c25:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800c28:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c2b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c31:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c34:	8b 40 04             	mov    0x4(%eax),%eax
  800c37:	8d 50 01             	lea    0x1(%eax),%edx
  800c3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3d:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c40:	90                   	nop
  800c41:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c44:	c9                   	leave  
  800c45:	c3                   	ret    

00800c46 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c46:	55                   	push   %ebp
  800c47:	89 e5                	mov    %esp,%ebp
  800c49:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c4f:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c56:	00 00 00 
	b.cnt = 0;
  800c59:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c60:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c63:	ff 75 0c             	pushl  0xc(%ebp)
  800c66:	ff 75 08             	pushl  0x8(%ebp)
  800c69:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c6f:	50                   	push   %eax
  800c70:	68 d5 0b 80 00       	push   $0x800bd5
  800c75:	e8 5a 02 00 00       	call   800ed4 <vprintfmt>
  800c7a:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c7d:	8b 15 2c 51 90 00    	mov    0x90512c,%edx
  800c83:	a0 40 50 90 00       	mov    0x905040,%al
  800c88:	0f b6 c0             	movzbl %al,%eax
  800c8b:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c91:	52                   	push   %edx
  800c92:	50                   	push   %eax
  800c93:	51                   	push   %ecx
  800c94:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c9a:	83 c0 08             	add    $0x8,%eax
  800c9d:	50                   	push   %eax
  800c9e:	e8 7f 1b 00 00       	call   802822 <sys_cputs>
  800ca3:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800ca6:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
	return b.cnt;
  800cad:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800cb3:	c9                   	leave  
  800cb4:	c3                   	ret    

00800cb5 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800cb5:	55                   	push   %ebp
  800cb6:	89 e5                	mov    %esp,%ebp
  800cb8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cbb:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	va_start(ap, fmt);
  800cc2:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cc5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccb:	83 ec 08             	sub    $0x8,%esp
  800cce:	ff 75 f4             	pushl  -0xc(%ebp)
  800cd1:	50                   	push   %eax
  800cd2:	e8 6f ff ff ff       	call   800c46 <vcprintf>
  800cd7:	83 c4 10             	add    $0x10,%esp
  800cda:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800cdd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ce0:	c9                   	leave  
  800ce1:	c3                   	ret    

00800ce2 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800ce2:	55                   	push   %ebp
  800ce3:	89 e5                	mov    %esp,%ebp
  800ce5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800ce8:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800cef:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf2:	c1 e0 08             	shl    $0x8,%eax
  800cf5:	a3 2c 51 90 00       	mov    %eax,0x90512c
	va_start(ap, fmt);
  800cfa:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cfd:	83 c0 04             	add    $0x4,%eax
  800d00:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d03:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d06:	83 ec 08             	sub    $0x8,%esp
  800d09:	ff 75 f4             	pushl  -0xc(%ebp)
  800d0c:	50                   	push   %eax
  800d0d:	e8 34 ff ff ff       	call   800c46 <vcprintf>
  800d12:	83 c4 10             	add    $0x10,%esp
  800d15:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800d18:	c7 05 2c 51 90 00 00 	movl   $0x700,0x90512c
  800d1f:	07 00 00 

	return cnt;
  800d22:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d25:	c9                   	leave  
  800d26:	c3                   	ret    

00800d27 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800d27:	55                   	push   %ebp
  800d28:	89 e5                	mov    %esp,%ebp
  800d2a:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800d2d:	e8 34 1b 00 00       	call   802866 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d32:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d35:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d38:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3b:	83 ec 08             	sub    $0x8,%esp
  800d3e:	ff 75 f4             	pushl  -0xc(%ebp)
  800d41:	50                   	push   %eax
  800d42:	e8 ff fe ff ff       	call   800c46 <vcprintf>
  800d47:	83 c4 10             	add    $0x10,%esp
  800d4a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d4d:	e8 2e 1b 00 00       	call   802880 <sys_unlock_cons>
	return cnt;
  800d52:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d55:	c9                   	leave  
  800d56:	c3                   	ret    

00800d57 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d57:	55                   	push   %ebp
  800d58:	89 e5                	mov    %esp,%ebp
  800d5a:	53                   	push   %ebx
  800d5b:	83 ec 14             	sub    $0x14,%esp
  800d5e:	8b 45 10             	mov    0x10(%ebp),%eax
  800d61:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d64:	8b 45 14             	mov    0x14(%ebp),%eax
  800d67:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d6a:	8b 45 18             	mov    0x18(%ebp),%eax
  800d6d:	ba 00 00 00 00       	mov    $0x0,%edx
  800d72:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d75:	77 55                	ja     800dcc <printnum+0x75>
  800d77:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d7a:	72 05                	jb     800d81 <printnum+0x2a>
  800d7c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d7f:	77 4b                	ja     800dcc <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d81:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d84:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d87:	8b 45 18             	mov    0x18(%ebp),%eax
  800d8a:	ba 00 00 00 00       	mov    $0x0,%edx
  800d8f:	52                   	push   %edx
  800d90:	50                   	push   %eax
  800d91:	ff 75 f4             	pushl  -0xc(%ebp)
  800d94:	ff 75 f0             	pushl  -0x10(%ebp)
  800d97:	e8 30 28 00 00       	call   8035cc <__udivdi3>
  800d9c:	83 c4 10             	add    $0x10,%esp
  800d9f:	83 ec 04             	sub    $0x4,%esp
  800da2:	ff 75 20             	pushl  0x20(%ebp)
  800da5:	53                   	push   %ebx
  800da6:	ff 75 18             	pushl  0x18(%ebp)
  800da9:	52                   	push   %edx
  800daa:	50                   	push   %eax
  800dab:	ff 75 0c             	pushl  0xc(%ebp)
  800dae:	ff 75 08             	pushl  0x8(%ebp)
  800db1:	e8 a1 ff ff ff       	call   800d57 <printnum>
  800db6:	83 c4 20             	add    $0x20,%esp
  800db9:	eb 1a                	jmp    800dd5 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800dbb:	83 ec 08             	sub    $0x8,%esp
  800dbe:	ff 75 0c             	pushl  0xc(%ebp)
  800dc1:	ff 75 20             	pushl  0x20(%ebp)
  800dc4:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc7:	ff d0                	call   *%eax
  800dc9:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800dcc:	ff 4d 1c             	decl   0x1c(%ebp)
  800dcf:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800dd3:	7f e6                	jg     800dbb <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800dd5:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800dd8:	bb 00 00 00 00       	mov    $0x0,%ebx
  800ddd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800de0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800de3:	53                   	push   %ebx
  800de4:	51                   	push   %ecx
  800de5:	52                   	push   %edx
  800de6:	50                   	push   %eax
  800de7:	e8 f0 28 00 00       	call   8036dc <__umoddi3>
  800dec:	83 c4 10             	add    $0x10,%esp
  800def:	05 b4 3f 80 00       	add    $0x803fb4,%eax
  800df4:	8a 00                	mov    (%eax),%al
  800df6:	0f be c0             	movsbl %al,%eax
  800df9:	83 ec 08             	sub    $0x8,%esp
  800dfc:	ff 75 0c             	pushl  0xc(%ebp)
  800dff:	50                   	push   %eax
  800e00:	8b 45 08             	mov    0x8(%ebp),%eax
  800e03:	ff d0                	call   *%eax
  800e05:	83 c4 10             	add    $0x10,%esp
}
  800e08:	90                   	nop
  800e09:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800e0c:	c9                   	leave  
  800e0d:	c3                   	ret    

00800e0e <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800e0e:	55                   	push   %ebp
  800e0f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e11:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e15:	7e 1c                	jle    800e33 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800e17:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1a:	8b 00                	mov    (%eax),%eax
  800e1c:	8d 50 08             	lea    0x8(%eax),%edx
  800e1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e22:	89 10                	mov    %edx,(%eax)
  800e24:	8b 45 08             	mov    0x8(%ebp),%eax
  800e27:	8b 00                	mov    (%eax),%eax
  800e29:	83 e8 08             	sub    $0x8,%eax
  800e2c:	8b 50 04             	mov    0x4(%eax),%edx
  800e2f:	8b 00                	mov    (%eax),%eax
  800e31:	eb 40                	jmp    800e73 <getuint+0x65>
	else if (lflag)
  800e33:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e37:	74 1e                	je     800e57 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e39:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3c:	8b 00                	mov    (%eax),%eax
  800e3e:	8d 50 04             	lea    0x4(%eax),%edx
  800e41:	8b 45 08             	mov    0x8(%ebp),%eax
  800e44:	89 10                	mov    %edx,(%eax)
  800e46:	8b 45 08             	mov    0x8(%ebp),%eax
  800e49:	8b 00                	mov    (%eax),%eax
  800e4b:	83 e8 04             	sub    $0x4,%eax
  800e4e:	8b 00                	mov    (%eax),%eax
  800e50:	ba 00 00 00 00       	mov    $0x0,%edx
  800e55:	eb 1c                	jmp    800e73 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e57:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5a:	8b 00                	mov    (%eax),%eax
  800e5c:	8d 50 04             	lea    0x4(%eax),%edx
  800e5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e62:	89 10                	mov    %edx,(%eax)
  800e64:	8b 45 08             	mov    0x8(%ebp),%eax
  800e67:	8b 00                	mov    (%eax),%eax
  800e69:	83 e8 04             	sub    $0x4,%eax
  800e6c:	8b 00                	mov    (%eax),%eax
  800e6e:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e73:	5d                   	pop    %ebp
  800e74:	c3                   	ret    

00800e75 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e75:	55                   	push   %ebp
  800e76:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e78:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e7c:	7e 1c                	jle    800e9a <getint+0x25>
		return va_arg(*ap, long long);
  800e7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e81:	8b 00                	mov    (%eax),%eax
  800e83:	8d 50 08             	lea    0x8(%eax),%edx
  800e86:	8b 45 08             	mov    0x8(%ebp),%eax
  800e89:	89 10                	mov    %edx,(%eax)
  800e8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8e:	8b 00                	mov    (%eax),%eax
  800e90:	83 e8 08             	sub    $0x8,%eax
  800e93:	8b 50 04             	mov    0x4(%eax),%edx
  800e96:	8b 00                	mov    (%eax),%eax
  800e98:	eb 38                	jmp    800ed2 <getint+0x5d>
	else if (lflag)
  800e9a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e9e:	74 1a                	je     800eba <getint+0x45>
		return va_arg(*ap, long);
  800ea0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea3:	8b 00                	mov    (%eax),%eax
  800ea5:	8d 50 04             	lea    0x4(%eax),%edx
  800ea8:	8b 45 08             	mov    0x8(%ebp),%eax
  800eab:	89 10                	mov    %edx,(%eax)
  800ead:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb0:	8b 00                	mov    (%eax),%eax
  800eb2:	83 e8 04             	sub    $0x4,%eax
  800eb5:	8b 00                	mov    (%eax),%eax
  800eb7:	99                   	cltd   
  800eb8:	eb 18                	jmp    800ed2 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800eba:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebd:	8b 00                	mov    (%eax),%eax
  800ebf:	8d 50 04             	lea    0x4(%eax),%edx
  800ec2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec5:	89 10                	mov    %edx,(%eax)
  800ec7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eca:	8b 00                	mov    (%eax),%eax
  800ecc:	83 e8 04             	sub    $0x4,%eax
  800ecf:	8b 00                	mov    (%eax),%eax
  800ed1:	99                   	cltd   
}
  800ed2:	5d                   	pop    %ebp
  800ed3:	c3                   	ret    

00800ed4 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800ed4:	55                   	push   %ebp
  800ed5:	89 e5                	mov    %esp,%ebp
  800ed7:	56                   	push   %esi
  800ed8:	53                   	push   %ebx
  800ed9:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800edc:	eb 17                	jmp    800ef5 <vprintfmt+0x21>
			if (ch == '\0')
  800ede:	85 db                	test   %ebx,%ebx
  800ee0:	0f 84 c1 03 00 00    	je     8012a7 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800ee6:	83 ec 08             	sub    $0x8,%esp
  800ee9:	ff 75 0c             	pushl  0xc(%ebp)
  800eec:	53                   	push   %ebx
  800eed:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef0:	ff d0                	call   *%eax
  800ef2:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ef5:	8b 45 10             	mov    0x10(%ebp),%eax
  800ef8:	8d 50 01             	lea    0x1(%eax),%edx
  800efb:	89 55 10             	mov    %edx,0x10(%ebp)
  800efe:	8a 00                	mov    (%eax),%al
  800f00:	0f b6 d8             	movzbl %al,%ebx
  800f03:	83 fb 25             	cmp    $0x25,%ebx
  800f06:	75 d6                	jne    800ede <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800f08:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800f0c:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800f13:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800f1a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800f21:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800f28:	8b 45 10             	mov    0x10(%ebp),%eax
  800f2b:	8d 50 01             	lea    0x1(%eax),%edx
  800f2e:	89 55 10             	mov    %edx,0x10(%ebp)
  800f31:	8a 00                	mov    (%eax),%al
  800f33:	0f b6 d8             	movzbl %al,%ebx
  800f36:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f39:	83 f8 5b             	cmp    $0x5b,%eax
  800f3c:	0f 87 3d 03 00 00    	ja     80127f <vprintfmt+0x3ab>
  800f42:	8b 04 85 d8 3f 80 00 	mov    0x803fd8(,%eax,4),%eax
  800f49:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f4b:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f4f:	eb d7                	jmp    800f28 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f51:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f55:	eb d1                	jmp    800f28 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f57:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f5e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f61:	89 d0                	mov    %edx,%eax
  800f63:	c1 e0 02             	shl    $0x2,%eax
  800f66:	01 d0                	add    %edx,%eax
  800f68:	01 c0                	add    %eax,%eax
  800f6a:	01 d8                	add    %ebx,%eax
  800f6c:	83 e8 30             	sub    $0x30,%eax
  800f6f:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f72:	8b 45 10             	mov    0x10(%ebp),%eax
  800f75:	8a 00                	mov    (%eax),%al
  800f77:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f7a:	83 fb 2f             	cmp    $0x2f,%ebx
  800f7d:	7e 3e                	jle    800fbd <vprintfmt+0xe9>
  800f7f:	83 fb 39             	cmp    $0x39,%ebx
  800f82:	7f 39                	jg     800fbd <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f84:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f87:	eb d5                	jmp    800f5e <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f89:	8b 45 14             	mov    0x14(%ebp),%eax
  800f8c:	83 c0 04             	add    $0x4,%eax
  800f8f:	89 45 14             	mov    %eax,0x14(%ebp)
  800f92:	8b 45 14             	mov    0x14(%ebp),%eax
  800f95:	83 e8 04             	sub    $0x4,%eax
  800f98:	8b 00                	mov    (%eax),%eax
  800f9a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f9d:	eb 1f                	jmp    800fbe <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f9f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fa3:	79 83                	jns    800f28 <vprintfmt+0x54>
				width = 0;
  800fa5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800fac:	e9 77 ff ff ff       	jmp    800f28 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800fb1:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800fb8:	e9 6b ff ff ff       	jmp    800f28 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800fbd:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800fbe:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fc2:	0f 89 60 ff ff ff    	jns    800f28 <vprintfmt+0x54>
				width = precision, precision = -1;
  800fc8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800fcb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800fce:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800fd5:	e9 4e ff ff ff       	jmp    800f28 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800fda:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800fdd:	e9 46 ff ff ff       	jmp    800f28 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800fe2:	8b 45 14             	mov    0x14(%ebp),%eax
  800fe5:	83 c0 04             	add    $0x4,%eax
  800fe8:	89 45 14             	mov    %eax,0x14(%ebp)
  800feb:	8b 45 14             	mov    0x14(%ebp),%eax
  800fee:	83 e8 04             	sub    $0x4,%eax
  800ff1:	8b 00                	mov    (%eax),%eax
  800ff3:	83 ec 08             	sub    $0x8,%esp
  800ff6:	ff 75 0c             	pushl  0xc(%ebp)
  800ff9:	50                   	push   %eax
  800ffa:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffd:	ff d0                	call   *%eax
  800fff:	83 c4 10             	add    $0x10,%esp
			break;
  801002:	e9 9b 02 00 00       	jmp    8012a2 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  801007:	8b 45 14             	mov    0x14(%ebp),%eax
  80100a:	83 c0 04             	add    $0x4,%eax
  80100d:	89 45 14             	mov    %eax,0x14(%ebp)
  801010:	8b 45 14             	mov    0x14(%ebp),%eax
  801013:	83 e8 04             	sub    $0x4,%eax
  801016:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  801018:	85 db                	test   %ebx,%ebx
  80101a:	79 02                	jns    80101e <vprintfmt+0x14a>
				err = -err;
  80101c:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80101e:	83 fb 64             	cmp    $0x64,%ebx
  801021:	7f 0b                	jg     80102e <vprintfmt+0x15a>
  801023:	8b 34 9d 20 3e 80 00 	mov    0x803e20(,%ebx,4),%esi
  80102a:	85 f6                	test   %esi,%esi
  80102c:	75 19                	jne    801047 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80102e:	53                   	push   %ebx
  80102f:	68 c5 3f 80 00       	push   $0x803fc5
  801034:	ff 75 0c             	pushl  0xc(%ebp)
  801037:	ff 75 08             	pushl  0x8(%ebp)
  80103a:	e8 70 02 00 00       	call   8012af <printfmt>
  80103f:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801042:	e9 5b 02 00 00       	jmp    8012a2 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801047:	56                   	push   %esi
  801048:	68 ce 3f 80 00       	push   $0x803fce
  80104d:	ff 75 0c             	pushl  0xc(%ebp)
  801050:	ff 75 08             	pushl  0x8(%ebp)
  801053:	e8 57 02 00 00       	call   8012af <printfmt>
  801058:	83 c4 10             	add    $0x10,%esp
			break;
  80105b:	e9 42 02 00 00       	jmp    8012a2 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801060:	8b 45 14             	mov    0x14(%ebp),%eax
  801063:	83 c0 04             	add    $0x4,%eax
  801066:	89 45 14             	mov    %eax,0x14(%ebp)
  801069:	8b 45 14             	mov    0x14(%ebp),%eax
  80106c:	83 e8 04             	sub    $0x4,%eax
  80106f:	8b 30                	mov    (%eax),%esi
  801071:	85 f6                	test   %esi,%esi
  801073:	75 05                	jne    80107a <vprintfmt+0x1a6>
				p = "(null)";
  801075:	be d1 3f 80 00       	mov    $0x803fd1,%esi
			if (width > 0 && padc != '-')
  80107a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80107e:	7e 6d                	jle    8010ed <vprintfmt+0x219>
  801080:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801084:	74 67                	je     8010ed <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801086:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801089:	83 ec 08             	sub    $0x8,%esp
  80108c:	50                   	push   %eax
  80108d:	56                   	push   %esi
  80108e:	e8 1e 03 00 00       	call   8013b1 <strnlen>
  801093:	83 c4 10             	add    $0x10,%esp
  801096:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  801099:	eb 16                	jmp    8010b1 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80109b:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80109f:	83 ec 08             	sub    $0x8,%esp
  8010a2:	ff 75 0c             	pushl  0xc(%ebp)
  8010a5:	50                   	push   %eax
  8010a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a9:	ff d0                	call   *%eax
  8010ab:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8010ae:	ff 4d e4             	decl   -0x1c(%ebp)
  8010b1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010b5:	7f e4                	jg     80109b <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010b7:	eb 34                	jmp    8010ed <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8010b9:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8010bd:	74 1c                	je     8010db <vprintfmt+0x207>
  8010bf:	83 fb 1f             	cmp    $0x1f,%ebx
  8010c2:	7e 05                	jle    8010c9 <vprintfmt+0x1f5>
  8010c4:	83 fb 7e             	cmp    $0x7e,%ebx
  8010c7:	7e 12                	jle    8010db <vprintfmt+0x207>
					putch('?', putdat);
  8010c9:	83 ec 08             	sub    $0x8,%esp
  8010cc:	ff 75 0c             	pushl  0xc(%ebp)
  8010cf:	6a 3f                	push   $0x3f
  8010d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d4:	ff d0                	call   *%eax
  8010d6:	83 c4 10             	add    $0x10,%esp
  8010d9:	eb 0f                	jmp    8010ea <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010db:	83 ec 08             	sub    $0x8,%esp
  8010de:	ff 75 0c             	pushl  0xc(%ebp)
  8010e1:	53                   	push   %ebx
  8010e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e5:	ff d0                	call   *%eax
  8010e7:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010ea:	ff 4d e4             	decl   -0x1c(%ebp)
  8010ed:	89 f0                	mov    %esi,%eax
  8010ef:	8d 70 01             	lea    0x1(%eax),%esi
  8010f2:	8a 00                	mov    (%eax),%al
  8010f4:	0f be d8             	movsbl %al,%ebx
  8010f7:	85 db                	test   %ebx,%ebx
  8010f9:	74 24                	je     80111f <vprintfmt+0x24b>
  8010fb:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010ff:	78 b8                	js     8010b9 <vprintfmt+0x1e5>
  801101:	ff 4d e0             	decl   -0x20(%ebp)
  801104:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801108:	79 af                	jns    8010b9 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80110a:	eb 13                	jmp    80111f <vprintfmt+0x24b>
				putch(' ', putdat);
  80110c:	83 ec 08             	sub    $0x8,%esp
  80110f:	ff 75 0c             	pushl  0xc(%ebp)
  801112:	6a 20                	push   $0x20
  801114:	8b 45 08             	mov    0x8(%ebp),%eax
  801117:	ff d0                	call   *%eax
  801119:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80111c:	ff 4d e4             	decl   -0x1c(%ebp)
  80111f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801123:	7f e7                	jg     80110c <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  801125:	e9 78 01 00 00       	jmp    8012a2 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80112a:	83 ec 08             	sub    $0x8,%esp
  80112d:	ff 75 e8             	pushl  -0x18(%ebp)
  801130:	8d 45 14             	lea    0x14(%ebp),%eax
  801133:	50                   	push   %eax
  801134:	e8 3c fd ff ff       	call   800e75 <getint>
  801139:	83 c4 10             	add    $0x10,%esp
  80113c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80113f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801142:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801145:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801148:	85 d2                	test   %edx,%edx
  80114a:	79 23                	jns    80116f <vprintfmt+0x29b>
				putch('-', putdat);
  80114c:	83 ec 08             	sub    $0x8,%esp
  80114f:	ff 75 0c             	pushl  0xc(%ebp)
  801152:	6a 2d                	push   $0x2d
  801154:	8b 45 08             	mov    0x8(%ebp),%eax
  801157:	ff d0                	call   *%eax
  801159:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80115c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80115f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801162:	f7 d8                	neg    %eax
  801164:	83 d2 00             	adc    $0x0,%edx
  801167:	f7 da                	neg    %edx
  801169:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80116c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80116f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801176:	e9 bc 00 00 00       	jmp    801237 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80117b:	83 ec 08             	sub    $0x8,%esp
  80117e:	ff 75 e8             	pushl  -0x18(%ebp)
  801181:	8d 45 14             	lea    0x14(%ebp),%eax
  801184:	50                   	push   %eax
  801185:	e8 84 fc ff ff       	call   800e0e <getuint>
  80118a:	83 c4 10             	add    $0x10,%esp
  80118d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801190:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801193:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80119a:	e9 98 00 00 00       	jmp    801237 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80119f:	83 ec 08             	sub    $0x8,%esp
  8011a2:	ff 75 0c             	pushl  0xc(%ebp)
  8011a5:	6a 58                	push   $0x58
  8011a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011aa:	ff d0                	call   *%eax
  8011ac:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8011af:	83 ec 08             	sub    $0x8,%esp
  8011b2:	ff 75 0c             	pushl  0xc(%ebp)
  8011b5:	6a 58                	push   $0x58
  8011b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ba:	ff d0                	call   *%eax
  8011bc:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8011bf:	83 ec 08             	sub    $0x8,%esp
  8011c2:	ff 75 0c             	pushl  0xc(%ebp)
  8011c5:	6a 58                	push   $0x58
  8011c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ca:	ff d0                	call   *%eax
  8011cc:	83 c4 10             	add    $0x10,%esp
			break;
  8011cf:	e9 ce 00 00 00       	jmp    8012a2 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8011d4:	83 ec 08             	sub    $0x8,%esp
  8011d7:	ff 75 0c             	pushl  0xc(%ebp)
  8011da:	6a 30                	push   $0x30
  8011dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011df:	ff d0                	call   *%eax
  8011e1:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011e4:	83 ec 08             	sub    $0x8,%esp
  8011e7:	ff 75 0c             	pushl  0xc(%ebp)
  8011ea:	6a 78                	push   $0x78
  8011ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ef:	ff d0                	call   *%eax
  8011f1:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011f4:	8b 45 14             	mov    0x14(%ebp),%eax
  8011f7:	83 c0 04             	add    $0x4,%eax
  8011fa:	89 45 14             	mov    %eax,0x14(%ebp)
  8011fd:	8b 45 14             	mov    0x14(%ebp),%eax
  801200:	83 e8 04             	sub    $0x4,%eax
  801203:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801205:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801208:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80120f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801216:	eb 1f                	jmp    801237 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801218:	83 ec 08             	sub    $0x8,%esp
  80121b:	ff 75 e8             	pushl  -0x18(%ebp)
  80121e:	8d 45 14             	lea    0x14(%ebp),%eax
  801221:	50                   	push   %eax
  801222:	e8 e7 fb ff ff       	call   800e0e <getuint>
  801227:	83 c4 10             	add    $0x10,%esp
  80122a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80122d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801230:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801237:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80123b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80123e:	83 ec 04             	sub    $0x4,%esp
  801241:	52                   	push   %edx
  801242:	ff 75 e4             	pushl  -0x1c(%ebp)
  801245:	50                   	push   %eax
  801246:	ff 75 f4             	pushl  -0xc(%ebp)
  801249:	ff 75 f0             	pushl  -0x10(%ebp)
  80124c:	ff 75 0c             	pushl  0xc(%ebp)
  80124f:	ff 75 08             	pushl  0x8(%ebp)
  801252:	e8 00 fb ff ff       	call   800d57 <printnum>
  801257:	83 c4 20             	add    $0x20,%esp
			break;
  80125a:	eb 46                	jmp    8012a2 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80125c:	83 ec 08             	sub    $0x8,%esp
  80125f:	ff 75 0c             	pushl  0xc(%ebp)
  801262:	53                   	push   %ebx
  801263:	8b 45 08             	mov    0x8(%ebp),%eax
  801266:	ff d0                	call   *%eax
  801268:	83 c4 10             	add    $0x10,%esp
			break;
  80126b:	eb 35                	jmp    8012a2 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80126d:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
			break;
  801274:	eb 2c                	jmp    8012a2 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801276:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
			break;
  80127d:	eb 23                	jmp    8012a2 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80127f:	83 ec 08             	sub    $0x8,%esp
  801282:	ff 75 0c             	pushl  0xc(%ebp)
  801285:	6a 25                	push   $0x25
  801287:	8b 45 08             	mov    0x8(%ebp),%eax
  80128a:	ff d0                	call   *%eax
  80128c:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80128f:	ff 4d 10             	decl   0x10(%ebp)
  801292:	eb 03                	jmp    801297 <vprintfmt+0x3c3>
  801294:	ff 4d 10             	decl   0x10(%ebp)
  801297:	8b 45 10             	mov    0x10(%ebp),%eax
  80129a:	48                   	dec    %eax
  80129b:	8a 00                	mov    (%eax),%al
  80129d:	3c 25                	cmp    $0x25,%al
  80129f:	75 f3                	jne    801294 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8012a1:	90                   	nop
		}
	}
  8012a2:	e9 35 fc ff ff       	jmp    800edc <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8012a7:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8012a8:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8012ab:	5b                   	pop    %ebx
  8012ac:	5e                   	pop    %esi
  8012ad:	5d                   	pop    %ebp
  8012ae:	c3                   	ret    

008012af <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8012af:	55                   	push   %ebp
  8012b0:	89 e5                	mov    %esp,%ebp
  8012b2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8012b5:	8d 45 10             	lea    0x10(%ebp),%eax
  8012b8:	83 c0 04             	add    $0x4,%eax
  8012bb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8012be:	8b 45 10             	mov    0x10(%ebp),%eax
  8012c1:	ff 75 f4             	pushl  -0xc(%ebp)
  8012c4:	50                   	push   %eax
  8012c5:	ff 75 0c             	pushl  0xc(%ebp)
  8012c8:	ff 75 08             	pushl  0x8(%ebp)
  8012cb:	e8 04 fc ff ff       	call   800ed4 <vprintfmt>
  8012d0:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8012d3:	90                   	nop
  8012d4:	c9                   	leave  
  8012d5:	c3                   	ret    

008012d6 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8012d6:	55                   	push   %ebp
  8012d7:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8012d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012dc:	8b 40 08             	mov    0x8(%eax),%eax
  8012df:	8d 50 01             	lea    0x1(%eax),%edx
  8012e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e5:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8012e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012eb:	8b 10                	mov    (%eax),%edx
  8012ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f0:	8b 40 04             	mov    0x4(%eax),%eax
  8012f3:	39 c2                	cmp    %eax,%edx
  8012f5:	73 12                	jae    801309 <sprintputch+0x33>
		*b->buf++ = ch;
  8012f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012fa:	8b 00                	mov    (%eax),%eax
  8012fc:	8d 48 01             	lea    0x1(%eax),%ecx
  8012ff:	8b 55 0c             	mov    0xc(%ebp),%edx
  801302:	89 0a                	mov    %ecx,(%edx)
  801304:	8b 55 08             	mov    0x8(%ebp),%edx
  801307:	88 10                	mov    %dl,(%eax)
}
  801309:	90                   	nop
  80130a:	5d                   	pop    %ebp
  80130b:	c3                   	ret    

0080130c <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80130c:	55                   	push   %ebp
  80130d:	89 e5                	mov    %esp,%ebp
  80130f:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801312:	8b 45 08             	mov    0x8(%ebp),%eax
  801315:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801318:	8b 45 0c             	mov    0xc(%ebp),%eax
  80131b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80131e:	8b 45 08             	mov    0x8(%ebp),%eax
  801321:	01 d0                	add    %edx,%eax
  801323:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801326:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80132d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801331:	74 06                	je     801339 <vsnprintf+0x2d>
  801333:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801337:	7f 07                	jg     801340 <vsnprintf+0x34>
		return -E_INVAL;
  801339:	b8 03 00 00 00       	mov    $0x3,%eax
  80133e:	eb 20                	jmp    801360 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801340:	ff 75 14             	pushl  0x14(%ebp)
  801343:	ff 75 10             	pushl  0x10(%ebp)
  801346:	8d 45 ec             	lea    -0x14(%ebp),%eax
  801349:	50                   	push   %eax
  80134a:	68 d6 12 80 00       	push   $0x8012d6
  80134f:	e8 80 fb ff ff       	call   800ed4 <vprintfmt>
  801354:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801357:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80135a:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80135d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801360:	c9                   	leave  
  801361:	c3                   	ret    

00801362 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801362:	55                   	push   %ebp
  801363:	89 e5                	mov    %esp,%ebp
  801365:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801368:	8d 45 10             	lea    0x10(%ebp),%eax
  80136b:	83 c0 04             	add    $0x4,%eax
  80136e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801371:	8b 45 10             	mov    0x10(%ebp),%eax
  801374:	ff 75 f4             	pushl  -0xc(%ebp)
  801377:	50                   	push   %eax
  801378:	ff 75 0c             	pushl  0xc(%ebp)
  80137b:	ff 75 08             	pushl  0x8(%ebp)
  80137e:	e8 89 ff ff ff       	call   80130c <vsnprintf>
  801383:	83 c4 10             	add    $0x10,%esp
  801386:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801389:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80138c:	c9                   	leave  
  80138d:	c3                   	ret    

0080138e <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80138e:	55                   	push   %ebp
  80138f:	89 e5                	mov    %esp,%ebp
  801391:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801394:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80139b:	eb 06                	jmp    8013a3 <strlen+0x15>
		n++;
  80139d:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8013a0:	ff 45 08             	incl   0x8(%ebp)
  8013a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a6:	8a 00                	mov    (%eax),%al
  8013a8:	84 c0                	test   %al,%al
  8013aa:	75 f1                	jne    80139d <strlen+0xf>
		n++;
	return n;
  8013ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013af:	c9                   	leave  
  8013b0:	c3                   	ret    

008013b1 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8013b1:	55                   	push   %ebp
  8013b2:	89 e5                	mov    %esp,%ebp
  8013b4:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013b7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013be:	eb 09                	jmp    8013c9 <strnlen+0x18>
		n++;
  8013c0:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013c3:	ff 45 08             	incl   0x8(%ebp)
  8013c6:	ff 4d 0c             	decl   0xc(%ebp)
  8013c9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013cd:	74 09                	je     8013d8 <strnlen+0x27>
  8013cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d2:	8a 00                	mov    (%eax),%al
  8013d4:	84 c0                	test   %al,%al
  8013d6:	75 e8                	jne    8013c0 <strnlen+0xf>
		n++;
	return n;
  8013d8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013db:	c9                   	leave  
  8013dc:	c3                   	ret    

008013dd <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8013dd:	55                   	push   %ebp
  8013de:	89 e5                	mov    %esp,%ebp
  8013e0:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8013e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8013e9:	90                   	nop
  8013ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ed:	8d 50 01             	lea    0x1(%eax),%edx
  8013f0:	89 55 08             	mov    %edx,0x8(%ebp)
  8013f3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013f6:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013f9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013fc:	8a 12                	mov    (%edx),%dl
  8013fe:	88 10                	mov    %dl,(%eax)
  801400:	8a 00                	mov    (%eax),%al
  801402:	84 c0                	test   %al,%al
  801404:	75 e4                	jne    8013ea <strcpy+0xd>
		/* do nothing */;
	return ret;
  801406:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801409:	c9                   	leave  
  80140a:	c3                   	ret    

0080140b <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80140b:	55                   	push   %ebp
  80140c:	89 e5                	mov    %esp,%ebp
  80140e:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801411:	8b 45 08             	mov    0x8(%ebp),%eax
  801414:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801417:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80141e:	eb 1f                	jmp    80143f <strncpy+0x34>
		*dst++ = *src;
  801420:	8b 45 08             	mov    0x8(%ebp),%eax
  801423:	8d 50 01             	lea    0x1(%eax),%edx
  801426:	89 55 08             	mov    %edx,0x8(%ebp)
  801429:	8b 55 0c             	mov    0xc(%ebp),%edx
  80142c:	8a 12                	mov    (%edx),%dl
  80142e:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801430:	8b 45 0c             	mov    0xc(%ebp),%eax
  801433:	8a 00                	mov    (%eax),%al
  801435:	84 c0                	test   %al,%al
  801437:	74 03                	je     80143c <strncpy+0x31>
			src++;
  801439:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80143c:	ff 45 fc             	incl   -0x4(%ebp)
  80143f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801442:	3b 45 10             	cmp    0x10(%ebp),%eax
  801445:	72 d9                	jb     801420 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801447:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80144a:	c9                   	leave  
  80144b:	c3                   	ret    

0080144c <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80144c:	55                   	push   %ebp
  80144d:	89 e5                	mov    %esp,%ebp
  80144f:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801452:	8b 45 08             	mov    0x8(%ebp),%eax
  801455:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801458:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80145c:	74 30                	je     80148e <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80145e:	eb 16                	jmp    801476 <strlcpy+0x2a>
			*dst++ = *src++;
  801460:	8b 45 08             	mov    0x8(%ebp),%eax
  801463:	8d 50 01             	lea    0x1(%eax),%edx
  801466:	89 55 08             	mov    %edx,0x8(%ebp)
  801469:	8b 55 0c             	mov    0xc(%ebp),%edx
  80146c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80146f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801472:	8a 12                	mov    (%edx),%dl
  801474:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801476:	ff 4d 10             	decl   0x10(%ebp)
  801479:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80147d:	74 09                	je     801488 <strlcpy+0x3c>
  80147f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801482:	8a 00                	mov    (%eax),%al
  801484:	84 c0                	test   %al,%al
  801486:	75 d8                	jne    801460 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801488:	8b 45 08             	mov    0x8(%ebp),%eax
  80148b:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80148e:	8b 55 08             	mov    0x8(%ebp),%edx
  801491:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801494:	29 c2                	sub    %eax,%edx
  801496:	89 d0                	mov    %edx,%eax
}
  801498:	c9                   	leave  
  801499:	c3                   	ret    

0080149a <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80149a:	55                   	push   %ebp
  80149b:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80149d:	eb 06                	jmp    8014a5 <strcmp+0xb>
		p++, q++;
  80149f:	ff 45 08             	incl   0x8(%ebp)
  8014a2:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8014a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a8:	8a 00                	mov    (%eax),%al
  8014aa:	84 c0                	test   %al,%al
  8014ac:	74 0e                	je     8014bc <strcmp+0x22>
  8014ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b1:	8a 10                	mov    (%eax),%dl
  8014b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b6:	8a 00                	mov    (%eax),%al
  8014b8:	38 c2                	cmp    %al,%dl
  8014ba:	74 e3                	je     80149f <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8014bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bf:	8a 00                	mov    (%eax),%al
  8014c1:	0f b6 d0             	movzbl %al,%edx
  8014c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c7:	8a 00                	mov    (%eax),%al
  8014c9:	0f b6 c0             	movzbl %al,%eax
  8014cc:	29 c2                	sub    %eax,%edx
  8014ce:	89 d0                	mov    %edx,%eax
}
  8014d0:	5d                   	pop    %ebp
  8014d1:	c3                   	ret    

008014d2 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8014d2:	55                   	push   %ebp
  8014d3:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8014d5:	eb 09                	jmp    8014e0 <strncmp+0xe>
		n--, p++, q++;
  8014d7:	ff 4d 10             	decl   0x10(%ebp)
  8014da:	ff 45 08             	incl   0x8(%ebp)
  8014dd:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8014e0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014e4:	74 17                	je     8014fd <strncmp+0x2b>
  8014e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e9:	8a 00                	mov    (%eax),%al
  8014eb:	84 c0                	test   %al,%al
  8014ed:	74 0e                	je     8014fd <strncmp+0x2b>
  8014ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f2:	8a 10                	mov    (%eax),%dl
  8014f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f7:	8a 00                	mov    (%eax),%al
  8014f9:	38 c2                	cmp    %al,%dl
  8014fb:	74 da                	je     8014d7 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014fd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801501:	75 07                	jne    80150a <strncmp+0x38>
		return 0;
  801503:	b8 00 00 00 00       	mov    $0x0,%eax
  801508:	eb 14                	jmp    80151e <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80150a:	8b 45 08             	mov    0x8(%ebp),%eax
  80150d:	8a 00                	mov    (%eax),%al
  80150f:	0f b6 d0             	movzbl %al,%edx
  801512:	8b 45 0c             	mov    0xc(%ebp),%eax
  801515:	8a 00                	mov    (%eax),%al
  801517:	0f b6 c0             	movzbl %al,%eax
  80151a:	29 c2                	sub    %eax,%edx
  80151c:	89 d0                	mov    %edx,%eax
}
  80151e:	5d                   	pop    %ebp
  80151f:	c3                   	ret    

00801520 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801520:	55                   	push   %ebp
  801521:	89 e5                	mov    %esp,%ebp
  801523:	83 ec 04             	sub    $0x4,%esp
  801526:	8b 45 0c             	mov    0xc(%ebp),%eax
  801529:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80152c:	eb 12                	jmp    801540 <strchr+0x20>
		if (*s == c)
  80152e:	8b 45 08             	mov    0x8(%ebp),%eax
  801531:	8a 00                	mov    (%eax),%al
  801533:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801536:	75 05                	jne    80153d <strchr+0x1d>
			return (char *) s;
  801538:	8b 45 08             	mov    0x8(%ebp),%eax
  80153b:	eb 11                	jmp    80154e <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80153d:	ff 45 08             	incl   0x8(%ebp)
  801540:	8b 45 08             	mov    0x8(%ebp),%eax
  801543:	8a 00                	mov    (%eax),%al
  801545:	84 c0                	test   %al,%al
  801547:	75 e5                	jne    80152e <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801549:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80154e:	c9                   	leave  
  80154f:	c3                   	ret    

00801550 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801550:	55                   	push   %ebp
  801551:	89 e5                	mov    %esp,%ebp
  801553:	83 ec 04             	sub    $0x4,%esp
  801556:	8b 45 0c             	mov    0xc(%ebp),%eax
  801559:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80155c:	eb 0d                	jmp    80156b <strfind+0x1b>
		if (*s == c)
  80155e:	8b 45 08             	mov    0x8(%ebp),%eax
  801561:	8a 00                	mov    (%eax),%al
  801563:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801566:	74 0e                	je     801576 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801568:	ff 45 08             	incl   0x8(%ebp)
  80156b:	8b 45 08             	mov    0x8(%ebp),%eax
  80156e:	8a 00                	mov    (%eax),%al
  801570:	84 c0                	test   %al,%al
  801572:	75 ea                	jne    80155e <strfind+0xe>
  801574:	eb 01                	jmp    801577 <strfind+0x27>
		if (*s == c)
			break;
  801576:	90                   	nop
	return (char *) s;
  801577:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80157a:	c9                   	leave  
  80157b:	c3                   	ret    

0080157c <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80157c:	55                   	push   %ebp
  80157d:	89 e5                	mov    %esp,%ebp
  80157f:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801582:	8b 45 08             	mov    0x8(%ebp),%eax
  801585:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801588:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80158c:	76 63                	jbe    8015f1 <memset+0x75>
		uint64 data_block = c;
  80158e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801591:	99                   	cltd   
  801592:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801595:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801598:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80159b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80159e:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8015a2:	c1 e0 08             	shl    $0x8,%eax
  8015a5:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015a8:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8015ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015ae:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015b1:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8015b5:	c1 e0 10             	shl    $0x10,%eax
  8015b8:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015bb:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8015be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015c1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015c4:	89 c2                	mov    %eax,%edx
  8015c6:	b8 00 00 00 00       	mov    $0x0,%eax
  8015cb:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015ce:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8015d1:	eb 18                	jmp    8015eb <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8015d3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015d6:	8d 41 08             	lea    0x8(%ecx),%eax
  8015d9:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8015dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015df:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015e2:	89 01                	mov    %eax,(%ecx)
  8015e4:	89 51 04             	mov    %edx,0x4(%ecx)
  8015e7:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8015eb:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015ef:	77 e2                	ja     8015d3 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8015f1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015f5:	74 23                	je     80161a <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8015f7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015fa:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015fd:	eb 0e                	jmp    80160d <memset+0x91>
			*p8++ = (uint8)c;
  8015ff:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801602:	8d 50 01             	lea    0x1(%eax),%edx
  801605:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801608:	8b 55 0c             	mov    0xc(%ebp),%edx
  80160b:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80160d:	8b 45 10             	mov    0x10(%ebp),%eax
  801610:	8d 50 ff             	lea    -0x1(%eax),%edx
  801613:	89 55 10             	mov    %edx,0x10(%ebp)
  801616:	85 c0                	test   %eax,%eax
  801618:	75 e5                	jne    8015ff <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80161a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80161d:	c9                   	leave  
  80161e:	c3                   	ret    

0080161f <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80161f:	55                   	push   %ebp
  801620:	89 e5                	mov    %esp,%ebp
  801622:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801625:	8b 45 0c             	mov    0xc(%ebp),%eax
  801628:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80162b:	8b 45 08             	mov    0x8(%ebp),%eax
  80162e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801631:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801635:	76 24                	jbe    80165b <memcpy+0x3c>
		while(n >= 8){
  801637:	eb 1c                	jmp    801655 <memcpy+0x36>
			*d64 = *s64;
  801639:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80163c:	8b 50 04             	mov    0x4(%eax),%edx
  80163f:	8b 00                	mov    (%eax),%eax
  801641:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801644:	89 01                	mov    %eax,(%ecx)
  801646:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801649:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80164d:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801651:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801655:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801659:	77 de                	ja     801639 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80165b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80165f:	74 31                	je     801692 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801661:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801664:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801667:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80166a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80166d:	eb 16                	jmp    801685 <memcpy+0x66>
			*d8++ = *s8++;
  80166f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801672:	8d 50 01             	lea    0x1(%eax),%edx
  801675:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801678:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80167b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80167e:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801681:	8a 12                	mov    (%edx),%dl
  801683:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801685:	8b 45 10             	mov    0x10(%ebp),%eax
  801688:	8d 50 ff             	lea    -0x1(%eax),%edx
  80168b:	89 55 10             	mov    %edx,0x10(%ebp)
  80168e:	85 c0                	test   %eax,%eax
  801690:	75 dd                	jne    80166f <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801692:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801695:	c9                   	leave  
  801696:	c3                   	ret    

00801697 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801697:	55                   	push   %ebp
  801698:	89 e5                	mov    %esp,%ebp
  80169a:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80169d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016a0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8016a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8016a9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016ac:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016af:	73 50                	jae    801701 <memmove+0x6a>
  8016b1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b7:	01 d0                	add    %edx,%eax
  8016b9:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016bc:	76 43                	jbe    801701 <memmove+0x6a>
		s += n;
  8016be:	8b 45 10             	mov    0x10(%ebp),%eax
  8016c1:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8016c4:	8b 45 10             	mov    0x10(%ebp),%eax
  8016c7:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8016ca:	eb 10                	jmp    8016dc <memmove+0x45>
			*--d = *--s;
  8016cc:	ff 4d f8             	decl   -0x8(%ebp)
  8016cf:	ff 4d fc             	decl   -0x4(%ebp)
  8016d2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016d5:	8a 10                	mov    (%eax),%dl
  8016d7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016da:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8016dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8016df:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016e2:	89 55 10             	mov    %edx,0x10(%ebp)
  8016e5:	85 c0                	test   %eax,%eax
  8016e7:	75 e3                	jne    8016cc <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8016e9:	eb 23                	jmp    80170e <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8016eb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016ee:	8d 50 01             	lea    0x1(%eax),%edx
  8016f1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016f4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016f7:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016fa:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016fd:	8a 12                	mov    (%edx),%dl
  8016ff:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801701:	8b 45 10             	mov    0x10(%ebp),%eax
  801704:	8d 50 ff             	lea    -0x1(%eax),%edx
  801707:	89 55 10             	mov    %edx,0x10(%ebp)
  80170a:	85 c0                	test   %eax,%eax
  80170c:	75 dd                	jne    8016eb <memmove+0x54>
			*d++ = *s++;

	return dst;
  80170e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801711:	c9                   	leave  
  801712:	c3                   	ret    

00801713 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801713:	55                   	push   %ebp
  801714:	89 e5                	mov    %esp,%ebp
  801716:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801719:	8b 45 08             	mov    0x8(%ebp),%eax
  80171c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80171f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801722:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801725:	eb 2a                	jmp    801751 <memcmp+0x3e>
		if (*s1 != *s2)
  801727:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80172a:	8a 10                	mov    (%eax),%dl
  80172c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80172f:	8a 00                	mov    (%eax),%al
  801731:	38 c2                	cmp    %al,%dl
  801733:	74 16                	je     80174b <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801735:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801738:	8a 00                	mov    (%eax),%al
  80173a:	0f b6 d0             	movzbl %al,%edx
  80173d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801740:	8a 00                	mov    (%eax),%al
  801742:	0f b6 c0             	movzbl %al,%eax
  801745:	29 c2                	sub    %eax,%edx
  801747:	89 d0                	mov    %edx,%eax
  801749:	eb 18                	jmp    801763 <memcmp+0x50>
		s1++, s2++;
  80174b:	ff 45 fc             	incl   -0x4(%ebp)
  80174e:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801751:	8b 45 10             	mov    0x10(%ebp),%eax
  801754:	8d 50 ff             	lea    -0x1(%eax),%edx
  801757:	89 55 10             	mov    %edx,0x10(%ebp)
  80175a:	85 c0                	test   %eax,%eax
  80175c:	75 c9                	jne    801727 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80175e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801763:	c9                   	leave  
  801764:	c3                   	ret    

00801765 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801765:	55                   	push   %ebp
  801766:	89 e5                	mov    %esp,%ebp
  801768:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80176b:	8b 55 08             	mov    0x8(%ebp),%edx
  80176e:	8b 45 10             	mov    0x10(%ebp),%eax
  801771:	01 d0                	add    %edx,%eax
  801773:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801776:	eb 15                	jmp    80178d <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801778:	8b 45 08             	mov    0x8(%ebp),%eax
  80177b:	8a 00                	mov    (%eax),%al
  80177d:	0f b6 d0             	movzbl %al,%edx
  801780:	8b 45 0c             	mov    0xc(%ebp),%eax
  801783:	0f b6 c0             	movzbl %al,%eax
  801786:	39 c2                	cmp    %eax,%edx
  801788:	74 0d                	je     801797 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80178a:	ff 45 08             	incl   0x8(%ebp)
  80178d:	8b 45 08             	mov    0x8(%ebp),%eax
  801790:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801793:	72 e3                	jb     801778 <memfind+0x13>
  801795:	eb 01                	jmp    801798 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801797:	90                   	nop
	return (void *) s;
  801798:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80179b:	c9                   	leave  
  80179c:	c3                   	ret    

0080179d <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80179d:	55                   	push   %ebp
  80179e:	89 e5                	mov    %esp,%ebp
  8017a0:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8017a3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8017aa:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017b1:	eb 03                	jmp    8017b6 <strtol+0x19>
		s++;
  8017b3:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b9:	8a 00                	mov    (%eax),%al
  8017bb:	3c 20                	cmp    $0x20,%al
  8017bd:	74 f4                	je     8017b3 <strtol+0x16>
  8017bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c2:	8a 00                	mov    (%eax),%al
  8017c4:	3c 09                	cmp    $0x9,%al
  8017c6:	74 eb                	je     8017b3 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8017c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cb:	8a 00                	mov    (%eax),%al
  8017cd:	3c 2b                	cmp    $0x2b,%al
  8017cf:	75 05                	jne    8017d6 <strtol+0x39>
		s++;
  8017d1:	ff 45 08             	incl   0x8(%ebp)
  8017d4:	eb 13                	jmp    8017e9 <strtol+0x4c>
	else if (*s == '-')
  8017d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d9:	8a 00                	mov    (%eax),%al
  8017db:	3c 2d                	cmp    $0x2d,%al
  8017dd:	75 0a                	jne    8017e9 <strtol+0x4c>
		s++, neg = 1;
  8017df:	ff 45 08             	incl   0x8(%ebp)
  8017e2:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8017e9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017ed:	74 06                	je     8017f5 <strtol+0x58>
  8017ef:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8017f3:	75 20                	jne    801815 <strtol+0x78>
  8017f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f8:	8a 00                	mov    (%eax),%al
  8017fa:	3c 30                	cmp    $0x30,%al
  8017fc:	75 17                	jne    801815 <strtol+0x78>
  8017fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801801:	40                   	inc    %eax
  801802:	8a 00                	mov    (%eax),%al
  801804:	3c 78                	cmp    $0x78,%al
  801806:	75 0d                	jne    801815 <strtol+0x78>
		s += 2, base = 16;
  801808:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80180c:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801813:	eb 28                	jmp    80183d <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801815:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801819:	75 15                	jne    801830 <strtol+0x93>
  80181b:	8b 45 08             	mov    0x8(%ebp),%eax
  80181e:	8a 00                	mov    (%eax),%al
  801820:	3c 30                	cmp    $0x30,%al
  801822:	75 0c                	jne    801830 <strtol+0x93>
		s++, base = 8;
  801824:	ff 45 08             	incl   0x8(%ebp)
  801827:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80182e:	eb 0d                	jmp    80183d <strtol+0xa0>
	else if (base == 0)
  801830:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801834:	75 07                	jne    80183d <strtol+0xa0>
		base = 10;
  801836:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80183d:	8b 45 08             	mov    0x8(%ebp),%eax
  801840:	8a 00                	mov    (%eax),%al
  801842:	3c 2f                	cmp    $0x2f,%al
  801844:	7e 19                	jle    80185f <strtol+0xc2>
  801846:	8b 45 08             	mov    0x8(%ebp),%eax
  801849:	8a 00                	mov    (%eax),%al
  80184b:	3c 39                	cmp    $0x39,%al
  80184d:	7f 10                	jg     80185f <strtol+0xc2>
			dig = *s - '0';
  80184f:	8b 45 08             	mov    0x8(%ebp),%eax
  801852:	8a 00                	mov    (%eax),%al
  801854:	0f be c0             	movsbl %al,%eax
  801857:	83 e8 30             	sub    $0x30,%eax
  80185a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80185d:	eb 42                	jmp    8018a1 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80185f:	8b 45 08             	mov    0x8(%ebp),%eax
  801862:	8a 00                	mov    (%eax),%al
  801864:	3c 60                	cmp    $0x60,%al
  801866:	7e 19                	jle    801881 <strtol+0xe4>
  801868:	8b 45 08             	mov    0x8(%ebp),%eax
  80186b:	8a 00                	mov    (%eax),%al
  80186d:	3c 7a                	cmp    $0x7a,%al
  80186f:	7f 10                	jg     801881 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801871:	8b 45 08             	mov    0x8(%ebp),%eax
  801874:	8a 00                	mov    (%eax),%al
  801876:	0f be c0             	movsbl %al,%eax
  801879:	83 e8 57             	sub    $0x57,%eax
  80187c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80187f:	eb 20                	jmp    8018a1 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801881:	8b 45 08             	mov    0x8(%ebp),%eax
  801884:	8a 00                	mov    (%eax),%al
  801886:	3c 40                	cmp    $0x40,%al
  801888:	7e 39                	jle    8018c3 <strtol+0x126>
  80188a:	8b 45 08             	mov    0x8(%ebp),%eax
  80188d:	8a 00                	mov    (%eax),%al
  80188f:	3c 5a                	cmp    $0x5a,%al
  801891:	7f 30                	jg     8018c3 <strtol+0x126>
			dig = *s - 'A' + 10;
  801893:	8b 45 08             	mov    0x8(%ebp),%eax
  801896:	8a 00                	mov    (%eax),%al
  801898:	0f be c0             	movsbl %al,%eax
  80189b:	83 e8 37             	sub    $0x37,%eax
  80189e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8018a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018a4:	3b 45 10             	cmp    0x10(%ebp),%eax
  8018a7:	7d 19                	jge    8018c2 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8018a9:	ff 45 08             	incl   0x8(%ebp)
  8018ac:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018af:	0f af 45 10          	imul   0x10(%ebp),%eax
  8018b3:	89 c2                	mov    %eax,%edx
  8018b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018b8:	01 d0                	add    %edx,%eax
  8018ba:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8018bd:	e9 7b ff ff ff       	jmp    80183d <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8018c2:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8018c3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8018c7:	74 08                	je     8018d1 <strtol+0x134>
		*endptr = (char *) s;
  8018c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018cc:	8b 55 08             	mov    0x8(%ebp),%edx
  8018cf:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8018d1:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8018d5:	74 07                	je     8018de <strtol+0x141>
  8018d7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018da:	f7 d8                	neg    %eax
  8018dc:	eb 03                	jmp    8018e1 <strtol+0x144>
  8018de:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8018e1:	c9                   	leave  
  8018e2:	c3                   	ret    

008018e3 <ltostr>:

void
ltostr(long value, char *str)
{
  8018e3:	55                   	push   %ebp
  8018e4:	89 e5                	mov    %esp,%ebp
  8018e6:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8018e9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8018f0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8018f7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018fb:	79 13                	jns    801910 <ltostr+0x2d>
	{
		neg = 1;
  8018fd:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801904:	8b 45 0c             	mov    0xc(%ebp),%eax
  801907:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80190a:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80190d:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801910:	8b 45 08             	mov    0x8(%ebp),%eax
  801913:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801918:	99                   	cltd   
  801919:	f7 f9                	idiv   %ecx
  80191b:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80191e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801921:	8d 50 01             	lea    0x1(%eax),%edx
  801924:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801927:	89 c2                	mov    %eax,%edx
  801929:	8b 45 0c             	mov    0xc(%ebp),%eax
  80192c:	01 d0                	add    %edx,%eax
  80192e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801931:	83 c2 30             	add    $0x30,%edx
  801934:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801936:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801939:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80193e:	f7 e9                	imul   %ecx
  801940:	c1 fa 02             	sar    $0x2,%edx
  801943:	89 c8                	mov    %ecx,%eax
  801945:	c1 f8 1f             	sar    $0x1f,%eax
  801948:	29 c2                	sub    %eax,%edx
  80194a:	89 d0                	mov    %edx,%eax
  80194c:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80194f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801953:	75 bb                	jne    801910 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801955:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80195c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80195f:	48                   	dec    %eax
  801960:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801963:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801967:	74 3d                	je     8019a6 <ltostr+0xc3>
		start = 1 ;
  801969:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801970:	eb 34                	jmp    8019a6 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801972:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801975:	8b 45 0c             	mov    0xc(%ebp),%eax
  801978:	01 d0                	add    %edx,%eax
  80197a:	8a 00                	mov    (%eax),%al
  80197c:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80197f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801982:	8b 45 0c             	mov    0xc(%ebp),%eax
  801985:	01 c2                	add    %eax,%edx
  801987:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80198a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80198d:	01 c8                	add    %ecx,%eax
  80198f:	8a 00                	mov    (%eax),%al
  801991:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801993:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801996:	8b 45 0c             	mov    0xc(%ebp),%eax
  801999:	01 c2                	add    %eax,%edx
  80199b:	8a 45 eb             	mov    -0x15(%ebp),%al
  80199e:	88 02                	mov    %al,(%edx)
		start++ ;
  8019a0:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8019a3:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8019a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019a9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8019ac:	7c c4                	jl     801972 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8019ae:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8019b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b4:	01 d0                	add    %edx,%eax
  8019b6:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8019b9:	90                   	nop
  8019ba:	c9                   	leave  
  8019bb:	c3                   	ret    

008019bc <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8019bc:	55                   	push   %ebp
  8019bd:	89 e5                	mov    %esp,%ebp
  8019bf:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8019c2:	ff 75 08             	pushl  0x8(%ebp)
  8019c5:	e8 c4 f9 ff ff       	call   80138e <strlen>
  8019ca:	83 c4 04             	add    $0x4,%esp
  8019cd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8019d0:	ff 75 0c             	pushl  0xc(%ebp)
  8019d3:	e8 b6 f9 ff ff       	call   80138e <strlen>
  8019d8:	83 c4 04             	add    $0x4,%esp
  8019db:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8019de:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8019e5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019ec:	eb 17                	jmp    801a05 <strcconcat+0x49>
		final[s] = str1[s] ;
  8019ee:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8019f4:	01 c2                	add    %eax,%edx
  8019f6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8019fc:	01 c8                	add    %ecx,%eax
  8019fe:	8a 00                	mov    (%eax),%al
  801a00:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801a02:	ff 45 fc             	incl   -0x4(%ebp)
  801a05:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a08:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801a0b:	7c e1                	jl     8019ee <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801a0d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801a14:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801a1b:	eb 1f                	jmp    801a3c <strcconcat+0x80>
		final[s++] = str2[i] ;
  801a1d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a20:	8d 50 01             	lea    0x1(%eax),%edx
  801a23:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801a26:	89 c2                	mov    %eax,%edx
  801a28:	8b 45 10             	mov    0x10(%ebp),%eax
  801a2b:	01 c2                	add    %eax,%edx
  801a2d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801a30:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a33:	01 c8                	add    %ecx,%eax
  801a35:	8a 00                	mov    (%eax),%al
  801a37:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801a39:	ff 45 f8             	incl   -0x8(%ebp)
  801a3c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a3f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a42:	7c d9                	jl     801a1d <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801a44:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a47:	8b 45 10             	mov    0x10(%ebp),%eax
  801a4a:	01 d0                	add    %edx,%eax
  801a4c:	c6 00 00             	movb   $0x0,(%eax)
}
  801a4f:	90                   	nop
  801a50:	c9                   	leave  
  801a51:	c3                   	ret    

00801a52 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a52:	55                   	push   %ebp
  801a53:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a55:	8b 45 14             	mov    0x14(%ebp),%eax
  801a58:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a5e:	8b 45 14             	mov    0x14(%ebp),%eax
  801a61:	8b 00                	mov    (%eax),%eax
  801a63:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a6a:	8b 45 10             	mov    0x10(%ebp),%eax
  801a6d:	01 d0                	add    %edx,%eax
  801a6f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a75:	eb 0c                	jmp    801a83 <strsplit+0x31>
			*string++ = 0;
  801a77:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7a:	8d 50 01             	lea    0x1(%eax),%edx
  801a7d:	89 55 08             	mov    %edx,0x8(%ebp)
  801a80:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a83:	8b 45 08             	mov    0x8(%ebp),%eax
  801a86:	8a 00                	mov    (%eax),%al
  801a88:	84 c0                	test   %al,%al
  801a8a:	74 18                	je     801aa4 <strsplit+0x52>
  801a8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8f:	8a 00                	mov    (%eax),%al
  801a91:	0f be c0             	movsbl %al,%eax
  801a94:	50                   	push   %eax
  801a95:	ff 75 0c             	pushl  0xc(%ebp)
  801a98:	e8 83 fa ff ff       	call   801520 <strchr>
  801a9d:	83 c4 08             	add    $0x8,%esp
  801aa0:	85 c0                	test   %eax,%eax
  801aa2:	75 d3                	jne    801a77 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801aa4:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa7:	8a 00                	mov    (%eax),%al
  801aa9:	84 c0                	test   %al,%al
  801aab:	74 5a                	je     801b07 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801aad:	8b 45 14             	mov    0x14(%ebp),%eax
  801ab0:	8b 00                	mov    (%eax),%eax
  801ab2:	83 f8 0f             	cmp    $0xf,%eax
  801ab5:	75 07                	jne    801abe <strsplit+0x6c>
		{
			return 0;
  801ab7:	b8 00 00 00 00       	mov    $0x0,%eax
  801abc:	eb 66                	jmp    801b24 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801abe:	8b 45 14             	mov    0x14(%ebp),%eax
  801ac1:	8b 00                	mov    (%eax),%eax
  801ac3:	8d 48 01             	lea    0x1(%eax),%ecx
  801ac6:	8b 55 14             	mov    0x14(%ebp),%edx
  801ac9:	89 0a                	mov    %ecx,(%edx)
  801acb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ad2:	8b 45 10             	mov    0x10(%ebp),%eax
  801ad5:	01 c2                	add    %eax,%edx
  801ad7:	8b 45 08             	mov    0x8(%ebp),%eax
  801ada:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801adc:	eb 03                	jmp    801ae1 <strsplit+0x8f>
			string++;
  801ade:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ae1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae4:	8a 00                	mov    (%eax),%al
  801ae6:	84 c0                	test   %al,%al
  801ae8:	74 8b                	je     801a75 <strsplit+0x23>
  801aea:	8b 45 08             	mov    0x8(%ebp),%eax
  801aed:	8a 00                	mov    (%eax),%al
  801aef:	0f be c0             	movsbl %al,%eax
  801af2:	50                   	push   %eax
  801af3:	ff 75 0c             	pushl  0xc(%ebp)
  801af6:	e8 25 fa ff ff       	call   801520 <strchr>
  801afb:	83 c4 08             	add    $0x8,%esp
  801afe:	85 c0                	test   %eax,%eax
  801b00:	74 dc                	je     801ade <strsplit+0x8c>
			string++;
	}
  801b02:	e9 6e ff ff ff       	jmp    801a75 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801b07:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801b08:	8b 45 14             	mov    0x14(%ebp),%eax
  801b0b:	8b 00                	mov    (%eax),%eax
  801b0d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b14:	8b 45 10             	mov    0x10(%ebp),%eax
  801b17:	01 d0                	add    %edx,%eax
  801b19:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801b1f:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801b24:	c9                   	leave  
  801b25:	c3                   	ret    

00801b26 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801b26:	55                   	push   %ebp
  801b27:	89 e5                	mov    %esp,%ebp
  801b29:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801b2c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b2f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801b32:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b39:	eb 4a                	jmp    801b85 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801b3b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b41:	01 c2                	add    %eax,%edx
  801b43:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b46:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b49:	01 c8                	add    %ecx,%eax
  801b4b:	8a 00                	mov    (%eax),%al
  801b4d:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b4f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b52:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b55:	01 d0                	add    %edx,%eax
  801b57:	8a 00                	mov    (%eax),%al
  801b59:	3c 40                	cmp    $0x40,%al
  801b5b:	7e 25                	jle    801b82 <str2lower+0x5c>
  801b5d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b60:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b63:	01 d0                	add    %edx,%eax
  801b65:	8a 00                	mov    (%eax),%al
  801b67:	3c 5a                	cmp    $0x5a,%al
  801b69:	7f 17                	jg     801b82 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b6b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b6e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b71:	01 d0                	add    %edx,%eax
  801b73:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b76:	8b 55 08             	mov    0x8(%ebp),%edx
  801b79:	01 ca                	add    %ecx,%edx
  801b7b:	8a 12                	mov    (%edx),%dl
  801b7d:	83 c2 20             	add    $0x20,%edx
  801b80:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b82:	ff 45 fc             	incl   -0x4(%ebp)
  801b85:	ff 75 0c             	pushl  0xc(%ebp)
  801b88:	e8 01 f8 ff ff       	call   80138e <strlen>
  801b8d:	83 c4 04             	add    $0x4,%esp
  801b90:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b93:	7f a6                	jg     801b3b <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b95:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b98:	c9                   	leave  
  801b99:	c3                   	ret    

00801b9a <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801b9a:	55                   	push   %ebp
  801b9b:	89 e5                	mov    %esp,%ebp
  801b9d:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801ba0:	a1 08 50 80 00       	mov    0x805008,%eax
  801ba5:	85 c0                	test   %eax,%eax
  801ba7:	74 2d                	je     801bd6 <uheap_init+0x3c>
	{
		buddy_init();
  801ba9:	e8 bc 11 00 00       	call   802d6a <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801bae:	e8 66 10 00 00       	call   802c19 <sys_get_uheap_strategy>
  801bb3:	a3 48 50 90 00       	mov    %eax,0x905048
		uheapPageAllocStart = USER_HEAP_START;
  801bb8:	c7 05 20 51 90 00 00 	movl   $0x80000000,0x905120
  801bbf:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801bc2:	c7 05 4c 50 90 00 00 	movl   $0x80000000,0x90504c
  801bc9:	00 00 80 
		__firstTimeFlag = 0;
  801bcc:	c7 05 08 50 80 00 00 	movl   $0x0,0x805008
  801bd3:	00 00 00 
	}
}
  801bd6:	90                   	nop
  801bd7:	c9                   	leave  
  801bd8:	c3                   	ret    

00801bd9 <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  801bd9:	55                   	push   %ebp
  801bda:	89 e5                	mov    %esp,%ebp
  801bdc:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  801bdf:	83 ec 0c             	sub    $0xc,%esp
  801be2:	68 00 10 00 00       	push   $0x1000
  801be7:	e8 67 00 00 00       	call   801c53 <malloc>
  801bec:	83 c4 10             	add    $0x10,%esp
  801bef:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  801bf2:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801bf6:	75 07                	jne    801bff <create_buddy_space+0x26>
  801bf8:	b8 00 00 00 00       	mov    $0x0,%eax
  801bfd:	eb 1f                	jmp    801c1e <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801bff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c02:	05 00 00 00 80       	add    $0x80000000,%eax
  801c07:	c1 e8 0c             	shr    $0xc,%eax
  801c0a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  801c0d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c10:	c7 04 85 40 50 88 00 	movl   $0x3,0x885040(,%eax,4)
  801c17:	03 00 00 00 
	return va;
  801c1b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801c1e:	c9                   	leave  
  801c1f:	c3                   	ret    

00801c20 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  801c20:	55                   	push   %ebp
  801c21:	89 e5                	mov    %esp,%ebp
  801c23:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801c26:	8b 45 08             	mov    0x8(%ebp),%eax
  801c29:	05 00 00 00 80       	add    $0x80000000,%eax
  801c2e:	c1 e8 0c             	shr    $0xc,%eax
  801c31:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  801c34:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c37:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801c3e:	01 00 00 00 
	free(va);
  801c42:	83 ec 0c             	sub    $0xc,%esp
  801c45:	ff 75 08             	pushl  0x8(%ebp)
  801c48:	e8 c2 01 00 00       	call   801e0f <free>
  801c4d:	83 c4 10             	add    $0x10,%esp

}
  801c50:	90                   	nop
  801c51:	c9                   	leave  
  801c52:	c3                   	ret    

00801c53 <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  801c53:	55                   	push   %ebp
  801c54:	89 e5                	mov    %esp,%ebp
  801c56:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c59:	e8 3c ff ff ff       	call   801b9a <uheap_init>
	if (size == 0) return NULL ;
  801c5e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c62:	75 0a                	jne    801c6e <malloc+0x1b>
  801c64:	b8 00 00 00 00       	mov    $0x0,%eax
  801c69:	e9 9f 01 00 00       	jmp    801e0d <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801c6e:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801c75:	77 13                	ja     801c8a <malloc+0x37>
  801c77:	83 ec 0c             	sub    $0xc,%esp
  801c7a:	ff 75 08             	pushl  0x8(%ebp)
  801c7d:	e8 a3 11 00 00       	call   802e25 <alloc_block>
  801c82:	83 c4 10             	add    $0x10,%esp
  801c85:	e9 83 01 00 00       	jmp    801e0d <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  801c8a:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  801c91:	8b 55 08             	mov    0x8(%ebp),%edx
  801c94:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801c97:	01 d0                	add    %edx,%eax
  801c99:	48                   	dec    %eax
  801c9a:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801c9d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ca0:	ba 00 00 00 00       	mov    $0x0,%edx
  801ca5:	f7 75 e4             	divl   -0x1c(%ebp)
  801ca8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cab:	29 d0                	sub    %edx,%eax
  801cad:	c1 e8 0c             	shr    $0xc,%eax
  801cb0:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  801cb3:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801cb8:	05 00 00 00 80       	add    $0x80000000,%eax
  801cbd:	c1 e8 0c             	shr    $0xc,%eax
  801cc0:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  801cc3:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  801cca:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  801cd1:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  801cd8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  801cdf:	eb 64                	jmp    801d45 <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  801ce1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ce4:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801ceb:	83 f8 02             	cmp    $0x2,%eax
  801cee:	75 48                	jne    801d38 <malloc+0xe5>
			if (areaSize[i] ==needed) {
  801cf0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cf3:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801cfa:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801cfd:	75 08                	jne    801d07 <malloc+0xb4>
				start=i;
  801cff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d02:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  801d05:	eb 46                	jmp    801d4d <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  801d07:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d0a:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801d11:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801d14:	76 22                	jbe    801d38 <malloc+0xe5>
  801d16:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d19:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801d20:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801d23:	76 13                	jbe    801d38 <malloc+0xe5>
				worstIndex = i;
  801d25:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d28:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  801d2b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d2e:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801d35:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  801d38:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d3b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801d42:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  801d45:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d48:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  801d4b:	72 94                	jb     801ce1 <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  801d4d:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801d51:	75 36                	jne    801d89 <malloc+0x136>
  801d53:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801d57:	74 30                	je     801d89 <malloc+0x136>
		start = worstIndex;
  801d59:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d5c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  801d5f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d62:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d65:	01 c2                	add    %eax,%edx
  801d67:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d6a:	2b 45 dc             	sub    -0x24(%ebp),%eax
  801d6d:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  801d74:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d77:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d7a:	01 d0                	add    %edx,%eax
  801d7c:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801d83:	02 00 00 00 
  801d87:	eb 43                	jmp    801dcc <malloc+0x179>

	else if (start ==NO_AREA){
  801d89:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801d8d:	75 3d                	jne    801dcc <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  801d8f:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801d94:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801d99:	29 c2                	sub    %eax,%edx
  801d9b:	89 d0                	mov    %edx,%eax
  801d9d:	c1 e8 0c             	shr    $0xc,%eax
  801da0:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  801da3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801da6:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801da9:	76 07                	jbe    801db2 <malloc+0x15f>
  801dab:	b8 00 00 00 00       	mov    $0x0,%eax
  801db0:	eb 5b                	jmp    801e0d <malloc+0x1ba>

		start=usedPages;
  801db2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801db5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  801db8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801dbb:	c1 e0 0c             	shl    $0xc,%eax
  801dbe:	89 c2                	mov    %eax,%edx
  801dc0:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801dc5:	01 d0                	add    %edx,%eax
  801dc7:	a3 4c 50 90 00       	mov    %eax,0x90504c

	areaSize[start]= needed;
  801dcc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dcf:	8b 55 dc             	mov    -0x24(%ebp),%edx
  801dd2:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[start]= AREA_USED;
  801dd9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ddc:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801de3:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  801de7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dea:	05 00 00 08 00       	add    $0x80000,%eax
  801def:	c1 e0 0c             	shl    $0xc,%eax
  801df2:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  801df5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801df8:	c1 e0 0c             	shl    $0xc,%eax
  801dfb:	83 ec 08             	sub    $0x8,%esp
  801dfe:	50                   	push   %eax
  801dff:	ff 75 d0             	pushl  -0x30(%ebp)
  801e02:	e8 47 0f 00 00       	call   802d4e <sys_allocate_user_mem>
  801e07:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  801e0a:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  801e0d:	c9                   	leave  
  801e0e:	c3                   	ret    

00801e0f <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  801e0f:	55                   	push   %ebp
  801e10:	89 e5                	mov    %esp,%ebp
  801e12:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801e15:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801e19:	0f 84 ea 01 00 00    	je     802009 <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  801e1f:	8b 45 08             	mov    0x8(%ebp),%eax
  801e22:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  801e25:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e28:	85 c0                	test   %eax,%eax
  801e2a:	79 0a                	jns    801e36 <free+0x27>
  801e2c:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801e31:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801e34:	72 17                	jb     801e4d <free+0x3e>
  801e36:	83 ec 04             	sub    $0x4,%esp
  801e39:	68 48 41 80 00       	push   $0x804148
  801e3e:	68 86 00 00 00       	push   $0x86
  801e43:	68 5f 41 80 00       	push   $0x80415f
  801e48:	e8 9a eb ff ff       	call   8009e7 <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  801e4d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e50:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801e53:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e56:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801e5b:	05 00 00 00 80       	add    $0x80000000,%eax
  801e60:	c1 e8 0c             	shr    $0xc,%eax
  801e63:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  801e66:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e69:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801e70:	83 f8 03             	cmp    $0x3,%eax
  801e73:	75 13                	jne    801e88 <free+0x79>
		free_block(virtual_address);
  801e75:	83 ec 0c             	sub    $0xc,%esp
  801e78:	ff 75 08             	pushl  0x8(%ebp)
  801e7b:	e8 0b 13 00 00       	call   80318b <free_block>
  801e80:	83 c4 10             	add    $0x10,%esp
		return;}
  801e83:	e9 82 01 00 00       	jmp    80200a <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  801e88:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e8b:	25 ff 0f 00 00       	and    $0xfff,%eax
  801e90:	85 c0                	test   %eax,%eax
  801e92:	75 0f                	jne    801ea3 <free+0x94>
  801e94:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e97:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801e9e:	83 f8 01             	cmp    $0x1,%eax
  801ea1:	74 17                	je     801eba <free+0xab>
  801ea3:	83 ec 04             	sub    $0x4,%esp
  801ea6:	68 48 41 80 00       	push   $0x804148
  801eab:	68 8e 00 00 00       	push   $0x8e
  801eb0:	68 5f 41 80 00       	push   $0x80415f
  801eb5:	e8 2d eb ff ff       	call   8009e7 <_panic>

	uint32 n =areaSize[index];
  801eba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ebd:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801ec4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  801ec7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eca:	c1 e0 0c             	shl    $0xc,%eax
  801ecd:	83 ec 08             	sub    $0x8,%esp
  801ed0:	50                   	push   %eax
  801ed1:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ed4:	e8 59 0e 00 00       	call   802d32 <sys_free_user_mem>
  801ed9:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  801edc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801edf:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801ee6:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  801eea:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801eef:	05 00 00 00 80       	add    $0x80000000,%eax
  801ef4:	c1 e8 0c             	shr    $0xc,%eax
  801ef7:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  801efa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801efd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f00:	01 d0                	add    %edx,%eax
  801f02:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  801f05:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f08:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801f0b:	73 45                	jae    801f52 <free+0x143>
  801f0d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f10:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801f17:	83 f8 02             	cmp    $0x2,%eax
  801f1a:	75 36                	jne    801f52 <free+0x143>
		n +=areaSize[next];
  801f1c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f1f:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f26:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  801f29:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f2c:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801f33:	00 00 00 00 
		areaState[next] =AREA_NONE;
  801f37:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f3a:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801f41:	00 00 00 00 
		areaSize[index] =n;}
  801f45:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f48:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801f4b:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)

	uint32 prev =NO_AREA;
  801f52:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  801f59:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  801f60:	eb 13                	jmp    801f75 <free+0x166>
		prev =i;
  801f62:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f65:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  801f68:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f6b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f72:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  801f75:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f78:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801f7b:	72 e5                	jb     801f62 <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  801f7d:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  801f81:	74 4b                	je     801fce <free+0x1bf>
  801f83:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f86:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801f8d:	83 f8 02             	cmp    $0x2,%eax
  801f90:	75 3c                	jne    801fce <free+0x1bf>
		n +=areaSize[prev];
  801f92:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f95:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f9c:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  801f9f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fa2:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801fa9:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801fad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fb0:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801fb7:	00 00 00 00 
		areaSize[prev] =n;
  801fbb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fbe:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801fc1:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		index = prev;}
  801fc8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fcb:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  801fce:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801fd1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fd4:	01 d0                	add    %edx,%eax
  801fd6:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801fd9:	75 2f                	jne    80200a <free+0x1fb>
		areaSize[index] =0;
  801fdb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fde:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801fe5:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801fe9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fec:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801ff3:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  801ff7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ffa:	05 00 00 08 00       	add    $0x80000,%eax
  801fff:	c1 e0 0c             	shl    $0xc,%eax
  802002:	a3 4c 50 90 00       	mov    %eax,0x90504c
  802007:	eb 01                	jmp    80200a <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  802009:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  80200a:	c9                   	leave  
  80200b:	c3                   	ret    

0080200c <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  80200c:	55                   	push   %ebp
  80200d:	89 e5                	mov    %esp,%ebp
  80200f:	83 ec 58             	sub    $0x58,%esp
  802012:	8b 45 10             	mov    0x10(%ebp),%eax
  802015:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802018:	e8 7d fb ff ff       	call   801b9a <uheap_init>
	if (size == 0) return NULL ;
  80201d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802021:	75 0a                	jne    80202d <smalloc+0x21>
  802023:	b8 00 00 00 00       	mov    $0x0,%eax
  802028:	e9 e4 02 00 00       	jmp    802311 <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  80202d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802031:	75 0a                	jne    80203d <smalloc+0x31>
  802033:	b8 00 00 00 00       	mov    $0x0,%eax
  802038:	e9 d4 02 00 00       	jmp    802311 <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  80203d:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  802044:	8b 55 0c             	mov    0xc(%ebp),%edx
  802047:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80204a:	01 d0                	add    %edx,%eax
  80204c:	48                   	dec    %eax
  80204d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  802050:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802053:	ba 00 00 00 00       	mov    $0x0,%edx
  802058:	f7 75 d8             	divl   -0x28(%ebp)
  80205b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80205e:	29 d0                	sub    %edx,%eax
  802060:	c1 e8 0c             	shr    $0xc,%eax
  802063:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802066:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80206b:	05 00 00 00 80       	add    $0x80000000,%eax
  802070:	c1 e8 0c             	shr    $0xc,%eax
  802073:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  802076:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  80207d:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  802084:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  80208b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  802092:	eb 64                	jmp    8020f8 <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  802094:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802097:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80209e:	83 f8 02             	cmp    $0x2,%eax
  8020a1:	75 48                	jne    8020eb <smalloc+0xdf>
		if (areaSize[i] == need){
  8020a3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020a6:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8020ad:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8020b0:	75 08                	jne    8020ba <smalloc+0xae>
		 bgin = i;
  8020b2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020b5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  8020b8:	eb 46                	jmp    802100 <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  8020ba:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020bd:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8020c4:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8020c7:	76 22                	jbe    8020eb <smalloc+0xdf>
  8020c9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020cc:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8020d3:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8020d6:	76 13                	jbe    8020eb <smalloc+0xdf>
				gindex=i;
  8020d8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020db:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  8020de:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020e1:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8020e8:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  8020eb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020ee:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8020f5:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  8020f8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020fb:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8020fe:	72 94                	jb     802094 <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  802100:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802104:	75 36                	jne    80213c <smalloc+0x130>
  802106:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  80210a:	74 30                	je     80213c <smalloc+0x130>
		bgin = gindex;
  80210c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80210f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  802112:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802115:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802118:	01 c2                	add    %eax,%edx
  80211a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80211d:	2b 45 d0             	sub    -0x30(%ebp),%eax
  802120:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  802127:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80212a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80212d:	01 d0                	add    %edx,%eax
  80212f:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802136:	02 00 00 00 
  80213a:	eb 46                	jmp    802182 <smalloc+0x176>
	else if (bgin==NO_AREA) {
  80213c:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802140:	75 40                	jne    802182 <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  802142:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802147:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80214c:	29 c2                	sub    %eax,%edx
  80214e:	89 d0                	mov    %edx,%eax
  802150:	c1 e8 0c             	shr    $0xc,%eax
  802153:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  802156:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802159:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80215c:	76 0a                	jbe    802168 <smalloc+0x15c>
  80215e:	b8 00 00 00 00       	mov    $0x0,%eax
  802163:	e9 a9 01 00 00       	jmp    802311 <smalloc+0x305>
	bgin = uPag;
  802168:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80216b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  80216e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802171:	c1 e0 0c             	shl    $0xc,%eax
  802174:	89 c2                	mov    %eax,%edx
  802176:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80217b:	01 d0                	add    %edx,%eax
  80217d:	a3 4c 50 90 00       	mov    %eax,0x90504c
}
	areaSize[bgin]=need;
  802182:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802185:	8b 55 d0             	mov    -0x30(%ebp),%edx
  802188:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin]=AREA_USED;
  80218f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802192:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  802199:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  80219d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021a0:	05 00 00 08 00       	add    $0x80000,%eax
  8021a5:	c1 e0 0c             	shl    $0xc,%eax
  8021a8:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  8021ab:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8021ae:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  8021b2:	52                   	push   %edx
  8021b3:	50                   	push   %eax
  8021b4:	ff 75 0c             	pushl  0xc(%ebp)
  8021b7:	ff 75 08             	pushl  0x8(%ebp)
  8021ba:	e8 2f 08 00 00       	call   8029ee <sys_create_shared_object>
  8021bf:	83 c4 10             	add    $0x10,%esp
  8021c2:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  8021c5:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8021c9:	0f 89 3f 01 00 00    	jns    80230e <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  8021cf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021d2:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8021d9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  8021dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021df:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8021e6:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8021ea:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8021ef:	05 00 00 00 80       	add    $0x80000000,%eax
  8021f4:	c1 e8 0c             	shr    $0xc,%eax
  8021f7:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  8021fa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8021fd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802200:	01 d0                	add    %edx,%eax
  802202:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  802205:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802208:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80220b:	73 45                	jae    802252 <smalloc+0x246>
  80220d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802210:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802217:	83 f8 02             	cmp    $0x2,%eax
  80221a:	75 36                	jne    802252 <smalloc+0x246>
				n +=areaSize[next];
  80221c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80221f:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802226:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  802229:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80222c:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802233:	00 00 00 00 
				areaState[next] = AREA_NONE;
  802237:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80223a:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802241:	00 00 00 00 
                areaSize[bgin] = n; }
  802245:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802248:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80224b:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			    uint32 pre = NO_AREA;
  802252:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  802259:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  802260:	eb 13                	jmp    802275 <smalloc+0x269>
				pre = scann;
  802262:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802265:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  802268:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80226b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802272:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  802275:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802278:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80227b:	72 e5                	jb     802262 <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  80227d:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  802281:	74 4b                	je     8022ce <smalloc+0x2c2>
  802283:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802286:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80228d:	83 f8 02             	cmp    $0x2,%eax
  802290:	75 3c                	jne    8022ce <smalloc+0x2c2>
				n+=areaSize[pre];
  802292:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802295:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80229c:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  80229f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022a2:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8022a9:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  8022ad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022b0:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8022b7:	00 00 00 00 
				areaSize[pre] = n;
  8022bb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022be:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8022c1:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
				bgin = pre;
  8022c8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022cb:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  8022ce:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8022d1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8022d4:	01 d0                	add    %edx,%eax
  8022d6:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8022d9:	75 2c                	jne    802307 <smalloc+0x2fb>
				areaSize[bgin]= 0;
  8022db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022de:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8022e5:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  8022e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022ec:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8022f3:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  8022f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022fa:	05 00 00 08 00       	add    $0x80000,%eax
  8022ff:	c1 e0 0c             	shl    $0xc,%eax
  802302:	a3 4c 50 90 00       	mov    %eax,0x90504c
			return NULL; }
  802307:	b8 00 00 00 00       	mov    $0x0,%eax
  80230c:	eb 03                	jmp    802311 <smalloc+0x305>
	return (void*)address;
  80230e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  802311:	c9                   	leave  
  802312:	c3                   	ret    

00802313 <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  802313:	55                   	push   %ebp
  802314:	89 e5                	mov    %esp,%ebp
  802316:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802319:	e8 7c f8 ff ff       	call   801b9a <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  80231e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802322:	75 0a                	jne    80232e <sget+0x1b>
  802324:	b8 00 00 00 00       	mov    $0x0,%eax
  802329:	e9 08 03 00 00       	jmp    802636 <sget+0x323>
	int size = 0;
  80232e:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802335:	8b 45 08             	mov    0x8(%ebp),%eax
  802338:	83 ec 04             	sub    $0x4,%esp
  80233b:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  80233e:	52                   	push   %edx
  80233f:	ff 75 0c             	pushl  0xc(%ebp)
  802342:	50                   	push   %eax
  802343:	e8 d0 06 00 00       	call   802a18 <sys_get_share_info>
  802348:	83 c4 10             	add    $0x10,%esp
  80234b:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  80234e:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  802352:	78 07                	js     80235b <sget+0x48>
  802354:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  802357:	85 c0                	test   %eax,%eax
  802359:	7f 0a                	jg     802365 <sget+0x52>
  80235b:	b8 00 00 00 00       	mov    $0x0,%eax
  802360:	e9 d1 02 00 00       	jmp    802636 <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  802365:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  80236c:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  80236f:	89 c2                	mov    %eax,%edx
  802371:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802374:	01 d0                	add    %edx,%eax
  802376:	48                   	dec    %eax
  802377:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80237a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80237d:	ba 00 00 00 00       	mov    $0x0,%edx
  802382:	f7 75 d4             	divl   -0x2c(%ebp)
  802385:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802388:	29 d0                	sub    %edx,%eax
  80238a:	c1 e8 0c             	shr    $0xc,%eax
  80238d:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802390:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802395:	05 00 00 00 80       	add    $0x80000000,%eax
  80239a:	c1 e8 0c             	shr    $0xc,%eax
  80239d:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  8023a0:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  8023a7:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  8023ae:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  8023b5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  8023bc:	eb 64                	jmp    802422 <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  8023be:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023c1:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8023c8:	83 f8 02             	cmp    $0x2,%eax
  8023cb:	75 48                	jne    802415 <sget+0x102>
		if (areaSize[i]==need) {
  8023cd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023d0:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8023d7:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8023da:	75 08                	jne    8023e4 <sget+0xd1>
			bgin =i;
  8023dc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023df:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  8023e2:	eb 46                	jmp    80242a <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  8023e4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023e7:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8023ee:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8023f1:	76 22                	jbe    802415 <sget+0x102>
  8023f3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023f6:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8023fd:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802400:	76 13                	jbe    802415 <sget+0x102>
			gindex = i;
  802402:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802405:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  802408:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80240b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802412:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  802415:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802418:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80241f:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  802422:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802425:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802428:	72 94                	jb     8023be <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  80242a:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80242e:	75 36                	jne    802466 <sget+0x153>
  802430:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  802434:	74 30                	je     802466 <sget+0x153>
	 bgin = gindex;
  802436:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802439:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  80243c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80243f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802442:	01 c2                	add    %eax,%edx
  802444:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802447:	2b 45 cc             	sub    -0x34(%ebp),%eax
  80244a:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  802451:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802454:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802457:	01 d0                	add    %edx,%eax
  802459:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802460:	02 00 00 00 
  802464:	eb 46                	jmp    8024ac <sget+0x199>
  802466:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80246a:	75 40                	jne    8024ac <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  80246c:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802471:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802476:	29 c2                	sub    %eax,%edx
  802478:	89 d0                	mov    %edx,%eax
  80247a:	c1 e8 0c             	shr    $0xc,%eax
  80247d:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  802480:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802483:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  802486:	76 0a                	jbe    802492 <sget+0x17f>
  802488:	b8 00 00 00 00       	mov    $0x0,%eax
  80248d:	e9 a4 01 00 00       	jmp    802636 <sget+0x323>
		bgin = usPag;
  802492:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802495:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  802498:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80249b:	c1 e0 0c             	shl    $0xc,%eax
  80249e:	89 c2                	mov    %eax,%edx
  8024a0:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8024a5:	01 d0                	add    %edx,%eax
  8024a7:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
	areaSize[bgin] = need;
  8024ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024af:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8024b2:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin] = AREA_USED;
  8024b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024bc:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  8024c3:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  8024c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024ca:	05 00 00 08 00       	add    $0x80000,%eax
  8024cf:	c1 e0 0c             	shl    $0xc,%eax
  8024d2:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  8024d5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8024d8:	83 ec 08             	sub    $0x8,%esp
  8024db:	50                   	push   %eax
  8024dc:	ff 75 d8             	pushl  -0x28(%ebp)
  8024df:	e8 52 05 00 00       	call   802a36 <sys_get_shared_object>
  8024e4:	83 c4 10             	add    $0x10,%esp
  8024e7:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  8024ea:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8024ee:	0f 89 3f 01 00 00    	jns    802633 <sget+0x320>
		uint32 n = areaSize[bgin];
  8024f4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024f7:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8024fe:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  802501:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802504:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  80250b:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  80250f:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802514:	05 00 00 00 80       	add    $0x80000000,%eax
  802519:	c1 e8 0c             	shr    $0xc,%eax
  80251c:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  80251f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802522:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802525:	01 d0                	add    %edx,%eax
  802527:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  80252a:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80252d:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802530:	73 45                	jae    802577 <sget+0x264>
  802532:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802535:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80253c:	83 f8 02             	cmp    $0x2,%eax
  80253f:	75 36                	jne    802577 <sget+0x264>
		n += areaSize[next];
  802541:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802544:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80254b:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  80254e:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802551:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802558:	00 00 00 00 
			areaState[next] = AREA_NONE;
  80255c:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80255f:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802566:	00 00 00 00 
			areaSize[bgin] = n;}
  80256a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80256d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802570:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		uint32 pre = NO_AREA;
  802577:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  80257e:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  802585:	eb 13                	jmp    80259a <sget+0x287>
			 pre=scann;
  802587:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80258a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  80258d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802590:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802597:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  80259a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80259d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8025a0:	72 e5                	jb     802587 <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  8025a2:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  8025a6:	74 4b                	je     8025f3 <sget+0x2e0>
  8025a8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025ab:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8025b2:	83 f8 02             	cmp    $0x2,%eax
  8025b5:	75 3c                	jne    8025f3 <sget+0x2e0>
			n += areaSize[pre];
  8025b7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025ba:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8025c1:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  8025c4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025c7:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8025ce:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  8025d2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025d5:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8025dc:	00 00 00 00 
			areaSize[pre]=n;
  8025e0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025e3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8025e6:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			bgin = pre;}
  8025ed:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025f0:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  8025f3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8025f6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8025f9:	01 d0                	add    %edx,%eax
  8025fb:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8025fe:	75 2c                	jne    80262c <sget+0x319>
			areaSize[bgin] = 0;
  802600:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802603:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  80260a:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  80260e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802611:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802618:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  80261c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80261f:	05 00 00 08 00       	add    $0x80000,%eax
  802624:	c1 e0 0c             	shl    $0xc,%eax
  802627:	a3 4c 50 90 00       	mov    %eax,0x90504c
		return NULL;
  80262c:	b8 00 00 00 00       	mov    $0x0,%eax
  802631:	eb 03                	jmp    802636 <sget+0x323>
	}
	    return (void*)address;
  802633:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  802636:	c9                   	leave  
  802637:	c3                   	ret    

00802638 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802638:	55                   	push   %ebp
  802639:	89 e5                	mov    %esp,%ebp
  80263b:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  80263e:	8b 45 08             	mov    0x8(%ebp),%eax
  802641:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  802644:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802647:	85 c0                	test   %eax,%eax
  802649:	79 16                	jns    802661 <sfree+0x29>
  80264b:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802650:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  802653:	73 0c                	jae    802661 <sfree+0x29>
  802655:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802658:	25 ff 0f 00 00       	and    $0xfff,%eax
  80265d:	85 c0                	test   %eax,%eax
  80265f:	74 17                	je     802678 <sfree+0x40>
  802661:	83 ec 04             	sub    $0x4,%esp
  802664:	68 6b 41 80 00       	push   $0x80416b
  802669:	68 4e 01 00 00       	push   $0x14e
  80266e:	68 5f 41 80 00       	push   $0x80415f
  802673:	e8 6f e3 ff ff       	call   8009e7 <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  802678:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80267b:	05 00 00 00 80       	add    $0x80000000,%eax
  802680:	c1 e8 0c             	shr    $0xc,%eax
  802683:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  802686:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802689:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802690:	83 f8 01             	cmp    $0x1,%eax
  802693:	74 17                	je     8026ac <sfree+0x74>
  802695:	83 ec 04             	sub    $0x4,%esp
  802698:	68 6b 41 80 00       	push   $0x80416b
  80269d:	68 50 01 00 00       	push   $0x150
  8026a2:	68 5f 41 80 00       	push   $0x80415f
  8026a7:	e8 3b e3 ff ff       	call   8009e7 <_panic>
	sys_delete_shared_object(0, virtual_address);
  8026ac:	83 ec 08             	sub    $0x8,%esp
  8026af:	ff 75 08             	pushl  0x8(%ebp)
  8026b2:	6a 00                	push   $0x0
  8026b4:	e8 9a 03 00 00       	call   802a53 <sys_delete_shared_object>
  8026b9:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  8026bc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026bf:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8026c6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  8026c9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026cc:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8026d3:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8026d7:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8026dc:	05 00 00 00 80       	add    $0x80000000,%eax
  8026e1:	c1 e8 0c             	shr    $0xc,%eax
  8026e4:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  8026e7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026ed:	01 d0                	add    %edx,%eax
  8026ef:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  8026f2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8026f5:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8026f8:	73 45                	jae    80273f <sfree+0x107>
  8026fa:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8026fd:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802704:	83 f8 02             	cmp    $0x2,%eax
  802707:	75 36                	jne    80273f <sfree+0x107>
			n += areaSize[next];
  802709:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80270c:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802713:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  802716:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802719:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802720:	00 00 00 00 
			areaState[next] = AREA_NONE;
  802724:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802727:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80272e:	00 00 00 00 
			areaSize[start] = n;
  802732:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802735:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802738:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  80273f:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  802746:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  80274d:	eb 13                	jmp    802762 <sfree+0x12a>
		prev = k;
  80274f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802752:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  802755:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802758:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80275f:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  802762:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802765:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802768:	72 e5                	jb     80274f <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  80276a:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  80276e:	74 4b                	je     8027bb <sfree+0x183>
  802770:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802773:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80277a:	83 f8 02             	cmp    $0x2,%eax
  80277d:	75 3c                	jne    8027bb <sfree+0x183>
		n += areaSize[prev];
  80277f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802782:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802789:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  80278c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80278f:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802796:	00 00 00 00 
		areaState[start] = AREA_NONE;
  80279a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80279d:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8027a4:	00 00 00 00 
		areaSize[prev] = n;
  8027a8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027ab:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8027ae:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		start = prev;
  8027b5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027b8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  8027bb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027c1:	01 d0                	add    %edx,%eax
  8027c3:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8027c6:	75 2c                	jne    8027f4 <sfree+0x1bc>
		areaSize[start] = 0;
  8027c8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027cb:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8027d2:	00 00 00 00 
		areaState[start] = AREA_NONE;
  8027d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027d9:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8027e0:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  8027e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027e7:	05 00 00 08 00       	add    $0x80000,%eax
  8027ec:	c1 e0 0c             	shl    $0xc,%eax
  8027ef:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
}
  8027f4:	90                   	nop
  8027f5:	c9                   	leave  
  8027f6:	c3                   	ret    

008027f7 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8027f7:	55                   	push   %ebp
  8027f8:	89 e5                	mov    %esp,%ebp
  8027fa:	57                   	push   %edi
  8027fb:	56                   	push   %esi
  8027fc:	53                   	push   %ebx
  8027fd:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802800:	8b 45 08             	mov    0x8(%ebp),%eax
  802803:	8b 55 0c             	mov    0xc(%ebp),%edx
  802806:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802809:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80280c:	8b 7d 18             	mov    0x18(%ebp),%edi
  80280f:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802812:	cd 30                	int    $0x30
  802814:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802817:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80281a:	83 c4 10             	add    $0x10,%esp
  80281d:	5b                   	pop    %ebx
  80281e:	5e                   	pop    %esi
  80281f:	5f                   	pop    %edi
  802820:	5d                   	pop    %ebp
  802821:	c3                   	ret    

00802822 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802822:	55                   	push   %ebp
  802823:	89 e5                	mov    %esp,%ebp
  802825:	83 ec 04             	sub    $0x4,%esp
  802828:	8b 45 10             	mov    0x10(%ebp),%eax
  80282b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80282e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802831:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802835:	8b 45 08             	mov    0x8(%ebp),%eax
  802838:	6a 00                	push   $0x0
  80283a:	51                   	push   %ecx
  80283b:	52                   	push   %edx
  80283c:	ff 75 0c             	pushl  0xc(%ebp)
  80283f:	50                   	push   %eax
  802840:	6a 00                	push   $0x0
  802842:	e8 b0 ff ff ff       	call   8027f7 <syscall>
  802847:	83 c4 18             	add    $0x18,%esp
}
  80284a:	90                   	nop
  80284b:	c9                   	leave  
  80284c:	c3                   	ret    

0080284d <sys_cgetc>:

int
sys_cgetc(void)
{
  80284d:	55                   	push   %ebp
  80284e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802850:	6a 00                	push   $0x0
  802852:	6a 00                	push   $0x0
  802854:	6a 00                	push   $0x0
  802856:	6a 00                	push   $0x0
  802858:	6a 00                	push   $0x0
  80285a:	6a 02                	push   $0x2
  80285c:	e8 96 ff ff ff       	call   8027f7 <syscall>
  802861:	83 c4 18             	add    $0x18,%esp
}
  802864:	c9                   	leave  
  802865:	c3                   	ret    

00802866 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802866:	55                   	push   %ebp
  802867:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802869:	6a 00                	push   $0x0
  80286b:	6a 00                	push   $0x0
  80286d:	6a 00                	push   $0x0
  80286f:	6a 00                	push   $0x0
  802871:	6a 00                	push   $0x0
  802873:	6a 03                	push   $0x3
  802875:	e8 7d ff ff ff       	call   8027f7 <syscall>
  80287a:	83 c4 18             	add    $0x18,%esp
}
  80287d:	90                   	nop
  80287e:	c9                   	leave  
  80287f:	c3                   	ret    

00802880 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802880:	55                   	push   %ebp
  802881:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802883:	6a 00                	push   $0x0
  802885:	6a 00                	push   $0x0
  802887:	6a 00                	push   $0x0
  802889:	6a 00                	push   $0x0
  80288b:	6a 00                	push   $0x0
  80288d:	6a 04                	push   $0x4
  80288f:	e8 63 ff ff ff       	call   8027f7 <syscall>
  802894:	83 c4 18             	add    $0x18,%esp
}
  802897:	90                   	nop
  802898:	c9                   	leave  
  802899:	c3                   	ret    

0080289a <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80289a:	55                   	push   %ebp
  80289b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80289d:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a3:	6a 00                	push   $0x0
  8028a5:	6a 00                	push   $0x0
  8028a7:	6a 00                	push   $0x0
  8028a9:	52                   	push   %edx
  8028aa:	50                   	push   %eax
  8028ab:	6a 08                	push   $0x8
  8028ad:	e8 45 ff ff ff       	call   8027f7 <syscall>
  8028b2:	83 c4 18             	add    $0x18,%esp
}
  8028b5:	c9                   	leave  
  8028b6:	c3                   	ret    

008028b7 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8028b7:	55                   	push   %ebp
  8028b8:	89 e5                	mov    %esp,%ebp
  8028ba:	56                   	push   %esi
  8028bb:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8028bc:	8b 75 18             	mov    0x18(%ebp),%esi
  8028bf:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8028c2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8028c5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8028cb:	56                   	push   %esi
  8028cc:	53                   	push   %ebx
  8028cd:	51                   	push   %ecx
  8028ce:	52                   	push   %edx
  8028cf:	50                   	push   %eax
  8028d0:	6a 09                	push   $0x9
  8028d2:	e8 20 ff ff ff       	call   8027f7 <syscall>
  8028d7:	83 c4 18             	add    $0x18,%esp
}
  8028da:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8028dd:	5b                   	pop    %ebx
  8028de:	5e                   	pop    %esi
  8028df:	5d                   	pop    %ebp
  8028e0:	c3                   	ret    

008028e1 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8028e1:	55                   	push   %ebp
  8028e2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8028e4:	6a 00                	push   $0x0
  8028e6:	6a 00                	push   $0x0
  8028e8:	6a 00                	push   $0x0
  8028ea:	6a 00                	push   $0x0
  8028ec:	ff 75 08             	pushl  0x8(%ebp)
  8028ef:	6a 0a                	push   $0xa
  8028f1:	e8 01 ff ff ff       	call   8027f7 <syscall>
  8028f6:	83 c4 18             	add    $0x18,%esp
}
  8028f9:	c9                   	leave  
  8028fa:	c3                   	ret    

008028fb <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8028fb:	55                   	push   %ebp
  8028fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8028fe:	6a 00                	push   $0x0
  802900:	6a 00                	push   $0x0
  802902:	6a 00                	push   $0x0
  802904:	ff 75 0c             	pushl  0xc(%ebp)
  802907:	ff 75 08             	pushl  0x8(%ebp)
  80290a:	6a 0b                	push   $0xb
  80290c:	e8 e6 fe ff ff       	call   8027f7 <syscall>
  802911:	83 c4 18             	add    $0x18,%esp
}
  802914:	c9                   	leave  
  802915:	c3                   	ret    

00802916 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802916:	55                   	push   %ebp
  802917:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802919:	6a 00                	push   $0x0
  80291b:	6a 00                	push   $0x0
  80291d:	6a 00                	push   $0x0
  80291f:	6a 00                	push   $0x0
  802921:	6a 00                	push   $0x0
  802923:	6a 0c                	push   $0xc
  802925:	e8 cd fe ff ff       	call   8027f7 <syscall>
  80292a:	83 c4 18             	add    $0x18,%esp
}
  80292d:	c9                   	leave  
  80292e:	c3                   	ret    

0080292f <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80292f:	55                   	push   %ebp
  802930:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802932:	6a 00                	push   $0x0
  802934:	6a 00                	push   $0x0
  802936:	6a 00                	push   $0x0
  802938:	6a 00                	push   $0x0
  80293a:	6a 00                	push   $0x0
  80293c:	6a 0d                	push   $0xd
  80293e:	e8 b4 fe ff ff       	call   8027f7 <syscall>
  802943:	83 c4 18             	add    $0x18,%esp
}
  802946:	c9                   	leave  
  802947:	c3                   	ret    

00802948 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802948:	55                   	push   %ebp
  802949:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80294b:	6a 00                	push   $0x0
  80294d:	6a 00                	push   $0x0
  80294f:	6a 00                	push   $0x0
  802951:	6a 00                	push   $0x0
  802953:	6a 00                	push   $0x0
  802955:	6a 0e                	push   $0xe
  802957:	e8 9b fe ff ff       	call   8027f7 <syscall>
  80295c:	83 c4 18             	add    $0x18,%esp
}
  80295f:	c9                   	leave  
  802960:	c3                   	ret    

00802961 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802961:	55                   	push   %ebp
  802962:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802964:	6a 00                	push   $0x0
  802966:	6a 00                	push   $0x0
  802968:	6a 00                	push   $0x0
  80296a:	6a 00                	push   $0x0
  80296c:	6a 00                	push   $0x0
  80296e:	6a 0f                	push   $0xf
  802970:	e8 82 fe ff ff       	call   8027f7 <syscall>
  802975:	83 c4 18             	add    $0x18,%esp
}
  802978:	c9                   	leave  
  802979:	c3                   	ret    

0080297a <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80297a:	55                   	push   %ebp
  80297b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80297d:	6a 00                	push   $0x0
  80297f:	6a 00                	push   $0x0
  802981:	6a 00                	push   $0x0
  802983:	6a 00                	push   $0x0
  802985:	ff 75 08             	pushl  0x8(%ebp)
  802988:	6a 10                	push   $0x10
  80298a:	e8 68 fe ff ff       	call   8027f7 <syscall>
  80298f:	83 c4 18             	add    $0x18,%esp
}
  802992:	c9                   	leave  
  802993:	c3                   	ret    

00802994 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802994:	55                   	push   %ebp
  802995:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802997:	6a 00                	push   $0x0
  802999:	6a 00                	push   $0x0
  80299b:	6a 00                	push   $0x0
  80299d:	6a 00                	push   $0x0
  80299f:	6a 00                	push   $0x0
  8029a1:	6a 11                	push   $0x11
  8029a3:	e8 4f fe ff ff       	call   8027f7 <syscall>
  8029a8:	83 c4 18             	add    $0x18,%esp
}
  8029ab:	90                   	nop
  8029ac:	c9                   	leave  
  8029ad:	c3                   	ret    

008029ae <sys_cputc>:

void
sys_cputc(const char c)
{
  8029ae:	55                   	push   %ebp
  8029af:	89 e5                	mov    %esp,%ebp
  8029b1:	83 ec 04             	sub    $0x4,%esp
  8029b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8029b7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8029ba:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8029be:	6a 00                	push   $0x0
  8029c0:	6a 00                	push   $0x0
  8029c2:	6a 00                	push   $0x0
  8029c4:	6a 00                	push   $0x0
  8029c6:	50                   	push   %eax
  8029c7:	6a 01                	push   $0x1
  8029c9:	e8 29 fe ff ff       	call   8027f7 <syscall>
  8029ce:	83 c4 18             	add    $0x18,%esp
}
  8029d1:	90                   	nop
  8029d2:	c9                   	leave  
  8029d3:	c3                   	ret    

008029d4 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8029d4:	55                   	push   %ebp
  8029d5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8029d7:	6a 00                	push   $0x0
  8029d9:	6a 00                	push   $0x0
  8029db:	6a 00                	push   $0x0
  8029dd:	6a 00                	push   $0x0
  8029df:	6a 00                	push   $0x0
  8029e1:	6a 14                	push   $0x14
  8029e3:	e8 0f fe ff ff       	call   8027f7 <syscall>
  8029e8:	83 c4 18             	add    $0x18,%esp
}
  8029eb:	90                   	nop
  8029ec:	c9                   	leave  
  8029ed:	c3                   	ret    

008029ee <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8029ee:	55                   	push   %ebp
  8029ef:	89 e5                	mov    %esp,%ebp
  8029f1:	83 ec 04             	sub    $0x4,%esp
  8029f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8029f7:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8029fa:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8029fd:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802a01:	8b 45 08             	mov    0x8(%ebp),%eax
  802a04:	6a 00                	push   $0x0
  802a06:	51                   	push   %ecx
  802a07:	52                   	push   %edx
  802a08:	ff 75 0c             	pushl  0xc(%ebp)
  802a0b:	50                   	push   %eax
  802a0c:	6a 15                	push   $0x15
  802a0e:	e8 e4 fd ff ff       	call   8027f7 <syscall>
  802a13:	83 c4 18             	add    $0x18,%esp
}
  802a16:	c9                   	leave  
  802a17:	c3                   	ret    

00802a18 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802a18:	55                   	push   %ebp
  802a19:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802a1b:	8b 55 10             	mov    0x10(%ebp),%edx
  802a1e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a21:	6a 00                	push   $0x0
  802a23:	6a 00                	push   $0x0
  802a25:	52                   	push   %edx
  802a26:	50                   	push   %eax
  802a27:	ff 75 08             	pushl  0x8(%ebp)
  802a2a:	6a 16                	push   $0x16
  802a2c:	e8 c6 fd ff ff       	call   8027f7 <syscall>
  802a31:	83 c4 18             	add    $0x18,%esp
}
  802a34:	c9                   	leave  
  802a35:	c3                   	ret    

00802a36 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802a36:	55                   	push   %ebp
  802a37:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802a39:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a3c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a3f:	6a 00                	push   $0x0
  802a41:	6a 00                	push   $0x0
  802a43:	6a 00                	push   $0x0
  802a45:	52                   	push   %edx
  802a46:	50                   	push   %eax
  802a47:	6a 17                	push   $0x17
  802a49:	e8 a9 fd ff ff       	call   8027f7 <syscall>
  802a4e:	83 c4 18             	add    $0x18,%esp
}
  802a51:	c9                   	leave  
  802a52:	c3                   	ret    

00802a53 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802a53:	55                   	push   %ebp
  802a54:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802a56:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a59:	8b 45 08             	mov    0x8(%ebp),%eax
  802a5c:	6a 00                	push   $0x0
  802a5e:	6a 00                	push   $0x0
  802a60:	6a 00                	push   $0x0
  802a62:	52                   	push   %edx
  802a63:	50                   	push   %eax
  802a64:	6a 18                	push   $0x18
  802a66:	e8 8c fd ff ff       	call   8027f7 <syscall>
  802a6b:	83 c4 18             	add    $0x18,%esp
}
  802a6e:	c9                   	leave  
  802a6f:	c3                   	ret    

00802a70 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802a70:	55                   	push   %ebp
  802a71:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802a73:	8b 45 08             	mov    0x8(%ebp),%eax
  802a76:	6a 00                	push   $0x0
  802a78:	ff 75 14             	pushl  0x14(%ebp)
  802a7b:	ff 75 10             	pushl  0x10(%ebp)
  802a7e:	ff 75 0c             	pushl  0xc(%ebp)
  802a81:	50                   	push   %eax
  802a82:	6a 19                	push   $0x19
  802a84:	e8 6e fd ff ff       	call   8027f7 <syscall>
  802a89:	83 c4 18             	add    $0x18,%esp
}
  802a8c:	c9                   	leave  
  802a8d:	c3                   	ret    

00802a8e <sys_run_env>:

void sys_run_env(int32 envId)
{
  802a8e:	55                   	push   %ebp
  802a8f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802a91:	8b 45 08             	mov    0x8(%ebp),%eax
  802a94:	6a 00                	push   $0x0
  802a96:	6a 00                	push   $0x0
  802a98:	6a 00                	push   $0x0
  802a9a:	6a 00                	push   $0x0
  802a9c:	50                   	push   %eax
  802a9d:	6a 1a                	push   $0x1a
  802a9f:	e8 53 fd ff ff       	call   8027f7 <syscall>
  802aa4:	83 c4 18             	add    $0x18,%esp
}
  802aa7:	90                   	nop
  802aa8:	c9                   	leave  
  802aa9:	c3                   	ret    

00802aaa <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802aaa:	55                   	push   %ebp
  802aab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802aad:	8b 45 08             	mov    0x8(%ebp),%eax
  802ab0:	6a 00                	push   $0x0
  802ab2:	6a 00                	push   $0x0
  802ab4:	6a 00                	push   $0x0
  802ab6:	6a 00                	push   $0x0
  802ab8:	50                   	push   %eax
  802ab9:	6a 1b                	push   $0x1b
  802abb:	e8 37 fd ff ff       	call   8027f7 <syscall>
  802ac0:	83 c4 18             	add    $0x18,%esp
}
  802ac3:	c9                   	leave  
  802ac4:	c3                   	ret    

00802ac5 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802ac5:	55                   	push   %ebp
  802ac6:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802ac8:	6a 00                	push   $0x0
  802aca:	6a 00                	push   $0x0
  802acc:	6a 00                	push   $0x0
  802ace:	6a 00                	push   $0x0
  802ad0:	6a 00                	push   $0x0
  802ad2:	6a 05                	push   $0x5
  802ad4:	e8 1e fd ff ff       	call   8027f7 <syscall>
  802ad9:	83 c4 18             	add    $0x18,%esp
}
  802adc:	c9                   	leave  
  802add:	c3                   	ret    

00802ade <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802ade:	55                   	push   %ebp
  802adf:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802ae1:	6a 00                	push   $0x0
  802ae3:	6a 00                	push   $0x0
  802ae5:	6a 00                	push   $0x0
  802ae7:	6a 00                	push   $0x0
  802ae9:	6a 00                	push   $0x0
  802aeb:	6a 06                	push   $0x6
  802aed:	e8 05 fd ff ff       	call   8027f7 <syscall>
  802af2:	83 c4 18             	add    $0x18,%esp
}
  802af5:	c9                   	leave  
  802af6:	c3                   	ret    

00802af7 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802af7:	55                   	push   %ebp
  802af8:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802afa:	6a 00                	push   $0x0
  802afc:	6a 00                	push   $0x0
  802afe:	6a 00                	push   $0x0
  802b00:	6a 00                	push   $0x0
  802b02:	6a 00                	push   $0x0
  802b04:	6a 07                	push   $0x7
  802b06:	e8 ec fc ff ff       	call   8027f7 <syscall>
  802b0b:	83 c4 18             	add    $0x18,%esp
}
  802b0e:	c9                   	leave  
  802b0f:	c3                   	ret    

00802b10 <sys_exit_env>:


void sys_exit_env(void)
{
  802b10:	55                   	push   %ebp
  802b11:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802b13:	6a 00                	push   $0x0
  802b15:	6a 00                	push   $0x0
  802b17:	6a 00                	push   $0x0
  802b19:	6a 00                	push   $0x0
  802b1b:	6a 00                	push   $0x0
  802b1d:	6a 1c                	push   $0x1c
  802b1f:	e8 d3 fc ff ff       	call   8027f7 <syscall>
  802b24:	83 c4 18             	add    $0x18,%esp
}
  802b27:	90                   	nop
  802b28:	c9                   	leave  
  802b29:	c3                   	ret    

00802b2a <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802b2a:	55                   	push   %ebp
  802b2b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802b2d:	6a 00                	push   $0x0
  802b2f:	6a 00                	push   $0x0
  802b31:	ff 75 10             	pushl  0x10(%ebp)
  802b34:	ff 75 0c             	pushl  0xc(%ebp)
  802b37:	ff 75 08             	pushl  0x8(%ebp)
  802b3a:	6a 13                	push   $0x13
  802b3c:	e8 b6 fc ff ff       	call   8027f7 <syscall>
  802b41:	83 c4 18             	add    $0x18,%esp
	return ;
  802b44:	90                   	nop
}
  802b45:	c9                   	leave  
  802b46:	c3                   	ret    

00802b47 <sys_rcr2>:
uint32 sys_rcr2()
{
  802b47:	55                   	push   %ebp
  802b48:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802b4a:	6a 00                	push   $0x0
  802b4c:	6a 00                	push   $0x0
  802b4e:	6a 00                	push   $0x0
  802b50:	6a 00                	push   $0x0
  802b52:	6a 00                	push   $0x0
  802b54:	6a 1e                	push   $0x1e
  802b56:	e8 9c fc ff ff       	call   8027f7 <syscall>
  802b5b:	83 c4 18             	add    $0x18,%esp
}
  802b5e:	c9                   	leave  
  802b5f:	c3                   	ret    

00802b60 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802b60:	55                   	push   %ebp
  802b61:	89 e5                	mov    %esp,%ebp
  802b63:	83 ec 04             	sub    $0x4,%esp
  802b66:	8b 45 08             	mov    0x8(%ebp),%eax
  802b69:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802b6c:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802b70:	6a 00                	push   $0x0
  802b72:	6a 00                	push   $0x0
  802b74:	6a 00                	push   $0x0
  802b76:	6a 00                	push   $0x0
  802b78:	50                   	push   %eax
  802b79:	6a 1f                	push   $0x1f
  802b7b:	e8 77 fc ff ff       	call   8027f7 <syscall>
  802b80:	83 c4 18             	add    $0x18,%esp
	return ;
  802b83:	90                   	nop
}
  802b84:	c9                   	leave  
  802b85:	c3                   	ret    

00802b86 <rsttst>:
void rsttst()
{
  802b86:	55                   	push   %ebp
  802b87:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802b89:	6a 00                	push   $0x0
  802b8b:	6a 00                	push   $0x0
  802b8d:	6a 00                	push   $0x0
  802b8f:	6a 00                	push   $0x0
  802b91:	6a 00                	push   $0x0
  802b93:	6a 21                	push   $0x21
  802b95:	e8 5d fc ff ff       	call   8027f7 <syscall>
  802b9a:	83 c4 18             	add    $0x18,%esp
	return ;
  802b9d:	90                   	nop
}
  802b9e:	c9                   	leave  
  802b9f:	c3                   	ret    

00802ba0 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802ba0:	55                   	push   %ebp
  802ba1:	89 e5                	mov    %esp,%ebp
  802ba3:	83 ec 04             	sub    $0x4,%esp
  802ba6:	8b 45 14             	mov    0x14(%ebp),%eax
  802ba9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802bac:	8b 55 18             	mov    0x18(%ebp),%edx
  802baf:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802bb3:	52                   	push   %edx
  802bb4:	50                   	push   %eax
  802bb5:	ff 75 10             	pushl  0x10(%ebp)
  802bb8:	ff 75 0c             	pushl  0xc(%ebp)
  802bbb:	ff 75 08             	pushl  0x8(%ebp)
  802bbe:	6a 20                	push   $0x20
  802bc0:	e8 32 fc ff ff       	call   8027f7 <syscall>
  802bc5:	83 c4 18             	add    $0x18,%esp
	return ;
  802bc8:	90                   	nop
}
  802bc9:	c9                   	leave  
  802bca:	c3                   	ret    

00802bcb <chktst>:
void chktst(uint32 n)
{
  802bcb:	55                   	push   %ebp
  802bcc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802bce:	6a 00                	push   $0x0
  802bd0:	6a 00                	push   $0x0
  802bd2:	6a 00                	push   $0x0
  802bd4:	6a 00                	push   $0x0
  802bd6:	ff 75 08             	pushl  0x8(%ebp)
  802bd9:	6a 22                	push   $0x22
  802bdb:	e8 17 fc ff ff       	call   8027f7 <syscall>
  802be0:	83 c4 18             	add    $0x18,%esp
	return ;
  802be3:	90                   	nop
}
  802be4:	c9                   	leave  
  802be5:	c3                   	ret    

00802be6 <inctst>:

void inctst()
{
  802be6:	55                   	push   %ebp
  802be7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802be9:	6a 00                	push   $0x0
  802beb:	6a 00                	push   $0x0
  802bed:	6a 00                	push   $0x0
  802bef:	6a 00                	push   $0x0
  802bf1:	6a 00                	push   $0x0
  802bf3:	6a 23                	push   $0x23
  802bf5:	e8 fd fb ff ff       	call   8027f7 <syscall>
  802bfa:	83 c4 18             	add    $0x18,%esp
	return ;
  802bfd:	90                   	nop
}
  802bfe:	c9                   	leave  
  802bff:	c3                   	ret    

00802c00 <gettst>:
uint32 gettst()
{
  802c00:	55                   	push   %ebp
  802c01:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802c03:	6a 00                	push   $0x0
  802c05:	6a 00                	push   $0x0
  802c07:	6a 00                	push   $0x0
  802c09:	6a 00                	push   $0x0
  802c0b:	6a 00                	push   $0x0
  802c0d:	6a 24                	push   $0x24
  802c0f:	e8 e3 fb ff ff       	call   8027f7 <syscall>
  802c14:	83 c4 18             	add    $0x18,%esp
}
  802c17:	c9                   	leave  
  802c18:	c3                   	ret    

00802c19 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802c19:	55                   	push   %ebp
  802c1a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802c1c:	6a 00                	push   $0x0
  802c1e:	6a 00                	push   $0x0
  802c20:	6a 00                	push   $0x0
  802c22:	6a 00                	push   $0x0
  802c24:	6a 00                	push   $0x0
  802c26:	6a 25                	push   $0x25
  802c28:	e8 ca fb ff ff       	call   8027f7 <syscall>
  802c2d:	83 c4 18             	add    $0x18,%esp
  802c30:	a3 48 50 90 00       	mov    %eax,0x905048
	return uheapPlaceStrategy ;
  802c35:	a1 48 50 90 00       	mov    0x905048,%eax
}
  802c3a:	c9                   	leave  
  802c3b:	c3                   	ret    

00802c3c <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802c3c:	55                   	push   %ebp
  802c3d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802c3f:	8b 45 08             	mov    0x8(%ebp),%eax
  802c42:	a3 48 50 90 00       	mov    %eax,0x905048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802c47:	6a 00                	push   $0x0
  802c49:	6a 00                	push   $0x0
  802c4b:	6a 00                	push   $0x0
  802c4d:	6a 00                	push   $0x0
  802c4f:	ff 75 08             	pushl  0x8(%ebp)
  802c52:	6a 26                	push   $0x26
  802c54:	e8 9e fb ff ff       	call   8027f7 <syscall>
  802c59:	83 c4 18             	add    $0x18,%esp
	return ;
  802c5c:	90                   	nop
}
  802c5d:	c9                   	leave  
  802c5e:	c3                   	ret    

00802c5f <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802c5f:	55                   	push   %ebp
  802c60:	89 e5                	mov    %esp,%ebp
  802c62:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802c63:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802c66:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802c69:	8b 55 0c             	mov    0xc(%ebp),%edx
  802c6c:	8b 45 08             	mov    0x8(%ebp),%eax
  802c6f:	6a 00                	push   $0x0
  802c71:	53                   	push   %ebx
  802c72:	51                   	push   %ecx
  802c73:	52                   	push   %edx
  802c74:	50                   	push   %eax
  802c75:	6a 27                	push   $0x27
  802c77:	e8 7b fb ff ff       	call   8027f7 <syscall>
  802c7c:	83 c4 18             	add    $0x18,%esp
}
  802c7f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802c82:	c9                   	leave  
  802c83:	c3                   	ret    

00802c84 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802c84:	55                   	push   %ebp
  802c85:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802c87:	8b 55 0c             	mov    0xc(%ebp),%edx
  802c8a:	8b 45 08             	mov    0x8(%ebp),%eax
  802c8d:	6a 00                	push   $0x0
  802c8f:	6a 00                	push   $0x0
  802c91:	6a 00                	push   $0x0
  802c93:	52                   	push   %edx
  802c94:	50                   	push   %eax
  802c95:	6a 28                	push   $0x28
  802c97:	e8 5b fb ff ff       	call   8027f7 <syscall>
  802c9c:	83 c4 18             	add    $0x18,%esp
}
  802c9f:	c9                   	leave  
  802ca0:	c3                   	ret    

00802ca1 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802ca1:	55                   	push   %ebp
  802ca2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802ca4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802ca7:	8b 55 0c             	mov    0xc(%ebp),%edx
  802caa:	8b 45 08             	mov    0x8(%ebp),%eax
  802cad:	6a 00                	push   $0x0
  802caf:	51                   	push   %ecx
  802cb0:	ff 75 10             	pushl  0x10(%ebp)
  802cb3:	52                   	push   %edx
  802cb4:	50                   	push   %eax
  802cb5:	6a 29                	push   $0x29
  802cb7:	e8 3b fb ff ff       	call   8027f7 <syscall>
  802cbc:	83 c4 18             	add    $0x18,%esp
}
  802cbf:	c9                   	leave  
  802cc0:	c3                   	ret    

00802cc1 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802cc1:	55                   	push   %ebp
  802cc2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802cc4:	6a 00                	push   $0x0
  802cc6:	6a 00                	push   $0x0
  802cc8:	ff 75 10             	pushl  0x10(%ebp)
  802ccb:	ff 75 0c             	pushl  0xc(%ebp)
  802cce:	ff 75 08             	pushl  0x8(%ebp)
  802cd1:	6a 12                	push   $0x12
  802cd3:	e8 1f fb ff ff       	call   8027f7 <syscall>
  802cd8:	83 c4 18             	add    $0x18,%esp
	return ;
  802cdb:	90                   	nop
}
  802cdc:	c9                   	leave  
  802cdd:	c3                   	ret    

00802cde <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802cde:	55                   	push   %ebp
  802cdf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802ce1:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ce4:	8b 45 08             	mov    0x8(%ebp),%eax
  802ce7:	6a 00                	push   $0x0
  802ce9:	6a 00                	push   $0x0
  802ceb:	6a 00                	push   $0x0
  802ced:	52                   	push   %edx
  802cee:	50                   	push   %eax
  802cef:	6a 2a                	push   $0x2a
  802cf1:	e8 01 fb ff ff       	call   8027f7 <syscall>
  802cf6:	83 c4 18             	add    $0x18,%esp
	return;
  802cf9:	90                   	nop
}
  802cfa:	c9                   	leave  
  802cfb:	c3                   	ret    

00802cfc <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802cfc:	55                   	push   %ebp
  802cfd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802cff:	6a 00                	push   $0x0
  802d01:	6a 00                	push   $0x0
  802d03:	6a 00                	push   $0x0
  802d05:	6a 00                	push   $0x0
  802d07:	6a 00                	push   $0x0
  802d09:	6a 2b                	push   $0x2b
  802d0b:	e8 e7 fa ff ff       	call   8027f7 <syscall>
  802d10:	83 c4 18             	add    $0x18,%esp
}
  802d13:	c9                   	leave  
  802d14:	c3                   	ret    

00802d15 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802d15:	55                   	push   %ebp
  802d16:	89 e5                	mov    %esp,%ebp
  802d18:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802d1b:	83 ec 04             	sub    $0x4,%esp
  802d1e:	68 83 41 80 00       	push   $0x804183
  802d23:	68 0a 01 00 00       	push   $0x10a
  802d28:	68 93 41 80 00       	push   $0x804193
  802d2d:	e8 b5 dc ff ff       	call   8009e7 <_panic>

00802d32 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802d32:	55                   	push   %ebp
  802d33:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802d35:	6a 00                	push   $0x0
  802d37:	6a 00                	push   $0x0
  802d39:	6a 00                	push   $0x0
  802d3b:	ff 75 0c             	pushl  0xc(%ebp)
  802d3e:	ff 75 08             	pushl  0x8(%ebp)
  802d41:	6a 33                	push   $0x33
  802d43:	e8 af fa ff ff       	call   8027f7 <syscall>
  802d48:	83 c4 18             	add    $0x18,%esp
	return;
  802d4b:	90                   	nop
}
  802d4c:	c9                   	leave  
  802d4d:	c3                   	ret    

00802d4e <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802d4e:	55                   	push   %ebp
  802d4f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802d51:	6a 00                	push   $0x0
  802d53:	6a 00                	push   $0x0
  802d55:	6a 00                	push   $0x0
  802d57:	ff 75 0c             	pushl  0xc(%ebp)
  802d5a:	ff 75 08             	pushl  0x8(%ebp)
  802d5d:	6a 34                	push   $0x34
  802d5f:	e8 93 fa ff ff       	call   8027f7 <syscall>
  802d64:	83 c4 18             	add    $0x18,%esp
	return ;
  802d67:	90                   	nop
}
  802d68:	c9                   	leave  
  802d69:	c3                   	ret    

00802d6a <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802d6a:	55                   	push   %ebp
  802d6b:	89 e5                	mov    %esp,%ebp
  802d6d:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802d70:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802d77:	eb 36                	jmp    802daf <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802d79:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d7c:	c1 e0 04             	shl    $0x4,%eax
  802d7f:	05 60 50 90 00       	add    $0x905060,%eax
  802d84:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802d8a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d8d:	c1 e0 04             	shl    $0x4,%eax
  802d90:	05 64 50 90 00       	add    $0x905064,%eax
  802d95:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802d9b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d9e:	c1 e0 04             	shl    $0x4,%eax
  802da1:	05 6c 50 90 00       	add    $0x90506c,%eax
  802da6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802dac:	ff 45 fc             	incl   -0x4(%ebp)
  802daf:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802db3:	7e c4                	jle    802d79 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802db5:	90                   	nop
  802db6:	c9                   	leave  
  802db7:	c3                   	ret    

00802db8 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802db8:	55                   	push   %ebp
  802db9:	89 e5                	mov    %esp,%ebp
  802dbb:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802dbe:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802dc5:	eb 24                	jmp    802deb <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802dc7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dca:	c1 e0 04             	shl    $0x4,%eax
  802dcd:	05 6c 50 90 00       	add    $0x90506c,%eax
  802dd2:	8b 00                	mov    (%eax),%eax
  802dd4:	83 ec 04             	sub    $0x4,%esp
  802dd7:	50                   	push   %eax
  802dd8:	ff 75 f4             	pushl  -0xc(%ebp)
  802ddb:	68 a4 41 80 00       	push   $0x8041a4
  802de0:	e8 d0 de ff ff       	call   800cb5 <cprintf>
  802de5:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802de8:	ff 45 f4             	incl   -0xc(%ebp)
  802deb:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802def:	7e d6                	jle    802dc7 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802df1:	90                   	nop
  802df2:	c9                   	leave  
  802df3:	c3                   	ret    

00802df4 <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  802df4:	55                   	push   %ebp
  802df5:	89 e5                	mov    %esp,%ebp
  802df7:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  802dfa:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802dfe:	75 07                	jne    802e07 <get_block_size+0x13>
  802e00:	b8 00 00 00 00       	mov    $0x0,%eax
  802e05:	eb 1c                	jmp    802e23 <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802e07:	8b 45 08             	mov    0x8(%ebp),%eax
  802e0a:	83 e8 0a             	sub    $0xa,%eax
  802e0d:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  802e10:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e13:	8a 00                	mov    (%eax),%al
  802e15:	0f b6 c0             	movzbl %al,%eax
  802e18:	ba 01 00 00 00       	mov    $0x1,%edx
  802e1d:	88 c1                	mov    %al,%cl
  802e1f:	d3 e2                	shl    %cl,%edx
  802e21:	89 d0                	mov    %edx,%eax
}
  802e23:	c9                   	leave  
  802e24:	c3                   	ret    

00802e25 <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  802e25:	55                   	push   %ebp
  802e26:	89 e5                	mov    %esp,%ebp
  802e28:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  802e2b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802e2f:	74 09                	je     802e3a <alloc_block+0x15>
  802e31:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  802e38:	76 0a                	jbe    802e44 <alloc_block+0x1f>
  802e3a:	b8 00 00 00 00       	mov    $0x0,%eax
  802e3f:	e9 45 03 00 00       	jmp    803189 <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  802e44:	8b 45 08             	mov    0x8(%ebp),%eax
  802e47:	83 c0 0a             	add    $0xa,%eax
  802e4a:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802e4d:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  802e51:	eb 1b                	jmp    802e6e <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802e53:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802e57:	ba 01 00 00 00       	mov    $0x1,%edx
  802e5c:	88 c1                	mov    %al,%cl
  802e5e:	d3 e2                	shl    %cl,%edx
  802e60:	89 d0                	mov    %edx,%eax
  802e62:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802e65:	73 0f                	jae    802e76 <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802e67:	8a 45 f7             	mov    -0x9(%ebp),%al
  802e6a:	40                   	inc    %eax
  802e6b:	88 45 f7             	mov    %al,-0x9(%ebp)
  802e6e:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802e72:	76 df                	jbe    802e53 <alloc_block+0x2e>
  802e74:	eb 01                	jmp    802e77 <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802e76:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  802e77:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802e7b:	76 0a                	jbe    802e87 <alloc_block+0x62>
  802e7d:	b8 00 00 00 00       	mov    $0x0,%eax
  802e82:	e9 02 03 00 00       	jmp    803189 <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802e87:	8a 45 f7             	mov    -0x9(%ebp),%al
  802e8a:	88 45 f6             	mov    %al,-0xa(%ebp)
  802e8d:	eb 19                	jmp    802ea8 <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802e8f:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802e93:	c1 e0 04             	shl    $0x4,%eax
  802e96:	05 60 50 90 00       	add    $0x905060,%eax
  802e9b:	8b 00                	mov    (%eax),%eax
  802e9d:	85 c0                	test   %eax,%eax
  802e9f:	75 0f                	jne    802eb0 <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802ea1:	8a 45 f6             	mov    -0xa(%ebp),%al
  802ea4:	40                   	inc    %eax
  802ea5:	88 45 f6             	mov    %al,-0xa(%ebp)
  802ea8:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802eac:	76 e1                	jbe    802e8f <alloc_block+0x6a>
  802eae:	eb 01                	jmp    802eb1 <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802eb0:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  802eb1:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802eb5:	0f 86 0b 01 00 00    	jbe    802fc6 <alloc_block+0x1a1>
		void *page =create_buddy_space();
  802ebb:	e8 19 ed ff ff       	call   801bd9 <create_buddy_space>
  802ec0:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  802ec3:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802ec7:	75 0a                	jne    802ed3 <alloc_block+0xae>
  802ec9:	b8 00 00 00 00       	mov    $0x0,%eax
  802ece:	e9 b6 02 00 00       	jmp    803189 <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  802ed3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ed6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  802ed9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802edc:	05 00 08 00 00       	add    $0x800,%eax
  802ee1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  802ee4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ee7:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  802eea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802eed:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  802ef1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ef4:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  802ef7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802efa:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  802efe:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802f02:	75 14                	jne    802f18 <alloc_block+0xf3>
  802f04:	83 ec 04             	sub    $0x4,%esp
  802f07:	68 b4 41 80 00       	push   $0x8041b4
  802f0c:	6a 55                	push   $0x55
  802f0e:	68 d7 41 80 00       	push   $0x8041d7
  802f13:	e8 cf da ff ff       	call   8009e7 <_panic>
  802f18:	8b 15 10 51 90 00    	mov    0x905110,%edx
  802f1e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f21:	89 50 02             	mov    %edx,0x2(%eax)
  802f24:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f27:	8b 40 02             	mov    0x2(%eax),%eax
  802f2a:	85 c0                	test   %eax,%eax
  802f2c:	74 0d                	je     802f3b <alloc_block+0x116>
  802f2e:	a1 10 51 90 00       	mov    0x905110,%eax
  802f33:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f36:	89 50 06             	mov    %edx,0x6(%eax)
  802f39:	eb 08                	jmp    802f43 <alloc_block+0x11e>
  802f3b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f3e:	a3 14 51 90 00       	mov    %eax,0x905114
  802f43:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f46:	a3 10 51 90 00       	mov    %eax,0x905110
  802f4b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f4e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f55:	a1 1c 51 90 00       	mov    0x90511c,%eax
  802f5a:	40                   	inc    %eax
  802f5b:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  802f60:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802f64:	75 14                	jne    802f7a <alloc_block+0x155>
  802f66:	83 ec 04             	sub    $0x4,%esp
  802f69:	68 b4 41 80 00       	push   $0x8041b4
  802f6e:	6a 56                	push   $0x56
  802f70:	68 d7 41 80 00       	push   $0x8041d7
  802f75:	e8 6d da ff ff       	call   8009e7 <_panic>
  802f7a:	8b 15 10 51 90 00    	mov    0x905110,%edx
  802f80:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f83:	89 50 02             	mov    %edx,0x2(%eax)
  802f86:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f89:	8b 40 02             	mov    0x2(%eax),%eax
  802f8c:	85 c0                	test   %eax,%eax
  802f8e:	74 0d                	je     802f9d <alloc_block+0x178>
  802f90:	a1 10 51 90 00       	mov    0x905110,%eax
  802f95:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802f98:	89 50 06             	mov    %edx,0x6(%eax)
  802f9b:	eb 08                	jmp    802fa5 <alloc_block+0x180>
  802f9d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fa0:	a3 14 51 90 00       	mov    %eax,0x905114
  802fa5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fa8:	a3 10 51 90 00       	mov    %eax,0x905110
  802fad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fb0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fb7:	a1 1c 51 90 00       	mov    0x90511c,%eax
  802fbc:	40                   	inc    %eax
  802fbd:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  802fc2:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  802fc6:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802fca:	c1 e0 04             	shl    $0x4,%eax
  802fcd:	05 60 50 90 00       	add    $0x905060,%eax
  802fd2:	8b 00                	mov    (%eax),%eax
  802fd4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  802fd7:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802fdb:	75 14                	jne    802ff1 <alloc_block+0x1cc>
  802fdd:	83 ec 04             	sub    $0x4,%esp
  802fe0:	68 ef 41 80 00       	push   $0x8041ef
  802fe5:	6a 5a                	push   $0x5a
  802fe7:	68 d7 41 80 00       	push   $0x8041d7
  802fec:	e8 f6 d9 ff ff       	call   8009e7 <_panic>
  802ff1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ff4:	8b 40 02             	mov    0x2(%eax),%eax
  802ff7:	85 c0                	test   %eax,%eax
  802ff9:	74 11                	je     80300c <alloc_block+0x1e7>
  802ffb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ffe:	8b 40 02             	mov    0x2(%eax),%eax
  803001:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803004:	8b 52 06             	mov    0x6(%edx),%edx
  803007:	89 50 06             	mov    %edx,0x6(%eax)
  80300a:	eb 15                	jmp    803021 <alloc_block+0x1fc>
  80300c:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  803010:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803013:	8b 40 06             	mov    0x6(%eax),%eax
  803016:	c1 e2 04             	shl    $0x4,%edx
  803019:	81 c2 64 50 90 00    	add    $0x905064,%edx
  80301f:	89 02                	mov    %eax,(%edx)
  803021:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803024:	8b 40 06             	mov    0x6(%eax),%eax
  803027:	85 c0                	test   %eax,%eax
  803029:	74 11                	je     80303c <alloc_block+0x217>
  80302b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80302e:	8b 40 06             	mov    0x6(%eax),%eax
  803031:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803034:	8b 52 02             	mov    0x2(%edx),%edx
  803037:	89 50 02             	mov    %edx,0x2(%eax)
  80303a:	eb 15                	jmp    803051 <alloc_block+0x22c>
  80303c:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  803040:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803043:	8b 40 02             	mov    0x2(%eax),%eax
  803046:	c1 e2 04             	shl    $0x4,%edx
  803049:	81 c2 60 50 90 00    	add    $0x905060,%edx
  80304f:	89 02                	mov    %eax,(%edx)
  803051:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803054:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80305b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80305e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803065:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803069:	89 c2                	mov    %eax,%edx
  80306b:	c1 e2 04             	shl    $0x4,%edx
  80306e:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803074:	8b 12                	mov    (%edx),%edx
  803076:	4a                   	dec    %edx
  803077:	c1 e0 04             	shl    $0x4,%eax
  80307a:	05 6c 50 90 00       	add    $0x90506c,%eax
  80307f:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  803081:	e9 e2 00 00 00       	jmp    803168 <alloc_block+0x343>
		foundLevel--;
  803086:	8a 45 f6             	mov    -0xa(%ebp),%al
  803089:	48                   	dec    %eax
  80308a:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  80308d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803090:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  803093:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803097:	ba 01 00 00 00       	mov    $0x1,%edx
  80309c:	88 c1                	mov    %al,%cl
  80309e:	d3 e2                	shl    %cl,%edx
  8030a0:	89 d0                	mov    %edx,%eax
  8030a2:	89 c2                	mov    %eax,%edx
  8030a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030a7:	01 d0                	add    %edx,%eax
  8030a9:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  8030ac:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8030af:	8a 55 f6             	mov    -0xa(%ebp),%dl
  8030b2:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  8030b4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8030b7:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  8030bb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030be:	8a 55 f6             	mov    -0xa(%ebp),%dl
  8030c1:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  8030c3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030c6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  8030ca:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  8030ce:	75 14                	jne    8030e4 <alloc_block+0x2bf>
  8030d0:	83 ec 04             	sub    $0x4,%esp
  8030d3:	68 b4 41 80 00       	push   $0x8041b4
  8030d8:	6a 63                	push   $0x63
  8030da:	68 d7 41 80 00       	push   $0x8041d7
  8030df:	e8 03 d9 ff ff       	call   8009e7 <_panic>
  8030e4:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8030e8:	c1 e0 04             	shl    $0x4,%eax
  8030eb:	05 60 50 90 00       	add    $0x905060,%eax
  8030f0:	8b 10                	mov    (%eax),%edx
  8030f2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030f5:	89 50 02             	mov    %edx,0x2(%eax)
  8030f8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030fb:	8b 40 02             	mov    0x2(%eax),%eax
  8030fe:	85 c0                	test   %eax,%eax
  803100:	74 16                	je     803118 <alloc_block+0x2f3>
  803102:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803106:	c1 e0 04             	shl    $0x4,%eax
  803109:	05 60 50 90 00       	add    $0x905060,%eax
  80310e:	8b 00                	mov    (%eax),%eax
  803110:	8b 55 d8             	mov    -0x28(%ebp),%edx
  803113:	89 50 06             	mov    %edx,0x6(%eax)
  803116:	eb 12                	jmp    80312a <alloc_block+0x305>
  803118:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80311c:	c1 e0 04             	shl    $0x4,%eax
  80311f:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  803125:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803128:	89 02                	mov    %eax,(%edx)
  80312a:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80312e:	c1 e0 04             	shl    $0x4,%eax
  803131:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  803137:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80313a:	89 02                	mov    %eax,(%edx)
  80313c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80313f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803146:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80314a:	89 c2                	mov    %eax,%edx
  80314c:	c1 e2 04             	shl    $0x4,%edx
  80314f:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803155:	8b 12                	mov    (%edx),%edx
  803157:	42                   	inc    %edx
  803158:	c1 e0 04             	shl    $0x4,%eax
  80315b:	05 6c 50 90 00       	add    $0x90506c,%eax
  803160:	89 10                	mov    %edx,(%eax)
	    block =left;
  803162:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803165:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  803168:	8a 45 f6             	mov    -0xa(%ebp),%al
  80316b:	3a 45 f7             	cmp    -0x9(%ebp),%al
  80316e:	0f 87 12 ff ff ff    	ja     803086 <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  803174:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803177:	8a 55 f7             	mov    -0x9(%ebp),%dl
  80317a:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  80317c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80317f:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  803183:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803186:	83 c0 0a             	add    $0xa,%eax
}
  803189:	c9                   	leave  
  80318a:	c3                   	ret    

0080318b <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  80318b:	55                   	push   %ebp
  80318c:	89 e5                	mov    %esp,%ebp
  80318e:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  803191:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803195:	0f 84 3c 02 00 00    	je     8033d7 <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  80319b:	8b 45 08             	mov    0x8(%ebp),%eax
  80319e:	83 e8 0a             	sub    $0xa,%eax
  8031a1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  8031a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031a7:	8a 40 01             	mov    0x1(%eax),%al
  8031aa:	3c 01                	cmp    $0x1,%al
  8031ac:	0f 84 28 02 00 00    	je     8033da <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  8031b2:	e9 5b 01 00 00       	jmp    803312 <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  8031b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031ba:	8a 00                	mov    (%eax),%al
  8031bc:	0f b6 c0             	movzbl %al,%eax
  8031bf:	ba 01 00 00 00       	mov    $0x1,%edx
  8031c4:	88 c1                	mov    %al,%cl
  8031c6:	d3 e2                	shl    %cl,%edx
  8031c8:	89 d0                	mov    %edx,%eax
  8031ca:	89 c2                	mov    %eax,%edx
  8031cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031cf:	31 d0                	xor    %edx,%eax
  8031d1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  8031d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031d7:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  8031da:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031dd:	8a 40 01             	mov    0x1(%eax),%al
  8031e0:	84 c0                	test   %al,%al
  8031e2:	0f 84 37 01 00 00    	je     80331f <free_block+0x194>
  8031e8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031eb:	8a 10                	mov    (%eax),%dl
  8031ed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031f0:	8a 00                	mov    (%eax),%al
  8031f2:	38 c2                	cmp    %al,%dl
  8031f4:	0f 85 25 01 00 00    	jne    80331f <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  8031fa:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8031fe:	75 14                	jne    803214 <free_block+0x89>
  803200:	83 ec 04             	sub    $0x4,%esp
  803203:	68 ef 41 80 00       	push   $0x8041ef
  803208:	6a 7a                	push   $0x7a
  80320a:	68 d7 41 80 00       	push   $0x8041d7
  80320f:	e8 d3 d7 ff ff       	call   8009e7 <_panic>
  803214:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803217:	8b 40 02             	mov    0x2(%eax),%eax
  80321a:	85 c0                	test   %eax,%eax
  80321c:	74 11                	je     80322f <free_block+0xa4>
  80321e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803221:	8b 40 02             	mov    0x2(%eax),%eax
  803224:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803227:	8b 52 06             	mov    0x6(%edx),%edx
  80322a:	89 50 06             	mov    %edx,0x6(%eax)
  80322d:	eb 19                	jmp    803248 <free_block+0xbd>
  80322f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803232:	8a 00                	mov    (%eax),%al
  803234:	0f b6 d0             	movzbl %al,%edx
  803237:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80323a:	8b 40 06             	mov    0x6(%eax),%eax
  80323d:	c1 e2 04             	shl    $0x4,%edx
  803240:	81 c2 64 50 90 00    	add    $0x905064,%edx
  803246:	89 02                	mov    %eax,(%edx)
  803248:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80324b:	8b 40 06             	mov    0x6(%eax),%eax
  80324e:	85 c0                	test   %eax,%eax
  803250:	74 11                	je     803263 <free_block+0xd8>
  803252:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803255:	8b 40 06             	mov    0x6(%eax),%eax
  803258:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80325b:	8b 52 02             	mov    0x2(%edx),%edx
  80325e:	89 50 02             	mov    %edx,0x2(%eax)
  803261:	eb 19                	jmp    80327c <free_block+0xf1>
  803263:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803266:	8a 00                	mov    (%eax),%al
  803268:	0f b6 d0             	movzbl %al,%edx
  80326b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80326e:	8b 40 02             	mov    0x2(%eax),%eax
  803271:	c1 e2 04             	shl    $0x4,%edx
  803274:	81 c2 60 50 90 00    	add    $0x905060,%edx
  80327a:	89 02                	mov    %eax,(%edx)
  80327c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80327f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803286:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803289:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803290:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803293:	8a 00                	mov    (%eax),%al
  803295:	0f b6 c0             	movzbl %al,%eax
  803298:	89 c2                	mov    %eax,%edx
  80329a:	c1 e2 04             	shl    $0x4,%edx
  80329d:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  8032a3:	8b 12                	mov    (%edx),%edx
  8032a5:	4a                   	dec    %edx
  8032a6:	c1 e0 04             	shl    $0x4,%eax
  8032a9:	05 6c 50 90 00       	add    $0x90506c,%eax
  8032ae:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  8032b0:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8032b3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032b6:	39 c2                	cmp    %eax,%edx
  8032b8:	73 15                	jae    8032cf <free_block+0x144>
			block->level =0;
  8032ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032bd:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  8032c0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032c3:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  8032c7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032ca:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8032cd:	eb 0d                	jmp    8032dc <free_block+0x151>
		} else {
			buddy->level =0;
  8032cf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032d2:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  8032d5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032d8:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  8032dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032df:	8a 00                	mov    (%eax),%al
  8032e1:	3c 0b                	cmp    $0xb,%al
  8032e3:	75 20                	jne    803305 <free_block+0x17a>
			block->level =0;
  8032e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032e8:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  8032eb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032ee:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  8032f2:	83 ec 0c             	sub    $0xc,%esp
  8032f5:	ff 75 f4             	pushl  -0xc(%ebp)
  8032f8:	e8 23 e9 ff ff       	call   801c20 <delete_buddy_space>
  8032fd:	83 c4 10             	add    $0x10,%esp
			return;
  803300:	e9 d6 00 00 00       	jmp    8033db <free_block+0x250>
		}
		block->level++;
  803305:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803308:	8a 00                	mov    (%eax),%al
  80330a:	8d 50 01             	lea    0x1(%eax),%edx
  80330d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803310:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  803312:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803315:	8a 00                	mov    (%eax),%al
  803317:	3c 0b                	cmp    $0xb,%al
  803319:	0f 86 98 fe ff ff    	jbe    8031b7 <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  80331f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803322:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  803326:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80332a:	75 17                	jne    803343 <free_block+0x1b8>
  80332c:	83 ec 04             	sub    $0x4,%esp
  80332f:	68 10 42 80 00       	push   $0x804210
  803334:	68 8c 00 00 00       	push   $0x8c
  803339:	68 d7 41 80 00       	push   $0x8041d7
  80333e:	e8 a4 d6 ff ff       	call   8009e7 <_panic>
  803343:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803346:	8a 00                	mov    (%eax),%al
  803348:	0f b6 c0             	movzbl %al,%eax
  80334b:	c1 e0 04             	shl    $0x4,%eax
  80334e:	05 64 50 90 00       	add    $0x905064,%eax
  803353:	8b 10                	mov    (%eax),%edx
  803355:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803358:	89 50 06             	mov    %edx,0x6(%eax)
  80335b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80335e:	8b 40 06             	mov    0x6(%eax),%eax
  803361:	85 c0                	test   %eax,%eax
  803363:	74 1a                	je     80337f <free_block+0x1f4>
  803365:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803368:	8a 00                	mov    (%eax),%al
  80336a:	0f b6 c0             	movzbl %al,%eax
  80336d:	c1 e0 04             	shl    $0x4,%eax
  803370:	05 64 50 90 00       	add    $0x905064,%eax
  803375:	8b 00                	mov    (%eax),%eax
  803377:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80337a:	89 50 02             	mov    %edx,0x2(%eax)
  80337d:	eb 16                	jmp    803395 <free_block+0x20a>
  80337f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803382:	8a 00                	mov    (%eax),%al
  803384:	0f b6 c0             	movzbl %al,%eax
  803387:	c1 e0 04             	shl    $0x4,%eax
  80338a:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  803390:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803393:	89 02                	mov    %eax,(%edx)
  803395:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803398:	8a 00                	mov    (%eax),%al
  80339a:	0f b6 c0             	movzbl %al,%eax
  80339d:	c1 e0 04             	shl    $0x4,%eax
  8033a0:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  8033a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033a9:	89 02                	mov    %eax,(%edx)
  8033ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033ae:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8033b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033b8:	8a 00                	mov    (%eax),%al
  8033ba:	0f b6 c0             	movzbl %al,%eax
  8033bd:	89 c2                	mov    %eax,%edx
  8033bf:	c1 e2 04             	shl    $0x4,%edx
  8033c2:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  8033c8:	8b 12                	mov    (%edx),%edx
  8033ca:	42                   	inc    %edx
  8033cb:	c1 e0 04             	shl    $0x4,%eax
  8033ce:	05 6c 50 90 00       	add    $0x90506c,%eax
  8033d3:	89 10                	mov    %edx,(%eax)
  8033d5:	eb 04                	jmp    8033db <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  8033d7:	90                   	nop
  8033d8:	eb 01                	jmp    8033db <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  8033da:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  8033db:	c9                   	leave  
  8033dc:	c3                   	ret    

008033dd <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  8033dd:	55                   	push   %ebp
  8033de:	89 e5                	mov    %esp,%ebp
  8033e0:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  8033e3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8033e7:	75 13                	jne    8033fc <realloc_block+0x1f>
  8033e9:	83 ec 0c             	sub    $0xc,%esp
  8033ec:	ff 75 0c             	pushl  0xc(%ebp)
  8033ef:	e8 31 fa ff ff       	call   802e25 <alloc_block>
  8033f4:	83 c4 10             	add    $0x10,%esp
  8033f7:	e9 cb 01 00 00       	jmp    8035c7 <realloc_block+0x1ea>
	if (newSize == 0) {
  8033fc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803400:	75 18                	jne    80341a <realloc_block+0x3d>
		free_block(va);
  803402:	83 ec 0c             	sub    $0xc,%esp
  803405:	ff 75 08             	pushl  0x8(%ebp)
  803408:	e8 7e fd ff ff       	call   80318b <free_block>
  80340d:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803410:	b8 00 00 00 00       	mov    $0x0,%eax
  803415:	e9 ad 01 00 00       	jmp    8035c7 <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  80341a:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  803421:	76 0a                	jbe    80342d <realloc_block+0x50>
  803423:	b8 00 00 00 00       	mov    $0x0,%eax
  803428:	e9 9a 01 00 00       	jmp    8035c7 <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  80342d:	8b 45 08             	mov    0x8(%ebp),%eax
  803430:	83 e8 0a             	sub    $0xa,%eax
  803433:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  803436:	8b 45 0c             	mov    0xc(%ebp),%eax
  803439:	83 c0 0a             	add    $0xa,%eax
  80343c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  80343f:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  803443:	eb 07                	jmp    80344c <realloc_block+0x6f>
  803445:	8a 45 f7             	mov    -0x9(%ebp),%al
  803448:	40                   	inc    %eax
  803449:	88 45 f7             	mov    %al,-0x9(%ebp)
  80344c:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  803450:	ba 01 00 00 00       	mov    $0x1,%edx
  803455:	88 c1                	mov    %al,%cl
  803457:	d3 e2                	shl    %cl,%edx
  803459:	89 d0                	mov    %edx,%eax
  80345b:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80345e:	72 e5                	jb     803445 <realloc_block+0x68>
	if (newLevel <= block->level) {
  803460:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803463:	8a 00                	mov    (%eax),%al
  803465:	3a 45 f7             	cmp    -0x9(%ebp),%al
  803468:	0f 82 02 01 00 00    	jb     803570 <realloc_block+0x193>
		while (block->level > newLevel) {
  80346e:	e9 ea 00 00 00       	jmp    80355d <realloc_block+0x180>
			block->level--;
  803473:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803476:	8a 00                	mov    (%eax),%al
  803478:	8d 50 ff             	lea    -0x1(%eax),%edx
  80347b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80347e:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  803480:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803483:	8a 00                	mov    (%eax),%al
  803485:	0f b6 c0             	movzbl %al,%eax
  803488:	ba 01 00 00 00       	mov    $0x1,%edx
  80348d:	88 c1                	mov    %al,%cl
  80348f:	d3 e2                	shl    %cl,%edx
  803491:	89 d0                	mov    %edx,%eax
  803493:	89 c2                	mov    %eax,%edx
  803495:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803498:	01 d0                	add    %edx,%eax
  80349a:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  80349d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034a0:	8a 10                	mov    (%eax),%dl
  8034a2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034a5:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  8034a7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034aa:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  8034ae:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8034b2:	75 17                	jne    8034cb <realloc_block+0xee>
  8034b4:	83 ec 04             	sub    $0x4,%esp
  8034b7:	68 b4 41 80 00       	push   $0x8041b4
  8034bc:	68 ab 00 00 00       	push   $0xab
  8034c1:	68 d7 41 80 00       	push   $0x8041d7
  8034c6:	e8 1c d5 ff ff       	call   8009e7 <_panic>
  8034cb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034ce:	8a 00                	mov    (%eax),%al
  8034d0:	0f b6 c0             	movzbl %al,%eax
  8034d3:	c1 e0 04             	shl    $0x4,%eax
  8034d6:	05 60 50 90 00       	add    $0x905060,%eax
  8034db:	8b 10                	mov    (%eax),%edx
  8034dd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034e0:	89 50 02             	mov    %edx,0x2(%eax)
  8034e3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034e6:	8b 40 02             	mov    0x2(%eax),%eax
  8034e9:	85 c0                	test   %eax,%eax
  8034eb:	74 1a                	je     803507 <realloc_block+0x12a>
  8034ed:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034f0:	8a 00                	mov    (%eax),%al
  8034f2:	0f b6 c0             	movzbl %al,%eax
  8034f5:	c1 e0 04             	shl    $0x4,%eax
  8034f8:	05 60 50 90 00       	add    $0x905060,%eax
  8034fd:	8b 00                	mov    (%eax),%eax
  8034ff:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803502:	89 50 06             	mov    %edx,0x6(%eax)
  803505:	eb 16                	jmp    80351d <realloc_block+0x140>
  803507:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80350a:	8a 00                	mov    (%eax),%al
  80350c:	0f b6 c0             	movzbl %al,%eax
  80350f:	c1 e0 04             	shl    $0x4,%eax
  803512:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  803518:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80351b:	89 02                	mov    %eax,(%edx)
  80351d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803520:	8a 00                	mov    (%eax),%al
  803522:	0f b6 c0             	movzbl %al,%eax
  803525:	c1 e0 04             	shl    $0x4,%eax
  803528:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  80352e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803531:	89 02                	mov    %eax,(%edx)
  803533:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803536:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80353d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803540:	8a 00                	mov    (%eax),%al
  803542:	0f b6 c0             	movzbl %al,%eax
  803545:	89 c2                	mov    %eax,%edx
  803547:	c1 e2 04             	shl    $0x4,%edx
  80354a:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803550:	8b 12                	mov    (%edx),%edx
  803552:	42                   	inc    %edx
  803553:	c1 e0 04             	shl    $0x4,%eax
  803556:	05 6c 50 90 00       	add    $0x90506c,%eax
  80355b:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  80355d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803560:	8a 00                	mov    (%eax),%al
  803562:	3a 45 f7             	cmp    -0x9(%ebp),%al
  803565:	0f 87 08 ff ff ff    	ja     803473 <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  80356b:	8b 45 08             	mov    0x8(%ebp),%eax
  80356e:	eb 57                	jmp    8035c7 <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  803570:	83 ec 0c             	sub    $0xc,%esp
  803573:	ff 75 0c             	pushl  0xc(%ebp)
  803576:	e8 aa f8 ff ff       	call   802e25 <alloc_block>
  80357b:	83 c4 10             	add    $0x10,%esp
  80357e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  803581:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803585:	75 07                	jne    80358e <realloc_block+0x1b1>
  803587:	b8 00 00 00 00       	mov    $0x0,%eax
  80358c:	eb 39                	jmp    8035c7 <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  80358e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803591:	8a 00                	mov    (%eax),%al
  803593:	0f b6 c0             	movzbl %al,%eax
  803596:	ba 01 00 00 00       	mov    $0x1,%edx
  80359b:	88 c1                	mov    %al,%cl
  80359d:	d3 e2                	shl    %cl,%edx
  80359f:	89 d0                	mov    %edx,%eax
  8035a1:	83 e8 0a             	sub    $0xa,%eax
  8035a4:	83 ec 04             	sub    $0x4,%esp
  8035a7:	50                   	push   %eax
  8035a8:	ff 75 08             	pushl  0x8(%ebp)
  8035ab:	ff 75 e4             	pushl  -0x1c(%ebp)
  8035ae:	e8 6c e0 ff ff       	call   80161f <memcpy>
  8035b3:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  8035b6:	83 ec 0c             	sub    $0xc,%esp
  8035b9:	ff 75 08             	pushl  0x8(%ebp)
  8035bc:	e8 ca fb ff ff       	call   80318b <free_block>
  8035c1:	83 c4 10             	add    $0x10,%esp
	return newVA;
  8035c4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  8035c7:	c9                   	leave  
  8035c8:	c3                   	ret    
  8035c9:	66 90                	xchg   %ax,%ax
  8035cb:	90                   	nop

008035cc <__udivdi3>:
  8035cc:	55                   	push   %ebp
  8035cd:	57                   	push   %edi
  8035ce:	56                   	push   %esi
  8035cf:	53                   	push   %ebx
  8035d0:	83 ec 1c             	sub    $0x1c,%esp
  8035d3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8035d7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8035db:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8035df:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8035e3:	89 ca                	mov    %ecx,%edx
  8035e5:	89 f8                	mov    %edi,%eax
  8035e7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8035eb:	85 f6                	test   %esi,%esi
  8035ed:	75 2d                	jne    80361c <__udivdi3+0x50>
  8035ef:	39 cf                	cmp    %ecx,%edi
  8035f1:	77 65                	ja     803658 <__udivdi3+0x8c>
  8035f3:	89 fd                	mov    %edi,%ebp
  8035f5:	85 ff                	test   %edi,%edi
  8035f7:	75 0b                	jne    803604 <__udivdi3+0x38>
  8035f9:	b8 01 00 00 00       	mov    $0x1,%eax
  8035fe:	31 d2                	xor    %edx,%edx
  803600:	f7 f7                	div    %edi
  803602:	89 c5                	mov    %eax,%ebp
  803604:	31 d2                	xor    %edx,%edx
  803606:	89 c8                	mov    %ecx,%eax
  803608:	f7 f5                	div    %ebp
  80360a:	89 c1                	mov    %eax,%ecx
  80360c:	89 d8                	mov    %ebx,%eax
  80360e:	f7 f5                	div    %ebp
  803610:	89 cf                	mov    %ecx,%edi
  803612:	89 fa                	mov    %edi,%edx
  803614:	83 c4 1c             	add    $0x1c,%esp
  803617:	5b                   	pop    %ebx
  803618:	5e                   	pop    %esi
  803619:	5f                   	pop    %edi
  80361a:	5d                   	pop    %ebp
  80361b:	c3                   	ret    
  80361c:	39 ce                	cmp    %ecx,%esi
  80361e:	77 28                	ja     803648 <__udivdi3+0x7c>
  803620:	0f bd fe             	bsr    %esi,%edi
  803623:	83 f7 1f             	xor    $0x1f,%edi
  803626:	75 40                	jne    803668 <__udivdi3+0x9c>
  803628:	39 ce                	cmp    %ecx,%esi
  80362a:	72 0a                	jb     803636 <__udivdi3+0x6a>
  80362c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803630:	0f 87 9e 00 00 00    	ja     8036d4 <__udivdi3+0x108>
  803636:	b8 01 00 00 00       	mov    $0x1,%eax
  80363b:	89 fa                	mov    %edi,%edx
  80363d:	83 c4 1c             	add    $0x1c,%esp
  803640:	5b                   	pop    %ebx
  803641:	5e                   	pop    %esi
  803642:	5f                   	pop    %edi
  803643:	5d                   	pop    %ebp
  803644:	c3                   	ret    
  803645:	8d 76 00             	lea    0x0(%esi),%esi
  803648:	31 ff                	xor    %edi,%edi
  80364a:	31 c0                	xor    %eax,%eax
  80364c:	89 fa                	mov    %edi,%edx
  80364e:	83 c4 1c             	add    $0x1c,%esp
  803651:	5b                   	pop    %ebx
  803652:	5e                   	pop    %esi
  803653:	5f                   	pop    %edi
  803654:	5d                   	pop    %ebp
  803655:	c3                   	ret    
  803656:	66 90                	xchg   %ax,%ax
  803658:	89 d8                	mov    %ebx,%eax
  80365a:	f7 f7                	div    %edi
  80365c:	31 ff                	xor    %edi,%edi
  80365e:	89 fa                	mov    %edi,%edx
  803660:	83 c4 1c             	add    $0x1c,%esp
  803663:	5b                   	pop    %ebx
  803664:	5e                   	pop    %esi
  803665:	5f                   	pop    %edi
  803666:	5d                   	pop    %ebp
  803667:	c3                   	ret    
  803668:	bd 20 00 00 00       	mov    $0x20,%ebp
  80366d:	89 eb                	mov    %ebp,%ebx
  80366f:	29 fb                	sub    %edi,%ebx
  803671:	89 f9                	mov    %edi,%ecx
  803673:	d3 e6                	shl    %cl,%esi
  803675:	89 c5                	mov    %eax,%ebp
  803677:	88 d9                	mov    %bl,%cl
  803679:	d3 ed                	shr    %cl,%ebp
  80367b:	89 e9                	mov    %ebp,%ecx
  80367d:	09 f1                	or     %esi,%ecx
  80367f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803683:	89 f9                	mov    %edi,%ecx
  803685:	d3 e0                	shl    %cl,%eax
  803687:	89 c5                	mov    %eax,%ebp
  803689:	89 d6                	mov    %edx,%esi
  80368b:	88 d9                	mov    %bl,%cl
  80368d:	d3 ee                	shr    %cl,%esi
  80368f:	89 f9                	mov    %edi,%ecx
  803691:	d3 e2                	shl    %cl,%edx
  803693:	8b 44 24 08          	mov    0x8(%esp),%eax
  803697:	88 d9                	mov    %bl,%cl
  803699:	d3 e8                	shr    %cl,%eax
  80369b:	09 c2                	or     %eax,%edx
  80369d:	89 d0                	mov    %edx,%eax
  80369f:	89 f2                	mov    %esi,%edx
  8036a1:	f7 74 24 0c          	divl   0xc(%esp)
  8036a5:	89 d6                	mov    %edx,%esi
  8036a7:	89 c3                	mov    %eax,%ebx
  8036a9:	f7 e5                	mul    %ebp
  8036ab:	39 d6                	cmp    %edx,%esi
  8036ad:	72 19                	jb     8036c8 <__udivdi3+0xfc>
  8036af:	74 0b                	je     8036bc <__udivdi3+0xf0>
  8036b1:	89 d8                	mov    %ebx,%eax
  8036b3:	31 ff                	xor    %edi,%edi
  8036b5:	e9 58 ff ff ff       	jmp    803612 <__udivdi3+0x46>
  8036ba:	66 90                	xchg   %ax,%ax
  8036bc:	8b 54 24 08          	mov    0x8(%esp),%edx
  8036c0:	89 f9                	mov    %edi,%ecx
  8036c2:	d3 e2                	shl    %cl,%edx
  8036c4:	39 c2                	cmp    %eax,%edx
  8036c6:	73 e9                	jae    8036b1 <__udivdi3+0xe5>
  8036c8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8036cb:	31 ff                	xor    %edi,%edi
  8036cd:	e9 40 ff ff ff       	jmp    803612 <__udivdi3+0x46>
  8036d2:	66 90                	xchg   %ax,%ax
  8036d4:	31 c0                	xor    %eax,%eax
  8036d6:	e9 37 ff ff ff       	jmp    803612 <__udivdi3+0x46>
  8036db:	90                   	nop

008036dc <__umoddi3>:
  8036dc:	55                   	push   %ebp
  8036dd:	57                   	push   %edi
  8036de:	56                   	push   %esi
  8036df:	53                   	push   %ebx
  8036e0:	83 ec 1c             	sub    $0x1c,%esp
  8036e3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8036e7:	8b 74 24 34          	mov    0x34(%esp),%esi
  8036eb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8036ef:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8036f3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8036f7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8036fb:	89 f3                	mov    %esi,%ebx
  8036fd:	89 fa                	mov    %edi,%edx
  8036ff:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803703:	89 34 24             	mov    %esi,(%esp)
  803706:	85 c0                	test   %eax,%eax
  803708:	75 1a                	jne    803724 <__umoddi3+0x48>
  80370a:	39 f7                	cmp    %esi,%edi
  80370c:	0f 86 a2 00 00 00    	jbe    8037b4 <__umoddi3+0xd8>
  803712:	89 c8                	mov    %ecx,%eax
  803714:	89 f2                	mov    %esi,%edx
  803716:	f7 f7                	div    %edi
  803718:	89 d0                	mov    %edx,%eax
  80371a:	31 d2                	xor    %edx,%edx
  80371c:	83 c4 1c             	add    $0x1c,%esp
  80371f:	5b                   	pop    %ebx
  803720:	5e                   	pop    %esi
  803721:	5f                   	pop    %edi
  803722:	5d                   	pop    %ebp
  803723:	c3                   	ret    
  803724:	39 f0                	cmp    %esi,%eax
  803726:	0f 87 ac 00 00 00    	ja     8037d8 <__umoddi3+0xfc>
  80372c:	0f bd e8             	bsr    %eax,%ebp
  80372f:	83 f5 1f             	xor    $0x1f,%ebp
  803732:	0f 84 ac 00 00 00    	je     8037e4 <__umoddi3+0x108>
  803738:	bf 20 00 00 00       	mov    $0x20,%edi
  80373d:	29 ef                	sub    %ebp,%edi
  80373f:	89 fe                	mov    %edi,%esi
  803741:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803745:	89 e9                	mov    %ebp,%ecx
  803747:	d3 e0                	shl    %cl,%eax
  803749:	89 d7                	mov    %edx,%edi
  80374b:	89 f1                	mov    %esi,%ecx
  80374d:	d3 ef                	shr    %cl,%edi
  80374f:	09 c7                	or     %eax,%edi
  803751:	89 e9                	mov    %ebp,%ecx
  803753:	d3 e2                	shl    %cl,%edx
  803755:	89 14 24             	mov    %edx,(%esp)
  803758:	89 d8                	mov    %ebx,%eax
  80375a:	d3 e0                	shl    %cl,%eax
  80375c:	89 c2                	mov    %eax,%edx
  80375e:	8b 44 24 08          	mov    0x8(%esp),%eax
  803762:	d3 e0                	shl    %cl,%eax
  803764:	89 44 24 04          	mov    %eax,0x4(%esp)
  803768:	8b 44 24 08          	mov    0x8(%esp),%eax
  80376c:	89 f1                	mov    %esi,%ecx
  80376e:	d3 e8                	shr    %cl,%eax
  803770:	09 d0                	or     %edx,%eax
  803772:	d3 eb                	shr    %cl,%ebx
  803774:	89 da                	mov    %ebx,%edx
  803776:	f7 f7                	div    %edi
  803778:	89 d3                	mov    %edx,%ebx
  80377a:	f7 24 24             	mull   (%esp)
  80377d:	89 c6                	mov    %eax,%esi
  80377f:	89 d1                	mov    %edx,%ecx
  803781:	39 d3                	cmp    %edx,%ebx
  803783:	0f 82 87 00 00 00    	jb     803810 <__umoddi3+0x134>
  803789:	0f 84 91 00 00 00    	je     803820 <__umoddi3+0x144>
  80378f:	8b 54 24 04          	mov    0x4(%esp),%edx
  803793:	29 f2                	sub    %esi,%edx
  803795:	19 cb                	sbb    %ecx,%ebx
  803797:	89 d8                	mov    %ebx,%eax
  803799:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  80379d:	d3 e0                	shl    %cl,%eax
  80379f:	89 e9                	mov    %ebp,%ecx
  8037a1:	d3 ea                	shr    %cl,%edx
  8037a3:	09 d0                	or     %edx,%eax
  8037a5:	89 e9                	mov    %ebp,%ecx
  8037a7:	d3 eb                	shr    %cl,%ebx
  8037a9:	89 da                	mov    %ebx,%edx
  8037ab:	83 c4 1c             	add    $0x1c,%esp
  8037ae:	5b                   	pop    %ebx
  8037af:	5e                   	pop    %esi
  8037b0:	5f                   	pop    %edi
  8037b1:	5d                   	pop    %ebp
  8037b2:	c3                   	ret    
  8037b3:	90                   	nop
  8037b4:	89 fd                	mov    %edi,%ebp
  8037b6:	85 ff                	test   %edi,%edi
  8037b8:	75 0b                	jne    8037c5 <__umoddi3+0xe9>
  8037ba:	b8 01 00 00 00       	mov    $0x1,%eax
  8037bf:	31 d2                	xor    %edx,%edx
  8037c1:	f7 f7                	div    %edi
  8037c3:	89 c5                	mov    %eax,%ebp
  8037c5:	89 f0                	mov    %esi,%eax
  8037c7:	31 d2                	xor    %edx,%edx
  8037c9:	f7 f5                	div    %ebp
  8037cb:	89 c8                	mov    %ecx,%eax
  8037cd:	f7 f5                	div    %ebp
  8037cf:	89 d0                	mov    %edx,%eax
  8037d1:	e9 44 ff ff ff       	jmp    80371a <__umoddi3+0x3e>
  8037d6:	66 90                	xchg   %ax,%ax
  8037d8:	89 c8                	mov    %ecx,%eax
  8037da:	89 f2                	mov    %esi,%edx
  8037dc:	83 c4 1c             	add    $0x1c,%esp
  8037df:	5b                   	pop    %ebx
  8037e0:	5e                   	pop    %esi
  8037e1:	5f                   	pop    %edi
  8037e2:	5d                   	pop    %ebp
  8037e3:	c3                   	ret    
  8037e4:	3b 04 24             	cmp    (%esp),%eax
  8037e7:	72 06                	jb     8037ef <__umoddi3+0x113>
  8037e9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8037ed:	77 0f                	ja     8037fe <__umoddi3+0x122>
  8037ef:	89 f2                	mov    %esi,%edx
  8037f1:	29 f9                	sub    %edi,%ecx
  8037f3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8037f7:	89 14 24             	mov    %edx,(%esp)
  8037fa:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8037fe:	8b 44 24 04          	mov    0x4(%esp),%eax
  803802:	8b 14 24             	mov    (%esp),%edx
  803805:	83 c4 1c             	add    $0x1c,%esp
  803808:	5b                   	pop    %ebx
  803809:	5e                   	pop    %esi
  80380a:	5f                   	pop    %edi
  80380b:	5d                   	pop    %ebp
  80380c:	c3                   	ret    
  80380d:	8d 76 00             	lea    0x0(%esi),%esi
  803810:	2b 04 24             	sub    (%esp),%eax
  803813:	19 fa                	sbb    %edi,%edx
  803815:	89 d1                	mov    %edx,%ecx
  803817:	89 c6                	mov    %eax,%esi
  803819:	e9 71 ff ff ff       	jmp    80378f <__umoddi3+0xb3>
  80381e:	66 90                	xchg   %ax,%ax
  803820:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803824:	72 ea                	jb     803810 <__umoddi3+0x134>
  803826:	89 d9                	mov    %ebx,%ecx
  803828:	e9 62 ff ff ff       	jmp    80378f <__umoddi3+0xb3>
