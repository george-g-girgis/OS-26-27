
obj/user/sc_ms_noleak:     file format elf32-i386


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
  800031:	e8 25 07 00 00       	call   80075b <libmain>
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
  800041:	e8 10 28 00 00       	call   802856 <sys_lock_cons>

		cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 20 38 80 00       	push   $0x803820
  80004e:	e8 52 0c 00 00       	call   800ca5 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 22 38 80 00       	push   $0x803822
  80005e:	e8 42 0c 00 00       	call   800ca5 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 38 38 80 00       	push   $0x803838
  80006e:	e8 32 0c 00 00       	call   800ca5 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 22 38 80 00       	push   $0x803822
  80007e:	e8 22 0c 00 00       	call   800ca5 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 20 38 80 00       	push   $0x803820
  80008e:	e8 12 0c 00 00       	call   800ca5 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp
		//readline("Enter the number of elements: ", Line);
		int NumOfElements = 100000 ;
  800096:	c7 45 f0 a0 86 01 00 	movl   $0x186a0,-0x10(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  80009d:	83 ec 08             	sub    $0x8,%esp
  8000a0:	ff 75 f0             	pushl  -0x10(%ebp)
  8000a3:	68 50 38 80 00       	push   $0x803850
  8000a8:	e8 f8 0b 00 00       	call   800ca5 <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp

		cprintf("Chose the initialization method:\n") ;
  8000b0:	83 ec 0c             	sub    $0xc,%esp
  8000b3:	68 74 38 80 00       	push   $0x803874
  8000b8:	e8 e8 0b 00 00       	call   800ca5 <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	68 96 38 80 00       	push   $0x803896
  8000c8:	e8 d8 0b 00 00       	call   800ca5 <cprintf>
  8000cd:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000d0:	83 ec 0c             	sub    $0xc,%esp
  8000d3:	68 a4 38 80 00       	push   $0x8038a4
  8000d8:	e8 c8 0b 00 00       	call   800ca5 <cprintf>
  8000dd:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000e0:	83 ec 0c             	sub    $0xc,%esp
  8000e3:	68 b3 38 80 00       	push   $0x8038b3
  8000e8:	e8 b8 0b 00 00       	call   800ca5 <cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000f0:	83 ec 0c             	sub    $0xc,%esp
  8000f3:	68 c3 38 80 00       	push   $0x8038c3
  8000f8:	e8 a8 0b 00 00       	call   800ca5 <cprintf>
  8000fd:	83 c4 10             	add    $0x10,%esp
			//Chose = getchar() ;
			Chose = 'c';
  800100:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
			cputchar(Chose);
  800104:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800108:	83 ec 0c             	sub    $0xc,%esp
  80010b:	50                   	push   %eax
  80010c:	e8 08 06 00 00       	call   800719 <cputchar>
  800111:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800114:	83 ec 0c             	sub    $0xc,%esp
  800117:	6a 0a                	push   $0xa
  800119:	e8 fb 05 00 00       	call   800719 <cputchar>
  80011e:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800121:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  800125:	74 0c                	je     800133 <_main+0xfb>
  800127:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  80012b:	74 06                	je     800133 <_main+0xfb>
  80012d:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  800131:	75 bd                	jne    8000f0 <_main+0xb8>

		//2012: lock the interrupt
		sys_unlock_cons();
  800133:	e8 38 27 00 00       	call   802870 <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800138:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80013b:	c1 e0 02             	shl    $0x2,%eax
  80013e:	83 ec 0c             	sub    $0xc,%esp
  800141:	50                   	push   %eax
  800142:	e8 fc 1a 00 00       	call   801c43 <malloc>
  800147:	83 c4 10             	add    $0x10,%esp
  80014a:	89 45 ec             	mov    %eax,-0x14(%ebp)

		int  i ;
		switch (Chose)
  80014d:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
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
  800163:	ff 75 f0             	pushl  -0x10(%ebp)
  800166:	ff 75 ec             	pushl  -0x14(%ebp)
  800169:	e8 f5 01 00 00       	call   800363 <InitializeAscending>
  80016e:	83 c4 10             	add    $0x10,%esp
			break ;
  800171:	eb 37                	jmp    8001aa <_main+0x172>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  800173:	83 ec 08             	sub    $0x8,%esp
  800176:	ff 75 f0             	pushl  -0x10(%ebp)
  800179:	ff 75 ec             	pushl  -0x14(%ebp)
  80017c:	e8 13 02 00 00       	call   800394 <InitializeIdentical>
  800181:	83 c4 10             	add    $0x10,%esp
			break ;
  800184:	eb 24                	jmp    8001aa <_main+0x172>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  800186:	83 ec 08             	sub    $0x8,%esp
  800189:	ff 75 f0             	pushl  -0x10(%ebp)
  80018c:	ff 75 ec             	pushl  -0x14(%ebp)
  80018f:	e8 35 02 00 00       	call   8003c9 <InitializeSemiRandom>
  800194:	83 c4 10             	add    $0x10,%esp
			break ;
  800197:	eb 11                	jmp    8001aa <_main+0x172>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  800199:	83 ec 08             	sub    $0x8,%esp
  80019c:	ff 75 f0             	pushl  -0x10(%ebp)
  80019f:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a2:	e8 22 02 00 00       	call   8003c9 <InitializeSemiRandom>
  8001a7:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  8001aa:	83 ec 04             	sub    $0x4,%esp
  8001ad:	ff 75 f0             	pushl  -0x10(%ebp)
  8001b0:	6a 01                	push   $0x1
  8001b2:	ff 75 ec             	pushl  -0x14(%ebp)
  8001b5:	e8 ee 02 00 00       	call   8004a8 <MSort>
  8001ba:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001bd:	e8 94 26 00 00       	call   802856 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001c2:	83 ec 0c             	sub    $0xc,%esp
  8001c5:	68 cc 38 80 00       	push   $0x8038cc
  8001ca:	e8 d6 0a 00 00       	call   800ca5 <cprintf>
  8001cf:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001d2:	e8 99 26 00 00       	call   802870 <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001d7:	83 ec 08             	sub    $0x8,%esp
  8001da:	ff 75 f0             	pushl  -0x10(%ebp)
  8001dd:	ff 75 ec             	pushl  -0x14(%ebp)
  8001e0:	e8 d4 00 00 00       	call   8002b9 <CheckSorted>
  8001e5:	83 c4 10             	add    $0x10,%esp
  8001e8:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001eb:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8001ef:	75 14                	jne    800205 <_main+0x1cd>
  8001f1:	83 ec 04             	sub    $0x4,%esp
  8001f4:	68 00 39 80 00       	push   $0x803900
  8001f9:	6a 4e                	push   $0x4e
  8001fb:	68 22 39 80 00       	push   $0x803922
  800200:	e8 d2 07 00 00       	call   8009d7 <_panic>
		else
		{
			sys_lock_cons();
  800205:	e8 4c 26 00 00       	call   802856 <sys_lock_cons>
			cprintf("===============================================\n") ;
  80020a:	83 ec 0c             	sub    $0xc,%esp
  80020d:	68 38 39 80 00       	push   $0x803938
  800212:	e8 8e 0a 00 00       	call   800ca5 <cprintf>
  800217:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  80021a:	83 ec 0c             	sub    $0xc,%esp
  80021d:	68 6c 39 80 00       	push   $0x80396c
  800222:	e8 7e 0a 00 00       	call   800ca5 <cprintf>
  800227:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  80022a:	83 ec 0c             	sub    $0xc,%esp
  80022d:	68 a0 39 80 00       	push   $0x8039a0
  800232:	e8 6e 0a 00 00       	call   800ca5 <cprintf>
  800237:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  80023a:	e8 31 26 00 00       	call   802870 <sys_unlock_cons>
		}

		free(Elements) ;
  80023f:	83 ec 0c             	sub    $0xc,%esp
  800242:	ff 75 ec             	pushl  -0x14(%ebp)
  800245:	e8 b5 1b 00 00       	call   801dff <free>
  80024a:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80024d:	e8 04 26 00 00       	call   802856 <sys_lock_cons>
			Chose = 0 ;
  800252:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800256:	eb 3e                	jmp    800296 <_main+0x25e>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800258:	83 ec 0c             	sub    $0xc,%esp
  80025b:	68 d2 39 80 00       	push   $0x8039d2
  800260:	e8 40 0a 00 00       	call   800ca5 <cprintf>
  800265:	83 c4 10             	add    $0x10,%esp
				Chose = 'n' ;
  800268:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
				cputchar(Chose);
  80026c:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800270:	83 ec 0c             	sub    $0xc,%esp
  800273:	50                   	push   %eax
  800274:	e8 a0 04 00 00       	call   800719 <cputchar>
  800279:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80027c:	83 ec 0c             	sub    $0xc,%esp
  80027f:	6a 0a                	push   $0xa
  800281:	e8 93 04 00 00       	call   800719 <cputchar>
  800286:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800289:	83 ec 0c             	sub    $0xc,%esp
  80028c:	6a 0a                	push   $0xa
  80028e:	e8 86 04 00 00       	call   800719 <cputchar>
  800293:	83 c4 10             	add    $0x10,%esp

		free(Elements) ;

		sys_lock_cons();
			Chose = 0 ;
			while (Chose != 'y' && Chose != 'n')
  800296:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  80029a:	74 06                	je     8002a2 <_main+0x26a>
  80029c:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  8002a0:	75 b6                	jne    800258 <_main+0x220>
				Chose = 'n' ;
				cputchar(Chose);
				cputchar('\n');
				cputchar('\n');
			}
		sys_unlock_cons();
  8002a2:	e8 c9 25 00 00       	call   802870 <sys_unlock_cons>

	} while (Chose == 'y');
  8002a7:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002ab:	0f 84 90 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  8002b1:	e8 20 29 00 00       	call   802bd6 <inctst>

}
  8002b6:	90                   	nop
  8002b7:	c9                   	leave  
  8002b8:	c3                   	ret    

008002b9 <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8002b9:	55                   	push   %ebp
  8002ba:	89 e5                	mov    %esp,%ebp
  8002bc:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8002bf:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002c6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8002cd:	eb 33                	jmp    800302 <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8002cf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002d2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8002dc:	01 d0                	add    %edx,%eax
  8002de:	8b 10                	mov    (%eax),%edx
  8002e0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002e3:	40                   	inc    %eax
  8002e4:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8002ee:	01 c8                	add    %ecx,%eax
  8002f0:	8b 00                	mov    (%eax),%eax
  8002f2:	39 c2                	cmp    %eax,%edx
  8002f4:	7e 09                	jle    8002ff <CheckSorted+0x46>
		{
			Sorted = 0 ;
  8002f6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  8002fd:	eb 0c                	jmp    80030b <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002ff:	ff 45 f8             	incl   -0x8(%ebp)
  800302:	8b 45 0c             	mov    0xc(%ebp),%eax
  800305:	48                   	dec    %eax
  800306:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800309:	7f c4                	jg     8002cf <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  80030b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80030e:	c9                   	leave  
  80030f:	c3                   	ret    

00800310 <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  800310:	55                   	push   %ebp
  800311:	89 e5                	mov    %esp,%ebp
  800313:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800316:	8b 45 0c             	mov    0xc(%ebp),%eax
  800319:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800320:	8b 45 08             	mov    0x8(%ebp),%eax
  800323:	01 d0                	add    %edx,%eax
  800325:	8b 00                	mov    (%eax),%eax
  800327:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  80032a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80032d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800334:	8b 45 08             	mov    0x8(%ebp),%eax
  800337:	01 c2                	add    %eax,%edx
  800339:	8b 45 10             	mov    0x10(%ebp),%eax
  80033c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800343:	8b 45 08             	mov    0x8(%ebp),%eax
  800346:	01 c8                	add    %ecx,%eax
  800348:	8b 00                	mov    (%eax),%eax
  80034a:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  80034c:	8b 45 10             	mov    0x10(%ebp),%eax
  80034f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800356:	8b 45 08             	mov    0x8(%ebp),%eax
  800359:	01 c2                	add    %eax,%edx
  80035b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80035e:	89 02                	mov    %eax,(%edx)
}
  800360:	90                   	nop
  800361:	c9                   	leave  
  800362:	c3                   	ret    

00800363 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  800363:	55                   	push   %ebp
  800364:	89 e5                	mov    %esp,%ebp
  800366:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800369:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800370:	eb 17                	jmp    800389 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  800372:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800375:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80037c:	8b 45 08             	mov    0x8(%ebp),%eax
  80037f:	01 c2                	add    %eax,%edx
  800381:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800384:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800386:	ff 45 fc             	incl   -0x4(%ebp)
  800389:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80038c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80038f:	7c e1                	jl     800372 <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  800391:	90                   	nop
  800392:	c9                   	leave  
  800393:	c3                   	ret    

00800394 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  800394:	55                   	push   %ebp
  800395:	89 e5                	mov    %esp,%ebp
  800397:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  80039a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003a1:	eb 1b                	jmp    8003be <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8003a3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003a6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8003b0:	01 c2                	add    %eax,%edx
  8003b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003b5:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8003b8:	48                   	dec    %eax
  8003b9:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003bb:	ff 45 fc             	incl   -0x4(%ebp)
  8003be:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003c1:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8003c4:	7c dd                	jl     8003a3 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8003c6:	90                   	nop
  8003c7:	c9                   	leave  
  8003c8:	c3                   	ret    

008003c9 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8003c9:	55                   	push   %ebp
  8003ca:	89 e5                	mov    %esp,%ebp
  8003cc:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8003cf:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003d2:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8003d7:	f7 e9                	imul   %ecx
  8003d9:	c1 f9 1f             	sar    $0x1f,%ecx
  8003dc:	89 d0                	mov    %edx,%eax
  8003de:	29 c8                	sub    %ecx,%eax
  8003e0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8003e3:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8003e7:	75 07                	jne    8003f0 <InitializeSemiRandom+0x27>
			Repetition = 3;
  8003e9:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8003f0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003f7:	eb 1e                	jmp    800417 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  8003f9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003fc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800403:	8b 45 08             	mov    0x8(%ebp),%eax
  800406:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800409:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80040c:	99                   	cltd   
  80040d:	f7 7d f8             	idivl  -0x8(%ebp)
  800410:	89 d0                	mov    %edx,%eax
  800412:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
			Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800414:	ff 45 fc             	incl   -0x4(%ebp)
  800417:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80041a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80041d:	7c da                	jl     8003f9 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  80041f:	90                   	nop
  800420:	c9                   	leave  
  800421:	c3                   	ret    

00800422 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800422:	55                   	push   %ebp
  800423:	89 e5                	mov    %esp,%ebp
  800425:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800428:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80042f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800436:	eb 42                	jmp    80047a <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800438:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80043b:	99                   	cltd   
  80043c:	f7 7d f0             	idivl  -0x10(%ebp)
  80043f:	89 d0                	mov    %edx,%eax
  800441:	85 c0                	test   %eax,%eax
  800443:	75 10                	jne    800455 <PrintElements+0x33>
			cprintf("\n");
  800445:	83 ec 0c             	sub    $0xc,%esp
  800448:	68 20 38 80 00       	push   $0x803820
  80044d:	e8 53 08 00 00       	call   800ca5 <cprintf>
  800452:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800455:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800458:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80045f:	8b 45 08             	mov    0x8(%ebp),%eax
  800462:	01 d0                	add    %edx,%eax
  800464:	8b 00                	mov    (%eax),%eax
  800466:	83 ec 08             	sub    $0x8,%esp
  800469:	50                   	push   %eax
  80046a:	68 f0 39 80 00       	push   $0x8039f0
  80046f:	e8 31 08 00 00       	call   800ca5 <cprintf>
  800474:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800477:	ff 45 f4             	incl   -0xc(%ebp)
  80047a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80047d:	48                   	dec    %eax
  80047e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  800481:	7f b5                	jg     800438 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800483:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800486:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80048d:	8b 45 08             	mov    0x8(%ebp),%eax
  800490:	01 d0                	add    %edx,%eax
  800492:	8b 00                	mov    (%eax),%eax
  800494:	83 ec 08             	sub    $0x8,%esp
  800497:	50                   	push   %eax
  800498:	68 f5 39 80 00       	push   $0x8039f5
  80049d:	e8 03 08 00 00       	call   800ca5 <cprintf>
  8004a2:	83 c4 10             	add    $0x10,%esp

}
  8004a5:	90                   	nop
  8004a6:	c9                   	leave  
  8004a7:	c3                   	ret    

008004a8 <MSort>:


