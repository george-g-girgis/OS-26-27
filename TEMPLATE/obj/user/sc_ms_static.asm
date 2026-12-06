
obj/user/sc_ms_static:     file format elf32-i386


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
  800031:	e8 db 06 00 00       	call   800711 <libmain>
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
  80004b:	e8 5f 1b 00 00       	call   801baf <sys_lock_cons>

		cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 20 23 80 00       	push   $0x802320
  800058:	e8 fe 0b 00 00       	call   800c5b <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 22 23 80 00       	push   $0x802322
  800068:	e8 ee 0b 00 00       	call   800c5b <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 38 23 80 00       	push   $0x802338
  800078:	e8 de 0b 00 00       	call   800c5b <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 22 23 80 00       	push   $0x802322
  800088:	e8 ce 0b 00 00       	call   800c5b <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 20 23 80 00       	push   $0x802320
  800098:	e8 be 0b 00 00       	call   800c5b <cprintf>
  80009d:	83 c4 10             	add    $0x10,%esp
		int NumOfElements = 50000;
  8000a0:	c7 45 ec 50 c3 00 00 	movl   $0xc350,-0x14(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  8000a7:	83 ec 08             	sub    $0x8,%esp
  8000aa:	ff 75 ec             	pushl  -0x14(%ebp)
  8000ad:	68 50 23 80 00       	push   $0x802350
  8000b2:	e8 a4 0b 00 00       	call   800c5b <cprintf>
  8000b7:	83 c4 10             	add    $0x10,%esp

		cprintf("Chose the initialization method:\n") ;
  8000ba:	83 ec 0c             	sub    $0xc,%esp
  8000bd:	68 74 23 80 00       	push   $0x802374
  8000c2:	e8 94 0b 00 00       	call   800c5b <cprintf>
  8000c7:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000ca:	83 ec 0c             	sub    $0xc,%esp
  8000cd:	68 96 23 80 00       	push   $0x802396
  8000d2:	e8 84 0b 00 00       	call   800c5b <cprintf>
  8000d7:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000da:	83 ec 0c             	sub    $0xc,%esp
  8000dd:	68 a4 23 80 00       	push   $0x8023a4
  8000e2:	e8 74 0b 00 00       	call   800c5b <cprintf>
  8000e7:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000ea:	83 ec 0c             	sub    $0xc,%esp
  8000ed:	68 b3 23 80 00       	push   $0x8023b3
  8000f2:	e8 64 0b 00 00       	call   800c5b <cprintf>
  8000f7:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000fa:	83 ec 0c             	sub    $0xc,%esp
  8000fd:	68 c3 23 80 00       	push   $0x8023c3
  800102:	e8 54 0b 00 00       	call   800c5b <cprintf>
  800107:	83 c4 10             	add    $0x10,%esp
			Chose = 'c' ;
  80010a:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
			cputchar(Chose);
  80010e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800112:	83 ec 0c             	sub    $0xc,%esp
  800115:	50                   	push   %eax
  800116:	e8 b4 05 00 00       	call   8006cf <cputchar>
  80011b:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  80011e:	83 ec 0c             	sub    $0xc,%esp
  800121:	6a 0a                	push   $0xa
  800123:	e8 a7 05 00 00       	call   8006cf <cputchar>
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
  80013d:	e8 87 1a 00 00       	call   801bc9 <sys_unlock_cons>

		//int *Elements = malloc(sizeof(int) * NumOfElements) ;
		int *Elements = __Elements;
  800142:	c7 45 e8 40 c1 50 04 	movl   $0x450c140,-0x18(%ebp)
		int  i ;
		switch (Chose)
  800149:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80014d:	83 f8 62             	cmp    $0x62,%eax
  800150:	74 1d                	je     80016f <_main+0x137>
  800152:	83 f8 63             	cmp    $0x63,%eax
  800155:	74 2b                	je     800182 <_main+0x14a>
  800157:	83 f8 61             	cmp    $0x61,%eax
  80015a:	75 39                	jne    800195 <_main+0x15d>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  80015c:	83 ec 08             	sub    $0x8,%esp
  80015f:	ff 75 ec             	pushl  -0x14(%ebp)
  800162:	ff 75 e8             	pushl  -0x18(%ebp)
  800165:	e8 e7 01 00 00       	call   800351 <InitializeAscending>
  80016a:	83 c4 10             	add    $0x10,%esp
			break ;
  80016d:	eb 37                	jmp    8001a6 <_main+0x16e>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  80016f:	83 ec 08             	sub    $0x8,%esp
  800172:	ff 75 ec             	pushl  -0x14(%ebp)
  800175:	ff 75 e8             	pushl  -0x18(%ebp)
  800178:	e8 05 02 00 00       	call   800382 <InitializeIdentical>
  80017d:	83 c4 10             	add    $0x10,%esp
			break ;
  800180:	eb 24                	jmp    8001a6 <_main+0x16e>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  800182:	83 ec 08             	sub    $0x8,%esp
  800185:	ff 75 ec             	pushl  -0x14(%ebp)
  800188:	ff 75 e8             	pushl  -0x18(%ebp)
  80018b:	e8 27 02 00 00       	call   8003b7 <InitializeSemiRandom>
  800190:	83 c4 10             	add    $0x10,%esp
			break ;
  800193:	eb 11                	jmp    8001a6 <_main+0x16e>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  800195:	83 ec 08             	sub    $0x8,%esp
  800198:	ff 75 ec             	pushl  -0x14(%ebp)
  80019b:	ff 75 e8             	pushl  -0x18(%ebp)
  80019e:	e8 14 02 00 00       	call   8003b7 <InitializeSemiRandom>
  8001a3:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  8001a6:	83 ec 04             	sub    $0x4,%esp
  8001a9:	ff 75 ec             	pushl  -0x14(%ebp)
  8001ac:	6a 01                	push   $0x1
  8001ae:	ff 75 e8             	pushl  -0x18(%ebp)
  8001b1:	e8 e0 02 00 00       	call   800496 <MSort>
  8001b6:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001b9:	e8 f1 19 00 00       	call   801baf <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001be:	83 ec 0c             	sub    $0xc,%esp
  8001c1:	68 cc 23 80 00       	push   $0x8023cc
  8001c6:	e8 90 0a 00 00       	call   800c5b <cprintf>
  8001cb:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001ce:	e8 f6 19 00 00       	call   801bc9 <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001d3:	83 ec 08             	sub    $0x8,%esp
  8001d6:	ff 75 ec             	pushl  -0x14(%ebp)
  8001d9:	ff 75 e8             	pushl  -0x18(%ebp)
  8001dc:	e8 c6 00 00 00       	call   8002a7 <CheckSorted>
  8001e1:	83 c4 10             	add    $0x10,%esp
  8001e4:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001e7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8001eb:	75 14                	jne    800201 <_main+0x1c9>
  8001ed:	83 ec 04             	sub    $0x4,%esp
  8001f0:	68 00 24 80 00       	push   $0x802400
  8001f5:	6a 51                	push   $0x51
  8001f7:	68 22 24 80 00       	push   $0x802422
  8001fc:	e8 8c 07 00 00       	call   80098d <_panic>
		else
		{
			sys_lock_cons();
  800201:	e8 a9 19 00 00       	call   801baf <sys_lock_cons>
			cprintf("===============================================\n") ;
  800206:	83 ec 0c             	sub    $0xc,%esp
  800209:	68 38 24 80 00       	push   $0x802438
  80020e:	e8 48 0a 00 00       	call   800c5b <cprintf>
  800213:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  800216:	83 ec 0c             	sub    $0xc,%esp
  800219:	68 6c 24 80 00       	push   $0x80246c
  80021e:	e8 38 0a 00 00       	call   800c5b <cprintf>
  800223:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  800226:	83 ec 0c             	sub    $0xc,%esp
  800229:	68 a0 24 80 00       	push   $0x8024a0
  80022e:	e8 28 0a 00 00       	call   800c5b <cprintf>
  800233:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  800236:	e8 8e 19 00 00       	call   801bc9 <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  80023b:	e8 6f 19 00 00       	call   801baf <sys_lock_cons>
		Chose = 0 ;
  800240:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
		while (Chose != 'y' && Chose != 'n')
  800244:	eb 3e                	jmp    800284 <_main+0x24c>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  800246:	83 ec 0c             	sub    $0xc,%esp
  800249:	68 d2 24 80 00       	push   $0x8024d2
  80024e:	e8 08 0a 00 00       	call   800c5b <cprintf>
  800253:	83 c4 10             	add    $0x10,%esp
			Chose = 'n' ;
  800256:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
			cputchar(Chose);
  80025a:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80025e:	83 ec 0c             	sub    $0xc,%esp
  800261:	50                   	push   %eax
  800262:	e8 68 04 00 00       	call   8006cf <cputchar>
  800267:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  80026a:	83 ec 0c             	sub    $0xc,%esp
  80026d:	6a 0a                	push   $0xa
  80026f:	e8 5b 04 00 00       	call   8006cf <cputchar>
  800274:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800277:	83 ec 0c             	sub    $0xc,%esp
  80027a:	6a 0a                	push   $0xa
  80027c:	e8 4e 04 00 00       	call   8006cf <cputchar>
  800281:	83 c4 10             	add    $0x10,%esp

		//free(Elements) ;

		sys_lock_cons();
		Chose = 0 ;
		while (Chose != 'y' && Chose != 'n')
  800284:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  800288:	74 06                	je     800290 <_main+0x258>
  80028a:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  80028e:	75 b6                	jne    800246 <_main+0x20e>
			Chose = 'n' ;
			cputchar(Chose);
			cputchar('\n');
			cputchar('\n');
		}
		sys_unlock_cons();
  800290:	e8 34 19 00 00       	call   801bc9 <sys_unlock_cons>

	} while (Chose == 'y');
  800295:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  800299:	0f 84 a9 fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  80029f:	e8 8b 1c 00 00       	call   801f2f <inctst>

}
  8002a4:	90                   	nop
  8002a5:	c9                   	leave  
  8002a6:	c3                   	ret    

008002a7 <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8002a7:	55                   	push   %ebp
  8002a8:	89 e5                	mov    %esp,%ebp
  8002aa:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8002ad:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002b4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8002bb:	eb 33                	jmp    8002f0 <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8002bd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002c0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8002ca:	01 d0                	add    %edx,%eax
  8002cc:	8b 10                	mov    (%eax),%edx
  8002ce:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002d1:	40                   	inc    %eax
  8002d2:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8002dc:	01 c8                	add    %ecx,%eax
  8002de:	8b 00                	mov    (%eax),%eax
  8002e0:	39 c2                	cmp    %eax,%edx
  8002e2:	7e 09                	jle    8002ed <CheckSorted+0x46>
		{
			Sorted = 0 ;
  8002e4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  8002eb:	eb 0c                	jmp    8002f9 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002ed:	ff 45 f8             	incl   -0x8(%ebp)
  8002f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f3:	48                   	dec    %eax
  8002f4:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8002f7:	7f c4                	jg     8002bd <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  8002f9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8002fc:	c9                   	leave  
  8002fd:	c3                   	ret    

008002fe <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  8002fe:	55                   	push   %ebp
  8002ff:	89 e5                	mov    %esp,%ebp
  800301:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800304:	8b 45 0c             	mov    0xc(%ebp),%eax
  800307:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80030e:	8b 45 08             	mov    0x8(%ebp),%eax
  800311:	01 d0                	add    %edx,%eax
  800313:	8b 00                	mov    (%eax),%eax
  800315:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800318:	8b 45 0c             	mov    0xc(%ebp),%eax
  80031b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800322:	8b 45 08             	mov    0x8(%ebp),%eax
  800325:	01 c2                	add    %eax,%edx
  800327:	8b 45 10             	mov    0x10(%ebp),%eax
  80032a:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800331:	8b 45 08             	mov    0x8(%ebp),%eax
  800334:	01 c8                	add    %ecx,%eax
  800336:	8b 00                	mov    (%eax),%eax
  800338:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  80033a:	8b 45 10             	mov    0x10(%ebp),%eax
  80033d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800344:	8b 45 08             	mov    0x8(%ebp),%eax
  800347:	01 c2                	add    %eax,%edx
  800349:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80034c:	89 02                	mov    %eax,(%edx)
}
  80034e:	90                   	nop
  80034f:	c9                   	leave  
  800350:	c3                   	ret    

00800351 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  800351:	55                   	push   %ebp
  800352:	89 e5                	mov    %esp,%ebp
  800354:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800357:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80035e:	eb 17                	jmp    800377 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  800360:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800363:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80036a:	8b 45 08             	mov    0x8(%ebp),%eax
  80036d:	01 c2                	add    %eax,%edx
  80036f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800372:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800374:	ff 45 fc             	incl   -0x4(%ebp)
  800377:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80037a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80037d:	7c e1                	jl     800360 <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  80037f:	90                   	nop
  800380:	c9                   	leave  
  800381:	c3                   	ret    

00800382 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  800382:	55                   	push   %ebp
  800383:	89 e5                	mov    %esp,%ebp
  800385:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800388:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80038f:	eb 1b                	jmp    8003ac <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  800391:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800394:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80039b:	8b 45 08             	mov    0x8(%ebp),%eax
  80039e:	01 c2                	add    %eax,%edx
  8003a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003a3:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8003a6:	48                   	dec    %eax
  8003a7:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003a9:	ff 45 fc             	incl   -0x4(%ebp)
  8003ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003af:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8003b2:	7c dd                	jl     800391 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8003b4:	90                   	nop
  8003b5:	c9                   	leave  
  8003b6:	c3                   	ret    

008003b7 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8003b7:	55                   	push   %ebp
  8003b8:	89 e5                	mov    %esp,%ebp
  8003ba:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8003bd:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003c0:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8003c5:	f7 e9                	imul   %ecx
  8003c7:	c1 f9 1f             	sar    $0x1f,%ecx
  8003ca:	89 d0                	mov    %edx,%eax
  8003cc:	29 c8                	sub    %ecx,%eax
  8003ce:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8003d1:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8003d5:	75 07                	jne    8003de <InitializeSemiRandom+0x27>
			Repetition = 3;
  8003d7:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8003de:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003e5:	eb 1e                	jmp    800405 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  8003e7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003ea:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8003f4:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8003f7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003fa:	99                   	cltd   
  8003fb:	f7 7d f8             	idivl  -0x8(%ebp)
  8003fe:	89 d0                	mov    %edx,%eax
  800400:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
			Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800402:	ff 45 fc             	incl   -0x4(%ebp)
  800405:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800408:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80040b:	7c da                	jl     8003e7 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  80040d:	90                   	nop
  80040e:	c9                   	leave  
  80040f:	c3                   	ret    

00800410 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800410:	55                   	push   %ebp
  800411:	89 e5                	mov    %esp,%ebp
  800413:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800416:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80041d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800424:	eb 42                	jmp    800468 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800426:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800429:	99                   	cltd   
  80042a:	f7 7d f0             	idivl  -0x10(%ebp)
  80042d:	89 d0                	mov    %edx,%eax
  80042f:	85 c0                	test   %eax,%eax
  800431:	75 10                	jne    800443 <PrintElements+0x33>
			cprintf("\n");
  800433:	83 ec 0c             	sub    $0xc,%esp
  800436:	68 20 23 80 00       	push   $0x802320
  80043b:	e8 1b 08 00 00       	call   800c5b <cprintf>
  800440:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800443:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800446:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80044d:	8b 45 08             	mov    0x8(%ebp),%eax
  800450:	01 d0                	add    %edx,%eax
  800452:	8b 00                	mov    (%eax),%eax
  800454:	83 ec 08             	sub    $0x8,%esp
  800457:	50                   	push   %eax
  800458:	68 f0 24 80 00       	push   $0x8024f0
  80045d:	e8 f9 07 00 00       	call   800c5b <cprintf>
  800462:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800465:	ff 45 f4             	incl   -0xc(%ebp)
  800468:	8b 45 0c             	mov    0xc(%ebp),%eax
  80046b:	48                   	dec    %eax
  80046c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80046f:	7f b5                	jg     800426 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800471:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800474:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80047b:	8b 45 08             	mov    0x8(%ebp),%eax
  80047e:	01 d0                	add    %edx,%eax
  800480:	8b 00                	mov    (%eax),%eax
  800482:	83 ec 08             	sub    $0x8,%esp
  800485:	50                   	push   %eax
  800486:	68 f5 24 80 00       	push   $0x8024f5
  80048b:	e8 cb 07 00 00       	call   800c5b <cprintf>
  800490:	83 c4 10             	add    $0x10,%esp

}
  800493:	90                   	nop
  800494:	c9                   	leave  
  800495:	c3                   	ret    

00800496 <MSort>:


