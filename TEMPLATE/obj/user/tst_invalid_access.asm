
obj/user/tst_invalid_access:     file format elf32-i386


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
  800031:	e8 74 02 00 00       	call   8002aa <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:

#include <inc/lib.h>
extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	57                   	push   %edi
  80003c:	56                   	push   %esi
  80003d:	53                   	push   %ebx
  80003e:	81 ec 8c 00 00 00    	sub    $0x8c,%esp
	printStats = 0;
  800044:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  80004b:	00 00 00 

	int eval = 0;
  80004e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)

	cprintf_colored(TEXT_cyan, "%~PART I: Test the Pointer Validation inside fault_handler(): [70%]\n");
  800055:	83 ec 08             	sub    $0x8,%esp
  800058:	68 80 1f 80 00       	push   $0x801f80
  80005d:	6a 03                	push   $0x3
  80005f:	e8 cf 05 00 00       	call   800633 <cprintf_colored>
  800064:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_cyan, "%~=================================================================\n");
  800067:	83 ec 08             	sub    $0x8,%esp
  80006a:	68 c8 1f 80 00       	push   $0x801fc8
  80006f:	6a 03                	push   $0x3
  800071:	e8 bd 05 00 00       	call   800633 <cprintf_colored>
  800076:	83 c4 10             	add    $0x10,%esp
	rsttst();
  800079:	e8 fc 17 00 00       	call   80187a <rsttst>
	int ID1 = sys_create_env("tia_slave1", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  80007e:	a1 20 30 80 00       	mov    0x803020,%eax
  800083:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  800089:	a1 20 30 80 00       	mov    0x803020,%eax
  80008e:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  800094:	a1 20 30 80 00       	mov    0x803020,%eax
  800099:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80009f:	51                   	push   %ecx
  8000a0:	52                   	push   %edx
  8000a1:	50                   	push   %eax
  8000a2:	68 0d 20 80 00       	push   $0x80200d
  8000a7:	e8 b8 16 00 00       	call   801764 <sys_create_env>
  8000ac:	83 c4 10             	add    $0x10,%esp
  8000af:	89 45 e0             	mov    %eax,-0x20(%ebp)
	sys_run_env(ID1);
  8000b2:	83 ec 0c             	sub    $0xc,%esp
  8000b5:	ff 75 e0             	pushl  -0x20(%ebp)
  8000b8:	e8 c5 16 00 00       	call   801782 <sys_run_env>
  8000bd:	83 c4 10             	add    $0x10,%esp

	int ID2 = sys_create_env("tia_slave2", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  8000c0:	a1 20 30 80 00       	mov    0x803020,%eax
  8000c5:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  8000cb:	a1 20 30 80 00       	mov    0x803020,%eax
  8000d0:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  8000d6:	a1 20 30 80 00       	mov    0x803020,%eax
  8000db:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  8000e1:	51                   	push   %ecx
  8000e2:	52                   	push   %edx
  8000e3:	50                   	push   %eax
  8000e4:	68 18 20 80 00       	push   $0x802018
  8000e9:	e8 76 16 00 00       	call   801764 <sys_create_env>
  8000ee:	83 c4 10             	add    $0x10,%esp
  8000f1:	89 45 dc             	mov    %eax,-0x24(%ebp)
	sys_run_env(ID2);
  8000f4:	83 ec 0c             	sub    $0xc,%esp
  8000f7:	ff 75 dc             	pushl  -0x24(%ebp)
  8000fa:	e8 83 16 00 00       	call   801782 <sys_run_env>
  8000ff:	83 c4 10             	add    $0x10,%esp

	int ID3 = sys_create_env("tia_slave3", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  800102:	a1 20 30 80 00       	mov    0x803020,%eax
  800107:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  80010d:	a1 20 30 80 00       	mov    0x803020,%eax
  800112:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  800118:	a1 20 30 80 00       	mov    0x803020,%eax
  80011d:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800123:	51                   	push   %ecx
  800124:	52                   	push   %edx
  800125:	50                   	push   %eax
  800126:	68 23 20 80 00       	push   $0x802023
  80012b:	e8 34 16 00 00       	call   801764 <sys_create_env>
  800130:	83 c4 10             	add    $0x10,%esp
  800133:	89 45 d8             	mov    %eax,-0x28(%ebp)
	sys_run_env(ID3);
  800136:	83 ec 0c             	sub    $0xc,%esp
  800139:	ff 75 d8             	pushl  -0x28(%ebp)
  80013c:	e8 41 16 00 00       	call   801782 <sys_run_env>
  800141:	83 c4 10             	add    $0x10,%esp
	env_sleep(10000);
  800144:	83 ec 0c             	sub    $0xc,%esp
  800147:	68 10 27 00 00       	push   $0x2710
  80014c:	e8 0d 19 00 00       	call   801a5e <env_sleep>
  800151:	83 c4 10             	add    $0x10,%esp

	char isKernPanicCmd[100] = "__IsKernPanic__" ;
  800154:	8d 85 70 ff ff ff    	lea    -0x90(%ebp),%eax
  80015a:	bb b3 21 80 00       	mov    $0x8021b3,%ebx
  80015f:	ba 04 00 00 00       	mov    $0x4,%edx
  800164:	89 c7                	mov    %eax,%edi
  800166:	89 de                	mov    %ebx,%esi
  800168:	89 d1                	mov    %edx,%ecx
  80016a:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  80016c:	8d 55 80             	lea    -0x80(%ebp),%edx
  80016f:	b9 15 00 00 00       	mov    $0x15,%ecx
  800174:	b8 00 00 00 00       	mov    $0x0,%eax
  800179:	89 d7                	mov    %edx,%edi
  80017b:	f3 ab                	rep stos %eax,%es:(%edi)
	int isKernPanic = 0;
  80017d:	c7 85 6c ff ff ff 00 	movl   $0x0,-0x94(%ebp)
  800184:	00 00 00 
	sys_utilities(isKernPanicCmd, (uint32)(&isKernPanic));
  800187:	8d 85 6c ff ff ff    	lea    -0x94(%ebp),%eax
  80018d:	83 ec 08             	sub    $0x8,%esp
  800190:	50                   	push   %eax
  800191:	8d 85 70 ff ff ff    	lea    -0x90(%ebp),%eax
  800197:	50                   	push   %eax
  800198:	e8 35 18 00 00       	call   8019d2 <sys_utilities>
  80019d:	83 c4 10             	add    $0x10,%esp
	if (gettst() != 0 || isKernPanic)
  8001a0:	e8 4f 17 00 00       	call   8018f4 <gettst>
  8001a5:	85 c0                	test   %eax,%eax
  8001a7:	75 0a                	jne    8001b3 <_main+0x17b>
  8001a9:	8b 85 6c ff ff ff    	mov    -0x94(%ebp),%eax
  8001af:	85 c0                	test   %eax,%eax
  8001b1:	74 14                	je     8001c7 <_main+0x18f>
		cprintf_colored(TEXT_TESTERR_CLR, "\n%~PART I... Failed.\n");
  8001b3:	83 ec 08             	sub    $0x8,%esp
  8001b6:	68 2e 20 80 00       	push   $0x80202e
  8001bb:	6a 0c                	push   $0xc
  8001bd:	e8 71 04 00 00       	call   800633 <cprintf_colored>
  8001c2:	83 c4 10             	add    $0x10,%esp
  8001c5:	eb 16                	jmp    8001dd <_main+0x1a5>
	else
	{
		cprintf_colored(TEXT_green, "\n%~PART I... completed successfully\n\n");
  8001c7:	83 ec 08             	sub    $0x8,%esp
  8001ca:	68 44 20 80 00       	push   $0x802044
  8001cf:	6a 02                	push   $0x2
  8001d1:	e8 5d 04 00 00       	call   800633 <cprintf_colored>
  8001d6:	83 c4 10             	add    $0x10,%esp
		eval += 70;
  8001d9:	83 45 e4 46          	addl   $0x46,-0x1c(%ebp)
	}

	cprintf_colored(TEXT_cyan, "%~PART II: PLACEMENT: Test the Invalid Access to a NON-EXIST page in Page File, Stack & Heap: [30%]\n");
  8001dd:	83 ec 08             	sub    $0x8,%esp
  8001e0:	68 6c 20 80 00       	push   $0x80206c
  8001e5:	6a 03                	push   $0x3
  8001e7:	e8 47 04 00 00       	call   800633 <cprintf_colored>
  8001ec:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_cyan, "%~=================================================================================================\n");
  8001ef:	83 ec 08             	sub    $0x8,%esp
  8001f2:	68 d4 20 80 00       	push   $0x8020d4
  8001f7:	6a 03                	push   $0x3
  8001f9:	e8 35 04 00 00       	call   800633 <cprintf_colored>
  8001fe:	83 c4 10             	add    $0x10,%esp

	rsttst();
  800201:	e8 74 16 00 00       	call   80187a <rsttst>
	int ID4 = sys_create_env("tia_slave4", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  800206:	a1 20 30 80 00       	mov    0x803020,%eax
  80020b:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  800211:	a1 20 30 80 00       	mov    0x803020,%eax
  800216:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  80021c:	a1 20 30 80 00       	mov    0x803020,%eax
  800221:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800227:	51                   	push   %ecx
  800228:	52                   	push   %edx
  800229:	50                   	push   %eax
  80022a:	68 39 21 80 00       	push   $0x802139
  80022f:	e8 30 15 00 00       	call   801764 <sys_create_env>
  800234:	83 c4 10             	add    $0x10,%esp
  800237:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	sys_run_env(ID4);
  80023a:	83 ec 0c             	sub    $0xc,%esp
  80023d:	ff 75 d4             	pushl  -0x2c(%ebp)
  800240:	e8 3d 15 00 00       	call   801782 <sys_run_env>
  800245:	83 c4 10             	add    $0x10,%esp

	env_sleep(10000);
  800248:	83 ec 0c             	sub    $0xc,%esp
  80024b:	68 10 27 00 00       	push   $0x2710
  800250:	e8 09 18 00 00       	call   801a5e <env_sleep>
  800255:	83 c4 10             	add    $0x10,%esp

	if (gettst() != 1)
  800258:	e8 97 16 00 00       	call   8018f4 <gettst>
  80025d:	83 f8 01             	cmp    $0x1,%eax
  800260:	74 14                	je     800276 <_main+0x23e>
		cprintf_colored(TEXT_TESTERR_CLR, "\n%~PART II... Failed.\n");
  800262:	83 ec 08             	sub    $0x8,%esp
  800265:	68 44 21 80 00       	push   $0x802144
  80026a:	6a 0c                	push   $0xc
  80026c:	e8 c2 03 00 00       	call   800633 <cprintf_colored>
  800271:	83 c4 10             	add    $0x10,%esp
  800274:	eb 16                	jmp    80028c <_main+0x254>
	else
	{
		cprintf_colored(TEXT_green, "\n%~PART II... completed successfully\n\n");
  800276:	83 ec 08             	sub    $0x8,%esp
  800279:	68 5c 21 80 00       	push   $0x80215c
  80027e:	6a 02                	push   $0x2
  800280:	e8 ae 03 00 00       	call   800633 <cprintf_colored>
  800285:	83 c4 10             	add    $0x10,%esp
		eval += 30;
  800288:	83 45 e4 1e          	addl   $0x1e,-0x1c(%ebp)
	}
	cprintf_colored(TEXT_light_green, "%~\ntest invalid access completed. Eval = %d%\n\n", eval);
  80028c:	83 ec 04             	sub    $0x4,%esp
  80028f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800292:	68 84 21 80 00       	push   $0x802184
  800297:	6a 0a                	push   $0xa
  800299:	e8 95 03 00 00       	call   800633 <cprintf_colored>
  80029e:	83 c4 10             	add    $0x10,%esp

}
  8002a1:	90                   	nop
  8002a2:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002a5:	5b                   	pop    %ebx
  8002a6:	5e                   	pop    %esi
  8002a7:	5f                   	pop    %edi
  8002a8:	5d                   	pop    %ebp
  8002a9:	c3                   	ret    

008002aa <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8002aa:	55                   	push   %ebp
  8002ab:	89 e5                	mov    %esp,%ebp
  8002ad:	57                   	push   %edi
  8002ae:	56                   	push   %esi
  8002af:	53                   	push   %ebx
  8002b0:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8002b6:	e8 17 15 00 00       	call   8017d2 <sys_getenvindex>
  8002bb:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002be:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002c1:	89 d0                	mov    %edx,%eax
  8002c3:	c1 e0 03             	shl    $0x3,%eax
  8002c6:	01 d0                	add    %edx,%eax
  8002c8:	c1 e0 05             	shl    $0x5,%eax
  8002cb:	01 d0                	add    %edx,%eax
  8002cd:	c1 e0 04             	shl    $0x4,%eax
  8002d0:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002d5:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002da:	a1 20 30 80 00       	mov    0x803020,%eax
  8002df:	8a 40 10             	mov    0x10(%eax),%al
  8002e2:	84 c0                	test   %al,%al
  8002e4:	74 0d                	je     8002f3 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002e6:	a1 20 30 80 00       	mov    0x803020,%eax
  8002eb:	83 c0 10             	add    $0x10,%eax
  8002ee:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8002f3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8002f7:	7e 0a                	jle    800303 <libmain+0x59>
		binaryname = argv[0];
  8002f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002fc:	8b 00                	mov    (%eax),%eax
  8002fe:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800303:	83 ec 08             	sub    $0x8,%esp
  800306:	ff 75 0c             	pushl  0xc(%ebp)
  800309:	ff 75 08             	pushl  0x8(%ebp)
  80030c:	e8 27 fd ff ff       	call   800038 <_main>
  800311:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800314:	a1 00 30 80 00       	mov    0x803000,%eax
  800319:	85 c0                	test   %eax,%eax
  80031b:	0f 84 d3 01 00 00    	je     8004f4 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800321:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800327:	bb 93 23 80 00       	mov    $0x802393,%ebx
  80032c:	ba 0e 00 00 00       	mov    $0xe,%edx
  800331:	89 c7                	mov    %eax,%edi
  800333:	89 de                	mov    %ebx,%esi
  800335:	89 d1                	mov    %edx,%ecx
  800337:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800339:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80033f:	b9 56 00 00 00       	mov    $0x56,%ecx
  800344:	b0 00                	mov    $0x0,%al
  800346:	89 d7                	mov    %edx,%edi
  800348:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80034a:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800351:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800354:	83 ec 08             	sub    $0x8,%esp
  800357:	50                   	push   %eax
  800358:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80035e:	50                   	push   %eax
  80035f:	e8 6e 16 00 00       	call   8019d2 <sys_utilities>
  800364:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800367:	e8 ee 11 00 00       	call   80155a <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80036c:	83 ec 0c             	sub    $0xc,%esp
  80036f:	68 30 22 80 00       	push   $0x802230
  800374:	e8 8d 02 00 00       	call   800606 <cprintf>
  800379:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80037c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80037f:	85 c0                	test   %eax,%eax
  800381:	74 58                	je     8003db <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800383:	e8 68 16 00 00       	call   8019f0 <sys_get_optimal_num_faults>
  800388:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80038b:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800391:	bb f7 23 80 00       	mov    $0x8023f7,%ebx
  800396:	ba 11 00 00 00       	mov    $0x11,%edx
  80039b:	89 c7                	mov    %eax,%edi
  80039d:	89 de                	mov    %ebx,%esi
  80039f:	89 d1                	mov    %edx,%ecx
  8003a1:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8003a3:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8003a6:	b9 53 00 00 00       	mov    $0x53,%ecx
  8003ab:	b0 00                	mov    $0x0,%al
  8003ad:	89 d7                	mov    %edx,%edi
  8003af:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8003b1:	83 ec 08             	sub    $0x8,%esp
  8003b4:	ff 75 dc             	pushl  -0x24(%ebp)
  8003b7:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003bd:	50                   	push   %eax
  8003be:	e8 0f 16 00 00       	call   8019d2 <sys_utilities>
  8003c3:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003c6:	83 ec 08             	sub    $0x8,%esp
  8003c9:	ff 75 dc             	pushl  -0x24(%ebp)
  8003cc:	68 58 22 80 00       	push   $0x802258
  8003d1:	e8 30 02 00 00       	call   800606 <cprintf>
  8003d6:	83 c4 10             	add    $0x10,%esp
  8003d9:	eb 59                	jmp    800434 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003db:	a1 20 30 80 00       	mov    0x803020,%eax
  8003e0:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8003e6:	a1 20 30 80 00       	mov    0x803020,%eax
  8003eb:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8003f1:	83 ec 04             	sub    $0x4,%esp
  8003f4:	52                   	push   %edx
  8003f5:	50                   	push   %eax
  8003f6:	68 7c 22 80 00       	push   $0x80227c
  8003fb:	e8 06 02 00 00       	call   800606 <cprintf>
  800400:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800403:	a1 20 30 80 00       	mov    0x803020,%eax
  800408:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80040e:	a1 20 30 80 00       	mov    0x803020,%eax
  800413:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800419:	a1 20 30 80 00       	mov    0x803020,%eax
  80041e:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800424:	51                   	push   %ecx
  800425:	52                   	push   %edx
  800426:	50                   	push   %eax
  800427:	68 a8 22 80 00       	push   $0x8022a8
  80042c:	e8 d5 01 00 00       	call   800606 <cprintf>
  800431:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800434:	a1 20 30 80 00       	mov    0x803020,%eax
  800439:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80043f:	83 ec 08             	sub    $0x8,%esp
  800442:	50                   	push   %eax
  800443:	68 05 23 80 00       	push   $0x802305
  800448:	e8 b9 01 00 00       	call   800606 <cprintf>
  80044d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800450:	83 ec 0c             	sub    $0xc,%esp
  800453:	68 1e 23 80 00       	push   $0x80231e
  800458:	e8 a9 01 00 00       	call   800606 <cprintf>
  80045d:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800460:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800467:	eb 28                	jmp    800491 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800469:	a1 20 30 80 00       	mov    0x803020,%eax
  80046e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800471:	81 c2 74 04 00 00    	add    $0x474,%edx
  800477:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80047a:	83 ec 04             	sub    $0x4,%esp
  80047d:	50                   	push   %eax
  80047e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800481:	68 3a 23 80 00       	push   $0x80233a
  800486:	e8 7b 01 00 00       	call   800606 <cprintf>
  80048b:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80048e:	ff 45 e4             	incl   -0x1c(%ebp)
  800491:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800495:	7e d2                	jle    800469 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800497:	83 ec 0c             	sub    $0xc,%esp
  80049a:	68 49 23 80 00       	push   $0x802349
  80049f:	e8 62 01 00 00       	call   800606 <cprintf>
  8004a4:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8004a7:	a1 20 30 80 00       	mov    0x803020,%eax
  8004ac:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8004b2:	83 ec 08             	sub    $0x8,%esp
  8004b5:	50                   	push   %eax
  8004b6:	68 50 23 80 00       	push   $0x802350
  8004bb:	e8 46 01 00 00       	call   800606 <cprintf>
  8004c0:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004c3:	a1 20 30 80 00       	mov    0x803020,%eax
  8004c8:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8004ce:	83 ec 08             	sub    $0x8,%esp
  8004d1:	50                   	push   %eax
  8004d2:	68 70 23 80 00       	push   $0x802370
  8004d7:	e8 2a 01 00 00       	call   800606 <cprintf>
  8004dc:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004df:	83 ec 0c             	sub    $0xc,%esp
  8004e2:	68 30 22 80 00       	push   $0x802230
  8004e7:	e8 1a 01 00 00       	call   800606 <cprintf>
  8004ec:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004ef:	e8 80 10 00 00       	call   801574 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004f4:	e8 1f 00 00 00       	call   800518 <exit>
}
  8004f9:	90                   	nop
  8004fa:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004fd:	5b                   	pop    %ebx
  8004fe:	5e                   	pop    %esi
  8004ff:	5f                   	pop    %edi
  800500:	5d                   	pop    %ebp
  800501:	c3                   	ret    

00800502 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800502:	55                   	push   %ebp
  800503:	89 e5                	mov    %esp,%ebp
  800505:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800508:	83 ec 0c             	sub    $0xc,%esp
  80050b:	6a 00                	push   $0x0
  80050d:	e8 8c 12 00 00       	call   80179e <sys_destroy_env>
  800512:	83 c4 10             	add    $0x10,%esp
}
  800515:	90                   	nop
  800516:	c9                   	leave  
  800517:	c3                   	ret    

