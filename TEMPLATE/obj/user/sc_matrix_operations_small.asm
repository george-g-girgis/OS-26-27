
obj/user/sc_matrix_operations_small:     file format elf32-i386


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
  800031:	e8 e9 09 00 00       	call   800a1f <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
int64** MatrixMultiply(int **M1, int **M2, int NumOfElements);
int64** MatrixAddition(int **M1, int **M2, int NumOfElements);
int64** MatrixSubtraction(int **M1, int **M2, int NumOfElements);

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	53                   	push   %ebx
  80003c:	81 ec 34 01 00 00    	sub    $0x134,%esp
	char Line[255] ;
	char Chose ;
	int val =0 ;
  800042:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	int NumOfElements = 3;
  800049:	c7 45 d8 03 00 00 00 	movl   $0x3,-0x28(%ebp)
	int NumOfRep = 0;
  800050:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	do
	{
		val = 0;
  800057:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		NumOfElements = 3;
  80005e:	c7 45 d8 03 00 00 00 	movl   $0x3,-0x28(%ebp)
		//2012: lock the interrupt
		sys_lock_cons();
  800065:	e8 c2 28 00 00       	call   80292c <sys_lock_cons>
		{
			cprintf("\n");
  80006a:	83 ec 0c             	sub    $0xc,%esp
  80006d:	68 00 3b 80 00       	push   $0x803b00
  800072:	e8 04 0d 00 00       	call   800d7b <cprintf>
  800077:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  80007a:	83 ec 0c             	sub    $0xc,%esp
  80007d:	68 04 3b 80 00       	push   $0x803b04
  800082:	e8 f4 0c 00 00       	call   800d7b <cprintf>
  800087:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   MATRIX MULTIPLICATION    !!!\n");
  80008a:	83 ec 0c             	sub    $0xc,%esp
  80008d:	68 28 3b 80 00       	push   $0x803b28
  800092:	e8 e4 0c 00 00       	call   800d7b <cprintf>
  800097:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  80009a:	83 ec 0c             	sub    $0xc,%esp
  80009d:	68 04 3b 80 00       	push   $0x803b04
  8000a2:	e8 d4 0c 00 00       	call   800d7b <cprintf>
  8000a7:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  8000aa:	83 ec 0c             	sub    $0xc,%esp
  8000ad:	68 00 3b 80 00       	push   $0x803b00
  8000b2:	e8 c4 0c 00 00       	call   800d7b <cprintf>
  8000b7:	83 c4 10             	add    $0x10,%esp

			//readline("Enter the number of elements: ", Line);
			//NumOfElements = strtol(Line, NULL, 10) ;
			int NumOfElements = 600 ;						//Add & Sub
  8000ba:	c7 45 e8 58 02 00 00 	movl   $0x258,-0x18(%ebp)
			if (NumOfRep % 3 == 2) 	NumOfElements = 40 ;	//Mul
  8000c1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000c4:	b9 03 00 00 00       	mov    $0x3,%ecx
  8000c9:	99                   	cltd   
  8000ca:	f7 f9                	idiv   %ecx
  8000cc:	89 d0                	mov    %edx,%eax
  8000ce:	83 f8 02             	cmp    $0x2,%eax
  8000d1:	75 07                	jne    8000da <_main+0xa2>
  8000d3:	c7 45 e8 28 00 00 00 	movl   $0x28,-0x18(%ebp)
			cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  8000da:	83 ec 08             	sub    $0x8,%esp
  8000dd:	ff 75 e8             	pushl  -0x18(%ebp)
  8000e0:	68 4c 3b 80 00       	push   $0x803b4c
  8000e5:	e8 91 0c 00 00       	call   800d7b <cprintf>
  8000ea:	83 c4 10             	add    $0x10,%esp
			//		cprintf("a) Ascending\n") ;
			//		cprintf("b) Identical\n") ;
			//		cprintf("c) Semi random\n");
			do
			{
				cprintf("Select: ") ;
  8000ed:	83 ec 0c             	sub    $0xc,%esp
  8000f0:	68 6e 3b 80 00       	push   $0x803b6e
  8000f5:	e8 81 0c 00 00       	call   800d7b <cprintf>
  8000fa:	83 c4 10             	add    $0x10,%esp
				if (NumOfRep / 3 == 0) 		{ Chose = 'a'; cprintf("a) Ascending\n");}
  8000fd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800100:	83 c0 02             	add    $0x2,%eax
  800103:	83 f8 04             	cmp    $0x4,%eax
  800106:	77 16                	ja     80011e <_main+0xe6>
  800108:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
  80010c:	83 ec 0c             	sub    $0xc,%esp
  80010f:	68 77 3b 80 00       	push   $0x803b77
  800114:	e8 62 0c 00 00       	call   800d7b <cprintf>
  800119:	83 c4 10             	add    $0x10,%esp
  80011c:	eb 40                	jmp    80015e <_main+0x126>
				else if (NumOfRep/3 == 1) 	{ Chose = 'b'; cprintf("b) Identical\n");}
  80011e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800121:	83 e8 03             	sub    $0x3,%eax
  800124:	83 f8 02             	cmp    $0x2,%eax
  800127:	77 16                	ja     80013f <_main+0x107>
  800129:	c6 45 f7 62          	movb   $0x62,-0x9(%ebp)
  80012d:	83 ec 0c             	sub    $0xc,%esp
  800130:	68 85 3b 80 00       	push   $0x803b85
  800135:	e8 41 0c 00 00       	call   800d7b <cprintf>
  80013a:	83 c4 10             	add    $0x10,%esp
  80013d:	eb 1f                	jmp    80015e <_main+0x126>
				else if (NumOfRep/3 == 2) 	{ Chose = 'c'; cprintf("c) Semi random\n");}
  80013f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800142:	83 e8 06             	sub    $0x6,%eax
  800145:	83 f8 02             	cmp    $0x2,%eax
  800148:	77 14                	ja     80015e <_main+0x126>
  80014a:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
  80014e:	83 ec 0c             	sub    $0xc,%esp
  800151:	68 93 3b 80 00       	push   $0x803b93
  800156:	e8 20 0c 00 00       	call   800d7b <cprintf>
  80015b:	83 c4 10             	add    $0x10,%esp
				//			cputchar(Chose);
				//			cputchar('\n');
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  80015e:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  800162:	74 10                	je     800174 <_main+0x13c>
  800164:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800168:	74 0a                	je     800174 <_main+0x13c>
  80016a:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  80016e:	0f 85 79 ff ff ff    	jne    8000ed <_main+0xb5>

			if (Chose == 'b')
  800174:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800178:	75 07                	jne    800181 <_main+0x149>
			{
				//			readline("Enter the value to be initialized: ", Line);
				//			val = strtol(Line, NULL, 10) ;
				val = 1;
  80017a:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
			}
		}
		//2012: lock the interrupt
		sys_unlock_cons();
  800181:	e8 c0 27 00 00       	call   802946 <sys_unlock_cons>

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
  800186:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800189:	c1 e0 02             	shl    $0x2,%eax
  80018c:	83 ec 0c             	sub    $0xc,%esp
  80018f:	50                   	push   %eax
  800190:	e8 84 1b 00 00       	call   801d19 <malloc>
  800195:	83 c4 10             	add    $0x10,%esp
  800198:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		int **M2 = malloc(sizeof(int) * NumOfElements) ;
  80019b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80019e:	c1 e0 02             	shl    $0x2,%eax
  8001a1:	83 ec 0c             	sub    $0xc,%esp
  8001a4:	50                   	push   %eax
  8001a5:	e8 6f 1b 00 00       	call   801d19 <malloc>
  8001aa:	83 c4 10             	add    $0x10,%esp
  8001ad:	89 45 d0             	mov    %eax,-0x30(%ebp)

		for (int i = 0; i < NumOfElements; ++i)
  8001b0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8001b7:	eb 4b                	jmp    800204 <_main+0x1cc>
		{
			M1[i] = malloc(sizeof(int) * NumOfElements) ;
  8001b9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001bc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8001c3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8001c6:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  8001c9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001cc:	c1 e0 02             	shl    $0x2,%eax
  8001cf:	83 ec 0c             	sub    $0xc,%esp
  8001d2:	50                   	push   %eax
  8001d3:	e8 41 1b 00 00       	call   801d19 <malloc>
  8001d8:	83 c4 10             	add    $0x10,%esp
  8001db:	89 03                	mov    %eax,(%ebx)
			M2[i] = malloc(sizeof(int) * NumOfElements) ;
  8001dd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001e0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8001e7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8001ea:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  8001ed:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001f0:	c1 e0 02             	shl    $0x2,%eax
  8001f3:	83 ec 0c             	sub    $0xc,%esp
  8001f6:	50                   	push   %eax
  8001f7:	e8 1d 1b 00 00       	call   801d19 <malloc>
  8001fc:	83 c4 10             	add    $0x10,%esp
  8001ff:	89 03                	mov    %eax,(%ebx)
		sys_unlock_cons();

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
		int **M2 = malloc(sizeof(int) * NumOfElements) ;

		for (int i = 0; i < NumOfElements; ++i)
  800201:	ff 45 e4             	incl   -0x1c(%ebp)
  800204:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800207:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  80020a:	7c ad                	jl     8001b9 <_main+0x181>
			M1[i] = malloc(sizeof(int) * NumOfElements) ;
			M2[i] = malloc(sizeof(int) * NumOfElements) ;
		}

		int  i ;
		switch (Chose)
  80020c:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800210:	83 f8 62             	cmp    $0x62,%eax
  800213:	74 2e                	je     800243 <_main+0x20b>
  800215:	83 f8 63             	cmp    $0x63,%eax
  800218:	74 53                	je     80026d <_main+0x235>
  80021a:	83 f8 61             	cmp    $0x61,%eax
  80021d:	75 72                	jne    800291 <_main+0x259>
		{
		case 'a':
			InitializeAscending(M1, NumOfElements);
  80021f:	83 ec 08             	sub    $0x8,%esp
  800222:	ff 75 d8             	pushl  -0x28(%ebp)
  800225:	ff 75 d4             	pushl  -0x2c(%ebp)
  800228:	e8 bf 05 00 00       	call   8007ec <InitializeAscending>
  80022d:	83 c4 10             	add    $0x10,%esp
			InitializeAscending(M2, NumOfElements);
  800230:	83 ec 08             	sub    $0x8,%esp
  800233:	ff 75 d8             	pushl  -0x28(%ebp)
  800236:	ff 75 d0             	pushl  -0x30(%ebp)
  800239:	e8 ae 05 00 00       	call   8007ec <InitializeAscending>
  80023e:	83 c4 10             	add    $0x10,%esp
			break ;
  800241:	eb 70                	jmp    8002b3 <_main+0x27b>
		case 'b':
			InitializeIdentical(M1, NumOfElements, val);
  800243:	83 ec 04             	sub    $0x4,%esp
  800246:	ff 75 f0             	pushl  -0x10(%ebp)
  800249:	ff 75 d8             	pushl  -0x28(%ebp)
  80024c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80024f:	e8 e7 05 00 00       	call   80083b <InitializeIdentical>
  800254:	83 c4 10             	add    $0x10,%esp
			InitializeIdentical(M2, NumOfElements, val);
  800257:	83 ec 04             	sub    $0x4,%esp
  80025a:	ff 75 f0             	pushl  -0x10(%ebp)
  80025d:	ff 75 d8             	pushl  -0x28(%ebp)
  800260:	ff 75 d0             	pushl  -0x30(%ebp)
  800263:	e8 d3 05 00 00       	call   80083b <InitializeIdentical>
  800268:	83 c4 10             	add    $0x10,%esp
			break ;
  80026b:	eb 46                	jmp    8002b3 <_main+0x27b>
		case 'c':
			InitializeSemiRandom(M1, NumOfElements);
  80026d:	83 ec 08             	sub    $0x8,%esp
  800270:	ff 75 d8             	pushl  -0x28(%ebp)
  800273:	ff 75 d4             	pushl  -0x2c(%ebp)
  800276:	e8 0f 06 00 00       	call   80088a <InitializeSemiRandom>
  80027b:	83 c4 10             	add    $0x10,%esp
			InitializeSemiRandom(M2, NumOfElements);
  80027e:	83 ec 08             	sub    $0x8,%esp
  800281:	ff 75 d8             	pushl  -0x28(%ebp)
  800284:	ff 75 d0             	pushl  -0x30(%ebp)
  800287:	e8 fe 05 00 00       	call   80088a <InitializeSemiRandom>
  80028c:	83 c4 10             	add    $0x10,%esp
			//PrintElements(M1, NumOfElements);
			break ;
  80028f:	eb 22                	jmp    8002b3 <_main+0x27b>
		default:
			InitializeSemiRandom(M1, NumOfElements);
  800291:	83 ec 08             	sub    $0x8,%esp
  800294:	ff 75 d8             	pushl  -0x28(%ebp)
  800297:	ff 75 d4             	pushl  -0x2c(%ebp)
  80029a:	e8 eb 05 00 00       	call   80088a <InitializeSemiRandom>
  80029f:	83 c4 10             	add    $0x10,%esp
			InitializeSemiRandom(M2, NumOfElements);
  8002a2:	83 ec 08             	sub    $0x8,%esp
  8002a5:	ff 75 d8             	pushl  -0x28(%ebp)
  8002a8:	ff 75 d0             	pushl  -0x30(%ebp)
  8002ab:	e8 da 05 00 00       	call   80088a <InitializeSemiRandom>
  8002b0:	83 c4 10             	add    $0x10,%esp
		}

		sys_lock_cons();
  8002b3:	e8 74 26 00 00       	call   80292c <sys_lock_cons>
			//		cprintf("a) Addition       (+)\n") ;
			//		cprintf("b) Subtraction    (-)\n") ;
			//		cprintf("c) Multiplication (x)\n");
			do
			{
				cprintf("Select: ") ;
  8002b8:	83 ec 0c             	sub    $0xc,%esp
  8002bb:	68 6e 3b 80 00       	push   $0x803b6e
  8002c0:	e8 b6 0a 00 00       	call   800d7b <cprintf>
  8002c5:	83 c4 10             	add    $0x10,%esp
				if (NumOfRep % 3 == 0) 		{ Chose = 'a'; cprintf("a) Add (+) \n");}
  8002c8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8002cb:	b9 03 00 00 00       	mov    $0x3,%ecx
  8002d0:	99                   	cltd   
  8002d1:	f7 f9                	idiv   %ecx
  8002d3:	89 d0                	mov    %edx,%eax
  8002d5:	85 c0                	test   %eax,%eax
  8002d7:	75 16                	jne    8002ef <_main+0x2b7>
  8002d9:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
  8002dd:	83 ec 0c             	sub    $0xc,%esp
  8002e0:	68 a3 3b 80 00       	push   $0x803ba3
  8002e5:	e8 91 0a 00 00       	call   800d7b <cprintf>
  8002ea:	83 c4 10             	add    $0x10,%esp
  8002ed:	eb 4e                	jmp    80033d <_main+0x305>
				else if (NumOfRep%3 == 1) 	{ Chose = 'b'; cprintf("b) Sub (-) \n");}
  8002ef:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8002f2:	b9 03 00 00 00       	mov    $0x3,%ecx
  8002f7:	99                   	cltd   
  8002f8:	f7 f9                	idiv   %ecx
  8002fa:	89 d0                	mov    %edx,%eax
  8002fc:	83 f8 01             	cmp    $0x1,%eax
  8002ff:	75 16                	jne    800317 <_main+0x2df>
  800301:	c6 45 f7 62          	movb   $0x62,-0x9(%ebp)
  800305:	83 ec 0c             	sub    $0xc,%esp
  800308:	68 b0 3b 80 00       	push   $0x803bb0
  80030d:	e8 69 0a 00 00       	call   800d7b <cprintf>
  800312:	83 c4 10             	add    $0x10,%esp
  800315:	eb 26                	jmp    80033d <_main+0x305>
				else if (NumOfRep%3 == 2) 	{ Chose = 'c'; cprintf("c) Mul (x) \n");}
  800317:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80031a:	b9 03 00 00 00       	mov    $0x3,%ecx
  80031f:	99                   	cltd   
  800320:	f7 f9                	idiv   %ecx
  800322:	89 d0                	mov    %edx,%eax
  800324:	83 f8 02             	cmp    $0x2,%eax
  800327:	75 14                	jne    80033d <_main+0x305>
  800329:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
  80032d:	83 ec 0c             	sub    $0xc,%esp
  800330:	68 bd 3b 80 00       	push   $0x803bbd
  800335:	e8 41 0a 00 00       	call   800d7b <cprintf>
  80033a:	83 c4 10             	add    $0x10,%esp
				//			cputchar(Chose);
				//			cputchar('\n');
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  80033d:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  800341:	74 10                	je     800353 <_main+0x31b>
  800343:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800347:	74 0a                	je     800353 <_main+0x31b>
  800349:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  80034d:	0f 85 65 ff ff ff    	jne    8002b8 <_main+0x280>
		}
		sys_unlock_cons();
  800353:	e8 ee 25 00 00       	call   802946 <sys_unlock_cons>


		int64** Res = NULL ;
  800358:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
		switch (Chose)
  80035f:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800363:	83 f8 62             	cmp    $0x62,%eax
  800366:	74 23                	je     80038b <_main+0x353>
  800368:	83 f8 63             	cmp    $0x63,%eax
  80036b:	74 37                	je     8003a4 <_main+0x36c>
  80036d:	83 f8 61             	cmp    $0x61,%eax
  800370:	75 4b                	jne    8003bd <_main+0x385>
		{
		case 'a':
			Res = MatrixAddition(M1, M2, NumOfElements);
  800372:	83 ec 04             	sub    $0x4,%esp
  800375:	ff 75 d8             	pushl  -0x28(%ebp)
  800378:	ff 75 d0             	pushl  -0x30(%ebp)
  80037b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80037e:	e8 af 02 00 00       	call   800632 <MatrixAddition>
  800383:	83 c4 10             	add    $0x10,%esp
  800386:	89 45 e0             	mov    %eax,-0x20(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  800389:	eb 49                	jmp    8003d4 <_main+0x39c>
		case 'b':
			Res = MatrixSubtraction(M1, M2, NumOfElements);
  80038b:	83 ec 04             	sub    $0x4,%esp
  80038e:	ff 75 d8             	pushl  -0x28(%ebp)
  800391:	ff 75 d0             	pushl  -0x30(%ebp)
  800394:	ff 75 d4             	pushl  -0x2c(%ebp)
  800397:	e8 72 03 00 00       	call   80070e <MatrixSubtraction>
  80039c:	83 c4 10             	add    $0x10,%esp
  80039f:	89 45 e0             	mov    %eax,-0x20(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  8003a2:	eb 30                	jmp    8003d4 <_main+0x39c>
		case 'c':
			Res = MatrixMultiply(M1, M2, NumOfElements);
  8003a4:	83 ec 04             	sub    $0x4,%esp
  8003a7:	ff 75 d8             	pushl  -0x28(%ebp)
  8003aa:	ff 75 d0             	pushl  -0x30(%ebp)
  8003ad:	ff 75 d4             	pushl  -0x2c(%ebp)
  8003b0:	e8 2d 01 00 00       	call   8004e2 <MatrixMultiply>
  8003b5:	83 c4 10             	add    $0x10,%esp
  8003b8:	89 45 e0             	mov    %eax,-0x20(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  8003bb:	eb 17                	jmp    8003d4 <_main+0x39c>
		default:
			Res = MatrixAddition(M1, M2, NumOfElements);
  8003bd:	83 ec 04             	sub    $0x4,%esp
  8003c0:	ff 75 d8             	pushl  -0x28(%ebp)
  8003c3:	ff 75 d0             	pushl  -0x30(%ebp)
  8003c6:	ff 75 d4             	pushl  -0x2c(%ebp)
  8003c9:	e8 64 02 00 00       	call   800632 <MatrixAddition>
  8003ce:	83 c4 10             	add    $0x10,%esp
  8003d1:	89 45 e0             	mov    %eax,-0x20(%ebp)
			//PrintElements64(Res, NumOfElements);
		}


		sys_lock_cons();
  8003d4:	e8 53 25 00 00       	call   80292c <sys_lock_cons>
		{
			cprintf("Operation is COMPLETED.\n");
  8003d9:	83 ec 0c             	sub    $0xc,%esp
  8003dc:	68 ca 3b 80 00       	push   $0x803bca
  8003e1:	e8 95 09 00 00       	call   800d7b <cprintf>
  8003e6:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003e9:	e8 58 25 00 00       	call   802946 <sys_unlock_cons>

		for (int i = 0; i < NumOfElements; ++i)
  8003ee:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  8003f5:	eb 5a                	jmp    800451 <_main+0x419>
		{
			free(M1[i]);
  8003f7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8003fa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800401:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800404:	01 d0                	add    %edx,%eax
  800406:	8b 00                	mov    (%eax),%eax
  800408:	83 ec 0c             	sub    $0xc,%esp
  80040b:	50                   	push   %eax
  80040c:	e8 c4 1a 00 00       	call   801ed5 <free>
  800411:	83 c4 10             	add    $0x10,%esp
			free(M2[i]);
  800414:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800417:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80041e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  800421:	01 d0                	add    %edx,%eax
  800423:	8b 00                	mov    (%eax),%eax
  800425:	83 ec 0c             	sub    $0xc,%esp
  800428:	50                   	push   %eax
  800429:	e8 a7 1a 00 00       	call   801ed5 <free>
  80042e:	83 c4 10             	add    $0x10,%esp
			free(Res[i]);
  800431:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800434:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80043b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80043e:	01 d0                	add    %edx,%eax
  800440:	8b 00                	mov    (%eax),%eax
  800442:	83 ec 0c             	sub    $0xc,%esp
  800445:	50                   	push   %eax
  800446:	e8 8a 1a 00 00       	call   801ed5 <free>
  80044b:	83 c4 10             	add    $0x10,%esp
		{
			cprintf("Operation is COMPLETED.\n");
		}
		sys_unlock_cons();

		for (int i = 0; i < NumOfElements; ++i)
  80044e:	ff 45 dc             	incl   -0x24(%ebp)
  800451:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800454:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  800457:	7c 9e                	jl     8003f7 <_main+0x3bf>
		{
			free(M1[i]);
			free(M2[i]);
			free(Res[i]);
		}
		free(M1) ;
  800459:	83 ec 0c             	sub    $0xc,%esp
  80045c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80045f:	e8 71 1a 00 00       	call   801ed5 <free>
  800464:	83 c4 10             	add    $0x10,%esp
		free(M2) ;
  800467:	83 ec 0c             	sub    $0xc,%esp
  80046a:	ff 75 d0             	pushl  -0x30(%ebp)
  80046d:	e8 63 1a 00 00       	call   801ed5 <free>
  800472:	83 c4 10             	add    $0x10,%esp
		free(Res) ;
  800475:	83 ec 0c             	sub    $0xc,%esp
  800478:	ff 75 e0             	pushl  -0x20(%ebp)
  80047b:	e8 55 1a 00 00       	call   801ed5 <free>
  800480:	83 c4 10             	add    $0x10,%esp

		NumOfRep++ ;
  800483:	ff 45 ec             	incl   -0x14(%ebp)

		sys_lock_cons();
  800486:	e8 a1 24 00 00       	call   80292c <sys_lock_cons>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  80048b:	83 ec 0c             	sub    $0xc,%esp
  80048e:	68 e3 3b 80 00       	push   $0x803be3
  800493:	e8 e3 08 00 00       	call   800d7b <cprintf>
  800498:	83 c4 10             	add    $0x10,%esp
			if (NumOfRep == 3)
  80049b:	83 7d ec 03          	cmpl   $0x3,-0x14(%ebp)
  80049f:	75 06                	jne    8004a7 <_main+0x46f>
				Chose = 'n' ;
  8004a1:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
  8004a5:	eb 04                	jmp    8004ab <_main+0x473>
			else
				Chose = 'y' ;
  8004a7:	c6 45 f7 79          	movb   $0x79,-0x9(%ebp)
			cputchar(Chose);
  8004ab:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8004af:	83 ec 0c             	sub    $0xc,%esp
  8004b2:	50                   	push   %eax
  8004b3:	e8 25 05 00 00       	call   8009dd <cputchar>
  8004b8:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  8004bb:	83 ec 0c             	sub    $0xc,%esp
  8004be:	6a 0a                	push   $0xa
  8004c0:	e8 18 05 00 00       	call   8009dd <cputchar>
  8004c5:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004c8:	e8 79 24 00 00       	call   802946 <sys_unlock_cons>

	} while (Chose == 'y');
  8004cd:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8004d1:	0f 84 80 fb ff ff    	je     800057 <_main+0x1f>

	//To indicate that it's completed successfully
	inctst();
  8004d7:	e8 d0 27 00 00       	call   802cac <inctst>
}
  8004dc:	90                   	nop
  8004dd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8004e0:	c9                   	leave  
  8004e1:	c3                   	ret    

008004e2 <MatrixMultiply>:

///MATRIX MULTIPLICATION
int64** MatrixMultiply(int **M1, int **M2, int NumOfElements)
{
  8004e2:	55                   	push   %ebp
  8004e3:	89 e5                	mov    %esp,%ebp
  8004e5:	57                   	push   %edi
  8004e6:	56                   	push   %esi
  8004e7:	53                   	push   %ebx
  8004e8:	83 ec 2c             	sub    $0x2c,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  8004eb:	8b 45 10             	mov    0x10(%ebp),%eax
  8004ee:	c1 e0 03             	shl    $0x3,%eax
  8004f1:	83 ec 0c             	sub    $0xc,%esp
  8004f4:	50                   	push   %eax
  8004f5:	e8 1f 18 00 00       	call   801d19 <malloc>
  8004fa:	83 c4 10             	add    $0x10,%esp
  8004fd:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  800500:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800507:	eb 27                	jmp    800530 <MatrixMultiply+0x4e>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  800509:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80050c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800513:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800516:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  800519:	8b 45 10             	mov    0x10(%ebp),%eax
  80051c:	c1 e0 03             	shl    $0x3,%eax
  80051f:	83 ec 0c             	sub    $0xc,%esp
  800522:	50                   	push   %eax
  800523:	e8 f1 17 00 00       	call   801d19 <malloc>
  800528:	83 c4 10             	add    $0x10,%esp
  80052b:	89 03                	mov    %eax,(%ebx)

///MATRIX MULTIPLICATION
int64** MatrixMultiply(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  80052d:	ff 45 e4             	incl   -0x1c(%ebp)
  800530:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800533:	3b 45 10             	cmp    0x10(%ebp),%eax
  800536:	7c d1                	jl     800509 <MatrixMultiply+0x27>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800538:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80053f:	e9 d7 00 00 00       	jmp    80061b <MatrixMultiply+0x139>
	{
		for (int j = 0; j < NumOfElements; ++j)
  800544:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  80054b:	e9 bc 00 00 00       	jmp    80060c <MatrixMultiply+0x12a>
		{
			Res[i][j] = 0 ;
  800550:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800553:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80055a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80055d:	01 d0                	add    %edx,%eax
  80055f:	8b 00                	mov    (%eax),%eax
  800561:	8b 55 dc             	mov    -0x24(%ebp),%edx
  800564:	c1 e2 03             	shl    $0x3,%edx
  800567:	01 d0                	add    %edx,%eax
  800569:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80056f:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
			for (int k = 0; k < NumOfElements; ++k)
  800576:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  80057d:	eb 7e                	jmp    8005fd <MatrixMultiply+0x11b>
			{
				Res[i][j] += M1[i][k] * M2[k][j] ;
  80057f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800582:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800589:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80058c:	01 d0                	add    %edx,%eax
  80058e:	8b 00                	mov    (%eax),%eax
  800590:	8b 55 dc             	mov    -0x24(%ebp),%edx
  800593:	c1 e2 03             	shl    $0x3,%edx
  800596:	8d 34 10             	lea    (%eax,%edx,1),%esi
  800599:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80059c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005a3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005a6:	01 d0                	add    %edx,%eax
  8005a8:	8b 00                	mov    (%eax),%eax
  8005aa:	8b 55 dc             	mov    -0x24(%ebp),%edx
  8005ad:	c1 e2 03             	shl    $0x3,%edx
  8005b0:	01 d0                	add    %edx,%eax
  8005b2:	8b 08                	mov    (%eax),%ecx
  8005b4:	8b 58 04             	mov    0x4(%eax),%ebx
  8005b7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005ba:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c4:	01 d0                	add    %edx,%eax
  8005c6:	8b 00                	mov    (%eax),%eax
  8005c8:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8005cb:	c1 e2 02             	shl    $0x2,%edx
  8005ce:	01 d0                	add    %edx,%eax
  8005d0:	8b 10                	mov    (%eax),%edx
  8005d2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8005d5:	8d 3c 85 00 00 00 00 	lea    0x0(,%eax,4),%edi
  8005dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005df:	01 f8                	add    %edi,%eax
  8005e1:	8b 00                	mov    (%eax),%eax
  8005e3:	8b 7d dc             	mov    -0x24(%ebp),%edi
  8005e6:	c1 e7 02             	shl    $0x2,%edi
  8005e9:	01 f8                	add    %edi,%eax
  8005eb:	8b 00                	mov    (%eax),%eax
  8005ed:	0f af c2             	imul   %edx,%eax
  8005f0:	99                   	cltd   
  8005f1:	01 c8                	add    %ecx,%eax
  8005f3:	11 da                	adc    %ebx,%edx
  8005f5:	89 06                	mov    %eax,(%esi)
  8005f7:	89 56 04             	mov    %edx,0x4(%esi)
	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = 0 ;
			for (int k = 0; k < NumOfElements; ++k)
  8005fa:	ff 45 d8             	incl   -0x28(%ebp)
  8005fd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800600:	3b 45 10             	cmp    0x10(%ebp),%eax
  800603:	0f 8c 76 ff ff ff    	jl     80057f <MatrixMultiply+0x9d>
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  800609:	ff 45 dc             	incl   -0x24(%ebp)
  80060c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80060f:	3b 45 10             	cmp    0x10(%ebp),%eax
  800612:	0f 8c 38 ff ff ff    	jl     800550 <MatrixMultiply+0x6e>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800618:	ff 45 e0             	incl   -0x20(%ebp)
  80061b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80061e:	3b 45 10             	cmp    0x10(%ebp),%eax
  800621:	0f 8c 1d ff ff ff    	jl     800544 <MatrixMultiply+0x62>
			{
				Res[i][j] += M1[i][k] * M2[k][j] ;
			}
		}
	}
	return Res;
  800627:	8b 45 d4             	mov    -0x2c(%ebp),%eax
}
  80062a:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80062d:	5b                   	pop    %ebx
  80062e:	5e                   	pop    %esi
  80062f:	5f                   	pop    %edi
  800630:	5d                   	pop    %ebp
  800631:	c3                   	ret    

00800632 <MatrixAddition>:

///MATRIX ADDITION
int64** MatrixAddition(int **M1, int **M2, int NumOfElements)
{
  800632:	55                   	push   %ebp
  800633:	89 e5                	mov    %esp,%ebp
  800635:	53                   	push   %ebx
  800636:	83 ec 14             	sub    $0x14,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  800639:	8b 45 10             	mov    0x10(%ebp),%eax
  80063c:	c1 e0 03             	shl    $0x3,%eax
  80063f:	83 ec 0c             	sub    $0xc,%esp
  800642:	50                   	push   %eax
  800643:	e8 d1 16 00 00       	call   801d19 <malloc>
  800648:	83 c4 10             	add    $0x10,%esp
  80064b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  80064e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800655:	eb 27                	jmp    80067e <MatrixAddition+0x4c>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  800657:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80065a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800661:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800664:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  800667:	8b 45 10             	mov    0x10(%ebp),%eax
  80066a:	c1 e0 03             	shl    $0x3,%eax
  80066d:	83 ec 0c             	sub    $0xc,%esp
  800670:	50                   	push   %eax
  800671:	e8 a3 16 00 00       	call   801d19 <malloc>
  800676:	83 c4 10             	add    $0x10,%esp
  800679:	89 03                	mov    %eax,(%ebx)

///MATRIX ADDITION
int64** MatrixAddition(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  80067b:	ff 45 f4             	incl   -0xc(%ebp)
  80067e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800681:	3b 45 10             	cmp    0x10(%ebp),%eax
  800684:	7c d1                	jl     800657 <MatrixAddition+0x25>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800686:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80068d:	eb 6f                	jmp    8006fe <MatrixAddition+0xcc>
	{
		for (int j = 0; j < NumOfElements; ++j)
  80068f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800696:	eb 5b                	jmp    8006f3 <MatrixAddition+0xc1>
		{
			Res[i][j] = M1[i][j] + M2[i][j] ;
  800698:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80069b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006a2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8006a5:	01 d0                	add    %edx,%eax
  8006a7:	8b 00                	mov    (%eax),%eax
  8006a9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8006ac:	c1 e2 03             	shl    $0x3,%edx
  8006af:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
  8006b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006b5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8006bf:	01 d0                	add    %edx,%eax
  8006c1:	8b 00                	mov    (%eax),%eax
  8006c3:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8006c6:	c1 e2 02             	shl    $0x2,%edx
  8006c9:	01 d0                	add    %edx,%eax
  8006cb:	8b 10                	mov    (%eax),%edx
  8006cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006d0:	8d 1c 85 00 00 00 00 	lea    0x0(,%eax,4),%ebx
  8006d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006da:	01 d8                	add    %ebx,%eax
  8006dc:	8b 00                	mov    (%eax),%eax
  8006de:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8006e1:	c1 e3 02             	shl    $0x2,%ebx
  8006e4:	01 d8                	add    %ebx,%eax
  8006e6:	8b 00                	mov    (%eax),%eax
  8006e8:	01 d0                	add    %edx,%eax
  8006ea:	99                   	cltd   
  8006eb:	89 01                	mov    %eax,(%ecx)
  8006ed:	89 51 04             	mov    %edx,0x4(%ecx)
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  8006f0:	ff 45 ec             	incl   -0x14(%ebp)
  8006f3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8006f6:	3b 45 10             	cmp    0x10(%ebp),%eax
  8006f9:	7c 9d                	jl     800698 <MatrixAddition+0x66>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  8006fb:	ff 45 f0             	incl   -0x10(%ebp)
  8006fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800701:	3b 45 10             	cmp    0x10(%ebp),%eax
  800704:	7c 89                	jl     80068f <MatrixAddition+0x5d>
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = M1[i][j] + M2[i][j] ;
		}
	}
	return Res;
  800706:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  800709:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80070c:	c9                   	leave  
  80070d:	c3                   	ret    

0080070e <MatrixSubtraction>:

///MATRIX SUBTRACTION
int64** MatrixSubtraction(int **M1, int **M2, int NumOfElements)
{
  80070e:	55                   	push   %ebp
  80070f:	89 e5                	mov    %esp,%ebp
  800711:	53                   	push   %ebx
  800712:	83 ec 14             	sub    $0x14,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  800715:	8b 45 10             	mov    0x10(%ebp),%eax
  800718:	c1 e0 03             	shl    $0x3,%eax
  80071b:	83 ec 0c             	sub    $0xc,%esp
  80071e:	50                   	push   %eax
  80071f:	e8 f5 15 00 00       	call   801d19 <malloc>
  800724:	83 c4 10             	add    $0x10,%esp
  800727:	89 45 e8             	mov    %eax,-0x18(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  80072a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800731:	eb 27                	jmp    80075a <MatrixSubtraction+0x4c>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  800733:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800736:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80073d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800740:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  800743:	8b 45 10             	mov    0x10(%ebp),%eax
  800746:	c1 e0 03             	shl    $0x3,%eax
  800749:	83 ec 0c             	sub    $0xc,%esp
  80074c:	50                   	push   %eax
  80074d:	e8 c7 15 00 00       	call   801d19 <malloc>
  800752:	83 c4 10             	add    $0x10,%esp
  800755:	89 03                	mov    %eax,(%ebx)

///MATRIX SUBTRACTION
int64** MatrixSubtraction(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  800757:	ff 45 f4             	incl   -0xc(%ebp)
  80075a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80075d:	3b 45 10             	cmp    0x10(%ebp),%eax
  800760:	7c d1                	jl     800733 <MatrixSubtraction+0x25>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800762:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800769:	eb 71                	jmp    8007dc <MatrixSubtraction+0xce>
	{
		for (int j = 0; j < NumOfElements; ++j)
  80076b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800772:	eb 5d                	jmp    8007d1 <MatrixSubtraction+0xc3>
		{
			Res[i][j] = M1[i][j] - M2[i][j] ;
  800774:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800777:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80077e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800781:	01 d0                	add    %edx,%eax
  800783:	8b 00                	mov    (%eax),%eax
  800785:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800788:	c1 e2 03             	shl    $0x3,%edx
  80078b:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
  80078e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800791:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800798:	8b 45 08             	mov    0x8(%ebp),%eax
  80079b:	01 d0                	add    %edx,%eax
  80079d:	8b 00                	mov    (%eax),%eax
  80079f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8007a2:	c1 e2 02             	shl    $0x2,%edx
  8007a5:	01 d0                	add    %edx,%eax
  8007a7:	8b 10                	mov    (%eax),%edx
  8007a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007ac:	8d 1c 85 00 00 00 00 	lea    0x0(,%eax,4),%ebx
  8007b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007b6:	01 d8                	add    %ebx,%eax
  8007b8:	8b 00                	mov    (%eax),%eax
  8007ba:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8007bd:	c1 e3 02             	shl    $0x2,%ebx
  8007c0:	01 d8                	add    %ebx,%eax
  8007c2:	8b 00                	mov    (%eax),%eax
  8007c4:	29 c2                	sub    %eax,%edx
  8007c6:	89 d0                	mov    %edx,%eax
  8007c8:	99                   	cltd   
  8007c9:	89 01                	mov    %eax,(%ecx)
  8007cb:	89 51 04             	mov    %edx,0x4(%ecx)
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  8007ce:	ff 45 ec             	incl   -0x14(%ebp)
  8007d1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8007d4:	3b 45 10             	cmp    0x10(%ebp),%eax
  8007d7:	7c 9b                	jl     800774 <MatrixSubtraction+0x66>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  8007d9:	ff 45 f0             	incl   -0x10(%ebp)
  8007dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007df:	3b 45 10             	cmp    0x10(%ebp),%eax
  8007e2:	7c 87                	jl     80076b <MatrixSubtraction+0x5d>
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = M1[i][j] - M2[i][j] ;
		}
	}
	return Res;
  8007e4:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8007e7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007ea:	c9                   	leave  
  8007eb:	c3                   	ret    

008007ec <InitializeAscending>:

///Private Functions

void InitializeAscending(int **Elements, int NumOfElements)
{
  8007ec:	55                   	push   %ebp
  8007ed:	89 e5                	mov    %esp,%ebp
  8007ef:	83 ec 10             	sub    $0x10,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8007f2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8007f9:	eb 35                	jmp    800830 <InitializeAscending+0x44>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8007fb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  800802:	eb 21                	jmp    800825 <InitializeAscending+0x39>
		{
			(Elements)[i][j] = j ;
  800804:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800807:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80080e:	8b 45 08             	mov    0x8(%ebp),%eax
  800811:	01 d0                	add    %edx,%eax
  800813:	8b 00                	mov    (%eax),%eax
  800815:	8b 55 f8             	mov    -0x8(%ebp),%edx
  800818:	c1 e2 02             	shl    $0x2,%edx
  80081b:	01 c2                	add    %eax,%edx
  80081d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800820:	89 02                	mov    %eax,(%edx)
void InitializeAscending(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800822:	ff 45 f8             	incl   -0x8(%ebp)
  800825:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800828:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80082b:	7c d7                	jl     800804 <InitializeAscending+0x18>
///Private Functions

void InitializeAscending(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80082d:	ff 45 fc             	incl   -0x4(%ebp)
  800830:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800833:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800836:	7c c3                	jl     8007fb <InitializeAscending+0xf>
		for (j = 0 ; j < NumOfElements ; j++)
		{
			(Elements)[i][j] = j ;
		}
	}
}
  800838:	90                   	nop
  800839:	c9                   	leave  
  80083a:	c3                   	ret    

0080083b <InitializeIdentical>:

void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
  80083b:	55                   	push   %ebp
  80083c:	89 e5                	mov    %esp,%ebp
  80083e:	83 ec 10             	sub    $0x10,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800841:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800848:	eb 35                	jmp    80087f <InitializeIdentical+0x44>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80084a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  800851:	eb 21                	jmp    800874 <InitializeIdentical+0x39>
		{
			(Elements)[i][j] = value ;
  800853:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800856:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80085d:	8b 45 08             	mov    0x8(%ebp),%eax
  800860:	01 d0                	add    %edx,%eax
  800862:	8b 00                	mov    (%eax),%eax
  800864:	8b 55 f8             	mov    -0x8(%ebp),%edx
  800867:	c1 e2 02             	shl    $0x2,%edx
  80086a:	01 c2                	add    %eax,%edx
  80086c:	8b 45 10             	mov    0x10(%ebp),%eax
  80086f:	89 02                	mov    %eax,(%edx)
void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800871:	ff 45 f8             	incl   -0x8(%ebp)
  800874:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800877:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80087a:	7c d7                	jl     800853 <InitializeIdentical+0x18>
}

void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80087c:	ff 45 fc             	incl   -0x4(%ebp)
  80087f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800882:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800885:	7c c3                	jl     80084a <InitializeIdentical+0xf>
		for (j = 0 ; j < NumOfElements ; j++)
		{
			(Elements)[i][j] = value ;
		}
	}
}
  800887:	90                   	nop
  800888:	c9                   	leave  
  800889:	c3                   	ret    

0080088a <InitializeSemiRandom>:

void InitializeSemiRandom(int **Elements, int NumOfElements)
{
  80088a:	55                   	push   %ebp
  80088b:	89 e5                	mov    %esp,%ebp
  80088d:	53                   	push   %ebx
  80088e:	83 ec 20             	sub    $0x20,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800891:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  800898:	eb 56                	jmp    8008f0 <InitializeSemiRandom+0x66>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80089a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8008a1:	eb 42                	jmp    8008e5 <InitializeSemiRandom+0x5b>
		{
			(Elements)[i][j] =  RAND(0, NumOfElements) ;
  8008a3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8008a6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8008ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b0:	01 d0                	add    %edx,%eax
  8008b2:	8b 00                	mov    (%eax),%eax
  8008b4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008b7:	c1 e2 02             	shl    $0x2,%edx
  8008ba:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8008bd:	0f 31                	rdtsc  
  8008bf:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8008c2:	89 55 e8             	mov    %edx,-0x18(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8008c5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8008c8:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8008cb:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8008ce:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8008d1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8008d4:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8008d7:	ba 00 00 00 00       	mov    $0x0,%edx
  8008dc:	f7 f3                	div    %ebx
  8008de:	89 d0                	mov    %edx,%eax
  8008e0:	89 01                	mov    %eax,(%ecx)
void InitializeSemiRandom(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8008e2:	ff 45 f4             	incl   -0xc(%ebp)
  8008e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8008e8:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8008eb:	7c b6                	jl     8008a3 <InitializeSemiRandom+0x19>
}

void InitializeSemiRandom(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8008ed:	ff 45 f8             	incl   -0x8(%ebp)
  8008f0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8008f3:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8008f6:	7c a2                	jl     80089a <InitializeSemiRandom+0x10>
		{
			(Elements)[i][j] =  RAND(0, NumOfElements) ;
			//	cprintf("i=%d\n",i);
		}
	}
}
  8008f8:	90                   	nop
  8008f9:	83 c4 20             	add    $0x20,%esp
  8008fc:	5b                   	pop    %ebx
  8008fd:	5d                   	pop    %ebp
  8008fe:	c3                   	ret    

008008ff <PrintElements>:

void PrintElements(int **Elements, int NumOfElements)
{
  8008ff:	55                   	push   %ebp
  800900:	89 e5                	mov    %esp,%ebp
  800902:	83 ec 18             	sub    $0x18,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800905:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80090c:	eb 53                	jmp    800961 <PrintElements+0x62>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80090e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800915:	eb 2f                	jmp    800946 <PrintElements+0x47>
		{
			cprintf("%~%d, ",Elements[i][j]);
  800917:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80091a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800921:	8b 45 08             	mov    0x8(%ebp),%eax
  800924:	01 d0                	add    %edx,%eax
  800926:	8b 00                	mov    (%eax),%eax
  800928:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80092b:	c1 e2 02             	shl    $0x2,%edx
  80092e:	01 d0                	add    %edx,%eax
  800930:	8b 00                	mov    (%eax),%eax
  800932:	83 ec 08             	sub    $0x8,%esp
  800935:	50                   	push   %eax
  800936:	68 01 3c 80 00       	push   $0x803c01
  80093b:	e8 3b 04 00 00       	call   800d7b <cprintf>
  800940:	83 c4 10             	add    $0x10,%esp
void PrintElements(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800943:	ff 45 f0             	incl   -0x10(%ebp)
  800946:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800949:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80094c:	7c c9                	jl     800917 <PrintElements+0x18>
		{
			cprintf("%~%d, ",Elements[i][j]);
		}
		cprintf("%~\n");
  80094e:	83 ec 0c             	sub    $0xc,%esp
  800951:	68 08 3c 80 00       	push   $0x803c08
  800956:	e8 20 04 00 00       	call   800d7b <cprintf>
  80095b:	83 c4 10             	add    $0x10,%esp
}

void PrintElements(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80095e:	ff 45 f4             	incl   -0xc(%ebp)
  800961:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800964:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800967:	7c a5                	jl     80090e <PrintElements+0xf>
		{
			cprintf("%~%d, ",Elements[i][j]);
		}
		cprintf("%~\n");
	}
}
  800969:	90                   	nop
  80096a:	c9                   	leave  
  80096b:	c3                   	ret    

0080096c <PrintElements64>:

void PrintElements64(int64 **Elements, int NumOfElements)
{
  80096c:	55                   	push   %ebp
  80096d:	89 e5                	mov    %esp,%ebp
  80096f:	83 ec 18             	sub    $0x18,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800972:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800979:	eb 57                	jmp    8009d2 <PrintElements64+0x66>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80097b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800982:	eb 33                	jmp    8009b7 <PrintElements64+0x4b>
		{
			cprintf("%~%lld, ",Elements[i][j]);
  800984:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800987:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80098e:	8b 45 08             	mov    0x8(%ebp),%eax
  800991:	01 d0                	add    %edx,%eax
  800993:	8b 00                	mov    (%eax),%eax
  800995:	8b 55 f0             	mov    -0x10(%ebp),%edx
  800998:	c1 e2 03             	shl    $0x3,%edx
  80099b:	01 d0                	add    %edx,%eax
  80099d:	8b 50 04             	mov    0x4(%eax),%edx
  8009a0:	8b 00                	mov    (%eax),%eax
  8009a2:	83 ec 04             	sub    $0x4,%esp
  8009a5:	52                   	push   %edx
  8009a6:	50                   	push   %eax
  8009a7:	68 0c 3c 80 00       	push   $0x803c0c
  8009ac:	e8 ca 03 00 00       	call   800d7b <cprintf>
  8009b1:	83 c4 10             	add    $0x10,%esp
void PrintElements64(int64 **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8009b4:	ff 45 f0             	incl   -0x10(%ebp)
  8009b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009ba:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009bd:	7c c5                	jl     800984 <PrintElements64+0x18>
		{
			cprintf("%~%lld, ",Elements[i][j]);
		}
		cprintf("%~\n");
  8009bf:	83 ec 0c             	sub    $0xc,%esp
  8009c2:	68 08 3c 80 00       	push   $0x803c08
  8009c7:	e8 af 03 00 00       	call   800d7b <cprintf>
  8009cc:	83 c4 10             	add    $0x10,%esp
}

void PrintElements64(int64 **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8009cf:	ff 45 f4             	incl   -0xc(%ebp)
  8009d2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8009d5:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009d8:	7c a1                	jl     80097b <PrintElements64+0xf>
		{
			cprintf("%~%lld, ",Elements[i][j]);
		}
		cprintf("%~\n");
	}
}
  8009da:	90                   	nop
  8009db:	c9                   	leave  
  8009dc:	c3                   	ret    

008009dd <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8009dd:	55                   	push   %ebp
  8009de:	89 e5                	mov    %esp,%ebp
  8009e0:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8009e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e6:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8009e9:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8009ed:	83 ec 0c             	sub    $0xc,%esp
  8009f0:	50                   	push   %eax
  8009f1:	e8 7e 20 00 00       	call   802a74 <sys_cputc>
  8009f6:	83 c4 10             	add    $0x10,%esp
}
  8009f9:	90                   	nop
  8009fa:	c9                   	leave  
  8009fb:	c3                   	ret    

008009fc <getchar>:


int
getchar(void)
{
  8009fc:	55                   	push   %ebp
  8009fd:	89 e5                	mov    %esp,%ebp
  8009ff:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  800a02:	e8 0c 1f 00 00       	call   802913 <sys_cgetc>
  800a07:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800a0a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800a0e:	74 f2                	je     800a02 <getchar+0x6>
	return c;
  800a10:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a13:	c9                   	leave  
  800a14:	c3                   	ret    

00800a15 <iscons>:

int iscons(int fdnum)
{
  800a15:	55                   	push   %ebp
  800a16:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800a18:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800a1d:	5d                   	pop    %ebp
  800a1e:	c3                   	ret    

00800a1f <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800a1f:	55                   	push   %ebp
  800a20:	89 e5                	mov    %esp,%ebp
  800a22:	57                   	push   %edi
  800a23:	56                   	push   %esi
  800a24:	53                   	push   %ebx
  800a25:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800a2b:	e8 74 21 00 00       	call   802ba4 <sys_getenvindex>
  800a30:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800a33:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a36:	89 d0                	mov    %edx,%eax
  800a38:	c1 e0 03             	shl    $0x3,%eax
  800a3b:	01 d0                	add    %edx,%eax
  800a3d:	c1 e0 05             	shl    $0x5,%eax
  800a40:	01 d0                	add    %edx,%eax
  800a42:	c1 e0 04             	shl    $0x4,%eax
  800a45:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800a4a:	a3 20 50 80 00       	mov    %eax,0x805020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800a4f:	a1 20 50 80 00       	mov    0x805020,%eax
  800a54:	8a 40 10             	mov    0x10(%eax),%al
  800a57:	84 c0                	test   %al,%al
  800a59:	74 0d                	je     800a68 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800a5b:	a1 20 50 80 00       	mov    0x805020,%eax
  800a60:	83 c0 10             	add    $0x10,%eax
  800a63:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800a68:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a6c:	7e 0a                	jle    800a78 <libmain+0x59>
		binaryname = argv[0];
  800a6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a71:	8b 00                	mov    (%eax),%eax
  800a73:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  800a78:	83 ec 08             	sub    $0x8,%esp
  800a7b:	ff 75 0c             	pushl  0xc(%ebp)
  800a7e:	ff 75 08             	pushl  0x8(%ebp)
  800a81:	e8 b2 f5 ff ff       	call   800038 <_main>
  800a86:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800a89:	a1 00 50 80 00       	mov    0x805000,%eax
  800a8e:	85 c0                	test   %eax,%eax
  800a90:	0f 84 d3 01 00 00    	je     800c69 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800a96:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800a9c:	bb 93 3d 80 00       	mov    $0x803d93,%ebx
  800aa1:	ba 0e 00 00 00       	mov    $0xe,%edx
  800aa6:	89 c7                	mov    %eax,%edi
  800aa8:	89 de                	mov    %ebx,%esi
  800aaa:	89 d1                	mov    %edx,%ecx
  800aac:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800aae:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800ab4:	b9 56 00 00 00       	mov    $0x56,%ecx
  800ab9:	b0 00                	mov    $0x0,%al
  800abb:	89 d7                	mov    %edx,%edi
  800abd:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800abf:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800ac6:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800ac9:	83 ec 08             	sub    $0x8,%esp
  800acc:	50                   	push   %eax
  800acd:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800ad3:	50                   	push   %eax
  800ad4:	e8 cb 22 00 00       	call   802da4 <sys_utilities>
  800ad9:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800adc:	e8 4b 1e 00 00       	call   80292c <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800ae1:	83 ec 0c             	sub    $0xc,%esp
  800ae4:	68 30 3c 80 00       	push   $0x803c30
  800ae9:	e8 8d 02 00 00       	call   800d7b <cprintf>
  800aee:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800af1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800af4:	85 c0                	test   %eax,%eax
  800af6:	74 58                	je     800b50 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800af8:	e8 c5 22 00 00       	call   802dc2 <sys_get_optimal_num_faults>
  800afd:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800b00:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b06:	bb f7 3d 80 00       	mov    $0x803df7,%ebx
  800b0b:	ba 11 00 00 00       	mov    $0x11,%edx
  800b10:	89 c7                	mov    %eax,%edi
  800b12:	89 de                	mov    %ebx,%esi
  800b14:	89 d1                	mov    %edx,%ecx
  800b16:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800b18:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800b1b:	b9 53 00 00 00       	mov    $0x53,%ecx
  800b20:	b0 00                	mov    $0x0,%al
  800b22:	89 d7                	mov    %edx,%edi
  800b24:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800b26:	83 ec 08             	sub    $0x8,%esp
  800b29:	ff 75 dc             	pushl  -0x24(%ebp)
  800b2c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b32:	50                   	push   %eax
  800b33:	e8 6c 22 00 00       	call   802da4 <sys_utilities>
  800b38:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800b3b:	83 ec 08             	sub    $0x8,%esp
  800b3e:	ff 75 dc             	pushl  -0x24(%ebp)
  800b41:	68 58 3c 80 00       	push   $0x803c58
  800b46:	e8 30 02 00 00       	call   800d7b <cprintf>
  800b4b:	83 c4 10             	add    $0x10,%esp
  800b4e:	eb 59                	jmp    800ba9 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800b50:	a1 20 50 80 00       	mov    0x805020,%eax
  800b55:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800b5b:	a1 20 50 80 00       	mov    0x805020,%eax
  800b60:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800b66:	83 ec 04             	sub    $0x4,%esp
  800b69:	52                   	push   %edx
  800b6a:	50                   	push   %eax
  800b6b:	68 7c 3c 80 00       	push   $0x803c7c
  800b70:	e8 06 02 00 00       	call   800d7b <cprintf>
  800b75:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800b78:	a1 20 50 80 00       	mov    0x805020,%eax
  800b7d:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800b83:	a1 20 50 80 00       	mov    0x805020,%eax
  800b88:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800b8e:	a1 20 50 80 00       	mov    0x805020,%eax
  800b93:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800b99:	51                   	push   %ecx
  800b9a:	52                   	push   %edx
  800b9b:	50                   	push   %eax
  800b9c:	68 a8 3c 80 00       	push   $0x803ca8
  800ba1:	e8 d5 01 00 00       	call   800d7b <cprintf>
  800ba6:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800ba9:	a1 20 50 80 00       	mov    0x805020,%eax
  800bae:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800bb4:	83 ec 08             	sub    $0x8,%esp
  800bb7:	50                   	push   %eax
  800bb8:	68 05 3d 80 00       	push   $0x803d05
  800bbd:	e8 b9 01 00 00       	call   800d7b <cprintf>
  800bc2:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800bc5:	83 ec 0c             	sub    $0xc,%esp
  800bc8:	68 1e 3d 80 00       	push   $0x803d1e
  800bcd:	e8 a9 01 00 00       	call   800d7b <cprintf>
  800bd2:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800bd5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800bdc:	eb 28                	jmp    800c06 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800bde:	a1 20 50 80 00       	mov    0x805020,%eax
  800be3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800be6:	81 c2 74 04 00 00    	add    $0x474,%edx
  800bec:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800bef:	83 ec 04             	sub    $0x4,%esp
  800bf2:	50                   	push   %eax
  800bf3:	ff 75 e4             	pushl  -0x1c(%ebp)
  800bf6:	68 3a 3d 80 00       	push   $0x803d3a
  800bfb:	e8 7b 01 00 00       	call   800d7b <cprintf>
  800c00:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800c03:	ff 45 e4             	incl   -0x1c(%ebp)
  800c06:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800c0a:	7e d2                	jle    800bde <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800c0c:	83 ec 0c             	sub    $0xc,%esp
  800c0f:	68 49 3d 80 00       	push   $0x803d49
  800c14:	e8 62 01 00 00       	call   800d7b <cprintf>
  800c19:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800c1c:	a1 20 50 80 00       	mov    0x805020,%eax
  800c21:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800c27:	83 ec 08             	sub    $0x8,%esp
  800c2a:	50                   	push   %eax
  800c2b:	68 50 3d 80 00       	push   $0x803d50
  800c30:	e8 46 01 00 00       	call   800d7b <cprintf>
  800c35:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800c38:	a1 20 50 80 00       	mov    0x805020,%eax
  800c3d:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800c43:	83 ec 08             	sub    $0x8,%esp
  800c46:	50                   	push   %eax
  800c47:	68 70 3d 80 00       	push   $0x803d70
  800c4c:	e8 2a 01 00 00       	call   800d7b <cprintf>
  800c51:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800c54:	83 ec 0c             	sub    $0xc,%esp
  800c57:	68 30 3c 80 00       	push   $0x803c30
  800c5c:	e8 1a 01 00 00       	call   800d7b <cprintf>
  800c61:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800c64:	e8 dd 1c 00 00       	call   802946 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800c69:	e8 1f 00 00 00       	call   800c8d <exit>
}
  800c6e:	90                   	nop
  800c6f:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800c72:	5b                   	pop    %ebx
  800c73:	5e                   	pop    %esi
  800c74:	5f                   	pop    %edi
  800c75:	5d                   	pop    %ebp
  800c76:	c3                   	ret    

00800c77 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800c77:	55                   	push   %ebp
  800c78:	89 e5                	mov    %esp,%ebp
  800c7a:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800c7d:	83 ec 0c             	sub    $0xc,%esp
  800c80:	6a 00                	push   $0x0
  800c82:	e8 e9 1e 00 00       	call   802b70 <sys_destroy_env>
  800c87:	83 c4 10             	add    $0x10,%esp
}
  800c8a:	90                   	nop
  800c8b:	c9                   	leave  
  800c8c:	c3                   	ret    

00800c8d <exit>:

void
exit(void)
{
  800c8d:	55                   	push   %ebp
  800c8e:	89 e5                	mov    %esp,%ebp
  800c90:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800c93:	e8 3e 1f 00 00       	call   802bd6 <sys_exit_env>
}
  800c98:	90                   	nop
  800c99:	c9                   	leave  
  800c9a:	c3                   	ret    

00800c9b <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800c9b:	55                   	push   %ebp
  800c9c:	89 e5                	mov    %esp,%ebp
  800c9e:	53                   	push   %ebx
  800c9f:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800ca2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca5:	8b 00                	mov    (%eax),%eax
  800ca7:	8d 48 01             	lea    0x1(%eax),%ecx
  800caa:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cad:	89 0a                	mov    %ecx,(%edx)
  800caf:	8b 55 08             	mov    0x8(%ebp),%edx
  800cb2:	88 d1                	mov    %dl,%cl
  800cb4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cb7:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800cbb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cbe:	8b 00                	mov    (%eax),%eax
  800cc0:	3d ff 00 00 00       	cmp    $0xff,%eax
  800cc5:	75 30                	jne    800cf7 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800cc7:	8b 15 28 51 90 00    	mov    0x905128,%edx
  800ccd:	a0 40 50 90 00       	mov    0x905040,%al
  800cd2:	0f b6 c0             	movzbl %al,%eax
  800cd5:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800cd8:	8b 09                	mov    (%ecx),%ecx
  800cda:	89 cb                	mov    %ecx,%ebx
  800cdc:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800cdf:	83 c1 08             	add    $0x8,%ecx
  800ce2:	52                   	push   %edx
  800ce3:	50                   	push   %eax
  800ce4:	53                   	push   %ebx
  800ce5:	51                   	push   %ecx
  800ce6:	e8 fd 1b 00 00       	call   8028e8 <sys_cputs>
  800ceb:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800cee:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cf1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800cf7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cfa:	8b 40 04             	mov    0x4(%eax),%eax
  800cfd:	8d 50 01             	lea    0x1(%eax),%edx
  800d00:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d03:	89 50 04             	mov    %edx,0x4(%eax)
}
  800d06:	90                   	nop
  800d07:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800d0a:	c9                   	leave  
  800d0b:	c3                   	ret    

00800d0c <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800d0c:	55                   	push   %ebp
  800d0d:	89 e5                	mov    %esp,%ebp
  800d0f:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800d15:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800d1c:	00 00 00 
	b.cnt = 0;
  800d1f:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800d26:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800d29:	ff 75 0c             	pushl  0xc(%ebp)
  800d2c:	ff 75 08             	pushl  0x8(%ebp)
  800d2f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d35:	50                   	push   %eax
  800d36:	68 9b 0c 80 00       	push   $0x800c9b
  800d3b:	e8 5a 02 00 00       	call   800f9a <vprintfmt>
  800d40:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800d43:	8b 15 28 51 90 00    	mov    0x905128,%edx
  800d49:	a0 40 50 90 00       	mov    0x905040,%al
  800d4e:	0f b6 c0             	movzbl %al,%eax
  800d51:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800d57:	52                   	push   %edx
  800d58:	50                   	push   %eax
  800d59:	51                   	push   %ecx
  800d5a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d60:	83 c0 08             	add    $0x8,%eax
  800d63:	50                   	push   %eax
  800d64:	e8 7f 1b 00 00       	call   8028e8 <sys_cputs>
  800d69:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800d6c:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
	return b.cnt;
  800d73:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800d79:	c9                   	leave  
  800d7a:	c3                   	ret    

00800d7b <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800d7b:	55                   	push   %ebp
  800d7c:	89 e5                	mov    %esp,%ebp
  800d7e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d81:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	va_start(ap, fmt);
  800d88:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d8b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d91:	83 ec 08             	sub    $0x8,%esp
  800d94:	ff 75 f4             	pushl  -0xc(%ebp)
  800d97:	50                   	push   %eax
  800d98:	e8 6f ff ff ff       	call   800d0c <vcprintf>
  800d9d:	83 c4 10             	add    $0x10,%esp
  800da0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800da3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800da6:	c9                   	leave  
  800da7:	c3                   	ret    

00800da8 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800da8:	55                   	push   %ebp
  800da9:	89 e5                	mov    %esp,%ebp
  800dab:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800dae:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800db5:	8b 45 08             	mov    0x8(%ebp),%eax
  800db8:	c1 e0 08             	shl    $0x8,%eax
  800dbb:	a3 28 51 90 00       	mov    %eax,0x905128
	va_start(ap, fmt);
  800dc0:	8d 45 0c             	lea    0xc(%ebp),%eax
  800dc3:	83 c0 04             	add    $0x4,%eax
  800dc6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800dc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dcc:	83 ec 08             	sub    $0x8,%esp
  800dcf:	ff 75 f4             	pushl  -0xc(%ebp)
  800dd2:	50                   	push   %eax
  800dd3:	e8 34 ff ff ff       	call   800d0c <vcprintf>
  800dd8:	83 c4 10             	add    $0x10,%esp
  800ddb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800dde:	c7 05 28 51 90 00 00 	movl   $0x700,0x905128
  800de5:	07 00 00 

	return cnt;
  800de8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800deb:	c9                   	leave  
  800dec:	c3                   	ret    

00800ded <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800ded:	55                   	push   %ebp
  800dee:	89 e5                	mov    %esp,%ebp
  800df0:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800df3:	e8 34 1b 00 00       	call   80292c <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800df8:	8d 45 0c             	lea    0xc(%ebp),%eax
  800dfb:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800dfe:	8b 45 08             	mov    0x8(%ebp),%eax
  800e01:	83 ec 08             	sub    $0x8,%esp
  800e04:	ff 75 f4             	pushl  -0xc(%ebp)
  800e07:	50                   	push   %eax
  800e08:	e8 ff fe ff ff       	call   800d0c <vcprintf>
  800e0d:	83 c4 10             	add    $0x10,%esp
  800e10:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800e13:	e8 2e 1b 00 00       	call   802946 <sys_unlock_cons>
	return cnt;
  800e18:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e1b:	c9                   	leave  
  800e1c:	c3                   	ret    

00800e1d <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800e1d:	55                   	push   %ebp
  800e1e:	89 e5                	mov    %esp,%ebp
  800e20:	53                   	push   %ebx
  800e21:	83 ec 14             	sub    $0x14,%esp
  800e24:	8b 45 10             	mov    0x10(%ebp),%eax
  800e27:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e2a:	8b 45 14             	mov    0x14(%ebp),%eax
  800e2d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800e30:	8b 45 18             	mov    0x18(%ebp),%eax
  800e33:	ba 00 00 00 00       	mov    $0x0,%edx
  800e38:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800e3b:	77 55                	ja     800e92 <printnum+0x75>
  800e3d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800e40:	72 05                	jb     800e47 <printnum+0x2a>
  800e42:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800e45:	77 4b                	ja     800e92 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800e47:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800e4a:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800e4d:	8b 45 18             	mov    0x18(%ebp),%eax
  800e50:	ba 00 00 00 00       	mov    $0x0,%edx
  800e55:	52                   	push   %edx
  800e56:	50                   	push   %eax
  800e57:	ff 75 f4             	pushl  -0xc(%ebp)
  800e5a:	ff 75 f0             	pushl  -0x10(%ebp)
  800e5d:	e8 1e 2a 00 00       	call   803880 <__udivdi3>
  800e62:	83 c4 10             	add    $0x10,%esp
  800e65:	83 ec 04             	sub    $0x4,%esp
  800e68:	ff 75 20             	pushl  0x20(%ebp)
  800e6b:	53                   	push   %ebx
  800e6c:	ff 75 18             	pushl  0x18(%ebp)
  800e6f:	52                   	push   %edx
  800e70:	50                   	push   %eax
  800e71:	ff 75 0c             	pushl  0xc(%ebp)
  800e74:	ff 75 08             	pushl  0x8(%ebp)
  800e77:	e8 a1 ff ff ff       	call   800e1d <printnum>
  800e7c:	83 c4 20             	add    $0x20,%esp
  800e7f:	eb 1a                	jmp    800e9b <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800e81:	83 ec 08             	sub    $0x8,%esp
  800e84:	ff 75 0c             	pushl  0xc(%ebp)
  800e87:	ff 75 20             	pushl  0x20(%ebp)
  800e8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8d:	ff d0                	call   *%eax
  800e8f:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800e92:	ff 4d 1c             	decl   0x1c(%ebp)
  800e95:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800e99:	7f e6                	jg     800e81 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800e9b:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800e9e:	bb 00 00 00 00       	mov    $0x0,%ebx
  800ea3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ea6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ea9:	53                   	push   %ebx
  800eaa:	51                   	push   %ecx
  800eab:	52                   	push   %edx
  800eac:	50                   	push   %eax
  800ead:	e8 de 2a 00 00       	call   803990 <__umoddi3>
  800eb2:	83 c4 10             	add    $0x10,%esp
  800eb5:	05 74 40 80 00       	add    $0x804074,%eax
  800eba:	8a 00                	mov    (%eax),%al
  800ebc:	0f be c0             	movsbl %al,%eax
  800ebf:	83 ec 08             	sub    $0x8,%esp
  800ec2:	ff 75 0c             	pushl  0xc(%ebp)
  800ec5:	50                   	push   %eax
  800ec6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec9:	ff d0                	call   *%eax
  800ecb:	83 c4 10             	add    $0x10,%esp
}
  800ece:	90                   	nop
  800ecf:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ed2:	c9                   	leave  
  800ed3:	c3                   	ret    

00800ed4 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800ed4:	55                   	push   %ebp
  800ed5:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800ed7:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800edb:	7e 1c                	jle    800ef9 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800edd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee0:	8b 00                	mov    (%eax),%eax
  800ee2:	8d 50 08             	lea    0x8(%eax),%edx
  800ee5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee8:	89 10                	mov    %edx,(%eax)
  800eea:	8b 45 08             	mov    0x8(%ebp),%eax
  800eed:	8b 00                	mov    (%eax),%eax
  800eef:	83 e8 08             	sub    $0x8,%eax
  800ef2:	8b 50 04             	mov    0x4(%eax),%edx
  800ef5:	8b 00                	mov    (%eax),%eax
  800ef7:	eb 40                	jmp    800f39 <getuint+0x65>
	else if (lflag)
  800ef9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800efd:	74 1e                	je     800f1d <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800eff:	8b 45 08             	mov    0x8(%ebp),%eax
  800f02:	8b 00                	mov    (%eax),%eax
  800f04:	8d 50 04             	lea    0x4(%eax),%edx
  800f07:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0a:	89 10                	mov    %edx,(%eax)
  800f0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0f:	8b 00                	mov    (%eax),%eax
  800f11:	83 e8 04             	sub    $0x4,%eax
  800f14:	8b 00                	mov    (%eax),%eax
  800f16:	ba 00 00 00 00       	mov    $0x0,%edx
  800f1b:	eb 1c                	jmp    800f39 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800f1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f20:	8b 00                	mov    (%eax),%eax
  800f22:	8d 50 04             	lea    0x4(%eax),%edx
  800f25:	8b 45 08             	mov    0x8(%ebp),%eax
  800f28:	89 10                	mov    %edx,(%eax)
  800f2a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2d:	8b 00                	mov    (%eax),%eax
  800f2f:	83 e8 04             	sub    $0x4,%eax
  800f32:	8b 00                	mov    (%eax),%eax
  800f34:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800f39:	5d                   	pop    %ebp
  800f3a:	c3                   	ret    

00800f3b <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800f3b:	55                   	push   %ebp
  800f3c:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800f3e:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800f42:	7e 1c                	jle    800f60 <getint+0x25>
		return va_arg(*ap, long long);
  800f44:	8b 45 08             	mov    0x8(%ebp),%eax
  800f47:	8b 00                	mov    (%eax),%eax
  800f49:	8d 50 08             	lea    0x8(%eax),%edx
  800f4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4f:	89 10                	mov    %edx,(%eax)
  800f51:	8b 45 08             	mov    0x8(%ebp),%eax
  800f54:	8b 00                	mov    (%eax),%eax
  800f56:	83 e8 08             	sub    $0x8,%eax
  800f59:	8b 50 04             	mov    0x4(%eax),%edx
  800f5c:	8b 00                	mov    (%eax),%eax
  800f5e:	eb 38                	jmp    800f98 <getint+0x5d>
	else if (lflag)
  800f60:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f64:	74 1a                	je     800f80 <getint+0x45>
		return va_arg(*ap, long);
  800f66:	8b 45 08             	mov    0x8(%ebp),%eax
  800f69:	8b 00                	mov    (%eax),%eax
  800f6b:	8d 50 04             	lea    0x4(%eax),%edx
  800f6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f71:	89 10                	mov    %edx,(%eax)
  800f73:	8b 45 08             	mov    0x8(%ebp),%eax
  800f76:	8b 00                	mov    (%eax),%eax
  800f78:	83 e8 04             	sub    $0x4,%eax
  800f7b:	8b 00                	mov    (%eax),%eax
  800f7d:	99                   	cltd   
  800f7e:	eb 18                	jmp    800f98 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800f80:	8b 45 08             	mov    0x8(%ebp),%eax
  800f83:	8b 00                	mov    (%eax),%eax
  800f85:	8d 50 04             	lea    0x4(%eax),%edx
  800f88:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8b:	89 10                	mov    %edx,(%eax)
  800f8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f90:	8b 00                	mov    (%eax),%eax
  800f92:	83 e8 04             	sub    $0x4,%eax
  800f95:	8b 00                	mov    (%eax),%eax
  800f97:	99                   	cltd   
}
  800f98:	5d                   	pop    %ebp
  800f99:	c3                   	ret    

00800f9a <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800f9a:	55                   	push   %ebp
  800f9b:	89 e5                	mov    %esp,%ebp
  800f9d:	56                   	push   %esi
  800f9e:	53                   	push   %ebx
  800f9f:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800fa2:	eb 17                	jmp    800fbb <vprintfmt+0x21>
			if (ch == '\0')
  800fa4:	85 db                	test   %ebx,%ebx
  800fa6:	0f 84 c1 03 00 00    	je     80136d <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800fac:	83 ec 08             	sub    $0x8,%esp
  800faf:	ff 75 0c             	pushl  0xc(%ebp)
  800fb2:	53                   	push   %ebx
  800fb3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb6:	ff d0                	call   *%eax
  800fb8:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800fbb:	8b 45 10             	mov    0x10(%ebp),%eax
  800fbe:	8d 50 01             	lea    0x1(%eax),%edx
  800fc1:	89 55 10             	mov    %edx,0x10(%ebp)
  800fc4:	8a 00                	mov    (%eax),%al
  800fc6:	0f b6 d8             	movzbl %al,%ebx
  800fc9:	83 fb 25             	cmp    $0x25,%ebx
  800fcc:	75 d6                	jne    800fa4 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800fce:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800fd2:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800fd9:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800fe0:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800fe7:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800fee:	8b 45 10             	mov    0x10(%ebp),%eax
  800ff1:	8d 50 01             	lea    0x1(%eax),%edx
  800ff4:	89 55 10             	mov    %edx,0x10(%ebp)
  800ff7:	8a 00                	mov    (%eax),%al
  800ff9:	0f b6 d8             	movzbl %al,%ebx
  800ffc:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800fff:	83 f8 5b             	cmp    $0x5b,%eax
  801002:	0f 87 3d 03 00 00    	ja     801345 <vprintfmt+0x3ab>
  801008:	8b 04 85 98 40 80 00 	mov    0x804098(,%eax,4),%eax
  80100f:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  801011:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  801015:	eb d7                	jmp    800fee <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  801017:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80101b:	eb d1                	jmp    800fee <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80101d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  801024:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801027:	89 d0                	mov    %edx,%eax
  801029:	c1 e0 02             	shl    $0x2,%eax
  80102c:	01 d0                	add    %edx,%eax
  80102e:	01 c0                	add    %eax,%eax
  801030:	01 d8                	add    %ebx,%eax
  801032:	83 e8 30             	sub    $0x30,%eax
  801035:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  801038:	8b 45 10             	mov    0x10(%ebp),%eax
  80103b:	8a 00                	mov    (%eax),%al
  80103d:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  801040:	83 fb 2f             	cmp    $0x2f,%ebx
  801043:	7e 3e                	jle    801083 <vprintfmt+0xe9>
  801045:	83 fb 39             	cmp    $0x39,%ebx
  801048:	7f 39                	jg     801083 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80104a:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80104d:	eb d5                	jmp    801024 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80104f:	8b 45 14             	mov    0x14(%ebp),%eax
  801052:	83 c0 04             	add    $0x4,%eax
  801055:	89 45 14             	mov    %eax,0x14(%ebp)
  801058:	8b 45 14             	mov    0x14(%ebp),%eax
  80105b:	83 e8 04             	sub    $0x4,%eax
  80105e:	8b 00                	mov    (%eax),%eax
  801060:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  801063:	eb 1f                	jmp    801084 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  801065:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801069:	79 83                	jns    800fee <vprintfmt+0x54>
				width = 0;
  80106b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  801072:	e9 77 ff ff ff       	jmp    800fee <vprintfmt+0x54>

		case '#':
			altflag = 1;
  801077:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80107e:	e9 6b ff ff ff       	jmp    800fee <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  801083:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  801084:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801088:	0f 89 60 ff ff ff    	jns    800fee <vprintfmt+0x54>
				width = precision, precision = -1;
  80108e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801091:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801094:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80109b:	e9 4e ff ff ff       	jmp    800fee <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8010a0:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8010a3:	e9 46 ff ff ff       	jmp    800fee <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8010a8:	8b 45 14             	mov    0x14(%ebp),%eax
  8010ab:	83 c0 04             	add    $0x4,%eax
  8010ae:	89 45 14             	mov    %eax,0x14(%ebp)
  8010b1:	8b 45 14             	mov    0x14(%ebp),%eax
  8010b4:	83 e8 04             	sub    $0x4,%eax
  8010b7:	8b 00                	mov    (%eax),%eax
  8010b9:	83 ec 08             	sub    $0x8,%esp
  8010bc:	ff 75 0c             	pushl  0xc(%ebp)
  8010bf:	50                   	push   %eax
  8010c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c3:	ff d0                	call   *%eax
  8010c5:	83 c4 10             	add    $0x10,%esp
			break;
  8010c8:	e9 9b 02 00 00       	jmp    801368 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8010cd:	8b 45 14             	mov    0x14(%ebp),%eax
  8010d0:	83 c0 04             	add    $0x4,%eax
  8010d3:	89 45 14             	mov    %eax,0x14(%ebp)
  8010d6:	8b 45 14             	mov    0x14(%ebp),%eax
  8010d9:	83 e8 04             	sub    $0x4,%eax
  8010dc:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8010de:	85 db                	test   %ebx,%ebx
  8010e0:	79 02                	jns    8010e4 <vprintfmt+0x14a>
				err = -err;
  8010e2:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8010e4:	83 fb 64             	cmp    $0x64,%ebx
  8010e7:	7f 0b                	jg     8010f4 <vprintfmt+0x15a>
  8010e9:	8b 34 9d e0 3e 80 00 	mov    0x803ee0(,%ebx,4),%esi
  8010f0:	85 f6                	test   %esi,%esi
  8010f2:	75 19                	jne    80110d <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8010f4:	53                   	push   %ebx
  8010f5:	68 85 40 80 00       	push   $0x804085
  8010fa:	ff 75 0c             	pushl  0xc(%ebp)
  8010fd:	ff 75 08             	pushl  0x8(%ebp)
  801100:	e8 70 02 00 00       	call   801375 <printfmt>
  801105:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801108:	e9 5b 02 00 00       	jmp    801368 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80110d:	56                   	push   %esi
  80110e:	68 8e 40 80 00       	push   $0x80408e
  801113:	ff 75 0c             	pushl  0xc(%ebp)
  801116:	ff 75 08             	pushl  0x8(%ebp)
  801119:	e8 57 02 00 00       	call   801375 <printfmt>
  80111e:	83 c4 10             	add    $0x10,%esp
			break;
  801121:	e9 42 02 00 00       	jmp    801368 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801126:	8b 45 14             	mov    0x14(%ebp),%eax
  801129:	83 c0 04             	add    $0x4,%eax
  80112c:	89 45 14             	mov    %eax,0x14(%ebp)
  80112f:	8b 45 14             	mov    0x14(%ebp),%eax
  801132:	83 e8 04             	sub    $0x4,%eax
  801135:	8b 30                	mov    (%eax),%esi
  801137:	85 f6                	test   %esi,%esi
  801139:	75 05                	jne    801140 <vprintfmt+0x1a6>
				p = "(null)";
  80113b:	be 91 40 80 00       	mov    $0x804091,%esi
			if (width > 0 && padc != '-')
  801140:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801144:	7e 6d                	jle    8011b3 <vprintfmt+0x219>
  801146:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80114a:	74 67                	je     8011b3 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80114c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80114f:	83 ec 08             	sub    $0x8,%esp
  801152:	50                   	push   %eax
  801153:	56                   	push   %esi
  801154:	e8 1e 03 00 00       	call   801477 <strnlen>
  801159:	83 c4 10             	add    $0x10,%esp
  80115c:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80115f:	eb 16                	jmp    801177 <vprintfmt+0x1dd>
					putch(padc, putdat);
  801161:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801165:	83 ec 08             	sub    $0x8,%esp
  801168:	ff 75 0c             	pushl  0xc(%ebp)
  80116b:	50                   	push   %eax
  80116c:	8b 45 08             	mov    0x8(%ebp),%eax
  80116f:	ff d0                	call   *%eax
  801171:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801174:	ff 4d e4             	decl   -0x1c(%ebp)
  801177:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80117b:	7f e4                	jg     801161 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80117d:	eb 34                	jmp    8011b3 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80117f:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801183:	74 1c                	je     8011a1 <vprintfmt+0x207>
  801185:	83 fb 1f             	cmp    $0x1f,%ebx
  801188:	7e 05                	jle    80118f <vprintfmt+0x1f5>
  80118a:	83 fb 7e             	cmp    $0x7e,%ebx
  80118d:	7e 12                	jle    8011a1 <vprintfmt+0x207>
					putch('?', putdat);
  80118f:	83 ec 08             	sub    $0x8,%esp
  801192:	ff 75 0c             	pushl  0xc(%ebp)
  801195:	6a 3f                	push   $0x3f
  801197:	8b 45 08             	mov    0x8(%ebp),%eax
  80119a:	ff d0                	call   *%eax
  80119c:	83 c4 10             	add    $0x10,%esp
  80119f:	eb 0f                	jmp    8011b0 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8011a1:	83 ec 08             	sub    $0x8,%esp
  8011a4:	ff 75 0c             	pushl  0xc(%ebp)
  8011a7:	53                   	push   %ebx
  8011a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ab:	ff d0                	call   *%eax
  8011ad:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8011b0:	ff 4d e4             	decl   -0x1c(%ebp)
  8011b3:	89 f0                	mov    %esi,%eax
  8011b5:	8d 70 01             	lea    0x1(%eax),%esi
  8011b8:	8a 00                	mov    (%eax),%al
  8011ba:	0f be d8             	movsbl %al,%ebx
  8011bd:	85 db                	test   %ebx,%ebx
  8011bf:	74 24                	je     8011e5 <vprintfmt+0x24b>
  8011c1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8011c5:	78 b8                	js     80117f <vprintfmt+0x1e5>
  8011c7:	ff 4d e0             	decl   -0x20(%ebp)
  8011ca:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8011ce:	79 af                	jns    80117f <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8011d0:	eb 13                	jmp    8011e5 <vprintfmt+0x24b>
				putch(' ', putdat);
  8011d2:	83 ec 08             	sub    $0x8,%esp
  8011d5:	ff 75 0c             	pushl  0xc(%ebp)
  8011d8:	6a 20                	push   $0x20
  8011da:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dd:	ff d0                	call   *%eax
  8011df:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8011e2:	ff 4d e4             	decl   -0x1c(%ebp)
  8011e5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8011e9:	7f e7                	jg     8011d2 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8011eb:	e9 78 01 00 00       	jmp    801368 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8011f0:	83 ec 08             	sub    $0x8,%esp
  8011f3:	ff 75 e8             	pushl  -0x18(%ebp)
  8011f6:	8d 45 14             	lea    0x14(%ebp),%eax
  8011f9:	50                   	push   %eax
  8011fa:	e8 3c fd ff ff       	call   800f3b <getint>
  8011ff:	83 c4 10             	add    $0x10,%esp
  801202:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801205:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801208:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80120b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80120e:	85 d2                	test   %edx,%edx
  801210:	79 23                	jns    801235 <vprintfmt+0x29b>
				putch('-', putdat);
  801212:	83 ec 08             	sub    $0x8,%esp
  801215:	ff 75 0c             	pushl  0xc(%ebp)
  801218:	6a 2d                	push   $0x2d
  80121a:	8b 45 08             	mov    0x8(%ebp),%eax
  80121d:	ff d0                	call   *%eax
  80121f:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801222:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801225:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801228:	f7 d8                	neg    %eax
  80122a:	83 d2 00             	adc    $0x0,%edx
  80122d:	f7 da                	neg    %edx
  80122f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801232:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801235:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80123c:	e9 bc 00 00 00       	jmp    8012fd <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801241:	83 ec 08             	sub    $0x8,%esp
  801244:	ff 75 e8             	pushl  -0x18(%ebp)
  801247:	8d 45 14             	lea    0x14(%ebp),%eax
  80124a:	50                   	push   %eax
  80124b:	e8 84 fc ff ff       	call   800ed4 <getuint>
  801250:	83 c4 10             	add    $0x10,%esp
  801253:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801256:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801259:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801260:	e9 98 00 00 00       	jmp    8012fd <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801265:	83 ec 08             	sub    $0x8,%esp
  801268:	ff 75 0c             	pushl  0xc(%ebp)
  80126b:	6a 58                	push   $0x58
  80126d:	8b 45 08             	mov    0x8(%ebp),%eax
  801270:	ff d0                	call   *%eax
  801272:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801275:	83 ec 08             	sub    $0x8,%esp
  801278:	ff 75 0c             	pushl  0xc(%ebp)
  80127b:	6a 58                	push   $0x58
  80127d:	8b 45 08             	mov    0x8(%ebp),%eax
  801280:	ff d0                	call   *%eax
  801282:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801285:	83 ec 08             	sub    $0x8,%esp
  801288:	ff 75 0c             	pushl  0xc(%ebp)
  80128b:	6a 58                	push   $0x58
  80128d:	8b 45 08             	mov    0x8(%ebp),%eax
  801290:	ff d0                	call   *%eax
  801292:	83 c4 10             	add    $0x10,%esp
			break;
  801295:	e9 ce 00 00 00       	jmp    801368 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80129a:	83 ec 08             	sub    $0x8,%esp
  80129d:	ff 75 0c             	pushl  0xc(%ebp)
  8012a0:	6a 30                	push   $0x30
  8012a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a5:	ff d0                	call   *%eax
  8012a7:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8012aa:	83 ec 08             	sub    $0x8,%esp
  8012ad:	ff 75 0c             	pushl  0xc(%ebp)
  8012b0:	6a 78                	push   $0x78
  8012b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b5:	ff d0                	call   *%eax
  8012b7:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8012ba:	8b 45 14             	mov    0x14(%ebp),%eax
  8012bd:	83 c0 04             	add    $0x4,%eax
  8012c0:	89 45 14             	mov    %eax,0x14(%ebp)
  8012c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8012c6:	83 e8 04             	sub    $0x4,%eax
  8012c9:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8012cb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012ce:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8012d5:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8012dc:	eb 1f                	jmp    8012fd <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8012de:	83 ec 08             	sub    $0x8,%esp
  8012e1:	ff 75 e8             	pushl  -0x18(%ebp)
  8012e4:	8d 45 14             	lea    0x14(%ebp),%eax
  8012e7:	50                   	push   %eax
  8012e8:	e8 e7 fb ff ff       	call   800ed4 <getuint>
  8012ed:	83 c4 10             	add    $0x10,%esp
  8012f0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012f3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8012f6:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8012fd:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  801301:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801304:	83 ec 04             	sub    $0x4,%esp
  801307:	52                   	push   %edx
  801308:	ff 75 e4             	pushl  -0x1c(%ebp)
  80130b:	50                   	push   %eax
  80130c:	ff 75 f4             	pushl  -0xc(%ebp)
  80130f:	ff 75 f0             	pushl  -0x10(%ebp)
  801312:	ff 75 0c             	pushl  0xc(%ebp)
  801315:	ff 75 08             	pushl  0x8(%ebp)
  801318:	e8 00 fb ff ff       	call   800e1d <printnum>
  80131d:	83 c4 20             	add    $0x20,%esp
			break;
  801320:	eb 46                	jmp    801368 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801322:	83 ec 08             	sub    $0x8,%esp
  801325:	ff 75 0c             	pushl  0xc(%ebp)
  801328:	53                   	push   %ebx
  801329:	8b 45 08             	mov    0x8(%ebp),%eax
  80132c:	ff d0                	call   *%eax
  80132e:	83 c4 10             	add    $0x10,%esp
			break;
  801331:	eb 35                	jmp    801368 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801333:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
			break;
  80133a:	eb 2c                	jmp    801368 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80133c:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
			break;
  801343:	eb 23                	jmp    801368 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801345:	83 ec 08             	sub    $0x8,%esp
  801348:	ff 75 0c             	pushl  0xc(%ebp)
  80134b:	6a 25                	push   $0x25
  80134d:	8b 45 08             	mov    0x8(%ebp),%eax
  801350:	ff d0                	call   *%eax
  801352:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801355:	ff 4d 10             	decl   0x10(%ebp)
  801358:	eb 03                	jmp    80135d <vprintfmt+0x3c3>
  80135a:	ff 4d 10             	decl   0x10(%ebp)
  80135d:	8b 45 10             	mov    0x10(%ebp),%eax
  801360:	48                   	dec    %eax
  801361:	8a 00                	mov    (%eax),%al
  801363:	3c 25                	cmp    $0x25,%al
  801365:	75 f3                	jne    80135a <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801367:	90                   	nop
		}
	}
  801368:	e9 35 fc ff ff       	jmp    800fa2 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80136d:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80136e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801371:	5b                   	pop    %ebx
  801372:	5e                   	pop    %esi
  801373:	5d                   	pop    %ebp
  801374:	c3                   	ret    

00801375 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801375:	55                   	push   %ebp
  801376:	89 e5                	mov    %esp,%ebp
  801378:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80137b:	8d 45 10             	lea    0x10(%ebp),%eax
  80137e:	83 c0 04             	add    $0x4,%eax
  801381:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801384:	8b 45 10             	mov    0x10(%ebp),%eax
  801387:	ff 75 f4             	pushl  -0xc(%ebp)
  80138a:	50                   	push   %eax
  80138b:	ff 75 0c             	pushl  0xc(%ebp)
  80138e:	ff 75 08             	pushl  0x8(%ebp)
  801391:	e8 04 fc ff ff       	call   800f9a <vprintfmt>
  801396:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801399:	90                   	nop
  80139a:	c9                   	leave  
  80139b:	c3                   	ret    

0080139c <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80139c:	55                   	push   %ebp
  80139d:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80139f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a2:	8b 40 08             	mov    0x8(%eax),%eax
  8013a5:	8d 50 01             	lea    0x1(%eax),%edx
  8013a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ab:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8013ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b1:	8b 10                	mov    (%eax),%edx
  8013b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b6:	8b 40 04             	mov    0x4(%eax),%eax
  8013b9:	39 c2                	cmp    %eax,%edx
  8013bb:	73 12                	jae    8013cf <sprintputch+0x33>
		*b->buf++ = ch;
  8013bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c0:	8b 00                	mov    (%eax),%eax
  8013c2:	8d 48 01             	lea    0x1(%eax),%ecx
  8013c5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013c8:	89 0a                	mov    %ecx,(%edx)
  8013ca:	8b 55 08             	mov    0x8(%ebp),%edx
  8013cd:	88 10                	mov    %dl,(%eax)
}
  8013cf:	90                   	nop
  8013d0:	5d                   	pop    %ebp
  8013d1:	c3                   	ret    

008013d2 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8013d2:	55                   	push   %ebp
  8013d3:	89 e5                	mov    %esp,%ebp
  8013d5:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8013d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013db:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8013de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8013e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e7:	01 d0                	add    %edx,%eax
  8013e9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8013ec:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8013f3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013f7:	74 06                	je     8013ff <vsnprintf+0x2d>
  8013f9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013fd:	7f 07                	jg     801406 <vsnprintf+0x34>
		return -E_INVAL;
  8013ff:	b8 03 00 00 00       	mov    $0x3,%eax
  801404:	eb 20                	jmp    801426 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801406:	ff 75 14             	pushl  0x14(%ebp)
  801409:	ff 75 10             	pushl  0x10(%ebp)
  80140c:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80140f:	50                   	push   %eax
  801410:	68 9c 13 80 00       	push   $0x80139c
  801415:	e8 80 fb ff ff       	call   800f9a <vprintfmt>
  80141a:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80141d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801420:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801423:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801426:	c9                   	leave  
  801427:	c3                   	ret    

00801428 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801428:	55                   	push   %ebp
  801429:	89 e5                	mov    %esp,%ebp
  80142b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80142e:	8d 45 10             	lea    0x10(%ebp),%eax
  801431:	83 c0 04             	add    $0x4,%eax
  801434:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801437:	8b 45 10             	mov    0x10(%ebp),%eax
  80143a:	ff 75 f4             	pushl  -0xc(%ebp)
  80143d:	50                   	push   %eax
  80143e:	ff 75 0c             	pushl  0xc(%ebp)
  801441:	ff 75 08             	pushl  0x8(%ebp)
  801444:	e8 89 ff ff ff       	call   8013d2 <vsnprintf>
  801449:	83 c4 10             	add    $0x10,%esp
  80144c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80144f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801452:	c9                   	leave  
  801453:	c3                   	ret    

00801454 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801454:	55                   	push   %ebp
  801455:	89 e5                	mov    %esp,%ebp
  801457:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80145a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801461:	eb 06                	jmp    801469 <strlen+0x15>
		n++;
  801463:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801466:	ff 45 08             	incl   0x8(%ebp)
  801469:	8b 45 08             	mov    0x8(%ebp),%eax
  80146c:	8a 00                	mov    (%eax),%al
  80146e:	84 c0                	test   %al,%al
  801470:	75 f1                	jne    801463 <strlen+0xf>
		n++;
	return n;
  801472:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801475:	c9                   	leave  
  801476:	c3                   	ret    

00801477 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801477:	55                   	push   %ebp
  801478:	89 e5                	mov    %esp,%ebp
  80147a:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80147d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801484:	eb 09                	jmp    80148f <strnlen+0x18>
		n++;
  801486:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801489:	ff 45 08             	incl   0x8(%ebp)
  80148c:	ff 4d 0c             	decl   0xc(%ebp)
  80148f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801493:	74 09                	je     80149e <strnlen+0x27>
  801495:	8b 45 08             	mov    0x8(%ebp),%eax
  801498:	8a 00                	mov    (%eax),%al
  80149a:	84 c0                	test   %al,%al
  80149c:	75 e8                	jne    801486 <strnlen+0xf>
		n++;
	return n;
  80149e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8014a1:	c9                   	leave  
  8014a2:	c3                   	ret    

008014a3 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8014a3:	55                   	push   %ebp
  8014a4:	89 e5                	mov    %esp,%ebp
  8014a6:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8014a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ac:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8014af:	90                   	nop
  8014b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b3:	8d 50 01             	lea    0x1(%eax),%edx
  8014b6:	89 55 08             	mov    %edx,0x8(%ebp)
  8014b9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014bc:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014bf:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8014c2:	8a 12                	mov    (%edx),%dl
  8014c4:	88 10                	mov    %dl,(%eax)
  8014c6:	8a 00                	mov    (%eax),%al
  8014c8:	84 c0                	test   %al,%al
  8014ca:	75 e4                	jne    8014b0 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8014cc:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8014cf:	c9                   	leave  
  8014d0:	c3                   	ret    

008014d1 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8014d1:	55                   	push   %ebp
  8014d2:	89 e5                	mov    %esp,%ebp
  8014d4:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8014d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014da:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8014dd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014e4:	eb 1f                	jmp    801505 <strncpy+0x34>
		*dst++ = *src;
  8014e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e9:	8d 50 01             	lea    0x1(%eax),%edx
  8014ec:	89 55 08             	mov    %edx,0x8(%ebp)
  8014ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014f2:	8a 12                	mov    (%edx),%dl
  8014f4:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8014f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f9:	8a 00                	mov    (%eax),%al
  8014fb:	84 c0                	test   %al,%al
  8014fd:	74 03                	je     801502 <strncpy+0x31>
			src++;
  8014ff:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801502:	ff 45 fc             	incl   -0x4(%ebp)
  801505:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801508:	3b 45 10             	cmp    0x10(%ebp),%eax
  80150b:	72 d9                	jb     8014e6 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80150d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801510:	c9                   	leave  
  801511:	c3                   	ret    

00801512 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801512:	55                   	push   %ebp
  801513:	89 e5                	mov    %esp,%ebp
  801515:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801518:	8b 45 08             	mov    0x8(%ebp),%eax
  80151b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80151e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801522:	74 30                	je     801554 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801524:	eb 16                	jmp    80153c <strlcpy+0x2a>
			*dst++ = *src++;
  801526:	8b 45 08             	mov    0x8(%ebp),%eax
  801529:	8d 50 01             	lea    0x1(%eax),%edx
  80152c:	89 55 08             	mov    %edx,0x8(%ebp)
  80152f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801532:	8d 4a 01             	lea    0x1(%edx),%ecx
  801535:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801538:	8a 12                	mov    (%edx),%dl
  80153a:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80153c:	ff 4d 10             	decl   0x10(%ebp)
  80153f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801543:	74 09                	je     80154e <strlcpy+0x3c>
  801545:	8b 45 0c             	mov    0xc(%ebp),%eax
  801548:	8a 00                	mov    (%eax),%al
  80154a:	84 c0                	test   %al,%al
  80154c:	75 d8                	jne    801526 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80154e:	8b 45 08             	mov    0x8(%ebp),%eax
  801551:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801554:	8b 55 08             	mov    0x8(%ebp),%edx
  801557:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80155a:	29 c2                	sub    %eax,%edx
  80155c:	89 d0                	mov    %edx,%eax
}
  80155e:	c9                   	leave  
  80155f:	c3                   	ret    

00801560 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801560:	55                   	push   %ebp
  801561:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801563:	eb 06                	jmp    80156b <strcmp+0xb>
		p++, q++;
  801565:	ff 45 08             	incl   0x8(%ebp)
  801568:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80156b:	8b 45 08             	mov    0x8(%ebp),%eax
  80156e:	8a 00                	mov    (%eax),%al
  801570:	84 c0                	test   %al,%al
  801572:	74 0e                	je     801582 <strcmp+0x22>
  801574:	8b 45 08             	mov    0x8(%ebp),%eax
  801577:	8a 10                	mov    (%eax),%dl
  801579:	8b 45 0c             	mov    0xc(%ebp),%eax
  80157c:	8a 00                	mov    (%eax),%al
  80157e:	38 c2                	cmp    %al,%dl
  801580:	74 e3                	je     801565 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801582:	8b 45 08             	mov    0x8(%ebp),%eax
  801585:	8a 00                	mov    (%eax),%al
  801587:	0f b6 d0             	movzbl %al,%edx
  80158a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80158d:	8a 00                	mov    (%eax),%al
  80158f:	0f b6 c0             	movzbl %al,%eax
  801592:	29 c2                	sub    %eax,%edx
  801594:	89 d0                	mov    %edx,%eax
}
  801596:	5d                   	pop    %ebp
  801597:	c3                   	ret    

00801598 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801598:	55                   	push   %ebp
  801599:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80159b:	eb 09                	jmp    8015a6 <strncmp+0xe>
		n--, p++, q++;
  80159d:	ff 4d 10             	decl   0x10(%ebp)
  8015a0:	ff 45 08             	incl   0x8(%ebp)
  8015a3:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8015a6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015aa:	74 17                	je     8015c3 <strncmp+0x2b>
  8015ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8015af:	8a 00                	mov    (%eax),%al
  8015b1:	84 c0                	test   %al,%al
  8015b3:	74 0e                	je     8015c3 <strncmp+0x2b>
  8015b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b8:	8a 10                	mov    (%eax),%dl
  8015ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015bd:	8a 00                	mov    (%eax),%al
  8015bf:	38 c2                	cmp    %al,%dl
  8015c1:	74 da                	je     80159d <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8015c3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015c7:	75 07                	jne    8015d0 <strncmp+0x38>
		return 0;
  8015c9:	b8 00 00 00 00       	mov    $0x0,%eax
  8015ce:	eb 14                	jmp    8015e4 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8015d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d3:	8a 00                	mov    (%eax),%al
  8015d5:	0f b6 d0             	movzbl %al,%edx
  8015d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015db:	8a 00                	mov    (%eax),%al
  8015dd:	0f b6 c0             	movzbl %al,%eax
  8015e0:	29 c2                	sub    %eax,%edx
  8015e2:	89 d0                	mov    %edx,%eax
}
  8015e4:	5d                   	pop    %ebp
  8015e5:	c3                   	ret    

008015e6 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8015e6:	55                   	push   %ebp
  8015e7:	89 e5                	mov    %esp,%ebp
  8015e9:	83 ec 04             	sub    $0x4,%esp
  8015ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ef:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015f2:	eb 12                	jmp    801606 <strchr+0x20>
		if (*s == c)
  8015f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f7:	8a 00                	mov    (%eax),%al
  8015f9:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8015fc:	75 05                	jne    801603 <strchr+0x1d>
			return (char *) s;
  8015fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801601:	eb 11                	jmp    801614 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801603:	ff 45 08             	incl   0x8(%ebp)
  801606:	8b 45 08             	mov    0x8(%ebp),%eax
  801609:	8a 00                	mov    (%eax),%al
  80160b:	84 c0                	test   %al,%al
  80160d:	75 e5                	jne    8015f4 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80160f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801614:	c9                   	leave  
  801615:	c3                   	ret    

00801616 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801616:	55                   	push   %ebp
  801617:	89 e5                	mov    %esp,%ebp
  801619:	83 ec 04             	sub    $0x4,%esp
  80161c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80161f:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801622:	eb 0d                	jmp    801631 <strfind+0x1b>
		if (*s == c)
  801624:	8b 45 08             	mov    0x8(%ebp),%eax
  801627:	8a 00                	mov    (%eax),%al
  801629:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80162c:	74 0e                	je     80163c <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80162e:	ff 45 08             	incl   0x8(%ebp)
  801631:	8b 45 08             	mov    0x8(%ebp),%eax
  801634:	8a 00                	mov    (%eax),%al
  801636:	84 c0                	test   %al,%al
  801638:	75 ea                	jne    801624 <strfind+0xe>
  80163a:	eb 01                	jmp    80163d <strfind+0x27>
		if (*s == c)
			break;
  80163c:	90                   	nop
	return (char *) s;
  80163d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801640:	c9                   	leave  
  801641:	c3                   	ret    

00801642 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801642:	55                   	push   %ebp
  801643:	89 e5                	mov    %esp,%ebp
  801645:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801648:	8b 45 08             	mov    0x8(%ebp),%eax
  80164b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80164e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801652:	76 63                	jbe    8016b7 <memset+0x75>
		uint64 data_block = c;
  801654:	8b 45 0c             	mov    0xc(%ebp),%eax
  801657:	99                   	cltd   
  801658:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80165b:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80165e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801661:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801664:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801668:	c1 e0 08             	shl    $0x8,%eax
  80166b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80166e:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801671:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801674:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801677:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80167b:	c1 e0 10             	shl    $0x10,%eax
  80167e:	09 45 f0             	or     %eax,-0x10(%ebp)
  801681:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801684:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801687:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80168a:	89 c2                	mov    %eax,%edx
  80168c:	b8 00 00 00 00       	mov    $0x0,%eax
  801691:	09 45 f0             	or     %eax,-0x10(%ebp)
  801694:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801697:	eb 18                	jmp    8016b1 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801699:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80169c:	8d 41 08             	lea    0x8(%ecx),%eax
  80169f:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8016a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016a5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8016a8:	89 01                	mov    %eax,(%ecx)
  8016aa:	89 51 04             	mov    %edx,0x4(%ecx)
  8016ad:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8016b1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016b5:	77 e2                	ja     801699 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8016b7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016bb:	74 23                	je     8016e0 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8016bd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016c0:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8016c3:	eb 0e                	jmp    8016d3 <memset+0x91>
			*p8++ = (uint8)c;
  8016c5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016c8:	8d 50 01             	lea    0x1(%eax),%edx
  8016cb:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016d1:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8016d3:	8b 45 10             	mov    0x10(%ebp),%eax
  8016d6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016d9:	89 55 10             	mov    %edx,0x10(%ebp)
  8016dc:	85 c0                	test   %eax,%eax
  8016de:	75 e5                	jne    8016c5 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8016e0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016e3:	c9                   	leave  
  8016e4:	c3                   	ret    

008016e5 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8016e5:	55                   	push   %ebp
  8016e6:	89 e5                	mov    %esp,%ebp
  8016e8:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8016eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ee:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8016f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8016f7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016fb:	76 24                	jbe    801721 <memcpy+0x3c>
		while(n >= 8){
  8016fd:	eb 1c                	jmp    80171b <memcpy+0x36>
			*d64 = *s64;
  8016ff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801702:	8b 50 04             	mov    0x4(%eax),%edx
  801705:	8b 00                	mov    (%eax),%eax
  801707:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80170a:	89 01                	mov    %eax,(%ecx)
  80170c:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80170f:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801713:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801717:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80171b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80171f:	77 de                	ja     8016ff <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801721:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801725:	74 31                	je     801758 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801727:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80172a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80172d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801730:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801733:	eb 16                	jmp    80174b <memcpy+0x66>
			*d8++ = *s8++;
  801735:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801738:	8d 50 01             	lea    0x1(%eax),%edx
  80173b:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80173e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801741:	8d 4a 01             	lea    0x1(%edx),%ecx
  801744:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801747:	8a 12                	mov    (%edx),%dl
  801749:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80174b:	8b 45 10             	mov    0x10(%ebp),%eax
  80174e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801751:	89 55 10             	mov    %edx,0x10(%ebp)
  801754:	85 c0                	test   %eax,%eax
  801756:	75 dd                	jne    801735 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801758:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80175b:	c9                   	leave  
  80175c:	c3                   	ret    

0080175d <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80175d:	55                   	push   %ebp
  80175e:	89 e5                	mov    %esp,%ebp
  801760:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801763:	8b 45 0c             	mov    0xc(%ebp),%eax
  801766:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801769:	8b 45 08             	mov    0x8(%ebp),%eax
  80176c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80176f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801772:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801775:	73 50                	jae    8017c7 <memmove+0x6a>
  801777:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80177a:	8b 45 10             	mov    0x10(%ebp),%eax
  80177d:	01 d0                	add    %edx,%eax
  80177f:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801782:	76 43                	jbe    8017c7 <memmove+0x6a>
		s += n;
  801784:	8b 45 10             	mov    0x10(%ebp),%eax
  801787:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80178a:	8b 45 10             	mov    0x10(%ebp),%eax
  80178d:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801790:	eb 10                	jmp    8017a2 <memmove+0x45>
			*--d = *--s;
  801792:	ff 4d f8             	decl   -0x8(%ebp)
  801795:	ff 4d fc             	decl   -0x4(%ebp)
  801798:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80179b:	8a 10                	mov    (%eax),%dl
  80179d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017a0:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8017a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8017a5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017a8:	89 55 10             	mov    %edx,0x10(%ebp)
  8017ab:	85 c0                	test   %eax,%eax
  8017ad:	75 e3                	jne    801792 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8017af:	eb 23                	jmp    8017d4 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8017b1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017b4:	8d 50 01             	lea    0x1(%eax),%edx
  8017b7:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8017ba:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8017bd:	8d 4a 01             	lea    0x1(%edx),%ecx
  8017c0:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8017c3:	8a 12                	mov    (%edx),%dl
  8017c5:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8017c7:	8b 45 10             	mov    0x10(%ebp),%eax
  8017ca:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017cd:	89 55 10             	mov    %edx,0x10(%ebp)
  8017d0:	85 c0                	test   %eax,%eax
  8017d2:	75 dd                	jne    8017b1 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8017d4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017d7:	c9                   	leave  
  8017d8:	c3                   	ret    

008017d9 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8017d9:	55                   	push   %ebp
  8017da:	89 e5                	mov    %esp,%ebp
  8017dc:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8017df:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8017e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017e8:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8017eb:	eb 2a                	jmp    801817 <memcmp+0x3e>
		if (*s1 != *s2)
  8017ed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017f0:	8a 10                	mov    (%eax),%dl
  8017f2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017f5:	8a 00                	mov    (%eax),%al
  8017f7:	38 c2                	cmp    %al,%dl
  8017f9:	74 16                	je     801811 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8017fb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017fe:	8a 00                	mov    (%eax),%al
  801800:	0f b6 d0             	movzbl %al,%edx
  801803:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801806:	8a 00                	mov    (%eax),%al
  801808:	0f b6 c0             	movzbl %al,%eax
  80180b:	29 c2                	sub    %eax,%edx
  80180d:	89 d0                	mov    %edx,%eax
  80180f:	eb 18                	jmp    801829 <memcmp+0x50>
		s1++, s2++;
  801811:	ff 45 fc             	incl   -0x4(%ebp)
  801814:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801817:	8b 45 10             	mov    0x10(%ebp),%eax
  80181a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80181d:	89 55 10             	mov    %edx,0x10(%ebp)
  801820:	85 c0                	test   %eax,%eax
  801822:	75 c9                	jne    8017ed <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801824:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801829:	c9                   	leave  
  80182a:	c3                   	ret    

0080182b <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80182b:	55                   	push   %ebp
  80182c:	89 e5                	mov    %esp,%ebp
  80182e:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801831:	8b 55 08             	mov    0x8(%ebp),%edx
  801834:	8b 45 10             	mov    0x10(%ebp),%eax
  801837:	01 d0                	add    %edx,%eax
  801839:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80183c:	eb 15                	jmp    801853 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80183e:	8b 45 08             	mov    0x8(%ebp),%eax
  801841:	8a 00                	mov    (%eax),%al
  801843:	0f b6 d0             	movzbl %al,%edx
  801846:	8b 45 0c             	mov    0xc(%ebp),%eax
  801849:	0f b6 c0             	movzbl %al,%eax
  80184c:	39 c2                	cmp    %eax,%edx
  80184e:	74 0d                	je     80185d <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801850:	ff 45 08             	incl   0x8(%ebp)
  801853:	8b 45 08             	mov    0x8(%ebp),%eax
  801856:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801859:	72 e3                	jb     80183e <memfind+0x13>
  80185b:	eb 01                	jmp    80185e <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80185d:	90                   	nop
	return (void *) s;
  80185e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801861:	c9                   	leave  
  801862:	c3                   	ret    

00801863 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801863:	55                   	push   %ebp
  801864:	89 e5                	mov    %esp,%ebp
  801866:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801869:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801870:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801877:	eb 03                	jmp    80187c <strtol+0x19>
		s++;
  801879:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80187c:	8b 45 08             	mov    0x8(%ebp),%eax
  80187f:	8a 00                	mov    (%eax),%al
  801881:	3c 20                	cmp    $0x20,%al
  801883:	74 f4                	je     801879 <strtol+0x16>
  801885:	8b 45 08             	mov    0x8(%ebp),%eax
  801888:	8a 00                	mov    (%eax),%al
  80188a:	3c 09                	cmp    $0x9,%al
  80188c:	74 eb                	je     801879 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80188e:	8b 45 08             	mov    0x8(%ebp),%eax
  801891:	8a 00                	mov    (%eax),%al
  801893:	3c 2b                	cmp    $0x2b,%al
  801895:	75 05                	jne    80189c <strtol+0x39>
		s++;
  801897:	ff 45 08             	incl   0x8(%ebp)
  80189a:	eb 13                	jmp    8018af <strtol+0x4c>
	else if (*s == '-')
  80189c:	8b 45 08             	mov    0x8(%ebp),%eax
  80189f:	8a 00                	mov    (%eax),%al
  8018a1:	3c 2d                	cmp    $0x2d,%al
  8018a3:	75 0a                	jne    8018af <strtol+0x4c>
		s++, neg = 1;
  8018a5:	ff 45 08             	incl   0x8(%ebp)
  8018a8:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8018af:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018b3:	74 06                	je     8018bb <strtol+0x58>
  8018b5:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8018b9:	75 20                	jne    8018db <strtol+0x78>
  8018bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8018be:	8a 00                	mov    (%eax),%al
  8018c0:	3c 30                	cmp    $0x30,%al
  8018c2:	75 17                	jne    8018db <strtol+0x78>
  8018c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c7:	40                   	inc    %eax
  8018c8:	8a 00                	mov    (%eax),%al
  8018ca:	3c 78                	cmp    $0x78,%al
  8018cc:	75 0d                	jne    8018db <strtol+0x78>
		s += 2, base = 16;
  8018ce:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8018d2:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8018d9:	eb 28                	jmp    801903 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8018db:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018df:	75 15                	jne    8018f6 <strtol+0x93>
  8018e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e4:	8a 00                	mov    (%eax),%al
  8018e6:	3c 30                	cmp    $0x30,%al
  8018e8:	75 0c                	jne    8018f6 <strtol+0x93>
		s++, base = 8;
  8018ea:	ff 45 08             	incl   0x8(%ebp)
  8018ed:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8018f4:	eb 0d                	jmp    801903 <strtol+0xa0>
	else if (base == 0)
  8018f6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018fa:	75 07                	jne    801903 <strtol+0xa0>
		base = 10;
  8018fc:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801903:	8b 45 08             	mov    0x8(%ebp),%eax
  801906:	8a 00                	mov    (%eax),%al
  801908:	3c 2f                	cmp    $0x2f,%al
  80190a:	7e 19                	jle    801925 <strtol+0xc2>
  80190c:	8b 45 08             	mov    0x8(%ebp),%eax
  80190f:	8a 00                	mov    (%eax),%al
  801911:	3c 39                	cmp    $0x39,%al
  801913:	7f 10                	jg     801925 <strtol+0xc2>
			dig = *s - '0';
  801915:	8b 45 08             	mov    0x8(%ebp),%eax
  801918:	8a 00                	mov    (%eax),%al
  80191a:	0f be c0             	movsbl %al,%eax
  80191d:	83 e8 30             	sub    $0x30,%eax
  801920:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801923:	eb 42                	jmp    801967 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801925:	8b 45 08             	mov    0x8(%ebp),%eax
  801928:	8a 00                	mov    (%eax),%al
  80192a:	3c 60                	cmp    $0x60,%al
  80192c:	7e 19                	jle    801947 <strtol+0xe4>
  80192e:	8b 45 08             	mov    0x8(%ebp),%eax
  801931:	8a 00                	mov    (%eax),%al
  801933:	3c 7a                	cmp    $0x7a,%al
  801935:	7f 10                	jg     801947 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801937:	8b 45 08             	mov    0x8(%ebp),%eax
  80193a:	8a 00                	mov    (%eax),%al
  80193c:	0f be c0             	movsbl %al,%eax
  80193f:	83 e8 57             	sub    $0x57,%eax
  801942:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801945:	eb 20                	jmp    801967 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801947:	8b 45 08             	mov    0x8(%ebp),%eax
  80194a:	8a 00                	mov    (%eax),%al
  80194c:	3c 40                	cmp    $0x40,%al
  80194e:	7e 39                	jle    801989 <strtol+0x126>
  801950:	8b 45 08             	mov    0x8(%ebp),%eax
  801953:	8a 00                	mov    (%eax),%al
  801955:	3c 5a                	cmp    $0x5a,%al
  801957:	7f 30                	jg     801989 <strtol+0x126>
			dig = *s - 'A' + 10;
  801959:	8b 45 08             	mov    0x8(%ebp),%eax
  80195c:	8a 00                	mov    (%eax),%al
  80195e:	0f be c0             	movsbl %al,%eax
  801961:	83 e8 37             	sub    $0x37,%eax
  801964:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801967:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80196a:	3b 45 10             	cmp    0x10(%ebp),%eax
  80196d:	7d 19                	jge    801988 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80196f:	ff 45 08             	incl   0x8(%ebp)
  801972:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801975:	0f af 45 10          	imul   0x10(%ebp),%eax
  801979:	89 c2                	mov    %eax,%edx
  80197b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80197e:	01 d0                	add    %edx,%eax
  801980:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801983:	e9 7b ff ff ff       	jmp    801903 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801988:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801989:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80198d:	74 08                	je     801997 <strtol+0x134>
		*endptr = (char *) s;
  80198f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801992:	8b 55 08             	mov    0x8(%ebp),%edx
  801995:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801997:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80199b:	74 07                	je     8019a4 <strtol+0x141>
  80199d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019a0:	f7 d8                	neg    %eax
  8019a2:	eb 03                	jmp    8019a7 <strtol+0x144>
  8019a4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8019a7:	c9                   	leave  
  8019a8:	c3                   	ret    

008019a9 <ltostr>:

void
ltostr(long value, char *str)
{
  8019a9:	55                   	push   %ebp
  8019aa:	89 e5                	mov    %esp,%ebp
  8019ac:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8019af:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8019b6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8019bd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8019c1:	79 13                	jns    8019d6 <ltostr+0x2d>
	{
		neg = 1;
  8019c3:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8019ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019cd:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8019d0:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8019d3:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8019d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d9:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8019de:	99                   	cltd   
  8019df:	f7 f9                	idiv   %ecx
  8019e1:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8019e4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019e7:	8d 50 01             	lea    0x1(%eax),%edx
  8019ea:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019ed:	89 c2                	mov    %eax,%edx
  8019ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019f2:	01 d0                	add    %edx,%eax
  8019f4:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8019f7:	83 c2 30             	add    $0x30,%edx
  8019fa:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8019fc:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8019ff:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801a04:	f7 e9                	imul   %ecx
  801a06:	c1 fa 02             	sar    $0x2,%edx
  801a09:	89 c8                	mov    %ecx,%eax
  801a0b:	c1 f8 1f             	sar    $0x1f,%eax
  801a0e:	29 c2                	sub    %eax,%edx
  801a10:	89 d0                	mov    %edx,%eax
  801a12:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801a15:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801a19:	75 bb                	jne    8019d6 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801a1b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801a22:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a25:	48                   	dec    %eax
  801a26:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801a29:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801a2d:	74 3d                	je     801a6c <ltostr+0xc3>
		start = 1 ;
  801a2f:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801a36:	eb 34                	jmp    801a6c <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801a38:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a3b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a3e:	01 d0                	add    %edx,%eax
  801a40:	8a 00                	mov    (%eax),%al
  801a42:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801a45:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a48:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a4b:	01 c2                	add    %eax,%edx
  801a4d:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801a50:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a53:	01 c8                	add    %ecx,%eax
  801a55:	8a 00                	mov    (%eax),%al
  801a57:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801a59:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801a5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a5f:	01 c2                	add    %eax,%edx
  801a61:	8a 45 eb             	mov    -0x15(%ebp),%al
  801a64:	88 02                	mov    %al,(%edx)
		start++ ;
  801a66:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801a69:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801a6c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a6f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a72:	7c c4                	jl     801a38 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801a74:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801a77:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a7a:	01 d0                	add    %edx,%eax
  801a7c:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801a7f:	90                   	nop
  801a80:	c9                   	leave  
  801a81:	c3                   	ret    

00801a82 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801a82:	55                   	push   %ebp
  801a83:	89 e5                	mov    %esp,%ebp
  801a85:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801a88:	ff 75 08             	pushl  0x8(%ebp)
  801a8b:	e8 c4 f9 ff ff       	call   801454 <strlen>
  801a90:	83 c4 04             	add    $0x4,%esp
  801a93:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801a96:	ff 75 0c             	pushl  0xc(%ebp)
  801a99:	e8 b6 f9 ff ff       	call   801454 <strlen>
  801a9e:	83 c4 04             	add    $0x4,%esp
  801aa1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801aa4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801aab:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801ab2:	eb 17                	jmp    801acb <strcconcat+0x49>
		final[s] = str1[s] ;
  801ab4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ab7:	8b 45 10             	mov    0x10(%ebp),%eax
  801aba:	01 c2                	add    %eax,%edx
  801abc:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801abf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac2:	01 c8                	add    %ecx,%eax
  801ac4:	8a 00                	mov    (%eax),%al
  801ac6:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801ac8:	ff 45 fc             	incl   -0x4(%ebp)
  801acb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ace:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801ad1:	7c e1                	jl     801ab4 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801ad3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801ada:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801ae1:	eb 1f                	jmp    801b02 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801ae3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ae6:	8d 50 01             	lea    0x1(%eax),%edx
  801ae9:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801aec:	89 c2                	mov    %eax,%edx
  801aee:	8b 45 10             	mov    0x10(%ebp),%eax
  801af1:	01 c2                	add    %eax,%edx
  801af3:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801af6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801af9:	01 c8                	add    %ecx,%eax
  801afb:	8a 00                	mov    (%eax),%al
  801afd:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801aff:	ff 45 f8             	incl   -0x8(%ebp)
  801b02:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b05:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801b08:	7c d9                	jl     801ae3 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801b0a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b0d:	8b 45 10             	mov    0x10(%ebp),%eax
  801b10:	01 d0                	add    %edx,%eax
  801b12:	c6 00 00             	movb   $0x0,(%eax)
}
  801b15:	90                   	nop
  801b16:	c9                   	leave  
  801b17:	c3                   	ret    

00801b18 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801b18:	55                   	push   %ebp
  801b19:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801b1b:	8b 45 14             	mov    0x14(%ebp),%eax
  801b1e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801b24:	8b 45 14             	mov    0x14(%ebp),%eax
  801b27:	8b 00                	mov    (%eax),%eax
  801b29:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b30:	8b 45 10             	mov    0x10(%ebp),%eax
  801b33:	01 d0                	add    %edx,%eax
  801b35:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b3b:	eb 0c                	jmp    801b49 <strsplit+0x31>
			*string++ = 0;
  801b3d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b40:	8d 50 01             	lea    0x1(%eax),%edx
  801b43:	89 55 08             	mov    %edx,0x8(%ebp)
  801b46:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b49:	8b 45 08             	mov    0x8(%ebp),%eax
  801b4c:	8a 00                	mov    (%eax),%al
  801b4e:	84 c0                	test   %al,%al
  801b50:	74 18                	je     801b6a <strsplit+0x52>
  801b52:	8b 45 08             	mov    0x8(%ebp),%eax
  801b55:	8a 00                	mov    (%eax),%al
  801b57:	0f be c0             	movsbl %al,%eax
  801b5a:	50                   	push   %eax
  801b5b:	ff 75 0c             	pushl  0xc(%ebp)
  801b5e:	e8 83 fa ff ff       	call   8015e6 <strchr>
  801b63:	83 c4 08             	add    $0x8,%esp
  801b66:	85 c0                	test   %eax,%eax
  801b68:	75 d3                	jne    801b3d <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801b6a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6d:	8a 00                	mov    (%eax),%al
  801b6f:	84 c0                	test   %al,%al
  801b71:	74 5a                	je     801bcd <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801b73:	8b 45 14             	mov    0x14(%ebp),%eax
  801b76:	8b 00                	mov    (%eax),%eax
  801b78:	83 f8 0f             	cmp    $0xf,%eax
  801b7b:	75 07                	jne    801b84 <strsplit+0x6c>
		{
			return 0;
  801b7d:	b8 00 00 00 00       	mov    $0x0,%eax
  801b82:	eb 66                	jmp    801bea <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801b84:	8b 45 14             	mov    0x14(%ebp),%eax
  801b87:	8b 00                	mov    (%eax),%eax
  801b89:	8d 48 01             	lea    0x1(%eax),%ecx
  801b8c:	8b 55 14             	mov    0x14(%ebp),%edx
  801b8f:	89 0a                	mov    %ecx,(%edx)
  801b91:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b98:	8b 45 10             	mov    0x10(%ebp),%eax
  801b9b:	01 c2                	add    %eax,%edx
  801b9d:	8b 45 08             	mov    0x8(%ebp),%eax
  801ba0:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ba2:	eb 03                	jmp    801ba7 <strsplit+0x8f>
			string++;
  801ba4:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ba7:	8b 45 08             	mov    0x8(%ebp),%eax
  801baa:	8a 00                	mov    (%eax),%al
  801bac:	84 c0                	test   %al,%al
  801bae:	74 8b                	je     801b3b <strsplit+0x23>
  801bb0:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb3:	8a 00                	mov    (%eax),%al
  801bb5:	0f be c0             	movsbl %al,%eax
  801bb8:	50                   	push   %eax
  801bb9:	ff 75 0c             	pushl  0xc(%ebp)
  801bbc:	e8 25 fa ff ff       	call   8015e6 <strchr>
  801bc1:	83 c4 08             	add    $0x8,%esp
  801bc4:	85 c0                	test   %eax,%eax
  801bc6:	74 dc                	je     801ba4 <strsplit+0x8c>
			string++;
	}
  801bc8:	e9 6e ff ff ff       	jmp    801b3b <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801bcd:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801bce:	8b 45 14             	mov    0x14(%ebp),%eax
  801bd1:	8b 00                	mov    (%eax),%eax
  801bd3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bda:	8b 45 10             	mov    0x10(%ebp),%eax
  801bdd:	01 d0                	add    %edx,%eax
  801bdf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801be5:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801bea:	c9                   	leave  
  801beb:	c3                   	ret    

00801bec <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801bec:	55                   	push   %ebp
  801bed:	89 e5                	mov    %esp,%ebp
  801bef:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801bf2:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801bf8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801bff:	eb 4a                	jmp    801c4b <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801c01:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c04:	8b 45 08             	mov    0x8(%ebp),%eax
  801c07:	01 c2                	add    %eax,%edx
  801c09:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c0c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c0f:	01 c8                	add    %ecx,%eax
  801c11:	8a 00                	mov    (%eax),%al
  801c13:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801c15:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c18:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c1b:	01 d0                	add    %edx,%eax
  801c1d:	8a 00                	mov    (%eax),%al
  801c1f:	3c 40                	cmp    $0x40,%al
  801c21:	7e 25                	jle    801c48 <str2lower+0x5c>
  801c23:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c26:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c29:	01 d0                	add    %edx,%eax
  801c2b:	8a 00                	mov    (%eax),%al
  801c2d:	3c 5a                	cmp    $0x5a,%al
  801c2f:	7f 17                	jg     801c48 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801c31:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c34:	8b 45 08             	mov    0x8(%ebp),%eax
  801c37:	01 d0                	add    %edx,%eax
  801c39:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c3c:	8b 55 08             	mov    0x8(%ebp),%edx
  801c3f:	01 ca                	add    %ecx,%edx
  801c41:	8a 12                	mov    (%edx),%dl
  801c43:	83 c2 20             	add    $0x20,%edx
  801c46:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801c48:	ff 45 fc             	incl   -0x4(%ebp)
  801c4b:	ff 75 0c             	pushl  0xc(%ebp)
  801c4e:	e8 01 f8 ff ff       	call   801454 <strlen>
  801c53:	83 c4 04             	add    $0x4,%esp
  801c56:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801c59:	7f a6                	jg     801c01 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801c5b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c5e:	c9                   	leave  
  801c5f:	c3                   	ret    

00801c60 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801c60:	55                   	push   %ebp
  801c61:	89 e5                	mov    %esp,%ebp
  801c63:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801c66:	a1 08 50 80 00       	mov    0x805008,%eax
  801c6b:	85 c0                	test   %eax,%eax
  801c6d:	74 2d                	je     801c9c <uheap_init+0x3c>
	{
		buddy_init();
  801c6f:	e8 bc 11 00 00       	call   802e30 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801c74:	e8 66 10 00 00       	call   802cdf <sys_get_uheap_strategy>
  801c79:	a3 48 50 90 00       	mov    %eax,0x905048
		uheapPageAllocStart = USER_HEAP_START;
  801c7e:	c7 05 20 51 90 00 00 	movl   $0x80000000,0x905120
  801c85:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801c88:	c7 05 4c 50 90 00 00 	movl   $0x80000000,0x90504c
  801c8f:	00 00 80 
		__firstTimeFlag = 0;
  801c92:	c7 05 08 50 80 00 00 	movl   $0x0,0x805008
  801c99:	00 00 00 
	}
}
  801c9c:	90                   	nop
  801c9d:	c9                   	leave  
  801c9e:	c3                   	ret    

00801c9f <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  801c9f:	55                   	push   %ebp
  801ca0:	89 e5                	mov    %esp,%ebp
  801ca2:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  801ca5:	83 ec 0c             	sub    $0xc,%esp
  801ca8:	68 00 10 00 00       	push   $0x1000
  801cad:	e8 67 00 00 00       	call   801d19 <malloc>
  801cb2:	83 c4 10             	add    $0x10,%esp
  801cb5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  801cb8:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801cbc:	75 07                	jne    801cc5 <create_buddy_space+0x26>
  801cbe:	b8 00 00 00 00       	mov    $0x0,%eax
  801cc3:	eb 1f                	jmp    801ce4 <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801cc5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cc8:	05 00 00 00 80       	add    $0x80000000,%eax
  801ccd:	c1 e8 0c             	shr    $0xc,%eax
  801cd0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  801cd3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cd6:	c7 04 85 40 50 88 00 	movl   $0x3,0x885040(,%eax,4)
  801cdd:	03 00 00 00 
	return va;
  801ce1:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801ce4:	c9                   	leave  
  801ce5:	c3                   	ret    

00801ce6 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  801ce6:	55                   	push   %ebp
  801ce7:	89 e5                	mov    %esp,%ebp
  801ce9:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801cec:	8b 45 08             	mov    0x8(%ebp),%eax
  801cef:	05 00 00 00 80       	add    $0x80000000,%eax
  801cf4:	c1 e8 0c             	shr    $0xc,%eax
  801cf7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  801cfa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cfd:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801d04:	01 00 00 00 
	free(va);
  801d08:	83 ec 0c             	sub    $0xc,%esp
  801d0b:	ff 75 08             	pushl  0x8(%ebp)
  801d0e:	e8 c2 01 00 00       	call   801ed5 <free>
  801d13:	83 c4 10             	add    $0x10,%esp

}
  801d16:	90                   	nop
  801d17:	c9                   	leave  
  801d18:	c3                   	ret    

00801d19 <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  801d19:	55                   	push   %ebp
  801d1a:	89 e5                	mov    %esp,%ebp
  801d1c:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d1f:	e8 3c ff ff ff       	call   801c60 <uheap_init>
	if (size == 0) return NULL ;
  801d24:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d28:	75 0a                	jne    801d34 <malloc+0x1b>
  801d2a:	b8 00 00 00 00       	mov    $0x0,%eax
  801d2f:	e9 9f 01 00 00       	jmp    801ed3 <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801d34:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801d3b:	77 13                	ja     801d50 <malloc+0x37>
  801d3d:	83 ec 0c             	sub    $0xc,%esp
  801d40:	ff 75 08             	pushl  0x8(%ebp)
  801d43:	e8 a3 11 00 00       	call   802eeb <alloc_block>
  801d48:	83 c4 10             	add    $0x10,%esp
  801d4b:	e9 83 01 00 00       	jmp    801ed3 <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  801d50:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  801d57:	8b 55 08             	mov    0x8(%ebp),%edx
  801d5a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d5d:	01 d0                	add    %edx,%eax
  801d5f:	48                   	dec    %eax
  801d60:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801d63:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d66:	ba 00 00 00 00       	mov    $0x0,%edx
  801d6b:	f7 75 e4             	divl   -0x1c(%ebp)
  801d6e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d71:	29 d0                	sub    %edx,%eax
  801d73:	c1 e8 0c             	shr    $0xc,%eax
  801d76:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  801d79:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801d7e:	05 00 00 00 80       	add    $0x80000000,%eax
  801d83:	c1 e8 0c             	shr    $0xc,%eax
  801d86:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  801d89:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  801d90:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  801d97:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  801d9e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  801da5:	eb 64                	jmp    801e0b <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  801da7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801daa:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801db1:	83 f8 02             	cmp    $0x2,%eax
  801db4:	75 48                	jne    801dfe <malloc+0xe5>
			if (areaSize[i] ==needed) {
  801db6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801db9:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801dc0:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801dc3:	75 08                	jne    801dcd <malloc+0xb4>
				start=i;
  801dc5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dc8:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  801dcb:	eb 46                	jmp    801e13 <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  801dcd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dd0:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801dd7:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801dda:	76 22                	jbe    801dfe <malloc+0xe5>
  801ddc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ddf:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801de6:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801de9:	76 13                	jbe    801dfe <malloc+0xe5>
				worstIndex = i;
  801deb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dee:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  801df1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801df4:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801dfb:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  801dfe:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e01:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801e08:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  801e0b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e0e:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  801e11:	72 94                	jb     801da7 <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  801e13:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801e17:	75 36                	jne    801e4f <malloc+0x136>
  801e19:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801e1d:	74 30                	je     801e4f <malloc+0x136>
		start = worstIndex;
  801e1f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e22:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  801e25:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e28:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e2b:	01 c2                	add    %eax,%edx
  801e2d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e30:	2b 45 dc             	sub    -0x24(%ebp),%eax
  801e33:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  801e3a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e3d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e40:	01 d0                	add    %edx,%eax
  801e42:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801e49:	02 00 00 00 
  801e4d:	eb 43                	jmp    801e92 <malloc+0x179>

	else if (start ==NO_AREA){
  801e4f:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801e53:	75 3d                	jne    801e92 <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  801e55:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801e5a:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801e5f:	29 c2                	sub    %eax,%edx
  801e61:	89 d0                	mov    %edx,%eax
  801e63:	c1 e8 0c             	shr    $0xc,%eax
  801e66:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  801e69:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e6c:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801e6f:	76 07                	jbe    801e78 <malloc+0x15f>
  801e71:	b8 00 00 00 00       	mov    $0x0,%eax
  801e76:	eb 5b                	jmp    801ed3 <malloc+0x1ba>

		start=usedPages;
  801e78:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e7b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  801e7e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e81:	c1 e0 0c             	shl    $0xc,%eax
  801e84:	89 c2                	mov    %eax,%edx
  801e86:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801e8b:	01 d0                	add    %edx,%eax
  801e8d:	a3 4c 50 90 00       	mov    %eax,0x90504c

	areaSize[start]= needed;
  801e92:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e95:	8b 55 dc             	mov    -0x24(%ebp),%edx
  801e98:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[start]= AREA_USED;
  801e9f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ea2:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801ea9:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  801ead:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eb0:	05 00 00 08 00       	add    $0x80000,%eax
  801eb5:	c1 e0 0c             	shl    $0xc,%eax
  801eb8:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  801ebb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ebe:	c1 e0 0c             	shl    $0xc,%eax
  801ec1:	83 ec 08             	sub    $0x8,%esp
  801ec4:	50                   	push   %eax
  801ec5:	ff 75 d0             	pushl  -0x30(%ebp)
  801ec8:	e8 47 0f 00 00       	call   802e14 <sys_allocate_user_mem>
  801ecd:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  801ed0:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  801ed3:	c9                   	leave  
  801ed4:	c3                   	ret    

00801ed5 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  801ed5:	55                   	push   %ebp
  801ed6:	89 e5                	mov    %esp,%ebp
  801ed8:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801edb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801edf:	0f 84 ea 01 00 00    	je     8020cf <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  801ee5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ee8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  801eeb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801eee:	85 c0                	test   %eax,%eax
  801ef0:	79 0a                	jns    801efc <free+0x27>
  801ef2:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801ef7:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801efa:	72 17                	jb     801f13 <free+0x3e>
  801efc:	83 ec 04             	sub    $0x4,%esp
  801eff:	68 08 42 80 00       	push   $0x804208
  801f04:	68 86 00 00 00       	push   $0x86
  801f09:	68 1f 42 80 00       	push   $0x80421f
  801f0e:	e8 7c 17 00 00       	call   80368f <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  801f13:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f16:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801f19:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f1c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801f21:	05 00 00 00 80       	add    $0x80000000,%eax
  801f26:	c1 e8 0c             	shr    $0xc,%eax
  801f29:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  801f2c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f2f:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801f36:	83 f8 03             	cmp    $0x3,%eax
  801f39:	75 13                	jne    801f4e <free+0x79>
		free_block(virtual_address);
  801f3b:	83 ec 0c             	sub    $0xc,%esp
  801f3e:	ff 75 08             	pushl  0x8(%ebp)
  801f41:	e8 0b 13 00 00       	call   803251 <free_block>
  801f46:	83 c4 10             	add    $0x10,%esp
		return;}
  801f49:	e9 82 01 00 00       	jmp    8020d0 <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  801f4e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f51:	25 ff 0f 00 00       	and    $0xfff,%eax
  801f56:	85 c0                	test   %eax,%eax
  801f58:	75 0f                	jne    801f69 <free+0x94>
  801f5a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f5d:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801f64:	83 f8 01             	cmp    $0x1,%eax
  801f67:	74 17                	je     801f80 <free+0xab>
  801f69:	83 ec 04             	sub    $0x4,%esp
  801f6c:	68 08 42 80 00       	push   $0x804208
  801f71:	68 8e 00 00 00       	push   $0x8e
  801f76:	68 1f 42 80 00       	push   $0x80421f
  801f7b:	e8 0f 17 00 00       	call   80368f <_panic>

	uint32 n =areaSize[index];
  801f80:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f83:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801f8a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  801f8d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f90:	c1 e0 0c             	shl    $0xc,%eax
  801f93:	83 ec 08             	sub    $0x8,%esp
  801f96:	50                   	push   %eax
  801f97:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f9a:	e8 59 0e 00 00       	call   802df8 <sys_free_user_mem>
  801f9f:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  801fa2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fa5:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  801fac:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  801fb0:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801fb5:	05 00 00 00 80       	add    $0x80000000,%eax
  801fba:	c1 e8 0c             	shr    $0xc,%eax
  801fbd:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  801fc0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801fc3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fc6:	01 d0                	add    %edx,%eax
  801fc8:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  801fcb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fce:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801fd1:	73 45                	jae    802018 <free+0x143>
  801fd3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fd6:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801fdd:	83 f8 02             	cmp    $0x2,%eax
  801fe0:	75 36                	jne    802018 <free+0x143>
		n +=areaSize[next];
  801fe2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fe5:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801fec:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  801fef:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ff2:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  801ff9:	00 00 00 00 
		areaState[next] =AREA_NONE;
  801ffd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802000:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802007:	00 00 00 00 
		areaSize[index] =n;}
  80200b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80200e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802011:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)

	uint32 prev =NO_AREA;
  802018:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  80201f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  802026:	eb 13                	jmp    80203b <free+0x166>
		prev =i;
  802028:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80202b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  80202e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802031:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802038:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  80203b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80203e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802041:	72 e5                	jb     802028 <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  802043:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  802047:	74 4b                	je     802094 <free+0x1bf>
  802049:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80204c:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802053:	83 f8 02             	cmp    $0x2,%eax
  802056:	75 3c                	jne    802094 <free+0x1bf>
		n +=areaSize[prev];
  802058:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80205b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802062:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  802065:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802068:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  80206f:	00 00 00 00 
		areaState[index] =AREA_NONE;
  802073:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802076:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80207d:	00 00 00 00 
		areaSize[prev] =n;
  802081:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802084:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802087:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		index = prev;}
  80208e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802091:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  802094:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802097:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80209a:	01 d0                	add    %edx,%eax
  80209c:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80209f:	75 2f                	jne    8020d0 <free+0x1fb>
		areaSize[index] =0;
  8020a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020a4:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8020ab:	00 00 00 00 
		areaState[index] =AREA_NONE;
  8020af:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020b2:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8020b9:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  8020bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020c0:	05 00 00 08 00       	add    $0x80000,%eax
  8020c5:	c1 e0 0c             	shl    $0xc,%eax
  8020c8:	a3 4c 50 90 00       	mov    %eax,0x90504c
  8020cd:	eb 01                	jmp    8020d0 <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  8020cf:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  8020d0:	c9                   	leave  
  8020d1:	c3                   	ret    

008020d2 <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  8020d2:	55                   	push   %ebp
  8020d3:	89 e5                	mov    %esp,%ebp
  8020d5:	83 ec 58             	sub    $0x58,%esp
  8020d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8020db:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8020de:	e8 7d fb ff ff       	call   801c60 <uheap_init>
	if (size == 0) return NULL ;
  8020e3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8020e7:	75 0a                	jne    8020f3 <smalloc+0x21>
  8020e9:	b8 00 00 00 00       	mov    $0x0,%eax
  8020ee:	e9 e4 02 00 00       	jmp    8023d7 <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  8020f3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8020f7:	75 0a                	jne    802103 <smalloc+0x31>
  8020f9:	b8 00 00 00 00       	mov    $0x0,%eax
  8020fe:	e9 d4 02 00 00       	jmp    8023d7 <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  802103:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  80210a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80210d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802110:	01 d0                	add    %edx,%eax
  802112:	48                   	dec    %eax
  802113:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  802116:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802119:	ba 00 00 00 00       	mov    $0x0,%edx
  80211e:	f7 75 d8             	divl   -0x28(%ebp)
  802121:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802124:	29 d0                	sub    %edx,%eax
  802126:	c1 e8 0c             	shr    $0xc,%eax
  802129:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  80212c:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802131:	05 00 00 00 80       	add    $0x80000000,%eax
  802136:	c1 e8 0c             	shr    $0xc,%eax
  802139:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  80213c:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  802143:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  80214a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  802151:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  802158:	eb 64                	jmp    8021be <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  80215a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80215d:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802164:	83 f8 02             	cmp    $0x2,%eax
  802167:	75 48                	jne    8021b1 <smalloc+0xdf>
		if (areaSize[i] == need){
  802169:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80216c:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802173:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  802176:	75 08                	jne    802180 <smalloc+0xae>
		 bgin = i;
  802178:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80217b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  80217e:	eb 46                	jmp    8021c6 <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  802180:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802183:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80218a:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  80218d:	76 22                	jbe    8021b1 <smalloc+0xdf>
  80218f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802192:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802199:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80219c:	76 13                	jbe    8021b1 <smalloc+0xdf>
				gindex=i;
  80219e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  8021a4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021a7:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8021ae:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  8021b1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021b4:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8021bb:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  8021be:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021c1:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8021c4:	72 94                	jb     80215a <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  8021c6:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8021ca:	75 36                	jne    802202 <smalloc+0x130>
  8021cc:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8021d0:	74 30                	je     802202 <smalloc+0x130>
		bgin = gindex;
  8021d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021d5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  8021d8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8021db:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8021de:	01 c2                	add    %eax,%edx
  8021e0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021e3:	2b 45 d0             	sub    -0x30(%ebp),%eax
  8021e6:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  8021ed:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8021f0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8021f3:	01 d0                	add    %edx,%eax
  8021f5:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8021fc:	02 00 00 00 
  802200:	eb 46                	jmp    802248 <smalloc+0x176>
	else if (bgin==NO_AREA) {
  802202:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802206:	75 40                	jne    802248 <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  802208:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80220d:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802212:	29 c2                	sub    %eax,%edx
  802214:	89 d0                	mov    %edx,%eax
  802216:	c1 e8 0c             	shr    $0xc,%eax
  802219:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  80221c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80221f:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802222:	76 0a                	jbe    80222e <smalloc+0x15c>
  802224:	b8 00 00 00 00       	mov    $0x0,%eax
  802229:	e9 a9 01 00 00       	jmp    8023d7 <smalloc+0x305>
	bgin = uPag;
  80222e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802231:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  802234:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802237:	c1 e0 0c             	shl    $0xc,%eax
  80223a:	89 c2                	mov    %eax,%edx
  80223c:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802241:	01 d0                	add    %edx,%eax
  802243:	a3 4c 50 90 00       	mov    %eax,0x90504c
}
	areaSize[bgin]=need;
  802248:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80224b:	8b 55 d0             	mov    -0x30(%ebp),%edx
  80224e:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin]=AREA_USED;
  802255:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802258:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  80225f:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  802263:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802266:	05 00 00 08 00       	add    $0x80000,%eax
  80226b:	c1 e0 0c             	shl    $0xc,%eax
  80226e:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  802271:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802274:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  802278:	52                   	push   %edx
  802279:	50                   	push   %eax
  80227a:	ff 75 0c             	pushl  0xc(%ebp)
  80227d:	ff 75 08             	pushl  0x8(%ebp)
  802280:	e8 2f 08 00 00       	call   802ab4 <sys_create_shared_object>
  802285:	83 c4 10             	add    $0x10,%esp
  802288:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  80228b:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  80228f:	0f 89 3f 01 00 00    	jns    8023d4 <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  802295:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802298:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80229f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  8022a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022a5:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8022ac:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8022b0:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8022b5:	05 00 00 00 80       	add    $0x80000000,%eax
  8022ba:	c1 e8 0c             	shr    $0xc,%eax
  8022bd:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  8022c0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8022c3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8022c6:	01 d0                	add    %edx,%eax
  8022c8:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  8022cb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8022ce:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8022d1:	73 45                	jae    802318 <smalloc+0x246>
  8022d3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8022d6:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8022dd:	83 f8 02             	cmp    $0x2,%eax
  8022e0:	75 36                	jne    802318 <smalloc+0x246>
				n +=areaSize[next];
  8022e2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8022e5:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8022ec:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  8022ef:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8022f2:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8022f9:	00 00 00 00 
				areaState[next] = AREA_NONE;
  8022fd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802300:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802307:	00 00 00 00 
                areaSize[bgin] = n; }
  80230b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80230e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802311:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			    uint32 pre = NO_AREA;
  802318:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  80231f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  802326:	eb 13                	jmp    80233b <smalloc+0x269>
				pre = scann;
  802328:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80232b:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  80232e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802331:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802338:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  80233b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80233e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802341:	72 e5                	jb     802328 <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  802343:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  802347:	74 4b                	je     802394 <smalloc+0x2c2>
  802349:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80234c:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802353:	83 f8 02             	cmp    $0x2,%eax
  802356:	75 3c                	jne    802394 <smalloc+0x2c2>
				n+=areaSize[pre];
  802358:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80235b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802362:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  802365:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802368:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  80236f:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  802373:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802376:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80237d:	00 00 00 00 
				areaSize[pre] = n;
  802381:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802384:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802387:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
				bgin = pre;
  80238e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802391:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  802394:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802397:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80239a:	01 d0                	add    %edx,%eax
  80239c:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80239f:	75 2c                	jne    8023cd <smalloc+0x2fb>
				areaSize[bgin]= 0;
  8023a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023a4:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8023ab:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  8023af:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023b2:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8023b9:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  8023bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023c0:	05 00 00 08 00       	add    $0x80000,%eax
  8023c5:	c1 e0 0c             	shl    $0xc,%eax
  8023c8:	a3 4c 50 90 00       	mov    %eax,0x90504c
			return NULL; }
  8023cd:	b8 00 00 00 00       	mov    $0x0,%eax
  8023d2:	eb 03                	jmp    8023d7 <smalloc+0x305>
	return (void*)address;
  8023d4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  8023d7:	c9                   	leave  
  8023d8:	c3                   	ret    

008023d9 <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  8023d9:	55                   	push   %ebp
  8023da:	89 e5                	mov    %esp,%ebp
  8023dc:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8023df:	e8 7c f8 ff ff       	call   801c60 <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  8023e4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8023e8:	75 0a                	jne    8023f4 <sget+0x1b>
  8023ea:	b8 00 00 00 00       	mov    $0x0,%eax
  8023ef:	e9 08 03 00 00       	jmp    8026fc <sget+0x323>
	int size = 0;
  8023f4:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8023fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8023fe:	83 ec 04             	sub    $0x4,%esp
  802401:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  802404:	52                   	push   %edx
  802405:	ff 75 0c             	pushl  0xc(%ebp)
  802408:	50                   	push   %eax
  802409:	e8 d0 06 00 00       	call   802ade <sys_get_share_info>
  80240e:	83 c4 10             	add    $0x10,%esp
  802411:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  802414:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  802418:	78 07                	js     802421 <sget+0x48>
  80241a:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  80241d:	85 c0                	test   %eax,%eax
  80241f:	7f 0a                	jg     80242b <sget+0x52>
  802421:	b8 00 00 00 00       	mov    $0x0,%eax
  802426:	e9 d1 02 00 00       	jmp    8026fc <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  80242b:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  802432:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  802435:	89 c2                	mov    %eax,%edx
  802437:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80243a:	01 d0                	add    %edx,%eax
  80243c:	48                   	dec    %eax
  80243d:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802440:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802443:	ba 00 00 00 00       	mov    $0x0,%edx
  802448:	f7 75 d4             	divl   -0x2c(%ebp)
  80244b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80244e:	29 d0                	sub    %edx,%eax
  802450:	c1 e8 0c             	shr    $0xc,%eax
  802453:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802456:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80245b:	05 00 00 00 80       	add    $0x80000000,%eax
  802460:	c1 e8 0c             	shr    $0xc,%eax
  802463:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  802466:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  80246d:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  802474:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  80247b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  802482:	eb 64                	jmp    8024e8 <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  802484:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802487:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80248e:	83 f8 02             	cmp    $0x2,%eax
  802491:	75 48                	jne    8024db <sget+0x102>
		if (areaSize[i]==need) {
  802493:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802496:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80249d:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8024a0:	75 08                	jne    8024aa <sget+0xd1>
			bgin =i;
  8024a2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  8024a8:	eb 46                	jmp    8024f0 <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  8024aa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024ad:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8024b4:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8024b7:	76 22                	jbe    8024db <sget+0x102>
  8024b9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024bc:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8024c3:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8024c6:	76 13                	jbe    8024db <sget+0x102>
			gindex = i;
  8024c8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024cb:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  8024ce:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024d1:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8024d8:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  8024db:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024de:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8024e5:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  8024e8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8024eb:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8024ee:	72 94                	jb     802484 <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  8024f0:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8024f4:	75 36                	jne    80252c <sget+0x153>
  8024f6:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8024fa:	74 30                	je     80252c <sget+0x153>
	 bgin = gindex;
  8024fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024ff:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  802502:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802505:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802508:	01 c2                	add    %eax,%edx
  80250a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80250d:	2b 45 cc             	sub    -0x34(%ebp),%eax
  802510:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  802517:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80251a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80251d:	01 d0                	add    %edx,%eax
  80251f:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802526:	02 00 00 00 
  80252a:	eb 46                	jmp    802572 <sget+0x199>
  80252c:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802530:	75 40                	jne    802572 <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  802532:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802537:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80253c:	29 c2                	sub    %eax,%edx
  80253e:	89 d0                	mov    %edx,%eax
  802540:	c1 e8 0c             	shr    $0xc,%eax
  802543:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  802546:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802549:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  80254c:	76 0a                	jbe    802558 <sget+0x17f>
  80254e:	b8 00 00 00 00       	mov    $0x0,%eax
  802553:	e9 a4 01 00 00       	jmp    8026fc <sget+0x323>
		bgin = usPag;
  802558:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80255b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  80255e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802561:	c1 e0 0c             	shl    $0xc,%eax
  802564:	89 c2                	mov    %eax,%edx
  802566:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80256b:	01 d0                	add    %edx,%eax
  80256d:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
	areaSize[bgin] = need;
  802572:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802575:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802578:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin] = AREA_USED;
  80257f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802582:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  802589:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  80258d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802590:	05 00 00 08 00       	add    $0x80000,%eax
  802595:	c1 e0 0c             	shl    $0xc,%eax
  802598:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  80259b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80259e:	83 ec 08             	sub    $0x8,%esp
  8025a1:	50                   	push   %eax
  8025a2:	ff 75 d8             	pushl  -0x28(%ebp)
  8025a5:	e8 52 05 00 00       	call   802afc <sys_get_shared_object>
  8025aa:	83 c4 10             	add    $0x10,%esp
  8025ad:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  8025b0:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8025b4:	0f 89 3f 01 00 00    	jns    8026f9 <sget+0x320>
		uint32 n = areaSize[bgin];
  8025ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025bd:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8025c4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  8025c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025ca:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8025d1:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8025d5:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8025da:	05 00 00 00 80       	add    $0x80000000,%eax
  8025df:	c1 e8 0c             	shr    $0xc,%eax
  8025e2:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  8025e5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8025e8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8025eb:	01 d0                	add    %edx,%eax
  8025ed:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  8025f0:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8025f3:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8025f6:	73 45                	jae    80263d <sget+0x264>
  8025f8:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8025fb:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802602:	83 f8 02             	cmp    $0x2,%eax
  802605:	75 36                	jne    80263d <sget+0x264>
		n += areaSize[next];
  802607:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80260a:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802611:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  802614:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802617:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  80261e:	00 00 00 00 
			areaState[next] = AREA_NONE;
  802622:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802625:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80262c:	00 00 00 00 
			areaSize[bgin] = n;}
  802630:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802633:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802636:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		uint32 pre = NO_AREA;
  80263d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  802644:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  80264b:	eb 13                	jmp    802660 <sget+0x287>
			 pre=scann;
  80264d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802650:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  802653:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802656:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80265d:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  802660:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802663:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802666:	72 e5                	jb     80264d <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  802668:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  80266c:	74 4b                	je     8026b9 <sget+0x2e0>
  80266e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802671:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802678:	83 f8 02             	cmp    $0x2,%eax
  80267b:	75 3c                	jne    8026b9 <sget+0x2e0>
			n += areaSize[pre];
  80267d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802680:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802687:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  80268a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80268d:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802694:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  802698:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80269b:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8026a2:	00 00 00 00 
			areaSize[pre]=n;
  8026a6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8026a9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8026ac:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			bgin = pre;}
  8026b3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8026b6:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  8026b9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026bc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026bf:	01 d0                	add    %edx,%eax
  8026c1:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8026c4:	75 2c                	jne    8026f2 <sget+0x319>
			areaSize[bgin] = 0;
  8026c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026c9:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8026d0:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  8026d4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026d7:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8026de:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  8026e2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026e5:	05 00 00 08 00       	add    $0x80000,%eax
  8026ea:	c1 e0 0c             	shl    $0xc,%eax
  8026ed:	a3 4c 50 90 00       	mov    %eax,0x90504c
		return NULL;
  8026f2:	b8 00 00 00 00       	mov    $0x0,%eax
  8026f7:	eb 03                	jmp    8026fc <sget+0x323>
	}
	    return (void*)address;
  8026f9:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  8026fc:	c9                   	leave  
  8026fd:	c3                   	ret    