void MSort(int* A, int p, int r)
{
  800496:	55                   	push   %ebp
  800497:	89 e5                	mov    %esp,%ebp
  800499:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  80049c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80049f:	3b 45 10             	cmp    0x10(%ebp),%eax
  8004a2:	7d 54                	jge    8004f8 <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  8004a4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004a7:	8b 45 10             	mov    0x10(%ebp),%eax
  8004aa:	01 d0                	add    %edx,%eax
  8004ac:	89 c2                	mov    %eax,%edx
  8004ae:	c1 ea 1f             	shr    $0x1f,%edx
  8004b1:	01 d0                	add    %edx,%eax
  8004b3:	d1 f8                	sar    %eax
  8004b5:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  8004b8:	83 ec 04             	sub    $0x4,%esp
  8004bb:	ff 75 f4             	pushl  -0xc(%ebp)
  8004be:	ff 75 0c             	pushl  0xc(%ebp)
  8004c1:	ff 75 08             	pushl  0x8(%ebp)
  8004c4:	e8 cd ff ff ff       	call   800496 <MSort>
  8004c9:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  8004cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004cf:	40                   	inc    %eax
  8004d0:	83 ec 04             	sub    $0x4,%esp
  8004d3:	ff 75 10             	pushl  0x10(%ebp)
  8004d6:	50                   	push   %eax
  8004d7:	ff 75 08             	pushl  0x8(%ebp)
  8004da:	e8 b7 ff ff ff       	call   800496 <MSort>
  8004df:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  8004e2:	ff 75 10             	pushl  0x10(%ebp)
  8004e5:	ff 75 f4             	pushl  -0xc(%ebp)
  8004e8:	ff 75 0c             	pushl  0xc(%ebp)
  8004eb:	ff 75 08             	pushl  0x8(%ebp)
  8004ee:	e8 08 00 00 00       	call   8004fb <Merge>
  8004f3:	83 c4 10             	add    $0x10,%esp
  8004f6:	eb 01                	jmp    8004f9 <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  8004f8:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  8004f9:	c9                   	leave  
  8004fa:	c3                   	ret    

008004fb <Merge>:

void Merge(int* A, int p, int q, int r)
{
  8004fb:	55                   	push   %ebp
  8004fc:	89 e5                	mov    %esp,%ebp
  8004fe:	83 ec 30             	sub    $0x30,%esp
	int leftCapacity = q - p + 1;
  800501:	8b 45 10             	mov    0x10(%ebp),%eax
  800504:	2b 45 0c             	sub    0xc(%ebp),%eax
  800507:	40                   	inc    %eax
  800508:	89 45 e8             	mov    %eax,-0x18(%ebp)

	int rightCapacity = r - q;
  80050b:	8b 45 14             	mov    0x14(%ebp),%eax
  80050e:	2b 45 10             	sub    0x10(%ebp),%eax
  800511:	89 45 e4             	mov    %eax,-0x1c(%ebp)

	int leftIndex = 0;
  800514:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)

	int rightIndex = 0;
  80051b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	//int* Left = malloc(sizeof(int) * leftCapacity);
	int* Left = __Left ;
  800522:	c7 45 e0 40 30 80 00 	movl   $0x803040,-0x20(%ebp)
	int* Right = __Right;
  800529:	c7 45 dc 40 51 21 08 	movl   $0x8215140,-0x24(%ebp)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  800530:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800537:	eb 2f                	jmp    800568 <Merge+0x6d>
	{
		Left[i] = A[p + i - 1];
  800539:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80053c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800543:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800546:	01 c2                	add    %eax,%edx
  800548:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80054b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80054e:	01 c8                	add    %ecx,%eax
  800550:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800555:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80055c:	8b 45 08             	mov    0x8(%ebp),%eax
  80055f:	01 c8                	add    %ecx,%eax
  800561:	8b 00                	mov    (%eax),%eax
  800563:	89 02                	mov    %eax,(%edx)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  800565:	ff 45 f4             	incl   -0xc(%ebp)
  800568:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80056b:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80056e:	7c c9                	jl     800539 <Merge+0x3e>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  800570:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800577:	eb 2a                	jmp    8005a3 <Merge+0xa8>
	{
		Right[j] = A[q + j];
  800579:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80057c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800583:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800586:	01 c2                	add    %eax,%edx
  800588:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80058b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80058e:	01 c8                	add    %ecx,%eax
  800590:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800597:	8b 45 08             	mov    0x8(%ebp),%eax
  80059a:	01 c8                	add    %ecx,%eax
  80059c:	8b 00                	mov    (%eax),%eax
  80059e:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005a0:	ff 45 f0             	incl   -0x10(%ebp)
  8005a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005a6:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005a9:	7c ce                	jl     800579 <Merge+0x7e>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8005ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ae:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8005b1:	e9 0a 01 00 00       	jmp    8006c0 <Merge+0x1c5>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  8005b6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8005b9:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8005bc:	0f 8d 95 00 00 00    	jge    800657 <Merge+0x15c>
  8005c2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8005c5:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005c8:	0f 8d 89 00 00 00    	jge    800657 <Merge+0x15c>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  8005ce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8005d1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005d8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005db:	01 d0                	add    %edx,%eax
  8005dd:	8b 10                	mov    (%eax),%edx
  8005df:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8005e2:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005e9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8005ec:	01 c8                	add    %ecx,%eax
  8005ee:	8b 00                	mov    (%eax),%eax
  8005f0:	39 c2                	cmp    %eax,%edx
  8005f2:	7d 33                	jge    800627 <Merge+0x12c>
			{
				A[k - 1] = Left[leftIndex++];
  8005f4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8005f7:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8005fc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800603:	8b 45 08             	mov    0x8(%ebp),%eax
  800606:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800609:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80060c:	8d 50 01             	lea    0x1(%eax),%edx
  80060f:	89 55 fc             	mov    %edx,-0x4(%ebp)
  800612:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800619:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80061c:	01 d0                	add    %edx,%eax
  80061e:	8b 00                	mov    (%eax),%eax
  800620:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800622:	e9 96 00 00 00       	jmp    8006bd <Merge+0x1c2>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  800627:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80062a:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80062f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800636:	8b 45 08             	mov    0x8(%ebp),%eax
  800639:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80063c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80063f:	8d 50 01             	lea    0x1(%eax),%edx
  800642:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800645:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80064c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80064f:	01 d0                	add    %edx,%eax
  800651:	8b 00                	mov    (%eax),%eax
  800653:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800655:	eb 66                	jmp    8006bd <Merge+0x1c2>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  800657:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80065a:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80065d:	7d 30                	jge    80068f <Merge+0x194>
		{
			A[k - 1] = Left[leftIndex++];
  80065f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800662:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800667:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80066e:	8b 45 08             	mov    0x8(%ebp),%eax
  800671:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800674:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800677:	8d 50 01             	lea    0x1(%eax),%edx
  80067a:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80067d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800684:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800687:	01 d0                	add    %edx,%eax
  800689:	8b 00                	mov    (%eax),%eax
  80068b:	89 01                	mov    %eax,(%ecx)
  80068d:	eb 2e                	jmp    8006bd <Merge+0x1c2>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  80068f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800692:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800697:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80069e:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a1:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006a4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8006a7:	8d 50 01             	lea    0x1(%eax),%edx
  8006aa:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8006ad:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006b4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8006b7:	01 d0                	add    %edx,%eax
  8006b9:	8b 00                	mov    (%eax),%eax
  8006bb:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8006bd:	ff 45 ec             	incl   -0x14(%ebp)
  8006c0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8006c3:	3b 45 14             	cmp    0x14(%ebp),%eax
  8006c6:	0f 8e ea fe ff ff    	jle    8005b6 <Merge+0xbb>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

}
  8006cc:	90                   	nop
  8006cd:	c9                   	leave  
  8006ce:	c3                   	ret    

008006cf <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8006cf:	55                   	push   %ebp
  8006d0:	89 e5                	mov    %esp,%ebp
  8006d2:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8006d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8006d8:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8006db:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8006df:	83 ec 0c             	sub    $0xc,%esp
  8006e2:	50                   	push   %eax
  8006e3:	e8 0f 16 00 00       	call   801cf7 <sys_cputc>
  8006e8:	83 c4 10             	add    $0x10,%esp
}
  8006eb:	90                   	nop
  8006ec:	c9                   	leave  
  8006ed:	c3                   	ret    

008006ee <getchar>:


int
getchar(void)
{
  8006ee:	55                   	push   %ebp
  8006ef:	89 e5                	mov    %esp,%ebp
  8006f1:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8006f4:	e8 9d 14 00 00       	call   801b96 <sys_cgetc>
  8006f9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8006fc:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800700:	74 f2                	je     8006f4 <getchar+0x6>
	return c;
  800702:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800705:	c9                   	leave  
  800706:	c3                   	ret    

00800707 <iscons>:

int iscons(int fdnum)
{
  800707:	55                   	push   %ebp
  800708:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  80070a:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80070f:	5d                   	pop    %ebp
  800710:	c3                   	ret    

00800711 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800711:	55                   	push   %ebp
  800712:	89 e5                	mov    %esp,%ebp
  800714:	57                   	push   %edi
  800715:	56                   	push   %esi
  800716:	53                   	push   %ebx
  800717:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80071d:	e8 05 17 00 00       	call   801e27 <sys_getenvindex>
  800722:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800725:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800728:	89 d0                	mov    %edx,%eax
  80072a:	c1 e0 03             	shl    $0x3,%eax
  80072d:	01 d0                	add    %edx,%eax
  80072f:	c1 e0 05             	shl    $0x5,%eax
  800732:	01 d0                	add    %edx,%eax
  800734:	c1 e0 04             	shl    $0x4,%eax
  800737:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80073c:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800741:	a1 20 30 80 00       	mov    0x803020,%eax
  800746:	8a 40 10             	mov    0x10(%eax),%al
  800749:	84 c0                	test   %al,%al
  80074b:	74 0d                	je     80075a <libmain+0x49>
		binaryname = myEnv->prog_name;
  80074d:	a1 20 30 80 00       	mov    0x803020,%eax
  800752:	83 c0 10             	add    $0x10,%eax
  800755:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80075a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80075e:	7e 0a                	jle    80076a <libmain+0x59>
		binaryname = argv[0];
  800760:	8b 45 0c             	mov    0xc(%ebp),%eax
  800763:	8b 00                	mov    (%eax),%eax
  800765:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  80076a:	83 ec 08             	sub    $0x8,%esp
  80076d:	ff 75 0c             	pushl  0xc(%ebp)
  800770:	ff 75 08             	pushl  0x8(%ebp)
  800773:	e8 c0 f8 ff ff       	call   800038 <_main>
  800778:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80077b:	a1 00 30 80 00       	mov    0x803000,%eax
  800780:	85 c0                	test   %eax,%eax
  800782:	0f 84 d3 01 00 00    	je     80095b <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800788:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80078e:	bb 77 26 80 00       	mov    $0x802677,%ebx
  800793:	ba 0e 00 00 00       	mov    $0xe,%edx
  800798:	89 c7                	mov    %eax,%edi
  80079a:	89 de                	mov    %ebx,%esi
  80079c:	89 d1                	mov    %edx,%ecx
  80079e:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8007a0:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8007a6:	b9 56 00 00 00       	mov    $0x56,%ecx
  8007ab:	b0 00                	mov    $0x0,%al
  8007ad:	89 d7                	mov    %edx,%edi
  8007af:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8007b1:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8007b8:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8007bb:	83 ec 08             	sub    $0x8,%esp
  8007be:	50                   	push   %eax
  8007bf:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007c5:	50                   	push   %eax
  8007c6:	e8 5c 18 00 00       	call   802027 <sys_utilities>
  8007cb:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8007ce:	e8 dc 13 00 00       	call   801baf <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8007d3:	83 ec 0c             	sub    $0xc,%esp
  8007d6:	68 14 25 80 00       	push   $0x802514
  8007db:	e8 7b 04 00 00       	call   800c5b <cprintf>
  8007e0:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8007e3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8007e6:	85 c0                	test   %eax,%eax
  8007e8:	74 58                	je     800842 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8007ea:	e8 56 18 00 00       	call   802045 <sys_get_optimal_num_faults>
  8007ef:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8007f2:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8007f8:	bb db 26 80 00       	mov    $0x8026db,%ebx
  8007fd:	ba 11 00 00 00       	mov    $0x11,%edx
  800802:	89 c7                	mov    %eax,%edi
  800804:	89 de                	mov    %ebx,%esi
  800806:	89 d1                	mov    %edx,%ecx
  800808:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80080a:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80080d:	b9 53 00 00 00       	mov    $0x53,%ecx
  800812:	b0 00                	mov    $0x0,%al
  800814:	89 d7                	mov    %edx,%edi
  800816:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800818:	83 ec 08             	sub    $0x8,%esp
  80081b:	ff 75 dc             	pushl  -0x24(%ebp)
  80081e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800824:	50                   	push   %eax
  800825:	e8 fd 17 00 00       	call   802027 <sys_utilities>
  80082a:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80082d:	83 ec 08             	sub    $0x8,%esp
  800830:	ff 75 dc             	pushl  -0x24(%ebp)
  800833:	68 3c 25 80 00       	push   $0x80253c
  800838:	e8 1e 04 00 00       	call   800c5b <cprintf>
  80083d:	83 c4 10             	add    $0x10,%esp
  800840:	eb 59                	jmp    80089b <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800842:	a1 20 30 80 00       	mov    0x803020,%eax
  800847:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  80084d:	a1 20 30 80 00       	mov    0x803020,%eax
  800852:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800858:	83 ec 04             	sub    $0x4,%esp
  80085b:	52                   	push   %edx
  80085c:	50                   	push   %eax
  80085d:	68 60 25 80 00       	push   $0x802560
  800862:	e8 f4 03 00 00       	call   800c5b <cprintf>
  800867:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80086a:	a1 20 30 80 00       	mov    0x803020,%eax
  80086f:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800875:	a1 20 30 80 00       	mov    0x803020,%eax
  80087a:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800880:	a1 20 30 80 00       	mov    0x803020,%eax
  800885:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80088b:	51                   	push   %ecx
  80088c:	52                   	push   %edx
  80088d:	50                   	push   %eax
  80088e:	68 8c 25 80 00       	push   $0x80258c
  800893:	e8 c3 03 00 00       	call   800c5b <cprintf>
  800898:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80089b:	a1 20 30 80 00       	mov    0x803020,%eax
  8008a0:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8008a6:	83 ec 08             	sub    $0x8,%esp
  8008a9:	50                   	push   %eax
  8008aa:	68 e9 25 80 00       	push   $0x8025e9
  8008af:	e8 a7 03 00 00       	call   800c5b <cprintf>
  8008b4:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8008b7:	83 ec 0c             	sub    $0xc,%esp
  8008ba:	68 02 26 80 00       	push   $0x802602
  8008bf:	e8 97 03 00 00       	call   800c5b <cprintf>
  8008c4:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8008c7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8008ce:	eb 28                	jmp    8008f8 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8008d0:	a1 20 30 80 00       	mov    0x803020,%eax
  8008d5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8008d8:	81 c2 74 04 00 00    	add    $0x474,%edx
  8008de:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8008e1:	83 ec 04             	sub    $0x4,%esp
  8008e4:	50                   	push   %eax
  8008e5:	ff 75 e4             	pushl  -0x1c(%ebp)
  8008e8:	68 1e 26 80 00       	push   $0x80261e
  8008ed:	e8 69 03 00 00       	call   800c5b <cprintf>
  8008f2:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8008f5:	ff 45 e4             	incl   -0x1c(%ebp)
  8008f8:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8008fc:	7e d2                	jle    8008d0 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8008fe:	83 ec 0c             	sub    $0xc,%esp
  800901:	68 2d 26 80 00       	push   $0x80262d
  800906:	e8 50 03 00 00       	call   800c5b <cprintf>
  80090b:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80090e:	a1 20 30 80 00       	mov    0x803020,%eax
  800913:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800919:	83 ec 08             	sub    $0x8,%esp
  80091c:	50                   	push   %eax
  80091d:	68 34 26 80 00       	push   $0x802634
  800922:	e8 34 03 00 00       	call   800c5b <cprintf>
  800927:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80092a:	a1 20 30 80 00       	mov    0x803020,%eax
  80092f:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800935:	83 ec 08             	sub    $0x8,%esp
  800938:	50                   	push   %eax
  800939:	68 54 26 80 00       	push   $0x802654
  80093e:	e8 18 03 00 00       	call   800c5b <cprintf>
  800943:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800946:	83 ec 0c             	sub    $0xc,%esp
  800949:	68 14 25 80 00       	push   $0x802514
  80094e:	e8 08 03 00 00       	call   800c5b <cprintf>
  800953:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800956:	e8 6e 12 00 00       	call   801bc9 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80095b:	e8 1f 00 00 00       	call   80097f <exit>
}
  800960:	90                   	nop
  800961:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800964:	5b                   	pop    %ebx
  800965:	5e                   	pop    %esi
  800966:	5f                   	pop    %edi
  800967:	5d                   	pop    %ebp
  800968:	c3                   	ret    

00800969 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800969:	55                   	push   %ebp
  80096a:	89 e5                	mov    %esp,%ebp
  80096c:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80096f:	83 ec 0c             	sub    $0xc,%esp
  800972:	6a 00                	push   $0x0
  800974:	e8 7a 14 00 00       	call   801df3 <sys_destroy_env>
  800979:	83 c4 10             	add    $0x10,%esp
}
  80097c:	90                   	nop
  80097d:	c9                   	leave  
  80097e:	c3                   	ret    

0080097f <exit>:

void
exit(void)
{
  80097f:	55                   	push   %ebp
  800980:	89 e5                	mov    %esp,%ebp
  800982:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800985:	e8 cf 14 00 00       	call   801e59 <sys_exit_env>
}
  80098a:	90                   	nop
  80098b:	c9                   	leave  
  80098c:	c3                   	ret    

0080098d <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80098d:	55                   	push   %ebp
  80098e:	89 e5                	mov    %esp,%ebp
  800990:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800993:	8d 45 10             	lea    0x10(%ebp),%eax
  800996:	83 c0 04             	add    $0x4,%eax
  800999:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80099c:	a1 44 e1 f1 0b       	mov    0xbf1e144,%eax
  8009a1:	85 c0                	test   %eax,%eax
  8009a3:	74 16                	je     8009bb <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009a5:	a1 44 e1 f1 0b       	mov    0xbf1e144,%eax
  8009aa:	83 ec 08             	sub    $0x8,%esp
  8009ad:	50                   	push   %eax
  8009ae:	68 40 27 80 00       	push   $0x802740
  8009b3:	e8 a3 02 00 00       	call   800c5b <cprintf>
  8009b8:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009bb:	a1 04 30 80 00       	mov    0x803004,%eax
  8009c0:	83 ec 0c             	sub    $0xc,%esp
  8009c3:	ff 75 0c             	pushl  0xc(%ebp)
  8009c6:	ff 75 08             	pushl  0x8(%ebp)
  8009c9:	50                   	push   %eax
  8009ca:	68 48 27 80 00       	push   $0x802748
  8009cf:	6a 74                	push   $0x74
  8009d1:	e8 b2 02 00 00       	call   800c88 <cprintf_colored>
  8009d6:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8009d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8009dc:	83 ec 08             	sub    $0x8,%esp
  8009df:	ff 75 f4             	pushl  -0xc(%ebp)
  8009e2:	50                   	push   %eax
  8009e3:	e8 04 02 00 00       	call   800bec <vcprintf>
  8009e8:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8009eb:	83 ec 08             	sub    $0x8,%esp
  8009ee:	6a 00                	push   $0x0
  8009f0:	68 70 27 80 00       	push   $0x802770
  8009f5:	e8 f2 01 00 00       	call   800bec <vcprintf>
  8009fa:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8009fd:	e8 7d ff ff ff       	call   80097f <exit>

	// should not return here
	while (1) ;
  800a02:	eb fe                	jmp    800a02 <_panic+0x75>

00800a04 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a04:	55                   	push   %ebp
  800a05:	89 e5                	mov    %esp,%ebp
  800a07:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a0a:	a1 20 30 80 00       	mov    0x803020,%eax
  800a0f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a15:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a18:	39 c2                	cmp    %eax,%edx
  800a1a:	74 14                	je     800a30 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a1c:	83 ec 04             	sub    $0x4,%esp
  800a1f:	68 74 27 80 00       	push   $0x802774
  800a24:	6a 26                	push   $0x26
  800a26:	68 c0 27 80 00       	push   $0x8027c0
  800a2b:	e8 5d ff ff ff       	call   80098d <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a30:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a37:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a3e:	e9 c5 00 00 00       	jmp    800b08 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a43:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a46:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a50:	01 d0                	add    %edx,%eax
  800a52:	8b 00                	mov    (%eax),%eax
  800a54:	85 c0                	test   %eax,%eax
  800a56:	75 08                	jne    800a60 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800a58:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800a5b:	e9 a5 00 00 00       	jmp    800b05 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800a60:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a67:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800a6e:	eb 69                	jmp    800ad9 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800a70:	a1 20 30 80 00       	mov    0x803020,%eax
  800a75:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800a7b:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800a7e:	89 d0                	mov    %edx,%eax
  800a80:	01 c0                	add    %eax,%eax
  800a82:	01 d0                	add    %edx,%eax
  800a84:	c1 e0 03             	shl    $0x3,%eax
  800a87:	01 c8                	add    %ecx,%eax
  800a89:	8a 40 04             	mov    0x4(%eax),%al
  800a8c:	84 c0                	test   %al,%al
  800a8e:	75 46                	jne    800ad6 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800a90:	a1 20 30 80 00       	mov    0x803020,%eax
  800a95:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800a9b:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800a9e:	89 d0                	mov    %edx,%eax
  800aa0:	01 c0                	add    %eax,%eax
  800aa2:	01 d0                	add    %edx,%eax
  800aa4:	c1 e0 03             	shl    $0x3,%eax
  800aa7:	01 c8                	add    %ecx,%eax
  800aa9:	8b 00                	mov    (%eax),%eax
  800aab:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800aae:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800ab1:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800ab6:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800ab8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800abb:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800ac2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac5:	01 c8                	add    %ecx,%eax
  800ac7:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800ac9:	39 c2                	cmp    %eax,%edx
  800acb:	75 09                	jne    800ad6 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800acd:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800ad4:	eb 15                	jmp    800aeb <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ad6:	ff 45 e8             	incl   -0x18(%ebp)
  800ad9:	a1 20 30 80 00       	mov    0x803020,%eax
  800ade:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800ae4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800ae7:	39 c2                	cmp    %eax,%edx
  800ae9:	77 85                	ja     800a70 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800aeb:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800aef:	75 14                	jne    800b05 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800af1:	83 ec 04             	sub    $0x4,%esp
  800af4:	68 cc 27 80 00       	push   $0x8027cc
  800af9:	6a 3a                	push   $0x3a
  800afb:	68 c0 27 80 00       	push   $0x8027c0
  800b00:	e8 88 fe ff ff       	call   80098d <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b05:	ff 45 f0             	incl   -0x10(%ebp)
  800b08:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b0b:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b0e:	0f 8c 2f ff ff ff    	jl     800a43 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b14:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b1b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b22:	eb 26                	jmp    800b4a <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b24:	a1 20 30 80 00       	mov    0x803020,%eax
  800b29:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800b2f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b32:	89 d0                	mov    %edx,%eax
  800b34:	01 c0                	add    %eax,%eax
  800b36:	01 d0                	add    %edx,%eax
  800b38:	c1 e0 03             	shl    $0x3,%eax
  800b3b:	01 c8                	add    %ecx,%eax
  800b3d:	8a 40 04             	mov    0x4(%eax),%al
  800b40:	3c 01                	cmp    $0x1,%al
  800b42:	75 03                	jne    800b47 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b44:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b47:	ff 45 e0             	incl   -0x20(%ebp)
  800b4a:	a1 20 30 80 00       	mov    0x803020,%eax
  800b4f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b55:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b58:	39 c2                	cmp    %eax,%edx
  800b5a:	77 c8                	ja     800b24 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800b5c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b5f:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800b62:	74 14                	je     800b78 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800b64:	83 ec 04             	sub    $0x4,%esp
  800b67:	68 20 28 80 00       	push   $0x802820
  800b6c:	6a 44                	push   $0x44
  800b6e:	68 c0 27 80 00       	push   $0x8027c0
  800b73:	e8 15 fe ff ff       	call   80098d <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800b78:	90                   	nop
  800b79:	c9                   	leave  
  800b7a:	c3                   	ret    

00800b7b <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800b7b:	55                   	push   %ebp
  800b7c:	89 e5                	mov    %esp,%ebp
  800b7e:	53                   	push   %ebx
  800b7f:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800b82:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b85:	8b 00                	mov    (%eax),%eax
  800b87:	8d 48 01             	lea    0x1(%eax),%ecx
  800b8a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b8d:	89 0a                	mov    %ecx,(%edx)
  800b8f:	8b 55 08             	mov    0x8(%ebp),%edx
  800b92:	88 d1                	mov    %dl,%cl
  800b94:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b97:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800b9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b9e:	8b 00                	mov    (%eax),%eax
  800ba0:	3d ff 00 00 00       	cmp    $0xff,%eax
  800ba5:	75 30                	jne    800bd7 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800ba7:	8b 15 48 e1 f1 0b    	mov    0xbf1e148,%edx
  800bad:	a0 40 c0 50 04       	mov    0x450c040,%al
  800bb2:	0f b6 c0             	movzbl %al,%eax
  800bb5:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bb8:	8b 09                	mov    (%ecx),%ecx
  800bba:	89 cb                	mov    %ecx,%ebx
  800bbc:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bbf:	83 c1 08             	add    $0x8,%ecx
  800bc2:	52                   	push   %edx
  800bc3:	50                   	push   %eax
  800bc4:	53                   	push   %ebx
  800bc5:	51                   	push   %ecx
  800bc6:	e8 a0 0f 00 00       	call   801b6b <sys_cputs>
  800bcb:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800bce:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bd1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800bd7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bda:	8b 40 04             	mov    0x4(%eax),%eax
  800bdd:	8d 50 01             	lea    0x1(%eax),%edx
  800be0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800be3:	89 50 04             	mov    %edx,0x4(%eax)
}
  800be6:	90                   	nop
  800be7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800bea:	c9                   	leave  
  800beb:	c3                   	ret    

00800bec <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800bec:	55                   	push   %ebp
  800bed:	89 e5                	mov    %esp,%ebp
  800bef:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800bf5:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800bfc:	00 00 00 
	b.cnt = 0;
  800bff:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c06:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c09:	ff 75 0c             	pushl  0xc(%ebp)
  800c0c:	ff 75 08             	pushl  0x8(%ebp)
  800c0f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c15:	50                   	push   %eax
  800c16:	68 7b 0b 80 00       	push   $0x800b7b
  800c1b:	e8 5a 02 00 00       	call   800e7a <vprintfmt>
  800c20:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c23:	8b 15 48 e1 f1 0b    	mov    0xbf1e148,%edx
  800c29:	a0 40 c0 50 04       	mov    0x450c040,%al
  800c2e:	0f b6 c0             	movzbl %al,%eax
  800c31:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c37:	52                   	push   %edx
  800c38:	50                   	push   %eax
  800c39:	51                   	push   %ecx
  800c3a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c40:	83 c0 08             	add    $0x8,%eax
  800c43:	50                   	push   %eax
  800c44:	e8 22 0f 00 00       	call   801b6b <sys_cputs>
  800c49:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c4c:	c6 05 40 c0 50 04 00 	movb   $0x0,0x450c040
	return b.cnt;
  800c53:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800c59:	c9                   	leave  
  800c5a:	c3                   	ret    

00800c5b <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800c5b:	55                   	push   %ebp
  800c5c:	89 e5                	mov    %esp,%ebp
  800c5e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c61:	c6 05 40 c0 50 04 01 	movb   $0x1,0x450c040
	va_start(ap, fmt);
  800c68:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c6b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800c6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c71:	83 ec 08             	sub    $0x8,%esp
  800c74:	ff 75 f4             	pushl  -0xc(%ebp)
  800c77:	50                   	push   %eax
  800c78:	e8 6f ff ff ff       	call   800bec <vcprintf>
  800c7d:	83 c4 10             	add    $0x10,%esp
  800c80:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800c83:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800c86:	c9                   	leave  
  800c87:	c3                   	ret    

00800c88 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800c88:	55                   	push   %ebp
  800c89:	89 e5                	mov    %esp,%ebp
  800c8b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c8e:	c6 05 40 c0 50 04 01 	movb   $0x1,0x450c040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800c95:	8b 45 08             	mov    0x8(%ebp),%eax
  800c98:	c1 e0 08             	shl    $0x8,%eax
  800c9b:	a3 48 e1 f1 0b       	mov    %eax,0xbf1e148
	va_start(ap, fmt);
  800ca0:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ca3:	83 c0 04             	add    $0x4,%eax
  800ca6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800ca9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cac:	83 ec 08             	sub    $0x8,%esp
  800caf:	ff 75 f4             	pushl  -0xc(%ebp)
  800cb2:	50                   	push   %eax
  800cb3:	e8 34 ff ff ff       	call   800bec <vcprintf>
  800cb8:	83 c4 10             	add    $0x10,%esp
  800cbb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800cbe:	c7 05 48 e1 f1 0b 00 	movl   $0x700,0xbf1e148
  800cc5:	07 00 00 

	return cnt;
  800cc8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ccb:	c9                   	leave  
  800ccc:	c3                   	ret    

00800ccd <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800ccd:	55                   	push   %ebp
  800cce:	89 e5                	mov    %esp,%ebp
  800cd0:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800cd3:	e8 d7 0e 00 00       	call   801baf <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800cd8:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cdb:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800cde:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce1:	83 ec 08             	sub    $0x8,%esp
  800ce4:	ff 75 f4             	pushl  -0xc(%ebp)
  800ce7:	50                   	push   %eax
  800ce8:	e8 ff fe ff ff       	call   800bec <vcprintf>
  800ced:	83 c4 10             	add    $0x10,%esp
  800cf0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800cf3:	e8 d1 0e 00 00       	call   801bc9 <sys_unlock_cons>
	return cnt;
  800cf8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cfb:	c9                   	leave  
  800cfc:	c3                   	ret    

00800cfd <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800cfd:	55                   	push   %ebp
  800cfe:	89 e5                	mov    %esp,%ebp
  800d00:	53                   	push   %ebx
  800d01:	83 ec 14             	sub    $0x14,%esp
  800d04:	8b 45 10             	mov    0x10(%ebp),%eax
  800d07:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d0a:	8b 45 14             	mov    0x14(%ebp),%eax
  800d0d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d10:	8b 45 18             	mov    0x18(%ebp),%eax
  800d13:	ba 00 00 00 00       	mov    $0x0,%edx
  800d18:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d1b:	77 55                	ja     800d72 <printnum+0x75>
  800d1d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d20:	72 05                	jb     800d27 <printnum+0x2a>
  800d22:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d25:	77 4b                	ja     800d72 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d27:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d2a:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d2d:	8b 45 18             	mov    0x18(%ebp),%eax
  800d30:	ba 00 00 00 00       	mov    $0x0,%edx
  800d35:	52                   	push   %edx
  800d36:	50                   	push   %eax
  800d37:	ff 75 f4             	pushl  -0xc(%ebp)
  800d3a:	ff 75 f0             	pushl  -0x10(%ebp)
  800d3d:	e8 72 13 00 00       	call   8020b4 <__udivdi3>
  800d42:	83 c4 10             	add    $0x10,%esp
  800d45:	83 ec 04             	sub    $0x4,%esp
  800d48:	ff 75 20             	pushl  0x20(%ebp)
  800d4b:	53                   	push   %ebx
  800d4c:	ff 75 18             	pushl  0x18(%ebp)
  800d4f:	52                   	push   %edx
  800d50:	50                   	push   %eax
  800d51:	ff 75 0c             	pushl  0xc(%ebp)
  800d54:	ff 75 08             	pushl  0x8(%ebp)
  800d57:	e8 a1 ff ff ff       	call   800cfd <printnum>
  800d5c:	83 c4 20             	add    $0x20,%esp
  800d5f:	eb 1a                	jmp    800d7b <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800d61:	83 ec 08             	sub    $0x8,%esp
  800d64:	ff 75 0c             	pushl  0xc(%ebp)
  800d67:	ff 75 20             	pushl  0x20(%ebp)
  800d6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6d:	ff d0                	call   *%eax
  800d6f:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800d72:	ff 4d 1c             	decl   0x1c(%ebp)
  800d75:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800d79:	7f e6                	jg     800d61 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800d7b:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800d7e:	bb 00 00 00 00       	mov    $0x0,%ebx
  800d83:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d86:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d89:	53                   	push   %ebx
  800d8a:	51                   	push   %ecx
  800d8b:	52                   	push   %edx
  800d8c:	50                   	push   %eax
  800d8d:	e8 32 14 00 00       	call   8021c4 <__umoddi3>
  800d92:	83 c4 10             	add    $0x10,%esp
  800d95:	05 94 2a 80 00       	add    $0x802a94,%eax
  800d9a:	8a 00                	mov    (%eax),%al
  800d9c:	0f be c0             	movsbl %al,%eax
  800d9f:	83 ec 08             	sub    $0x8,%esp
  800da2:	ff 75 0c             	pushl  0xc(%ebp)
  800da5:	50                   	push   %eax
  800da6:	8b 45 08             	mov    0x8(%ebp),%eax
  800da9:	ff d0                	call   *%eax
  800dab:	83 c4 10             	add    $0x10,%esp
}
  800dae:	90                   	nop
  800daf:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800db2:	c9                   	leave  
  800db3:	c3                   	ret    

00800db4 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800db4:	55                   	push   %ebp
  800db5:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800db7:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800dbb:	7e 1c                	jle    800dd9 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800dbd:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc0:	8b 00                	mov    (%eax),%eax
  800dc2:	8d 50 08             	lea    0x8(%eax),%edx
  800dc5:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc8:	89 10                	mov    %edx,(%eax)
  800dca:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcd:	8b 00                	mov    (%eax),%eax
  800dcf:	83 e8 08             	sub    $0x8,%eax
  800dd2:	8b 50 04             	mov    0x4(%eax),%edx
  800dd5:	8b 00                	mov    (%eax),%eax
  800dd7:	eb 40                	jmp    800e19 <getuint+0x65>
	else if (lflag)
  800dd9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ddd:	74 1e                	je     800dfd <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800ddf:	8b 45 08             	mov    0x8(%ebp),%eax
  800de2:	8b 00                	mov    (%eax),%eax
  800de4:	8d 50 04             	lea    0x4(%eax),%edx
  800de7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dea:	89 10                	mov    %edx,(%eax)
  800dec:	8b 45 08             	mov    0x8(%ebp),%eax
  800def:	8b 00                	mov    (%eax),%eax
  800df1:	83 e8 04             	sub    $0x4,%eax
  800df4:	8b 00                	mov    (%eax),%eax
  800df6:	ba 00 00 00 00       	mov    $0x0,%edx
  800dfb:	eb 1c                	jmp    800e19 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800dfd:	8b 45 08             	mov    0x8(%ebp),%eax
  800e00:	8b 00                	mov    (%eax),%eax
  800e02:	8d 50 04             	lea    0x4(%eax),%edx
  800e05:	8b 45 08             	mov    0x8(%ebp),%eax
  800e08:	89 10                	mov    %edx,(%eax)
  800e0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0d:	8b 00                	mov    (%eax),%eax
  800e0f:	83 e8 04             	sub    $0x4,%eax
  800e12:	8b 00                	mov    (%eax),%eax
  800e14:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e19:	5d                   	pop    %ebp
  800e1a:	c3                   	ret    

00800e1b <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e1b:	55                   	push   %ebp
  800e1c:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e1e:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e22:	7e 1c                	jle    800e40 <getint+0x25>
		return va_arg(*ap, long long);
  800e24:	8b 45 08             	mov    0x8(%ebp),%eax
  800e27:	8b 00                	mov    (%eax),%eax
  800e29:	8d 50 08             	lea    0x8(%eax),%edx
  800e2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2f:	89 10                	mov    %edx,(%eax)
  800e31:	8b 45 08             	mov    0x8(%ebp),%eax
  800e34:	8b 00                	mov    (%eax),%eax
  800e36:	83 e8 08             	sub    $0x8,%eax
  800e39:	8b 50 04             	mov    0x4(%eax),%edx
  800e3c:	8b 00                	mov    (%eax),%eax
  800e3e:	eb 38                	jmp    800e78 <getint+0x5d>
	else if (lflag)
  800e40:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e44:	74 1a                	je     800e60 <getint+0x45>
		return va_arg(*ap, long);
  800e46:	8b 45 08             	mov    0x8(%ebp),%eax
  800e49:	8b 00                	mov    (%eax),%eax
  800e4b:	8d 50 04             	lea    0x4(%eax),%edx
  800e4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e51:	89 10                	mov    %edx,(%eax)
  800e53:	8b 45 08             	mov    0x8(%ebp),%eax
  800e56:	8b 00                	mov    (%eax),%eax
  800e58:	83 e8 04             	sub    $0x4,%eax
  800e5b:	8b 00                	mov    (%eax),%eax
  800e5d:	99                   	cltd   
  800e5e:	eb 18                	jmp    800e78 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800e60:	8b 45 08             	mov    0x8(%ebp),%eax
  800e63:	8b 00                	mov    (%eax),%eax
  800e65:	8d 50 04             	lea    0x4(%eax),%edx
  800e68:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6b:	89 10                	mov    %edx,(%eax)
  800e6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e70:	8b 00                	mov    (%eax),%eax
  800e72:	83 e8 04             	sub    $0x4,%eax
  800e75:	8b 00                	mov    (%eax),%eax
  800e77:	99                   	cltd   
}
  800e78:	5d                   	pop    %ebp
  800e79:	c3                   	ret    

