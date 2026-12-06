
obj/user/matrix_operations:     file format elf32-i386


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
  800031:	e8 e4 09 00 00       	call   800a1a <libmain>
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
  80003c:	81 ec 24 01 00 00    	sub    $0x124,%esp
	char Line[255] ;
	char Chose ;
	int val =0 ;
  800042:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int NumOfElements = 3;
  800049:	c7 45 e4 03 00 00 00 	movl   $0x3,-0x1c(%ebp)
	do
	{
		val = 0;
  800050:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		NumOfElements = 3;
  800057:	c7 45 e4 03 00 00 00 	movl   $0x3,-0x1c(%ebp)
		//2012: lock the interrupt
		sys_lock_cons();
  80005e:	e8 cc 2a 00 00       	call   802b2f <sys_lock_cons>
		cprintf("\n");
  800063:	83 ec 0c             	sub    $0xc,%esp
  800066:	68 00 3d 80 00       	push   $0x803d00
  80006b:	e8 06 0d 00 00       	call   800d76 <cprintf>
  800070:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800073:	83 ec 0c             	sub    $0xc,%esp
  800076:	68 04 3d 80 00       	push   $0x803d04
  80007b:	e8 f6 0c 00 00       	call   800d76 <cprintf>
  800080:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!   MATRIX MULTIPLICATION    !!!\n");
  800083:	83 ec 0c             	sub    $0xc,%esp
  800086:	68 28 3d 80 00       	push   $0x803d28
  80008b:	e8 e6 0c 00 00       	call   800d76 <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  800093:	83 ec 0c             	sub    $0xc,%esp
  800096:	68 04 3d 80 00       	push   $0x803d04
  80009b:	e8 d6 0c 00 00       	call   800d76 <cprintf>
  8000a0:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  8000a3:	83 ec 0c             	sub    $0xc,%esp
  8000a6:	68 00 3d 80 00       	push   $0x803d00
  8000ab:	e8 c6 0c 00 00       	call   800d76 <cprintf>
  8000b0:	83 c4 10             	add    $0x10,%esp

		readline("Enter the number of elements: ", Line);
  8000b3:	83 ec 08             	sub    $0x8,%esp
  8000b6:	8d 85 d9 fe ff ff    	lea    -0x127(%ebp),%eax
  8000bc:	50                   	push   %eax
  8000bd:	68 4c 3d 80 00       	push   $0x803d4c
  8000c2:	e8 88 13 00 00       	call   80144f <readline>
  8000c7:	83 c4 10             	add    $0x10,%esp
		NumOfElements = strtol(Line, NULL, 10) ;
  8000ca:	83 ec 04             	sub    $0x4,%esp
  8000cd:	6a 0a                	push   $0xa
  8000cf:	6a 00                	push   $0x0
  8000d1:	8d 85 d9 fe ff ff    	lea    -0x127(%ebp),%eax
  8000d7:	50                   	push   %eax
  8000d8:	e8 89 19 00 00       	call   801a66 <strtol>
  8000dd:	83 c4 10             	add    $0x10,%esp
  8000e0:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		cprintf("Chose the initialization method:\n") ;
  8000e3:	83 ec 0c             	sub    $0xc,%esp
  8000e6:	68 6c 3d 80 00       	push   $0x803d6c
  8000eb:	e8 86 0c 00 00       	call   800d76 <cprintf>
  8000f0:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000f3:	83 ec 0c             	sub    $0xc,%esp
  8000f6:	68 8e 3d 80 00       	push   $0x803d8e
  8000fb:	e8 76 0c 00 00       	call   800d76 <cprintf>
  800100:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Identical\n") ;
  800103:	83 ec 0c             	sub    $0xc,%esp
  800106:	68 9c 3d 80 00       	push   $0x803d9c
  80010b:	e8 66 0c 00 00       	call   800d76 <cprintf>
  800110:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  800113:	83 ec 0c             	sub    $0xc,%esp
  800116:	68 aa 3d 80 00       	push   $0x803daa
  80011b:	e8 56 0c 00 00       	call   800d76 <cprintf>
  800120:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800123:	83 ec 0c             	sub    $0xc,%esp
  800126:	68 ba 3d 80 00       	push   $0x803dba
  80012b:	e8 46 0c 00 00       	call   800d76 <cprintf>
  800130:	83 c4 10             	add    $0x10,%esp
			Chose = getchar() ;
  800133:	e8 bf 08 00 00       	call   8009f7 <getchar>
  800138:	88 45 e3             	mov    %al,-0x1d(%ebp)
			cputchar(Chose);
  80013b:	0f be 45 e3          	movsbl -0x1d(%ebp),%eax
  80013f:	83 ec 0c             	sub    $0xc,%esp
  800142:	50                   	push   %eax
  800143:	e8 90 08 00 00       	call   8009d8 <cputchar>
  800148:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  80014b:	83 ec 0c             	sub    $0xc,%esp
  80014e:	6a 0a                	push   $0xa
  800150:	e8 83 08 00 00       	call   8009d8 <cputchar>
  800155:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800158:	80 7d e3 61          	cmpb   $0x61,-0x1d(%ebp)
  80015c:	74 0c                	je     80016a <_main+0x132>
  80015e:	80 7d e3 62          	cmpb   $0x62,-0x1d(%ebp)
  800162:	74 06                	je     80016a <_main+0x132>
  800164:	80 7d e3 63          	cmpb   $0x63,-0x1d(%ebp)
  800168:	75 b9                	jne    800123 <_main+0xeb>

		if (Chose == 'b')
  80016a:	80 7d e3 62          	cmpb   $0x62,-0x1d(%ebp)
  80016e:	75 30                	jne    8001a0 <_main+0x168>
		{
			readline("Enter the value to be initialized: ", Line);
  800170:	83 ec 08             	sub    $0x8,%esp
  800173:	8d 85 d9 fe ff ff    	lea    -0x127(%ebp),%eax
  800179:	50                   	push   %eax
  80017a:	68 c4 3d 80 00       	push   $0x803dc4
  80017f:	e8 cb 12 00 00       	call   80144f <readline>
  800184:	83 c4 10             	add    $0x10,%esp
			val = strtol(Line, NULL, 10) ;
  800187:	83 ec 04             	sub    $0x4,%esp
  80018a:	6a 0a                	push   $0xa
  80018c:	6a 00                	push   $0x0
  80018e:	8d 85 d9 fe ff ff    	lea    -0x127(%ebp),%eax
  800194:	50                   	push   %eax
  800195:	e8 cc 18 00 00       	call   801a66 <strtol>
  80019a:	83 c4 10             	add    $0x10,%esp
  80019d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		}
		//2012: lock the interrupt
		sys_unlock_cons();
  8001a0:	e8 a4 29 00 00       	call   802b49 <sys_unlock_cons>

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
  8001a5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001a8:	c1 e0 02             	shl    $0x2,%eax
  8001ab:	83 ec 0c             	sub    $0xc,%esp
  8001ae:	50                   	push   %eax
  8001af:	e8 68 1d 00 00       	call   801f1c <malloc>
  8001b4:	83 c4 10             	add    $0x10,%esp
  8001b7:	89 45 dc             	mov    %eax,-0x24(%ebp)
		int **M2 = malloc(sizeof(int) * NumOfElements) ;
  8001ba:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001bd:	c1 e0 02             	shl    $0x2,%eax
  8001c0:	83 ec 0c             	sub    $0xc,%esp
  8001c3:	50                   	push   %eax
  8001c4:	e8 53 1d 00 00       	call   801f1c <malloc>
  8001c9:	83 c4 10             	add    $0x10,%esp
  8001cc:	89 45 d8             	mov    %eax,-0x28(%ebp)

		for (int i = 0; i < NumOfElements; ++i)
  8001cf:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8001d6:	eb 4b                	jmp    800223 <_main+0x1eb>
		{
			M1[i] = malloc(sizeof(int) * NumOfElements) ;
  8001d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8001db:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8001e2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8001e5:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  8001e8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001eb:	c1 e0 02             	shl    $0x2,%eax
  8001ee:	83 ec 0c             	sub    $0xc,%esp
  8001f1:	50                   	push   %eax
  8001f2:	e8 25 1d 00 00       	call   801f1c <malloc>
  8001f7:	83 c4 10             	add    $0x10,%esp
  8001fa:	89 03                	mov    %eax,(%ebx)
			M2[i] = malloc(sizeof(int) * NumOfElements) ;
  8001fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8001ff:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800206:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800209:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  80020c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80020f:	c1 e0 02             	shl    $0x2,%eax
  800212:	83 ec 0c             	sub    $0xc,%esp
  800215:	50                   	push   %eax
  800216:	e8 01 1d 00 00       	call   801f1c <malloc>
  80021b:	83 c4 10             	add    $0x10,%esp
  80021e:	89 03                	mov    %eax,(%ebx)
		sys_unlock_cons();

		int **M1 = malloc(sizeof(int) * NumOfElements) ;
		int **M2 = malloc(sizeof(int) * NumOfElements) ;

		for (int i = 0; i < NumOfElements; ++i)
  800220:	ff 45 f0             	incl   -0x10(%ebp)
  800223:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800226:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800229:	7c ad                	jl     8001d8 <_main+0x1a0>
			M1[i] = malloc(sizeof(int) * NumOfElements) ;
			M2[i] = malloc(sizeof(int) * NumOfElements) ;
		}

		int  i ;
		switch (Chose)
  80022b:	0f be 45 e3          	movsbl -0x1d(%ebp),%eax
  80022f:	83 f8 62             	cmp    $0x62,%eax
  800232:	74 2e                	je     800262 <_main+0x22a>
  800234:	83 f8 63             	cmp    $0x63,%eax
  800237:	74 53                	je     80028c <_main+0x254>
  800239:	83 f8 61             	cmp    $0x61,%eax
  80023c:	75 72                	jne    8002b0 <_main+0x278>
		{
		case 'a':
			InitializeAscending(M1, NumOfElements);
  80023e:	83 ec 08             	sub    $0x8,%esp
  800241:	ff 75 e4             	pushl  -0x1c(%ebp)
  800244:	ff 75 dc             	pushl  -0x24(%ebp)
  800247:	e8 9b 05 00 00       	call   8007e7 <InitializeAscending>
  80024c:	83 c4 10             	add    $0x10,%esp
			InitializeAscending(M2, NumOfElements);
  80024f:	83 ec 08             	sub    $0x8,%esp
  800252:	ff 75 e4             	pushl  -0x1c(%ebp)
  800255:	ff 75 d8             	pushl  -0x28(%ebp)
  800258:	e8 8a 05 00 00       	call   8007e7 <InitializeAscending>
  80025d:	83 c4 10             	add    $0x10,%esp
			break ;
  800260:	eb 70                	jmp    8002d2 <_main+0x29a>
		case 'b':
			InitializeIdentical(M1, NumOfElements, val);
  800262:	83 ec 04             	sub    $0x4,%esp
  800265:	ff 75 f4             	pushl  -0xc(%ebp)
  800268:	ff 75 e4             	pushl  -0x1c(%ebp)
  80026b:	ff 75 dc             	pushl  -0x24(%ebp)
  80026e:	e8 c3 05 00 00       	call   800836 <InitializeIdentical>
  800273:	83 c4 10             	add    $0x10,%esp
			InitializeIdentical(M2, NumOfElements, val);
  800276:	83 ec 04             	sub    $0x4,%esp
  800279:	ff 75 f4             	pushl  -0xc(%ebp)
  80027c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80027f:	ff 75 d8             	pushl  -0x28(%ebp)
  800282:	e8 af 05 00 00       	call   800836 <InitializeIdentical>
  800287:	83 c4 10             	add    $0x10,%esp
			break ;
  80028a:	eb 46                	jmp    8002d2 <_main+0x29a>
		case 'c':
			InitializeSemiRandom(M1, NumOfElements);
  80028c:	83 ec 08             	sub    $0x8,%esp
  80028f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800292:	ff 75 dc             	pushl  -0x24(%ebp)
  800295:	e8 eb 05 00 00       	call   800885 <InitializeSemiRandom>
  80029a:	83 c4 10             	add    $0x10,%esp
			InitializeSemiRandom(M2, NumOfElements);
  80029d:	83 ec 08             	sub    $0x8,%esp
  8002a0:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002a3:	ff 75 d8             	pushl  -0x28(%ebp)
  8002a6:	e8 da 05 00 00       	call   800885 <InitializeSemiRandom>
  8002ab:	83 c4 10             	add    $0x10,%esp
			//PrintElements(M1, NumOfElements);
			break ;
  8002ae:	eb 22                	jmp    8002d2 <_main+0x29a>
		default:
			InitializeSemiRandom(M1, NumOfElements);
  8002b0:	83 ec 08             	sub    $0x8,%esp
  8002b3:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002b6:	ff 75 dc             	pushl  -0x24(%ebp)
  8002b9:	e8 c7 05 00 00       	call   800885 <InitializeSemiRandom>
  8002be:	83 c4 10             	add    $0x10,%esp
			InitializeSemiRandom(M2, NumOfElements);
  8002c1:	83 ec 08             	sub    $0x8,%esp
  8002c4:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002c7:	ff 75 d8             	pushl  -0x28(%ebp)
  8002ca:	e8 b6 05 00 00       	call   800885 <InitializeSemiRandom>
  8002cf:	83 c4 10             	add    $0x10,%esp
		}

		sys_lock_cons();
  8002d2:	e8 58 28 00 00       	call   802b2f <sys_lock_cons>
		cprintf("Chose the desired operation:\n") ;
  8002d7:	83 ec 0c             	sub    $0xc,%esp
  8002da:	68 e8 3d 80 00       	push   $0x803de8
  8002df:	e8 92 0a 00 00       	call   800d76 <cprintf>
  8002e4:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Addition       (+)\n") ;
  8002e7:	83 ec 0c             	sub    $0xc,%esp
  8002ea:	68 06 3e 80 00       	push   $0x803e06
  8002ef:	e8 82 0a 00 00       	call   800d76 <cprintf>
  8002f4:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Subtraction    (-)\n") ;
  8002f7:	83 ec 0c             	sub    $0xc,%esp
  8002fa:	68 1d 3e 80 00       	push   $0x803e1d
  8002ff:	e8 72 0a 00 00       	call   800d76 <cprintf>
  800304:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Multiplication (x)\n");
  800307:	83 ec 0c             	sub    $0xc,%esp
  80030a:	68 34 3e 80 00       	push   $0x803e34
  80030f:	e8 62 0a 00 00       	call   800d76 <cprintf>
  800314:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800317:	83 ec 0c             	sub    $0xc,%esp
  80031a:	68 ba 3d 80 00       	push   $0x803dba
  80031f:	e8 52 0a 00 00       	call   800d76 <cprintf>
  800324:	83 c4 10             	add    $0x10,%esp
			Chose = getchar() ;
  800327:	e8 cb 06 00 00       	call   8009f7 <getchar>
  80032c:	88 45 e3             	mov    %al,-0x1d(%ebp)
			cputchar(Chose);
  80032f:	0f be 45 e3          	movsbl -0x1d(%ebp),%eax
  800333:	83 ec 0c             	sub    $0xc,%esp
  800336:	50                   	push   %eax
  800337:	e8 9c 06 00 00       	call   8009d8 <cputchar>
  80033c:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  80033f:	83 ec 0c             	sub    $0xc,%esp
  800342:	6a 0a                	push   $0xa
  800344:	e8 8f 06 00 00       	call   8009d8 <cputchar>
  800349:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  80034c:	80 7d e3 61          	cmpb   $0x61,-0x1d(%ebp)
  800350:	74 0c                	je     80035e <_main+0x326>
  800352:	80 7d e3 62          	cmpb   $0x62,-0x1d(%ebp)
  800356:	74 06                	je     80035e <_main+0x326>
  800358:	80 7d e3 63          	cmpb   $0x63,-0x1d(%ebp)
  80035c:	75 b9                	jne    800317 <_main+0x2df>
		sys_unlock_cons();
  80035e:	e8 e6 27 00 00       	call   802b49 <sys_unlock_cons>


		int64** Res = NULL ;
  800363:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		switch (Chose)
  80036a:	0f be 45 e3          	movsbl -0x1d(%ebp),%eax
  80036e:	83 f8 62             	cmp    $0x62,%eax
  800371:	74 23                	je     800396 <_main+0x35e>
  800373:	83 f8 63             	cmp    $0x63,%eax
  800376:	74 37                	je     8003af <_main+0x377>
  800378:	83 f8 61             	cmp    $0x61,%eax
  80037b:	75 4b                	jne    8003c8 <_main+0x390>
		{
		case 'a':
			Res = MatrixAddition(M1, M2, NumOfElements);
  80037d:	83 ec 04             	sub    $0x4,%esp
  800380:	ff 75 e4             	pushl  -0x1c(%ebp)
  800383:	ff 75 d8             	pushl  -0x28(%ebp)
  800386:	ff 75 dc             	pushl  -0x24(%ebp)
  800389:	e8 9f 02 00 00       	call   80062d <MatrixAddition>
  80038e:	83 c4 10             	add    $0x10,%esp
  800391:	89 45 ec             	mov    %eax,-0x14(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  800394:	eb 49                	jmp    8003df <_main+0x3a7>
		case 'b':
			Res = MatrixSubtraction(M1, M2, NumOfElements);
  800396:	83 ec 04             	sub    $0x4,%esp
  800399:	ff 75 e4             	pushl  -0x1c(%ebp)
  80039c:	ff 75 d8             	pushl  -0x28(%ebp)
  80039f:	ff 75 dc             	pushl  -0x24(%ebp)
  8003a2:	e8 62 03 00 00       	call   800709 <MatrixSubtraction>
  8003a7:	83 c4 10             	add    $0x10,%esp
  8003aa:	89 45 ec             	mov    %eax,-0x14(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  8003ad:	eb 30                	jmp    8003df <_main+0x3a7>
		case 'c':
			Res = MatrixMultiply(M1, M2, NumOfElements);
  8003af:	83 ec 04             	sub    $0x4,%esp
  8003b2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8003b5:	ff 75 d8             	pushl  -0x28(%ebp)
  8003b8:	ff 75 dc             	pushl  -0x24(%ebp)
  8003bb:	e8 1d 01 00 00       	call   8004dd <MatrixMultiply>
  8003c0:	83 c4 10             	add    $0x10,%esp
  8003c3:	89 45 ec             	mov    %eax,-0x14(%ebp)
			//PrintElements64(Res, NumOfElements);
			break ;
  8003c6:	eb 17                	jmp    8003df <_main+0x3a7>
		default:
			Res = MatrixAddition(M1, M2, NumOfElements);
  8003c8:	83 ec 04             	sub    $0x4,%esp
  8003cb:	ff 75 e4             	pushl  -0x1c(%ebp)
  8003ce:	ff 75 d8             	pushl  -0x28(%ebp)
  8003d1:	ff 75 dc             	pushl  -0x24(%ebp)
  8003d4:	e8 54 02 00 00       	call   80062d <MatrixAddition>
  8003d9:	83 c4 10             	add    $0x10,%esp
  8003dc:	89 45 ec             	mov    %eax,-0x14(%ebp)
			//PrintElements64(Res, NumOfElements);
		}


		sys_lock_cons();
  8003df:	e8 4b 27 00 00       	call   802b2f <sys_lock_cons>
		cprintf("Operation is COMPLETED.\n");
  8003e4:	83 ec 0c             	sub    $0xc,%esp
  8003e7:	68 4b 3e 80 00       	push   $0x803e4b
  8003ec:	e8 85 09 00 00       	call   800d76 <cprintf>
  8003f1:	83 c4 10             	add    $0x10,%esp
		sys_unlock_cons();
  8003f4:	e8 50 27 00 00       	call   802b49 <sys_unlock_cons>

		for (int i = 0; i < NumOfElements; ++i)
  8003f9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800400:	eb 5a                	jmp    80045c <_main+0x424>
		{
			free(M1[i]);
  800402:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800405:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80040c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80040f:	01 d0                	add    %edx,%eax
  800411:	8b 00                	mov    (%eax),%eax
  800413:	83 ec 0c             	sub    $0xc,%esp
  800416:	50                   	push   %eax
  800417:	e8 bc 1c 00 00       	call   8020d8 <free>
  80041c:	83 c4 10             	add    $0x10,%esp
			free(M2[i]);
  80041f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800422:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800429:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80042c:	01 d0                	add    %edx,%eax
  80042e:	8b 00                	mov    (%eax),%eax
  800430:	83 ec 0c             	sub    $0xc,%esp
  800433:	50                   	push   %eax
  800434:	e8 9f 1c 00 00       	call   8020d8 <free>
  800439:	83 c4 10             	add    $0x10,%esp
			free(Res[i]);
  80043c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80043f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800446:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800449:	01 d0                	add    %edx,%eax
  80044b:	8b 00                	mov    (%eax),%eax
  80044d:	83 ec 0c             	sub    $0xc,%esp
  800450:	50                   	push   %eax
  800451:	e8 82 1c 00 00       	call   8020d8 <free>
  800456:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
		cprintf("Operation is COMPLETED.\n");
		sys_unlock_cons();

		for (int i = 0; i < NumOfElements; ++i)
  800459:	ff 45 e8             	incl   -0x18(%ebp)
  80045c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80045f:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800462:	7c 9e                	jl     800402 <_main+0x3ca>
		{
			free(M1[i]);
			free(M2[i]);
			free(Res[i]);
		}
		free(M1) ;
  800464:	83 ec 0c             	sub    $0xc,%esp
  800467:	ff 75 dc             	pushl  -0x24(%ebp)
  80046a:	e8 69 1c 00 00       	call   8020d8 <free>
  80046f:	83 c4 10             	add    $0x10,%esp
		free(M2) ;
  800472:	83 ec 0c             	sub    $0xc,%esp
  800475:	ff 75 d8             	pushl  -0x28(%ebp)
  800478:	e8 5b 1c 00 00       	call   8020d8 <free>
  80047d:	83 c4 10             	add    $0x10,%esp
		free(Res) ;
  800480:	83 ec 0c             	sub    $0xc,%esp
  800483:	ff 75 ec             	pushl  -0x14(%ebp)
  800486:	e8 4d 1c 00 00       	call   8020d8 <free>
  80048b:	83 c4 10             	add    $0x10,%esp


		sys_lock_cons();
  80048e:	e8 9c 26 00 00       	call   802b2f <sys_lock_cons>
		cprintf("Do you want to repeat (y/n): ") ;
  800493:	83 ec 0c             	sub    $0xc,%esp
  800496:	68 64 3e 80 00       	push   $0x803e64
  80049b:	e8 d6 08 00 00       	call   800d76 <cprintf>
  8004a0:	83 c4 10             	add    $0x10,%esp
		Chose = getchar() ;
  8004a3:	e8 4f 05 00 00       	call   8009f7 <getchar>
  8004a8:	88 45 e3             	mov    %al,-0x1d(%ebp)
		cputchar(Chose);
  8004ab:	0f be 45 e3          	movsbl -0x1d(%ebp),%eax
  8004af:	83 ec 0c             	sub    $0xc,%esp
  8004b2:	50                   	push   %eax
  8004b3:	e8 20 05 00 00       	call   8009d8 <cputchar>
  8004b8:	83 c4 10             	add    $0x10,%esp
		cputchar('\n');
  8004bb:	83 ec 0c             	sub    $0xc,%esp
  8004be:	6a 0a                	push   $0xa
  8004c0:	e8 13 05 00 00       	call   8009d8 <cputchar>
  8004c5:	83 c4 10             	add    $0x10,%esp
		sys_unlock_cons();
  8004c8:	e8 7c 26 00 00       	call   802b49 <sys_unlock_cons>

	} while (Chose == 'y');
  8004cd:	80 7d e3 79          	cmpb   $0x79,-0x1d(%ebp)
  8004d1:	0f 84 79 fb ff ff    	je     800050 <_main+0x18>

}
  8004d7:	90                   	nop
  8004d8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8004db:	c9                   	leave  
  8004dc:	c3                   	ret    

008004dd <MatrixMultiply>:

///MATRIX MULTIPLICATION
int64** MatrixMultiply(int **M1, int **M2, int NumOfElements)
{
  8004dd:	55                   	push   %ebp
  8004de:	89 e5                	mov    %esp,%ebp
  8004e0:	57                   	push   %edi
  8004e1:	56                   	push   %esi
  8004e2:	53                   	push   %ebx
  8004e3:	83 ec 2c             	sub    $0x2c,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  8004e6:	8b 45 10             	mov    0x10(%ebp),%eax
  8004e9:	c1 e0 03             	shl    $0x3,%eax
  8004ec:	83 ec 0c             	sub    $0xc,%esp
  8004ef:	50                   	push   %eax
  8004f0:	e8 27 1a 00 00       	call   801f1c <malloc>
  8004f5:	83 c4 10             	add    $0x10,%esp
  8004f8:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  8004fb:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800502:	eb 27                	jmp    80052b <MatrixMultiply+0x4e>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  800504:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800507:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80050e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800511:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  800514:	8b 45 10             	mov    0x10(%ebp),%eax
  800517:	c1 e0 03             	shl    $0x3,%eax
  80051a:	83 ec 0c             	sub    $0xc,%esp
  80051d:	50                   	push   %eax
  80051e:	e8 f9 19 00 00       	call   801f1c <malloc>
  800523:	83 c4 10             	add    $0x10,%esp
  800526:	89 03                	mov    %eax,(%ebx)

///MATRIX MULTIPLICATION
int64** MatrixMultiply(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  800528:	ff 45 e4             	incl   -0x1c(%ebp)
  80052b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80052e:	3b 45 10             	cmp    0x10(%ebp),%eax
  800531:	7c d1                	jl     800504 <MatrixMultiply+0x27>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800533:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80053a:	e9 d7 00 00 00       	jmp    800616 <MatrixMultiply+0x139>
	{
		for (int j = 0; j < NumOfElements; ++j)
  80053f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  800546:	e9 bc 00 00 00       	jmp    800607 <MatrixMultiply+0x12a>
		{
			Res[i][j] = 0 ;
  80054b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80054e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800555:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800558:	01 d0                	add    %edx,%eax
  80055a:	8b 00                	mov    (%eax),%eax
  80055c:	8b 55 dc             	mov    -0x24(%ebp),%edx
  80055f:	c1 e2 03             	shl    $0x3,%edx
  800562:	01 d0                	add    %edx,%eax
  800564:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80056a:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
			for (int k = 0; k < NumOfElements; ++k)
  800571:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  800578:	eb 7e                	jmp    8005f8 <MatrixMultiply+0x11b>
			{
				Res[i][j] += M1[i][k] * M2[k][j] ;
  80057a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80057d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800584:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800587:	01 d0                	add    %edx,%eax
  800589:	8b 00                	mov    (%eax),%eax
  80058b:	8b 55 dc             	mov    -0x24(%ebp),%edx
  80058e:	c1 e2 03             	shl    $0x3,%edx
  800591:	8d 34 10             	lea    (%eax,%edx,1),%esi
  800594:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800597:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80059e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005a1:	01 d0                	add    %edx,%eax
  8005a3:	8b 00                	mov    (%eax),%eax
  8005a5:	8b 55 dc             	mov    -0x24(%ebp),%edx
  8005a8:	c1 e2 03             	shl    $0x3,%edx
  8005ab:	01 d0                	add    %edx,%eax
  8005ad:	8b 08                	mov    (%eax),%ecx
  8005af:	8b 58 04             	mov    0x4(%eax),%ebx
  8005b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005b5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8005bf:	01 d0                	add    %edx,%eax
  8005c1:	8b 00                	mov    (%eax),%eax
  8005c3:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8005c6:	c1 e2 02             	shl    $0x2,%edx
  8005c9:	01 d0                	add    %edx,%eax
  8005cb:	8b 10                	mov    (%eax),%edx
  8005cd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8005d0:	8d 3c 85 00 00 00 00 	lea    0x0(,%eax,4),%edi
  8005d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005da:	01 f8                	add    %edi,%eax
  8005dc:	8b 00                	mov    (%eax),%eax
  8005de:	8b 7d dc             	mov    -0x24(%ebp),%edi
  8005e1:	c1 e7 02             	shl    $0x2,%edi
  8005e4:	01 f8                	add    %edi,%eax
  8005e6:	8b 00                	mov    (%eax),%eax
  8005e8:	0f af c2             	imul   %edx,%eax
  8005eb:	99                   	cltd   
  8005ec:	01 c8                	add    %ecx,%eax
  8005ee:	11 da                	adc    %ebx,%edx
  8005f0:	89 06                	mov    %eax,(%esi)
  8005f2:	89 56 04             	mov    %edx,0x4(%esi)
	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = 0 ;
			for (int k = 0; k < NumOfElements; ++k)
  8005f5:	ff 45 d8             	incl   -0x28(%ebp)
  8005f8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8005fb:	3b 45 10             	cmp    0x10(%ebp),%eax
  8005fe:	0f 8c 76 ff ff ff    	jl     80057a <MatrixMultiply+0x9d>
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  800604:	ff 45 dc             	incl   -0x24(%ebp)
  800607:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80060a:	3b 45 10             	cmp    0x10(%ebp),%eax
  80060d:	0f 8c 38 ff ff ff    	jl     80054b <MatrixMultiply+0x6e>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800613:	ff 45 e0             	incl   -0x20(%ebp)
  800616:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800619:	3b 45 10             	cmp    0x10(%ebp),%eax
  80061c:	0f 8c 1d ff ff ff    	jl     80053f <MatrixMultiply+0x62>
			{
				Res[i][j] += M1[i][k] * M2[k][j] ;
			}
		}
	}
	return Res;
  800622:	8b 45 d4             	mov    -0x2c(%ebp),%eax
}
  800625:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800628:	5b                   	pop    %ebx
  800629:	5e                   	pop    %esi
  80062a:	5f                   	pop    %edi
  80062b:	5d                   	pop    %ebp
  80062c:	c3                   	ret    

0080062d <MatrixAddition>:

///MATRIX ADDITION
int64** MatrixAddition(int **M1, int **M2, int NumOfElements)
{
  80062d:	55                   	push   %ebp
  80062e:	89 e5                	mov    %esp,%ebp
  800630:	53                   	push   %ebx
  800631:	83 ec 14             	sub    $0x14,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  800634:	8b 45 10             	mov    0x10(%ebp),%eax
  800637:	c1 e0 03             	shl    $0x3,%eax
  80063a:	83 ec 0c             	sub    $0xc,%esp
  80063d:	50                   	push   %eax
  80063e:	e8 d9 18 00 00       	call   801f1c <malloc>
  800643:	83 c4 10             	add    $0x10,%esp
  800646:	89 45 e8             	mov    %eax,-0x18(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  800649:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800650:	eb 27                	jmp    800679 <MatrixAddition+0x4c>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  800652:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800655:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80065c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80065f:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  800662:	8b 45 10             	mov    0x10(%ebp),%eax
  800665:	c1 e0 03             	shl    $0x3,%eax
  800668:	83 ec 0c             	sub    $0xc,%esp
  80066b:	50                   	push   %eax
  80066c:	e8 ab 18 00 00       	call   801f1c <malloc>
  800671:	83 c4 10             	add    $0x10,%esp
  800674:	89 03                	mov    %eax,(%ebx)

///MATRIX ADDITION
int64** MatrixAddition(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  800676:	ff 45 f4             	incl   -0xc(%ebp)
  800679:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80067c:	3b 45 10             	cmp    0x10(%ebp),%eax
  80067f:	7c d1                	jl     800652 <MatrixAddition+0x25>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  800681:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800688:	eb 6f                	jmp    8006f9 <MatrixAddition+0xcc>
	{
		for (int j = 0; j < NumOfElements; ++j)
  80068a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800691:	eb 5b                	jmp    8006ee <MatrixAddition+0xc1>
		{
			Res[i][j] = M1[i][j] + M2[i][j] ;
  800693:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800696:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80069d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8006a0:	01 d0                	add    %edx,%eax
  8006a2:	8b 00                	mov    (%eax),%eax
  8006a4:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8006a7:	c1 e2 03             	shl    $0x3,%edx
  8006aa:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
  8006ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006b0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ba:	01 d0                	add    %edx,%eax
  8006bc:	8b 00                	mov    (%eax),%eax
  8006be:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8006c1:	c1 e2 02             	shl    $0x2,%edx
  8006c4:	01 d0                	add    %edx,%eax
  8006c6:	8b 10                	mov    (%eax),%edx
  8006c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006cb:	8d 1c 85 00 00 00 00 	lea    0x0(,%eax,4),%ebx
  8006d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006d5:	01 d8                	add    %ebx,%eax
  8006d7:	8b 00                	mov    (%eax),%eax
  8006d9:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8006dc:	c1 e3 02             	shl    $0x2,%ebx
  8006df:	01 d8                	add    %ebx,%eax
  8006e1:	8b 00                	mov    (%eax),%eax
  8006e3:	01 d0                	add    %edx,%eax
  8006e5:	99                   	cltd   
  8006e6:	89 01                	mov    %eax,(%ecx)
  8006e8:	89 51 04             	mov    %edx,0x4(%ecx)
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  8006eb:	ff 45 ec             	incl   -0x14(%ebp)
  8006ee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8006f1:	3b 45 10             	cmp    0x10(%ebp),%eax
  8006f4:	7c 9d                	jl     800693 <MatrixAddition+0x66>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  8006f6:	ff 45 f0             	incl   -0x10(%ebp)
  8006f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006fc:	3b 45 10             	cmp    0x10(%ebp),%eax
  8006ff:	7c 89                	jl     80068a <MatrixAddition+0x5d>
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = M1[i][j] + M2[i][j] ;
		}
	}
	return Res;
  800701:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  800704:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800707:	c9                   	leave  
  800708:	c3                   	ret    

00800709 <MatrixSubtraction>:

///MATRIX SUBTRACTION
int64** MatrixSubtraction(int **M1, int **M2, int NumOfElements)
{
  800709:	55                   	push   %ebp
  80070a:	89 e5                	mov    %esp,%ebp
  80070c:	53                   	push   %ebx
  80070d:	83 ec 14             	sub    $0x14,%esp
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
  800710:	8b 45 10             	mov    0x10(%ebp),%eax
  800713:	c1 e0 03             	shl    $0x3,%eax
  800716:	83 ec 0c             	sub    $0xc,%esp
  800719:	50                   	push   %eax
  80071a:	e8 fd 17 00 00       	call   801f1c <malloc>
  80071f:	83 c4 10             	add    $0x10,%esp
  800722:	89 45 e8             	mov    %eax,-0x18(%ebp)
	for (int i = 0; i < NumOfElements; ++i)
  800725:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80072c:	eb 27                	jmp    800755 <MatrixSubtraction+0x4c>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
  80072e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800731:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800738:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80073b:	8d 1c 02             	lea    (%edx,%eax,1),%ebx
  80073e:	8b 45 10             	mov    0x10(%ebp),%eax
  800741:	c1 e0 03             	shl    $0x3,%eax
  800744:	83 ec 0c             	sub    $0xc,%esp
  800747:	50                   	push   %eax
  800748:	e8 cf 17 00 00       	call   801f1c <malloc>
  80074d:	83 c4 10             	add    $0x10,%esp
  800750:	89 03                	mov    %eax,(%ebx)

///MATRIX SUBTRACTION
int64** MatrixSubtraction(int **M1, int **M2, int NumOfElements)
{
	int64 **Res = malloc(sizeof(int64) * NumOfElements) ;
	for (int i = 0; i < NumOfElements; ++i)
  800752:	ff 45 f4             	incl   -0xc(%ebp)
  800755:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800758:	3b 45 10             	cmp    0x10(%ebp),%eax
  80075b:	7c d1                	jl     80072e <MatrixSubtraction+0x25>
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  80075d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800764:	eb 71                	jmp    8007d7 <MatrixSubtraction+0xce>
	{
		for (int j = 0; j < NumOfElements; ++j)
  800766:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  80076d:	eb 5d                	jmp    8007cc <MatrixSubtraction+0xc3>
		{
			Res[i][j] = M1[i][j] - M2[i][j] ;
  80076f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800772:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800779:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80077c:	01 d0                	add    %edx,%eax
  80077e:	8b 00                	mov    (%eax),%eax
  800780:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800783:	c1 e2 03             	shl    $0x3,%edx
  800786:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
  800789:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80078c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800793:	8b 45 08             	mov    0x8(%ebp),%eax
  800796:	01 d0                	add    %edx,%eax
  800798:	8b 00                	mov    (%eax),%eax
  80079a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80079d:	c1 e2 02             	shl    $0x2,%edx
  8007a0:	01 d0                	add    %edx,%eax
  8007a2:	8b 10                	mov    (%eax),%edx
  8007a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007a7:	8d 1c 85 00 00 00 00 	lea    0x0(,%eax,4),%ebx
  8007ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007b1:	01 d8                	add    %ebx,%eax
  8007b3:	8b 00                	mov    (%eax),%eax
  8007b5:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8007b8:	c1 e3 02             	shl    $0x2,%ebx
  8007bb:	01 d8                	add    %ebx,%eax
  8007bd:	8b 00                	mov    (%eax),%eax
  8007bf:	29 c2                	sub    %eax,%edx
  8007c1:	89 d0                	mov    %edx,%eax
  8007c3:	99                   	cltd   
  8007c4:	89 01                	mov    %eax,(%ecx)
  8007c6:	89 51 04             	mov    %edx,0x4(%ecx)
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
	{
		for (int j = 0; j < NumOfElements; ++j)
  8007c9:	ff 45 ec             	incl   -0x14(%ebp)
  8007cc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8007cf:	3b 45 10             	cmp    0x10(%ebp),%eax
  8007d2:	7c 9b                	jl     80076f <MatrixSubtraction+0x66>
	for (int i = 0; i < NumOfElements; ++i)
	{
		Res[i] = malloc(sizeof(int64) * NumOfElements) ;
	}

	for (int i = 0; i < NumOfElements; ++i)
  8007d4:	ff 45 f0             	incl   -0x10(%ebp)
  8007d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007da:	3b 45 10             	cmp    0x10(%ebp),%eax
  8007dd:	7c 87                	jl     800766 <MatrixSubtraction+0x5d>
		for (int j = 0; j < NumOfElements; ++j)
		{
			Res[i][j] = M1[i][j] - M2[i][j] ;
		}
	}
	return Res;
  8007df:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8007e2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007e5:	c9                   	leave  
  8007e6:	c3                   	ret    

008007e7 <InitializeAscending>:

///Private Functions

void InitializeAscending(int **Elements, int NumOfElements)
{
  8007e7:	55                   	push   %ebp
  8007e8:	89 e5                	mov    %esp,%ebp
  8007ea:	83 ec 10             	sub    $0x10,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8007ed:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8007f4:	eb 35                	jmp    80082b <InitializeAscending+0x44>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8007f6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8007fd:	eb 21                	jmp    800820 <InitializeAscending+0x39>
		{
			(Elements)[i][j] = j ;
  8007ff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800802:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800809:	8b 45 08             	mov    0x8(%ebp),%eax
  80080c:	01 d0                	add    %edx,%eax
  80080e:	8b 00                	mov    (%eax),%eax
  800810:	8b 55 f8             	mov    -0x8(%ebp),%edx
  800813:	c1 e2 02             	shl    $0x2,%edx
  800816:	01 c2                	add    %eax,%edx
  800818:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80081b:	89 02                	mov    %eax,(%edx)
void InitializeAscending(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80081d:	ff 45 f8             	incl   -0x8(%ebp)
  800820:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800823:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800826:	7c d7                	jl     8007ff <InitializeAscending+0x18>
///Private Functions

void InitializeAscending(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800828:	ff 45 fc             	incl   -0x4(%ebp)
  80082b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80082e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800831:	7c c3                	jl     8007f6 <InitializeAscending+0xf>
		for (j = 0 ; j < NumOfElements ; j++)
		{
			(Elements)[i][j] = j ;
		}
	}
}
  800833:	90                   	nop
  800834:	c9                   	leave  
  800835:	c3                   	ret    

00800836 <InitializeIdentical>:

void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
  800836:	55                   	push   %ebp
  800837:	89 e5                	mov    %esp,%ebp
  800839:	83 ec 10             	sub    $0x10,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80083c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800843:	eb 35                	jmp    80087a <InitializeIdentical+0x44>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800845:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80084c:	eb 21                	jmp    80086f <InitializeIdentical+0x39>
		{
			(Elements)[i][j] = value ;
  80084e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800851:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800858:	8b 45 08             	mov    0x8(%ebp),%eax
  80085b:	01 d0                	add    %edx,%eax
  80085d:	8b 00                	mov    (%eax),%eax
  80085f:	8b 55 f8             	mov    -0x8(%ebp),%edx
  800862:	c1 e2 02             	shl    $0x2,%edx
  800865:	01 c2                	add    %eax,%edx
  800867:	8b 45 10             	mov    0x10(%ebp),%eax
  80086a:	89 02                	mov    %eax,(%edx)
void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80086c:	ff 45 f8             	incl   -0x8(%ebp)
  80086f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800872:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800875:	7c d7                	jl     80084e <InitializeIdentical+0x18>
}

void InitializeIdentical(int **Elements, int NumOfElements, int value)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800877:	ff 45 fc             	incl   -0x4(%ebp)
  80087a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80087d:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800880:	7c c3                	jl     800845 <InitializeIdentical+0xf>
		for (j = 0 ; j < NumOfElements ; j++)
		{
			(Elements)[i][j] = value ;
		}
	}
}
  800882:	90                   	nop
  800883:	c9                   	leave  
  800884:	c3                   	ret    

00800885 <InitializeSemiRandom>:

void InitializeSemiRandom(int **Elements, int NumOfElements)
{
  800885:	55                   	push   %ebp
  800886:	89 e5                	mov    %esp,%ebp
  800888:	53                   	push   %ebx
  800889:	83 ec 20             	sub    $0x20,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80088c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  800893:	eb 56                	jmp    8008eb <InitializeSemiRandom+0x66>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800895:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80089c:	eb 42                	jmp    8008e0 <InitializeSemiRandom+0x5b>
		{
			(Elements)[i][j] =  RAND(0, NumOfElements) ;
  80089e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8008a1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8008a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ab:	01 d0                	add    %edx,%eax
  8008ad:	8b 00                	mov    (%eax),%eax
  8008af:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008b2:	c1 e2 02             	shl    $0x2,%edx
  8008b5:	8d 0c 10             	lea    (%eax,%edx,1),%ecx
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8008b8:	0f 31                	rdtsc  
  8008ba:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8008bd:	89 55 e8             	mov    %edx,-0x18(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8008c0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8008c3:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8008c6:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8008c9:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8008cc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8008cf:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  8008d2:	ba 00 00 00 00       	mov    $0x0,%edx
  8008d7:	f7 f3                	div    %ebx
  8008d9:	89 d0                	mov    %edx,%eax
  8008db:	89 01                	mov    %eax,(%ecx)
void InitializeSemiRandom(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8008dd:	ff 45 f4             	incl   -0xc(%ebp)
  8008e0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8008e3:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8008e6:	7c b6                	jl     80089e <InitializeSemiRandom+0x19>
}

void InitializeSemiRandom(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8008e8:	ff 45 f8             	incl   -0x8(%ebp)
  8008eb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8008ee:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8008f1:	7c a2                	jl     800895 <InitializeSemiRandom+0x10>
		{
			(Elements)[i][j] =  RAND(0, NumOfElements) ;
			//	cprintf("i=%d\n",i);
		}
	}
}
  8008f3:	90                   	nop
  8008f4:	83 c4 20             	add    $0x20,%esp
  8008f7:	5b                   	pop    %ebx
  8008f8:	5d                   	pop    %ebp
  8008f9:	c3                   	ret    

008008fa <PrintElements>:

void PrintElements(int **Elements, int NumOfElements)
{
  8008fa:	55                   	push   %ebp
  8008fb:	89 e5                	mov    %esp,%ebp
  8008fd:	83 ec 18             	sub    $0x18,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800900:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800907:	eb 53                	jmp    80095c <PrintElements+0x62>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800909:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800910:	eb 2f                	jmp    800941 <PrintElements+0x47>
		{
			cprintf("%~%d, ",Elements[i][j]);
  800912:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800915:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80091c:	8b 45 08             	mov    0x8(%ebp),%eax
  80091f:	01 d0                	add    %edx,%eax
  800921:	8b 00                	mov    (%eax),%eax
  800923:	8b 55 f0             	mov    -0x10(%ebp),%edx
  800926:	c1 e2 02             	shl    $0x2,%edx
  800929:	01 d0                	add    %edx,%eax
  80092b:	8b 00                	mov    (%eax),%eax
  80092d:	83 ec 08             	sub    $0x8,%esp
  800930:	50                   	push   %eax
  800931:	68 82 3e 80 00       	push   $0x803e82
  800936:	e8 3b 04 00 00       	call   800d76 <cprintf>
  80093b:	83 c4 10             	add    $0x10,%esp
void PrintElements(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  80093e:	ff 45 f0             	incl   -0x10(%ebp)
  800941:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800944:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800947:	7c c9                	jl     800912 <PrintElements+0x18>
		{
			cprintf("%~%d, ",Elements[i][j]);
		}
		cprintf("%~\n");
  800949:	83 ec 0c             	sub    $0xc,%esp
  80094c:	68 89 3e 80 00       	push   $0x803e89
  800951:	e8 20 04 00 00       	call   800d76 <cprintf>
  800956:	83 c4 10             	add    $0x10,%esp
}

void PrintElements(int **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  800959:	ff 45 f4             	incl   -0xc(%ebp)
  80095c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80095f:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800962:	7c a5                	jl     800909 <PrintElements+0xf>
		{
			cprintf("%~%d, ",Elements[i][j]);
		}
		cprintf("%~\n");
	}
}
  800964:	90                   	nop
  800965:	c9                   	leave  
  800966:	c3                   	ret    

00800967 <PrintElements64>:

void PrintElements64(int64 **Elements, int NumOfElements)
{
  800967:	55                   	push   %ebp
  800968:	89 e5                	mov    %esp,%ebp
  80096a:	83 ec 18             	sub    $0x18,%esp
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  80096d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800974:	eb 57                	jmp    8009cd <PrintElements64+0x66>
	{
		for (j = 0 ; j < NumOfElements ; j++)
  800976:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80097d:	eb 33                	jmp    8009b2 <PrintElements64+0x4b>
		{
			cprintf("%~%lld, ",Elements[i][j]);
  80097f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800982:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800989:	8b 45 08             	mov    0x8(%ebp),%eax
  80098c:	01 d0                	add    %edx,%eax
  80098e:	8b 00                	mov    (%eax),%eax
  800990:	8b 55 f0             	mov    -0x10(%ebp),%edx
  800993:	c1 e2 03             	shl    $0x3,%edx
  800996:	01 d0                	add    %edx,%eax
  800998:	8b 50 04             	mov    0x4(%eax),%edx
  80099b:	8b 00                	mov    (%eax),%eax
  80099d:	83 ec 04             	sub    $0x4,%esp
  8009a0:	52                   	push   %edx
  8009a1:	50                   	push   %eax
  8009a2:	68 8d 3e 80 00       	push   $0x803e8d
  8009a7:	e8 ca 03 00 00       	call   800d76 <cprintf>
  8009ac:	83 c4 10             	add    $0x10,%esp
void PrintElements64(int64 **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
	{
		for (j = 0 ; j < NumOfElements ; j++)
  8009af:	ff 45 f0             	incl   -0x10(%ebp)
  8009b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009b5:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009b8:	7c c5                	jl     80097f <PrintElements64+0x18>
		{
			cprintf("%~%lld, ",Elements[i][j]);
		}
		cprintf("%~\n");
  8009ba:	83 ec 0c             	sub    $0xc,%esp
  8009bd:	68 89 3e 80 00       	push   $0x803e89
  8009c2:	e8 af 03 00 00       	call   800d76 <cprintf>
  8009c7:	83 c4 10             	add    $0x10,%esp
}

void PrintElements64(int64 **Elements, int NumOfElements)
{
	int i, j ;
	for (i = 0 ; i < NumOfElements ; i++)
  8009ca:	ff 45 f4             	incl   -0xc(%ebp)
  8009cd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8009d0:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009d3:	7c a1                	jl     800976 <PrintElements64+0xf>
		{
			cprintf("%~%lld, ",Elements[i][j]);
		}
		cprintf("%~\n");
	}
}
  8009d5:	90                   	nop
  8009d6:	c9                   	leave  
  8009d7:	c3                   	ret    

008009d8 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8009d8:	55                   	push   %ebp
  8009d9:	89 e5                	mov    %esp,%ebp
  8009db:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8009de:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e1:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8009e4:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8009e8:	83 ec 0c             	sub    $0xc,%esp
  8009eb:	50                   	push   %eax
  8009ec:	e8 86 22 00 00       	call   802c77 <sys_cputc>
  8009f1:	83 c4 10             	add    $0x10,%esp
}
  8009f4:	90                   	nop
  8009f5:	c9                   	leave  
  8009f6:	c3                   	ret    

008009f7 <getchar>:


int
getchar(void)
{
  8009f7:	55                   	push   %ebp
  8009f8:	89 e5                	mov    %esp,%ebp
  8009fa:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8009fd:	e8 14 21 00 00       	call   802b16 <sys_cgetc>
  800a02:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800a05:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800a09:	74 f2                	je     8009fd <getchar+0x6>
	return c;
  800a0b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a0e:	c9                   	leave  
  800a0f:	c3                   	ret    

00800a10 <iscons>:

int iscons(int fdnum)
{
  800a10:	55                   	push   %ebp
  800a11:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800a13:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800a18:	5d                   	pop    %ebp
  800a19:	c3                   	ret    

00800a1a <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800a1a:	55                   	push   %ebp
  800a1b:	89 e5                	mov    %esp,%ebp
  800a1d:	57                   	push   %edi
  800a1e:	56                   	push   %esi
  800a1f:	53                   	push   %ebx
  800a20:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800a26:	e8 7c 23 00 00       	call   802da7 <sys_getenvindex>
  800a2b:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800a2e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a31:	89 d0                	mov    %edx,%eax
  800a33:	c1 e0 03             	shl    $0x3,%eax
  800a36:	01 d0                	add    %edx,%eax
  800a38:	c1 e0 05             	shl    $0x5,%eax
  800a3b:	01 d0                	add    %edx,%eax
  800a3d:	c1 e0 04             	shl    $0x4,%eax
  800a40:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800a45:	a3 20 50 80 00       	mov    %eax,0x805020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800a4a:	a1 20 50 80 00       	mov    0x805020,%eax
  800a4f:	8a 40 10             	mov    0x10(%eax),%al
  800a52:	84 c0                	test   %al,%al
  800a54:	74 0d                	je     800a63 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800a56:	a1 20 50 80 00       	mov    0x805020,%eax
  800a5b:	83 c0 10             	add    $0x10,%eax
  800a5e:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800a63:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a67:	7e 0a                	jle    800a73 <libmain+0x59>
		binaryname = argv[0];
  800a69:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a6c:	8b 00                	mov    (%eax),%eax
  800a6e:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  800a73:	83 ec 08             	sub    $0x8,%esp
  800a76:	ff 75 0c             	pushl  0xc(%ebp)
  800a79:	ff 75 08             	pushl  0x8(%ebp)
  800a7c:	e8 b7 f5 ff ff       	call   800038 <_main>
  800a81:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800a84:	a1 00 50 80 00       	mov    0x805000,%eax
  800a89:	85 c0                	test   %eax,%eax
  800a8b:	0f 84 d3 01 00 00    	je     800c64 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800a91:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800a97:	bb 13 40 80 00       	mov    $0x804013,%ebx
  800a9c:	ba 0e 00 00 00       	mov    $0xe,%edx
  800aa1:	89 c7                	mov    %eax,%edi
  800aa3:	89 de                	mov    %ebx,%esi
  800aa5:	89 d1                	mov    %edx,%ecx
  800aa7:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800aa9:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800aaf:	b9 56 00 00 00       	mov    $0x56,%ecx
  800ab4:	b0 00                	mov    $0x0,%al
  800ab6:	89 d7                	mov    %edx,%edi
  800ab8:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800aba:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800ac1:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800ac4:	83 ec 08             	sub    $0x8,%esp
  800ac7:	50                   	push   %eax
  800ac8:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800ace:	50                   	push   %eax
  800acf:	e8 d3 24 00 00       	call   802fa7 <sys_utilities>
  800ad4:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800ad7:	e8 53 20 00 00       	call   802b2f <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800adc:	83 ec 0c             	sub    $0xc,%esp
  800adf:	68 b0 3e 80 00       	push   $0x803eb0
  800ae4:	e8 8d 02 00 00       	call   800d76 <cprintf>
  800ae9:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800aec:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800aef:	85 c0                	test   %eax,%eax
  800af1:	74 58                	je     800b4b <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800af3:	e8 cd 24 00 00       	call   802fc5 <sys_get_optimal_num_faults>
  800af8:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800afb:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b01:	bb 77 40 80 00       	mov    $0x804077,%ebx
  800b06:	ba 11 00 00 00       	mov    $0x11,%edx
  800b0b:	89 c7                	mov    %eax,%edi
  800b0d:	89 de                	mov    %ebx,%esi
  800b0f:	89 d1                	mov    %edx,%ecx
  800b11:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800b13:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800b16:	b9 53 00 00 00       	mov    $0x53,%ecx
  800b1b:	b0 00                	mov    $0x0,%al
  800b1d:	89 d7                	mov    %edx,%edi
  800b1f:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800b21:	83 ec 08             	sub    $0x8,%esp
  800b24:	ff 75 dc             	pushl  -0x24(%ebp)
  800b27:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b2d:	50                   	push   %eax
  800b2e:	e8 74 24 00 00       	call   802fa7 <sys_utilities>
  800b33:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800b36:	83 ec 08             	sub    $0x8,%esp
  800b39:	ff 75 dc             	pushl  -0x24(%ebp)
  800b3c:	68 d8 3e 80 00       	push   $0x803ed8
  800b41:	e8 30 02 00 00       	call   800d76 <cprintf>
  800b46:	83 c4 10             	add    $0x10,%esp
  800b49:	eb 59                	jmp    800ba4 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800b4b:	a1 20 50 80 00       	mov    0x805020,%eax
  800b50:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800b56:	a1 20 50 80 00       	mov    0x805020,%eax
  800b5b:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800b61:	83 ec 04             	sub    $0x4,%esp
  800b64:	52                   	push   %edx
  800b65:	50                   	push   %eax
  800b66:	68 fc 3e 80 00       	push   $0x803efc
  800b6b:	e8 06 02 00 00       	call   800d76 <cprintf>
  800b70:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800b73:	a1 20 50 80 00       	mov    0x805020,%eax
  800b78:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800b7e:	a1 20 50 80 00       	mov    0x805020,%eax
  800b83:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800b89:	a1 20 50 80 00       	mov    0x805020,%eax
  800b8e:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800b94:	51                   	push   %ecx
  800b95:	52                   	push   %edx
  800b96:	50                   	push   %eax
  800b97:	68 28 3f 80 00       	push   $0x803f28
  800b9c:	e8 d5 01 00 00       	call   800d76 <cprintf>
  800ba1:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800ba4:	a1 20 50 80 00       	mov    0x805020,%eax
  800ba9:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800baf:	83 ec 08             	sub    $0x8,%esp
  800bb2:	50                   	push   %eax
  800bb3:	68 85 3f 80 00       	push   $0x803f85
  800bb8:	e8 b9 01 00 00       	call   800d76 <cprintf>
  800bbd:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800bc0:	83 ec 0c             	sub    $0xc,%esp
  800bc3:	68 9e 3f 80 00       	push   $0x803f9e
  800bc8:	e8 a9 01 00 00       	call   800d76 <cprintf>
  800bcd:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800bd0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800bd7:	eb 28                	jmp    800c01 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800bd9:	a1 20 50 80 00       	mov    0x805020,%eax
  800bde:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800be1:	81 c2 74 04 00 00    	add    $0x474,%edx
  800be7:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800bea:	83 ec 04             	sub    $0x4,%esp
  800bed:	50                   	push   %eax
  800bee:	ff 75 e4             	pushl  -0x1c(%ebp)
  800bf1:	68 ba 3f 80 00       	push   $0x803fba
  800bf6:	e8 7b 01 00 00       	call   800d76 <cprintf>
  800bfb:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800bfe:	ff 45 e4             	incl   -0x1c(%ebp)
  800c01:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800c05:	7e d2                	jle    800bd9 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800c07:	83 ec 0c             	sub    $0xc,%esp
  800c0a:	68 c9 3f 80 00       	push   $0x803fc9
  800c0f:	e8 62 01 00 00       	call   800d76 <cprintf>
  800c14:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800c17:	a1 20 50 80 00       	mov    0x805020,%eax
  800c1c:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800c22:	83 ec 08             	sub    $0x8,%esp
  800c25:	50                   	push   %eax
  800c26:	68 d0 3f 80 00       	push   $0x803fd0
  800c2b:	e8 46 01 00 00       	call   800d76 <cprintf>
  800c30:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800c33:	a1 20 50 80 00       	mov    0x805020,%eax
  800c38:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800c3e:	83 ec 08             	sub    $0x8,%esp
  800c41:	50                   	push   %eax
  800c42:	68 f0 3f 80 00       	push   $0x803ff0
  800c47:	e8 2a 01 00 00       	call   800d76 <cprintf>
  800c4c:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800c4f:	83 ec 0c             	sub    $0xc,%esp
  800c52:	68 b0 3e 80 00       	push   $0x803eb0
  800c57:	e8 1a 01 00 00       	call   800d76 <cprintf>
  800c5c:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800c5f:	e8 e5 1e 00 00       	call   802b49 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800c64:	e8 1f 00 00 00       	call   800c88 <exit>
}
  800c69:	90                   	nop
  800c6a:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800c6d:	5b                   	pop    %ebx
  800c6e:	5e                   	pop    %esi
  800c6f:	5f                   	pop    %edi
  800c70:	5d                   	pop    %ebp
  800c71:	c3                   	ret    

00800c72 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800c72:	55                   	push   %ebp
  800c73:	89 e5                	mov    %esp,%ebp
  800c75:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800c78:	83 ec 0c             	sub    $0xc,%esp
  800c7b:	6a 00                	push   $0x0
  800c7d:	e8 f1 20 00 00       	call   802d73 <sys_destroy_env>
  800c82:	83 c4 10             	add    $0x10,%esp
}
  800c85:	90                   	nop
  800c86:	c9                   	leave  
  800c87:	c3                   	ret    

00800c88 <exit>:

void
exit(void)
{
  800c88:	55                   	push   %ebp
  800c89:	89 e5                	mov    %esp,%ebp
  800c8b:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800c8e:	e8 46 21 00 00       	call   802dd9 <sys_exit_env>
}
  800c93:	90                   	nop
  800c94:	c9                   	leave  
  800c95:	c3                   	ret    

00800c96 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800c96:	55                   	push   %ebp
  800c97:	89 e5                	mov    %esp,%ebp
  800c99:	53                   	push   %ebx
  800c9a:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800c9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca0:	8b 00                	mov    (%eax),%eax
  800ca2:	8d 48 01             	lea    0x1(%eax),%ecx
  800ca5:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ca8:	89 0a                	mov    %ecx,(%edx)
  800caa:	8b 55 08             	mov    0x8(%ebp),%edx
  800cad:	88 d1                	mov    %dl,%cl
  800caf:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cb2:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800cb6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb9:	8b 00                	mov    (%eax),%eax
  800cbb:	3d ff 00 00 00       	cmp    $0xff,%eax
  800cc0:	75 30                	jne    800cf2 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800cc2:	8b 15 28 51 90 00    	mov    0x905128,%edx
  800cc8:	a0 40 50 90 00       	mov    0x905040,%al
  800ccd:	0f b6 c0             	movzbl %al,%eax
  800cd0:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800cd3:	8b 09                	mov    (%ecx),%ecx
  800cd5:	89 cb                	mov    %ecx,%ebx
  800cd7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800cda:	83 c1 08             	add    $0x8,%ecx
  800cdd:	52                   	push   %edx
  800cde:	50                   	push   %eax
  800cdf:	53                   	push   %ebx
  800ce0:	51                   	push   %ecx
  800ce1:	e8 05 1e 00 00       	call   802aeb <sys_cputs>
  800ce6:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800ce9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cec:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800cf2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cf5:	8b 40 04             	mov    0x4(%eax),%eax
  800cf8:	8d 50 01             	lea    0x1(%eax),%edx
  800cfb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cfe:	89 50 04             	mov    %edx,0x4(%eax)
}
  800d01:	90                   	nop
  800d02:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800d05:	c9                   	leave  
  800d06:	c3                   	ret    

00800d07 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800d07:	55                   	push   %ebp
  800d08:	89 e5                	mov    %esp,%ebp
  800d0a:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800d10:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800d17:	00 00 00 
	b.cnt = 0;
  800d1a:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800d21:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800d24:	ff 75 0c             	pushl  0xc(%ebp)
  800d27:	ff 75 08             	pushl  0x8(%ebp)
  800d2a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d30:	50                   	push   %eax
  800d31:	68 96 0c 80 00       	push   $0x800c96
  800d36:	e8 5a 02 00 00       	call   800f95 <vprintfmt>
  800d3b:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800d3e:	8b 15 28 51 90 00    	mov    0x905128,%edx
  800d44:	a0 40 50 90 00       	mov    0x905040,%al
  800d49:	0f b6 c0             	movzbl %al,%eax
  800d4c:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800d52:	52                   	push   %edx
  800d53:	50                   	push   %eax
  800d54:	51                   	push   %ecx
  800d55:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d5b:	83 c0 08             	add    $0x8,%eax
  800d5e:	50                   	push   %eax
  800d5f:	e8 87 1d 00 00       	call   802aeb <sys_cputs>
  800d64:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800d67:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
	return b.cnt;
  800d6e:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800d74:	c9                   	leave  
  800d75:	c3                   	ret    

00800d76 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800d76:	55                   	push   %ebp
  800d77:	89 e5                	mov    %esp,%ebp
  800d79:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d7c:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	va_start(ap, fmt);
  800d83:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d86:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d89:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8c:	83 ec 08             	sub    $0x8,%esp
  800d8f:	ff 75 f4             	pushl  -0xc(%ebp)
  800d92:	50                   	push   %eax
  800d93:	e8 6f ff ff ff       	call   800d07 <vcprintf>
  800d98:	83 c4 10             	add    $0x10,%esp
  800d9b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800d9e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800da1:	c9                   	leave  
  800da2:	c3                   	ret    

00800da3 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800da3:	55                   	push   %ebp
  800da4:	89 e5                	mov    %esp,%ebp
  800da6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800da9:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800db0:	8b 45 08             	mov    0x8(%ebp),%eax
  800db3:	c1 e0 08             	shl    $0x8,%eax
  800db6:	a3 28 51 90 00       	mov    %eax,0x905128
	va_start(ap, fmt);
  800dbb:	8d 45 0c             	lea    0xc(%ebp),%eax
  800dbe:	83 c0 04             	add    $0x4,%eax
  800dc1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800dc4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dc7:	83 ec 08             	sub    $0x8,%esp
  800dca:	ff 75 f4             	pushl  -0xc(%ebp)
  800dcd:	50                   	push   %eax
  800dce:	e8 34 ff ff ff       	call   800d07 <vcprintf>
  800dd3:	83 c4 10             	add    $0x10,%esp
  800dd6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800dd9:	c7 05 28 51 90 00 00 	movl   $0x700,0x905128
  800de0:	07 00 00 

	return cnt;
  800de3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800de6:	c9                   	leave  
  800de7:	c3                   	ret    

00800de8 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800de8:	55                   	push   %ebp
  800de9:	89 e5                	mov    %esp,%ebp
  800deb:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800dee:	e8 3c 1d 00 00       	call   802b2f <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800df3:	8d 45 0c             	lea    0xc(%ebp),%eax
  800df6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800df9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfc:	83 ec 08             	sub    $0x8,%esp
  800dff:	ff 75 f4             	pushl  -0xc(%ebp)
  800e02:	50                   	push   %eax
  800e03:	e8 ff fe ff ff       	call   800d07 <vcprintf>
  800e08:	83 c4 10             	add    $0x10,%esp
  800e0b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800e0e:	e8 36 1d 00 00       	call   802b49 <sys_unlock_cons>
	return cnt;
  800e13:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e16:	c9                   	leave  
  800e17:	c3                   	ret    

00800e18 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800e18:	55                   	push   %ebp
  800e19:	89 e5                	mov    %esp,%ebp
  800e1b:	53                   	push   %ebx
  800e1c:	83 ec 14             	sub    $0x14,%esp
  800e1f:	8b 45 10             	mov    0x10(%ebp),%eax
  800e22:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e25:	8b 45 14             	mov    0x14(%ebp),%eax
  800e28:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800e2b:	8b 45 18             	mov    0x18(%ebp),%eax
  800e2e:	ba 00 00 00 00       	mov    $0x0,%edx
  800e33:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800e36:	77 55                	ja     800e8d <printnum+0x75>
  800e38:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800e3b:	72 05                	jb     800e42 <printnum+0x2a>
  800e3d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800e40:	77 4b                	ja     800e8d <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800e42:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800e45:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800e48:	8b 45 18             	mov    0x18(%ebp),%eax
  800e4b:	ba 00 00 00 00       	mov    $0x0,%edx
  800e50:	52                   	push   %edx
  800e51:	50                   	push   %eax
  800e52:	ff 75 f4             	pushl  -0xc(%ebp)
  800e55:	ff 75 f0             	pushl  -0x10(%ebp)
  800e58:	e8 23 2c 00 00       	call   803a80 <__udivdi3>
  800e5d:	83 c4 10             	add    $0x10,%esp
  800e60:	83 ec 04             	sub    $0x4,%esp
  800e63:	ff 75 20             	pushl  0x20(%ebp)
  800e66:	53                   	push   %ebx
  800e67:	ff 75 18             	pushl  0x18(%ebp)
  800e6a:	52                   	push   %edx
  800e6b:	50                   	push   %eax
  800e6c:	ff 75 0c             	pushl  0xc(%ebp)
  800e6f:	ff 75 08             	pushl  0x8(%ebp)
  800e72:	e8 a1 ff ff ff       	call   800e18 <printnum>
  800e77:	83 c4 20             	add    $0x20,%esp
  800e7a:	eb 1a                	jmp    800e96 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800e7c:	83 ec 08             	sub    $0x8,%esp
  800e7f:	ff 75 0c             	pushl  0xc(%ebp)
  800e82:	ff 75 20             	pushl  0x20(%ebp)
  800e85:	8b 45 08             	mov    0x8(%ebp),%eax
  800e88:	ff d0                	call   *%eax
  800e8a:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800e8d:	ff 4d 1c             	decl   0x1c(%ebp)
  800e90:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800e94:	7f e6                	jg     800e7c <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800e96:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800e99:	bb 00 00 00 00       	mov    $0x0,%ebx
  800e9e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ea1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ea4:	53                   	push   %ebx
  800ea5:	51                   	push   %ecx
  800ea6:	52                   	push   %edx
  800ea7:	50                   	push   %eax
  800ea8:	e8 e3 2c 00 00       	call   803b90 <__umoddi3>
  800ead:	83 c4 10             	add    $0x10,%esp
  800eb0:	05 f4 42 80 00       	add    $0x8042f4,%eax
  800eb5:	8a 00                	mov    (%eax),%al
  800eb7:	0f be c0             	movsbl %al,%eax
  800eba:	83 ec 08             	sub    $0x8,%esp
  800ebd:	ff 75 0c             	pushl  0xc(%ebp)
  800ec0:	50                   	push   %eax
  800ec1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec4:	ff d0                	call   *%eax
  800ec6:	83 c4 10             	add    $0x10,%esp
}
  800ec9:	90                   	nop
  800eca:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ecd:	c9                   	leave  
  800ece:	c3                   	ret    

00800ecf <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800ecf:	55                   	push   %ebp
  800ed0:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800ed2:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800ed6:	7e 1c                	jle    800ef4 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800ed8:	8b 45 08             	mov    0x8(%ebp),%eax
  800edb:	8b 00                	mov    (%eax),%eax
  800edd:	8d 50 08             	lea    0x8(%eax),%edx
  800ee0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee3:	89 10                	mov    %edx,(%eax)
  800ee5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee8:	8b 00                	mov    (%eax),%eax
  800eea:	83 e8 08             	sub    $0x8,%eax
  800eed:	8b 50 04             	mov    0x4(%eax),%edx
  800ef0:	8b 00                	mov    (%eax),%eax
  800ef2:	eb 40                	jmp    800f34 <getuint+0x65>
	else if (lflag)
  800ef4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ef8:	74 1e                	je     800f18 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800efa:	8b 45 08             	mov    0x8(%ebp),%eax
  800efd:	8b 00                	mov    (%eax),%eax
  800eff:	8d 50 04             	lea    0x4(%eax),%edx
  800f02:	8b 45 08             	mov    0x8(%ebp),%eax
  800f05:	89 10                	mov    %edx,(%eax)
  800f07:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0a:	8b 00                	mov    (%eax),%eax
  800f0c:	83 e8 04             	sub    $0x4,%eax
  800f0f:	8b 00                	mov    (%eax),%eax
  800f11:	ba 00 00 00 00       	mov    $0x0,%edx
  800f16:	eb 1c                	jmp    800f34 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800f18:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1b:	8b 00                	mov    (%eax),%eax
  800f1d:	8d 50 04             	lea    0x4(%eax),%edx
  800f20:	8b 45 08             	mov    0x8(%ebp),%eax
  800f23:	89 10                	mov    %edx,(%eax)
  800f25:	8b 45 08             	mov    0x8(%ebp),%eax
  800f28:	8b 00                	mov    (%eax),%eax
  800f2a:	83 e8 04             	sub    $0x4,%eax
  800f2d:	8b 00                	mov    (%eax),%eax
  800f2f:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800f34:	5d                   	pop    %ebp
  800f35:	c3                   	ret    

00800f36 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800f36:	55                   	push   %ebp
  800f37:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800f39:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800f3d:	7e 1c                	jle    800f5b <getint+0x25>
		return va_arg(*ap, long long);
  800f3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f42:	8b 00                	mov    (%eax),%eax
  800f44:	8d 50 08             	lea    0x8(%eax),%edx
  800f47:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4a:	89 10                	mov    %edx,(%eax)
  800f4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4f:	8b 00                	mov    (%eax),%eax
  800f51:	83 e8 08             	sub    $0x8,%eax
  800f54:	8b 50 04             	mov    0x4(%eax),%edx
  800f57:	8b 00                	mov    (%eax),%eax
  800f59:	eb 38                	jmp    800f93 <getint+0x5d>
	else if (lflag)
  800f5b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f5f:	74 1a                	je     800f7b <getint+0x45>
		return va_arg(*ap, long);
  800f61:	8b 45 08             	mov    0x8(%ebp),%eax
  800f64:	8b 00                	mov    (%eax),%eax
  800f66:	8d 50 04             	lea    0x4(%eax),%edx
  800f69:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6c:	89 10                	mov    %edx,(%eax)
  800f6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f71:	8b 00                	mov    (%eax),%eax
  800f73:	83 e8 04             	sub    $0x4,%eax
  800f76:	8b 00                	mov    (%eax),%eax
  800f78:	99                   	cltd   
  800f79:	eb 18                	jmp    800f93 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800f7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7e:	8b 00                	mov    (%eax),%eax
  800f80:	8d 50 04             	lea    0x4(%eax),%edx
  800f83:	8b 45 08             	mov    0x8(%ebp),%eax
  800f86:	89 10                	mov    %edx,(%eax)
  800f88:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8b:	8b 00                	mov    (%eax),%eax
  800f8d:	83 e8 04             	sub    $0x4,%eax
  800f90:	8b 00                	mov    (%eax),%eax
  800f92:	99                   	cltd   
}
  800f93:	5d                   	pop    %ebp
  800f94:	c3                   	ret    

00800f95 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800f95:	55                   	push   %ebp
  800f96:	89 e5                	mov    %esp,%ebp
  800f98:	56                   	push   %esi
  800f99:	53                   	push   %ebx
  800f9a:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800f9d:	eb 17                	jmp    800fb6 <vprintfmt+0x21>
			if (ch == '\0')
  800f9f:	85 db                	test   %ebx,%ebx
  800fa1:	0f 84 c1 03 00 00    	je     801368 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800fa7:	83 ec 08             	sub    $0x8,%esp
  800faa:	ff 75 0c             	pushl  0xc(%ebp)
  800fad:	53                   	push   %ebx
  800fae:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb1:	ff d0                	call   *%eax
  800fb3:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800fb6:	8b 45 10             	mov    0x10(%ebp),%eax
  800fb9:	8d 50 01             	lea    0x1(%eax),%edx
  800fbc:	89 55 10             	mov    %edx,0x10(%ebp)
  800fbf:	8a 00                	mov    (%eax),%al
  800fc1:	0f b6 d8             	movzbl %al,%ebx
  800fc4:	83 fb 25             	cmp    $0x25,%ebx
  800fc7:	75 d6                	jne    800f9f <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800fc9:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800fcd:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800fd4:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800fdb:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800fe2:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800fe9:	8b 45 10             	mov    0x10(%ebp),%eax
  800fec:	8d 50 01             	lea    0x1(%eax),%edx
  800fef:	89 55 10             	mov    %edx,0x10(%ebp)
  800ff2:	8a 00                	mov    (%eax),%al
  800ff4:	0f b6 d8             	movzbl %al,%ebx
  800ff7:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800ffa:	83 f8 5b             	cmp    $0x5b,%eax
  800ffd:	0f 87 3d 03 00 00    	ja     801340 <vprintfmt+0x3ab>
  801003:	8b 04 85 18 43 80 00 	mov    0x804318(,%eax,4),%eax
  80100a:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80100c:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  801010:	eb d7                	jmp    800fe9 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  801012:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  801016:	eb d1                	jmp    800fe9 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  801018:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80101f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801022:	89 d0                	mov    %edx,%eax
  801024:	c1 e0 02             	shl    $0x2,%eax
  801027:	01 d0                	add    %edx,%eax
  801029:	01 c0                	add    %eax,%eax
  80102b:	01 d8                	add    %ebx,%eax
  80102d:	83 e8 30             	sub    $0x30,%eax
  801030:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  801033:	8b 45 10             	mov    0x10(%ebp),%eax
  801036:	8a 00                	mov    (%eax),%al
  801038:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80103b:	83 fb 2f             	cmp    $0x2f,%ebx
  80103e:	7e 3e                	jle    80107e <vprintfmt+0xe9>
  801040:	83 fb 39             	cmp    $0x39,%ebx
  801043:	7f 39                	jg     80107e <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  801045:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  801048:	eb d5                	jmp    80101f <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80104a:	8b 45 14             	mov    0x14(%ebp),%eax
  80104d:	83 c0 04             	add    $0x4,%eax
  801050:	89 45 14             	mov    %eax,0x14(%ebp)
  801053:	8b 45 14             	mov    0x14(%ebp),%eax
  801056:	83 e8 04             	sub    $0x4,%eax
  801059:	8b 00                	mov    (%eax),%eax
  80105b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80105e:	eb 1f                	jmp    80107f <vprintfmt+0xea>

		case '.':
			if (width < 0)
  801060:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801064:	79 83                	jns    800fe9 <vprintfmt+0x54>
				width = 0;
  801066:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80106d:	e9 77 ff ff ff       	jmp    800fe9 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  801072:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  801079:	e9 6b ff ff ff       	jmp    800fe9 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80107e:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80107f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801083:	0f 89 60 ff ff ff    	jns    800fe9 <vprintfmt+0x54>
				width = precision, precision = -1;
  801089:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80108c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80108f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  801096:	e9 4e ff ff ff       	jmp    800fe9 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80109b:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80109e:	e9 46 ff ff ff       	jmp    800fe9 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8010a3:	8b 45 14             	mov    0x14(%ebp),%eax
  8010a6:	83 c0 04             	add    $0x4,%eax
  8010a9:	89 45 14             	mov    %eax,0x14(%ebp)
  8010ac:	8b 45 14             	mov    0x14(%ebp),%eax
  8010af:	83 e8 04             	sub    $0x4,%eax
  8010b2:	8b 00                	mov    (%eax),%eax
  8010b4:	83 ec 08             	sub    $0x8,%esp
  8010b7:	ff 75 0c             	pushl  0xc(%ebp)
  8010ba:	50                   	push   %eax
  8010bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8010be:	ff d0                	call   *%eax
  8010c0:	83 c4 10             	add    $0x10,%esp
			break;
  8010c3:	e9 9b 02 00 00       	jmp    801363 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8010c8:	8b 45 14             	mov    0x14(%ebp),%eax
  8010cb:	83 c0 04             	add    $0x4,%eax
  8010ce:	89 45 14             	mov    %eax,0x14(%ebp)
  8010d1:	8b 45 14             	mov    0x14(%ebp),%eax
  8010d4:	83 e8 04             	sub    $0x4,%eax
  8010d7:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8010d9:	85 db                	test   %ebx,%ebx
  8010db:	79 02                	jns    8010df <vprintfmt+0x14a>
				err = -err;
  8010dd:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8010df:	83 fb 64             	cmp    $0x64,%ebx
  8010e2:	7f 0b                	jg     8010ef <vprintfmt+0x15a>
  8010e4:	8b 34 9d 60 41 80 00 	mov    0x804160(,%ebx,4),%esi
  8010eb:	85 f6                	test   %esi,%esi
  8010ed:	75 19                	jne    801108 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8010ef:	53                   	push   %ebx
  8010f0:	68 05 43 80 00       	push   $0x804305
  8010f5:	ff 75 0c             	pushl  0xc(%ebp)
  8010f8:	ff 75 08             	pushl  0x8(%ebp)
  8010fb:	e8 70 02 00 00       	call   801370 <printfmt>
  801100:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801103:	e9 5b 02 00 00       	jmp    801363 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801108:	56                   	push   %esi
  801109:	68 0e 43 80 00       	push   $0x80430e
  80110e:	ff 75 0c             	pushl  0xc(%ebp)
  801111:	ff 75 08             	pushl  0x8(%ebp)
  801114:	e8 57 02 00 00       	call   801370 <printfmt>
  801119:	83 c4 10             	add    $0x10,%esp
			break;
  80111c:	e9 42 02 00 00       	jmp    801363 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801121:	8b 45 14             	mov    0x14(%ebp),%eax
  801124:	83 c0 04             	add    $0x4,%eax
  801127:	89 45 14             	mov    %eax,0x14(%ebp)
  80112a:	8b 45 14             	mov    0x14(%ebp),%eax
  80112d:	83 e8 04             	sub    $0x4,%eax
  801130:	8b 30                	mov    (%eax),%esi
  801132:	85 f6                	test   %esi,%esi
  801134:	75 05                	jne    80113b <vprintfmt+0x1a6>
				p = "(null)";
  801136:	be 11 43 80 00       	mov    $0x804311,%esi
			if (width > 0 && padc != '-')
  80113b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80113f:	7e 6d                	jle    8011ae <vprintfmt+0x219>
  801141:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801145:	74 67                	je     8011ae <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801147:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80114a:	83 ec 08             	sub    $0x8,%esp
  80114d:	50                   	push   %eax
  80114e:	56                   	push   %esi
  80114f:	e8 26 05 00 00       	call   80167a <strnlen>
  801154:	83 c4 10             	add    $0x10,%esp
  801157:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80115a:	eb 16                	jmp    801172 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80115c:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801160:	83 ec 08             	sub    $0x8,%esp
  801163:	ff 75 0c             	pushl  0xc(%ebp)
  801166:	50                   	push   %eax
  801167:	8b 45 08             	mov    0x8(%ebp),%eax
  80116a:	ff d0                	call   *%eax
  80116c:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80116f:	ff 4d e4             	decl   -0x1c(%ebp)
  801172:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801176:	7f e4                	jg     80115c <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801178:	eb 34                	jmp    8011ae <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80117a:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80117e:	74 1c                	je     80119c <vprintfmt+0x207>
  801180:	83 fb 1f             	cmp    $0x1f,%ebx
  801183:	7e 05                	jle    80118a <vprintfmt+0x1f5>
  801185:	83 fb 7e             	cmp    $0x7e,%ebx
  801188:	7e 12                	jle    80119c <vprintfmt+0x207>
					putch('?', putdat);
  80118a:	83 ec 08             	sub    $0x8,%esp
  80118d:	ff 75 0c             	pushl  0xc(%ebp)
  801190:	6a 3f                	push   $0x3f
  801192:	8b 45 08             	mov    0x8(%ebp),%eax
  801195:	ff d0                	call   *%eax
  801197:	83 c4 10             	add    $0x10,%esp
  80119a:	eb 0f                	jmp    8011ab <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80119c:	83 ec 08             	sub    $0x8,%esp
  80119f:	ff 75 0c             	pushl  0xc(%ebp)
  8011a2:	53                   	push   %ebx
  8011a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a6:	ff d0                	call   *%eax
  8011a8:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8011ab:	ff 4d e4             	decl   -0x1c(%ebp)
  8011ae:	89 f0                	mov    %esi,%eax
  8011b0:	8d 70 01             	lea    0x1(%eax),%esi
  8011b3:	8a 00                	mov    (%eax),%al
  8011b5:	0f be d8             	movsbl %al,%ebx
  8011b8:	85 db                	test   %ebx,%ebx
  8011ba:	74 24                	je     8011e0 <vprintfmt+0x24b>
  8011bc:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8011c0:	78 b8                	js     80117a <vprintfmt+0x1e5>
  8011c2:	ff 4d e0             	decl   -0x20(%ebp)
  8011c5:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8011c9:	79 af                	jns    80117a <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8011cb:	eb 13                	jmp    8011e0 <vprintfmt+0x24b>
				putch(' ', putdat);
  8011cd:	83 ec 08             	sub    $0x8,%esp
  8011d0:	ff 75 0c             	pushl  0xc(%ebp)
  8011d3:	6a 20                	push   $0x20
  8011d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d8:	ff d0                	call   *%eax
  8011da:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8011dd:	ff 4d e4             	decl   -0x1c(%ebp)
  8011e0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8011e4:	7f e7                	jg     8011cd <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8011e6:	e9 78 01 00 00       	jmp    801363 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8011eb:	83 ec 08             	sub    $0x8,%esp
  8011ee:	ff 75 e8             	pushl  -0x18(%ebp)
  8011f1:	8d 45 14             	lea    0x14(%ebp),%eax
  8011f4:	50                   	push   %eax
  8011f5:	e8 3c fd ff ff       	call   800f36 <getint>
  8011fa:	83 c4 10             	add    $0x10,%esp
  8011fd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801200:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801203:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801206:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801209:	85 d2                	test   %edx,%edx
  80120b:	79 23                	jns    801230 <vprintfmt+0x29b>
				putch('-', putdat);
  80120d:	83 ec 08             	sub    $0x8,%esp
  801210:	ff 75 0c             	pushl  0xc(%ebp)
  801213:	6a 2d                	push   $0x2d
  801215:	8b 45 08             	mov    0x8(%ebp),%eax
  801218:	ff d0                	call   *%eax
  80121a:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80121d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801220:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801223:	f7 d8                	neg    %eax
  801225:	83 d2 00             	adc    $0x0,%edx
  801228:	f7 da                	neg    %edx
  80122a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80122d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801230:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801237:	e9 bc 00 00 00       	jmp    8012f8 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80123c:	83 ec 08             	sub    $0x8,%esp
  80123f:	ff 75 e8             	pushl  -0x18(%ebp)
  801242:	8d 45 14             	lea    0x14(%ebp),%eax
  801245:	50                   	push   %eax
  801246:	e8 84 fc ff ff       	call   800ecf <getuint>
  80124b:	83 c4 10             	add    $0x10,%esp
  80124e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801251:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801254:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80125b:	e9 98 00 00 00       	jmp    8012f8 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801260:	83 ec 08             	sub    $0x8,%esp
  801263:	ff 75 0c             	pushl  0xc(%ebp)
  801266:	6a 58                	push   $0x58
  801268:	8b 45 08             	mov    0x8(%ebp),%eax
  80126b:	ff d0                	call   *%eax
  80126d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801270:	83 ec 08             	sub    $0x8,%esp
  801273:	ff 75 0c             	pushl  0xc(%ebp)
  801276:	6a 58                	push   $0x58
  801278:	8b 45 08             	mov    0x8(%ebp),%eax
  80127b:	ff d0                	call   *%eax
  80127d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801280:	83 ec 08             	sub    $0x8,%esp
  801283:	ff 75 0c             	pushl  0xc(%ebp)
  801286:	6a 58                	push   $0x58
  801288:	8b 45 08             	mov    0x8(%ebp),%eax
  80128b:	ff d0                	call   *%eax
  80128d:	83 c4 10             	add    $0x10,%esp
			break;
  801290:	e9 ce 00 00 00       	jmp    801363 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801295:	83 ec 08             	sub    $0x8,%esp
  801298:	ff 75 0c             	pushl  0xc(%ebp)
  80129b:	6a 30                	push   $0x30
  80129d:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a0:	ff d0                	call   *%eax
  8012a2:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8012a5:	83 ec 08             	sub    $0x8,%esp
  8012a8:	ff 75 0c             	pushl  0xc(%ebp)
  8012ab:	6a 78                	push   $0x78
  8012ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b0:	ff d0                	call   *%eax
  8012b2:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8012b5:	8b 45 14             	mov    0x14(%ebp),%eax
  8012b8:	83 c0 04             	add    $0x4,%eax
  8012bb:	89 45 14             	mov    %eax,0x14(%ebp)
  8012be:	8b 45 14             	mov    0x14(%ebp),%eax
  8012c1:	83 e8 04             	sub    $0x4,%eax
  8012c4:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8012c6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012c9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8012d0:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8012d7:	eb 1f                	jmp    8012f8 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8012d9:	83 ec 08             	sub    $0x8,%esp
  8012dc:	ff 75 e8             	pushl  -0x18(%ebp)
  8012df:	8d 45 14             	lea    0x14(%ebp),%eax
  8012e2:	50                   	push   %eax
  8012e3:	e8 e7 fb ff ff       	call   800ecf <getuint>
  8012e8:	83 c4 10             	add    $0x10,%esp
  8012eb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012ee:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8012f1:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8012f8:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8012fc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8012ff:	83 ec 04             	sub    $0x4,%esp
  801302:	52                   	push   %edx
  801303:	ff 75 e4             	pushl  -0x1c(%ebp)
  801306:	50                   	push   %eax
  801307:	ff 75 f4             	pushl  -0xc(%ebp)
  80130a:	ff 75 f0             	pushl  -0x10(%ebp)
  80130d:	ff 75 0c             	pushl  0xc(%ebp)
  801310:	ff 75 08             	pushl  0x8(%ebp)
  801313:	e8 00 fb ff ff       	call   800e18 <printnum>
  801318:	83 c4 20             	add    $0x20,%esp
			break;
  80131b:	eb 46                	jmp    801363 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80131d:	83 ec 08             	sub    $0x8,%esp
  801320:	ff 75 0c             	pushl  0xc(%ebp)
  801323:	53                   	push   %ebx
  801324:	8b 45 08             	mov    0x8(%ebp),%eax
  801327:	ff d0                	call   *%eax
  801329:	83 c4 10             	add    $0x10,%esp
			break;
  80132c:	eb 35                	jmp    801363 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80132e:	c6 05 40 50 90 00 00 	movb   $0x0,0x905040
			break;
  801335:	eb 2c                	jmp    801363 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801337:	c6 05 40 50 90 00 01 	movb   $0x1,0x905040
			break;
  80133e:	eb 23                	jmp    801363 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801340:	83 ec 08             	sub    $0x8,%esp
  801343:	ff 75 0c             	pushl  0xc(%ebp)
  801346:	6a 25                	push   $0x25
  801348:	8b 45 08             	mov    0x8(%ebp),%eax
  80134b:	ff d0                	call   *%eax
  80134d:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801350:	ff 4d 10             	decl   0x10(%ebp)
  801353:	eb 03                	jmp    801358 <vprintfmt+0x3c3>
  801355:	ff 4d 10             	decl   0x10(%ebp)
  801358:	8b 45 10             	mov    0x10(%ebp),%eax
  80135b:	48                   	dec    %eax
  80135c:	8a 00                	mov    (%eax),%al
  80135e:	3c 25                	cmp    $0x25,%al
  801360:	75 f3                	jne    801355 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801362:	90                   	nop
		}
	}
  801363:	e9 35 fc ff ff       	jmp    800f9d <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801368:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801369:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80136c:	5b                   	pop    %ebx
  80136d:	5e                   	pop    %esi
  80136e:	5d                   	pop    %ebp
  80136f:	c3                   	ret    

00801370 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801370:	55                   	push   %ebp
  801371:	89 e5                	mov    %esp,%ebp
  801373:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801376:	8d 45 10             	lea    0x10(%ebp),%eax
  801379:	83 c0 04             	add    $0x4,%eax
  80137c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80137f:	8b 45 10             	mov    0x10(%ebp),%eax
  801382:	ff 75 f4             	pushl  -0xc(%ebp)
  801385:	50                   	push   %eax
  801386:	ff 75 0c             	pushl  0xc(%ebp)
  801389:	ff 75 08             	pushl  0x8(%ebp)
  80138c:	e8 04 fc ff ff       	call   800f95 <vprintfmt>
  801391:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801394:	90                   	nop
  801395:	c9                   	leave  
  801396:	c3                   	ret    

00801397 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801397:	55                   	push   %ebp
  801398:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80139a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80139d:	8b 40 08             	mov    0x8(%eax),%eax
  8013a0:	8d 50 01             	lea    0x1(%eax),%edx
  8013a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a6:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8013a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ac:	8b 10                	mov    (%eax),%edx
  8013ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b1:	8b 40 04             	mov    0x4(%eax),%eax
  8013b4:	39 c2                	cmp    %eax,%edx
  8013b6:	73 12                	jae    8013ca <sprintputch+0x33>
		*b->buf++ = ch;
  8013b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013bb:	8b 00                	mov    (%eax),%eax
  8013bd:	8d 48 01             	lea    0x1(%eax),%ecx
  8013c0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013c3:	89 0a                	mov    %ecx,(%edx)
  8013c5:	8b 55 08             	mov    0x8(%ebp),%edx
  8013c8:	88 10                	mov    %dl,(%eax)
}
  8013ca:	90                   	nop
  8013cb:	5d                   	pop    %ebp
  8013cc:	c3                   	ret    

008013cd <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8013cd:	55                   	push   %ebp
  8013ce:	89 e5                	mov    %esp,%ebp
  8013d0:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8013d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d6:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8013d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013dc:	8d 50 ff             	lea    -0x1(%eax),%edx
  8013df:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e2:	01 d0                	add    %edx,%eax
  8013e4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8013e7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8013ee:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013f2:	74 06                	je     8013fa <vsnprintf+0x2d>
  8013f4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013f8:	7f 07                	jg     801401 <vsnprintf+0x34>
		return -E_INVAL;
  8013fa:	b8 03 00 00 00       	mov    $0x3,%eax
  8013ff:	eb 20                	jmp    801421 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801401:	ff 75 14             	pushl  0x14(%ebp)
  801404:	ff 75 10             	pushl  0x10(%ebp)
  801407:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80140a:	50                   	push   %eax
  80140b:	68 97 13 80 00       	push   $0x801397
  801410:	e8 80 fb ff ff       	call   800f95 <vprintfmt>
  801415:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801418:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80141b:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80141e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801421:	c9                   	leave  
  801422:	c3                   	ret    

00801423 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801423:	55                   	push   %ebp
  801424:	89 e5                	mov    %esp,%ebp
  801426:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801429:	8d 45 10             	lea    0x10(%ebp),%eax
  80142c:	83 c0 04             	add    $0x4,%eax
  80142f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801432:	8b 45 10             	mov    0x10(%ebp),%eax
  801435:	ff 75 f4             	pushl  -0xc(%ebp)
  801438:	50                   	push   %eax
  801439:	ff 75 0c             	pushl  0xc(%ebp)
  80143c:	ff 75 08             	pushl  0x8(%ebp)
  80143f:	e8 89 ff ff ff       	call   8013cd <vsnprintf>
  801444:	83 c4 10             	add    $0x10,%esp
  801447:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80144a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80144d:	c9                   	leave  
  80144e:	c3                   	ret    

0080144f <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  80144f:	55                   	push   %ebp
  801450:	89 e5                	mov    %esp,%ebp
  801452:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  801455:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801459:	74 13                	je     80146e <readline+0x1f>
		cprintf("%s", prompt);
  80145b:	83 ec 08             	sub    $0x8,%esp
  80145e:	ff 75 08             	pushl  0x8(%ebp)
  801461:	68 88 44 80 00       	push   $0x804488
  801466:	e8 0b f9 ff ff       	call   800d76 <cprintf>
  80146b:	83 c4 10             	add    $0x10,%esp

	i = 0;
  80146e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  801475:	83 ec 0c             	sub    $0xc,%esp
  801478:	6a 00                	push   $0x0
  80147a:	e8 91 f5 ff ff       	call   800a10 <iscons>
  80147f:	83 c4 10             	add    $0x10,%esp
  801482:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  801485:	e8 6d f5 ff ff       	call   8009f7 <getchar>
  80148a:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  80148d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801491:	79 22                	jns    8014b5 <readline+0x66>
			if (c != -E_EOF)
  801493:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801497:	0f 84 ad 00 00 00    	je     80154a <readline+0xfb>
				cprintf("read error: %e\n", c);
  80149d:	83 ec 08             	sub    $0x8,%esp
  8014a0:	ff 75 ec             	pushl  -0x14(%ebp)
  8014a3:	68 8b 44 80 00       	push   $0x80448b
  8014a8:	e8 c9 f8 ff ff       	call   800d76 <cprintf>
  8014ad:	83 c4 10             	add    $0x10,%esp
			break;
  8014b0:	e9 95 00 00 00       	jmp    80154a <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  8014b5:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  8014b9:	7e 34                	jle    8014ef <readline+0xa0>
  8014bb:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8014c2:	7f 2b                	jg     8014ef <readline+0xa0>
			if (echoing)
  8014c4:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8014c8:	74 0e                	je     8014d8 <readline+0x89>
				cputchar(c);
  8014ca:	83 ec 0c             	sub    $0xc,%esp
  8014cd:	ff 75 ec             	pushl  -0x14(%ebp)
  8014d0:	e8 03 f5 ff ff       	call   8009d8 <cputchar>
  8014d5:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  8014d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014db:	8d 50 01             	lea    0x1(%eax),%edx
  8014de:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8014e1:	89 c2                	mov    %eax,%edx
  8014e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e6:	01 d0                	add    %edx,%eax
  8014e8:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8014eb:	88 10                	mov    %dl,(%eax)
  8014ed:	eb 56                	jmp    801545 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  8014ef:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8014f3:	75 1f                	jne    801514 <readline+0xc5>
  8014f5:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8014f9:	7e 19                	jle    801514 <readline+0xc5>
			if (echoing)
  8014fb:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8014ff:	74 0e                	je     80150f <readline+0xc0>
				cputchar(c);
  801501:	83 ec 0c             	sub    $0xc,%esp
  801504:	ff 75 ec             	pushl  -0x14(%ebp)
  801507:	e8 cc f4 ff ff       	call   8009d8 <cputchar>
  80150c:	83 c4 10             	add    $0x10,%esp

			i--;
  80150f:	ff 4d f4             	decl   -0xc(%ebp)
  801512:	eb 31                	jmp    801545 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  801514:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  801518:	74 0a                	je     801524 <readline+0xd5>
  80151a:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  80151e:	0f 85 61 ff ff ff    	jne    801485 <readline+0x36>
			if (echoing)
  801524:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801528:	74 0e                	je     801538 <readline+0xe9>
				cputchar(c);
  80152a:	83 ec 0c             	sub    $0xc,%esp
  80152d:	ff 75 ec             	pushl  -0x14(%ebp)
  801530:	e8 a3 f4 ff ff       	call   8009d8 <cputchar>
  801535:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  801538:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80153b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80153e:	01 d0                	add    %edx,%eax
  801540:	c6 00 00             	movb   $0x0,(%eax)
			break;
  801543:	eb 06                	jmp    80154b <readline+0xfc>
		}
	}
  801545:	e9 3b ff ff ff       	jmp    801485 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  80154a:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  80154b:	90                   	nop
  80154c:	c9                   	leave  
  80154d:	c3                   	ret    

0080154e <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  80154e:	55                   	push   %ebp
  80154f:	89 e5                	mov    %esp,%ebp
  801551:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  801554:	e8 d6 15 00 00       	call   802b2f <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  801559:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80155d:	74 13                	je     801572 <atomic_readline+0x24>
			cprintf("%s", prompt);
  80155f:	83 ec 08             	sub    $0x8,%esp
  801562:	ff 75 08             	pushl  0x8(%ebp)
  801565:	68 88 44 80 00       	push   $0x804488
  80156a:	e8 07 f8 ff ff       	call   800d76 <cprintf>
  80156f:	83 c4 10             	add    $0x10,%esp

		i = 0;
  801572:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  801579:	83 ec 0c             	sub    $0xc,%esp
  80157c:	6a 00                	push   $0x0
  80157e:	e8 8d f4 ff ff       	call   800a10 <iscons>
  801583:	83 c4 10             	add    $0x10,%esp
  801586:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  801589:	e8 69 f4 ff ff       	call   8009f7 <getchar>
  80158e:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  801591:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801595:	79 22                	jns    8015b9 <atomic_readline+0x6b>
				if (c != -E_EOF)
  801597:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  80159b:	0f 84 ad 00 00 00    	je     80164e <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  8015a1:	83 ec 08             	sub    $0x8,%esp
  8015a4:	ff 75 ec             	pushl  -0x14(%ebp)
  8015a7:	68 8b 44 80 00       	push   $0x80448b
  8015ac:	e8 c5 f7 ff ff       	call   800d76 <cprintf>
  8015b1:	83 c4 10             	add    $0x10,%esp
				break;
  8015b4:	e9 95 00 00 00       	jmp    80164e <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  8015b9:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  8015bd:	7e 34                	jle    8015f3 <atomic_readline+0xa5>
  8015bf:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8015c6:	7f 2b                	jg     8015f3 <atomic_readline+0xa5>
				if (echoing)
  8015c8:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8015cc:	74 0e                	je     8015dc <atomic_readline+0x8e>
					cputchar(c);
  8015ce:	83 ec 0c             	sub    $0xc,%esp
  8015d1:	ff 75 ec             	pushl  -0x14(%ebp)
  8015d4:	e8 ff f3 ff ff       	call   8009d8 <cputchar>
  8015d9:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  8015dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8015df:	8d 50 01             	lea    0x1(%eax),%edx
  8015e2:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8015e5:	89 c2                	mov    %eax,%edx
  8015e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ea:	01 d0                	add    %edx,%eax
  8015ec:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8015ef:	88 10                	mov    %dl,(%eax)
  8015f1:	eb 56                	jmp    801649 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  8015f3:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8015f7:	75 1f                	jne    801618 <atomic_readline+0xca>
  8015f9:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8015fd:	7e 19                	jle    801618 <atomic_readline+0xca>
				if (echoing)
  8015ff:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801603:	74 0e                	je     801613 <atomic_readline+0xc5>
					cputchar(c);
  801605:	83 ec 0c             	sub    $0xc,%esp
  801608:	ff 75 ec             	pushl  -0x14(%ebp)
  80160b:	e8 c8 f3 ff ff       	call   8009d8 <cputchar>
  801610:	83 c4 10             	add    $0x10,%esp
				i--;
  801613:	ff 4d f4             	decl   -0xc(%ebp)
  801616:	eb 31                	jmp    801649 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  801618:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  80161c:	74 0a                	je     801628 <atomic_readline+0xda>
  80161e:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  801622:	0f 85 61 ff ff ff    	jne    801589 <atomic_readline+0x3b>
				if (echoing)
  801628:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80162c:	74 0e                	je     80163c <atomic_readline+0xee>
					cputchar(c);
  80162e:	83 ec 0c             	sub    $0xc,%esp
  801631:	ff 75 ec             	pushl  -0x14(%ebp)
  801634:	e8 9f f3 ff ff       	call   8009d8 <cputchar>
  801639:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  80163c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80163f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801642:	01 d0                	add    %edx,%eax
  801644:	c6 00 00             	movb   $0x0,(%eax)
				break;
  801647:	eb 06                	jmp    80164f <atomic_readline+0x101>
			}
		}
  801649:	e9 3b ff ff ff       	jmp    801589 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  80164e:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  80164f:	e8 f5 14 00 00       	call   802b49 <sys_unlock_cons>
}
  801654:	90                   	nop
  801655:	c9                   	leave  
  801656:	c3                   	ret    

00801657 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801657:	55                   	push   %ebp
  801658:	89 e5                	mov    %esp,%ebp
  80165a:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80165d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801664:	eb 06                	jmp    80166c <strlen+0x15>
		n++;
  801666:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801669:	ff 45 08             	incl   0x8(%ebp)
  80166c:	8b 45 08             	mov    0x8(%ebp),%eax
  80166f:	8a 00                	mov    (%eax),%al
  801671:	84 c0                	test   %al,%al
  801673:	75 f1                	jne    801666 <strlen+0xf>
		n++;
	return n;
  801675:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801678:	c9                   	leave  
  801679:	c3                   	ret    

0080167a <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80167a:	55                   	push   %ebp
  80167b:	89 e5                	mov    %esp,%ebp
  80167d:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801680:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801687:	eb 09                	jmp    801692 <strnlen+0x18>
		n++;
  801689:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80168c:	ff 45 08             	incl   0x8(%ebp)
  80168f:	ff 4d 0c             	decl   0xc(%ebp)
  801692:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801696:	74 09                	je     8016a1 <strnlen+0x27>
  801698:	8b 45 08             	mov    0x8(%ebp),%eax
  80169b:	8a 00                	mov    (%eax),%al
  80169d:	84 c0                	test   %al,%al
  80169f:	75 e8                	jne    801689 <strnlen+0xf>
		n++;
	return n;
  8016a1:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8016a4:	c9                   	leave  
  8016a5:	c3                   	ret    

008016a6 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8016a6:	55                   	push   %ebp
  8016a7:	89 e5                	mov    %esp,%ebp
  8016a9:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8016ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8016af:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8016b2:	90                   	nop
  8016b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b6:	8d 50 01             	lea    0x1(%eax),%edx
  8016b9:	89 55 08             	mov    %edx,0x8(%ebp)
  8016bc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016bf:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016c2:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8016c5:	8a 12                	mov    (%edx),%dl
  8016c7:	88 10                	mov    %dl,(%eax)
  8016c9:	8a 00                	mov    (%eax),%al
  8016cb:	84 c0                	test   %al,%al
  8016cd:	75 e4                	jne    8016b3 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8016cf:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8016d2:	c9                   	leave  
  8016d3:	c3                   	ret    

008016d4 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8016d4:	55                   	push   %ebp
  8016d5:	89 e5                	mov    %esp,%ebp
  8016d7:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8016da:	8b 45 08             	mov    0x8(%ebp),%eax
  8016dd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8016e0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8016e7:	eb 1f                	jmp    801708 <strncpy+0x34>
		*dst++ = *src;
  8016e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ec:	8d 50 01             	lea    0x1(%eax),%edx
  8016ef:	89 55 08             	mov    %edx,0x8(%ebp)
  8016f2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016f5:	8a 12                	mov    (%edx),%dl
  8016f7:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8016f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016fc:	8a 00                	mov    (%eax),%al
  8016fe:	84 c0                	test   %al,%al
  801700:	74 03                	je     801705 <strncpy+0x31>
			src++;
  801702:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801705:	ff 45 fc             	incl   -0x4(%ebp)
  801708:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80170b:	3b 45 10             	cmp    0x10(%ebp),%eax
  80170e:	72 d9                	jb     8016e9 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801710:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801713:	c9                   	leave  
  801714:	c3                   	ret    

00801715 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801715:	55                   	push   %ebp
  801716:	89 e5                	mov    %esp,%ebp
  801718:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80171b:	8b 45 08             	mov    0x8(%ebp),%eax
  80171e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801721:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801725:	74 30                	je     801757 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801727:	eb 16                	jmp    80173f <strlcpy+0x2a>
			*dst++ = *src++;
  801729:	8b 45 08             	mov    0x8(%ebp),%eax
  80172c:	8d 50 01             	lea    0x1(%eax),%edx
  80172f:	89 55 08             	mov    %edx,0x8(%ebp)
  801732:	8b 55 0c             	mov    0xc(%ebp),%edx
  801735:	8d 4a 01             	lea    0x1(%edx),%ecx
  801738:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80173b:	8a 12                	mov    (%edx),%dl
  80173d:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80173f:	ff 4d 10             	decl   0x10(%ebp)
  801742:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801746:	74 09                	je     801751 <strlcpy+0x3c>
  801748:	8b 45 0c             	mov    0xc(%ebp),%eax
  80174b:	8a 00                	mov    (%eax),%al
  80174d:	84 c0                	test   %al,%al
  80174f:	75 d8                	jne    801729 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801751:	8b 45 08             	mov    0x8(%ebp),%eax
  801754:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801757:	8b 55 08             	mov    0x8(%ebp),%edx
  80175a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80175d:	29 c2                	sub    %eax,%edx
  80175f:	89 d0                	mov    %edx,%eax
}
  801761:	c9                   	leave  
  801762:	c3                   	ret    

00801763 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801763:	55                   	push   %ebp
  801764:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801766:	eb 06                	jmp    80176e <strcmp+0xb>
		p++, q++;
  801768:	ff 45 08             	incl   0x8(%ebp)
  80176b:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80176e:	8b 45 08             	mov    0x8(%ebp),%eax
  801771:	8a 00                	mov    (%eax),%al
  801773:	84 c0                	test   %al,%al
  801775:	74 0e                	je     801785 <strcmp+0x22>
  801777:	8b 45 08             	mov    0x8(%ebp),%eax
  80177a:	8a 10                	mov    (%eax),%dl
  80177c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80177f:	8a 00                	mov    (%eax),%al
  801781:	38 c2                	cmp    %al,%dl
  801783:	74 e3                	je     801768 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801785:	8b 45 08             	mov    0x8(%ebp),%eax
  801788:	8a 00                	mov    (%eax),%al
  80178a:	0f b6 d0             	movzbl %al,%edx
  80178d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801790:	8a 00                	mov    (%eax),%al
  801792:	0f b6 c0             	movzbl %al,%eax
  801795:	29 c2                	sub    %eax,%edx
  801797:	89 d0                	mov    %edx,%eax
}
  801799:	5d                   	pop    %ebp
  80179a:	c3                   	ret    

0080179b <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80179b:	55                   	push   %ebp
  80179c:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80179e:	eb 09                	jmp    8017a9 <strncmp+0xe>
		n--, p++, q++;
  8017a0:	ff 4d 10             	decl   0x10(%ebp)
  8017a3:	ff 45 08             	incl   0x8(%ebp)
  8017a6:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8017a9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017ad:	74 17                	je     8017c6 <strncmp+0x2b>
  8017af:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b2:	8a 00                	mov    (%eax),%al
  8017b4:	84 c0                	test   %al,%al
  8017b6:	74 0e                	je     8017c6 <strncmp+0x2b>
  8017b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bb:	8a 10                	mov    (%eax),%dl
  8017bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017c0:	8a 00                	mov    (%eax),%al
  8017c2:	38 c2                	cmp    %al,%dl
  8017c4:	74 da                	je     8017a0 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8017c6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017ca:	75 07                	jne    8017d3 <strncmp+0x38>
		return 0;
  8017cc:	b8 00 00 00 00       	mov    $0x0,%eax
  8017d1:	eb 14                	jmp    8017e7 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8017d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d6:	8a 00                	mov    (%eax),%al
  8017d8:	0f b6 d0             	movzbl %al,%edx
  8017db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017de:	8a 00                	mov    (%eax),%al
  8017e0:	0f b6 c0             	movzbl %al,%eax
  8017e3:	29 c2                	sub    %eax,%edx
  8017e5:	89 d0                	mov    %edx,%eax
}
  8017e7:	5d                   	pop    %ebp
  8017e8:	c3                   	ret    

008017e9 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8017e9:	55                   	push   %ebp
  8017ea:	89 e5                	mov    %esp,%ebp
  8017ec:	83 ec 04             	sub    $0x4,%esp
  8017ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017f2:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8017f5:	eb 12                	jmp    801809 <strchr+0x20>
		if (*s == c)
  8017f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017fa:	8a 00                	mov    (%eax),%al
  8017fc:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8017ff:	75 05                	jne    801806 <strchr+0x1d>
			return (char *) s;
  801801:	8b 45 08             	mov    0x8(%ebp),%eax
  801804:	eb 11                	jmp    801817 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801806:	ff 45 08             	incl   0x8(%ebp)
  801809:	8b 45 08             	mov    0x8(%ebp),%eax
  80180c:	8a 00                	mov    (%eax),%al
  80180e:	84 c0                	test   %al,%al
  801810:	75 e5                	jne    8017f7 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801812:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801817:	c9                   	leave  
  801818:	c3                   	ret    

00801819 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801819:	55                   	push   %ebp
  80181a:	89 e5                	mov    %esp,%ebp
  80181c:	83 ec 04             	sub    $0x4,%esp
  80181f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801822:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801825:	eb 0d                	jmp    801834 <strfind+0x1b>
		if (*s == c)
  801827:	8b 45 08             	mov    0x8(%ebp),%eax
  80182a:	8a 00                	mov    (%eax),%al
  80182c:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80182f:	74 0e                	je     80183f <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801831:	ff 45 08             	incl   0x8(%ebp)
  801834:	8b 45 08             	mov    0x8(%ebp),%eax
  801837:	8a 00                	mov    (%eax),%al
  801839:	84 c0                	test   %al,%al
  80183b:	75 ea                	jne    801827 <strfind+0xe>
  80183d:	eb 01                	jmp    801840 <strfind+0x27>
		if (*s == c)
			break;
  80183f:	90                   	nop
	return (char *) s;
  801840:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801843:	c9                   	leave  
  801844:	c3                   	ret    

00801845 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801845:	55                   	push   %ebp
  801846:	89 e5                	mov    %esp,%ebp
  801848:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80184b:	8b 45 08             	mov    0x8(%ebp),%eax
  80184e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801851:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801855:	76 63                	jbe    8018ba <memset+0x75>
		uint64 data_block = c;
  801857:	8b 45 0c             	mov    0xc(%ebp),%eax
  80185a:	99                   	cltd   
  80185b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80185e:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801861:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801864:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801867:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80186b:	c1 e0 08             	shl    $0x8,%eax
  80186e:	09 45 f0             	or     %eax,-0x10(%ebp)
  801871:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801874:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801877:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80187a:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80187e:	c1 e0 10             	shl    $0x10,%eax
  801881:	09 45 f0             	or     %eax,-0x10(%ebp)
  801884:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801887:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80188a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80188d:	89 c2                	mov    %eax,%edx
  80188f:	b8 00 00 00 00       	mov    $0x0,%eax
  801894:	09 45 f0             	or     %eax,-0x10(%ebp)
  801897:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80189a:	eb 18                	jmp    8018b4 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80189c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80189f:	8d 41 08             	lea    0x8(%ecx),%eax
  8018a2:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8018a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018a8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018ab:	89 01                	mov    %eax,(%ecx)
  8018ad:	89 51 04             	mov    %edx,0x4(%ecx)
  8018b0:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8018b4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018b8:	77 e2                	ja     80189c <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8018ba:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018be:	74 23                	je     8018e3 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8018c0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018c3:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8018c6:	eb 0e                	jmp    8018d6 <memset+0x91>
			*p8++ = (uint8)c;
  8018c8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018cb:	8d 50 01             	lea    0x1(%eax),%edx
  8018ce:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018d1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018d4:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8018d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8018d9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8018dc:	89 55 10             	mov    %edx,0x10(%ebp)
  8018df:	85 c0                	test   %eax,%eax
  8018e1:	75 e5                	jne    8018c8 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8018e3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8018e6:	c9                   	leave  
  8018e7:	c3                   	ret    

008018e8 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8018e8:	55                   	push   %ebp
  8018e9:	89 e5                	mov    %esp,%ebp
  8018eb:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8018ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018f1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8018f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8018fa:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018fe:	76 24                	jbe    801924 <memcpy+0x3c>
		while(n >= 8){
  801900:	eb 1c                	jmp    80191e <memcpy+0x36>
			*d64 = *s64;
  801902:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801905:	8b 50 04             	mov    0x4(%eax),%edx
  801908:	8b 00                	mov    (%eax),%eax
  80190a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80190d:	89 01                	mov    %eax,(%ecx)
  80190f:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801912:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801916:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80191a:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80191e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801922:	77 de                	ja     801902 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801924:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801928:	74 31                	je     80195b <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80192a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80192d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801930:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801933:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801936:	eb 16                	jmp    80194e <memcpy+0x66>
			*d8++ = *s8++;
  801938:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80193b:	8d 50 01             	lea    0x1(%eax),%edx
  80193e:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801941:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801944:	8d 4a 01             	lea    0x1(%edx),%ecx
  801947:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80194a:	8a 12                	mov    (%edx),%dl
  80194c:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80194e:	8b 45 10             	mov    0x10(%ebp),%eax
  801951:	8d 50 ff             	lea    -0x1(%eax),%edx
  801954:	89 55 10             	mov    %edx,0x10(%ebp)
  801957:	85 c0                	test   %eax,%eax
  801959:	75 dd                	jne    801938 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80195b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80195e:	c9                   	leave  
  80195f:	c3                   	ret    

00801960 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801960:	55                   	push   %ebp
  801961:	89 e5                	mov    %esp,%ebp
  801963:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801966:	8b 45 0c             	mov    0xc(%ebp),%eax
  801969:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80196c:	8b 45 08             	mov    0x8(%ebp),%eax
  80196f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801972:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801975:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801978:	73 50                	jae    8019ca <memmove+0x6a>
  80197a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80197d:	8b 45 10             	mov    0x10(%ebp),%eax
  801980:	01 d0                	add    %edx,%eax
  801982:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801985:	76 43                	jbe    8019ca <memmove+0x6a>
		s += n;
  801987:	8b 45 10             	mov    0x10(%ebp),%eax
  80198a:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80198d:	8b 45 10             	mov    0x10(%ebp),%eax
  801990:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801993:	eb 10                	jmp    8019a5 <memmove+0x45>
			*--d = *--s;
  801995:	ff 4d f8             	decl   -0x8(%ebp)
  801998:	ff 4d fc             	decl   -0x4(%ebp)
  80199b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80199e:	8a 10                	mov    (%eax),%dl
  8019a0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019a3:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8019a5:	8b 45 10             	mov    0x10(%ebp),%eax
  8019a8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019ab:	89 55 10             	mov    %edx,0x10(%ebp)
  8019ae:	85 c0                	test   %eax,%eax
  8019b0:	75 e3                	jne    801995 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8019b2:	eb 23                	jmp    8019d7 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8019b4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019b7:	8d 50 01             	lea    0x1(%eax),%edx
  8019ba:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019bd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019c0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8019c3:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8019c6:	8a 12                	mov    (%edx),%dl
  8019c8:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8019ca:	8b 45 10             	mov    0x10(%ebp),%eax
  8019cd:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019d0:	89 55 10             	mov    %edx,0x10(%ebp)
  8019d3:	85 c0                	test   %eax,%eax
  8019d5:	75 dd                	jne    8019b4 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8019d7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8019da:	c9                   	leave  
  8019db:	c3                   	ret    

008019dc <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8019dc:	55                   	push   %ebp
  8019dd:	89 e5                	mov    %esp,%ebp
  8019df:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8019e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8019e5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8019e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019eb:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8019ee:	eb 2a                	jmp    801a1a <memcmp+0x3e>
		if (*s1 != *s2)
  8019f0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019f3:	8a 10                	mov    (%eax),%dl
  8019f5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019f8:	8a 00                	mov    (%eax),%al
  8019fa:	38 c2                	cmp    %al,%dl
  8019fc:	74 16                	je     801a14 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8019fe:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a01:	8a 00                	mov    (%eax),%al
  801a03:	0f b6 d0             	movzbl %al,%edx
  801a06:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a09:	8a 00                	mov    (%eax),%al
  801a0b:	0f b6 c0             	movzbl %al,%eax
  801a0e:	29 c2                	sub    %eax,%edx
  801a10:	89 d0                	mov    %edx,%eax
  801a12:	eb 18                	jmp    801a2c <memcmp+0x50>
		s1++, s2++;
  801a14:	ff 45 fc             	incl   -0x4(%ebp)
  801a17:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801a1a:	8b 45 10             	mov    0x10(%ebp),%eax
  801a1d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801a20:	89 55 10             	mov    %edx,0x10(%ebp)
  801a23:	85 c0                	test   %eax,%eax
  801a25:	75 c9                	jne    8019f0 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801a27:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801a2c:	c9                   	leave  
  801a2d:	c3                   	ret    

00801a2e <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801a2e:	55                   	push   %ebp
  801a2f:	89 e5                	mov    %esp,%ebp
  801a31:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801a34:	8b 55 08             	mov    0x8(%ebp),%edx
  801a37:	8b 45 10             	mov    0x10(%ebp),%eax
  801a3a:	01 d0                	add    %edx,%eax
  801a3c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801a3f:	eb 15                	jmp    801a56 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801a41:	8b 45 08             	mov    0x8(%ebp),%eax
  801a44:	8a 00                	mov    (%eax),%al
  801a46:	0f b6 d0             	movzbl %al,%edx
  801a49:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a4c:	0f b6 c0             	movzbl %al,%eax
  801a4f:	39 c2                	cmp    %eax,%edx
  801a51:	74 0d                	je     801a60 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801a53:	ff 45 08             	incl   0x8(%ebp)
  801a56:	8b 45 08             	mov    0x8(%ebp),%eax
  801a59:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801a5c:	72 e3                	jb     801a41 <memfind+0x13>
  801a5e:	eb 01                	jmp    801a61 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801a60:	90                   	nop
	return (void *) s;
  801a61:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801a64:	c9                   	leave  
  801a65:	c3                   	ret    

00801a66 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801a66:	55                   	push   %ebp
  801a67:	89 e5                	mov    %esp,%ebp
  801a69:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801a6c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801a73:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a7a:	eb 03                	jmp    801a7f <strtol+0x19>
		s++;
  801a7c:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a7f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a82:	8a 00                	mov    (%eax),%al
  801a84:	3c 20                	cmp    $0x20,%al
  801a86:	74 f4                	je     801a7c <strtol+0x16>
  801a88:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8b:	8a 00                	mov    (%eax),%al
  801a8d:	3c 09                	cmp    $0x9,%al
  801a8f:	74 eb                	je     801a7c <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801a91:	8b 45 08             	mov    0x8(%ebp),%eax
  801a94:	8a 00                	mov    (%eax),%al
  801a96:	3c 2b                	cmp    $0x2b,%al
  801a98:	75 05                	jne    801a9f <strtol+0x39>
		s++;
  801a9a:	ff 45 08             	incl   0x8(%ebp)
  801a9d:	eb 13                	jmp    801ab2 <strtol+0x4c>
	else if (*s == '-')
  801a9f:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa2:	8a 00                	mov    (%eax),%al
  801aa4:	3c 2d                	cmp    $0x2d,%al
  801aa6:	75 0a                	jne    801ab2 <strtol+0x4c>
		s++, neg = 1;
  801aa8:	ff 45 08             	incl   0x8(%ebp)
  801aab:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801ab2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801ab6:	74 06                	je     801abe <strtol+0x58>
  801ab8:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801abc:	75 20                	jne    801ade <strtol+0x78>
  801abe:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac1:	8a 00                	mov    (%eax),%al
  801ac3:	3c 30                	cmp    $0x30,%al
  801ac5:	75 17                	jne    801ade <strtol+0x78>
  801ac7:	8b 45 08             	mov    0x8(%ebp),%eax
  801aca:	40                   	inc    %eax
  801acb:	8a 00                	mov    (%eax),%al
  801acd:	3c 78                	cmp    $0x78,%al
  801acf:	75 0d                	jne    801ade <strtol+0x78>
		s += 2, base = 16;
  801ad1:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801ad5:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801adc:	eb 28                	jmp    801b06 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801ade:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801ae2:	75 15                	jne    801af9 <strtol+0x93>
  801ae4:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae7:	8a 00                	mov    (%eax),%al
  801ae9:	3c 30                	cmp    $0x30,%al
  801aeb:	75 0c                	jne    801af9 <strtol+0x93>
		s++, base = 8;
  801aed:	ff 45 08             	incl   0x8(%ebp)
  801af0:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801af7:	eb 0d                	jmp    801b06 <strtol+0xa0>
	else if (base == 0)
  801af9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801afd:	75 07                	jne    801b06 <strtol+0xa0>
		base = 10;
  801aff:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801b06:	8b 45 08             	mov    0x8(%ebp),%eax
  801b09:	8a 00                	mov    (%eax),%al
  801b0b:	3c 2f                	cmp    $0x2f,%al
  801b0d:	7e 19                	jle    801b28 <strtol+0xc2>
  801b0f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b12:	8a 00                	mov    (%eax),%al
  801b14:	3c 39                	cmp    $0x39,%al
  801b16:	7f 10                	jg     801b28 <strtol+0xc2>
			dig = *s - '0';
  801b18:	8b 45 08             	mov    0x8(%ebp),%eax
  801b1b:	8a 00                	mov    (%eax),%al
  801b1d:	0f be c0             	movsbl %al,%eax
  801b20:	83 e8 30             	sub    $0x30,%eax
  801b23:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b26:	eb 42                	jmp    801b6a <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801b28:	8b 45 08             	mov    0x8(%ebp),%eax
  801b2b:	8a 00                	mov    (%eax),%al
  801b2d:	3c 60                	cmp    $0x60,%al
  801b2f:	7e 19                	jle    801b4a <strtol+0xe4>
  801b31:	8b 45 08             	mov    0x8(%ebp),%eax
  801b34:	8a 00                	mov    (%eax),%al
  801b36:	3c 7a                	cmp    $0x7a,%al
  801b38:	7f 10                	jg     801b4a <strtol+0xe4>
			dig = *s - 'a' + 10;
  801b3a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3d:	8a 00                	mov    (%eax),%al
  801b3f:	0f be c0             	movsbl %al,%eax
  801b42:	83 e8 57             	sub    $0x57,%eax
  801b45:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b48:	eb 20                	jmp    801b6a <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801b4a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b4d:	8a 00                	mov    (%eax),%al
  801b4f:	3c 40                	cmp    $0x40,%al
  801b51:	7e 39                	jle    801b8c <strtol+0x126>
  801b53:	8b 45 08             	mov    0x8(%ebp),%eax
  801b56:	8a 00                	mov    (%eax),%al
  801b58:	3c 5a                	cmp    $0x5a,%al
  801b5a:	7f 30                	jg     801b8c <strtol+0x126>
			dig = *s - 'A' + 10;
  801b5c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b5f:	8a 00                	mov    (%eax),%al
  801b61:	0f be c0             	movsbl %al,%eax
  801b64:	83 e8 37             	sub    $0x37,%eax
  801b67:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801b6a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b6d:	3b 45 10             	cmp    0x10(%ebp),%eax
  801b70:	7d 19                	jge    801b8b <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801b72:	ff 45 08             	incl   0x8(%ebp)
  801b75:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b78:	0f af 45 10          	imul   0x10(%ebp),%eax
  801b7c:	89 c2                	mov    %eax,%edx
  801b7e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b81:	01 d0                	add    %edx,%eax
  801b83:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801b86:	e9 7b ff ff ff       	jmp    801b06 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801b8b:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801b8c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b90:	74 08                	je     801b9a <strtol+0x134>
		*endptr = (char *) s;
  801b92:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b95:	8b 55 08             	mov    0x8(%ebp),%edx
  801b98:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801b9a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801b9e:	74 07                	je     801ba7 <strtol+0x141>
  801ba0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801ba3:	f7 d8                	neg    %eax
  801ba5:	eb 03                	jmp    801baa <strtol+0x144>
  801ba7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801baa:	c9                   	leave  
  801bab:	c3                   	ret    

00801bac <ltostr>:

void
ltostr(long value, char *str)
{
  801bac:	55                   	push   %ebp
  801bad:	89 e5                	mov    %esp,%ebp
  801baf:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801bb2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801bb9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801bc0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801bc4:	79 13                	jns    801bd9 <ltostr+0x2d>
	{
		neg = 1;
  801bc6:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801bcd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bd0:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801bd3:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801bd6:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801bd9:	8b 45 08             	mov    0x8(%ebp),%eax
  801bdc:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801be1:	99                   	cltd   
  801be2:	f7 f9                	idiv   %ecx
  801be4:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801be7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801bea:	8d 50 01             	lea    0x1(%eax),%edx
  801bed:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801bf0:	89 c2                	mov    %eax,%edx
  801bf2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf5:	01 d0                	add    %edx,%eax
  801bf7:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801bfa:	83 c2 30             	add    $0x30,%edx
  801bfd:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801bff:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801c02:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801c07:	f7 e9                	imul   %ecx
  801c09:	c1 fa 02             	sar    $0x2,%edx
  801c0c:	89 c8                	mov    %ecx,%eax
  801c0e:	c1 f8 1f             	sar    $0x1f,%eax
  801c11:	29 c2                	sub    %eax,%edx
  801c13:	89 d0                	mov    %edx,%eax
  801c15:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801c18:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c1c:	75 bb                	jne    801bd9 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801c1e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801c25:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801c28:	48                   	dec    %eax
  801c29:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801c2c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801c30:	74 3d                	je     801c6f <ltostr+0xc3>
		start = 1 ;
  801c32:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801c39:	eb 34                	jmp    801c6f <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801c3b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c3e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c41:	01 d0                	add    %edx,%eax
  801c43:	8a 00                	mov    (%eax),%al
  801c45:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801c48:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c4b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c4e:	01 c2                	add    %eax,%edx
  801c50:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801c53:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c56:	01 c8                	add    %ecx,%eax
  801c58:	8a 00                	mov    (%eax),%al
  801c5a:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801c5c:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801c5f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c62:	01 c2                	add    %eax,%edx
  801c64:	8a 45 eb             	mov    -0x15(%ebp),%al
  801c67:	88 02                	mov    %al,(%edx)
		start++ ;
  801c69:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801c6c:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801c6f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c72:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801c75:	7c c4                	jl     801c3b <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801c77:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801c7a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c7d:	01 d0                	add    %edx,%eax
  801c7f:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801c82:	90                   	nop
  801c83:	c9                   	leave  
  801c84:	c3                   	ret    

00801c85 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801c85:	55                   	push   %ebp
  801c86:	89 e5                	mov    %esp,%ebp
  801c88:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801c8b:	ff 75 08             	pushl  0x8(%ebp)
  801c8e:	e8 c4 f9 ff ff       	call   801657 <strlen>
  801c93:	83 c4 04             	add    $0x4,%esp
  801c96:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801c99:	ff 75 0c             	pushl  0xc(%ebp)
  801c9c:	e8 b6 f9 ff ff       	call   801657 <strlen>
  801ca1:	83 c4 04             	add    $0x4,%esp
  801ca4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801ca7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801cae:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801cb5:	eb 17                	jmp    801cce <strcconcat+0x49>
		final[s] = str1[s] ;
  801cb7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801cba:	8b 45 10             	mov    0x10(%ebp),%eax
  801cbd:	01 c2                	add    %eax,%edx
  801cbf:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801cc2:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc5:	01 c8                	add    %ecx,%eax
  801cc7:	8a 00                	mov    (%eax),%al
  801cc9:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801ccb:	ff 45 fc             	incl   -0x4(%ebp)
  801cce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cd1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801cd4:	7c e1                	jl     801cb7 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801cd6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801cdd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801ce4:	eb 1f                	jmp    801d05 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801ce6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ce9:	8d 50 01             	lea    0x1(%eax),%edx
  801cec:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801cef:	89 c2                	mov    %eax,%edx
  801cf1:	8b 45 10             	mov    0x10(%ebp),%eax
  801cf4:	01 c2                	add    %eax,%edx
  801cf6:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801cf9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cfc:	01 c8                	add    %ecx,%eax
  801cfe:	8a 00                	mov    (%eax),%al
  801d00:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801d02:	ff 45 f8             	incl   -0x8(%ebp)
  801d05:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801d08:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801d0b:	7c d9                	jl     801ce6 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801d0d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d10:	8b 45 10             	mov    0x10(%ebp),%eax
  801d13:	01 d0                	add    %edx,%eax
  801d15:	c6 00 00             	movb   $0x0,(%eax)
}
  801d18:	90                   	nop
  801d19:	c9                   	leave  
  801d1a:	c3                   	ret    

00801d1b <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801d1b:	55                   	push   %ebp
  801d1c:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801d1e:	8b 45 14             	mov    0x14(%ebp),%eax
  801d21:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801d27:	8b 45 14             	mov    0x14(%ebp),%eax
  801d2a:	8b 00                	mov    (%eax),%eax
  801d2c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d33:	8b 45 10             	mov    0x10(%ebp),%eax
  801d36:	01 d0                	add    %edx,%eax
  801d38:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d3e:	eb 0c                	jmp    801d4c <strsplit+0x31>
			*string++ = 0;
  801d40:	8b 45 08             	mov    0x8(%ebp),%eax
  801d43:	8d 50 01             	lea    0x1(%eax),%edx
  801d46:	89 55 08             	mov    %edx,0x8(%ebp)
  801d49:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d4c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4f:	8a 00                	mov    (%eax),%al
  801d51:	84 c0                	test   %al,%al
  801d53:	74 18                	je     801d6d <strsplit+0x52>
  801d55:	8b 45 08             	mov    0x8(%ebp),%eax
  801d58:	8a 00                	mov    (%eax),%al
  801d5a:	0f be c0             	movsbl %al,%eax
  801d5d:	50                   	push   %eax
  801d5e:	ff 75 0c             	pushl  0xc(%ebp)
  801d61:	e8 83 fa ff ff       	call   8017e9 <strchr>
  801d66:	83 c4 08             	add    $0x8,%esp
  801d69:	85 c0                	test   %eax,%eax
  801d6b:	75 d3                	jne    801d40 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801d6d:	8b 45 08             	mov    0x8(%ebp),%eax
  801d70:	8a 00                	mov    (%eax),%al
  801d72:	84 c0                	test   %al,%al
  801d74:	74 5a                	je     801dd0 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801d76:	8b 45 14             	mov    0x14(%ebp),%eax
  801d79:	8b 00                	mov    (%eax),%eax
  801d7b:	83 f8 0f             	cmp    $0xf,%eax
  801d7e:	75 07                	jne    801d87 <strsplit+0x6c>
		{
			return 0;
  801d80:	b8 00 00 00 00       	mov    $0x0,%eax
  801d85:	eb 66                	jmp    801ded <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801d87:	8b 45 14             	mov    0x14(%ebp),%eax
  801d8a:	8b 00                	mov    (%eax),%eax
  801d8c:	8d 48 01             	lea    0x1(%eax),%ecx
  801d8f:	8b 55 14             	mov    0x14(%ebp),%edx
  801d92:	89 0a                	mov    %ecx,(%edx)
  801d94:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d9b:	8b 45 10             	mov    0x10(%ebp),%eax
  801d9e:	01 c2                	add    %eax,%edx
  801da0:	8b 45 08             	mov    0x8(%ebp),%eax
  801da3:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801da5:	eb 03                	jmp    801daa <strsplit+0x8f>
			string++;
  801da7:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801daa:	8b 45 08             	mov    0x8(%ebp),%eax
  801dad:	8a 00                	mov    (%eax),%al
  801daf:	84 c0                	test   %al,%al
  801db1:	74 8b                	je     801d3e <strsplit+0x23>
  801db3:	8b 45 08             	mov    0x8(%ebp),%eax
  801db6:	8a 00                	mov    (%eax),%al
  801db8:	0f be c0             	movsbl %al,%eax
  801dbb:	50                   	push   %eax
  801dbc:	ff 75 0c             	pushl  0xc(%ebp)
  801dbf:	e8 25 fa ff ff       	call   8017e9 <strchr>
  801dc4:	83 c4 08             	add    $0x8,%esp
  801dc7:	85 c0                	test   %eax,%eax
  801dc9:	74 dc                	je     801da7 <strsplit+0x8c>
			string++;
	}
  801dcb:	e9 6e ff ff ff       	jmp    801d3e <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801dd0:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801dd1:	8b 45 14             	mov    0x14(%ebp),%eax
  801dd4:	8b 00                	mov    (%eax),%eax
  801dd6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ddd:	8b 45 10             	mov    0x10(%ebp),%eax
  801de0:	01 d0                	add    %edx,%eax
  801de2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801de8:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801ded:	c9                   	leave  
  801dee:	c3                   	ret    

00801def <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801def:	55                   	push   %ebp
  801df0:	89 e5                	mov    %esp,%ebp
  801df2:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801df5:	8b 45 08             	mov    0x8(%ebp),%eax
  801df8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801dfb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801e02:	eb 4a                	jmp    801e4e <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801e04:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e07:	8b 45 08             	mov    0x8(%ebp),%eax
  801e0a:	01 c2                	add    %eax,%edx
  801e0c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801e0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e12:	01 c8                	add    %ecx,%eax
  801e14:	8a 00                	mov    (%eax),%al
  801e16:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801e18:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e1e:	01 d0                	add    %edx,%eax
  801e20:	8a 00                	mov    (%eax),%al
  801e22:	3c 40                	cmp    $0x40,%al
  801e24:	7e 25                	jle    801e4b <str2lower+0x5c>
  801e26:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e29:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e2c:	01 d0                	add    %edx,%eax
  801e2e:	8a 00                	mov    (%eax),%al
  801e30:	3c 5a                	cmp    $0x5a,%al
  801e32:	7f 17                	jg     801e4b <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801e34:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e37:	8b 45 08             	mov    0x8(%ebp),%eax
  801e3a:	01 d0                	add    %edx,%eax
  801e3c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801e3f:	8b 55 08             	mov    0x8(%ebp),%edx
  801e42:	01 ca                	add    %ecx,%edx
  801e44:	8a 12                	mov    (%edx),%dl
  801e46:	83 c2 20             	add    $0x20,%edx
  801e49:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801e4b:	ff 45 fc             	incl   -0x4(%ebp)
  801e4e:	ff 75 0c             	pushl  0xc(%ebp)
  801e51:	e8 01 f8 ff ff       	call   801657 <strlen>
  801e56:	83 c4 04             	add    $0x4,%esp
  801e59:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801e5c:	7f a6                	jg     801e04 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801e5e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801e61:	c9                   	leave  
  801e62:	c3                   	ret    

00801e63 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801e63:	55                   	push   %ebp
  801e64:	89 e5                	mov    %esp,%ebp
  801e66:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801e69:	a1 08 50 80 00       	mov    0x805008,%eax
  801e6e:	85 c0                	test   %eax,%eax
  801e70:	74 2d                	je     801e9f <uheap_init+0x3c>
	{
		buddy_init();
  801e72:	e8 bc 11 00 00       	call   803033 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801e77:	e8 66 10 00 00       	call   802ee2 <sys_get_uheap_strategy>
  801e7c:	a3 48 50 90 00       	mov    %eax,0x905048
		uheapPageAllocStart = USER_HEAP_START;
  801e81:	c7 05 20 51 90 00 00 	movl   $0x80000000,0x905120
  801e88:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801e8b:	c7 05 4c 50 90 00 00 	movl   $0x80000000,0x90504c
  801e92:	00 00 80 
		__firstTimeFlag = 0;
  801e95:	c7 05 08 50 80 00 00 	movl   $0x0,0x805008
  801e9c:	00 00 00 
	}
}
  801e9f:	90                   	nop
  801ea0:	c9                   	leave  
  801ea1:	c3                   	ret    

00801ea2 <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  801ea2:	55                   	push   %ebp
  801ea3:	89 e5                	mov    %esp,%ebp
  801ea5:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  801ea8:	83 ec 0c             	sub    $0xc,%esp
  801eab:	68 00 10 00 00       	push   $0x1000
  801eb0:	e8 67 00 00 00       	call   801f1c <malloc>
  801eb5:	83 c4 10             	add    $0x10,%esp
  801eb8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  801ebb:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ebf:	75 07                	jne    801ec8 <create_buddy_space+0x26>
  801ec1:	b8 00 00 00 00       	mov    $0x0,%eax
  801ec6:	eb 1f                	jmp    801ee7 <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801ec8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ecb:	05 00 00 00 80       	add    $0x80000000,%eax
  801ed0:	c1 e8 0c             	shr    $0xc,%eax
  801ed3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  801ed6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ed9:	c7 04 85 40 50 88 00 	movl   $0x3,0x885040(,%eax,4)
  801ee0:	03 00 00 00 
	return va;
  801ee4:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801ee7:	c9                   	leave  
  801ee8:	c3                   	ret    

00801ee9 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  801ee9:	55                   	push   %ebp
  801eea:	89 e5                	mov    %esp,%ebp
  801eec:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801eef:	8b 45 08             	mov    0x8(%ebp),%eax
  801ef2:	05 00 00 00 80       	add    $0x80000000,%eax
  801ef7:	c1 e8 0c             	shr    $0xc,%eax
  801efa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  801efd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f00:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  801f07:	01 00 00 00 
	free(va);
  801f0b:	83 ec 0c             	sub    $0xc,%esp
  801f0e:	ff 75 08             	pushl  0x8(%ebp)
  801f11:	e8 c2 01 00 00       	call   8020d8 <free>
  801f16:	83 c4 10             	add    $0x10,%esp

}
  801f19:	90                   	nop
  801f1a:	c9                   	leave  
  801f1b:	c3                   	ret    

00801f1c <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  801f1c:	55                   	push   %ebp
  801f1d:	89 e5                	mov    %esp,%ebp
  801f1f:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801f22:	e8 3c ff ff ff       	call   801e63 <uheap_init>
	if (size == 0) return NULL ;
  801f27:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801f2b:	75 0a                	jne    801f37 <malloc+0x1b>
  801f2d:	b8 00 00 00 00       	mov    $0x0,%eax
  801f32:	e9 9f 01 00 00       	jmp    8020d6 <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801f37:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801f3e:	77 13                	ja     801f53 <malloc+0x37>
  801f40:	83 ec 0c             	sub    $0xc,%esp
  801f43:	ff 75 08             	pushl  0x8(%ebp)
  801f46:	e8 a3 11 00 00       	call   8030ee <alloc_block>
  801f4b:	83 c4 10             	add    $0x10,%esp
  801f4e:	e9 83 01 00 00       	jmp    8020d6 <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  801f53:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  801f5a:	8b 55 08             	mov    0x8(%ebp),%edx
  801f5d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f60:	01 d0                	add    %edx,%eax
  801f62:	48                   	dec    %eax
  801f63:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801f66:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f69:	ba 00 00 00 00       	mov    $0x0,%edx
  801f6e:	f7 75 e4             	divl   -0x1c(%ebp)
  801f71:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f74:	29 d0                	sub    %edx,%eax
  801f76:	c1 e8 0c             	shr    $0xc,%eax
  801f79:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  801f7c:	a1 4c 50 90 00       	mov    0x90504c,%eax
  801f81:	05 00 00 00 80       	add    $0x80000000,%eax
  801f86:	c1 e8 0c             	shr    $0xc,%eax
  801f89:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  801f8c:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  801f93:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  801f9a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  801fa1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  801fa8:	eb 64                	jmp    80200e <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  801faa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801fad:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  801fb4:	83 f8 02             	cmp    $0x2,%eax
  801fb7:	75 48                	jne    802001 <malloc+0xe5>
			if (areaSize[i] ==needed) {
  801fb9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801fbc:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801fc3:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801fc6:	75 08                	jne    801fd0 <malloc+0xb4>
				start=i;
  801fc8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801fcb:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  801fce:	eb 46                	jmp    802016 <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  801fd0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801fd3:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801fda:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801fdd:	76 22                	jbe    802001 <malloc+0xe5>
  801fdf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801fe2:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801fe9:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801fec:	76 13                	jbe    802001 <malloc+0xe5>
				worstIndex = i;
  801fee:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ff1:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  801ff4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ff7:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  801ffe:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  802001:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802004:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80200b:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  80200e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802011:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802014:	72 94                	jb     801faa <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  802016:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80201a:	75 36                	jne    802052 <malloc+0x136>
  80201c:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  802020:	74 30                	je     802052 <malloc+0x136>
		start = worstIndex;
  802022:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802025:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  802028:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80202b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80202e:	01 c2                	add    %eax,%edx
  802030:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802033:	2b 45 dc             	sub    -0x24(%ebp),%eax
  802036:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  80203d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802040:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802043:	01 d0                	add    %edx,%eax
  802045:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  80204c:	02 00 00 00 
  802050:	eb 43                	jmp    802095 <malloc+0x179>

	else if (start ==NO_AREA){
  802052:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802056:	75 3d                	jne    802095 <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  802058:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80205d:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802062:	29 c2                	sub    %eax,%edx
  802064:	89 d0                	mov    %edx,%eax
  802066:	c1 e8 0c             	shr    $0xc,%eax
  802069:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  80206c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80206f:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  802072:	76 07                	jbe    80207b <malloc+0x15f>
  802074:	b8 00 00 00 00       	mov    $0x0,%eax
  802079:	eb 5b                	jmp    8020d6 <malloc+0x1ba>

		start=usedPages;
  80207b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80207e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  802081:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802084:	c1 e0 0c             	shl    $0xc,%eax
  802087:	89 c2                	mov    %eax,%edx
  802089:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80208e:	01 d0                	add    %edx,%eax
  802090:	a3 4c 50 90 00       	mov    %eax,0x90504c

	areaSize[start]= needed;
  802095:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802098:	8b 55 dc             	mov    -0x24(%ebp),%edx
  80209b:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[start]= AREA_USED;
  8020a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020a5:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  8020ac:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  8020b0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020b3:	05 00 00 08 00       	add    $0x80000,%eax
  8020b8:	c1 e0 0c             	shl    $0xc,%eax
  8020bb:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  8020be:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020c1:	c1 e0 0c             	shl    $0xc,%eax
  8020c4:	83 ec 08             	sub    $0x8,%esp
  8020c7:	50                   	push   %eax
  8020c8:	ff 75 d0             	pushl  -0x30(%ebp)
  8020cb:	e8 47 0f 00 00       	call   803017 <sys_allocate_user_mem>
  8020d0:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  8020d3:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  8020d6:	c9                   	leave  
  8020d7:	c3                   	ret    

008020d8 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  8020d8:	55                   	push   %ebp
  8020d9:	89 e5                	mov    %esp,%ebp
  8020db:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  8020de:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8020e2:	0f 84 ea 01 00 00    	je     8022d2 <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  8020e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8020eb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  8020ee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8020f1:	85 c0                	test   %eax,%eax
  8020f3:	79 0a                	jns    8020ff <free+0x27>
  8020f5:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8020fa:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  8020fd:	72 17                	jb     802116 <free+0x3e>
  8020ff:	83 ec 04             	sub    $0x4,%esp
  802102:	68 9b 44 80 00       	push   $0x80449b
  802107:	68 86 00 00 00       	push   $0x86
  80210c:	68 b2 44 80 00       	push   $0x8044b2
  802111:	e8 7c 17 00 00       	call   803892 <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  802116:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802119:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80211c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80211f:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802124:	05 00 00 00 80       	add    $0x80000000,%eax
  802129:	c1 e8 0c             	shr    $0xc,%eax
  80212c:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  80212f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802132:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802139:	83 f8 03             	cmp    $0x3,%eax
  80213c:	75 13                	jne    802151 <free+0x79>
		free_block(virtual_address);
  80213e:	83 ec 0c             	sub    $0xc,%esp
  802141:	ff 75 08             	pushl  0x8(%ebp)
  802144:	e8 0b 13 00 00       	call   803454 <free_block>
  802149:	83 c4 10             	add    $0x10,%esp
		return;}
  80214c:	e9 82 01 00 00       	jmp    8022d3 <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  802151:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802154:	25 ff 0f 00 00       	and    $0xfff,%eax
  802159:	85 c0                	test   %eax,%eax
  80215b:	75 0f                	jne    80216c <free+0x94>
  80215d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802160:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802167:	83 f8 01             	cmp    $0x1,%eax
  80216a:	74 17                	je     802183 <free+0xab>
  80216c:	83 ec 04             	sub    $0x4,%esp
  80216f:	68 9b 44 80 00       	push   $0x80449b
  802174:	68 8e 00 00 00       	push   $0x8e
  802179:	68 b2 44 80 00       	push   $0x8044b2
  80217e:	e8 0f 17 00 00       	call   803892 <_panic>

	uint32 n =areaSize[index];
  802183:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802186:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80218d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  802190:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802193:	c1 e0 0c             	shl    $0xc,%eax
  802196:	83 ec 08             	sub    $0x8,%esp
  802199:	50                   	push   %eax
  80219a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80219d:	e8 59 0e 00 00       	call   802ffb <sys_free_user_mem>
  8021a2:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  8021a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021a8:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8021af:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  8021b3:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8021b8:	05 00 00 00 80       	add    $0x80000000,%eax
  8021bd:	c1 e8 0c             	shr    $0xc,%eax
  8021c0:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  8021c3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8021c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021c9:	01 d0                	add    %edx,%eax
  8021cb:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  8021ce:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021d1:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8021d4:	73 45                	jae    80221b <free+0x143>
  8021d6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021d9:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8021e0:	83 f8 02             	cmp    $0x2,%eax
  8021e3:	75 36                	jne    80221b <free+0x143>
		n +=areaSize[next];
  8021e5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021e8:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8021ef:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  8021f2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021f5:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8021fc:	00 00 00 00 
		areaState[next] =AREA_NONE;
  802200:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802203:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80220a:	00 00 00 00 
		areaSize[index] =n;}
  80220e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802211:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802214:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)

	uint32 prev =NO_AREA;
  80221b:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  802222:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  802229:	eb 13                	jmp    80223e <free+0x166>
		prev =i;
  80222b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80222e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  802231:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802234:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80223b:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  80223e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802241:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802244:	72 e5                	jb     80222b <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  802246:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  80224a:	74 4b                	je     802297 <free+0x1bf>
  80224c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80224f:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802256:	83 f8 02             	cmp    $0x2,%eax
  802259:	75 3c                	jne    802297 <free+0x1bf>
		n +=areaSize[prev];
  80225b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80225e:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802265:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  802268:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80226b:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802272:	00 00 00 00 
		areaState[index] =AREA_NONE;
  802276:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802279:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802280:	00 00 00 00 
		areaSize[prev] =n;
  802284:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802287:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80228a:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		index = prev;}
  802291:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802294:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  802297:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80229a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80229d:	01 d0                	add    %edx,%eax
  80229f:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8022a2:	75 2f                	jne    8022d3 <free+0x1fb>
		areaSize[index] =0;
  8022a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022a7:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8022ae:	00 00 00 00 
		areaState[index] =AREA_NONE;
  8022b2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022b5:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8022bc:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  8022c0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022c3:	05 00 00 08 00       	add    $0x80000,%eax
  8022c8:	c1 e0 0c             	shl    $0xc,%eax
  8022cb:	a3 4c 50 90 00       	mov    %eax,0x90504c
  8022d0:	eb 01                	jmp    8022d3 <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  8022d2:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  8022d3:	c9                   	leave  
  8022d4:	c3                   	ret    