00800518 <exit>:

void
exit(void)
{
  800518:	55                   	push   %ebp
  800519:	89 e5                	mov    %esp,%ebp
  80051b:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80051e:	e8 e1 12 00 00       	call   801804 <sys_exit_env>
}
  800523:	90                   	nop
  800524:	c9                   	leave  
  800525:	c3                   	ret    

00800526 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800526:	55                   	push   %ebp
  800527:	89 e5                	mov    %esp,%ebp
  800529:	53                   	push   %ebx
  80052a:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80052d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800530:	8b 00                	mov    (%eax),%eax
  800532:	8d 48 01             	lea    0x1(%eax),%ecx
  800535:	8b 55 0c             	mov    0xc(%ebp),%edx
  800538:	89 0a                	mov    %ecx,(%edx)
  80053a:	8b 55 08             	mov    0x8(%ebp),%edx
  80053d:	88 d1                	mov    %dl,%cl
  80053f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800542:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800546:	8b 45 0c             	mov    0xc(%ebp),%eax
  800549:	8b 00                	mov    (%eax),%eax
  80054b:	3d ff 00 00 00       	cmp    $0xff,%eax
  800550:	75 30                	jne    800582 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800552:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800558:	a0 40 30 80 00       	mov    0x803040,%al
  80055d:	0f b6 c0             	movzbl %al,%eax
  800560:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800563:	8b 09                	mov    (%ecx),%ecx
  800565:	89 cb                	mov    %ecx,%ebx
  800567:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80056a:	83 c1 08             	add    $0x8,%ecx
  80056d:	52                   	push   %edx
  80056e:	50                   	push   %eax
  80056f:	53                   	push   %ebx
  800570:	51                   	push   %ecx
  800571:	e8 a0 0f 00 00       	call   801516 <sys_cputs>
  800576:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800579:	8b 45 0c             	mov    0xc(%ebp),%eax
  80057c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800582:	8b 45 0c             	mov    0xc(%ebp),%eax
  800585:	8b 40 04             	mov    0x4(%eax),%eax
  800588:	8d 50 01             	lea    0x1(%eax),%edx
  80058b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80058e:	89 50 04             	mov    %edx,0x4(%eax)
}
  800591:	90                   	nop
  800592:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800595:	c9                   	leave  
  800596:	c3                   	ret    

00800597 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800597:	55                   	push   %ebp
  800598:	89 e5                	mov    %esp,%ebp
  80059a:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8005a0:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8005a7:	00 00 00 
	b.cnt = 0;
  8005aa:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8005b1:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8005b4:	ff 75 0c             	pushl  0xc(%ebp)
  8005b7:	ff 75 08             	pushl  0x8(%ebp)
  8005ba:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005c0:	50                   	push   %eax
  8005c1:	68 26 05 80 00       	push   $0x800526
  8005c6:	e8 5a 02 00 00       	call   800825 <vprintfmt>
  8005cb:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8005ce:	8b 15 28 31 80 00    	mov    0x803128,%edx
  8005d4:	a0 40 30 80 00       	mov    0x803040,%al
  8005d9:	0f b6 c0             	movzbl %al,%eax
  8005dc:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8005e2:	52                   	push   %edx
  8005e3:	50                   	push   %eax
  8005e4:	51                   	push   %ecx
  8005e5:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005eb:	83 c0 08             	add    $0x8,%eax
  8005ee:	50                   	push   %eax
  8005ef:	e8 22 0f 00 00       	call   801516 <sys_cputs>
  8005f4:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8005f7:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8005fe:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800604:	c9                   	leave  
  800605:	c3                   	ret    

00800606 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800606:	55                   	push   %ebp
  800607:	89 e5                	mov    %esp,%ebp
  800609:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80060c:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800613:	8d 45 0c             	lea    0xc(%ebp),%eax
  800616:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800619:	8b 45 08             	mov    0x8(%ebp),%eax
  80061c:	83 ec 08             	sub    $0x8,%esp
  80061f:	ff 75 f4             	pushl  -0xc(%ebp)
  800622:	50                   	push   %eax
  800623:	e8 6f ff ff ff       	call   800597 <vcprintf>
  800628:	83 c4 10             	add    $0x10,%esp
  80062b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80062e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800631:	c9                   	leave  
  800632:	c3                   	ret    

00800633 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800633:	55                   	push   %ebp
  800634:	89 e5                	mov    %esp,%ebp
  800636:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800639:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800640:	8b 45 08             	mov    0x8(%ebp),%eax
  800643:	c1 e0 08             	shl    $0x8,%eax
  800646:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  80064b:	8d 45 0c             	lea    0xc(%ebp),%eax
  80064e:	83 c0 04             	add    $0x4,%eax
  800651:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800654:	8b 45 0c             	mov    0xc(%ebp),%eax
  800657:	83 ec 08             	sub    $0x8,%esp
  80065a:	ff 75 f4             	pushl  -0xc(%ebp)
  80065d:	50                   	push   %eax
  80065e:	e8 34 ff ff ff       	call   800597 <vcprintf>
  800663:	83 c4 10             	add    $0x10,%esp
  800666:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800669:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  800670:	07 00 00 

	return cnt;
  800673:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800676:	c9                   	leave  
  800677:	c3                   	ret    

00800678 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800678:	55                   	push   %ebp
  800679:	89 e5                	mov    %esp,%ebp
  80067b:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80067e:	e8 d7 0e 00 00       	call   80155a <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800683:	8d 45 0c             	lea    0xc(%ebp),%eax
  800686:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800689:	8b 45 08             	mov    0x8(%ebp),%eax
  80068c:	83 ec 08             	sub    $0x8,%esp
  80068f:	ff 75 f4             	pushl  -0xc(%ebp)
  800692:	50                   	push   %eax
  800693:	e8 ff fe ff ff       	call   800597 <vcprintf>
  800698:	83 c4 10             	add    $0x10,%esp
  80069b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80069e:	e8 d1 0e 00 00       	call   801574 <sys_unlock_cons>
	return cnt;
  8006a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006a6:	c9                   	leave  
  8006a7:	c3                   	ret    

008006a8 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8006a8:	55                   	push   %ebp
  8006a9:	89 e5                	mov    %esp,%ebp
  8006ab:	53                   	push   %ebx
  8006ac:	83 ec 14             	sub    $0x14,%esp
  8006af:	8b 45 10             	mov    0x10(%ebp),%eax
  8006b2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8006b5:	8b 45 14             	mov    0x14(%ebp),%eax
  8006b8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8006bb:	8b 45 18             	mov    0x18(%ebp),%eax
  8006be:	ba 00 00 00 00       	mov    $0x0,%edx
  8006c3:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006c6:	77 55                	ja     80071d <printnum+0x75>
  8006c8:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006cb:	72 05                	jb     8006d2 <printnum+0x2a>
  8006cd:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8006d0:	77 4b                	ja     80071d <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8006d2:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8006d5:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8006d8:	8b 45 18             	mov    0x18(%ebp),%eax
  8006db:	ba 00 00 00 00       	mov    $0x0,%edx
  8006e0:	52                   	push   %edx
  8006e1:	50                   	push   %eax
  8006e2:	ff 75 f4             	pushl  -0xc(%ebp)
  8006e5:	ff 75 f0             	pushl  -0x10(%ebp)
  8006e8:	e8 1f 16 00 00       	call   801d0c <__udivdi3>
  8006ed:	83 c4 10             	add    $0x10,%esp
  8006f0:	83 ec 04             	sub    $0x4,%esp
  8006f3:	ff 75 20             	pushl  0x20(%ebp)
  8006f6:	53                   	push   %ebx
  8006f7:	ff 75 18             	pushl  0x18(%ebp)
  8006fa:	52                   	push   %edx
  8006fb:	50                   	push   %eax
  8006fc:	ff 75 0c             	pushl  0xc(%ebp)
  8006ff:	ff 75 08             	pushl  0x8(%ebp)
  800702:	e8 a1 ff ff ff       	call   8006a8 <printnum>
  800707:	83 c4 20             	add    $0x20,%esp
  80070a:	eb 1a                	jmp    800726 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80070c:	83 ec 08             	sub    $0x8,%esp
  80070f:	ff 75 0c             	pushl  0xc(%ebp)
  800712:	ff 75 20             	pushl  0x20(%ebp)
  800715:	8b 45 08             	mov    0x8(%ebp),%eax
  800718:	ff d0                	call   *%eax
  80071a:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80071d:	ff 4d 1c             	decl   0x1c(%ebp)
  800720:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800724:	7f e6                	jg     80070c <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800726:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800729:	bb 00 00 00 00       	mov    $0x0,%ebx
  80072e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800731:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800734:	53                   	push   %ebx
  800735:	51                   	push   %ecx
  800736:	52                   	push   %edx
  800737:	50                   	push   %eax
  800738:	e8 df 16 00 00       	call   801e1c <__umoddi3>
  80073d:	83 c4 10             	add    $0x10,%esp
  800740:	05 74 26 80 00       	add    $0x802674,%eax
  800745:	8a 00                	mov    (%eax),%al
  800747:	0f be c0             	movsbl %al,%eax
  80074a:	83 ec 08             	sub    $0x8,%esp
  80074d:	ff 75 0c             	pushl  0xc(%ebp)
  800750:	50                   	push   %eax
  800751:	8b 45 08             	mov    0x8(%ebp),%eax
  800754:	ff d0                	call   *%eax
  800756:	83 c4 10             	add    $0x10,%esp
}
  800759:	90                   	nop
  80075a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80075d:	c9                   	leave  
  80075e:	c3                   	ret    

0080075f <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80075f:	55                   	push   %ebp
  800760:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800762:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800766:	7e 1c                	jle    800784 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800768:	8b 45 08             	mov    0x8(%ebp),%eax
  80076b:	8b 00                	mov    (%eax),%eax
  80076d:	8d 50 08             	lea    0x8(%eax),%edx
  800770:	8b 45 08             	mov    0x8(%ebp),%eax
  800773:	89 10                	mov    %edx,(%eax)
  800775:	8b 45 08             	mov    0x8(%ebp),%eax
  800778:	8b 00                	mov    (%eax),%eax
  80077a:	83 e8 08             	sub    $0x8,%eax
  80077d:	8b 50 04             	mov    0x4(%eax),%edx
  800780:	8b 00                	mov    (%eax),%eax
  800782:	eb 40                	jmp    8007c4 <getuint+0x65>
	else if (lflag)
  800784:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800788:	74 1e                	je     8007a8 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80078a:	8b 45 08             	mov    0x8(%ebp),%eax
  80078d:	8b 00                	mov    (%eax),%eax
  80078f:	8d 50 04             	lea    0x4(%eax),%edx
  800792:	8b 45 08             	mov    0x8(%ebp),%eax
  800795:	89 10                	mov    %edx,(%eax)
  800797:	8b 45 08             	mov    0x8(%ebp),%eax
  80079a:	8b 00                	mov    (%eax),%eax
  80079c:	83 e8 04             	sub    $0x4,%eax
  80079f:	8b 00                	mov    (%eax),%eax
  8007a1:	ba 00 00 00 00       	mov    $0x0,%edx
  8007a6:	eb 1c                	jmp    8007c4 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8007a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ab:	8b 00                	mov    (%eax),%eax
  8007ad:	8d 50 04             	lea    0x4(%eax),%edx
  8007b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b3:	89 10                	mov    %edx,(%eax)
  8007b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b8:	8b 00                	mov    (%eax),%eax
  8007ba:	83 e8 04             	sub    $0x4,%eax
  8007bd:	8b 00                	mov    (%eax),%eax
  8007bf:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8007c4:	5d                   	pop    %ebp
  8007c5:	c3                   	ret    

008007c6 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8007c6:	55                   	push   %ebp
  8007c7:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007c9:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007cd:	7e 1c                	jle    8007eb <getint+0x25>
		return va_arg(*ap, long long);
  8007cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d2:	8b 00                	mov    (%eax),%eax
  8007d4:	8d 50 08             	lea    0x8(%eax),%edx
  8007d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007da:	89 10                	mov    %edx,(%eax)
  8007dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8007df:	8b 00                	mov    (%eax),%eax
  8007e1:	83 e8 08             	sub    $0x8,%eax
  8007e4:	8b 50 04             	mov    0x4(%eax),%edx
  8007e7:	8b 00                	mov    (%eax),%eax
  8007e9:	eb 38                	jmp    800823 <getint+0x5d>
	else if (lflag)
  8007eb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007ef:	74 1a                	je     80080b <getint+0x45>
		return va_arg(*ap, long);
  8007f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f4:	8b 00                	mov    (%eax),%eax
  8007f6:	8d 50 04             	lea    0x4(%eax),%edx
  8007f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fc:	89 10                	mov    %edx,(%eax)
  8007fe:	8b 45 08             	mov    0x8(%ebp),%eax
  800801:	8b 00                	mov    (%eax),%eax
  800803:	83 e8 04             	sub    $0x4,%eax
  800806:	8b 00                	mov    (%eax),%eax
  800808:	99                   	cltd   
  800809:	eb 18                	jmp    800823 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80080b:	8b 45 08             	mov    0x8(%ebp),%eax
  80080e:	8b 00                	mov    (%eax),%eax
  800810:	8d 50 04             	lea    0x4(%eax),%edx
  800813:	8b 45 08             	mov    0x8(%ebp),%eax
  800816:	89 10                	mov    %edx,(%eax)
  800818:	8b 45 08             	mov    0x8(%ebp),%eax
  80081b:	8b 00                	mov    (%eax),%eax
  80081d:	83 e8 04             	sub    $0x4,%eax
  800820:	8b 00                	mov    (%eax),%eax
  800822:	99                   	cltd   
}
  800823:	5d                   	pop    %ebp
  800824:	c3                   	ret    