00800e7a <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800e7a:	55                   	push   %ebp
  800e7b:	89 e5                	mov    %esp,%ebp
  800e7d:	56                   	push   %esi
  800e7e:	53                   	push   %ebx
  800e7f:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800e82:	eb 17                	jmp    800e9b <vprintfmt+0x21>
			if (ch == '\0')
  800e84:	85 db                	test   %ebx,%ebx
  800e86:	0f 84 c1 03 00 00    	je     80124d <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800e8c:	83 ec 08             	sub    $0x8,%esp
  800e8f:	ff 75 0c             	pushl  0xc(%ebp)
  800e92:	53                   	push   %ebx
  800e93:	8b 45 08             	mov    0x8(%ebp),%eax
  800e96:	ff d0                	call   *%eax
  800e98:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800e9b:	8b 45 10             	mov    0x10(%ebp),%eax
  800e9e:	8d 50 01             	lea    0x1(%eax),%edx
  800ea1:	89 55 10             	mov    %edx,0x10(%ebp)
  800ea4:	8a 00                	mov    (%eax),%al
  800ea6:	0f b6 d8             	movzbl %al,%ebx
  800ea9:	83 fb 25             	cmp    $0x25,%ebx
  800eac:	75 d6                	jne    800e84 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800eae:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800eb2:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800eb9:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800ec0:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800ec7:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800ece:	8b 45 10             	mov    0x10(%ebp),%eax
  800ed1:	8d 50 01             	lea    0x1(%eax),%edx
  800ed4:	89 55 10             	mov    %edx,0x10(%ebp)
  800ed7:	8a 00                	mov    (%eax),%al
  800ed9:	0f b6 d8             	movzbl %al,%ebx
  800edc:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800edf:	83 f8 5b             	cmp    $0x5b,%eax
  800ee2:	0f 87 3d 03 00 00    	ja     801225 <vprintfmt+0x3ab>
  800ee8:	8b 04 85 b8 2a 80 00 	mov    0x802ab8(,%eax,4),%eax
  800eef:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800ef1:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800ef5:	eb d7                	jmp    800ece <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800ef7:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800efb:	eb d1                	jmp    800ece <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800efd:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f04:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f07:	89 d0                	mov    %edx,%eax
  800f09:	c1 e0 02             	shl    $0x2,%eax
  800f0c:	01 d0                	add    %edx,%eax
  800f0e:	01 c0                	add    %eax,%eax
  800f10:	01 d8                	add    %ebx,%eax
  800f12:	83 e8 30             	sub    $0x30,%eax
  800f15:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f18:	8b 45 10             	mov    0x10(%ebp),%eax
  800f1b:	8a 00                	mov    (%eax),%al
  800f1d:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f20:	83 fb 2f             	cmp    $0x2f,%ebx
  800f23:	7e 3e                	jle    800f63 <vprintfmt+0xe9>
  800f25:	83 fb 39             	cmp    $0x39,%ebx
  800f28:	7f 39                	jg     800f63 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f2a:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f2d:	eb d5                	jmp    800f04 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f2f:	8b 45 14             	mov    0x14(%ebp),%eax
  800f32:	83 c0 04             	add    $0x4,%eax
  800f35:	89 45 14             	mov    %eax,0x14(%ebp)
  800f38:	8b 45 14             	mov    0x14(%ebp),%eax
  800f3b:	83 e8 04             	sub    $0x4,%eax
  800f3e:	8b 00                	mov    (%eax),%eax
  800f40:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f43:	eb 1f                	jmp    800f64 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f45:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f49:	79 83                	jns    800ece <vprintfmt+0x54>
				width = 0;
  800f4b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f52:	e9 77 ff ff ff       	jmp    800ece <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800f57:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800f5e:	e9 6b ff ff ff       	jmp    800ece <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800f63:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800f64:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f68:	0f 89 60 ff ff ff    	jns    800ece <vprintfmt+0x54>
				width = precision, precision = -1;
  800f6e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f71:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800f74:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800f7b:	e9 4e ff ff ff       	jmp    800ece <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800f80:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800f83:	e9 46 ff ff ff       	jmp    800ece <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800f88:	8b 45 14             	mov    0x14(%ebp),%eax
  800f8b:	83 c0 04             	add    $0x4,%eax
  800f8e:	89 45 14             	mov    %eax,0x14(%ebp)
  800f91:	8b 45 14             	mov    0x14(%ebp),%eax
  800f94:	83 e8 04             	sub    $0x4,%eax
  800f97:	8b 00                	mov    (%eax),%eax
  800f99:	83 ec 08             	sub    $0x8,%esp
  800f9c:	ff 75 0c             	pushl  0xc(%ebp)
  800f9f:	50                   	push   %eax
  800fa0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa3:	ff d0                	call   *%eax
  800fa5:	83 c4 10             	add    $0x10,%esp
			break;
  800fa8:	e9 9b 02 00 00       	jmp    801248 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800fad:	8b 45 14             	mov    0x14(%ebp),%eax
  800fb0:	83 c0 04             	add    $0x4,%eax
  800fb3:	89 45 14             	mov    %eax,0x14(%ebp)
  800fb6:	8b 45 14             	mov    0x14(%ebp),%eax
  800fb9:	83 e8 04             	sub    $0x4,%eax
  800fbc:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800fbe:	85 db                	test   %ebx,%ebx
  800fc0:	79 02                	jns    800fc4 <vprintfmt+0x14a>
				err = -err;
  800fc2:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800fc4:	83 fb 64             	cmp    $0x64,%ebx
  800fc7:	7f 0b                	jg     800fd4 <vprintfmt+0x15a>
  800fc9:	8b 34 9d 00 29 80 00 	mov    0x802900(,%ebx,4),%esi
  800fd0:	85 f6                	test   %esi,%esi
  800fd2:	75 19                	jne    800fed <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800fd4:	53                   	push   %ebx
  800fd5:	68 a5 2a 80 00       	push   $0x802aa5
  800fda:	ff 75 0c             	pushl  0xc(%ebp)
  800fdd:	ff 75 08             	pushl  0x8(%ebp)
  800fe0:	e8 70 02 00 00       	call   801255 <printfmt>
  800fe5:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800fe8:	e9 5b 02 00 00       	jmp    801248 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800fed:	56                   	push   %esi
  800fee:	68 ae 2a 80 00       	push   $0x802aae
  800ff3:	ff 75 0c             	pushl  0xc(%ebp)
  800ff6:	ff 75 08             	pushl  0x8(%ebp)
  800ff9:	e8 57 02 00 00       	call   801255 <printfmt>
  800ffe:	83 c4 10             	add    $0x10,%esp
			break;
  801001:	e9 42 02 00 00       	jmp    801248 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801006:	8b 45 14             	mov    0x14(%ebp),%eax
  801009:	83 c0 04             	add    $0x4,%eax
  80100c:	89 45 14             	mov    %eax,0x14(%ebp)
  80100f:	8b 45 14             	mov    0x14(%ebp),%eax
  801012:	83 e8 04             	sub    $0x4,%eax
  801015:	8b 30                	mov    (%eax),%esi
  801017:	85 f6                	test   %esi,%esi
  801019:	75 05                	jne    801020 <vprintfmt+0x1a6>
				p = "(null)";
  80101b:	be b1 2a 80 00       	mov    $0x802ab1,%esi
			if (width > 0 && padc != '-')
  801020:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801024:	7e 6d                	jle    801093 <vprintfmt+0x219>
  801026:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80102a:	74 67                	je     801093 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80102c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80102f:	83 ec 08             	sub    $0x8,%esp
  801032:	50                   	push   %eax
  801033:	56                   	push   %esi
  801034:	e8 1e 03 00 00       	call   801357 <strnlen>
  801039:	83 c4 10             	add    $0x10,%esp
  80103c:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80103f:	eb 16                	jmp    801057 <vprintfmt+0x1dd>
					putch(padc, putdat);
  801041:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801045:	83 ec 08             	sub    $0x8,%esp
  801048:	ff 75 0c             	pushl  0xc(%ebp)
  80104b:	50                   	push   %eax
  80104c:	8b 45 08             	mov    0x8(%ebp),%eax
  80104f:	ff d0                	call   *%eax
  801051:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801054:	ff 4d e4             	decl   -0x1c(%ebp)
  801057:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80105b:	7f e4                	jg     801041 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80105d:	eb 34                	jmp    801093 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80105f:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801063:	74 1c                	je     801081 <vprintfmt+0x207>
  801065:	83 fb 1f             	cmp    $0x1f,%ebx
  801068:	7e 05                	jle    80106f <vprintfmt+0x1f5>
  80106a:	83 fb 7e             	cmp    $0x7e,%ebx
  80106d:	7e 12                	jle    801081 <vprintfmt+0x207>
					putch('?', putdat);
  80106f:	83 ec 08             	sub    $0x8,%esp
  801072:	ff 75 0c             	pushl  0xc(%ebp)
  801075:	6a 3f                	push   $0x3f
  801077:	8b 45 08             	mov    0x8(%ebp),%eax
  80107a:	ff d0                	call   *%eax
  80107c:	83 c4 10             	add    $0x10,%esp
  80107f:	eb 0f                	jmp    801090 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  801081:	83 ec 08             	sub    $0x8,%esp
  801084:	ff 75 0c             	pushl  0xc(%ebp)
  801087:	53                   	push   %ebx
  801088:	8b 45 08             	mov    0x8(%ebp),%eax
  80108b:	ff d0                	call   *%eax
  80108d:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801090:	ff 4d e4             	decl   -0x1c(%ebp)
  801093:	89 f0                	mov    %esi,%eax
  801095:	8d 70 01             	lea    0x1(%eax),%esi
  801098:	8a 00                	mov    (%eax),%al
  80109a:	0f be d8             	movsbl %al,%ebx
  80109d:	85 db                	test   %ebx,%ebx
  80109f:	74 24                	je     8010c5 <vprintfmt+0x24b>
  8010a1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010a5:	78 b8                	js     80105f <vprintfmt+0x1e5>
  8010a7:	ff 4d e0             	decl   -0x20(%ebp)
  8010aa:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010ae:	79 af                	jns    80105f <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010b0:	eb 13                	jmp    8010c5 <vprintfmt+0x24b>
				putch(' ', putdat);
  8010b2:	83 ec 08             	sub    $0x8,%esp
  8010b5:	ff 75 0c             	pushl  0xc(%ebp)
  8010b8:	6a 20                	push   $0x20
  8010ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8010bd:	ff d0                	call   *%eax
  8010bf:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010c2:	ff 4d e4             	decl   -0x1c(%ebp)
  8010c5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010c9:	7f e7                	jg     8010b2 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8010cb:	e9 78 01 00 00       	jmp    801248 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8010d0:	83 ec 08             	sub    $0x8,%esp
  8010d3:	ff 75 e8             	pushl  -0x18(%ebp)
  8010d6:	8d 45 14             	lea    0x14(%ebp),%eax
  8010d9:	50                   	push   %eax
  8010da:	e8 3c fd ff ff       	call   800e1b <getint>
  8010df:	83 c4 10             	add    $0x10,%esp
  8010e2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010e5:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8010e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010eb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010ee:	85 d2                	test   %edx,%edx
  8010f0:	79 23                	jns    801115 <vprintfmt+0x29b>
				putch('-', putdat);
  8010f2:	83 ec 08             	sub    $0x8,%esp
  8010f5:	ff 75 0c             	pushl  0xc(%ebp)
  8010f8:	6a 2d                	push   $0x2d
  8010fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8010fd:	ff d0                	call   *%eax
  8010ff:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801102:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801105:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801108:	f7 d8                	neg    %eax
  80110a:	83 d2 00             	adc    $0x0,%edx
  80110d:	f7 da                	neg    %edx
  80110f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801112:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801115:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80111c:	e9 bc 00 00 00       	jmp    8011dd <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801121:	83 ec 08             	sub    $0x8,%esp
  801124:	ff 75 e8             	pushl  -0x18(%ebp)
  801127:	8d 45 14             	lea    0x14(%ebp),%eax
  80112a:	50                   	push   %eax
  80112b:	e8 84 fc ff ff       	call   800db4 <getuint>
  801130:	83 c4 10             	add    $0x10,%esp
  801133:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801136:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801139:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801140:	e9 98 00 00 00       	jmp    8011dd <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801145:	83 ec 08             	sub    $0x8,%esp
  801148:	ff 75 0c             	pushl  0xc(%ebp)
  80114b:	6a 58                	push   $0x58
  80114d:	8b 45 08             	mov    0x8(%ebp),%eax
  801150:	ff d0                	call   *%eax
  801152:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801155:	83 ec 08             	sub    $0x8,%esp
  801158:	ff 75 0c             	pushl  0xc(%ebp)
  80115b:	6a 58                	push   $0x58
  80115d:	8b 45 08             	mov    0x8(%ebp),%eax
  801160:	ff d0                	call   *%eax
  801162:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801165:	83 ec 08             	sub    $0x8,%esp
  801168:	ff 75 0c             	pushl  0xc(%ebp)
  80116b:	6a 58                	push   $0x58
  80116d:	8b 45 08             	mov    0x8(%ebp),%eax
  801170:	ff d0                	call   *%eax
  801172:	83 c4 10             	add    $0x10,%esp
			break;
  801175:	e9 ce 00 00 00       	jmp    801248 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80117a:	83 ec 08             	sub    $0x8,%esp
  80117d:	ff 75 0c             	pushl  0xc(%ebp)
  801180:	6a 30                	push   $0x30
  801182:	8b 45 08             	mov    0x8(%ebp),%eax
  801185:	ff d0                	call   *%eax
  801187:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80118a:	83 ec 08             	sub    $0x8,%esp
  80118d:	ff 75 0c             	pushl  0xc(%ebp)
  801190:	6a 78                	push   $0x78
  801192:	8b 45 08             	mov    0x8(%ebp),%eax
  801195:	ff d0                	call   *%eax
  801197:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80119a:	8b 45 14             	mov    0x14(%ebp),%eax
  80119d:	83 c0 04             	add    $0x4,%eax
  8011a0:	89 45 14             	mov    %eax,0x14(%ebp)
  8011a3:	8b 45 14             	mov    0x14(%ebp),%eax
  8011a6:	83 e8 04             	sub    $0x4,%eax
  8011a9:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011ae:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8011b5:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8011bc:	eb 1f                	jmp    8011dd <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8011be:	83 ec 08             	sub    $0x8,%esp
  8011c1:	ff 75 e8             	pushl  -0x18(%ebp)
  8011c4:	8d 45 14             	lea    0x14(%ebp),%eax
  8011c7:	50                   	push   %eax
  8011c8:	e8 e7 fb ff ff       	call   800db4 <getuint>
  8011cd:	83 c4 10             	add    $0x10,%esp
  8011d0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011d3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8011d6:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8011dd:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8011e1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011e4:	83 ec 04             	sub    $0x4,%esp
  8011e7:	52                   	push   %edx
  8011e8:	ff 75 e4             	pushl  -0x1c(%ebp)
  8011eb:	50                   	push   %eax
  8011ec:	ff 75 f4             	pushl  -0xc(%ebp)
  8011ef:	ff 75 f0             	pushl  -0x10(%ebp)
  8011f2:	ff 75 0c             	pushl  0xc(%ebp)
  8011f5:	ff 75 08             	pushl  0x8(%ebp)
  8011f8:	e8 00 fb ff ff       	call   800cfd <printnum>
  8011fd:	83 c4 20             	add    $0x20,%esp
			break;
  801200:	eb 46                	jmp    801248 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801202:	83 ec 08             	sub    $0x8,%esp
  801205:	ff 75 0c             	pushl  0xc(%ebp)
  801208:	53                   	push   %ebx
  801209:	8b 45 08             	mov    0x8(%ebp),%eax
  80120c:	ff d0                	call   *%eax
  80120e:	83 c4 10             	add    $0x10,%esp
			break;
  801211:	eb 35                	jmp    801248 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801213:	c6 05 40 c0 50 04 00 	movb   $0x0,0x450c040
			break;
  80121a:	eb 2c                	jmp    801248 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80121c:	c6 05 40 c0 50 04 01 	movb   $0x1,0x450c040
			break;
  801223:	eb 23                	jmp    801248 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801225:	83 ec 08             	sub    $0x8,%esp
  801228:	ff 75 0c             	pushl  0xc(%ebp)
  80122b:	6a 25                	push   $0x25
  80122d:	8b 45 08             	mov    0x8(%ebp),%eax
  801230:	ff d0                	call   *%eax
  801232:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801235:	ff 4d 10             	decl   0x10(%ebp)
  801238:	eb 03                	jmp    80123d <vprintfmt+0x3c3>
  80123a:	ff 4d 10             	decl   0x10(%ebp)
  80123d:	8b 45 10             	mov    0x10(%ebp),%eax
  801240:	48                   	dec    %eax
  801241:	8a 00                	mov    (%eax),%al
  801243:	3c 25                	cmp    $0x25,%al
  801245:	75 f3                	jne    80123a <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801247:	90                   	nop
		}
	}
  801248:	e9 35 fc ff ff       	jmp    800e82 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80124d:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80124e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801251:	5b                   	pop    %ebx
  801252:	5e                   	pop    %esi
  801253:	5d                   	pop    %ebp
  801254:	c3                   	ret    