008026fe <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8026fe:	55                   	push   %ebp
  8026ff:	89 e5                	mov    %esp,%ebp
  802701:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  802704:	8b 45 08             	mov    0x8(%ebp),%eax
  802707:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  80270a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80270d:	85 c0                	test   %eax,%eax
  80270f:	79 16                	jns    802727 <sfree+0x29>
  802711:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802716:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  802719:	73 0c                	jae    802727 <sfree+0x29>
  80271b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80271e:	25 ff 0f 00 00       	and    $0xfff,%eax
  802723:	85 c0                	test   %eax,%eax
  802725:	74 17                	je     80273e <sfree+0x40>
  802727:	83 ec 04             	sub    $0x4,%esp
  80272a:	68 2b 42 80 00       	push   $0x80422b
  80272f:	68 4e 01 00 00       	push   $0x14e
  802734:	68 1f 42 80 00       	push   $0x80421f
  802739:	e8 51 0f 00 00       	call   80368f <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  80273e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802741:	05 00 00 00 80       	add    $0x80000000,%eax
  802746:	c1 e8 0c             	shr    $0xc,%eax
  802749:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  80274c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80274f:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802756:	83 f8 01             	cmp    $0x1,%eax
  802759:	74 17                	je     802772 <sfree+0x74>
  80275b:	83 ec 04             	sub    $0x4,%esp
  80275e:	68 2b 42 80 00       	push   $0x80422b
  802763:	68 50 01 00 00       	push   $0x150
  802768:	68 1f 42 80 00       	push   $0x80421f
  80276d:	e8 1d 0f 00 00       	call   80368f <_panic>
	sys_delete_shared_object(0, virtual_address);
  802772:	83 ec 08             	sub    $0x8,%esp
  802775:	ff 75 08             	pushl  0x8(%ebp)
  802778:	6a 00                	push   $0x0
  80277a:	e8 9a 03 00 00       	call   802b19 <sys_delete_shared_object>
  80277f:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  802782:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802785:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80278c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  80278f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802792:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802799:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  80279d:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8027a2:	05 00 00 00 80       	add    $0x80000000,%eax
  8027a7:	c1 e8 0c             	shr    $0xc,%eax
  8027aa:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  8027ad:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027b3:	01 d0                	add    %edx,%eax
  8027b5:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  8027b8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8027bb:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8027be:	73 45                	jae    802805 <sfree+0x107>
  8027c0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8027c3:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8027ca:	83 f8 02             	cmp    $0x2,%eax
  8027cd:	75 36                	jne    802805 <sfree+0x107>
			n += areaSize[next];
  8027cf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8027d2:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8027d9:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  8027dc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8027df:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8027e6:	00 00 00 00 
			areaState[next] = AREA_NONE;
  8027ea:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8027ed:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8027f4:	00 00 00 00 
			areaSize[start] = n;
  8027f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027fb:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8027fe:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  802805:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  80280c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  802813:	eb 13                	jmp    802828 <sfree+0x12a>
		prev = k;
  802815:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802818:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  80281b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80281e:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802825:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  802828:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80282b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80282e:	72 e5                	jb     802815 <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  802830:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  802834:	74 4b                	je     802881 <sfree+0x183>
  802836:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802839:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802840:	83 f8 02             	cmp    $0x2,%eax
  802843:	75 3c                	jne    802881 <sfree+0x183>
		n += areaSize[prev];
  802845:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802848:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80284f:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  802852:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802855:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  80285c:	00 00 00 00 
		areaState[start] = AREA_NONE;
  802860:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802863:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80286a:	00 00 00 00 
		areaSize[prev] = n;
  80286e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802871:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802874:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		start = prev;
  80287b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80287e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  802881:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802884:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802887:	01 d0                	add    %edx,%eax
  802889:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80288c:	75 2c                	jne    8028ba <sfree+0x1bc>
		areaSize[start] = 0;
  80288e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802891:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802898:	00 00 00 00 
		areaState[start] = AREA_NONE;
  80289c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80289f:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8028a6:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  8028aa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028ad:	05 00 00 08 00       	add    $0x80000,%eax
  8028b2:	c1 e0 0c             	shl    $0xc,%eax
  8028b5:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
}
  8028ba:	90                   	nop
  8028bb:	c9                   	leave  
  8028bc:	c3                   	ret    