00800825 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800825:	55                   	push   %ebp
  800826:	89 e5                	mov    %esp,%ebp
  800828:	56                   	push   %esi
  800829:	53                   	push   %ebx
  80082a:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80082d:	eb 17                	jmp    800846 <vprintfmt+0x21>
			if (ch == '\0')
  80082f:	85 db                	test   %ebx,%ebx
  800831:	0f 84 c1 03 00 00    	je     800bf8 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800837:	83 ec 08             	sub    $0x8,%esp
  80083a:	ff 75 0c             	pushl  0xc(%ebp)
  80083d:	53                   	push   %ebx
  80083e:	8b 45 08             	mov    0x8(%ebp),%eax
  800841:	ff d0                	call   *%eax
  800843:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800846:	8b 45 10             	mov    0x10(%ebp),%eax
  800849:	8d 50 01             	lea    0x1(%eax),%edx
  80084c:	89 55 10             	mov    %edx,0x10(%ebp)
  80084f:	8a 00                	mov    (%eax),%al
  800851:	0f b6 d8             	movzbl %al,%ebx
  800854:	83 fb 25             	cmp    $0x25,%ebx
  800857:	75 d6                	jne    80082f <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800859:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80085d:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800864:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80086b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800872:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800879:	8b 45 10             	mov    0x10(%ebp),%eax
  80087c:	8d 50 01             	lea    0x1(%eax),%edx
  80087f:	89 55 10             	mov    %edx,0x10(%ebp)
  800882:	8a 00                	mov    (%eax),%al
  800884:	0f b6 d8             	movzbl %al,%ebx
  800887:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80088a:	83 f8 5b             	cmp    $0x5b,%eax
  80088d:	0f 87 3d 03 00 00    	ja     800bd0 <vprintfmt+0x3ab>
  800893:	8b 04 85 98 26 80 00 	mov    0x802698(,%eax,4),%eax
  80089a:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80089c:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8008a0:	eb d7                	jmp    800879 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8008a2:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8008a6:	eb d1                	jmp    800879 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008a8:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8008af:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8008b2:	89 d0                	mov    %edx,%eax
  8008b4:	c1 e0 02             	shl    $0x2,%eax
  8008b7:	01 d0                	add    %edx,%eax
  8008b9:	01 c0                	add    %eax,%eax
  8008bb:	01 d8                	add    %ebx,%eax
  8008bd:	83 e8 30             	sub    $0x30,%eax
  8008c0:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8008c3:	8b 45 10             	mov    0x10(%ebp),%eax
  8008c6:	8a 00                	mov    (%eax),%al
  8008c8:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8008cb:	83 fb 2f             	cmp    $0x2f,%ebx
  8008ce:	7e 3e                	jle    80090e <vprintfmt+0xe9>
  8008d0:	83 fb 39             	cmp    $0x39,%ebx
  8008d3:	7f 39                	jg     80090e <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008d5:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8008d8:	eb d5                	jmp    8008af <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8008da:	8b 45 14             	mov    0x14(%ebp),%eax
  8008dd:	83 c0 04             	add    $0x4,%eax
  8008e0:	89 45 14             	mov    %eax,0x14(%ebp)
  8008e3:	8b 45 14             	mov    0x14(%ebp),%eax
  8008e6:	83 e8 04             	sub    $0x4,%eax
  8008e9:	8b 00                	mov    (%eax),%eax
  8008eb:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8008ee:	eb 1f                	jmp    80090f <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8008f0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008f4:	79 83                	jns    800879 <vprintfmt+0x54>
				width = 0;
  8008f6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8008fd:	e9 77 ff ff ff       	jmp    800879 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800902:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800909:	e9 6b ff ff ff       	jmp    800879 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80090e:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80090f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800913:	0f 89 60 ff ff ff    	jns    800879 <vprintfmt+0x54>
				width = precision, precision = -1;
  800919:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80091c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80091f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800926:	e9 4e ff ff ff       	jmp    800879 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80092b:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80092e:	e9 46 ff ff ff       	jmp    800879 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800933:	8b 45 14             	mov    0x14(%ebp),%eax
  800936:	83 c0 04             	add    $0x4,%eax
  800939:	89 45 14             	mov    %eax,0x14(%ebp)
  80093c:	8b 45 14             	mov    0x14(%ebp),%eax
  80093f:	83 e8 04             	sub    $0x4,%eax
  800942:	8b 00                	mov    (%eax),%eax
  800944:	83 ec 08             	sub    $0x8,%esp
  800947:	ff 75 0c             	pushl  0xc(%ebp)
  80094a:	50                   	push   %eax
  80094b:	8b 45 08             	mov    0x8(%ebp),%eax
  80094e:	ff d0                	call   *%eax
  800950:	83 c4 10             	add    $0x10,%esp
			break;
  800953:	e9 9b 02 00 00       	jmp    800bf3 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800958:	8b 45 14             	mov    0x14(%ebp),%eax
  80095b:	83 c0 04             	add    $0x4,%eax
  80095e:	89 45 14             	mov    %eax,0x14(%ebp)
  800961:	8b 45 14             	mov    0x14(%ebp),%eax
  800964:	83 e8 04             	sub    $0x4,%eax
  800967:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800969:	85 db                	test   %ebx,%ebx
  80096b:	79 02                	jns    80096f <vprintfmt+0x14a>
				err = -err;
  80096d:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80096f:	83 fb 64             	cmp    $0x64,%ebx
  800972:	7f 0b                	jg     80097f <vprintfmt+0x15a>
  800974:	8b 34 9d e0 24 80 00 	mov    0x8024e0(,%ebx,4),%esi
  80097b:	85 f6                	test   %esi,%esi
  80097d:	75 19                	jne    800998 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80097f:	53                   	push   %ebx
  800980:	68 85 26 80 00       	push   $0x802685
  800985:	ff 75 0c             	pushl  0xc(%ebp)
  800988:	ff 75 08             	pushl  0x8(%ebp)
  80098b:	e8 70 02 00 00       	call   800c00 <printfmt>
  800990:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800993:	e9 5b 02 00 00       	jmp    800bf3 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800998:	56                   	push   %esi
  800999:	68 8e 26 80 00       	push   $0x80268e
  80099e:	ff 75 0c             	pushl  0xc(%ebp)
  8009a1:	ff 75 08             	pushl  0x8(%ebp)
  8009a4:	e8 57 02 00 00       	call   800c00 <printfmt>
  8009a9:	83 c4 10             	add    $0x10,%esp
			break;
  8009ac:	e9 42 02 00 00       	jmp    800bf3 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8009b1:	8b 45 14             	mov    0x14(%ebp),%eax
  8009b4:	83 c0 04             	add    $0x4,%eax
  8009b7:	89 45 14             	mov    %eax,0x14(%ebp)
  8009ba:	8b 45 14             	mov    0x14(%ebp),%eax
  8009bd:	83 e8 04             	sub    $0x4,%eax
  8009c0:	8b 30                	mov    (%eax),%esi
  8009c2:	85 f6                	test   %esi,%esi
  8009c4:	75 05                	jne    8009cb <vprintfmt+0x1a6>
				p = "(null)";
  8009c6:	be 91 26 80 00       	mov    $0x802691,%esi
			if (width > 0 && padc != '-')
  8009cb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009cf:	7e 6d                	jle    800a3e <vprintfmt+0x219>
  8009d1:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8009d5:	74 67                	je     800a3e <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8009d7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009da:	83 ec 08             	sub    $0x8,%esp
  8009dd:	50                   	push   %eax
  8009de:	56                   	push   %esi
  8009df:	e8 1e 03 00 00       	call   800d02 <strnlen>
  8009e4:	83 c4 10             	add    $0x10,%esp
  8009e7:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8009ea:	eb 16                	jmp    800a02 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8009ec:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8009f0:	83 ec 08             	sub    $0x8,%esp
  8009f3:	ff 75 0c             	pushl  0xc(%ebp)
  8009f6:	50                   	push   %eax
  8009f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fa:	ff d0                	call   *%eax
  8009fc:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8009ff:	ff 4d e4             	decl   -0x1c(%ebp)
  800a02:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a06:	7f e4                	jg     8009ec <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a08:	eb 34                	jmp    800a3e <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a0a:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a0e:	74 1c                	je     800a2c <vprintfmt+0x207>
  800a10:	83 fb 1f             	cmp    $0x1f,%ebx
  800a13:	7e 05                	jle    800a1a <vprintfmt+0x1f5>
  800a15:	83 fb 7e             	cmp    $0x7e,%ebx
  800a18:	7e 12                	jle    800a2c <vprintfmt+0x207>
					putch('?', putdat);
  800a1a:	83 ec 08             	sub    $0x8,%esp
  800a1d:	ff 75 0c             	pushl  0xc(%ebp)
  800a20:	6a 3f                	push   $0x3f
  800a22:	8b 45 08             	mov    0x8(%ebp),%eax
  800a25:	ff d0                	call   *%eax
  800a27:	83 c4 10             	add    $0x10,%esp
  800a2a:	eb 0f                	jmp    800a3b <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a2c:	83 ec 08             	sub    $0x8,%esp
  800a2f:	ff 75 0c             	pushl  0xc(%ebp)
  800a32:	53                   	push   %ebx
  800a33:	8b 45 08             	mov    0x8(%ebp),%eax
  800a36:	ff d0                	call   *%eax
  800a38:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a3b:	ff 4d e4             	decl   -0x1c(%ebp)
  800a3e:	89 f0                	mov    %esi,%eax
  800a40:	8d 70 01             	lea    0x1(%eax),%esi
  800a43:	8a 00                	mov    (%eax),%al
  800a45:	0f be d8             	movsbl %al,%ebx
  800a48:	85 db                	test   %ebx,%ebx
  800a4a:	74 24                	je     800a70 <vprintfmt+0x24b>
  800a4c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a50:	78 b8                	js     800a0a <vprintfmt+0x1e5>
  800a52:	ff 4d e0             	decl   -0x20(%ebp)
  800a55:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a59:	79 af                	jns    800a0a <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a5b:	eb 13                	jmp    800a70 <vprintfmt+0x24b>
				putch(' ', putdat);
  800a5d:	83 ec 08             	sub    $0x8,%esp
  800a60:	ff 75 0c             	pushl  0xc(%ebp)
  800a63:	6a 20                	push   $0x20
  800a65:	8b 45 08             	mov    0x8(%ebp),%eax
  800a68:	ff d0                	call   *%eax
  800a6a:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a6d:	ff 4d e4             	decl   -0x1c(%ebp)
  800a70:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a74:	7f e7                	jg     800a5d <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a76:	e9 78 01 00 00       	jmp    800bf3 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a7b:	83 ec 08             	sub    $0x8,%esp
  800a7e:	ff 75 e8             	pushl  -0x18(%ebp)
  800a81:	8d 45 14             	lea    0x14(%ebp),%eax
  800a84:	50                   	push   %eax
  800a85:	e8 3c fd ff ff       	call   8007c6 <getint>
  800a8a:	83 c4 10             	add    $0x10,%esp
  800a8d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a90:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a93:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a96:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a99:	85 d2                	test   %edx,%edx
  800a9b:	79 23                	jns    800ac0 <vprintfmt+0x29b>
				putch('-', putdat);
  800a9d:	83 ec 08             	sub    $0x8,%esp
  800aa0:	ff 75 0c             	pushl  0xc(%ebp)
  800aa3:	6a 2d                	push   $0x2d
  800aa5:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa8:	ff d0                	call   *%eax
  800aaa:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800aad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ab0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ab3:	f7 d8                	neg    %eax
  800ab5:	83 d2 00             	adc    $0x0,%edx
  800ab8:	f7 da                	neg    %edx
  800aba:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800abd:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800ac0:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ac7:	e9 bc 00 00 00       	jmp    800b88 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800acc:	83 ec 08             	sub    $0x8,%esp
  800acf:	ff 75 e8             	pushl  -0x18(%ebp)
  800ad2:	8d 45 14             	lea    0x14(%ebp),%eax
  800ad5:	50                   	push   %eax
  800ad6:	e8 84 fc ff ff       	call   80075f <getuint>
  800adb:	83 c4 10             	add    $0x10,%esp
  800ade:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ae1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800ae4:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800aeb:	e9 98 00 00 00       	jmp    800b88 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800af0:	83 ec 08             	sub    $0x8,%esp
  800af3:	ff 75 0c             	pushl  0xc(%ebp)
  800af6:	6a 58                	push   $0x58
  800af8:	8b 45 08             	mov    0x8(%ebp),%eax
  800afb:	ff d0                	call   *%eax
  800afd:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b00:	83 ec 08             	sub    $0x8,%esp
  800b03:	ff 75 0c             	pushl  0xc(%ebp)
  800b06:	6a 58                	push   $0x58
  800b08:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0b:	ff d0                	call   *%eax
  800b0d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b10:	83 ec 08             	sub    $0x8,%esp
  800b13:	ff 75 0c             	pushl  0xc(%ebp)
  800b16:	6a 58                	push   $0x58
  800b18:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1b:	ff d0                	call   *%eax
  800b1d:	83 c4 10             	add    $0x10,%esp
			break;
  800b20:	e9 ce 00 00 00       	jmp    800bf3 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b25:	83 ec 08             	sub    $0x8,%esp
  800b28:	ff 75 0c             	pushl  0xc(%ebp)
  800b2b:	6a 30                	push   $0x30
  800b2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b30:	ff d0                	call   *%eax
  800b32:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b35:	83 ec 08             	sub    $0x8,%esp
  800b38:	ff 75 0c             	pushl  0xc(%ebp)
  800b3b:	6a 78                	push   $0x78
  800b3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b40:	ff d0                	call   *%eax
  800b42:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b45:	8b 45 14             	mov    0x14(%ebp),%eax
  800b48:	83 c0 04             	add    $0x4,%eax
  800b4b:	89 45 14             	mov    %eax,0x14(%ebp)
  800b4e:	8b 45 14             	mov    0x14(%ebp),%eax
  800b51:	83 e8 04             	sub    $0x4,%eax
  800b54:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b56:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b59:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b60:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b67:	eb 1f                	jmp    800b88 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b69:	83 ec 08             	sub    $0x8,%esp
  800b6c:	ff 75 e8             	pushl  -0x18(%ebp)
  800b6f:	8d 45 14             	lea    0x14(%ebp),%eax
  800b72:	50                   	push   %eax
  800b73:	e8 e7 fb ff ff       	call   80075f <getuint>
  800b78:	83 c4 10             	add    $0x10,%esp
  800b7b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b7e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b81:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b88:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b8c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b8f:	83 ec 04             	sub    $0x4,%esp
  800b92:	52                   	push   %edx
  800b93:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b96:	50                   	push   %eax
  800b97:	ff 75 f4             	pushl  -0xc(%ebp)
  800b9a:	ff 75 f0             	pushl  -0x10(%ebp)
  800b9d:	ff 75 0c             	pushl  0xc(%ebp)
  800ba0:	ff 75 08             	pushl  0x8(%ebp)
  800ba3:	e8 00 fb ff ff       	call   8006a8 <printnum>
  800ba8:	83 c4 20             	add    $0x20,%esp
			break;
  800bab:	eb 46                	jmp    800bf3 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800bad:	83 ec 08             	sub    $0x8,%esp
  800bb0:	ff 75 0c             	pushl  0xc(%ebp)
  800bb3:	53                   	push   %ebx
  800bb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb7:	ff d0                	call   *%eax
  800bb9:	83 c4 10             	add    $0x10,%esp
			break;
  800bbc:	eb 35                	jmp    800bf3 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800bbe:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800bc5:	eb 2c                	jmp    800bf3 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800bc7:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800bce:	eb 23                	jmp    800bf3 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800bd0:	83 ec 08             	sub    $0x8,%esp
  800bd3:	ff 75 0c             	pushl  0xc(%ebp)
  800bd6:	6a 25                	push   $0x25
  800bd8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bdb:	ff d0                	call   *%eax
  800bdd:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800be0:	ff 4d 10             	decl   0x10(%ebp)
  800be3:	eb 03                	jmp    800be8 <vprintfmt+0x3c3>
  800be5:	ff 4d 10             	decl   0x10(%ebp)
  800be8:	8b 45 10             	mov    0x10(%ebp),%eax
  800beb:	48                   	dec    %eax
  800bec:	8a 00                	mov    (%eax),%al
  800bee:	3c 25                	cmp    $0x25,%al
  800bf0:	75 f3                	jne    800be5 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800bf2:	90                   	nop
		}
	}
  800bf3:	e9 35 fc ff ff       	jmp    80082d <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800bf8:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800bf9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800bfc:	5b                   	pop    %ebx
  800bfd:	5e                   	pop    %esi
  800bfe:	5d                   	pop    %ebp
  800bff:	c3                   	ret    

00800c00 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c00:	55                   	push   %ebp
  800c01:	89 e5                	mov    %esp,%ebp
  800c03:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c06:	8d 45 10             	lea    0x10(%ebp),%eax
  800c09:	83 c0 04             	add    $0x4,%eax
  800c0c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c0f:	8b 45 10             	mov    0x10(%ebp),%eax
  800c12:	ff 75 f4             	pushl  -0xc(%ebp)
  800c15:	50                   	push   %eax
  800c16:	ff 75 0c             	pushl  0xc(%ebp)
  800c19:	ff 75 08             	pushl  0x8(%ebp)
  800c1c:	e8 04 fc ff ff       	call   800825 <vprintfmt>
  800c21:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c24:	90                   	nop
  800c25:	c9                   	leave  
  800c26:	c3                   	ret    

00800c27 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c27:	55                   	push   %ebp
  800c28:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c2a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c2d:	8b 40 08             	mov    0x8(%eax),%eax
  800c30:	8d 50 01             	lea    0x1(%eax),%edx
  800c33:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c36:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c39:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3c:	8b 10                	mov    (%eax),%edx
  800c3e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c41:	8b 40 04             	mov    0x4(%eax),%eax
  800c44:	39 c2                	cmp    %eax,%edx
  800c46:	73 12                	jae    800c5a <sprintputch+0x33>
		*b->buf++ = ch;
  800c48:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c4b:	8b 00                	mov    (%eax),%eax
  800c4d:	8d 48 01             	lea    0x1(%eax),%ecx
  800c50:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c53:	89 0a                	mov    %ecx,(%edx)
  800c55:	8b 55 08             	mov    0x8(%ebp),%edx
  800c58:	88 10                	mov    %dl,(%eax)
}
  800c5a:	90                   	nop
  800c5b:	5d                   	pop    %ebp
  800c5c:	c3                   	ret    

00800c5d <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c5d:	55                   	push   %ebp
  800c5e:	89 e5                	mov    %esp,%ebp
  800c60:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c63:	8b 45 08             	mov    0x8(%ebp),%eax
  800c66:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c69:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c6c:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c72:	01 d0                	add    %edx,%eax
  800c74:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c77:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c7e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c82:	74 06                	je     800c8a <vsnprintf+0x2d>
  800c84:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c88:	7f 07                	jg     800c91 <vsnprintf+0x34>
		return -E_INVAL;
  800c8a:	b8 03 00 00 00       	mov    $0x3,%eax
  800c8f:	eb 20                	jmp    800cb1 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c91:	ff 75 14             	pushl  0x14(%ebp)
  800c94:	ff 75 10             	pushl  0x10(%ebp)
  800c97:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c9a:	50                   	push   %eax
  800c9b:	68 27 0c 80 00       	push   $0x800c27
  800ca0:	e8 80 fb ff ff       	call   800825 <vprintfmt>
  800ca5:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ca8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800cab:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800cae:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800cb1:	c9                   	leave  
  800cb2:	c3                   	ret    