void MSort(int* A, int p, int r)
{
  8004a8:	55                   	push   %ebp
  8004a9:	89 e5                	mov    %esp,%ebp
  8004ab:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  8004ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004b1:	3b 45 10             	cmp    0x10(%ebp),%eax
  8004b4:	7d 54                	jge    80050a <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  8004b6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004b9:	8b 45 10             	mov    0x10(%ebp),%eax
  8004bc:	01 d0                	add    %edx,%eax
  8004be:	89 c2                	mov    %eax,%edx
  8004c0:	c1 ea 1f             	shr    $0x1f,%edx
  8004c3:	01 d0                	add    %edx,%eax
  8004c5:	d1 f8                	sar    %eax
  8004c7:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  8004ca:	83 ec 04             	sub    $0x4,%esp
  8004cd:	ff 75 f4             	pushl  -0xc(%ebp)
  8004d0:	ff 75 0c             	pushl  0xc(%ebp)
  8004d3:	ff 75 08             	pushl  0x8(%ebp)
  8004d6:	e8 cd ff ff ff       	call   8004a8 <MSort>
  8004db:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  8004de:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004e1:	40                   	inc    %eax
  8004e2:	83 ec 04             	sub    $0x4,%esp
  8004e5:	ff 75 10             	pushl  0x10(%ebp)
  8004e8:	50                   	push   %eax
  8004e9:	ff 75 08             	pushl  0x8(%ebp)
  8004ec:	e8 b7 ff ff ff       	call   8004a8 <MSort>
  8004f1:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  8004f4:	ff 75 10             	pushl  0x10(%ebp)
  8004f7:	ff 75 f4             	pushl  -0xc(%ebp)
  8004fa:	ff 75 0c             	pushl  0xc(%ebp)
  8004fd:	ff 75 08             	pushl  0x8(%ebp)
  800500:	e8 08 00 00 00       	call   80050d <Merge>
  800505:	83 c4 10             	add    $0x10,%esp
  800508:	eb 01                	jmp    80050b <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  80050a:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  80050b:	c9                   	leave  
  80050c:	c3                   	ret    

0080050d <Merge>:

void Merge(int* A, int p, int q, int r)
{
  80050d:	55                   	push   %ebp
  80050e:	89 e5                	mov    %esp,%ebp
  800510:	83 ec 38             	sub    $0x38,%esp
	int leftCapacity = q - p + 1;
  800513:	8b 45 10             	mov    0x10(%ebp),%eax
  800516:	2b 45 0c             	sub    0xc(%ebp),%eax
  800519:	40                   	inc    %eax
  80051a:	89 45 e0             	mov    %eax,-0x20(%ebp)

	int rightCapacity = r - q;
  80051d:	8b 45 14             	mov    0x14(%ebp),%eax
  800520:	2b 45 10             	sub    0x10(%ebp),%eax
  800523:	89 45 dc             	mov    %eax,-0x24(%ebp)

	int leftIndex = 0;
  800526:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	int rightIndex = 0;
  80052d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	int* Left = malloc(sizeof(int) * leftCapacity);
  800534:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800537:	c1 e0 02             	shl    $0x2,%eax
  80053a:	83 ec 0c             	sub    $0xc,%esp
  80053d:	50                   	push   %eax
  80053e:	e8 00 17 00 00       	call   801c43 <malloc>
  800543:	83 c4 10             	add    $0x10,%esp
  800546:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800549:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80054c:	c1 e0 02             	shl    $0x2,%eax
  80054f:	83 ec 0c             	sub    $0xc,%esp
  800552:	50                   	push   %eax
  800553:	e8 eb 16 00 00       	call   801c43 <malloc>
  800558:	83 c4 10             	add    $0x10,%esp
  80055b:	89 45 d4             	mov    %eax,-0x2c(%ebp)

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  80055e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800565:	eb 2f                	jmp    800596 <Merge+0x89>
	{
		Left[i] = A[p + i - 1];
  800567:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80056a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800571:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800574:	01 c2                	add    %eax,%edx
  800576:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800579:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80057c:	01 c8                	add    %ecx,%eax
  80057e:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800583:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80058a:	8b 45 08             	mov    0x8(%ebp),%eax
  80058d:	01 c8                	add    %ecx,%eax
  80058f:	8b 00                	mov    (%eax),%eax
  800591:	89 02                	mov    %eax,(%edx)
	int* Left = malloc(sizeof(int) * leftCapacity);

	int* Right = malloc(sizeof(int) * rightCapacity);

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  800593:	ff 45 ec             	incl   -0x14(%ebp)
  800596:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800599:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80059c:	7c c9                	jl     800567 <Merge+0x5a>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  80059e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005a5:	eb 2a                	jmp    8005d1 <Merge+0xc4>
	{
		Right[j] = A[q + j];
  8005a7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005aa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005b1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005b4:	01 c2                	add    %eax,%edx
  8005b6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8005b9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005bc:	01 c8                	add    %ecx,%eax
  8005be:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c8:	01 c8                	add    %ecx,%eax
  8005ca:	8b 00                	mov    (%eax),%eax
  8005cc:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005ce:	ff 45 e8             	incl   -0x18(%ebp)
  8005d1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005d4:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005d7:	7c ce                	jl     8005a7 <Merge+0x9a>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8005d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005dc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8005df:	e9 0a 01 00 00       	jmp    8006ee <Merge+0x1e1>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  8005e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005e7:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8005ea:	0f 8d 95 00 00 00    	jge    800685 <Merge+0x178>
  8005f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005f3:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005f6:	0f 8d 89 00 00 00    	jge    800685 <Merge+0x178>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  8005fc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005ff:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800606:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800609:	01 d0                	add    %edx,%eax
  80060b:	8b 10                	mov    (%eax),%edx
  80060d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800610:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800617:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80061a:	01 c8                	add    %ecx,%eax
  80061c:	8b 00                	mov    (%eax),%eax
  80061e:	39 c2                	cmp    %eax,%edx
  800620:	7d 33                	jge    800655 <Merge+0x148>
			{
				A[k - 1] = Left[leftIndex++];
  800622:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800625:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80062a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800631:	8b 45 08             	mov    0x8(%ebp),%eax
  800634:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800637:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80063a:	8d 50 01             	lea    0x1(%eax),%edx
  80063d:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800640:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800647:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80064a:	01 d0                	add    %edx,%eax
  80064c:	8b 00                	mov    (%eax),%eax
  80064e:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800650:	e9 96 00 00 00       	jmp    8006eb <Merge+0x1de>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  800655:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800658:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80065d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800664:	8b 45 08             	mov    0x8(%ebp),%eax
  800667:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80066a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80066d:	8d 50 01             	lea    0x1(%eax),%edx
  800670:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800673:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80067a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80067d:	01 d0                	add    %edx,%eax
  80067f:	8b 00                	mov    (%eax),%eax
  800681:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800683:	eb 66                	jmp    8006eb <Merge+0x1de>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  800685:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800688:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80068b:	7d 30                	jge    8006bd <Merge+0x1b0>
		{
			A[k - 1] = Left[leftIndex++];
  80068d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800690:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800695:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80069c:	8b 45 08             	mov    0x8(%ebp),%eax
  80069f:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006a5:	8d 50 01             	lea    0x1(%eax),%edx
  8006a8:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8006ab:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006b2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006b5:	01 d0                	add    %edx,%eax
  8006b7:	8b 00                	mov    (%eax),%eax
  8006b9:	89 01                	mov    %eax,(%ecx)
  8006bb:	eb 2e                	jmp    8006eb <Merge+0x1de>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  8006bd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006c0:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006c5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8006cf:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006d5:	8d 50 01             	lea    0x1(%eax),%edx
  8006d8:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8006db:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006e2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8006e5:	01 d0                	add    %edx,%eax
  8006e7:	8b 00                	mov    (%eax),%eax
  8006e9:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8006eb:	ff 45 e4             	incl   -0x1c(%ebp)
  8006ee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006f1:	3b 45 14             	cmp    0x14(%ebp),%eax
  8006f4:	0f 8e ea fe ff ff    	jle    8005e4 <Merge+0xd7>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

	free(Left);
  8006fa:	83 ec 0c             	sub    $0xc,%esp
  8006fd:	ff 75 d8             	pushl  -0x28(%ebp)
  800700:	e8 fa 16 00 00       	call   801dff <free>
  800705:	83 c4 10             	add    $0x10,%esp
	free(Right);
  800708:	83 ec 0c             	sub    $0xc,%esp
  80070b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80070e:	e8 ec 16 00 00       	call   801dff <free>
  800713:	83 c4 10             	add    $0x10,%esp

}
  800716:	90                   	nop
  800717:	c9                   	leave  
  800718:	c3                   	ret    

00800719 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  800719:	55                   	push   %ebp
  80071a:	89 e5                	mov    %esp,%ebp
  80071c:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  80071f:	8b 45 08             	mov    0x8(%ebp),%eax
  800722:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  800725:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800729:	83 ec 0c             	sub    $0xc,%esp
  80072c:	50                   	push   %eax
  80072d:	e8 6c 22 00 00       	call   80299e <sys_cputc>
  800732:	83 c4 10             	add    $0x10,%esp
}
  800735:	90                   	nop
  800736:	c9                   	leave  
  800737:	c3                   	ret    

00800738 <getchar>:


int
getchar(void)
{
  800738:	55                   	push   %ebp
  800739:	89 e5                	mov    %esp,%ebp
  80073b:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  80073e:	e8 fa 20 00 00       	call   80283d <sys_cgetc>
  800743:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800746:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80074a:	74 f2                	je     80073e <getchar+0x6>
	return c;
  80074c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80074f:	c9                   	leave  
  800750:	c3                   	ret    

00800751 <iscons>:

int iscons(int fdnum)
{
  800751:	55                   	push   %ebp
  800752:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800754:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800759:	5d                   	pop    %ebp
  80075a:	c3                   	ret    

0080075b <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80075b:	55                   	push   %ebp
  80075c:	89 e5                	mov    %esp,%ebp
  80075e:	57                   	push   %edi
  80075f:	56                   	push   %esi
  800760:	53                   	push   %ebx
  800761:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800767:	e8 62 23 00 00       	call   802ace <sys_getenvindex>
  80076c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80076f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800772:	89 d0                	mov    %edx,%eax
  800774:	c1 e0 03             	shl    $0x3,%eax
  800777:	01 d0                	add    %edx,%eax
  800779:	c1 e0 05             	shl    $0x5,%eax
  80077c:	01 d0                	add    %edx,%eax
  80077e:	c1 e0 04             	shl    $0x4,%eax
  800781:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800786:	a3 24 50 80 00       	mov    %eax,0x805024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80078b:	a1 24 50 80 00       	mov    0x805024,%eax
  800790:	8a 40 10             	mov    0x10(%eax),%al
  800793:	84 c0                	test   %al,%al
  800795:	74 0d                	je     8007a4 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800797:	a1 24 50 80 00       	mov    0x805024,%eax
  80079c:	83 c0 10             	add    $0x10,%eax
  80079f:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8007a4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8007a8:	7e 0a                	jle    8007b4 <libmain+0x59>
		binaryname = argv[0];
  8007aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007ad:	8b 00                	mov    (%eax),%eax
  8007af:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  8007b4:	83 ec 08             	sub    $0x8,%esp
  8007b7:	ff 75 0c             	pushl  0xc(%ebp)
  8007ba:	ff 75 08             	pushl  0x8(%ebp)
  8007bd:	e8 76 f8 ff ff       	call   800038 <_main>
  8007c2:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8007c5:	a1 00 50 80 00       	mov    0x805000,%eax
  8007ca:	85 c0                	test   %eax,%eax
  8007cc:	0f 84 d3 01 00 00    	je     8009a5 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007d2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007d8:	bb 77 3b 80 00       	mov    $0x803b77,%ebx
  8007dd:	ba 0e 00 00 00       	mov    $0xe,%edx
  8007e2:	89 c7                	mov    %eax,%edi
  8007e4:	89 de                	mov    %ebx,%esi
  8007e6:	89 d1                	mov    %edx,%ecx
  8007e8:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8007ea:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8007f0:	b9 56 00 00 00       	mov    $0x56,%ecx
  8007f5:	b0 00                	mov    $0x0,%al
  8007f7:	89 d7                	mov    %edx,%edi
  8007f9:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8007fb:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800802:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800805:	83 ec 08             	sub    $0x8,%esp
  800808:	50                   	push   %eax
  800809:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80080f:	50                   	push   %eax
  800810:	e8 b9 24 00 00       	call   802cce <sys_utilities>
  800815:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800818:	e8 39 20 00 00       	call   802856 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80081d:	83 ec 0c             	sub    $0xc,%esp
  800820:	68 14 3a 80 00       	push   $0x803a14
  800825:	e8 7b 04 00 00       	call   800ca5 <cprintf>
  80082a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80082d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800830:	85 c0                	test   %eax,%eax
  800832:	74 58                	je     80088c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800834:	e8 b3 24 00 00       	call   802cec <sys_get_optimal_num_faults>
  800839:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80083c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800842:	bb db 3b 80 00       	mov    $0x803bdb,%ebx
  800847:	ba 11 00 00 00       	mov    $0x11,%edx
  80084c:	89 c7                	mov    %eax,%edi
  80084e:	89 de                	mov    %ebx,%esi
  800850:	89 d1                	mov    %edx,%ecx
  800852:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800854:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800857:	b9 53 00 00 00       	mov    $0x53,%ecx
  80085c:	b0 00                	mov    $0x0,%al
  80085e:	89 d7                	mov    %edx,%edi
  800860:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800862:	83 ec 08             	sub    $0x8,%esp
  800865:	ff 75 dc             	pushl  -0x24(%ebp)
  800868:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80086e:	50                   	push   %eax
  80086f:	e8 5a 24 00 00       	call   802cce <sys_utilities>
  800874:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800877:	83 ec 08             	sub    $0x8,%esp
  80087a:	ff 75 dc             	pushl  -0x24(%ebp)
  80087d:	68 3c 3a 80 00       	push   $0x803a3c
  800882:	e8 1e 04 00 00       	call   800ca5 <cprintf>
  800887:	83 c4 10             	add    $0x10,%esp
  80088a:	eb 59                	jmp    8008e5 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80088c:	a1 24 50 80 00       	mov    0x805024,%eax
  800891:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800897:	a1 24 50 80 00       	mov    0x805024,%eax
  80089c:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8008a2:	83 ec 04             	sub    $0x4,%esp
  8008a5:	52                   	push   %edx
  8008a6:	50                   	push   %eax
  8008a7:	68 60 3a 80 00       	push   $0x803a60
  8008ac:	e8 f4 03 00 00       	call   800ca5 <cprintf>
  8008b1:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8008b4:	a1 24 50 80 00       	mov    0x805024,%eax
  8008b9:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8008bf:	a1 24 50 80 00       	mov    0x805024,%eax
  8008c4:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8008ca:	a1 24 50 80 00       	mov    0x805024,%eax
  8008cf:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8008d5:	51                   	push   %ecx
  8008d6:	52                   	push   %edx
  8008d7:	50                   	push   %eax
  8008d8:	68 8c 3a 80 00       	push   $0x803a8c
  8008dd:	e8 c3 03 00 00       	call   800ca5 <cprintf>
  8008e2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8008e5:	a1 24 50 80 00       	mov    0x805024,%eax
  8008ea:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8008f0:	83 ec 08             	sub    $0x8,%esp
  8008f3:	50                   	push   %eax
  8008f4:	68 e9 3a 80 00       	push   $0x803ae9
  8008f9:	e8 a7 03 00 00       	call   800ca5 <cprintf>
  8008fe:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800901:	83 ec 0c             	sub    $0xc,%esp
  800904:	68 02 3b 80 00       	push   $0x803b02
  800909:	e8 97 03 00 00       	call   800ca5 <cprintf>
  80090e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800911:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800918:	eb 28                	jmp    800942 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80091a:	a1 24 50 80 00       	mov    0x805024,%eax
  80091f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800922:	81 c2 74 04 00 00    	add    $0x474,%edx
  800928:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80092b:	83 ec 04             	sub    $0x4,%esp
  80092e:	50                   	push   %eax
  80092f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800932:	68 1e 3b 80 00       	push   $0x803b1e
  800937:	e8 69 03 00 00       	call   800ca5 <cprintf>
  80093c:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80093f:	ff 45 e4             	incl   -0x1c(%ebp)
  800942:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800946:	7e d2                	jle    80091a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800948:	83 ec 0c             	sub    $0xc,%esp
  80094b:	68 2d 3b 80 00       	push   $0x803b2d
  800950:	e8 50 03 00 00       	call   800ca5 <cprintf>
  800955:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800958:	a1 24 50 80 00       	mov    0x805024,%eax
  80095d:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800963:	83 ec 08             	sub    $0x8,%esp
  800966:	50                   	push   %eax
  800967:	68 34 3b 80 00       	push   $0x803b34
  80096c:	e8 34 03 00 00       	call   800ca5 <cprintf>
  800971:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800974:	a1 24 50 80 00       	mov    0x805024,%eax
  800979:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80097f:	83 ec 08             	sub    $0x8,%esp
  800982:	50                   	push   %eax
  800983:	68 54 3b 80 00       	push   $0x803b54
  800988:	e8 18 03 00 00       	call   800ca5 <cprintf>
  80098d:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800990:	83 ec 0c             	sub    $0xc,%esp
  800993:	68 14 3a 80 00       	push   $0x803a14
  800998:	e8 08 03 00 00       	call   800ca5 <cprintf>
  80099d:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8009a0:	e8 cb 1e 00 00       	call   802870 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8009a5:	e8 1f 00 00 00       	call   8009c9 <exit>
}
  8009aa:	90                   	nop
  8009ab:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8009ae:	5b                   	pop    %ebx
  8009af:	5e                   	pop    %esi
  8009b0:	5f                   	pop    %edi
  8009b1:	5d                   	pop    %ebp
  8009b2:	c3                   	ret    

008009b3 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8009b3:	55                   	push   %ebp
  8009b4:	89 e5                	mov    %esp,%ebp
  8009b6:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8009b9:	83 ec 0c             	sub    $0xc,%esp
  8009bc:	6a 00                	push   $0x0
  8009be:	e8 d7 20 00 00       	call   802a9a <sys_destroy_env>
  8009c3:	83 c4 10             	add    $0x10,%esp
}
  8009c6:	90                   	nop
  8009c7:	c9                   	leave  
  8009c8:	c3                   	ret    

008009c9 <exit>:

void
exit(void)
{
  8009c9:	55                   	push   %ebp
  8009ca:	89 e5                	mov    %esp,%ebp
  8009cc:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009cf:	e8 2c 21 00 00       	call   802b00 <sys_exit_env>
}
  8009d4:	90                   	nop
  8009d5:	c9                   	leave  
  8009d6:	c3                   	ret    

008009d7 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8009d7:	55                   	push   %ebp
  8009d8:	89 e5                	mov    %esp,%ebp
  8009da:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009dd:	8d 45 10             	lea    0x10(%ebp),%eax
  8009e0:	83 c0 04             	add    $0x4,%eax
  8009e3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009e6:	a1 28 51 90 00       	mov    0x905128,%eax
  8009eb:	85 c0                	test   %eax,%eax
  8009ed:	74 16                	je     800a05 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009ef:	a1 28 51 90 00       	mov    0x905128,%eax
  8009f4:	83 ec 08             	sub    $0x8,%esp
  8009f7:	50                   	push   %eax
  8009f8:	68 40 3c 80 00       	push   $0x803c40
  8009fd:	e8 a3 02 00 00       	call   800ca5 <cprintf>
  800a02:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800a05:	a1 04 50 80 00       	mov    0x805004,%eax
  800a0a:	83 ec 0c             	sub    $0xc,%esp
  800a0d:	ff 75 0c             	pushl  0xc(%ebp)
  800a10:	ff 75 08             	pushl  0x8(%ebp)
  800a13:	50                   	push   %eax
  800a14:	68 48 3c 80 00       	push   $0x803c48
  800a19:	6a 74                	push   $0x74
  800a1b:	e8 b2 02 00 00       	call   800cd2 <cprintf_colored>
  800a20:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a23:	8b 45 10             	mov    0x10(%ebp),%eax
  800a26:	83 ec 08             	sub    $0x8,%esp
  800a29:	ff 75 f4             	pushl  -0xc(%ebp)
  800a2c:	50                   	push   %eax
  800a2d:	e8 04 02 00 00       	call   800c36 <vcprintf>
  800a32:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a35:	83 ec 08             	sub    $0x8,%esp
  800a38:	6a 00                	push   $0x0
  800a3a:	68 70 3c 80 00       	push   $0x803c70
  800a3f:	e8 f2 01 00 00       	call   800c36 <vcprintf>
  800a44:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a47:	e8 7d ff ff ff       	call   8009c9 <exit>

	// should not return here
	while (1) ;
  800a4c:	eb fe                	jmp    800a4c <_panic+0x75>

00800a4e <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a4e:	55                   	push   %ebp
  800a4f:	89 e5                	mov    %esp,%ebp
  800a51:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a54:	a1 24 50 80 00       	mov    0x805024,%eax
  800a59:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a5f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a62:	39 c2                	cmp    %eax,%edx
  800a64:	74 14                	je     800a7a <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a66:	83 ec 04             	sub    $0x4,%esp
  800a69:	68 74 3c 80 00       	push   $0x803c74
  800a6e:	6a 26                	push   $0x26
  800a70:	68 c0 3c 80 00       	push   $0x803cc0
  800a75:	e8 5d ff ff ff       	call   8009d7 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a7a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a81:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a88:	e9 c5 00 00 00       	jmp    800b52 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a8d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a90:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a97:	8b 45 08             	mov    0x8(%ebp),%eax
  800a9a:	01 d0                	add    %edx,%eax
  800a9c:	8b 00                	mov    (%eax),%eax
  800a9e:	85 c0                	test   %eax,%eax
  800aa0:	75 08                	jne    800aaa <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800aa2:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800aa5:	e9 a5 00 00 00       	jmp    800b4f <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800aaa:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ab1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800ab8:	eb 69                	jmp    800b23 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800aba:	a1 24 50 80 00       	mov    0x805024,%eax
  800abf:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800ac5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800ac8:	89 d0                	mov    %edx,%eax
  800aca:	01 c0                	add    %eax,%eax
  800acc:	01 d0                	add    %edx,%eax
  800ace:	c1 e0 03             	shl    $0x3,%eax
  800ad1:	01 c8                	add    %ecx,%eax
  800ad3:	8a 40 04             	mov    0x4(%eax),%al
  800ad6:	84 c0                	test   %al,%al
  800ad8:	75 46                	jne    800b20 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800ada:	a1 24 50 80 00       	mov    0x805024,%eax
  800adf:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800ae5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800ae8:	89 d0                	mov    %edx,%eax
  800aea:	01 c0                	add    %eax,%eax
  800aec:	01 d0                	add    %edx,%eax
  800aee:	c1 e0 03             	shl    $0x3,%eax
  800af1:	01 c8                	add    %ecx,%eax
  800af3:	8b 00                	mov    (%eax),%eax
  800af5:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800af8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800afb:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800b00:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800b02:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b05:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800b0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0f:	01 c8                	add    %ecx,%eax
  800b11:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b13:	39 c2                	cmp    %eax,%edx
  800b15:	75 09                	jne    800b20 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800b17:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800b1e:	eb 15                	jmp    800b35 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b20:	ff 45 e8             	incl   -0x18(%ebp)
  800b23:	a1 24 50 80 00       	mov    0x805024,%eax
  800b28:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b2e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b31:	39 c2                	cmp    %eax,%edx
  800b33:	77 85                	ja     800aba <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b35:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b39:	75 14                	jne    800b4f <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b3b:	83 ec 04             	sub    $0x4,%esp
  800b3e:	68 cc 3c 80 00       	push   $0x803ccc
  800b43:	6a 3a                	push   $0x3a
  800b45:	68 c0 3c 80 00       	push   $0x803cc0
  800b4a:	e8 88 fe ff ff       	call   8009d7 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b4f:	ff 45 f0             	incl   -0x10(%ebp)
  800b52:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b55:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b58:	0f 8c 2f ff ff ff    	jl     800a8d <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b5e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b65:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b6c:	eb 26                	jmp    800b94 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b6e:	a1 24 50 80 00       	mov    0x805024,%eax
  800b73:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800b79:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b7c:	89 d0                	mov    %edx,%eax
  800b7e:	01 c0                	add    %eax,%eax
  800b80:	01 d0                	add    %edx,%eax
  800b82:	c1 e0 03             	shl    $0x3,%eax
  800b85:	01 c8                	add    %ecx,%eax
  800b87:	8a 40 04             	mov    0x4(%eax),%al
  800b8a:	3c 01                	cmp    $0x1,%al
  800b8c:	75 03                	jne    800b91 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b8e:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b91:	ff 45 e0             	incl   -0x20(%ebp)
  800b94:	a1 24 50 80 00       	mov    0x805024,%eax
  800b99:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b9f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ba2:	39 c2                	cmp    %eax,%edx
  800ba4:	77 c8                	ja     800b6e <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800ba6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800ba9:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800bac:	74 14                	je     800bc2 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800bae:	83 ec 04             	sub    $0x4,%esp
  800bb1:	68 20 3d 80 00       	push   $0x803d20
  800bb6:	6a 44                	push   $0x44
  800bb8:	68 c0 3c 80 00       	push   $0x803cc0
  800bbd:	e8 15 fe ff ff       	call   8009d7 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800bc2:	90                   	nop
  800bc3:	c9                   	leave  
  800bc4:	c3                   	ret    

00800bc5 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800bc5:	55                   	push   %ebp
  800bc6:	89 e5                	mov    %esp,%ebp
  800bc8:	53                   	push   %ebx
  800bc9:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800bcc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bcf:	8b 00                	mov    (%eax),%eax
  800bd1:	8d 48 01             	lea    0x1(%eax),%ecx
  800bd4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bd7:	89 0a                	mov    %ecx,(%edx)
  800bd9:	8b 55 08             	mov    0x8(%ebp),%edx
  800bdc:	88 d1                	mov    %dl,%cl
  800bde:	8b 55 0c             	mov    0xc(%ebp),%edx
  800be1:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800be5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800be8:	8b 00                	mov    (%eax),%eax
  800bea:	3d ff 00 00 00       	cmp    $0xff,%eax
  800bef:	75 30                	jne    800c21 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800bf1:	8b 15 2c 51 90 00    	mov    0x90512c,%edx
  800bf7:	a0 40 50 90 00       	mov    0x905040,%al
  800bfc:	0f b6 c0             	movzbl %al,%eax
  800bff:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c02:	8b 09                	mov    (%ecx),%ecx
  800c04:	89 cb                	mov    %ecx,%ebx
  800c06:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c09:	83 c1 08             	add    $0x8,%ecx
  800c0c:	52                   	push   %edx
  800c0d:	50                   	push   %eax
  800c0e:	53                   	push   %ebx
  800c0f:	51                   	push   %ecx
  800c10:	e8 fd 1b 00 00       	call   802812 <sys_cputs>
  800c15:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800c18:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c1b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c21:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c24:	8b 40 04             	mov    0x4(%eax),%eax
  800c27:	8d 50 01             	lea    0x1(%eax),%edx
  800c2a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c2d:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c30:	90                   	nop
  800c31:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c34:	c9                   	leave  
  800c35:	c3                   	ret    

00800c36 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c36:	55                   	push   %ebp
  800c37:	89 e5                	mov    %esp,%ebp
  800c39:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c3f:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c46:	00 00 00 
	b.cnt = 0;
  800c49:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c50:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c53:	ff 75 0c             	pushl  0xc(%ebp)
  800c56:	ff 75 08             	pushl  0x8(%ebp)
  800c59:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c5f:	50                   	push   %eax
  800c60:	68 c5 0b 80 00       	push   $0x800bc5
  800c65:	e8 5a 02 00 00       	call   800ec4 <vprintfmt>
  800c6a:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c6d:	8b 15 2c 51 90 00    	mov    0x90512c,%edx
  800c73:	a0 40 50 90 00       	mov    0x905040,%al
  800c78:	0f b6 c0             	movzbl %al,%eax
  800c7b:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c81:	52                   	push   %edx
  800c82:	50                   	push   %eax
  800c83:	51                   	push   %ecx
  800c84:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c8a:	83 c0 08             	add    $0x8,%eax
  800c8d:	50                   	push   %eax
  800c8e:	e8 7f 1b 00 00       	call   802812 <sys_cputs>
  800c93:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c96:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
	return b.cnt;
  800c9d:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800ca3:	c9                   	leave  
  800ca4:	c3                   	ret    

00800ca5 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800ca5:	55                   	push   %ebp
  800ca6:	89 e5                	mov    %esp,%ebp
  800ca8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cab:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	va_start(ap, fmt);
  800cb2:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cb5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800cbb:	83 ec 08             	sub    $0x8,%esp
  800cbe:	ff 75 f4             	pushl  -0xc(%ebp)
  800cc1:	50                   	push   %eax
  800cc2:	e8 6f ff ff ff       	call   800c36 <vcprintf>
  800cc7:	83 c4 10             	add    $0x10,%esp
  800cca:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800ccd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cd0:	c9                   	leave  
  800cd1:	c3                   	ret    

00800cd2 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800cd2:	55                   	push   %ebp
  800cd3:	89 e5                	mov    %esp,%ebp
  800cd5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cd8:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800cdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce2:	c1 e0 08             	shl    $0x8,%eax
  800ce5:	a3 2c 51 90 00       	mov    %eax,0x90512c
	va_start(ap, fmt);
  800cea:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ced:	83 c0 04             	add    $0x4,%eax
  800cf0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cf3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cf6:	83 ec 08             	sub    $0x8,%esp
  800cf9:	ff 75 f4             	pushl  -0xc(%ebp)
  800cfc:	50                   	push   %eax
  800cfd:	e8 34 ff ff ff       	call   800c36 <vcprintf>
  800d02:	83 c4 10             	add    $0x10,%esp
  800d05:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800d08:	c7 05 2c 51 90 00 00 	movl   $0x700,0x90512c
  800d0f:	07 00 00 

	return cnt;
  800d12:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d15:	c9                   	leave  
  800d16:	c3                   	ret    

00800d17 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800d17:	55                   	push   %ebp
  800d18:	89 e5                	mov    %esp,%ebp
  800d1a:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800d1d:	e8 34 1b 00 00       	call   802856 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d22:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d25:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d28:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2b:	83 ec 08             	sub    $0x8,%esp
  800d2e:	ff 75 f4             	pushl  -0xc(%ebp)
  800d31:	50                   	push   %eax
  800d32:	e8 ff fe ff ff       	call   800c36 <vcprintf>
  800d37:	83 c4 10             	add    $0x10,%esp
  800d3a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d3d:	e8 2e 1b 00 00       	call   802870 <sys_unlock_cons>
	return cnt;
  800d42:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d45:	c9                   	leave  
  800d46:	c3                   	ret    

00800d47 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d47:	55                   	push   %ebp
  800d48:	89 e5                	mov    %esp,%ebp
  800d4a:	53                   	push   %ebx
  800d4b:	83 ec 14             	sub    $0x14,%esp
  800d4e:	8b 45 10             	mov    0x10(%ebp),%eax
  800d51:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d54:	8b 45 14             	mov    0x14(%ebp),%eax
  800d57:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d5a:	8b 45 18             	mov    0x18(%ebp),%eax
  800d5d:	ba 00 00 00 00       	mov    $0x0,%edx
  800d62:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d65:	77 55                	ja     800dbc <printnum+0x75>
  800d67:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d6a:	72 05                	jb     800d71 <printnum+0x2a>
  800d6c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d6f:	77 4b                	ja     800dbc <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d71:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d74:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d77:	8b 45 18             	mov    0x18(%ebp),%eax
  800d7a:	ba 00 00 00 00       	mov    $0x0,%edx
  800d7f:	52                   	push   %edx
  800d80:	50                   	push   %eax
  800d81:	ff 75 f4             	pushl  -0xc(%ebp)
  800d84:	ff 75 f0             	pushl  -0x10(%ebp)
  800d87:	e8 30 28 00 00       	call   8035bc <__udivdi3>
  800d8c:	83 c4 10             	add    $0x10,%esp
  800d8f:	83 ec 04             	sub    $0x4,%esp
  800d92:	ff 75 20             	pushl  0x20(%ebp)
  800d95:	53                   	push   %ebx
  800d96:	ff 75 18             	pushl  0x18(%ebp)
  800d99:	52                   	push   %edx
  800d9a:	50                   	push   %eax
  800d9b:	ff 75 0c             	pushl  0xc(%ebp)
  800d9e:	ff 75 08             	pushl  0x8(%ebp)
  800da1:	e8 a1 ff ff ff       	call   800d47 <printnum>
  800da6:	83 c4 20             	add    $0x20,%esp
  800da9:	eb 1a                	jmp    800dc5 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800dab:	83 ec 08             	sub    $0x8,%esp
  800dae:	ff 75 0c             	pushl  0xc(%ebp)
  800db1:	ff 75 20             	pushl  0x20(%ebp)
  800db4:	8b 45 08             	mov    0x8(%ebp),%eax
  800db7:	ff d0                	call   *%eax
  800db9:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800dbc:	ff 4d 1c             	decl   0x1c(%ebp)
  800dbf:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800dc3:	7f e6                	jg     800dab <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800dc5:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800dc8:	bb 00 00 00 00       	mov    $0x0,%ebx
  800dcd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800dd0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dd3:	53                   	push   %ebx
  800dd4:	51                   	push   %ecx
  800dd5:	52                   	push   %edx
  800dd6:	50                   	push   %eax
  800dd7:	e8 f0 28 00 00       	call   8036cc <__umoddi3>
  800ddc:	83 c4 10             	add    $0x10,%esp
  800ddf:	05 94 3f 80 00       	add    $0x803f94,%eax
  800de4:	8a 00                	mov    (%eax),%al
  800de6:	0f be c0             	movsbl %al,%eax
  800de9:	83 ec 08             	sub    $0x8,%esp
  800dec:	ff 75 0c             	pushl  0xc(%ebp)
  800def:	50                   	push   %eax
  800df0:	8b 45 08             	mov    0x8(%ebp),%eax
  800df3:	ff d0                	call   *%eax
  800df5:	83 c4 10             	add    $0x10,%esp
}
  800df8:	90                   	nop
  800df9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800dfc:	c9                   	leave  
  800dfd:	c3                   	ret    

00800dfe <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800dfe:	55                   	push   %ebp
  800dff:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e01:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e05:	7e 1c                	jle    800e23 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800e07:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0a:	8b 00                	mov    (%eax),%eax
  800e0c:	8d 50 08             	lea    0x8(%eax),%edx
  800e0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e12:	89 10                	mov    %edx,(%eax)
  800e14:	8b 45 08             	mov    0x8(%ebp),%eax
  800e17:	8b 00                	mov    (%eax),%eax
  800e19:	83 e8 08             	sub    $0x8,%eax
  800e1c:	8b 50 04             	mov    0x4(%eax),%edx
  800e1f:	8b 00                	mov    (%eax),%eax
  800e21:	eb 40                	jmp    800e63 <getuint+0x65>
	else if (lflag)
  800e23:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e27:	74 1e                	je     800e47 <getuint+0x49>
		return va_arg(*ap, unsigned long);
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
  800e45:	eb 1c                	jmp    800e63 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e47:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4a:	8b 00                	mov    (%eax),%eax
  800e4c:	8d 50 04             	lea    0x4(%eax),%edx
  800e4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e52:	89 10                	mov    %edx,(%eax)
  800e54:	8b 45 08             	mov    0x8(%ebp),%eax
  800e57:	8b 00                	mov    (%eax),%eax
  800e59:	83 e8 04             	sub    $0x4,%eax
  800e5c:	8b 00                	mov    (%eax),%eax
  800e5e:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e63:	5d                   	pop    %ebp
  800e64:	c3                   	ret    

00800e65 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e65:	55                   	push   %ebp
  800e66:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e68:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e6c:	7e 1c                	jle    800e8a <getint+0x25>
		return va_arg(*ap, long long);
  800e6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e71:	8b 00                	mov    (%eax),%eax
  800e73:	8d 50 08             	lea    0x8(%eax),%edx
  800e76:	8b 45 08             	mov    0x8(%ebp),%eax
  800e79:	89 10                	mov    %edx,(%eax)
  800e7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7e:	8b 00                	mov    (%eax),%eax
  800e80:	83 e8 08             	sub    $0x8,%eax
  800e83:	8b 50 04             	mov    0x4(%eax),%edx
  800e86:	8b 00                	mov    (%eax),%eax
  800e88:	eb 38                	jmp    800ec2 <getint+0x5d>
	else if (lflag)
  800e8a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e8e:	74 1a                	je     800eaa <getint+0x45>
		return va_arg(*ap, long);
  800e90:	8b 45 08             	mov    0x8(%ebp),%eax
  800e93:	8b 00                	mov    (%eax),%eax
  800e95:	8d 50 04             	lea    0x4(%eax),%edx
  800e98:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9b:	89 10                	mov    %edx,(%eax)
  800e9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea0:	8b 00                	mov    (%eax),%eax
  800ea2:	83 e8 04             	sub    $0x4,%eax
  800ea5:	8b 00                	mov    (%eax),%eax
  800ea7:	99                   	cltd   
  800ea8:	eb 18                	jmp    800ec2 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800eaa:	8b 45 08             	mov    0x8(%ebp),%eax
  800ead:	8b 00                	mov    (%eax),%eax
  800eaf:	8d 50 04             	lea    0x4(%eax),%edx
  800eb2:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb5:	89 10                	mov    %edx,(%eax)
  800eb7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eba:	8b 00                	mov    (%eax),%eax
  800ebc:	83 e8 04             	sub    $0x4,%eax
  800ebf:	8b 00                	mov    (%eax),%eax
  800ec1:	99                   	cltd   
}
  800ec2:	5d                   	pop    %ebp
  800ec3:	c3                   	ret    

00800ec4 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800ec4:	55                   	push   %ebp
  800ec5:	89 e5                	mov    %esp,%ebp
  800ec7:	56                   	push   %esi
  800ec8:	53                   	push   %ebx
  800ec9:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ecc:	eb 17                	jmp    800ee5 <vprintfmt+0x21>
			if (ch == '\0')
  800ece:	85 db                	test   %ebx,%ebx
  800ed0:	0f 84 c1 03 00 00    	je     801297 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800ed6:	83 ec 08             	sub    $0x8,%esp
  800ed9:	ff 75 0c             	pushl  0xc(%ebp)
  800edc:	53                   	push   %ebx
  800edd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee0:	ff d0                	call   *%eax
  800ee2:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ee5:	8b 45 10             	mov    0x10(%ebp),%eax
  800ee8:	8d 50 01             	lea    0x1(%eax),%edx
  800eeb:	89 55 10             	mov    %edx,0x10(%ebp)
  800eee:	8a 00                	mov    (%eax),%al
  800ef0:	0f b6 d8             	movzbl %al,%ebx
  800ef3:	83 fb 25             	cmp    $0x25,%ebx
  800ef6:	75 d6                	jne    800ece <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800ef8:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800efc:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800f03:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800f0a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800f11:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800f18:	8b 45 10             	mov    0x10(%ebp),%eax
  800f1b:	8d 50 01             	lea    0x1(%eax),%edx
  800f1e:	89 55 10             	mov    %edx,0x10(%ebp)
  800f21:	8a 00                	mov    (%eax),%al
  800f23:	0f b6 d8             	movzbl %al,%ebx
  800f26:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f29:	83 f8 5b             	cmp    $0x5b,%eax
  800f2c:	0f 87 3d 03 00 00    	ja     80126f <vprintfmt+0x3ab>
  800f32:	8b 04 85 b8 3f 80 00 	mov    0x803fb8(,%eax,4),%eax
  800f39:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f3b:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f3f:	eb d7                	jmp    800f18 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f41:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f45:	eb d1                	jmp    800f18 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f47:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f4e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f51:	89 d0                	mov    %edx,%eax
  800f53:	c1 e0 02             	shl    $0x2,%eax
  800f56:	01 d0                	add    %edx,%eax
  800f58:	01 c0                	add    %eax,%eax
  800f5a:	01 d8                	add    %ebx,%eax
  800f5c:	83 e8 30             	sub    $0x30,%eax
  800f5f:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f62:	8b 45 10             	mov    0x10(%ebp),%eax
  800f65:	8a 00                	mov    (%eax),%al
  800f67:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f6a:	83 fb 2f             	cmp    $0x2f,%ebx
  800f6d:	7e 3e                	jle    800fad <vprintfmt+0xe9>
  800f6f:	83 fb 39             	cmp    $0x39,%ebx
  800f72:	7f 39                	jg     800fad <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f74:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f77:	eb d5                	jmp    800f4e <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f79:	8b 45 14             	mov    0x14(%ebp),%eax
  800f7c:	83 c0 04             	add    $0x4,%eax
  800f7f:	89 45 14             	mov    %eax,0x14(%ebp)
  800f82:	8b 45 14             	mov    0x14(%ebp),%eax
  800f85:	83 e8 04             	sub    $0x4,%eax
  800f88:	8b 00                	mov    (%eax),%eax
  800f8a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f8d:	eb 1f                	jmp    800fae <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f8f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f93:	79 83                	jns    800f18 <vprintfmt+0x54>
				width = 0;
  800f95:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f9c:	e9 77 ff ff ff       	jmp    800f18 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800fa1:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800fa8:	e9 6b ff ff ff       	jmp    800f18 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800fad:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800fae:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fb2:	0f 89 60 ff ff ff    	jns    800f18 <vprintfmt+0x54>
				width = precision, precision = -1;
  800fb8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800fbb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800fbe:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800fc5:	e9 4e ff ff ff       	jmp    800f18 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800fca:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800fcd:	e9 46 ff ff ff       	jmp    800f18 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800fd2:	8b 45 14             	mov    0x14(%ebp),%eax
  800fd5:	83 c0 04             	add    $0x4,%eax
  800fd8:	89 45 14             	mov    %eax,0x14(%ebp)
  800fdb:	8b 45 14             	mov    0x14(%ebp),%eax
  800fde:	83 e8 04             	sub    $0x4,%eax
  800fe1:	8b 00                	mov    (%eax),%eax
  800fe3:	83 ec 08             	sub    $0x8,%esp
  800fe6:	ff 75 0c             	pushl  0xc(%ebp)
  800fe9:	50                   	push   %eax
  800fea:	8b 45 08             	mov    0x8(%ebp),%eax
  800fed:	ff d0                	call   *%eax
  800fef:	83 c4 10             	add    $0x10,%esp
			break;
  800ff2:	e9 9b 02 00 00       	jmp    801292 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800ff7:	8b 45 14             	mov    0x14(%ebp),%eax
  800ffa:	83 c0 04             	add    $0x4,%eax
  800ffd:	89 45 14             	mov    %eax,0x14(%ebp)
  801000:	8b 45 14             	mov    0x14(%ebp),%eax
  801003:	83 e8 04             	sub    $0x4,%eax
  801006:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  801008:	85 db                	test   %ebx,%ebx
  80100a:	79 02                	jns    80100e <vprintfmt+0x14a>
				err = -err;
  80100c:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80100e:	83 fb 64             	cmp    $0x64,%ebx
  801011:	7f 0b                	jg     80101e <vprintfmt+0x15a>
  801013:	8b 34 9d 00 3e 80 00 	mov    0x803e00(,%ebx,4),%esi
  80101a:	85 f6                	test   %esi,%esi
  80101c:	75 19                	jne    801037 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80101e:	53                   	push   %ebx
  80101f:	68 a5 3f 80 00       	push   $0x803fa5
  801024:	ff 75 0c             	pushl  0xc(%ebp)
  801027:	ff 75 08             	pushl  0x8(%ebp)
  80102a:	e8 70 02 00 00       	call   80129f <printfmt>
  80102f:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801032:	e9 5b 02 00 00       	jmp    801292 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801037:	56                   	push   %esi
  801038:	68 ae 3f 80 00       	push   $0x803fae
  80103d:	ff 75 0c             	pushl  0xc(%ebp)
  801040:	ff 75 08             	pushl  0x8(%ebp)
  801043:	e8 57 02 00 00       	call   80129f <printfmt>
  801048:	83 c4 10             	add    $0x10,%esp
			break;
  80104b:	e9 42 02 00 00       	jmp    801292 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801050:	8b 45 14             	mov    0x14(%ebp),%eax
  801053:	83 c0 04             	add    $0x4,%eax
  801056:	89 45 14             	mov    %eax,0x14(%ebp)
  801059:	8b 45 14             	mov    0x14(%ebp),%eax
  80105c:	83 e8 04             	sub    $0x4,%eax
  80105f:	8b 30                	mov    (%eax),%esi
  801061:	85 f6                	test   %esi,%esi
  801063:	75 05                	jne    80106a <vprintfmt+0x1a6>
				p = "(null)";
  801065:	be b1 3f 80 00       	mov    $0x803fb1,%esi
			if (width > 0 && padc != '-')
  80106a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80106e:	7e 6d                	jle    8010dd <vprintfmt+0x219>
  801070:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801074:	74 67                	je     8010dd <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801076:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801079:	83 ec 08             	sub    $0x8,%esp
  80107c:	50                   	push   %eax
  80107d:	56                   	push   %esi
  80107e:	e8 1e 03 00 00       	call   8013a1 <strnlen>
  801083:	83 c4 10             	add    $0x10,%esp
  801086:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  801089:	eb 16                	jmp    8010a1 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80108b:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80108f:	83 ec 08             	sub    $0x8,%esp
  801092:	ff 75 0c             	pushl  0xc(%ebp)
  801095:	50                   	push   %eax
  801096:	8b 45 08             	mov    0x8(%ebp),%eax
  801099:	ff d0                	call   *%eax
  80109b:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80109e:	ff 4d e4             	decl   -0x1c(%ebp)
  8010a1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010a5:	7f e4                	jg     80108b <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010a7:	eb 34                	jmp    8010dd <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8010a9:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8010ad:	74 1c                	je     8010cb <vprintfmt+0x207>
  8010af:	83 fb 1f             	cmp    $0x1f,%ebx
  8010b2:	7e 05                	jle    8010b9 <vprintfmt+0x1f5>
  8010b4:	83 fb 7e             	cmp    $0x7e,%ebx
  8010b7:	7e 12                	jle    8010cb <vprintfmt+0x207>
					putch('?', putdat);
  8010b9:	83 ec 08             	sub    $0x8,%esp
  8010bc:	ff 75 0c             	pushl  0xc(%ebp)
  8010bf:	6a 3f                	push   $0x3f
  8010c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c4:	ff d0                	call   *%eax
  8010c6:	83 c4 10             	add    $0x10,%esp
  8010c9:	eb 0f                	jmp    8010da <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010cb:	83 ec 08             	sub    $0x8,%esp
  8010ce:	ff 75 0c             	pushl  0xc(%ebp)
  8010d1:	53                   	push   %ebx
  8010d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d5:	ff d0                	call   *%eax
  8010d7:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010da:	ff 4d e4             	decl   -0x1c(%ebp)
  8010dd:	89 f0                	mov    %esi,%eax
  8010df:	8d 70 01             	lea    0x1(%eax),%esi
  8010e2:	8a 00                	mov    (%eax),%al
  8010e4:	0f be d8             	movsbl %al,%ebx
  8010e7:	85 db                	test   %ebx,%ebx
  8010e9:	74 24                	je     80110f <vprintfmt+0x24b>
  8010eb:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010ef:	78 b8                	js     8010a9 <vprintfmt+0x1e5>
  8010f1:	ff 4d e0             	decl   -0x20(%ebp)
  8010f4:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010f8:	79 af                	jns    8010a9 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010fa:	eb 13                	jmp    80110f <vprintfmt+0x24b>
				putch(' ', putdat);
  8010fc:	83 ec 08             	sub    $0x8,%esp
  8010ff:	ff 75 0c             	pushl  0xc(%ebp)
  801102:	6a 20                	push   $0x20
  801104:	8b 45 08             	mov    0x8(%ebp),%eax
  801107:	ff d0                	call   *%eax
  801109:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80110c:	ff 4d e4             	decl   -0x1c(%ebp)
  80110f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801113:	7f e7                	jg     8010fc <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  801115:	e9 78 01 00 00       	jmp    801292 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80111a:	83 ec 08             	sub    $0x8,%esp
  80111d:	ff 75 e8             	pushl  -0x18(%ebp)
  801120:	8d 45 14             	lea    0x14(%ebp),%eax
  801123:	50                   	push   %eax
  801124:	e8 3c fd ff ff       	call   800e65 <getint>
  801129:	83 c4 10             	add    $0x10,%esp
  80112c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80112f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801132:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801135:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801138:	85 d2                	test   %edx,%edx
  80113a:	79 23                	jns    80115f <vprintfmt+0x29b>
				putch('-', putdat);
  80113c:	83 ec 08             	sub    $0x8,%esp
  80113f:	ff 75 0c             	pushl  0xc(%ebp)
  801142:	6a 2d                	push   $0x2d
  801144:	8b 45 08             	mov    0x8(%ebp),%eax
  801147:	ff d0                	call   *%eax
  801149:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80114c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80114f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801152:	f7 d8                	neg    %eax
  801154:	83 d2 00             	adc    $0x0,%edx
  801157:	f7 da                	neg    %edx
  801159:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80115c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80115f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801166:	e9 bc 00 00 00       	jmp    801227 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80116b:	83 ec 08             	sub    $0x8,%esp
  80116e:	ff 75 e8             	pushl  -0x18(%ebp)
  801171:	8d 45 14             	lea    0x14(%ebp),%eax
  801174:	50                   	push   %eax
  801175:	e8 84 fc ff ff       	call   800dfe <getuint>
  80117a:	83 c4 10             	add    $0x10,%esp
  80117d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801180:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801183:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80118a:	e9 98 00 00 00       	jmp    801227 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80118f:	83 ec 08             	sub    $0x8,%esp
  801192:	ff 75 0c             	pushl  0xc(%ebp)
  801195:	6a 58                	push   $0x58
  801197:	8b 45 08             	mov    0x8(%ebp),%eax
  80119a:	ff d0                	call   *%eax
  80119c:	83 c4 10             	add    $0x10,%esp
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
			break;
  8011bf:	e9 ce 00 00 00       	jmp    801292 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8011c4:	83 ec 08             	sub    $0x8,%esp
  8011c7:	ff 75 0c             	pushl  0xc(%ebp)
  8011ca:	6a 30                	push   $0x30
  8011cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cf:	ff d0                	call   *%eax
  8011d1:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011d4:	83 ec 08             	sub    $0x8,%esp
  8011d7:	ff 75 0c             	pushl  0xc(%ebp)
  8011da:	6a 78                	push   $0x78
  8011dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011df:	ff d0                	call   *%eax
  8011e1:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011e4:	8b 45 14             	mov    0x14(%ebp),%eax
  8011e7:	83 c0 04             	add    $0x4,%eax
  8011ea:	89 45 14             	mov    %eax,0x14(%ebp)
  8011ed:	8b 45 14             	mov    0x14(%ebp),%eax
  8011f0:	83 e8 04             	sub    $0x4,%eax
  8011f3:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011f5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011f8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8011ff:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801206:	eb 1f                	jmp    801227 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801208:	83 ec 08             	sub    $0x8,%esp
  80120b:	ff 75 e8             	pushl  -0x18(%ebp)
  80120e:	8d 45 14             	lea    0x14(%ebp),%eax
  801211:	50                   	push   %eax
  801212:	e8 e7 fb ff ff       	call   800dfe <getuint>
  801217:	83 c4 10             	add    $0x10,%esp
  80121a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80121d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801220:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801227:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80122b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80122e:	83 ec 04             	sub    $0x4,%esp
  801231:	52                   	push   %edx
  801232:	ff 75 e4             	pushl  -0x1c(%ebp)
  801235:	50                   	push   %eax
  801236:	ff 75 f4             	pushl  -0xc(%ebp)
  801239:	ff 75 f0             	pushl  -0x10(%ebp)
  80123c:	ff 75 0c             	pushl  0xc(%ebp)
  80123f:	ff 75 08             	pushl  0x8(%ebp)
  801242:	e8 00 fb ff ff       	call   800d47 <printnum>
  801247:	83 c4 20             	add    $0x20,%esp
			break;
  80124a:	eb 46                	jmp    801292 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80124c:	83 ec 08             	sub    $0x8,%esp
  80124f:	ff 75 0c             	pushl  0xc(%ebp)
  801252:	53                   	push   %ebx
  801253:	8b 45 08             	mov    0x8(%ebp),%eax
  801256:	ff d0                	call   *%eax
  801258:	83 c4 10             	add    $0x10,%esp
			break;
  80125b:	eb 35                	jmp    801292 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80125d:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
			break;
  801264:	eb 2c                	jmp    801292 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801266:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
			break;
  80126d:	eb 23                	jmp    801292 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80126f:	83 ec 08             	sub    $0x8,%esp
  801272:	ff 75 0c             	pushl  0xc(%ebp)
  801275:	6a 25                	push   $0x25
  801277:	8b 45 08             	mov    0x8(%ebp),%eax
  80127a:	ff d0                	call   *%eax
  80127c:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80127f:	ff 4d 10             	decl   0x10(%ebp)
  801282:	eb 03                	jmp    801287 <vprintfmt+0x3c3>
  801284:	ff 4d 10             	decl   0x10(%ebp)
  801287:	8b 45 10             	mov    0x10(%ebp),%eax
  80128a:	48                   	dec    %eax
  80128b:	8a 00                	mov    (%eax),%al
  80128d:	3c 25                	cmp    $0x25,%al
  80128f:	75 f3                	jne    801284 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801291:	90                   	nop
		}
	}
  801292:	e9 35 fc ff ff       	jmp    800ecc <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801297:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801298:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80129b:	5b                   	pop    %ebx
  80129c:	5e                   	pop    %esi
  80129d:	5d                   	pop    %ebp
  80129e:	c3                   	ret    