008028bd <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8028bd:	55                   	push   %ebp
  8028be:	89 e5                	mov    %esp,%ebp
  8028c0:	57                   	push   %edi
  8028c1:	56                   	push   %esi
  8028c2:	53                   	push   %ebx
  8028c3:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8028c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8028c9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028cc:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8028cf:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8028d2:	8b 7d 18             	mov    0x18(%ebp),%edi
  8028d5:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8028d8:	cd 30                	int    $0x30
  8028da:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8028dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8028e0:	83 c4 10             	add    $0x10,%esp
  8028e3:	5b                   	pop    %ebx
  8028e4:	5e                   	pop    %esi
  8028e5:	5f                   	pop    %edi
  8028e6:	5d                   	pop    %ebp
  8028e7:	c3                   	ret    

008028e8 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8028e8:	55                   	push   %ebp
  8028e9:	89 e5                	mov    %esp,%ebp
  8028eb:	83 ec 04             	sub    $0x4,%esp
  8028ee:	8b 45 10             	mov    0x10(%ebp),%eax
  8028f1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8028f4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8028f7:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8028fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8028fe:	6a 00                	push   $0x0
  802900:	51                   	push   %ecx
  802901:	52                   	push   %edx
  802902:	ff 75 0c             	pushl  0xc(%ebp)
  802905:	50                   	push   %eax
  802906:	6a 00                	push   $0x0
  802908:	e8 b0 ff ff ff       	call   8028bd <syscall>
  80290d:	83 c4 18             	add    $0x18,%esp
}
  802910:	90                   	nop
  802911:	c9                   	leave  
  802912:	c3                   	ret    