00800cb3 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800cb3:	55                   	push   %ebp
  800cb4:	89 e5                	mov    %esp,%ebp
  800cb6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800cb9:	8d 45 10             	lea    0x10(%ebp),%eax
  800cbc:	83 c0 04             	add    $0x4,%eax
  800cbf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800cc2:	8b 45 10             	mov    0x10(%ebp),%eax
  800cc5:	ff 75 f4             	pushl  -0xc(%ebp)
  800cc8:	50                   	push   %eax
  800cc9:	ff 75 0c             	pushl  0xc(%ebp)
  800ccc:	ff 75 08             	pushl  0x8(%ebp)
  800ccf:	e8 89 ff ff ff       	call   800c5d <vsnprintf>
  800cd4:	83 c4 10             	add    $0x10,%esp
  800cd7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800cda:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cdd:	c9                   	leave  
  800cde:	c3                   	ret    

00800cdf <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800cdf:	55                   	push   %ebp
  800ce0:	89 e5                	mov    %esp,%ebp
  800ce2:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800ce5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800cec:	eb 06                	jmp    800cf4 <strlen+0x15>
		n++;
  800cee:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800cf1:	ff 45 08             	incl   0x8(%ebp)
  800cf4:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf7:	8a 00                	mov    (%eax),%al
  800cf9:	84 c0                	test   %al,%al
  800cfb:	75 f1                	jne    800cee <strlen+0xf>
		n++;
	return n;
  800cfd:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d00:	c9                   	leave  
  800d01:	c3                   	ret    

00800d02 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d02:	55                   	push   %ebp
  800d03:	89 e5                	mov    %esp,%ebp
  800d05:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d08:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d0f:	eb 09                	jmp    800d1a <strnlen+0x18>
		n++;
  800d11:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d14:	ff 45 08             	incl   0x8(%ebp)
  800d17:	ff 4d 0c             	decl   0xc(%ebp)
  800d1a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d1e:	74 09                	je     800d29 <strnlen+0x27>
  800d20:	8b 45 08             	mov    0x8(%ebp),%eax
  800d23:	8a 00                	mov    (%eax),%al
  800d25:	84 c0                	test   %al,%al
  800d27:	75 e8                	jne    800d11 <strnlen+0xf>
		n++;
	return n;
  800d29:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d2c:	c9                   	leave  
  800d2d:	c3                   	ret    

00800d2e <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d2e:	55                   	push   %ebp
  800d2f:	89 e5                	mov    %esp,%ebp
  800d31:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d34:	8b 45 08             	mov    0x8(%ebp),%eax
  800d37:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d3a:	90                   	nop
  800d3b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3e:	8d 50 01             	lea    0x1(%eax),%edx
  800d41:	89 55 08             	mov    %edx,0x8(%ebp)
  800d44:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d47:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d4a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d4d:	8a 12                	mov    (%edx),%dl
  800d4f:	88 10                	mov    %dl,(%eax)
  800d51:	8a 00                	mov    (%eax),%al
  800d53:	84 c0                	test   %al,%al
  800d55:	75 e4                	jne    800d3b <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d57:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d5a:	c9                   	leave  
  800d5b:	c3                   	ret    

00800d5c <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d5c:	55                   	push   %ebp
  800d5d:	89 e5                	mov    %esp,%ebp
  800d5f:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d62:	8b 45 08             	mov    0x8(%ebp),%eax
  800d65:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d68:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d6f:	eb 1f                	jmp    800d90 <strncpy+0x34>
		*dst++ = *src;
  800d71:	8b 45 08             	mov    0x8(%ebp),%eax
  800d74:	8d 50 01             	lea    0x1(%eax),%edx
  800d77:	89 55 08             	mov    %edx,0x8(%ebp)
  800d7a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d7d:	8a 12                	mov    (%edx),%dl
  800d7f:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d81:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d84:	8a 00                	mov    (%eax),%al
  800d86:	84 c0                	test   %al,%al
  800d88:	74 03                	je     800d8d <strncpy+0x31>
			src++;
  800d8a:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800d8d:	ff 45 fc             	incl   -0x4(%ebp)
  800d90:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d93:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d96:	72 d9                	jb     800d71 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800d98:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800d9b:	c9                   	leave  
  800d9c:	c3                   	ret    

00800d9d <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800d9d:	55                   	push   %ebp
  800d9e:	89 e5                	mov    %esp,%ebp
  800da0:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800da3:	8b 45 08             	mov    0x8(%ebp),%eax
  800da6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800da9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dad:	74 30                	je     800ddf <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800daf:	eb 16                	jmp    800dc7 <strlcpy+0x2a>
			*dst++ = *src++;
  800db1:	8b 45 08             	mov    0x8(%ebp),%eax
  800db4:	8d 50 01             	lea    0x1(%eax),%edx
  800db7:	89 55 08             	mov    %edx,0x8(%ebp)
  800dba:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dbd:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dc0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dc3:	8a 12                	mov    (%edx),%dl
  800dc5:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800dc7:	ff 4d 10             	decl   0x10(%ebp)
  800dca:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dce:	74 09                	je     800dd9 <strlcpy+0x3c>
  800dd0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dd3:	8a 00                	mov    (%eax),%al
  800dd5:	84 c0                	test   %al,%al
  800dd7:	75 d8                	jne    800db1 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800dd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ddc:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800ddf:	8b 55 08             	mov    0x8(%ebp),%edx
  800de2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800de5:	29 c2                	sub    %eax,%edx
  800de7:	89 d0                	mov    %edx,%eax
}
  800de9:	c9                   	leave  
  800dea:	c3                   	ret    

00800deb <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800deb:	55                   	push   %ebp
  800dec:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800dee:	eb 06                	jmp    800df6 <strcmp+0xb>
		p++, q++;
  800df0:	ff 45 08             	incl   0x8(%ebp)
  800df3:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800df6:	8b 45 08             	mov    0x8(%ebp),%eax
  800df9:	8a 00                	mov    (%eax),%al
  800dfb:	84 c0                	test   %al,%al
  800dfd:	74 0e                	je     800e0d <strcmp+0x22>
  800dff:	8b 45 08             	mov    0x8(%ebp),%eax
  800e02:	8a 10                	mov    (%eax),%dl
  800e04:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e07:	8a 00                	mov    (%eax),%al
  800e09:	38 c2                	cmp    %al,%dl
  800e0b:	74 e3                	je     800df0 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e10:	8a 00                	mov    (%eax),%al
  800e12:	0f b6 d0             	movzbl %al,%edx
  800e15:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e18:	8a 00                	mov    (%eax),%al
  800e1a:	0f b6 c0             	movzbl %al,%eax
  800e1d:	29 c2                	sub    %eax,%edx
  800e1f:	89 d0                	mov    %edx,%eax
}
  800e21:	5d                   	pop    %ebp
  800e22:	c3                   	ret    

00800e23 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e23:	55                   	push   %ebp
  800e24:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e26:	eb 09                	jmp    800e31 <strncmp+0xe>
		n--, p++, q++;
  800e28:	ff 4d 10             	decl   0x10(%ebp)
  800e2b:	ff 45 08             	incl   0x8(%ebp)
  800e2e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e31:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e35:	74 17                	je     800e4e <strncmp+0x2b>
  800e37:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3a:	8a 00                	mov    (%eax),%al
  800e3c:	84 c0                	test   %al,%al
  800e3e:	74 0e                	je     800e4e <strncmp+0x2b>
  800e40:	8b 45 08             	mov    0x8(%ebp),%eax
  800e43:	8a 10                	mov    (%eax),%dl
  800e45:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e48:	8a 00                	mov    (%eax),%al
  800e4a:	38 c2                	cmp    %al,%dl
  800e4c:	74 da                	je     800e28 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e4e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e52:	75 07                	jne    800e5b <strncmp+0x38>
		return 0;
  800e54:	b8 00 00 00 00       	mov    $0x0,%eax
  800e59:	eb 14                	jmp    800e6f <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5e:	8a 00                	mov    (%eax),%al
  800e60:	0f b6 d0             	movzbl %al,%edx
  800e63:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e66:	8a 00                	mov    (%eax),%al
  800e68:	0f b6 c0             	movzbl %al,%eax
  800e6b:	29 c2                	sub    %eax,%edx
  800e6d:	89 d0                	mov    %edx,%eax
}
  800e6f:	5d                   	pop    %ebp
  800e70:	c3                   	ret    

00800e71 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e71:	55                   	push   %ebp
  800e72:	89 e5                	mov    %esp,%ebp
  800e74:	83 ec 04             	sub    $0x4,%esp
  800e77:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e7a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e7d:	eb 12                	jmp    800e91 <strchr+0x20>
		if (*s == c)
  800e7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e82:	8a 00                	mov    (%eax),%al
  800e84:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e87:	75 05                	jne    800e8e <strchr+0x1d>
			return (char *) s;
  800e89:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8c:	eb 11                	jmp    800e9f <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800e8e:	ff 45 08             	incl   0x8(%ebp)
  800e91:	8b 45 08             	mov    0x8(%ebp),%eax
  800e94:	8a 00                	mov    (%eax),%al
  800e96:	84 c0                	test   %al,%al
  800e98:	75 e5                	jne    800e7f <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800e9a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e9f:	c9                   	leave  
  800ea0:	c3                   	ret    

00800ea1 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800ea1:	55                   	push   %ebp
  800ea2:	89 e5                	mov    %esp,%ebp
  800ea4:	83 ec 04             	sub    $0x4,%esp
  800ea7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eaa:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ead:	eb 0d                	jmp    800ebc <strfind+0x1b>
		if (*s == c)
  800eaf:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb2:	8a 00                	mov    (%eax),%al
  800eb4:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800eb7:	74 0e                	je     800ec7 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800eb9:	ff 45 08             	incl   0x8(%ebp)
  800ebc:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebf:	8a 00                	mov    (%eax),%al
  800ec1:	84 c0                	test   %al,%al
  800ec3:	75 ea                	jne    800eaf <strfind+0xe>
  800ec5:	eb 01                	jmp    800ec8 <strfind+0x27>
		if (*s == c)
			break;
  800ec7:	90                   	nop
	return (char *) s;
  800ec8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ecb:	c9                   	leave  
  800ecc:	c3                   	ret    

00800ecd <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800ecd:	55                   	push   %ebp
  800ece:	89 e5                	mov    %esp,%ebp
  800ed0:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800ed3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800ed9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800edd:	76 63                	jbe    800f42 <memset+0x75>
		uint64 data_block = c;
  800edf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee2:	99                   	cltd   
  800ee3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ee6:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800ee9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800eec:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800eef:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800ef3:	c1 e0 08             	shl    $0x8,%eax
  800ef6:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ef9:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800efc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800eff:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f02:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f06:	c1 e0 10             	shl    $0x10,%eax
  800f09:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f0c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f0f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f12:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f15:	89 c2                	mov    %eax,%edx
  800f17:	b8 00 00 00 00       	mov    $0x0,%eax
  800f1c:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f1f:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f22:	eb 18                	jmp    800f3c <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f24:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f27:	8d 41 08             	lea    0x8(%ecx),%eax
  800f2a:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f2d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f30:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f33:	89 01                	mov    %eax,(%ecx)
  800f35:	89 51 04             	mov    %edx,0x4(%ecx)
  800f38:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f3c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f40:	77 e2                	ja     800f24 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f42:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f46:	74 23                	je     800f6b <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f48:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f4b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f4e:	eb 0e                	jmp    800f5e <memset+0x91>
			*p8++ = (uint8)c;
  800f50:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f53:	8d 50 01             	lea    0x1(%eax),%edx
  800f56:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f59:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f5c:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f5e:	8b 45 10             	mov    0x10(%ebp),%eax
  800f61:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f64:	89 55 10             	mov    %edx,0x10(%ebp)
  800f67:	85 c0                	test   %eax,%eax
  800f69:	75 e5                	jne    800f50 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f6b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f6e:	c9                   	leave  
  800f6f:	c3                   	ret    