008022d5 <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  8022d5:	55                   	push   %ebp
  8022d6:	89 e5                	mov    %esp,%ebp
  8022d8:	83 ec 58             	sub    $0x58,%esp
  8022db:	8b 45 10             	mov    0x10(%ebp),%eax
  8022de:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022e1:	e8 7d fb ff ff       	call   801e63 <uheap_init>
	if (size == 0) return NULL ;
  8022e6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022ea:	75 0a                	jne    8022f6 <smalloc+0x21>
  8022ec:	b8 00 00 00 00       	mov    $0x0,%eax
  8022f1:	e9 e4 02 00 00       	jmp    8025da <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  8022f6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8022fa:	75 0a                	jne    802306 <smalloc+0x31>
  8022fc:	b8 00 00 00 00       	mov    $0x0,%eax
  802301:	e9 d4 02 00 00       	jmp    8025da <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  802306:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  80230d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802310:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802313:	01 d0                	add    %edx,%eax
  802315:	48                   	dec    %eax
  802316:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  802319:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80231c:	ba 00 00 00 00       	mov    $0x0,%edx
  802321:	f7 75 d8             	divl   -0x28(%ebp)
  802324:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802327:	29 d0                	sub    %edx,%eax
  802329:	c1 e8 0c             	shr    $0xc,%eax
  80232c:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  80232f:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802334:	05 00 00 00 80       	add    $0x80000000,%eax
  802339:	c1 e8 0c             	shr    $0xc,%eax
  80233c:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  80233f:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  802346:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  80234d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  802354:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  80235b:	eb 64                	jmp    8023c1 <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  80235d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802360:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802367:	83 f8 02             	cmp    $0x2,%eax
  80236a:	75 48                	jne    8023b4 <smalloc+0xdf>
		if (areaSize[i] == need){
  80236c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80236f:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802376:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  802379:	75 08                	jne    802383 <smalloc+0xae>
		 bgin = i;
  80237b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80237e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  802381:	eb 46                	jmp    8023c9 <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  802383:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802386:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80238d:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  802390:	76 22                	jbe    8023b4 <smalloc+0xdf>
  802392:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802395:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80239c:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80239f:	76 13                	jbe    8023b4 <smalloc+0xdf>
				gindex=i;
  8023a1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023a4:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  8023a7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023aa:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8023b1:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  8023b4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023b7:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8023be:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  8023c1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023c4:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8023c7:	72 94                	jb     80235d <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  8023c9:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8023cd:	75 36                	jne    802405 <smalloc+0x130>
  8023cf:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8023d3:	74 30                	je     802405 <smalloc+0x130>
		bgin = gindex;
  8023d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023d8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  8023db:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8023de:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8023e1:	01 c2                	add    %eax,%edx
  8023e3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023e6:	2b 45 d0             	sub    -0x30(%ebp),%eax
  8023e9:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  8023f0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8023f3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8023f6:	01 d0                	add    %edx,%eax
  8023f8:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8023ff:	02 00 00 00 
  802403:	eb 46                	jmp    80244b <smalloc+0x176>
	else if (bgin==NO_AREA) {
  802405:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802409:	75 40                	jne    80244b <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  80240b:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802410:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802415:	29 c2                	sub    %eax,%edx
  802417:	89 d0                	mov    %edx,%eax
  802419:	c1 e8 0c             	shr    $0xc,%eax
  80241c:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  80241f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802422:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802425:	76 0a                	jbe    802431 <smalloc+0x15c>
  802427:	b8 00 00 00 00       	mov    $0x0,%eax
  80242c:	e9 a9 01 00 00       	jmp    8025da <smalloc+0x305>
	bgin = uPag;
  802431:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802434:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  802437:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80243a:	c1 e0 0c             	shl    $0xc,%eax
  80243d:	89 c2                	mov    %eax,%edx
  80243f:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802444:	01 d0                	add    %edx,%eax
  802446:	a3 4c 50 90 00       	mov    %eax,0x90504c
}
	areaSize[bgin]=need;
  80244b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80244e:	8b 55 d0             	mov    -0x30(%ebp),%edx
  802451:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin]=AREA_USED;
  802458:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80245b:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  802462:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  802466:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802469:	05 00 00 08 00       	add    $0x80000,%eax
  80246e:	c1 e0 0c             	shl    $0xc,%eax
  802471:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  802474:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802477:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  80247b:	52                   	push   %edx
  80247c:	50                   	push   %eax
  80247d:	ff 75 0c             	pushl  0xc(%ebp)
  802480:	ff 75 08             	pushl  0x8(%ebp)
  802483:	e8 2f 08 00 00       	call   802cb7 <sys_create_shared_object>
  802488:	83 c4 10             	add    $0x10,%esp
  80248b:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  80248e:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802492:	0f 89 3f 01 00 00    	jns    8025d7 <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  802498:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80249b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8024a2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  8024a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024a8:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8024af:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8024b3:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8024b8:	05 00 00 00 80       	add    $0x80000000,%eax
  8024bd:	c1 e8 0c             	shr    $0xc,%eax
  8024c0:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  8024c3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8024c6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024c9:	01 d0                	add    %edx,%eax
  8024cb:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  8024ce:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8024d1:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8024d4:	73 45                	jae    80251b <smalloc+0x246>
  8024d6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8024d9:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8024e0:	83 f8 02             	cmp    $0x2,%eax
  8024e3:	75 36                	jne    80251b <smalloc+0x246>
				n +=areaSize[next];
  8024e5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8024e8:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8024ef:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  8024f2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8024f5:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8024fc:	00 00 00 00 
				areaState[next] = AREA_NONE;
  802500:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802503:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80250a:	00 00 00 00 
                areaSize[bgin] = n; }
  80250e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802511:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802514:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			    uint32 pre = NO_AREA;
  80251b:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  802522:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  802529:	eb 13                	jmp    80253e <smalloc+0x269>
				pre = scann;
  80252b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80252e:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  802531:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802534:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80253b:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  80253e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802541:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802544:	72 e5                	jb     80252b <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  802546:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  80254a:	74 4b                	je     802597 <smalloc+0x2c2>
  80254c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80254f:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802556:	83 f8 02             	cmp    $0x2,%eax
  802559:	75 3c                	jne    802597 <smalloc+0x2c2>
				n+=areaSize[pre];
  80255b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80255e:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802565:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  802568:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80256b:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802572:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  802576:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802579:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802580:	00 00 00 00 
				areaSize[pre] = n;
  802584:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802587:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80258a:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
				bgin = pre;
  802591:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802594:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  802597:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80259a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80259d:	01 d0                	add    %edx,%eax
  80259f:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8025a2:	75 2c                	jne    8025d0 <smalloc+0x2fb>
				areaSize[bgin]= 0;
  8025a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025a7:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8025ae:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  8025b2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025b5:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8025bc:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  8025c0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025c3:	05 00 00 08 00       	add    $0x80000,%eax
  8025c8:	c1 e0 0c             	shl    $0xc,%eax
  8025cb:	a3 4c 50 90 00       	mov    %eax,0x90504c
			return NULL; }
  8025d0:	b8 00 00 00 00       	mov    $0x0,%eax
  8025d5:	eb 03                	jmp    8025da <smalloc+0x305>
	return (void*)address;
  8025d7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  8025da:	c9                   	leave  
  8025db:	c3                   	ret    