00801255 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801255:	55                   	push   %ebp
  801256:	89 e5                	mov    %esp,%ebp
  801258:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80125b:	8d 45 10             	lea    0x10(%ebp),%eax
  80125e:	83 c0 04             	add    $0x4,%eax
  801261:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801264:	8b 45 10             	mov    0x10(%ebp),%eax
  801267:	ff 75 f4             	pushl  -0xc(%ebp)
  80126a:	50                   	push   %eax
  80126b:	ff 75 0c             	pushl  0xc(%ebp)
  80126e:	ff 75 08             	pushl  0x8(%ebp)
  801271:	e8 04 fc ff ff       	call   800e7a <vprintfmt>
  801276:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801279:	90                   	nop
  80127a:	c9                   	leave  
  80127b:	c3                   	ret    

0080127c <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80127c:	55                   	push   %ebp
  80127d:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80127f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801282:	8b 40 08             	mov    0x8(%eax),%eax
  801285:	8d 50 01             	lea    0x1(%eax),%edx
  801288:	8b 45 0c             	mov    0xc(%ebp),%eax
  80128b:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80128e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801291:	8b 10                	mov    (%eax),%edx
  801293:	8b 45 0c             	mov    0xc(%ebp),%eax
  801296:	8b 40 04             	mov    0x4(%eax),%eax
  801299:	39 c2                	cmp    %eax,%edx
  80129b:	73 12                	jae    8012af <sprintputch+0x33>
		*b->buf++ = ch;
  80129d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a0:	8b 00                	mov    (%eax),%eax
  8012a2:	8d 48 01             	lea    0x1(%eax),%ecx
  8012a5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012a8:	89 0a                	mov    %ecx,(%edx)
  8012aa:	8b 55 08             	mov    0x8(%ebp),%edx
  8012ad:	88 10                	mov    %dl,(%eax)
}
  8012af:	90                   	nop
  8012b0:	5d                   	pop    %ebp
  8012b1:	c3                   	ret    

008012b2 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012b2:	55                   	push   %ebp
  8012b3:	89 e5                	mov    %esp,%ebp
  8012b5:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8012b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012bb:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8012be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c7:	01 d0                	add    %edx,%eax
  8012c9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012cc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8012d3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012d7:	74 06                	je     8012df <vsnprintf+0x2d>
  8012d9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012dd:	7f 07                	jg     8012e6 <vsnprintf+0x34>
		return -E_INVAL;
  8012df:	b8 03 00 00 00       	mov    $0x3,%eax
  8012e4:	eb 20                	jmp    801306 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8012e6:	ff 75 14             	pushl  0x14(%ebp)
  8012e9:	ff 75 10             	pushl  0x10(%ebp)
  8012ec:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8012ef:	50                   	push   %eax
  8012f0:	68 7c 12 80 00       	push   $0x80127c
  8012f5:	e8 80 fb ff ff       	call   800e7a <vprintfmt>
  8012fa:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8012fd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801300:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801303:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801306:	c9                   	leave  
  801307:	c3                   	ret    

00801308 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801308:	55                   	push   %ebp
  801309:	89 e5                	mov    %esp,%ebp
  80130b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80130e:	8d 45 10             	lea    0x10(%ebp),%eax
  801311:	83 c0 04             	add    $0x4,%eax
  801314:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801317:	8b 45 10             	mov    0x10(%ebp),%eax
  80131a:	ff 75 f4             	pushl  -0xc(%ebp)
  80131d:	50                   	push   %eax
  80131e:	ff 75 0c             	pushl  0xc(%ebp)
  801321:	ff 75 08             	pushl  0x8(%ebp)
  801324:	e8 89 ff ff ff       	call   8012b2 <vsnprintf>
  801329:	83 c4 10             	add    $0x10,%esp
  80132c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80132f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801332:	c9                   	leave  
  801333:	c3                   	ret    

00801334 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801334:	55                   	push   %ebp
  801335:	89 e5                	mov    %esp,%ebp
  801337:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80133a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801341:	eb 06                	jmp    801349 <strlen+0x15>
		n++;
  801343:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801346:	ff 45 08             	incl   0x8(%ebp)
  801349:	8b 45 08             	mov    0x8(%ebp),%eax
  80134c:	8a 00                	mov    (%eax),%al
  80134e:	84 c0                	test   %al,%al
  801350:	75 f1                	jne    801343 <strlen+0xf>
		n++;
	return n;
  801352:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801355:	c9                   	leave  
  801356:	c3                   	ret    

00801357 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801357:	55                   	push   %ebp
  801358:	89 e5                	mov    %esp,%ebp
  80135a:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80135d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801364:	eb 09                	jmp    80136f <strnlen+0x18>
		n++;
  801366:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801369:	ff 45 08             	incl   0x8(%ebp)
  80136c:	ff 4d 0c             	decl   0xc(%ebp)
  80136f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801373:	74 09                	je     80137e <strnlen+0x27>
  801375:	8b 45 08             	mov    0x8(%ebp),%eax
  801378:	8a 00                	mov    (%eax),%al
  80137a:	84 c0                	test   %al,%al
  80137c:	75 e8                	jne    801366 <strnlen+0xf>
		n++;
	return n;
  80137e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801381:	c9                   	leave  
  801382:	c3                   	ret    

00801383 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801383:	55                   	push   %ebp
  801384:	89 e5                	mov    %esp,%ebp
  801386:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801389:	8b 45 08             	mov    0x8(%ebp),%eax
  80138c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80138f:	90                   	nop
  801390:	8b 45 08             	mov    0x8(%ebp),%eax
  801393:	8d 50 01             	lea    0x1(%eax),%edx
  801396:	89 55 08             	mov    %edx,0x8(%ebp)
  801399:	8b 55 0c             	mov    0xc(%ebp),%edx
  80139c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80139f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013a2:	8a 12                	mov    (%edx),%dl
  8013a4:	88 10                	mov    %dl,(%eax)
  8013a6:	8a 00                	mov    (%eax),%al
  8013a8:	84 c0                	test   %al,%al
  8013aa:	75 e4                	jne    801390 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8013ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013af:	c9                   	leave  
  8013b0:	c3                   	ret    