00802913 <sys_cgetc>:

int
sys_cgetc(void)
{
  802913:	55                   	push   %ebp
  802914:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802916:	6a 00                	push   $0x0
  802918:	6a 00                	push   $0x0
  80291a:	6a 00                	push   $0x0
  80291c:	6a 00                	push   $0x0
  80291e:	6a 00                	push   $0x0
  802920:	6a 02                	push   $0x2
  802922:	e8 96 ff ff ff       	call   8028bd <syscall>
  802927:	83 c4 18             	add    $0x18,%esp
}
  80292a:	c9                   	leave  
  80292b:	c3                   	ret    

0080292c <sys_lock_cons>:

void sys_lock_cons(void)
{
  80292c:	55                   	push   %ebp
  80292d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80292f:	6a 00                	push   $0x0
  802931:	6a 00                	push   $0x0
  802933:	6a 00                	push   $0x0
  802935:	6a 00                	push   $0x0
  802937:	6a 00                	push   $0x0
  802939:	6a 03                	push   $0x3
  80293b:	e8 7d ff ff ff       	call   8028bd <syscall>
  802940:	83 c4 18             	add    $0x18,%esp
}
  802943:	90                   	nop
  802944:	c9                   	leave  
  802945:	c3                   	ret    

00802946 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802946:	55                   	push   %ebp
  802947:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802949:	6a 00                	push   $0x0
  80294b:	6a 00                	push   $0x0
  80294d:	6a 00                	push   $0x0
  80294f:	6a 00                	push   $0x0
  802951:	6a 00                	push   $0x0
  802953:	6a 04                	push   $0x4
  802955:	e8 63 ff ff ff       	call   8028bd <syscall>
  80295a:	83 c4 18             	add    $0x18,%esp
}
  80295d:	90                   	nop
  80295e:	c9                   	leave  
  80295f:	c3                   	ret    