0080129f <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80129f:	55                   	push   %ebp
  8012a0:	89 e5                	mov    %esp,%ebp
  8012a2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8012a5:	8d 45 10             	lea    0x10(%ebp),%eax
  8012a8:	83 c0 04             	add    $0x4,%eax
  8012ab:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8012ae:	8b 45 10             	mov    0x10(%ebp),%eax
  8012b1:	ff 75 f4             	pushl  -0xc(%ebp)
  8012b4:	50                   	push   %eax
  8012b5:	ff 75 0c             	pushl  0xc(%ebp)
  8012b8:	ff 75 08             	pushl  0x8(%ebp)
  8012bb:	e8 04 fc ff ff       	call   800ec4 <vprintfmt>
  8012c0:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8012c3:	90                   	nop
  8012c4:	c9                   	leave  
  8012c5:	c3                   	ret    

008012c6 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8012c6:	55                   	push   %ebp
  8012c7:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8012c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cc:	8b 40 08             	mov    0x8(%eax),%eax
  8012cf:	8d 50 01             	lea    0x1(%eax),%edx
  8012d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d5:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8012d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012db:	8b 10                	mov    (%eax),%edx
  8012dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e0:	8b 40 04             	mov    0x4(%eax),%eax
  8012e3:	39 c2                	cmp    %eax,%edx
  8012e5:	73 12                	jae    8012f9 <sprintputch+0x33>
		*b->buf++ = ch;
  8012e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ea:	8b 00                	mov    (%eax),%eax
  8012ec:	8d 48 01             	lea    0x1(%eax),%ecx
  8012ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012f2:	89 0a                	mov    %ecx,(%edx)
  8012f4:	8b 55 08             	mov    0x8(%ebp),%edx
  8012f7:	88 10                	mov    %dl,(%eax)
}
  8012f9:	90                   	nop
  8012fa:	5d                   	pop    %ebp
  8012fb:	c3                   	ret    

008012fc <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012fc:	55                   	push   %ebp
  8012fd:	89 e5                	mov    %esp,%ebp
  8012ff:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801302:	8b 45 08             	mov    0x8(%ebp),%eax
  801305:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801308:	8b 45 0c             	mov    0xc(%ebp),%eax
  80130b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80130e:	8b 45 08             	mov    0x8(%ebp),%eax
  801311:	01 d0                	add    %edx,%eax
  801313:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801316:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80131d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801321:	74 06                	je     801329 <vsnprintf+0x2d>
  801323:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801327:	7f 07                	jg     801330 <vsnprintf+0x34>
		return -E_INVAL;
  801329:	b8 03 00 00 00       	mov    $0x3,%eax
  80132e:	eb 20                	jmp    801350 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801330:	ff 75 14             	pushl  0x14(%ebp)
  801333:	ff 75 10             	pushl  0x10(%ebp)
  801336:	8d 45 ec             	lea    -0x14(%ebp),%eax
  801339:	50                   	push   %eax
  80133a:	68 c6 12 80 00       	push   $0x8012c6
  80133f:	e8 80 fb ff ff       	call   800ec4 <vprintfmt>
  801344:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801347:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80134a:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80134d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801350:	c9                   	leave  
  801351:	c3                   	ret    

00801352 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801352:	55                   	push   %ebp
  801353:	89 e5                	mov    %esp,%ebp
  801355:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801358:	8d 45 10             	lea    0x10(%ebp),%eax
  80135b:	83 c0 04             	add    $0x4,%eax
  80135e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801361:	8b 45 10             	mov    0x10(%ebp),%eax
  801364:	ff 75 f4             	pushl  -0xc(%ebp)
  801367:	50                   	push   %eax
  801368:	ff 75 0c             	pushl  0xc(%ebp)
  80136b:	ff 75 08             	pushl  0x8(%ebp)
  80136e:	e8 89 ff ff ff       	call   8012fc <vsnprintf>
  801373:	83 c4 10             	add    $0x10,%esp
  801376:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801379:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80137c:	c9                   	leave  
  80137d:	c3                   	ret    

0080137e <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80137e:	55                   	push   %ebp
  80137f:	89 e5                	mov    %esp,%ebp
  801381:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801384:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80138b:	eb 06                	jmp    801393 <strlen+0x15>
		n++;
  80138d:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801390:	ff 45 08             	incl   0x8(%ebp)
  801393:	8b 45 08             	mov    0x8(%ebp),%eax
  801396:	8a 00                	mov    (%eax),%al
  801398:	84 c0                	test   %al,%al
  80139a:	75 f1                	jne    80138d <strlen+0xf>
		n++;
	return n;
  80139c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80139f:	c9                   	leave  
  8013a0:	c3                   	ret    

008013a1 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8013a1:	55                   	push   %ebp
  8013a2:	89 e5                	mov    %esp,%ebp
  8013a4:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013a7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013ae:	eb 09                	jmp    8013b9 <strnlen+0x18>
		n++;
  8013b0:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013b3:	ff 45 08             	incl   0x8(%ebp)
  8013b6:	ff 4d 0c             	decl   0xc(%ebp)
  8013b9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013bd:	74 09                	je     8013c8 <strnlen+0x27>
  8013bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c2:	8a 00                	mov    (%eax),%al
  8013c4:	84 c0                	test   %al,%al
  8013c6:	75 e8                	jne    8013b0 <strnlen+0xf>
		n++;
	return n;
  8013c8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013cb:	c9                   	leave  
  8013cc:	c3                   	ret    

008013cd <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8013cd:	55                   	push   %ebp
  8013ce:	89 e5                	mov    %esp,%ebp
  8013d0:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8013d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8013d9:	90                   	nop
  8013da:	8b 45 08             	mov    0x8(%ebp),%eax
  8013dd:	8d 50 01             	lea    0x1(%eax),%edx
  8013e0:	89 55 08             	mov    %edx,0x8(%ebp)
  8013e3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013e6:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013e9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013ec:	8a 12                	mov    (%edx),%dl
  8013ee:	88 10                	mov    %dl,(%eax)
  8013f0:	8a 00                	mov    (%eax),%al
  8013f2:	84 c0                	test   %al,%al
  8013f4:	75 e4                	jne    8013da <strcpy+0xd>
		/* do nothing */;
	return ret;
  8013f6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013f9:	c9                   	leave  
  8013fa:	c3                   	ret    

008013fb <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8013fb:	55                   	push   %ebp
  8013fc:	89 e5                	mov    %esp,%ebp
  8013fe:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801401:	8b 45 08             	mov    0x8(%ebp),%eax
  801404:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801407:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80140e:	eb 1f                	jmp    80142f <strncpy+0x34>
		*dst++ = *src;
  801410:	8b 45 08             	mov    0x8(%ebp),%eax
  801413:	8d 50 01             	lea    0x1(%eax),%edx
  801416:	89 55 08             	mov    %edx,0x8(%ebp)
  801419:	8b 55 0c             	mov    0xc(%ebp),%edx
  80141c:	8a 12                	mov    (%edx),%dl
  80141e:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801420:	8b 45 0c             	mov    0xc(%ebp),%eax
  801423:	8a 00                	mov    (%eax),%al
  801425:	84 c0                	test   %al,%al
  801427:	74 03                	je     80142c <strncpy+0x31>
			src++;
  801429:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80142c:	ff 45 fc             	incl   -0x4(%ebp)
  80142f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801432:	3b 45 10             	cmp    0x10(%ebp),%eax
  801435:	72 d9                	jb     801410 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801437:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80143a:	c9                   	leave  
  80143b:	c3                   	ret    

0080143c <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80143c:	55                   	push   %ebp
  80143d:	89 e5                	mov    %esp,%ebp
  80143f:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801442:	8b 45 08             	mov    0x8(%ebp),%eax
  801445:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801448:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80144c:	74 30                	je     80147e <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80144e:	eb 16                	jmp    801466 <strlcpy+0x2a>
			*dst++ = *src++;
  801450:	8b 45 08             	mov    0x8(%ebp),%eax
  801453:	8d 50 01             	lea    0x1(%eax),%edx
  801456:	89 55 08             	mov    %edx,0x8(%ebp)
  801459:	8b 55 0c             	mov    0xc(%ebp),%edx
  80145c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80145f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801462:	8a 12                	mov    (%edx),%dl
  801464:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801466:	ff 4d 10             	decl   0x10(%ebp)
  801469:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80146d:	74 09                	je     801478 <strlcpy+0x3c>
  80146f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801472:	8a 00                	mov    (%eax),%al
  801474:	84 c0                	test   %al,%al
  801476:	75 d8                	jne    801450 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801478:	8b 45 08             	mov    0x8(%ebp),%eax
  80147b:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80147e:	8b 55 08             	mov    0x8(%ebp),%edx
  801481:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801484:	29 c2                	sub    %eax,%edx
  801486:	89 d0                	mov    %edx,%eax
}
  801488:	c9                   	leave  
  801489:	c3                   	ret    

0080148a <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80148a:	55                   	push   %ebp
  80148b:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80148d:	eb 06                	jmp    801495 <strcmp+0xb>
		p++, q++;
  80148f:	ff 45 08             	incl   0x8(%ebp)
  801492:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801495:	8b 45 08             	mov    0x8(%ebp),%eax
  801498:	8a 00                	mov    (%eax),%al
  80149a:	84 c0                	test   %al,%al
  80149c:	74 0e                	je     8014ac <strcmp+0x22>
  80149e:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a1:	8a 10                	mov    (%eax),%dl
  8014a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a6:	8a 00                	mov    (%eax),%al
  8014a8:	38 c2                	cmp    %al,%dl
  8014aa:	74 e3                	je     80148f <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8014ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8014af:	8a 00                	mov    (%eax),%al
  8014b1:	0f b6 d0             	movzbl %al,%edx
  8014b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b7:	8a 00                	mov    (%eax),%al
  8014b9:	0f b6 c0             	movzbl %al,%eax
  8014bc:	29 c2                	sub    %eax,%edx
  8014be:	89 d0                	mov    %edx,%eax
}
  8014c0:	5d                   	pop    %ebp
  8014c1:	c3                   	ret    

008014c2 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8014c2:	55                   	push   %ebp
  8014c3:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8014c5:	eb 09                	jmp    8014d0 <strncmp+0xe>
		n--, p++, q++;
  8014c7:	ff 4d 10             	decl   0x10(%ebp)
  8014ca:	ff 45 08             	incl   0x8(%ebp)
  8014cd:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8014d0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014d4:	74 17                	je     8014ed <strncmp+0x2b>
  8014d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d9:	8a 00                	mov    (%eax),%al
  8014db:	84 c0                	test   %al,%al
  8014dd:	74 0e                	je     8014ed <strncmp+0x2b>
  8014df:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e2:	8a 10                	mov    (%eax),%dl
  8014e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e7:	8a 00                	mov    (%eax),%al
  8014e9:	38 c2                	cmp    %al,%dl
  8014eb:	74 da                	je     8014c7 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014ed:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014f1:	75 07                	jne    8014fa <strncmp+0x38>
		return 0;
  8014f3:	b8 00 00 00 00       	mov    $0x0,%eax
  8014f8:	eb 14                	jmp    80150e <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8014fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8014fd:	8a 00                	mov    (%eax),%al
  8014ff:	0f b6 d0             	movzbl %al,%edx
  801502:	8b 45 0c             	mov    0xc(%ebp),%eax
  801505:	8a 00                	mov    (%eax),%al
  801507:	0f b6 c0             	movzbl %al,%eax
  80150a:	29 c2                	sub    %eax,%edx
  80150c:	89 d0                	mov    %edx,%eax
}
  80150e:	5d                   	pop    %ebp
  80150f:	c3                   	ret    

