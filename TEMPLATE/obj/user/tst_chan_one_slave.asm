
obj/user/tst_chan_one_slave:     file format elf32-i386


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
  800031:	e8 b7 01 00 00       	call   8001ed <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>
extern volatile bool printStats ;

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	57                   	push   %edi
  80003c:	56                   	push   %esi
  80003d:	53                   	push   %ebx
  80003e:	81 ec 2c 01 00 00    	sub    $0x12c,%esp
	int envID = sys_getenvid();
  800044:	e8 a1 18 00 00       	call   8018ea <sys_getenvid>
  800049:	89 45 e4             	mov    %eax,-0x1c(%ebp)

	//Sleep on the channel
	char cmd0[64] = "__Sleep__";
  80004c:	8d 45 98             	lea    -0x68(%ebp),%eax
  80004f:	bb 41 1f 80 00       	mov    $0x801f41,%ebx
  800054:	ba 0a 00 00 00       	mov    $0xa,%edx
  800059:	89 c7                	mov    %eax,%edi
  80005b:	89 de                	mov    %ebx,%esi
  80005d:	89 d1                	mov    %edx,%ecx
  80005f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800061:	8d 55 a2             	lea    -0x5e(%ebp),%edx
  800064:	b9 36 00 00 00       	mov    $0x36,%ecx
  800069:	b0 00                	mov    $0x0,%al
  80006b:	89 d7                	mov    %edx,%edi
  80006d:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd0, 0);
  80006f:	83 ec 08             	sub    $0x8,%esp
  800072:	6a 00                	push   $0x0
  800074:	8d 45 98             	lea    -0x68(%ebp),%eax
  800077:	50                   	push   %eax
  800078:	e8 86 1a 00 00       	call   801b03 <sys_utilities>
  80007d:	83 c4 10             	add    $0x10,%esp
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  800080:	0f 31                	rdtsc  
  800082:	89 85 c8 fe ff ff    	mov    %eax,-0x138(%ebp)
  800088:	89 95 cc fe ff ff    	mov    %edx,-0x134(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  80008e:	8b 85 c8 fe ff ff    	mov    -0x138(%ebp),%eax
  800094:	8b 95 cc fe ff ff    	mov    -0x134(%ebp),%edx
  80009a:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80009d:	89 55 dc             	mov    %edx,-0x24(%ebp)

	//wait for a while
	env_sleep(RAND(1000, 5000));
  8000a0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8000a3:	b9 a0 0f 00 00       	mov    $0xfa0,%ecx
  8000a8:	ba 00 00 00 00       	mov    $0x0,%edx
  8000ad:	f7 f1                	div    %ecx
  8000af:	89 d0                	mov    %edx,%eax
  8000b1:	05 e8 03 00 00       	add    $0x3e8,%eax
  8000b6:	83 ec 0c             	sub    $0xc,%esp
  8000b9:	50                   	push   %eax
  8000ba:	e8 d0 1a 00 00       	call   801b8f <env_sleep>
  8000bf:	83 c4 10             	add    $0x10,%esp

	//Validate the number of blocked processes till now
	int numOfBlockedProcesses = 0;
  8000c2:	c7 45 94 00 00 00 00 	movl   $0x0,-0x6c(%ebp)
	char cmd1[64] = "__GetChanQueueSize__";
  8000c9:	8d 85 54 ff ff ff    	lea    -0xac(%ebp),%eax
  8000cf:	bb 81 1f 80 00       	mov    $0x801f81,%ebx
  8000d4:	ba 15 00 00 00       	mov    $0x15,%edx
  8000d9:	89 c7                	mov    %eax,%edi
  8000db:	89 de                	mov    %ebx,%esi
  8000dd:	89 d1                	mov    %edx,%ecx
  8000df:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000e1:	8d 95 69 ff ff ff    	lea    -0x97(%ebp),%edx
  8000e7:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  8000ec:	b0 00                	mov    $0x0,%al
  8000ee:	89 d7                	mov    %edx,%edi
  8000f0:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd1, (uint32)(&numOfBlockedProcesses));
  8000f2:	8d 45 94             	lea    -0x6c(%ebp),%eax
  8000f5:	83 ec 08             	sub    $0x8,%esp
  8000f8:	50                   	push   %eax
  8000f9:	8d 85 54 ff ff ff    	lea    -0xac(%ebp),%eax
  8000ff:	50                   	push   %eax
  800100:	e8 fe 19 00 00       	call   801b03 <sys_utilities>
  800105:	83 c4 10             	add    $0x10,%esp
	int numOfWakenupProcesses = gettst() ;
  800108:	e8 18 19 00 00       	call   801a25 <gettst>
  80010d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	int numOfSlaves = 0;
  800110:	c7 85 50 ff ff ff 00 	movl   $0x0,-0xb0(%ebp)
  800117:	00 00 00 
	char cmd2[64] = "__NumOfSlaves@Get";
  80011a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800120:	bb c1 1f 80 00       	mov    $0x801fc1,%ebx
  800125:	ba 12 00 00 00       	mov    $0x12,%edx
  80012a:	89 c7                	mov    %eax,%edi
  80012c:	89 de                	mov    %ebx,%esi
  80012e:	89 d1                	mov    %edx,%ecx
  800130:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800132:	8d 95 22 ff ff ff    	lea    -0xde(%ebp),%edx
  800138:	b9 2e 00 00 00       	mov    $0x2e,%ecx
  80013d:	b0 00                	mov    $0x0,%al
  80013f:	89 d7                	mov    %edx,%edi
  800141:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd2, (uint32)(&numOfSlaves));
  800143:	8d 85 50 ff ff ff    	lea    -0xb0(%ebp),%eax
  800149:	83 ec 08             	sub    $0x8,%esp
  80014c:	50                   	push   %eax
  80014d:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800153:	50                   	push   %eax
  800154:	e8 aa 19 00 00       	call   801b03 <sys_utilities>
  800159:	83 c4 10             	add    $0x10,%esp

	if (numOfWakenupProcesses + numOfBlockedProcesses != numOfSlaves - 1 /*Except this process since it not indicating wakeup yet*/)
  80015c:	8b 55 94             	mov    -0x6c(%ebp),%edx
  80015f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800162:	01 c2                	add    %eax,%edx
  800164:	8b 85 50 ff ff ff    	mov    -0xb0(%ebp),%eax
  80016a:	48                   	dec    %eax
  80016b:	39 c2                	cmp    %eax,%edx
  80016d:	74 14                	je     800183 <_main+0x14b>
	{
		panic("%~test channels failed! inconsistent number of blocked & waken-up processes.");
  80016f:	83 ec 04             	sub    $0x4,%esp
  800172:	68 c0 1e 80 00       	push   $0x801ec0
  800177:	6a 1d                	push   $0x1d
  800179:	68 0d 1f 80 00       	push   $0x801f0d
  80017e:	e8 e6 02 00 00       	call   800469 <_panic>
	}

	//indicates wakenup
	inctst();
  800183:	e8 83 18 00 00       	call   801a0b <inctst>

	//wakeup another one
	char cmd3[64] = "__WakeupOne__";
  800188:	8d 85 d0 fe ff ff    	lea    -0x130(%ebp),%eax
  80018e:	bb 01 20 80 00       	mov    $0x802001,%ebx
  800193:	ba 0e 00 00 00       	mov    $0xe,%edx
  800198:	89 c7                	mov    %eax,%edi
  80019a:	89 de                	mov    %ebx,%esi
  80019c:	89 d1                	mov    %edx,%ecx
  80019e:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001a0:	8d 95 de fe ff ff    	lea    -0x122(%ebp),%edx
  8001a6:	b9 32 00 00 00       	mov    $0x32,%ecx
  8001ab:	b0 00                	mov    $0x0,%al
  8001ad:	89 d7                	mov    %edx,%edi
  8001af:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd3, 0);
  8001b1:	83 ec 08             	sub    $0x8,%esp
  8001b4:	6a 00                	push   $0x0
  8001b6:	8d 85 d0 fe ff ff    	lea    -0x130(%ebp),%eax
  8001bc:	50                   	push   %eax
  8001bd:	e8 41 19 00 00       	call   801b03 <sys_utilities>
  8001c2:	83 c4 10             	add    $0x10,%esp

	cprintf_colored(TEXT_light_magenta, ">>> Slave %d is Finished\n", envID);
  8001c5:	83 ec 04             	sub    $0x4,%esp
  8001c8:	ff 75 e4             	pushl  -0x1c(%ebp)
  8001cb:	68 27 1f 80 00       	push   $0x801f27
  8001d0:	6a 0d                	push   $0xd
  8001d2:	e8 8d 05 00 00       	call   800764 <cprintf_colored>
  8001d7:	83 c4 10             	add    $0x10,%esp
	printStats = 0;
  8001da:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  8001e1:	00 00 00 
	return;
  8001e4:	90                   	nop
}
  8001e5:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8001e8:	5b                   	pop    %ebx
  8001e9:	5e                   	pop    %esi
  8001ea:	5f                   	pop    %edi
  8001eb:	5d                   	pop    %ebp
  8001ec:	c3                   	ret    

008001ed <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8001ed:	55                   	push   %ebp
  8001ee:	89 e5                	mov    %esp,%ebp
  8001f0:	57                   	push   %edi
  8001f1:	56                   	push   %esi
  8001f2:	53                   	push   %ebx
  8001f3:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8001f9:	e8 05 17 00 00       	call   801903 <sys_getenvindex>
  8001fe:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800201:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800204:	89 d0                	mov    %edx,%eax
  800206:	c1 e0 03             	shl    $0x3,%eax
  800209:	01 d0                	add    %edx,%eax
  80020b:	c1 e0 05             	shl    $0x5,%eax
  80020e:	01 d0                	add    %edx,%eax
  800210:	c1 e0 04             	shl    $0x4,%eax
  800213:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800218:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80021d:	a1 20 30 80 00       	mov    0x803020,%eax
  800222:	8a 40 10             	mov    0x10(%eax),%al
  800225:	84 c0                	test   %al,%al
  800227:	74 0d                	je     800236 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800229:	a1 20 30 80 00       	mov    0x803020,%eax
  80022e:	83 c0 10             	add    $0x10,%eax
  800231:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800236:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80023a:	7e 0a                	jle    800246 <libmain+0x59>
		binaryname = argv[0];
  80023c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80023f:	8b 00                	mov    (%eax),%eax
  800241:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800246:	83 ec 08             	sub    $0x8,%esp
  800249:	ff 75 0c             	pushl  0xc(%ebp)
  80024c:	ff 75 08             	pushl  0x8(%ebp)
  80024f:	e8 e4 fd ff ff       	call   800038 <_main>
  800254:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800257:	a1 00 30 80 00       	mov    0x803000,%eax
  80025c:	85 c0                	test   %eax,%eax
  80025e:	0f 84 d3 01 00 00    	je     800437 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800264:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80026a:	bb bf 21 80 00       	mov    $0x8021bf,%ebx
  80026f:	ba 0e 00 00 00       	mov    $0xe,%edx
  800274:	89 c7                	mov    %eax,%edi
  800276:	89 de                	mov    %ebx,%esi
  800278:	89 d1                	mov    %edx,%ecx
  80027a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80027c:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800282:	b9 56 00 00 00       	mov    $0x56,%ecx
  800287:	b0 00                	mov    $0x0,%al
  800289:	89 d7                	mov    %edx,%edi
  80028b:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80028d:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800294:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800297:	83 ec 08             	sub    $0x8,%esp
  80029a:	50                   	push   %eax
  80029b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8002a1:	50                   	push   %eax
  8002a2:	e8 5c 18 00 00       	call   801b03 <sys_utilities>
  8002a7:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8002aa:	e8 dc 13 00 00       	call   80168b <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8002af:	83 ec 0c             	sub    $0xc,%esp
  8002b2:	68 5c 20 80 00       	push   $0x80205c
  8002b7:	e8 7b 04 00 00       	call   800737 <cprintf>
  8002bc:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8002bf:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8002c2:	85 c0                	test   %eax,%eax
  8002c4:	74 58                	je     80031e <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8002c6:	e8 56 18 00 00       	call   801b21 <sys_get_optimal_num_faults>
  8002cb:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8002ce:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8002d4:	bb 23 22 80 00       	mov    $0x802223,%ebx
  8002d9:	ba 11 00 00 00       	mov    $0x11,%edx
  8002de:	89 c7                	mov    %eax,%edi
  8002e0:	89 de                	mov    %ebx,%esi
  8002e2:	89 d1                	mov    %edx,%ecx
  8002e4:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8002e6:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8002e9:	b9 53 00 00 00       	mov    $0x53,%ecx
  8002ee:	b0 00                	mov    $0x0,%al
  8002f0:	89 d7                	mov    %edx,%edi
  8002f2:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8002f4:	83 ec 08             	sub    $0x8,%esp
  8002f7:	ff 75 dc             	pushl  -0x24(%ebp)
  8002fa:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800300:	50                   	push   %eax
  800301:	e8 fd 17 00 00       	call   801b03 <sys_utilities>
  800306:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800309:	83 ec 08             	sub    $0x8,%esp
  80030c:	ff 75 dc             	pushl  -0x24(%ebp)
  80030f:	68 84 20 80 00       	push   $0x802084
  800314:	e8 1e 04 00 00       	call   800737 <cprintf>
  800319:	83 c4 10             	add    $0x10,%esp
  80031c:	eb 59                	jmp    800377 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80031e:	a1 20 30 80 00       	mov    0x803020,%eax
  800323:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800329:	a1 20 30 80 00       	mov    0x803020,%eax
  80032e:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800334:	83 ec 04             	sub    $0x4,%esp
  800337:	52                   	push   %edx
  800338:	50                   	push   %eax
  800339:	68 a8 20 80 00       	push   $0x8020a8
  80033e:	e8 f4 03 00 00       	call   800737 <cprintf>
  800343:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800346:	a1 20 30 80 00       	mov    0x803020,%eax
  80034b:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800351:	a1 20 30 80 00       	mov    0x803020,%eax
  800356:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  80035c:	a1 20 30 80 00       	mov    0x803020,%eax
  800361:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800367:	51                   	push   %ecx
  800368:	52                   	push   %edx
  800369:	50                   	push   %eax
  80036a:	68 d4 20 80 00       	push   $0x8020d4
  80036f:	e8 c3 03 00 00       	call   800737 <cprintf>
  800374:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800377:	a1 20 30 80 00       	mov    0x803020,%eax
  80037c:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800382:	83 ec 08             	sub    $0x8,%esp
  800385:	50                   	push   %eax
  800386:	68 31 21 80 00       	push   $0x802131
  80038b:	e8 a7 03 00 00       	call   800737 <cprintf>
  800390:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800393:	83 ec 0c             	sub    $0xc,%esp
  800396:	68 4a 21 80 00       	push   $0x80214a
  80039b:	e8 97 03 00 00       	call   800737 <cprintf>
  8003a0:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8003a3:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8003aa:	eb 28                	jmp    8003d4 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8003ac:	a1 20 30 80 00       	mov    0x803020,%eax
  8003b1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8003b4:	81 c2 74 04 00 00    	add    $0x474,%edx
  8003ba:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8003bd:	83 ec 04             	sub    $0x4,%esp
  8003c0:	50                   	push   %eax
  8003c1:	ff 75 e4             	pushl  -0x1c(%ebp)
  8003c4:	68 66 21 80 00       	push   $0x802166
  8003c9:	e8 69 03 00 00       	call   800737 <cprintf>
  8003ce:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8003d1:	ff 45 e4             	incl   -0x1c(%ebp)
  8003d4:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8003d8:	7e d2                	jle    8003ac <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8003da:	83 ec 0c             	sub    $0xc,%esp
  8003dd:	68 75 21 80 00       	push   $0x802175
  8003e2:	e8 50 03 00 00       	call   800737 <cprintf>
  8003e7:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8003ea:	a1 20 30 80 00       	mov    0x803020,%eax
  8003ef:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8003f5:	83 ec 08             	sub    $0x8,%esp
  8003f8:	50                   	push   %eax
  8003f9:	68 7c 21 80 00       	push   $0x80217c
  8003fe:	e8 34 03 00 00       	call   800737 <cprintf>
  800403:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800406:	a1 20 30 80 00       	mov    0x803020,%eax
  80040b:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800411:	83 ec 08             	sub    $0x8,%esp
  800414:	50                   	push   %eax
  800415:	68 9c 21 80 00       	push   $0x80219c
  80041a:	e8 18 03 00 00       	call   800737 <cprintf>
  80041f:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800422:	83 ec 0c             	sub    $0xc,%esp
  800425:	68 5c 20 80 00       	push   $0x80205c
  80042a:	e8 08 03 00 00       	call   800737 <cprintf>
  80042f:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800432:	e8 6e 12 00 00       	call   8016a5 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800437:	e8 1f 00 00 00       	call   80045b <exit>
}
  80043c:	90                   	nop
  80043d:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800440:	5b                   	pop    %ebx
  800441:	5e                   	pop    %esi
  800442:	5f                   	pop    %edi
  800443:	5d                   	pop    %ebp
  800444:	c3                   	ret    

00800445 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800445:	55                   	push   %ebp
  800446:	89 e5                	mov    %esp,%ebp
  800448:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80044b:	83 ec 0c             	sub    $0xc,%esp
  80044e:	6a 00                	push   $0x0
  800450:	e8 7a 14 00 00       	call   8018cf <sys_destroy_env>
  800455:	83 c4 10             	add    $0x10,%esp
}
  800458:	90                   	nop
  800459:	c9                   	leave  
  80045a:	c3                   	ret    