00802960 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802960:	55                   	push   %ebp
  802961:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802963:	8b 55 0c             	mov    0xc(%ebp),%edx
  802966:	8b 45 08             	mov    0x8(%ebp),%eax
  802969:	6a 00                	push   $0x0
  80296b:	6a 00                	push   $0x0
  80296d:	6a 00                	push   $0x0
  80296f:	52                   	push   %edx
  802970:	50                   	push   %eax
  802971:	6a 08                	push   $0x8
  802973:	e8 45 ff ff ff       	call   8028bd <syscall>
  802978:	83 c4 18             	add    $0x18,%esp
}
  80297b:	c9                   	leave  
  80297c:	c3                   	ret    

0080297d <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80297d:	55                   	push   %ebp
  80297e:	89 e5                	mov    %esp,%ebp
  802980:	56                   	push   %esi
  802981:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802982:	8b 75 18             	mov    0x18(%ebp),%esi
  802985:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802988:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80298b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80298e:	8b 45 08             	mov    0x8(%ebp),%eax
  802991:	56                   	push   %esi
  802992:	53                   	push   %ebx
  802993:	51                   	push   %ecx
  802994:	52                   	push   %edx
  802995:	50                   	push   %eax
  802996:	6a 09                	push   $0x9
  802998:	e8 20 ff ff ff       	call   8028bd <syscall>
  80299d:	83 c4 18             	add    $0x18,%esp
}
  8029a0:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8029a3:	5b                   	pop    %ebx
  8029a4:	5e                   	pop    %esi
  8029a5:	5d                   	pop    %ebp
  8029a6:	c3                   	ret    