00801510 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801510:	55                   	push   %ebp
  801511:	89 e5                	mov    %esp,%ebp
  801513:	83 ec 04             	sub    $0x4,%esp
  801516:	8b 45 0c             	mov    0xc(%ebp),%eax
  801519:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80151c:	eb 12                	jmp    801530 <strchr+0x20>
		if (*s == c)
  80151e:	8b 45 08             	mov    0x8(%ebp),%eax
  801521:	8a 00                	mov    (%eax),%al
  801523:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801526:	75 05                	jne    80152d <strchr+0x1d>
			return (char *) s;
  801528:	8b 45 08             	mov    0x8(%ebp),%eax
  80152b:	eb 11                	jmp    80153e <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80152d:	ff 45 08             	incl   0x8(%ebp)
  801530:	8b 45 08             	mov    0x8(%ebp),%eax
  801533:	8a 00                	mov    (%eax),%al
  801535:	84 c0                	test   %al,%al
  801537:	75 e5                	jne    80151e <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801539:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80153e:	c9                   	leave  
  80153f:	c3                   	ret    

00801540 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801540:	55                   	push   %ebp
  801541:	89 e5                	mov    %esp,%ebp
  801543:	83 ec 04             	sub    $0x4,%esp
  801546:	8b 45 0c             	mov    0xc(%ebp),%eax
  801549:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80154c:	eb 0d                	jmp    80155b <strfind+0x1b>
		if (*s == c)
  80154e:	8b 45 08             	mov    0x8(%ebp),%eax
  801551:	8a 00                	mov    (%eax),%al
  801553:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801556:	74 0e                	je     801566 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801558:	ff 45 08             	incl   0x8(%ebp)
  80155b:	8b 45 08             	mov    0x8(%ebp),%eax
  80155e:	8a 00                	mov    (%eax),%al
  801560:	84 c0                	test   %al,%al
  801562:	75 ea                	jne    80154e <strfind+0xe>
  801564:	eb 01                	jmp    801567 <strfind+0x27>
		if (*s == c)
			break;
  801566:	90                   	nop
	return (char *) s;
  801567:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80156a:	c9                   	leave  
  80156b:	c3                   	ret    

0080156c <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80156c:	55                   	push   %ebp
  80156d:	89 e5                	mov    %esp,%ebp
  80156f:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801572:	8b 45 08             	mov    0x8(%ebp),%eax
  801575:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801578:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80157c:	76 63                	jbe    8015e1 <memset+0x75>
		uint64 data_block = c;
  80157e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801581:	99                   	cltd   
  801582:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801585:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801588:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80158b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80158e:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801592:	c1 e0 08             	shl    $0x8,%eax
  801595:	09 45 f0             	or     %eax,-0x10(%ebp)
  801598:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80159b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80159e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015a1:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8015a5:	c1 e0 10             	shl    $0x10,%eax
  8015a8:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015ab:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8015ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015b1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015b4:	89 c2                	mov    %eax,%edx
  8015b6:	b8 00 00 00 00       	mov    $0x0,%eax
  8015bb:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015be:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8015c1:	eb 18                	jmp    8015db <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8015c3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015c6:	8d 41 08             	lea    0x8(%ecx),%eax
  8015c9:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8015cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015cf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015d2:	89 01                	mov    %eax,(%ecx)
  8015d4:	89 51 04             	mov    %edx,0x4(%ecx)
  8015d7:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8015db:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015df:	77 e2                	ja     8015c3 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8015e1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015e5:	74 23                	je     80160a <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8015e7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015ea:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015ed:	eb 0e                	jmp    8015fd <memset+0x91>
			*p8++ = (uint8)c;
  8015ef:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015f2:	8d 50 01             	lea    0x1(%eax),%edx
  8015f5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8015f8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015fb:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8015fd:	8b 45 10             	mov    0x10(%ebp),%eax
  801600:	8d 50 ff             	lea    -0x1(%eax),%edx
  801603:	89 55 10             	mov    %edx,0x10(%ebp)
  801606:	85 c0                	test   %eax,%eax
  801608:	75 e5                	jne    8015ef <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80160a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80160d:	c9                   	leave  
  80160e:	c3                   	ret    

0080160f <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80160f:	55                   	push   %ebp
  801610:	89 e5                	mov    %esp,%ebp
  801612:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801615:	8b 45 0c             	mov    0xc(%ebp),%eax
  801618:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80161b:	8b 45 08             	mov    0x8(%ebp),%eax
  80161e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801621:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801625:	76 24                	jbe    80164b <memcpy+0x3c>
		while(n >= 8){
  801627:	eb 1c                	jmp    801645 <memcpy+0x36>
			*d64 = *s64;
  801629:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80162c:	8b 50 04             	mov    0x4(%eax),%edx
  80162f:	8b 00                	mov    (%eax),%eax
  801631:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801634:	89 01                	mov    %eax,(%ecx)
  801636:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801639:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80163d:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801641:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801645:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801649:	77 de                	ja     801629 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80164b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80164f:	74 31                	je     801682 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801651:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801654:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801657:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80165a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80165d:	eb 16                	jmp    801675 <memcpy+0x66>
			*d8++ = *s8++;
  80165f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801662:	8d 50 01             	lea    0x1(%eax),%edx
  801665:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801668:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80166b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80166e:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801671:	8a 12                	mov    (%edx),%dl
  801673:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801675:	8b 45 10             	mov    0x10(%ebp),%eax
  801678:	8d 50 ff             	lea    -0x1(%eax),%edx
  80167b:	89 55 10             	mov    %edx,0x10(%ebp)
  80167e:	85 c0                	test   %eax,%eax
  801680:	75 dd                	jne    80165f <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801682:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801685:	c9                   	leave  
  801686:	c3                   	ret    

00801687 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801687:	55                   	push   %ebp
  801688:	89 e5                	mov    %esp,%ebp
  80168a:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80168d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801690:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801693:	8b 45 08             	mov    0x8(%ebp),%eax
  801696:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801699:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80169c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80169f:	73 50                	jae    8016f1 <memmove+0x6a>
  8016a1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016a4:	8b 45 10             	mov    0x10(%ebp),%eax
  8016a7:	01 d0                	add    %edx,%eax
  8016a9:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016ac:	76 43                	jbe    8016f1 <memmove+0x6a>
		s += n;
  8016ae:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b1:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8016b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b7:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8016ba:	eb 10                	jmp    8016cc <memmove+0x45>
			*--d = *--s;
  8016bc:	ff 4d f8             	decl   -0x8(%ebp)
  8016bf:	ff 4d fc             	decl   -0x4(%ebp)
  8016c2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016c5:	8a 10                	mov    (%eax),%dl
  8016c7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016ca:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8016cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8016cf:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016d2:	89 55 10             	mov    %edx,0x10(%ebp)
  8016d5:	85 c0                	test   %eax,%eax
  8016d7:	75 e3                	jne    8016bc <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8016d9:	eb 23                	jmp    8016fe <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8016db:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016de:	8d 50 01             	lea    0x1(%eax),%edx
  8016e1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016e4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016e7:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016ea:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016ed:	8a 12                	mov    (%edx),%dl
  8016ef:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8016f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8016f4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016f7:	89 55 10             	mov    %edx,0x10(%ebp)
  8016fa:	85 c0                	test   %eax,%eax
  8016fc:	75 dd                	jne    8016db <memmove+0x54>
			*d++ = *s++;

	return dst;
  8016fe:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801701:	c9                   	leave  
  801702:	c3                   	ret    

00801703 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801703:	55                   	push   %ebp
  801704:	89 e5                	mov    %esp,%ebp
  801706:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801709:	8b 45 08             	mov    0x8(%ebp),%eax
  80170c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80170f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801712:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801715:	eb 2a                	jmp    801741 <memcmp+0x3e>
		if (*s1 != *s2)
  801717:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80171a:	8a 10                	mov    (%eax),%dl
  80171c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80171f:	8a 00                	mov    (%eax),%al
  801721:	38 c2                	cmp    %al,%dl
  801723:	74 16                	je     80173b <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801725:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801728:	8a 00                	mov    (%eax),%al
  80172a:	0f b6 d0             	movzbl %al,%edx
  80172d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801730:	8a 00                	mov    (%eax),%al
  801732:	0f b6 c0             	movzbl %al,%eax
  801735:	29 c2                	sub    %eax,%edx
  801737:	89 d0                	mov    %edx,%eax
  801739:	eb 18                	jmp    801753 <memcmp+0x50>
		s1++, s2++;
  80173b:	ff 45 fc             	incl   -0x4(%ebp)
  80173e:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801741:	8b 45 10             	mov    0x10(%ebp),%eax
  801744:	8d 50 ff             	lea    -0x1(%eax),%edx
  801747:	89 55 10             	mov    %edx,0x10(%ebp)
  80174a:	85 c0                	test   %eax,%eax
  80174c:	75 c9                	jne    801717 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80174e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801753:	c9                   	leave  
  801754:	c3                   	ret    

00801755 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801755:	55                   	push   %ebp
  801756:	89 e5                	mov    %esp,%ebp
  801758:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80175b:	8b 55 08             	mov    0x8(%ebp),%edx
  80175e:	8b 45 10             	mov    0x10(%ebp),%eax
  801761:	01 d0                	add    %edx,%eax
  801763:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801766:	eb 15                	jmp    80177d <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801768:	8b 45 08             	mov    0x8(%ebp),%eax
  80176b:	8a 00                	mov    (%eax),%al
  80176d:	0f b6 d0             	movzbl %al,%edx
  801770:	8b 45 0c             	mov    0xc(%ebp),%eax
  801773:	0f b6 c0             	movzbl %al,%eax
  801776:	39 c2                	cmp    %eax,%edx
  801778:	74 0d                	je     801787 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80177a:	ff 45 08             	incl   0x8(%ebp)
  80177d:	8b 45 08             	mov    0x8(%ebp),%eax
  801780:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801783:	72 e3                	jb     801768 <memfind+0x13>
  801785:	eb 01                	jmp    801788 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801787:	90                   	nop
	return (void *) s;
  801788:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80178b:	c9                   	leave  
  80178c:	c3                   	ret    

0080178d <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80178d:	55                   	push   %ebp
  80178e:	89 e5                	mov    %esp,%ebp
  801790:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801793:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80179a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017a1:	eb 03                	jmp    8017a6 <strtol+0x19>
		s++;
  8017a3:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a9:	8a 00                	mov    (%eax),%al
  8017ab:	3c 20                	cmp    $0x20,%al
  8017ad:	74 f4                	je     8017a3 <strtol+0x16>
  8017af:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b2:	8a 00                	mov    (%eax),%al
  8017b4:	3c 09                	cmp    $0x9,%al
  8017b6:	74 eb                	je     8017a3 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8017b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bb:	8a 00                	mov    (%eax),%al
  8017bd:	3c 2b                	cmp    $0x2b,%al
  8017bf:	75 05                	jne    8017c6 <strtol+0x39>
		s++;
  8017c1:	ff 45 08             	incl   0x8(%ebp)
  8017c4:	eb 13                	jmp    8017d9 <strtol+0x4c>
	else if (*s == '-')
  8017c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c9:	8a 00                	mov    (%eax),%al
  8017cb:	3c 2d                	cmp    $0x2d,%al
  8017cd:	75 0a                	jne    8017d9 <strtol+0x4c>
		s++, neg = 1;
  8017cf:	ff 45 08             	incl   0x8(%ebp)
  8017d2:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8017d9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017dd:	74 06                	je     8017e5 <strtol+0x58>
  8017df:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8017e3:	75 20                	jne    801805 <strtol+0x78>
  8017e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e8:	8a 00                	mov    (%eax),%al
  8017ea:	3c 30                	cmp    $0x30,%al
  8017ec:	75 17                	jne    801805 <strtol+0x78>
  8017ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f1:	40                   	inc    %eax
  8017f2:	8a 00                	mov    (%eax),%al
  8017f4:	3c 78                	cmp    $0x78,%al
  8017f6:	75 0d                	jne    801805 <strtol+0x78>
		s += 2, base = 16;
  8017f8:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8017fc:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801803:	eb 28                	jmp    80182d <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801805:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801809:	75 15                	jne    801820 <strtol+0x93>
  80180b:	8b 45 08             	mov    0x8(%ebp),%eax
  80180e:	8a 00                	mov    (%eax),%al
  801810:	3c 30                	cmp    $0x30,%al
  801812:	75 0c                	jne    801820 <strtol+0x93>
		s++, base = 8;
  801814:	ff 45 08             	incl   0x8(%ebp)
  801817:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80181e:	eb 0d                	jmp    80182d <strtol+0xa0>
	else if (base == 0)
  801820:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801824:	75 07                	jne    80182d <strtol+0xa0>
		base = 10;
  801826:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80182d:	8b 45 08             	mov    0x8(%ebp),%eax
  801830:	8a 00                	mov    (%eax),%al
  801832:	3c 2f                	cmp    $0x2f,%al
  801834:	7e 19                	jle    80184f <strtol+0xc2>
  801836:	8b 45 08             	mov    0x8(%ebp),%eax
  801839:	8a 00                	mov    (%eax),%al
  80183b:	3c 39                	cmp    $0x39,%al
  80183d:	7f 10                	jg     80184f <strtol+0xc2>
			dig = *s - '0';
  80183f:	8b 45 08             	mov    0x8(%ebp),%eax
  801842:	8a 00                	mov    (%eax),%al
  801844:	0f be c0             	movsbl %al,%eax
  801847:	83 e8 30             	sub    $0x30,%eax
  80184a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80184d:	eb 42                	jmp    801891 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80184f:	8b 45 08             	mov    0x8(%ebp),%eax
  801852:	8a 00                	mov    (%eax),%al
  801854:	3c 60                	cmp    $0x60,%al
  801856:	7e 19                	jle    801871 <strtol+0xe4>
  801858:	8b 45 08             	mov    0x8(%ebp),%eax
  80185b:	8a 00                	mov    (%eax),%al
  80185d:	3c 7a                	cmp    $0x7a,%al
  80185f:	7f 10                	jg     801871 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801861:	8b 45 08             	mov    0x8(%ebp),%eax
  801864:	8a 00                	mov    (%eax),%al
  801866:	0f be c0             	movsbl %al,%eax
  801869:	83 e8 57             	sub    $0x57,%eax
  80186c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80186f:	eb 20                	jmp    801891 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801871:	8b 45 08             	mov    0x8(%ebp),%eax
  801874:	8a 00                	mov    (%eax),%al
  801876:	3c 40                	cmp    $0x40,%al
  801878:	7e 39                	jle    8018b3 <strtol+0x126>
  80187a:	8b 45 08             	mov    0x8(%ebp),%eax
  80187d:	8a 00                	mov    (%eax),%al
  80187f:	3c 5a                	cmp    $0x5a,%al
  801881:	7f 30                	jg     8018b3 <strtol+0x126>
			dig = *s - 'A' + 10;
  801883:	8b 45 08             	mov    0x8(%ebp),%eax
  801886:	8a 00                	mov    (%eax),%al
  801888:	0f be c0             	movsbl %al,%eax
  80188b:	83 e8 37             	sub    $0x37,%eax
  80188e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801891:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801894:	3b 45 10             	cmp    0x10(%ebp),%eax
  801897:	7d 19                	jge    8018b2 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801899:	ff 45 08             	incl   0x8(%ebp)
  80189c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80189f:	0f af 45 10          	imul   0x10(%ebp),%eax
  8018a3:	89 c2                	mov    %eax,%edx
  8018a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018a8:	01 d0                	add    %edx,%eax
  8018aa:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8018ad:	e9 7b ff ff ff       	jmp    80182d <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8018b2:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8018b3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8018b7:	74 08                	je     8018c1 <strtol+0x134>
		*endptr = (char *) s;
  8018b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018bc:	8b 55 08             	mov    0x8(%ebp),%edx
  8018bf:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8018c1:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8018c5:	74 07                	je     8018ce <strtol+0x141>
  8018c7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018ca:	f7 d8                	neg    %eax
  8018cc:	eb 03                	jmp    8018d1 <strtol+0x144>
  8018ce:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8018d1:	c9                   	leave  
  8018d2:	c3                   	ret    

008018d3 <ltostr>:

void
ltostr(long value, char *str)
{
  8018d3:	55                   	push   %ebp
  8018d4:	89 e5                	mov    %esp,%ebp
  8018d6:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8018d9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8018e0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8018e7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018eb:	79 13                	jns    801900 <ltostr+0x2d>
	{
		neg = 1;
  8018ed:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8018f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018f7:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8018fa:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8018fd:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801900:	8b 45 08             	mov    0x8(%ebp),%eax
  801903:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801908:	99                   	cltd   
  801909:	f7 f9                	idiv   %ecx
  80190b:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80190e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801911:	8d 50 01             	lea    0x1(%eax),%edx
  801914:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801917:	89 c2                	mov    %eax,%edx
  801919:	8b 45 0c             	mov    0xc(%ebp),%eax
  80191c:	01 d0                	add    %edx,%eax
  80191e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801921:	83 c2 30             	add    $0x30,%edx
  801924:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801926:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801929:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80192e:	f7 e9                	imul   %ecx
  801930:	c1 fa 02             	sar    $0x2,%edx
  801933:	89 c8                	mov    %ecx,%eax
  801935:	c1 f8 1f             	sar    $0x1f,%eax
  801938:	29 c2                	sub    %eax,%edx
  80193a:	89 d0                	mov    %edx,%eax
  80193c:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80193f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801943:	75 bb                	jne    801900 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801945:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80194c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80194f:	48                   	dec    %eax
  801950:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801953:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801957:	74 3d                	je     801996 <ltostr+0xc3>
		start = 1 ;
  801959:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801960:	eb 34                	jmp    801996 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801962:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801965:	8b 45 0c             	mov    0xc(%ebp),%eax
  801968:	01 d0                	add    %edx,%eax
  80196a:	8a 00                	mov    (%eax),%al
  80196c:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80196f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801972:	8b 45 0c             	mov    0xc(%ebp),%eax
  801975:	01 c2                	add    %eax,%edx
  801977:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80197a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80197d:	01 c8                	add    %ecx,%eax
  80197f:	8a 00                	mov    (%eax),%al
  801981:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801983:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801986:	8b 45 0c             	mov    0xc(%ebp),%eax
  801989:	01 c2                	add    %eax,%edx
  80198b:	8a 45 eb             	mov    -0x15(%ebp),%al
  80198e:	88 02                	mov    %al,(%edx)
		start++ ;
  801990:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801993:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801996:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801999:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80199c:	7c c4                	jl     801962 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80199e:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8019a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019a4:	01 d0                	add    %edx,%eax
  8019a6:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8019a9:	90                   	nop
  8019aa:	c9                   	leave  
  8019ab:	c3                   	ret    

008019ac <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8019ac:	55                   	push   %ebp
  8019ad:	89 e5                	mov    %esp,%ebp
  8019af:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8019b2:	ff 75 08             	pushl  0x8(%ebp)
  8019b5:	e8 c4 f9 ff ff       	call   80137e <strlen>
  8019ba:	83 c4 04             	add    $0x4,%esp
  8019bd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8019c0:	ff 75 0c             	pushl  0xc(%ebp)
  8019c3:	e8 b6 f9 ff ff       	call   80137e <strlen>
  8019c8:	83 c4 04             	add    $0x4,%esp
  8019cb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8019ce:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8019d5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019dc:	eb 17                	jmp    8019f5 <strcconcat+0x49>
		final[s] = str1[s] ;
  8019de:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019e1:	8b 45 10             	mov    0x10(%ebp),%eax
  8019e4:	01 c2                	add    %eax,%edx
  8019e6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ec:	01 c8                	add    %ecx,%eax
  8019ee:	8a 00                	mov    (%eax),%al
  8019f0:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8019f2:	ff 45 fc             	incl   -0x4(%ebp)
  8019f5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019f8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8019fb:	7c e1                	jl     8019de <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8019fd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801a04:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801a0b:	eb 1f                	jmp    801a2c <strcconcat+0x80>
		final[s++] = str2[i] ;
  801a0d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a10:	8d 50 01             	lea    0x1(%eax),%edx
  801a13:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801a16:	89 c2                	mov    %eax,%edx
  801a18:	8b 45 10             	mov    0x10(%ebp),%eax
  801a1b:	01 c2                	add    %eax,%edx
  801a1d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801a20:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a23:	01 c8                	add    %ecx,%eax
  801a25:	8a 00                	mov    (%eax),%al
  801a27:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801a29:	ff 45 f8             	incl   -0x8(%ebp)
  801a2c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a2f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a32:	7c d9                	jl     801a0d <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801a34:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a37:	8b 45 10             	mov    0x10(%ebp),%eax
  801a3a:	01 d0                	add    %edx,%eax
  801a3c:	c6 00 00             	movb   $0x0,(%eax)
}
  801a3f:	90                   	nop
  801a40:	c9                   	leave  
  801a41:	c3                   	ret    

00801a42 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a42:	55                   	push   %ebp
  801a43:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a45:	8b 45 14             	mov    0x14(%ebp),%eax
  801a48:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a4e:	8b 45 14             	mov    0x14(%ebp),%eax
  801a51:	8b 00                	mov    (%eax),%eax
  801a53:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a5a:	8b 45 10             	mov    0x10(%ebp),%eax
  801a5d:	01 d0                	add    %edx,%eax
  801a5f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a65:	eb 0c                	jmp    801a73 <strsplit+0x31>
			*string++ = 0;
  801a67:	8b 45 08             	mov    0x8(%ebp),%eax
  801a6a:	8d 50 01             	lea    0x1(%eax),%edx
  801a6d:	89 55 08             	mov    %edx,0x8(%ebp)
  801a70:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a73:	8b 45 08             	mov    0x8(%ebp),%eax
  801a76:	8a 00                	mov    (%eax),%al
  801a78:	84 c0                	test   %al,%al
  801a7a:	74 18                	je     801a94 <strsplit+0x52>
  801a7c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7f:	8a 00                	mov    (%eax),%al
  801a81:	0f be c0             	movsbl %al,%eax
  801a84:	50                   	push   %eax
  801a85:	ff 75 0c             	pushl  0xc(%ebp)
  801a88:	e8 83 fa ff ff       	call   801510 <strchr>
  801a8d:	83 c4 08             	add    $0x8,%esp
  801a90:	85 c0                	test   %eax,%eax
  801a92:	75 d3                	jne    801a67 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801a94:	8b 45 08             	mov    0x8(%ebp),%eax
  801a97:	8a 00                	mov    (%eax),%al
  801a99:	84 c0                	test   %al,%al
  801a9b:	74 5a                	je     801af7 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801a9d:	8b 45 14             	mov    0x14(%ebp),%eax
  801aa0:	8b 00                	mov    (%eax),%eax
  801aa2:	83 f8 0f             	cmp    $0xf,%eax
  801aa5:	75 07                	jne    801aae <strsplit+0x6c>
		{
			return 0;
  801aa7:	b8 00 00 00 00       	mov    $0x0,%eax
  801aac:	eb 66                	jmp    801b14 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801aae:	8b 45 14             	mov    0x14(%ebp),%eax
  801ab1:	8b 00                	mov    (%eax),%eax
  801ab3:	8d 48 01             	lea    0x1(%eax),%ecx
  801ab6:	8b 55 14             	mov    0x14(%ebp),%edx
  801ab9:	89 0a                	mov    %ecx,(%edx)
  801abb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ac2:	8b 45 10             	mov    0x10(%ebp),%eax
  801ac5:	01 c2                	add    %eax,%edx
  801ac7:	8b 45 08             	mov    0x8(%ebp),%eax
  801aca:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801acc:	eb 03                	jmp    801ad1 <strsplit+0x8f>
			string++;
  801ace:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ad1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad4:	8a 00                	mov    (%eax),%al
  801ad6:	84 c0                	test   %al,%al
  801ad8:	74 8b                	je     801a65 <strsplit+0x23>
  801ada:	8b 45 08             	mov    0x8(%ebp),%eax
  801add:	8a 00                	mov    (%eax),%al
  801adf:	0f be c0             	movsbl %al,%eax
  801ae2:	50                   	push   %eax
  801ae3:	ff 75 0c             	pushl  0xc(%ebp)
  801ae6:	e8 25 fa ff ff       	call   801510 <strchr>
  801aeb:	83 c4 08             	add    $0x8,%esp
  801aee:	85 c0                	test   %eax,%eax
  801af0:	74 dc                	je     801ace <strsplit+0x8c>
			string++;
	}
  801af2:	e9 6e ff ff ff       	jmp    801a65 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801af7:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801af8:	8b 45 14             	mov    0x14(%ebp),%eax
  801afb:	8b 00                	mov    (%eax),%eax
  801afd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b04:	8b 45 10             	mov    0x10(%ebp),%eax
  801b07:	01 d0                	add    %edx,%eax
  801b09:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801b0f:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801b14:	c9                   	leave  
  801b15:	c3                   	ret    

00801b16 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801b16:	55                   	push   %ebp
  801b17:	89 e5                	mov    %esp,%ebp
  801b19:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801b1c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b1f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801b22:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b29:	eb 4a                	jmp    801b75 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801b2b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b2e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b31:	01 c2                	add    %eax,%edx
  801b33:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b36:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b39:	01 c8                	add    %ecx,%eax
  801b3b:	8a 00                	mov    (%eax),%al
  801b3d:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b3f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b42:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b45:	01 d0                	add    %edx,%eax
  801b47:	8a 00                	mov    (%eax),%al
  801b49:	3c 40                	cmp    $0x40,%al
  801b4b:	7e 25                	jle    801b72 <str2lower+0x5c>
  801b4d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b50:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b53:	01 d0                	add    %edx,%eax
  801b55:	8a 00                	mov    (%eax),%al
  801b57:	3c 5a                	cmp    $0x5a,%al
  801b59:	7f 17                	jg     801b72 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b5b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b5e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b61:	01 d0                	add    %edx,%eax
  801b63:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b66:	8b 55 08             	mov    0x8(%ebp),%edx
  801b69:	01 ca                	add    %ecx,%edx
  801b6b:	8a 12                	mov    (%edx),%dl
  801b6d:	83 c2 20             	add    $0x20,%edx
  801b70:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b72:	ff 45 fc             	incl   -0x4(%ebp)
  801b75:	ff 75 0c             	pushl  0xc(%ebp)
  801b78:	e8 01 f8 ff ff       	call   80137e <strlen>
  801b7d:	83 c4 04             	add    $0x4,%esp
  801b80:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b83:	7f a6                	jg     801b2b <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b85:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b88:	c9                   	leave  
  801b89:	c3                   	ret    

00801b8a <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801b8a:	55                   	push   %ebp
  801b8b:	89 e5                	mov    %esp,%ebp
  801b8d:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801b90:	a1 08 50 80 00       	mov    0x805008,%eax
  801b95:	85 c0                	test   %eax,%eax
  801b97:	74 2d                	je     801bc6 <uheap_init+0x3c>
	{
		buddy_init();
  801b99:	e8 bc 11 00 00       	call   802d5a <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801b9e:	e8 66 10 00 00       	call   802c09 <sys_get_uheap_strategy>
  801ba3:	a3 48 50 90 00       	mov    %eax,0x905048
		uheapPageAllocStart = USER_HEAP_START;
  801ba8:	c7 05 20 51 90 00 00 	movl   $0x80000000,0x905120
  801baf:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801bb2:	c7 05 4c 50 90 00 00 	movl   $0x80000000,0x90504c
  801bb9:	00 00 80 
		__firstTimeFlag = 0;
  801bbc:	c7 05 08 50 80 00 00 	movl   $0x0,0x805008
  801bc3:	00 00 00 
	}
}
  801bc6:	90                   	nop
  801bc7:	c9                   	leave  
  801bc8:	c3                   	ret    

00801bc9 <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  801bc9:	55                   	push   %ebp
  801bca:	89 e5                	mov    %esp,%ebp
  801bcc:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  801bcf:	83 ec 0c             	sub    $0xc,%esp
  801bd2:	68 00 10 00 00       	push   $0x1000
  801bd7:	e8 67 00 00 00       	call   801c43 <malloc>
  801bdc:	83 c4 10             	add    $0x10,%esp
  801bdf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  801be2:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801be6:	75 07                	jne    801bef <create_buddy_space+0x26>
  801be8:	b8 00 00 00 00       	mov    $0x0,%eax
  801bed:	eb 1f                	jmp    801c0e <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801bef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bf2:	05 00 00 00 80       	add    $0x80000000,%eax
  801bf7:	c1 e8 0c             	shr    $0xc,%eax
  801bfa:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  801bfd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c00:	c7 04 85 40 50 88 00 	movl   $0x3,0x885040(,%eax,4)
  801c07:	03 00 00 00 
	return va;
  801c0b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801c0e:	c9                   	leave  
  801c0f:	c3                   	ret    

00801c10 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  801c10:	55                   	push   %ebp
  801c11:	89 e5                	mov    %esp,%ebp
  801c13:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801c16:	8b 45 08             	mov    0x8(%ebp),%eax
  801c19:	05 00 00 00 80       	add    $0x80000000,%eax
  801c1e:	c1 e8 0c             	shr    $0xc,%eax
  801c21:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  801c24:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c27:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801c2e:	01 00 00 00 
	free(va);
  801c32:	83 ec 0c             	sub    $0xc,%esp
  801c35:	ff 75 08             	pushl  0x8(%ebp)
  801c38:	e8 c2 01 00 00       	call   801dff <free>
  801c3d:	83 c4 10             	add    $0x10,%esp

}
  801c40:	90                   	nop
  801c41:	c9                   	leave  
  801c42:	c3                   	ret    