00800f70 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f70:	55                   	push   %ebp
  800f71:	89 e5                	mov    %esp,%ebp
  800f73:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f76:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f79:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f82:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f86:	76 24                	jbe    800fac <memcpy+0x3c>
		while(n >= 8){
  800f88:	eb 1c                	jmp    800fa6 <memcpy+0x36>
			*d64 = *s64;
  800f8a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f8d:	8b 50 04             	mov    0x4(%eax),%edx
  800f90:	8b 00                	mov    (%eax),%eax
  800f92:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f95:	89 01                	mov    %eax,(%ecx)
  800f97:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800f9a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800f9e:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800fa2:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800fa6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800faa:	77 de                	ja     800f8a <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800fac:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fb0:	74 31                	je     800fe3 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800fb2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fb5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800fb8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fbb:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800fbe:	eb 16                	jmp    800fd6 <memcpy+0x66>
			*d8++ = *s8++;
  800fc0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc3:	8d 50 01             	lea    0x1(%eax),%edx
  800fc6:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800fc9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fcc:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fcf:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800fd2:	8a 12                	mov    (%edx),%dl
  800fd4:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800fd6:	8b 45 10             	mov    0x10(%ebp),%eax
  800fd9:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fdc:	89 55 10             	mov    %edx,0x10(%ebp)
  800fdf:	85 c0                	test   %eax,%eax
  800fe1:	75 dd                	jne    800fc0 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800fe3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fe6:	c9                   	leave  
  800fe7:	c3                   	ret    

00800fe8 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800fe8:	55                   	push   %ebp
  800fe9:	89 e5                	mov    %esp,%ebp
  800feb:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800fee:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ff1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800ff4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800ffa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ffd:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801000:	73 50                	jae    801052 <memmove+0x6a>
  801002:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801005:	8b 45 10             	mov    0x10(%ebp),%eax
  801008:	01 d0                	add    %edx,%eax
  80100a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80100d:	76 43                	jbe    801052 <memmove+0x6a>
		s += n;
  80100f:	8b 45 10             	mov    0x10(%ebp),%eax
  801012:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801015:	8b 45 10             	mov    0x10(%ebp),%eax
  801018:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80101b:	eb 10                	jmp    80102d <memmove+0x45>
			*--d = *--s;
  80101d:	ff 4d f8             	decl   -0x8(%ebp)
  801020:	ff 4d fc             	decl   -0x4(%ebp)
  801023:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801026:	8a 10                	mov    (%eax),%dl
  801028:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80102b:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80102d:	8b 45 10             	mov    0x10(%ebp),%eax
  801030:	8d 50 ff             	lea    -0x1(%eax),%edx
  801033:	89 55 10             	mov    %edx,0x10(%ebp)
  801036:	85 c0                	test   %eax,%eax
  801038:	75 e3                	jne    80101d <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80103a:	eb 23                	jmp    80105f <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80103c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80103f:	8d 50 01             	lea    0x1(%eax),%edx
  801042:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801045:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801048:	8d 4a 01             	lea    0x1(%edx),%ecx
  80104b:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80104e:	8a 12                	mov    (%edx),%dl
  801050:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801052:	8b 45 10             	mov    0x10(%ebp),%eax
  801055:	8d 50 ff             	lea    -0x1(%eax),%edx
  801058:	89 55 10             	mov    %edx,0x10(%ebp)
  80105b:	85 c0                	test   %eax,%eax
  80105d:	75 dd                	jne    80103c <memmove+0x54>
			*d++ = *s++;

	return dst;
  80105f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801062:	c9                   	leave  
  801063:	c3                   	ret    

00801064 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801064:	55                   	push   %ebp
  801065:	89 e5                	mov    %esp,%ebp
  801067:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80106a:	8b 45 08             	mov    0x8(%ebp),%eax
  80106d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801070:	8b 45 0c             	mov    0xc(%ebp),%eax
  801073:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801076:	eb 2a                	jmp    8010a2 <memcmp+0x3e>
		if (*s1 != *s2)
  801078:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80107b:	8a 10                	mov    (%eax),%dl
  80107d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801080:	8a 00                	mov    (%eax),%al
  801082:	38 c2                	cmp    %al,%dl
  801084:	74 16                	je     80109c <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801086:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801089:	8a 00                	mov    (%eax),%al
  80108b:	0f b6 d0             	movzbl %al,%edx
  80108e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801091:	8a 00                	mov    (%eax),%al
  801093:	0f b6 c0             	movzbl %al,%eax
  801096:	29 c2                	sub    %eax,%edx
  801098:	89 d0                	mov    %edx,%eax
  80109a:	eb 18                	jmp    8010b4 <memcmp+0x50>
		s1++, s2++;
  80109c:	ff 45 fc             	incl   -0x4(%ebp)
  80109f:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8010a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8010a5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010a8:	89 55 10             	mov    %edx,0x10(%ebp)
  8010ab:	85 c0                	test   %eax,%eax
  8010ad:	75 c9                	jne    801078 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010af:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010b4:	c9                   	leave  
  8010b5:	c3                   	ret    

008010b6 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8010b6:	55                   	push   %ebp
  8010b7:	89 e5                	mov    %esp,%ebp
  8010b9:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010bc:	8b 55 08             	mov    0x8(%ebp),%edx
  8010bf:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c2:	01 d0                	add    %edx,%eax
  8010c4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010c7:	eb 15                	jmp    8010de <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010cc:	8a 00                	mov    (%eax),%al
  8010ce:	0f b6 d0             	movzbl %al,%edx
  8010d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010d4:	0f b6 c0             	movzbl %al,%eax
  8010d7:	39 c2                	cmp    %eax,%edx
  8010d9:	74 0d                	je     8010e8 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8010db:	ff 45 08             	incl   0x8(%ebp)
  8010de:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e1:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8010e4:	72 e3                	jb     8010c9 <memfind+0x13>
  8010e6:	eb 01                	jmp    8010e9 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8010e8:	90                   	nop
	return (void *) s;
  8010e9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010ec:	c9                   	leave  
  8010ed:	c3                   	ret    

008010ee <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8010ee:	55                   	push   %ebp
  8010ef:	89 e5                	mov    %esp,%ebp
  8010f1:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8010f4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8010fb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801102:	eb 03                	jmp    801107 <strtol+0x19>
		s++;
  801104:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801107:	8b 45 08             	mov    0x8(%ebp),%eax
  80110a:	8a 00                	mov    (%eax),%al
  80110c:	3c 20                	cmp    $0x20,%al
  80110e:	74 f4                	je     801104 <strtol+0x16>
  801110:	8b 45 08             	mov    0x8(%ebp),%eax
  801113:	8a 00                	mov    (%eax),%al
  801115:	3c 09                	cmp    $0x9,%al
  801117:	74 eb                	je     801104 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801119:	8b 45 08             	mov    0x8(%ebp),%eax
  80111c:	8a 00                	mov    (%eax),%al
  80111e:	3c 2b                	cmp    $0x2b,%al
  801120:	75 05                	jne    801127 <strtol+0x39>
		s++;
  801122:	ff 45 08             	incl   0x8(%ebp)
  801125:	eb 13                	jmp    80113a <strtol+0x4c>
	else if (*s == '-')
  801127:	8b 45 08             	mov    0x8(%ebp),%eax
  80112a:	8a 00                	mov    (%eax),%al
  80112c:	3c 2d                	cmp    $0x2d,%al
  80112e:	75 0a                	jne    80113a <strtol+0x4c>
		s++, neg = 1;
  801130:	ff 45 08             	incl   0x8(%ebp)
  801133:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80113a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80113e:	74 06                	je     801146 <strtol+0x58>
  801140:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801144:	75 20                	jne    801166 <strtol+0x78>
  801146:	8b 45 08             	mov    0x8(%ebp),%eax
  801149:	8a 00                	mov    (%eax),%al
  80114b:	3c 30                	cmp    $0x30,%al
  80114d:	75 17                	jne    801166 <strtol+0x78>
  80114f:	8b 45 08             	mov    0x8(%ebp),%eax
  801152:	40                   	inc    %eax
  801153:	8a 00                	mov    (%eax),%al
  801155:	3c 78                	cmp    $0x78,%al
  801157:	75 0d                	jne    801166 <strtol+0x78>
		s += 2, base = 16;
  801159:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80115d:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801164:	eb 28                	jmp    80118e <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801166:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80116a:	75 15                	jne    801181 <strtol+0x93>
  80116c:	8b 45 08             	mov    0x8(%ebp),%eax
  80116f:	8a 00                	mov    (%eax),%al
  801171:	3c 30                	cmp    $0x30,%al
  801173:	75 0c                	jne    801181 <strtol+0x93>
		s++, base = 8;
  801175:	ff 45 08             	incl   0x8(%ebp)
  801178:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80117f:	eb 0d                	jmp    80118e <strtol+0xa0>
	else if (base == 0)
  801181:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801185:	75 07                	jne    80118e <strtol+0xa0>
		base = 10;
  801187:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80118e:	8b 45 08             	mov    0x8(%ebp),%eax
  801191:	8a 00                	mov    (%eax),%al
  801193:	3c 2f                	cmp    $0x2f,%al
  801195:	7e 19                	jle    8011b0 <strtol+0xc2>
  801197:	8b 45 08             	mov    0x8(%ebp),%eax
  80119a:	8a 00                	mov    (%eax),%al
  80119c:	3c 39                	cmp    $0x39,%al
  80119e:	7f 10                	jg     8011b0 <strtol+0xc2>
			dig = *s - '0';
  8011a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a3:	8a 00                	mov    (%eax),%al
  8011a5:	0f be c0             	movsbl %al,%eax
  8011a8:	83 e8 30             	sub    $0x30,%eax
  8011ab:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011ae:	eb 42                	jmp    8011f2 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b3:	8a 00                	mov    (%eax),%al
  8011b5:	3c 60                	cmp    $0x60,%al
  8011b7:	7e 19                	jle    8011d2 <strtol+0xe4>
  8011b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bc:	8a 00                	mov    (%eax),%al
  8011be:	3c 7a                	cmp    $0x7a,%al
  8011c0:	7f 10                	jg     8011d2 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c5:	8a 00                	mov    (%eax),%al
  8011c7:	0f be c0             	movsbl %al,%eax
  8011ca:	83 e8 57             	sub    $0x57,%eax
  8011cd:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011d0:	eb 20                	jmp    8011f2 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8011d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d5:	8a 00                	mov    (%eax),%al
  8011d7:	3c 40                	cmp    $0x40,%al
  8011d9:	7e 39                	jle    801214 <strtol+0x126>
  8011db:	8b 45 08             	mov    0x8(%ebp),%eax
  8011de:	8a 00                	mov    (%eax),%al
  8011e0:	3c 5a                	cmp    $0x5a,%al
  8011e2:	7f 30                	jg     801214 <strtol+0x126>
			dig = *s - 'A' + 10;
  8011e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e7:	8a 00                	mov    (%eax),%al
  8011e9:	0f be c0             	movsbl %al,%eax
  8011ec:	83 e8 37             	sub    $0x37,%eax
  8011ef:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8011f2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011f5:	3b 45 10             	cmp    0x10(%ebp),%eax
  8011f8:	7d 19                	jge    801213 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8011fa:	ff 45 08             	incl   0x8(%ebp)
  8011fd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801200:	0f af 45 10          	imul   0x10(%ebp),%eax
  801204:	89 c2                	mov    %eax,%edx
  801206:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801209:	01 d0                	add    %edx,%eax
  80120b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80120e:	e9 7b ff ff ff       	jmp    80118e <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801213:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801214:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801218:	74 08                	je     801222 <strtol+0x134>
		*endptr = (char *) s;
  80121a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80121d:	8b 55 08             	mov    0x8(%ebp),%edx
  801220:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801222:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801226:	74 07                	je     80122f <strtol+0x141>
  801228:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80122b:	f7 d8                	neg    %eax
  80122d:	eb 03                	jmp    801232 <strtol+0x144>
  80122f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801232:	c9                   	leave  
  801233:	c3                   	ret    

00801234 <ltostr>:

void
ltostr(long value, char *str)
{
  801234:	55                   	push   %ebp
  801235:	89 e5                	mov    %esp,%ebp
  801237:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80123a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801241:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801248:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80124c:	79 13                	jns    801261 <ltostr+0x2d>
	{
		neg = 1;
  80124e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801255:	8b 45 0c             	mov    0xc(%ebp),%eax
  801258:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80125b:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80125e:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801261:	8b 45 08             	mov    0x8(%ebp),%eax
  801264:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801269:	99                   	cltd   
  80126a:	f7 f9                	idiv   %ecx
  80126c:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80126f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801272:	8d 50 01             	lea    0x1(%eax),%edx
  801275:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801278:	89 c2                	mov    %eax,%edx
  80127a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80127d:	01 d0                	add    %edx,%eax
  80127f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801282:	83 c2 30             	add    $0x30,%edx
  801285:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801287:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80128a:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80128f:	f7 e9                	imul   %ecx
  801291:	c1 fa 02             	sar    $0x2,%edx
  801294:	89 c8                	mov    %ecx,%eax
  801296:	c1 f8 1f             	sar    $0x1f,%eax
  801299:	29 c2                	sub    %eax,%edx
  80129b:	89 d0                	mov    %edx,%eax
  80129d:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8012a0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012a4:	75 bb                	jne    801261 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8012a6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012ad:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012b0:	48                   	dec    %eax
  8012b1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8012b4:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012b8:	74 3d                	je     8012f7 <ltostr+0xc3>
		start = 1 ;
  8012ba:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012c1:	eb 34                	jmp    8012f7 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012c3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c9:	01 d0                	add    %edx,%eax
  8012cb:	8a 00                	mov    (%eax),%al
  8012cd:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8012d0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d6:	01 c2                	add    %eax,%edx
  8012d8:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8012db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012de:	01 c8                	add    %ecx,%eax
  8012e0:	8a 00                	mov    (%eax),%al
  8012e2:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8012e4:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8012e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ea:	01 c2                	add    %eax,%edx
  8012ec:	8a 45 eb             	mov    -0x15(%ebp),%al
  8012ef:	88 02                	mov    %al,(%edx)
		start++ ;
  8012f1:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8012f4:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8012f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012fa:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8012fd:	7c c4                	jl     8012c3 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8012ff:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801302:	8b 45 0c             	mov    0xc(%ebp),%eax
  801305:	01 d0                	add    %edx,%eax
  801307:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80130a:	90                   	nop
  80130b:	c9                   	leave  
  80130c:	c3                   	ret    

0080130d <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80130d:	55                   	push   %ebp
  80130e:	89 e5                	mov    %esp,%ebp
  801310:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801313:	ff 75 08             	pushl  0x8(%ebp)
  801316:	e8 c4 f9 ff ff       	call   800cdf <strlen>
  80131b:	83 c4 04             	add    $0x4,%esp
  80131e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801321:	ff 75 0c             	pushl  0xc(%ebp)
  801324:	e8 b6 f9 ff ff       	call   800cdf <strlen>
  801329:	83 c4 04             	add    $0x4,%esp
  80132c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80132f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801336:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80133d:	eb 17                	jmp    801356 <strcconcat+0x49>
		final[s] = str1[s] ;
  80133f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801342:	8b 45 10             	mov    0x10(%ebp),%eax
  801345:	01 c2                	add    %eax,%edx
  801347:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80134a:	8b 45 08             	mov    0x8(%ebp),%eax
  80134d:	01 c8                	add    %ecx,%eax
  80134f:	8a 00                	mov    (%eax),%al
  801351:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801353:	ff 45 fc             	incl   -0x4(%ebp)
  801356:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801359:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80135c:	7c e1                	jl     80133f <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80135e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801365:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80136c:	eb 1f                	jmp    80138d <strcconcat+0x80>
		final[s++] = str2[i] ;
  80136e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801371:	8d 50 01             	lea    0x1(%eax),%edx
  801374:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801377:	89 c2                	mov    %eax,%edx
  801379:	8b 45 10             	mov    0x10(%ebp),%eax
  80137c:	01 c2                	add    %eax,%edx
  80137e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801381:	8b 45 0c             	mov    0xc(%ebp),%eax
  801384:	01 c8                	add    %ecx,%eax
  801386:	8a 00                	mov    (%eax),%al
  801388:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80138a:	ff 45 f8             	incl   -0x8(%ebp)
  80138d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801390:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801393:	7c d9                	jl     80136e <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801395:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801398:	8b 45 10             	mov    0x10(%ebp),%eax
  80139b:	01 d0                	add    %edx,%eax
  80139d:	c6 00 00             	movb   $0x0,(%eax)
}
  8013a0:	90                   	nop
  8013a1:	c9                   	leave  
  8013a2:	c3                   	ret    

008013a3 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8013a3:	55                   	push   %ebp
  8013a4:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8013a6:	8b 45 14             	mov    0x14(%ebp),%eax
  8013a9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013af:	8b 45 14             	mov    0x14(%ebp),%eax
  8013b2:	8b 00                	mov    (%eax),%eax
  8013b4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8013be:	01 d0                	add    %edx,%eax
  8013c0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013c6:	eb 0c                	jmp    8013d4 <strsplit+0x31>
			*string++ = 0;
  8013c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cb:	8d 50 01             	lea    0x1(%eax),%edx
  8013ce:	89 55 08             	mov    %edx,0x8(%ebp)
  8013d1:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d7:	8a 00                	mov    (%eax),%al
  8013d9:	84 c0                	test   %al,%al
  8013db:	74 18                	je     8013f5 <strsplit+0x52>
  8013dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e0:	8a 00                	mov    (%eax),%al
  8013e2:	0f be c0             	movsbl %al,%eax
  8013e5:	50                   	push   %eax
  8013e6:	ff 75 0c             	pushl  0xc(%ebp)
  8013e9:	e8 83 fa ff ff       	call   800e71 <strchr>
  8013ee:	83 c4 08             	add    $0x8,%esp
  8013f1:	85 c0                	test   %eax,%eax
  8013f3:	75 d3                	jne    8013c8 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8013f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f8:	8a 00                	mov    (%eax),%al
  8013fa:	84 c0                	test   %al,%al
  8013fc:	74 5a                	je     801458 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8013fe:	8b 45 14             	mov    0x14(%ebp),%eax
  801401:	8b 00                	mov    (%eax),%eax
  801403:	83 f8 0f             	cmp    $0xf,%eax
  801406:	75 07                	jne    80140f <strsplit+0x6c>
		{
			return 0;
  801408:	b8 00 00 00 00       	mov    $0x0,%eax
  80140d:	eb 66                	jmp    801475 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80140f:	8b 45 14             	mov    0x14(%ebp),%eax
  801412:	8b 00                	mov    (%eax),%eax
  801414:	8d 48 01             	lea    0x1(%eax),%ecx
  801417:	8b 55 14             	mov    0x14(%ebp),%edx
  80141a:	89 0a                	mov    %ecx,(%edx)
  80141c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801423:	8b 45 10             	mov    0x10(%ebp),%eax
  801426:	01 c2                	add    %eax,%edx
  801428:	8b 45 08             	mov    0x8(%ebp),%eax
  80142b:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80142d:	eb 03                	jmp    801432 <strsplit+0x8f>
			string++;
  80142f:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801432:	8b 45 08             	mov    0x8(%ebp),%eax
  801435:	8a 00                	mov    (%eax),%al
  801437:	84 c0                	test   %al,%al
  801439:	74 8b                	je     8013c6 <strsplit+0x23>
  80143b:	8b 45 08             	mov    0x8(%ebp),%eax
  80143e:	8a 00                	mov    (%eax),%al
  801440:	0f be c0             	movsbl %al,%eax
  801443:	50                   	push   %eax
  801444:	ff 75 0c             	pushl  0xc(%ebp)
  801447:	e8 25 fa ff ff       	call   800e71 <strchr>
  80144c:	83 c4 08             	add    $0x8,%esp
  80144f:	85 c0                	test   %eax,%eax
  801451:	74 dc                	je     80142f <strsplit+0x8c>
			string++;
	}
  801453:	e9 6e ff ff ff       	jmp    8013c6 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801458:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801459:	8b 45 14             	mov    0x14(%ebp),%eax
  80145c:	8b 00                	mov    (%eax),%eax
  80145e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801465:	8b 45 10             	mov    0x10(%ebp),%eax
  801468:	01 d0                	add    %edx,%eax
  80146a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801470:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801475:	c9                   	leave  
  801476:	c3                   	ret    

00801477 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801477:	55                   	push   %ebp
  801478:	89 e5                	mov    %esp,%ebp
  80147a:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80147d:	8b 45 08             	mov    0x8(%ebp),%eax
  801480:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801483:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80148a:	eb 4a                	jmp    8014d6 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80148c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80148f:	8b 45 08             	mov    0x8(%ebp),%eax
  801492:	01 c2                	add    %eax,%edx
  801494:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801497:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149a:	01 c8                	add    %ecx,%eax
  80149c:	8a 00                	mov    (%eax),%al
  80149e:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8014a0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a6:	01 d0                	add    %edx,%eax
  8014a8:	8a 00                	mov    (%eax),%al
  8014aa:	3c 40                	cmp    $0x40,%al
  8014ac:	7e 25                	jle    8014d3 <str2lower+0x5c>
  8014ae:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b4:	01 d0                	add    %edx,%eax
  8014b6:	8a 00                	mov    (%eax),%al
  8014b8:	3c 5a                	cmp    $0x5a,%al
  8014ba:	7f 17                	jg     8014d3 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014bc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c2:	01 d0                	add    %edx,%eax
  8014c4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014c7:	8b 55 08             	mov    0x8(%ebp),%edx
  8014ca:	01 ca                	add    %ecx,%edx
  8014cc:	8a 12                	mov    (%edx),%dl
  8014ce:	83 c2 20             	add    $0x20,%edx
  8014d1:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8014d3:	ff 45 fc             	incl   -0x4(%ebp)
  8014d6:	ff 75 0c             	pushl  0xc(%ebp)
  8014d9:	e8 01 f8 ff ff       	call   800cdf <strlen>
  8014de:	83 c4 04             	add    $0x4,%esp
  8014e1:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8014e4:	7f a6                	jg     80148c <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8014e6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014e9:	c9                   	leave  
  8014ea:	c3                   	ret    

008014eb <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8014eb:	55                   	push   %ebp
  8014ec:	89 e5                	mov    %esp,%ebp
  8014ee:	57                   	push   %edi
  8014ef:	56                   	push   %esi
  8014f0:	53                   	push   %ebx
  8014f1:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8014f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014fa:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8014fd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801500:	8b 7d 18             	mov    0x18(%ebp),%edi
  801503:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801506:	cd 30                	int    $0x30
  801508:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80150b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80150e:	83 c4 10             	add    $0x10,%esp
  801511:	5b                   	pop    %ebx
  801512:	5e                   	pop    %esi
  801513:	5f                   	pop    %edi
  801514:	5d                   	pop    %ebp
  801515:	c3                   	ret    

00801516 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801516:	55                   	push   %ebp
  801517:	89 e5                	mov    %esp,%ebp
  801519:	83 ec 04             	sub    $0x4,%esp
  80151c:	8b 45 10             	mov    0x10(%ebp),%eax
  80151f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801522:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801525:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801529:	8b 45 08             	mov    0x8(%ebp),%eax
  80152c:	6a 00                	push   $0x0
  80152e:	51                   	push   %ecx
  80152f:	52                   	push   %edx
  801530:	ff 75 0c             	pushl  0xc(%ebp)
  801533:	50                   	push   %eax
  801534:	6a 00                	push   $0x0
  801536:	e8 b0 ff ff ff       	call   8014eb <syscall>
  80153b:	83 c4 18             	add    $0x18,%esp
}
  80153e:	90                   	nop
  80153f:	c9                   	leave  
  801540:	c3                   	ret    

00801541 <sys_cgetc>:

int
sys_cgetc(void)
{
  801541:	55                   	push   %ebp
  801542:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801544:	6a 00                	push   $0x0
  801546:	6a 00                	push   $0x0
  801548:	6a 00                	push   $0x0
  80154a:	6a 00                	push   $0x0
  80154c:	6a 00                	push   $0x0
  80154e:	6a 02                	push   $0x2
  801550:	e8 96 ff ff ff       	call   8014eb <syscall>
  801555:	83 c4 18             	add    $0x18,%esp
}
  801558:	c9                   	leave  
  801559:	c3                   	ret    

0080155a <sys_lock_cons>:

void sys_lock_cons(void)
{
  80155a:	55                   	push   %ebp
  80155b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80155d:	6a 00                	push   $0x0
  80155f:	6a 00                	push   $0x0
  801561:	6a 00                	push   $0x0
  801563:	6a 00                	push   $0x0
  801565:	6a 00                	push   $0x0
  801567:	6a 03                	push   $0x3
  801569:	e8 7d ff ff ff       	call   8014eb <syscall>
  80156e:	83 c4 18             	add    $0x18,%esp
}
  801571:	90                   	nop
  801572:	c9                   	leave  
  801573:	c3                   	ret    

00801574 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801574:	55                   	push   %ebp
  801575:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801577:	6a 00                	push   $0x0
  801579:	6a 00                	push   $0x0
  80157b:	6a 00                	push   $0x0
  80157d:	6a 00                	push   $0x0
  80157f:	6a 00                	push   $0x0
  801581:	6a 04                	push   $0x4
  801583:	e8 63 ff ff ff       	call   8014eb <syscall>
  801588:	83 c4 18             	add    $0x18,%esp
}
  80158b:	90                   	nop
  80158c:	c9                   	leave  
  80158d:	c3                   	ret    