008025dc <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  8025dc:	55                   	push   %ebp
  8025dd:	89 e5                	mov    %esp,%ebp
  8025df:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8025e2:	e8 7c f8 ff ff       	call   801e63 <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  8025e7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8025eb:	75 0a                	jne    8025f7 <sget+0x1b>
  8025ed:	b8 00 00 00 00       	mov    $0x0,%eax
  8025f2:	e9 08 03 00 00       	jmp    8028ff <sget+0x323>
	int size = 0;
  8025f7:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8025fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802601:	83 ec 04             	sub    $0x4,%esp
  802604:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  802607:	52                   	push   %edx
  802608:	ff 75 0c             	pushl  0xc(%ebp)
  80260b:	50                   	push   %eax
  80260c:	e8 d0 06 00 00       	call   802ce1 <sys_get_share_info>
  802611:	83 c4 10             	add    $0x10,%esp
  802614:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  802617:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80261b:	78 07                	js     802624 <sget+0x48>
  80261d:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  802620:	85 c0                	test   %eax,%eax
  802622:	7f 0a                	jg     80262e <sget+0x52>
  802624:	b8 00 00 00 00       	mov    $0x0,%eax
  802629:	e9 d1 02 00 00       	jmp    8028ff <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  80262e:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  802635:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  802638:	89 c2                	mov    %eax,%edx
  80263a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80263d:	01 d0                	add    %edx,%eax
  80263f:	48                   	dec    %eax
  802640:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802643:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802646:	ba 00 00 00 00       	mov    $0x0,%edx
  80264b:	f7 75 d4             	divl   -0x2c(%ebp)
  80264e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802651:	29 d0                	sub    %edx,%eax
  802653:	c1 e8 0c             	shr    $0xc,%eax
  802656:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802659:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80265e:	05 00 00 00 80       	add    $0x80000000,%eax
  802663:	c1 e8 0c             	shr    $0xc,%eax
  802666:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  802669:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  802670:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  802677:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  80267e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  802685:	eb 64                	jmp    8026eb <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  802687:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80268a:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802691:	83 f8 02             	cmp    $0x2,%eax
  802694:	75 48                	jne    8026de <sget+0x102>
		if (areaSize[i]==need) {
  802696:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802699:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8026a0:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8026a3:	75 08                	jne    8026ad <sget+0xd1>
			bgin =i;
  8026a5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8026a8:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  8026ab:	eb 46                	jmp    8026f3 <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  8026ad:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8026b0:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8026b7:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8026ba:	76 22                	jbe    8026de <sget+0x102>
  8026bc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8026bf:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8026c6:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8026c9:	76 13                	jbe    8026de <sget+0x102>
			gindex = i;
  8026cb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8026ce:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  8026d1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8026d4:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8026db:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  8026de:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8026e1:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8026e8:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  8026eb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8026ee:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8026f1:	72 94                	jb     802687 <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  8026f3:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8026f7:	75 36                	jne    80272f <sget+0x153>
  8026f9:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8026fd:	74 30                	je     80272f <sget+0x153>
	 bgin = gindex;
  8026ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802702:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  802705:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802708:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80270b:	01 c2                	add    %eax,%edx
  80270d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802710:	2b 45 cc             	sub    -0x34(%ebp),%eax
  802713:	89 04 95 40 50 80 00 	mov    %eax,0x805040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  80271a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80271d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802720:	01 d0                	add    %edx,%eax
  802722:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  802729:	02 00 00 00 
  80272d:	eb 46                	jmp    802775 <sget+0x199>
  80272f:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802733:	75 40                	jne    802775 <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  802735:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80273a:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80273f:	29 c2                	sub    %eax,%edx
  802741:	89 d0                	mov    %edx,%eax
  802743:	c1 e8 0c             	shr    $0xc,%eax
  802746:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  802749:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80274c:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  80274f:	76 0a                	jbe    80275b <sget+0x17f>
  802751:	b8 00 00 00 00       	mov    $0x0,%eax
  802756:	e9 a4 01 00 00       	jmp    8028ff <sget+0x323>
		bgin = usPag;
  80275b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80275e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  802761:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802764:	c1 e0 0c             	shl    $0xc,%eax
  802767:	89 c2                	mov    %eax,%edx
  802769:	a1 4c 50 90 00       	mov    0x90504c,%eax
  80276e:	01 d0                	add    %edx,%eax
  802770:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
	areaSize[bgin] = need;
  802775:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802778:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80277b:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	areaState[bgin] = AREA_USED;
  802782:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802785:	c7 04 85 40 50 88 00 	movl   $0x1,0x885040(,%eax,4)
  80278c:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  802790:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802793:	05 00 00 08 00       	add    $0x80000,%eax
  802798:	c1 e0 0c             	shl    $0xc,%eax
  80279b:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  80279e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027a1:	83 ec 08             	sub    $0x8,%esp
  8027a4:	50                   	push   %eax
  8027a5:	ff 75 d8             	pushl  -0x28(%ebp)
  8027a8:	e8 52 05 00 00       	call   802cff <sys_get_shared_object>
  8027ad:	83 c4 10             	add    $0x10,%esp
  8027b0:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  8027b3:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8027b7:	0f 89 3f 01 00 00    	jns    8028fc <sget+0x320>
		uint32 n = areaSize[bgin];
  8027bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027c0:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8027c7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  8027ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027cd:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  8027d4:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8027d8:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8027dd:	05 00 00 00 80       	add    $0x80000000,%eax
  8027e2:	c1 e8 0c             	shr    $0xc,%eax
  8027e5:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  8027e8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027eb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027ee:	01 d0                	add    %edx,%eax
  8027f0:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  8027f3:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8027f6:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8027f9:	73 45                	jae    802840 <sget+0x264>
  8027fb:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8027fe:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802805:	83 f8 02             	cmp    $0x2,%eax
  802808:	75 36                	jne    802840 <sget+0x264>
		n += areaSize[next];
  80280a:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80280d:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802814:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  802817:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80281a:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802821:	00 00 00 00 
			areaState[next] = AREA_NONE;
  802825:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802828:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  80282f:	00 00 00 00 
			areaSize[bgin] = n;}
  802833:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802836:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802839:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		uint32 pre = NO_AREA;
  802840:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  802847:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  80284e:	eb 13                	jmp    802863 <sget+0x287>
			 pre=scann;
  802850:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802853:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  802856:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802859:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802860:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  802863:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802866:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802869:	72 e5                	jb     802850 <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  80286b:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  80286f:	74 4b                	je     8028bc <sget+0x2e0>
  802871:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802874:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  80287b:	83 f8 02             	cmp    $0x2,%eax
  80287e:	75 3c                	jne    8028bc <sget+0x2e0>
			n += areaSize[pre];
  802880:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802883:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80288a:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  80288d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802890:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802897:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  80289b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80289e:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8028a5:	00 00 00 00 
			areaSize[pre]=n;
  8028a9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8028ac:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8028af:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
			bgin = pre;}
  8028b6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8028b9:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  8028bc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028bf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028c2:	01 d0                	add    %edx,%eax
  8028c4:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8028c7:	75 2c                	jne    8028f5 <sget+0x319>
			areaSize[bgin] = 0;
  8028c9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028cc:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8028d3:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  8028d7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028da:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8028e1:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  8028e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028e8:	05 00 00 08 00       	add    $0x80000,%eax
  8028ed:	c1 e0 0c             	shl    $0xc,%eax
  8028f0:	a3 4c 50 90 00       	mov    %eax,0x90504c
		return NULL;
  8028f5:	b8 00 00 00 00       	mov    $0x0,%eax
  8028fa:	eb 03                	jmp    8028ff <sget+0x323>
	}
	    return (void*)address;
  8028fc:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  8028ff:	c9                   	leave  
  802900:	c3                   	ret    