008029a7 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8029a7:	55                   	push   %ebp
  8029a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8029aa:	6a 00                	push   $0x0
  8029ac:	6a 00                	push   $0x0
  8029ae:	6a 00                	push   $0x0
  8029b0:	6a 00                	push   $0x0
  8029b2:	ff 75 08             	pushl  0x8(%ebp)
  8029b5:	6a 0a                	push   $0xa
  8029b7:	e8 01 ff ff ff       	call   8028bd <syscall>
  8029bc:	83 c4 18             	add    $0x18,%esp
}
  8029bf:	c9                   	leave  
  8029c0:	c3                   	ret    

008029c1 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8029c1:	55                   	push   %ebp
  8029c2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8029c4:	6a 00                	push   $0x0
  8029c6:	6a 00                	push   $0x0
  8029c8:	6a 00                	push   $0x0
  8029ca:	ff 75 0c             	pushl  0xc(%ebp)
  8029cd:	ff 75 08             	pushl  0x8(%ebp)
  8029d0:	6a 0b                	push   $0xb
  8029d2:	e8 e6 fe ff ff       	call   8028bd <syscall>
  8029d7:	83 c4 18             	add    $0x18,%esp
}
  8029da:	c9                   	leave  
  8029db:	c3                   	ret    

008029dc <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8029dc:	55                   	push   %ebp
  8029dd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8029df:	6a 00                	push   $0x0
  8029e1:	6a 00                	push   $0x0
  8029e3:	6a 00                	push   $0x0
  8029e5:	6a 00                	push   $0x0
  8029e7:	6a 00                	push   $0x0
  8029e9:	6a 0c                	push   $0xc
  8029eb:	e8 cd fe ff ff       	call   8028bd <syscall>
  8029f0:	83 c4 18             	add    $0x18,%esp
}
  8029f3:	c9                   	leave  
  8029f4:	c3                   	ret    

008029f5 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8029f5:	55                   	push   %ebp
  8029f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8029f8:	6a 00                	push   $0x0
  8029fa:	6a 00                	push   $0x0
  8029fc:	6a 00                	push   $0x0
  8029fe:	6a 00                	push   $0x0
  802a00:	6a 00                	push   $0x0
  802a02:	6a 0d                	push   $0xd
  802a04:	e8 b4 fe ff ff       	call   8028bd <syscall>
  802a09:	83 c4 18             	add    $0x18,%esp
}
  802a0c:	c9                   	leave  
  802a0d:	c3                   	ret    

00802a0e <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802a0e:	55                   	push   %ebp
  802a0f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802a11:	6a 00                	push   $0x0
  802a13:	6a 00                	push   $0x0
  802a15:	6a 00                	push   $0x0
  802a17:	6a 00                	push   $0x0
  802a19:	6a 00                	push   $0x0
  802a1b:	6a 0e                	push   $0xe
  802a1d:	e8 9b fe ff ff       	call   8028bd <syscall>
  802a22:	83 c4 18             	add    $0x18,%esp
}
  802a25:	c9                   	leave  
  802a26:	c3                   	ret    

00802a27 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802a27:	55                   	push   %ebp
  802a28:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802a2a:	6a 00                	push   $0x0
  802a2c:	6a 00                	push   $0x0
  802a2e:	6a 00                	push   $0x0
  802a30:	6a 00                	push   $0x0
  802a32:	6a 00                	push   $0x0
  802a34:	6a 0f                	push   $0xf
  802a36:	e8 82 fe ff ff       	call   8028bd <syscall>
  802a3b:	83 c4 18             	add    $0x18,%esp
}
  802a3e:	c9                   	leave  
  802a3f:	c3                   	ret    

00802a40 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802a40:	55                   	push   %ebp
  802a41:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802a43:	6a 00                	push   $0x0
  802a45:	6a 00                	push   $0x0
  802a47:	6a 00                	push   $0x0
  802a49:	6a 00                	push   $0x0
  802a4b:	ff 75 08             	pushl  0x8(%ebp)
  802a4e:	6a 10                	push   $0x10
  802a50:	e8 68 fe ff ff       	call   8028bd <syscall>
  802a55:	83 c4 18             	add    $0x18,%esp
}
  802a58:	c9                   	leave  
  802a59:	c3                   	ret    

00802a5a <sys_scarce_memory>:

void sys_scarce_memory()
{
  802a5a:	55                   	push   %ebp
  802a5b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802a5d:	6a 00                	push   $0x0
  802a5f:	6a 00                	push   $0x0
  802a61:	6a 00                	push   $0x0
  802a63:	6a 00                	push   $0x0
  802a65:	6a 00                	push   $0x0
  802a67:	6a 11                	push   $0x11
  802a69:	e8 4f fe ff ff       	call   8028bd <syscall>
  802a6e:	83 c4 18             	add    $0x18,%esp
}
  802a71:	90                   	nop
  802a72:	c9                   	leave  
  802a73:	c3                   	ret    

00802a74 <sys_cputc>:

void
sys_cputc(const char c)
{
  802a74:	55                   	push   %ebp
  802a75:	89 e5                	mov    %esp,%ebp
  802a77:	83 ec 04             	sub    $0x4,%esp
  802a7a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a7d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802a80:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802a84:	6a 00                	push   $0x0
  802a86:	6a 00                	push   $0x0
  802a88:	6a 00                	push   $0x0
  802a8a:	6a 00                	push   $0x0
  802a8c:	50                   	push   %eax
  802a8d:	6a 01                	push   $0x1
  802a8f:	e8 29 fe ff ff       	call   8028bd <syscall>
  802a94:	83 c4 18             	add    $0x18,%esp
}
  802a97:	90                   	nop
  802a98:	c9                   	leave  
  802a99:	c3                   	ret    

00802a9a <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802a9a:	55                   	push   %ebp
  802a9b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802a9d:	6a 00                	push   $0x0
  802a9f:	6a 00                	push   $0x0
  802aa1:	6a 00                	push   $0x0
  802aa3:	6a 00                	push   $0x0
  802aa5:	6a 00                	push   $0x0
  802aa7:	6a 14                	push   $0x14
  802aa9:	e8 0f fe ff ff       	call   8028bd <syscall>
  802aae:	83 c4 18             	add    $0x18,%esp
}
  802ab1:	90                   	nop
  802ab2:	c9                   	leave  
  802ab3:	c3                   	ret    

00802ab4 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802ab4:	55                   	push   %ebp
  802ab5:	89 e5                	mov    %esp,%ebp
  802ab7:	83 ec 04             	sub    $0x4,%esp
  802aba:	8b 45 10             	mov    0x10(%ebp),%eax
  802abd:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802ac0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802ac3:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802ac7:	8b 45 08             	mov    0x8(%ebp),%eax
  802aca:	6a 00                	push   $0x0
  802acc:	51                   	push   %ecx
  802acd:	52                   	push   %edx
  802ace:	ff 75 0c             	pushl  0xc(%ebp)
  802ad1:	50                   	push   %eax
  802ad2:	6a 15                	push   $0x15
  802ad4:	e8 e4 fd ff ff       	call   8028bd <syscall>
  802ad9:	83 c4 18             	add    $0x18,%esp
}
  802adc:	c9                   	leave  
  802add:	c3                   	ret    

00802ade <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802ade:	55                   	push   %ebp
  802adf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802ae1:	8b 55 10             	mov    0x10(%ebp),%edx
  802ae4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ae7:	6a 00                	push   $0x0
  802ae9:	6a 00                	push   $0x0
  802aeb:	52                   	push   %edx
  802aec:	50                   	push   %eax
  802aed:	ff 75 08             	pushl  0x8(%ebp)
  802af0:	6a 16                	push   $0x16
  802af2:	e8 c6 fd ff ff       	call   8028bd <syscall>
  802af7:	83 c4 18             	add    $0x18,%esp
}
  802afa:	c9                   	leave  
  802afb:	c3                   	ret    

00802afc <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802afc:	55                   	push   %ebp
  802afd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802aff:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b02:	8b 45 08             	mov    0x8(%ebp),%eax
  802b05:	6a 00                	push   $0x0
  802b07:	6a 00                	push   $0x0
  802b09:	6a 00                	push   $0x0
  802b0b:	52                   	push   %edx
  802b0c:	50                   	push   %eax
  802b0d:	6a 17                	push   $0x17
  802b0f:	e8 a9 fd ff ff       	call   8028bd <syscall>
  802b14:	83 c4 18             	add    $0x18,%esp
}
  802b17:	c9                   	leave  
  802b18:	c3                   	ret    

00802b19 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802b19:	55                   	push   %ebp
  802b1a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802b1c:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b1f:	8b 45 08             	mov    0x8(%ebp),%eax
  802b22:	6a 00                	push   $0x0
  802b24:	6a 00                	push   $0x0
  802b26:	6a 00                	push   $0x0
  802b28:	52                   	push   %edx
  802b29:	50                   	push   %eax
  802b2a:	6a 18                	push   $0x18
  802b2c:	e8 8c fd ff ff       	call   8028bd <syscall>
  802b31:	83 c4 18             	add    $0x18,%esp
}
  802b34:	c9                   	leave  
  802b35:	c3                   	ret    

00802b36 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802b36:	55                   	push   %ebp
  802b37:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802b39:	8b 45 08             	mov    0x8(%ebp),%eax
  802b3c:	6a 00                	push   $0x0
  802b3e:	ff 75 14             	pushl  0x14(%ebp)
  802b41:	ff 75 10             	pushl  0x10(%ebp)
  802b44:	ff 75 0c             	pushl  0xc(%ebp)
  802b47:	50                   	push   %eax
  802b48:	6a 19                	push   $0x19
  802b4a:	e8 6e fd ff ff       	call   8028bd <syscall>
  802b4f:	83 c4 18             	add    $0x18,%esp
}
  802b52:	c9                   	leave  
  802b53:	c3                   	ret    

00802b54 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802b54:	55                   	push   %ebp
  802b55:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802b57:	8b 45 08             	mov    0x8(%ebp),%eax
  802b5a:	6a 00                	push   $0x0
  802b5c:	6a 00                	push   $0x0
  802b5e:	6a 00                	push   $0x0
  802b60:	6a 00                	push   $0x0
  802b62:	50                   	push   %eax
  802b63:	6a 1a                	push   $0x1a
  802b65:	e8 53 fd ff ff       	call   8028bd <syscall>
  802b6a:	83 c4 18             	add    $0x18,%esp
}
  802b6d:	90                   	nop
  802b6e:	c9                   	leave  
  802b6f:	c3                   	ret    

00802b70 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802b70:	55                   	push   %ebp
  802b71:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802b73:	8b 45 08             	mov    0x8(%ebp),%eax
  802b76:	6a 00                	push   $0x0
  802b78:	6a 00                	push   $0x0
  802b7a:	6a 00                	push   $0x0
  802b7c:	6a 00                	push   $0x0
  802b7e:	50                   	push   %eax
  802b7f:	6a 1b                	push   $0x1b
  802b81:	e8 37 fd ff ff       	call   8028bd <syscall>
  802b86:	83 c4 18             	add    $0x18,%esp
}
  802b89:	c9                   	leave  
  802b8a:	c3                   	ret    

00802b8b <sys_getenvid>:

int32 sys_getenvid(void)
{
  802b8b:	55                   	push   %ebp
  802b8c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802b8e:	6a 00                	push   $0x0
  802b90:	6a 00                	push   $0x0
  802b92:	6a 00                	push   $0x0
  802b94:	6a 00                	push   $0x0
  802b96:	6a 00                	push   $0x0
  802b98:	6a 05                	push   $0x5
  802b9a:	e8 1e fd ff ff       	call   8028bd <syscall>
  802b9f:	83 c4 18             	add    $0x18,%esp
}
  802ba2:	c9                   	leave  
  802ba3:	c3                   	ret    

00802ba4 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802ba4:	55                   	push   %ebp
  802ba5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802ba7:	6a 00                	push   $0x0
  802ba9:	6a 00                	push   $0x0
  802bab:	6a 00                	push   $0x0
  802bad:	6a 00                	push   $0x0
  802baf:	6a 00                	push   $0x0
  802bb1:	6a 06                	push   $0x6
  802bb3:	e8 05 fd ff ff       	call   8028bd <syscall>
  802bb8:	83 c4 18             	add    $0x18,%esp
}
  802bbb:	c9                   	leave  
  802bbc:	c3                   	ret    

00802bbd <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802bbd:	55                   	push   %ebp
  802bbe:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802bc0:	6a 00                	push   $0x0
  802bc2:	6a 00                	push   $0x0
  802bc4:	6a 00                	push   $0x0
  802bc6:	6a 00                	push   $0x0
  802bc8:	6a 00                	push   $0x0
  802bca:	6a 07                	push   $0x7
  802bcc:	e8 ec fc ff ff       	call   8028bd <syscall>
  802bd1:	83 c4 18             	add    $0x18,%esp
}
  802bd4:	c9                   	leave  
  802bd5:	c3                   	ret    

00802bd6 <sys_exit_env>:


void sys_exit_env(void)
{
  802bd6:	55                   	push   %ebp
  802bd7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802bd9:	6a 00                	push   $0x0
  802bdb:	6a 00                	push   $0x0
  802bdd:	6a 00                	push   $0x0
  802bdf:	6a 00                	push   $0x0
  802be1:	6a 00                	push   $0x0
  802be3:	6a 1c                	push   $0x1c
  802be5:	e8 d3 fc ff ff       	call   8028bd <syscall>
  802bea:	83 c4 18             	add    $0x18,%esp
}
  802bed:	90                   	nop
  802bee:	c9                   	leave  
  802bef:	c3                   	ret    

00802bf0 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802bf0:	55                   	push   %ebp
  802bf1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802bf3:	6a 00                	push   $0x0
  802bf5:	6a 00                	push   $0x0
  802bf7:	ff 75 10             	pushl  0x10(%ebp)
  802bfa:	ff 75 0c             	pushl  0xc(%ebp)
  802bfd:	ff 75 08             	pushl  0x8(%ebp)
  802c00:	6a 13                	push   $0x13
  802c02:	e8 b6 fc ff ff       	call   8028bd <syscall>
  802c07:	83 c4 18             	add    $0x18,%esp
	return ;
  802c0a:	90                   	nop
}
  802c0b:	c9                   	leave  
  802c0c:	c3                   	ret    

00802c0d <sys_rcr2>:
uint32 sys_rcr2()
{
  802c0d:	55                   	push   %ebp
  802c0e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802c10:	6a 00                	push   $0x0
  802c12:	6a 00                	push   $0x0
  802c14:	6a 00                	push   $0x0
  802c16:	6a 00                	push   $0x0
  802c18:	6a 00                	push   $0x0
  802c1a:	6a 1e                	push   $0x1e
  802c1c:	e8 9c fc ff ff       	call   8028bd <syscall>
  802c21:	83 c4 18             	add    $0x18,%esp
}
  802c24:	c9                   	leave  
  802c25:	c3                   	ret    

00802c26 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802c26:	55                   	push   %ebp
  802c27:	89 e5                	mov    %esp,%ebp
  802c29:	83 ec 04             	sub    $0x4,%esp
  802c2c:	8b 45 08             	mov    0x8(%ebp),%eax
  802c2f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802c32:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802c36:	6a 00                	push   $0x0
  802c38:	6a 00                	push   $0x0
  802c3a:	6a 00                	push   $0x0
  802c3c:	6a 00                	push   $0x0
  802c3e:	50                   	push   %eax
  802c3f:	6a 1f                	push   $0x1f
  802c41:	e8 77 fc ff ff       	call   8028bd <syscall>
  802c46:	83 c4 18             	add    $0x18,%esp
	return ;
  802c49:	90                   	nop
}
  802c4a:	c9                   	leave  
  802c4b:	c3                   	ret    

00802c4c <rsttst>:
void rsttst()
{
  802c4c:	55                   	push   %ebp
  802c4d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802c4f:	6a 00                	push   $0x0
  802c51:	6a 00                	push   $0x0
  802c53:	6a 00                	push   $0x0
  802c55:	6a 00                	push   $0x0
  802c57:	6a 00                	push   $0x0
  802c59:	6a 21                	push   $0x21
  802c5b:	e8 5d fc ff ff       	call   8028bd <syscall>
  802c60:	83 c4 18             	add    $0x18,%esp
	return ;
  802c63:	90                   	nop
}
  802c64:	c9                   	leave  
  802c65:	c3                   	ret    

00802c66 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802c66:	55                   	push   %ebp
  802c67:	89 e5                	mov    %esp,%ebp
  802c69:	83 ec 04             	sub    $0x4,%esp
  802c6c:	8b 45 14             	mov    0x14(%ebp),%eax
  802c6f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802c72:	8b 55 18             	mov    0x18(%ebp),%edx
  802c75:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802c79:	52                   	push   %edx
  802c7a:	50                   	push   %eax
  802c7b:	ff 75 10             	pushl  0x10(%ebp)
  802c7e:	ff 75 0c             	pushl  0xc(%ebp)
  802c81:	ff 75 08             	pushl  0x8(%ebp)
  802c84:	6a 20                	push   $0x20
  802c86:	e8 32 fc ff ff       	call   8028bd <syscall>
  802c8b:	83 c4 18             	add    $0x18,%esp
	return ;
  802c8e:	90                   	nop
}
  802c8f:	c9                   	leave  
  802c90:	c3                   	ret    

00802c91 <chktst>:
void chktst(uint32 n)
{
  802c91:	55                   	push   %ebp
  802c92:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802c94:	6a 00                	push   $0x0
  802c96:	6a 00                	push   $0x0
  802c98:	6a 00                	push   $0x0
  802c9a:	6a 00                	push   $0x0
  802c9c:	ff 75 08             	pushl  0x8(%ebp)
  802c9f:	6a 22                	push   $0x22
  802ca1:	e8 17 fc ff ff       	call   8028bd <syscall>
  802ca6:	83 c4 18             	add    $0x18,%esp
	return ;
  802ca9:	90                   	nop
}
  802caa:	c9                   	leave  
  802cab:	c3                   	ret    

00802cac <inctst>:

void inctst()
{
  802cac:	55                   	push   %ebp
  802cad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802caf:	6a 00                	push   $0x0
  802cb1:	6a 00                	push   $0x0
  802cb3:	6a 00                	push   $0x0
  802cb5:	6a 00                	push   $0x0
  802cb7:	6a 00                	push   $0x0
  802cb9:	6a 23                	push   $0x23
  802cbb:	e8 fd fb ff ff       	call   8028bd <syscall>
  802cc0:	83 c4 18             	add    $0x18,%esp
	return ;
  802cc3:	90                   	nop
}
  802cc4:	c9                   	leave  
  802cc5:	c3                   	ret    

00802cc6 <gettst>:
uint32 gettst()
{
  802cc6:	55                   	push   %ebp
  802cc7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802cc9:	6a 00                	push   $0x0
  802ccb:	6a 00                	push   $0x0
  802ccd:	6a 00                	push   $0x0
  802ccf:	6a 00                	push   $0x0
  802cd1:	6a 00                	push   $0x0
  802cd3:	6a 24                	push   $0x24
  802cd5:	e8 e3 fb ff ff       	call   8028bd <syscall>
  802cda:	83 c4 18             	add    $0x18,%esp
}
  802cdd:	c9                   	leave  
  802cde:	c3                   	ret    