0080045b <exit>:

void
exit(void)
{
  80045b:	55                   	push   %ebp
  80045c:	89 e5                	mov    %esp,%ebp
  80045e:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800461:	e8 cf 14 00 00       	call   801935 <sys_exit_env>
}
  800466:	90                   	nop
  800467:	c9                   	leave  
  800468:	c3                   	ret    

00800469 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800469:	55                   	push   %ebp
  80046a:	89 e5                	mov    %esp,%ebp
  80046c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80046f:	8d 45 10             	lea    0x10(%ebp),%eax
  800472:	83 c0 04             	add    $0x4,%eax
  800475:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800478:	a1 28 31 80 00       	mov    0x803128,%eax
  80047d:	85 c0                	test   %eax,%eax
  80047f:	74 16                	je     800497 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800481:	a1 28 31 80 00       	mov    0x803128,%eax
  800486:	83 ec 08             	sub    $0x8,%esp
  800489:	50                   	push   %eax
  80048a:	68 88 22 80 00       	push   $0x802288
  80048f:	e8 a3 02 00 00       	call   800737 <cprintf>
  800494:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800497:	a1 04 30 80 00       	mov    0x803004,%eax
  80049c:	83 ec 0c             	sub    $0xc,%esp
  80049f:	ff 75 0c             	pushl  0xc(%ebp)
  8004a2:	ff 75 08             	pushl  0x8(%ebp)
  8004a5:	50                   	push   %eax
  8004a6:	68 90 22 80 00       	push   $0x802290
  8004ab:	6a 74                	push   $0x74
  8004ad:	e8 b2 02 00 00       	call   800764 <cprintf_colored>
  8004b2:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8004b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8004b8:	83 ec 08             	sub    $0x8,%esp
  8004bb:	ff 75 f4             	pushl  -0xc(%ebp)
  8004be:	50                   	push   %eax
  8004bf:	e8 04 02 00 00       	call   8006c8 <vcprintf>
  8004c4:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8004c7:	83 ec 08             	sub    $0x8,%esp
  8004ca:	6a 00                	push   $0x0
  8004cc:	68 b8 22 80 00       	push   $0x8022b8
  8004d1:	e8 f2 01 00 00       	call   8006c8 <vcprintf>
  8004d6:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8004d9:	e8 7d ff ff ff       	call   80045b <exit>

	// should not return here
	while (1) ;
  8004de:	eb fe                	jmp    8004de <_panic+0x75>

008004e0 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8004e0:	55                   	push   %ebp
  8004e1:	89 e5                	mov    %esp,%ebp
  8004e3:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8004e6:	a1 20 30 80 00       	mov    0x803020,%eax
  8004eb:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8004f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004f4:	39 c2                	cmp    %eax,%edx
  8004f6:	74 14                	je     80050c <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8004f8:	83 ec 04             	sub    $0x4,%esp
  8004fb:	68 bc 22 80 00       	push   $0x8022bc
  800500:	6a 26                	push   $0x26
  800502:	68 08 23 80 00       	push   $0x802308
  800507:	e8 5d ff ff ff       	call   800469 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80050c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800513:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80051a:	e9 c5 00 00 00       	jmp    8005e4 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80051f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800522:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800529:	8b 45 08             	mov    0x8(%ebp),%eax
  80052c:	01 d0                	add    %edx,%eax
  80052e:	8b 00                	mov    (%eax),%eax
  800530:	85 c0                	test   %eax,%eax
  800532:	75 08                	jne    80053c <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800534:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800537:	e9 a5 00 00 00       	jmp    8005e1 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80053c:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800543:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80054a:	eb 69                	jmp    8005b5 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80054c:	a1 20 30 80 00       	mov    0x803020,%eax
  800551:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800557:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80055a:	89 d0                	mov    %edx,%eax
  80055c:	01 c0                	add    %eax,%eax
  80055e:	01 d0                	add    %edx,%eax
  800560:	c1 e0 03             	shl    $0x3,%eax
  800563:	01 c8                	add    %ecx,%eax
  800565:	8a 40 04             	mov    0x4(%eax),%al
  800568:	84 c0                	test   %al,%al
  80056a:	75 46                	jne    8005b2 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80056c:	a1 20 30 80 00       	mov    0x803020,%eax
  800571:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800577:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80057a:	89 d0                	mov    %edx,%eax
  80057c:	01 c0                	add    %eax,%eax
  80057e:	01 d0                	add    %edx,%eax
  800580:	c1 e0 03             	shl    $0x3,%eax
  800583:	01 c8                	add    %ecx,%eax
  800585:	8b 00                	mov    (%eax),%eax
  800587:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80058a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80058d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800592:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800594:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800597:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80059e:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a1:	01 c8                	add    %ecx,%eax
  8005a3:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8005a5:	39 c2                	cmp    %eax,%edx
  8005a7:	75 09                	jne    8005b2 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8005a9:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8005b0:	eb 15                	jmp    8005c7 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005b2:	ff 45 e8             	incl   -0x18(%ebp)
  8005b5:	a1 20 30 80 00       	mov    0x803020,%eax
  8005ba:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005c0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005c3:	39 c2                	cmp    %eax,%edx
  8005c5:	77 85                	ja     80054c <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8005c7:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8005cb:	75 14                	jne    8005e1 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8005cd:	83 ec 04             	sub    $0x4,%esp
  8005d0:	68 14 23 80 00       	push   $0x802314
  8005d5:	6a 3a                	push   $0x3a
  8005d7:	68 08 23 80 00       	push   $0x802308
  8005dc:	e8 88 fe ff ff       	call   800469 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8005e1:	ff 45 f0             	incl   -0x10(%ebp)
  8005e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005e7:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8005ea:	0f 8c 2f ff ff ff    	jl     80051f <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8005f0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005f7:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8005fe:	eb 26                	jmp    800626 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800600:	a1 20 30 80 00       	mov    0x803020,%eax
  800605:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80060b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80060e:	89 d0                	mov    %edx,%eax
  800610:	01 c0                	add    %eax,%eax
  800612:	01 d0                	add    %edx,%eax
  800614:	c1 e0 03             	shl    $0x3,%eax
  800617:	01 c8                	add    %ecx,%eax
  800619:	8a 40 04             	mov    0x4(%eax),%al
  80061c:	3c 01                	cmp    $0x1,%al
  80061e:	75 03                	jne    800623 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800620:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800623:	ff 45 e0             	incl   -0x20(%ebp)
  800626:	a1 20 30 80 00       	mov    0x803020,%eax
  80062b:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800631:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800634:	39 c2                	cmp    %eax,%edx
  800636:	77 c8                	ja     800600 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800638:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80063b:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80063e:	74 14                	je     800654 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800640:	83 ec 04             	sub    $0x4,%esp
  800643:	68 68 23 80 00       	push   $0x802368
  800648:	6a 44                	push   $0x44
  80064a:	68 08 23 80 00       	push   $0x802308
  80064f:	e8 15 fe ff ff       	call   800469 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800654:	90                   	nop
  800655:	c9                   	leave  
  800656:	c3                   	ret    

00800657 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800657:	55                   	push   %ebp
  800658:	89 e5                	mov    %esp,%ebp
  80065a:	53                   	push   %ebx
  80065b:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80065e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800661:	8b 00                	mov    (%eax),%eax
  800663:	8d 48 01             	lea    0x1(%eax),%ecx
  800666:	8b 55 0c             	mov    0xc(%ebp),%edx
  800669:	89 0a                	mov    %ecx,(%edx)
  80066b:	8b 55 08             	mov    0x8(%ebp),%edx
  80066e:	88 d1                	mov    %dl,%cl
  800670:	8b 55 0c             	mov    0xc(%ebp),%edx
  800673:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800677:	8b 45 0c             	mov    0xc(%ebp),%eax
  80067a:	8b 00                	mov    (%eax),%eax
  80067c:	3d ff 00 00 00       	cmp    $0xff,%eax
  800681:	75 30                	jne    8006b3 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800683:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800689:	a0 40 30 80 00       	mov    0x803040,%al
  80068e:	0f b6 c0             	movzbl %al,%eax
  800691:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800694:	8b 09                	mov    (%ecx),%ecx
  800696:	89 cb                	mov    %ecx,%ebx
  800698:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80069b:	83 c1 08             	add    $0x8,%ecx
  80069e:	52                   	push   %edx
  80069f:	50                   	push   %eax
  8006a0:	53                   	push   %ebx
  8006a1:	51                   	push   %ecx
  8006a2:	e8 a0 0f 00 00       	call   801647 <sys_cputs>
  8006a7:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8006aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006ad:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8006b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006b6:	8b 40 04             	mov    0x4(%eax),%eax
  8006b9:	8d 50 01             	lea    0x1(%eax),%edx
  8006bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006bf:	89 50 04             	mov    %edx,0x4(%eax)
}
  8006c2:	90                   	nop
  8006c3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8006c6:	c9                   	leave  
  8006c7:	c3                   	ret    

008006c8 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8006c8:	55                   	push   %ebp
  8006c9:	89 e5                	mov    %esp,%ebp
  8006cb:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8006d1:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8006d8:	00 00 00 
	b.cnt = 0;
  8006db:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8006e2:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8006e5:	ff 75 0c             	pushl  0xc(%ebp)
  8006e8:	ff 75 08             	pushl  0x8(%ebp)
  8006eb:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8006f1:	50                   	push   %eax
  8006f2:	68 57 06 80 00       	push   $0x800657
  8006f7:	e8 5a 02 00 00       	call   800956 <vprintfmt>
  8006fc:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8006ff:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800705:	a0 40 30 80 00       	mov    0x803040,%al
  80070a:	0f b6 c0             	movzbl %al,%eax
  80070d:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800713:	52                   	push   %edx
  800714:	50                   	push   %eax
  800715:	51                   	push   %ecx
  800716:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80071c:	83 c0 08             	add    $0x8,%eax
  80071f:	50                   	push   %eax
  800720:	e8 22 0f 00 00       	call   801647 <sys_cputs>
  800725:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800728:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  80072f:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800735:	c9                   	leave  
  800736:	c3                   	ret    

00800737 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800737:	55                   	push   %ebp
  800738:	89 e5                	mov    %esp,%ebp
  80073a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80073d:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800744:	8d 45 0c             	lea    0xc(%ebp),%eax
  800747:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80074a:	8b 45 08             	mov    0x8(%ebp),%eax
  80074d:	83 ec 08             	sub    $0x8,%esp
  800750:	ff 75 f4             	pushl  -0xc(%ebp)
  800753:	50                   	push   %eax
  800754:	e8 6f ff ff ff       	call   8006c8 <vcprintf>
  800759:	83 c4 10             	add    $0x10,%esp
  80075c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80075f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800762:	c9                   	leave  
  800763:	c3                   	ret    

00800764 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800764:	55                   	push   %ebp
  800765:	89 e5                	mov    %esp,%ebp
  800767:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80076a:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800771:	8b 45 08             	mov    0x8(%ebp),%eax
  800774:	c1 e0 08             	shl    $0x8,%eax
  800777:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  80077c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80077f:	83 c0 04             	add    $0x4,%eax
  800782:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800785:	8b 45 0c             	mov    0xc(%ebp),%eax
  800788:	83 ec 08             	sub    $0x8,%esp
  80078b:	ff 75 f4             	pushl  -0xc(%ebp)
  80078e:	50                   	push   %eax
  80078f:	e8 34 ff ff ff       	call   8006c8 <vcprintf>
  800794:	83 c4 10             	add    $0x10,%esp
  800797:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80079a:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  8007a1:	07 00 00 

	return cnt;
  8007a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007a7:	c9                   	leave  
  8007a8:	c3                   	ret    

008007a9 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8007a9:	55                   	push   %ebp
  8007aa:	89 e5                	mov    %esp,%ebp
  8007ac:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8007af:	e8 d7 0e 00 00       	call   80168b <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8007b4:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007b7:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8007ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8007bd:	83 ec 08             	sub    $0x8,%esp
  8007c0:	ff 75 f4             	pushl  -0xc(%ebp)
  8007c3:	50                   	push   %eax
  8007c4:	e8 ff fe ff ff       	call   8006c8 <vcprintf>
  8007c9:	83 c4 10             	add    $0x10,%esp
  8007cc:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8007cf:	e8 d1 0e 00 00       	call   8016a5 <sys_unlock_cons>
	return cnt;
  8007d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007d7:	c9                   	leave  
  8007d8:	c3                   	ret    

008007d9 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8007d9:	55                   	push   %ebp
  8007da:	89 e5                	mov    %esp,%ebp
  8007dc:	53                   	push   %ebx
  8007dd:	83 ec 14             	sub    $0x14,%esp
  8007e0:	8b 45 10             	mov    0x10(%ebp),%eax
  8007e3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8007e6:	8b 45 14             	mov    0x14(%ebp),%eax
  8007e9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8007ec:	8b 45 18             	mov    0x18(%ebp),%eax
  8007ef:	ba 00 00 00 00       	mov    $0x0,%edx
  8007f4:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8007f7:	77 55                	ja     80084e <printnum+0x75>
  8007f9:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8007fc:	72 05                	jb     800803 <printnum+0x2a>
  8007fe:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800801:	77 4b                	ja     80084e <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800803:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800806:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800809:	8b 45 18             	mov    0x18(%ebp),%eax
  80080c:	ba 00 00 00 00       	mov    $0x0,%edx
  800811:	52                   	push   %edx
  800812:	50                   	push   %eax
  800813:	ff 75 f4             	pushl  -0xc(%ebp)
  800816:	ff 75 f0             	pushl  -0x10(%ebp)
  800819:	e8 32 14 00 00       	call   801c50 <__udivdi3>
  80081e:	83 c4 10             	add    $0x10,%esp
  800821:	83 ec 04             	sub    $0x4,%esp
  800824:	ff 75 20             	pushl  0x20(%ebp)
  800827:	53                   	push   %ebx
  800828:	ff 75 18             	pushl  0x18(%ebp)
  80082b:	52                   	push   %edx
  80082c:	50                   	push   %eax
  80082d:	ff 75 0c             	pushl  0xc(%ebp)
  800830:	ff 75 08             	pushl  0x8(%ebp)
  800833:	e8 a1 ff ff ff       	call   8007d9 <printnum>
  800838:	83 c4 20             	add    $0x20,%esp
  80083b:	eb 1a                	jmp    800857 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80083d:	83 ec 08             	sub    $0x8,%esp
  800840:	ff 75 0c             	pushl  0xc(%ebp)
  800843:	ff 75 20             	pushl  0x20(%ebp)
  800846:	8b 45 08             	mov    0x8(%ebp),%eax
  800849:	ff d0                	call   *%eax
  80084b:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80084e:	ff 4d 1c             	decl   0x1c(%ebp)
  800851:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800855:	7f e6                	jg     80083d <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800857:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80085a:	bb 00 00 00 00       	mov    $0x0,%ebx
  80085f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800862:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800865:	53                   	push   %ebx
  800866:	51                   	push   %ecx
  800867:	52                   	push   %edx
  800868:	50                   	push   %eax
  800869:	e8 f2 14 00 00       	call   801d60 <__umoddi3>
  80086e:	83 c4 10             	add    $0x10,%esp
  800871:	05 d4 25 80 00       	add    $0x8025d4,%eax
  800876:	8a 00                	mov    (%eax),%al
  800878:	0f be c0             	movsbl %al,%eax
  80087b:	83 ec 08             	sub    $0x8,%esp
  80087e:	ff 75 0c             	pushl  0xc(%ebp)
  800881:	50                   	push   %eax
  800882:	8b 45 08             	mov    0x8(%ebp),%eax
  800885:	ff d0                	call   *%eax
  800887:	83 c4 10             	add    $0x10,%esp
}
  80088a:	90                   	nop
  80088b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80088e:	c9                   	leave  
  80088f:	c3                   	ret    

00800890 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800890:	55                   	push   %ebp
  800891:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800893:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800897:	7e 1c                	jle    8008b5 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800899:	8b 45 08             	mov    0x8(%ebp),%eax
  80089c:	8b 00                	mov    (%eax),%eax
  80089e:	8d 50 08             	lea    0x8(%eax),%edx
  8008a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a4:	89 10                	mov    %edx,(%eax)
  8008a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a9:	8b 00                	mov    (%eax),%eax
  8008ab:	83 e8 08             	sub    $0x8,%eax
  8008ae:	8b 50 04             	mov    0x4(%eax),%edx
  8008b1:	8b 00                	mov    (%eax),%eax
  8008b3:	eb 40                	jmp    8008f5 <getuint+0x65>
	else if (lflag)
  8008b5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8008b9:	74 1e                	je     8008d9 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8008bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8008be:	8b 00                	mov    (%eax),%eax
  8008c0:	8d 50 04             	lea    0x4(%eax),%edx
  8008c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c6:	89 10                	mov    %edx,(%eax)
  8008c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cb:	8b 00                	mov    (%eax),%eax
  8008cd:	83 e8 04             	sub    $0x4,%eax
  8008d0:	8b 00                	mov    (%eax),%eax
  8008d2:	ba 00 00 00 00       	mov    $0x0,%edx
  8008d7:	eb 1c                	jmp    8008f5 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8008d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008dc:	8b 00                	mov    (%eax),%eax
  8008de:	8d 50 04             	lea    0x4(%eax),%edx
  8008e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e4:	89 10                	mov    %edx,(%eax)
  8008e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e9:	8b 00                	mov    (%eax),%eax
  8008eb:	83 e8 04             	sub    $0x4,%eax
  8008ee:	8b 00                	mov    (%eax),%eax
  8008f0:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8008f5:	5d                   	pop    %ebp
  8008f6:	c3                   	ret    