00802901 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802901:	55                   	push   %ebp
  802902:	89 e5                	mov    %esp,%ebp
  802904:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  802907:	8b 45 08             	mov    0x8(%ebp),%eax
  80290a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  80290d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802910:	85 c0                	test   %eax,%eax
  802912:	79 16                	jns    80292a <sfree+0x29>
  802914:	a1 4c 50 90 00       	mov    0x90504c,%eax
  802919:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  80291c:	73 0c                	jae    80292a <sfree+0x29>
  80291e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802921:	25 ff 0f 00 00       	and    $0xfff,%eax
  802926:	85 c0                	test   %eax,%eax
  802928:	74 17                	je     802941 <sfree+0x40>
  80292a:	83 ec 04             	sub    $0x4,%esp
  80292d:	68 be 44 80 00       	push   $0x8044be
  802932:	68 4e 01 00 00       	push   $0x14e
  802937:	68 b2 44 80 00       	push   $0x8044b2
  80293c:	e8 51 0f 00 00       	call   803892 <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  802941:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802944:	05 00 00 00 80       	add    $0x80000000,%eax
  802949:	c1 e8 0c             	shr    $0xc,%eax
  80294c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  80294f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802952:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802959:	83 f8 01             	cmp    $0x1,%eax
  80295c:	74 17                	je     802975 <sfree+0x74>
  80295e:	83 ec 04             	sub    $0x4,%esp
  802961:	68 be 44 80 00       	push   $0x8044be
  802966:	68 50 01 00 00       	push   $0x150
  80296b:	68 b2 44 80 00       	push   $0x8044b2
  802970:	e8 1d 0f 00 00       	call   803892 <_panic>
	sys_delete_shared_object(0, virtual_address);
  802975:	83 ec 08             	sub    $0x8,%esp
  802978:	ff 75 08             	pushl  0x8(%ebp)
  80297b:	6a 00                	push   $0x0
  80297d:	e8 9a 03 00 00       	call   802d1c <sys_delete_shared_object>
  802982:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  802985:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802988:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  80298f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  802992:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802995:	c7 04 85 40 50 88 00 	movl   $0x2,0x885040(,%eax,4)
  80299c:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8029a0:	a1 4c 50 90 00       	mov    0x90504c,%eax
  8029a5:	05 00 00 00 80       	add    $0x80000000,%eax
  8029aa:	c1 e8 0c             	shr    $0xc,%eax
  8029ad:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  8029b0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029b6:	01 d0                	add    %edx,%eax
  8029b8:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  8029bb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8029be:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8029c1:	73 45                	jae    802a08 <sfree+0x107>
  8029c3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8029c6:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  8029cd:	83 f8 02             	cmp    $0x2,%eax
  8029d0:	75 36                	jne    802a08 <sfree+0x107>
			n += areaSize[next];
  8029d2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8029d5:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  8029dc:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  8029df:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8029e2:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  8029e9:	00 00 00 00 
			areaState[next] = AREA_NONE;
  8029ed:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8029f0:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  8029f7:	00 00 00 00 
			areaSize[start] = n;
  8029fb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029fe:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a01:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  802a08:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  802a0f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  802a16:	eb 13                	jmp    802a2b <sfree+0x12a>
		prev = k;
  802a18:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802a1b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  802a1e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802a21:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802a28:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  802a2b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802a2e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802a31:	72 e5                	jb     802a18 <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  802a33:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  802a37:	74 4b                	je     802a84 <sfree+0x183>
  802a39:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a3c:	8b 04 85 40 50 88 00 	mov    0x885040(,%eax,4),%eax
  802a43:	83 f8 02             	cmp    $0x2,%eax
  802a46:	75 3c                	jne    802a84 <sfree+0x183>
		n += areaSize[prev];
  802a48:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a4b:	8b 04 85 40 50 80 00 	mov    0x805040(,%eax,4),%eax
  802a52:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  802a55:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a58:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802a5f:	00 00 00 00 
		areaState[start] = AREA_NONE;
  802a63:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a66:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802a6d:	00 00 00 00 
		areaSize[prev] = n;
  802a71:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a74:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a77:	89 14 85 40 50 80 00 	mov    %edx,0x805040(,%eax,4)
		start = prev;
  802a7e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a81:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  802a84:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a87:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a8a:	01 d0                	add    %edx,%eax
  802a8c:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802a8f:	75 2c                	jne    802abd <sfree+0x1bc>
		areaSize[start] = 0;
  802a91:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a94:	c7 04 85 40 50 80 00 	movl   $0x0,0x805040(,%eax,4)
  802a9b:	00 00 00 00 
		areaState[start] = AREA_NONE;
  802a9f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802aa2:	c7 04 85 40 50 88 00 	movl   $0x0,0x885040(,%eax,4)
  802aa9:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  802aad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ab0:	05 00 00 08 00       	add    $0x80000,%eax
  802ab5:	c1 e0 0c             	shl    $0xc,%eax
  802ab8:	a3 4c 50 90 00       	mov    %eax,0x90504c
	}
}
  802abd:	90                   	nop
  802abe:	c9                   	leave  
  802abf:	c3                   	ret    