00802cdf <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802cdf:	55                   	push   %ebp
  802ce0:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802ce2:	6a 00                	push   $0x0
  802ce4:	6a 00                	push   $0x0
  802ce6:	6a 00                	push   $0x0
  802ce8:	6a 00                	push   $0x0
  802cea:	6a 00                	push   $0x0
  802cec:	6a 25                	push   $0x25
  802cee:	e8 ca fb ff ff       	call   8028bd <syscall>
  802cf3:	83 c4 18             	add    $0x18,%esp
  802cf6:	a3 48 50 90 00       	mov    %eax,0x905048
	return uheapPlaceStrategy ;
  802cfb:	a1 48 50 90 00       	mov    0x905048,%eax
}
  802d00:	c9                   	leave  
  802d01:	c3                   	ret    

00802d02 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802d02:	55                   	push   %ebp
  802d03:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802d05:	8b 45 08             	mov    0x8(%ebp),%eax
  802d08:	a3 48 50 90 00       	mov    %eax,0x905048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802d0d:	6a 00                	push   $0x0
  802d0f:	6a 00                	push   $0x0
  802d11:	6a 00                	push   $0x0
  802d13:	6a 00                	push   $0x0
  802d15:	ff 75 08             	pushl  0x8(%ebp)
  802d18:	6a 26                	push   $0x26
  802d1a:	e8 9e fb ff ff       	call   8028bd <syscall>
  802d1f:	83 c4 18             	add    $0x18,%esp
	return ;
  802d22:	90                   	nop
}
  802d23:	c9                   	leave  
  802d24:	c3                   	ret    

00802d25 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802d25:	55                   	push   %ebp
  802d26:	89 e5                	mov    %esp,%ebp
  802d28:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802d29:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802d2c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802d2f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802d32:	8b 45 08             	mov    0x8(%ebp),%eax
  802d35:	6a 00                	push   $0x0
  802d37:	53                   	push   %ebx
  802d38:	51                   	push   %ecx
  802d39:	52                   	push   %edx
  802d3a:	50                   	push   %eax
  802d3b:	6a 27                	push   $0x27
  802d3d:	e8 7b fb ff ff       	call   8028bd <syscall>
  802d42:	83 c4 18             	add    $0x18,%esp
}
  802d45:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802d48:	c9                   	leave  
  802d49:	c3                   	ret    

00802d4a <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802d4a:	55                   	push   %ebp
  802d4b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802d4d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802d50:	8b 45 08             	mov    0x8(%ebp),%eax
  802d53:	6a 00                	push   $0x0
  802d55:	6a 00                	push   $0x0
  802d57:	6a 00                	push   $0x0
  802d59:	52                   	push   %edx
  802d5a:	50                   	push   %eax
  802d5b:	6a 28                	push   $0x28
  802d5d:	e8 5b fb ff ff       	call   8028bd <syscall>
  802d62:	83 c4 18             	add    $0x18,%esp
}
  802d65:	c9                   	leave  
  802d66:	c3                   	ret    

00802d67 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802d67:	55                   	push   %ebp
  802d68:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802d6a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802d6d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802d70:	8b 45 08             	mov    0x8(%ebp),%eax
  802d73:	6a 00                	push   $0x0
  802d75:	51                   	push   %ecx
  802d76:	ff 75 10             	pushl  0x10(%ebp)
  802d79:	52                   	push   %edx
  802d7a:	50                   	push   %eax
  802d7b:	6a 29                	push   $0x29
  802d7d:	e8 3b fb ff ff       	call   8028bd <syscall>
  802d82:	83 c4 18             	add    $0x18,%esp
}
  802d85:	c9                   	leave  
  802d86:	c3                   	ret    

00802d87 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802d87:	55                   	push   %ebp
  802d88:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802d8a:	6a 00                	push   $0x0
  802d8c:	6a 00                	push   $0x0
  802d8e:	ff 75 10             	pushl  0x10(%ebp)
  802d91:	ff 75 0c             	pushl  0xc(%ebp)
  802d94:	ff 75 08             	pushl  0x8(%ebp)
  802d97:	6a 12                	push   $0x12
  802d99:	e8 1f fb ff ff       	call   8028bd <syscall>
  802d9e:	83 c4 18             	add    $0x18,%esp
	return ;
  802da1:	90                   	nop
}
  802da2:	c9                   	leave  
  802da3:	c3                   	ret    

00802da4 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802da4:	55                   	push   %ebp
  802da5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802da7:	8b 55 0c             	mov    0xc(%ebp),%edx
  802daa:	8b 45 08             	mov    0x8(%ebp),%eax
  802dad:	6a 00                	push   $0x0
  802daf:	6a 00                	push   $0x0
  802db1:	6a 00                	push   $0x0
  802db3:	52                   	push   %edx
  802db4:	50                   	push   %eax
  802db5:	6a 2a                	push   $0x2a
  802db7:	e8 01 fb ff ff       	call   8028bd <syscall>
  802dbc:	83 c4 18             	add    $0x18,%esp
	return;
  802dbf:	90                   	nop
}
  802dc0:	c9                   	leave  
  802dc1:	c3                   	ret    

00802dc2 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802dc2:	55                   	push   %ebp
  802dc3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802dc5:	6a 00                	push   $0x0
  802dc7:	6a 00                	push   $0x0
  802dc9:	6a 00                	push   $0x0
  802dcb:	6a 00                	push   $0x0
  802dcd:	6a 00                	push   $0x0
  802dcf:	6a 2b                	push   $0x2b
  802dd1:	e8 e7 fa ff ff       	call   8028bd <syscall>
  802dd6:	83 c4 18             	add    $0x18,%esp
}
  802dd9:	c9                   	leave  
  802dda:	c3                   	ret    

00802ddb <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802ddb:	55                   	push   %ebp
  802ddc:	89 e5                	mov    %esp,%ebp
  802dde:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802de1:	83 ec 04             	sub    $0x4,%esp
  802de4:	68 43 42 80 00       	push   $0x804243
  802de9:	68 0a 01 00 00       	push   $0x10a
  802dee:	68 53 42 80 00       	push   $0x804253
  802df3:	e8 97 08 00 00       	call   80368f <_panic>

00802df8 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802df8:	55                   	push   %ebp
  802df9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802dfb:	6a 00                	push   $0x0
  802dfd:	6a 00                	push   $0x0
  802dff:	6a 00                	push   $0x0
  802e01:	ff 75 0c             	pushl  0xc(%ebp)
  802e04:	ff 75 08             	pushl  0x8(%ebp)
  802e07:	6a 33                	push   $0x33
  802e09:	e8 af fa ff ff       	call   8028bd <syscall>
  802e0e:	83 c4 18             	add    $0x18,%esp
	return;
  802e11:	90                   	nop
}
  802e12:	c9                   	leave  
  802e13:	c3                   	ret    

00802e14 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802e14:	55                   	push   %ebp
  802e15:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802e17:	6a 00                	push   $0x0
  802e19:	6a 00                	push   $0x0
  802e1b:	6a 00                	push   $0x0
  802e1d:	ff 75 0c             	pushl  0xc(%ebp)
  802e20:	ff 75 08             	pushl  0x8(%ebp)
  802e23:	6a 34                	push   $0x34
  802e25:	e8 93 fa ff ff       	call   8028bd <syscall>
  802e2a:	83 c4 18             	add    $0x18,%esp
	return ;
  802e2d:	90                   	nop
}
  802e2e:	c9                   	leave  
  802e2f:	c3                   	ret    

00802e30 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802e30:	55                   	push   %ebp
  802e31:	89 e5                	mov    %esp,%ebp
  802e33:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802e36:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802e3d:	eb 36                	jmp    802e75 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802e3f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e42:	c1 e0 04             	shl    $0x4,%eax
  802e45:	05 60 50 90 00       	add    $0x905060,%eax
  802e4a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802e50:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e53:	c1 e0 04             	shl    $0x4,%eax
  802e56:	05 64 50 90 00       	add    $0x905064,%eax
  802e5b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802e61:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e64:	c1 e0 04             	shl    $0x4,%eax
  802e67:	05 6c 50 90 00       	add    $0x90506c,%eax
  802e6c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802e72:	ff 45 fc             	incl   -0x4(%ebp)
  802e75:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802e79:	7e c4                	jle    802e3f <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802e7b:	90                   	nop
  802e7c:	c9                   	leave  
  802e7d:	c3                   	ret    

00802e7e <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802e7e:	55                   	push   %ebp
  802e7f:	89 e5                	mov    %esp,%ebp
  802e81:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802e84:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802e8b:	eb 24                	jmp    802eb1 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802e8d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e90:	c1 e0 04             	shl    $0x4,%eax
  802e93:	05 6c 50 90 00       	add    $0x90506c,%eax
  802e98:	8b 00                	mov    (%eax),%eax
  802e9a:	83 ec 04             	sub    $0x4,%esp
  802e9d:	50                   	push   %eax
  802e9e:	ff 75 f4             	pushl  -0xc(%ebp)
  802ea1:	68 64 42 80 00       	push   $0x804264
  802ea6:	e8 d0 de ff ff       	call   800d7b <cprintf>
  802eab:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802eae:	ff 45 f4             	incl   -0xc(%ebp)
  802eb1:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802eb5:	7e d6                	jle    802e8d <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802eb7:	90                   	nop
  802eb8:	c9                   	leave  
  802eb9:	c3                   	ret    

00802eba <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  802eba:	55                   	push   %ebp
  802ebb:	89 e5                	mov    %esp,%ebp
  802ebd:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  802ec0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ec4:	75 07                	jne    802ecd <get_block_size+0x13>
  802ec6:	b8 00 00 00 00       	mov    $0x0,%eax
  802ecb:	eb 1c                	jmp    802ee9 <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802ecd:	8b 45 08             	mov    0x8(%ebp),%eax
  802ed0:	83 e8 0a             	sub    $0xa,%eax
  802ed3:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  802ed6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ed9:	8a 00                	mov    (%eax),%al
  802edb:	0f b6 c0             	movzbl %al,%eax
  802ede:	ba 01 00 00 00       	mov    $0x1,%edx
  802ee3:	88 c1                	mov    %al,%cl
  802ee5:	d3 e2                	shl    %cl,%edx
  802ee7:	89 d0                	mov    %edx,%eax
}
  802ee9:	c9                   	leave  
  802eea:	c3                   	ret    

00802eeb <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  802eeb:	55                   	push   %ebp
  802eec:	89 e5                	mov    %esp,%ebp
  802eee:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  802ef1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ef5:	74 09                	je     802f00 <alloc_block+0x15>
  802ef7:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  802efe:	76 0a                	jbe    802f0a <alloc_block+0x1f>
  802f00:	b8 00 00 00 00       	mov    $0x0,%eax
  802f05:	e9 45 03 00 00       	jmp    80324f <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  802f0a:	8b 45 08             	mov    0x8(%ebp),%eax
  802f0d:	83 c0 0a             	add    $0xa,%eax
  802f10:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802f13:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  802f17:	eb 1b                	jmp    802f34 <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802f19:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802f1d:	ba 01 00 00 00       	mov    $0x1,%edx
  802f22:	88 c1                	mov    %al,%cl
  802f24:	d3 e2                	shl    %cl,%edx
  802f26:	89 d0                	mov    %edx,%eax
  802f28:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802f2b:	73 0f                	jae    802f3c <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802f2d:	8a 45 f7             	mov    -0x9(%ebp),%al
  802f30:	40                   	inc    %eax
  802f31:	88 45 f7             	mov    %al,-0x9(%ebp)
  802f34:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802f38:	76 df                	jbe    802f19 <alloc_block+0x2e>
  802f3a:	eb 01                	jmp    802f3d <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802f3c:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  802f3d:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802f41:	76 0a                	jbe    802f4d <alloc_block+0x62>
  802f43:	b8 00 00 00 00       	mov    $0x0,%eax
  802f48:	e9 02 03 00 00       	jmp    80324f <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802f4d:	8a 45 f7             	mov    -0x9(%ebp),%al
  802f50:	88 45 f6             	mov    %al,-0xa(%ebp)
  802f53:	eb 19                	jmp    802f6e <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802f55:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802f59:	c1 e0 04             	shl    $0x4,%eax
  802f5c:	05 60 50 90 00       	add    $0x905060,%eax
  802f61:	8b 00                	mov    (%eax),%eax
  802f63:	85 c0                	test   %eax,%eax
  802f65:	75 0f                	jne    802f76 <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802f67:	8a 45 f6             	mov    -0xa(%ebp),%al
  802f6a:	40                   	inc    %eax
  802f6b:	88 45 f6             	mov    %al,-0xa(%ebp)
  802f6e:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802f72:	76 e1                	jbe    802f55 <alloc_block+0x6a>
  802f74:	eb 01                	jmp    802f77 <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802f76:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  802f77:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802f7b:	0f 86 0b 01 00 00    	jbe    80308c <alloc_block+0x1a1>
		void *page =create_buddy_space();
  802f81:	e8 19 ed ff ff       	call   801c9f <create_buddy_space>
  802f86:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  802f89:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802f8d:	75 0a                	jne    802f99 <alloc_block+0xae>
  802f8f:	b8 00 00 00 00       	mov    $0x0,%eax
  802f94:	e9 b6 02 00 00       	jmp    80324f <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  802f99:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f9c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  802f9f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802fa2:	05 00 08 00 00       	add    $0x800,%eax
  802fa7:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  802faa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fad:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  802fb0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fb3:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  802fb7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fba:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  802fbd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fc0:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  802fc4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802fc8:	75 14                	jne    802fde <alloc_block+0xf3>
  802fca:	83 ec 04             	sub    $0x4,%esp
  802fcd:	68 74 42 80 00       	push   $0x804274
  802fd2:	6a 55                	push   $0x55
  802fd4:	68 97 42 80 00       	push   $0x804297
  802fd9:	e8 b1 06 00 00       	call   80368f <_panic>
  802fde:	8b 15 10 51 90 00    	mov    0x905110,%edx
  802fe4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fe7:	89 50 02             	mov    %edx,0x2(%eax)
  802fea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fed:	8b 40 02             	mov    0x2(%eax),%eax
  802ff0:	85 c0                	test   %eax,%eax
  802ff2:	74 0d                	je     803001 <alloc_block+0x116>
  802ff4:	a1 10 51 90 00       	mov    0x905110,%eax
  802ff9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802ffc:	89 50 06             	mov    %edx,0x6(%eax)
  802fff:	eb 08                	jmp    803009 <alloc_block+0x11e>
  803001:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803004:	a3 14 51 90 00       	mov    %eax,0x905114
  803009:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80300c:	a3 10 51 90 00       	mov    %eax,0x905110
  803011:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803014:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80301b:	a1 1c 51 90 00       	mov    0x90511c,%eax
  803020:	40                   	inc    %eax
  803021:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  803026:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80302a:	75 14                	jne    803040 <alloc_block+0x155>
  80302c:	83 ec 04             	sub    $0x4,%esp
  80302f:	68 74 42 80 00       	push   $0x804274
  803034:	6a 56                	push   $0x56
  803036:	68 97 42 80 00       	push   $0x804297
  80303b:	e8 4f 06 00 00       	call   80368f <_panic>
  803040:	8b 15 10 51 90 00    	mov    0x905110,%edx
  803046:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803049:	89 50 02             	mov    %edx,0x2(%eax)
  80304c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80304f:	8b 40 02             	mov    0x2(%eax),%eax
  803052:	85 c0                	test   %eax,%eax
  803054:	74 0d                	je     803063 <alloc_block+0x178>
  803056:	a1 10 51 90 00       	mov    0x905110,%eax
  80305b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80305e:	89 50 06             	mov    %edx,0x6(%eax)
  803061:	eb 08                	jmp    80306b <alloc_block+0x180>
  803063:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803066:	a3 14 51 90 00       	mov    %eax,0x905114
  80306b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80306e:	a3 10 51 90 00       	mov    %eax,0x905110
  803073:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803076:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80307d:	a1 1c 51 90 00       	mov    0x90511c,%eax
  803082:	40                   	inc    %eax
  803083:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  803088:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  80308c:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803090:	c1 e0 04             	shl    $0x4,%eax
  803093:	05 60 50 90 00       	add    $0x905060,%eax
  803098:	8b 00                	mov    (%eax),%eax
  80309a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  80309d:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8030a1:	75 14                	jne    8030b7 <alloc_block+0x1cc>
  8030a3:	83 ec 04             	sub    $0x4,%esp
  8030a6:	68 af 42 80 00       	push   $0x8042af
  8030ab:	6a 5a                	push   $0x5a
  8030ad:	68 97 42 80 00       	push   $0x804297
  8030b2:	e8 d8 05 00 00       	call   80368f <_panic>
  8030b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030ba:	8b 40 02             	mov    0x2(%eax),%eax
  8030bd:	85 c0                	test   %eax,%eax
  8030bf:	74 11                	je     8030d2 <alloc_block+0x1e7>
  8030c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c4:	8b 40 02             	mov    0x2(%eax),%eax
  8030c7:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8030ca:	8b 52 06             	mov    0x6(%edx),%edx
  8030cd:	89 50 06             	mov    %edx,0x6(%eax)
  8030d0:	eb 15                	jmp    8030e7 <alloc_block+0x1fc>
  8030d2:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  8030d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030d9:	8b 40 06             	mov    0x6(%eax),%eax
  8030dc:	c1 e2 04             	shl    $0x4,%edx
  8030df:	81 c2 64 50 90 00    	add    $0x905064,%edx
  8030e5:	89 02                	mov    %eax,(%edx)
  8030e7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030ea:	8b 40 06             	mov    0x6(%eax),%eax
  8030ed:	85 c0                	test   %eax,%eax
  8030ef:	74 11                	je     803102 <alloc_block+0x217>
  8030f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030f4:	8b 40 06             	mov    0x6(%eax),%eax
  8030f7:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8030fa:	8b 52 02             	mov    0x2(%edx),%edx
  8030fd:	89 50 02             	mov    %edx,0x2(%eax)
  803100:	eb 15                	jmp    803117 <alloc_block+0x22c>
  803102:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  803106:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803109:	8b 40 02             	mov    0x2(%eax),%eax
  80310c:	c1 e2 04             	shl    $0x4,%edx
  80310f:	81 c2 60 50 90 00    	add    $0x905060,%edx
  803115:	89 02                	mov    %eax,(%edx)
  803117:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80311a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803121:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803124:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80312b:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80312f:	89 c2                	mov    %eax,%edx
  803131:	c1 e2 04             	shl    $0x4,%edx
  803134:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  80313a:	8b 12                	mov    (%edx),%edx
  80313c:	4a                   	dec    %edx
  80313d:	c1 e0 04             	shl    $0x4,%eax
  803140:	05 6c 50 90 00       	add    $0x90506c,%eax
  803145:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  803147:	e9 e2 00 00 00       	jmp    80322e <alloc_block+0x343>
		foundLevel--;
  80314c:	8a 45 f6             	mov    -0xa(%ebp),%al
  80314f:	48                   	dec    %eax
  803150:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  803153:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803156:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  803159:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80315d:	ba 01 00 00 00       	mov    $0x1,%edx
  803162:	88 c1                	mov    %al,%cl
  803164:	d3 e2                	shl    %cl,%edx
  803166:	89 d0                	mov    %edx,%eax
  803168:	89 c2                	mov    %eax,%edx
  80316a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80316d:	01 d0                	add    %edx,%eax
  80316f:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  803172:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803175:	8a 55 f6             	mov    -0xa(%ebp),%dl
  803178:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  80317a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80317d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  803181:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803184:	8a 55 f6             	mov    -0xa(%ebp),%dl
  803187:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  803189:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80318c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  803190:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  803194:	75 14                	jne    8031aa <alloc_block+0x2bf>
  803196:	83 ec 04             	sub    $0x4,%esp
  803199:	68 74 42 80 00       	push   $0x804274
  80319e:	6a 63                	push   $0x63
  8031a0:	68 97 42 80 00       	push   $0x804297
  8031a5:	e8 e5 04 00 00       	call   80368f <_panic>
  8031aa:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8031ae:	c1 e0 04             	shl    $0x4,%eax
  8031b1:	05 60 50 90 00       	add    $0x905060,%eax
  8031b6:	8b 10                	mov    (%eax),%edx
  8031b8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8031bb:	89 50 02             	mov    %edx,0x2(%eax)
  8031be:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8031c1:	8b 40 02             	mov    0x2(%eax),%eax
  8031c4:	85 c0                	test   %eax,%eax
  8031c6:	74 16                	je     8031de <alloc_block+0x2f3>
  8031c8:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8031cc:	c1 e0 04             	shl    $0x4,%eax
  8031cf:	05 60 50 90 00       	add    $0x905060,%eax
  8031d4:	8b 00                	mov    (%eax),%eax
  8031d6:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8031d9:	89 50 06             	mov    %edx,0x6(%eax)
  8031dc:	eb 12                	jmp    8031f0 <alloc_block+0x305>
  8031de:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8031e2:	c1 e0 04             	shl    $0x4,%eax
  8031e5:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  8031eb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8031ee:	89 02                	mov    %eax,(%edx)
  8031f0:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8031f4:	c1 e0 04             	shl    $0x4,%eax
  8031f7:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  8031fd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803200:	89 02                	mov    %eax,(%edx)
  803202:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803205:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80320c:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803210:	89 c2                	mov    %eax,%edx
  803212:	c1 e2 04             	shl    $0x4,%edx
  803215:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  80321b:	8b 12                	mov    (%edx),%edx
  80321d:	42                   	inc    %edx
  80321e:	c1 e0 04             	shl    $0x4,%eax
  803221:	05 6c 50 90 00       	add    $0x90506c,%eax
  803226:	89 10                	mov    %edx,(%eax)
	    block =left;
  803228:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80322b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  80322e:	8a 45 f6             	mov    -0xa(%ebp),%al
  803231:	3a 45 f7             	cmp    -0x9(%ebp),%al
  803234:	0f 87 12 ff ff ff    	ja     80314c <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  80323a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80323d:	8a 55 f7             	mov    -0x9(%ebp),%dl
  803240:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  803242:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803245:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  803249:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80324c:	83 c0 0a             	add    $0xa,%eax
}
  80324f:	c9                   	leave  
  803250:	c3                   	ret    

00803251 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  803251:	55                   	push   %ebp
  803252:	89 e5                	mov    %esp,%ebp
  803254:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  803257:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80325b:	0f 84 3c 02 00 00    	je     80349d <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  803261:	8b 45 08             	mov    0x8(%ebp),%eax
  803264:	83 e8 0a             	sub    $0xa,%eax
  803267:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  80326a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80326d:	8a 40 01             	mov    0x1(%eax),%al
  803270:	3c 01                	cmp    $0x1,%al
  803272:	0f 84 28 02 00 00    	je     8034a0 <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  803278:	e9 5b 01 00 00       	jmp    8033d8 <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  80327d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803280:	8a 00                	mov    (%eax),%al
  803282:	0f b6 c0             	movzbl %al,%eax
  803285:	ba 01 00 00 00       	mov    $0x1,%edx
  80328a:	88 c1                	mov    %al,%cl
  80328c:	d3 e2                	shl    %cl,%edx
  80328e:	89 d0                	mov    %edx,%eax
  803290:	89 c2                	mov    %eax,%edx
  803292:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803295:	31 d0                	xor    %edx,%eax
  803297:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  80329a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80329d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  8032a0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032a3:	8a 40 01             	mov    0x1(%eax),%al
  8032a6:	84 c0                	test   %al,%al
  8032a8:	0f 84 37 01 00 00    	je     8033e5 <free_block+0x194>
  8032ae:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032b1:	8a 10                	mov    (%eax),%dl
  8032b3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032b6:	8a 00                	mov    (%eax),%al
  8032b8:	38 c2                	cmp    %al,%dl
  8032ba:	0f 85 25 01 00 00    	jne    8033e5 <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  8032c0:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8032c4:	75 14                	jne    8032da <free_block+0x89>
  8032c6:	83 ec 04             	sub    $0x4,%esp
  8032c9:	68 af 42 80 00       	push   $0x8042af
  8032ce:	6a 7a                	push   $0x7a
  8032d0:	68 97 42 80 00       	push   $0x804297
  8032d5:	e8 b5 03 00 00       	call   80368f <_panic>
  8032da:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032dd:	8b 40 02             	mov    0x2(%eax),%eax
  8032e0:	85 c0                	test   %eax,%eax
  8032e2:	74 11                	je     8032f5 <free_block+0xa4>
  8032e4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032e7:	8b 40 02             	mov    0x2(%eax),%eax
  8032ea:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8032ed:	8b 52 06             	mov    0x6(%edx),%edx
  8032f0:	89 50 06             	mov    %edx,0x6(%eax)
  8032f3:	eb 19                	jmp    80330e <free_block+0xbd>
  8032f5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032f8:	8a 00                	mov    (%eax),%al
  8032fa:	0f b6 d0             	movzbl %al,%edx
  8032fd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803300:	8b 40 06             	mov    0x6(%eax),%eax
  803303:	c1 e2 04             	shl    $0x4,%edx
  803306:	81 c2 64 50 90 00    	add    $0x905064,%edx
  80330c:	89 02                	mov    %eax,(%edx)
  80330e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803311:	8b 40 06             	mov    0x6(%eax),%eax
  803314:	85 c0                	test   %eax,%eax
  803316:	74 11                	je     803329 <free_block+0xd8>
  803318:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80331b:	8b 40 06             	mov    0x6(%eax),%eax
  80331e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803321:	8b 52 02             	mov    0x2(%edx),%edx
  803324:	89 50 02             	mov    %edx,0x2(%eax)
  803327:	eb 19                	jmp    803342 <free_block+0xf1>
  803329:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80332c:	8a 00                	mov    (%eax),%al
  80332e:	0f b6 d0             	movzbl %al,%edx
  803331:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803334:	8b 40 02             	mov    0x2(%eax),%eax
  803337:	c1 e2 04             	shl    $0x4,%edx
  80333a:	81 c2 60 50 90 00    	add    $0x905060,%edx
  803340:	89 02                	mov    %eax,(%edx)
  803342:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803345:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80334c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80334f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803356:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803359:	8a 00                	mov    (%eax),%al
  80335b:	0f b6 c0             	movzbl %al,%eax
  80335e:	89 c2                	mov    %eax,%edx
  803360:	c1 e2 04             	shl    $0x4,%edx
  803363:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803369:	8b 12                	mov    (%edx),%edx
  80336b:	4a                   	dec    %edx
  80336c:	c1 e0 04             	shl    $0x4,%eax
  80336f:	05 6c 50 90 00       	add    $0x90506c,%eax
  803374:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  803376:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803379:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80337c:	39 c2                	cmp    %eax,%edx
  80337e:	73 15                	jae    803395 <free_block+0x144>
			block->level =0;
  803380:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803383:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  803386:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803389:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  80338d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803390:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803393:	eb 0d                	jmp    8033a2 <free_block+0x151>
		} else {
			buddy->level =0;
  803395:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803398:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  80339b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80339e:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  8033a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033a5:	8a 00                	mov    (%eax),%al
  8033a7:	3c 0b                	cmp    $0xb,%al
  8033a9:	75 20                	jne    8033cb <free_block+0x17a>
			block->level =0;
  8033ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033ae:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  8033b1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033b4:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  8033b8:	83 ec 0c             	sub    $0xc,%esp
  8033bb:	ff 75 f4             	pushl  -0xc(%ebp)
  8033be:	e8 23 e9 ff ff       	call   801ce6 <delete_buddy_space>
  8033c3:	83 c4 10             	add    $0x10,%esp
			return;
  8033c6:	e9 d6 00 00 00       	jmp    8034a1 <free_block+0x250>
		}
		block->level++;
  8033cb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033ce:	8a 00                	mov    (%eax),%al
  8033d0:	8d 50 01             	lea    0x1(%eax),%edx
  8033d3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033d6:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  8033d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033db:	8a 00                	mov    (%eax),%al
  8033dd:	3c 0b                	cmp    $0xb,%al
  8033df:	0f 86 98 fe ff ff    	jbe    80327d <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  8033e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033e8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  8033ec:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8033f0:	75 17                	jne    803409 <free_block+0x1b8>
  8033f2:	83 ec 04             	sub    $0x4,%esp
  8033f5:	68 d0 42 80 00       	push   $0x8042d0
  8033fa:	68 8c 00 00 00       	push   $0x8c
  8033ff:	68 97 42 80 00       	push   $0x804297
  803404:	e8 86 02 00 00       	call   80368f <_panic>
  803409:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80340c:	8a 00                	mov    (%eax),%al
  80340e:	0f b6 c0             	movzbl %al,%eax
  803411:	c1 e0 04             	shl    $0x4,%eax
  803414:	05 64 50 90 00       	add    $0x905064,%eax
  803419:	8b 10                	mov    (%eax),%edx
  80341b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80341e:	89 50 06             	mov    %edx,0x6(%eax)
  803421:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803424:	8b 40 06             	mov    0x6(%eax),%eax
  803427:	85 c0                	test   %eax,%eax
  803429:	74 1a                	je     803445 <free_block+0x1f4>
  80342b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80342e:	8a 00                	mov    (%eax),%al
  803430:	0f b6 c0             	movzbl %al,%eax
  803433:	c1 e0 04             	shl    $0x4,%eax
  803436:	05 64 50 90 00       	add    $0x905064,%eax
  80343b:	8b 00                	mov    (%eax),%eax
  80343d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803440:	89 50 02             	mov    %edx,0x2(%eax)
  803443:	eb 16                	jmp    80345b <free_block+0x20a>
  803445:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803448:	8a 00                	mov    (%eax),%al
  80344a:	0f b6 c0             	movzbl %al,%eax
  80344d:	c1 e0 04             	shl    $0x4,%eax
  803450:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  803456:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803459:	89 02                	mov    %eax,(%edx)
  80345b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80345e:	8a 00                	mov    (%eax),%al
  803460:	0f b6 c0             	movzbl %al,%eax
  803463:	c1 e0 04             	shl    $0x4,%eax
  803466:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  80346c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80346f:	89 02                	mov    %eax,(%edx)
  803471:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803474:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80347b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80347e:	8a 00                	mov    (%eax),%al
  803480:	0f b6 c0             	movzbl %al,%eax
  803483:	89 c2                	mov    %eax,%edx
  803485:	c1 e2 04             	shl    $0x4,%edx
  803488:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  80348e:	8b 12                	mov    (%edx),%edx
  803490:	42                   	inc    %edx
  803491:	c1 e0 04             	shl    $0x4,%eax
  803494:	05 6c 50 90 00       	add    $0x90506c,%eax
  803499:	89 10                	mov    %edx,(%eax)
  80349b:	eb 04                	jmp    8034a1 <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  80349d:	90                   	nop
  80349e:	eb 01                	jmp    8034a1 <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  8034a0:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  8034a1:	c9                   	leave  
  8034a2:	c3                   	ret    