008008f7 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8008f7:	55                   	push   %ebp
  8008f8:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8008fa:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8008fe:	7e 1c                	jle    80091c <getint+0x25>
		return va_arg(*ap, long long);
  800900:	8b 45 08             	mov    0x8(%ebp),%eax
  800903:	8b 00                	mov    (%eax),%eax
  800905:	8d 50 08             	lea    0x8(%eax),%edx
  800908:	8b 45 08             	mov    0x8(%ebp),%eax
  80090b:	89 10                	mov    %edx,(%eax)
  80090d:	8b 45 08             	mov    0x8(%ebp),%eax
  800910:	8b 00                	mov    (%eax),%eax
  800912:	83 e8 08             	sub    $0x8,%eax
  800915:	8b 50 04             	mov    0x4(%eax),%edx
  800918:	8b 00                	mov    (%eax),%eax
  80091a:	eb 38                	jmp    800954 <getint+0x5d>
	else if (lflag)
  80091c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800920:	74 1a                	je     80093c <getint+0x45>
		return va_arg(*ap, long);
  800922:	8b 45 08             	mov    0x8(%ebp),%eax
  800925:	8b 00                	mov    (%eax),%eax
  800927:	8d 50 04             	lea    0x4(%eax),%edx
  80092a:	8b 45 08             	mov    0x8(%ebp),%eax
  80092d:	89 10                	mov    %edx,(%eax)
  80092f:	8b 45 08             	mov    0x8(%ebp),%eax
  800932:	8b 00                	mov    (%eax),%eax
  800934:	83 e8 04             	sub    $0x4,%eax
  800937:	8b 00                	mov    (%eax),%eax
  800939:	99                   	cltd   
  80093a:	eb 18                	jmp    800954 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80093c:	8b 45 08             	mov    0x8(%ebp),%eax
  80093f:	8b 00                	mov    (%eax),%eax
  800941:	8d 50 04             	lea    0x4(%eax),%edx
  800944:	8b 45 08             	mov    0x8(%ebp),%eax
  800947:	89 10                	mov    %edx,(%eax)
  800949:	8b 45 08             	mov    0x8(%ebp),%eax
  80094c:	8b 00                	mov    (%eax),%eax
  80094e:	83 e8 04             	sub    $0x4,%eax
  800951:	8b 00                	mov    (%eax),%eax
  800953:	99                   	cltd   
}
  800954:	5d                   	pop    %ebp
  800955:	c3                   	ret    

00800956 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800956:	55                   	push   %ebp
  800957:	89 e5                	mov    %esp,%ebp
  800959:	56                   	push   %esi
  80095a:	53                   	push   %ebx
  80095b:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80095e:	eb 17                	jmp    800977 <vprintfmt+0x21>
			if (ch == '\0')
  800960:	85 db                	test   %ebx,%ebx
  800962:	0f 84 c1 03 00 00    	je     800d29 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800968:	83 ec 08             	sub    $0x8,%esp
  80096b:	ff 75 0c             	pushl  0xc(%ebp)
  80096e:	53                   	push   %ebx
  80096f:	8b 45 08             	mov    0x8(%ebp),%eax
  800972:	ff d0                	call   *%eax
  800974:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800977:	8b 45 10             	mov    0x10(%ebp),%eax
  80097a:	8d 50 01             	lea    0x1(%eax),%edx
  80097d:	89 55 10             	mov    %edx,0x10(%ebp)
  800980:	8a 00                	mov    (%eax),%al
  800982:	0f b6 d8             	movzbl %al,%ebx
  800985:	83 fb 25             	cmp    $0x25,%ebx
  800988:	75 d6                	jne    800960 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80098a:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80098e:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800995:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80099c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8009a3:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8009aa:	8b 45 10             	mov    0x10(%ebp),%eax
  8009ad:	8d 50 01             	lea    0x1(%eax),%edx
  8009b0:	89 55 10             	mov    %edx,0x10(%ebp)
  8009b3:	8a 00                	mov    (%eax),%al
  8009b5:	0f b6 d8             	movzbl %al,%ebx
  8009b8:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8009bb:	83 f8 5b             	cmp    $0x5b,%eax
  8009be:	0f 87 3d 03 00 00    	ja     800d01 <vprintfmt+0x3ab>
  8009c4:	8b 04 85 f8 25 80 00 	mov    0x8025f8(,%eax,4),%eax
  8009cb:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8009cd:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8009d1:	eb d7                	jmp    8009aa <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8009d3:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8009d7:	eb d1                	jmp    8009aa <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8009d9:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8009e0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8009e3:	89 d0                	mov    %edx,%eax
  8009e5:	c1 e0 02             	shl    $0x2,%eax
  8009e8:	01 d0                	add    %edx,%eax
  8009ea:	01 c0                	add    %eax,%eax
  8009ec:	01 d8                	add    %ebx,%eax
  8009ee:	83 e8 30             	sub    $0x30,%eax
  8009f1:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8009f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8009f7:	8a 00                	mov    (%eax),%al
  8009f9:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8009fc:	83 fb 2f             	cmp    $0x2f,%ebx
  8009ff:	7e 3e                	jle    800a3f <vprintfmt+0xe9>
  800a01:	83 fb 39             	cmp    $0x39,%ebx
  800a04:	7f 39                	jg     800a3f <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a06:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800a09:	eb d5                	jmp    8009e0 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800a0b:	8b 45 14             	mov    0x14(%ebp),%eax
  800a0e:	83 c0 04             	add    $0x4,%eax
  800a11:	89 45 14             	mov    %eax,0x14(%ebp)
  800a14:	8b 45 14             	mov    0x14(%ebp),%eax
  800a17:	83 e8 04             	sub    $0x4,%eax
  800a1a:	8b 00                	mov    (%eax),%eax
  800a1c:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800a1f:	eb 1f                	jmp    800a40 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800a21:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a25:	79 83                	jns    8009aa <vprintfmt+0x54>
				width = 0;
  800a27:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800a2e:	e9 77 ff ff ff       	jmp    8009aa <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800a33:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800a3a:	e9 6b ff ff ff       	jmp    8009aa <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800a3f:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800a40:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a44:	0f 89 60 ff ff ff    	jns    8009aa <vprintfmt+0x54>
				width = precision, precision = -1;
  800a4a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a4d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800a50:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800a57:	e9 4e ff ff ff       	jmp    8009aa <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800a5c:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800a5f:	e9 46 ff ff ff       	jmp    8009aa <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800a64:	8b 45 14             	mov    0x14(%ebp),%eax
  800a67:	83 c0 04             	add    $0x4,%eax
  800a6a:	89 45 14             	mov    %eax,0x14(%ebp)
  800a6d:	8b 45 14             	mov    0x14(%ebp),%eax
  800a70:	83 e8 04             	sub    $0x4,%eax
  800a73:	8b 00                	mov    (%eax),%eax
  800a75:	83 ec 08             	sub    $0x8,%esp
  800a78:	ff 75 0c             	pushl  0xc(%ebp)
  800a7b:	50                   	push   %eax
  800a7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a7f:	ff d0                	call   *%eax
  800a81:	83 c4 10             	add    $0x10,%esp
			break;
  800a84:	e9 9b 02 00 00       	jmp    800d24 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800a89:	8b 45 14             	mov    0x14(%ebp),%eax
  800a8c:	83 c0 04             	add    $0x4,%eax
  800a8f:	89 45 14             	mov    %eax,0x14(%ebp)
  800a92:	8b 45 14             	mov    0x14(%ebp),%eax
  800a95:	83 e8 04             	sub    $0x4,%eax
  800a98:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800a9a:	85 db                	test   %ebx,%ebx
  800a9c:	79 02                	jns    800aa0 <vprintfmt+0x14a>
				err = -err;
  800a9e:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800aa0:	83 fb 64             	cmp    $0x64,%ebx
  800aa3:	7f 0b                	jg     800ab0 <vprintfmt+0x15a>
  800aa5:	8b 34 9d 40 24 80 00 	mov    0x802440(,%ebx,4),%esi
  800aac:	85 f6                	test   %esi,%esi
  800aae:	75 19                	jne    800ac9 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800ab0:	53                   	push   %ebx
  800ab1:	68 e5 25 80 00       	push   $0x8025e5
  800ab6:	ff 75 0c             	pushl  0xc(%ebp)
  800ab9:	ff 75 08             	pushl  0x8(%ebp)
  800abc:	e8 70 02 00 00       	call   800d31 <printfmt>
  800ac1:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800ac4:	e9 5b 02 00 00       	jmp    800d24 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ac9:	56                   	push   %esi
  800aca:	68 ee 25 80 00       	push   $0x8025ee
  800acf:	ff 75 0c             	pushl  0xc(%ebp)
  800ad2:	ff 75 08             	pushl  0x8(%ebp)
  800ad5:	e8 57 02 00 00       	call   800d31 <printfmt>
  800ada:	83 c4 10             	add    $0x10,%esp
			break;
  800add:	e9 42 02 00 00       	jmp    800d24 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800ae2:	8b 45 14             	mov    0x14(%ebp),%eax
  800ae5:	83 c0 04             	add    $0x4,%eax
  800ae8:	89 45 14             	mov    %eax,0x14(%ebp)
  800aeb:	8b 45 14             	mov    0x14(%ebp),%eax
  800aee:	83 e8 04             	sub    $0x4,%eax
  800af1:	8b 30                	mov    (%eax),%esi
  800af3:	85 f6                	test   %esi,%esi
  800af5:	75 05                	jne    800afc <vprintfmt+0x1a6>
				p = "(null)";
  800af7:	be f1 25 80 00       	mov    $0x8025f1,%esi
			if (width > 0 && padc != '-')
  800afc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b00:	7e 6d                	jle    800b6f <vprintfmt+0x219>
  800b02:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800b06:	74 67                	je     800b6f <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800b08:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b0b:	83 ec 08             	sub    $0x8,%esp
  800b0e:	50                   	push   %eax
  800b0f:	56                   	push   %esi
  800b10:	e8 1e 03 00 00       	call   800e33 <strnlen>
  800b15:	83 c4 10             	add    $0x10,%esp
  800b18:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800b1b:	eb 16                	jmp    800b33 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800b1d:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800b21:	83 ec 08             	sub    $0x8,%esp
  800b24:	ff 75 0c             	pushl  0xc(%ebp)
  800b27:	50                   	push   %eax
  800b28:	8b 45 08             	mov    0x8(%ebp),%eax
  800b2b:	ff d0                	call   *%eax
  800b2d:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800b30:	ff 4d e4             	decl   -0x1c(%ebp)
  800b33:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b37:	7f e4                	jg     800b1d <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800b39:	eb 34                	jmp    800b6f <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800b3b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800b3f:	74 1c                	je     800b5d <vprintfmt+0x207>
  800b41:	83 fb 1f             	cmp    $0x1f,%ebx
  800b44:	7e 05                	jle    800b4b <vprintfmt+0x1f5>
  800b46:	83 fb 7e             	cmp    $0x7e,%ebx
  800b49:	7e 12                	jle    800b5d <vprintfmt+0x207>
					putch('?', putdat);
  800b4b:	83 ec 08             	sub    $0x8,%esp
  800b4e:	ff 75 0c             	pushl  0xc(%ebp)
  800b51:	6a 3f                	push   $0x3f
  800b53:	8b 45 08             	mov    0x8(%ebp),%eax
  800b56:	ff d0                	call   *%eax
  800b58:	83 c4 10             	add    $0x10,%esp
  800b5b:	eb 0f                	jmp    800b6c <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800b5d:	83 ec 08             	sub    $0x8,%esp
  800b60:	ff 75 0c             	pushl  0xc(%ebp)
  800b63:	53                   	push   %ebx
  800b64:	8b 45 08             	mov    0x8(%ebp),%eax
  800b67:	ff d0                	call   *%eax
  800b69:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800b6c:	ff 4d e4             	decl   -0x1c(%ebp)
  800b6f:	89 f0                	mov    %esi,%eax
  800b71:	8d 70 01             	lea    0x1(%eax),%esi
  800b74:	8a 00                	mov    (%eax),%al
  800b76:	0f be d8             	movsbl %al,%ebx
  800b79:	85 db                	test   %ebx,%ebx
  800b7b:	74 24                	je     800ba1 <vprintfmt+0x24b>
  800b7d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b81:	78 b8                	js     800b3b <vprintfmt+0x1e5>
  800b83:	ff 4d e0             	decl   -0x20(%ebp)
  800b86:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b8a:	79 af                	jns    800b3b <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b8c:	eb 13                	jmp    800ba1 <vprintfmt+0x24b>
				putch(' ', putdat);
  800b8e:	83 ec 08             	sub    $0x8,%esp
  800b91:	ff 75 0c             	pushl  0xc(%ebp)
  800b94:	6a 20                	push   $0x20
  800b96:	8b 45 08             	mov    0x8(%ebp),%eax
  800b99:	ff d0                	call   *%eax
  800b9b:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b9e:	ff 4d e4             	decl   -0x1c(%ebp)
  800ba1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ba5:	7f e7                	jg     800b8e <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800ba7:	e9 78 01 00 00       	jmp    800d24 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800bac:	83 ec 08             	sub    $0x8,%esp
  800baf:	ff 75 e8             	pushl  -0x18(%ebp)
  800bb2:	8d 45 14             	lea    0x14(%ebp),%eax
  800bb5:	50                   	push   %eax
  800bb6:	e8 3c fd ff ff       	call   8008f7 <getint>
  800bbb:	83 c4 10             	add    $0x10,%esp
  800bbe:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bc1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800bc4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800bc7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800bca:	85 d2                	test   %edx,%edx
  800bcc:	79 23                	jns    800bf1 <vprintfmt+0x29b>
				putch('-', putdat);
  800bce:	83 ec 08             	sub    $0x8,%esp
  800bd1:	ff 75 0c             	pushl  0xc(%ebp)
  800bd4:	6a 2d                	push   $0x2d
  800bd6:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd9:	ff d0                	call   *%eax
  800bdb:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800bde:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800be1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800be4:	f7 d8                	neg    %eax
  800be6:	83 d2 00             	adc    $0x0,%edx
  800be9:	f7 da                	neg    %edx
  800beb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bee:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800bf1:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800bf8:	e9 bc 00 00 00       	jmp    800cb9 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800bfd:	83 ec 08             	sub    $0x8,%esp
  800c00:	ff 75 e8             	pushl  -0x18(%ebp)
  800c03:	8d 45 14             	lea    0x14(%ebp),%eax
  800c06:	50                   	push   %eax
  800c07:	e8 84 fc ff ff       	call   800890 <getuint>
  800c0c:	83 c4 10             	add    $0x10,%esp
  800c0f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c12:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800c15:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c1c:	e9 98 00 00 00       	jmp    800cb9 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800c21:	83 ec 08             	sub    $0x8,%esp
  800c24:	ff 75 0c             	pushl  0xc(%ebp)
  800c27:	6a 58                	push   $0x58
  800c29:	8b 45 08             	mov    0x8(%ebp),%eax
  800c2c:	ff d0                	call   *%eax
  800c2e:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c31:	83 ec 08             	sub    $0x8,%esp
  800c34:	ff 75 0c             	pushl  0xc(%ebp)
  800c37:	6a 58                	push   $0x58
  800c39:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3c:	ff d0                	call   *%eax
  800c3e:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c41:	83 ec 08             	sub    $0x8,%esp
  800c44:	ff 75 0c             	pushl  0xc(%ebp)
  800c47:	6a 58                	push   $0x58
  800c49:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4c:	ff d0                	call   *%eax
  800c4e:	83 c4 10             	add    $0x10,%esp
			break;
  800c51:	e9 ce 00 00 00       	jmp    800d24 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800c56:	83 ec 08             	sub    $0x8,%esp
  800c59:	ff 75 0c             	pushl  0xc(%ebp)
  800c5c:	6a 30                	push   $0x30
  800c5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c61:	ff d0                	call   *%eax
  800c63:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800c66:	83 ec 08             	sub    $0x8,%esp
  800c69:	ff 75 0c             	pushl  0xc(%ebp)
  800c6c:	6a 78                	push   $0x78
  800c6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c71:	ff d0                	call   *%eax
  800c73:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800c76:	8b 45 14             	mov    0x14(%ebp),%eax
  800c79:	83 c0 04             	add    $0x4,%eax
  800c7c:	89 45 14             	mov    %eax,0x14(%ebp)
  800c7f:	8b 45 14             	mov    0x14(%ebp),%eax
  800c82:	83 e8 04             	sub    $0x4,%eax
  800c85:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800c87:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c8a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800c91:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800c98:	eb 1f                	jmp    800cb9 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800c9a:	83 ec 08             	sub    $0x8,%esp
  800c9d:	ff 75 e8             	pushl  -0x18(%ebp)
  800ca0:	8d 45 14             	lea    0x14(%ebp),%eax
  800ca3:	50                   	push   %eax
  800ca4:	e8 e7 fb ff ff       	call   800890 <getuint>
  800ca9:	83 c4 10             	add    $0x10,%esp
  800cac:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800caf:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800cb2:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800cb9:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800cbd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800cc0:	83 ec 04             	sub    $0x4,%esp
  800cc3:	52                   	push   %edx
  800cc4:	ff 75 e4             	pushl  -0x1c(%ebp)
  800cc7:	50                   	push   %eax
  800cc8:	ff 75 f4             	pushl  -0xc(%ebp)
  800ccb:	ff 75 f0             	pushl  -0x10(%ebp)
  800cce:	ff 75 0c             	pushl  0xc(%ebp)
  800cd1:	ff 75 08             	pushl  0x8(%ebp)
  800cd4:	e8 00 fb ff ff       	call   8007d9 <printnum>
  800cd9:	83 c4 20             	add    $0x20,%esp
			break;
  800cdc:	eb 46                	jmp    800d24 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800cde:	83 ec 08             	sub    $0x8,%esp
  800ce1:	ff 75 0c             	pushl  0xc(%ebp)
  800ce4:	53                   	push   %ebx
  800ce5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce8:	ff d0                	call   *%eax
  800cea:	83 c4 10             	add    $0x10,%esp
			break;
  800ced:	eb 35                	jmp    800d24 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800cef:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800cf6:	eb 2c                	jmp    800d24 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800cf8:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800cff:	eb 23                	jmp    800d24 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800d01:	83 ec 08             	sub    $0x8,%esp
  800d04:	ff 75 0c             	pushl  0xc(%ebp)
  800d07:	6a 25                	push   $0x25
  800d09:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0c:	ff d0                	call   *%eax
  800d0e:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800d11:	ff 4d 10             	decl   0x10(%ebp)
  800d14:	eb 03                	jmp    800d19 <vprintfmt+0x3c3>
  800d16:	ff 4d 10             	decl   0x10(%ebp)
  800d19:	8b 45 10             	mov    0x10(%ebp),%eax
  800d1c:	48                   	dec    %eax
  800d1d:	8a 00                	mov    (%eax),%al
  800d1f:	3c 25                	cmp    $0x25,%al
  800d21:	75 f3                	jne    800d16 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800d23:	90                   	nop
		}
	}
  800d24:	e9 35 fc ff ff       	jmp    80095e <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800d29:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800d2a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800d2d:	5b                   	pop    %ebx
  800d2e:	5e                   	pop    %esi
  800d2f:	5d                   	pop    %ebp
  800d30:	c3                   	ret    