0080158e <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80158e:	55                   	push   %ebp
  80158f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801591:	8b 55 0c             	mov    0xc(%ebp),%edx
  801594:	8b 45 08             	mov    0x8(%ebp),%eax
  801597:	6a 00                	push   $0x0
  801599:	6a 00                	push   $0x0
  80159b:	6a 00                	push   $0x0
  80159d:	52                   	push   %edx
  80159e:	50                   	push   %eax
  80159f:	6a 08                	push   $0x8
  8015a1:	e8 45 ff ff ff       	call   8014eb <syscall>
  8015a6:	83 c4 18             	add    $0x18,%esp
}
  8015a9:	c9                   	leave  
  8015aa:	c3                   	ret    

008015ab <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8015ab:	55                   	push   %ebp
  8015ac:	89 e5                	mov    %esp,%ebp
  8015ae:	56                   	push   %esi
  8015af:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8015b0:	8b 75 18             	mov    0x18(%ebp),%esi
  8015b3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8015b6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8015b9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8015bf:	56                   	push   %esi
  8015c0:	53                   	push   %ebx
  8015c1:	51                   	push   %ecx
  8015c2:	52                   	push   %edx
  8015c3:	50                   	push   %eax
  8015c4:	6a 09                	push   $0x9
  8015c6:	e8 20 ff ff ff       	call   8014eb <syscall>
  8015cb:	83 c4 18             	add    $0x18,%esp
}
  8015ce:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8015d1:	5b                   	pop    %ebx
  8015d2:	5e                   	pop    %esi
  8015d3:	5d                   	pop    %ebp
  8015d4:	c3                   	ret    

008015d5 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8015d5:	55                   	push   %ebp
  8015d6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8015d8:	6a 00                	push   $0x0
  8015da:	6a 00                	push   $0x0
  8015dc:	6a 00                	push   $0x0
  8015de:	6a 00                	push   $0x0
  8015e0:	ff 75 08             	pushl  0x8(%ebp)
  8015e3:	6a 0a                	push   $0xa
  8015e5:	e8 01 ff ff ff       	call   8014eb <syscall>
  8015ea:	83 c4 18             	add    $0x18,%esp
}
  8015ed:	c9                   	leave  
  8015ee:	c3                   	ret    

008015ef <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8015ef:	55                   	push   %ebp
  8015f0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8015f2:	6a 00                	push   $0x0
  8015f4:	6a 00                	push   $0x0
  8015f6:	6a 00                	push   $0x0
  8015f8:	ff 75 0c             	pushl  0xc(%ebp)
  8015fb:	ff 75 08             	pushl  0x8(%ebp)
  8015fe:	6a 0b                	push   $0xb
  801600:	e8 e6 fe ff ff       	call   8014eb <syscall>
  801605:	83 c4 18             	add    $0x18,%esp
}
  801608:	c9                   	leave  
  801609:	c3                   	ret    

0080160a <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80160a:	55                   	push   %ebp
  80160b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80160d:	6a 00                	push   $0x0
  80160f:	6a 00                	push   $0x0
  801611:	6a 00                	push   $0x0
  801613:	6a 00                	push   $0x0
  801615:	6a 00                	push   $0x0
  801617:	6a 0c                	push   $0xc
  801619:	e8 cd fe ff ff       	call   8014eb <syscall>
  80161e:	83 c4 18             	add    $0x18,%esp
}
  801621:	c9                   	leave  
  801622:	c3                   	ret    

00801623 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801623:	55                   	push   %ebp
  801624:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801626:	6a 00                	push   $0x0
  801628:	6a 00                	push   $0x0
  80162a:	6a 00                	push   $0x0
  80162c:	6a 00                	push   $0x0
  80162e:	6a 00                	push   $0x0
  801630:	6a 0d                	push   $0xd
  801632:	e8 b4 fe ff ff       	call   8014eb <syscall>
  801637:	83 c4 18             	add    $0x18,%esp
}
  80163a:	c9                   	leave  
  80163b:	c3                   	ret    

0080163c <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80163c:	55                   	push   %ebp
  80163d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80163f:	6a 00                	push   $0x0
  801641:	6a 00                	push   $0x0
  801643:	6a 00                	push   $0x0
  801645:	6a 00                	push   $0x0
  801647:	6a 00                	push   $0x0
  801649:	6a 0e                	push   $0xe
  80164b:	e8 9b fe ff ff       	call   8014eb <syscall>
  801650:	83 c4 18             	add    $0x18,%esp
}
  801653:	c9                   	leave  
  801654:	c3                   	ret    

00801655 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801655:	55                   	push   %ebp
  801656:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801658:	6a 00                	push   $0x0
  80165a:	6a 00                	push   $0x0
  80165c:	6a 00                	push   $0x0
  80165e:	6a 00                	push   $0x0
  801660:	6a 00                	push   $0x0
  801662:	6a 0f                	push   $0xf
  801664:	e8 82 fe ff ff       	call   8014eb <syscall>
  801669:	83 c4 18             	add    $0x18,%esp
}
  80166c:	c9                   	leave  
  80166d:	c3                   	ret    

0080166e <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80166e:	55                   	push   %ebp
  80166f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801671:	6a 00                	push   $0x0
  801673:	6a 00                	push   $0x0
  801675:	6a 00                	push   $0x0
  801677:	6a 00                	push   $0x0
  801679:	ff 75 08             	pushl  0x8(%ebp)
  80167c:	6a 10                	push   $0x10
  80167e:	e8 68 fe ff ff       	call   8014eb <syscall>
  801683:	83 c4 18             	add    $0x18,%esp
}
  801686:	c9                   	leave  
  801687:	c3                   	ret    

00801688 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801688:	55                   	push   %ebp
  801689:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80168b:	6a 00                	push   $0x0
  80168d:	6a 00                	push   $0x0
  80168f:	6a 00                	push   $0x0
  801691:	6a 00                	push   $0x0
  801693:	6a 00                	push   $0x0
  801695:	6a 11                	push   $0x11
  801697:	e8 4f fe ff ff       	call   8014eb <syscall>
  80169c:	83 c4 18             	add    $0x18,%esp
}
  80169f:	90                   	nop
  8016a0:	c9                   	leave  
  8016a1:	c3                   	ret    

008016a2 <sys_cputc>:

void
sys_cputc(const char c)
{
  8016a2:	55                   	push   %ebp
  8016a3:	89 e5                	mov    %esp,%ebp
  8016a5:	83 ec 04             	sub    $0x4,%esp
  8016a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ab:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8016ae:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016b2:	6a 00                	push   $0x0
  8016b4:	6a 00                	push   $0x0
  8016b6:	6a 00                	push   $0x0
  8016b8:	6a 00                	push   $0x0
  8016ba:	50                   	push   %eax
  8016bb:	6a 01                	push   $0x1
  8016bd:	e8 29 fe ff ff       	call   8014eb <syscall>
  8016c2:	83 c4 18             	add    $0x18,%esp
}
  8016c5:	90                   	nop
  8016c6:	c9                   	leave  
  8016c7:	c3                   	ret    

008016c8 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8016c8:	55                   	push   %ebp
  8016c9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8016cb:	6a 00                	push   $0x0
  8016cd:	6a 00                	push   $0x0
  8016cf:	6a 00                	push   $0x0
  8016d1:	6a 00                	push   $0x0
  8016d3:	6a 00                	push   $0x0
  8016d5:	6a 14                	push   $0x14
  8016d7:	e8 0f fe ff ff       	call   8014eb <syscall>
  8016dc:	83 c4 18             	add    $0x18,%esp
}
  8016df:	90                   	nop
  8016e0:	c9                   	leave  
  8016e1:	c3                   	ret    

008016e2 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8016e2:	55                   	push   %ebp
  8016e3:	89 e5                	mov    %esp,%ebp
  8016e5:	83 ec 04             	sub    $0x4,%esp
  8016e8:	8b 45 10             	mov    0x10(%ebp),%eax
  8016eb:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8016ee:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016f1:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f8:	6a 00                	push   $0x0
  8016fa:	51                   	push   %ecx
  8016fb:	52                   	push   %edx
  8016fc:	ff 75 0c             	pushl  0xc(%ebp)
  8016ff:	50                   	push   %eax
  801700:	6a 15                	push   $0x15
  801702:	e8 e4 fd ff ff       	call   8014eb <syscall>
  801707:	83 c4 18             	add    $0x18,%esp
}
  80170a:	c9                   	leave  
  80170b:	c3                   	ret    

0080170c <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80170c:	55                   	push   %ebp
  80170d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80170f:	8b 55 10             	mov    0x10(%ebp),%edx
  801712:	8b 45 0c             	mov    0xc(%ebp),%eax
  801715:	6a 00                	push   $0x0
  801717:	6a 00                	push   $0x0
  801719:	52                   	push   %edx
  80171a:	50                   	push   %eax
  80171b:	ff 75 08             	pushl  0x8(%ebp)
  80171e:	6a 16                	push   $0x16
  801720:	e8 c6 fd ff ff       	call   8014eb <syscall>
  801725:	83 c4 18             	add    $0x18,%esp
}
  801728:	c9                   	leave  
  801729:	c3                   	ret    

0080172a <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80172a:	55                   	push   %ebp
  80172b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80172d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801730:	8b 45 08             	mov    0x8(%ebp),%eax
  801733:	6a 00                	push   $0x0
  801735:	6a 00                	push   $0x0
  801737:	6a 00                	push   $0x0
  801739:	52                   	push   %edx
  80173a:	50                   	push   %eax
  80173b:	6a 17                	push   $0x17
  80173d:	e8 a9 fd ff ff       	call   8014eb <syscall>
  801742:	83 c4 18             	add    $0x18,%esp
}
  801745:	c9                   	leave  
  801746:	c3                   	ret    

00801747 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801747:	55                   	push   %ebp
  801748:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80174a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80174d:	8b 45 08             	mov    0x8(%ebp),%eax
  801750:	6a 00                	push   $0x0
  801752:	6a 00                	push   $0x0
  801754:	6a 00                	push   $0x0
  801756:	52                   	push   %edx
  801757:	50                   	push   %eax
  801758:	6a 18                	push   $0x18
  80175a:	e8 8c fd ff ff       	call   8014eb <syscall>
  80175f:	83 c4 18             	add    $0x18,%esp
}
  801762:	c9                   	leave  
  801763:	c3                   	ret    

00801764 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801764:	55                   	push   %ebp
  801765:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801767:	8b 45 08             	mov    0x8(%ebp),%eax
  80176a:	6a 00                	push   $0x0
  80176c:	ff 75 14             	pushl  0x14(%ebp)
  80176f:	ff 75 10             	pushl  0x10(%ebp)
  801772:	ff 75 0c             	pushl  0xc(%ebp)
  801775:	50                   	push   %eax
  801776:	6a 19                	push   $0x19
  801778:	e8 6e fd ff ff       	call   8014eb <syscall>
  80177d:	83 c4 18             	add    $0x18,%esp
}
  801780:	c9                   	leave  
  801781:	c3                   	ret    

00801782 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801782:	55                   	push   %ebp
  801783:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801785:	8b 45 08             	mov    0x8(%ebp),%eax
  801788:	6a 00                	push   $0x0
  80178a:	6a 00                	push   $0x0
  80178c:	6a 00                	push   $0x0
  80178e:	6a 00                	push   $0x0
  801790:	50                   	push   %eax
  801791:	6a 1a                	push   $0x1a
  801793:	e8 53 fd ff ff       	call   8014eb <syscall>
  801798:	83 c4 18             	add    $0x18,%esp
}
  80179b:	90                   	nop
  80179c:	c9                   	leave  
  80179d:	c3                   	ret    

0080179e <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80179e:	55                   	push   %ebp
  80179f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8017a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a4:	6a 00                	push   $0x0
  8017a6:	6a 00                	push   $0x0
  8017a8:	6a 00                	push   $0x0
  8017aa:	6a 00                	push   $0x0
  8017ac:	50                   	push   %eax
  8017ad:	6a 1b                	push   $0x1b
  8017af:	e8 37 fd ff ff       	call   8014eb <syscall>
  8017b4:	83 c4 18             	add    $0x18,%esp
}
  8017b7:	c9                   	leave  
  8017b8:	c3                   	ret    

008017b9 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8017b9:	55                   	push   %ebp
  8017ba:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8017bc:	6a 00                	push   $0x0
  8017be:	6a 00                	push   $0x0
  8017c0:	6a 00                	push   $0x0
  8017c2:	6a 00                	push   $0x0
  8017c4:	6a 00                	push   $0x0
  8017c6:	6a 05                	push   $0x5
  8017c8:	e8 1e fd ff ff       	call   8014eb <syscall>
  8017cd:	83 c4 18             	add    $0x18,%esp
}
  8017d0:	c9                   	leave  
  8017d1:	c3                   	ret    

008017d2 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8017d2:	55                   	push   %ebp
  8017d3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8017d5:	6a 00                	push   $0x0
  8017d7:	6a 00                	push   $0x0
  8017d9:	6a 00                	push   $0x0
  8017db:	6a 00                	push   $0x0
  8017dd:	6a 00                	push   $0x0
  8017df:	6a 06                	push   $0x6
  8017e1:	e8 05 fd ff ff       	call   8014eb <syscall>
  8017e6:	83 c4 18             	add    $0x18,%esp
}
  8017e9:	c9                   	leave  
  8017ea:	c3                   	ret    

008017eb <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8017eb:	55                   	push   %ebp
  8017ec:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8017ee:	6a 00                	push   $0x0
  8017f0:	6a 00                	push   $0x0
  8017f2:	6a 00                	push   $0x0
  8017f4:	6a 00                	push   $0x0
  8017f6:	6a 00                	push   $0x0
  8017f8:	6a 07                	push   $0x7
  8017fa:	e8 ec fc ff ff       	call   8014eb <syscall>
  8017ff:	83 c4 18             	add    $0x18,%esp
}
  801802:	c9                   	leave  
  801803:	c3                   	ret    

00801804 <sys_exit_env>:


void sys_exit_env(void)
{
  801804:	55                   	push   %ebp
  801805:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801807:	6a 00                	push   $0x0
  801809:	6a 00                	push   $0x0
  80180b:	6a 00                	push   $0x0
  80180d:	6a 00                	push   $0x0
  80180f:	6a 00                	push   $0x0
  801811:	6a 1c                	push   $0x1c
  801813:	e8 d3 fc ff ff       	call   8014eb <syscall>
  801818:	83 c4 18             	add    $0x18,%esp
}
  80181b:	90                   	nop
  80181c:	c9                   	leave  
  80181d:	c3                   	ret    

0080181e <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80181e:	55                   	push   %ebp
  80181f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801821:	6a 00                	push   $0x0
  801823:	6a 00                	push   $0x0
  801825:	ff 75 10             	pushl  0x10(%ebp)
  801828:	ff 75 0c             	pushl  0xc(%ebp)
  80182b:	ff 75 08             	pushl  0x8(%ebp)
  80182e:	6a 13                	push   $0x13
  801830:	e8 b6 fc ff ff       	call   8014eb <syscall>
  801835:	83 c4 18             	add    $0x18,%esp
	return ;
  801838:	90                   	nop
}
  801839:	c9                   	leave  
  80183a:	c3                   	ret    