008013b1 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8013b1:	55                   	push   %ebp
  8013b2:	89 e5                	mov    %esp,%ebp
  8013b4:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8013b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ba:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8013bd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013c4:	eb 1f                	jmp    8013e5 <strncpy+0x34>
		*dst++ = *src;
  8013c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c9:	8d 50 01             	lea    0x1(%eax),%edx
  8013cc:	89 55 08             	mov    %edx,0x8(%ebp)
  8013cf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013d2:	8a 12                	mov    (%edx),%dl
  8013d4:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8013d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d9:	8a 00                	mov    (%eax),%al
  8013db:	84 c0                	test   %al,%al
  8013dd:	74 03                	je     8013e2 <strncpy+0x31>
			src++;
  8013df:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8013e2:	ff 45 fc             	incl   -0x4(%ebp)
  8013e5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013e8:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013eb:	72 d9                	jb     8013c6 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8013ed:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013f0:	c9                   	leave  
  8013f1:	c3                   	ret    

008013f2 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8013f2:	55                   	push   %ebp
  8013f3:	89 e5                	mov    %esp,%ebp
  8013f5:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8013f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013fb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8013fe:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801402:	74 30                	je     801434 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801404:	eb 16                	jmp    80141c <strlcpy+0x2a>
			*dst++ = *src++;
  801406:	8b 45 08             	mov    0x8(%ebp),%eax
  801409:	8d 50 01             	lea    0x1(%eax),%edx
  80140c:	89 55 08             	mov    %edx,0x8(%ebp)
  80140f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801412:	8d 4a 01             	lea    0x1(%edx),%ecx
  801415:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801418:	8a 12                	mov    (%edx),%dl
  80141a:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80141c:	ff 4d 10             	decl   0x10(%ebp)
  80141f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801423:	74 09                	je     80142e <strlcpy+0x3c>
  801425:	8b 45 0c             	mov    0xc(%ebp),%eax
  801428:	8a 00                	mov    (%eax),%al
  80142a:	84 c0                	test   %al,%al
  80142c:	75 d8                	jne    801406 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80142e:	8b 45 08             	mov    0x8(%ebp),%eax
  801431:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801434:	8b 55 08             	mov    0x8(%ebp),%edx
  801437:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80143a:	29 c2                	sub    %eax,%edx
  80143c:	89 d0                	mov    %edx,%eax
}
  80143e:	c9                   	leave  
  80143f:	c3                   	ret    

00801440 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801440:	55                   	push   %ebp
  801441:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801443:	eb 06                	jmp    80144b <strcmp+0xb>
		p++, q++;
  801445:	ff 45 08             	incl   0x8(%ebp)
  801448:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80144b:	8b 45 08             	mov    0x8(%ebp),%eax
  80144e:	8a 00                	mov    (%eax),%al
  801450:	84 c0                	test   %al,%al
  801452:	74 0e                	je     801462 <strcmp+0x22>
  801454:	8b 45 08             	mov    0x8(%ebp),%eax
  801457:	8a 10                	mov    (%eax),%dl
  801459:	8b 45 0c             	mov    0xc(%ebp),%eax
  80145c:	8a 00                	mov    (%eax),%al
  80145e:	38 c2                	cmp    %al,%dl
  801460:	74 e3                	je     801445 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801462:	8b 45 08             	mov    0x8(%ebp),%eax
  801465:	8a 00                	mov    (%eax),%al
  801467:	0f b6 d0             	movzbl %al,%edx
  80146a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80146d:	8a 00                	mov    (%eax),%al
  80146f:	0f b6 c0             	movzbl %al,%eax
  801472:	29 c2                	sub    %eax,%edx
  801474:	89 d0                	mov    %edx,%eax
}
  801476:	5d                   	pop    %ebp
  801477:	c3                   	ret    

00801478 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801478:	55                   	push   %ebp
  801479:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80147b:	eb 09                	jmp    801486 <strncmp+0xe>
		n--, p++, q++;
  80147d:	ff 4d 10             	decl   0x10(%ebp)
  801480:	ff 45 08             	incl   0x8(%ebp)
  801483:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801486:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80148a:	74 17                	je     8014a3 <strncmp+0x2b>
  80148c:	8b 45 08             	mov    0x8(%ebp),%eax
  80148f:	8a 00                	mov    (%eax),%al
  801491:	84 c0                	test   %al,%al
  801493:	74 0e                	je     8014a3 <strncmp+0x2b>
  801495:	8b 45 08             	mov    0x8(%ebp),%eax
  801498:	8a 10                	mov    (%eax),%dl
  80149a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149d:	8a 00                	mov    (%eax),%al
  80149f:	38 c2                	cmp    %al,%dl
  8014a1:	74 da                	je     80147d <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014a3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014a7:	75 07                	jne    8014b0 <strncmp+0x38>
		return 0;
  8014a9:	b8 00 00 00 00       	mov    $0x0,%eax
  8014ae:	eb 14                	jmp    8014c4 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8014b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b3:	8a 00                	mov    (%eax),%al
  8014b5:	0f b6 d0             	movzbl %al,%edx
  8014b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014bb:	8a 00                	mov    (%eax),%al
  8014bd:	0f b6 c0             	movzbl %al,%eax
  8014c0:	29 c2                	sub    %eax,%edx
  8014c2:	89 d0                	mov    %edx,%eax
}
  8014c4:	5d                   	pop    %ebp
  8014c5:	c3                   	ret    

008014c6 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8014c6:	55                   	push   %ebp
  8014c7:	89 e5                	mov    %esp,%ebp
  8014c9:	83 ec 04             	sub    $0x4,%esp
  8014cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014cf:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8014d2:	eb 12                	jmp    8014e6 <strchr+0x20>
		if (*s == c)
  8014d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d7:	8a 00                	mov    (%eax),%al
  8014d9:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8014dc:	75 05                	jne    8014e3 <strchr+0x1d>
			return (char *) s;
  8014de:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e1:	eb 11                	jmp    8014f4 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8014e3:	ff 45 08             	incl   0x8(%ebp)
  8014e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e9:	8a 00                	mov    (%eax),%al
  8014eb:	84 c0                	test   %al,%al
  8014ed:	75 e5                	jne    8014d4 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8014ef:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8014f4:	c9                   	leave  
  8014f5:	c3                   	ret    

008014f6 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8014f6:	55                   	push   %ebp
  8014f7:	89 e5                	mov    %esp,%ebp
  8014f9:	83 ec 04             	sub    $0x4,%esp
  8014fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ff:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801502:	eb 0d                	jmp    801511 <strfind+0x1b>
		if (*s == c)
  801504:	8b 45 08             	mov    0x8(%ebp),%eax
  801507:	8a 00                	mov    (%eax),%al
  801509:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80150c:	74 0e                	je     80151c <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80150e:	ff 45 08             	incl   0x8(%ebp)
  801511:	8b 45 08             	mov    0x8(%ebp),%eax
  801514:	8a 00                	mov    (%eax),%al
  801516:	84 c0                	test   %al,%al
  801518:	75 ea                	jne    801504 <strfind+0xe>
  80151a:	eb 01                	jmp    80151d <strfind+0x27>
		if (*s == c)
			break;
  80151c:	90                   	nop
	return (char *) s;
  80151d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801520:	c9                   	leave  
  801521:	c3                   	ret    

00801522 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801522:	55                   	push   %ebp
  801523:	89 e5                	mov    %esp,%ebp
  801525:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801528:	8b 45 08             	mov    0x8(%ebp),%eax
  80152b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80152e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801532:	76 63                	jbe    801597 <memset+0x75>
		uint64 data_block = c;
  801534:	8b 45 0c             	mov    0xc(%ebp),%eax
  801537:	99                   	cltd   
  801538:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80153b:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80153e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801541:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801544:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801548:	c1 e0 08             	shl    $0x8,%eax
  80154b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80154e:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801551:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801554:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801557:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80155b:	c1 e0 10             	shl    $0x10,%eax
  80155e:	09 45 f0             	or     %eax,-0x10(%ebp)
  801561:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801564:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801567:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80156a:	89 c2                	mov    %eax,%edx
  80156c:	b8 00 00 00 00       	mov    $0x0,%eax
  801571:	09 45 f0             	or     %eax,-0x10(%ebp)
  801574:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801577:	eb 18                	jmp    801591 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801579:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80157c:	8d 41 08             	lea    0x8(%ecx),%eax
  80157f:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801582:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801585:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801588:	89 01                	mov    %eax,(%ecx)
  80158a:	89 51 04             	mov    %edx,0x4(%ecx)
  80158d:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801591:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801595:	77 e2                	ja     801579 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801597:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80159b:	74 23                	je     8015c0 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80159d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015a0:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015a3:	eb 0e                	jmp    8015b3 <memset+0x91>
			*p8++ = (uint8)c;
  8015a5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015a8:	8d 50 01             	lea    0x1(%eax),%edx
  8015ab:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8015ae:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015b1:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8015b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8015b6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015b9:	89 55 10             	mov    %edx,0x10(%ebp)
  8015bc:	85 c0                	test   %eax,%eax
  8015be:	75 e5                	jne    8015a5 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8015c0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015c3:	c9                   	leave  
  8015c4:	c3                   	ret    