00802ac0 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802ac0:	55                   	push   %ebp
  802ac1:	89 e5                	mov    %esp,%ebp
  802ac3:	57                   	push   %edi
  802ac4:	56                   	push   %esi
  802ac5:	53                   	push   %ebx
  802ac6:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802ac9:	8b 45 08             	mov    0x8(%ebp),%eax
  802acc:	8b 55 0c             	mov    0xc(%ebp),%edx
  802acf:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802ad2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802ad5:	8b 7d 18             	mov    0x18(%ebp),%edi
  802ad8:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802adb:	cd 30                	int    $0x30
  802add:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802ae0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802ae3:	83 c4 10             	add    $0x10,%esp
  802ae6:	5b                   	pop    %ebx
  802ae7:	5e                   	pop    %esi
  802ae8:	5f                   	pop    %edi
  802ae9:	5d                   	pop    %ebp
  802aea:	c3                   	ret    

00802aeb <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802aeb:	55                   	push   %ebp
  802aec:	89 e5                	mov    %esp,%ebp
  802aee:	83 ec 04             	sub    $0x4,%esp
  802af1:	8b 45 10             	mov    0x10(%ebp),%eax
  802af4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802af7:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802afa:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802afe:	8b 45 08             	mov    0x8(%ebp),%eax
  802b01:	6a 00                	push   $0x0
  802b03:	51                   	push   %ecx
  802b04:	52                   	push   %edx
  802b05:	ff 75 0c             	pushl  0xc(%ebp)
  802b08:	50                   	push   %eax
  802b09:	6a 00                	push   $0x0
  802b0b:	e8 b0 ff ff ff       	call   802ac0 <syscall>
  802b10:	83 c4 18             	add    $0x18,%esp
}
  802b13:	90                   	nop
  802b14:	c9                   	leave  
  802b15:	c3                   	ret    