0080183b <sys_rcr2>:
uint32 sys_rcr2()
{
  80183b:	55                   	push   %ebp
  80183c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80183e:	6a 00                	push   $0x0
  801840:	6a 00                	push   $0x0
  801842:	6a 00                	push   $0x0
  801844:	6a 00                	push   $0x0
  801846:	6a 00                	push   $0x0
  801848:	6a 1e                	push   $0x1e
  80184a:	e8 9c fc ff ff       	call   8014eb <syscall>
  80184f:	83 c4 18             	add    $0x18,%esp
}
  801852:	c9                   	leave  
  801853:	c3                   	ret    

00801854 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801854:	55                   	push   %ebp
  801855:	89 e5                	mov    %esp,%ebp
  801857:	83 ec 04             	sub    $0x4,%esp
  80185a:	8b 45 08             	mov    0x8(%ebp),%eax
  80185d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801860:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801864:	6a 00                	push   $0x0
  801866:	6a 00                	push   $0x0
  801868:	6a 00                	push   $0x0
  80186a:	6a 00                	push   $0x0
  80186c:	50                   	push   %eax
  80186d:	6a 1f                	push   $0x1f
  80186f:	e8 77 fc ff ff       	call   8014eb <syscall>
  801874:	83 c4 18             	add    $0x18,%esp
	return ;
  801877:	90                   	nop
}
  801878:	c9                   	leave  
  801879:	c3                   	ret    

0080187a <rsttst>:
void rsttst()
{
  80187a:	55                   	push   %ebp
  80187b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80187d:	6a 00                	push   $0x0
  80187f:	6a 00                	push   $0x0
  801881:	6a 00                	push   $0x0
  801883:	6a 00                	push   $0x0
  801885:	6a 00                	push   $0x0
  801887:	6a 21                	push   $0x21
  801889:	e8 5d fc ff ff       	call   8014eb <syscall>
  80188e:	83 c4 18             	add    $0x18,%esp
	return ;
  801891:	90                   	nop
}
  801892:	c9                   	leave  
  801893:	c3                   	ret    

00801894 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801894:	55                   	push   %ebp
  801895:	89 e5                	mov    %esp,%ebp
  801897:	83 ec 04             	sub    $0x4,%esp
  80189a:	8b 45 14             	mov    0x14(%ebp),%eax
  80189d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8018a0:	8b 55 18             	mov    0x18(%ebp),%edx
  8018a3:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018a7:	52                   	push   %edx
  8018a8:	50                   	push   %eax
  8018a9:	ff 75 10             	pushl  0x10(%ebp)
  8018ac:	ff 75 0c             	pushl  0xc(%ebp)
  8018af:	ff 75 08             	pushl  0x8(%ebp)
  8018b2:	6a 20                	push   $0x20
  8018b4:	e8 32 fc ff ff       	call   8014eb <syscall>
  8018b9:	83 c4 18             	add    $0x18,%esp
	return ;
  8018bc:	90                   	nop
}
  8018bd:	c9                   	leave  
  8018be:	c3                   	ret    

008018bf <chktst>:
void chktst(uint32 n)
{
  8018bf:	55                   	push   %ebp
  8018c0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8018c2:	6a 00                	push   $0x0
  8018c4:	6a 00                	push   $0x0
  8018c6:	6a 00                	push   $0x0
  8018c8:	6a 00                	push   $0x0
  8018ca:	ff 75 08             	pushl  0x8(%ebp)
  8018cd:	6a 22                	push   $0x22
  8018cf:	e8 17 fc ff ff       	call   8014eb <syscall>
  8018d4:	83 c4 18             	add    $0x18,%esp
	return ;
  8018d7:	90                   	nop
}
  8018d8:	c9                   	leave  
  8018d9:	c3                   	ret    

008018da <inctst>:

void inctst()
{
  8018da:	55                   	push   %ebp
  8018db:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8018dd:	6a 00                	push   $0x0
  8018df:	6a 00                	push   $0x0
  8018e1:	6a 00                	push   $0x0
  8018e3:	6a 00                	push   $0x0
  8018e5:	6a 00                	push   $0x0
  8018e7:	6a 23                	push   $0x23
  8018e9:	e8 fd fb ff ff       	call   8014eb <syscall>
  8018ee:	83 c4 18             	add    $0x18,%esp
	return ;
  8018f1:	90                   	nop
}
  8018f2:	c9                   	leave  
  8018f3:	c3                   	ret    

008018f4 <gettst>:
uint32 gettst()
{
  8018f4:	55                   	push   %ebp
  8018f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8018f7:	6a 00                	push   $0x0
  8018f9:	6a 00                	push   $0x0
  8018fb:	6a 00                	push   $0x0
  8018fd:	6a 00                	push   $0x0
  8018ff:	6a 00                	push   $0x0
  801901:	6a 24                	push   $0x24
  801903:	e8 e3 fb ff ff       	call   8014eb <syscall>
  801908:	83 c4 18             	add    $0x18,%esp
}
  80190b:	c9                   	leave  
  80190c:	c3                   	ret    

0080190d <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80190d:	55                   	push   %ebp
  80190e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801910:	6a 00                	push   $0x0
  801912:	6a 00                	push   $0x0
  801914:	6a 00                	push   $0x0
  801916:	6a 00                	push   $0x0
  801918:	6a 00                	push   $0x0
  80191a:	6a 25                	push   $0x25
  80191c:	e8 ca fb ff ff       	call   8014eb <syscall>
  801921:	83 c4 18             	add    $0x18,%esp
  801924:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801929:	a1 48 30 80 00       	mov    0x803048,%eax
}
  80192e:	c9                   	leave  
  80192f:	c3                   	ret    

00801930 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801930:	55                   	push   %ebp
  801931:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801933:	8b 45 08             	mov    0x8(%ebp),%eax
  801936:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80193b:	6a 00                	push   $0x0
  80193d:	6a 00                	push   $0x0
  80193f:	6a 00                	push   $0x0
  801941:	6a 00                	push   $0x0
  801943:	ff 75 08             	pushl  0x8(%ebp)
  801946:	6a 26                	push   $0x26
  801948:	e8 9e fb ff ff       	call   8014eb <syscall>
  80194d:	83 c4 18             	add    $0x18,%esp
	return ;
  801950:	90                   	nop
}
  801951:	c9                   	leave  
  801952:	c3                   	ret    

00801953 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801953:	55                   	push   %ebp
  801954:	89 e5                	mov    %esp,%ebp
  801956:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801957:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80195a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80195d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801960:	8b 45 08             	mov    0x8(%ebp),%eax
  801963:	6a 00                	push   $0x0
  801965:	53                   	push   %ebx
  801966:	51                   	push   %ecx
  801967:	52                   	push   %edx
  801968:	50                   	push   %eax
  801969:	6a 27                	push   $0x27
  80196b:	e8 7b fb ff ff       	call   8014eb <syscall>
  801970:	83 c4 18             	add    $0x18,%esp
}
  801973:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801976:	c9                   	leave  
  801977:	c3                   	ret    

00801978 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801978:	55                   	push   %ebp
  801979:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80197b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80197e:	8b 45 08             	mov    0x8(%ebp),%eax
  801981:	6a 00                	push   $0x0
  801983:	6a 00                	push   $0x0
  801985:	6a 00                	push   $0x0
  801987:	52                   	push   %edx
  801988:	50                   	push   %eax
  801989:	6a 28                	push   $0x28
  80198b:	e8 5b fb ff ff       	call   8014eb <syscall>
  801990:	83 c4 18             	add    $0x18,%esp
}
  801993:	c9                   	leave  
  801994:	c3                   	ret    

00801995 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801995:	55                   	push   %ebp
  801996:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801998:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80199b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80199e:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a1:	6a 00                	push   $0x0
  8019a3:	51                   	push   %ecx
  8019a4:	ff 75 10             	pushl  0x10(%ebp)
  8019a7:	52                   	push   %edx
  8019a8:	50                   	push   %eax
  8019a9:	6a 29                	push   $0x29
  8019ab:	e8 3b fb ff ff       	call   8014eb <syscall>
  8019b0:	83 c4 18             	add    $0x18,%esp
}
  8019b3:	c9                   	leave  
  8019b4:	c3                   	ret    

008019b5 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8019b5:	55                   	push   %ebp
  8019b6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8019b8:	6a 00                	push   $0x0
  8019ba:	6a 00                	push   $0x0
  8019bc:	ff 75 10             	pushl  0x10(%ebp)
  8019bf:	ff 75 0c             	pushl  0xc(%ebp)
  8019c2:	ff 75 08             	pushl  0x8(%ebp)
  8019c5:	6a 12                	push   $0x12
  8019c7:	e8 1f fb ff ff       	call   8014eb <syscall>
  8019cc:	83 c4 18             	add    $0x18,%esp
	return ;
  8019cf:	90                   	nop
}
  8019d0:	c9                   	leave  
  8019d1:	c3                   	ret    

008019d2 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8019d2:	55                   	push   %ebp
  8019d3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8019d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019db:	6a 00                	push   $0x0
  8019dd:	6a 00                	push   $0x0
  8019df:	6a 00                	push   $0x0
  8019e1:	52                   	push   %edx
  8019e2:	50                   	push   %eax
  8019e3:	6a 2a                	push   $0x2a
  8019e5:	e8 01 fb ff ff       	call   8014eb <syscall>
  8019ea:	83 c4 18             	add    $0x18,%esp
	return;
  8019ed:	90                   	nop
}
  8019ee:	c9                   	leave  
  8019ef:	c3                   	ret    

008019f0 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8019f0:	55                   	push   %ebp
  8019f1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8019f3:	6a 00                	push   $0x0
  8019f5:	6a 00                	push   $0x0
  8019f7:	6a 00                	push   $0x0
  8019f9:	6a 00                	push   $0x0
  8019fb:	6a 00                	push   $0x0
  8019fd:	6a 2b                	push   $0x2b
  8019ff:	e8 e7 fa ff ff       	call   8014eb <syscall>
  801a04:	83 c4 18             	add    $0x18,%esp
}
  801a07:	c9                   	leave  
  801a08:	c3                   	ret    

00801a09 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a09:	55                   	push   %ebp
  801a0a:	89 e5                	mov    %esp,%ebp
  801a0c:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a0f:	83 ec 04             	sub    $0x4,%esp
  801a12:	68 08 28 80 00       	push   $0x802808
  801a17:	68 0a 01 00 00       	push   $0x10a
  801a1c:	68 18 28 80 00       	push   $0x802818
  801a21:	e8 f6 00 00 00       	call   801b1c <_panic>

00801a26 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a26:	55                   	push   %ebp
  801a27:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a29:	6a 00                	push   $0x0
  801a2b:	6a 00                	push   $0x0
  801a2d:	6a 00                	push   $0x0
  801a2f:	ff 75 0c             	pushl  0xc(%ebp)
  801a32:	ff 75 08             	pushl  0x8(%ebp)
  801a35:	6a 33                	push   $0x33
  801a37:	e8 af fa ff ff       	call   8014eb <syscall>
  801a3c:	83 c4 18             	add    $0x18,%esp
	return;
  801a3f:	90                   	nop
}
  801a40:	c9                   	leave  
  801a41:	c3                   	ret    

00801a42 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a42:	55                   	push   %ebp
  801a43:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801a45:	6a 00                	push   $0x0
  801a47:	6a 00                	push   $0x0
  801a49:	6a 00                	push   $0x0
  801a4b:	ff 75 0c             	pushl  0xc(%ebp)
  801a4e:	ff 75 08             	pushl  0x8(%ebp)
  801a51:	6a 34                	push   $0x34
  801a53:	e8 93 fa ff ff       	call   8014eb <syscall>
  801a58:	83 c4 18             	add    $0x18,%esp
	return ;
  801a5b:	90                   	nop
}
  801a5c:	c9                   	leave  
  801a5d:	c3                   	ret    

00801a5e <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801a5e:	55                   	push   %ebp
  801a5f:	89 e5                	mov    %esp,%ebp
  801a61:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801a64:	8b 55 08             	mov    0x8(%ebp),%edx
  801a67:	89 d0                	mov    %edx,%eax
  801a69:	c1 e0 02             	shl    $0x2,%eax
  801a6c:	01 d0                	add    %edx,%eax
  801a6e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a75:	01 d0                	add    %edx,%eax
  801a77:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a7e:	01 d0                	add    %edx,%eax
  801a80:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a87:	01 d0                	add    %edx,%eax
  801a89:	c1 e0 04             	shl    $0x4,%eax
  801a8c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801a8f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801a96:	0f 31                	rdtsc  
  801a98:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801a9b:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801a9e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801aa1:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801aa4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801aa7:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801aaa:	eb 46                	jmp    801af2 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801aac:	0f 31                	rdtsc  
  801aae:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801ab1:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801ab4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801ab7:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801aba:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801abd:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801ac0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ac3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ac6:	29 c2                	sub    %eax,%edx
  801ac8:	89 d0                	mov    %edx,%eax
  801aca:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801acd:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801ad0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ad3:	89 d1                	mov    %edx,%ecx
  801ad5:	29 c1                	sub    %eax,%ecx
  801ad7:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801ada:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801add:	39 c2                	cmp    %eax,%edx
  801adf:	0f 97 c0             	seta   %al
  801ae2:	0f b6 c0             	movzbl %al,%eax
  801ae5:	29 c1                	sub    %eax,%ecx
  801ae7:	89 c8                	mov    %ecx,%eax
  801ae9:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801aec:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801aef:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801af2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801af5:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801af8:	72 b2                	jb     801aac <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801afa:	90                   	nop
  801afb:	c9                   	leave  
  801afc:	c3                   	ret    

00801afd <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801afd:	55                   	push   %ebp
  801afe:	89 e5                	mov    %esp,%ebp
  801b00:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801b03:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801b0a:	eb 03                	jmp    801b0f <busy_wait+0x12>
  801b0c:	ff 45 fc             	incl   -0x4(%ebp)
  801b0f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b12:	3b 45 08             	cmp    0x8(%ebp),%eax
  801b15:	72 f5                	jb     801b0c <busy_wait+0xf>
	return i;
  801b17:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801b1a:	c9                   	leave  
  801b1b:	c3                   	ret    

00801b1c <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801b1c:	55                   	push   %ebp
  801b1d:	89 e5                	mov    %esp,%ebp
  801b1f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801b22:	8d 45 10             	lea    0x10(%ebp),%eax
  801b25:	83 c0 04             	add    $0x4,%eax
  801b28:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801b2b:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801b30:	85 c0                	test   %eax,%eax
  801b32:	74 16                	je     801b4a <_panic+0x2e>
		cprintf("%s: ", argv0);
  801b34:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801b39:	83 ec 08             	sub    $0x8,%esp
  801b3c:	50                   	push   %eax
  801b3d:	68 28 28 80 00       	push   $0x802828
  801b42:	e8 bf ea ff ff       	call   800606 <cprintf>
  801b47:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801b4a:	a1 04 30 80 00       	mov    0x803004,%eax
  801b4f:	83 ec 0c             	sub    $0xc,%esp
  801b52:	ff 75 0c             	pushl  0xc(%ebp)
  801b55:	ff 75 08             	pushl  0x8(%ebp)
  801b58:	50                   	push   %eax
  801b59:	68 30 28 80 00       	push   $0x802830
  801b5e:	6a 74                	push   $0x74
  801b60:	e8 ce ea ff ff       	call   800633 <cprintf_colored>
  801b65:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801b68:	8b 45 10             	mov    0x10(%ebp),%eax
  801b6b:	83 ec 08             	sub    $0x8,%esp
  801b6e:	ff 75 f4             	pushl  -0xc(%ebp)
  801b71:	50                   	push   %eax
  801b72:	e8 20 ea ff ff       	call   800597 <vcprintf>
  801b77:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801b7a:	83 ec 08             	sub    $0x8,%esp
  801b7d:	6a 00                	push   $0x0
  801b7f:	68 58 28 80 00       	push   $0x802858
  801b84:	e8 0e ea ff ff       	call   800597 <vcprintf>
  801b89:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801b8c:	e8 87 e9 ff ff       	call   800518 <exit>

	// should not return here
	while (1) ;
  801b91:	eb fe                	jmp    801b91 <_panic+0x75>