00800d31 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800d31:	55                   	push   %ebp
  800d32:	89 e5                	mov    %esp,%ebp
  800d34:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800d37:	8d 45 10             	lea    0x10(%ebp),%eax
  800d3a:	83 c0 04             	add    $0x4,%eax
  800d3d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800d40:	8b 45 10             	mov    0x10(%ebp),%eax
  800d43:	ff 75 f4             	pushl  -0xc(%ebp)
  800d46:	50                   	push   %eax
  800d47:	ff 75 0c             	pushl  0xc(%ebp)
  800d4a:	ff 75 08             	pushl  0x8(%ebp)
  800d4d:	e8 04 fc ff ff       	call   800956 <vprintfmt>
  800d52:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800d55:	90                   	nop
  800d56:	c9                   	leave  
  800d57:	c3                   	ret    

00800d58 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800d58:	55                   	push   %ebp
  800d59:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800d5b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d5e:	8b 40 08             	mov    0x8(%eax),%eax
  800d61:	8d 50 01             	lea    0x1(%eax),%edx
  800d64:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d67:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800d6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d6d:	8b 10                	mov    (%eax),%edx
  800d6f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d72:	8b 40 04             	mov    0x4(%eax),%eax
  800d75:	39 c2                	cmp    %eax,%edx
  800d77:	73 12                	jae    800d8b <sprintputch+0x33>
		*b->buf++ = ch;
  800d79:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d7c:	8b 00                	mov    (%eax),%eax
  800d7e:	8d 48 01             	lea    0x1(%eax),%ecx
  800d81:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d84:	89 0a                	mov    %ecx,(%edx)
  800d86:	8b 55 08             	mov    0x8(%ebp),%edx
  800d89:	88 10                	mov    %dl,(%eax)
}
  800d8b:	90                   	nop
  800d8c:	5d                   	pop    %ebp
  800d8d:	c3                   	ret    

00800d8e <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800d8e:	55                   	push   %ebp
  800d8f:	89 e5                	mov    %esp,%ebp
  800d91:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800d94:	8b 45 08             	mov    0x8(%ebp),%eax
  800d97:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800d9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d9d:	8d 50 ff             	lea    -0x1(%eax),%edx
  800da0:	8b 45 08             	mov    0x8(%ebp),%eax
  800da3:	01 d0                	add    %edx,%eax
  800da5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800da8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800daf:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800db3:	74 06                	je     800dbb <vsnprintf+0x2d>
  800db5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800db9:	7f 07                	jg     800dc2 <vsnprintf+0x34>
		return -E_INVAL;
  800dbb:	b8 03 00 00 00       	mov    $0x3,%eax
  800dc0:	eb 20                	jmp    800de2 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800dc2:	ff 75 14             	pushl  0x14(%ebp)
  800dc5:	ff 75 10             	pushl  0x10(%ebp)
  800dc8:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800dcb:	50                   	push   %eax
  800dcc:	68 58 0d 80 00       	push   $0x800d58
  800dd1:	e8 80 fb ff ff       	call   800956 <vprintfmt>
  800dd6:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800dd9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ddc:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ddf:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800de2:	c9                   	leave  
  800de3:	c3                   	ret    

00800de4 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800de4:	55                   	push   %ebp
  800de5:	89 e5                	mov    %esp,%ebp
  800de7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800dea:	8d 45 10             	lea    0x10(%ebp),%eax
  800ded:	83 c0 04             	add    $0x4,%eax
  800df0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800df3:	8b 45 10             	mov    0x10(%ebp),%eax
  800df6:	ff 75 f4             	pushl  -0xc(%ebp)
  800df9:	50                   	push   %eax
  800dfa:	ff 75 0c             	pushl  0xc(%ebp)
  800dfd:	ff 75 08             	pushl  0x8(%ebp)
  800e00:	e8 89 ff ff ff       	call   800d8e <vsnprintf>
  800e05:	83 c4 10             	add    $0x10,%esp
  800e08:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800e0b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e0e:	c9                   	leave  
  800e0f:	c3                   	ret    

00800e10 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800e10:	55                   	push   %ebp
  800e11:	89 e5                	mov    %esp,%ebp
  800e13:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800e16:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e1d:	eb 06                	jmp    800e25 <strlen+0x15>
		n++;
  800e1f:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800e22:	ff 45 08             	incl   0x8(%ebp)
  800e25:	8b 45 08             	mov    0x8(%ebp),%eax
  800e28:	8a 00                	mov    (%eax),%al
  800e2a:	84 c0                	test   %al,%al
  800e2c:	75 f1                	jne    800e1f <strlen+0xf>
		n++;
	return n;
  800e2e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e31:	c9                   	leave  
  800e32:	c3                   	ret    

00800e33 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800e33:	55                   	push   %ebp
  800e34:	89 e5                	mov    %esp,%ebp
  800e36:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e39:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e40:	eb 09                	jmp    800e4b <strnlen+0x18>
		n++;
  800e42:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e45:	ff 45 08             	incl   0x8(%ebp)
  800e48:	ff 4d 0c             	decl   0xc(%ebp)
  800e4b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e4f:	74 09                	je     800e5a <strnlen+0x27>
  800e51:	8b 45 08             	mov    0x8(%ebp),%eax
  800e54:	8a 00                	mov    (%eax),%al
  800e56:	84 c0                	test   %al,%al
  800e58:	75 e8                	jne    800e42 <strnlen+0xf>
		n++;
	return n;
  800e5a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e5d:	c9                   	leave  
  800e5e:	c3                   	ret    

00800e5f <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800e5f:	55                   	push   %ebp
  800e60:	89 e5                	mov    %esp,%ebp
  800e62:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800e65:	8b 45 08             	mov    0x8(%ebp),%eax
  800e68:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800e6b:	90                   	nop
  800e6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6f:	8d 50 01             	lea    0x1(%eax),%edx
  800e72:	89 55 08             	mov    %edx,0x8(%ebp)
  800e75:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e78:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e7b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e7e:	8a 12                	mov    (%edx),%dl
  800e80:	88 10                	mov    %dl,(%eax)
  800e82:	8a 00                	mov    (%eax),%al
  800e84:	84 c0                	test   %al,%al
  800e86:	75 e4                	jne    800e6c <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e88:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e8b:	c9                   	leave  
  800e8c:	c3                   	ret    

00800e8d <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e8d:	55                   	push   %ebp
  800e8e:	89 e5                	mov    %esp,%ebp
  800e90:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e93:	8b 45 08             	mov    0x8(%ebp),%eax
  800e96:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e99:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ea0:	eb 1f                	jmp    800ec1 <strncpy+0x34>
		*dst++ = *src;
  800ea2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea5:	8d 50 01             	lea    0x1(%eax),%edx
  800ea8:	89 55 08             	mov    %edx,0x8(%ebp)
  800eab:	8b 55 0c             	mov    0xc(%ebp),%edx
  800eae:	8a 12                	mov    (%edx),%dl
  800eb0:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800eb2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb5:	8a 00                	mov    (%eax),%al
  800eb7:	84 c0                	test   %al,%al
  800eb9:	74 03                	je     800ebe <strncpy+0x31>
			src++;
  800ebb:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800ebe:	ff 45 fc             	incl   -0x4(%ebp)
  800ec1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ec4:	3b 45 10             	cmp    0x10(%ebp),%eax
  800ec7:	72 d9                	jb     800ea2 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800ec9:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800ecc:	c9                   	leave  
  800ecd:	c3                   	ret    

00800ece <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800ece:	55                   	push   %ebp
  800ecf:	89 e5                	mov    %esp,%ebp
  800ed1:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800ed4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800eda:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ede:	74 30                	je     800f10 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800ee0:	eb 16                	jmp    800ef8 <strlcpy+0x2a>
			*dst++ = *src++;
  800ee2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee5:	8d 50 01             	lea    0x1(%eax),%edx
  800ee8:	89 55 08             	mov    %edx,0x8(%ebp)
  800eeb:	8b 55 0c             	mov    0xc(%ebp),%edx
  800eee:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ef1:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ef4:	8a 12                	mov    (%edx),%dl
  800ef6:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800ef8:	ff 4d 10             	decl   0x10(%ebp)
  800efb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800eff:	74 09                	je     800f0a <strlcpy+0x3c>
  800f01:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f04:	8a 00                	mov    (%eax),%al
  800f06:	84 c0                	test   %al,%al
  800f08:	75 d8                	jne    800ee2 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800f0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0d:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800f10:	8b 55 08             	mov    0x8(%ebp),%edx
  800f13:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f16:	29 c2                	sub    %eax,%edx
  800f18:	89 d0                	mov    %edx,%eax
}
  800f1a:	c9                   	leave  
  800f1b:	c3                   	ret    

00800f1c <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800f1c:	55                   	push   %ebp
  800f1d:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800f1f:	eb 06                	jmp    800f27 <strcmp+0xb>
		p++, q++;
  800f21:	ff 45 08             	incl   0x8(%ebp)
  800f24:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800f27:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2a:	8a 00                	mov    (%eax),%al
  800f2c:	84 c0                	test   %al,%al
  800f2e:	74 0e                	je     800f3e <strcmp+0x22>
  800f30:	8b 45 08             	mov    0x8(%ebp),%eax
  800f33:	8a 10                	mov    (%eax),%dl
  800f35:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f38:	8a 00                	mov    (%eax),%al
  800f3a:	38 c2                	cmp    %al,%dl
  800f3c:	74 e3                	je     800f21 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800f3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f41:	8a 00                	mov    (%eax),%al
  800f43:	0f b6 d0             	movzbl %al,%edx
  800f46:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f49:	8a 00                	mov    (%eax),%al
  800f4b:	0f b6 c0             	movzbl %al,%eax
  800f4e:	29 c2                	sub    %eax,%edx
  800f50:	89 d0                	mov    %edx,%eax
}
  800f52:	5d                   	pop    %ebp
  800f53:	c3                   	ret    

00800f54 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800f54:	55                   	push   %ebp
  800f55:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800f57:	eb 09                	jmp    800f62 <strncmp+0xe>
		n--, p++, q++;
  800f59:	ff 4d 10             	decl   0x10(%ebp)
  800f5c:	ff 45 08             	incl   0x8(%ebp)
  800f5f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800f62:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f66:	74 17                	je     800f7f <strncmp+0x2b>
  800f68:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6b:	8a 00                	mov    (%eax),%al
  800f6d:	84 c0                	test   %al,%al
  800f6f:	74 0e                	je     800f7f <strncmp+0x2b>
  800f71:	8b 45 08             	mov    0x8(%ebp),%eax
  800f74:	8a 10                	mov    (%eax),%dl
  800f76:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f79:	8a 00                	mov    (%eax),%al
  800f7b:	38 c2                	cmp    %al,%dl
  800f7d:	74 da                	je     800f59 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f7f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f83:	75 07                	jne    800f8c <strncmp+0x38>
		return 0;
  800f85:	b8 00 00 00 00       	mov    $0x0,%eax
  800f8a:	eb 14                	jmp    800fa0 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8f:	8a 00                	mov    (%eax),%al
  800f91:	0f b6 d0             	movzbl %al,%edx
  800f94:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f97:	8a 00                	mov    (%eax),%al
  800f99:	0f b6 c0             	movzbl %al,%eax
  800f9c:	29 c2                	sub    %eax,%edx
  800f9e:	89 d0                	mov    %edx,%eax
}
  800fa0:	5d                   	pop    %ebp
  800fa1:	c3                   	ret    

00800fa2 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800fa2:	55                   	push   %ebp
  800fa3:	89 e5                	mov    %esp,%ebp
  800fa5:	83 ec 04             	sub    $0x4,%esp
  800fa8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fab:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800fae:	eb 12                	jmp    800fc2 <strchr+0x20>
		if (*s == c)
  800fb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb3:	8a 00                	mov    (%eax),%al
  800fb5:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800fb8:	75 05                	jne    800fbf <strchr+0x1d>
			return (char *) s;
  800fba:	8b 45 08             	mov    0x8(%ebp),%eax
  800fbd:	eb 11                	jmp    800fd0 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800fbf:	ff 45 08             	incl   0x8(%ebp)
  800fc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc5:	8a 00                	mov    (%eax),%al
  800fc7:	84 c0                	test   %al,%al
  800fc9:	75 e5                	jne    800fb0 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800fcb:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800fd0:	c9                   	leave  
  800fd1:	c3                   	ret    

00800fd2 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800fd2:	55                   	push   %ebp
  800fd3:	89 e5                	mov    %esp,%ebp
  800fd5:	83 ec 04             	sub    $0x4,%esp
  800fd8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fdb:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800fde:	eb 0d                	jmp    800fed <strfind+0x1b>
		if (*s == c)
  800fe0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe3:	8a 00                	mov    (%eax),%al
  800fe5:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800fe8:	74 0e                	je     800ff8 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800fea:	ff 45 08             	incl   0x8(%ebp)
  800fed:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff0:	8a 00                	mov    (%eax),%al
  800ff2:	84 c0                	test   %al,%al
  800ff4:	75 ea                	jne    800fe0 <strfind+0xe>
  800ff6:	eb 01                	jmp    800ff9 <strfind+0x27>
		if (*s == c)
			break;
  800ff8:	90                   	nop
	return (char *) s;
  800ff9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ffc:	c9                   	leave  
  800ffd:	c3                   	ret    

00800ffe <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800ffe:	55                   	push   %ebp
  800fff:	89 e5                	mov    %esp,%ebp
  801001:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801004:	8b 45 08             	mov    0x8(%ebp),%eax
  801007:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80100a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80100e:	76 63                	jbe    801073 <memset+0x75>
		uint64 data_block = c;
  801010:	8b 45 0c             	mov    0xc(%ebp),%eax
  801013:	99                   	cltd   
  801014:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801017:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80101a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80101d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801020:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801024:	c1 e0 08             	shl    $0x8,%eax
  801027:	09 45 f0             	or     %eax,-0x10(%ebp)
  80102a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80102d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801030:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801033:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801037:	c1 e0 10             	shl    $0x10,%eax
  80103a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80103d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801040:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801043:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801046:	89 c2                	mov    %eax,%edx
  801048:	b8 00 00 00 00       	mov    $0x0,%eax
  80104d:	09 45 f0             	or     %eax,-0x10(%ebp)
  801050:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801053:	eb 18                	jmp    80106d <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801055:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801058:	8d 41 08             	lea    0x8(%ecx),%eax
  80105b:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80105e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801061:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801064:	89 01                	mov    %eax,(%ecx)
  801066:	89 51 04             	mov    %edx,0x4(%ecx)
  801069:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80106d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801071:	77 e2                	ja     801055 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801073:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801077:	74 23                	je     80109c <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801079:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80107c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80107f:	eb 0e                	jmp    80108f <memset+0x91>
			*p8++ = (uint8)c;
  801081:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801084:	8d 50 01             	lea    0x1(%eax),%edx
  801087:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80108a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80108d:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80108f:	8b 45 10             	mov    0x10(%ebp),%eax
  801092:	8d 50 ff             	lea    -0x1(%eax),%edx
  801095:	89 55 10             	mov    %edx,0x10(%ebp)
  801098:	85 c0                	test   %eax,%eax
  80109a:	75 e5                	jne    801081 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80109c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80109f:	c9                   	leave  
  8010a0:	c3                   	ret    