00802b16 <sys_cgetc>:

int
sys_cgetc(void)
{
  802b16:	55                   	push   %ebp
  802b17:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802b19:	6a 00                	push   $0x0
  802b1b:	6a 00                	push   $0x0
  802b1d:	6a 00                	push   $0x0
  802b1f:	6a 00                	push   $0x0
  802b21:	6a 00                	push   $0x0
  802b23:	6a 02                	push   $0x2
  802b25:	e8 96 ff ff ff       	call   802ac0 <syscall>
  802b2a:	83 c4 18             	add    $0x18,%esp
}
  802b2d:	c9                   	leave  
  802b2e:	c3                   	ret    

00802b2f <sys_lock_cons>:

void sys_lock_cons(void)
{
  802b2f:	55                   	push   %ebp
  802b30:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802b32:	6a 00                	push   $0x0
  802b34:	6a 00                	push   $0x0
  802b36:	6a 00                	push   $0x0
  802b38:	6a 00                	push   $0x0
  802b3a:	6a 00                	push   $0x0
  802b3c:	6a 03                	push   $0x3
  802b3e:	e8 7d ff ff ff       	call   802ac0 <syscall>
  802b43:	83 c4 18             	add    $0x18,%esp
}
  802b46:	90                   	nop
  802b47:	c9                   	leave  
  802b48:	c3                   	ret    

00802b49 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802b49:	55                   	push   %ebp
  802b4a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802b4c:	6a 00                	push   $0x0
  802b4e:	6a 00                	push   $0x0
  802b50:	6a 00                	push   $0x0
  802b52:	6a 00                	push   $0x0
  802b54:	6a 00                	push   $0x0
  802b56:	6a 04                	push   $0x4
  802b58:	e8 63 ff ff ff       	call   802ac0 <syscall>
  802b5d:	83 c4 18             	add    $0x18,%esp
}
  802b60:	90                   	nop
  802b61:	c9                   	leave  
  802b62:	c3                   	ret    

00802b63 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802b63:	55                   	push   %ebp
  802b64:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802b66:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b69:	8b 45 08             	mov    0x8(%ebp),%eax
  802b6c:	6a 00                	push   $0x0
  802b6e:	6a 00                	push   $0x0
  802b70:	6a 00                	push   $0x0
  802b72:	52                   	push   %edx
  802b73:	50                   	push   %eax
  802b74:	6a 08                	push   $0x8
  802b76:	e8 45 ff ff ff       	call   802ac0 <syscall>
  802b7b:	83 c4 18             	add    $0x18,%esp
}
  802b7e:	c9                   	leave  
  802b7f:	c3                   	ret    

00802b80 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802b80:	55                   	push   %ebp
  802b81:	89 e5                	mov    %esp,%ebp
  802b83:	56                   	push   %esi
  802b84:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802b85:	8b 75 18             	mov    0x18(%ebp),%esi
  802b88:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802b8b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802b8e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b91:	8b 45 08             	mov    0x8(%ebp),%eax
  802b94:	56                   	push   %esi
  802b95:	53                   	push   %ebx
  802b96:	51                   	push   %ecx
  802b97:	52                   	push   %edx
  802b98:	50                   	push   %eax
  802b99:	6a 09                	push   $0x9
  802b9b:	e8 20 ff ff ff       	call   802ac0 <syscall>
  802ba0:	83 c4 18             	add    $0x18,%esp
}
  802ba3:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802ba6:	5b                   	pop    %ebx
  802ba7:	5e                   	pop    %esi
  802ba8:	5d                   	pop    %ebp
  802ba9:	c3                   	ret    

00802baa <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802baa:	55                   	push   %ebp
  802bab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802bad:	6a 00                	push   $0x0
  802baf:	6a 00                	push   $0x0
  802bb1:	6a 00                	push   $0x0
  802bb3:	6a 00                	push   $0x0
  802bb5:	ff 75 08             	pushl  0x8(%ebp)
  802bb8:	6a 0a                	push   $0xa
  802bba:	e8 01 ff ff ff       	call   802ac0 <syscall>
  802bbf:	83 c4 18             	add    $0x18,%esp
}
  802bc2:	c9                   	leave  
  802bc3:	c3                   	ret    

00802bc4 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802bc4:	55                   	push   %ebp
  802bc5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802bc7:	6a 00                	push   $0x0
  802bc9:	6a 00                	push   $0x0
  802bcb:	6a 00                	push   $0x0
  802bcd:	ff 75 0c             	pushl  0xc(%ebp)
  802bd0:	ff 75 08             	pushl  0x8(%ebp)
  802bd3:	6a 0b                	push   $0xb
  802bd5:	e8 e6 fe ff ff       	call   802ac0 <syscall>
  802bda:	83 c4 18             	add    $0x18,%esp
}
  802bdd:	c9                   	leave  
  802bde:	c3                   	ret    

00802bdf <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802bdf:	55                   	push   %ebp
  802be0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802be2:	6a 00                	push   $0x0
  802be4:	6a 00                	push   $0x0
  802be6:	6a 00                	push   $0x0
  802be8:	6a 00                	push   $0x0
  802bea:	6a 00                	push   $0x0
  802bec:	6a 0c                	push   $0xc
  802bee:	e8 cd fe ff ff       	call   802ac0 <syscall>
  802bf3:	83 c4 18             	add    $0x18,%esp
}
  802bf6:	c9                   	leave  
  802bf7:	c3                   	ret    

00802bf8 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802bf8:	55                   	push   %ebp
  802bf9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802bfb:	6a 00                	push   $0x0
  802bfd:	6a 00                	push   $0x0
  802bff:	6a 00                	push   $0x0
  802c01:	6a 00                	push   $0x0
  802c03:	6a 00                	push   $0x0
  802c05:	6a 0d                	push   $0xd
  802c07:	e8 b4 fe ff ff       	call   802ac0 <syscall>
  802c0c:	83 c4 18             	add    $0x18,%esp
}
  802c0f:	c9                   	leave  
  802c10:	c3                   	ret    

00802c11 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802c11:	55                   	push   %ebp
  802c12:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802c14:	6a 00                	push   $0x0
  802c16:	6a 00                	push   $0x0
  802c18:	6a 00                	push   $0x0
  802c1a:	6a 00                	push   $0x0
  802c1c:	6a 00                	push   $0x0
  802c1e:	6a 0e                	push   $0xe
  802c20:	e8 9b fe ff ff       	call   802ac0 <syscall>
  802c25:	83 c4 18             	add    $0x18,%esp
}
  802c28:	c9                   	leave  
  802c29:	c3                   	ret    

00802c2a <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802c2a:	55                   	push   %ebp
  802c2b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802c2d:	6a 00                	push   $0x0
  802c2f:	6a 00                	push   $0x0
  802c31:	6a 00                	push   $0x0
  802c33:	6a 00                	push   $0x0
  802c35:	6a 00                	push   $0x0
  802c37:	6a 0f                	push   $0xf
  802c39:	e8 82 fe ff ff       	call   802ac0 <syscall>
  802c3e:	83 c4 18             	add    $0x18,%esp
}
  802c41:	c9                   	leave  
  802c42:	c3                   	ret    

00802c43 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802c43:	55                   	push   %ebp
  802c44:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802c46:	6a 00                	push   $0x0
  802c48:	6a 00                	push   $0x0
  802c4a:	6a 00                	push   $0x0
  802c4c:	6a 00                	push   $0x0
  802c4e:	ff 75 08             	pushl  0x8(%ebp)
  802c51:	6a 10                	push   $0x10
  802c53:	e8 68 fe ff ff       	call   802ac0 <syscall>
  802c58:	83 c4 18             	add    $0x18,%esp
}
  802c5b:	c9                   	leave  
  802c5c:	c3                   	ret    

00802c5d <sys_scarce_memory>:

void sys_scarce_memory()
{
  802c5d:	55                   	push   %ebp
  802c5e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802c60:	6a 00                	push   $0x0
  802c62:	6a 00                	push   $0x0
  802c64:	6a 00                	push   $0x0
  802c66:	6a 00                	push   $0x0
  802c68:	6a 00                	push   $0x0
  802c6a:	6a 11                	push   $0x11
  802c6c:	e8 4f fe ff ff       	call   802ac0 <syscall>
  802c71:	83 c4 18             	add    $0x18,%esp
}
  802c74:	90                   	nop
  802c75:	c9                   	leave  
  802c76:	c3                   	ret    

00802c77 <sys_cputc>:

void
sys_cputc(const char c)
{
  802c77:	55                   	push   %ebp
  802c78:	89 e5                	mov    %esp,%ebp
  802c7a:	83 ec 04             	sub    $0x4,%esp
  802c7d:	8b 45 08             	mov    0x8(%ebp),%eax
  802c80:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802c83:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802c87:	6a 00                	push   $0x0
  802c89:	6a 00                	push   $0x0
  802c8b:	6a 00                	push   $0x0
  802c8d:	6a 00                	push   $0x0
  802c8f:	50                   	push   %eax
  802c90:	6a 01                	push   $0x1
  802c92:	e8 29 fe ff ff       	call   802ac0 <syscall>
  802c97:	83 c4 18             	add    $0x18,%esp
}
  802c9a:	90                   	nop
  802c9b:	c9                   	leave  
  802c9c:	c3                   	ret    

00802c9d <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802c9d:	55                   	push   %ebp
  802c9e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802ca0:	6a 00                	push   $0x0
  802ca2:	6a 00                	push   $0x0
  802ca4:	6a 00                	push   $0x0
  802ca6:	6a 00                	push   $0x0
  802ca8:	6a 00                	push   $0x0
  802caa:	6a 14                	push   $0x14
  802cac:	e8 0f fe ff ff       	call   802ac0 <syscall>
  802cb1:	83 c4 18             	add    $0x18,%esp
}
  802cb4:	90                   	nop
  802cb5:	c9                   	leave  
  802cb6:	c3                   	ret    

00802cb7 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802cb7:	55                   	push   %ebp
  802cb8:	89 e5                	mov    %esp,%ebp
  802cba:	83 ec 04             	sub    $0x4,%esp
  802cbd:	8b 45 10             	mov    0x10(%ebp),%eax
  802cc0:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802cc3:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802cc6:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802cca:	8b 45 08             	mov    0x8(%ebp),%eax
  802ccd:	6a 00                	push   $0x0
  802ccf:	51                   	push   %ecx
  802cd0:	52                   	push   %edx
  802cd1:	ff 75 0c             	pushl  0xc(%ebp)
  802cd4:	50                   	push   %eax
  802cd5:	6a 15                	push   $0x15
  802cd7:	e8 e4 fd ff ff       	call   802ac0 <syscall>
  802cdc:	83 c4 18             	add    $0x18,%esp
}
  802cdf:	c9                   	leave  
  802ce0:	c3                   	ret    

00802ce1 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802ce1:	55                   	push   %ebp
  802ce2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802ce4:	8b 55 10             	mov    0x10(%ebp),%edx
  802ce7:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cea:	6a 00                	push   $0x0
  802cec:	6a 00                	push   $0x0
  802cee:	52                   	push   %edx
  802cef:	50                   	push   %eax
  802cf0:	ff 75 08             	pushl  0x8(%ebp)
  802cf3:	6a 16                	push   $0x16
  802cf5:	e8 c6 fd ff ff       	call   802ac0 <syscall>
  802cfa:	83 c4 18             	add    $0x18,%esp
}
  802cfd:	c9                   	leave  
  802cfe:	c3                   	ret    

00802cff <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802cff:	55                   	push   %ebp
  802d00:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802d02:	8b 55 0c             	mov    0xc(%ebp),%edx
  802d05:	8b 45 08             	mov    0x8(%ebp),%eax
  802d08:	6a 00                	push   $0x0
  802d0a:	6a 00                	push   $0x0
  802d0c:	6a 00                	push   $0x0
  802d0e:	52                   	push   %edx
  802d0f:	50                   	push   %eax
  802d10:	6a 17                	push   $0x17
  802d12:	e8 a9 fd ff ff       	call   802ac0 <syscall>
  802d17:	83 c4 18             	add    $0x18,%esp
}
  802d1a:	c9                   	leave  
  802d1b:	c3                   	ret    

00802d1c <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802d1c:	55                   	push   %ebp
  802d1d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802d1f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802d22:	8b 45 08             	mov    0x8(%ebp),%eax
  802d25:	6a 00                	push   $0x0
  802d27:	6a 00                	push   $0x0
  802d29:	6a 00                	push   $0x0
  802d2b:	52                   	push   %edx
  802d2c:	50                   	push   %eax
  802d2d:	6a 18                	push   $0x18
  802d2f:	e8 8c fd ff ff       	call   802ac0 <syscall>
  802d34:	83 c4 18             	add    $0x18,%esp
}
  802d37:	c9                   	leave  
  802d38:	c3                   	ret    

00802d39 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802d39:	55                   	push   %ebp
  802d3a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802d3c:	8b 45 08             	mov    0x8(%ebp),%eax
  802d3f:	6a 00                	push   $0x0
  802d41:	ff 75 14             	pushl  0x14(%ebp)
  802d44:	ff 75 10             	pushl  0x10(%ebp)
  802d47:	ff 75 0c             	pushl  0xc(%ebp)
  802d4a:	50                   	push   %eax
  802d4b:	6a 19                	push   $0x19
  802d4d:	e8 6e fd ff ff       	call   802ac0 <syscall>
  802d52:	83 c4 18             	add    $0x18,%esp
}
  802d55:	c9                   	leave  
  802d56:	c3                   	ret    

00802d57 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802d57:	55                   	push   %ebp
  802d58:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802d5a:	8b 45 08             	mov    0x8(%ebp),%eax
  802d5d:	6a 00                	push   $0x0
  802d5f:	6a 00                	push   $0x0
  802d61:	6a 00                	push   $0x0
  802d63:	6a 00                	push   $0x0
  802d65:	50                   	push   %eax
  802d66:	6a 1a                	push   $0x1a
  802d68:	e8 53 fd ff ff       	call   802ac0 <syscall>
  802d6d:	83 c4 18             	add    $0x18,%esp
}
  802d70:	90                   	nop
  802d71:	c9                   	leave  
  802d72:	c3                   	ret    

00802d73 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802d73:	55                   	push   %ebp
  802d74:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802d76:	8b 45 08             	mov    0x8(%ebp),%eax
  802d79:	6a 00                	push   $0x0
  802d7b:	6a 00                	push   $0x0
  802d7d:	6a 00                	push   $0x0
  802d7f:	6a 00                	push   $0x0
  802d81:	50                   	push   %eax
  802d82:	6a 1b                	push   $0x1b
  802d84:	e8 37 fd ff ff       	call   802ac0 <syscall>
  802d89:	83 c4 18             	add    $0x18,%esp
}
  802d8c:	c9                   	leave  
  802d8d:	c3                   	ret    

00802d8e <sys_getenvid>:

int32 sys_getenvid(void)
{
  802d8e:	55                   	push   %ebp
  802d8f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802d91:	6a 00                	push   $0x0
  802d93:	6a 00                	push   $0x0
  802d95:	6a 00                	push   $0x0
  802d97:	6a 00                	push   $0x0
  802d99:	6a 00                	push   $0x0
  802d9b:	6a 05                	push   $0x5
  802d9d:	e8 1e fd ff ff       	call   802ac0 <syscall>
  802da2:	83 c4 18             	add    $0x18,%esp
}
  802da5:	c9                   	leave  
  802da6:	c3                   	ret    

00802da7 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802da7:	55                   	push   %ebp
  802da8:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802daa:	6a 00                	push   $0x0
  802dac:	6a 00                	push   $0x0
  802dae:	6a 00                	push   $0x0
  802db0:	6a 00                	push   $0x0
  802db2:	6a 00                	push   $0x0
  802db4:	6a 06                	push   $0x6
  802db6:	e8 05 fd ff ff       	call   802ac0 <syscall>
  802dbb:	83 c4 18             	add    $0x18,%esp
}
  802dbe:	c9                   	leave  
  802dbf:	c3                   	ret    

00802dc0 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802dc0:	55                   	push   %ebp
  802dc1:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802dc3:	6a 00                	push   $0x0
  802dc5:	6a 00                	push   $0x0
  802dc7:	6a 00                	push   $0x0
  802dc9:	6a 00                	push   $0x0
  802dcb:	6a 00                	push   $0x0
  802dcd:	6a 07                	push   $0x7
  802dcf:	e8 ec fc ff ff       	call   802ac0 <syscall>
  802dd4:	83 c4 18             	add    $0x18,%esp
}
  802dd7:	c9                   	leave  
  802dd8:	c3                   	ret    

00802dd9 <sys_exit_env>:


void sys_exit_env(void)
{
  802dd9:	55                   	push   %ebp
  802dda:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802ddc:	6a 00                	push   $0x0
  802dde:	6a 00                	push   $0x0
  802de0:	6a 00                	push   $0x0
  802de2:	6a 00                	push   $0x0
  802de4:	6a 00                	push   $0x0
  802de6:	6a 1c                	push   $0x1c
  802de8:	e8 d3 fc ff ff       	call   802ac0 <syscall>
  802ded:	83 c4 18             	add    $0x18,%esp
}
  802df0:	90                   	nop
  802df1:	c9                   	leave  
  802df2:	c3                   	ret    

00802df3 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802df3:	55                   	push   %ebp
  802df4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802df6:	6a 00                	push   $0x0
  802df8:	6a 00                	push   $0x0
  802dfa:	ff 75 10             	pushl  0x10(%ebp)
  802dfd:	ff 75 0c             	pushl  0xc(%ebp)
  802e00:	ff 75 08             	pushl  0x8(%ebp)
  802e03:	6a 13                	push   $0x13
  802e05:	e8 b6 fc ff ff       	call   802ac0 <syscall>
  802e0a:	83 c4 18             	add    $0x18,%esp
	return ;
  802e0d:	90                   	nop
}
  802e0e:	c9                   	leave  
  802e0f:	c3                   	ret    

00802e10 <sys_rcr2>:
uint32 sys_rcr2()
{
  802e10:	55                   	push   %ebp
  802e11:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802e13:	6a 00                	push   $0x0
  802e15:	6a 00                	push   $0x0
  802e17:	6a 00                	push   $0x0
  802e19:	6a 00                	push   $0x0
  802e1b:	6a 00                	push   $0x0
  802e1d:	6a 1e                	push   $0x1e
  802e1f:	e8 9c fc ff ff       	call   802ac0 <syscall>
  802e24:	83 c4 18             	add    $0x18,%esp
}
  802e27:	c9                   	leave  
  802e28:	c3                   	ret    

00802e29 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802e29:	55                   	push   %ebp
  802e2a:	89 e5                	mov    %esp,%ebp
  802e2c:	83 ec 04             	sub    $0x4,%esp
  802e2f:	8b 45 08             	mov    0x8(%ebp),%eax
  802e32:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802e35:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802e39:	6a 00                	push   $0x0
  802e3b:	6a 00                	push   $0x0
  802e3d:	6a 00                	push   $0x0
  802e3f:	6a 00                	push   $0x0
  802e41:	50                   	push   %eax
  802e42:	6a 1f                	push   $0x1f
  802e44:	e8 77 fc ff ff       	call   802ac0 <syscall>
  802e49:	83 c4 18             	add    $0x18,%esp
	return ;
  802e4c:	90                   	nop
}
  802e4d:	c9                   	leave  
  802e4e:	c3                   	ret    

00802e4f <rsttst>:
void rsttst()
{
  802e4f:	55                   	push   %ebp
  802e50:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802e52:	6a 00                	push   $0x0
  802e54:	6a 00                	push   $0x0
  802e56:	6a 00                	push   $0x0
  802e58:	6a 00                	push   $0x0
  802e5a:	6a 00                	push   $0x0
  802e5c:	6a 21                	push   $0x21
  802e5e:	e8 5d fc ff ff       	call   802ac0 <syscall>
  802e63:	83 c4 18             	add    $0x18,%esp
	return ;
  802e66:	90                   	nop
}
  802e67:	c9                   	leave  
  802e68:	c3                   	ret    