00801b93 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801b93:	55                   	push   %ebp
  801b94:	89 e5                	mov    %esp,%ebp
  801b96:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801b99:	a1 20 30 80 00       	mov    0x803020,%eax
  801b9e:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801ba4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ba7:	39 c2                	cmp    %eax,%edx
  801ba9:	74 14                	je     801bbf <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801bab:	83 ec 04             	sub    $0x4,%esp
  801bae:	68 5c 28 80 00       	push   $0x80285c
  801bb3:	6a 26                	push   $0x26
  801bb5:	68 a8 28 80 00       	push   $0x8028a8
  801bba:	e8 5d ff ff ff       	call   801b1c <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801bbf:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801bc6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801bcd:	e9 c5 00 00 00       	jmp    801c97 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801bd2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bd5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bdc:	8b 45 08             	mov    0x8(%ebp),%eax
  801bdf:	01 d0                	add    %edx,%eax
  801be1:	8b 00                	mov    (%eax),%eax
  801be3:	85 c0                	test   %eax,%eax
  801be5:	75 08                	jne    801bef <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801be7:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801bea:	e9 a5 00 00 00       	jmp    801c94 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801bef:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801bf6:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801bfd:	eb 69                	jmp    801c68 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801bff:	a1 20 30 80 00       	mov    0x803020,%eax
  801c04:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801c0a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801c0d:	89 d0                	mov    %edx,%eax
  801c0f:	01 c0                	add    %eax,%eax
  801c11:	01 d0                	add    %edx,%eax
  801c13:	c1 e0 03             	shl    $0x3,%eax
  801c16:	01 c8                	add    %ecx,%eax
  801c18:	8a 40 04             	mov    0x4(%eax),%al
  801c1b:	84 c0                	test   %al,%al
  801c1d:	75 46                	jne    801c65 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c1f:	a1 20 30 80 00       	mov    0x803020,%eax
  801c24:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801c2a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801c2d:	89 d0                	mov    %edx,%eax
  801c2f:	01 c0                	add    %eax,%eax
  801c31:	01 d0                	add    %edx,%eax
  801c33:	c1 e0 03             	shl    $0x3,%eax
  801c36:	01 c8                	add    %ecx,%eax
  801c38:	8b 00                	mov    (%eax),%eax
  801c3a:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801c3d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c40:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801c45:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801c47:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c4a:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801c51:	8b 45 08             	mov    0x8(%ebp),%eax
  801c54:	01 c8                	add    %ecx,%eax
  801c56:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c58:	39 c2                	cmp    %eax,%edx
  801c5a:	75 09                	jne    801c65 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801c5c:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801c63:	eb 15                	jmp    801c7a <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c65:	ff 45 e8             	incl   -0x18(%ebp)
  801c68:	a1 20 30 80 00       	mov    0x803020,%eax
  801c6d:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801c73:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c76:	39 c2                	cmp    %eax,%edx
  801c78:	77 85                	ja     801bff <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801c7a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801c7e:	75 14                	jne    801c94 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801c80:	83 ec 04             	sub    $0x4,%esp
  801c83:	68 b4 28 80 00       	push   $0x8028b4
  801c88:	6a 3a                	push   $0x3a
  801c8a:	68 a8 28 80 00       	push   $0x8028a8
  801c8f:	e8 88 fe ff ff       	call   801b1c <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801c94:	ff 45 f0             	incl   -0x10(%ebp)
  801c97:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c9a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801c9d:	0f 8c 2f ff ff ff    	jl     801bd2 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801ca3:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801caa:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801cb1:	eb 26                	jmp    801cd9 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801cb3:	a1 20 30 80 00       	mov    0x803020,%eax
  801cb8:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801cbe:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801cc1:	89 d0                	mov    %edx,%eax
  801cc3:	01 c0                	add    %eax,%eax
  801cc5:	01 d0                	add    %edx,%eax
  801cc7:	c1 e0 03             	shl    $0x3,%eax
  801cca:	01 c8                	add    %ecx,%eax
  801ccc:	8a 40 04             	mov    0x4(%eax),%al
  801ccf:	3c 01                	cmp    $0x1,%al
  801cd1:	75 03                	jne    801cd6 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801cd3:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801cd6:	ff 45 e0             	incl   -0x20(%ebp)
  801cd9:	a1 20 30 80 00       	mov    0x803020,%eax
  801cde:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801ce4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ce7:	39 c2                	cmp    %eax,%edx
  801ce9:	77 c8                	ja     801cb3 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801ceb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cee:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801cf1:	74 14                	je     801d07 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801cf3:	83 ec 04             	sub    $0x4,%esp
  801cf6:	68 08 29 80 00       	push   $0x802908
  801cfb:	6a 44                	push   $0x44
  801cfd:	68 a8 28 80 00       	push   $0x8028a8
  801d02:	e8 15 fe ff ff       	call   801b1c <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801d07:	90                   	nop
  801d08:	c9                   	leave  
  801d09:	c3                   	ret    
  801d0a:	66 90                	xchg   %ax,%ax

00801d0c <__udivdi3>:
  801d0c:	55                   	push   %ebp
  801d0d:	57                   	push   %edi
  801d0e:	56                   	push   %esi
  801d0f:	53                   	push   %ebx
  801d10:	83 ec 1c             	sub    $0x1c,%esp
  801d13:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801d17:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801d1b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d1f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801d23:	89 ca                	mov    %ecx,%edx
  801d25:	89 f8                	mov    %edi,%eax
  801d27:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801d2b:	85 f6                	test   %esi,%esi
  801d2d:	75 2d                	jne    801d5c <__udivdi3+0x50>
  801d2f:	39 cf                	cmp    %ecx,%edi
  801d31:	77 65                	ja     801d98 <__udivdi3+0x8c>
  801d33:	89 fd                	mov    %edi,%ebp
  801d35:	85 ff                	test   %edi,%edi
  801d37:	75 0b                	jne    801d44 <__udivdi3+0x38>
  801d39:	b8 01 00 00 00       	mov    $0x1,%eax
  801d3e:	31 d2                	xor    %edx,%edx
  801d40:	f7 f7                	div    %edi
  801d42:	89 c5                	mov    %eax,%ebp
  801d44:	31 d2                	xor    %edx,%edx
  801d46:	89 c8                	mov    %ecx,%eax
  801d48:	f7 f5                	div    %ebp
  801d4a:	89 c1                	mov    %eax,%ecx
  801d4c:	89 d8                	mov    %ebx,%eax
  801d4e:	f7 f5                	div    %ebp
  801d50:	89 cf                	mov    %ecx,%edi
  801d52:	89 fa                	mov    %edi,%edx
  801d54:	83 c4 1c             	add    $0x1c,%esp
  801d57:	5b                   	pop    %ebx
  801d58:	5e                   	pop    %esi
  801d59:	5f                   	pop    %edi
  801d5a:	5d                   	pop    %ebp
  801d5b:	c3                   	ret    
  801d5c:	39 ce                	cmp    %ecx,%esi
  801d5e:	77 28                	ja     801d88 <__udivdi3+0x7c>
  801d60:	0f bd fe             	bsr    %esi,%edi
  801d63:	83 f7 1f             	xor    $0x1f,%edi
  801d66:	75 40                	jne    801da8 <__udivdi3+0x9c>
  801d68:	39 ce                	cmp    %ecx,%esi
  801d6a:	72 0a                	jb     801d76 <__udivdi3+0x6a>
  801d6c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801d70:	0f 87 9e 00 00 00    	ja     801e14 <__udivdi3+0x108>
  801d76:	b8 01 00 00 00       	mov    $0x1,%eax
  801d7b:	89 fa                	mov    %edi,%edx
  801d7d:	83 c4 1c             	add    $0x1c,%esp
  801d80:	5b                   	pop    %ebx
  801d81:	5e                   	pop    %esi
  801d82:	5f                   	pop    %edi
  801d83:	5d                   	pop    %ebp
  801d84:	c3                   	ret    
  801d85:	8d 76 00             	lea    0x0(%esi),%esi
  801d88:	31 ff                	xor    %edi,%edi
  801d8a:	31 c0                	xor    %eax,%eax
  801d8c:	89 fa                	mov    %edi,%edx
  801d8e:	83 c4 1c             	add    $0x1c,%esp
  801d91:	5b                   	pop    %ebx
  801d92:	5e                   	pop    %esi
  801d93:	5f                   	pop    %edi
  801d94:	5d                   	pop    %ebp
  801d95:	c3                   	ret    
  801d96:	66 90                	xchg   %ax,%ax
  801d98:	89 d8                	mov    %ebx,%eax
  801d9a:	f7 f7                	div    %edi
  801d9c:	31 ff                	xor    %edi,%edi
  801d9e:	89 fa                	mov    %edi,%edx
  801da0:	83 c4 1c             	add    $0x1c,%esp
  801da3:	5b                   	pop    %ebx
  801da4:	5e                   	pop    %esi
  801da5:	5f                   	pop    %edi
  801da6:	5d                   	pop    %ebp
  801da7:	c3                   	ret    
  801da8:	bd 20 00 00 00       	mov    $0x20,%ebp
  801dad:	89 eb                	mov    %ebp,%ebx
  801daf:	29 fb                	sub    %edi,%ebx
  801db1:	89 f9                	mov    %edi,%ecx
  801db3:	d3 e6                	shl    %cl,%esi
  801db5:	89 c5                	mov    %eax,%ebp
  801db7:	88 d9                	mov    %bl,%cl
  801db9:	d3 ed                	shr    %cl,%ebp
  801dbb:	89 e9                	mov    %ebp,%ecx
  801dbd:	09 f1                	or     %esi,%ecx
  801dbf:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801dc3:	89 f9                	mov    %edi,%ecx
  801dc5:	d3 e0                	shl    %cl,%eax
  801dc7:	89 c5                	mov    %eax,%ebp
  801dc9:	89 d6                	mov    %edx,%esi
  801dcb:	88 d9                	mov    %bl,%cl
  801dcd:	d3 ee                	shr    %cl,%esi
  801dcf:	89 f9                	mov    %edi,%ecx
  801dd1:	d3 e2                	shl    %cl,%edx
  801dd3:	8b 44 24 08          	mov    0x8(%esp),%eax
  801dd7:	88 d9                	mov    %bl,%cl
  801dd9:	d3 e8                	shr    %cl,%eax
  801ddb:	09 c2                	or     %eax,%edx
  801ddd:	89 d0                	mov    %edx,%eax
  801ddf:	89 f2                	mov    %esi,%edx
  801de1:	f7 74 24 0c          	divl   0xc(%esp)
  801de5:	89 d6                	mov    %edx,%esi
  801de7:	89 c3                	mov    %eax,%ebx
  801de9:	f7 e5                	mul    %ebp
  801deb:	39 d6                	cmp    %edx,%esi
  801ded:	72 19                	jb     801e08 <__udivdi3+0xfc>
  801def:	74 0b                	je     801dfc <__udivdi3+0xf0>
  801df1:	89 d8                	mov    %ebx,%eax
  801df3:	31 ff                	xor    %edi,%edi
  801df5:	e9 58 ff ff ff       	jmp    801d52 <__udivdi3+0x46>
  801dfa:	66 90                	xchg   %ax,%ax
  801dfc:	8b 54 24 08          	mov    0x8(%esp),%edx
  801e00:	89 f9                	mov    %edi,%ecx
  801e02:	d3 e2                	shl    %cl,%edx
  801e04:	39 c2                	cmp    %eax,%edx
  801e06:	73 e9                	jae    801df1 <__udivdi3+0xe5>
  801e08:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801e0b:	31 ff                	xor    %edi,%edi
  801e0d:	e9 40 ff ff ff       	jmp    801d52 <__udivdi3+0x46>
  801e12:	66 90                	xchg   %ax,%ax
  801e14:	31 c0                	xor    %eax,%eax
  801e16:	e9 37 ff ff ff       	jmp    801d52 <__udivdi3+0x46>
  801e1b:	90                   	nop

00801e1c <__umoddi3>:
  801e1c:	55                   	push   %ebp
  801e1d:	57                   	push   %edi
  801e1e:	56                   	push   %esi
  801e1f:	53                   	push   %ebx
  801e20:	83 ec 1c             	sub    $0x1c,%esp
  801e23:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801e27:	8b 74 24 34          	mov    0x34(%esp),%esi
  801e2b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801e2f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801e33:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801e37:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801e3b:	89 f3                	mov    %esi,%ebx
  801e3d:	89 fa                	mov    %edi,%edx
  801e3f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e43:	89 34 24             	mov    %esi,(%esp)
  801e46:	85 c0                	test   %eax,%eax
  801e48:	75 1a                	jne    801e64 <__umoddi3+0x48>
  801e4a:	39 f7                	cmp    %esi,%edi
  801e4c:	0f 86 a2 00 00 00    	jbe    801ef4 <__umoddi3+0xd8>
  801e52:	89 c8                	mov    %ecx,%eax
  801e54:	89 f2                	mov    %esi,%edx
  801e56:	f7 f7                	div    %edi
  801e58:	89 d0                	mov    %edx,%eax
  801e5a:	31 d2                	xor    %edx,%edx
  801e5c:	83 c4 1c             	add    $0x1c,%esp
  801e5f:	5b                   	pop    %ebx
  801e60:	5e                   	pop    %esi
  801e61:	5f                   	pop    %edi
  801e62:	5d                   	pop    %ebp
  801e63:	c3                   	ret    
  801e64:	39 f0                	cmp    %esi,%eax
  801e66:	0f 87 ac 00 00 00    	ja     801f18 <__umoddi3+0xfc>
  801e6c:	0f bd e8             	bsr    %eax,%ebp
  801e6f:	83 f5 1f             	xor    $0x1f,%ebp
  801e72:	0f 84 ac 00 00 00    	je     801f24 <__umoddi3+0x108>
  801e78:	bf 20 00 00 00       	mov    $0x20,%edi
  801e7d:	29 ef                	sub    %ebp,%edi
  801e7f:	89 fe                	mov    %edi,%esi
  801e81:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801e85:	89 e9                	mov    %ebp,%ecx
  801e87:	d3 e0                	shl    %cl,%eax
  801e89:	89 d7                	mov    %edx,%edi
  801e8b:	89 f1                	mov    %esi,%ecx
  801e8d:	d3 ef                	shr    %cl,%edi
  801e8f:	09 c7                	or     %eax,%edi
  801e91:	89 e9                	mov    %ebp,%ecx
  801e93:	d3 e2                	shl    %cl,%edx
  801e95:	89 14 24             	mov    %edx,(%esp)
  801e98:	89 d8                	mov    %ebx,%eax
  801e9a:	d3 e0                	shl    %cl,%eax
  801e9c:	89 c2                	mov    %eax,%edx
  801e9e:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ea2:	d3 e0                	shl    %cl,%eax
  801ea4:	89 44 24 04          	mov    %eax,0x4(%esp)
  801ea8:	8b 44 24 08          	mov    0x8(%esp),%eax
  801eac:	89 f1                	mov    %esi,%ecx
  801eae:	d3 e8                	shr    %cl,%eax
  801eb0:	09 d0                	or     %edx,%eax
  801eb2:	d3 eb                	shr    %cl,%ebx
  801eb4:	89 da                	mov    %ebx,%edx
  801eb6:	f7 f7                	div    %edi
  801eb8:	89 d3                	mov    %edx,%ebx
  801eba:	f7 24 24             	mull   (%esp)
  801ebd:	89 c6                	mov    %eax,%esi
  801ebf:	89 d1                	mov    %edx,%ecx
  801ec1:	39 d3                	cmp    %edx,%ebx
  801ec3:	0f 82 87 00 00 00    	jb     801f50 <__umoddi3+0x134>
  801ec9:	0f 84 91 00 00 00    	je     801f60 <__umoddi3+0x144>
  801ecf:	8b 54 24 04          	mov    0x4(%esp),%edx
  801ed3:	29 f2                	sub    %esi,%edx
  801ed5:	19 cb                	sbb    %ecx,%ebx
  801ed7:	89 d8                	mov    %ebx,%eax
  801ed9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801edd:	d3 e0                	shl    %cl,%eax
  801edf:	89 e9                	mov    %ebp,%ecx
  801ee1:	d3 ea                	shr    %cl,%edx
  801ee3:	09 d0                	or     %edx,%eax
  801ee5:	89 e9                	mov    %ebp,%ecx
  801ee7:	d3 eb                	shr    %cl,%ebx
  801ee9:	89 da                	mov    %ebx,%edx
  801eeb:	83 c4 1c             	add    $0x1c,%esp
  801eee:	5b                   	pop    %ebx
  801eef:	5e                   	pop    %esi
  801ef0:	5f                   	pop    %edi
  801ef1:	5d                   	pop    %ebp
  801ef2:	c3                   	ret    
  801ef3:	90                   	nop
  801ef4:	89 fd                	mov    %edi,%ebp
  801ef6:	85 ff                	test   %edi,%edi
  801ef8:	75 0b                	jne    801f05 <__umoddi3+0xe9>
  801efa:	b8 01 00 00 00       	mov    $0x1,%eax
  801eff:	31 d2                	xor    %edx,%edx
  801f01:	f7 f7                	div    %edi
  801f03:	89 c5                	mov    %eax,%ebp
  801f05:	89 f0                	mov    %esi,%eax
  801f07:	31 d2                	xor    %edx,%edx
  801f09:	f7 f5                	div    %ebp
  801f0b:	89 c8                	mov    %ecx,%eax
  801f0d:	f7 f5                	div    %ebp
  801f0f:	89 d0                	mov    %edx,%eax
  801f11:	e9 44 ff ff ff       	jmp    801e5a <__umoddi3+0x3e>
  801f16:	66 90                	xchg   %ax,%ax
  801f18:	89 c8                	mov    %ecx,%eax
  801f1a:	89 f2                	mov    %esi,%edx
  801f1c:	83 c4 1c             	add    $0x1c,%esp
  801f1f:	5b                   	pop    %ebx
  801f20:	5e                   	pop    %esi
  801f21:	5f                   	pop    %edi
  801f22:	5d                   	pop    %ebp
  801f23:	c3                   	ret    
  801f24:	3b 04 24             	cmp    (%esp),%eax
  801f27:	72 06                	jb     801f2f <__umoddi3+0x113>
  801f29:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801f2d:	77 0f                	ja     801f3e <__umoddi3+0x122>
  801f2f:	89 f2                	mov    %esi,%edx
  801f31:	29 f9                	sub    %edi,%ecx
  801f33:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801f37:	89 14 24             	mov    %edx,(%esp)
  801f3a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801f3e:	8b 44 24 04          	mov    0x4(%esp),%eax
  801f42:	8b 14 24             	mov    (%esp),%edx
  801f45:	83 c4 1c             	add    $0x1c,%esp
  801f48:	5b                   	pop    %ebx
  801f49:	5e                   	pop    %esi
  801f4a:	5f                   	pop    %edi
  801f4b:	5d                   	pop    %ebp
  801f4c:	c3                   	ret    
  801f4d:	8d 76 00             	lea    0x0(%esi),%esi
  801f50:	2b 04 24             	sub    (%esp),%eax
  801f53:	19 fa                	sbb    %edi,%edx
  801f55:	89 d1                	mov    %edx,%ecx
  801f57:	89 c6                	mov    %eax,%esi
  801f59:	e9 71 ff ff ff       	jmp    801ecf <__umoddi3+0xb3>
  801f5e:	66 90                	xchg   %ax,%ax
  801f60:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801f64:	72 ea                	jb     801f50 <__umoddi3+0x134>
  801f66:	89 d9                	mov    %ebx,%ecx
  801f68:	e9 62 ff ff ff       	jmp    801ecf <__umoddi3+0xb3>