008010a1 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8010a1:	55                   	push   %ebp
  8010a2:	89 e5                	mov    %esp,%ebp
  8010a4:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8010a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010aa:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8010ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8010b3:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010b7:	76 24                	jbe    8010dd <memcpy+0x3c>
		while(n >= 8){
  8010b9:	eb 1c                	jmp    8010d7 <memcpy+0x36>
			*d64 = *s64;
  8010bb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010be:	8b 50 04             	mov    0x4(%eax),%edx
  8010c1:	8b 00                	mov    (%eax),%eax
  8010c3:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8010c6:	89 01                	mov    %eax,(%ecx)
  8010c8:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8010cb:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8010cf:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8010d3:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8010d7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010db:	77 de                	ja     8010bb <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8010dd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010e1:	74 31                	je     801114 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8010e3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010e6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8010e9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ec:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8010ef:	eb 16                	jmp    801107 <memcpy+0x66>
			*d8++ = *s8++;
  8010f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010f4:	8d 50 01             	lea    0x1(%eax),%edx
  8010f7:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8010fa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010fd:	8d 4a 01             	lea    0x1(%edx),%ecx
  801100:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801103:	8a 12                	mov    (%edx),%dl
  801105:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801107:	8b 45 10             	mov    0x10(%ebp),%eax
  80110a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80110d:	89 55 10             	mov    %edx,0x10(%ebp)
  801110:	85 c0                	test   %eax,%eax
  801112:	75 dd                	jne    8010f1 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801114:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801117:	c9                   	leave  
  801118:	c3                   	ret    

00801119 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801119:	55                   	push   %ebp
  80111a:	89 e5                	mov    %esp,%ebp
  80111c:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80111f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801122:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801125:	8b 45 08             	mov    0x8(%ebp),%eax
  801128:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80112b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80112e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801131:	73 50                	jae    801183 <memmove+0x6a>
  801133:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801136:	8b 45 10             	mov    0x10(%ebp),%eax
  801139:	01 d0                	add    %edx,%eax
  80113b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80113e:	76 43                	jbe    801183 <memmove+0x6a>
		s += n;
  801140:	8b 45 10             	mov    0x10(%ebp),%eax
  801143:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801146:	8b 45 10             	mov    0x10(%ebp),%eax
  801149:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80114c:	eb 10                	jmp    80115e <memmove+0x45>
			*--d = *--s;
  80114e:	ff 4d f8             	decl   -0x8(%ebp)
  801151:	ff 4d fc             	decl   -0x4(%ebp)
  801154:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801157:	8a 10                	mov    (%eax),%dl
  801159:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80115c:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80115e:	8b 45 10             	mov    0x10(%ebp),%eax
  801161:	8d 50 ff             	lea    -0x1(%eax),%edx
  801164:	89 55 10             	mov    %edx,0x10(%ebp)
  801167:	85 c0                	test   %eax,%eax
  801169:	75 e3                	jne    80114e <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80116b:	eb 23                	jmp    801190 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80116d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801170:	8d 50 01             	lea    0x1(%eax),%edx
  801173:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801176:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801179:	8d 4a 01             	lea    0x1(%edx),%ecx
  80117c:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80117f:	8a 12                	mov    (%edx),%dl
  801181:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801183:	8b 45 10             	mov    0x10(%ebp),%eax
  801186:	8d 50 ff             	lea    -0x1(%eax),%edx
  801189:	89 55 10             	mov    %edx,0x10(%ebp)
  80118c:	85 c0                	test   %eax,%eax
  80118e:	75 dd                	jne    80116d <memmove+0x54>
			*d++ = *s++;

	return dst;
  801190:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801193:	c9                   	leave  
  801194:	c3                   	ret    

00801195 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801195:	55                   	push   %ebp
  801196:	89 e5                	mov    %esp,%ebp
  801198:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80119b:	8b 45 08             	mov    0x8(%ebp),%eax
  80119e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8011a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a4:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8011a7:	eb 2a                	jmp    8011d3 <memcmp+0x3e>
		if (*s1 != *s2)
  8011a9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011ac:	8a 10                	mov    (%eax),%dl
  8011ae:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011b1:	8a 00                	mov    (%eax),%al
  8011b3:	38 c2                	cmp    %al,%dl
  8011b5:	74 16                	je     8011cd <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8011b7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011ba:	8a 00                	mov    (%eax),%al
  8011bc:	0f b6 d0             	movzbl %al,%edx
  8011bf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011c2:	8a 00                	mov    (%eax),%al
  8011c4:	0f b6 c0             	movzbl %al,%eax
  8011c7:	29 c2                	sub    %eax,%edx
  8011c9:	89 d0                	mov    %edx,%eax
  8011cb:	eb 18                	jmp    8011e5 <memcmp+0x50>
		s1++, s2++;
  8011cd:	ff 45 fc             	incl   -0x4(%ebp)
  8011d0:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8011d3:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011d9:	89 55 10             	mov    %edx,0x10(%ebp)
  8011dc:	85 c0                	test   %eax,%eax
  8011de:	75 c9                	jne    8011a9 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8011e0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8011e5:	c9                   	leave  
  8011e6:	c3                   	ret    

008011e7 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8011e7:	55                   	push   %ebp
  8011e8:	89 e5                	mov    %esp,%ebp
  8011ea:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8011ed:	8b 55 08             	mov    0x8(%ebp),%edx
  8011f0:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f3:	01 d0                	add    %edx,%eax
  8011f5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8011f8:	eb 15                	jmp    80120f <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8011fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fd:	8a 00                	mov    (%eax),%al
  8011ff:	0f b6 d0             	movzbl %al,%edx
  801202:	8b 45 0c             	mov    0xc(%ebp),%eax
  801205:	0f b6 c0             	movzbl %al,%eax
  801208:	39 c2                	cmp    %eax,%edx
  80120a:	74 0d                	je     801219 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80120c:	ff 45 08             	incl   0x8(%ebp)
  80120f:	8b 45 08             	mov    0x8(%ebp),%eax
  801212:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801215:	72 e3                	jb     8011fa <memfind+0x13>
  801217:	eb 01                	jmp    80121a <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801219:	90                   	nop
	return (void *) s;
  80121a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80121d:	c9                   	leave  
  80121e:	c3                   	ret    

0080121f <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80121f:	55                   	push   %ebp
  801220:	89 e5                	mov    %esp,%ebp
  801222:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801225:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80122c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801233:	eb 03                	jmp    801238 <strtol+0x19>
		s++;
  801235:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801238:	8b 45 08             	mov    0x8(%ebp),%eax
  80123b:	8a 00                	mov    (%eax),%al
  80123d:	3c 20                	cmp    $0x20,%al
  80123f:	74 f4                	je     801235 <strtol+0x16>
  801241:	8b 45 08             	mov    0x8(%ebp),%eax
  801244:	8a 00                	mov    (%eax),%al
  801246:	3c 09                	cmp    $0x9,%al
  801248:	74 eb                	je     801235 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80124a:	8b 45 08             	mov    0x8(%ebp),%eax
  80124d:	8a 00                	mov    (%eax),%al
  80124f:	3c 2b                	cmp    $0x2b,%al
  801251:	75 05                	jne    801258 <strtol+0x39>
		s++;
  801253:	ff 45 08             	incl   0x8(%ebp)
  801256:	eb 13                	jmp    80126b <strtol+0x4c>
	else if (*s == '-')
  801258:	8b 45 08             	mov    0x8(%ebp),%eax
  80125b:	8a 00                	mov    (%eax),%al
  80125d:	3c 2d                	cmp    $0x2d,%al
  80125f:	75 0a                	jne    80126b <strtol+0x4c>
		s++, neg = 1;
  801261:	ff 45 08             	incl   0x8(%ebp)
  801264:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80126b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80126f:	74 06                	je     801277 <strtol+0x58>
  801271:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801275:	75 20                	jne    801297 <strtol+0x78>
  801277:	8b 45 08             	mov    0x8(%ebp),%eax
  80127a:	8a 00                	mov    (%eax),%al
  80127c:	3c 30                	cmp    $0x30,%al
  80127e:	75 17                	jne    801297 <strtol+0x78>
  801280:	8b 45 08             	mov    0x8(%ebp),%eax
  801283:	40                   	inc    %eax
  801284:	8a 00                	mov    (%eax),%al
  801286:	3c 78                	cmp    $0x78,%al
  801288:	75 0d                	jne    801297 <strtol+0x78>
		s += 2, base = 16;
  80128a:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80128e:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801295:	eb 28                	jmp    8012bf <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801297:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80129b:	75 15                	jne    8012b2 <strtol+0x93>
  80129d:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a0:	8a 00                	mov    (%eax),%al
  8012a2:	3c 30                	cmp    $0x30,%al
  8012a4:	75 0c                	jne    8012b2 <strtol+0x93>
		s++, base = 8;
  8012a6:	ff 45 08             	incl   0x8(%ebp)
  8012a9:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8012b0:	eb 0d                	jmp    8012bf <strtol+0xa0>
	else if (base == 0)
  8012b2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012b6:	75 07                	jne    8012bf <strtol+0xa0>
		base = 10;
  8012b8:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8012bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c2:	8a 00                	mov    (%eax),%al
  8012c4:	3c 2f                	cmp    $0x2f,%al
  8012c6:	7e 19                	jle    8012e1 <strtol+0xc2>
  8012c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cb:	8a 00                	mov    (%eax),%al
  8012cd:	3c 39                	cmp    $0x39,%al
  8012cf:	7f 10                	jg     8012e1 <strtol+0xc2>
			dig = *s - '0';
  8012d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d4:	8a 00                	mov    (%eax),%al
  8012d6:	0f be c0             	movsbl %al,%eax
  8012d9:	83 e8 30             	sub    $0x30,%eax
  8012dc:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012df:	eb 42                	jmp    801323 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8012e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e4:	8a 00                	mov    (%eax),%al
  8012e6:	3c 60                	cmp    $0x60,%al
  8012e8:	7e 19                	jle    801303 <strtol+0xe4>
  8012ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ed:	8a 00                	mov    (%eax),%al
  8012ef:	3c 7a                	cmp    $0x7a,%al
  8012f1:	7f 10                	jg     801303 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8012f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f6:	8a 00                	mov    (%eax),%al
  8012f8:	0f be c0             	movsbl %al,%eax
  8012fb:	83 e8 57             	sub    $0x57,%eax
  8012fe:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801301:	eb 20                	jmp    801323 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801303:	8b 45 08             	mov    0x8(%ebp),%eax
  801306:	8a 00                	mov    (%eax),%al
  801308:	3c 40                	cmp    $0x40,%al
  80130a:	7e 39                	jle    801345 <strtol+0x126>
  80130c:	8b 45 08             	mov    0x8(%ebp),%eax
  80130f:	8a 00                	mov    (%eax),%al
  801311:	3c 5a                	cmp    $0x5a,%al
  801313:	7f 30                	jg     801345 <strtol+0x126>
			dig = *s - 'A' + 10;
  801315:	8b 45 08             	mov    0x8(%ebp),%eax
  801318:	8a 00                	mov    (%eax),%al
  80131a:	0f be c0             	movsbl %al,%eax
  80131d:	83 e8 37             	sub    $0x37,%eax
  801320:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801323:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801326:	3b 45 10             	cmp    0x10(%ebp),%eax
  801329:	7d 19                	jge    801344 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80132b:	ff 45 08             	incl   0x8(%ebp)
  80132e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801331:	0f af 45 10          	imul   0x10(%ebp),%eax
  801335:	89 c2                	mov    %eax,%edx
  801337:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80133a:	01 d0                	add    %edx,%eax
  80133c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80133f:	e9 7b ff ff ff       	jmp    8012bf <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801344:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801345:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801349:	74 08                	je     801353 <strtol+0x134>
		*endptr = (char *) s;
  80134b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80134e:	8b 55 08             	mov    0x8(%ebp),%edx
  801351:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801353:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801357:	74 07                	je     801360 <strtol+0x141>
  801359:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80135c:	f7 d8                	neg    %eax
  80135e:	eb 03                	jmp    801363 <strtol+0x144>
  801360:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801363:	c9                   	leave  
  801364:	c3                   	ret    

00801365 <ltostr>:

void
ltostr(long value, char *str)
{
  801365:	55                   	push   %ebp
  801366:	89 e5                	mov    %esp,%ebp
  801368:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80136b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801372:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801379:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80137d:	79 13                	jns    801392 <ltostr+0x2d>
	{
		neg = 1;
  80137f:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801386:	8b 45 0c             	mov    0xc(%ebp),%eax
  801389:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80138c:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80138f:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801392:	8b 45 08             	mov    0x8(%ebp),%eax
  801395:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80139a:	99                   	cltd   
  80139b:	f7 f9                	idiv   %ecx
  80139d:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8013a0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013a3:	8d 50 01             	lea    0x1(%eax),%edx
  8013a6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8013a9:	89 c2                	mov    %eax,%edx
  8013ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ae:	01 d0                	add    %edx,%eax
  8013b0:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8013b3:	83 c2 30             	add    $0x30,%edx
  8013b6:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8013b8:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8013bb:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8013c0:	f7 e9                	imul   %ecx
  8013c2:	c1 fa 02             	sar    $0x2,%edx
  8013c5:	89 c8                	mov    %ecx,%eax
  8013c7:	c1 f8 1f             	sar    $0x1f,%eax
  8013ca:	29 c2                	sub    %eax,%edx
  8013cc:	89 d0                	mov    %edx,%eax
  8013ce:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8013d1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013d5:	75 bb                	jne    801392 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8013d7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8013de:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013e1:	48                   	dec    %eax
  8013e2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8013e5:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013e9:	74 3d                	je     801428 <ltostr+0xc3>
		start = 1 ;
  8013eb:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8013f2:	eb 34                	jmp    801428 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8013f4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013fa:	01 d0                	add    %edx,%eax
  8013fc:	8a 00                	mov    (%eax),%al
  8013fe:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801401:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801404:	8b 45 0c             	mov    0xc(%ebp),%eax
  801407:	01 c2                	add    %eax,%edx
  801409:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80140c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80140f:	01 c8                	add    %ecx,%eax
  801411:	8a 00                	mov    (%eax),%al
  801413:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801415:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801418:	8b 45 0c             	mov    0xc(%ebp),%eax
  80141b:	01 c2                	add    %eax,%edx
  80141d:	8a 45 eb             	mov    -0x15(%ebp),%al
  801420:	88 02                	mov    %al,(%edx)
		start++ ;
  801422:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801425:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801428:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80142b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80142e:	7c c4                	jl     8013f4 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801430:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801433:	8b 45 0c             	mov    0xc(%ebp),%eax
  801436:	01 d0                	add    %edx,%eax
  801438:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80143b:	90                   	nop
  80143c:	c9                   	leave  
  80143d:	c3                   	ret    

0080143e <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80143e:	55                   	push   %ebp
  80143f:	89 e5                	mov    %esp,%ebp
  801441:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801444:	ff 75 08             	pushl  0x8(%ebp)
  801447:	e8 c4 f9 ff ff       	call   800e10 <strlen>
  80144c:	83 c4 04             	add    $0x4,%esp
  80144f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801452:	ff 75 0c             	pushl  0xc(%ebp)
  801455:	e8 b6 f9 ff ff       	call   800e10 <strlen>
  80145a:	83 c4 04             	add    $0x4,%esp
  80145d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801460:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801467:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80146e:	eb 17                	jmp    801487 <strcconcat+0x49>
		final[s] = str1[s] ;
  801470:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801473:	8b 45 10             	mov    0x10(%ebp),%eax
  801476:	01 c2                	add    %eax,%edx
  801478:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80147b:	8b 45 08             	mov    0x8(%ebp),%eax
  80147e:	01 c8                	add    %ecx,%eax
  801480:	8a 00                	mov    (%eax),%al
  801482:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801484:	ff 45 fc             	incl   -0x4(%ebp)
  801487:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80148a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80148d:	7c e1                	jl     801470 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80148f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801496:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80149d:	eb 1f                	jmp    8014be <strcconcat+0x80>
		final[s++] = str2[i] ;
  80149f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014a2:	8d 50 01             	lea    0x1(%eax),%edx
  8014a5:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8014a8:	89 c2                	mov    %eax,%edx
  8014aa:	8b 45 10             	mov    0x10(%ebp),%eax
  8014ad:	01 c2                	add    %eax,%edx
  8014af:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8014b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b5:	01 c8                	add    %ecx,%eax
  8014b7:	8a 00                	mov    (%eax),%al
  8014b9:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8014bb:	ff 45 f8             	incl   -0x8(%ebp)
  8014be:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014c1:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014c4:	7c d9                	jl     80149f <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8014c6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014c9:	8b 45 10             	mov    0x10(%ebp),%eax
  8014cc:	01 d0                	add    %edx,%eax
  8014ce:	c6 00 00             	movb   $0x0,(%eax)
}
  8014d1:	90                   	nop
  8014d2:	c9                   	leave  
  8014d3:	c3                   	ret    

008014d4 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8014d4:	55                   	push   %ebp
  8014d5:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8014d7:	8b 45 14             	mov    0x14(%ebp),%eax
  8014da:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8014e0:	8b 45 14             	mov    0x14(%ebp),%eax
  8014e3:	8b 00                	mov    (%eax),%eax
  8014e5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014ec:	8b 45 10             	mov    0x10(%ebp),%eax
  8014ef:	01 d0                	add    %edx,%eax
  8014f1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014f7:	eb 0c                	jmp    801505 <strsplit+0x31>
			*string++ = 0;
  8014f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014fc:	8d 50 01             	lea    0x1(%eax),%edx
  8014ff:	89 55 08             	mov    %edx,0x8(%ebp)
  801502:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801505:	8b 45 08             	mov    0x8(%ebp),%eax
  801508:	8a 00                	mov    (%eax),%al
  80150a:	84 c0                	test   %al,%al
  80150c:	74 18                	je     801526 <strsplit+0x52>
  80150e:	8b 45 08             	mov    0x8(%ebp),%eax
  801511:	8a 00                	mov    (%eax),%al
  801513:	0f be c0             	movsbl %al,%eax
  801516:	50                   	push   %eax
  801517:	ff 75 0c             	pushl  0xc(%ebp)
  80151a:	e8 83 fa ff ff       	call   800fa2 <strchr>
  80151f:	83 c4 08             	add    $0x8,%esp
  801522:	85 c0                	test   %eax,%eax
  801524:	75 d3                	jne    8014f9 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801526:	8b 45 08             	mov    0x8(%ebp),%eax
  801529:	8a 00                	mov    (%eax),%al
  80152b:	84 c0                	test   %al,%al
  80152d:	74 5a                	je     801589 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80152f:	8b 45 14             	mov    0x14(%ebp),%eax
  801532:	8b 00                	mov    (%eax),%eax
  801534:	83 f8 0f             	cmp    $0xf,%eax
  801537:	75 07                	jne    801540 <strsplit+0x6c>
		{
			return 0;
  801539:	b8 00 00 00 00       	mov    $0x0,%eax
  80153e:	eb 66                	jmp    8015a6 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801540:	8b 45 14             	mov    0x14(%ebp),%eax
  801543:	8b 00                	mov    (%eax),%eax
  801545:	8d 48 01             	lea    0x1(%eax),%ecx
  801548:	8b 55 14             	mov    0x14(%ebp),%edx
  80154b:	89 0a                	mov    %ecx,(%edx)
  80154d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801554:	8b 45 10             	mov    0x10(%ebp),%eax
  801557:	01 c2                	add    %eax,%edx
  801559:	8b 45 08             	mov    0x8(%ebp),%eax
  80155c:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80155e:	eb 03                	jmp    801563 <strsplit+0x8f>
			string++;
  801560:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801563:	8b 45 08             	mov    0x8(%ebp),%eax
  801566:	8a 00                	mov    (%eax),%al
  801568:	84 c0                	test   %al,%al
  80156a:	74 8b                	je     8014f7 <strsplit+0x23>
  80156c:	8b 45 08             	mov    0x8(%ebp),%eax
  80156f:	8a 00                	mov    (%eax),%al
  801571:	0f be c0             	movsbl %al,%eax
  801574:	50                   	push   %eax
  801575:	ff 75 0c             	pushl  0xc(%ebp)
  801578:	e8 25 fa ff ff       	call   800fa2 <strchr>
  80157d:	83 c4 08             	add    $0x8,%esp
  801580:	85 c0                	test   %eax,%eax
  801582:	74 dc                	je     801560 <strsplit+0x8c>
			string++;
	}
  801584:	e9 6e ff ff ff       	jmp    8014f7 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801589:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80158a:	8b 45 14             	mov    0x14(%ebp),%eax
  80158d:	8b 00                	mov    (%eax),%eax
  80158f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801596:	8b 45 10             	mov    0x10(%ebp),%eax
  801599:	01 d0                	add    %edx,%eax
  80159b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8015a1:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8015a6:	c9                   	leave  
  8015a7:	c3                   	ret    

008015a8 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8015a8:	55                   	push   %ebp
  8015a9:	89 e5                	mov    %esp,%ebp
  8015ab:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8015ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8015b4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8015bb:	eb 4a                	jmp    801607 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8015bd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c3:	01 c2                	add    %eax,%edx
  8015c5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015cb:	01 c8                	add    %ecx,%eax
  8015cd:	8a 00                	mov    (%eax),%al
  8015cf:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8015d1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015d7:	01 d0                	add    %edx,%eax
  8015d9:	8a 00                	mov    (%eax),%al
  8015db:	3c 40                	cmp    $0x40,%al
  8015dd:	7e 25                	jle    801604 <str2lower+0x5c>
  8015df:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015e5:	01 d0                	add    %edx,%eax
  8015e7:	8a 00                	mov    (%eax),%al
  8015e9:	3c 5a                	cmp    $0x5a,%al
  8015eb:	7f 17                	jg     801604 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8015ed:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f3:	01 d0                	add    %edx,%eax
  8015f5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015f8:	8b 55 08             	mov    0x8(%ebp),%edx
  8015fb:	01 ca                	add    %ecx,%edx
  8015fd:	8a 12                	mov    (%edx),%dl
  8015ff:	83 c2 20             	add    $0x20,%edx
  801602:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801604:	ff 45 fc             	incl   -0x4(%ebp)
  801607:	ff 75 0c             	pushl  0xc(%ebp)
  80160a:	e8 01 f8 ff ff       	call   800e10 <strlen>
  80160f:	83 c4 04             	add    $0x4,%esp
  801612:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801615:	7f a6                	jg     8015bd <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801617:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80161a:	c9                   	leave  
  80161b:	c3                   	ret    

0080161c <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80161c:	55                   	push   %ebp
  80161d:	89 e5                	mov    %esp,%ebp
  80161f:	57                   	push   %edi
  801620:	56                   	push   %esi
  801621:	53                   	push   %ebx
  801622:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801625:	8b 45 08             	mov    0x8(%ebp),%eax
  801628:	8b 55 0c             	mov    0xc(%ebp),%edx
  80162b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80162e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801631:	8b 7d 18             	mov    0x18(%ebp),%edi
  801634:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801637:	cd 30                	int    $0x30
  801639:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80163c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80163f:	83 c4 10             	add    $0x10,%esp
  801642:	5b                   	pop    %ebx
  801643:	5e                   	pop    %esi
  801644:	5f                   	pop    %edi
  801645:	5d                   	pop    %ebp
  801646:	c3                   	ret    

00801647 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801647:	55                   	push   %ebp
  801648:	89 e5                	mov    %esp,%ebp
  80164a:	83 ec 04             	sub    $0x4,%esp
  80164d:	8b 45 10             	mov    0x10(%ebp),%eax
  801650:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801653:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801656:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80165a:	8b 45 08             	mov    0x8(%ebp),%eax
  80165d:	6a 00                	push   $0x0
  80165f:	51                   	push   %ecx
  801660:	52                   	push   %edx
  801661:	ff 75 0c             	pushl  0xc(%ebp)
  801664:	50                   	push   %eax
  801665:	6a 00                	push   $0x0
  801667:	e8 b0 ff ff ff       	call   80161c <syscall>
  80166c:	83 c4 18             	add    $0x18,%esp
}
  80166f:	90                   	nop
  801670:	c9                   	leave  
  801671:	c3                   	ret    

00801672 <sys_cgetc>:

int
sys_cgetc(void)
{
  801672:	55                   	push   %ebp
  801673:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801675:	6a 00                	push   $0x0
  801677:	6a 00                	push   $0x0
  801679:	6a 00                	push   $0x0
  80167b:	6a 00                	push   $0x0
  80167d:	6a 00                	push   $0x0
  80167f:	6a 02                	push   $0x2
  801681:	e8 96 ff ff ff       	call   80161c <syscall>
  801686:	83 c4 18             	add    $0x18,%esp
}
  801689:	c9                   	leave  
  80168a:	c3                   	ret    

0080168b <sys_lock_cons>:

void sys_lock_cons(void)
{
  80168b:	55                   	push   %ebp
  80168c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80168e:	6a 00                	push   $0x0
  801690:	6a 00                	push   $0x0
  801692:	6a 00                	push   $0x0
  801694:	6a 00                	push   $0x0
  801696:	6a 00                	push   $0x0
  801698:	6a 03                	push   $0x3
  80169a:	e8 7d ff ff ff       	call   80161c <syscall>
  80169f:	83 c4 18             	add    $0x18,%esp
}
  8016a2:	90                   	nop
  8016a3:	c9                   	leave  
  8016a4:	c3                   	ret    

008016a5 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8016a5:	55                   	push   %ebp
  8016a6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8016a8:	6a 00                	push   $0x0
  8016aa:	6a 00                	push   $0x0
  8016ac:	6a 00                	push   $0x0
  8016ae:	6a 00                	push   $0x0
  8016b0:	6a 00                	push   $0x0
  8016b2:	6a 04                	push   $0x4
  8016b4:	e8 63 ff ff ff       	call   80161c <syscall>
  8016b9:	83 c4 18             	add    $0x18,%esp
}
  8016bc:	90                   	nop
  8016bd:	c9                   	leave  
  8016be:	c3                   	ret    