00802e69 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802e69:	55                   	push   %ebp
  802e6a:	89 e5                	mov    %esp,%ebp
  802e6c:	83 ec 04             	sub    $0x4,%esp
  802e6f:	8b 45 14             	mov    0x14(%ebp),%eax
  802e72:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802e75:	8b 55 18             	mov    0x18(%ebp),%edx
  802e78:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802e7c:	52                   	push   %edx
  802e7d:	50                   	push   %eax
  802e7e:	ff 75 10             	pushl  0x10(%ebp)
  802e81:	ff 75 0c             	pushl  0xc(%ebp)
  802e84:	ff 75 08             	pushl  0x8(%ebp)
  802e87:	6a 20                	push   $0x20
  802e89:	e8 32 fc ff ff       	call   802ac0 <syscall>
  802e8e:	83 c4 18             	add    $0x18,%esp
	return ;
  802e91:	90                   	nop
}
  802e92:	c9                   	leave  
  802e93:	c3                   	ret    

00802e94 <chktst>:
void chktst(uint32 n)
{
  802e94:	55                   	push   %ebp
  802e95:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802e97:	6a 00                	push   $0x0
  802e99:	6a 00                	push   $0x0
  802e9b:	6a 00                	push   $0x0
  802e9d:	6a 00                	push   $0x0
  802e9f:	ff 75 08             	pushl  0x8(%ebp)
  802ea2:	6a 22                	push   $0x22
  802ea4:	e8 17 fc ff ff       	call   802ac0 <syscall>
  802ea9:	83 c4 18             	add    $0x18,%esp
	return ;
  802eac:	90                   	nop
}
  802ead:	c9                   	leave  
  802eae:	c3                   	ret    

00802eaf <inctst>:

void inctst()
{
  802eaf:	55                   	push   %ebp
  802eb0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802eb2:	6a 00                	push   $0x0
  802eb4:	6a 00                	push   $0x0
  802eb6:	6a 00                	push   $0x0
  802eb8:	6a 00                	push   $0x0
  802eba:	6a 00                	push   $0x0
  802ebc:	6a 23                	push   $0x23
  802ebe:	e8 fd fb ff ff       	call   802ac0 <syscall>
  802ec3:	83 c4 18             	add    $0x18,%esp
	return ;
  802ec6:	90                   	nop
}
  802ec7:	c9                   	leave  
  802ec8:	c3                   	ret    

00802ec9 <gettst>:
uint32 gettst()
{
  802ec9:	55                   	push   %ebp
  802eca:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802ecc:	6a 00                	push   $0x0
  802ece:	6a 00                	push   $0x0
  802ed0:	6a 00                	push   $0x0
  802ed2:	6a 00                	push   $0x0
  802ed4:	6a 00                	push   $0x0
  802ed6:	6a 24                	push   $0x24
  802ed8:	e8 e3 fb ff ff       	call   802ac0 <syscall>
  802edd:	83 c4 18             	add    $0x18,%esp
}
  802ee0:	c9                   	leave  
  802ee1:	c3                   	ret    

00802ee2 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802ee2:	55                   	push   %ebp
  802ee3:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802ee5:	6a 00                	push   $0x0
  802ee7:	6a 00                	push   $0x0
  802ee9:	6a 00                	push   $0x0
  802eeb:	6a 00                	push   $0x0
  802eed:	6a 00                	push   $0x0
  802eef:	6a 25                	push   $0x25
  802ef1:	e8 ca fb ff ff       	call   802ac0 <syscall>
  802ef6:	83 c4 18             	add    $0x18,%esp
  802ef9:	a3 48 50 90 00       	mov    %eax,0x905048
	return uheapPlaceStrategy ;
  802efe:	a1 48 50 90 00       	mov    0x905048,%eax
}
  802f03:	c9                   	leave  
  802f04:	c3                   	ret    

00802f05 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802f05:	55                   	push   %ebp
  802f06:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802f08:	8b 45 08             	mov    0x8(%ebp),%eax
  802f0b:	a3 48 50 90 00       	mov    %eax,0x905048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802f10:	6a 00                	push   $0x0
  802f12:	6a 00                	push   $0x0
  802f14:	6a 00                	push   $0x0
  802f16:	6a 00                	push   $0x0
  802f18:	ff 75 08             	pushl  0x8(%ebp)
  802f1b:	6a 26                	push   $0x26
  802f1d:	e8 9e fb ff ff       	call   802ac0 <syscall>
  802f22:	83 c4 18             	add    $0x18,%esp
	return ;
  802f25:	90                   	nop
}
  802f26:	c9                   	leave  
  802f27:	c3                   	ret    

00802f28 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802f28:	55                   	push   %ebp
  802f29:	89 e5                	mov    %esp,%ebp
  802f2b:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802f2c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802f2f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802f32:	8b 55 0c             	mov    0xc(%ebp),%edx
  802f35:	8b 45 08             	mov    0x8(%ebp),%eax
  802f38:	6a 00                	push   $0x0
  802f3a:	53                   	push   %ebx
  802f3b:	51                   	push   %ecx
  802f3c:	52                   	push   %edx
  802f3d:	50                   	push   %eax
  802f3e:	6a 27                	push   $0x27
  802f40:	e8 7b fb ff ff       	call   802ac0 <syscall>
  802f45:	83 c4 18             	add    $0x18,%esp
}
  802f48:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802f4b:	c9                   	leave  
  802f4c:	c3                   	ret    

00802f4d <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802f4d:	55                   	push   %ebp
  802f4e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802f50:	8b 55 0c             	mov    0xc(%ebp),%edx
  802f53:	8b 45 08             	mov    0x8(%ebp),%eax
  802f56:	6a 00                	push   $0x0
  802f58:	6a 00                	push   $0x0
  802f5a:	6a 00                	push   $0x0
  802f5c:	52                   	push   %edx
  802f5d:	50                   	push   %eax
  802f5e:	6a 28                	push   $0x28
  802f60:	e8 5b fb ff ff       	call   802ac0 <syscall>
  802f65:	83 c4 18             	add    $0x18,%esp
}
  802f68:	c9                   	leave  
  802f69:	c3                   	ret    

00802f6a <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802f6a:	55                   	push   %ebp
  802f6b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802f6d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802f70:	8b 55 0c             	mov    0xc(%ebp),%edx
  802f73:	8b 45 08             	mov    0x8(%ebp),%eax
  802f76:	6a 00                	push   $0x0
  802f78:	51                   	push   %ecx
  802f79:	ff 75 10             	pushl  0x10(%ebp)
  802f7c:	52                   	push   %edx
  802f7d:	50                   	push   %eax
  802f7e:	6a 29                	push   $0x29
  802f80:	e8 3b fb ff ff       	call   802ac0 <syscall>
  802f85:	83 c4 18             	add    $0x18,%esp
}
  802f88:	c9                   	leave  
  802f89:	c3                   	ret    

00802f8a <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802f8a:	55                   	push   %ebp
  802f8b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802f8d:	6a 00                	push   $0x0
  802f8f:	6a 00                	push   $0x0
  802f91:	ff 75 10             	pushl  0x10(%ebp)
  802f94:	ff 75 0c             	pushl  0xc(%ebp)
  802f97:	ff 75 08             	pushl  0x8(%ebp)
  802f9a:	6a 12                	push   $0x12
  802f9c:	e8 1f fb ff ff       	call   802ac0 <syscall>
  802fa1:	83 c4 18             	add    $0x18,%esp
	return ;
  802fa4:	90                   	nop
}
  802fa5:	c9                   	leave  
  802fa6:	c3                   	ret    

00802fa7 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802fa7:	55                   	push   %ebp
  802fa8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802faa:	8b 55 0c             	mov    0xc(%ebp),%edx
  802fad:	8b 45 08             	mov    0x8(%ebp),%eax
  802fb0:	6a 00                	push   $0x0
  802fb2:	6a 00                	push   $0x0
  802fb4:	6a 00                	push   $0x0
  802fb6:	52                   	push   %edx
  802fb7:	50                   	push   %eax
  802fb8:	6a 2a                	push   $0x2a
  802fba:	e8 01 fb ff ff       	call   802ac0 <syscall>
  802fbf:	83 c4 18             	add    $0x18,%esp
	return;
  802fc2:	90                   	nop
}
  802fc3:	c9                   	leave  
  802fc4:	c3                   	ret    

00802fc5 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802fc5:	55                   	push   %ebp
  802fc6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802fc8:	6a 00                	push   $0x0
  802fca:	6a 00                	push   $0x0
  802fcc:	6a 00                	push   $0x0
  802fce:	6a 00                	push   $0x0
  802fd0:	6a 00                	push   $0x0
  802fd2:	6a 2b                	push   $0x2b
  802fd4:	e8 e7 fa ff ff       	call   802ac0 <syscall>
  802fd9:	83 c4 18             	add    $0x18,%esp
}
  802fdc:	c9                   	leave  
  802fdd:	c3                   	ret    

00802fde <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802fde:	55                   	push   %ebp
  802fdf:	89 e5                	mov    %esp,%ebp
  802fe1:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802fe4:	83 ec 04             	sub    $0x4,%esp
  802fe7:	68 d6 44 80 00       	push   $0x8044d6
  802fec:	68 0a 01 00 00       	push   $0x10a
  802ff1:	68 e6 44 80 00       	push   $0x8044e6
  802ff6:	e8 97 08 00 00       	call   803892 <_panic>

00802ffb <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802ffb:	55                   	push   %ebp
  802ffc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802ffe:	6a 00                	push   $0x0
  803000:	6a 00                	push   $0x0
  803002:	6a 00                	push   $0x0
  803004:	ff 75 0c             	pushl  0xc(%ebp)
  803007:	ff 75 08             	pushl  0x8(%ebp)
  80300a:	6a 33                	push   $0x33
  80300c:	e8 af fa ff ff       	call   802ac0 <syscall>
  803011:	83 c4 18             	add    $0x18,%esp
	return;
  803014:	90                   	nop
}
  803015:	c9                   	leave  
  803016:	c3                   	ret    

00803017 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803017:	55                   	push   %ebp
  803018:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80301a:	6a 00                	push   $0x0
  80301c:	6a 00                	push   $0x0
  80301e:	6a 00                	push   $0x0
  803020:	ff 75 0c             	pushl  0xc(%ebp)
  803023:	ff 75 08             	pushl  0x8(%ebp)
  803026:	6a 34                	push   $0x34
  803028:	e8 93 fa ff ff       	call   802ac0 <syscall>
  80302d:	83 c4 18             	add    $0x18,%esp
	return ;
  803030:	90                   	nop
}
  803031:	c9                   	leave  
  803032:	c3                   	ret    

00803033 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803033:	55                   	push   %ebp
  803034:	89 e5                	mov    %esp,%ebp
  803036:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803039:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803040:	eb 36                	jmp    803078 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803042:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803045:	c1 e0 04             	shl    $0x4,%eax
  803048:	05 60 50 90 00       	add    $0x905060,%eax
  80304d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803053:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803056:	c1 e0 04             	shl    $0x4,%eax
  803059:	05 64 50 90 00       	add    $0x905064,%eax
  80305e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803064:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803067:	c1 e0 04             	shl    $0x4,%eax
  80306a:	05 6c 50 90 00       	add    $0x90506c,%eax
  80306f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803075:	ff 45 fc             	incl   -0x4(%ebp)
  803078:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80307c:	7e c4                	jle    803042 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80307e:	90                   	nop
  80307f:	c9                   	leave  
  803080:	c3                   	ret    

00803081 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803081:	55                   	push   %ebp
  803082:	89 e5                	mov    %esp,%ebp
  803084:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803087:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80308e:	eb 24                	jmp    8030b4 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803090:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803093:	c1 e0 04             	shl    $0x4,%eax
  803096:	05 6c 50 90 00       	add    $0x90506c,%eax
  80309b:	8b 00                	mov    (%eax),%eax
  80309d:	83 ec 04             	sub    $0x4,%esp
  8030a0:	50                   	push   %eax
  8030a1:	ff 75 f4             	pushl  -0xc(%ebp)
  8030a4:	68 f4 44 80 00       	push   $0x8044f4
  8030a9:	e8 c8 dc ff ff       	call   800d76 <cprintf>
  8030ae:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8030b1:	ff 45 f4             	incl   -0xc(%ebp)
  8030b4:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8030b8:	7e d6                	jle    803090 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8030ba:	90                   	nop
  8030bb:	c9                   	leave  
  8030bc:	c3                   	ret    

008030bd <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  8030bd:	55                   	push   %ebp
  8030be:	89 e5                	mov    %esp,%ebp
  8030c0:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  8030c3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8030c7:	75 07                	jne    8030d0 <get_block_size+0x13>
  8030c9:	b8 00 00 00 00       	mov    $0x0,%eax
  8030ce:	eb 1c                	jmp    8030ec <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  8030d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8030d3:	83 e8 0a             	sub    $0xa,%eax
  8030d6:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  8030d9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8030dc:	8a 00                	mov    (%eax),%al
  8030de:	0f b6 c0             	movzbl %al,%eax
  8030e1:	ba 01 00 00 00       	mov    $0x1,%edx
  8030e6:	88 c1                	mov    %al,%cl
  8030e8:	d3 e2                	shl    %cl,%edx
  8030ea:	89 d0                	mov    %edx,%eax
}
  8030ec:	c9                   	leave  
  8030ed:	c3                   	ret    

008030ee <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  8030ee:	55                   	push   %ebp
  8030ef:	89 e5                	mov    %esp,%ebp
  8030f1:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  8030f4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8030f8:	74 09                	je     803103 <alloc_block+0x15>
  8030fa:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  803101:	76 0a                	jbe    80310d <alloc_block+0x1f>
  803103:	b8 00 00 00 00       	mov    $0x0,%eax
  803108:	e9 45 03 00 00       	jmp    803452 <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  80310d:	8b 45 08             	mov    0x8(%ebp),%eax
  803110:	83 c0 0a             	add    $0xa,%eax
  803113:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  803116:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  80311a:	eb 1b                	jmp    803137 <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  80311c:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  803120:	ba 01 00 00 00       	mov    $0x1,%edx
  803125:	88 c1                	mov    %al,%cl
  803127:	d3 e2                	shl    %cl,%edx
  803129:	89 d0                	mov    %edx,%eax
  80312b:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80312e:	73 0f                	jae    80313f <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  803130:	8a 45 f7             	mov    -0x9(%ebp),%al
  803133:	40                   	inc    %eax
  803134:	88 45 f7             	mov    %al,-0x9(%ebp)
  803137:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  80313b:	76 df                	jbe    80311c <alloc_block+0x2e>
  80313d:	eb 01                	jmp    803140 <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  80313f:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  803140:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  803144:	76 0a                	jbe    803150 <alloc_block+0x62>
  803146:	b8 00 00 00 00       	mov    $0x0,%eax
  80314b:	e9 02 03 00 00       	jmp    803452 <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  803150:	8a 45 f7             	mov    -0x9(%ebp),%al
  803153:	88 45 f6             	mov    %al,-0xa(%ebp)
  803156:	eb 19                	jmp    803171 <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  803158:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80315c:	c1 e0 04             	shl    $0x4,%eax
  80315f:	05 60 50 90 00       	add    $0x905060,%eax
  803164:	8b 00                	mov    (%eax),%eax
  803166:	85 c0                	test   %eax,%eax
  803168:	75 0f                	jne    803179 <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  80316a:	8a 45 f6             	mov    -0xa(%ebp),%al
  80316d:	40                   	inc    %eax
  80316e:	88 45 f6             	mov    %al,-0xa(%ebp)
  803171:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  803175:	76 e1                	jbe    803158 <alloc_block+0x6a>
  803177:	eb 01                	jmp    80317a <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  803179:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  80317a:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  80317e:	0f 86 0b 01 00 00    	jbe    80328f <alloc_block+0x1a1>
		void *page =create_buddy_space();
  803184:	e8 19 ed ff ff       	call   801ea2 <create_buddy_space>
  803189:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  80318c:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803190:	75 0a                	jne    80319c <alloc_block+0xae>
  803192:	b8 00 00 00 00       	mov    $0x0,%eax
  803197:	e9 b6 02 00 00       	jmp    803452 <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  80319c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80319f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  8031a2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031a5:	05 00 08 00 00       	add    $0x800,%eax
  8031aa:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  8031ad:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031b0:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  8031b3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031b6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  8031ba:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031bd:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  8031c0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031c3:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  8031c7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8031cb:	75 14                	jne    8031e1 <alloc_block+0xf3>
  8031cd:	83 ec 04             	sub    $0x4,%esp
  8031d0:	68 04 45 80 00       	push   $0x804504
  8031d5:	6a 55                	push   $0x55
  8031d7:	68 27 45 80 00       	push   $0x804527
  8031dc:	e8 b1 06 00 00       	call   803892 <_panic>
  8031e1:	8b 15 10 51 90 00    	mov    0x905110,%edx
  8031e7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031ea:	89 50 02             	mov    %edx,0x2(%eax)
  8031ed:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031f0:	8b 40 02             	mov    0x2(%eax),%eax
  8031f3:	85 c0                	test   %eax,%eax
  8031f5:	74 0d                	je     803204 <alloc_block+0x116>
  8031f7:	a1 10 51 90 00       	mov    0x905110,%eax
  8031fc:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8031ff:	89 50 06             	mov    %edx,0x6(%eax)
  803202:	eb 08                	jmp    80320c <alloc_block+0x11e>
  803204:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803207:	a3 14 51 90 00       	mov    %eax,0x905114
  80320c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80320f:	a3 10 51 90 00       	mov    %eax,0x905110
  803214:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803217:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80321e:	a1 1c 51 90 00       	mov    0x90511c,%eax
  803223:	40                   	inc    %eax
  803224:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  803229:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80322d:	75 14                	jne    803243 <alloc_block+0x155>
  80322f:	83 ec 04             	sub    $0x4,%esp
  803232:	68 04 45 80 00       	push   $0x804504
  803237:	6a 56                	push   $0x56
  803239:	68 27 45 80 00       	push   $0x804527
  80323e:	e8 4f 06 00 00       	call   803892 <_panic>
  803243:	8b 15 10 51 90 00    	mov    0x905110,%edx
  803249:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80324c:	89 50 02             	mov    %edx,0x2(%eax)
  80324f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803252:	8b 40 02             	mov    0x2(%eax),%eax
  803255:	85 c0                	test   %eax,%eax
  803257:	74 0d                	je     803266 <alloc_block+0x178>
  803259:	a1 10 51 90 00       	mov    0x905110,%eax
  80325e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803261:	89 50 06             	mov    %edx,0x6(%eax)
  803264:	eb 08                	jmp    80326e <alloc_block+0x180>
  803266:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803269:	a3 14 51 90 00       	mov    %eax,0x905114
  80326e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803271:	a3 10 51 90 00       	mov    %eax,0x905110
  803276:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803279:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803280:	a1 1c 51 90 00       	mov    0x90511c,%eax
  803285:	40                   	inc    %eax
  803286:	a3 1c 51 90 00       	mov    %eax,0x90511c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  80328b:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  80328f:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803293:	c1 e0 04             	shl    $0x4,%eax
  803296:	05 60 50 90 00       	add    $0x905060,%eax
  80329b:	8b 00                	mov    (%eax),%eax
  80329d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  8032a0:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8032a4:	75 14                	jne    8032ba <alloc_block+0x1cc>
  8032a6:	83 ec 04             	sub    $0x4,%esp
  8032a9:	68 3f 45 80 00       	push   $0x80453f
  8032ae:	6a 5a                	push   $0x5a
  8032b0:	68 27 45 80 00       	push   $0x804527
  8032b5:	e8 d8 05 00 00       	call   803892 <_panic>
  8032ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032bd:	8b 40 02             	mov    0x2(%eax),%eax
  8032c0:	85 c0                	test   %eax,%eax
  8032c2:	74 11                	je     8032d5 <alloc_block+0x1e7>
  8032c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032c7:	8b 40 02             	mov    0x2(%eax),%eax
  8032ca:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8032cd:	8b 52 06             	mov    0x6(%edx),%edx
  8032d0:	89 50 06             	mov    %edx,0x6(%eax)
  8032d3:	eb 15                	jmp    8032ea <alloc_block+0x1fc>
  8032d5:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  8032d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032dc:	8b 40 06             	mov    0x6(%eax),%eax
  8032df:	c1 e2 04             	shl    $0x4,%edx
  8032e2:	81 c2 64 50 90 00    	add    $0x905064,%edx
  8032e8:	89 02                	mov    %eax,(%edx)
  8032ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032ed:	8b 40 06             	mov    0x6(%eax),%eax
  8032f0:	85 c0                	test   %eax,%eax
  8032f2:	74 11                	je     803305 <alloc_block+0x217>
  8032f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032f7:	8b 40 06             	mov    0x6(%eax),%eax
  8032fa:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8032fd:	8b 52 02             	mov    0x2(%edx),%edx
  803300:	89 50 02             	mov    %edx,0x2(%eax)
  803303:	eb 15                	jmp    80331a <alloc_block+0x22c>
  803305:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  803309:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80330c:	8b 40 02             	mov    0x2(%eax),%eax
  80330f:	c1 e2 04             	shl    $0x4,%edx
  803312:	81 c2 60 50 90 00    	add    $0x905060,%edx
  803318:	89 02                	mov    %eax,(%edx)
  80331a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80331d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803324:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803327:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80332e:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803332:	89 c2                	mov    %eax,%edx
  803334:	c1 e2 04             	shl    $0x4,%edx
  803337:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  80333d:	8b 12                	mov    (%edx),%edx
  80333f:	4a                   	dec    %edx
  803340:	c1 e0 04             	shl    $0x4,%eax
  803343:	05 6c 50 90 00       	add    $0x90506c,%eax
  803348:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  80334a:	e9 e2 00 00 00       	jmp    803431 <alloc_block+0x343>
		foundLevel--;
  80334f:	8a 45 f6             	mov    -0xa(%ebp),%al
  803352:	48                   	dec    %eax
  803353:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  803356:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803359:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  80335c:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803360:	ba 01 00 00 00       	mov    $0x1,%edx
  803365:	88 c1                	mov    %al,%cl
  803367:	d3 e2                	shl    %cl,%edx
  803369:	89 d0                	mov    %edx,%eax
  80336b:	89 c2                	mov    %eax,%edx
  80336d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803370:	01 d0                	add    %edx,%eax
  803372:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  803375:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803378:	8a 55 f6             	mov    -0xa(%ebp),%dl
  80337b:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  80337d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803380:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  803384:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803387:	8a 55 f6             	mov    -0xa(%ebp),%dl
  80338a:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  80338c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80338f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  803393:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  803397:	75 14                	jne    8033ad <alloc_block+0x2bf>
  803399:	83 ec 04             	sub    $0x4,%esp
  80339c:	68 04 45 80 00       	push   $0x804504
  8033a1:	6a 63                	push   $0x63
  8033a3:	68 27 45 80 00       	push   $0x804527
  8033a8:	e8 e5 04 00 00       	call   803892 <_panic>
  8033ad:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8033b1:	c1 e0 04             	shl    $0x4,%eax
  8033b4:	05 60 50 90 00       	add    $0x905060,%eax
  8033b9:	8b 10                	mov    (%eax),%edx
  8033bb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033be:	89 50 02             	mov    %edx,0x2(%eax)
  8033c1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033c4:	8b 40 02             	mov    0x2(%eax),%eax
  8033c7:	85 c0                	test   %eax,%eax
  8033c9:	74 16                	je     8033e1 <alloc_block+0x2f3>
  8033cb:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8033cf:	c1 e0 04             	shl    $0x4,%eax
  8033d2:	05 60 50 90 00       	add    $0x905060,%eax
  8033d7:	8b 00                	mov    (%eax),%eax
  8033d9:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8033dc:	89 50 06             	mov    %edx,0x6(%eax)
  8033df:	eb 12                	jmp    8033f3 <alloc_block+0x305>
  8033e1:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8033e5:	c1 e0 04             	shl    $0x4,%eax
  8033e8:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  8033ee:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033f1:	89 02                	mov    %eax,(%edx)
  8033f3:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8033f7:	c1 e0 04             	shl    $0x4,%eax
  8033fa:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  803400:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803403:	89 02                	mov    %eax,(%edx)
  803405:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803408:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80340f:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  803413:	89 c2                	mov    %eax,%edx
  803415:	c1 e2 04             	shl    $0x4,%edx
  803418:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  80341e:	8b 12                	mov    (%edx),%edx
  803420:	42                   	inc    %edx
  803421:	c1 e0 04             	shl    $0x4,%eax
  803424:	05 6c 50 90 00       	add    $0x90506c,%eax
  803429:	89 10                	mov    %edx,(%eax)
	    block =left;
  80342b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80342e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  803431:	8a 45 f6             	mov    -0xa(%ebp),%al
  803434:	3a 45 f7             	cmp    -0x9(%ebp),%al
  803437:	0f 87 12 ff ff ff    	ja     80334f <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  80343d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803440:	8a 55 f7             	mov    -0x9(%ebp),%dl
  803443:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  803445:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803448:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  80344c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80344f:	83 c0 0a             	add    $0xa,%eax
}
  803452:	c9                   	leave  
  803453:	c3                   	ret    

00803454 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  803454:	55                   	push   %ebp
  803455:	89 e5                	mov    %esp,%ebp
  803457:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  80345a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80345e:	0f 84 3c 02 00 00    	je     8036a0 <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  803464:	8b 45 08             	mov    0x8(%ebp),%eax
  803467:	83 e8 0a             	sub    $0xa,%eax
  80346a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  80346d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803470:	8a 40 01             	mov    0x1(%eax),%al
  803473:	3c 01                	cmp    $0x1,%al
  803475:	0f 84 28 02 00 00    	je     8036a3 <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  80347b:	e9 5b 01 00 00       	jmp    8035db <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  803480:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803483:	8a 00                	mov    (%eax),%al
  803485:	0f b6 c0             	movzbl %al,%eax
  803488:	ba 01 00 00 00       	mov    $0x1,%edx
  80348d:	88 c1                	mov    %al,%cl
  80348f:	d3 e2                	shl    %cl,%edx
  803491:	89 d0                	mov    %edx,%eax
  803493:	89 c2                	mov    %eax,%edx
  803495:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803498:	31 d0                	xor    %edx,%eax
  80349a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  80349d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034a0:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  8034a3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8034a6:	8a 40 01             	mov    0x1(%eax),%al
  8034a9:	84 c0                	test   %al,%al
  8034ab:	0f 84 37 01 00 00    	je     8035e8 <free_block+0x194>
  8034b1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8034b4:	8a 10                	mov    (%eax),%dl
  8034b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034b9:	8a 00                	mov    (%eax),%al
  8034bb:	38 c2                	cmp    %al,%dl
  8034bd:	0f 85 25 01 00 00    	jne    8035e8 <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  8034c3:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8034c7:	75 14                	jne    8034dd <free_block+0x89>
  8034c9:	83 ec 04             	sub    $0x4,%esp
  8034cc:	68 3f 45 80 00       	push   $0x80453f
  8034d1:	6a 7a                	push   $0x7a
  8034d3:	68 27 45 80 00       	push   $0x804527
  8034d8:	e8 b5 03 00 00       	call   803892 <_panic>
  8034dd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8034e0:	8b 40 02             	mov    0x2(%eax),%eax
  8034e3:	85 c0                	test   %eax,%eax
  8034e5:	74 11                	je     8034f8 <free_block+0xa4>
  8034e7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8034ea:	8b 40 02             	mov    0x2(%eax),%eax
  8034ed:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8034f0:	8b 52 06             	mov    0x6(%edx),%edx
  8034f3:	89 50 06             	mov    %edx,0x6(%eax)
  8034f6:	eb 19                	jmp    803511 <free_block+0xbd>
  8034f8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8034fb:	8a 00                	mov    (%eax),%al
  8034fd:	0f b6 d0             	movzbl %al,%edx
  803500:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803503:	8b 40 06             	mov    0x6(%eax),%eax
  803506:	c1 e2 04             	shl    $0x4,%edx
  803509:	81 c2 64 50 90 00    	add    $0x905064,%edx
  80350f:	89 02                	mov    %eax,(%edx)
  803511:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803514:	8b 40 06             	mov    0x6(%eax),%eax
  803517:	85 c0                	test   %eax,%eax
  803519:	74 11                	je     80352c <free_block+0xd8>
  80351b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80351e:	8b 40 06             	mov    0x6(%eax),%eax
  803521:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803524:	8b 52 02             	mov    0x2(%edx),%edx
  803527:	89 50 02             	mov    %edx,0x2(%eax)
  80352a:	eb 19                	jmp    803545 <free_block+0xf1>
  80352c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80352f:	8a 00                	mov    (%eax),%al
  803531:	0f b6 d0             	movzbl %al,%edx
  803534:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803537:	8b 40 02             	mov    0x2(%eax),%eax
  80353a:	c1 e2 04             	shl    $0x4,%edx
  80353d:	81 c2 60 50 90 00    	add    $0x905060,%edx
  803543:	89 02                	mov    %eax,(%edx)
  803545:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803548:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80354f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803552:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803559:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80355c:	8a 00                	mov    (%eax),%al
  80355e:	0f b6 c0             	movzbl %al,%eax
  803561:	89 c2                	mov    %eax,%edx
  803563:	c1 e2 04             	shl    $0x4,%edx
  803566:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  80356c:	8b 12                	mov    (%edx),%edx
  80356e:	4a                   	dec    %edx
  80356f:	c1 e0 04             	shl    $0x4,%eax
  803572:	05 6c 50 90 00       	add    $0x90506c,%eax
  803577:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  803579:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80357c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80357f:	39 c2                	cmp    %eax,%edx
  803581:	73 15                	jae    803598 <free_block+0x144>
			block->level =0;
  803583:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803586:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  803589:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80358c:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  803590:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803593:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803596:	eb 0d                	jmp    8035a5 <free_block+0x151>
		} else {
			buddy->level =0;
  803598:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80359b:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  80359e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8035a1:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  8035a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035a8:	8a 00                	mov    (%eax),%al
  8035aa:	3c 0b                	cmp    $0xb,%al
  8035ac:	75 20                	jne    8035ce <free_block+0x17a>
			block->level =0;
  8035ae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035b1:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  8035b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035b7:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  8035bb:	83 ec 0c             	sub    $0xc,%esp
  8035be:	ff 75 f4             	pushl  -0xc(%ebp)
  8035c1:	e8 23 e9 ff ff       	call   801ee9 <delete_buddy_space>
  8035c6:	83 c4 10             	add    $0x10,%esp
			return;
  8035c9:	e9 d6 00 00 00       	jmp    8036a4 <free_block+0x250>
		}
		block->level++;
  8035ce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035d1:	8a 00                	mov    (%eax),%al
  8035d3:	8d 50 01             	lea    0x1(%eax),%edx
  8035d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035d9:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  8035db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035de:	8a 00                	mov    (%eax),%al
  8035e0:	3c 0b                	cmp    $0xb,%al
  8035e2:	0f 86 98 fe ff ff    	jbe    803480 <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  8035e8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035eb:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  8035ef:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8035f3:	75 17                	jne    80360c <free_block+0x1b8>
  8035f5:	83 ec 04             	sub    $0x4,%esp
  8035f8:	68 60 45 80 00       	push   $0x804560
  8035fd:	68 8c 00 00 00       	push   $0x8c
  803602:	68 27 45 80 00       	push   $0x804527
  803607:	e8 86 02 00 00       	call   803892 <_panic>
  80360c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80360f:	8a 00                	mov    (%eax),%al
  803611:	0f b6 c0             	movzbl %al,%eax
  803614:	c1 e0 04             	shl    $0x4,%eax
  803617:	05 64 50 90 00       	add    $0x905064,%eax
  80361c:	8b 10                	mov    (%eax),%edx
  80361e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803621:	89 50 06             	mov    %edx,0x6(%eax)
  803624:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803627:	8b 40 06             	mov    0x6(%eax),%eax
  80362a:	85 c0                	test   %eax,%eax
  80362c:	74 1a                	je     803648 <free_block+0x1f4>
  80362e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803631:	8a 00                	mov    (%eax),%al
  803633:	0f b6 c0             	movzbl %al,%eax
  803636:	c1 e0 04             	shl    $0x4,%eax
  803639:	05 64 50 90 00       	add    $0x905064,%eax
  80363e:	8b 00                	mov    (%eax),%eax
  803640:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803643:	89 50 02             	mov    %edx,0x2(%eax)
  803646:	eb 16                	jmp    80365e <free_block+0x20a>
  803648:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80364b:	8a 00                	mov    (%eax),%al
  80364d:	0f b6 c0             	movzbl %al,%eax
  803650:	c1 e0 04             	shl    $0x4,%eax
  803653:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  803659:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80365c:	89 02                	mov    %eax,(%edx)
  80365e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803661:	8a 00                	mov    (%eax),%al
  803663:	0f b6 c0             	movzbl %al,%eax
  803666:	c1 e0 04             	shl    $0x4,%eax
  803669:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  80366f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803672:	89 02                	mov    %eax,(%edx)
  803674:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803677:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80367e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803681:	8a 00                	mov    (%eax),%al
  803683:	0f b6 c0             	movzbl %al,%eax
  803686:	89 c2                	mov    %eax,%edx
  803688:	c1 e2 04             	shl    $0x4,%edx
  80368b:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803691:	8b 12                	mov    (%edx),%edx
  803693:	42                   	inc    %edx
  803694:	c1 e0 04             	shl    $0x4,%eax
  803697:	05 6c 50 90 00       	add    $0x90506c,%eax
  80369c:	89 10                	mov    %edx,(%eax)
  80369e:	eb 04                	jmp    8036a4 <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  8036a0:	90                   	nop
  8036a1:	eb 01                	jmp    8036a4 <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  8036a3:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  8036a4:	c9                   	leave  
  8036a5:	c3                   	ret    