008015c5 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8015c5:	55                   	push   %ebp
  8015c6:	89 e5                	mov    %esp,%ebp
  8015c8:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8015cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ce:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8015d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8015d7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015db:	76 24                	jbe    801601 <memcpy+0x3c>
		while(n >= 8){
  8015dd:	eb 1c                	jmp    8015fb <memcpy+0x36>
			*d64 = *s64;
  8015df:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015e2:	8b 50 04             	mov    0x4(%eax),%edx
  8015e5:	8b 00                	mov    (%eax),%eax
  8015e7:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8015ea:	89 01                	mov    %eax,(%ecx)
  8015ec:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8015ef:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8015f3:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8015f7:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8015fb:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015ff:	77 de                	ja     8015df <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801601:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801605:	74 31                	je     801638 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801607:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80160a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80160d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801610:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801613:	eb 16                	jmp    80162b <memcpy+0x66>
			*d8++ = *s8++;
  801615:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801618:	8d 50 01             	lea    0x1(%eax),%edx
  80161b:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80161e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801621:	8d 4a 01             	lea    0x1(%edx),%ecx
  801624:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801627:	8a 12                	mov    (%edx),%dl
  801629:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80162b:	8b 45 10             	mov    0x10(%ebp),%eax
  80162e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801631:	89 55 10             	mov    %edx,0x10(%ebp)
  801634:	85 c0                	test   %eax,%eax
  801636:	75 dd                	jne    801615 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801638:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80163b:	c9                   	leave  
  80163c:	c3                   	ret    

0080163d <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80163d:	55                   	push   %ebp
  80163e:	89 e5                	mov    %esp,%ebp
  801640:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801643:	8b 45 0c             	mov    0xc(%ebp),%eax
  801646:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801649:	8b 45 08             	mov    0x8(%ebp),%eax
  80164c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80164f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801652:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801655:	73 50                	jae    8016a7 <memmove+0x6a>
  801657:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80165a:	8b 45 10             	mov    0x10(%ebp),%eax
  80165d:	01 d0                	add    %edx,%eax
  80165f:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801662:	76 43                	jbe    8016a7 <memmove+0x6a>
		s += n;
  801664:	8b 45 10             	mov    0x10(%ebp),%eax
  801667:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80166a:	8b 45 10             	mov    0x10(%ebp),%eax
  80166d:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801670:	eb 10                	jmp    801682 <memmove+0x45>
			*--d = *--s;
  801672:	ff 4d f8             	decl   -0x8(%ebp)
  801675:	ff 4d fc             	decl   -0x4(%ebp)
  801678:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80167b:	8a 10                	mov    (%eax),%dl
  80167d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801680:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801682:	8b 45 10             	mov    0x10(%ebp),%eax
  801685:	8d 50 ff             	lea    -0x1(%eax),%edx
  801688:	89 55 10             	mov    %edx,0x10(%ebp)
  80168b:	85 c0                	test   %eax,%eax
  80168d:	75 e3                	jne    801672 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80168f:	eb 23                	jmp    8016b4 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801691:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801694:	8d 50 01             	lea    0x1(%eax),%edx
  801697:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80169a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80169d:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016a0:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016a3:	8a 12                	mov    (%edx),%dl
  8016a5:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8016a7:	8b 45 10             	mov    0x10(%ebp),%eax
  8016aa:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016ad:	89 55 10             	mov    %edx,0x10(%ebp)
  8016b0:	85 c0                	test   %eax,%eax
  8016b2:	75 dd                	jne    801691 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8016b4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016b7:	c9                   	leave  
  8016b8:	c3                   	ret    

008016b9 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8016b9:	55                   	push   %ebp
  8016ba:	89 e5                	mov    %esp,%ebp
  8016bc:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8016bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8016c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016c8:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8016cb:	eb 2a                	jmp    8016f7 <memcmp+0x3e>
		if (*s1 != *s2)
  8016cd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016d0:	8a 10                	mov    (%eax),%dl
  8016d2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016d5:	8a 00                	mov    (%eax),%al
  8016d7:	38 c2                	cmp    %al,%dl
  8016d9:	74 16                	je     8016f1 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8016db:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016de:	8a 00                	mov    (%eax),%al
  8016e0:	0f b6 d0             	movzbl %al,%edx
  8016e3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016e6:	8a 00                	mov    (%eax),%al
  8016e8:	0f b6 c0             	movzbl %al,%eax
  8016eb:	29 c2                	sub    %eax,%edx
  8016ed:	89 d0                	mov    %edx,%eax
  8016ef:	eb 18                	jmp    801709 <memcmp+0x50>
		s1++, s2++;
  8016f1:	ff 45 fc             	incl   -0x4(%ebp)
  8016f4:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8016f7:	8b 45 10             	mov    0x10(%ebp),%eax
  8016fa:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016fd:	89 55 10             	mov    %edx,0x10(%ebp)
  801700:	85 c0                	test   %eax,%eax
  801702:	75 c9                	jne    8016cd <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801704:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801709:	c9                   	leave  
  80170a:	c3                   	ret    

0080170b <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80170b:	55                   	push   %ebp
  80170c:	89 e5                	mov    %esp,%ebp
  80170e:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801711:	8b 55 08             	mov    0x8(%ebp),%edx
  801714:	8b 45 10             	mov    0x10(%ebp),%eax
  801717:	01 d0                	add    %edx,%eax
  801719:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80171c:	eb 15                	jmp    801733 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80171e:	8b 45 08             	mov    0x8(%ebp),%eax
  801721:	8a 00                	mov    (%eax),%al
  801723:	0f b6 d0             	movzbl %al,%edx
  801726:	8b 45 0c             	mov    0xc(%ebp),%eax
  801729:	0f b6 c0             	movzbl %al,%eax
  80172c:	39 c2                	cmp    %eax,%edx
  80172e:	74 0d                	je     80173d <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801730:	ff 45 08             	incl   0x8(%ebp)
  801733:	8b 45 08             	mov    0x8(%ebp),%eax
  801736:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801739:	72 e3                	jb     80171e <memfind+0x13>
  80173b:	eb 01                	jmp    80173e <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80173d:	90                   	nop
	return (void *) s;
  80173e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801741:	c9                   	leave  
  801742:	c3                   	ret    

00801743 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801743:	55                   	push   %ebp
  801744:	89 e5                	mov    %esp,%ebp
  801746:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801749:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801750:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801757:	eb 03                	jmp    80175c <strtol+0x19>
		s++;
  801759:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80175c:	8b 45 08             	mov    0x8(%ebp),%eax
  80175f:	8a 00                	mov    (%eax),%al
  801761:	3c 20                	cmp    $0x20,%al
  801763:	74 f4                	je     801759 <strtol+0x16>
  801765:	8b 45 08             	mov    0x8(%ebp),%eax
  801768:	8a 00                	mov    (%eax),%al
  80176a:	3c 09                	cmp    $0x9,%al
  80176c:	74 eb                	je     801759 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80176e:	8b 45 08             	mov    0x8(%ebp),%eax
  801771:	8a 00                	mov    (%eax),%al
  801773:	3c 2b                	cmp    $0x2b,%al
  801775:	75 05                	jne    80177c <strtol+0x39>
		s++;
  801777:	ff 45 08             	incl   0x8(%ebp)
  80177a:	eb 13                	jmp    80178f <strtol+0x4c>
	else if (*s == '-')
  80177c:	8b 45 08             	mov    0x8(%ebp),%eax
  80177f:	8a 00                	mov    (%eax),%al
  801781:	3c 2d                	cmp    $0x2d,%al
  801783:	75 0a                	jne    80178f <strtol+0x4c>
		s++, neg = 1;
  801785:	ff 45 08             	incl   0x8(%ebp)
  801788:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80178f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801793:	74 06                	je     80179b <strtol+0x58>
  801795:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801799:	75 20                	jne    8017bb <strtol+0x78>
  80179b:	8b 45 08             	mov    0x8(%ebp),%eax
  80179e:	8a 00                	mov    (%eax),%al
  8017a0:	3c 30                	cmp    $0x30,%al
  8017a2:	75 17                	jne    8017bb <strtol+0x78>
  8017a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a7:	40                   	inc    %eax
  8017a8:	8a 00                	mov    (%eax),%al
  8017aa:	3c 78                	cmp    $0x78,%al
  8017ac:	75 0d                	jne    8017bb <strtol+0x78>
		s += 2, base = 16;
  8017ae:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8017b2:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8017b9:	eb 28                	jmp    8017e3 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8017bb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017bf:	75 15                	jne    8017d6 <strtol+0x93>
  8017c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c4:	8a 00                	mov    (%eax),%al
  8017c6:	3c 30                	cmp    $0x30,%al
  8017c8:	75 0c                	jne    8017d6 <strtol+0x93>
		s++, base = 8;
  8017ca:	ff 45 08             	incl   0x8(%ebp)
  8017cd:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8017d4:	eb 0d                	jmp    8017e3 <strtol+0xa0>
	else if (base == 0)
  8017d6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017da:	75 07                	jne    8017e3 <strtol+0xa0>
		base = 10;
  8017dc:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8017e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e6:	8a 00                	mov    (%eax),%al
  8017e8:	3c 2f                	cmp    $0x2f,%al
  8017ea:	7e 19                	jle    801805 <strtol+0xc2>
  8017ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ef:	8a 00                	mov    (%eax),%al
  8017f1:	3c 39                	cmp    $0x39,%al
  8017f3:	7f 10                	jg     801805 <strtol+0xc2>
			dig = *s - '0';
  8017f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f8:	8a 00                	mov    (%eax),%al
  8017fa:	0f be c0             	movsbl %al,%eax
  8017fd:	83 e8 30             	sub    $0x30,%eax
  801800:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801803:	eb 42                	jmp    801847 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801805:	8b 45 08             	mov    0x8(%ebp),%eax
  801808:	8a 00                	mov    (%eax),%al
  80180a:	3c 60                	cmp    $0x60,%al
  80180c:	7e 19                	jle    801827 <strtol+0xe4>
  80180e:	8b 45 08             	mov    0x8(%ebp),%eax
  801811:	8a 00                	mov    (%eax),%al
  801813:	3c 7a                	cmp    $0x7a,%al
  801815:	7f 10                	jg     801827 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801817:	8b 45 08             	mov    0x8(%ebp),%eax
  80181a:	8a 00                	mov    (%eax),%al
  80181c:	0f be c0             	movsbl %al,%eax
  80181f:	83 e8 57             	sub    $0x57,%eax
  801822:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801825:	eb 20                	jmp    801847 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801827:	8b 45 08             	mov    0x8(%ebp),%eax
  80182a:	8a 00                	mov    (%eax),%al
  80182c:	3c 40                	cmp    $0x40,%al
  80182e:	7e 39                	jle    801869 <strtol+0x126>
  801830:	8b 45 08             	mov    0x8(%ebp),%eax
  801833:	8a 00                	mov    (%eax),%al
  801835:	3c 5a                	cmp    $0x5a,%al
  801837:	7f 30                	jg     801869 <strtol+0x126>
			dig = *s - 'A' + 10;
  801839:	8b 45 08             	mov    0x8(%ebp),%eax
  80183c:	8a 00                	mov    (%eax),%al
  80183e:	0f be c0             	movsbl %al,%eax
  801841:	83 e8 37             	sub    $0x37,%eax
  801844:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801847:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80184a:	3b 45 10             	cmp    0x10(%ebp),%eax
  80184d:	7d 19                	jge    801868 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80184f:	ff 45 08             	incl   0x8(%ebp)
  801852:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801855:	0f af 45 10          	imul   0x10(%ebp),%eax
  801859:	89 c2                	mov    %eax,%edx
  80185b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80185e:	01 d0                	add    %edx,%eax
  801860:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801863:	e9 7b ff ff ff       	jmp    8017e3 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801868:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801869:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80186d:	74 08                	je     801877 <strtol+0x134>
		*endptr = (char *) s;
  80186f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801872:	8b 55 08             	mov    0x8(%ebp),%edx
  801875:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801877:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80187b:	74 07                	je     801884 <strtol+0x141>
  80187d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801880:	f7 d8                	neg    %eax
  801882:	eb 03                	jmp    801887 <strtol+0x144>
  801884:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801887:	c9                   	leave  
  801888:	c3                   	ret    

00801889 <ltostr>:

void
ltostr(long value, char *str)
{
  801889:	55                   	push   %ebp
  80188a:	89 e5                	mov    %esp,%ebp
  80188c:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80188f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801896:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80189d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018a1:	79 13                	jns    8018b6 <ltostr+0x2d>
	{
		neg = 1;
  8018a3:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8018aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018ad:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8018b0:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8018b3:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8018b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b9:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8018be:	99                   	cltd   
  8018bf:	f7 f9                	idiv   %ecx
  8018c1:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8018c4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018c7:	8d 50 01             	lea    0x1(%eax),%edx
  8018ca:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018cd:	89 c2                	mov    %eax,%edx
  8018cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018d2:	01 d0                	add    %edx,%eax
  8018d4:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8018d7:	83 c2 30             	add    $0x30,%edx
  8018da:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8018dc:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8018df:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8018e4:	f7 e9                	imul   %ecx
  8018e6:	c1 fa 02             	sar    $0x2,%edx
  8018e9:	89 c8                	mov    %ecx,%eax
  8018eb:	c1 f8 1f             	sar    $0x1f,%eax
  8018ee:	29 c2                	sub    %eax,%edx
  8018f0:	89 d0                	mov    %edx,%eax
  8018f2:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8018f5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018f9:	75 bb                	jne    8018b6 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8018fb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801902:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801905:	48                   	dec    %eax
  801906:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801909:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80190d:	74 3d                	je     80194c <ltostr+0xc3>
		start = 1 ;
  80190f:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801916:	eb 34                	jmp    80194c <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801918:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80191b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80191e:	01 d0                	add    %edx,%eax
  801920:	8a 00                	mov    (%eax),%al
  801922:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801925:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801928:	8b 45 0c             	mov    0xc(%ebp),%eax
  80192b:	01 c2                	add    %eax,%edx
  80192d:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801930:	8b 45 0c             	mov    0xc(%ebp),%eax
  801933:	01 c8                	add    %ecx,%eax
  801935:	8a 00                	mov    (%eax),%al
  801937:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801939:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80193c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80193f:	01 c2                	add    %eax,%edx
  801941:	8a 45 eb             	mov    -0x15(%ebp),%al
  801944:	88 02                	mov    %al,(%edx)
		start++ ;
  801946:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801949:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80194c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80194f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801952:	7c c4                	jl     801918 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801954:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801957:	8b 45 0c             	mov    0xc(%ebp),%eax
  80195a:	01 d0                	add    %edx,%eax
  80195c:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80195f:	90                   	nop
  801960:	c9                   	leave  
  801961:	c3                   	ret    

00801962 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801962:	55                   	push   %ebp
  801963:	89 e5                	mov    %esp,%ebp
  801965:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801968:	ff 75 08             	pushl  0x8(%ebp)
  80196b:	e8 c4 f9 ff ff       	call   801334 <strlen>
  801970:	83 c4 04             	add    $0x4,%esp
  801973:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801976:	ff 75 0c             	pushl  0xc(%ebp)
  801979:	e8 b6 f9 ff ff       	call   801334 <strlen>
  80197e:	83 c4 04             	add    $0x4,%esp
  801981:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801984:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80198b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801992:	eb 17                	jmp    8019ab <strcconcat+0x49>
		final[s] = str1[s] ;
  801994:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801997:	8b 45 10             	mov    0x10(%ebp),%eax
  80199a:	01 c2                	add    %eax,%edx
  80199c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80199f:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a2:	01 c8                	add    %ecx,%eax
  8019a4:	8a 00                	mov    (%eax),%al
  8019a6:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8019a8:	ff 45 fc             	incl   -0x4(%ebp)
  8019ab:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019ae:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8019b1:	7c e1                	jl     801994 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8019b3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8019ba:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8019c1:	eb 1f                	jmp    8019e2 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8019c3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019c6:	8d 50 01             	lea    0x1(%eax),%edx
  8019c9:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8019cc:	89 c2                	mov    %eax,%edx
  8019ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8019d1:	01 c2                	add    %eax,%edx
  8019d3:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8019d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019d9:	01 c8                	add    %ecx,%eax
  8019db:	8a 00                	mov    (%eax),%al
  8019dd:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8019df:	ff 45 f8             	incl   -0x8(%ebp)
  8019e2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019e5:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8019e8:	7c d9                	jl     8019c3 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8019ea:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019ed:	8b 45 10             	mov    0x10(%ebp),%eax
  8019f0:	01 d0                	add    %edx,%eax
  8019f2:	c6 00 00             	movb   $0x0,(%eax)
}
  8019f5:	90                   	nop
  8019f6:	c9                   	leave  
  8019f7:	c3                   	ret    

008019f8 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8019f8:	55                   	push   %ebp
  8019f9:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8019fb:	8b 45 14             	mov    0x14(%ebp),%eax
  8019fe:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a04:	8b 45 14             	mov    0x14(%ebp),%eax
  801a07:	8b 00                	mov    (%eax),%eax
  801a09:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a10:	8b 45 10             	mov    0x10(%ebp),%eax
  801a13:	01 d0                	add    %edx,%eax
  801a15:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a1b:	eb 0c                	jmp    801a29 <strsplit+0x31>
			*string++ = 0;
  801a1d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a20:	8d 50 01             	lea    0x1(%eax),%edx
  801a23:	89 55 08             	mov    %edx,0x8(%ebp)
  801a26:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a29:	8b 45 08             	mov    0x8(%ebp),%eax
  801a2c:	8a 00                	mov    (%eax),%al
  801a2e:	84 c0                	test   %al,%al
  801a30:	74 18                	je     801a4a <strsplit+0x52>
  801a32:	8b 45 08             	mov    0x8(%ebp),%eax
  801a35:	8a 00                	mov    (%eax),%al
  801a37:	0f be c0             	movsbl %al,%eax
  801a3a:	50                   	push   %eax
  801a3b:	ff 75 0c             	pushl  0xc(%ebp)
  801a3e:	e8 83 fa ff ff       	call   8014c6 <strchr>
  801a43:	83 c4 08             	add    $0x8,%esp
  801a46:	85 c0                	test   %eax,%eax
  801a48:	75 d3                	jne    801a1d <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801a4a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4d:	8a 00                	mov    (%eax),%al
  801a4f:	84 c0                	test   %al,%al
  801a51:	74 5a                	je     801aad <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801a53:	8b 45 14             	mov    0x14(%ebp),%eax
  801a56:	8b 00                	mov    (%eax),%eax
  801a58:	83 f8 0f             	cmp    $0xf,%eax
  801a5b:	75 07                	jne    801a64 <strsplit+0x6c>
		{
			return 0;
  801a5d:	b8 00 00 00 00       	mov    $0x0,%eax
  801a62:	eb 66                	jmp    801aca <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801a64:	8b 45 14             	mov    0x14(%ebp),%eax
  801a67:	8b 00                	mov    (%eax),%eax
  801a69:	8d 48 01             	lea    0x1(%eax),%ecx
  801a6c:	8b 55 14             	mov    0x14(%ebp),%edx
  801a6f:	89 0a                	mov    %ecx,(%edx)
  801a71:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a78:	8b 45 10             	mov    0x10(%ebp),%eax
  801a7b:	01 c2                	add    %eax,%edx
  801a7d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a80:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801a82:	eb 03                	jmp    801a87 <strsplit+0x8f>
			string++;
  801a84:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801a87:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8a:	8a 00                	mov    (%eax),%al
  801a8c:	84 c0                	test   %al,%al
  801a8e:	74 8b                	je     801a1b <strsplit+0x23>
  801a90:	8b 45 08             	mov    0x8(%ebp),%eax
  801a93:	8a 00                	mov    (%eax),%al
  801a95:	0f be c0             	movsbl %al,%eax
  801a98:	50                   	push   %eax
  801a99:	ff 75 0c             	pushl  0xc(%ebp)
  801a9c:	e8 25 fa ff ff       	call   8014c6 <strchr>
  801aa1:	83 c4 08             	add    $0x8,%esp
  801aa4:	85 c0                	test   %eax,%eax
  801aa6:	74 dc                	je     801a84 <strsplit+0x8c>
			string++;
	}
  801aa8:	e9 6e ff ff ff       	jmp    801a1b <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801aad:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801aae:	8b 45 14             	mov    0x14(%ebp),%eax
  801ab1:	8b 00                	mov    (%eax),%eax
  801ab3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801aba:	8b 45 10             	mov    0x10(%ebp),%eax
  801abd:	01 d0                	add    %edx,%eax
  801abf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801ac5:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801aca:	c9                   	leave  
  801acb:	c3                   	ret    

00801acc <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801acc:	55                   	push   %ebp
  801acd:	89 e5                	mov    %esp,%ebp
  801acf:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801ad2:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801ad8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801adf:	eb 4a                	jmp    801b2b <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801ae1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ae4:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae7:	01 c2                	add    %eax,%edx
  801ae9:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801aec:	8b 45 0c             	mov    0xc(%ebp),%eax
  801aef:	01 c8                	add    %ecx,%eax
  801af1:	8a 00                	mov    (%eax),%al
  801af3:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801af5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801af8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801afb:	01 d0                	add    %edx,%eax
  801afd:	8a 00                	mov    (%eax),%al
  801aff:	3c 40                	cmp    $0x40,%al
  801b01:	7e 25                	jle    801b28 <str2lower+0x5c>
  801b03:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b06:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b09:	01 d0                	add    %edx,%eax
  801b0b:	8a 00                	mov    (%eax),%al
  801b0d:	3c 5a                	cmp    $0x5a,%al
  801b0f:	7f 17                	jg     801b28 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b11:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b14:	8b 45 08             	mov    0x8(%ebp),%eax
  801b17:	01 d0                	add    %edx,%eax
  801b19:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b1c:	8b 55 08             	mov    0x8(%ebp),%edx
  801b1f:	01 ca                	add    %ecx,%edx
  801b21:	8a 12                	mov    (%edx),%dl
  801b23:	83 c2 20             	add    $0x20,%edx
  801b26:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b28:	ff 45 fc             	incl   -0x4(%ebp)
  801b2b:	ff 75 0c             	pushl  0xc(%ebp)
  801b2e:	e8 01 f8 ff ff       	call   801334 <strlen>
  801b33:	83 c4 04             	add    $0x4,%esp
  801b36:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b39:	7f a6                	jg     801ae1 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b3b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b3e:	c9                   	leave  
  801b3f:	c3                   	ret    

00801b40 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801b40:	55                   	push   %ebp
  801b41:	89 e5                	mov    %esp,%ebp
  801b43:	57                   	push   %edi
  801b44:	56                   	push   %esi
  801b45:	53                   	push   %ebx
  801b46:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801b49:	8b 45 08             	mov    0x8(%ebp),%eax
  801b4c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b4f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b52:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b55:	8b 7d 18             	mov    0x18(%ebp),%edi
  801b58:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801b5b:	cd 30                	int    $0x30
  801b5d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801b60:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801b63:	83 c4 10             	add    $0x10,%esp
  801b66:	5b                   	pop    %ebx
  801b67:	5e                   	pop    %esi
  801b68:	5f                   	pop    %edi
  801b69:	5d                   	pop    %ebp
  801b6a:	c3                   	ret    

00801b6b <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801b6b:	55                   	push   %ebp
  801b6c:	89 e5                	mov    %esp,%ebp
  801b6e:	83 ec 04             	sub    $0x4,%esp
  801b71:	8b 45 10             	mov    0x10(%ebp),%eax
  801b74:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801b77:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b7a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801b7e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b81:	6a 00                	push   $0x0
  801b83:	51                   	push   %ecx
  801b84:	52                   	push   %edx
  801b85:	ff 75 0c             	pushl  0xc(%ebp)
  801b88:	50                   	push   %eax
  801b89:	6a 00                	push   $0x0
  801b8b:	e8 b0 ff ff ff       	call   801b40 <syscall>
  801b90:	83 c4 18             	add    $0x18,%esp
}
  801b93:	90                   	nop
  801b94:	c9                   	leave  
  801b95:	c3                   	ret    

00801b96 <sys_cgetc>:

int
sys_cgetc(void)
{
  801b96:	55                   	push   %ebp
  801b97:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801b99:	6a 00                	push   $0x0
  801b9b:	6a 00                	push   $0x0
  801b9d:	6a 00                	push   $0x0
  801b9f:	6a 00                	push   $0x0
  801ba1:	6a 00                	push   $0x0
  801ba3:	6a 02                	push   $0x2
  801ba5:	e8 96 ff ff ff       	call   801b40 <syscall>
  801baa:	83 c4 18             	add    $0x18,%esp
}
  801bad:	c9                   	leave  
  801bae:	c3                   	ret    

00801baf <sys_lock_cons>:

void sys_lock_cons(void)
{
  801baf:	55                   	push   %ebp
  801bb0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801bb2:	6a 00                	push   $0x0
  801bb4:	6a 00                	push   $0x0
  801bb6:	6a 00                	push   $0x0
  801bb8:	6a 00                	push   $0x0
  801bba:	6a 00                	push   $0x0
  801bbc:	6a 03                	push   $0x3
  801bbe:	e8 7d ff ff ff       	call   801b40 <syscall>
  801bc3:	83 c4 18             	add    $0x18,%esp
}
  801bc6:	90                   	nop
  801bc7:	c9                   	leave  
  801bc8:	c3                   	ret    

00801bc9 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801bc9:	55                   	push   %ebp
  801bca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801bcc:	6a 00                	push   $0x0
  801bce:	6a 00                	push   $0x0
  801bd0:	6a 00                	push   $0x0
  801bd2:	6a 00                	push   $0x0
  801bd4:	6a 00                	push   $0x0
  801bd6:	6a 04                	push   $0x4
  801bd8:	e8 63 ff ff ff       	call   801b40 <syscall>
  801bdd:	83 c4 18             	add    $0x18,%esp
}
  801be0:	90                   	nop
  801be1:	c9                   	leave  
  801be2:	c3                   	ret    

00801be3 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801be3:	55                   	push   %ebp
  801be4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801be6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801be9:	8b 45 08             	mov    0x8(%ebp),%eax
  801bec:	6a 00                	push   $0x0
  801bee:	6a 00                	push   $0x0
  801bf0:	6a 00                	push   $0x0
  801bf2:	52                   	push   %edx
  801bf3:	50                   	push   %eax
  801bf4:	6a 08                	push   $0x8
  801bf6:	e8 45 ff ff ff       	call   801b40 <syscall>
  801bfb:	83 c4 18             	add    $0x18,%esp
}
  801bfe:	c9                   	leave  
  801bff:	c3                   	ret    

00801c00 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801c00:	55                   	push   %ebp
  801c01:	89 e5                	mov    %esp,%ebp
  801c03:	56                   	push   %esi
  801c04:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801c05:	8b 75 18             	mov    0x18(%ebp),%esi
  801c08:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801c0b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801c0e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c11:	8b 45 08             	mov    0x8(%ebp),%eax
  801c14:	56                   	push   %esi
  801c15:	53                   	push   %ebx
  801c16:	51                   	push   %ecx
  801c17:	52                   	push   %edx
  801c18:	50                   	push   %eax
  801c19:	6a 09                	push   $0x9
  801c1b:	e8 20 ff ff ff       	call   801b40 <syscall>
  801c20:	83 c4 18             	add    $0x18,%esp
}
  801c23:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801c26:	5b                   	pop    %ebx
  801c27:	5e                   	pop    %esi
  801c28:	5d                   	pop    %ebp
  801c29:	c3                   	ret    

00801c2a <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801c2a:	55                   	push   %ebp
  801c2b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801c2d:	6a 00                	push   $0x0
  801c2f:	6a 00                	push   $0x0
  801c31:	6a 00                	push   $0x0
  801c33:	6a 00                	push   $0x0
  801c35:	ff 75 08             	pushl  0x8(%ebp)
  801c38:	6a 0a                	push   $0xa
  801c3a:	e8 01 ff ff ff       	call   801b40 <syscall>
  801c3f:	83 c4 18             	add    $0x18,%esp
}
  801c42:	c9                   	leave  
  801c43:	c3                   	ret    

00801c44 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801c44:	55                   	push   %ebp
  801c45:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801c47:	6a 00                	push   $0x0
  801c49:	6a 00                	push   $0x0
  801c4b:	6a 00                	push   $0x0
  801c4d:	ff 75 0c             	pushl  0xc(%ebp)
  801c50:	ff 75 08             	pushl  0x8(%ebp)
  801c53:	6a 0b                	push   $0xb
  801c55:	e8 e6 fe ff ff       	call   801b40 <syscall>
  801c5a:	83 c4 18             	add    $0x18,%esp
}
  801c5d:	c9                   	leave  
  801c5e:	c3                   	ret    

00801c5f <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801c5f:	55                   	push   %ebp
  801c60:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801c62:	6a 00                	push   $0x0
  801c64:	6a 00                	push   $0x0
  801c66:	6a 00                	push   $0x0
  801c68:	6a 00                	push   $0x0
  801c6a:	6a 00                	push   $0x0
  801c6c:	6a 0c                	push   $0xc
  801c6e:	e8 cd fe ff ff       	call   801b40 <syscall>
  801c73:	83 c4 18             	add    $0x18,%esp
}
  801c76:	c9                   	leave  
  801c77:	c3                   	ret    