00801c43 <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  801c43:	55                   	push   %ebp
  801c44:	89 e5                	mov    %esp,%ebp
  801c46:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c49:	e8 3c ff ff ff       	call   801b8a <uheap_init>
	if (size == 0) return NULL ;
  801c4e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c52:	75 0a                	jne    801c5e <malloc+0x1b>
  801c54:	b8 00 00 00 00       	mov    $0x0,%eax
  801c59:	e9 9f 01 00 00       	jmp    801dfd <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801c5e:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801c65:	77 13                	ja     801c7a <malloc+0x37>
  801c67:	83 ec 0c             	sub    $0xc,%esp
  801c6a:	ff 75 08             	pushl  0x8(%ebp)
  801c6d:	e8 a3 11 00 00       	call   802e15 <alloc_block>
  801c72:	83 c4 10             	add    $0x10,%esp
  801c75:	e9 83 01 00 00       	jmp    801dfd <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  801c7a:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  801c81:	8b 55 08             	mov    0x8(%ebp),%edx
  801c84:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801c87:	01 d0                	add    %edx,%eax
  801c89:	48                   	dec    %eax
  801c8a:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801c8d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c90:	ba 00 00 00 00       	mov    $0x0,%edx
  801c95:	f7 75 e4             	divl   -0x1c(%ebp)
  801c98:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c9b:	29 d0                	sub    %edx,%eax
  801c9d:	c1 e8 0c             	shr    $0xc,%eax
  801ca0:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  801ca3:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801ca8:	05 00 00 00 80       	add    $0x80000000,%eax
  801cad:	c1 e8 0c             	shr    $0xc,%eax
  801cb0:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  801cb3:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  801cba:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  801cc1:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  801cc8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  801ccf:	eb 64                	jmp    801d35 <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  801cd1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cd4:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801cdb:	83 f8 02             	cmp    $0x2,%eax
  801cde:	75 48                	jne    801d28 <malloc+0xe5>
			if (areaSize[i] ==needed) {
  801ce0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ce3:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801cea:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801ced:	75 08                	jne    801cf7 <malloc+0xb4>
				start=i;
  801cef:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cf2:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  801cf5:	eb 46                	jmp    801d3d <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  801cf7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cfa:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801d01:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801d04:	76 22                	jbe    801d28 <malloc+0xe5>
  801d06:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d09:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801d10:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801d13:	76 13                	jbe    801d28 <malloc+0xe5>
				worstIndex = i;
  801d15:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d18:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  801d1b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d1e:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801d25:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  801d28:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d2b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801d32:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  801d35:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d38:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  801d3b:	72 94                	jb     801cd1 <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  801d3d:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801d41:	75 36                	jne    801d79 <malloc+0x136>
  801d43:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801d47:	74 30                	je     801d79 <malloc+0x136>
		start = worstIndex;
  801d49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d4c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  801d4f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d52:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d55:	01 c2                	add    %eax,%edx
  801d57:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d5a:	2b 45 dc             	sub    -0x24(%ebp),%eax
  801d5d:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  801d64:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d67:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d6a:	01 d0                	add    %edx,%eax
  801d6c:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801d73:	02 00 00 00 
  801d77:	eb 43                	jmp    801dbc <malloc+0x179>

	else if (start ==NO_AREA){
  801d79:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801d7d:	75 3d                	jne    801dbc <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  801d7f:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801d84:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801d89:	29 c2                	sub    %eax,%edx
  801d8b:	89 d0                	mov    %edx,%eax
  801d8d:	c1 e8 0c             	shr    $0xc,%eax
  801d90:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  801d93:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d96:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801d99:	76 07                	jbe    801da2 <malloc+0x15f>
  801d9b:	b8 00 00 00 00       	mov    $0x0,%eax
  801da0:	eb 5b                	jmp    801dfd <malloc+0x1ba>

		start=usedPages;
  801da2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801da5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  801da8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801dab:	c1 e0 0c             	shl    $0xc,%eax
  801dae:	89 c2                	mov    %eax,%edx
  801db0:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801db5:	01 d0                	add    %edx,%eax
  801db7:	a3 4c 50 90 00       	mov    %eax,0x90504c

	areaSize[start]= needed;
  801dbc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dbf:	8b 55 dc             	mov    -0x24(%ebp),%edx
  801dc2:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[start]= AREA_USED;
  801dc9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dcc:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801dd3:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  801dd7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dda:	05 00 00 08 00       	add    $0x80000,%eax
  801ddf:	c1 e0 0c             	shl    $0xc,%eax
  801de2:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  801de5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801de8:	c1 e0 0c             	shl    $0xc,%eax
  801deb:	83 ec 08             	sub    $0x8,%esp
  801dee:	50                   	push   %eax
  801def:	ff 75 d0             	pushl  -0x30(%ebp)
  801df2:	e8 47 0f 00 00       	call   802d3e <sys_allocate_user_mem>
  801df7:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  801dfa:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  801dfd:	c9                   	leave  
  801dfe:	c3                   	ret    

00801dff <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  801dff:	55                   	push   %ebp
  801e00:	89 e5                	mov    %esp,%ebp
  801e02:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801e05:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801e09:	0f 84 ea 01 00 00    	je     801ff9 <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  801e0f:	8b 45 08             	mov    0x8(%ebp),%eax
  801e12:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  801e15:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e18:	85 c0                	test   %eax,%eax
  801e1a:	79 0a                	jns    801e26 <free+0x27>
  801e1c:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801e21:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801e24:	72 17                	jb     801e3d <free+0x3e>
  801e26:	83 ec 04             	sub    $0x4,%esp
  801e29:	68 28 41 80 00       	push   $0x804128
  801e2e:	68 86 00 00 00       	push   $0x86
  801e33:	68 3f 41 80 00       	push   $0x80413f
  801e38:	e8 9a eb ff ff       	call   8009d7 <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  801e3d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e40:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801e43:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e46:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801e4b:	05 00 00 00 80       	add    $0x80000000,%eax
  801e50:	c1 e8 0c             	shr    $0xc,%eax
  801e53:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  801e56:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e59:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801e60:	83 f8 03             	cmp    $0x3,%eax
  801e63:	75 13                	jne    801e78 <free+0x79>
		free_block(virtual_address);
  801e65:	83 ec 0c             	sub    $0xc,%esp
  801e68:	ff 75 08             	pushl  0x8(%ebp)
  801e6b:	e8 0b 13 00 00       	call   80317b <free_block>
  801e70:	83 c4 10             	add    $0x10,%esp
		return;}
  801e73:	e9 82 01 00 00       	jmp    801ffa <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  801e78:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e7b:	25 ff 0f 00 00       	and    $0xfff,%eax
  801e80:	85 c0                	test   %eax,%eax
  801e82:	75 0f                	jne    801e93 <free+0x94>
  801e84:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e87:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801e8e:	83 f8 01             	cmp    $0x1,%eax
  801e91:	74 17                	je     801eaa <free+0xab>
  801e93:	83 ec 04             	sub    $0x4,%esp
  801e96:	68 28 41 80 00       	push   $0x804128
  801e9b:	68 8e 00 00 00       	push   $0x8e
  801ea0:	68 3f 41 80 00       	push   $0x80413f
  801ea5:	e8 2d eb ff ff       	call   8009d7 <_panic>

	uint32 n =areaSize[index];
  801eaa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ead:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801eb4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  801eb7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eba:	c1 e0 0c             	shl    $0xc,%eax
  801ebd:	83 ec 08             	sub    $0x8,%esp
  801ec0:	50                   	push   %eax
  801ec1:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ec4:	e8 59 0e 00 00       	call   802d22 <sys_free_user_mem>
  801ec9:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  801ecc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ecf:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801ed6:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  801eda:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801edf:	05 00 00 00 80       	add    $0x80000000,%eax
  801ee4:	c1 e8 0c             	shr    $0xc,%eax
  801ee7:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  801eea:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801eed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ef0:	01 d0                	add    %edx,%eax
  801ef2:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  801ef5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ef8:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801efb:	73 45                	jae    801f42 <free+0x143>
  801efd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f00:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801f07:	83 f8 02             	cmp    $0x2,%eax
  801f0a:	75 36                	jne    801f42 <free+0x143>
		n +=areaSize[next];
  801f0c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f0f:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f16:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  801f19:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f1c:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801f23:	00 00 00 00 
		areaState[next] =AREA_NONE;
  801f27:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f2a:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801f31:	00 00 00 00 
		areaSize[index] =n;}
  801f35:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f38:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801f3b:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)

	uint32 prev =NO_AREA;
  801f42:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  801f49:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  801f50:	eb 13                	jmp    801f65 <free+0x166>
		prev =i;
  801f52:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f55:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  801f58:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f5b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f62:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  801f65:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f68:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801f6b:	72 e5                	jb     801f52 <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  801f6d:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  801f71:	74 4b                	je     801fbe <free+0x1bf>
  801f73:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f76:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801f7d:	83 f8 02             	cmp    $0x2,%eax
  801f80:	75 3c                	jne    801fbe <free+0x1bf>
		n +=areaSize[prev];
  801f82:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f85:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f8c:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  801f8f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f92:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801f99:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801f9d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fa0:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801fa7:	00 00 00 00 
		areaSize[prev] =n;
  801fab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fae:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801fb1:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		index = prev;}
  801fb8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fbb:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  801fbe:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801fc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fc4:	01 d0                	add    %edx,%eax
  801fc6:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801fc9:	75 2f                	jne    801ffa <free+0x1fb>
		areaSize[index] =0;
  801fcb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fce:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801fd5:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801fd9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fdc:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  801fe3:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  801fe7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fea:	05 00 00 08 00       	add    $0x80000,%eax
  801fef:	c1 e0 0c             	shl    $0xc,%eax
  801ff2:	a3 4c 50 90 00       	mov    %eax,0x90504c
  801ff7:	eb 01                	jmp    801ffa <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801ff9:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  801ffa:	c9                   	leave  
  801ffb:	c3                   	ret    

00801ffc <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  801ffc:	55                   	push   %ebp
  801ffd:	89 e5                	mov    %esp,%ebp
  801fff:	83 ec 58             	sub    $0x58,%esp
  802002:	8b 45 10             	mov    0x10(%ebp),%eax
  802005:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802008:	e8 7d fb ff ff       	call   801b8a <uheap_init>
	if (size == 0) return NULL ;
  80200d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802011:	75 0a                	jne    80201d <smalloc+0x21>
  802013:	b8 00 00 00 00       	mov    $0x0,%eax
  802018:	e9 e4 02 00 00       	jmp    802301 <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  80201d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802021:	75 0a                	jne    80202d <smalloc+0x31>
  802023:	b8 00 00 00 00       	mov    $0x0,%eax
  802028:	e9 d4 02 00 00       	jmp    802301 <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  80202d:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  802034:	8b 55 0c             	mov    0xc(%ebp),%edx
  802037:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80203a:	01 d0                	add    %edx,%eax
  80203c:	48                   	dec    %eax
  80203d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  802040:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802043:	ba 00 00 00 00       	mov    $0x0,%edx
  802048:	f7 75 d8             	divl   -0x28(%ebp)
  80204b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80204e:	29 d0                	sub    %edx,%eax
  802050:	c1 e8 0c             	shr    $0xc,%eax
  802053:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802056:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80205b:	05 00 00 00 80       	add    $0x80000000,%eax
  802060:	c1 e8 0c             	shr    $0xc,%eax
  802063:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  802066:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  80206d:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  802074:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  80207b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  802082:	eb 64                	jmp    8020e8 <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  802084:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802087:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80208e:	83 f8 02             	cmp    $0x2,%eax
  802091:	75 48                	jne    8020db <smalloc+0xdf>
		if (areaSize[i] == need){
  802093:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802096:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80209d:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8020a0:	75 08                	jne    8020aa <smalloc+0xae>
		 bgin = i;
  8020a2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  8020a8:	eb 46                	jmp    8020f0 <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  8020aa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020ad:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8020b4:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8020b7:	76 22                	jbe    8020db <smalloc+0xdf>
  8020b9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020bc:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8020c3:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8020c6:	76 13                	jbe    8020db <smalloc+0xdf>
				gindex=i;
  8020c8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020cb:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  8020ce:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020d1:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8020d8:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  8020db:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020de:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8020e5:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  8020e8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020eb:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8020ee:	72 94                	jb     802084 <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  8020f0:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8020f4:	75 36                	jne    80212c <smalloc+0x130>
  8020f6:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8020fa:	74 30                	je     80212c <smalloc+0x130>
		bgin = gindex;
  8020fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020ff:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  802102:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802105:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802108:	01 c2                	add    %eax,%edx
  80210a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80210d:	2b 45 d0             	sub    -0x30(%ebp),%eax
  802110:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  802117:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80211a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80211d:	01 d0                	add    %edx,%eax
  80211f:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802126:	02 00 00 00 
  80212a:	eb 46                	jmp    802172 <smalloc+0x176>
	else if (bgin==NO_AREA) {
  80212c:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802130:	75 40                	jne    802172 <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  802132:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802137:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80213c:	29 c2                	sub    %eax,%edx
  80213e:	89 d0                	mov    %edx,%eax
  802140:	c1 e8 0c             	shr    $0xc,%eax
  802143:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  802146:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802149:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80214c:	76 0a                	jbe    802158 <smalloc+0x15c>
  80214e:	b8 00 00 00 00       	mov    $0x0,%eax
  802153:	e9 a9 01 00 00       	jmp    802301 <smalloc+0x305>
	bgin = uPag;
  802158:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80215b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  80215e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802161:	c1 e0 0c             	shl    $0xc,%eax
  802164:	89 c2                	mov    %eax,%edx
  802166:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80216b:	01 d0                	add    %edx,%eax
  80216d:	a3 4c 50 90 00       	mov    %eax,0x90504c
}
	areaSize[bgin]=need;
  802172:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802175:	8b 55 d0             	mov    -0x30(%ebp),%edx
  802178:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin]=AREA_USED;
  80217f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802182:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  802189:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  80218d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802190:	05 00 00 08 00       	add    $0x80000,%eax
  802195:	c1 e0 0c             	shl    $0xc,%eax
  802198:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  80219b:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80219e:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  8021a2:	52                   	push   %edx
  8021a3:	50                   	push   %eax
  8021a4:	ff 75 0c             	pushl  0xc(%ebp)
  8021a7:	ff 75 08             	pushl  0x8(%ebp)
  8021aa:	e8 2f 08 00 00       	call   8029de <sys_create_shared_object>
  8021af:	83 c4 10             	add    $0x10,%esp
  8021b2:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  8021b5:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8021b9:	0f 89 3f 01 00 00    	jns    8022fe <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  8021bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021c2:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8021c9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  8021cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021cf:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8021d6:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8021da:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8021df:	05 00 00 00 80       	add    $0x80000000,%eax
  8021e4:	c1 e8 0c             	shr    $0xc,%eax
  8021e7:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  8021ea:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8021ed:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021f0:	01 d0                	add    %edx,%eax
  8021f2:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  8021f5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8021f8:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8021fb:	73 45                	jae    802242 <smalloc+0x246>
  8021fd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802200:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802207:	83 f8 02             	cmp    $0x2,%eax
  80220a:	75 36                	jne    802242 <smalloc+0x246>
				n +=areaSize[next];
  80220c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80220f:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802216:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  802219:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80221c:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802223:	00 00 00 00 
				areaState[next] = AREA_NONE;
  802227:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80222a:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802231:	00 00 00 00 
                areaSize[bgin] = n; }
  802235:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802238:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80223b:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			    uint32 pre = NO_AREA;
  802242:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  802249:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  802250:	eb 13                	jmp    802265 <smalloc+0x269>
				pre = scann;
  802252:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802255:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  802258:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80225b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802262:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  802265:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802268:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80226b:	72 e5                	jb     802252 <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  80226d:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  802271:	74 4b                	je     8022be <smalloc+0x2c2>
  802273:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802276:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80227d:	83 f8 02             	cmp    $0x2,%eax
  802280:	75 3c                	jne    8022be <smalloc+0x2c2>
				n+=areaSize[pre];
  802282:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802285:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80228c:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  80228f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802292:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802299:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  80229d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022a0:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8022a7:	00 00 00 00 
				areaSize[pre] = n;
  8022ab:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022ae:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8022b1:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
				bgin = pre;
  8022b8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022bb:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  8022be:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8022c1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8022c4:	01 d0                	add    %edx,%eax
  8022c6:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8022c9:	75 2c                	jne    8022f7 <smalloc+0x2fb>
				areaSize[bgin]= 0;
  8022cb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022ce:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8022d5:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  8022d9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022dc:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8022e3:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  8022e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022ea:	05 00 00 08 00       	add    $0x80000,%eax
  8022ef:	c1 e0 0c             	shl    $0xc,%eax
  8022f2:	a3 4c 50 90 00       	mov    %eax,0x90504c
			return NULL; }
  8022f7:	b8 00 00 00 00       	mov    $0x0,%eax
  8022fc:	eb 03                	jmp    802301 <smalloc+0x305>
	return (void*)address;
  8022fe:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  802301:	c9                   	leave  
  802302:	c3                   	ret    

00802303 <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  802303:	55                   	push   %ebp
  802304:	89 e5                	mov    %esp,%ebp
  802306:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802309:	e8 7c f8 ff ff       	call   801b8a <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  80230e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802312:	75 0a                	jne    80231e <sget+0x1b>
  802314:	b8 00 00 00 00       	mov    $0x0,%eax
  802319:	e9 08 03 00 00       	jmp    802626 <sget+0x323>
	int size = 0;
  80231e:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802325:	8b 45 08             	mov    0x8(%ebp),%eax
  802328:	83 ec 04             	sub    $0x4,%esp
  80232b:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  80232e:	52                   	push   %edx
  80232f:	ff 75 0c             	pushl  0xc(%ebp)
  802332:	50                   	push   %eax
  802333:	e8 d0 06 00 00       	call   802a08 <sys_get_share_info>
  802338:	83 c4 10             	add    $0x10,%esp
  80233b:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  80233e:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  802342:	78 07                	js     80234b <sget+0x48>
  802344:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  802347:	85 c0                	test   %eax,%eax
  802349:	7f 0a                	jg     802355 <sget+0x52>
  80234b:	b8 00 00 00 00       	mov    $0x0,%eax
  802350:	e9 d1 02 00 00       	jmp    802626 <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  802355:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  80235c:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  80235f:	89 c2                	mov    %eax,%edx
  802361:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802364:	01 d0                	add    %edx,%eax
  802366:	48                   	dec    %eax
  802367:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80236a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80236d:	ba 00 00 00 00       	mov    $0x0,%edx
  802372:	f7 75 d4             	divl   -0x2c(%ebp)
  802375:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802378:	29 d0                	sub    %edx,%eax
  80237a:	c1 e8 0c             	shr    $0xc,%eax
  80237d:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802380:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802385:	05 00 00 00 80       	add    $0x80000000,%eax
  80238a:	c1 e8 0c             	shr    $0xc,%eax
  80238d:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  802390:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  802397:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  80239e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  8023a5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  8023ac:	eb 64                	jmp    802412 <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  8023ae:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023b1:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8023b8:	83 f8 02             	cmp    $0x2,%eax
  8023bb:	75 48                	jne    802405 <sget+0x102>
		if (areaSize[i]==need) {
  8023bd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023c0:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8023c7:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8023ca:	75 08                	jne    8023d4 <sget+0xd1>
			bgin =i;
  8023cc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023cf:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  8023d2:	eb 46                	jmp    80241a <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  8023d4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023d7:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8023de:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8023e1:	76 22                	jbe    802405 <sget+0x102>
  8023e3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023e6:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8023ed:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8023f0:	76 13                	jbe    802405 <sget+0x102>
			gindex = i;
  8023f2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023f5:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  8023f8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023fb:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802402:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  802405:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802408:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80240f:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  802412:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802415:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802418:	72 94                	jb     8023ae <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  80241a:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80241e:	75 36                	jne    802456 <sget+0x153>
  802420:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  802424:	74 30                	je     802456 <sget+0x153>
	 bgin = gindex;
  802426:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802429:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  80242c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80242f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802432:	01 c2                	add    %eax,%edx
  802434:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802437:	2b 45 cc             	sub    -0x34(%ebp),%eax
  80243a:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  802441:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802444:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802447:	01 d0                	add    %edx,%eax
  802449:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802450:	02 00 00 00 
  802454:	eb 46                	jmp    80249c <sget+0x199>
  802456:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80245a:	75 40                	jne    80249c <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  80245c:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802461:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802466:	29 c2                	sub    %eax,%edx
  802468:	89 d0                	mov    %edx,%eax
  80246a:	c1 e8 0c             	shr    $0xc,%eax
  80246d:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  802470:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802473:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  802476:	76 0a                	jbe    802482 <sget+0x17f>
  802478:	b8 00 00 00 00       	mov    $0x0,%eax
  80247d:	e9 a4 01 00 00       	jmp    802626 <sget+0x323>
		bgin = usPag;
  802482:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802485:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  802488:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80248b:	c1 e0 0c             	shl    $0xc,%eax
  80248e:	89 c2                	mov    %eax,%edx
  802490:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802495:	01 d0                	add    %edx,%eax
  802497:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
	areaSize[bgin] = need;
  80249c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80249f:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8024a2:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin] = AREA_USED;
  8024a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024ac:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  8024b3:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  8024b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024ba:	05 00 00 08 00       	add    $0x80000,%eax
  8024bf:	c1 e0 0c             	shl    $0xc,%eax
  8024c2:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  8024c5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8024c8:	83 ec 08             	sub    $0x8,%esp
  8024cb:	50                   	push   %eax
  8024cc:	ff 75 d8             	pushl  -0x28(%ebp)
  8024cf:	e8 52 05 00 00       	call   802a26 <sys_get_shared_object>
  8024d4:	83 c4 10             	add    $0x10,%esp
  8024d7:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  8024da:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8024de:	0f 89 3f 01 00 00    	jns    802623 <sget+0x320>
		uint32 n = areaSize[bgin];
  8024e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024e7:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8024ee:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  8024f1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024f4:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8024fb:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8024ff:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802504:	05 00 00 00 80       	add    $0x80000000,%eax
  802509:	c1 e8 0c             	shr    $0xc,%eax
  80250c:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  80250f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802512:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802515:	01 d0                	add    %edx,%eax
  802517:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  80251a:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80251d:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802520:	73 45                	jae    802567 <sget+0x264>
  802522:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802525:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80252c:	83 f8 02             	cmp    $0x2,%eax
  80252f:	75 36                	jne    802567 <sget+0x264>
		n += areaSize[next];
  802531:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802534:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80253b:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  80253e:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802541:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802548:	00 00 00 00 
			areaState[next] = AREA_NONE;
  80254c:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80254f:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802556:	00 00 00 00 
			areaSize[bgin] = n;}
  80255a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80255d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802560:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		uint32 pre = NO_AREA;
  802567:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  80256e:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  802575:	eb 13                	jmp    80258a <sget+0x287>
			 pre=scann;
  802577:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80257a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  80257d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802580:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802587:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  80258a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80258d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802590:	72 e5                	jb     802577 <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  802592:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  802596:	74 4b                	je     8025e3 <sget+0x2e0>
  802598:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80259b:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8025a2:	83 f8 02             	cmp    $0x2,%eax
  8025a5:	75 3c                	jne    8025e3 <sget+0x2e0>
			n += areaSize[pre];
  8025a7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025aa:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8025b1:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  8025b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025b7:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8025be:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  8025c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025c5:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8025cc:	00 00 00 00 
			areaSize[pre]=n;
  8025d0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025d3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8025d6:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			bgin = pre;}
  8025dd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025e0:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  8025e3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8025e6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8025e9:	01 d0                	add    %edx,%eax
  8025eb:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8025ee:	75 2c                	jne    80261c <sget+0x319>
			areaSize[bgin] = 0;
  8025f0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025f3:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8025fa:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  8025fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802601:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802608:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  80260c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80260f:	05 00 00 08 00       	add    $0x80000,%eax
  802614:	c1 e0 0c             	shl    $0xc,%eax
  802617:	a3 4c 50 90 00       	mov    %eax,0x90504c
		return NULL;
  80261c:	b8 00 00 00 00       	mov    $0x0,%eax
  802621:	eb 03                	jmp    802626 <sget+0x323>
	}
	    return (void*)address;
  802623:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  802626:	c9                   	leave  
  802627:	c3                   	ret    