008036a6 <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  8036a6:	55                   	push   %ebp
  8036a7:	89 e5                	mov    %esp,%ebp
  8036a9:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  8036ac:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8036b0:	75 13                	jne    8036c5 <realloc_block+0x1f>
  8036b2:	83 ec 0c             	sub    $0xc,%esp
  8036b5:	ff 75 0c             	pushl  0xc(%ebp)
  8036b8:	e8 31 fa ff ff       	call   8030ee <alloc_block>
  8036bd:	83 c4 10             	add    $0x10,%esp
  8036c0:	e9 cb 01 00 00       	jmp    803890 <realloc_block+0x1ea>
	if (newSize == 0) {
  8036c5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8036c9:	75 18                	jne    8036e3 <realloc_block+0x3d>
		free_block(va);
  8036cb:	83 ec 0c             	sub    $0xc,%esp
  8036ce:	ff 75 08             	pushl  0x8(%ebp)
  8036d1:	e8 7e fd ff ff       	call   803454 <free_block>
  8036d6:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8036d9:	b8 00 00 00 00       	mov    $0x0,%eax
  8036de:	e9 ad 01 00 00       	jmp    803890 <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  8036e3:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  8036ea:	76 0a                	jbe    8036f6 <realloc_block+0x50>
  8036ec:	b8 00 00 00 00       	mov    $0x0,%eax
  8036f1:	e9 9a 01 00 00       	jmp    803890 <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  8036f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8036f9:	83 e8 0a             	sub    $0xa,%eax
  8036fc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  8036ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  803702:	83 c0 0a             	add    $0xa,%eax
  803705:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  803708:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  80370c:	eb 07                	jmp    803715 <realloc_block+0x6f>
  80370e:	8a 45 f7             	mov    -0x9(%ebp),%al
  803711:	40                   	inc    %eax
  803712:	88 45 f7             	mov    %al,-0x9(%ebp)
  803715:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  803719:	ba 01 00 00 00       	mov    $0x1,%edx
  80371e:	88 c1                	mov    %al,%cl
  803720:	d3 e2                	shl    %cl,%edx
  803722:	89 d0                	mov    %edx,%eax
  803724:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803727:	72 e5                	jb     80370e <realloc_block+0x68>
	if (newLevel <= block->level) {
  803729:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80372c:	8a 00                	mov    (%eax),%al
  80372e:	3a 45 f7             	cmp    -0x9(%ebp),%al
  803731:	0f 82 02 01 00 00    	jb     803839 <realloc_block+0x193>
		while (block->level > newLevel) {
  803737:	e9 ea 00 00 00       	jmp    803826 <realloc_block+0x180>
			block->level--;
  80373c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80373f:	8a 00                	mov    (%eax),%al
  803741:	8d 50 ff             	lea    -0x1(%eax),%edx
  803744:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803747:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  803749:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80374c:	8a 00                	mov    (%eax),%al
  80374e:	0f b6 c0             	movzbl %al,%eax
  803751:	ba 01 00 00 00       	mov    $0x1,%edx
  803756:	88 c1                	mov    %al,%cl
  803758:	d3 e2                	shl    %cl,%edx
  80375a:	89 d0                	mov    %edx,%eax
  80375c:	89 c2                	mov    %eax,%edx
  80375e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803761:	01 d0                	add    %edx,%eax
  803763:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  803766:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803769:	8a 10                	mov    (%eax),%dl
  80376b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80376e:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  803770:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803773:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  803777:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80377b:	75 17                	jne    803794 <realloc_block+0xee>
  80377d:	83 ec 04             	sub    $0x4,%esp
  803780:	68 04 45 80 00       	push   $0x804504
  803785:	68 ab 00 00 00       	push   $0xab
  80378a:	68 27 45 80 00       	push   $0x804527
  80378f:	e8 fe 00 00 00       	call   803892 <_panic>
  803794:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803797:	8a 00                	mov    (%eax),%al
  803799:	0f b6 c0             	movzbl %al,%eax
  80379c:	c1 e0 04             	shl    $0x4,%eax
  80379f:	05 60 50 90 00       	add    $0x905060,%eax
  8037a4:	8b 10                	mov    (%eax),%edx
  8037a6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8037a9:	89 50 02             	mov    %edx,0x2(%eax)
  8037ac:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8037af:	8b 40 02             	mov    0x2(%eax),%eax
  8037b2:	85 c0                	test   %eax,%eax
  8037b4:	74 1a                	je     8037d0 <realloc_block+0x12a>
  8037b6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8037b9:	8a 00                	mov    (%eax),%al
  8037bb:	0f b6 c0             	movzbl %al,%eax
  8037be:	c1 e0 04             	shl    $0x4,%eax
  8037c1:	05 60 50 90 00       	add    $0x905060,%eax
  8037c6:	8b 00                	mov    (%eax),%eax
  8037c8:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8037cb:	89 50 06             	mov    %edx,0x6(%eax)
  8037ce:	eb 16                	jmp    8037e6 <realloc_block+0x140>
  8037d0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8037d3:	8a 00                	mov    (%eax),%al
  8037d5:	0f b6 c0             	movzbl %al,%eax
  8037d8:	c1 e0 04             	shl    $0x4,%eax
  8037db:	8d 90 64 50 90 00    	lea    0x905064(%eax),%edx
  8037e1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8037e4:	89 02                	mov    %eax,(%edx)
  8037e6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8037e9:	8a 00                	mov    (%eax),%al
  8037eb:	0f b6 c0             	movzbl %al,%eax
  8037ee:	c1 e0 04             	shl    $0x4,%eax
  8037f1:	8d 90 60 50 90 00    	lea    0x905060(%eax),%edx
  8037f7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8037fa:	89 02                	mov    %eax,(%edx)
  8037fc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8037ff:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803806:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803809:	8a 00                	mov    (%eax),%al
  80380b:	0f b6 c0             	movzbl %al,%eax
  80380e:	89 c2                	mov    %eax,%edx
  803810:	c1 e2 04             	shl    $0x4,%edx
  803813:	81 c2 6c 50 90 00    	add    $0x90506c,%edx
  803819:	8b 12                	mov    (%edx),%edx
  80381b:	42                   	inc    %edx
  80381c:	c1 e0 04             	shl    $0x4,%eax
  80381f:	05 6c 50 90 00       	add    $0x90506c,%eax
  803824:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  803826:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803829:	8a 00                	mov    (%eax),%al
  80382b:	3a 45 f7             	cmp    -0x9(%ebp),%al
  80382e:	0f 87 08 ff ff ff    	ja     80373c <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  803834:	8b 45 08             	mov    0x8(%ebp),%eax
  803837:	eb 57                	jmp    803890 <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  803839:	83 ec 0c             	sub    $0xc,%esp
  80383c:	ff 75 0c             	pushl  0xc(%ebp)
  80383f:	e8 aa f8 ff ff       	call   8030ee <alloc_block>
  803844:	83 c4 10             	add    $0x10,%esp
  803847:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  80384a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80384e:	75 07                	jne    803857 <realloc_block+0x1b1>
  803850:	b8 00 00 00 00       	mov    $0x0,%eax
  803855:	eb 39                	jmp    803890 <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  803857:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80385a:	8a 00                	mov    (%eax),%al
  80385c:	0f b6 c0             	movzbl %al,%eax
  80385f:	ba 01 00 00 00       	mov    $0x1,%edx
  803864:	88 c1                	mov    %al,%cl
  803866:	d3 e2                	shl    %cl,%edx
  803868:	89 d0                	mov    %edx,%eax
  80386a:	83 e8 0a             	sub    $0xa,%eax
  80386d:	83 ec 04             	sub    $0x4,%esp
  803870:	50                   	push   %eax
  803871:	ff 75 08             	pushl  0x8(%ebp)
  803874:	ff 75 e4             	pushl  -0x1c(%ebp)
  803877:	e8 6c e0 ff ff       	call   8018e8 <memcpy>
  80387c:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  80387f:	83 ec 0c             	sub    $0xc,%esp
  803882:	ff 75 08             	pushl  0x8(%ebp)
  803885:	e8 ca fb ff ff       	call   803454 <free_block>
  80388a:	83 c4 10             	add    $0x10,%esp
	return newVA;
  80388d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  803890:	c9                   	leave  
  803891:	c3                   	ret    

00803892 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  803892:	55                   	push   %ebp
  803893:	89 e5                	mov    %esp,%ebp
  803895:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  803898:	8d 45 10             	lea    0x10(%ebp),%eax
  80389b:	83 c0 04             	add    $0x4,%eax
  80389e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8038a1:	a1 2c 51 90 00       	mov    0x90512c,%eax
  8038a6:	85 c0                	test   %eax,%eax
  8038a8:	74 16                	je     8038c0 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8038aa:	a1 2c 51 90 00       	mov    0x90512c,%eax
  8038af:	83 ec 08             	sub    $0x8,%esp
  8038b2:	50                   	push   %eax
  8038b3:	68 84 45 80 00       	push   $0x804584
  8038b8:	e8 b9 d4 ff ff       	call   800d76 <cprintf>
  8038bd:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8038c0:	a1 04 50 80 00       	mov    0x805004,%eax
  8038c5:	83 ec 0c             	sub    $0xc,%esp
  8038c8:	ff 75 0c             	pushl  0xc(%ebp)
  8038cb:	ff 75 08             	pushl  0x8(%ebp)
  8038ce:	50                   	push   %eax
  8038cf:	68 8c 45 80 00       	push   $0x80458c
  8038d4:	6a 74                	push   $0x74
  8038d6:	e8 c8 d4 ff ff       	call   800da3 <cprintf_colored>
  8038db:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8038de:	8b 45 10             	mov    0x10(%ebp),%eax
  8038e1:	83 ec 08             	sub    $0x8,%esp
  8038e4:	ff 75 f4             	pushl  -0xc(%ebp)
  8038e7:	50                   	push   %eax
  8038e8:	e8 1a d4 ff ff       	call   800d07 <vcprintf>
  8038ed:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8038f0:	83 ec 08             	sub    $0x8,%esp
  8038f3:	6a 00                	push   $0x0
  8038f5:	68 b4 45 80 00       	push   $0x8045b4
  8038fa:	e8 08 d4 ff ff       	call   800d07 <vcprintf>
  8038ff:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  803902:	e8 81 d3 ff ff       	call   800c88 <exit>

	// should not return here
	while (1) ;
  803907:	eb fe                	jmp    803907 <_panic+0x75>

00803909 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  803909:	55                   	push   %ebp
  80390a:	89 e5                	mov    %esp,%ebp
  80390c:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80390f:	a1 20 50 80 00       	mov    0x805020,%eax
  803914:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80391a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80391d:	39 c2                	cmp    %eax,%edx
  80391f:	74 14                	je     803935 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  803921:	83 ec 04             	sub    $0x4,%esp
  803924:	68 b8 45 80 00       	push   $0x8045b8
  803929:	6a 26                	push   $0x26
  80392b:	68 04 46 80 00       	push   $0x804604
  803930:	e8 5d ff ff ff       	call   803892 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  803935:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80393c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  803943:	e9 c5 00 00 00       	jmp    803a0d <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  803948:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80394b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803952:	8b 45 08             	mov    0x8(%ebp),%eax
  803955:	01 d0                	add    %edx,%eax
  803957:	8b 00                	mov    (%eax),%eax
  803959:	85 c0                	test   %eax,%eax
  80395b:	75 08                	jne    803965 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80395d:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  803960:	e9 a5 00 00 00       	jmp    803a0a <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  803965:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80396c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  803973:	eb 69                	jmp    8039de <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  803975:	a1 20 50 80 00       	mov    0x805020,%eax
  80397a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  803980:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803983:	89 d0                	mov    %edx,%eax
  803985:	01 c0                	add    %eax,%eax
  803987:	01 d0                	add    %edx,%eax
  803989:	c1 e0 03             	shl    $0x3,%eax
  80398c:	01 c8                	add    %ecx,%eax
  80398e:	8a 40 04             	mov    0x4(%eax),%al
  803991:	84 c0                	test   %al,%al
  803993:	75 46                	jne    8039db <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803995:	a1 20 50 80 00       	mov    0x805020,%eax
  80399a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8039a0:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8039a3:	89 d0                	mov    %edx,%eax
  8039a5:	01 c0                	add    %eax,%eax
  8039a7:	01 d0                	add    %edx,%eax
  8039a9:	c1 e0 03             	shl    $0x3,%eax
  8039ac:	01 c8                	add    %ecx,%eax
  8039ae:	8b 00                	mov    (%eax),%eax
  8039b0:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8039b3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8039b6:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8039bb:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8039bd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8039c0:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8039c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8039ca:	01 c8                	add    %ecx,%eax
  8039cc:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8039ce:	39 c2                	cmp    %eax,%edx
  8039d0:	75 09                	jne    8039db <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8039d2:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8039d9:	eb 15                	jmp    8039f0 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8039db:	ff 45 e8             	incl   -0x18(%ebp)
  8039de:	a1 20 50 80 00       	mov    0x805020,%eax
  8039e3:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8039e9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8039ec:	39 c2                	cmp    %eax,%edx
  8039ee:	77 85                	ja     803975 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8039f0:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8039f4:	75 14                	jne    803a0a <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8039f6:	83 ec 04             	sub    $0x4,%esp
  8039f9:	68 10 46 80 00       	push   $0x804610
  8039fe:	6a 3a                	push   $0x3a
  803a00:	68 04 46 80 00       	push   $0x804604
  803a05:	e8 88 fe ff ff       	call   803892 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  803a0a:	ff 45 f0             	incl   -0x10(%ebp)
  803a0d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803a10:	3b 45 0c             	cmp    0xc(%ebp),%eax
  803a13:	0f 8c 2f ff ff ff    	jl     803948 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  803a19:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803a20:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  803a27:	eb 26                	jmp    803a4f <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  803a29:	a1 20 50 80 00       	mov    0x805020,%eax
  803a2e:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  803a34:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803a37:	89 d0                	mov    %edx,%eax
  803a39:	01 c0                	add    %eax,%eax
  803a3b:	01 d0                	add    %edx,%eax
  803a3d:	c1 e0 03             	shl    $0x3,%eax
  803a40:	01 c8                	add    %ecx,%eax
  803a42:	8a 40 04             	mov    0x4(%eax),%al
  803a45:	3c 01                	cmp    $0x1,%al
  803a47:	75 03                	jne    803a4c <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  803a49:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803a4c:	ff 45 e0             	incl   -0x20(%ebp)
  803a4f:	a1 20 50 80 00       	mov    0x805020,%eax
  803a54:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  803a5a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803a5d:	39 c2                	cmp    %eax,%edx
  803a5f:	77 c8                	ja     803a29 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  803a61:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a64:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  803a67:	74 14                	je     803a7d <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  803a69:	83 ec 04             	sub    $0x4,%esp
  803a6c:	68 64 46 80 00       	push   $0x804664
  803a71:	6a 44                	push   $0x44
  803a73:	68 04 46 80 00       	push   $0x804604
  803a78:	e8 15 fe ff ff       	call   803892 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  803a7d:	90                   	nop
  803a7e:	c9                   	leave  
  803a7f:	c3                   	ret    

00803a80 <__udivdi3>:
  803a80:	55                   	push   %ebp
  803a81:	57                   	push   %edi
  803a82:	56                   	push   %esi
  803a83:	53                   	push   %ebx
  803a84:	83 ec 1c             	sub    $0x1c,%esp
  803a87:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803a8b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803a8f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803a93:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803a97:	89 ca                	mov    %ecx,%edx
  803a99:	89 f8                	mov    %edi,%eax
  803a9b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803a9f:	85 f6                	test   %esi,%esi
  803aa1:	75 2d                	jne    803ad0 <__udivdi3+0x50>
  803aa3:	39 cf                	cmp    %ecx,%edi
  803aa5:	77 65                	ja     803b0c <__udivdi3+0x8c>
  803aa7:	89 fd                	mov    %edi,%ebp
  803aa9:	85 ff                	test   %edi,%edi
  803aab:	75 0b                	jne    803ab8 <__udivdi3+0x38>
  803aad:	b8 01 00 00 00       	mov    $0x1,%eax
  803ab2:	31 d2                	xor    %edx,%edx
  803ab4:	f7 f7                	div    %edi
  803ab6:	89 c5                	mov    %eax,%ebp
  803ab8:	31 d2                	xor    %edx,%edx
  803aba:	89 c8                	mov    %ecx,%eax
  803abc:	f7 f5                	div    %ebp
  803abe:	89 c1                	mov    %eax,%ecx
  803ac0:	89 d8                	mov    %ebx,%eax
  803ac2:	f7 f5                	div    %ebp
  803ac4:	89 cf                	mov    %ecx,%edi
  803ac6:	89 fa                	mov    %edi,%edx
  803ac8:	83 c4 1c             	add    $0x1c,%esp
  803acb:	5b                   	pop    %ebx
  803acc:	5e                   	pop    %esi
  803acd:	5f                   	pop    %edi
  803ace:	5d                   	pop    %ebp
  803acf:	c3                   	ret    
  803ad0:	39 ce                	cmp    %ecx,%esi
  803ad2:	77 28                	ja     803afc <__udivdi3+0x7c>
  803ad4:	0f bd fe             	bsr    %esi,%edi
  803ad7:	83 f7 1f             	xor    $0x1f,%edi
  803ada:	75 40                	jne    803b1c <__udivdi3+0x9c>
  803adc:	39 ce                	cmp    %ecx,%esi
  803ade:	72 0a                	jb     803aea <__udivdi3+0x6a>
  803ae0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803ae4:	0f 87 9e 00 00 00    	ja     803b88 <__udivdi3+0x108>
  803aea:	b8 01 00 00 00       	mov    $0x1,%eax
  803aef:	89 fa                	mov    %edi,%edx
  803af1:	83 c4 1c             	add    $0x1c,%esp
  803af4:	5b                   	pop    %ebx
  803af5:	5e                   	pop    %esi
  803af6:	5f                   	pop    %edi
  803af7:	5d                   	pop    %ebp
  803af8:	c3                   	ret    
  803af9:	8d 76 00             	lea    0x0(%esi),%esi
  803afc:	31 ff                	xor    %edi,%edi
  803afe:	31 c0                	xor    %eax,%eax
  803b00:	89 fa                	mov    %edi,%edx
  803b02:	83 c4 1c             	add    $0x1c,%esp
  803b05:	5b                   	pop    %ebx
  803b06:	5e                   	pop    %esi
  803b07:	5f                   	pop    %edi
  803b08:	5d                   	pop    %ebp
  803b09:	c3                   	ret    
  803b0a:	66 90                	xchg   %ax,%ax
  803b0c:	89 d8                	mov    %ebx,%eax
  803b0e:	f7 f7                	div    %edi
  803b10:	31 ff                	xor    %edi,%edi
  803b12:	89 fa                	mov    %edi,%edx
  803b14:	83 c4 1c             	add    $0x1c,%esp
  803b17:	5b                   	pop    %ebx
  803b18:	5e                   	pop    %esi
  803b19:	5f                   	pop    %edi
  803b1a:	5d                   	pop    %ebp
  803b1b:	c3                   	ret    
  803b1c:	bd 20 00 00 00       	mov    $0x20,%ebp
  803b21:	89 eb                	mov    %ebp,%ebx
  803b23:	29 fb                	sub    %edi,%ebx
  803b25:	89 f9                	mov    %edi,%ecx
  803b27:	d3 e6                	shl    %cl,%esi
  803b29:	89 c5                	mov    %eax,%ebp
  803b2b:	88 d9                	mov    %bl,%cl
  803b2d:	d3 ed                	shr    %cl,%ebp
  803b2f:	89 e9                	mov    %ebp,%ecx
  803b31:	09 f1                	or     %esi,%ecx
  803b33:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803b37:	89 f9                	mov    %edi,%ecx
  803b39:	d3 e0                	shl    %cl,%eax
  803b3b:	89 c5                	mov    %eax,%ebp
  803b3d:	89 d6                	mov    %edx,%esi
  803b3f:	88 d9                	mov    %bl,%cl
  803b41:	d3 ee                	shr    %cl,%esi
  803b43:	89 f9                	mov    %edi,%ecx
  803b45:	d3 e2                	shl    %cl,%edx
  803b47:	8b 44 24 08          	mov    0x8(%esp),%eax
  803b4b:	88 d9                	mov    %bl,%cl
  803b4d:	d3 e8                	shr    %cl,%eax
  803b4f:	09 c2                	or     %eax,%edx
  803b51:	89 d0                	mov    %edx,%eax
  803b53:	89 f2                	mov    %esi,%edx
  803b55:	f7 74 24 0c          	divl   0xc(%esp)
  803b59:	89 d6                	mov    %edx,%esi
  803b5b:	89 c3                	mov    %eax,%ebx
  803b5d:	f7 e5                	mul    %ebp
  803b5f:	39 d6                	cmp    %edx,%esi
  803b61:	72 19                	jb     803b7c <__udivdi3+0xfc>
  803b63:	74 0b                	je     803b70 <__udivdi3+0xf0>
  803b65:	89 d8                	mov    %ebx,%eax
  803b67:	31 ff                	xor    %edi,%edi
  803b69:	e9 58 ff ff ff       	jmp    803ac6 <__udivdi3+0x46>
  803b6e:	66 90                	xchg   %ax,%ax
  803b70:	8b 54 24 08          	mov    0x8(%esp),%edx
  803b74:	89 f9                	mov    %edi,%ecx
  803b76:	d3 e2                	shl    %cl,%edx
  803b78:	39 c2                	cmp    %eax,%edx
  803b7a:	73 e9                	jae    803b65 <__udivdi3+0xe5>
  803b7c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803b7f:	31 ff                	xor    %edi,%edi
  803b81:	e9 40 ff ff ff       	jmp    803ac6 <__udivdi3+0x46>
  803b86:	66 90                	xchg   %ax,%ax
  803b88:	31 c0                	xor    %eax,%eax
  803b8a:	e9 37 ff ff ff       	jmp    803ac6 <__udivdi3+0x46>
  803b8f:	90                   	nop

00803b90 <__umoddi3>:
  803b90:	55                   	push   %ebp
  803b91:	57                   	push   %edi
  803b92:	56                   	push   %esi
  803b93:	53                   	push   %ebx
  803b94:	83 ec 1c             	sub    $0x1c,%esp
  803b97:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803b9b:	8b 74 24 34          	mov    0x34(%esp),%esi
  803b9f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803ba3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803ba7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803bab:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803baf:	89 f3                	mov    %esi,%ebx
  803bb1:	89 fa                	mov    %edi,%edx
  803bb3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803bb7:	89 34 24             	mov    %esi,(%esp)
  803bba:	85 c0                	test   %eax,%eax
  803bbc:	75 1a                	jne    803bd8 <__umoddi3+0x48>
  803bbe:	39 f7                	cmp    %esi,%edi
  803bc0:	0f 86 a2 00 00 00    	jbe    803c68 <__umoddi3+0xd8>
  803bc6:	89 c8                	mov    %ecx,%eax
  803bc8:	89 f2                	mov    %esi,%edx
  803bca:	f7 f7                	div    %edi
  803bcc:	89 d0                	mov    %edx,%eax
  803bce:	31 d2                	xor    %edx,%edx
  803bd0:	83 c4 1c             	add    $0x1c,%esp
  803bd3:	5b                   	pop    %ebx
  803bd4:	5e                   	pop    %esi
  803bd5:	5f                   	pop    %edi
  803bd6:	5d                   	pop    %ebp
  803bd7:	c3                   	ret    
  803bd8:	39 f0                	cmp    %esi,%eax
  803bda:	0f 87 ac 00 00 00    	ja     803c8c <__umoddi3+0xfc>
  803be0:	0f bd e8             	bsr    %eax,%ebp
  803be3:	83 f5 1f             	xor    $0x1f,%ebp
  803be6:	0f 84 ac 00 00 00    	je     803c98 <__umoddi3+0x108>
  803bec:	bf 20 00 00 00       	mov    $0x20,%edi
  803bf1:	29 ef                	sub    %ebp,%edi
  803bf3:	89 fe                	mov    %edi,%esi
  803bf5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803bf9:	89 e9                	mov    %ebp,%ecx
  803bfb:	d3 e0                	shl    %cl,%eax
  803bfd:	89 d7                	mov    %edx,%edi
  803bff:	89 f1                	mov    %esi,%ecx
  803c01:	d3 ef                	shr    %cl,%edi
  803c03:	09 c7                	or     %eax,%edi
  803c05:	89 e9                	mov    %ebp,%ecx
  803c07:	d3 e2                	shl    %cl,%edx
  803c09:	89 14 24             	mov    %edx,(%esp)
  803c0c:	89 d8                	mov    %ebx,%eax
  803c0e:	d3 e0                	shl    %cl,%eax
  803c10:	89 c2                	mov    %eax,%edx
  803c12:	8b 44 24 08          	mov    0x8(%esp),%eax
  803c16:	d3 e0                	shl    %cl,%eax
  803c18:	89 44 24 04          	mov    %eax,0x4(%esp)
  803c1c:	8b 44 24 08          	mov    0x8(%esp),%eax
  803c20:	89 f1                	mov    %esi,%ecx
  803c22:	d3 e8                	shr    %cl,%eax
  803c24:	09 d0                	or     %edx,%eax
  803c26:	d3 eb                	shr    %cl,%ebx
  803c28:	89 da                	mov    %ebx,%edx
  803c2a:	f7 f7                	div    %edi
  803c2c:	89 d3                	mov    %edx,%ebx
  803c2e:	f7 24 24             	mull   (%esp)
  803c31:	89 c6                	mov    %eax,%esi
  803c33:	89 d1                	mov    %edx,%ecx
  803c35:	39 d3                	cmp    %edx,%ebx
  803c37:	0f 82 87 00 00 00    	jb     803cc4 <__umoddi3+0x134>
  803c3d:	0f 84 91 00 00 00    	je     803cd4 <__umoddi3+0x144>
  803c43:	8b 54 24 04          	mov    0x4(%esp),%edx
  803c47:	29 f2                	sub    %esi,%edx
  803c49:	19 cb                	sbb    %ecx,%ebx
  803c4b:	89 d8                	mov    %ebx,%eax
  803c4d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803c51:	d3 e0                	shl    %cl,%eax
  803c53:	89 e9                	mov    %ebp,%ecx
  803c55:	d3 ea                	shr    %cl,%edx
  803c57:	09 d0                	or     %edx,%eax
  803c59:	89 e9                	mov    %ebp,%ecx
  803c5b:	d3 eb                	shr    %cl,%ebx
  803c5d:	89 da                	mov    %ebx,%edx
  803c5f:	83 c4 1c             	add    $0x1c,%esp
  803c62:	5b                   	pop    %ebx
  803c63:	5e                   	pop    %esi
  803c64:	5f                   	pop    %edi
  803c65:	5d                   	pop    %ebp
  803c66:	c3                   	ret    
  803c67:	90                   	nop
  803c68:	89 fd                	mov    %edi,%ebp
  803c6a:	85 ff                	test   %edi,%edi
  803c6c:	75 0b                	jne    803c79 <__umoddi3+0xe9>
  803c6e:	b8 01 00 00 00       	mov    $0x1,%eax
  803c73:	31 d2                	xor    %edx,%edx
  803c75:	f7 f7                	div    %edi
  803c77:	89 c5                	mov    %eax,%ebp
  803c79:	89 f0                	mov    %esi,%eax
  803c7b:	31 d2                	xor    %edx,%edx
  803c7d:	f7 f5                	div    %ebp
  803c7f:	89 c8                	mov    %ecx,%eax
  803c81:	f7 f5                	div    %ebp
  803c83:	89 d0                	mov    %edx,%eax
  803c85:	e9 44 ff ff ff       	jmp    803bce <__umoddi3+0x3e>
  803c8a:	66 90                	xchg   %ax,%ax
  803c8c:	89 c8                	mov    %ecx,%eax
  803c8e:	89 f2                	mov    %esi,%edx
  803c90:	83 c4 1c             	add    $0x1c,%esp
  803c93:	5b                   	pop    %ebx
  803c94:	5e                   	pop    %esi
  803c95:	5f                   	pop    %edi
  803c96:	5d                   	pop    %ebp
  803c97:	c3                   	ret    
  803c98:	3b 04 24             	cmp    (%esp),%eax
  803c9b:	72 06                	jb     803ca3 <__umoddi3+0x113>
  803c9d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803ca1:	77 0f                	ja     803cb2 <__umoddi3+0x122>
  803ca3:	89 f2                	mov    %esi,%edx
  803ca5:	29 f9                	sub    %edi,%ecx
  803ca7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803cab:	89 14 24             	mov    %edx,(%esp)
  803cae:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803cb2:	8b 44 24 04          	mov    0x4(%esp),%eax
  803cb6:	8b 14 24             	mov    (%esp),%edx
  803cb9:	83 c4 1c             	add    $0x1c,%esp
  803cbc:	5b                   	pop    %ebx
  803cbd:	5e                   	pop    %esi
  803cbe:	5f                   	pop    %edi
  803cbf:	5d                   	pop    %ebp
  803cc0:	c3                   	ret    
  803cc1:	8d 76 00             	lea    0x0(%esi),%esi
  803cc4:	2b 04 24             	sub    (%esp),%eax
  803cc7:	19 fa                	sbb    %edi,%edx
  803cc9:	89 d1                	mov    %edx,%ecx
  803ccb:	89 c6                	mov    %eax,%esi
  803ccd:	e9 71 ff ff ff       	jmp    803c43 <__umoddi3+0xb3>
  803cd2:	66 90                	xchg   %ax,%ax
  803cd4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803cd8:	72 ea                	jb     803cc4 <__umoddi3+0x134>
  803cda:	89 d9                	mov    %ebx,%ecx
  803cdc:	e9 62 ff ff ff       	jmp    803c43 <__umoddi3+0xb3>