008016bf <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8016bf:	55                   	push   %ebp
  8016c0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8016c2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c8:	6a 00                	push   $0x0
  8016ca:	6a 00                	push   $0x0
  8016cc:	6a 00                	push   $0x0
  8016ce:	52                   	push   %edx
  8016cf:	50                   	push   %eax
  8016d0:	6a 08                	push   $0x8
  8016d2:	e8 45 ff ff ff       	call   80161c <syscall>
  8016d7:	83 c4 18             	add    $0x18,%esp
}
  8016da:	c9                   	leave  
  8016db:	c3                   	ret    

008016dc <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8016dc:	55                   	push   %ebp
  8016dd:	89 e5                	mov    %esp,%ebp
  8016df:	56                   	push   %esi
  8016e0:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8016e1:	8b 75 18             	mov    0x18(%ebp),%esi
  8016e4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016e7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016ea:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f0:	56                   	push   %esi
  8016f1:	53                   	push   %ebx
  8016f2:	51                   	push   %ecx
  8016f3:	52                   	push   %edx
  8016f4:	50                   	push   %eax
  8016f5:	6a 09                	push   $0x9
  8016f7:	e8 20 ff ff ff       	call   80161c <syscall>
  8016fc:	83 c4 18             	add    $0x18,%esp
}
  8016ff:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801702:	5b                   	pop    %ebx
  801703:	5e                   	pop    %esi
  801704:	5d                   	pop    %ebp
  801705:	c3                   	ret    

00801706 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801706:	55                   	push   %ebp
  801707:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801709:	6a 00                	push   $0x0
  80170b:	6a 00                	push   $0x0
  80170d:	6a 00                	push   $0x0
  80170f:	6a 00                	push   $0x0
  801711:	ff 75 08             	pushl  0x8(%ebp)
  801714:	6a 0a                	push   $0xa
  801716:	e8 01 ff ff ff       	call   80161c <syscall>
  80171b:	83 c4 18             	add    $0x18,%esp
}
  80171e:	c9                   	leave  
  80171f:	c3                   	ret    

00801720 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801720:	55                   	push   %ebp
  801721:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801723:	6a 00                	push   $0x0
  801725:	6a 00                	push   $0x0
  801727:	6a 00                	push   $0x0
  801729:	ff 75 0c             	pushl  0xc(%ebp)
  80172c:	ff 75 08             	pushl  0x8(%ebp)
  80172f:	6a 0b                	push   $0xb
  801731:	e8 e6 fe ff ff       	call   80161c <syscall>
  801736:	83 c4 18             	add    $0x18,%esp
}
  801739:	c9                   	leave  
  80173a:	c3                   	ret    

0080173b <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80173b:	55                   	push   %ebp
  80173c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80173e:	6a 00                	push   $0x0
  801740:	6a 00                	push   $0x0
  801742:	6a 00                	push   $0x0
  801744:	6a 00                	push   $0x0
  801746:	6a 00                	push   $0x0
  801748:	6a 0c                	push   $0xc
  80174a:	e8 cd fe ff ff       	call   80161c <syscall>
  80174f:	83 c4 18             	add    $0x18,%esp
}
  801752:	c9                   	leave  
  801753:	c3                   	ret    

00801754 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801754:	55                   	push   %ebp
  801755:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801757:	6a 00                	push   $0x0
  801759:	6a 00                	push   $0x0
  80175b:	6a 00                	push   $0x0
  80175d:	6a 00                	push   $0x0
  80175f:	6a 00                	push   $0x0
  801761:	6a 0d                	push   $0xd
  801763:	e8 b4 fe ff ff       	call   80161c <syscall>
  801768:	83 c4 18             	add    $0x18,%esp
}
  80176b:	c9                   	leave  
  80176c:	c3                   	ret    

0080176d <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80176d:	55                   	push   %ebp
  80176e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801770:	6a 00                	push   $0x0
  801772:	6a 00                	push   $0x0
  801774:	6a 00                	push   $0x0
  801776:	6a 00                	push   $0x0
  801778:	6a 00                	push   $0x0
  80177a:	6a 0e                	push   $0xe
  80177c:	e8 9b fe ff ff       	call   80161c <syscall>
  801781:	83 c4 18             	add    $0x18,%esp
}
  801784:	c9                   	leave  
  801785:	c3                   	ret    

00801786 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801786:	55                   	push   %ebp
  801787:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801789:	6a 00                	push   $0x0
  80178b:	6a 00                	push   $0x0
  80178d:	6a 00                	push   $0x0
  80178f:	6a 00                	push   $0x0
  801791:	6a 00                	push   $0x0
  801793:	6a 0f                	push   $0xf
  801795:	e8 82 fe ff ff       	call   80161c <syscall>
  80179a:	83 c4 18             	add    $0x18,%esp
}
  80179d:	c9                   	leave  
  80179e:	c3                   	ret    

0080179f <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80179f:	55                   	push   %ebp
  8017a0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8017a2:	6a 00                	push   $0x0
  8017a4:	6a 00                	push   $0x0
  8017a6:	6a 00                	push   $0x0
  8017a8:	6a 00                	push   $0x0
  8017aa:	ff 75 08             	pushl  0x8(%ebp)
  8017ad:	6a 10                	push   $0x10
  8017af:	e8 68 fe ff ff       	call   80161c <syscall>
  8017b4:	83 c4 18             	add    $0x18,%esp
}
  8017b7:	c9                   	leave  
  8017b8:	c3                   	ret    

008017b9 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8017b9:	55                   	push   %ebp
  8017ba:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8017bc:	6a 00                	push   $0x0
  8017be:	6a 00                	push   $0x0
  8017c0:	6a 00                	push   $0x0
  8017c2:	6a 00                	push   $0x0
  8017c4:	6a 00                	push   $0x0
  8017c6:	6a 11                	push   $0x11
  8017c8:	e8 4f fe ff ff       	call   80161c <syscall>
  8017cd:	83 c4 18             	add    $0x18,%esp
}
  8017d0:	90                   	nop
  8017d1:	c9                   	leave  
  8017d2:	c3                   	ret    

008017d3 <sys_cputc>:

void
sys_cputc(const char c)
{
  8017d3:	55                   	push   %ebp
  8017d4:	89 e5                	mov    %esp,%ebp
  8017d6:	83 ec 04             	sub    $0x4,%esp
  8017d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017dc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8017df:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8017e3:	6a 00                	push   $0x0
  8017e5:	6a 00                	push   $0x0
  8017e7:	6a 00                	push   $0x0
  8017e9:	6a 00                	push   $0x0
  8017eb:	50                   	push   %eax
  8017ec:	6a 01                	push   $0x1
  8017ee:	e8 29 fe ff ff       	call   80161c <syscall>
  8017f3:	83 c4 18             	add    $0x18,%esp
}
  8017f6:	90                   	nop
  8017f7:	c9                   	leave  
  8017f8:	c3                   	ret    

008017f9 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8017f9:	55                   	push   %ebp
  8017fa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8017fc:	6a 00                	push   $0x0
  8017fe:	6a 00                	push   $0x0
  801800:	6a 00                	push   $0x0
  801802:	6a 00                	push   $0x0
  801804:	6a 00                	push   $0x0
  801806:	6a 14                	push   $0x14
  801808:	e8 0f fe ff ff       	call   80161c <syscall>
  80180d:	83 c4 18             	add    $0x18,%esp
}
  801810:	90                   	nop
  801811:	c9                   	leave  
  801812:	c3                   	ret    

00801813 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801813:	55                   	push   %ebp
  801814:	89 e5                	mov    %esp,%ebp
  801816:	83 ec 04             	sub    $0x4,%esp
  801819:	8b 45 10             	mov    0x10(%ebp),%eax
  80181c:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80181f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801822:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801826:	8b 45 08             	mov    0x8(%ebp),%eax
  801829:	6a 00                	push   $0x0
  80182b:	51                   	push   %ecx
  80182c:	52                   	push   %edx
  80182d:	ff 75 0c             	pushl  0xc(%ebp)
  801830:	50                   	push   %eax
  801831:	6a 15                	push   $0x15
  801833:	e8 e4 fd ff ff       	call   80161c <syscall>
  801838:	83 c4 18             	add    $0x18,%esp
}
  80183b:	c9                   	leave  
  80183c:	c3                   	ret    

0080183d <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80183d:	55                   	push   %ebp
  80183e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801840:	8b 55 10             	mov    0x10(%ebp),%edx
  801843:	8b 45 0c             	mov    0xc(%ebp),%eax
  801846:	6a 00                	push   $0x0
  801848:	6a 00                	push   $0x0
  80184a:	52                   	push   %edx
  80184b:	50                   	push   %eax
  80184c:	ff 75 08             	pushl  0x8(%ebp)
  80184f:	6a 16                	push   $0x16
  801851:	e8 c6 fd ff ff       	call   80161c <syscall>
  801856:	83 c4 18             	add    $0x18,%esp
}
  801859:	c9                   	leave  
  80185a:	c3                   	ret    

0080185b <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80185b:	55                   	push   %ebp
  80185c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80185e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801861:	8b 45 08             	mov    0x8(%ebp),%eax
  801864:	6a 00                	push   $0x0
  801866:	6a 00                	push   $0x0
  801868:	6a 00                	push   $0x0
  80186a:	52                   	push   %edx
  80186b:	50                   	push   %eax
  80186c:	6a 17                	push   $0x17
  80186e:	e8 a9 fd ff ff       	call   80161c <syscall>
  801873:	83 c4 18             	add    $0x18,%esp
}
  801876:	c9                   	leave  
  801877:	c3                   	ret    