00802628 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802628:	55                   	push   %ebp
  802629:	89 e5                	mov    %esp,%ebp
  80262b:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  80262e:	8b 45 08             	mov    0x8(%ebp),%eax
  802631:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  802634:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802637:	85 c0                	test   %eax,%eax
  802639:	79 16                	jns    802651 <sfree+0x29>
  80263b:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802640:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  802643:	73 0c                	jae    802651 <sfree+0x29>
  802645:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802648:	25 ff 0f 00 00       	and    $0xfff,%eax
  80264d:	85 c0                	test   %eax,%eax
  80264f:	74 17                	je     802668 <sfree+0x40>
  802651:	83 ec 04             	sub    $0x4,%esp
  802654:	68 4b 41 80 00       	push   $0x80414b
  802659:	68 4e 01 00 00       	push   $0x14e
  80265e:	68 3f 41 80 00       	push   $0x80413f
  802663:	e8 6f e3 ff ff       	call   8009d7 <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  802668:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80266b:	05 00 00 00 80       	add    $0x80000000,%eax
  802670:	c1 e8 0c             	shr    $0xc,%eax
  802673:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  802676:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802679:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802680:	83 f8 01             	cmp    $0x1,%eax
  802683:	74 17                	je     80269c <sfree+0x74>
  802685:	83 ec 04             	sub    $0x4,%esp
  802688:	68 4b 41 80 00       	push   $0x80414b
  80268d:	68 50 01 00 00       	push   $0x150
  802692:	68 3f 41 80 00       	push   $0x80413f
  802697:	e8 3b e3 ff ff       	call   8009d7 <_panic>
	sys_delete_shared_object(0, virtual_address);
  80269c:	83 ec 08             	sub    $0x8,%esp
  80269f:	ff 75 08             	pushl  0x8(%ebp)
  8026a2:	6a 00                	push   $0x0
  8026a4:	e8 9a 03 00 00       	call   802a43 <sys_delete_shared_object>
  8026a9:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  8026ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026af:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8026b6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  8026b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026bc:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8026c3:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8026c7:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8026cc:	05 00 00 00 80       	add    $0x80000000,%eax
  8026d1:	c1 e8 0c             	shr    $0xc,%eax
  8026d4:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  8026d7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026dd:	01 d0                	add    %edx,%eax
  8026df:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  8026e2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8026e5:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8026e8:	73 45                	jae    80272f <sfree+0x107>
  8026ea:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8026ed:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8026f4:	83 f8 02             	cmp    $0x2,%eax
  8026f7:	75 36                	jne    80272f <sfree+0x107>
			n += areaSize[next];
  8026f9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8026fc:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802703:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  802706:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802709:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802710:	00 00 00 00 
			areaState[next] = AREA_NONE;
  802714:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802717:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80271e:	00 00 00 00 
			areaSize[start] = n;
  802722:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802725:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802728:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  80272f:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  802736:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  80273d:	eb 13                	jmp    802752 <sfree+0x12a>
		prev = k;
  80273f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802742:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  802745:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802748:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80274f:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  802752:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802755:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802758:	72 e5                	jb     80273f <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  80275a:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  80275e:	74 4b                	je     8027ab <sfree+0x183>
  802760:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802763:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80276a:	83 f8 02             	cmp    $0x2,%eax
  80276d:	75 3c                	jne    8027ab <sfree+0x183>
		n += areaSize[prev];
  80276f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802772:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802779:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  80277c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80277f:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802786:	00 00 00 00 
		areaState[start] = AREA_NONE;
  80278a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80278d:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802794:	00 00 00 00 
		areaSize[prev] = n;
  802798:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80279b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80279e:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		start = prev;
  8027a5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027a8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  8027ab:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027b1:	01 d0                	add    %edx,%eax
  8027b3:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8027b6:	75 2c                	jne    8027e4 <sfree+0x1bc>
		areaSize[start] = 0;
  8027b8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027bb:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8027c2:	00 00 00 00 
		areaState[start] = AREA_NONE;
  8027c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027c9:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8027d0:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  8027d4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027d7:	05 00 00 08 00       	add    $0x80000,%eax
  8027dc:	c1 e0 0c             	shl    $0xc,%eax
  8027df:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
}
  8027e4:	90                   	nop
  8027e5:	c9                   	leave  
  8027e6:	c3                   	ret    

008027e7 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8027e7:	55                   	push   %ebp
  8027e8:	89 e5                	mov    %esp,%ebp
  8027ea:	57                   	push   %edi
  8027eb:	56                   	push   %esi
  8027ec:	53                   	push   %ebx
  8027ed:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8027f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8027f3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027f6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8027f9:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8027fc:	8b 7d 18             	mov    0x18(%ebp),%edi
  8027ff:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802802:	cd 30                	int    $0x30
  802804:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802807:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80280a:	83 c4 10             	add    $0x10,%esp
  80280d:	5b                   	pop    %ebx
  80280e:	5e                   	pop    %esi
  80280f:	5f                   	pop    %edi
  802810:	5d                   	pop    %ebp
  802811:	c3                   	ret    

00802812 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802812:	55                   	push   %ebp
  802813:	89 e5                	mov    %esp,%ebp
  802815:	83 ec 04             	sub    $0x4,%esp
  802818:	8b 45 10             	mov    0x10(%ebp),%eax
  80281b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80281e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802821:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802825:	8b 45 08             	mov    0x8(%ebp),%eax
  802828:	6a 00                	push   $0x0
  80282a:	51                   	push   %ecx
  80282b:	52                   	push   %edx
  80282c:	ff 75 0c             	pushl  0xc(%ebp)
  80282f:	50                   	push   %eax
  802830:	6a 00                	push   $0x0
  802832:	e8 b0 ff ff ff       	call   8027e7 <syscall>
  802837:	83 c4 18             	add    $0x18,%esp
}
  80283a:	90                   	nop
  80283b:	c9                   	leave  
  80283c:	c3                   	ret    

0080283d <sys_cgetc>:

int
sys_cgetc(void)
{
  80283d:	55                   	push   %ebp
  80283e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802840:	6a 00                	push   $0x0
  802842:	6a 00                	push   $0x0
  802844:	6a 00                	push   $0x0
  802846:	6a 00                	push   $0x0
  802848:	6a 00                	push   $0x0
  80284a:	6a 02                	push   $0x2
  80284c:	e8 96 ff ff ff       	call   8027e7 <syscall>
  802851:	83 c4 18             	add    $0x18,%esp
}
  802854:	c9                   	leave  
  802855:	c3                   	ret    

00802856 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802856:	55                   	push   %ebp
  802857:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802859:	6a 00                	push   $0x0
  80285b:	6a 00                	push   $0x0
  80285d:	6a 00                	push   $0x0
  80285f:	6a 00                	push   $0x0
  802861:	6a 00                	push   $0x0
  802863:	6a 03                	push   $0x3
  802865:	e8 7d ff ff ff       	call   8027e7 <syscall>
  80286a:	83 c4 18             	add    $0x18,%esp
}
  80286d:	90                   	nop
  80286e:	c9                   	leave  
  80286f:	c3                   	ret    

00802870 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802870:	55                   	push   %ebp
  802871:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802873:	6a 00                	push   $0x0
  802875:	6a 00                	push   $0x0
  802877:	6a 00                	push   $0x0
  802879:	6a 00                	push   $0x0
  80287b:	6a 00                	push   $0x0
  80287d:	6a 04                	push   $0x4
  80287f:	e8 63 ff ff ff       	call   8027e7 <syscall>
  802884:	83 c4 18             	add    $0x18,%esp
}
  802887:	90                   	nop
  802888:	c9                   	leave  
  802889:	c3                   	ret    

0080288a <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80288a:	55                   	push   %ebp
  80288b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80288d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802890:	8b 45 08             	mov    0x8(%ebp),%eax
  802893:	6a 00                	push   $0x0
  802895:	6a 00                	push   $0x0
  802897:	6a 00                	push   $0x0
  802899:	52                   	push   %edx
  80289a:	50                   	push   %eax
  80289b:	6a 08                	push   $0x8
  80289d:	e8 45 ff ff ff       	call   8027e7 <syscall>
  8028a2:	83 c4 18             	add    $0x18,%esp
}
  8028a5:	c9                   	leave  
  8028a6:	c3                   	ret    

008028a7 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8028a7:	55                   	push   %ebp
  8028a8:	89 e5                	mov    %esp,%ebp
  8028aa:	56                   	push   %esi
  8028ab:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8028ac:	8b 75 18             	mov    0x18(%ebp),%esi
  8028af:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8028b2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8028b5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8028bb:	56                   	push   %esi
  8028bc:	53                   	push   %ebx
  8028bd:	51                   	push   %ecx
  8028be:	52                   	push   %edx
  8028bf:	50                   	push   %eax
  8028c0:	6a 09                	push   $0x9
  8028c2:	e8 20 ff ff ff       	call   8027e7 <syscall>
  8028c7:	83 c4 18             	add    $0x18,%esp
}
  8028ca:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8028cd:	5b                   	pop    %ebx
  8028ce:	5e                   	pop    %esi
  8028cf:	5d                   	pop    %ebp
  8028d0:	c3                   	ret    

008028d1 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8028d1:	55                   	push   %ebp
  8028d2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8028d4:	6a 00                	push   $0x0
  8028d6:	6a 00                	push   $0x0
  8028d8:	6a 00                	push   $0x0
  8028da:	6a 00                	push   $0x0
  8028dc:	ff 75 08             	pushl  0x8(%ebp)
  8028df:	6a 0a                	push   $0xa
  8028e1:	e8 01 ff ff ff       	call   8027e7 <syscall>
  8028e6:	83 c4 18             	add    $0x18,%esp
}
  8028e9:	c9                   	leave  
  8028ea:	c3                   	ret    

008028eb <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8028eb:	55                   	push   %ebp
  8028ec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8028ee:	6a 00                	push   $0x0
  8028f0:	6a 00                	push   $0x0
  8028f2:	6a 00                	push   $0x0
  8028f4:	ff 75 0c             	pushl  0xc(%ebp)
  8028f7:	ff 75 08             	pushl  0x8(%ebp)
  8028fa:	6a 0b                	push   $0xb
  8028fc:	e8 e6 fe ff ff       	call   8027e7 <syscall>
  802901:	83 c4 18             	add    $0x18,%esp
}
  802904:	c9                   	leave  
  802905:	c3                   	ret    

00802906 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802906:	55                   	push   %ebp
  802907:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802909:	6a 00                	push   $0x0
  80290b:	6a 00                	push   $0x0
  80290d:	6a 00                	push   $0x0
  80290f:	6a 00                	push   $0x0
  802911:	6a 00                	push   $0x0
  802913:	6a 0c                	push   $0xc
  802915:	e8 cd fe ff ff       	call   8027e7 <syscall>
  80291a:	83 c4 18             	add    $0x18,%esp
}
  80291d:	c9                   	leave  
  80291e:	c3                   	ret    

0080291f <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80291f:	55                   	push   %ebp
  802920:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802922:	6a 00                	push   $0x0
  802924:	6a 00                	push   $0x0
  802926:	6a 00                	push   $0x0
  802928:	6a 00                	push   $0x0
  80292a:	6a 00                	push   $0x0
  80292c:	6a 0d                	push   $0xd
  80292e:	e8 b4 fe ff ff       	call   8027e7 <syscall>
  802933:	83 c4 18             	add    $0x18,%esp
}
  802936:	c9                   	leave  
  802937:	c3                   	ret    

00802938 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802938:	55                   	push   %ebp
  802939:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80293b:	6a 00                	push   $0x0
  80293d:	6a 00                	push   $0x0
  80293f:	6a 00                	push   $0x0
  802941:	6a 00                	push   $0x0
  802943:	6a 00                	push   $0x0
  802945:	6a 0e                	push   $0xe
  802947:	e8 9b fe ff ff       	call   8027e7 <syscall>
  80294c:	83 c4 18             	add    $0x18,%esp
}
  80294f:	c9                   	leave  
  802950:	c3                   	ret    

00802951 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802951:	55                   	push   %ebp
  802952:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802954:	6a 00                	push   $0x0
  802956:	6a 00                	push   $0x0
  802958:	6a 00                	push   $0x0
  80295a:	6a 00                	push   $0x0
  80295c:	6a 00                	push   $0x0
  80295e:	6a 0f                	push   $0xf
  802960:	e8 82 fe ff ff       	call   8027e7 <syscall>
  802965:	83 c4 18             	add    $0x18,%esp
}
  802968:	c9                   	leave  
  802969:	c3                   	ret    

0080296a <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80296a:	55                   	push   %ebp
  80296b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80296d:	6a 00                	push   $0x0
  80296f:	6a 00                	push   $0x0
  802971:	6a 00                	push   $0x0
  802973:	6a 00                	push   $0x0
  802975:	ff 75 08             	pushl  0x8(%ebp)
  802978:	6a 10                	push   $0x10
  80297a:	e8 68 fe ff ff       	call   8027e7 <syscall>
  80297f:	83 c4 18             	add    $0x18,%esp
}
  802982:	c9                   	leave  
  802983:	c3                   	ret    

00802984 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802984:	55                   	push   %ebp
  802985:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802987:	6a 00                	push   $0x0
  802989:	6a 00                	push   $0x0
  80298b:	6a 00                	push   $0x0
  80298d:	6a 00                	push   $0x0
  80298f:	6a 00                	push   $0x0
  802991:	6a 11                	push   $0x11
  802993:	e8 4f fe ff ff       	call   8027e7 <syscall>
  802998:	83 c4 18             	add    $0x18,%esp
}
  80299b:	90                   	nop
  80299c:	c9                   	leave  
  80299d:	c3                   	ret    

0080299e <sys_cputc>:

void
sys_cputc(const char c)
{
  80299e:	55                   	push   %ebp
  80299f:	89 e5                	mov    %esp,%ebp
  8029a1:	83 ec 04             	sub    $0x4,%esp
  8029a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8029aa:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8029ae:	6a 00                	push   $0x0
  8029b0:	6a 00                	push   $0x0
  8029b2:	6a 00                	push   $0x0
  8029b4:	6a 00                	push   $0x0
  8029b6:	50                   	push   %eax
  8029b7:	6a 01                	push   $0x1
  8029b9:	e8 29 fe ff ff       	call   8027e7 <syscall>
  8029be:	83 c4 18             	add    $0x18,%esp
}
  8029c1:	90                   	nop
  8029c2:	c9                   	leave  
  8029c3:	c3                   	ret    

008029c4 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8029c4:	55                   	push   %ebp
  8029c5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8029c7:	6a 00                	push   $0x0
  8029c9:	6a 00                	push   $0x0
  8029cb:	6a 00                	push   $0x0
  8029cd:	6a 00                	push   $0x0
  8029cf:	6a 00                	push   $0x0
  8029d1:	6a 14                	push   $0x14
  8029d3:	e8 0f fe ff ff       	call   8027e7 <syscall>
  8029d8:	83 c4 18             	add    $0x18,%esp
}
  8029db:	90                   	nop
  8029dc:	c9                   	leave  
  8029dd:	c3                   	ret    

008029de <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8029de:	55                   	push   %ebp
  8029df:	89 e5                	mov    %esp,%ebp
  8029e1:	83 ec 04             	sub    $0x4,%esp
  8029e4:	8b 45 10             	mov    0x10(%ebp),%eax
  8029e7:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8029ea:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8029ed:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8029f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8029f4:	6a 00                	push   $0x0
  8029f6:	51                   	push   %ecx
  8029f7:	52                   	push   %edx
  8029f8:	ff 75 0c             	pushl  0xc(%ebp)
  8029fb:	50                   	push   %eax
  8029fc:	6a 15                	push   $0x15
  8029fe:	e8 e4 fd ff ff       	call   8027e7 <syscall>
  802a03:	83 c4 18             	add    $0x18,%esp
}
  802a06:	c9                   	leave  
  802a07:	c3                   	ret    

00802a08 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802a08:	55                   	push   %ebp
  802a09:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802a0b:	8b 55 10             	mov    0x10(%ebp),%edx
  802a0e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a11:	6a 00                	push   $0x0
  802a13:	6a 00                	push   $0x0
  802a15:	52                   	push   %edx
  802a16:	50                   	push   %eax
  802a17:	ff 75 08             	pushl  0x8(%ebp)
  802a1a:	6a 16                	push   $0x16
  802a1c:	e8 c6 fd ff ff       	call   8027e7 <syscall>
  802a21:	83 c4 18             	add    $0x18,%esp
}
  802a24:	c9                   	leave  
  802a25:	c3                   	ret    

00802a26 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802a26:	55                   	push   %ebp
  802a27:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802a29:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a2c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a2f:	6a 00                	push   $0x0
  802a31:	6a 00                	push   $0x0
  802a33:	6a 00                	push   $0x0
  802a35:	52                   	push   %edx
  802a36:	50                   	push   %eax
  802a37:	6a 17                	push   $0x17
  802a39:	e8 a9 fd ff ff       	call   8027e7 <syscall>
  802a3e:	83 c4 18             	add    $0x18,%esp
}
  802a41:	c9                   	leave  
  802a42:	c3                   	ret    

00802a43 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802a43:	55                   	push   %ebp
  802a44:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802a46:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a49:	8b 45 08             	mov    0x8(%ebp),%eax
  802a4c:	6a 00                	push   $0x0
  802a4e:	6a 00                	push   $0x0
  802a50:	6a 00                	push   $0x0
  802a52:	52                   	push   %edx
  802a53:	50                   	push   %eax
  802a54:	6a 18                	push   $0x18
  802a56:	e8 8c fd ff ff       	call   8027e7 <syscall>
  802a5b:	83 c4 18             	add    $0x18,%esp
}
  802a5e:	c9                   	leave  
  802a5f:	c3                   	ret    

00802a60 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802a60:	55                   	push   %ebp
  802a61:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802a63:	8b 45 08             	mov    0x8(%ebp),%eax
  802a66:	6a 00                	push   $0x0
  802a68:	ff 75 14             	pushl  0x14(%ebp)
  802a6b:	ff 75 10             	pushl  0x10(%ebp)
  802a6e:	ff 75 0c             	pushl  0xc(%ebp)
  802a71:	50                   	push   %eax
  802a72:	6a 19                	push   $0x19
  802a74:	e8 6e fd ff ff       	call   8027e7 <syscall>
  802a79:	83 c4 18             	add    $0x18,%esp
}
  802a7c:	c9                   	leave  
  802a7d:	c3                   	ret    

00802a7e <sys_run_env>:

void sys_run_env(int32 envId)
{
  802a7e:	55                   	push   %ebp
  802a7f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802a81:	8b 45 08             	mov    0x8(%ebp),%eax
  802a84:	6a 00                	push   $0x0
  802a86:	6a 00                	push   $0x0
  802a88:	6a 00                	push   $0x0
  802a8a:	6a 00                	push   $0x0
  802a8c:	50                   	push   %eax
  802a8d:	6a 1a                	push   $0x1a
  802a8f:	e8 53 fd ff ff       	call   8027e7 <syscall>
  802a94:	83 c4 18             	add    $0x18,%esp
}
  802a97:	90                   	nop
  802a98:	c9                   	leave  
  802a99:	c3                   	ret    

00802a9a <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802a9a:	55                   	push   %ebp
  802a9b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802a9d:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa0:	6a 00                	push   $0x0
  802aa2:	6a 00                	push   $0x0
  802aa4:	6a 00                	push   $0x0
  802aa6:	6a 00                	push   $0x0
  802aa8:	50                   	push   %eax
  802aa9:	6a 1b                	push   $0x1b
  802aab:	e8 37 fd ff ff       	call   8027e7 <syscall>
  802ab0:	83 c4 18             	add    $0x18,%esp
}
  802ab3:	c9                   	leave  
  802ab4:	c3                   	ret    

00802ab5 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802ab5:	55                   	push   %ebp
  802ab6:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802ab8:	6a 00                	push   $0x0
  802aba:	6a 00                	push   $0x0
  802abc:	6a 00                	push   $0x0
  802abe:	6a 00                	push   $0x0
  802ac0:	6a 00                	push   $0x0
  802ac2:	6a 05                	push   $0x5
  802ac4:	e8 1e fd ff ff       	call   8027e7 <syscall>
  802ac9:	83 c4 18             	add    $0x18,%esp
}
  802acc:	c9                   	leave  
  802acd:	c3                   	ret    

00802ace <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802ace:	55                   	push   %ebp
  802acf:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802ad1:	6a 00                	push   $0x0
  802ad3:	6a 00                	push   $0x0
  802ad5:	6a 00                	push   $0x0
  802ad7:	6a 00                	push   $0x0
  802ad9:	6a 00                	push   $0x0
  802adb:	6a 06                	push   $0x6
  802add:	e8 05 fd ff ff       	call   8027e7 <syscall>
  802ae2:	83 c4 18             	add    $0x18,%esp
}
  802ae5:	c9                   	leave  
  802ae6:	c3                   	ret    

00802ae7 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802ae7:	55                   	push   %ebp
  802ae8:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802aea:	6a 00                	push   $0x0
  802aec:	6a 00                	push   $0x0
  802aee:	6a 00                	push   $0x0
  802af0:	6a 00                	push   $0x0
  802af2:	6a 00                	push   $0x0
  802af4:	6a 07                	push   $0x7
  802af6:	e8 ec fc ff ff       	call   8027e7 <syscall>
  802afb:	83 c4 18             	add    $0x18,%esp
}
  802afe:	c9                   	leave  
  802aff:	c3                   	ret    

00802b00 <sys_exit_env>:


void sys_exit_env(void)
{
  802b00:	55                   	push   %ebp
  802b01:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802b03:	6a 00                	push   $0x0
  802b05:	6a 00                	push   $0x0
  802b07:	6a 00                	push   $0x0
  802b09:	6a 00                	push   $0x0
  802b0b:	6a 00                	push   $0x0
  802b0d:	6a 1c                	push   $0x1c
  802b0f:	e8 d3 fc ff ff       	call   8027e7 <syscall>
  802b14:	83 c4 18             	add    $0x18,%esp
}
  802b17:	90                   	nop
  802b18:	c9                   	leave  
  802b19:	c3                   	ret    

00802b1a <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802b1a:	55                   	push   %ebp
  802b1b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802b1d:	6a 00                	push   $0x0
  802b1f:	6a 00                	push   $0x0
  802b21:	ff 75 10             	pushl  0x10(%ebp)
  802b24:	ff 75 0c             	pushl  0xc(%ebp)
  802b27:	ff 75 08             	pushl  0x8(%ebp)
  802b2a:	6a 13                	push   $0x13
  802b2c:	e8 b6 fc ff ff       	call   8027e7 <syscall>
  802b31:	83 c4 18             	add    $0x18,%esp
	return ;
  802b34:	90                   	nop
}
  802b35:	c9                   	leave  
  802b36:	c3                   	ret    

00802b37 <sys_rcr2>:
uint32 sys_rcr2()
{
  802b37:	55                   	push   %ebp
  802b38:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802b3a:	6a 00                	push   $0x0
  802b3c:	6a 00                	push   $0x0
  802b3e:	6a 00                	push   $0x0
  802b40:	6a 00                	push   $0x0
  802b42:	6a 00                	push   $0x0
  802b44:	6a 1e                	push   $0x1e
  802b46:	e8 9c fc ff ff       	call   8027e7 <syscall>
  802b4b:	83 c4 18             	add    $0x18,%esp
}
  802b4e:	c9                   	leave  
  802b4f:	c3                   	ret    

00802b50 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802b50:	55                   	push   %ebp
  802b51:	89 e5                	mov    %esp,%ebp
  802b53:	83 ec 04             	sub    $0x4,%esp
  802b56:	8b 45 08             	mov    0x8(%ebp),%eax
  802b59:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802b5c:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802b60:	6a 00                	push   $0x0
  802b62:	6a 00                	push   $0x0
  802b64:	6a 00                	push   $0x0
  802b66:	6a 00                	push   $0x0
  802b68:	50                   	push   %eax
  802b69:	6a 1f                	push   $0x1f
  802b6b:	e8 77 fc ff ff       	call   8027e7 <syscall>
  802b70:	83 c4 18             	add    $0x18,%esp
	return ;
  802b73:	90                   	nop
}
  802b74:	c9                   	leave  
  802b75:	c3                   	ret    

00802b76 <rsttst>:
void rsttst()
{
  802b76:	55                   	push   %ebp
  802b77:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802b79:	6a 00                	push   $0x0
  802b7b:	6a 00                	push   $0x0
  802b7d:	6a 00                	push   $0x0
  802b7f:	6a 00                	push   $0x0
  802b81:	6a 00                	push   $0x0
  802b83:	6a 21                	push   $0x21
  802b85:	e8 5d fc ff ff       	call   8027e7 <syscall>
  802b8a:	83 c4 18             	add    $0x18,%esp
	return ;
  802b8d:	90                   	nop
}
  802b8e:	c9                   	leave  
  802b8f:	c3                   	ret    

00802b90 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802b90:	55                   	push   %ebp
  802b91:	89 e5                	mov    %esp,%ebp
  802b93:	83 ec 04             	sub    $0x4,%esp
  802b96:	8b 45 14             	mov    0x14(%ebp),%eax
  802b99:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802b9c:	8b 55 18             	mov    0x18(%ebp),%edx
  802b9f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802ba3:	52                   	push   %edx
  802ba4:	50                   	push   %eax
  802ba5:	ff 75 10             	pushl  0x10(%ebp)
  802ba8:	ff 75 0c             	pushl  0xc(%ebp)
  802bab:	ff 75 08             	pushl  0x8(%ebp)
  802bae:	6a 20                	push   $0x20
  802bb0:	e8 32 fc ff ff       	call   8027e7 <syscall>
  802bb5:	83 c4 18             	add    $0x18,%esp
	return ;
  802bb8:	90                   	nop
}
  802bb9:	c9                   	leave  
  802bba:	c3                   	ret    

00802bbb <chktst>:
void chktst(uint32 n)
{
  802bbb:	55                   	push   %ebp
  802bbc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802bbe:	6a 00                	push   $0x0
  802bc0:	6a 00                	push   $0x0
  802bc2:	6a 00                	push   $0x0
  802bc4:	6a 00                	push   $0x0
  802bc6:	ff 75 08             	pushl  0x8(%ebp)
  802bc9:	6a 22                	push   $0x22
  802bcb:	e8 17 fc ff ff       	call   8027e7 <syscall>
  802bd0:	83 c4 18             	add    $0x18,%esp
	return ;
  802bd3:	90                   	nop
}
  802bd4:	c9                   	leave  
  802bd5:	c3                   	ret    

00802bd6 <inctst>:

void inctst()
{
  802bd6:	55                   	push   %ebp
  802bd7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802bd9:	6a 00                	push   $0x0
  802bdb:	6a 00                	push   $0x0
  802bdd:	6a 00                	push   $0x0
  802bdf:	6a 00                	push   $0x0
  802be1:	6a 00                	push   $0x0
  802be3:	6a 23                	push   $0x23
  802be5:	e8 fd fb ff ff       	call   8027e7 <syscall>
  802bea:	83 c4 18             	add    $0x18,%esp
	return ;
  802bed:	90                   	nop
}
  802bee:	c9                   	leave  
  802bef:	c3                   	ret    