00801c78 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801c78:	55                   	push   %ebp
  801c79:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801c7b:	6a 00                	push   $0x0
  801c7d:	6a 00                	push   $0x0
  801c7f:	6a 00                	push   $0x0
  801c81:	6a 00                	push   $0x0
  801c83:	6a 00                	push   $0x0
  801c85:	6a 0d                	push   $0xd
  801c87:	e8 b4 fe ff ff       	call   801b40 <syscall>
  801c8c:	83 c4 18             	add    $0x18,%esp
}
  801c8f:	c9                   	leave  
  801c90:	c3                   	ret    

00801c91 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801c91:	55                   	push   %ebp
  801c92:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801c94:	6a 00                	push   $0x0
  801c96:	6a 00                	push   $0x0
  801c98:	6a 00                	push   $0x0
  801c9a:	6a 00                	push   $0x0
  801c9c:	6a 00                	push   $0x0
  801c9e:	6a 0e                	push   $0xe
  801ca0:	e8 9b fe ff ff       	call   801b40 <syscall>
  801ca5:	83 c4 18             	add    $0x18,%esp
}
  801ca8:	c9                   	leave  
  801ca9:	c3                   	ret    

00801caa <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801caa:	55                   	push   %ebp
  801cab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801cad:	6a 00                	push   $0x0
  801caf:	6a 00                	push   $0x0
  801cb1:	6a 00                	push   $0x0
  801cb3:	6a 00                	push   $0x0
  801cb5:	6a 00                	push   $0x0
  801cb7:	6a 0f                	push   $0xf
  801cb9:	e8 82 fe ff ff       	call   801b40 <syscall>
  801cbe:	83 c4 18             	add    $0x18,%esp
}
  801cc1:	c9                   	leave  
  801cc2:	c3                   	ret    

00801cc3 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801cc3:	55                   	push   %ebp
  801cc4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801cc6:	6a 00                	push   $0x0
  801cc8:	6a 00                	push   $0x0
  801cca:	6a 00                	push   $0x0
  801ccc:	6a 00                	push   $0x0
  801cce:	ff 75 08             	pushl  0x8(%ebp)
  801cd1:	6a 10                	push   $0x10
  801cd3:	e8 68 fe ff ff       	call   801b40 <syscall>
  801cd8:	83 c4 18             	add    $0x18,%esp
}
  801cdb:	c9                   	leave  
  801cdc:	c3                   	ret    

00801cdd <sys_scarce_memory>:

void sys_scarce_memory()
{
  801cdd:	55                   	push   %ebp
  801cde:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801ce0:	6a 00                	push   $0x0
  801ce2:	6a 00                	push   $0x0
  801ce4:	6a 00                	push   $0x0
  801ce6:	6a 00                	push   $0x0
  801ce8:	6a 00                	push   $0x0
  801cea:	6a 11                	push   $0x11
  801cec:	e8 4f fe ff ff       	call   801b40 <syscall>
  801cf1:	83 c4 18             	add    $0x18,%esp
}
  801cf4:	90                   	nop
  801cf5:	c9                   	leave  
  801cf6:	c3                   	ret    

00801cf7 <sys_cputc>:

void
sys_cputc(const char c)
{
  801cf7:	55                   	push   %ebp
  801cf8:	89 e5                	mov    %esp,%ebp
  801cfa:	83 ec 04             	sub    $0x4,%esp
  801cfd:	8b 45 08             	mov    0x8(%ebp),%eax
  801d00:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801d03:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801d07:	6a 00                	push   $0x0
  801d09:	6a 00                	push   $0x0
  801d0b:	6a 00                	push   $0x0
  801d0d:	6a 00                	push   $0x0
  801d0f:	50                   	push   %eax
  801d10:	6a 01                	push   $0x1
  801d12:	e8 29 fe ff ff       	call   801b40 <syscall>
  801d17:	83 c4 18             	add    $0x18,%esp
}
  801d1a:	90                   	nop
  801d1b:	c9                   	leave  
  801d1c:	c3                   	ret    

00801d1d <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801d1d:	55                   	push   %ebp
  801d1e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801d20:	6a 00                	push   $0x0
  801d22:	6a 00                	push   $0x0
  801d24:	6a 00                	push   $0x0
  801d26:	6a 00                	push   $0x0
  801d28:	6a 00                	push   $0x0
  801d2a:	6a 14                	push   $0x14
  801d2c:	e8 0f fe ff ff       	call   801b40 <syscall>
  801d31:	83 c4 18             	add    $0x18,%esp
}
  801d34:	90                   	nop
  801d35:	c9                   	leave  
  801d36:	c3                   	ret    

00801d37 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801d37:	55                   	push   %ebp
  801d38:	89 e5                	mov    %esp,%ebp
  801d3a:	83 ec 04             	sub    $0x4,%esp
  801d3d:	8b 45 10             	mov    0x10(%ebp),%eax
  801d40:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801d43:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801d46:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801d4a:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4d:	6a 00                	push   $0x0
  801d4f:	51                   	push   %ecx
  801d50:	52                   	push   %edx
  801d51:	ff 75 0c             	pushl  0xc(%ebp)
  801d54:	50                   	push   %eax
  801d55:	6a 15                	push   $0x15
  801d57:	e8 e4 fd ff ff       	call   801b40 <syscall>
  801d5c:	83 c4 18             	add    $0x18,%esp
}
  801d5f:	c9                   	leave  
  801d60:	c3                   	ret    

00801d61 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801d61:	55                   	push   %ebp
  801d62:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801d64:	8b 55 10             	mov    0x10(%ebp),%edx
  801d67:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d6a:	6a 00                	push   $0x0
  801d6c:	6a 00                	push   $0x0
  801d6e:	52                   	push   %edx
  801d6f:	50                   	push   %eax
  801d70:	ff 75 08             	pushl  0x8(%ebp)
  801d73:	6a 16                	push   $0x16
  801d75:	e8 c6 fd ff ff       	call   801b40 <syscall>
  801d7a:	83 c4 18             	add    $0x18,%esp
}
  801d7d:	c9                   	leave  
  801d7e:	c3                   	ret    

00801d7f <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801d7f:	55                   	push   %ebp
  801d80:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801d82:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d85:	8b 45 08             	mov    0x8(%ebp),%eax
  801d88:	6a 00                	push   $0x0
  801d8a:	6a 00                	push   $0x0
  801d8c:	6a 00                	push   $0x0
  801d8e:	52                   	push   %edx
  801d8f:	50                   	push   %eax
  801d90:	6a 17                	push   $0x17
  801d92:	e8 a9 fd ff ff       	call   801b40 <syscall>
  801d97:	83 c4 18             	add    $0x18,%esp
}
  801d9a:	c9                   	leave  
  801d9b:	c3                   	ret    

00801d9c <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801d9c:	55                   	push   %ebp
  801d9d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801d9f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801da2:	8b 45 08             	mov    0x8(%ebp),%eax
  801da5:	6a 00                	push   $0x0
  801da7:	6a 00                	push   $0x0
  801da9:	6a 00                	push   $0x0
  801dab:	52                   	push   %edx
  801dac:	50                   	push   %eax
  801dad:	6a 18                	push   $0x18
  801daf:	e8 8c fd ff ff       	call   801b40 <syscall>
  801db4:	83 c4 18             	add    $0x18,%esp
}
  801db7:	c9                   	leave  
  801db8:	c3                   	ret    

00801db9 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801db9:	55                   	push   %ebp
  801dba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801dbc:	8b 45 08             	mov    0x8(%ebp),%eax
  801dbf:	6a 00                	push   $0x0
  801dc1:	ff 75 14             	pushl  0x14(%ebp)
  801dc4:	ff 75 10             	pushl  0x10(%ebp)
  801dc7:	ff 75 0c             	pushl  0xc(%ebp)
  801dca:	50                   	push   %eax
  801dcb:	6a 19                	push   $0x19
  801dcd:	e8 6e fd ff ff       	call   801b40 <syscall>
  801dd2:	83 c4 18             	add    $0x18,%esp
}
  801dd5:	c9                   	leave  
  801dd6:	c3                   	ret    

00801dd7 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801dd7:	55                   	push   %ebp
  801dd8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801dda:	8b 45 08             	mov    0x8(%ebp),%eax
  801ddd:	6a 00                	push   $0x0
  801ddf:	6a 00                	push   $0x0
  801de1:	6a 00                	push   $0x0
  801de3:	6a 00                	push   $0x0
  801de5:	50                   	push   %eax
  801de6:	6a 1a                	push   $0x1a
  801de8:	e8 53 fd ff ff       	call   801b40 <syscall>
  801ded:	83 c4 18             	add    $0x18,%esp
}
  801df0:	90                   	nop
  801df1:	c9                   	leave  
  801df2:	c3                   	ret    

00801df3 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801df3:	55                   	push   %ebp
  801df4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801df6:	8b 45 08             	mov    0x8(%ebp),%eax
  801df9:	6a 00                	push   $0x0
  801dfb:	6a 00                	push   $0x0
  801dfd:	6a 00                	push   $0x0
  801dff:	6a 00                	push   $0x0
  801e01:	50                   	push   %eax
  801e02:	6a 1b                	push   $0x1b
  801e04:	e8 37 fd ff ff       	call   801b40 <syscall>
  801e09:	83 c4 18             	add    $0x18,%esp
}
  801e0c:	c9                   	leave  
  801e0d:	c3                   	ret    

00801e0e <sys_getenvid>:

int32 sys_getenvid(void)
{
  801e0e:	55                   	push   %ebp
  801e0f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801e11:	6a 00                	push   $0x0
  801e13:	6a 00                	push   $0x0
  801e15:	6a 00                	push   $0x0
  801e17:	6a 00                	push   $0x0
  801e19:	6a 00                	push   $0x0
  801e1b:	6a 05                	push   $0x5
  801e1d:	e8 1e fd ff ff       	call   801b40 <syscall>
  801e22:	83 c4 18             	add    $0x18,%esp
}
  801e25:	c9                   	leave  
  801e26:	c3                   	ret    

00801e27 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801e27:	55                   	push   %ebp
  801e28:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801e2a:	6a 00                	push   $0x0
  801e2c:	6a 00                	push   $0x0
  801e2e:	6a 00                	push   $0x0
  801e30:	6a 00                	push   $0x0
  801e32:	6a 00                	push   $0x0
  801e34:	6a 06                	push   $0x6
  801e36:	e8 05 fd ff ff       	call   801b40 <syscall>
  801e3b:	83 c4 18             	add    $0x18,%esp
}
  801e3e:	c9                   	leave  
  801e3f:	c3                   	ret    

00801e40 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801e40:	55                   	push   %ebp
  801e41:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801e43:	6a 00                	push   $0x0
  801e45:	6a 00                	push   $0x0
  801e47:	6a 00                	push   $0x0
  801e49:	6a 00                	push   $0x0
  801e4b:	6a 00                	push   $0x0
  801e4d:	6a 07                	push   $0x7
  801e4f:	e8 ec fc ff ff       	call   801b40 <syscall>
  801e54:	83 c4 18             	add    $0x18,%esp
}
  801e57:	c9                   	leave  
  801e58:	c3                   	ret    

00801e59 <sys_exit_env>:


void sys_exit_env(void)
{
  801e59:	55                   	push   %ebp
  801e5a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801e5c:	6a 00                	push   $0x0
  801e5e:	6a 00                	push   $0x0
  801e60:	6a 00                	push   $0x0
  801e62:	6a 00                	push   $0x0
  801e64:	6a 00                	push   $0x0
  801e66:	6a 1c                	push   $0x1c
  801e68:	e8 d3 fc ff ff       	call   801b40 <syscall>
  801e6d:	83 c4 18             	add    $0x18,%esp
}
  801e70:	90                   	nop
  801e71:	c9                   	leave  
  801e72:	c3                   	ret    

00801e73 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801e73:	55                   	push   %ebp
  801e74:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801e76:	6a 00                	push   $0x0
  801e78:	6a 00                	push   $0x0
  801e7a:	ff 75 10             	pushl  0x10(%ebp)
  801e7d:	ff 75 0c             	pushl  0xc(%ebp)
  801e80:	ff 75 08             	pushl  0x8(%ebp)
  801e83:	6a 13                	push   $0x13
  801e85:	e8 b6 fc ff ff       	call   801b40 <syscall>
  801e8a:	83 c4 18             	add    $0x18,%esp
	return ;
  801e8d:	90                   	nop
}
  801e8e:	c9                   	leave  
  801e8f:	c3                   	ret    

00801e90 <sys_rcr2>:
uint32 sys_rcr2()
{
  801e90:	55                   	push   %ebp
  801e91:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801e93:	6a 00                	push   $0x0
  801e95:	6a 00                	push   $0x0
  801e97:	6a 00                	push   $0x0
  801e99:	6a 00                	push   $0x0
  801e9b:	6a 00                	push   $0x0
  801e9d:	6a 1e                	push   $0x1e
  801e9f:	e8 9c fc ff ff       	call   801b40 <syscall>
  801ea4:	83 c4 18             	add    $0x18,%esp
}
  801ea7:	c9                   	leave  
  801ea8:	c3                   	ret    

00801ea9 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801ea9:	55                   	push   %ebp
  801eaa:	89 e5                	mov    %esp,%ebp
  801eac:	83 ec 04             	sub    $0x4,%esp
  801eaf:	8b 45 08             	mov    0x8(%ebp),%eax
  801eb2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801eb5:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801eb9:	6a 00                	push   $0x0
  801ebb:	6a 00                	push   $0x0
  801ebd:	6a 00                	push   $0x0
  801ebf:	6a 00                	push   $0x0
  801ec1:	50                   	push   %eax
  801ec2:	6a 1f                	push   $0x1f
  801ec4:	e8 77 fc ff ff       	call   801b40 <syscall>
  801ec9:	83 c4 18             	add    $0x18,%esp
	return ;
  801ecc:	90                   	nop
}
  801ecd:	c9                   	leave  
  801ece:	c3                   	ret    

00801ecf <rsttst>:
void rsttst()
{
  801ecf:	55                   	push   %ebp
  801ed0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801ed2:	6a 00                	push   $0x0
  801ed4:	6a 00                	push   $0x0
  801ed6:	6a 00                	push   $0x0
  801ed8:	6a 00                	push   $0x0
  801eda:	6a 00                	push   $0x0
  801edc:	6a 21                	push   $0x21
  801ede:	e8 5d fc ff ff       	call   801b40 <syscall>
  801ee3:	83 c4 18             	add    $0x18,%esp
	return ;
  801ee6:	90                   	nop
}
  801ee7:	c9                   	leave  
  801ee8:	c3                   	ret    

00801ee9 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801ee9:	55                   	push   %ebp
  801eea:	89 e5                	mov    %esp,%ebp
  801eec:	83 ec 04             	sub    $0x4,%esp
  801eef:	8b 45 14             	mov    0x14(%ebp),%eax
  801ef2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801ef5:	8b 55 18             	mov    0x18(%ebp),%edx
  801ef8:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801efc:	52                   	push   %edx
  801efd:	50                   	push   %eax
  801efe:	ff 75 10             	pushl  0x10(%ebp)
  801f01:	ff 75 0c             	pushl  0xc(%ebp)
  801f04:	ff 75 08             	pushl  0x8(%ebp)
  801f07:	6a 20                	push   $0x20
  801f09:	e8 32 fc ff ff       	call   801b40 <syscall>
  801f0e:	83 c4 18             	add    $0x18,%esp
	return ;
  801f11:	90                   	nop
}
  801f12:	c9                   	leave  
  801f13:	c3                   	ret    

00801f14 <chktst>:
void chktst(uint32 n)
{
  801f14:	55                   	push   %ebp
  801f15:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801f17:	6a 00                	push   $0x0
  801f19:	6a 00                	push   $0x0
  801f1b:	6a 00                	push   $0x0
  801f1d:	6a 00                	push   $0x0
  801f1f:	ff 75 08             	pushl  0x8(%ebp)
  801f22:	6a 22                	push   $0x22
  801f24:	e8 17 fc ff ff       	call   801b40 <syscall>
  801f29:	83 c4 18             	add    $0x18,%esp
	return ;
  801f2c:	90                   	nop
}
  801f2d:	c9                   	leave  
  801f2e:	c3                   	ret    

00801f2f <inctst>:

void inctst()
{
  801f2f:	55                   	push   %ebp
  801f30:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801f32:	6a 00                	push   $0x0
  801f34:	6a 00                	push   $0x0
  801f36:	6a 00                	push   $0x0
  801f38:	6a 00                	push   $0x0
  801f3a:	6a 00                	push   $0x0
  801f3c:	6a 23                	push   $0x23
  801f3e:	e8 fd fb ff ff       	call   801b40 <syscall>
  801f43:	83 c4 18             	add    $0x18,%esp
	return ;
  801f46:	90                   	nop
}
  801f47:	c9                   	leave  
  801f48:	c3                   	ret    

00801f49 <gettst>:
uint32 gettst()
{
  801f49:	55                   	push   %ebp
  801f4a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801f4c:	6a 00                	push   $0x0
  801f4e:	6a 00                	push   $0x0
  801f50:	6a 00                	push   $0x0
  801f52:	6a 00                	push   $0x0
  801f54:	6a 00                	push   $0x0
  801f56:	6a 24                	push   $0x24
  801f58:	e8 e3 fb ff ff       	call   801b40 <syscall>
  801f5d:	83 c4 18             	add    $0x18,%esp
}
  801f60:	c9                   	leave  
  801f61:	c3                   	ret    

00801f62 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801f62:	55                   	push   %ebp
  801f63:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801f65:	6a 00                	push   $0x0
  801f67:	6a 00                	push   $0x0
  801f69:	6a 00                	push   $0x0
  801f6b:	6a 00                	push   $0x0
  801f6d:	6a 00                	push   $0x0
  801f6f:	6a 25                	push   $0x25
  801f71:	e8 ca fb ff ff       	call   801b40 <syscall>
  801f76:	83 c4 18             	add    $0x18,%esp
  801f79:	a3 48 c0 50 04       	mov    %eax,0x450c048
	return uheapPlaceStrategy ;
  801f7e:	a1 48 c0 50 04       	mov    0x450c048,%eax
}
  801f83:	c9                   	leave  
  801f84:	c3                   	ret    

00801f85 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801f85:	55                   	push   %ebp
  801f86:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801f88:	8b 45 08             	mov    0x8(%ebp),%eax
  801f8b:	a3 48 c0 50 04       	mov    %eax,0x450c048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801f90:	6a 00                	push   $0x0
  801f92:	6a 00                	push   $0x0
  801f94:	6a 00                	push   $0x0
  801f96:	6a 00                	push   $0x0
  801f98:	ff 75 08             	pushl  0x8(%ebp)
  801f9b:	6a 26                	push   $0x26
  801f9d:	e8 9e fb ff ff       	call   801b40 <syscall>
  801fa2:	83 c4 18             	add    $0x18,%esp
	return ;
  801fa5:	90                   	nop
}
  801fa6:	c9                   	leave  
  801fa7:	c3                   	ret    

00801fa8 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801fa8:	55                   	push   %ebp
  801fa9:	89 e5                	mov    %esp,%ebp
  801fab:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801fac:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801faf:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801fb2:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fb5:	8b 45 08             	mov    0x8(%ebp),%eax
  801fb8:	6a 00                	push   $0x0
  801fba:	53                   	push   %ebx
  801fbb:	51                   	push   %ecx
  801fbc:	52                   	push   %edx
  801fbd:	50                   	push   %eax
  801fbe:	6a 27                	push   $0x27
  801fc0:	e8 7b fb ff ff       	call   801b40 <syscall>
  801fc5:	83 c4 18             	add    $0x18,%esp
}
  801fc8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801fcb:	c9                   	leave  
  801fcc:	c3                   	ret    