00801878 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801878:	55                   	push   %ebp
  801879:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80187b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80187e:	8b 45 08             	mov    0x8(%ebp),%eax
  801881:	6a 00                	push   $0x0
  801883:	6a 00                	push   $0x0
  801885:	6a 00                	push   $0x0
  801887:	52                   	push   %edx
  801888:	50                   	push   %eax
  801889:	6a 18                	push   $0x18
  80188b:	e8 8c fd ff ff       	call   80161c <syscall>
  801890:	83 c4 18             	add    $0x18,%esp
}
  801893:	c9                   	leave  
  801894:	c3                   	ret    

00801895 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801895:	55                   	push   %ebp
  801896:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801898:	8b 45 08             	mov    0x8(%ebp),%eax
  80189b:	6a 00                	push   $0x0
  80189d:	ff 75 14             	pushl  0x14(%ebp)
  8018a0:	ff 75 10             	pushl  0x10(%ebp)
  8018a3:	ff 75 0c             	pushl  0xc(%ebp)
  8018a6:	50                   	push   %eax
  8018a7:	6a 19                	push   $0x19
  8018a9:	e8 6e fd ff ff       	call   80161c <syscall>
  8018ae:	83 c4 18             	add    $0x18,%esp
}
  8018b1:	c9                   	leave  
  8018b2:	c3                   	ret    

008018b3 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8018b3:	55                   	push   %ebp
  8018b4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8018b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b9:	6a 00                	push   $0x0
  8018bb:	6a 00                	push   $0x0
  8018bd:	6a 00                	push   $0x0
  8018bf:	6a 00                	push   $0x0
  8018c1:	50                   	push   %eax
  8018c2:	6a 1a                	push   $0x1a
  8018c4:	e8 53 fd ff ff       	call   80161c <syscall>
  8018c9:	83 c4 18             	add    $0x18,%esp
}
  8018cc:	90                   	nop
  8018cd:	c9                   	leave  
  8018ce:	c3                   	ret    

008018cf <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8018cf:	55                   	push   %ebp
  8018d0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8018d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d5:	6a 00                	push   $0x0
  8018d7:	6a 00                	push   $0x0
  8018d9:	6a 00                	push   $0x0
  8018db:	6a 00                	push   $0x0
  8018dd:	50                   	push   %eax
  8018de:	6a 1b                	push   $0x1b
  8018e0:	e8 37 fd ff ff       	call   80161c <syscall>
  8018e5:	83 c4 18             	add    $0x18,%esp
}
  8018e8:	c9                   	leave  
  8018e9:	c3                   	ret    

008018ea <sys_getenvid>:

int32 sys_getenvid(void)
{
  8018ea:	55                   	push   %ebp
  8018eb:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8018ed:	6a 00                	push   $0x0
  8018ef:	6a 00                	push   $0x0
  8018f1:	6a 00                	push   $0x0
  8018f3:	6a 00                	push   $0x0
  8018f5:	6a 00                	push   $0x0
  8018f7:	6a 05                	push   $0x5
  8018f9:	e8 1e fd ff ff       	call   80161c <syscall>
  8018fe:	83 c4 18             	add    $0x18,%esp
}
  801901:	c9                   	leave  
  801902:	c3                   	ret    

00801903 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801903:	55                   	push   %ebp
  801904:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801906:	6a 00                	push   $0x0
  801908:	6a 00                	push   $0x0
  80190a:	6a 00                	push   $0x0
  80190c:	6a 00                	push   $0x0
  80190e:	6a 00                	push   $0x0
  801910:	6a 06                	push   $0x6
  801912:	e8 05 fd ff ff       	call   80161c <syscall>
  801917:	83 c4 18             	add    $0x18,%esp
}
  80191a:	c9                   	leave  
  80191b:	c3                   	ret    

0080191c <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80191c:	55                   	push   %ebp
  80191d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80191f:	6a 00                	push   $0x0
  801921:	6a 00                	push   $0x0
  801923:	6a 00                	push   $0x0
  801925:	6a 00                	push   $0x0
  801927:	6a 00                	push   $0x0
  801929:	6a 07                	push   $0x7
  80192b:	e8 ec fc ff ff       	call   80161c <syscall>
  801930:	83 c4 18             	add    $0x18,%esp
}
  801933:	c9                   	leave  
  801934:	c3                   	ret    

00801935 <sys_exit_env>:


void sys_exit_env(void)
{
  801935:	55                   	push   %ebp
  801936:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801938:	6a 00                	push   $0x0
  80193a:	6a 00                	push   $0x0
  80193c:	6a 00                	push   $0x0
  80193e:	6a 00                	push   $0x0
  801940:	6a 00                	push   $0x0
  801942:	6a 1c                	push   $0x1c
  801944:	e8 d3 fc ff ff       	call   80161c <syscall>
  801949:	83 c4 18             	add    $0x18,%esp
}
  80194c:	90                   	nop
  80194d:	c9                   	leave  
  80194e:	c3                   	ret    

0080194f <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80194f:	55                   	push   %ebp
  801950:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801952:	6a 00                	push   $0x0
  801954:	6a 00                	push   $0x0
  801956:	ff 75 10             	pushl  0x10(%ebp)
  801959:	ff 75 0c             	pushl  0xc(%ebp)
  80195c:	ff 75 08             	pushl  0x8(%ebp)
  80195f:	6a 13                	push   $0x13
  801961:	e8 b6 fc ff ff       	call   80161c <syscall>
  801966:	83 c4 18             	add    $0x18,%esp
	return ;
  801969:	90                   	nop
}
  80196a:	c9                   	leave  
  80196b:	c3                   	ret    

0080196c <sys_rcr2>:
uint32 sys_rcr2()
{
  80196c:	55                   	push   %ebp
  80196d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80196f:	6a 00                	push   $0x0
  801971:	6a 00                	push   $0x0
  801973:	6a 00                	push   $0x0
  801975:	6a 00                	push   $0x0
  801977:	6a 00                	push   $0x0
  801979:	6a 1e                	push   $0x1e
  80197b:	e8 9c fc ff ff       	call   80161c <syscall>
  801980:	83 c4 18             	add    $0x18,%esp
}
  801983:	c9                   	leave  
  801984:	c3                   	ret    

00801985 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801985:	55                   	push   %ebp
  801986:	89 e5                	mov    %esp,%ebp
  801988:	83 ec 04             	sub    $0x4,%esp
  80198b:	8b 45 08             	mov    0x8(%ebp),%eax
  80198e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801991:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801995:	6a 00                	push   $0x0
  801997:	6a 00                	push   $0x0
  801999:	6a 00                	push   $0x0
  80199b:	6a 00                	push   $0x0
  80199d:	50                   	push   %eax
  80199e:	6a 1f                	push   $0x1f
  8019a0:	e8 77 fc ff ff       	call   80161c <syscall>
  8019a5:	83 c4 18             	add    $0x18,%esp
	return ;
  8019a8:	90                   	nop
}
  8019a9:	c9                   	leave  
  8019aa:	c3                   	ret    

008019ab <rsttst>:
void rsttst()
{
  8019ab:	55                   	push   %ebp
  8019ac:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8019ae:	6a 00                	push   $0x0
  8019b0:	6a 00                	push   $0x0
  8019b2:	6a 00                	push   $0x0
  8019b4:	6a 00                	push   $0x0
  8019b6:	6a 00                	push   $0x0
  8019b8:	6a 21                	push   $0x21
  8019ba:	e8 5d fc ff ff       	call   80161c <syscall>
  8019bf:	83 c4 18             	add    $0x18,%esp
	return ;
  8019c2:	90                   	nop
}
  8019c3:	c9                   	leave  
  8019c4:	c3                   	ret    

008019c5 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8019c5:	55                   	push   %ebp
  8019c6:	89 e5                	mov    %esp,%ebp
  8019c8:	83 ec 04             	sub    $0x4,%esp
  8019cb:	8b 45 14             	mov    0x14(%ebp),%eax
  8019ce:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8019d1:	8b 55 18             	mov    0x18(%ebp),%edx
  8019d4:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8019d8:	52                   	push   %edx
  8019d9:	50                   	push   %eax
  8019da:	ff 75 10             	pushl  0x10(%ebp)
  8019dd:	ff 75 0c             	pushl  0xc(%ebp)
  8019e0:	ff 75 08             	pushl  0x8(%ebp)
  8019e3:	6a 20                	push   $0x20
  8019e5:	e8 32 fc ff ff       	call   80161c <syscall>
  8019ea:	83 c4 18             	add    $0x18,%esp
	return ;
  8019ed:	90                   	nop
}
  8019ee:	c9                   	leave  
  8019ef:	c3                   	ret    

008019f0 <chktst>:
void chktst(uint32 n)
{
  8019f0:	55                   	push   %ebp
  8019f1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8019f3:	6a 00                	push   $0x0
  8019f5:	6a 00                	push   $0x0
  8019f7:	6a 00                	push   $0x0
  8019f9:	6a 00                	push   $0x0
  8019fb:	ff 75 08             	pushl  0x8(%ebp)
  8019fe:	6a 22                	push   $0x22
  801a00:	e8 17 fc ff ff       	call   80161c <syscall>
  801a05:	83 c4 18             	add    $0x18,%esp
	return ;
  801a08:	90                   	nop
}
  801a09:	c9                   	leave  
  801a0a:	c3                   	ret    

00801a0b <inctst>:

void inctst()
{
  801a0b:	55                   	push   %ebp
  801a0c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801a0e:	6a 00                	push   $0x0
  801a10:	6a 00                	push   $0x0
  801a12:	6a 00                	push   $0x0
  801a14:	6a 00                	push   $0x0
  801a16:	6a 00                	push   $0x0
  801a18:	6a 23                	push   $0x23
  801a1a:	e8 fd fb ff ff       	call   80161c <syscall>
  801a1f:	83 c4 18             	add    $0x18,%esp
	return ;
  801a22:	90                   	nop
}
  801a23:	c9                   	leave  
  801a24:	c3                   	ret    

00801a25 <gettst>:
uint32 gettst()
{
  801a25:	55                   	push   %ebp
  801a26:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801a28:	6a 00                	push   $0x0
  801a2a:	6a 00                	push   $0x0
  801a2c:	6a 00                	push   $0x0
  801a2e:	6a 00                	push   $0x0
  801a30:	6a 00                	push   $0x0
  801a32:	6a 24                	push   $0x24
  801a34:	e8 e3 fb ff ff       	call   80161c <syscall>
  801a39:	83 c4 18             	add    $0x18,%esp
}
  801a3c:	c9                   	leave  
  801a3d:	c3                   	ret    

00801a3e <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801a3e:	55                   	push   %ebp
  801a3f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801a41:	6a 00                	push   $0x0
  801a43:	6a 00                	push   $0x0
  801a45:	6a 00                	push   $0x0
  801a47:	6a 00                	push   $0x0
  801a49:	6a 00                	push   $0x0
  801a4b:	6a 25                	push   $0x25
  801a4d:	e8 ca fb ff ff       	call   80161c <syscall>
  801a52:	83 c4 18             	add    $0x18,%esp
  801a55:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801a5a:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801a5f:	c9                   	leave  
  801a60:	c3                   	ret    

00801a61 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801a61:	55                   	push   %ebp
  801a62:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801a64:	8b 45 08             	mov    0x8(%ebp),%eax
  801a67:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801a6c:	6a 00                	push   $0x0
  801a6e:	6a 00                	push   $0x0
  801a70:	6a 00                	push   $0x0
  801a72:	6a 00                	push   $0x0
  801a74:	ff 75 08             	pushl  0x8(%ebp)
  801a77:	6a 26                	push   $0x26
  801a79:	e8 9e fb ff ff       	call   80161c <syscall>
  801a7e:	83 c4 18             	add    $0x18,%esp
	return ;
  801a81:	90                   	nop
}
  801a82:	c9                   	leave  
  801a83:	c3                   	ret    

00801a84 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801a84:	55                   	push   %ebp
  801a85:	89 e5                	mov    %esp,%ebp
  801a87:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801a88:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801a8b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801a8e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a91:	8b 45 08             	mov    0x8(%ebp),%eax
  801a94:	6a 00                	push   $0x0
  801a96:	53                   	push   %ebx
  801a97:	51                   	push   %ecx
  801a98:	52                   	push   %edx
  801a99:	50                   	push   %eax
  801a9a:	6a 27                	push   $0x27
  801a9c:	e8 7b fb ff ff       	call   80161c <syscall>
  801aa1:	83 c4 18             	add    $0x18,%esp
}
  801aa4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801aa7:	c9                   	leave  
  801aa8:	c3                   	ret    

00801aa9 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801aa9:	55                   	push   %ebp
  801aaa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801aac:	8b 55 0c             	mov    0xc(%ebp),%edx
  801aaf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab2:	6a 00                	push   $0x0
  801ab4:	6a 00                	push   $0x0
  801ab6:	6a 00                	push   $0x0
  801ab8:	52                   	push   %edx
  801ab9:	50                   	push   %eax
  801aba:	6a 28                	push   $0x28
  801abc:	e8 5b fb ff ff       	call   80161c <syscall>
  801ac1:	83 c4 18             	add    $0x18,%esp
}
  801ac4:	c9                   	leave  
  801ac5:	c3                   	ret    

00801ac6 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801ac6:	55                   	push   %ebp
  801ac7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801ac9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801acc:	8b 55 0c             	mov    0xc(%ebp),%edx
  801acf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad2:	6a 00                	push   $0x0
  801ad4:	51                   	push   %ecx
  801ad5:	ff 75 10             	pushl  0x10(%ebp)
  801ad8:	52                   	push   %edx
  801ad9:	50                   	push   %eax
  801ada:	6a 29                	push   $0x29
  801adc:	e8 3b fb ff ff       	call   80161c <syscall>
  801ae1:	83 c4 18             	add    $0x18,%esp
}
  801ae4:	c9                   	leave  
  801ae5:	c3                   	ret    

00801ae6 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801ae6:	55                   	push   %ebp
  801ae7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801ae9:	6a 00                	push   $0x0
  801aeb:	6a 00                	push   $0x0
  801aed:	ff 75 10             	pushl  0x10(%ebp)
  801af0:	ff 75 0c             	pushl  0xc(%ebp)
  801af3:	ff 75 08             	pushl  0x8(%ebp)
  801af6:	6a 12                	push   $0x12
  801af8:	e8 1f fb ff ff       	call   80161c <syscall>
  801afd:	83 c4 18             	add    $0x18,%esp
	return ;
  801b00:	90                   	nop
}
  801b01:	c9                   	leave  
  801b02:	c3                   	ret    

00801b03 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801b03:	55                   	push   %ebp
  801b04:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801b06:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b09:	8b 45 08             	mov    0x8(%ebp),%eax
  801b0c:	6a 00                	push   $0x0
  801b0e:	6a 00                	push   $0x0
  801b10:	6a 00                	push   $0x0
  801b12:	52                   	push   %edx
  801b13:	50                   	push   %eax
  801b14:	6a 2a                	push   $0x2a
  801b16:	e8 01 fb ff ff       	call   80161c <syscall>
  801b1b:	83 c4 18             	add    $0x18,%esp
	return;
  801b1e:	90                   	nop
}
  801b1f:	c9                   	leave  
  801b20:	c3                   	ret    

00801b21 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801b21:	55                   	push   %ebp
  801b22:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801b24:	6a 00                	push   $0x0
  801b26:	6a 00                	push   $0x0
  801b28:	6a 00                	push   $0x0
  801b2a:	6a 00                	push   $0x0
  801b2c:	6a 00                	push   $0x0
  801b2e:	6a 2b                	push   $0x2b
  801b30:	e8 e7 fa ff ff       	call   80161c <syscall>
  801b35:	83 c4 18             	add    $0x18,%esp
}
  801b38:	c9                   	leave  
  801b39:	c3                   	ret    

00801b3a <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801b3a:	55                   	push   %ebp
  801b3b:	89 e5                	mov    %esp,%ebp
  801b3d:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801b40:	83 ec 04             	sub    $0x4,%esp
  801b43:	68 68 27 80 00       	push   $0x802768
  801b48:	68 0a 01 00 00       	push   $0x10a
  801b4d:	68 78 27 80 00       	push   $0x802778
  801b52:	e8 12 e9 ff ff       	call   800469 <_panic>

00801b57 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801b57:	55                   	push   %ebp
  801b58:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801b5a:	6a 00                	push   $0x0
  801b5c:	6a 00                	push   $0x0
  801b5e:	6a 00                	push   $0x0
  801b60:	ff 75 0c             	pushl  0xc(%ebp)
  801b63:	ff 75 08             	pushl  0x8(%ebp)
  801b66:	6a 33                	push   $0x33
  801b68:	e8 af fa ff ff       	call   80161c <syscall>
  801b6d:	83 c4 18             	add    $0x18,%esp
	return;
  801b70:	90                   	nop
}
  801b71:	c9                   	leave  
  801b72:	c3                   	ret    

00801b73 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801b73:	55                   	push   %ebp
  801b74:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801b76:	6a 00                	push   $0x0
  801b78:	6a 00                	push   $0x0
  801b7a:	6a 00                	push   $0x0
  801b7c:	ff 75 0c             	pushl  0xc(%ebp)
  801b7f:	ff 75 08             	pushl  0x8(%ebp)
  801b82:	6a 34                	push   $0x34
  801b84:	e8 93 fa ff ff       	call   80161c <syscall>
  801b89:	83 c4 18             	add    $0x18,%esp
	return ;
  801b8c:	90                   	nop
}
  801b8d:	c9                   	leave  
  801b8e:	c3                   	ret    