00802bf0 <gettst>:
uint32 gettst()
{
  802bf0:	55                   	push   %ebp
  802bf1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802bf3:	6a 00                	push   $0x0
  802bf5:	6a 00                	push   $0x0
  802bf7:	6a 00                	push   $0x0
  802bf9:	6a 00                	push   $0x0
  802bfb:	6a 00                	push   $0x0
  802bfd:	6a 24                	push   $0x24
  802bff:	e8 e3 fb ff ff       	call   8027e7 <syscall>
  802c04:	83 c4 18             	add    $0x18,%esp
}
  802c07:	c9                   	leave  
  802c08:	c3                   	ret    

00802c09 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802c09:	55                   	push   %ebp
  802c0a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802c0c:	6a 00                	push   $0x0
  802c0e:	6a 00                	push   $0x0
  802c10:	6a 00                	push   $0x0
  802c12:	6a 00                	push   $0x0
  802c14:	6a 00                	push   $0x0
  802c16:	6a 25                	push   $0x25
  802c18:	e8 ca fb ff ff       	call   8027e7 <syscall>
  802c1d:	83 c4 18             	add    $0x18,%esp
  802c20:	a3 48 50 90 00       	mov    %eax,0x905048
	return uheapPlaceStrategy ;
  802c25:	a1 48 50 90 00       	mov    0x905048,%eax
}
  802c2a:	c9                   	leave  
  802c2b:	c3                   	ret    

00802c2c <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802c2c:	55                   	push   %ebp
  802c2d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802c2f:	8b 45 08             	mov    0x8(%ebp),%eax
  802c32:	a3 48 50 90 00       	mov    %eax,0x905048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802c37:	6a 00                	push   $0x0
  802c39:	6a 00                	push   $0x0
  802c3b:	6a 00                	push   $0x0
  802c3d:	6a 00                	push   $0x0
  802c3f:	ff 75 08             	pushl  0x8(%ebp)
  802c42:	6a 26                	push   $0x26
  802c44:	e8 9e fb ff ff       	call   8027e7 <syscall>
  802c49:	83 c4 18             	add    $0x18,%esp
	return ;
  802c4c:	90                   	nop
}
  802c4d:	c9                   	leave  
  802c4e:	c3                   	ret    

00802c4f <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802c4f:	55                   	push   %ebp
  802c50:	89 e5                	mov    %esp,%ebp
  802c52:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802c53:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802c56:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802c59:	8b 55 0c             	mov    0xc(%ebp),%edx
  802c5c:	8b 45 08             	mov    0x8(%ebp),%eax
  802c5f:	6a 00                	push   $0x0
  802c61:	53                   	push   %ebx
  802c62:	51                   	push   %ecx
  802c63:	52                   	push   %edx
  802c64:	50                   	push   %eax
  802c65:	6a 27                	push   $0x27
  802c67:	e8 7b fb ff ff       	call   8027e7 <syscall>
  802c6c:	83 c4 18             	add    $0x18,%esp
}
  802c6f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802c72:	c9                   	leave  
  802c73:	c3                   	ret    

00802c74 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802c74:	55                   	push   %ebp
  802c75:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802c77:	8b 55 0c             	mov    0xc(%ebp),%edx
  802c7a:	8b 45 08             	mov    0x8(%ebp),%eax
  802c7d:	6a 00                	push   $0x0
  802c7f:	6a 00                	push   $0x0
  802c81:	6a 00                	push   $0x0
  802c83:	52                   	push   %edx
  802c84:	50                   	push   %eax
  802c85:	6a 28                	push   $0x28
  802c87:	e8 5b fb ff ff       	call   8027e7 <syscall>
  802c8c:	83 c4 18             	add    $0x18,%esp
}
  802c8f:	c9                   	leave  
  802c90:	c3                   	ret    

00802c91 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802c91:	55                   	push   %ebp
  802c92:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802c94:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802c97:	8b 55 0c             	mov    0xc(%ebp),%edx
  802c9a:	8b 45 08             	mov    0x8(%ebp),%eax
  802c9d:	6a 00                	push   $0x0
  802c9f:	51                   	push   %ecx
  802ca0:	ff 75 10             	pushl  0x10(%ebp)
  802ca3:	52                   	push   %edx
  802ca4:	50                   	push   %eax
  802ca5:	6a 29                	push   $0x29
  802ca7:	e8 3b fb ff ff       	call   8027e7 <syscall>
  802cac:	83 c4 18             	add    $0x18,%esp
}
  802caf:	c9                   	leave  
  802cb0:	c3                   	ret    

00802cb1 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802cb1:	55                   	push   %ebp
  802cb2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802cb4:	6a 00                	push   $0x0
  802cb6:	6a 00                	push   $0x0
  802cb8:	ff 75 10             	pushl  0x10(%ebp)
  802cbb:	ff 75 0c             	pushl  0xc(%ebp)
  802cbe:	ff 75 08             	pushl  0x8(%ebp)
  802cc1:	6a 12                	push   $0x12
  802cc3:	e8 1f fb ff ff       	call   8027e7 <syscall>
  802cc8:	83 c4 18             	add    $0x18,%esp
	return ;
  802ccb:	90                   	nop
}
  802ccc:	c9                   	leave  
  802ccd:	c3                   	ret    

00802cce <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802cce:	55                   	push   %ebp
  802ccf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802cd1:	8b 55 0c             	mov    0xc(%ebp),%edx
  802cd4:	8b 45 08             	mov    0x8(%ebp),%eax
  802cd7:	6a 00                	push   $0x0
  802cd9:	6a 00                	push   $0x0
  802cdb:	6a 00                	push   $0x0
  802cdd:	52                   	push   %edx
  802cde:	50                   	push   %eax
  802cdf:	6a 2a                	push   $0x2a
  802ce1:	e8 01 fb ff ff       	call   8027e7 <syscall>
  802ce6:	83 c4 18             	add    $0x18,%esp
	return;
  802ce9:	90                   	nop
}
  802cea:	c9                   	leave  
  802ceb:	c3                   	ret    

00802cec <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802cec:	55                   	push   %ebp
  802ced:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802cef:	6a 00                	push   $0x0
  802cf1:	6a 00                	push   $0x0
  802cf3:	6a 00                	push   $0x0
  802cf5:	6a 00                	push   $0x0
  802cf7:	6a 00                	push   $0x0
  802cf9:	6a 2b                	push   $0x2b
  802cfb:	e8 e7 fa ff ff       	call   8027e7 <syscall>
  802d00:	83 c4 18             	add    $0x18,%esp
}
  802d03:	c9                   	leave  
  802d04:	c3                   	ret    

00802d05 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802d05:	55                   	push   %ebp
  802d06:	89 e5                	mov    %esp,%ebp
  802d08:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802d0b:	83 ec 04             	sub    $0x4,%esp
  802d0e:	68 63 41 80 00       	push   $0x804163
  802d13:	68 0a 01 00 00       	push   $0x10a
  802d18:	68 73 41 80 00       	push   $0x804173
  802d1d:	e8 b5 dc ff ff       	call   8009d7 <_panic>

00802d22 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802d22:	55                   	push   %ebp
  802d23:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802d25:	6a 00                	push   $0x0
  802d27:	6a 00                	push   $0x0
  802d29:	6a 00                	push   $0x0
  802d2b:	ff 75 0c             	pushl  0xc(%ebp)
  802d2e:	ff 75 08             	pushl  0x8(%ebp)
  802d31:	6a 33                	push   $0x33
  802d33:	e8 af fa ff ff       	call   8027e7 <syscall>
  802d38:	83 c4 18             	add    $0x18,%esp
	return;
  802d3b:	90                   	nop
}
  802d3c:	c9                   	leave  
  802d3d:	c3                   	ret    

00802d3e <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802d3e:	55                   	push   %ebp
  802d3f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802d41:	6a 00                	push   $0x0
  802d43:	6a 00                	push   $0x0
  802d45:	6a 00                	push   $0x0
  802d47:	ff 75 0c             	pushl  0xc(%ebp)
  802d4a:	ff 75 08             	pushl  0x8(%ebp)
  802d4d:	6a 34                	push   $0x34
  802d4f:	e8 93 fa ff ff       	call   8027e7 <syscall>
  802d54:	83 c4 18             	add    $0x18,%esp
	return ;
  802d57:	90                   	nop
}
  802d58:	c9                   	leave  
  802d59:	c3                   	ret    

00802d5a <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802d5a:	55                   	push   %ebp
  802d5b:	89 e5                	mov    %esp,%ebp
  802d5d:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802d60:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802d67:	eb 36                	jmp    802d9f <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802d69:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d6c:	c1 e0 04             	shl    $0x4,%eax
  802d6f:	05 60 50 90 00       	add    $0x905060,%eax
  802d74:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802d7a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d7d:	c1 e0 04             	shl    $0x4,%eax
  802d80:	05 64 50 90 00       	add    $0x905064,%eax
  802d85:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802d8b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d8e:	c1 e0 04             	shl    $0x4,%eax
  802d91:	05 6c 50 90 00       	add    $0x90506c,%eax
  802d96:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802d9c:	ff 45 fc             	incl   -0x4(%ebp)
  802d9f:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802da3:	7e c4                	jle    802d69 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802da5:	90                   	nop
  802da6:	c9                   	leave  
  802da7:	c3                   	ret    

00802da8 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802da8:	55                   	push   %ebp
  802da9:	89 e5                	mov    %esp,%ebp
  802dab:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802dae:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802db5:	eb 24                	jmp    802ddb <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802db7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dba:	c1 e0 04             	shl    $0x4,%eax
  802dbd:	05 6c 50 90 00       	add    $0x90506c,%eax
  802dc2:	8b 00                	mov    (%eax),%eax
  802dc4:	83 ec 04             	sub    $0x4,%esp
  802dc7:	50                   	push   %eax
  802dc8:	ff 75 f4             	pushl  -0xc(%ebp)
  802dcb:	68 84 41 80 00       	push   $0x804184
  802dd0:	e8 d0 de ff ff       	call   800ca5 <cprintf>
  802dd5:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802dd8:	ff 45 f4             	incl   -0xc(%ebp)
  802ddb:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802ddf:	7e d6                	jle    802db7 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802de1:	90                   	nop
  802de2:	c9                   	leave  
  802de3:	c3                   	ret    

00802de4 <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  802de4:	55                   	push   %ebp
  802de5:	89 e5                	mov    %esp,%ebp
  802de7:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  802dea:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802dee:	75 07                	jne    802df7 <get_block_size+0x13>
  802df0:	b8 00 00 00 00       	mov    $0x0,%eax
  802df5:	eb 1c                	jmp    802e13 <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802df7:	8b 45 08             	mov    0x8(%ebp),%eax
  802dfa:	83 e8 0a             	sub    $0xa,%eax
  802dfd:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  802e00:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e03:	8a 00                	mov    (%eax),%al
  802e05:	0f b6 c0             	movzbl %al,%eax
  802e08:	ba 01 00 00 00       	mov    $0x1,%edx
  802e0d:	88 c1                	mov    %al,%cl
  802e0f:	d3 e2                	shl    %cl,%edx
  802e11:	89 d0                	mov    %edx,%eax
}
  802e13:	c9                   	leave  
  802e14:	c3                   	ret    

00802e15 <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  802e15:	55                   	push   %ebp
  802e16:	89 e5                	mov    %esp,%ebp
  802e18:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  802e1b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802e1f:	74 09                	je     802e2a <alloc_block+0x15>
  802e21:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  802e28:	76 0a                	jbe    802e34 <alloc_block+0x1f>
  802e2a:	b8 00 00 00 00       	mov    $0x0,%eax
  802e2f:	e9 45 03 00 00       	jmp    803179 <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  802e34:	8b 45 08             	mov    0x8(%ebp),%eax
  802e37:	83 c0 0a             	add    $0xa,%eax
  802e3a:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802e3d:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  802e41:	eb 1b                	jmp    802e5e <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802e43:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802e47:	ba 01 00 00 00       	mov    $0x1,%edx
  802e4c:	88 c1                	mov    %al,%cl
  802e4e:	d3 e2                	shl    %cl,%edx
  802e50:	89 d0                	mov    %edx,%eax
  802e52:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802e55:	73 0f                	jae    802e66 <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802e57:	8a 45 f7             	mov    -0x9(%ebp),%al
  802e5a:	40                   	inc    %eax
  802e5b:	88 45 f7             	mov    %al,-0x9(%ebp)
  802e5e:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802e62:	76 df                	jbe    802e43 <alloc_block+0x2e>
  802e64:	eb 01                	jmp    802e67 <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802e66:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  802e67:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802e6b:	76 0a                	jbe    802e77 <alloc_block+0x62>
  802e6d:	b8 00 00 00 00       	mov    $0x0,%eax
  802e72:	e9 02 03 00 00       	jmp    803179 <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802e77:	8a 45 f7             	mov    -0x9(%ebp),%al
  802e7a:	88 45 f6             	mov    %al,-0xa(%ebp)
  802e7d:	eb 19                	jmp    802e98 <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802e7f:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802e83:	c1 e0 04             	shl    $0x4,%eax
  802e86:	05 60 50 90 00       	add    $0x905060,%eax
  802e8b:	8b 00                	mov    (%eax),%eax
  802e8d:	85 c0                	test   %eax,%eax
  802e8f:	75 0f                	jne    802ea0 <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802e91:	8a 45 f6             	mov    -0xa(%ebp),%al
  802e94:	40                   	inc    %eax
  802e95:	88 45 f6             	mov    %al,-0xa(%ebp)
  802e98:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802e9c:	76 e1                	jbe    802e7f <alloc_block+0x6a>
  802e9e:	eb 01                	jmp    802ea1 <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802ea0:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  802ea1:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802ea5:	0f 86 0b 01 00 00    	jbe    802fb6 <alloc_block+0x1a1>
		void *page =create_buddy_space();
  802eab:	e8 19 ed ff ff       	call   801bc9 <create_buddy_space>
  802eb0:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  802eb3:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802eb7:	75 0a                	jne    802ec3 <alloc_block+0xae>
  802eb9:	b8 00 00 00 00       	mov    $0x0,%eax
  802ebe:	e9 b6 02 00 00       	jmp    803179 <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  802ec3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ec6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  802ec9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ecc:	05 00 08 00 00       	add    $0x800,%eax
  802ed1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  802ed4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ed7:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  802eda:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802edd:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  802ee1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ee4:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  802ee7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802eea:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  802eee:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802ef2:	75 14                	jne    802f08 <alloc_block+0xf3>
  802ef4:	83 ec 04             	sub    $0x4,%esp
  802ef7:	68 94 41 80 00       	push   $0x804194
  802efc:	6a 55                	push   $0x55
  802efe:	68 b7 41 80 00       	push   $0x8041b7
  802f03:	e8 cf da ff ff       	call   8009d7 <_panic>
  802f08:	8b 15 10 51 90 00    	mov    0x905110,%edx
  802f0e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f11:	89 50 02             	mov    %edx,0x2(%eax)
  802f14:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f17:	8b 40 02             	mov    0x2(%eax),%eax
  802f1a:	85 c0                	test   %eax,%eax
  802f1c:	74 0d                	je     802f2b <alloc_block+0x116>
  802f1e:	a1 10 51 90 00       	mov    0x905110,%eax
  802f23:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f26:	89 50 06             	mov    %edx,0x6(%eax)
  802f29:	eb 08                	jmp    802f33 <alloc_block+0x11e>
  802f2b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f2e:	a3 14 51 90 00       	mov    %eax,0x905114
  802f33:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f36:	a3 10 51 90 00       	mov    %eax,0x905110
  802f3b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f3e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f45:	a1 1c 51 90 00       	mov    0x90511c,%eax
  802f4a:	40                   	inc    %eax
  802f4b:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  802f50:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802f54:	75 14                	jne    802f6a <alloc_block+0x155>
  802f56:	83 ec 04             	sub    $0x4,%esp
  802f59:	68 94 41 80 00       	push   $0x804194
  802f5e:	6a 56                	push   $0x56
  802f60:	68 b7 41 80 00       	push   $0x8041b7
  802f65:	e8 6d da ff ff       	call   8009d7 <_panic>
  802f6a:	8b 15 10 51 90 00    	mov    0x905110,%edx
  802f70:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f73:	89 50 02             	mov    %edx,0x2(%eax)
  802f76:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f79:	8b 40 02             	mov    0x2(%eax),%eax
  802f7c:	85 c0                	test   %eax,%eax
  802f7e:	74 0d                	je     802f8d <alloc_block+0x178>
  802f80:	a1 10 51 90 00       	mov    0x905110,%eax
  802f85:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802f88:	89 50 06             	mov    %edx,0x6(%eax)
  802f8b:	eb 08                	jmp    802f95 <alloc_block+0x180>
  802f8d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f90:	a3 14 51 90 00       	mov    %eax,0x905114
  802f95:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f98:	a3 10 51 90 00       	mov    %eax,0x905110
  802f9d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fa0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fa7:	a1 1c 51 90 00       	mov    0x90511c,%eax
  802fac:	40                   	inc    %eax
  802fad:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  802fb2:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  802fb6:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802fba:	c1 e0 04             	shl    $0x4,%eax
  802fbd:	05 60 50 90 00       	add    $0x905060,%eax
  802fc2:	8b 00                	mov    (%eax),%eax
  802fc4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  802fc7:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802fcb:	75 14                	jne    802fe1 <alloc_block+0x1cc>
  802fcd:	83 ec 04             	sub    $0x4,%esp
  802fd0:	68 cf 41 80 00       	push   $0x8041cf
  802fd5:	6a 5a                	push   $0x5a
  802fd7:	68 b7 41 80 00       	push   $0x8041b7
  802fdc:	e8 f6 d9 ff ff       	call   8009d7 <_panic>
  802fe1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fe4:	8b 40 02             	mov    0x2(%eax),%eax
  802fe7:	85 c0                	test   %eax,%eax
  802fe9:	74 11                	je     802ffc <alloc_block+0x1e7>
  802feb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fee:	8b 40 02             	mov    0x2(%eax),%eax
  802ff1:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802ff4:	8b 52 06             	mov    0x6(%edx),%edx
  802ff7:	89 50 06             	mov    %edx,0x6(%eax)
  802ffa:	eb 15                	jmp    803011 <alloc_block+0x1fc>
  802ffc:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  803000:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803003:	8b 40 06             	mov    0x6(%eax),%eax
  803006:	c1 e2 04             	shl    $0x4,%edx
  803009:	81 c2 64 50 90 00    	add    $0x905064,%edx
  80300f:	89 02                	mov    %eax,(%edx)
  803011:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803014:	8b 40 06             	mov    0x6(%eax),%eax
  803017:	85 c0                	test   %eax,%eax
  803019:	74 11                	je     80302c <alloc_block+0x217>
  80301b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80301e:	8b 40 06             	mov    0x6(%eax),%eax
  803021:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803024:	8b 52 02             	mov    0x2(%edx),%edx
  803027:	89 50 02             	mov    %edx,0x2(%eax)
  80302a:	eb 15                	jmp    803041 <alloc_block+0x22c>
  80302c:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  803030:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803033:	8b 40 02             	mov    0x2(%eax),%eax
  803036:	c1 e2 04             	shl    $0x4,%edx
  803039:	81 c2 60 50 90 00    	add    $0x905060,%edx
  80303f:	89 02                	mov    %eax,(%edx)
  803041:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803044:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80304b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80304e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803055:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803059:	89 c2                	mov    %eax,%edx
  80305b:	c1 e2 04             	shl    $0x4,%edx
  80305e:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803064:	8b 12                	mov    (%edx),%edx
  803066:	4a                   	dec    %edx
  803067:	c1 e0 04             	shl    $0x4,%eax
  80306a:	05 6c 50 90 00       	add    $0x90506c,%eax
  80306f:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  803071:	e9 e2 00 00 00       	jmp    803158 <alloc_block+0x343>
		foundLevel--;
  803076:	8a 45 f6             	mov    -0xa(%ebp),%al
  803079:	48                   	dec    %eax
  80307a:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  80307d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803080:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  803083:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803087:	ba 01 00 00 00       	mov    $0x1,%edx
  80308c:	88 c1                	mov    %al,%cl
  80308e:	d3 e2                	shl    %cl,%edx
  803090:	89 d0                	mov    %edx,%eax
  803092:	89 c2                	mov    %eax,%edx
  803094:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803097:	01 d0                	add    %edx,%eax
  803099:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  80309c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80309f:	8a 55 f6             	mov    -0xa(%ebp),%dl
  8030a2:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  8030a4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8030a7:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  8030ab:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030ae:	8a 55 f6             	mov    -0xa(%ebp),%dl
  8030b1:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  8030b3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030b6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  8030ba:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  8030be:	75 14                	jne    8030d4 <alloc_block+0x2bf>
  8030c0:	83 ec 04             	sub    $0x4,%esp
  8030c3:	68 94 41 80 00       	push   $0x804194
  8030c8:	6a 63                	push   $0x63
  8030ca:	68 b7 41 80 00       	push   $0x8041b7
  8030cf:	e8 03 d9 ff ff       	call   8009d7 <_panic>
  8030d4:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8030d8:	c1 e0 04             	shl    $0x4,%eax
  8030db:	05 60 50 90 00       	add    $0x905060,%eax
  8030e0:	8b 10                	mov    (%eax),%edx
  8030e2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030e5:	89 50 02             	mov    %edx,0x2(%eax)
  8030e8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030eb:	8b 40 02             	mov    0x2(%eax),%eax
  8030ee:	85 c0                	test   %eax,%eax
  8030f0:	74 16                	je     803108 <alloc_block+0x2f3>
  8030f2:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8030f6:	c1 e0 04             	shl    $0x4,%eax
  8030f9:	05 60 50 90 00       	add    $0x905060,%eax
  8030fe:	8b 00                	mov    (%eax),%eax
  803100:	8b 55 d8             	mov    -0x28(%ebp),%edx
  803103:	89 50 06             	mov    %edx,0x6(%eax)
  803106:	eb 12                	jmp    80311a <alloc_block+0x305>
  803108:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80310c:	c1 e0 04             	shl    $0x4,%eax
  80310f:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  803115:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803118:	89 02                	mov    %eax,(%edx)
  80311a:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80311e:	c1 e0 04             	shl    $0x4,%eax
  803121:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  803127:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80312a:	89 02                	mov    %eax,(%edx)
  80312c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80312f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803136:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80313a:	89 c2                	mov    %eax,%edx
  80313c:	c1 e2 04             	shl    $0x4,%edx
  80313f:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803145:	8b 12                	mov    (%edx),%edx
  803147:	42                   	inc    %edx
  803148:	c1 e0 04             	shl    $0x4,%eax
  80314b:	05 6c 50 90 00       	add    $0x90506c,%eax
  803150:	89 10                	mov    %edx,(%eax)
	    block =left;
  803152:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803155:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  803158:	8a 45 f6             	mov    -0xa(%ebp),%al
  80315b:	3a 45 f7             	cmp    -0x9(%ebp),%al
  80315e:	0f 87 12 ff ff ff    	ja     803076 <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  803164:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803167:	8a 55 f7             	mov    -0x9(%ebp),%dl
  80316a:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  80316c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80316f:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  803173:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803176:	83 c0 0a             	add    $0xa,%eax
}
  803179:	c9                   	leave  
  80317a:	c3                   	ret    