008034a3 <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  8034a3:	55                   	push   %ebp
  8034a4:	89 e5                	mov    %esp,%ebp
  8034a6:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  8034a9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8034ad:	75 13                	jne    8034c2 <realloc_block+0x1f>
  8034af:	83 ec 0c             	sub    $0xc,%esp
  8034b2:	ff 75 0c             	pushl  0xc(%ebp)
  8034b5:	e8 31 fa ff ff       	call   802eeb <alloc_block>
  8034ba:	83 c4 10             	add    $0x10,%esp
  8034bd:	e9 cb 01 00 00       	jmp    80368d <realloc_block+0x1ea>
	if (newSize == 0) {
  8034c2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8034c6:	75 18                	jne    8034e0 <realloc_block+0x3d>
		free_block(va);
  8034c8:	83 ec 0c             	sub    $0xc,%esp
  8034cb:	ff 75 08             	pushl  0x8(%ebp)
  8034ce:	e8 7e fd ff ff       	call   803251 <free_block>
  8034d3:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8034d6:	b8 00 00 00 00       	mov    $0x0,%eax
  8034db:	e9 ad 01 00 00       	jmp    80368d <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  8034e0:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  8034e7:	76 0a                	jbe    8034f3 <realloc_block+0x50>
  8034e9:	b8 00 00 00 00       	mov    $0x0,%eax
  8034ee:	e9 9a 01 00 00       	jmp    80368d <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  8034f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8034f6:	83 e8 0a             	sub    $0xa,%eax
  8034f9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  8034fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8034ff:	83 c0 0a             	add    $0xa,%eax
  803502:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  803505:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  803509:	eb 07                	jmp    803512 <realloc_block+0x6f>
  80350b:	8a 45 f7             	mov    -0x9(%ebp),%al
  80350e:	40                   	inc    %eax
  80350f:	88 45 f7             	mov    %al,-0x9(%ebp)
  803512:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  803516:	ba 01 00 00 00       	mov    $0x1,%edx
  80351b:	88 c1                	mov    %al,%cl
  80351d:	d3 e2                	shl    %cl,%edx
  80351f:	89 d0                	mov    %edx,%eax
  803521:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803524:	72 e5                	jb     80350b <realloc_block+0x68>
	if (newLevel <= block->level) {
  803526:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803529:	8a 00                	mov    (%eax),%al
  80352b:	3a 45 f7             	cmp    -0x9(%ebp),%al
  80352e:	0f 82 02 01 00 00    	jb     803636 <realloc_block+0x193>
		while (block->level > newLevel) {
  803534:	e9 ea 00 00 00       	jmp    803623 <realloc_block+0x180>
			block->level--;
  803539:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80353c:	8a 00                	mov    (%eax),%al
  80353e:	8d 50 ff             	lea    -0x1(%eax),%edx
  803541:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803544:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  803546:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803549:	8a 00                	mov    (%eax),%al
  80354b:	0f b6 c0             	movzbl %al,%eax
  80354e:	ba 01 00 00 00       	mov    $0x1,%edx
  803553:	88 c1                	mov    %al,%cl
  803555:	d3 e2                	shl    %cl,%edx
  803557:	89 d0                	mov    %edx,%eax
  803559:	89 c2                	mov    %eax,%edx
  80355b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80355e:	01 d0                	add    %edx,%eax
  803560:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  803563:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803566:	8a 10                	mov    (%eax),%dl
  803568:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80356b:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  80356d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803570:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  803574:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803578:	75 17                	jne    803591 <realloc_block+0xee>
  80357a:	83 ec 04             	sub    $0x4,%esp
  80357d:	68 74 42 80 00       	push   $0x804274
  803582:	68 ab 00 00 00       	push   $0xab
  803587:	68 97 42 80 00       	push   $0x804297
  80358c:	e8 fe 00 00 00       	call   80368f <_panic>
  803591:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803594:	8a 00                	mov    (%eax),%al
  803596:	0f b6 c0             	movzbl %al,%eax
  803599:	c1 e0 04             	shl    $0x4,%eax
  80359c:	05 60 50 90 00       	add    $0x905060,%eax
  8035a1:	8b 10                	mov    (%eax),%edx
  8035a3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035a6:	89 50 02             	mov    %edx,0x2(%eax)
  8035a9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035ac:	8b 40 02             	mov    0x2(%eax),%eax
  8035af:	85 c0                	test   %eax,%eax
  8035b1:	74 1a                	je     8035cd <realloc_block+0x12a>
  8035b3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035b6:	8a 00                	mov    (%eax),%al
  8035b8:	0f b6 c0             	movzbl %al,%eax
  8035bb:	c1 e0 04             	shl    $0x4,%eax
  8035be:	05 60 50 90 00       	add    $0x905060,%eax
  8035c3:	8b 00                	mov    (%eax),%eax
  8035c5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8035c8:	89 50 06             	mov    %edx,0x6(%eax)
  8035cb:	eb 16                	jmp    8035e3 <realloc_block+0x140>
  8035cd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035d0:	8a 00                	mov    (%eax),%al
  8035d2:	0f b6 c0             	movzbl %al,%eax
  8035d5:	c1 e0 04             	shl    $0x4,%eax
  8035d8:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  8035de:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035e1:	89 02                	mov    %eax,(%edx)
  8035e3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035e6:	8a 00                	mov    (%eax),%al
  8035e8:	0f b6 c0             	movzbl %al,%eax
  8035eb:	c1 e0 04             	shl    $0x4,%eax
  8035ee:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  8035f4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035f7:	89 02                	mov    %eax,(%edx)
  8035f9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035fc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803603:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803606:	8a 00                	mov    (%eax),%al
  803608:	0f b6 c0             	movzbl %al,%eax
  80360b:	89 c2                	mov    %eax,%edx
  80360d:	c1 e2 04             	shl    $0x4,%edx
  803610:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803616:	8b 12                	mov    (%edx),%edx
  803618:	42                   	inc    %edx
  803619:	c1 e0 04             	shl    $0x4,%eax
  80361c:	05 6c 50 90 00       	add    $0x90506c,%eax
  803621:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  803623:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803626:	8a 00                	mov    (%eax),%al
  803628:	3a 45 f7             	cmp    -0x9(%ebp),%al
  80362b:	0f 87 08 ff ff ff    	ja     803539 <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  803631:	8b 45 08             	mov    0x8(%ebp),%eax
  803634:	eb 57                	jmp    80368d <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  803636:	83 ec 0c             	sub    $0xc,%esp
  803639:	ff 75 0c             	pushl  0xc(%ebp)
  80363c:	e8 aa f8 ff ff       	call   802eeb <alloc_block>
  803641:	83 c4 10             	add    $0x10,%esp
  803644:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  803647:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80364b:	75 07                	jne    803654 <realloc_block+0x1b1>
  80364d:	b8 00 00 00 00       	mov    $0x0,%eax
  803652:	eb 39                	jmp    80368d <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  803654:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803657:	8a 00                	mov    (%eax),%al
  803659:	0f b6 c0             	movzbl %al,%eax
  80365c:	ba 01 00 00 00       	mov    $0x1,%edx
  803661:	88 c1                	mov    %al,%cl
  803663:	d3 e2                	shl    %cl,%edx
  803665:	89 d0                	mov    %edx,%eax
  803667:	83 e8 0a             	sub    $0xa,%eax
  80366a:	83 ec 04             	sub    $0x4,%esp
  80366d:	50                   	push   %eax
  80366e:	ff 75 08             	pushl  0x8(%ebp)
  803671:	ff 75 e4             	pushl  -0x1c(%ebp)
  803674:	e8 6c e0 ff ff       	call   8016e5 <memcpy>
  803679:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  80367c:	83 ec 0c             	sub    $0xc,%esp
  80367f:	ff 75 08             	pushl  0x8(%ebp)
  803682:	e8 ca fb ff ff       	call   803251 <free_block>
  803687:	83 c4 10             	add    $0x10,%esp
	return newVA;
  80368a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  80368d:	c9                   	leave  
  80368e:	c3                   	ret    

0080368f <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80368f:	55                   	push   %ebp
  803690:	89 e5                	mov    %esp,%ebp
  803692:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  803695:	8d 45 10             	lea    0x10(%ebp),%eax
  803698:	83 c0 04             	add    $0x4,%eax
  80369b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80369e:	a1 2c 51 90 00       	mov    0x90512c,%eax
  8036a3:	85 c0                	test   %eax,%eax
  8036a5:	74 16                	je     8036bd <_panic+0x2e>
		cprintf("%s: ", argv0);
  8036a7:	a1 2c 51 90 00       	mov    0x90512c,%eax
  8036ac:	83 ec 08             	sub    $0x8,%esp
  8036af:	50                   	push   %eax
  8036b0:	68 f4 42 80 00       	push   $0x8042f4
  8036b5:	e8 c1 d6 ff ff       	call   800d7b <cprintf>
  8036ba:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8036bd:	a1 04 50 80 00       	mov    0x805004,%eax
  8036c2:	83 ec 0c             	sub    $0xc,%esp
  8036c5:	ff 75 0c             	pushl  0xc(%ebp)
  8036c8:	ff 75 08             	pushl  0x8(%ebp)
  8036cb:	50                   	push   %eax
  8036cc:	68 fc 42 80 00       	push   $0x8042fc
  8036d1:	6a 74                	push   $0x74
  8036d3:	e8 d0 d6 ff ff       	call   800da8 <cprintf_colored>
  8036d8:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8036db:	8b 45 10             	mov    0x10(%ebp),%eax
  8036de:	83 ec 08             	sub    $0x8,%esp
  8036e1:	ff 75 f4             	pushl  -0xc(%ebp)
  8036e4:	50                   	push   %eax
  8036e5:	e8 22 d6 ff ff       	call   800d0c <vcprintf>
  8036ea:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8036ed:	83 ec 08             	sub    $0x8,%esp
  8036f0:	6a 00                	push   $0x0
  8036f2:	68 24 43 80 00       	push   $0x804324
  8036f7:	e8 10 d6 ff ff       	call   800d0c <vcprintf>
  8036fc:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8036ff:	e8 89 d5 ff ff       	call   800c8d <exit>

	// should not return here
	while (1) ;
  803704:	eb fe                	jmp    803704 <_panic+0x75>

00803706 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  803706:	55                   	push   %ebp
  803707:	89 e5                	mov    %esp,%ebp
  803709:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80370c:	a1 20 50 80 00       	mov    0x805020,%eax
  803711:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  803717:	8b 45 0c             	mov    0xc(%ebp),%eax
  80371a:	39 c2                	cmp    %eax,%edx
  80371c:	74 14                	je     803732 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80371e:	83 ec 04             	sub    $0x4,%esp
  803721:	68 28 43 80 00       	push   $0x804328
  803726:	6a 26                	push   $0x26
  803728:	68 74 43 80 00       	push   $0x804374
  80372d:	e8 5d ff ff ff       	call   80368f <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  803732:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  803739:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  803740:	e9 c5 00 00 00       	jmp    80380a <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  803745:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803748:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80374f:	8b 45 08             	mov    0x8(%ebp),%eax
  803752:	01 d0                	add    %edx,%eax
  803754:	8b 00                	mov    (%eax),%eax
  803756:	85 c0                	test   %eax,%eax
  803758:	75 08                	jne    803762 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80375a:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80375d:	e9 a5 00 00 00       	jmp    803807 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  803762:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803769:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  803770:	eb 69                	jmp    8037db <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  803772:	a1 20 50 80 00       	mov    0x805020,%eax
  803777:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80377d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803780:	89 d0                	mov    %edx,%eax
  803782:	01 c0                	add    %eax,%eax
  803784:	01 d0                	add    %edx,%eax
  803786:	c1 e0 03             	shl    $0x3,%eax
  803789:	01 c8                	add    %ecx,%eax
  80378b:	8a 40 04             	mov    0x4(%eax),%al
  80378e:	84 c0                	test   %al,%al
  803790:	75 46                	jne    8037d8 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803792:	a1 20 50 80 00       	mov    0x805020,%eax
  803797:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80379d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8037a0:	89 d0                	mov    %edx,%eax
  8037a2:	01 c0                	add    %eax,%eax
  8037a4:	01 d0                	add    %edx,%eax
  8037a6:	c1 e0 03             	shl    $0x3,%eax
  8037a9:	01 c8                	add    %ecx,%eax
  8037ab:	8b 00                	mov    (%eax),%eax
  8037ad:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8037b0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8037b3:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8037b8:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8037ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8037bd:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8037c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8037c7:	01 c8                	add    %ecx,%eax
  8037c9:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8037cb:	39 c2                	cmp    %eax,%edx
  8037cd:	75 09                	jne    8037d8 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8037cf:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8037d6:	eb 15                	jmp    8037ed <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8037d8:	ff 45 e8             	incl   -0x18(%ebp)
  8037db:	a1 20 50 80 00       	mov    0x805020,%eax
  8037e0:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8037e6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8037e9:	39 c2                	cmp    %eax,%edx
  8037eb:	77 85                	ja     803772 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8037ed:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8037f1:	75 14                	jne    803807 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8037f3:	83 ec 04             	sub    $0x4,%esp
  8037f6:	68 80 43 80 00       	push   $0x804380
  8037fb:	6a 3a                	push   $0x3a
  8037fd:	68 74 43 80 00       	push   $0x804374
  803802:	e8 88 fe ff ff       	call   80368f <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  803807:	ff 45 f0             	incl   -0x10(%ebp)
  80380a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80380d:	3b 45 0c             	cmp    0xc(%ebp),%eax
  803810:	0f 8c 2f ff ff ff    	jl     803745 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  803816:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80381d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  803824:	eb 26                	jmp    80384c <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  803826:	a1 20 50 80 00       	mov    0x805020,%eax
  80382b:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  803831:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803834:	89 d0                	mov    %edx,%eax
  803836:	01 c0                	add    %eax,%eax
  803838:	01 d0                	add    %edx,%eax
  80383a:	c1 e0 03             	shl    $0x3,%eax
  80383d:	01 c8                	add    %ecx,%eax
  80383f:	8a 40 04             	mov    0x4(%eax),%al
  803842:	3c 01                	cmp    $0x1,%al
  803844:	75 03                	jne    803849 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  803846:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803849:	ff 45 e0             	incl   -0x20(%ebp)
  80384c:	a1 20 50 80 00       	mov    0x805020,%eax
  803851:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  803857:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80385a:	39 c2                	cmp    %eax,%edx
  80385c:	77 c8                	ja     803826 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80385e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803861:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  803864:	74 14                	je     80387a <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  803866:	83 ec 04             	sub    $0x4,%esp
  803869:	68 d4 43 80 00       	push   $0x8043d4
  80386e:	6a 44                	push   $0x44
  803870:	68 74 43 80 00       	push   $0x804374
  803875:	e8 15 fe ff ff       	call   80368f <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80387a:	90                   	nop
  80387b:	c9                   	leave  
  80387c:	c3                   	ret    
  80387d:	66 90                	xchg   %ax,%ax
  80387f:	90                   	nop

00803880 <__udivdi3>:
  803880:	55                   	push   %ebp
  803881:	57                   	push   %edi
  803882:	56                   	push   %esi
  803883:	53                   	push   %ebx
  803884:	83 ec 1c             	sub    $0x1c,%esp
  803887:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80388b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80388f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803893:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803897:	89 ca                	mov    %ecx,%edx
  803899:	89 f8                	mov    %edi,%eax
  80389b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80389f:	85 f6                	test   %esi,%esi
  8038a1:	75 2d                	jne    8038d0 <__udivdi3+0x50>
  8038a3:	39 cf                	cmp    %ecx,%edi
  8038a5:	77 65                	ja     80390c <__udivdi3+0x8c>
  8038a7:	89 fd                	mov    %edi,%ebp
  8038a9:	85 ff                	test   %edi,%edi
  8038ab:	75 0b                	jne    8038b8 <__udivdi3+0x38>
  8038ad:	b8 01 00 00 00       	mov    $0x1,%eax
  8038b2:	31 d2                	xor    %edx,%edx
  8038b4:	f7 f7                	div    %edi
  8038b6:	89 c5                	mov    %eax,%ebp
  8038b8:	31 d2                	xor    %edx,%edx
  8038ba:	89 c8                	mov    %ecx,%eax
  8038bc:	f7 f5                	div    %ebp
  8038be:	89 c1                	mov    %eax,%ecx
  8038c0:	89 d8                	mov    %ebx,%eax
  8038c2:	f7 f5                	div    %ebp
  8038c4:	89 cf                	mov    %ecx,%edi
  8038c6:	89 fa                	mov    %edi,%edx
  8038c8:	83 c4 1c             	add    $0x1c,%esp
  8038cb:	5b                   	pop    %ebx
  8038cc:	5e                   	pop    %esi
  8038cd:	5f                   	pop    %edi
  8038ce:	5d                   	pop    %ebp
  8038cf:	c3                   	ret    
  8038d0:	39 ce                	cmp    %ecx,%esi
  8038d2:	77 28                	ja     8038fc <__udivdi3+0x7c>
  8038d4:	0f bd fe             	bsr    %esi,%edi
  8038d7:	83 f7 1f             	xor    $0x1f,%edi
  8038da:	75 40                	jne    80391c <__udivdi3+0x9c>
  8038dc:	39 ce                	cmp    %ecx,%esi
  8038de:	72 0a                	jb     8038ea <__udivdi3+0x6a>
  8038e0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8038e4:	0f 87 9e 00 00 00    	ja     803988 <__udivdi3+0x108>
  8038ea:	b8 01 00 00 00       	mov    $0x1,%eax
  8038ef:	89 fa                	mov    %edi,%edx
  8038f1:	83 c4 1c             	add    $0x1c,%esp
  8038f4:	5b                   	pop    %ebx
  8038f5:	5e                   	pop    %esi
  8038f6:	5f                   	pop    %edi
  8038f7:	5d                   	pop    %ebp
  8038f8:	c3                   	ret    
  8038f9:	8d 76 00             	lea    0x0(%esi),%esi
  8038fc:	31 ff                	xor    %edi,%edi
  8038fe:	31 c0                	xor    %eax,%eax
  803900:	89 fa                	mov    %edi,%edx
  803902:	83 c4 1c             	add    $0x1c,%esp
  803905:	5b                   	pop    %ebx
  803906:	5e                   	pop    %esi
  803907:	5f                   	pop    %edi
  803908:	5d                   	pop    %ebp
  803909:	c3                   	ret    
  80390a:	66 90                	xchg   %ax,%ax
  80390c:	89 d8                	mov    %ebx,%eax
  80390e:	f7 f7                	div    %edi
  803910:	31 ff                	xor    %edi,%edi
  803912:	89 fa                	mov    %edi,%edx
  803914:	83 c4 1c             	add    $0x1c,%esp
  803917:	5b                   	pop    %ebx
  803918:	5e                   	pop    %esi
  803919:	5f                   	pop    %edi
  80391a:	5d                   	pop    %ebp
  80391b:	c3                   	ret    
  80391c:	bd 20 00 00 00       	mov    $0x20,%ebp
  803921:	89 eb                	mov    %ebp,%ebx
  803923:	29 fb                	sub    %edi,%ebx
  803925:	89 f9                	mov    %edi,%ecx
  803927:	d3 e6                	shl    %cl,%esi
  803929:	89 c5                	mov    %eax,%ebp
  80392b:	88 d9                	mov    %bl,%cl
  80392d:	d3 ed                	shr    %cl,%ebp
  80392f:	89 e9                	mov    %ebp,%ecx
  803931:	09 f1                	or     %esi,%ecx
  803933:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803937:	89 f9                	mov    %edi,%ecx
  803939:	d3 e0                	shl    %cl,%eax
  80393b:	89 c5                	mov    %eax,%ebp
  80393d:	89 d6                	mov    %edx,%esi
  80393f:	88 d9                	mov    %bl,%cl
  803941:	d3 ee                	shr    %cl,%esi
  803943:	89 f9                	mov    %edi,%ecx
  803945:	d3 e2                	shl    %cl,%edx
  803947:	8b 44 24 08          	mov    0x8(%esp),%eax
  80394b:	88 d9                	mov    %bl,%cl
  80394d:	d3 e8                	shr    %cl,%eax
  80394f:	09 c2                	or     %eax,%edx
  803951:	89 d0                	mov    %edx,%eax
  803953:	89 f2                	mov    %esi,%edx
  803955:	f7 74 24 0c          	divl   0xc(%esp)
  803959:	89 d6                	mov    %edx,%esi
  80395b:	89 c3                	mov    %eax,%ebx
  80395d:	f7 e5                	mul    %ebp
  80395f:	39 d6                	cmp    %edx,%esi
  803961:	72 19                	jb     80397c <__udivdi3+0xfc>
  803963:	74 0b                	je     803970 <__udivdi3+0xf0>
  803965:	89 d8                	mov    %ebx,%eax
  803967:	31 ff                	xor    %edi,%edi
  803969:	e9 58 ff ff ff       	jmp    8038c6 <__udivdi3+0x46>
  80396e:	66 90                	xchg   %ax,%ax
  803970:	8b 54 24 08          	mov    0x8(%esp),%edx
  803974:	89 f9                	mov    %edi,%ecx
  803976:	d3 e2                	shl    %cl,%edx
  803978:	39 c2                	cmp    %eax,%edx
  80397a:	73 e9                	jae    803965 <__udivdi3+0xe5>
  80397c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80397f:	31 ff                	xor    %edi,%edi
  803981:	e9 40 ff ff ff       	jmp    8038c6 <__udivdi3+0x46>
  803986:	66 90                	xchg   %ax,%ax
  803988:	31 c0                	xor    %eax,%eax
  80398a:	e9 37 ff ff ff       	jmp    8038c6 <__udivdi3+0x46>
  80398f:	90                   	nop

00803990 <__umoddi3>:
  803990:	55                   	push   %ebp
  803991:	57                   	push   %edi
  803992:	56                   	push   %esi
  803993:	53                   	push   %ebx
  803994:	83 ec 1c             	sub    $0x1c,%esp
  803997:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80399b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80399f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8039a3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8039a7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8039ab:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8039af:	89 f3                	mov    %esi,%ebx
  8039b1:	89 fa                	mov    %edi,%edx
  8039b3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8039b7:	89 34 24             	mov    %esi,(%esp)
  8039ba:	85 c0                	test   %eax,%eax
  8039bc:	75 1a                	jne    8039d8 <__umoddi3+0x48>
  8039be:	39 f7                	cmp    %esi,%edi
  8039c0:	0f 86 a2 00 00 00    	jbe    803a68 <__umoddi3+0xd8>
  8039c6:	89 c8                	mov    %ecx,%eax
  8039c8:	89 f2                	mov    %esi,%edx
  8039ca:	f7 f7                	div    %edi
  8039cc:	89 d0                	mov    %edx,%eax
  8039ce:	31 d2                	xor    %edx,%edx
  8039d0:	83 c4 1c             	add    $0x1c,%esp
  8039d3:	5b                   	pop    %ebx
  8039d4:	5e                   	pop    %esi
  8039d5:	5f                   	pop    %edi
  8039d6:	5d                   	pop    %ebp
  8039d7:	c3                   	ret    
  8039d8:	39 f0                	cmp    %esi,%eax
  8039da:	0f 87 ac 00 00 00    	ja     803a8c <__umoddi3+0xfc>
  8039e0:	0f bd e8             	bsr    %eax,%ebp
  8039e3:	83 f5 1f             	xor    $0x1f,%ebp
  8039e6:	0f 84 ac 00 00 00    	je     803a98 <__umoddi3+0x108>
  8039ec:	bf 20 00 00 00       	mov    $0x20,%edi
  8039f1:	29 ef                	sub    %ebp,%edi
  8039f3:	89 fe                	mov    %edi,%esi
  8039f5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8039f9:	89 e9                	mov    %ebp,%ecx
  8039fb:	d3 e0                	shl    %cl,%eax
  8039fd:	89 d7                	mov    %edx,%edi
  8039ff:	89 f1                	mov    %esi,%ecx
  803a01:	d3 ef                	shr    %cl,%edi
  803a03:	09 c7                	or     %eax,%edi
  803a05:	89 e9                	mov    %ebp,%ecx
  803a07:	d3 e2                	shl    %cl,%edx
  803a09:	89 14 24             	mov    %edx,(%esp)
  803a0c:	89 d8                	mov    %ebx,%eax
  803a0e:	d3 e0                	shl    %cl,%eax
  803a10:	89 c2                	mov    %eax,%edx
  803a12:	8b 44 24 08          	mov    0x8(%esp),%eax
  803a16:	d3 e0                	shl    %cl,%eax
  803a18:	89 44 24 04          	mov    %eax,0x4(%esp)
  803a1c:	8b 44 24 08          	mov    0x8(%esp),%eax
  803a20:	89 f1                	mov    %esi,%ecx
  803a22:	d3 e8                	shr    %cl,%eax
  803a24:	09 d0                	or     %edx,%eax
  803a26:	d3 eb                	shr    %cl,%ebx
  803a28:	89 da                	mov    %ebx,%edx
  803a2a:	f7 f7                	div    %edi
  803a2c:	89 d3                	mov    %edx,%ebx
  803a2e:	f7 24 24             	mull   (%esp)
  803a31:	89 c6                	mov    %eax,%esi
  803a33:	89 d1                	mov    %edx,%ecx
  803a35:	39 d3                	cmp    %edx,%ebx
  803a37:	0f 82 87 00 00 00    	jb     803ac4 <__umoddi3+0x134>
  803a3d:	0f 84 91 00 00 00    	je     803ad4 <__umoddi3+0x144>
  803a43:	8b 54 24 04          	mov    0x4(%esp),%edx
  803a47:	29 f2                	sub    %esi,%edx
  803a49:	19 cb                	sbb    %ecx,%ebx
  803a4b:	89 d8                	mov    %ebx,%eax
  803a4d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803a51:	d3 e0                	shl    %cl,%eax
  803a53:	89 e9                	mov    %ebp,%ecx
  803a55:	d3 ea                	shr    %cl,%edx
  803a57:	09 d0                	or     %edx,%eax
  803a59:	89 e9                	mov    %ebp,%ecx
  803a5b:	d3 eb                	shr    %cl,%ebx
  803a5d:	89 da                	mov    %ebx,%edx
  803a5f:	83 c4 1c             	add    $0x1c,%esp
  803a62:	5b                   	pop    %ebx
  803a63:	5e                   	pop    %esi
  803a64:	5f                   	pop    %edi
  803a65:	5d                   	pop    %ebp
  803a66:	c3                   	ret    
  803a67:	90                   	nop
  803a68:	89 fd                	mov    %edi,%ebp
  803a6a:	85 ff                	test   %edi,%edi
  803a6c:	75 0b                	jne    803a79 <__umoddi3+0xe9>
  803a6e:	b8 01 00 00 00       	mov    $0x1,%eax
  803a73:	31 d2                	xor    %edx,%edx
  803a75:	f7 f7                	div    %edi
  803a77:	89 c5                	mov    %eax,%ebp
  803a79:	89 f0                	mov    %esi,%eax
  803a7b:	31 d2                	xor    %edx,%edx
  803a7d:	f7 f5                	div    %ebp
  803a7f:	89 c8                	mov    %ecx,%eax
  803a81:	f7 f5                	div    %ebp
  803a83:	89 d0                	mov    %edx,%eax
  803a85:	e9 44 ff ff ff       	jmp    8039ce <__umoddi3+0x3e>
  803a8a:	66 90                	xchg   %ax,%ax
  803a8c:	89 c8                	mov    %ecx,%eax
  803a8e:	89 f2                	mov    %esi,%edx
  803a90:	83 c4 1c             	add    $0x1c,%esp
  803a93:	5b                   	pop    %ebx
  803a94:	5e                   	pop    %esi
  803a95:	5f                   	pop    %edi
  803a96:	5d                   	pop    %ebp
  803a97:	c3                   	ret    
  803a98:	3b 04 24             	cmp    (%esp),%eax
  803a9b:	72 06                	jb     803aa3 <__umoddi3+0x113>
  803a9d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803aa1:	77 0f                	ja     803ab2 <__umoddi3+0x122>
  803aa3:	89 f2                	mov    %esi,%edx
  803aa5:	29 f9                	sub    %edi,%ecx
  803aa7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803aab:	89 14 24             	mov    %edx,(%esp)
  803aae:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803ab2:	8b 44 24 04          	mov    0x4(%esp),%eax
  803ab6:	8b 14 24             	mov    (%esp),%edx
  803ab9:	83 c4 1c             	add    $0x1c,%esp
  803abc:	5b                   	pop    %ebx
  803abd:	5e                   	pop    %esi
  803abe:	5f                   	pop    %edi
  803abf:	5d                   	pop    %ebp
  803ac0:	c3                   	ret    
  803ac1:	8d 76 00             	lea    0x0(%esi),%esi
  803ac4:	2b 04 24             	sub    (%esp),%eax
  803ac7:	19 fa                	sbb    %edi,%edx
  803ac9:	89 d1                	mov    %edx,%ecx
  803acb:	89 c6                	mov    %eax,%esi
  803acd:	e9 71 ff ff ff       	jmp    803a43 <__umoddi3+0xb3>
  803ad2:	66 90                	xchg   %ax,%ax
  803ad4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803ad8:	72 ea                	jb     803ac4 <__umoddi3+0x134>
  803ada:	89 d9                	mov    %ebx,%ecx
  803adc:	e9 62 ff ff ff       	jmp    803a43 <__umoddi3+0xb3>