00801b8f <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801b8f:	55                   	push   %ebp
  801b90:	89 e5                	mov    %esp,%ebp
  801b92:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801b95:	8b 55 08             	mov    0x8(%ebp),%edx
  801b98:	89 d0                	mov    %edx,%eax
  801b9a:	c1 e0 02             	shl    $0x2,%eax
  801b9d:	01 d0                	add    %edx,%eax
  801b9f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ba6:	01 d0                	add    %edx,%eax
  801ba8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801baf:	01 d0                	add    %edx,%eax
  801bb1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bb8:	01 d0                	add    %edx,%eax
  801bba:	c1 e0 04             	shl    $0x4,%eax
  801bbd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801bc0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801bc7:	0f 31                	rdtsc  
  801bc9:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801bcc:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801bcf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bd2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801bd5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801bd8:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801bdb:	eb 46                	jmp    801c23 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801bdd:	0f 31                	rdtsc  
  801bdf:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801be2:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801be5:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801be8:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801beb:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801bee:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801bf1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801bf4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bf7:	29 c2                	sub    %eax,%edx
  801bf9:	89 d0                	mov    %edx,%eax
  801bfb:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801bfe:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c01:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c04:	89 d1                	mov    %edx,%ecx
  801c06:	29 c1                	sub    %eax,%ecx
  801c08:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801c0b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c0e:	39 c2                	cmp    %eax,%edx
  801c10:	0f 97 c0             	seta   %al
  801c13:	0f b6 c0             	movzbl %al,%eax
  801c16:	29 c1                	sub    %eax,%ecx
  801c18:	89 c8                	mov    %ecx,%eax
  801c1a:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801c1d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c20:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801c23:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c26:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801c29:	72 b2                	jb     801bdd <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801c2b:	90                   	nop
  801c2c:	c9                   	leave  
  801c2d:	c3                   	ret    

00801c2e <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801c2e:	55                   	push   %ebp
  801c2f:	89 e5                	mov    %esp,%ebp
  801c31:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801c34:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801c3b:	eb 03                	jmp    801c40 <busy_wait+0x12>
  801c3d:	ff 45 fc             	incl   -0x4(%ebp)
  801c40:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c43:	3b 45 08             	cmp    0x8(%ebp),%eax
  801c46:	72 f5                	jb     801c3d <busy_wait+0xf>
	return i;
  801c48:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801c4b:	c9                   	leave  
  801c4c:	c3                   	ret    
  801c4d:	66 90                	xchg   %ax,%ax
  801c4f:	90                   	nop

00801c50 <__udivdi3>:
  801c50:	55                   	push   %ebp
  801c51:	57                   	push   %edi
  801c52:	56                   	push   %esi
  801c53:	53                   	push   %ebx
  801c54:	83 ec 1c             	sub    $0x1c,%esp
  801c57:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801c5b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801c5f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801c63:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801c67:	89 ca                	mov    %ecx,%edx
  801c69:	89 f8                	mov    %edi,%eax
  801c6b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801c6f:	85 f6                	test   %esi,%esi
  801c71:	75 2d                	jne    801ca0 <__udivdi3+0x50>
  801c73:	39 cf                	cmp    %ecx,%edi
  801c75:	77 65                	ja     801cdc <__udivdi3+0x8c>
  801c77:	89 fd                	mov    %edi,%ebp
  801c79:	85 ff                	test   %edi,%edi
  801c7b:	75 0b                	jne    801c88 <__udivdi3+0x38>
  801c7d:	b8 01 00 00 00       	mov    $0x1,%eax
  801c82:	31 d2                	xor    %edx,%edx
  801c84:	f7 f7                	div    %edi
  801c86:	89 c5                	mov    %eax,%ebp
  801c88:	31 d2                	xor    %edx,%edx
  801c8a:	89 c8                	mov    %ecx,%eax
  801c8c:	f7 f5                	div    %ebp
  801c8e:	89 c1                	mov    %eax,%ecx
  801c90:	89 d8                	mov    %ebx,%eax
  801c92:	f7 f5                	div    %ebp
  801c94:	89 cf                	mov    %ecx,%edi
  801c96:	89 fa                	mov    %edi,%edx
  801c98:	83 c4 1c             	add    $0x1c,%esp
  801c9b:	5b                   	pop    %ebx
  801c9c:	5e                   	pop    %esi
  801c9d:	5f                   	pop    %edi
  801c9e:	5d                   	pop    %ebp
  801c9f:	c3                   	ret    
  801ca0:	39 ce                	cmp    %ecx,%esi
  801ca2:	77 28                	ja     801ccc <__udivdi3+0x7c>
  801ca4:	0f bd fe             	bsr    %esi,%edi
  801ca7:	83 f7 1f             	xor    $0x1f,%edi
  801caa:	75 40                	jne    801cec <__udivdi3+0x9c>
  801cac:	39 ce                	cmp    %ecx,%esi
  801cae:	72 0a                	jb     801cba <__udivdi3+0x6a>
  801cb0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801cb4:	0f 87 9e 00 00 00    	ja     801d58 <__udivdi3+0x108>
  801cba:	b8 01 00 00 00       	mov    $0x1,%eax
  801cbf:	89 fa                	mov    %edi,%edx
  801cc1:	83 c4 1c             	add    $0x1c,%esp
  801cc4:	5b                   	pop    %ebx
  801cc5:	5e                   	pop    %esi
  801cc6:	5f                   	pop    %edi
  801cc7:	5d                   	pop    %ebp
  801cc8:	c3                   	ret    
  801cc9:	8d 76 00             	lea    0x0(%esi),%esi
  801ccc:	31 ff                	xor    %edi,%edi
  801cce:	31 c0                	xor    %eax,%eax
  801cd0:	89 fa                	mov    %edi,%edx
  801cd2:	83 c4 1c             	add    $0x1c,%esp
  801cd5:	5b                   	pop    %ebx
  801cd6:	5e                   	pop    %esi
  801cd7:	5f                   	pop    %edi
  801cd8:	5d                   	pop    %ebp
  801cd9:	c3                   	ret    
  801cda:	66 90                	xchg   %ax,%ax
  801cdc:	89 d8                	mov    %ebx,%eax
  801cde:	f7 f7                	div    %edi
  801ce0:	31 ff                	xor    %edi,%edi
  801ce2:	89 fa                	mov    %edi,%edx
  801ce4:	83 c4 1c             	add    $0x1c,%esp
  801ce7:	5b                   	pop    %ebx
  801ce8:	5e                   	pop    %esi
  801ce9:	5f                   	pop    %edi
  801cea:	5d                   	pop    %ebp
  801ceb:	c3                   	ret    
  801cec:	bd 20 00 00 00       	mov    $0x20,%ebp
  801cf1:	89 eb                	mov    %ebp,%ebx
  801cf3:	29 fb                	sub    %edi,%ebx
  801cf5:	89 f9                	mov    %edi,%ecx
  801cf7:	d3 e6                	shl    %cl,%esi
  801cf9:	89 c5                	mov    %eax,%ebp
  801cfb:	88 d9                	mov    %bl,%cl
  801cfd:	d3 ed                	shr    %cl,%ebp
  801cff:	89 e9                	mov    %ebp,%ecx
  801d01:	09 f1                	or     %esi,%ecx
  801d03:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801d07:	89 f9                	mov    %edi,%ecx
  801d09:	d3 e0                	shl    %cl,%eax
  801d0b:	89 c5                	mov    %eax,%ebp
  801d0d:	89 d6                	mov    %edx,%esi
  801d0f:	88 d9                	mov    %bl,%cl
  801d11:	d3 ee                	shr    %cl,%esi
  801d13:	89 f9                	mov    %edi,%ecx
  801d15:	d3 e2                	shl    %cl,%edx
  801d17:	8b 44 24 08          	mov    0x8(%esp),%eax
  801d1b:	88 d9                	mov    %bl,%cl
  801d1d:	d3 e8                	shr    %cl,%eax
  801d1f:	09 c2                	or     %eax,%edx
  801d21:	89 d0                	mov    %edx,%eax
  801d23:	89 f2                	mov    %esi,%edx
  801d25:	f7 74 24 0c          	divl   0xc(%esp)
  801d29:	89 d6                	mov    %edx,%esi
  801d2b:	89 c3                	mov    %eax,%ebx
  801d2d:	f7 e5                	mul    %ebp
  801d2f:	39 d6                	cmp    %edx,%esi
  801d31:	72 19                	jb     801d4c <__udivdi3+0xfc>
  801d33:	74 0b                	je     801d40 <__udivdi3+0xf0>
  801d35:	89 d8                	mov    %ebx,%eax
  801d37:	31 ff                	xor    %edi,%edi
  801d39:	e9 58 ff ff ff       	jmp    801c96 <__udivdi3+0x46>
  801d3e:	66 90                	xchg   %ax,%ax
  801d40:	8b 54 24 08          	mov    0x8(%esp),%edx
  801d44:	89 f9                	mov    %edi,%ecx
  801d46:	d3 e2                	shl    %cl,%edx
  801d48:	39 c2                	cmp    %eax,%edx
  801d4a:	73 e9                	jae    801d35 <__udivdi3+0xe5>
  801d4c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801d4f:	31 ff                	xor    %edi,%edi
  801d51:	e9 40 ff ff ff       	jmp    801c96 <__udivdi3+0x46>
  801d56:	66 90                	xchg   %ax,%ax
  801d58:	31 c0                	xor    %eax,%eax
  801d5a:	e9 37 ff ff ff       	jmp    801c96 <__udivdi3+0x46>
  801d5f:	90                   	nop

00801d60 <__umoddi3>:
  801d60:	55                   	push   %ebp
  801d61:	57                   	push   %edi
  801d62:	56                   	push   %esi
  801d63:	53                   	push   %ebx
  801d64:	83 ec 1c             	sub    $0x1c,%esp
  801d67:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801d6b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801d6f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d73:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801d77:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801d7b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801d7f:	89 f3                	mov    %esi,%ebx
  801d81:	89 fa                	mov    %edi,%edx
  801d83:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801d87:	89 34 24             	mov    %esi,(%esp)
  801d8a:	85 c0                	test   %eax,%eax
  801d8c:	75 1a                	jne    801da8 <__umoddi3+0x48>
  801d8e:	39 f7                	cmp    %esi,%edi
  801d90:	0f 86 a2 00 00 00    	jbe    801e38 <__umoddi3+0xd8>
  801d96:	89 c8                	mov    %ecx,%eax
  801d98:	89 f2                	mov    %esi,%edx
  801d9a:	f7 f7                	div    %edi
  801d9c:	89 d0                	mov    %edx,%eax
  801d9e:	31 d2                	xor    %edx,%edx
  801da0:	83 c4 1c             	add    $0x1c,%esp
  801da3:	5b                   	pop    %ebx
  801da4:	5e                   	pop    %esi
  801da5:	5f                   	pop    %edi
  801da6:	5d                   	pop    %ebp
  801da7:	c3                   	ret    
  801da8:	39 f0                	cmp    %esi,%eax
  801daa:	0f 87 ac 00 00 00    	ja     801e5c <__umoddi3+0xfc>
  801db0:	0f bd e8             	bsr    %eax,%ebp
  801db3:	83 f5 1f             	xor    $0x1f,%ebp
  801db6:	0f 84 ac 00 00 00    	je     801e68 <__umoddi3+0x108>
  801dbc:	bf 20 00 00 00       	mov    $0x20,%edi
  801dc1:	29 ef                	sub    %ebp,%edi
  801dc3:	89 fe                	mov    %edi,%esi
  801dc5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801dc9:	89 e9                	mov    %ebp,%ecx
  801dcb:	d3 e0                	shl    %cl,%eax
  801dcd:	89 d7                	mov    %edx,%edi
  801dcf:	89 f1                	mov    %esi,%ecx
  801dd1:	d3 ef                	shr    %cl,%edi
  801dd3:	09 c7                	or     %eax,%edi
  801dd5:	89 e9                	mov    %ebp,%ecx
  801dd7:	d3 e2                	shl    %cl,%edx
  801dd9:	89 14 24             	mov    %edx,(%esp)
  801ddc:	89 d8                	mov    %ebx,%eax
  801dde:	d3 e0                	shl    %cl,%eax
  801de0:	89 c2                	mov    %eax,%edx
  801de2:	8b 44 24 08          	mov    0x8(%esp),%eax
  801de6:	d3 e0                	shl    %cl,%eax
  801de8:	89 44 24 04          	mov    %eax,0x4(%esp)
  801dec:	8b 44 24 08          	mov    0x8(%esp),%eax
  801df0:	89 f1                	mov    %esi,%ecx
  801df2:	d3 e8                	shr    %cl,%eax
  801df4:	09 d0                	or     %edx,%eax
  801df6:	d3 eb                	shr    %cl,%ebx
  801df8:	89 da                	mov    %ebx,%edx
  801dfa:	f7 f7                	div    %edi
  801dfc:	89 d3                	mov    %edx,%ebx
  801dfe:	f7 24 24             	mull   (%esp)
  801e01:	89 c6                	mov    %eax,%esi
  801e03:	89 d1                	mov    %edx,%ecx
  801e05:	39 d3                	cmp    %edx,%ebx
  801e07:	0f 82 87 00 00 00    	jb     801e94 <__umoddi3+0x134>
  801e0d:	0f 84 91 00 00 00    	je     801ea4 <__umoddi3+0x144>
  801e13:	8b 54 24 04          	mov    0x4(%esp),%edx
  801e17:	29 f2                	sub    %esi,%edx
  801e19:	19 cb                	sbb    %ecx,%ebx
  801e1b:	89 d8                	mov    %ebx,%eax
  801e1d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801e21:	d3 e0                	shl    %cl,%eax
  801e23:	89 e9                	mov    %ebp,%ecx
  801e25:	d3 ea                	shr    %cl,%edx
  801e27:	09 d0                	or     %edx,%eax
  801e29:	89 e9                	mov    %ebp,%ecx
  801e2b:	d3 eb                	shr    %cl,%ebx
  801e2d:	89 da                	mov    %ebx,%edx
  801e2f:	83 c4 1c             	add    $0x1c,%esp
  801e32:	5b                   	pop    %ebx
  801e33:	5e                   	pop    %esi
  801e34:	5f                   	pop    %edi
  801e35:	5d                   	pop    %ebp
  801e36:	c3                   	ret    
  801e37:	90                   	nop
  801e38:	89 fd                	mov    %edi,%ebp
  801e3a:	85 ff                	test   %edi,%edi
  801e3c:	75 0b                	jne    801e49 <__umoddi3+0xe9>
  801e3e:	b8 01 00 00 00       	mov    $0x1,%eax
  801e43:	31 d2                	xor    %edx,%edx
  801e45:	f7 f7                	div    %edi
  801e47:	89 c5                	mov    %eax,%ebp
  801e49:	89 f0                	mov    %esi,%eax
  801e4b:	31 d2                	xor    %edx,%edx
  801e4d:	f7 f5                	div    %ebp
  801e4f:	89 c8                	mov    %ecx,%eax
  801e51:	f7 f5                	div    %ebp
  801e53:	89 d0                	mov    %edx,%eax
  801e55:	e9 44 ff ff ff       	jmp    801d9e <__umoddi3+0x3e>
  801e5a:	66 90                	xchg   %ax,%ax
  801e5c:	89 c8                	mov    %ecx,%eax
  801e5e:	89 f2                	mov    %esi,%edx
  801e60:	83 c4 1c             	add    $0x1c,%esp
  801e63:	5b                   	pop    %ebx
  801e64:	5e                   	pop    %esi
  801e65:	5f                   	pop    %edi
  801e66:	5d                   	pop    %ebp
  801e67:	c3                   	ret    
  801e68:	3b 04 24             	cmp    (%esp),%eax
  801e6b:	72 06                	jb     801e73 <__umoddi3+0x113>
  801e6d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801e71:	77 0f                	ja     801e82 <__umoddi3+0x122>
  801e73:	89 f2                	mov    %esi,%edx
  801e75:	29 f9                	sub    %edi,%ecx
  801e77:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801e7b:	89 14 24             	mov    %edx,(%esp)
  801e7e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e82:	8b 44 24 04          	mov    0x4(%esp),%eax
  801e86:	8b 14 24             	mov    (%esp),%edx
  801e89:	83 c4 1c             	add    $0x1c,%esp
  801e8c:	5b                   	pop    %ebx
  801e8d:	5e                   	pop    %esi
  801e8e:	5f                   	pop    %edi
  801e8f:	5d                   	pop    %ebp
  801e90:	c3                   	ret    
  801e91:	8d 76 00             	lea    0x0(%esi),%esi
  801e94:	2b 04 24             	sub    (%esp),%eax
  801e97:	19 fa                	sbb    %edi,%edx
  801e99:	89 d1                	mov    %edx,%ecx
  801e9b:	89 c6                	mov    %eax,%esi
  801e9d:	e9 71 ff ff ff       	jmp    801e13 <__umoddi3+0xb3>
  801ea2:	66 90                	xchg   %ax,%ax
  801ea4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801ea8:	72 ea                	jb     801e94 <__umoddi3+0x134>
  801eaa:	89 d9                	mov    %ebx,%ecx
  801eac:	e9 62 ff ff ff       	jmp    801e13 <__umoddi3+0xb3>