0080317b <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  80317b:	55                   	push   %ebp
  80317c:	89 e5                	mov    %esp,%ebp
  80317e:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  803181:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803185:	0f 84 3c 02 00 00    	je     8033c7 <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  80318b:	8b 45 08             	mov    0x8(%ebp),%eax
  80318e:	83 e8 0a             	sub    $0xa,%eax
  803191:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  803194:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803197:	8a 40 01             	mov    0x1(%eax),%al
  80319a:	3c 01                	cmp    $0x1,%al
  80319c:	0f 84 28 02 00 00    	je     8033ca <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  8031a2:	e9 5b 01 00 00       	jmp    803302 <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  8031a7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031aa:	8a 00                	mov    (%eax),%al
  8031ac:	0f b6 c0             	movzbl %al,%eax
  8031af:	ba 01 00 00 00       	mov    $0x1,%edx
  8031b4:	88 c1                	mov    %al,%cl
  8031b6:	d3 e2                	shl    %cl,%edx
  8031b8:	89 d0                	mov    %edx,%eax
  8031ba:	89 c2                	mov    %eax,%edx
  8031bc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031bf:	31 d0                	xor    %edx,%eax
  8031c1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  8031c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031c7:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  8031ca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031cd:	8a 40 01             	mov    0x1(%eax),%al
  8031d0:	84 c0                	test   %al,%al
  8031d2:	0f 84 37 01 00 00    	je     80330f <free_block+0x194>
  8031d8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031db:	8a 10                	mov    (%eax),%dl
  8031dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031e0:	8a 00                	mov    (%eax),%al
  8031e2:	38 c2                	cmp    %al,%dl
  8031e4:	0f 85 25 01 00 00    	jne    80330f <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  8031ea:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8031ee:	75 14                	jne    803204 <free_block+0x89>
  8031f0:	83 ec 04             	sub    $0x4,%esp
  8031f3:	68 cf 41 80 00       	push   $0x8041cf
  8031f8:	6a 7a                	push   $0x7a
  8031fa:	68 b7 41 80 00       	push   $0x8041b7
  8031ff:	e8 d3 d7 ff ff       	call   8009d7 <_panic>
  803204:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803207:	8b 40 02             	mov    0x2(%eax),%eax
  80320a:	85 c0                	test   %eax,%eax
  80320c:	74 11                	je     80321f <free_block+0xa4>
  80320e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803211:	8b 40 02             	mov    0x2(%eax),%eax
  803214:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803217:	8b 52 06             	mov    0x6(%edx),%edx
  80321a:	89 50 06             	mov    %edx,0x6(%eax)
  80321d:	eb 19                	jmp    803238 <free_block+0xbd>
  80321f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803222:	8a 00                	mov    (%eax),%al
  803224:	0f b6 d0             	movzbl %al,%edx
  803227:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80322a:	8b 40 06             	mov    0x6(%eax),%eax
  80322d:	c1 e2 04             	shl    $0x4,%edx
  803230:	81 c2 64 50 90 00    	add    $0x905064,%edx
  803236:	89 02                	mov    %eax,(%edx)
  803238:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80323b:	8b 40 06             	mov    0x6(%eax),%eax
  80323e:	85 c0                	test   %eax,%eax
  803240:	74 11                	je     803253 <free_block+0xd8>
  803242:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803245:	8b 40 06             	mov    0x6(%eax),%eax
  803248:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80324b:	8b 52 02             	mov    0x2(%edx),%edx
  80324e:	89 50 02             	mov    %edx,0x2(%eax)
  803251:	eb 19                	jmp    80326c <free_block+0xf1>
  803253:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803256:	8a 00                	mov    (%eax),%al
  803258:	0f b6 d0             	movzbl %al,%edx
  80325b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80325e:	8b 40 02             	mov    0x2(%eax),%eax
  803261:	c1 e2 04             	shl    $0x4,%edx
  803264:	81 c2 60 50 90 00    	add    $0x905060,%edx
  80326a:	89 02                	mov    %eax,(%edx)
  80326c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80326f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803276:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803279:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803280:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803283:	8a 00                	mov    (%eax),%al
  803285:	0f b6 c0             	movzbl %al,%eax
  803288:	89 c2                	mov    %eax,%edx
  80328a:	c1 e2 04             	shl    $0x4,%edx
  80328d:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803293:	8b 12                	mov    (%edx),%edx
  803295:	4a                   	dec    %edx
  803296:	c1 e0 04             	shl    $0x4,%eax
  803299:	05 6c 50 90 00       	add    $0x90506c,%eax
  80329e:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  8032a0:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8032a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032a6:	39 c2                	cmp    %eax,%edx
  8032a8:	73 15                	jae    8032bf <free_block+0x144>
			block->level =0;
  8032aa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032ad:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  8032b0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032b3:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  8032b7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032ba:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8032bd:	eb 0d                	jmp    8032cc <free_block+0x151>
		} else {
			buddy->level =0;
  8032bf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032c2:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  8032c5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032c8:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  8032cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032cf:	8a 00                	mov    (%eax),%al
  8032d1:	3c 0b                	cmp    $0xb,%al
  8032d3:	75 20                	jne    8032f5 <free_block+0x17a>
			block->level =0;
  8032d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032d8:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  8032db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032de:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  8032e2:	83 ec 0c             	sub    $0xc,%esp
  8032e5:	ff 75 f4             	pushl  -0xc(%ebp)
  8032e8:	e8 23 e9 ff ff       	call   801c10 <delete_buddy_space>
  8032ed:	83 c4 10             	add    $0x10,%esp
			return;
  8032f0:	e9 d6 00 00 00       	jmp    8033cb <free_block+0x250>
		}
		block->level++;
  8032f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032f8:	8a 00                	mov    (%eax),%al
  8032fa:	8d 50 01             	lea    0x1(%eax),%edx
  8032fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803300:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  803302:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803305:	8a 00                	mov    (%eax),%al
  803307:	3c 0b                	cmp    $0xb,%al
  803309:	0f 86 98 fe ff ff    	jbe    8031a7 <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  80330f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803312:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  803316:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80331a:	75 17                	jne    803333 <free_block+0x1b8>
  80331c:	83 ec 04             	sub    $0x4,%esp
  80331f:	68 f0 41 80 00       	push   $0x8041f0
  803324:	68 8c 00 00 00       	push   $0x8c
  803329:	68 b7 41 80 00       	push   $0x8041b7
  80332e:	e8 a4 d6 ff ff       	call   8009d7 <_panic>
  803333:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803336:	8a 00                	mov    (%eax),%al
  803338:	0f b6 c0             	movzbl %al,%eax
  80333b:	c1 e0 04             	shl    $0x4,%eax
  80333e:	05 64 50 90 00       	add    $0x905064,%eax
  803343:	8b 10                	mov    (%eax),%edx
  803345:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803348:	89 50 06             	mov    %edx,0x6(%eax)
  80334b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80334e:	8b 40 06             	mov    0x6(%eax),%eax
  803351:	85 c0                	test   %eax,%eax
  803353:	74 1a                	je     80336f <free_block+0x1f4>
  803355:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803358:	8a 00                	mov    (%eax),%al
  80335a:	0f b6 c0             	movzbl %al,%eax
  80335d:	c1 e0 04             	shl    $0x4,%eax
  803360:	05 64 50 90 00       	add    $0x905064,%eax
  803365:	8b 00                	mov    (%eax),%eax
  803367:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80336a:	89 50 02             	mov    %edx,0x2(%eax)
  80336d:	eb 16                	jmp    803385 <free_block+0x20a>
  80336f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803372:	8a 00                	mov    (%eax),%al
  803374:	0f b6 c0             	movzbl %al,%eax
  803377:	c1 e0 04             	shl    $0x4,%eax
  80337a:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  803380:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803383:	89 02                	mov    %eax,(%edx)
  803385:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803388:	8a 00                	mov    (%eax),%al
  80338a:	0f b6 c0             	movzbl %al,%eax
  80338d:	c1 e0 04             	shl    $0x4,%eax
  803390:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  803396:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803399:	89 02                	mov    %eax,(%edx)
  80339b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80339e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8033a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033a8:	8a 00                	mov    (%eax),%al
  8033aa:	0f b6 c0             	movzbl %al,%eax
  8033ad:	89 c2                	mov    %eax,%edx
  8033af:	c1 e2 04             	shl    $0x4,%edx
  8033b2:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  8033b8:	8b 12                	mov    (%edx),%edx
  8033ba:	42                   	inc    %edx
  8033bb:	c1 e0 04             	shl    $0x4,%eax
  8033be:	05 6c 50 90 00       	add    $0x90506c,%eax
  8033c3:	89 10                	mov    %edx,(%eax)
  8033c5:	eb 04                	jmp    8033cb <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  8033c7:	90                   	nop
  8033c8:	eb 01                	jmp    8033cb <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  8033ca:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  8033cb:	c9                   	leave  
  8033cc:	c3                   	ret    

008033cd <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  8033cd:	55                   	push   %ebp
  8033ce:	89 e5                	mov    %esp,%ebp
  8033d0:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  8033d3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8033d7:	75 13                	jne    8033ec <realloc_block+0x1f>
  8033d9:	83 ec 0c             	sub    $0xc,%esp
  8033dc:	ff 75 0c             	pushl  0xc(%ebp)
  8033df:	e8 31 fa ff ff       	call   802e15 <alloc_block>
  8033e4:	83 c4 10             	add    $0x10,%esp
  8033e7:	e9 cb 01 00 00       	jmp    8035b7 <realloc_block+0x1ea>
	if (newSize == 0) {
  8033ec:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8033f0:	75 18                	jne    80340a <realloc_block+0x3d>
		free_block(va);
  8033f2:	83 ec 0c             	sub    $0xc,%esp
  8033f5:	ff 75 08             	pushl  0x8(%ebp)
  8033f8:	e8 7e fd ff ff       	call   80317b <free_block>
  8033fd:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803400:	b8 00 00 00 00       	mov    $0x0,%eax
  803405:	e9 ad 01 00 00       	jmp    8035b7 <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  80340a:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  803411:	76 0a                	jbe    80341d <realloc_block+0x50>
  803413:	b8 00 00 00 00       	mov    $0x0,%eax
  803418:	e9 9a 01 00 00       	jmp    8035b7 <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  80341d:	8b 45 08             	mov    0x8(%ebp),%eax
  803420:	83 e8 0a             	sub    $0xa,%eax
  803423:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  803426:	8b 45 0c             	mov    0xc(%ebp),%eax
  803429:	83 c0 0a             	add    $0xa,%eax
  80342c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  80342f:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  803433:	eb 07                	jmp    80343c <realloc_block+0x6f>
  803435:	8a 45 f7             	mov    -0x9(%ebp),%al
  803438:	40                   	inc    %eax
  803439:	88 45 f7             	mov    %al,-0x9(%ebp)
  80343c:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  803440:	ba 01 00 00 00       	mov    $0x1,%edx
  803445:	88 c1                	mov    %al,%cl
  803447:	d3 e2                	shl    %cl,%edx
  803449:	89 d0                	mov    %edx,%eax
  80344b:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80344e:	72 e5                	jb     803435 <realloc_block+0x68>
	if (newLevel <= block->level) {
  803450:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803453:	8a 00                	mov    (%eax),%al
  803455:	3a 45 f7             	cmp    -0x9(%ebp),%al
  803458:	0f 82 02 01 00 00    	jb     803560 <realloc_block+0x193>
		while (block->level > newLevel) {
  80345e:	e9 ea 00 00 00       	jmp    80354d <realloc_block+0x180>
			block->level--;
  803463:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803466:	8a 00                	mov    (%eax),%al
  803468:	8d 50 ff             	lea    -0x1(%eax),%edx
  80346b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80346e:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  803470:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803473:	8a 00                	mov    (%eax),%al
  803475:	0f b6 c0             	movzbl %al,%eax
  803478:	ba 01 00 00 00       	mov    $0x1,%edx
  80347d:	88 c1                	mov    %al,%cl
  80347f:	d3 e2                	shl    %cl,%edx
  803481:	89 d0                	mov    %edx,%eax
  803483:	89 c2                	mov    %eax,%edx
  803485:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803488:	01 d0                	add    %edx,%eax
  80348a:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  80348d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803490:	8a 10                	mov    (%eax),%dl
  803492:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803495:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  803497:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80349a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  80349e:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8034a2:	75 17                	jne    8034bb <realloc_block+0xee>
  8034a4:	83 ec 04             	sub    $0x4,%esp
  8034a7:	68 94 41 80 00       	push   $0x804194
  8034ac:	68 ab 00 00 00       	push   $0xab
  8034b1:	68 b7 41 80 00       	push   $0x8041b7
  8034b6:	e8 1c d5 ff ff       	call   8009d7 <_panic>
  8034bb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034be:	8a 00                	mov    (%eax),%al
  8034c0:	0f b6 c0             	movzbl %al,%eax
  8034c3:	c1 e0 04             	shl    $0x4,%eax
  8034c6:	05 60 50 90 00       	add    $0x905060,%eax
  8034cb:	8b 10                	mov    (%eax),%edx
  8034cd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034d0:	89 50 02             	mov    %edx,0x2(%eax)
  8034d3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034d6:	8b 40 02             	mov    0x2(%eax),%eax
  8034d9:	85 c0                	test   %eax,%eax
  8034db:	74 1a                	je     8034f7 <realloc_block+0x12a>
  8034dd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034e0:	8a 00                	mov    (%eax),%al
  8034e2:	0f b6 c0             	movzbl %al,%eax
  8034e5:	c1 e0 04             	shl    $0x4,%eax
  8034e8:	05 60 50 90 00       	add    $0x905060,%eax
  8034ed:	8b 00                	mov    (%eax),%eax
  8034ef:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8034f2:	89 50 06             	mov    %edx,0x6(%eax)
  8034f5:	eb 16                	jmp    80350d <realloc_block+0x140>
  8034f7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034fa:	8a 00                	mov    (%eax),%al
  8034fc:	0f b6 c0             	movzbl %al,%eax
  8034ff:	c1 e0 04             	shl    $0x4,%eax
  803502:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  803508:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80350b:	89 02                	mov    %eax,(%edx)
  80350d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803510:	8a 00                	mov    (%eax),%al
  803512:	0f b6 c0             	movzbl %al,%eax
  803515:	c1 e0 04             	shl    $0x4,%eax
  803518:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  80351e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803521:	89 02                	mov    %eax,(%edx)
  803523:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803526:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80352d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803530:	8a 00                	mov    (%eax),%al
  803532:	0f b6 c0             	movzbl %al,%eax
  803535:	89 c2                	mov    %eax,%edx
  803537:	c1 e2 04             	shl    $0x4,%edx
  80353a:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803540:	8b 12                	mov    (%edx),%edx
  803542:	42                   	inc    %edx
  803543:	c1 e0 04             	shl    $0x4,%eax
  803546:	05 6c 50 90 00       	add    $0x90506c,%eax
  80354b:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  80354d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803550:	8a 00                	mov    (%eax),%al
  803552:	3a 45 f7             	cmp    -0x9(%ebp),%al
  803555:	0f 87 08 ff ff ff    	ja     803463 <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  80355b:	8b 45 08             	mov    0x8(%ebp),%eax
  80355e:	eb 57                	jmp    8035b7 <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  803560:	83 ec 0c             	sub    $0xc,%esp
  803563:	ff 75 0c             	pushl  0xc(%ebp)
  803566:	e8 aa f8 ff ff       	call   802e15 <alloc_block>
  80356b:	83 c4 10             	add    $0x10,%esp
  80356e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  803571:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803575:	75 07                	jne    80357e <realloc_block+0x1b1>
  803577:	b8 00 00 00 00       	mov    $0x0,%eax
  80357c:	eb 39                	jmp    8035b7 <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  80357e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803581:	8a 00                	mov    (%eax),%al
  803583:	0f b6 c0             	movzbl %al,%eax
  803586:	ba 01 00 00 00       	mov    $0x1,%edx
  80358b:	88 c1                	mov    %al,%cl
  80358d:	d3 e2                	shl    %cl,%edx
  80358f:	89 d0                	mov    %edx,%eax
  803591:	83 e8 0a             	sub    $0xa,%eax
  803594:	83 ec 04             	sub    $0x4,%esp
  803597:	50                   	push   %eax
  803598:	ff 75 08             	pushl  0x8(%ebp)
  80359b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80359e:	e8 6c e0 ff ff       	call   80160f <memcpy>
  8035a3:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  8035a6:	83 ec 0c             	sub    $0xc,%esp
  8035a9:	ff 75 08             	pushl  0x8(%ebp)
  8035ac:	e8 ca fb ff ff       	call   80317b <free_block>
  8035b1:	83 c4 10             	add    $0x10,%esp
	return newVA;
  8035b4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  8035b7:	c9                   	leave  
  8035b8:	c3                   	ret    
  8035b9:	66 90                	xchg   %ax,%ax
  8035bb:	90                   	nop

008035bc <__udivdi3>:
  8035bc:	55                   	push   %ebp
  8035bd:	57                   	push   %edi
  8035be:	56                   	push   %esi
  8035bf:	53                   	push   %ebx
  8035c0:	83 ec 1c             	sub    $0x1c,%esp
  8035c3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8035c7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8035cb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8035cf:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8035d3:	89 ca                	mov    %ecx,%edx
  8035d5:	89 f8                	mov    %edi,%eax
  8035d7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8035db:	85 f6                	test   %esi,%esi
  8035dd:	75 2d                	jne    80360c <__udivdi3+0x50>
  8035df:	39 cf                	cmp    %ecx,%edi
  8035e1:	77 65                	ja     803648 <__udivdi3+0x8c>
  8035e3:	89 fd                	mov    %edi,%ebp
  8035e5:	85 ff                	test   %edi,%edi
  8035e7:	75 0b                	jne    8035f4 <__udivdi3+0x38>
  8035e9:	b8 01 00 00 00       	mov    $0x1,%eax
  8035ee:	31 d2                	xor    %edx,%edx
  8035f0:	f7 f7                	div    %edi
  8035f2:	89 c5                	mov    %eax,%ebp
  8035f4:	31 d2                	xor    %edx,%edx
  8035f6:	89 c8                	mov    %ecx,%eax
  8035f8:	f7 f5                	div    %ebp
  8035fa:	89 c1                	mov    %eax,%ecx
  8035fc:	89 d8                	mov    %ebx,%eax
  8035fe:	f7 f5                	div    %ebp
  803600:	89 cf                	mov    %ecx,%edi
  803602:	89 fa                	mov    %edi,%edx
  803604:	83 c4 1c             	add    $0x1c,%esp
  803607:	5b                   	pop    %ebx
  803608:	5e                   	pop    %esi
  803609:	5f                   	pop    %edi
  80360a:	5d                   	pop    %ebp
  80360b:	c3                   	ret    
  80360c:	39 ce                	cmp    %ecx,%esi
  80360e:	77 28                	ja     803638 <__udivdi3+0x7c>
  803610:	0f bd fe             	bsr    %esi,%edi
  803613:	83 f7 1f             	xor    $0x1f,%edi
  803616:	75 40                	jne    803658 <__udivdi3+0x9c>
  803618:	39 ce                	cmp    %ecx,%esi
  80361a:	72 0a                	jb     803626 <__udivdi3+0x6a>
  80361c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803620:	0f 87 9e 00 00 00    	ja     8036c4 <__udivdi3+0x108>
  803626:	b8 01 00 00 00       	mov    $0x1,%eax
  80362b:	89 fa                	mov    %edi,%edx
  80362d:	83 c4 1c             	add    $0x1c,%esp
  803630:	5b                   	pop    %ebx
  803631:	5e                   	pop    %esi
  803632:	5f                   	pop    %edi
  803633:	5d                   	pop    %ebp
  803634:	c3                   	ret    
  803635:	8d 76 00             	lea    0x0(%esi),%esi
  803638:	31 ff                	xor    %edi,%edi
  80363a:	31 c0                	xor    %eax,%eax
  80363c:	89 fa                	mov    %edi,%edx
  80363e:	83 c4 1c             	add    $0x1c,%esp
  803641:	5b                   	pop    %ebx
  803642:	5e                   	pop    %esi
  803643:	5f                   	pop    %edi
  803644:	5d                   	pop    %ebp
  803645:	c3                   	ret    
  803646:	66 90                	xchg   %ax,%ax
  803648:	89 d8                	mov    %ebx,%eax
  80364a:	f7 f7                	div    %edi
  80364c:	31 ff                	xor    %edi,%edi
  80364e:	89 fa                	mov    %edi,%edx
  803650:	83 c4 1c             	add    $0x1c,%esp
  803653:	5b                   	pop    %ebx
  803654:	5e                   	pop    %esi
  803655:	5f                   	pop    %edi
  803656:	5d                   	pop    %ebp
  803657:	c3                   	ret    
  803658:	bd 20 00 00 00       	mov    $0x20,%ebp
  80365d:	89 eb                	mov    %ebp,%ebx
  80365f:	29 fb                	sub    %edi,%ebx
  803661:	89 f9                	mov    %edi,%ecx
  803663:	d3 e6                	shl    %cl,%esi
  803665:	89 c5                	mov    %eax,%ebp
  803667:	88 d9                	mov    %bl,%cl
  803669:	d3 ed                	shr    %cl,%ebp
  80366b:	89 e9                	mov    %ebp,%ecx
  80366d:	09 f1                	or     %esi,%ecx
  80366f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803673:	89 f9                	mov    %edi,%ecx
  803675:	d3 e0                	shl    %cl,%eax
  803677:	89 c5                	mov    %eax,%ebp
  803679:	89 d6                	mov    %edx,%esi
  80367b:	88 d9                	mov    %bl,%cl
  80367d:	d3 ee                	shr    %cl,%esi
  80367f:	89 f9                	mov    %edi,%ecx
  803681:	d3 e2                	shl    %cl,%edx
  803683:	8b 44 24 08          	mov    0x8(%esp),%eax
  803687:	88 d9                	mov    %bl,%cl
  803689:	d3 e8                	shr    %cl,%eax
  80368b:	09 c2                	or     %eax,%edx
  80368d:	89 d0                	mov    %edx,%eax
  80368f:	89 f2                	mov    %esi,%edx
  803691:	f7 74 24 0c          	divl   0xc(%esp)
  803695:	89 d6                	mov    %edx,%esi
  803697:	89 c3                	mov    %eax,%ebx
  803699:	f7 e5                	mul    %ebp
  80369b:	39 d6                	cmp    %edx,%esi
  80369d:	72 19                	jb     8036b8 <__udivdi3+0xfc>
  80369f:	74 0b                	je     8036ac <__udivdi3+0xf0>
  8036a1:	89 d8                	mov    %ebx,%eax
  8036a3:	31 ff                	xor    %edi,%edi
  8036a5:	e9 58 ff ff ff       	jmp    803602 <__udivdi3+0x46>
  8036aa:	66 90                	xchg   %ax,%ax
  8036ac:	8b 54 24 08          	mov    0x8(%esp),%edx
  8036b0:	89 f9                	mov    %edi,%ecx
  8036b2:	d3 e2                	shl    %cl,%edx
  8036b4:	39 c2                	cmp    %eax,%edx
  8036b6:	73 e9                	jae    8036a1 <__udivdi3+0xe5>
  8036b8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8036bb:	31 ff                	xor    %edi,%edi
  8036bd:	e9 40 ff ff ff       	jmp    803602 <__udivdi3+0x46>
  8036c2:	66 90                	xchg   %ax,%ax
  8036c4:	31 c0                	xor    %eax,%eax
  8036c6:	e9 37 ff ff ff       	jmp    803602 <__udivdi3+0x46>
  8036cb:	90                   	nop

008036cc <__umoddi3>:
  8036cc:	55                   	push   %ebp
  8036cd:	57                   	push   %edi
  8036ce:	56                   	push   %esi
  8036cf:	53                   	push   %ebx
  8036d0:	83 ec 1c             	sub    $0x1c,%esp
  8036d3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8036d7:	8b 74 24 34          	mov    0x34(%esp),%esi
  8036db:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8036df:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8036e3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8036e7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8036eb:	89 f3                	mov    %esi,%ebx
  8036ed:	89 fa                	mov    %edi,%edx
  8036ef:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8036f3:	89 34 24             	mov    %esi,(%esp)
  8036f6:	85 c0                	test   %eax,%eax
  8036f8:	75 1a                	jne    803714 <__umoddi3+0x48>
  8036fa:	39 f7                	cmp    %esi,%edi
  8036fc:	0f 86 a2 00 00 00    	jbe    8037a4 <__umoddi3+0xd8>
  803702:	89 c8                	mov    %ecx,%eax
  803704:	89 f2                	mov    %esi,%edx
  803706:	f7 f7                	div    %edi
  803708:	89 d0                	mov    %edx,%eax
  80370a:	31 d2                	xor    %edx,%edx
  80370c:	83 c4 1c             	add    $0x1c,%esp
  80370f:	5b                   	pop    %ebx
  803710:	5e                   	pop    %esi
  803711:	5f                   	pop    %edi
  803712:	5d                   	pop    %ebp
  803713:	c3                   	ret    
  803714:	39 f0                	cmp    %esi,%eax
  803716:	0f 87 ac 00 00 00    	ja     8037c8 <__umoddi3+0xfc>
  80371c:	0f bd e8             	bsr    %eax,%ebp
  80371f:	83 f5 1f             	xor    $0x1f,%ebp
  803722:	0f 84 ac 00 00 00    	je     8037d4 <__umoddi3+0x108>
  803728:	bf 20 00 00 00       	mov    $0x20,%edi
  80372d:	29 ef                	sub    %ebp,%edi
  80372f:	89 fe                	mov    %edi,%esi
  803731:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803735:	89 e9                	mov    %ebp,%ecx
  803737:	d3 e0                	shl    %cl,%eax
  803739:	89 d7                	mov    %edx,%edi
  80373b:	89 f1                	mov    %esi,%ecx
  80373d:	d3 ef                	shr    %cl,%edi
  80373f:	09 c7                	or     %eax,%edi
  803741:	89 e9                	mov    %ebp,%ecx
  803743:	d3 e2                	shl    %cl,%edx
  803745:	89 14 24             	mov    %edx,(%esp)
  803748:	89 d8                	mov    %ebx,%eax
  80374a:	d3 e0                	shl    %cl,%eax
  80374c:	89 c2                	mov    %eax,%edx
  80374e:	8b 44 24 08          	mov    0x8(%esp),%eax
  803752:	d3 e0                	shl    %cl,%eax
  803754:	89 44 24 04          	mov    %eax,0x4(%esp)
  803758:	8b 44 24 08          	mov    0x8(%esp),%eax
  80375c:	89 f1                	mov    %esi,%ecx
  80375e:	d3 e8                	shr    %cl,%eax
  803760:	09 d0                	or     %edx,%eax
  803762:	d3 eb                	shr    %cl,%ebx
  803764:	89 da                	mov    %ebx,%edx
  803766:	f7 f7                	div    %edi
  803768:	89 d3                	mov    %edx,%ebx
  80376a:	f7 24 24             	mull   (%esp)
  80376d:	89 c6                	mov    %eax,%esi
  80376f:	89 d1                	mov    %edx,%ecx
  803771:	39 d3                	cmp    %edx,%ebx
  803773:	0f 82 87 00 00 00    	jb     803800 <__umoddi3+0x134>
  803779:	0f 84 91 00 00 00    	je     803810 <__umoddi3+0x144>
  80377f:	8b 54 24 04          	mov    0x4(%esp),%edx
  803783:	29 f2                	sub    %esi,%edx
  803785:	19 cb                	sbb    %ecx,%ebx
  803787:	89 d8                	mov    %ebx,%eax
  803789:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  80378d:	d3 e0                	shl    %cl,%eax
  80378f:	89 e9                	mov    %ebp,%ecx
  803791:	d3 ea                	shr    %cl,%edx
  803793:	09 d0                	or     %edx,%eax
  803795:	89 e9                	mov    %ebp,%ecx
  803797:	d3 eb                	shr    %cl,%ebx
  803799:	89 da                	mov    %ebx,%edx
  80379b:	83 c4 1c             	add    $0x1c,%esp
  80379e:	5b                   	pop    %ebx
  80379f:	5e                   	pop    %esi
  8037a0:	5f                   	pop    %edi
  8037a1:	5d                   	pop    %ebp
  8037a2:	c3                   	ret    
  8037a3:	90                   	nop
  8037a4:	89 fd                	mov    %edi,%ebp
  8037a6:	85 ff                	test   %edi,%edi
  8037a8:	75 0b                	jne    8037b5 <__umoddi3+0xe9>
  8037aa:	b8 01 00 00 00       	mov    $0x1,%eax
  8037af:	31 d2                	xor    %edx,%edx
  8037b1:	f7 f7                	div    %edi
  8037b3:	89 c5                	mov    %eax,%ebp
  8037b5:	89 f0                	mov    %esi,%eax
  8037b7:	31 d2                	xor    %edx,%edx
  8037b9:	f7 f5                	div    %ebp
  8037bb:	89 c8                	mov    %ecx,%eax
  8037bd:	f7 f5                	div    %ebp
  8037bf:	89 d0                	mov    %edx,%eax
  8037c1:	e9 44 ff ff ff       	jmp    80370a <__umoddi3+0x3e>
  8037c6:	66 90                	xchg   %ax,%ax
  8037c8:	89 c8                	mov    %ecx,%eax
  8037ca:	89 f2                	mov    %esi,%edx
  8037cc:	83 c4 1c             	add    $0x1c,%esp
  8037cf:	5b                   	pop    %ebx
  8037d0:	5e                   	pop    %esi
  8037d1:	5f                   	pop    %edi
  8037d2:	5d                   	pop    %ebp
  8037d3:	c3                   	ret    
  8037d4:	3b 04 24             	cmp    (%esp),%eax
  8037d7:	72 06                	jb     8037df <__umoddi3+0x113>
  8037d9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8037dd:	77 0f                	ja     8037ee <__umoddi3+0x122>
  8037df:	89 f2                	mov    %esi,%edx
  8037e1:	29 f9                	sub    %edi,%ecx
  8037e3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8037e7:	89 14 24             	mov    %edx,(%esp)
  8037ea:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8037ee:	8b 44 24 04          	mov    0x4(%esp),%eax
  8037f2:	8b 14 24             	mov    (%esp),%edx
  8037f5:	83 c4 1c             	add    $0x1c,%esp
  8037f8:	5b                   	pop    %ebx
  8037f9:	5e                   	pop    %esi
  8037fa:	5f                   	pop    %edi
  8037fb:	5d                   	pop    %ebp
  8037fc:	c3                   	ret    
  8037fd:	8d 76 00             	lea    0x0(%esi),%esi
  803800:	2b 04 24             	sub    (%esp),%eax
  803803:	19 fa                	sbb    %edi,%edx
  803805:	89 d1                	mov    %edx,%ecx
  803807:	89 c6                	mov    %eax,%esi
  803809:	e9 71 ff ff ff       	jmp    80377f <__umoddi3+0xb3>
  80380e:	66 90                	xchg   %ax,%ax
  803810:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803814:	72 ea                	jb     803800 <__umoddi3+0x134>
  803816:	89 d9                	mov    %ebx,%ecx
  803818:	e9 62 ff ff ff       	jmp    80377f <__umoddi3+0xb3>