00801fcd <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801fcd:	55                   	push   %ebp
  801fce:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801fd0:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fd3:	8b 45 08             	mov    0x8(%ebp),%eax
  801fd6:	6a 00                	push   $0x0
  801fd8:	6a 00                	push   $0x0
  801fda:	6a 00                	push   $0x0
  801fdc:	52                   	push   %edx
  801fdd:	50                   	push   %eax
  801fde:	6a 28                	push   $0x28
  801fe0:	e8 5b fb ff ff       	call   801b40 <syscall>
  801fe5:	83 c4 18             	add    $0x18,%esp
}
  801fe8:	c9                   	leave  
  801fe9:	c3                   	ret    

00801fea <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801fea:	55                   	push   %ebp
  801feb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801fed:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ff0:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ff3:	8b 45 08             	mov    0x8(%ebp),%eax
  801ff6:	6a 00                	push   $0x0
  801ff8:	51                   	push   %ecx
  801ff9:	ff 75 10             	pushl  0x10(%ebp)
  801ffc:	52                   	push   %edx
  801ffd:	50                   	push   %eax
  801ffe:	6a 29                	push   $0x29
  802000:	e8 3b fb ff ff       	call   801b40 <syscall>
  802005:	83 c4 18             	add    $0x18,%esp
}
  802008:	c9                   	leave  
  802009:	c3                   	ret    

0080200a <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80200a:	55                   	push   %ebp
  80200b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80200d:	6a 00                	push   $0x0
  80200f:	6a 00                	push   $0x0
  802011:	ff 75 10             	pushl  0x10(%ebp)
  802014:	ff 75 0c             	pushl  0xc(%ebp)
  802017:	ff 75 08             	pushl  0x8(%ebp)
  80201a:	6a 12                	push   $0x12
  80201c:	e8 1f fb ff ff       	call   801b40 <syscall>
  802021:	83 c4 18             	add    $0x18,%esp
	return ;
  802024:	90                   	nop
}
  802025:	c9                   	leave  
  802026:	c3                   	ret    

00802027 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802027:	55                   	push   %ebp
  802028:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80202a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80202d:	8b 45 08             	mov    0x8(%ebp),%eax
  802030:	6a 00                	push   $0x0
  802032:	6a 00                	push   $0x0
  802034:	6a 00                	push   $0x0
  802036:	52                   	push   %edx
  802037:	50                   	push   %eax
  802038:	6a 2a                	push   $0x2a
  80203a:	e8 01 fb ff ff       	call   801b40 <syscall>
  80203f:	83 c4 18             	add    $0x18,%esp
	return;
  802042:	90                   	nop
}
  802043:	c9                   	leave  
  802044:	c3                   	ret    

00802045 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802045:	55                   	push   %ebp
  802046:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802048:	6a 00                	push   $0x0
  80204a:	6a 00                	push   $0x0
  80204c:	6a 00                	push   $0x0
  80204e:	6a 00                	push   $0x0
  802050:	6a 00                	push   $0x0
  802052:	6a 2b                	push   $0x2b
  802054:	e8 e7 fa ff ff       	call   801b40 <syscall>
  802059:	83 c4 18             	add    $0x18,%esp
}
  80205c:	c9                   	leave  
  80205d:	c3                   	ret    

0080205e <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80205e:	55                   	push   %ebp
  80205f:	89 e5                	mov    %esp,%ebp
  802061:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802064:	83 ec 04             	sub    $0x4,%esp
  802067:	68 28 2c 80 00       	push   $0x802c28
  80206c:	68 0a 01 00 00       	push   $0x10a
  802071:	68 38 2c 80 00       	push   $0x802c38
  802076:	e8 12 e9 ff ff       	call   80098d <_panic>

0080207b <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80207b:	55                   	push   %ebp
  80207c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80207e:	6a 00                	push   $0x0
  802080:	6a 00                	push   $0x0
  802082:	6a 00                	push   $0x0
  802084:	ff 75 0c             	pushl  0xc(%ebp)
  802087:	ff 75 08             	pushl  0x8(%ebp)
  80208a:	6a 33                	push   $0x33
  80208c:	e8 af fa ff ff       	call   801b40 <syscall>
  802091:	83 c4 18             	add    $0x18,%esp
	return;
  802094:	90                   	nop
}
  802095:	c9                   	leave  
  802096:	c3                   	ret    

00802097 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802097:	55                   	push   %ebp
  802098:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80209a:	6a 00                	push   $0x0
  80209c:	6a 00                	push   $0x0
  80209e:	6a 00                	push   $0x0
  8020a0:	ff 75 0c             	pushl  0xc(%ebp)
  8020a3:	ff 75 08             	pushl  0x8(%ebp)
  8020a6:	6a 34                	push   $0x34
  8020a8:	e8 93 fa ff ff       	call   801b40 <syscall>
  8020ad:	83 c4 18             	add    $0x18,%esp
	return ;
  8020b0:	90                   	nop
}
  8020b1:	c9                   	leave  
  8020b2:	c3                   	ret    
  8020b3:	90                   	nop

008020b4 <__udivdi3>:
  8020b4:	55                   	push   %ebp
  8020b5:	57                   	push   %edi
  8020b6:	56                   	push   %esi
  8020b7:	53                   	push   %ebx
  8020b8:	83 ec 1c             	sub    $0x1c,%esp
  8020bb:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8020bf:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8020c3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8020c7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8020cb:	89 ca                	mov    %ecx,%edx
  8020cd:	89 f8                	mov    %edi,%eax
  8020cf:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8020d3:	85 f6                	test   %esi,%esi
  8020d5:	75 2d                	jne    802104 <__udivdi3+0x50>
  8020d7:	39 cf                	cmp    %ecx,%edi
  8020d9:	77 65                	ja     802140 <__udivdi3+0x8c>
  8020db:	89 fd                	mov    %edi,%ebp
  8020dd:	85 ff                	test   %edi,%edi
  8020df:	75 0b                	jne    8020ec <__udivdi3+0x38>
  8020e1:	b8 01 00 00 00       	mov    $0x1,%eax
  8020e6:	31 d2                	xor    %edx,%edx
  8020e8:	f7 f7                	div    %edi
  8020ea:	89 c5                	mov    %eax,%ebp
  8020ec:	31 d2                	xor    %edx,%edx
  8020ee:	89 c8                	mov    %ecx,%eax
  8020f0:	f7 f5                	div    %ebp
  8020f2:	89 c1                	mov    %eax,%ecx
  8020f4:	89 d8                	mov    %ebx,%eax
  8020f6:	f7 f5                	div    %ebp
  8020f8:	89 cf                	mov    %ecx,%edi
  8020fa:	89 fa                	mov    %edi,%edx
  8020fc:	83 c4 1c             	add    $0x1c,%esp
  8020ff:	5b                   	pop    %ebx
  802100:	5e                   	pop    %esi
  802101:	5f                   	pop    %edi
  802102:	5d                   	pop    %ebp
  802103:	c3                   	ret    
  802104:	39 ce                	cmp    %ecx,%esi
  802106:	77 28                	ja     802130 <__udivdi3+0x7c>
  802108:	0f bd fe             	bsr    %esi,%edi
  80210b:	83 f7 1f             	xor    $0x1f,%edi
  80210e:	75 40                	jne    802150 <__udivdi3+0x9c>
  802110:	39 ce                	cmp    %ecx,%esi
  802112:	72 0a                	jb     80211e <__udivdi3+0x6a>
  802114:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802118:	0f 87 9e 00 00 00    	ja     8021bc <__udivdi3+0x108>
  80211e:	b8 01 00 00 00       	mov    $0x1,%eax
  802123:	89 fa                	mov    %edi,%edx
  802125:	83 c4 1c             	add    $0x1c,%esp
  802128:	5b                   	pop    %ebx
  802129:	5e                   	pop    %esi
  80212a:	5f                   	pop    %edi
  80212b:	5d                   	pop    %ebp
  80212c:	c3                   	ret    
  80212d:	8d 76 00             	lea    0x0(%esi),%esi
  802130:	31 ff                	xor    %edi,%edi
  802132:	31 c0                	xor    %eax,%eax
  802134:	89 fa                	mov    %edi,%edx
  802136:	83 c4 1c             	add    $0x1c,%esp
  802139:	5b                   	pop    %ebx
  80213a:	5e                   	pop    %esi
  80213b:	5f                   	pop    %edi
  80213c:	5d                   	pop    %ebp
  80213d:	c3                   	ret    
  80213e:	66 90                	xchg   %ax,%ax
  802140:	89 d8                	mov    %ebx,%eax
  802142:	f7 f7                	div    %edi
  802144:	31 ff                	xor    %edi,%edi
  802146:	89 fa                	mov    %edi,%edx
  802148:	83 c4 1c             	add    $0x1c,%esp
  80214b:	5b                   	pop    %ebx
  80214c:	5e                   	pop    %esi
  80214d:	5f                   	pop    %edi
  80214e:	5d                   	pop    %ebp
  80214f:	c3                   	ret    
  802150:	bd 20 00 00 00       	mov    $0x20,%ebp
  802155:	89 eb                	mov    %ebp,%ebx
  802157:	29 fb                	sub    %edi,%ebx
  802159:	89 f9                	mov    %edi,%ecx
  80215b:	d3 e6                	shl    %cl,%esi
  80215d:	89 c5                	mov    %eax,%ebp
  80215f:	88 d9                	mov    %bl,%cl
  802161:	d3 ed                	shr    %cl,%ebp
  802163:	89 e9                	mov    %ebp,%ecx
  802165:	09 f1                	or     %esi,%ecx
  802167:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80216b:	89 f9                	mov    %edi,%ecx
  80216d:	d3 e0                	shl    %cl,%eax
  80216f:	89 c5                	mov    %eax,%ebp
  802171:	89 d6                	mov    %edx,%esi
  802173:	88 d9                	mov    %bl,%cl
  802175:	d3 ee                	shr    %cl,%esi
  802177:	89 f9                	mov    %edi,%ecx
  802179:	d3 e2                	shl    %cl,%edx
  80217b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80217f:	88 d9                	mov    %bl,%cl
  802181:	d3 e8                	shr    %cl,%eax
  802183:	09 c2                	or     %eax,%edx
  802185:	89 d0                	mov    %edx,%eax
  802187:	89 f2                	mov    %esi,%edx
  802189:	f7 74 24 0c          	divl   0xc(%esp)
  80218d:	89 d6                	mov    %edx,%esi
  80218f:	89 c3                	mov    %eax,%ebx
  802191:	f7 e5                	mul    %ebp
  802193:	39 d6                	cmp    %edx,%esi
  802195:	72 19                	jb     8021b0 <__udivdi3+0xfc>
  802197:	74 0b                	je     8021a4 <__udivdi3+0xf0>
  802199:	89 d8                	mov    %ebx,%eax
  80219b:	31 ff                	xor    %edi,%edi
  80219d:	e9 58 ff ff ff       	jmp    8020fa <__udivdi3+0x46>
  8021a2:	66 90                	xchg   %ax,%ax
  8021a4:	8b 54 24 08          	mov    0x8(%esp),%edx
  8021a8:	89 f9                	mov    %edi,%ecx
  8021aa:	d3 e2                	shl    %cl,%edx
  8021ac:	39 c2                	cmp    %eax,%edx
  8021ae:	73 e9                	jae    802199 <__udivdi3+0xe5>
  8021b0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8021b3:	31 ff                	xor    %edi,%edi
  8021b5:	e9 40 ff ff ff       	jmp    8020fa <__udivdi3+0x46>
  8021ba:	66 90                	xchg   %ax,%ax
  8021bc:	31 c0                	xor    %eax,%eax
  8021be:	e9 37 ff ff ff       	jmp    8020fa <__udivdi3+0x46>
  8021c3:	90                   	nop

008021c4 <__umoddi3>:
  8021c4:	55                   	push   %ebp
  8021c5:	57                   	push   %edi
  8021c6:	56                   	push   %esi
  8021c7:	53                   	push   %ebx
  8021c8:	83 ec 1c             	sub    $0x1c,%esp
  8021cb:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8021cf:	8b 74 24 34          	mov    0x34(%esp),%esi
  8021d3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8021d7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8021db:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8021df:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8021e3:	89 f3                	mov    %esi,%ebx
  8021e5:	89 fa                	mov    %edi,%edx
  8021e7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8021eb:	89 34 24             	mov    %esi,(%esp)
  8021ee:	85 c0                	test   %eax,%eax
  8021f0:	75 1a                	jne    80220c <__umoddi3+0x48>
  8021f2:	39 f7                	cmp    %esi,%edi
  8021f4:	0f 86 a2 00 00 00    	jbe    80229c <__umoddi3+0xd8>
  8021fa:	89 c8                	mov    %ecx,%eax
  8021fc:	89 f2                	mov    %esi,%edx
  8021fe:	f7 f7                	div    %edi
  802200:	89 d0                	mov    %edx,%eax
  802202:	31 d2                	xor    %edx,%edx
  802204:	83 c4 1c             	add    $0x1c,%esp
  802207:	5b                   	pop    %ebx
  802208:	5e                   	pop    %esi
  802209:	5f                   	pop    %edi
  80220a:	5d                   	pop    %ebp
  80220b:	c3                   	ret    
  80220c:	39 f0                	cmp    %esi,%eax
  80220e:	0f 87 ac 00 00 00    	ja     8022c0 <__umoddi3+0xfc>
  802214:	0f bd e8             	bsr    %eax,%ebp
  802217:	83 f5 1f             	xor    $0x1f,%ebp
  80221a:	0f 84 ac 00 00 00    	je     8022cc <__umoddi3+0x108>
  802220:	bf 20 00 00 00       	mov    $0x20,%edi
  802225:	29 ef                	sub    %ebp,%edi
  802227:	89 fe                	mov    %edi,%esi
  802229:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80222d:	89 e9                	mov    %ebp,%ecx
  80222f:	d3 e0                	shl    %cl,%eax
  802231:	89 d7                	mov    %edx,%edi
  802233:	89 f1                	mov    %esi,%ecx
  802235:	d3 ef                	shr    %cl,%edi
  802237:	09 c7                	or     %eax,%edi
  802239:	89 e9                	mov    %ebp,%ecx
  80223b:	d3 e2                	shl    %cl,%edx
  80223d:	89 14 24             	mov    %edx,(%esp)
  802240:	89 d8                	mov    %ebx,%eax
  802242:	d3 e0                	shl    %cl,%eax
  802244:	89 c2                	mov    %eax,%edx
  802246:	8b 44 24 08          	mov    0x8(%esp),%eax
  80224a:	d3 e0                	shl    %cl,%eax
  80224c:	89 44 24 04          	mov    %eax,0x4(%esp)
  802250:	8b 44 24 08          	mov    0x8(%esp),%eax
  802254:	89 f1                	mov    %esi,%ecx
  802256:	d3 e8                	shr    %cl,%eax
  802258:	09 d0                	or     %edx,%eax
  80225a:	d3 eb                	shr    %cl,%ebx
  80225c:	89 da                	mov    %ebx,%edx
  80225e:	f7 f7                	div    %edi
  802260:	89 d3                	mov    %edx,%ebx
  802262:	f7 24 24             	mull   (%esp)
  802265:	89 c6                	mov    %eax,%esi
  802267:	89 d1                	mov    %edx,%ecx
  802269:	39 d3                	cmp    %edx,%ebx
  80226b:	0f 82 87 00 00 00    	jb     8022f8 <__umoddi3+0x134>
  802271:	0f 84 91 00 00 00    	je     802308 <__umoddi3+0x144>
  802277:	8b 54 24 04          	mov    0x4(%esp),%edx
  80227b:	29 f2                	sub    %esi,%edx
  80227d:	19 cb                	sbb    %ecx,%ebx
  80227f:	89 d8                	mov    %ebx,%eax
  802281:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802285:	d3 e0                	shl    %cl,%eax
  802287:	89 e9                	mov    %ebp,%ecx
  802289:	d3 ea                	shr    %cl,%edx
  80228b:	09 d0                	or     %edx,%eax
  80228d:	89 e9                	mov    %ebp,%ecx
  80228f:	d3 eb                	shr    %cl,%ebx
  802291:	89 da                	mov    %ebx,%edx
  802293:	83 c4 1c             	add    $0x1c,%esp
  802296:	5b                   	pop    %ebx
  802297:	5e                   	pop    %esi
  802298:	5f                   	pop    %edi
  802299:	5d                   	pop    %ebp
  80229a:	c3                   	ret    
  80229b:	90                   	nop
  80229c:	89 fd                	mov    %edi,%ebp
  80229e:	85 ff                	test   %edi,%edi
  8022a0:	75 0b                	jne    8022ad <__umoddi3+0xe9>
  8022a2:	b8 01 00 00 00       	mov    $0x1,%eax
  8022a7:	31 d2                	xor    %edx,%edx
  8022a9:	f7 f7                	div    %edi
  8022ab:	89 c5                	mov    %eax,%ebp
  8022ad:	89 f0                	mov    %esi,%eax
  8022af:	31 d2                	xor    %edx,%edx
  8022b1:	f7 f5                	div    %ebp
  8022b3:	89 c8                	mov    %ecx,%eax
  8022b5:	f7 f5                	div    %ebp
  8022b7:	89 d0                	mov    %edx,%eax
  8022b9:	e9 44 ff ff ff       	jmp    802202 <__umoddi3+0x3e>
  8022be:	66 90                	xchg   %ax,%ax
  8022c0:	89 c8                	mov    %ecx,%eax
  8022c2:	89 f2                	mov    %esi,%edx
  8022c4:	83 c4 1c             	add    $0x1c,%esp
  8022c7:	5b                   	pop    %ebx
  8022c8:	5e                   	pop    %esi
  8022c9:	5f                   	pop    %edi
  8022ca:	5d                   	pop    %ebp
  8022cb:	c3                   	ret    
  8022cc:	3b 04 24             	cmp    (%esp),%eax
  8022cf:	72 06                	jb     8022d7 <__umoddi3+0x113>
  8022d1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8022d5:	77 0f                	ja     8022e6 <__umoddi3+0x122>
  8022d7:	89 f2                	mov    %esi,%edx
  8022d9:	29 f9                	sub    %edi,%ecx
  8022db:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8022df:	89 14 24             	mov    %edx,(%esp)
  8022e2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8022e6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8022ea:	8b 14 24             	mov    (%esp),%edx
  8022ed:	83 c4 1c             	add    $0x1c,%esp
  8022f0:	5b                   	pop    %ebx
  8022f1:	5e                   	pop    %esi
  8022f2:	5f                   	pop    %edi
  8022f3:	5d                   	pop    %ebp
  8022f4:	c3                   	ret    
  8022f5:	8d 76 00             	lea    0x0(%esi),%esi
  8022f8:	2b 04 24             	sub    (%esp),%eax
  8022fb:	19 fa                	sbb    %edi,%edx
  8022fd:	89 d1                	mov    %edx,%ecx
  8022ff:	89 c6                	mov    %eax,%esi
  802301:	e9 71 ff ff ff       	jmp    802277 <__umoddi3+0xb3>
  802306:	66 90                	xchg   %ax,%ax
  802308:	39 44 24 04          	cmp    %eax,0x4(%esp)
  80230c:	72 ea                	jb     8022f8 <__umoddi3+0x134>
  80230e:	89 d9                	mov    %ebx,%ecx
  802310:	e9 62 ff ff ff       	jmp    802277 <__umoddi3+0xb3>
